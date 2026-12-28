//! More for the scenes of `scene.rs`: what is for more than one, or for things.
//!
//! `scene fade NPC`: wiped off like `erase who`, but they leave nothing lying there.
//! `scene kneel NPC`: down on their knees (`rise`: up again). `scene emerge NPC 8,5`: up out of
//! the ground there. `scene sink NPC`: down into it, and away. `scene come NPC 6,4 NPC 8,4 ..`:
//! all at once; whom the map has too, but whose `if` does not hold, stays away.
//! `scene friends 6,8 10,8 8,9`: those who go with the leader step out and stand there
//! (`[npc party_<hero>]`); `scene friends in`: they come back.
//! `scene put SPRITE 8,3 2.5 [down]`: a picture stands there, so many tiles large (`down`: on its
//! side), and nothing one would bump into. `scene take SPRITE`. On a map: `P = prop SPRITE 2.5`.
//! `scene lay MAP 3,4 6x2 .`: these tiles become that, from the left.
//! `scene sky rain` (`snow`, `fog`, `clear`): what falls, until the map is entered again.
//! `scene colour`: a map that is `white = 1` gets its colours back, from the left.
//!
//! In all of them a place may be `~2,-1`: so far from the leader, or as near to that as one can stand.

use super::{pair, Game, Scene, What, GUEST};
use crate::db::EntKind;
use crate::game::sky::Weather;
use crate::game::{crime, Cell, Dirty, PAGE_W};
use crate::gfx::{Sprite, CLEAR};
use crate::world::Ent;
use std::collections::{BTreeMap, BTreeSet, VecDeque};
use std::rc::Rc;

/// The symbol of what is put there.
const PROP: u32 = super::SYM + 0x50;

pub(crate) enum More {
    /// Several at once, and whether they are away then.
    Troop(Vec<(usize, VecDeque<(i32, i32)>)>, bool),
    /// Out of the ground, or into it.
    Rise(String, bool),
    Lay(Vec<Vec<(i32, i32)>>, char),
    Colour,
}

#[derive(Default)]
pub(crate) struct Set {
    kneeling: BTreeSet<String>,
    /// So many eighths of them are in the ground.
    deep: BTreeMap<String, i32>,
    /// What of the map is white: from where, how large.
    white: Vec<(i32, i32, i32, i32)>,
    /// So many columns of the page have their colours again.
    pub(crate) colour: i32,
    pub(crate) sky: Option<Weather>,
    /// Who is wiped off next leaves nothing behind.
    pub(super) bare: bool,
}

/// What a prop is: its sprite, how large, and does it lie on its side?
pub(crate) fn prop(what: &str) -> Option<(&str, f32, bool)> {
    let mut w = what.strip_prefix(':')?.split(' ');
    Some((w.next()?, w.next().and_then(|s| s.parse().ok()).unwrap_or(1.0), w.next() == Some("down")))
}

pub(super) fn fits(w: &[&str]) -> bool {
    let size = |s: &str| s.parse::<f32>().is_ok_and(|s| (0.2..=8.0).contains(&s));
    let spot = |s: &str| pair(s, ',').is_some();
    match w {
        ["fade" | "kneel" | "sink" | "take", _] | ["friends", "in"] | ["colour"] | ["sky", "rain" | "snow" | "fog" | "clear"] => true,
        ["emerge" | "put", _, at] => spot(at),
        ["put", _, at, s] | ["put", _, at, s, "down"] => spot(at) && size(s),
        ["friends", at @ ..] => (1..=3).contains(&at.len()) && at.iter().all(|a| spot(a)),
        ["come", all @ ..] => all.len() > 2 && all.len() % 2 == 0 && all.chunks(2).all(|c| spot(c[1])),
        ["lay", _, at, s, ch] => spot(at) && pair(s, 'x').is_some_and(|s| s.0 > 0 && s.1 > 0) && ch.chars().count() == 1,
        _ => false,
    }
}

