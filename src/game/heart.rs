//! Friendship, love and marriage. Who can be courted is in `[heart ...]` blocks
//! (`data/db/hearts.db`), what is said in `data/script/heart_<id>.ink`: the scripts of each
//! are called `hrt_<id>_<what>` ([`SCRIPTS`]). How well one knows somebody is a number nobody
//! is told; it grows by talking on different days, by work done for them, by choices, and a
//! little by gifts, and falls when they are robbed, hurt, lied to or left waiting.

use super::menu::{icon_of, pager, row_in, Row};
use super::{Dirty, Game, Input, Mode, H, W};
use crate::data::Block as Text;
use crate::db::{Db, EntKind};
use crate::gfx::{self, rect};
use crate::script::{parse_cond, Block, Cond, Opt, Stmt};
use crate::state::{Heart, Save};
use crate::world::{Ent, PAGE_H, PAGE_W};
use rosie_app::rosie_ui::text::Align;
use std::rc::Rc;

/// How things stand between the two.
pub const FRIENDS: i32 = 1;
pub const SWEET: i32 = 2;
pub const PROMISED: i32 = 3;
pub const WED: i32 = 4;
pub const PARTED: i32 = 5;

/// So well one must know somebody: to be greeted as more than a customer, to ask them out,
/// to be close (nobody lifts a hand against such a friend), and to marry.
pub const KNOWN: i32 = 8;
pub const LIKES: i32 = 34;
pub const CLOSE: i32 = 40;
pub const DEAR: i32 = 50;
pub const MARRY: i32 = 62;
/// Gifts alone do not get one farther than this.
const GIFTS: i32 = 14;
/// Topics to talk about, one a day; and things that come up in a marriage.
const TOPICS: i32 = 5;
const MATTERS: i32 = 3;
/// So many evenings they come and wait (a day is short, and one may be a long way off).
pub const WAITS: i64 = 3;
/// What one asks to marry with.
pub const SHADE: &str = "paper_shade";
/// So much closer two people come in a day, whatever they do.
const DAILY: i32 = 7;
/// Marks what is put on a map for them.
pub(crate) const SYM: char = '\u{EE00}';

/// The scripts everybody has.
pub const SCRIPTS: [&str; 24] = ["t1", "t2", "t3", "t4", "t5", "1", "2", "3", "4", "5", "5f", "ask", "just", "d1", "d2", "propose", "asks", "wed", "m1", "m2", "m3", "want", "eve", "part"];
/// The lines everybody has (`say <key> =`).
pub const LINES: [&str; 20] = ["love", "like", "meh", "dislike", "hot", "again", "robbed", "hit", "stood", "wanted", "later", "early", "no", "other", "lied", "notyet", "noshade", "parted", "before", "kind"];

/// Nobody courts these, whatever a file says: the young ones of the party, those who raised or
/// taught the hero, and the hero.
pub const NEVER: [&str; 9] = ["wren", "saffi", "mari", "nib", "corwin", "osric", "hesper", "elowen", "brakka"];

#[derive(Clone, Debug, Default)]
pub struct Scene {
    pub script: String,
    pub know: i32,
    pub when: Option<Cond>,
}

#[derive(Clone, Debug, Default)]
pub struct HeartDef {
    pub id: String,
    pub npc: String,
    /// In years; and from what age on their people are grown.
    pub age: i32,
    pub grown: i32,
    pub trade: String,
    /// The label for their own words (what they sell, or do).
    pub business: String,
    /// They have something else on their mind while this holds.
    pub busy: Option<Cond>,
    /// Where they go: map, tile, from what hour to what hour.
    pub haunt: (String, (i32, i32), (i32, i32)),
    /// Where they marry: map, tile; and who comes.
    pub wed: (String, (i32, i32)),
    pub guests: Vec<String>,
    pub love: Vec<String>,
    pub like: Vec<String>,
    pub dislike: Vec<String>,
    /// What they ask for one day: the item, and how many.
    pub want: (String, i32),
    /// What they give, one after the other; the skill one learns from them; what else they do.
    pub gives: Vec<String>,
    pub skill: String,
    pub knack: String,
    /// What the book says of them: known, close, together, married, parted.
    pub about: [String; 5],
    pub says: Vec<(String, String)>,
    pub scenes: Vec<Scene>,
}

fn xy(s: &str) -> Option<(i32, i32)> {
    let (a, b) = s.split_once(',')?;
    Some((a.trim().parse().ok()?, b.trim().parse().ok()?))
}

impl HeartDef {
    pub fn read(b: &Text, errs: &mut Vec<String>) -> HeartDef {
        let at = b.at();
        let list = |k: &str| -> Vec<String> { b.get(k).unwrap_or("").split_whitespace().map(|s| s.to_string()).collect() };
        let mut cond = |c: &str| parse_cond(c).map_err(|e| errs.push(format!("{at}: {c}: {e}"))).ok();
        let busy = b.get("busy").and_then(&mut cond);
        let mut scenes = Vec::new();
        for s in b.all("scene") {
            let (head, when) = s.split_once(" if ").map_or((s, None), |(a, c)| (a, Some(c)));
            let mut w = head.split_whitespace();
            let name = w.next().unwrap_or("");
            scenes.push(Scene { script: name.to_string(), know: w.next().and_then(|n| n.parse().ok()).unwrap_or(0), when: when.and_then(&mut cond) });
        }
        let h = list("haunt");
        let hours = h.get(2).and_then(|t| t.split_once('-')).and_then(|(a, b)| Some((a.parse().ok()?, b.parse().ok()?)));
        let place = |v: &[String]| Some((v.first()?.clone(), xy(v.get(1)?)?));
        let (haunt, wed) = (place(&h), place(&list("wed")));
        if haunt.is_none() || hours.is_none() || wed.is_none() {
            errs.push(format!("{at}: haunt = map x,y from-to and wed = map x,y"));
        }
        let (haunt, wed) = (haunt.unwrap_or_default(), wed.unwrap_or_default());
        let want = list("want");
        let about = |k: &str| b.str(k, "");
        HeartDef {
            id: b.id.clone(),
            npc: b.str("npc", ""),
            age: b.int("age", 0),
            grown: b.int("grown", 21),
            trade: b.str("trade", ""),
            business: b.str("business", ""),
            busy,
            haunt: (haunt.0, haunt.1, hours.unwrap_or((0, 0))),
            wed,
            guests: list("guests"),
            love: list("love"),
            like: list("like"),
            dislike: list("dislike"),
            want: (want.first().cloned().unwrap_or_default(), want.get(1).and_then(|n| n.parse().ok()).unwrap_or(1)),
            gives: list("gives"),
            skill: b.str("skill", ""),
            knack: b.str("knack", ""),
            about: [about("about"), about("close"), about("sweet"), about("wedded"), about("past")],
            says: b.props.iter().filter_map(|(k, v)| Some((k.strip_prefix("say ")?.trim().to_string(), v.to_string()))).collect(),
            scenes,
        }
    }

    /// Their lines of this kind.
    pub fn lines(&self, key: &str) -> Vec<&String> {
        self.says.iter().filter(|s| s.0 == key).map(|s| &s.1).collect()
    }

