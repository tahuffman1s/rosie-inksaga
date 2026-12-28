//! Picking pockets: a game of nerve. One sees what the other is doing and reaches a little
//! deeper, waits, or pulls the hand back. What they do while the hand is on its way may
//! already be something else.

use super::crime::Crime;
use super::lock::{fits, listed, seed_of, short, upper};
use super::stage::Act;
use super::{Dirty, Game, Input, Mode, PANEL};
use crate::data::Block;
use crate::db::EntKind;
use crate::gfx::{self, rect, Blit};
use rosie_app::rosie_ui::text::Align;

/// What people do meanwhile (`[habit x]`, data/db/pockets.db).
pub struct Habit {
    pub who: Vec<String>,
    /// By [`Does`]: busy, idle, quiet, look.
    pub lines: [Vec<String>; 4],
    pub caught: Vec<String>,
    pub gone: Vec<String>,
}

impl Habit {
    pub fn read(b: &Block) -> Habit {
        let all = |k: &str| b.all(k).map(|s| s.to_string()).collect::<Vec<_>>();
        Habit { who: b.get("who").unwrap_or("").split_whitespace().map(|s| s.to_string()).collect(), lines: [all("busy"), all("idle"), all("quiet"), all("look")], caught: all("caught"), gone: all("gone") }
    }
}

#[derive(Clone, Copy, Debug, PartialEq)]
pub(crate) enum Does {
    Busy,
    Idle,
    Quiet,
    Looks,
}

struct Thing {
    /// An item, or `gold`.
    id: String,
    n: i32,
    deep: i32,
    icon: String,
    /// Where in the pocket it is, 0 to 100 across.
    at: i32,
}

pub(crate) struct Pocket {
    ent: usize,
    npc: String,
    name: String,
    face: Option<String>,
    habit: usize,
    things: Vec<Thing>,
    aim: usize,
    /// How deep the hand is; 0: it is out.
    hand: i32,
    pub notice: i32,
    hard: i32,
    does: Does,
    note: String,
    /// So many turns until they have to go.
    left: i32,
    got: Vec<String>,
    talks: u64,
}

pub(crate) const FULL: i32 = 100;
const DEEP: i32 = 4;
/// So many days somebody keeps an eye on who had a hand in their pocket. (A day is short.)
const WARY: i64 = 3;

/// What the hand risks: their level against the leader's, and what they do for a living.
pub(crate) fn hardness(over: i32, guard: bool, child: bool, skill: i32, night: bool, sneak: bool) -> i32 {
    let mut d = 14 + over.clamp(-10, 14) - skill * 7 / 10;
    if guard {
        d += 19;
    }
    if child {
        d -= 8;
    }
    if night {
        d -= 4;
    }
    if sneak {
        d -= 10;
    }
    d.clamp(0, 45)
}

impl Game {
    /// What somebody has on them now: their sheet without what was taken from them, and the
    /// key to their strongbox. Gold is `gold`.
    pub(crate) fn belongings(&self, ent: usize) -> Vec<(String, i32)> {
        let Some((id, sheet)) = self.sheet_of(ent) else { return Vec::new() };
        let small = self.is_any(ent, &["child".to_string()]);
        // An animal has none, and nobody robs a friend.
        if sheet.spared && !small {
            return Vec::new();
        }
        let mut out: Vec<(String, i32)> = sheet.items;
        if small {
            out.retain(|i| matches!(i.0.as_str(), "straw_button" | "crow_feather"));
            if out.is_empty() {
                out.push((["straw_button", "crow_feather"][seed_of(&id) as usize % 2].into(), 1));
            }
        } else if sheet.gold > 0 && !self.is_any(ent, &["animal".to_string()]) {
            out.push(("gold".into(), sheet.gold));
        }
        if self.coffer().is_some() && self.coffer_owner().is_some_and(|o| o.0 == id) {
            out.push((format!("key_{}", self.map.id), 1));
        }
        let id = self.grave(&id);
        out.retain(|i| !self.save.taken.contains_key(&format!("{id}:{}", i.0)));
        out
    }

    /// Did this one catch the leader at something not long ago?
    pub(crate) fn wary(&self, npc: &str) -> bool {
        self.save.taken.get(&format!("wary:{}", self.grave(npc))).is_some_and(|d| self.today() < d + WARY)
    }