/// Whom it is about, and which pictures it needs (for the checker).
pub fn names(w: &str) -> (Vec<&str>, Option<&str>) {
    let w: Vec<&str> = w.split_whitespace().collect();
    match w.as_slice() {
        ["put" | "take", what, ..] => (Vec::new(), Some(what)),
        ["come", all @ ..] => (all.iter().step_by(2).copied().collect(), None),
        ["erase", "who", id, ..] => (vec![id], None),
        ["fade" | "kneel" | "sink" | "emerge" | "walk" | "leave" | "hide" | "fall" | "rise" | "face", id, ..] if *id != "hero" => (vec![id], None),
        _ => (Vec::new(), None),
    }
}

/// Only their upper part: so many eighths are in the ground.
fn sunk(s: &Sprite, n: i32) -> Rc<Sprite> {
    let off = (s.h * n / 8).clamp(0, s.h) * s.w;
    let mut px = vec![CLEAR; off as usize];
    px.extend_from_slice(&s.px[..(s.w * s.h - off) as usize]);
    Rc::new(Sprite { w: s.w, h: s.h, px })
}

/// As nobody has coloured it in.
pub(crate) fn whitened(s: &Sprite) -> Sprite {
    Sprite { w: s.w, h: s.h, px: s.px.iter().map(|p| if *p == CLEAR { CLEAR } else if *p <= 2 { 8 } else { 11 + p.saturating_sub(2) / 3 }).collect() }
}

impl Game {
    /// `~2,-1` as a place on the map.
    pub(super) fn absolute(&self, what: &str) -> String {
        let mut had: Vec<(i32, i32)> = Vec::new();
        let face = what.starts_with("face");
        let w: Vec<String> = what
            .split_whitespace()
            .map(|w| {
                let Some((dx, dy)) = w.strip_prefix('~').and_then(|r| pair(r, ',')) else { return w.to_string() };
                let (hx, hy) = (self.save.x, self.save.y);
                let want = (hx + dx, hy + dy);
                let near = |p: &(i32, i32)| (p.0 - want.0).pow(2) + (p.1 - want.1).pow(2);
                let mut spots: Vec<(i32, i32)> = (-4..=4).flat_map(|y| (-4..=4).map(move |x| (want.0 + x, want.1 + y))).filter(|p| *p != (hx, hy) && !had.contains(p) && self.seen(p.0, p.1) && self.can_walk(p.0, p.1)).collect();
                spots.sort_by_key(|p| (near(p), *p));
                let to = if face { want } else { spots.into_iter().take(30).find(|p| self.way_of((hx, hy), *p, None).is_some_and(|w| w.len() < 9)).unwrap_or(want) };
                had.push(to);
                format!("{},{}", to.0, to.1)
            })
            .collect();
        w.join(" ")
    }