    fn named(&self, what: &str) -> String {
        format!("hrt_{}_{what}", self.id)
    }
}

/// `heart.aldith` how well one knows them, `heart.aldith.love` how things stand, `.before`
/// whether it was so in the game before this; and a few things people notice.
pub(crate) fn var(save: &Save, db: &Db, name: &str) -> i32 {
    let wren = save.hero("wren");
    let holds = |c: &str| wren.and_then(|h| h.weapon.as_ref()).and_then(|a| db.items.get(a)).is_some_and(|i| i.class == c) as i32;
    let coat = wren.and_then(|h| h.armor.as_ref()).map(|a| crate::db::item_parts(a).0 == "lamplighters_coat");
    match name {
        "wed" => save.spouse.is_some() as i32,
        "sweet" => save.hearts.values().any(|h| matches!(h.love, SWEET | PROMISED)) as i32,
        "wanted" => save.bounty.values().sum(),
        "sword" => holds("sword"),
        "coat" => (coat == Some(true)) as i32,
        "light" => (coat == Some(false)) as i32,
        "dish" => save.items.keys().any(|i| i.starts_with("dish_")) as i32,
        "burnt" => save.count("burnt_supper"),
        _ => {
            let (id, what) = name.split_once('.').unwrap_or((name, ""));
            let h = save.hearts.get(id);
            match what {
                "love" => h.map_or(0, |h| h.love),
                "before" => save.old_loves.contains(id) as i32,
                _ => h.map_or(0, |h| h.know),
            }
        }
    }
}

/// Is there such a variable (for the checker)?
pub fn is_var(db: &Db, name: &str) -> bool {
    let (id, what) = name.split_once('.').unwrap_or((name, ""));
    ["wed", "sweet", "wanted", "sword", "coat", "light", "dish", "burnt"].contains(&name) || (db.hearts.contains_key(id) && ["", "love", "before"].contains(&what))
}

/// What is wrong with those who can be courted: where, and what.
pub fn faults(db: &Db) -> Vec<(String, String)> {
    let mut out = Vec::new();
    for h in db.hearts.values() {
        let at = db.origin.get(&format!("heart {}", h.id)).cloned().unwrap_or_default();
        let mut bad = |s: String| out.push((at.clone(), s));
        match db.npcs.get(&h.npc) {
            None => bad(format!("npc = {}: nobody", h.npc)),
            Some(n) => {
                let sprite = n.sprite.strip_prefix("char.").unwrap_or(&n.sprite);
                if super::life::groups(sprite).contains(&"child") || n.sprite.contains("child") || n.face.contains("child") {
                    bad("a child".into());
                }
                if NEVER.iter().any(|w| h.npc == *w || sprite == *w) {
                    bad("not to be courted".into());
                }
            }
        }
        if h.age < 21 || h.age < h.grown || h.trade.is_empty() || h.business.is_empty() {
            bad("age = (21 or more, and grown among their own), trade =, business =".into());
        }
        for i in h.love.iter().chain(&h.like).chain(&h.dislike).chain(&h.gives).chain([&h.want.0]).filter(|i| !db.items.contains_key(*i)) {
            bad(format!("no item {i:?}"));
        }
        for g in h.guests.iter().filter(|g| !db.npcs.contains_key(*g)) {
            bad(format!("guests: nobody is {g:?}"));
        }
        for m in [&h.haunt.0, &h.wed.0].into_iter().filter(|m| !db.maps.contains_key(*m)) {
            bad(format!("no map {m:?}"));
        }
        for s in SCRIPTS.iter().map(|s| h.named(s)).chain(h.scenes.iter().map(|s| h.named(&s.script))).filter(|s| !db.scripts.contains_key(s)) {
            bad(format!("no script {s}"));
        }
        for k in LINES.iter().filter(|k| h.lines(k).is_empty()) {
            bad(format!("no line `say {k} = ...`"));
        }
        if h.about.iter().any(|a| a.is_empty()) {
            bad("about = close = sweet = wedded = past =".into());
        }
    }
    out
}

/// The bag, held out to somebody.
pub(crate) struct Gift {
    who: String,
    page: usize,
}

const ROWS: usize = 8;

/// What one could give away: nothing the tale needs, and no shade that is meant for more.
fn givable(g: &Game) -> Vec<String> {
    let mut v: Vec<&crate::db::Item> = g.save.items.keys().filter_map(|i| g.db.items.get(i)).filter(|i| !matches!(i.kind.as_str(), "key" | "tome") && i.price > 0 && i.id != SHADE).collect();
    v.sort_by_key(|i| (matches!(i.kind.as_str(), "weapon" | "armor"), i.kind != "use", i.kind.clone(), i.price, i.name.clone()));
    v.into_iter().map(|i| i.id.clone()).collect()
}

pub(crate) fn input(g: &mut Game, input: Input, hit: Option<u32>) {
    let Mode::Gift(mut m) = std::mem::replace(&mut g.mode, Mode::Field) else { return };
    if input == Input::Tick {
        g.mode = Mode::Gift(m);
        return;
    }
    let all = givable(g);
    let pages = all.len().div_ceil(ROWS).max(1);
    g.touch(Dirty::Some);
    match (&input, hit) {
        (Input::Back, _) | (_, Some(801)) => {
            g.touch(Dirty::Screen);
            g.step_script_if_running();
            return;
        }
        (_, Some(406)) => m.page = m.page.saturating_sub(1),
        (Input::Forward, _) | (_, Some(407)) => m.page = (m.page + 1).min(pages - 1),
        (_, Some(id)) if (810..810 + ROWS as u32).contains(&id) => {
            if let Some(item) = all.get(m.page * ROWS + (id - 810) as usize) {
                g.touch(Dirty::Screen);
                g.heart_given(&m.who, item);
                g.step_script_if_running();
                return;
            }
        }
        _ => {}
    }
    g.mode = Mode::Gift(m);
}

pub(crate) fn paint(g: &mut Game, m: &Gift) {
    let db = g.db.clone();
    let Some(n) = db.hearts.get(&m.who).and_then(|h| db.npcs.get(&h.npc)) else { return };
    g.page_edge_of(3);
    g.portrait(&n.face, 50, 30, 2, false, 0, 0);
    gfx::text_in(&mut g.canvas, &mut g.text, &format!("For {}", n.name), &gfx::HEAD, rect(134, 44, W - 190, 44), Align::Left, Some(1));
    gfx::rule(&mut g.canvas, 36, 114, W - 72);
    let all = givable(g);
    let pages = all.len().div_ceil(ROWS).max(1);
    let page = m.page.min(pages - 1);
    for (k, id) in all.iter().skip(page * ROWS).take(ROWS).enumerate() {
        let Some(it) = db.items.get(id) else { continue };
        let right = format!("x{}", g.save.count(id));
        row_in(g, rect(36, 142 + k as i32 * 112, W - 72, 106), 810 + k as u32, &Row { icon: &icon_of(it), title: &it.name, right: &right, sub: &super::craft::does(it), on: false }, 2);
    }
    if all.is_empty() {
        gfx::text_in(&mut g.canvas, &mut g.text, "Your bag is empty.", &gfx::STORY_I, rect(50, 230, W - 100, 40), Align::Left, Some(1));
    }
    pager(g, page, pages);
    g.icon_button(rect(W - 246, H - 128, 196, 76), Some("icon.x"), "Nothing", 801, false, false);
}