    /// For pictures: into the pocket of this person of the map.
    pub fn debug_pocket(&mut self, npc: &str) {
        self.mode = Mode::Field;
        if let Some(i) = self.map.ents.iter().position(|e| matches!(&e.kind, EntKind::Npc(n) if n == npc)) {
            let (x, y) = (self.map.ents[i].x, self.map.ents[i].y);
            if let Some((dx, dy)) = [(0, 1), (1, 0), (-1, 0), (0, -1)].into_iter().find(|d| self.can_walk(x + d.0, y + d.1)) {
                self.debug_put(x + dx, y + dy);
                self.save.dir = super::facing(-dx, -dy);
            }
            start(self, i);
        }
    }
}

/// The leader has a hand near somebody's pocket.
pub(crate) fn start(g: &mut Game, ent: usize) {
    let Some((npc, sheet)) = g.sheet_of(ent) else { return };
    let db = g.db.clone();
    let Some(def) = db.npcs.get(&npc) else { return };
    let name = short(&def.name);
    g.hush();
    if g.is_any(ent, &["animal".to_string()]) {
        g.say("", &format!("{} has no pockets.", upper(&name)));
        return;
    }
    if g.wary(&npc) {
        g.say("", &format!("{} keeps one hand on the pocket and both eyes on you.", upper(&name)));
        return;
    }
    let has = g.belongings(ent);
    if has.is_empty() {
        g.say("", &format!("{}'s pockets are empty.", upper(&name)));
        return;
    }
    let child = g.is_any(ent, &["child".to_string()]);
    let over = sheet.level - g.save.lead_level();
    let night = !(6..20).contains(&g.env().hour());
    let hard = hardness(over, g.is_guard(ent), child, g.skill("hands"), night, g.save.sneak);
    let n = has.len() as i32;
    let things = has
        .into_iter()
        .enumerate()
        .map(|(k, (id, n1))| {
            let seed = seed_of(&format!("{npc}{id}"));
            let key = id.starts_with("key_");
            // The top one can be had without much; a key sits at the bottom.
            let deep = if key { DEEP } else if child { 1 + (seed % 2) as i32 } else if k == 0 { 2 } else { 2 + (seed % 2) as i32 };
            let icon = if id == "gold" { "icon.coin".to_string() } else { db.items.get(&id).map_or("icon.loot".into(), super::menu::icon_of) };
            Thing { id, n: n1, deep, icon, at: (100 * (2 * k as i32 + 1)) / (2 * n) }
        })
        .collect();
    let habit = db.habits.iter().position(|h| fits(&def.sprite, &h.who)).unwrap_or(0);
    let face = Some(def.face.clone()).filter(|f| g.sprites.has(f)).or_else(|| g.face_of(&def.name));
    let left = 13 + g.save.rand(5);
    let mut p = Pocket { ent, npc, name, face, habit, things, aim: 0, hand: 0, notice: 0, hard, does: Does::Busy, note: String::new(), left, got: Vec::new(), talks: 0 };
    tell(g, &mut p);
    g.mode = Mode::Pocket(Box::new(p));
    g.touch(Dirty::Some);
}

/// What they do now, in words.
fn tell(g: &mut Game, p: &mut Pocket) {
    let db = g.db.clone();
    let Some(h) = db.habits.get(p.habit) else { return };
    let lines = &h.lines[p.does as usize];
    // Not the same thing twice running.
    let mut k = g.save.rand(lines.len().max(1) as i32) as usize;
    if lines.len() > 1 && line(lines, k, &p.name) == p.note {
        k = (k + 1) % lines.len();
    }
    p.note = line(lines, k, &p.name);
    p.talks = if p.does == Does::Busy { g.now_ms + 2600 } else { 0 };
}

fn line(lines: &[String], k: usize, name: &str) -> String {
    upper(&lines.get(k).map_or(String::new(), |l| l.replace("{n}", name))).replace(". the ", ". The ")
}

/// What somebody does after what they did.
pub(crate) fn next(was: Does, hard: i32, notice: i32, r: i32) -> Does {
    // Who has noticed something listens more.
    let wary = hard / 3 + notice / 8;
    let (busy, idle, quiet) = match was {
        Does::Busy => (60 - wary, 24, 14 + wary),
        Does::Idle => (52 - wary, 22, 20 + wary / 2),
        Does::Quiet => (34 - wary / 2, 18, 12),
        Does::Looks => (56 - wary, 24, 14),
    };
    match r {
        _ if r < busy => Does::Busy,
        _ if r < busy + idle => Does::Idle,
        _ if r < busy + idle + quiet => Does::Quiet,
        _ => Does::Looks,
    }
}

