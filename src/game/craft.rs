//! Cooking, smithing and enchanting: where it can be done, the page to choose what to make,
//! and what came of it. The small game of each is in `craft_cook`, `craft_smith` and
//! `craft_enchant`.

use super::craft_cook::Pot;
use super::craft_enchant::Runes;
use super::craft_smith::Bar;
use super::menu::{icon_of, pager, row_in, stat_line, Row};
use super::stage::Act;
use super::{skill_name, Dirty, Game, Input, Mode, H, W};
use crate::db::{item_id, item_parts, Item, Recipe};
use crate::gfx::{self, rect, Blit};
use rosie_app::rosie_platform::Rect;
use rosie_app::rosie_ui::text::Align;

/// Rooms where mages work. There is room on the tables, and nobody minds the smell.
const DESKS: [&str; 13] = ["gld_lamplit", "hcl_ath_study", "hcl_ath_stacks", "zah_library", "ilv_scribe", "mab_lists", "mab_hall", "fal_athenaeum", "fal_vault", "vrs_roll", "asm_script", "ast_poet", "ast_palace"];
/// What looks like an anvil there is something else.
const NO_ANVIL: [&str; 2] = ["hlm_mill", "cal_abbey_church"];

const ROWS: usize = 8;

/// How well a thing turned out: -1 spoiled, 0 to 3 as [`item_id`] has it. The best takes
/// someone who has done it for a while.
pub(crate) fn quality(score: i32, skill: i32) -> i32 {
    let q = match score {
        i32::MIN..=29 => -1,
        30..=61 => 0,
        62..=79 => 1,
        80..=92 => 2,
        _ => 3,
    };
    q.min(if skill < 5 { 1 } else if skill < 18 { 2 } else { 3 })
}

/// A piece of gear and where it is: in the bag, or worn (hero, slot 0 to 3).
#[derive(Clone, Debug, PartialEq)]
pub(crate) struct Piece {
    pub id: String,
    pub worn: Option<(usize, usize)>,
}

impl Piece {
    /// Put another in its place.
    pub fn becomes(&self, g: &mut Game, id: &str) {
        match self.worn {
            None => {
                g.save.give(&self.id, -1);
                g.save.give(id, 1);
                g.turned_into(&self.id, id);
            }
            Some((hero, slot)) => {
                let db = g.db.clone();
                if let Some(h) = g.save.heroes.get_mut(hero) {
                    match slot {
                        0 => h.weapon = Some(id.to_string()),
                        1 => h.armor = Some(id.to_string()),
                        s => h.charms[s - 2] = id.to_string(),
                    }
                    let s = h.stats(&db);
                    (h.hp, h.mp) = (h.hp.min(s[0]), h.mp.min(s[1]));
                }
                g.turned_into(&self.id, id);
            }
        }
    }
}

/// All the gear there is: what is worn first.
pub(crate) fn pieces(g: &Game) -> Vec<Piece> {
    let mut v = Vec::new();
    for (i, h) in g.save.heroes.iter().enumerate() {
        let worn = [h.weapon.clone(), h.armor.clone(), Some(h.charms[0].clone()), Some(h.charms[1].clone())];
        v.extend(worn.into_iter().enumerate().filter_map(|(s, id)| Some(Piece { id: id.filter(|i| !i.is_empty())?, worn: Some((i, s)) })));
    }
    v.extend(g.save.items.keys().map(|id| Piece { id: id.clone(), worn: None }));
    v.retain(|p| g.db.items.get(&p.id).is_some_and(|i| matches!(i.kind.as_str(), "weapon" | "armor" | "charm")));
    v
}

/// What lies on a row of the page.
#[derive(Clone)]
pub(crate) enum What {
    Make(Recipe),
    Better(Piece, Vec<(String, i32)>, i32),
    On(Piece),
}

pub(crate) enum Stage {
    List,
    /// An enchantment looks for something to go on.
    Pick(Recipe),
    Cook(Box<Pot>),
    Forge(Box<Bar>),
    Runes(Box<Runes>),
    Done(Done),
}

pub(crate) struct Done {
    /// The thing, if there is one, and how many.
    pub item: Option<(String, i32)>,
    pub note: String,
    /// What to begin again.
    pub again: Option<What>,
}