/// So many people to a page of the book.
const FOLK: usize = 5;

/// The page "People" of the book: those one has come to know, and a line about each.
pub(crate) fn paint_people(g: &mut Game, page: usize) {
    let db = g.db.clone();
    let mut all: Vec<&Rc<HeartDef>> = db.hearts.values().filter(|h| g.save.hearts.get(&h.id).is_some_and(|s| s.know >= KNOWN || s.love > 0)).collect();
    all.sort_by_key(|h| (g.save.spouse.as_ref() != Some(&h.npc), h.id.clone()));
    let pages = all.len().div_ceil(FOLK).max(1);
    let page = page.min(pages - 1);
    for (k, h) in all.iter().skip(page * FOLK).take(FOLK).enumerate() {
        let (Some(n), Some(s)) = (db.npcs.get(&h.npc), g.save.hearts.get(&h.id).cloned()) else { continue };
        let r = rect(36, 278 + k as i32 * 154, W - 72, 146);
        gfx::plate(&mut g.canvas, r, 255, 3);
        g.portrait(&n.face, r.x + 18, r.y + 20, 3, false, 0, 0);
        let (x, w) = (r.x + 134, r.w as i32 - 154);
        let line = match s.love {
            WED => &h.about[3],
            SWEET | PROMISED => &h.about[2],
            PARTED => &h.about[4],
            _ if s.know >= LIKES => &h.about[1],
            _ => &h.about[0],
        };
        let town = db.maps.values().find(|m| m.ents.iter().any(|e| matches!(&e.kind, EntKind::Npc(i) if *i == h.npc))).map_or(String::new(), |m| super::jobs::place_of(&db, &m.id).map_or(m.name.clone(), |p| p.name.clone()));
        gfx::text_in(&mut g.canvas, &mut g.text, &n.name, &gfx::UI_B, rect(x, r.y + 14, w - 190, 30), Align::Left, Some(1));
        gfx::text_in(&mut g.canvas, &mut g.text, &town, &gfx::UI, rect(x + w - 190, r.y + 14, 190, 30), Align::Right, Some(1));
        gfx::text_in(&mut g.canvas, &mut g.text, line, &gfx::UI, rect(x, r.y + 50, w, 88), Align::Left, Some(3));
    }
    if all.is_empty() {
        gfx::text_in(&mut g.canvas, &mut g.text, "You do not know anybody well yet.", &gfx::STORY_I, rect(50, 296, W - 100, 40), Align::Left, Some(1));
    }
    pager(g, page, pages);
}

/// One knows them better by so much (or less: at once).
fn warm(s: &mut Heart, n: i32, today: i64) {
    if s.warm_day != today {
        (s.warm_day, s.warm) = (today, 0);
    }
    let n = n.min((DAILY - s.warm).max(0));
    s.warm += n.max(0);
    s.know = (s.know + n).clamp(0, 100);
}

fn opt(label: &str, body: Vec<Stmt>) -> Opt {
    Opt { label: label.into(), cond: None, body: Rc::new(body) }
}

fn does(what: String) -> Vec<Stmt> {
    vec![Stmt::Heart(what)]
}

impl Game {
    fn heart_of(&self, npc: &str) -> Option<Rc<HeartDef>> {
        self.db.hearts.values().find(|h| h.npc == npc).cloned()
    }

    fn within(&self, h: &HeartDef) -> bool {
        let (a, b) = h.haunt.2;
        let hour = self.env().hour();
        if a <= b { (a..b).contains(&hour) } else { hour >= a || hour < b }
    }

    /// Nobody touches a hair of those one is close to, and the tale goes on with them.
    pub(crate) fn heart_safe(&self, npc: &str) -> bool {
        self.save.spouse.as_deref() == Some(npc) || self.heart_of(npc).and_then(|h| self.save.hearts.get(&h.id).cloned()).is_some_and(|s| s.know >= CLOSE || matches!(s.love, SWEET..=WED))
    }

    // ------------------------------------------------------------ where they are

    /// The map on which the one the hero married lives: the hero's house, if there is one.
    pub(crate) fn spouse_place(&self) -> Option<String> {
        let spouse = self.save.spouse.as_ref()?;
        self.home().map(|h| h.map).or_else(|| self.old_home(spouse))
    }

    /// A free place for them there, once its map is loaded and the furniture stands.
    fn spouse_room(&self) -> Option<(i32, i32)> {
        self.spouse_spot()
    }

    /// The map that has them on it from the beginning.
    fn old_home(&self, npc: &str) -> Option<String> {
        self.db.maps.values().find(|m| m.ents.iter().any(|e| matches!(&e.kind, EntKind::Npc(i) if i == npc))).map(|m| m.id.clone())
    }

    /// Does the spouse live somewhere else than before?
    fn moved_in(&self) -> Option<String> {
        self.spouse_place().filter(|p| Some(p) != self.old_home(self.save.spouse.as_deref().unwrap_or("")).as_ref())
    }

    /// The place they are at now, if it is not where the map has them (and the tile, if they
    /// have more than one place on that map).
    fn heart_at(&self, h: &HeartDef) -> Option<(String, Option<(i32, i32)>)> {
        if self.feast().is_some_and(|f| f.id == h.id) {
            return Some((h.wed.0.clone(), Some((h.wed.1 .0 + 1, h.wed.1 .1))));
        }
        let s = self.save.hearts.get(&h.id)?;
        if h.busy.as_ref().is_some_and(|c| c.eval(&self.env())) {
            return None;
        }
        let there = Some((h.haunt.0.clone(), Some(h.haunt.1)));
        if self.out().is_some_and(|o| o.id == h.id) {
            return there;
        }
        // Whoever waits for somebody with news of a job stays where they are looked for.
        let waits = self.save.jobs.iter().any(|j| j.who == h.npc || j.what == h.npc);
        let can = h.haunt.0 != self.map.id || self.map.ents.iter().any(|e| e.sym == SYM && matches!(&e.kind, EntKind::Npc(i) if *i == h.npc));
        if s.know >= KNOWN && self.within(h) && !waits && can {
            return there;
        }
        if self.save.spouse.as_ref() == Some(&h.npc) {
            return self.moved_in().map(|m| (m, None));
        }
        None
    }

    /// Is this thing of the map there now, as far as its heart is concerned?
    pub(crate) fn heart_here(&self, e: &Ent) -> bool {
        let EntKind::Npc(id) = &e.kind else { return true };
        if self.save.hearts.is_empty() {
            return e.sym != SYM;
        }
        let Some(h) = self.heart_of(id) else { return e.sym != SYM || self.feast().is_some() };
        match self.heart_at(&h) {
            Some((m, at)) => e.sym == SYM && m == self.map.id && at.is_none_or(|p| p == (e.x, e.y)),
            None => e.sym != SYM,
        }
    }

