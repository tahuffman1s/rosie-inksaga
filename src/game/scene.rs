//! What a tale shows and does not only tell: something is wiped off the page while one looks
//! on, a fire spreads across a lane. `scene <what>` in a script; it goes on when that is done.
//!
//! `scene erase <map> 24,5 2x2 [quill]`: these tiles go white (`%`), the thing on them first.
//! `scene erase who <npc> [quill]`: that person; `gone.<npc>` is then 1, and what they put
//! down stays (a lantern). `scene fire 19,8 9`: so many flames in a row. `scene out`: they go out.
//! `scene walk NPC 12,4`, `scene hero 12,4`: on foot, and the tale goes on when they are there.
//! `scene come NPC 12,4`: in from the nearest door or edge of the page, also who is not on this
//! map. `scene leave NPC`: off to it, and away until the map is entered again. `scene hide NPC`:
//! away at once. `scene fall NPC`: down, and there they lie. `scene rise NPC`. `scene face NPC 12,4`
//! (or `hero`): to look there. `scene shake`. `scene water MAP 3,4 6x2`: it runs in from the left.
//! `scene lamps off` (or `on`): every lamp and window of the map. `scene look 20,4`: that page is
//! shown until the script ends. `scene wait 6`: so many beats.
//! `scene put NPC 12,4`: there at once (a vision, a beast that was there all the time).
//! `scene leap NPC 12,4` (or `hero`): in one jump, over whatever lies between.
//! `scene visit MAP A`: off to another place, without what happens there when one comes on
//! foot; `scene back`: where one stood when the script began.
//! `scene foes 8,5 blot blot`: monsters stand there in a row, until `scene foes`.
//! A place may be `@3` or `@3,-1`: so many tiles ahead of the leader (and to the right).
//! `set down.NPC`: they lie on the ground for good.

use super::stage::{Act, Actor};
use super::{diorama, facing, hash, Dirty, Game, Input, Mode, FOOT, PAGE_H, PAGE_W, PANEL, PERSON, VIEW};
use crate::db::EntKind;
use crate::gfx::{self, Blit, Sprite, CLEAR};
use crate::world::{self, Ent};
use std::collections::{BTreeSet, VecDeque};
use rosie_app::rosie_platform::Rect;
use std::rc::Rc;

/// The symbols of what is put on the map here.
const SYM: u32 = 0xEB00;
/// And of those who come in.
const GUEST: u32 = SYM + 0x80;
/// And of monsters that stand about before they are fought.
const FOE: u32 = SYM + 0x100;
/// A leap takes so long: by this the stage knows it from a step.
pub(crate) const LEAP: u64 = 562;
/// So many beats until all of it is white, and then a few to look at it.
const WIPE: i32 = 12;
const HOLD: i32 = 3;

enum What {
    Tiles(Vec<(i32, i32)>),
    Who(usize),
    Fire(Vec<(i32, i32)>),
    /// Somebody (or, `None`, the leader) on foot; `off`: and then they are away.
    Walk { who: Option<usize>, path: VecDeque<(i32, i32)>, off: bool },
    Fall(String),
    Leap,
    Shake,
    /// Column by column.
    Water(Vec<Vec<(i32, i32)>>),
    Wait(i32),
}

/// What of a scene lasts until the map is entered anew.
#[derive(Default)]
pub(crate) struct Staged {
    /// Who is not here any more, and who lies on the ground.
    away: BTreeSet<String>,
    fallen: BTreeSet<String>,
    /// Who came in and is not one of the map's own (or stands in for the one who is).
    guests: BTreeSet<String>,
    /// The lamps are out; and that is why it is dark in this room.
    dark: bool,
    dim: bool,
    /// On a visit: nothing begins because a map is entered.
    pub visit: bool,
    /// The view is this much out of its place.
    pub jolt: i32,
    /// The page that is shown is not the one the leader is on.
    pub looks: bool,
}

/// Someone who lies on the ground: their picture on its side, in the lower half of its tile.
fn laid(s: &Sprite) -> Rc<Sprite> {
    let (w, h) = (s.w, s.h);
    let mut px = vec![CLEAR; s.px.len()];
    for y in 0..h {
        for x in 0..w {
            // The head to the left; four rows are kept for the ground before them.
            let to = (y, w - 1 - x + h / 8);
            if to.1 < h && to.0 < w {
                px[(to.1 * w + to.0) as usize] = s.px[(y * w + x) as usize];
            }
        }
    }
    Rc::new(Sprite { w, h, px })
}