pub(crate) struct Craft {
    pub what: &'static str,
    pub stage: Stage,
    page: usize,
    /// At the anvil: make something new, or better what there is.
    better: bool,
}

impl Craft {
    /// Does time pass for it (does it want ticks, about seven a second)?
    pub fn waits(&self) -> bool {
        self.sheet().is_some()
    }
    /// The sheet that is drawn on.
    pub fn sheet(&self) -> Option<Rect> {
        match &self.stage {
            Stage::Runes(r) => r.sheet(),
            _ => None,
        }
    }
}

pub(crate) fn has(g: &Game, need: &[(String, i32)]) -> bool {
    need.iter().all(|(i, n)| g.save.count(i) >= *n)
}

fn pay(g: &mut Game, need: &[(String, i32)]) {
    for (i, n) in need {
        g.save.give(i, -n);
    }
}

/// The recipes of a craft: first what can be made now, then what lacks something, then what
/// is too hard (the next few of them).
pub(crate) fn recipes(g: &Game, what: &str) -> Vec<Recipe> {
    let skill = g.skill(what);
    let mut v: Vec<&Recipe> = g.db.recipes.values().filter(|r| r.craft == what && r.skill <= skill + 14).collect();
    v.sort_by_key(|r| {
        let class = if r.skill > skill { 2 } else if has(g, &r.need) { 0 } else { 1 };
        // Of what can be made, the best first.
        (class, if class == 0 { -r.skill } else { r.skill }, r.id.clone())
    });
    v.into_iter().cloned().collect()
}

fn rows(g: &Game, m: &Craft) -> Vec<What> {
    match &m.stage {
        Stage::Pick(r) => super::craft_enchant::fits(g, r).into_iter().map(What::On).collect(),
        _ if m.better => super::craft_smith::betterable(g),
        _ => recipes(g, m.what).into_iter().map(What::Make).collect(),
    }
}

/// Take what is needed and begin. Gives it back if it cannot be.
fn begin(g: &mut Game, m: &mut Craft, w: What) {
    let skill = g.skill(m.what);
    match w {
        What::Make(r) if r.skill > skill || !has(g, &r.need) => {}
        What::Make(r) if m.what == "enchanting" => {
            m.stage = Stage::Pick(r);
            m.page = 0;
        }
        What::Make(r) => {
            pay(g, &r.need);
            m.stage = if m.what == "cooking" { Stage::Cook(Box::new(Pot::new(g, r))) } else { Stage::Forge(Box::new(Bar::new(g, r.make.clone(), None, r.skill, What::Make(r)))) };
        }
        What::Better(p, need, hard) => {
            if hard <= skill && has(g, &need) {
                pay(g, &need);
                m.stage = Stage::Forge(Box::new(Bar::new(g, p.id.clone(), Some(p.clone()), hard, What::Better(p, need, hard))));
            }
        }
        What::On(p) => {
            if let Stage::Pick(r) = &m.stage {
                let r = r.clone();
                pay(g, &r.need);
                m.stage = Stage::Runes(Box::new(Runes::new(g, r, p)));
            }
        }
    }
}

/// Back to the page, and what is left stays there for the next.
fn again(g: &mut Game, m: &mut Craft, w: Option<What>) {
    m.stage = Stage::List;
    m.page = 0;
    if let Some(w) = w {
        begin(g, m, w);
    }
}

fn can(g: &Game, what: &str, w: &What) -> bool {
    match w {
        What::Make(r) => r.skill <= g.skill(what) && has(g, &r.need),
        _ => false,
    }
}