    /// Whose wedding it is, while it lasts; and who has gone out with the hero, whatever the hour.
    fn feast(&self) -> Option<Rc<HeartDef>> {
        self.whose("hrt_feast")
    }
    fn out(&self) -> Option<Rc<HeartDef>> {
        self.whose("hrt_out")
    }
    fn whose(&self, var: &str) -> Option<Rc<HeartDef>> {
        match self.save.var(var) {
            0 => None,
            n => self.db.hearts.values().nth(n as usize - 1).cloned(),
        }
    }
    fn mark_whose(&mut self, var: &str, h: &HeartDef) {
        let k = self.db.hearts.keys().position(|k| *k == h.id).map_or(0, |k| k as i32 + 1);
        self.save.set(var, k);
    }

    /// A map was loaded: those who come here at some hour, and the guests of a wedding.
    pub(crate) fn heart_map(&mut self) {
        let db = self.db.clone();
        self.save.set("hrt_out", 0);
        self.map.ents.retain(|e| e.sym != SYM);
        let mut put: Vec<(String, (i32, i32))> = Vec::new();
        for h in db.hearts.values() {
            // (Of strangers nobody knows where they go.)
            if h.haunt.0 == self.map.id && self.save.hearts.contains_key(&h.id) {
                put.push((h.npc.clone(), h.haunt.1));
            }
        }
        if let (Some(npc), true) = (self.save.spouse.clone(), self.moved_in().as_ref() == Some(&self.map.id)) {
            put.extend(self.spouse_room().map(|at| (npc, at)));
        }
        if let Some(h) = self.feast().filter(|h| h.wed.0 == self.map.id) {
            let s = h.wed.1;
            put.push((h.npc.clone(), (s.0 + 1, s.1)));
            let mut who = vec!["hrt_uncle".to_string()];
            who.extend(self.save.heroes.iter().map(|h| format!("lst_cf_{}", h.id)).filter(|i| db.npcs.contains_key(i)));
            who.extend(h.guests.iter().filter(|g| self.save.dead.get(*g).is_none()).cloned());
            // Round the two of them, with room to see.
            let free = |g: &Game, x: i32, y: i32| g.map.inside(x, y) && crate::db::walkable(g.map.tile(x, y)) && !matches!(g.map.tile(x, y), '+' | 'd') && !g.map.ents.iter().any(|e| (e.x, e.y) == (x, y)) && (x.div_euclid(PAGE_W), y.div_euclid(PAGE_H)) == (s.0.div_euclid(PAGE_W), s.1.div_euclid(PAGE_H));
            let mut spots: Vec<(i32, i32)> = (-6..=7).flat_map(|dy| (-6..=7).map(move |dx| (s.0 + dx, s.1 + dy))).filter(|(x, y)| (x + y).rem_euclid(2) == 0 && ((x - s.0).abs() > 1 && (x - s.0 - 1).abs() > 1 || (y - s.1).abs() > 1) && free(self, *x, *y)).collect();
            spots.sort_by_key(|(x, y)| ((x - s.0).pow(2) + (y - s.1).pow(2) + if *y < s.1 { 6 } else { 0 }, *x, *y));
            put.extend(who.into_iter().zip(spots));
        }
        for (npc, (x, y)) in put {
            self.map.ents.push(Ent { sym: SYM, x, y, kind: EntKind::Npc(npc), cond: None, nth: 0 });
        }
    }

    // ------------------------------------------------------------ talking

    /// One of their lines of this kind (parts are split by ` / `, narration begins with `* `).
    fn heart_says(&self, h: &HeartDef, key: &str) -> Vec<Stmt> {
        let all = h.lines(key);
        let Some(l) = all.get(self.rand_free(all.len().max(1) as i32) as usize) else { return Vec::new() };
        l.split(" / ")
            .map(|p| match p.trim().strip_prefix("* ") {
                Some(t) => Stmt::Say { who: String::new(), text: t.to_string() },
                None => Stmt::Say { who: h.npc.clone(), text: p.trim().to_string() },
            })
            .collect()
    }

    /// What they say to somebody they know: about the hour, the weather, the news, and most
    /// of all what is so just now.
    pub(crate) fn heart_line(&mut self, npc: &str) -> Option<String> {
        let db = self.db.clone();
        let env = self.env();
        let fits: Vec<(i32, &String)> = db.barks.iter().filter(|b| b.talk && b.who.iter().any(|w| w == npc) && b.cond.as_ref().is_none_or(|c| c.eval(&env))).flat_map(|b| {
            let mut n = Vec::new();
            if let Some(c) = &b.cond {
                c.names(&mut n);
            }
            let w = 1 + n.len() as i32 * 2;
            b.lines.iter().map(move |l| (w, l))
        }).collect();
        let fresh: Vec<_> = fits.iter().filter(|f| !self.save.heard.contains(&super::life::line_id(f.1))).cloned().collect();
        let from = if fresh.is_empty() { fits } else { fresh };
        let mut roll = self.rand_free(from.iter().map(|f| f.0).sum());
        let line = from.into_iter().find(|f| {
            roll -= f.0;
            roll < 0
        })?.1.clone();
        self.remember(&line);
        Some(line)
    }

    /// What shows on their face when one comes up to them. `true`: it was seen to.
    pub(crate) fn heart_welcome(&mut self, i: usize) -> bool {
        let EntKind::Npc(id) = &self.map.ents[i].kind else { return false };
        let Some(s) = self.heart_of(id).and_then(|h| self.save.hearts.get(&h.id).cloned()) else { return false };
        let what = match s.love {
            PARTED => "dots",
            SWEET..=WED => "heart",
            _ if s.know >= LIKES => ["heart", "note", "note"][self.rand_free(3) as usize],
            _ => return false,
        };
        self.emote(Some(i), what);
        true
    }

    /// The scene that is due with them, if any.
    fn heart_scene(&self, h: &HeartDef) -> Option<String> {
        let s = self.save.hearts.get(&h.id)?;
        if s.scene_day == self.today() {
            return None;
        }
        let env = self.env();
        let next = h.scenes.iter().find(|c| !s.done.contains(&c.script) && match c.script.as_str() {
            "5" => s.love != FRIENDS,
            "5f" => !matches!(s.love, SWEET..=WED) && !s.done.contains("5"),
            _ => true,
        })?;
        // (Who is only a friend hears it as a friend.)
        let next = if next.script == "5" && s.love != SWEET { h.scenes.iter().find(|c| c.script == "5f" && !s.done.contains("5f"))? } else { next };
        (s.love != PARTED && s.know >= next.know && next.when.as_ref().is_none_or(|c| c.eval(&env))).then(|| next.script.clone())
    }