impl Scene {
    fn of(what: What) -> Scene {
        Scene { what, k: 0, quill: false, area: Rect::new(0, 0, 0, 0), mask: Vec::new() }
    }
}

pub(crate) struct Scene {
    what: What,
    k: i32,
    quill: bool,
    /// What is wiped away: where it is on the screen, and which dots of that are its own.
    area: Rect,
    mask: Vec<bool>,
}

fn pair(s: &str, by: char) -> Option<(i32, i32)> {
    let (a, b) = s.split_once(by)?;
    Some((a.trim().parse().ok()?, b.trim().parse().ok()?))
}

/// Is this a place on the page: `12,4`, or `@3,-1` from the leader?
fn place(s: &str) -> bool {
    match s.strip_prefix('@') {
        Some(s) => s.parse::<i32>().is_ok() || pair(s, ',').is_some(),
        None => pair(s, ',').is_some(),
    }
}

/// Is this a scene that can be played? (For the script reader.)
pub fn fits(w: &[&str]) -> bool {
    match w {
        ["erase", "who", _] | ["erase", "who", _, "quill"] => true,
        ["erase", _, at, size] | ["erase", _, at, size, "quill"] => pair(at, ',').is_some() && pair(size, 'x').is_some(),
        ["fire", at, n] => pair(at, ',').is_some() && n.parse::<i32>().is_ok(),
        ["out"] | ["shake"] | ["back"] => true,
        ["visit", _, _] | ["foes"] => true,
        ["foes", at, _, ..] => place(at),
        ["walk" | "come" | "put" | "leap" | "face", _, at] | ["hero", at] => place(at),
        ["look", at] => pair(at, ',').is_some(),
        ["leave" | "hide" | "fall" | "rise", _] => true,
        ["water", _, at, size] => pair(at, ',').is_some() && pair(size, 'x').is_some_and(|s| s.0 > 0 && s.1 > 0),
        ["lamps", "on" | "off"] => true,
        ["wait", n] => n.parse::<i32>().is_ok_and(|n| (1..=30).contains(&n)),
        _ => false,
    }
}