pub(crate) fn input(g: &mut Game, input: Input, hit: Option<u32>) {
    let Mode::Craft(mut m) = std::mem::replace(&mut g.mode, Mode::Field) else { return };
    if input == Input::Tick && !m.waits() {
        g.mode = Mode::Craft(m);
        return;
    }
    let done = match &mut m.stage {
        Stage::Cook(p) => p.input(g, hit),
        Stage::Forge(b) => b.input(g, hit),
        Stage::Runes(r) => r.input(g, &input, hit),
        Stage::Done(d) => {
            if hit == Some(861) {
                let w = d.again.take();
                again(g, &mut m, w);
                g.touch(Dirty::Screen);
            } else if hit == Some(801) || input == Input::Back {
                again(g, &mut m, None);
                g.touch(Dirty::Screen);
            }
            None
        }
        Stage::List | Stage::Pick(_) => {
            let all = rows(g, &m);
            let pages = all.len().div_ceil(ROWS).max(1);
            g.touch(Dirty::Some);
            match (&input, hit) {
                (Input::Back, _) | (_, Some(801)) => {
                    g.touch(Dirty::Screen);
                    if matches!(m.stage, Stage::Pick(_)) {
                        m.stage = Stage::List;
                        m.page = 0;
                    } else {
                        // A script that opened it goes on.
                        g.step_script_if_running();
                        return;
                    }
                }
                (_, Some(406)) => m.page = m.page.saturating_sub(1),
                (Input::Forward, _) | (_, Some(407)) => m.page = (m.page + 1).min(pages - 1),
                (_, Some(id @ (820 | 821))) => {
                    m.better = id == 821;
                    m.page = 0;
                }
                (_, Some(id)) if (810..810 + ROWS as u32).contains(&id) => {
                    if let Some(w) = all.into_iter().nth(m.page * ROWS + (id - 810) as usize) {
                        begin(g, &mut m, w);
                        if !matches!(m.stage, Stage::List) {
                            g.touch(Dirty::Screen);
                        }
                    }
                }
                _ => {}
            }
            None
        }
    };
    if let Some(d) = done {
        m.stage = Stage::Done(d);
        g.write_save();
        g.touch(Dirty::Screen);
    }
    g.mode = Mode::Craft(m);
}

/// `Flour 2/1`: what is needed, and how much of it there is.
fn needs(g: &Game, need: &[(String, i32)]) -> String {
    need.iter().map(|(i, n)| format!("{} {}/{n}", g.db.items.get(i).map_or(i.as_str(), |i| i.name.as_str()), g.save.count(i))).collect::<Vec<_>>().join(",  ")
}

/// What a thing does, in a line.
pub(crate) fn does(it: &Item) -> String {
    if matches!(it.kind.as_str(), "weapon" | "armor" | "charm") {
        stat_line(it)
    } else {
        it.desc.clone()
    }
}

/// What an enchantment of the school adds: seen best on something.
fn added(g: &Game, make: &str) -> (String, String) {
    let of = |base: &str| {
        let (a, b) = (g.db.items.get(base)?, g.db.items.get(&format!("{base}~{make}"))?);
        Some((b.name.strip_prefix(&a.name)?.trim_start_matches(" of ").to_string(), Item { stats: std::array::from_fn(|i| b.stats[i] - a.stats[i]), ..Default::default() }))
    };
    of("sword_1").map_or_else(Default::default, |(n, d)| (n[..1].to_uppercase() + &n[1..], stat_line(&d)))
}

fn paint_row(g: &mut Game, m: &Craft, k: usize, w: &What) {
    let r = rect(36, 142 + k as i32 * 112, W - 72, 106);
    let skill = g.skill(m.what);
    let db = g.db.clone();
    let (icon, title, right, sub, open) = match w {
        What::Make(rec) => {
            let (icon, title, text) = if rec.craft == "enchanting" {
                let (n, d) = added(g, &rec.make);
                let school = item_parts(&format!("x~{}", rec.make)).2.map_or(String::new(), |e| format!("icon.el.{}", e.0));
                (school, n, d)
            } else {
                db.items.get(&rec.make).map_or(Default::default(), |i| (icon_of(i), i.name.clone(), does(i)))
            };
            let right = if rec.skill > skill { format!("{} {}", skill_name(m.what), rec.skill) } else { String::new() };
            (icon, title, right, format!("{}\n{text}", needs(g, &rec.need)), rec.skill <= skill && has(g, &rec.need))
        }
        What::Better(p, need, hard) => {
            let it = db.items.get(&p.id);
            let right = if *hard > skill { format!("{} {hard}", skill_name(m.what)) } else { bearer(g, p) };
            (it.map_or(String::new(), icon_of), it.map_or(String::new(), |i| i.name.clone()), right, format!("{}\n{}", needs(g, need), it.map_or(String::new(), stat_line)), *hard <= skill && has(g, need))
        }
        What::On(p) => {
            let it = db.items.get(&p.id);
            let after = if let Stage::Pick(rec) = &m.stage { db.items.get(&super::craft_enchant::with(&p.id, &rec.make)).map_or(String::new(), |i| format!("{}\n{}", i.name, stat_line(i))) } else { String::new() };
            (it.map_or(String::new(), icon_of), it.map_or(String::new(), |i| i.name.clone()), bearer(g, p), after, true)
        }
    };
    row_in(g, r, if open { 810 + k as u32 } else { 899 }, &Row { icon: &icon, title: &title, right: &right, sub: &sub, on: false }, 2);
    if !open {
        // Worn away, all but its edge.
        for y in r.y + 6..r.bottom() - 6 {
            for x in r.x + 6..r.right() - 6 {
                if (x + y) % 2 == 0 {
                    g.canvas.fill_rect(rect(x, y, 1, 1), 255);
                }
            }
        }
    }
}