    /// Somebody with a heart is spoken to. `true`: this has begun what is said.
    pub(crate) fn heart_talk(&mut self, i: usize) -> bool {
        let EntKind::Npc(npc) = self.map.ents[i].kind.clone() else { return false };
        if self.auto_win || self.blind || self.save.var("q.mq00") < 100 {
            return false;
        }
        let Some(h) = self.heart_of(&npc) else { return false };
        if h.busy.as_ref().is_some_and(|c| c.eval(&self.env())) {
            return false;
        }
        let today = self.today();
        let mut out = self.jobs_talk(&npc);
        let robbed = self.save.taken.get(&format!("wary:{npc}")).copied().unwrap_or(0);
        let wanted = self.wanted();
        let here = self.within(&h) && self.map.id == h.haunt.0;
        let first = !self.save.hearts.contains_key(&h.id);
        let mut s = self.save.hearts.get(&h.id).cloned().unwrap_or_default();
        // The days on which nothing had happened yet are long ago.
        if first {
            (s.wary, s.scene_day, s.talked, s.gift_day, s.kind_day) = (0, -1, -1, -1, -1);
        }
        let new_day = s.talked != today;
        s.talked = today;
        if new_day {
            warm(&mut s, 2, today);
        }
        // First what is wrong.
        let mut wrong = Vec::new();
        if s.hurt {
            s.hurt = false;
            wrong = self.heart_says(&h, "hit");
        } else if robbed > s.wary {
            s.wary = robbed;
            s.know -= 15;
            wrong = self.heart_says(&h, "robbed");
        } else if s.lied && new_day {
            s.lied = false;
            s.know -= 15;
            s.cool = today + 5;
            if matches!(s.love, SWEET | PROMISED) {
                s.love = PARTED;
            }
            wrong = self.heart_says(&h, "lied");
        } else if s.date > 0 && today >= s.date + WAITS {
            s.date = 0;
            s.know -= 8;
            wrong = self.heart_says(&h, "stood");
        } else if wanted > 0 && s.wanted_day + 3 <= today && s.know >= KNOWN {
            s.wanted_day = today;
            s.know -= 2;
            wrong = self.heart_says(&h, "wanted");
        }
        s.know = s.know.clamp(0, 100);
        self.save.hearts.insert(h.id.clone(), s.clone());
        let calm = wrong.is_empty() && out.is_empty();
        if first && self.save.old_loves.contains(&h.id) {
            let mut l = self.heart_says(&h, "before");
            l.append(&mut out);
            out = l;
        }
        out.extend(wrong);
        let own: Vec<Stmt> = self.db.npcs.get(&npc).and_then(|n| n.script.as_ref()).map_or(Vec::new(), |b| b.to_vec());
        if s.know < KNOWN && s.love == 0 {
            // A stranger still: their own words, and something that comes up.
            out.extend(own);
            if calm && s.topics < TOPICS && s.topic_day != today {
                out.push(Stmt::Heart(format!("{} topic", h.id)));
            }
            self.run(Rc::new(out));
            return true;
        }
        let has = |g: &Game| g.save.count(&h.want.0) >= h.want.1;
        let asked = self.save.var(&format!("hrt_{}_want", h.id));
        if calm {
            // One thing at a time, the weightiest first; then they have said enough.
            let d = format!("d{}", s.dates + 1);
            let big = if s.date > 0 && here {
                Some(d)
            } else if asked == 1 && has(self) {
                Some("want".into())
            } else if s.love == SWEET && s.know >= MARRY + 14 && s.dates >= 2 && s.done.contains("5") && !s.done.contains("asks") && s.scene_day != today {
                Some("asks".into())
            } else {
                self.heart_scene(&h).or_else(|| self.heart_first(&h, here))
            };
            if let Some(what) = big {
                self.heart_play(&h, &what);
                return true;
            }
            if s.love == PARTED {
                out.extend(self.heart_says(&h, "parted"));
            } else if let Some(text) = self.heart_line(&npc) {
                out.push(Stmt::Say { who: npc.clone(), text });
            }
            let close = s.love == WED || (s.know >= DEAR && s.love != PARTED);
            if close && today >= s.kind_day + if s.love == WED { 2 } else { 3 } && self.rand_free(100) < 70 {
                out.extend(self.heart_says(&h, "kind"));
                out.push(Stmt::Heart(format!("{} kind", h.id)));
            }
        }
        out.push(Stmt::Heart(format!("{} hub", h.id)));
        self.run(Rc::new(out));
        true
    }

    /// The first present of all, and the first evening: they come from them, whoever it is, and
    /// not out of a list of answers (data/script/intro2.ink).
    fn heart_first(&self, h: &HeartDef, here: bool) -> Option<String> {
        let s = self.save.hearts.get(&h.id)?;
        let is = |f: &str| self.save.var(f) != 0;
        if s.scene_day == self.today() || s.love != 0 {
            None
        } else if !is("taught_give") && s.know >= KNOWN && !givable(self).is_empty() {
            Some("give1".into())
        } else if !is("taught_hour") && s.know >= LIKES && here {
            Some("hour1".into())
        } else {
            None
        }
    }

    /// Run one of their scripts, and remember that it was.
    fn heart_play(&mut self, h: &HeartDef, what: &str) {
        let today = self.today();
        let play = self.db.scripts.get(&h.named(what)).cloned();
        if let Some(s) = self.save.hearts.get_mut(&h.id) {
            s.done.insert(what.to_string());
            if what.starts_with('d') {
                s.date = 0;
                s.dates += 1;
                s.date_day = today;
                warm(s, 7, today);
            } else if what != "want" {
                s.scene_day = today;
                warm(s, 3, today);
            }
        }
        if let Some(b) = play {
            self.run_in(b);
        }
    }

    /// Next, whether or not something runs already (`step_script` goes on with it).
    fn run_in(&mut self, b: Block) {
        match &mut self.vm {
            Some(vm) => vm.enter(b),
            None => self.run(b),
        }
    }

    /// What one can say to somebody one knows.
    fn heart_hub(&mut self, h: &HeartDef) {
        let Some(s) = self.save.hearts.get(&h.id).cloned() else { return };
        let id = &h.id;
        let own: Vec<Stmt> = self.db.npcs.get(&h.npc).and_then(|n| n.script.as_ref()).map_or(Vec::new(), |b| b.to_vec());
        // (What was seen to be done; or else one knows them well enough to think of it.)
        let is = |f: &str, know: i32| self.save.var(f) != 0 || s.know >= know || s.love > 0;
        let mut o = vec![opt("How are things?", does(format!("{id} talk")))];
        if is("taught_give", KNOWN + 8) {
            o.push(opt("I've got something for you.", does(format!("{id} gift"))));
        }
        o.push(opt(&h.business, own));
        if s.love != PARTED && s.know >= LIKES && is("taught_hour", CLOSE) {
            o.push(opt("Have you got an hour?", does(format!("{id} hour"))));
        }
        if s.know >= KNOWN + 8 && is("taught_court", LIKES) || s.love > 0 {
            o.push(opt("There's something I want to say.", does(format!("{id} say"))));
        }
        o.push(opt("See you.", Vec::new()));
        self.run_in(Rc::new(vec![Stmt::Choice(o)]));
    }