impl Game {
    pub(crate) fn scene(&mut self, what: &str) {
        let w: Vec<&str> = what.split_whitespace().collect();
        let quill = w.last() == Some(&"quill");
        match w.as_slice() {
            ["erase", "who", id, ..] => {
                let Some(i) = self.map.ents.iter().position(|e| matches!(&e.kind, EntKind::Npc(n) if n == id) && self.ent_live(e)) else {
                    self.save.set(&format!("gone.{id}"), 1);
                    return;
                };
                let e = &self.map.ents[i];
                let (u, v) = ((e.x - self.page.0 * PAGE_W) as f32 + 0.5, (e.y - self.page.1 * PAGE_H) as f32 + FOOT);
                let r = self.stage.dio.cam.standing(u, v, PERSON);
                let spr = self.db.npcs.get(*id).and_then(|n| self.sprites.get(&format!("{}.d", n.sprite)).or_else(|| self.sprites.get(&n.sprite)).cloned());
                let Some(spr) = spr.filter(|_| !self.auto_win && self.seen(e.x, e.y)) else { return self.erased(&What::Who(i)) };
                let mask = (0..r.h as i32 * r.w as i32).map(|o| spr.px[((o / r.w as i32 * spr.h / r.h as i32) * spr.w + o % r.w as i32 * spr.w / r.w as i32) as usize] != CLEAR).collect();
                self.play(Scene { what: What::Who(i), k: 0, quill, area: Rect::new(r.x + VIEW.x, r.y + VIEW.y, r.w, r.h), mask });
            }
            ["erase", map, at, size, ..] => {
                let (Some((x, y)), Some((w, h))) = (pair(at, ','), pair(size, 'x')) else { return };
                let spots: Vec<(i32, i32)> = (0..w * h).map(|i| (x + i % w, y + i / w)).collect();
                if *map != self.map.id {
                    self.save.tiles.extend(spots.iter().map(|p| (map.to_string(), p.0, p.1, '%')));
                    return;
                }
                // The dots of the picture that belong to these tiles, and to what stands there.
                let ids: Vec<u32> = spots.iter().map(|p| diorama::id(p.0, p.1)).collect();
                let (vw, high) = (diorama::VW, VIEW.h as i32);
                let own: Vec<i32> = (0..vw * high).filter(|o| self.stage.dio.owner.get(*o as usize).is_some_and(|w| ids.contains(w))).collect();
                if self.auto_win || own.len() < 60 {
                    return self.erased(&What::Tiles(spots));
                }
                let (x0, x1) = (own.iter().map(|o| o % vw).min().unwrap_or(0), own.iter().map(|o| o % vw).max().unwrap_or(0) + 1);
                let (y0, y1) = (own[0] / vw, own[own.len() - 1] / vw + 1);
                let mut mask = vec![false; ((x1 - x0) * (y1 - y0)) as usize];
                own.iter().for_each(|o| mask[((o / vw - y0) * (x1 - x0) + o % vw - x0) as usize] = true);
                self.play(Scene { what: What::Tiles(spots), k: 0, quill, area: Rect::new(VIEW.x + x0, VIEW.y + y0, (x1 - x0) as u32, (y1 - y0) as u32), mask });
            }
            ["fire", at, n] => {
                let (Some((x, y)), Ok(n)) = (pair(at, ','), n.parse::<i32>()) else { return };
                if !self.auto_win {
                    self.play(Scene { what: What::Fire((0..n).map(|i| (x + i, y)).collect()), k: 0, quill: false, area: Rect::new(0, 0, 0, 0), mask: Vec::new() });
                }
            }
            ["visit", map, at] => {
                self.staged.visit = true;
                self.go(map, at);
                self.staged.visit = false;
            }
            ["back"] => {
                let Some((map, x, y, dir)) = self.began() else { return };
                self.staged.visit = true;
                self.go(&map, &format!("{x},{y}"));
                self.staged.visit = false;
                self.save.dir = dir;
            }
            ["foes", who @ ..] => {
                self.map.ents.retain(|e| !(FOE..FOE + 16).contains(&(e.sym as u32)));
                self.touch(Dirty::Some);
                let Some(to) = who.first().and_then(|at| self.place(at, true)) else { return };
                for (k, id) in who[1..].iter().enumerate().take(16) {
                    let (Some((x, y)), Some(sym)) = (self.free_near(to), char::from_u32(FOE + k as u32)) else { return };
                    self.map.ents.push(Ent { sym, x, y, kind: EntKind::Npc(id.to_string()), cond: None, nth: 0 });
                }
            }
            ["put", id, at] => {
                let Some(to) = self.place(at, true) else { return };
                self.bring(id, to);
                self.touch(Dirty::Some);
            }
            ["leap", id, at] => {
                let Some(to) = self.place(at, false) else { return };
                let who = if *id == "hero" { None } else { self.on_stage(id) };
                if who.is_none() && *id != "hero" {
                    return;
                }
                if self.auto_win {
                    match who {
                        Some(i) => (self.map.ents[i].x, self.map.ents[i].y) = to,
                        None => (self.save.x, self.save.y) = to,
                    }
                    return;
                }
                self.pace(who, to, LEAP);
                self.play(Scene::of(What::Leap));
            }
            ["hero", at] => {
                let Some(to) = self.place(at, true) else { return };
                let way = self.way_of((self.save.x, self.save.y), to, None);
                match way.filter(|w| !self.auto_win && !w.is_empty()) {
                    Some(path) => self.play(Scene::of(What::Walk { who: None, path, off: false })),
                    None => (self.save.x, self.save.y) = to,
                }
                self.touch(Dirty::Some);
            }
            ["walk", id, at] => {
                let (Some(i), Some(to)) = (self.on_stage(id), self.place(at, true)) else { return };
                self.send_to(i, to, false);
            }
            ["come", id, at] => {
                let Some(to) = self.place(at, true) else { return };
                let from = self.ways_out(to).into_iter().next().map_or(to, |w| w.0);
                self.bring(id, from);
                self.send_to(self.map.ents.len() - 1, to, false);
            }
            ["leave", id] => {
                let Some(i) = self.on_stage(id) else { return };
                let at = (self.map.ents[i].x, self.map.ents[i].y);
                match self.ways_out(at).into_iter().next().map(|w| w.0) {
                    Some(to) => self.send_to(i, to, true),
                    None => self.hide(id),
                }
            }
            ["hide", id] => self.hide(id),
            ["fall", id] => {
                if (*id == "hero" || self.on_stage(id).is_some()) && !self.auto_win {
                    self.play(Scene::of(What::Fall(id.to_string())));
                } else {
                    self.staged.fallen.insert(id.to_string());
                }
            }
            ["rise", id] => {
                self.staged.fallen.remove(*id);
                self.touch(Dirty::Some);
            }
            ["face", id, at] => {
                let Some(to) = self.place(at, false) else { return };
                if *id == "hero" {
                    self.save.dir = facing(to.0 - self.save.x, to.1 - self.save.y);
                } else if let Some(i) = self.on_stage(id) {
                    let e = &self.map.ents[i];
                    self.facing.insert(i, facing(to.0 - e.x, to.1 - e.y));
                }
                self.touch(Dirty::Some);
            }
            ["shake"] if !self.auto_win => self.play(Scene::of(What::Shake)),
            ["wait", n] if !self.auto_win => self.play(Scene::of(What::Wait(n.parse().unwrap_or(1)))),
            ["shake"] | ["wait", _] => {}
            ["lamps", how] => {
                self.staged.dark = *how == "off";
                // In a room that is all the light there is, but for the leader's own.
                if self.staged.dark && self.indoors() && self.map.dark == 0 {
                    (self.map.dark, self.staged.dim) = (1, true);
                } else if !self.staged.dark && std::mem::take(&mut self.staged.dim) {
                    self.map.dark = 0;
                }
                self.touch(Dirty::Some);
            }
            ["look", at] => {
                let Some((x, y)) = pair(at, ',') else { return };
                self.page = (x.div_euclid(PAGE_W), y.div_euclid(PAGE_H));
                self.staged.looks = true;
                self.hush();
                self.touch(Dirty::Screen);
            }
            ["water", map, at, size] => {
                let (Some((x, y)), Some((w, h))) = (pair(at, ','), pair(size, 'x')) else { return };
                let tiles = |x0: i32, x1: i32| (x0..x1).flat_map(|i| (0..h).map(move |j| (x + i, y + j))).collect::<Vec<_>>();
                if *map != self.map.id || self.auto_win {
                    return self.flood(map, &tiles(0, w));
                }
                // In six goes at most.
                let step = w.div_euclid(6).max(1);
                let cols = (0..w).step_by(step as usize).map(|i| tiles(i, (i + step).min(w))).collect();
                self.play(Scene::of(What::Water(cols)));
            }
            _ => {
                self.map.ents.retain(|e| !matches!(&e.kind, EntKind::Thing(t) if t == "fire"));
                self.touch(Dirty::Some);
            }
        }
    }