    pub(super) fn scene_more(&mut self, w: &[&str]) {
        self.touch(Dirty::Some);
        match w {
            ["fade", id] => {
                self.staged.more.bare = true;
                self.scene(&format!("erase who {id}"));
                self.staged.more.bare &= matches!(self.mode, crate::game::Mode::Scene(_));
            }
            ["kneel", id] => drop(self.staged.more.kneeling.insert(id.to_string())),
            ["emerge", id, at] => {
                let Some(at) = pair(at, ',') else { return };
                self.guest(id, at);
                self.grow(id, true);
            }
            ["sink", id] => self.grow(id, false),
            ["put", what, at, how @ ..] => {
                let Some((x, y)) = pair(at, ',') else { return };
                let kind = EntKind::Thing(format!(":{what} {}", how.join(" ")));
                self.map.ents.push(Ent { sym: char::from_u32(PROP).unwrap_or('?'), x, y, kind, cond: None, nth: 0 });
            }
            // (Marked, not taken out: see `guest`.)
            ["take", what] => self.map.ents.iter_mut().filter(|e| e.sym as u32 == PROP && matches!(&e.kind, EntKind::Thing(t) if prop(t).is_some_and(|p| p.0 == *what))).for_each(|e| e.kind = EntKind::Mark),
            ["sky", what] => {
                self.staged.more.sky = Some(match *what {
                    "rain" => Weather::Rain,
                    "snow" => Weather::Snow,
                    "fog" => Weather::Fog,
                    _ => Weather::Clear,
                });
                self.touch(Dirty::Screen);
            }
            ["colour"] => {
                if self.auto_win || self.staged.more.white.is_empty() {
                    self.staged.more.colour = 999;
                } else {
                    self.play(Scene::of(What::More(More::Colour)));
                }
            }
            ["lay", map, at, size, ch] => {
                let (Some((x, y)), Some((w, h)), Some(ch)) = (pair(at, ','), pair(size, 'x'), ch.chars().next()) else { return };
                let step = w.div_euclid(5).max(1);
                let cols: Vec<Vec<(i32, i32)>> = (0..w).step_by(step as usize).map(|i| (i..(i + step).min(w)).flat_map(|i| (0..h).map(move |j| (x + i, y + j))).collect()).collect();
                if *map != self.map.id || self.auto_win || !self.seen(x, y) {
                    cols.iter().for_each(|c| self.lay(map, c, ch));
                } else {
                    self.play(Scene::of(What::More(More::Lay(cols, ch))));
                }
            }
            ["friends", "in"] => {
                let to = (self.save.x, self.save.y);
                let all = self.save.party.clone().iter().filter_map(|h| self.on_stage(&format!("party_{h}"))).map(|i| (i, to)).collect();
                self.troop(all, true);
            }
            ["friends", spots @ ..] => {
                let (from, db) = ((self.save.x, self.save.y), self.db.clone());
                let who: Vec<String> = self.save.party.iter().skip(1).map(|h| format!("party_{h}")).filter(|n| db.npcs.contains_key(n)).collect();
                let mut all = Vec::new();
                for (id, at) in who.iter().zip(spots.iter().filter_map(|s| pair(s, ','))) {
                    let i = self.on_stage(id).unwrap_or_else(|| self.guest(id, from));
                    all.push((i, at));
                }
                self.troop(all, false);
            }
            ["come", all @ ..] => {
                let mut who = Vec::new();
                for c in all.chunks(2) {
                    let (id, Some(to)) = (c[0], pair(c[1], ',')) else { continue };
                    let env = self.env();
                    if self.map.ents.iter().any(|e| matches!(&e.kind, EntKind::Npc(n) if n == id) && e.cond.as_ref().is_some_and(|c| !c.eval(&env))) {
                        continue;
                    }
                    who.push((id, to));
                }
                let mut troop = Vec::new();
                for (id, to) in who {
                    let from = self.ways_out(to).into_iter().next().map_or(to, |w| w.0);
                    troop.push((self.guest(id, from), to));
                }
                self.troop(troop, false);
            }
            _ => {}
        }
    }

    /// Somebody who stands here for this scene, and nowhere else on the map.
    fn guest(&mut self, id: &str, at: (i32, i32)) -> usize {
        self.staged.away.remove(id);
        self.staged.guests.insert(id.to_string());
        let sym = char::from_u32(GUEST + self.staged.guests.len() as u32).unwrap_or('?');
        // (Marked, not taken out: the places of the others in the list are in use.)
        for e in self.map.ents.iter_mut().filter(|e| (GUEST..GUEST + 64).contains(&(e.sym as u32)) && matches!(&e.kind, EntKind::Npc(n) if n == id)) {
            e.kind = EntKind::Mark;
        }
        self.map.ents.push(Ent { sym, x: at.0, y: at.1, kind: EntKind::Npc(id.to_string()), cond: None, nth: 0 });
        self.map.ents.len() - 1
    }

    /// All of them go there at the same time.
    fn troop(&mut self, all: Vec<(usize, (i32, i32))>, off: bool) {
        let mut ways = Vec::new();
        for (i, to) in all {
            let at = (self.map.ents[i].x, self.map.ents[i].y);
            let seen = !self.auto_win && (self.seen(at.0, at.1) || self.seen(to.0, to.1));
            match self.way_of(at, to, Some(i)).filter(|_| seen) {
                Some(way) => ways.push((i, way)),
                None => (self.map.ents[i].x, self.map.ents[i].y) = to,
            }
            if let (true, true, EntKind::Npc(id)) = (off, ways.last().is_none_or(|w| w.0 != i), self.map.ents[i].kind.clone()) {
                self.hide(&id);
            }
        }
        if !ways.is_empty() {
            self.play(Scene::of(What::More(More::Troop(ways, off))));
        }
    }