    /// `heart <who> <what>` in a script, and from the choices above.
    pub(crate) fn heart(&mut self, what: &str) {
        let w: Vec<&str> = what.split_whitespace().collect();
        let Some(h) = w.first().and_then(|id| self.db.hearts.get(*id).cloned()) else { return };
        let today = self.today();
        let num = w.get(2).and_then(|n| n.parse::<i32>().ok());
        let mut s = self.save.hearts.get(&h.id).cloned().unwrap_or_default();
        let set = |g: &mut Game, s: Heart| {
            g.save.hearts.insert(h.id.clone(), s);
        };
        let ent = self.map.ents.iter().position(|e| matches!(&e.kind, EntKind::Npc(i) if *i == h.npc) && self.ent_live(e));
        match w.get(1).copied().unwrap_or("") {
            "hub" => self.heart_hub(&h),
            "gift" => {
                self.mode = Mode::Gift(Box::new(Gift { who: h.id.clone(), page: 0 }));
                self.touch(Dirty::Screen);
            }
            // Something that comes up, once a day; else a word about nothing much.
            "topic" | "talk" => {
                let topic = if s.topics < TOPICS {
                    Some(format!("t{}", s.topics + 1))
                } else if s.love == WED && s.matters < MATTERS {
                    Some(format!("m{}", s.matters + 1))
                } else if s.know >= DEAR && s.love != PARTED && self.save.var(&format!("hrt_{}_want", h.id)) == 0 {
                    Some("want".to_string())
                } else {
                    None
                };
                match topic.filter(|_| s.topic_day != today && s.love != PARTED) {
                    Some(t) => {
                        s.topic_day = today;
                        warm(&mut s, 2, today);
                        if t.starts_with('t') {
                            s.topics += 1;
                        } else if t.starts_with('m') {
                            s.matters += 1;
                        }
                        set(self, s);
                        if let Some(b) = self.db.scripts.get(&h.named(&t)).cloned() {
                            self.run_in(b);
                        }
                    }
                    None => {
                        let said = if s.love == PARTED { self.heart_says(&h, "parted") } else { self.heart_line(&h.npc).map(|text| Stmt::Say { who: h.npc.clone(), text }).into_iter().collect() };
                        self.run_in(Rc::new(said));
                    }
                }
            }
            "hour" => {
                let mut o = Vec::new();
                if s.love >= SWEET && s.dates < 2 {
                    o.push(opt("Shall we go somewhere?", does(format!("{} go", h.id))));
                }
                if self.db.gamblers.contains_key(&format!("hrt_{}", h.id)) {
                    o.push(opt("A game of Blot?", vec![Stmt::Cards(format!("hrt_{}", h.id)), Stmt::Heart(format!("{} played", h.id))]));
                }
                if s.love == WED {
                    o.push(opt("Let's stay in tonight.", does(format!("{} eve", h.id))));
                }
                o.push(opt("Another time.", Vec::new()));
                self.run_in(Rc::new(vec![Stmt::Choice(o)]));
            }
            // An hour together does more than a present.
            "played" => {
                if s.play_day != today {
                    s.play_day = today;
                    warm(&mut s, 2, today);
                    set(self, s);
                }
            }
            "go" => {
                if s.date_day == today && s.dates > 0 {
                    let l = self.heart_says(&h, "later");
                    self.run_in(Rc::new(l));
                } else if self.within(&h) {
                    let d = format!("d{}", s.dates + 1);
                    self.heart_play(&h, &d);
                } else {
                    s.date = today;
                    set(self, s);
                    let l = self.heart_says(&h, "later");
                    self.run_in(Rc::new(l));
                }
            }
            "say" => {
                let mut o = Vec::new();
                let free = self.save.spouse.is_none();
                if free && matches!(s.love, 0 | FRIENDS | PARTED) {
                    o.push(opt("Would you go out with me?", does(format!("{} asked", h.id))));
                }
                if s.love == 0 && s.know >= LIKES || s.love == SWEET {
                    o.push(opt("I'd like us to be friends. Just friends.", does(format!("{} just", h.id))));
                }
                if free && s.love == SWEET {
                    o.push(opt("Will you marry me?", does(format!("{} marry", h.id))));
                }
                if s.love == PROMISED {
                    o.push(opt("Shall we do it today?", does(format!("{} today", h.id))));
                }
                if matches!(s.love, SWEET..=WED) {
                    o.push(opt("I don't think this is working.", does(format!("{} end", h.id))));
                }
                o.push(opt("Never mind.", Vec::new()));
                self.run_in(Rc::new(vec![Stmt::Choice(o)]));
            }
            "asked" => {
                let other = self.save.hearts.iter().find(|(k, o)| **k != h.id && matches!(o.love, SWEET | PROMISED)).map(|(k, _)| k.clone());
                if today < s.cool {
                    let l = self.heart_says(&h, "no");
                    self.run_in(Rc::new(l));
                } else if s.know < LIKES {
                    let l = self.heart_says(&h, "early");
                    self.run_in(Rc::new(l));
                } else if let Some(k) = other {
                    let name = self.db.hearts.get(&k).and_then(|o| self.db.npcs.get(&o.npc)).map_or(String::new(), |n| n.name.clone());
                    let mut l: Vec<Stmt> = self.heart_says(&h, "other");
                    for t in &mut l {
                        if let Stmt::Say { text, .. } = t {
                            *text = text.replace("{other}", &name);
                        }
                    }
                    let ask = Stmt::Heart(format!("{} ask", h.id));
                    l.push(Stmt::Choice(vec![opt("Not any more. I'll tell them so.", vec![Stmt::Heart(format!("{k} left")), ask.clone()]), opt("That? That's nothing.", vec![Stmt::Heart(format!("{} lie", h.id)), ask]), opt("You're right. I'm sorry.", Vec::new())]));
                    self.run_in(Rc::new(l));
                } else {
                    self.run_in(Rc::new(does(format!("{} ask", h.id))));
                }
            }
            "lie" => {
                s.lied = true;
                set(self, s);
            }
            "left" => {
                s.love = PARTED;
                s.cool = today + 7;
                s.know = (s.know - 15).max(0);
                set(self, s);
            }
            t @ ("ask" | "just" | "eve") => {
                if let Some(b) = self.db.scripts.get(&h.named(t)).cloned() {
                    self.run_in(b);
                }
            }
            "end" => {
                if let Some(b) = self.db.scripts.get(&h.named("part")).cloned() {
                    self.run_in(b);
                }
            }
            "today" => {
                if let Some(b) = self.db.scripts.get(&h.named("wed")).cloned() {
                    self.run_in(b);
                }
            }
            "marry" => {
                let ready = s.know >= MARRY && s.dates >= 2 && s.done.contains("5");
                let l = if self.save.count(SHADE) == 0 {
                    self.heart_says(&h, "noshade")
                } else if !ready || today < s.cool {
                    self.heart_says(&h, "notyet")
                } else {
                    vec![Stmt::Run(h.named("propose")), Stmt::Take(SHADE.into(), 1)]
                };
                self.run_in(Rc::new(l));
            }
            "sweet" if self.save.spouse.is_none() => {
                s.love = SWEET;
                set(self, s);
                self.save.tell(format!("You and {} are going out.", self.db.npcs.get(&h.npc).map_or("", |n| &n.name)));
            }
            "friends" => {
                s.love = FRIENDS;
                set(self, s);
            }
            "promise" if self.save.spouse.is_none() => {
                s.love = PROMISED;
                set(self, s);
                // One at a time.
                for (k, o) in self.save.hearts.iter_mut().filter(|(k, _)| **k != h.id) {
                    let _ = k;
                    if matches!(o.love, SWEET | PROMISED) {
                        o.love = PARTED;
                    }
                }
            }
            "wed" if self.save.spouse.is_none() => {
                s.love = WED;
                s.know = s.know.max(80);
                set(self, s);
                self.save.spouse = Some(h.npc.clone());
                self.save.tell(format!("You married {}.", self.db.npcs.get(&h.npc).map_or("", |n| &n.name)));
            }
            "part" => {
                s.love = PARTED;
                s.know = s.know.min(CLOSE + 6);
                s.cool = today + 7;
                set(self, s);
                if self.save.spouse.as_ref() == Some(&h.npc) {
                    self.save.spouse = None;
                }
            }
            "cool" => {
                s.cool = today + num.unwrap_or(2) as i64;
                set(self, s);
            }
            "kind" => self.heart_kind(&h),
            "fish" => {
                // The nearest place at the water.
                if self.fishing_spot().is_none() {
                    let me = (self.save.x, self.save.y);
                    let mut all: Vec<(i32, i32)> = (-8..=8).flat_map(|dy| (-8..=8).map(move |dx| (me.0 + dx, me.1 + dy))).filter(|p| self.on_same_page(me, *p) && self.can_walk(p.0, p.1)).collect();
                    all.sort_by_key(|p| ((p.0 - me.0).pow(2) + (p.1 - me.1).pow(2), p.0, p.1));
                    let near = |p: &(i32, i32)| [(0, -1), (1, 0), (-1, 0), (0, 1)].iter().any(|d| self.map.tile(p.0 + d.0, p.1 + d.1) == '~');
                    if let Some(p) = all.into_iter().find(near) {
                        (self.save.x, self.save.y) = p;
                    }
                }
                self.go_fishing();
            }
            "emote" => self.emote(ent, w.get(2).copied().unwrap_or("heart")),
            // Off to the place they like.
            "meet" => {
                let (map, (x, y)) = (h.haunt.0.clone(), h.haunt.1);
                set(self, s);
                self.mode = Mode::Field;
                self.heart_goto(&map, x, y);
                self.mark_whose("hrt_out", &h);
            }
            "feast" => {
                self.mark_whose("hrt_feast", &h);
                let (map, (x, y)) = h.wed.clone();
                self.mode = Mode::Field;
                self.heart_goto(&map, x, y);
                (self.save.x, self.save.y) = (x, y);
                self.save.dir = 3;
                if let Some(i) = self.map.ents.iter().position(|e| (e.x, e.y) == (x + 1, y) && e.sym == SYM) {
                    self.facing.insert(i, 2);
                }
            }
            "home" => {
                self.save.set("hrt_feast", 0);
                let (map, at) = (self.map.id.clone(), (self.save.x, self.save.y));
                self.mode = Mode::Field;
                self.heart_goto(&map, at.0, at.1);
                (self.save.x, self.save.y) = at;
            }
            "dance" => self.heart_dance(&h),
            "sleep" => {
                let db = self.db.clone();
                self.save.heal_all(&db);
                let env = self.env();
                let now = env.hour() * 60 + env.minute();
                self.save.clock_shift += (7 * 60 - now).rem_euclid(1440);
            }
            _ => {
                if let Some(n) = w.get(1).and_then(|n| n.parse::<i32>().ok()) {
                    warm(&mut s, n, today);
                    set(self, s);
                    if n > 1 || n < 0 {
                        self.emote(ent, if n < 0 { "dots" } else { "heart" });
                    }
                }
            }
        }
    }