fn bearer(g: &Game, p: &Piece) -> String {
    match p.worn {
        Some((h, _)) => g.save.heroes.get(h).map_or(String::new(), |h| h.name.clone()),
        None => format!("x{}", g.save.count(&p.id)),
    }
}

/// The top of every page of it: a title, and how good one is at it.
pub(crate) fn head(g: &mut Game, what: &str, title: &str) {
    g.page_edge_of(3);
    gfx::text_in(&mut g.canvas, &mut g.text, title, &gfx::HEAD, rect(54, 44, 440, 44), Align::Left, Some(1));
    let (level, far) = g.save.skills.get(what).copied().unwrap_or((0, 0));
    let label = format!("{} {level}", skill_name(what));
    gfx::text_in(&mut g.canvas, &mut g.text, &label, &gfx::UI_B, rect(500, 42, 270, 30), Align::Right, Some(1));
    g.live_bar(&format!("craft.{what}.{level}"), rect(560, 76, 210, 16), far, 10 + level * 4, 0);
    gfx::rule(&mut g.canvas, 36, 114, W - 72);
}

pub(crate) fn paint(g: &mut Game, m: &Craft) {
    match &m.stage {
        Stage::Cook(p) => return p.paint(g),
        Stage::Forge(b) => return b.paint(g),
        Stage::Runes(r) => return r.paint(g),
        Stage::Done(d) => return paint_done(g, m, d),
        _ => {}
    }
    let title = match (&m.stage, m.what) {
        (Stage::Pick(r), _) => added(g, &r.make).0,
        (_, "cooking") => "At the fire".into(),
        (_, "smithing") => "At the anvil".into(),
        _ => "At the desk".into(),
    };
    head(g, m.what, &title);
    let all = rows(g, m);
    let pages = all.len().div_ceil(ROWS).max(1);
    let page = m.page.min(pages - 1);
    for (k, w) in all.iter().skip(page * ROWS).take(ROWS).enumerate() {
        paint_row(g, m, k, w);
    }
    if all.is_empty() {
        gfx::text_in(&mut g.canvas, &mut g.text, "There is nothing here that would do.", &gfx::STORY_I, rect(50, 230, W - 100, 40), Align::Left, Some(1));
    }
    pager(g, page, pages);
    if m.what == "smithing" {
        g.icon_button(rect(322, H - 128, 96, 76), None, "New", 820, !m.better, false);
        g.icon_button(rect(424, H - 128, 148, 76), None, "Improve", 821, m.better, false);
    }
    g.icon_button(rect(W - 246, H - 128, 196, 76), Some("icon.x"), if matches!(m.stage, Stage::Pick(_)) { "Back" } else { "Leave" }, 801, false, false);
}