    /// The one of this name who is to be seen here.
    fn on_stage(&self, id: &str) -> Option<usize> {
        self.map.ents.iter().position(|e| matches!(&e.kind, EntKind::Npc(n) if n == id) && self.ent_live(e))
    }

    /// The place a scene names. `@3,-1` is reckoned from the leader, the way they look; if one
    /// cannot `stand` there, the nearest place where one can.
    fn place(&self, at: &str, stand: bool) -> Option<(i32, i32)> {
        let Some(at) = at.strip_prefix('@') else { return pair(at, ',') };
        let (n, side) = at.parse().map(|n| (n, 0)).ok().or_else(|| pair(at, ','))?;
        let me = (self.save.x, self.save.y);
        let (dx, dy) = [(0, 1), (0, -1), (-1, 0), (1, 0)][self.save.dir as usize % 4];
        let to = (me.0 + dx * n - dy * side, me.1 + dy * n + dx * side);
        if stand { self.free_near(to) } else { Some(to) }
    }

    /// The free place nearest to this one (rather beside it than before or behind it) that
    /// one could walk to: not behind a wall.
    fn free_near(&self, to: (i32, i32)) -> Option<(i32, i32)> {
        let me = (self.save.x, self.save.y);
        let taken = self.solids();
        let mut seen = BTreeSet::from([me]);
        let mut next = VecDeque::from([me]);
        while let Some((x, y)) = next.pop_front() {
            for p in [(x + 1, y), (x - 1, y), (x, y + 1), (x, y - 1)] {
                if self.on_page(p.0, p.1) && self.map.inside(p.0, p.1) && crate::db::walkable(self.map.tile(p.0, p.1)) && seen.insert(p) {
                    next.push_back(p);
                }
            }
        }
        // (Two that stand side by side leave a little room between them.)
        let far = |p: &(i32, i32)| 4 * (p.0 - to.0).pow(2) + 7 * (p.1 - to.1).pow(2) + if taken.contains(&(p.0 - 1, p.1)) || taken.contains(&(p.0 + 1, p.1)) { 13 } else { 0 };
        seen.into_iter().filter(|p| *p != me && !taken.contains(p)).min_by_key(far)
    }