    /// Stand beside a tile of a map, without what the place has to say to who comes in.
    fn heart_goto(&mut self, map: &str, x: i32, y: i32) {
        if !self.load_map(map) {
            return;
        }
        let spot = [(-1, 0), (1, 0), (0, 1), (0, -1), (0, 0)].into_iter().map(|(dx, dy)| (x + dx, y + dy)).find(|(a, b)| self.can_walk(*a, *b) && self.on_same_page((x, y), (*a, *b))).unwrap_or((x, y));
        (self.save.x, self.save.y) = spot;
        self.save.dir = super::facing(x - spot.0, y - spot.1);
        if let Some(i) = self.map.ents.iter().position(|e| (e.x, e.y) == (x, y) && e.sym == SYM) {
            self.facing.insert(i, super::facing(spot.0 - x, spot.1 - y));
        }
        self.page = (x.div_euclid(PAGE_W), y.div_euclid(PAGE_H));
        self.path.clear();
        self.goal = None;
        self.onward = None;
        self.quiet_steps = 6;
        self.upside_down = self.map.verso && self.save.settings.turn_reader;
        self.touch(Dirty::Full);
    }

    fn on_same_page(&self, a: (i32, i32), b: (i32, i32)) -> bool {
        (a.0.div_euclid(PAGE_W), a.1.div_euclid(PAGE_H)) == (b.0.div_euclid(PAGE_W), b.1.div_euclid(PAGE_H))
    }

    /// The two change places, slowly, and somebody hums.
    fn heart_dance(&mut self, h: &HeartDef) {
        let Some(i) = self.map.ents.iter().position(|e| self.ent_live(e) && matches!(&e.kind, EntKind::Npc(n) if *n == h.npc)) else { return };
        let (a, b) = ((self.save.x, self.save.y), (self.map.ents[i].x, self.map.ents[i].y));
        let long = 1400;
        self.slides.insert(None, (a, self.now_ms, long));
        self.slides.insert(Some(i), (b, self.now_ms, long));
        (self.save.x, self.save.y) = b;
        (self.map.ents[i].x, self.map.ents[i].y) = a;
        self.save.dir = super::facing(a.0 - b.0, a.1 - b.1);
        self.facing.insert(i, super::facing(b.0 - a.0, b.1 - a.1));
        let guests: Vec<usize> = (0..self.map.ents.len()).filter(|k| *k != i && self.map.ents[*k].sym == SYM).collect();
        for k in 0..3 {
            if let Some(g) = guests.get((self.save.steps as usize + k * 3 + b.0 as usize) % guests.len().max(1)) {
                self.emote(Some(*g), if k == 0 { "heart" } else { "note" });
            }
        }
        self.touch(Dirty::Some);
    }

    // ------------------------------------------------------------ gifts and kindnesses