    fn grow(&mut self, id: &str, up: bool) {
        if self.auto_win || self.on_stage(id).is_none() {
            if !up {
                self.hide(id);
            }
            return;
        }
        self.staged.more.deep.insert(id.to_string(), if up { 8 } else { 0 });
        self.play(Scene::of(What::More(More::Rise(id.to_string(), up))));
    }

    fn lay(&mut self, map: &str, tiles: &[(i32, i32)], ch: char) {
        for &(x, y) in tiles {
            self.save.tiles.push((map.to_string(), x, y, ch));
            if map == self.map.id {
                self.map.set(x, y, ch);
            }
        }
        self.touch(Dirty::Some);
    }

    /// One beat of it; how many there are.
    pub(super) fn more_beat(&mut self, m: &mut More, k: &mut i32) -> i32 {
        match m {
            More::Troop(ways, off) => {
                if *k % 2 == 0 {
                    let mut on = false;
                    for (i, way) in ways.iter_mut() {
                        if let Some(p) = way.pop_front() {
                            self.pace(Some(*i), p);
                            on = true;
                        } else if let (true, EntKind::Npc(id)) = (*off, self.map.ents[*i].kind.clone()) {
                            self.hide(&id);
                        }
                    }
                    if !on {
                        *k = i32::MAX - 1;
                    }
                }
                i32::MAX
            }
            More::Rise(id, up) => {
                let id = id.clone();
                let n = if *up { 7 - *k } else { *k + 1 };
                if n <= 0 {
                    self.staged.more.deep.remove(&id);
                } else if n >= 8 {
                    self.hide(&id);
                    self.staged.more.deep.remove(&id);
                } else {
                    self.staged.more.deep.insert(id, n);
                }
                9
            }
            More::Lay(cols, ch) => {
                if let Some(c) = cols.get(*k as usize).cloned() {
                    let map = self.map.id.clone();
                    self.lay(&map, &c, *ch);
                }
                cols.len() as i32 + 1
            }
            More::Colour => {
                // Four goes, with a beat between.
                self.staged.more.colour = if *k < 6 { ((*k / 2 + 1) * PAGE_W + 3).div_euclid(4) } else { 999 };
                9
            }
        }
    }

    /// How somebody looks in a scene who kneels, or is half in the ground.
    pub(super) fn more_look(&self, id: &str, s: &Rc<Sprite>) -> Option<Rc<Sprite>> {
        match self.staged.more.deep.get(id) {
            Some(n) => Some(sunk(s, *n)),
            None => self.staged.more.kneeling.contains(id).then(|| crime::kneeling(s)),
        }
    }

    pub(super) fn more_rise(&mut self, id: &str) {
        self.staged.more.kneeling.remove(id);
    }

    /// A map is entered: what of it is white?
    pub(super) fn more_set(&mut self) {
        self.staged.more.white = self.db.maps.get(&self.map.id).map(|m| m.white.clone()).unwrap_or_default();
    }

    /// Has nobody coloured this in? (What a script has put on a white map has its colours.)
    pub(crate) fn white(&self, x: i32, y: i32) -> bool {
        let m = &self.staged.more;
        !m.white.is_empty()
            && (m.colour == 0 || x - self.page.0 * PAGE_W >= m.colour)
            && m.white.iter().any(|w| (w.0..w.0 + w.2).contains(&x) && (w.1..w.1 + w.3).contains(&y))
            && !self.save.tiles.iter().any(|t| (t.1, t.2) == (x, y) && t.3 != '%' && t.0 == self.map.id)
    }

    /// A place on Mount Colophon that is only drawn: no night falls there.
    pub(crate) fn drawn(&self) -> bool {
        self.on_the_mountain() || self.staged.more.colour == 0 && self.staged.more.white.first().is_some_and(|w| w.0 < 0)
    }

    pub(crate) fn whiten(&self, x: i32, y: i32, mut c: Cell) -> Cell {
        if self.white(x, y) {
            c.each(&mut |s| self.made.borrow_mut().white(s));
        }
        c
    }
}