    /// Put somebody on the map who is not on it, or stands somewhere else there.
    fn bring(&mut self, id: &str, at: (i32, i32)) {
        self.staged.away.remove(id);
        self.staged.fallen.remove(id);
        self.staged.guests.insert(id.to_string());
        self.map.ents.retain(|e| (e.sym as u32) < GUEST || (e.sym as u32) >= GUEST + 64 || !matches!(&e.kind, EntKind::Npc(n) if n == id));
        // (A symbol nobody else has.)
        let sym = (GUEST..GUEST + 64).filter_map(char::from_u32).find(|c| self.map.ents.iter().all(|e| e.sym != *c)).unwrap_or('?');
        self.map.ents.push(Ent { sym, x: at.0, y: at.1, kind: EntKind::Npc(id.to_string()), cond: None, nth: 0 });
    }

    fn hide(&mut self, id: &str) {
        self.staged.away.insert(id.to_string());
        self.staged.guests.remove(id);
        self.touch(Dirty::Some);
    }

    /// Is this person kept off the map by a scene, or someone else standing in for them?
    pub(crate) fn staged_off(&self, e: &Ent, id: &str) -> bool {
        self.staged.away.contains(id) || (self.staged.guests.contains(id) && !(GUEST..GUEST + 64).contains(&(e.sym as u32)))
    }

    /// Someone who has fallen: how they lie there.
    pub(crate) fn staged_look(&self, id: &str, s: &Rc<Sprite>) -> Option<Rc<Sprite>> {
        (self.staged.fallen.contains(id) || self.save.var(&format!("down.{id}")) != 0).then(|| laid(s))
    }

    /// Another map, or this one anew.
    pub(crate) fn strike(&mut self) {
        self.staged = Staged { visit: self.staged.visit, ..Default::default() };
    }

    /// The script is through: the view is back where the leader is.
    pub(crate) fn look_back(&mut self) {
        if std::mem::take(&mut self.staged.looks) {
            self.page = (self.save.x.div_euclid(PAGE_W), self.save.y.div_euclid(PAGE_H));
            self.touch(Dirty::Screen);
        }
    }

    /// The way for somebody from here to there, past all who stand about.
    fn way_of(&self, from: (i32, i32), to: (i32, i32), who: Option<usize>) -> Option<VecDeque<(i32, i32)>> {
        let taken: BTreeSet<(i32, i32)> = self.map.ents.iter().enumerate().filter(|(i, e)| Some(*i) != who && !matches!(e.kind, EntKind::Warp { .. } | EntKind::Mark | EntKind::Trigger { .. } | EntKind::Rub { .. } | EntKind::Secret(_)) && self.ent_live(e)).map(|(_, e)| (e.x, e.y)).chain(who.map(|_| (self.save.x, self.save.y))).collect();
        world::path(&self.map, from, to, &|x, y| (x, y) != to && taken.contains(&(x, y)) || !crate::db::walkable(self.map.tile(x, y)), 4000).map(VecDeque::from)
    }

    /// The doors and the edges of the page that is shown, the nearest to `from` first.
    fn ways_out(&self, from: (i32, i32)) -> Vec<((i32, i32), usize)> {
        let (ox, oy) = (self.page.0 * PAGE_W, self.page.1 * PAGE_H);
        let door = |x: i32, y: i32| self.map.ents.iter().any(|e| (e.x, e.y) == (x, y) && matches!(e.kind, EntKind::Warp { .. }));
        let mut out: Vec<((i32, i32), usize)> = (0..PAGE_W * PAGE_H)
            .map(|i| (ox + i % PAGE_W, oy + i / PAGE_W))
            .filter(|&(x, y)| (x == ox || y == oy || x == ox + PAGE_W - 1 || y == oy + PAGE_H - 1 || door(x, y)) && self.map.inside(x, y) && crate::db::walkable(self.map.tile(x, y)) && (x, y) != (self.save.x, self.save.y))
            .filter_map(|p| Some((p, self.way_of(from, p, None)?.len())))
            .filter(|w| w.1 > 0)
            .collect();
        out.sort_by_key(|w| (w.1, w.0));
        out
    }