    /// This is given to them.
    pub(crate) fn heart_given(&mut self, id: &str, item: &str) {
        let Some(h) = self.db.hearts.get(id).cloned() else { return };
        let today = self.today();
        let mut s = self.save.hearts.get(id).cloned().unwrap_or_default();
        let base = crate::db::item_parts(item).0;
        let any = |v: &[String]| v.iter().any(|i| i == item || *i == base);
        let theirs = self.save.taken.contains_key(&format!("{}:{item}", h.npc));
        let (key, worth) = if self.hot(item) > 0 {
            (if theirs { "robbed" } else { "hot" }, if theirs { -8 } else { -3 })
        } else if s.gift_day == today {
            ("again", 0)
        } else if any(&h.love) {
            ("love", if s.given.iter().any(|g| g == item) { 2 } else { 4 })
        } else if any(&h.dislike) {
            ("dislike", -2)
        } else if any(&h.like) {
            ("like", if s.given.iter().any(|g| g == item) { 1 } else { 2 })
        } else {
            ("meh", 0)
        };
        if !matches!(key, "again" | "hot") {
            self.save.give(item, -1);
            if theirs {
                self.cooled(item);
            }
            s.gift_day = today;
            s.given.push(item.to_string());
            let over = s.given.len().saturating_sub(12);
            s.given.drain(..over);
        }
        // Presents are nice. They are not what it is about.
        let room = (GIFTS - s.gifts).max(0);
        let worth = worth.min(room);
        if worth > 0 {
            s.gifts += worth;
        }
        warm(&mut s, worth, today);
        self.save.hearts.insert(id.to_string(), s);
        let ent = self.map.ents.iter().position(|e| matches!(&e.kind, EntKind::Npc(i) if *i == h.npc) && self.ent_live(e));
        self.emote(ent, match key {
            "love" => "heart",
            "like" => "note",
            "hot" | "robbed" => "anger",
            _ => "dots",
        });
        let l = self.heart_says(&h, key);
        self.run_in(Rc::new(l));
    }

    /// What they do for one they are close to: something from their work, a little to learn,
    /// and what only they can do.
    fn heart_kind(&mut self, h: &HeartDef) {
        let today = self.today();
        let level = self.save.lead_level();
        let db = self.db.clone();
        let Some(s) = self.save.hearts.get_mut(&h.id) else { return };
        s.kind_day = today;
        let item = h.gives.get(today.rem_euclid(h.gives.len().max(1) as i64) as usize).cloned();
        if let Some(i) = item.filter(|i| db.items.contains_key(i)) {
            self.pending.push_back(Stmt::Give(i, 1));
        }
        if !h.skill.is_empty() {
            self.practise(&h.skill, 6);
        }
        match h.knack.as_str() {
            // She has had a word with somebody about it.
            "law" => {
                if let Some((hold, gold)) = self.save.bounty.iter().filter(|b| *b.1 > 0).max_by_key(|b| *b.1).map(|(k, v)| (k.clone(), *v)) {
                    let less = (gold / 3).max(10).min(gold);
                    self.save.bounty.insert(hold.clone(), gold - less);
                    let name = super::folk::HOLDS.iter().find(|f| f.0 == hold).map_or("", |f| f.1);
                    self.pending.push_back(Stmt::Say { who: String::new(), text: format!("Your fine in {name} is {less} gold less.") });
                }
            }
            // He tells of a beast one has not beaten yet.
            "foes" => {
                let mut m: Vec<_> = db.monsters.values().filter(|m| !m.boss && !m.id.contains(':') && (m.level - level).abs() <= 6 && !self.save.seen.contains(&format!("scan.{}", m.id)) && self.save.beaten.get(&m.id).copied().unwrap_or(0) < 3).collect();
                m.sort_by_key(|m| (!self.save.beaten.contains_key(&m.id), (m.level - level).abs(), m.id.clone()));
                if let Some(m) = m.first() {
                    self.save.seen.insert(format!("scan.{}", m.id));
                    self.save.seen.insert(m.id.clone());
                    let weak = if m.weak.is_empty() { "I never found anything it minds.".to_string() } else { format!("It can't stand {}.", m.weak.join(" or ")) };
                    self.pending.push_back(Stmt::Say { who: h.npc.clone(), text: format!("{}. I've met one. {weak} Write that down.", m.name) });
                }
            }
            // He has drawn a bit of country one has not been to.
            "map" => {
                let known: Vec<(i32, i32)> = self.save.pages.iter().filter_map(|p| xy(&p.strip_prefix("recto:")?.replace(':', ","))).collect();
                let new = known.iter().flat_map(|(x, y)| [(x + 1, *y), (x - 1, *y), (*x, y + 1), (*x, y - 1)]).find(|p| p.0 >= 0 && p.1 >= 0 && !known.contains(p) && db.worlds.get("recto").is_some_and(|w| w.atlas.get(p.1 as usize).is_some_and(|r| (p.0 as usize) < r.len())));
                if let Some((x, y)) = new {
                    self.save.pages.insert(format!("recto:{x}:{y}"));
                    self.pending.push_back(Stmt::Say { who: String::new(), text: "Your map of the world has a new piece.".into() });
                }
            }
            "water" => self.save.heal_all(&db),
            _ => {}
        }
    }

    /// A job for this person was done.
    pub(crate) fn heart_deed(&mut self, npc: &str) {
        let today = self.today();
        if let Some(h) = self.heart_of(npc) {
            let s = self.save.hearts.entry(h.id.clone()).or_default();
            warm(s, 4, today);
        }
    }

    /// This person of the map is attacked.
    pub(crate) fn heart_hurt(&mut self, ent: usize) {
        let EntKind::Npc(npc) = &self.map.ents[ent].kind else { return };
        if let Some(h) = self.heart_of(npc) {
            let s = self.save.hearts.entry(h.id.clone()).or_default();
            s.know = (s.know - 40).max(0);
            s.hurt = true;
        }
    }

    pub fn debug_heart(&mut self, id: &str, know: i32, love: i32) {
        let npc = self.db.hearts.get(id).map(|h| h.npc.clone());
        let s = self.save.hearts.entry(id.to_string()).or_default();
        (s.know, s.love) = (know, love);
        s.topics = TOPICS;
        s.dates = if love >= SWEET { 2 } else { 0 };
        s.done.extend(["1", "2", "3", "4", "5"].map(String::from));
        if love == WED {
            self.save.spouse = npc;
        }
    }

    /// Do one of the things of [`Game::heart`] (`aldith feast`), or (`talk`) speak to them where
    /// they stand on this map, for pictures.
    pub fn debug_heart_do(&mut self, what: &str) {
        let (id, verb) = what.split_once(' ').unwrap_or((what, ""));
        if verb != "talk" {
            self.heart(what);
            if self.in_field() {
                self.step_script_if_running();
            }
            return;
        }
        let at = self.db.hearts.get(id).and_then(|h| self.map.ents.iter().find(|e| matches!(&e.kind, EntKind::Npc(i) if *i == h.npc) && self.ent_live(e))).map(|e| (e.x, e.y));
        if let Some((x, y)) = at {
            let spot = [(0, 1), (1, 0), (-1, 0), (0, -1)].into_iter().map(|(a, b)| (x + a, y + b)).find(|p| self.can_walk(p.0, p.1)).unwrap_or((x, y));
            self.debug_put(spot.0, spot.1);
            self.debug_act(x, y, "npc");
        }
    }

    #[cfg(test)]
    pub(crate) fn heart_first_of(&self, id: &str, here: bool) -> Option<String> {
        self.heart_first(&self.db.hearts[id].clone(), here)
    }

    /// How many have come because of the hero, for tests.
    #[cfg(test)]
    pub(crate) fn heart_guests(&self) -> usize {
        self.map.ents.iter().filter(|e| e.sym == SYM && self.ent_live(e)).count()
    }
}