/// What is noticed of a hand that goes deeper (0), waits (1) or comes out (2), while they do that.
pub(crate) fn noticed(what: usize, does: Does, hard: i32, inside: bool) -> i32 {
    match (what, does) {
        (0, Does::Busy) => 2 + hard / 4,
        (0, Does::Idle) => 14 + hard * 2 / 3,
        (0, Does::Quiet) => 84 + hard,
        (0, Does::Looks) => 90 + hard,
        (1, Does::Busy) => if inside { -5 } else { -12 },
        (1, Does::Idle) => if inside { 2 } else { -7 },
        (1, Does::Quiet) => if inside { 7 + hard / 4 } else { -2 },
        (1, Does::Looks) => if inside { 26 + hard / 2 } else { 0 },
        (_, Does::Quiet) => 4,
        (_, Does::Looks) => 9 + hard / 4,
        _ => -2,
    }
}

fn turn(g: &mut Game, p: &mut Pocket, what: usize) {
    // While the hand moves they may stop what they were doing.
    let slip = g.save.rand(100) < 5 + p.hard * 11 / 20;
    let does = match p.does {
        Does::Busy | Does::Idle if slip => Does::Quiet,
        Does::Quiet if slip => Does::Looks,
        d => d,
    };
    p.notice = (p.notice + noticed(what, does, p.hard, p.hand > 0)).max(0);
    p.left -= 1;
    let mut got = None;
    match what {
        0 if p.notice < FULL => {
            p.hand += 1;
            if p.hand >= p.things[p.aim].deep {
                got = Some(p.things.remove(p.aim));
                p.hand = 0;
                p.aim = 0;
            }
        }
        2 => p.hand = 0,
        _ => {}
    }
    p.does = if slip { does } else { next(p.does, p.hard, p.notice, g.save.rand(100)) };
    tell(g, p);
    if let Some(t) = got {
        let today = g.today();
        g.save.taken.insert(format!("{}:{}", g.grave(&p.npc), t.id), today);
        let name = if t.id == "gold" {
            g.save.gold += t.n;
            format!("{} gold", t.n)
        } else {
            g.save.give(&t.id, t.n);
            *g.save.stolen.entry(t.id.clone()).or_insert(0) += t.n;
            g.db.items.get(&t.id).map_or(t.id.clone(), |i| i.name.clone())
        };
        g.practise("hands", 3);
        g.toast = Some((format!("{name}."), 10));
        p.got.push(name);
    }
}

/// They have felt it.
fn caught(g: &mut Game, p: &Pocket) {
    let today = g.today();
    g.save.taken.insert(format!("wary:{}", g.grave(&p.npc)), today);
    if let Some(e) = g.map.ents.get(p.ent) {
        let to = super::facing(g.save.x - e.x, g.save.y - e.y);
        g.facing.insert(p.ent, to);
    }
    g.practise("hands", 1);
    g.touch(Dirty::Screen);
    g.caught(Crime::Pocket, p.ent);
    let db = g.db.clone();
    let lines = db.habits.get(p.habit).map(|h| h.caught.clone()).unwrap_or_default();
    let k = g.save.rand(lines.len().max(1) as i32) as usize;
    g.say(&p.npc, lines.get(k).map_or("Hey!", |l| l.as_str()));
}

/// The hand is out and one goes one's way.
fn leave(g: &mut Game, p: &Pocket, sent: bool) {
    let db = g.db.clone();
    let gone = db.habits.get(p.habit).map(|h| h.gone.clone()).unwrap_or_default();
    g.touch(Dirty::Screen);
    let mut text = if sent { format!("{} has things to do and walks off.", upper(&p.name)) } else { String::new() };
    if !p.got.is_empty() {
        text = format!("You have {}.", listed(&p.got));
        if !gone.is_empty() {
            text = format!("{text}\n{}", line(&gone, g.save.rand(gone.len() as i32) as usize, &p.name));
        }
    }
    if text.is_empty() {
        g.write_save();
    } else {
        g.say("", &text);
    }
}

pub(crate) fn input(g: &mut Game, input: Input, hit: Option<u32>) {
    let Mode::Pocket(mut p) = std::mem::replace(&mut g.mode, Mode::Field) else { return };
    match (&input, hit) {
        (_, Some(id @ 760..=769)) if p.hand == 0 && ((id - 760) as usize) < p.things.len() => {
            p.aim = (id - 760) as usize;
            g.touch(Dirty::Some);
        }
        (_, Some(753)) | (Input::Back, _) if p.hand == 0 => {
            leave(g, &p, false);
            return;
        }
        (_, Some(751..=753)) | (Input::Back, _) => {
            let what = hit.map_or(2, |h| (h - 751) as usize);
            g.touch(Dirty::Some);
            turn(g, &mut p, what);
            if p.notice >= FULL {
                caught(g, &p);
                return;
            }
            if p.things.is_empty() || p.left <= 0 {
                leave(g, &p, p.left <= 0);
                return;
            }
        }
        _ => {}
    }
    g.mode = Mode::Pocket(p);
}