    /// This one of the map goes there on foot, if there is a way; else they just are there.
    fn send_to(&mut self, i: usize, to: (i32, i32), off: bool) {
        let at = (self.map.ents[i].x, self.map.ents[i].y);
        let seen = self.seen(at.0, at.1) || self.seen(to.0, to.1);
        match self.way_of(at, to, Some(i)).filter(|w| seen && !self.auto_win && !w.is_empty()) {
            Some(path) => self.play(Scene::of(What::Walk { who: Some(i), path, off })),
            None => {
                (self.map.ents[i].x, self.map.ents[i].y) = to;
                if let (true, EntKind::Npc(id)) = (off, self.map.ents[i].kind.clone()) {
                    self.hide(&id);
                }
                self.touch(Dirty::Some);
            }
        }
    }

    fn flood(&mut self, map: &str, tiles: &[(i32, i32)]) {
        for &(x, y) in tiles {
            self.save.tiles.push((map.to_string(), x, y, '~'));
            if map == self.map.id {
                self.map.set(x, y, '~');
            }
        }
        self.touch(Dirty::Some);
    }

    fn play(&mut self, s: Scene) {
        self.path.clear();
        self.hush();
        self.mode = Mode::Scene(Box::new(s));
        self.touch(Dirty::Some);
    }

    /// It is gone.
    fn erased(&mut self, what: &What) {
        match what {
            What::Tiles(spots) => {
                for &(x, y) in spots {
                    self.save.tiles.push((self.map.id.clone(), x, y, '%'));
                    self.map.set(x, y, '%');
                }
            }
            What::Who(i) => {
                let Some(e) = self.map.ents.get(*i).cloned() else { return };
                if let EntKind::Npc(id) = &e.kind {
                    self.save.set(&format!("gone.{id}"), 1);
                    self.hide(id);
                }
                self.map.ents.push(Ent { sym: char::from_u32(SYM + 64).unwrap_or('?'), x: e.x, y: e.y, kind: EntKind::Thing("lantern".into()), cond: None, nth: 0 });
            }
            _ => {}
        }
        self.touch(Dirty::Some);
    }

    /// The night the Redactors come: every lamp of the green is out, and every window.
    pub(crate) fn lamps_out(&self) -> bool {
        self.staged.dark || self.map.id == "hlm_village" && self.save.var("hlm_night") != 0
    }

    /// What gives light besides lamps and windows: a fire, a lantern that somebody holds or
    /// has put down; and what is blank is as white by night as by day.
    pub(crate) fn odd_lights(&self) -> Vec<((i32, i32), f32)> {
        let mut out: Vec<((i32, i32), f32)> = self
            .map
            .ents
            .iter()
            .filter_map(|e| match &e.kind {
                EntKind::Thing(t) if t == "fire" => Some(((e.x, e.y), 3.0)),
                EntKind::Thing(t) if t == "lantern" => Some(((e.x, e.y), 3.6)),
                EntKind::Npc(n) if n == "hlm_osric_night" && self.ent_live(e) => Some(((e.x, e.y), 3.6)),
                _ => None,
            })
            .collect();
        out.extend(self.save.tiles.iter().filter(|t| t.0 == self.map.id && t.3 == '%').map(|t| ((t.1, t.2), 1.5)));
        out
    }

    /// What the light of the place depends on besides the hour.
    pub(crate) fn odd_key(&self) -> usize {
        self.map.ents.iter().filter(|e| matches!(&e.kind, EntKind::Thing(t) if t == "fire" || t == "lantern")).count() * 2 + self.lamps_out() as usize
    }
}