fn paint_done(g: &mut Game, m: &Craft, d: &Done) {
    let db = g.db.clone();
    let it = d.item.as_ref().and_then(|(i, n)| Some((db.items.get(i)?, *n)));
    head(g, m.what, skill_name(m.what));
    if let Some((it, n)) = it {
        // On a cloth, with light coming off it if it is any good.
        let q = item_parts(&it.id).1;
        let (cx, cy) = (W / 2, 390);
        for k in 0..q * 8 {
            let a = k as f32 * std::f32::consts::TAU / (q * 8) as f32;
            let (r0, r1) = (176.0, 196.0 + (k % 2) as f32 * 26.0);
            g.canvas.line(cx as f32 + r0 * a.cos(), cy as f32 + r0 * a.sin(), cx as f32 + r1 * a.cos(), cy as f32 + r1 * a.sin(), 5.0, 0);
        }
        gfx::window(&mut g.canvas, rect(cx - 124, cy - 124, 248, 248));
        let by = if q > 0 { Act::Bob { phase: 0, every: 700 } } else { Act::Still };
        g.icon(&icon_of(it), cx - 80, cy - 80, 10, by);
        let name = if n > 1 { format!("{} x{n}", it.name) } else { it.name.clone() };
        gfx::text_in(&mut g.canvas, &mut g.text, &name, &gfx::HEAD, rect(50, 660, W - 100, 44), Align::Center, Some(1));
        gfx::text_in(&mut g.canvas, &mut g.text, &does(it), &gfx::UI, rect(80, 708, W - 160, 64), Align::Center, Some(2));
    } else {
        g.sprite("fx.smoke", W / 2 - 80, 300, 10, Blit::default());
    }
    gfx::text_in(&mut g.canvas, &mut g.text, &d.note, &gfx::STORY, rect(110, 800, W - 220, 130), Align::Center, Some(3));
    let more = d.again.as_ref().is_some_and(|w| can(g, m.what, w));
    if d.again.is_some() {
        g.icon_button(rect(84, 990, 320, 90), None, "Once more", 861, false, !more);
        g.icon_button(rect(421, 990, 320, 90), Some("icon.check"), "Done", 801, false, false);
    } else {
        g.icon_button(rect(252, 990, 320, 90), Some("icon.check"), "Done", 801, false, false);
    }
}

/// Is there such a thing as a better one of these?
pub(crate) fn graded(db: &crate::db::Db, make: &str) -> bool {
    db.items.get(make).is_some_and(|i| i.kind != "use" || i.use_.as_ref().is_some_and(|u| matches!(u.0.as_str(), "heal" | "feast" | "mp" | "revive")))
}

/// What was made goes into the bag: a better one where there is such a thing, else more of
/// it when it went well.
pub(crate) fn give_made(g: &mut Game, make: &str, q: i32) -> (String, i32) {
    let (id, n) = if graded(&g.db, make) { (item_id(make, q, None), 1) } else { (make.to_string(), if q >= 2 { 2 } else { 1 }) };
    g.save.give(&id, n);
    g.save.set("won", 1);
    (id, n)
}

pub(crate) fn debug_begin(g: &mut Game, recipe: &str) {
    let Mode::Craft(mut m) = std::mem::replace(&mut g.mode, Mode::Field) else { return };
    if let Some(r) = g.db.recipes.get(recipe).cloned() {
        for (i, n) in &r.need {
            g.save.give(i, *n);
        }
        begin(g, &mut m, What::Make(r));
        let first = rows(g, &m).into_iter().next();
        if let (Stage::Pick(_), Some(w)) = (&m.stage, first) {
            begin(g, &mut m, w);
        }
    }
    g.mode = Mode::Craft(m);
}

impl Game {
    /// `craft <what>` in a script: cooking, smithing, enchanting.
    pub(crate) fn craft(&mut self, what: &str) {
        let Some(what) = ["cooking", "smithing", "enchanting"].into_iter().find(|w| *w == what) else { return };
        // (Whether anything came of it is for a script to ask.)
        self.save.set("won", 0);
        self.path.clear();
        self.goal = None;
        self.onward = None;
        self.mode = Mode::Craft(Box::new(Craft { what, stage: Stage::List, page: 0, better: false }));
        self.touch(Dirty::Screen);
    }

    /// What can be made where the leader stands: skill, icon and label of a button.
    pub(crate) fn craft_here(&self) -> Option<(&'static str, &'static str, &'static str)> {
        if self.map.kind == "world" {
            return None;
        }
        let beside = |ch: char| [(0, -1), (1, 0), (-1, 0), (0, 1)].into_iter().any(|(dx, dy)| self.map.tile(self.save.x + dx, self.save.y + dy) == ch);
        let id = self.map.id.as_str();
        if beside('n') && !NO_ANVIL.contains(&id) {
            Some(("smithing", "icon.anvil", "Forge"))
        } else if beside('h') && self.map.theme != "forge" {
            Some(("cooking", "icon.bowl", "Cook"))
        } else if DESKS.contains(&id) && (beside('a') || beside('m')) || self.home_desk() {
            Some(("enchanting", "icon.rune", "Enchant"))
        } else {
            None
        }
    }
}