impl Pocket {
    /// Does time pass for it (does it want ticks, about seven a second)?
    pub fn waits(&self) -> bool {
        false
    }

    /// What a careful hand does (a button), and what has been had so far.
    #[cfg(test)]
    pub fn sensible(&self) -> (u32, usize) {
        let what = match self.does {
            _ if !self.got.is_empty() => 753,
            Does::Busy => 751,
            Does::Idle if self.notice < 25 && self.hand > 0 => 751,
            Does::Looks if self.hand > 0 => 753,
            _ => 752,
        };
        (what, self.got.len())
    }
    /// The one that is nearest the top.
    #[cfg(test)]
    pub fn easiest(&self) -> u32 {
        760 + (0..self.things.len()).min_by_key(|i| self.things[*i].deep).unwrap_or(0) as u32
    }
}

pub(crate) fn paint(g: &mut Game, p: &Pocket) {
    g.paint_view();
    g.paint_status();
    gfx::window(&mut g.canvas, PANEL);
    let (x, y, w) = (PANEL.x + 34, PANEL.y + 28, PANEL.w as i32 - 68);
    // Who it is, what they are doing, and how much they have felt of it.
    let mut tx = x;
    if let Some(f) = &p.face {
        g.portrait(f, x, y + 4, 3, false, p.talks, 0);
        tx = x + 118;
    }
    gfx::text_in(&mut g.canvas, &mut g.text, &p.note, &gfx::STORY, rect(tx, y, x + w - 210 - tx, 112), Align::Left, Some(3));
    g.icon("icon.eye", x + w - 188, y + 2, 3, if p.does == Does::Looks { Act::Bob { phase: 0, every: 300 } } else { Act::Still });
    g.live_bar("pocket", rect(x + w - 134, y + 16, 134, 22), p.notice.min(FULL), FULL, 0);
    // The pocket, cut open: what is in it are shapes to the fingers.
    let (py, ph) = (y + 122, 158);
    let step = (ph - 34) / DEEP;
    let c = &mut g.canvas;
    c.fill_rect(rect(x, py + 8, w, ph - 8), 0);
    c.fill_rect(rect(x + 5, py + 8, w - 10, ph - 13), 221);
    c.fill_rect(rect(x - 6, py, w + 12, 12), 0);
    c.fill_rect(rect(x - 3, py + 3, w + 6, 6), 255);
    for k in 0..(w - 36) / 18 {
        c.fill_rect(rect(x + 18 + k * 18, py + ph - 14, 10, 3), 0);
    }
    for k in 0..(ph - 40) / 18 {
        c.fill_rect(rect(x + 12, py + 20 + k * 18, 3, 10), 0);
        c.fill_rect(rect(x + w - 15, py + 20 + k * 18, 3, 10), 0);
    }
    for (i, t) in p.things.iter().enumerate() {
        let cx = x + 60 + (w - 120) * t.at / 100;
        let ty = py + 12 + t.deep * step - 26;
        let on = i == p.aim;
        g.sprite(&t.icon, cx - 24, ty, 3, Blit { shade: true, ..Default::default() });
        if on {
            let reach = py - 30 + p.hand * step;
            // The sleeve, and the hand at the end of it.
            if p.hand > 0 {
                g.canvas.fill_rect(rect(cx - 13, py - 14, 26, reach + 20 - (py - 14)), 0);
                g.canvas.fill_rect(rect(cx - 9, py - 14, 18, reach + 20 - (py - 14)), 119);
            }
            g.icon("icon.reach", cx - 24, reach, 3, Act::Still);
        }
        if p.hand == 0 {
            g.hit(rect(cx - 56, py, 112, ph), 760 + i as u32);
        }
    }
    let third = (w + 14) / 3;
    for (i, label) in ["Reach", "Wait", if p.hand > 0 { "Pull back" } else { "Walk away" }].into_iter().enumerate() {
        g.button(rect(x + i as i32 * third, PANEL.y + 322, third - 14, 80), label, 751 + i as u32, false, false);
    }
}