impl Game {
    /// One step of somebody in a scene.
    fn pace(&mut self, who: Option<usize>, to: (i32, i32), takes: u64) {
        let from = match who {
            Some(i) => (self.map.ents[i].x, self.map.ents[i].y),
            None => (self.save.x, self.save.y),
        };
        let way = facing(to.0 - from.0, to.1 - from.1);
        match who {
            Some(i) => {
                (self.map.ents[i].x, self.map.ents[i].y) = to;
                self.facing.insert(i, way);
            }
            None => {
                (self.save.x, self.save.y) = to;
                self.save.dir = way;
                if !self.staged.looks {
                    self.page = (to.0.div_euclid(PAGE_W), to.1.div_euclid(PAGE_H));
                }
            }
        }
        self.slides.insert(who, (from, self.now_ms, takes));
    }
}

pub(crate) fn input(g: &mut Game, input: Input) {
    let Mode::Scene(mut s) = std::mem::replace(&mut g.mode, Mode::Field) else { return };
    if input != Input::Tick {
        g.mode = Mode::Scene(s);
        return;
    }
    g.touch(Dirty::Some);
    let last = match &mut s.what {
        What::Walk { who, path, off } => {
            // A step is two beats long.
            if s.k % 2 == 0 {
                match path.pop_front() {
                    Some(p) => g.pace(*who, p, 280),
                    None => {
                        if let (true, Some(EntKind::Npc(id))) = (*off, who.and_then(|i| g.map.ents.get(i)).map(|e| e.kind.clone())) {
                            g.hide(&id);
                        }
                        s.k = i32::MAX - 1;
                    }
                }
            }
            i32::MAX
        }
        What::Fall(id) => {
            if s.k == 1 {
                g.staged.fallen.insert(id.clone());
            }
            4
        }
        What::Leap => 5,
        What::Shake => {
            g.staged.jolt = [9, -9, 6, -6, 3, 0].get(s.k as usize).copied().unwrap_or(0);
            6
        }
        What::Water(cols) => {
            if let Some(c) = cols.get(s.k as usize).cloned() {
                let map = g.map.id.clone();
                g.flood(&map, &c);
            }
            cols.len() as i32 + 1
        }
        What::Wait(n) => *n,
        What::Fire(spots) => {
            if let Some(&(x, y)) = spots.get(s.k as usize) {
                let sym = char::from_u32(SYM + s.k as u32).unwrap_or('?');
                g.map.ents.push(Ent { sym, x, y, kind: EntKind::Thing("fire".into()), cond: None, nth: 0 });
            }
            spots.len() as i32 + HOLD
        }
        _ => WIPE + HOLD,
    };
    s.k += 1;
    if s.k < last {
        g.mode = Mode::Scene(s);
        return;
    }
    g.staged.jolt = 0;
    if matches!(s.what, What::Tiles(_) | What::Who(_)) {
        g.erased(&s.what);
    }
    g.step_script_if_running();
}

pub(crate) fn paint(g: &mut Game, s: &Scene) {
    g.paint_view();
    g.paint_status();
    let said = g.said.clone();
    if said.2.is_empty() {
        gfx::window(&mut g.canvas, PANEL);
    } else {
        g.paint_say(&said.0, said.1.as_deref(), &said.2, false);
    }
    if s.mask.is_empty() || s.k == 0 {
        return;
    }
    // From the left, slanting as the quill is held, with a ragged edge.
    let (w, h) = (s.area.w as i32, s.area.h as i32);
    let front = |y: i32| (w + h / 3 + 24) * s.k / WIPE - y / 3;
    let px = s
        .mask
        .iter()
        .enumerate()
        .map(|(o, own)| {
            let (x, y) = (o as i32 % w, o as i32 / w);
            let at = front(y) - (hash(x / 6, y / 6) % 24) as i32;
            match own {
                true if x < at - 5 => 15,
                true if x < at => 0,
                _ => CLEAR,
            }
        })
        .collect();
    let within = g.view();
    let wipe = Actor::new(Rc::new(Sprite { w, h, px }), s.area.x, s.area.y, 1, Act::Still, within);
    // Who stands before a tree is not wiped off with it.
    let at = if matches!(s.what, What::Tiles(_)) { 0 } else { g.stage.cast.len() };
    g.stage.cast.insert(at, wipe);
    if s.quill && s.k <= WIPE {
        g.act("icon.quill", s.area.x + front(h / 2).min(w) - 8, s.area.y + h / 2 - 60, 5, Blit::default(), Act::Still, within);
    }
}
