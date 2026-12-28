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
//! (or `hero`, both as who looks and as whom at): to look there. `scene shake`. `scene water MAP 3,4 6x2`: it runs in from the left.
//! `scene lamps off` (or `on`): every lamp and window of the map. `scene look 20,4`: that page is
//! shown until the script ends. `scene wait 6`: so many beats.
//! `scene here NPC 12,4` (or `stand`): there at once. `scene troop A 12,4 B 13,4`: several walk at
//! the same time (`hero` too). Instead of a place, `near` is one beside the leader (`here`, `come`).
//! `scene put bell 12,4`: a thing (`tile.bell` or `icon.bell`), `scene lift bell` (or `clear`): gone again.
//! `scene fall` and `scene hide` take several people. `scene slay NPC`: like `fall`, and they lie
//! there whatever the tale says of them next, until the map is entered again.
//! `scene white MAP 3,4 2x2`: white at once. `scene hide hero`: a scene elsewhere, without them.
//!
//! In a dungeon nobody knows where the leader stands: a place may also be `near` (free, a step or
//! two before them), `ahead` (the tile before them), `hero`, or somebody's id (beside whom one goes).
//! `scene leave A B`: together. `scene kneel NPC`.
//! `scene fly THING 4,5 hero [stays]`: a thing goes through the air (`arrow slab light`, or an icon).
//! `scene put THING 4,5`, `scene clear THING`: it lies there, or no more. `scene lights 3,4 6x2`:
//! a light goes up from each of these tiles.
//! `scene leap NPC 12,4` (or `hero`): in one jump, over whatever lies between.
//! `scene visit MAP A`: off to another place, without what happens there when one comes on
//! foot; `scene back`: where one stood when the script began.
//! `scene foes 8,5 blot blot`: monsters stand there in a row, until `scene foes`.
//! A place may be `@3` or `@3,-1`: so many tiles ahead of the leader (and to the right).
//! `set down.NPC`: they lie on the ground for good.
//! `scene home`: everybody (`scene home NPC`: this one) is again where the map has them.
//! `scene sleep NPC`: with shut eyes, until `rise`. `scene take 5,4`: whatever thing is there is gone.
//! The rest: `scene/more.rs`, and (`prop strike tile beside behind near cross`) `prop.rs`.

pub mod more;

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
pub(crate) const GUEST: u32 = SYM + 0x80;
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
    Walk(Vec<Walker>),
    /// A thing through the air: its picture, from where to where, and whether it stays there.
    Fly { name: String, from: (i32, i32), to: (i32, i32), stays: bool },
    /// So many lights go up, each from its tile.
    Lights(Vec<(i32, i32)>),
    Fall(Vec<String>),
    Leap,
    Shake,
    /// Column by column.
    Water(Vec<Vec<(i32, i32)>>),
    Wait(i32),
    More(more::More),
}

/// Somebody (or, `None`, the leader) on foot; `off`: and then they are away.
struct Walker {
    who: Option<usize>,
    path: VecDeque<(i32, i32)>,
    off: bool,
}

/// How far up a light goes, and in how many beats it is there.
const UP: f32 = 5.0;
const RISE: i32 = 8;

/// What of a scene lasts until the map is entered anew.
#[derive(Default)]
pub(crate) struct Staged {
    /// Who is not here any more, and who lies on the ground.
    pub away: BTreeSet<String>,
    pub fallen: BTreeSet<String>,
    knelt: BTreeSet<String>,
    /// Who stepped out from behind the leader (`prop.rs`).
    pub along: BTreeSet<String>,
    /// Which tiles are others for as long: a number that changes with them.
    pub tiles: usize,
    /// Which things of the map they are: they lie there, whatever the tale says of them next.
    lie: BTreeSet<(char, usize)>,
    /// Who has shut their eyes, and who has opened them.
    slept: BTreeSet<String>,
    woken: BTreeSet<String>,
    /// Who came in and is not one of the map's own (or stands in for the one who is).
    pub guests: BTreeSet<String>,
    /// The lamps are out; and that is why it is dark in this room.
    dark: bool,
    dim: bool,
    /// On a visit: nothing begins because a map is entered.
    pub visit: bool,
    /// The view is this much out of its place.
    pub jolt: i32,
    /// The page that is shown is not the one the leader is on.
    pub looks: bool,
    pub more: more::Set,
}

/// Someone who lies on the ground: their picture on its side, in the lower half of its tile.
pub(super) fn laid(s: &Sprite) -> Rc<Sprite> {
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
    let (a, b) = s.strip_prefix('~').unwrap_or(s).split_once(by)?;
    Some((a.trim().parse().ok()?, b.trim().parse().ok()?))
}

/// The things a scene may put down, and how large they are.
pub const THINGS: [(&str, f32); 13] = [
    ("stet", 3.0),
    ("tear", 3.6),
    ("mask", 0.7),
    ("grin", 0.7),
    ("keys", 1.1),
    ("bell", 1.7),
    ("ladder", 2.4),
    ("crown", 0.8),
    ("sword", 0.9),
    ("draft1", 2.6),
    ("draft2", 2.6),
    ("draft3", 2.6),
    ("tall_candle", 1.3),
];
/// Things of a map that do something when they are touched (`[script thing_NAME]`).
pub const TOUCHED: [&str; 2] = ["board", "lampshade"];
/// What a map may have besides (`at 6,6 = thing ribbon on l`): it hangs on a lamp-post or a
/// wall, or is drawn on the ground.
const HUNG: [(&str, f32); 3] = [("ribbon", 1.5), ("pennants", 1.0), ("circle", 1.4)];

/// Something one can walk over.
pub(crate) fn flat(what: &str) -> bool {
    what == "circle" || what.starts_with("prop:") || what.starts_with(':')
}

pub fn thing_size(what: &str) -> Option<f32> {
    THINGS.iter().chain(&HUNG).find(|t| t.0 == what).map(|t| t.1)
}

/// Is this a place: `4,5`, or a word that is one?
fn a_place(s: &str) -> bool {
    if let Some(s) = s.strip_prefix('@') {
        return s.parse::<i32>().is_ok() || pair(s, ',').is_some();
    }
    pair(s, ',').is_some() || s.chars().all(|c| c.is_ascii_alphanumeric() || c == '_') && !s.is_empty()
}

/// The person a scene is about, and the thing (for the checker).
pub fn whom(w: &[&str]) -> (Vec<String>, Option<String>) {
    let ids = |v: &[&str]| v.iter().filter(|s| pair(s, ',').is_none() && !s.starts_with('@') && !["near", "ahead", "hero", "who", "quill", "stays"].contains(s)).map(|s| s.to_string()).collect();
    match w {
        ["troop", rest @ ..] => (rest.iter().step_by(2).filter(|s| **s != "hero").map(|s| s.to_string()).collect(), None),
        ["here" | "leap" | "walk" | "come" | "stand" | "face" | "leave" | "hide" | "fall" | "slay" | "rise" | "sleep" | "home" | "kneel" | "hero", rest @ ..] => (ids(rest), None),
        ["erase", "who", id, ..] => (vec![id.to_string()], None),
        ["fly", thing, rest @ ..] => (ids(rest), Some(thing.to_string())),
        ["put", thing, rest @ ..] if !full(thing) => (ids(rest), Some(thing.to_string())),
        ["clear" | "lift", thing] => (Vec::new(), Some(thing.to_string())),
        _ => (Vec::new(), None),
    }
}

/// Is this the name of a picture as it is (`mon.wyrm`), and not of a thing? (Then `more.rs` does it.)
pub(crate) fn full(name: &str) -> bool {
    ["tile.", "icon.", "mon.", "char.", "fx."].iter().any(|k| name.starts_with(k))
}

/// The picture of a thing in a scene, or on a map.
pub fn thing_sprite(name: &str, there: &dyn Fn(&str) -> bool) -> Option<String> {
    ["prop", "icon", "tile"].iter().map(|k| format!("{k}.{name}")).find(|n| there(n))
}

/// Is this a scene that can be played? (For the script reader.)
pub fn fits(w: &[&str]) -> bool {
    match w {
        ["erase", "who", _] | ["erase", "who", _, "quill"] => true,
        ["erase", _, at, size] | ["erase", _, at, size, "quill"] => pair(at, ',').is_some() && pair(size, 'x').is_some(),
        ["fire", at, n] => pair(at, ',').is_some() && n.parse::<i32>().is_ok(),
        ["out"] | ["shake"] => true,
        ["here" | "leap" | "walk" | "come" | "stand" | "face", _, at] | ["hero", at] => a_place(at),
        ["put", what, at] if !full(what) => !what.is_empty() && a_place(at),
        ["troop", who @ ..] => !who.is_empty() && who.len() % 2 == 0 && who.chunks(2).all(|c| pair(c[1], ',').is_some()),
        ["white", _, at, size] => pair(at, ',').is_some() && pair(size, 'x').is_some(),
        ["look", at] => pair(at, ',').is_some(),
        ["leave" | "hide" | "fall" | "slay", _, ..] | ["rise" | "kneel", _] => true,
        ["clear" | "lift", what] => !full(what),
        ["fly", _, from, to] | ["fly", _, from, to, "stays"] => a_place(from) && a_place(to),
        ["lights", at, size] => pair(at, ',').is_some() && pair(size, 'x').is_some_and(|s| s.0 > 0 && s.1 > 0),
        ["back"] | ["visit", _, _] | ["foes"] => true,
        ["foes", at, _, ..] => a_place(at),
        ["water", _, at, size] => pair(at, ',').is_some() && pair(size, 'x').is_some_and(|s| s.0 > 0 && s.1 > 0),
        ["lamps", "on" | "off"] => true,
        ["take", at] if !full(at) => pair(at, ',').is_some(),
        ["sleep", _] | ["home"] | ["home", _] => true,
        ["wait", n] => n.parse::<i32>().is_ok_and(|n| (1..=30).contains(&n)),
        w => more::fits(w) || super::prop::fits(w),
    }
}

impl Game {
    pub(crate) fn scene(&mut self, what: &str) {
        let what = self.absolute(what);
        let w: Vec<&str> = what.split_whitespace().collect();
        let quill = w.last() == Some(&"quill");
        if self.prop_scene(&w) {
            return;
        }
        match w.as_slice() {
            w if more::fits(w) => self.scene_more(w),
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
                self.map.ents.iter_mut().filter(|e| (FOE..FOE + 16).contains(&(e.sym as u32))).for_each(|e| e.kind = EntKind::Mark);
                self.touch(Dirty::Some);
                let Some(to) = who.first().and_then(|at| self.place(at, None)) else { return };
                for (k, id) in who[1..].iter().enumerate().take(16) {
                    let (Some((x, y)), Some(sym)) = (self.free_near(to), char::from_u32(FOE + k as u32)) else { return };
                    self.map.ents.push(Ent { sym, x, y, kind: EntKind::Npc(id.to_string()), cond: None, nth: 0 });
                }
            }
            ["leap", id, at] => {
                let Some(to) = self.named(at) else { return };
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
                let Some(to) = self.place(at, None) else { return };
                let way = self.way_of((self.save.x, self.save.y), to, None);
                match way.filter(|w| !self.auto_win && !w.is_empty()) {
                    Some(path) => self.play(Scene::of(What::Walk(vec![Walker { who: None, path, off: false }]))),
                    None => (self.save.x, self.save.y) = to,
                }
                self.touch(Dirty::Some);
            }
            ["walk", id, at] => {
                let Some(i) = self.on_stage(id) else { return };
                let Some(to) = self.place(at, Some(i)) else { return };
                self.send_to(i, to, false);
            }
            ["troop", who @ ..] => {
                let mut troop: Vec<(Option<usize>, (i32, i32))> = Vec::new();
                for c in who.chunks(2) {
                    let i = self.on_stage(c[0]);
                    if let (true, Some(to)) = (i.is_some() || c[0] == "hero", pair(c[1], ',')) {
                        troop.push((i, to));
                    }
                }
                let all: Vec<Option<usize>> = troop.iter().map(|t| t.0).collect();
                let mut ways: Vec<Walker> = Vec::new();
                for (i, to) in troop {
                    let from = i.map_or((self.save.x, self.save.y), |i| (self.map.ents[i].x, self.map.ents[i].y));
                    match self.way_past(from, to, &all).filter(|w| !self.auto_win && !w.is_empty() && (self.seen(from.0, from.1) || self.seen(to.0, to.1))) {
                        Some(path) => ways.push(Walker { who: i, path, off: false }),
                        None => match i {
                            Some(i) => (self.map.ents[i].x, self.map.ents[i].y) = to,
                            None => (self.save.x, self.save.y) = to,
                        },
                    }
                }
                if !ways.is_empty() {
                    self.play(Scene::of(What::Walk(ways)));
                }
                self.touch(Dirty::Some);
            }
            ["white", map, at, size] => {
                let (Some((x, y)), Some((w, h))) = (pair(at, ','), pair(size, 'x')) else { return };
                for (i, j) in (0..w * h).map(|i| (x + i % w, y + i / w)) {
                    self.save.tiles.push((map.to_string(), i, j, '%'));
                    if *map == self.map.id {
                        self.map.set(i, j, '%');
                    }
                }
                self.touch(Dirty::Some);
            }
            ["home", id] => {
                let id = *id;
                self.map.ents.iter_mut().filter(|e| (GUEST..GUEST + 64).contains(&(e.sym as u32)) && matches!(&e.kind, EntKind::Npc(n) if n == id)).for_each(|e| e.kind = EntKind::Mark);
                let s = &mut self.staged;
                for of in [&mut s.away, &mut s.fallen, &mut s.guests, &mut s.slept, &mut s.woken] {
                    of.remove(id);
                }
                self.touch(Dirty::Some);
            }
            ["home"] => {
                // (They are not taken off the list: others are known by their place on it.)
                self.map.ents.iter_mut().filter(|e| (GUEST..GUEST + 64).contains(&(e.sym as u32))).for_each(|e| e.kind = EntKind::Mark);
                let (dark, looks) = (self.staged.dark, self.staged.looks);
                self.staged = Staged { dark, looks, ..Default::default() };
                self.more_set();
                self.touch(Dirty::Some);
            }
            ["sleep", id] => {
                self.staged.woken.remove(*id);
                self.staged.slept.insert(id.to_string());
                self.touch(Dirty::Some);
            }
            ["take", at] => {
                let Some(at) = pair(at, ',') else { return };
                self.clear_away(at);
                self.touch(Dirty::Some);
            }
            ["come" | "stand" | "here", id, at] => {
                // (Who is simply there is right beside us, not a step off.)
                let close = w[0] == "here" && *at == "near";
                let Some(to) = (if close { self.beside((self.save.x, self.save.y), 1, None) } else { self.place(at, None) }) else { return };
                self.staged.away.remove(*id);
                let from = if w[0] != "come" { to } else { self.ways_out(to).into_iter().next().map_or(to, |w| w.0) };
                let i = self.guest(id, from);
                if w[0] != "come" {
                    // Who stands there by our side looks at us.
                    self.facing.insert(i, facing(self.save.x - to.0, self.save.y - to.1));
                    self.touch(Dirty::Some);
                } else {
                    self.facing.remove(&i);
                    self.send_to(i, to, false);
                }
            }
            ["leave", ids @ ..] => {
                let mut off = Vec::new();
                for id in ids {
                    let Some(i) = self.on_stage(id) else { continue };
                    let at = (self.map.ents[i].x, self.map.ents[i].y);
                    let way = self.ways_out(at).into_iter().next().filter(|_| !self.auto_win && self.seen(at.0, at.1)).and_then(|w| self.way_of(at, w.0, Some(i)));
                    match way {
                        Some(path) => off.push(Walker { who: Some(i), path, off: true }),
                        None => self.hide(id),
                    }
                }
                if !off.is_empty() {
                    self.play(Scene::of(What::Walk(off)));
                }
            }
            ["hide", ids @ ..] => ids.iter().for_each(|id| self.hide(id)),
            ["kneel", id] => {
                self.staged.knelt.insert(id.to_string());
                self.touch(Dirty::Some);
            }
            ["put", name, at] if !full(name) => {
                if let Some(at) = self.named(at) {
                    self.put(name, at);
                }
            }
            ["clear" | "lift", name] => {
                let prop = format!("prop:{name}");
                // (Who looks where is kept by their place in the list, so nothing is taken out of it.)
                self.map.ents.iter_mut().filter(|e| matches!(&e.kind, EntKind::Thing(t) if *t == prop || t == name)).for_each(|e| e.kind = EntKind::Mark);
                self.touch(Dirty::Some);
            }
            ["fly", name, from, to, ..] => {
                let (Some(from), Some(to)) = (self.named(from), self.named(to)) else { return };
                let stays = w.last() == Some(&"stays");
                if !self.auto_win && (self.seen(from.0, from.1) || self.seen(to.0, to.1)) {
                    self.play(Scene::of(What::Fly { name: name.to_string(), from, to, stays }));
                } else if stays {
                    self.put(name, to);
                }
            }
            ["lights", at, size] => {
                let (Some((x, y)), Some((w, h))) = (pair(at, ','), pair(size, 'x')) else { return };
                if !self.auto_win {
                    self.play(Scene::of(What::Lights((0..w * h).map(|i| (x + i % w, y + i / w)).collect())));
                }
            }
            ["fall" | "slay", who @ ..] => {
                let who: Vec<String> = who.iter().map(|id| id.to_string()).collect();
                for i in who.iter().filter(|_| w[0] == "slay").filter_map(|id| self.on_stage(id)).collect::<Vec<_>>() {
                    self.staged.lie.insert((self.map.ents[i].sym, self.map.ents[i].nth));
                }
                if who.iter().any(|id| id == "hero" || self.on_stage(id).is_some()) && !self.auto_win {
                    self.play(Scene::of(What::Fall(who)));
                } else {
                    self.staged.fallen.extend(who);
                }
            }
            ["rise", id] => {
                self.staged.fallen.remove(*id);
                self.staged.knelt.remove(*id);
                self.staged.lie.clear();
                self.staged.slept.remove(*id);
                self.staged.woken.insert(id.to_string());
                self.touch(Dirty::Some);
            }
            ["face", id, at] => {
                let Some(to) = self.named(at) else { return };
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

    /// A place by its name: `4,5`, the leader, the tile before them, somebody, or `near`.
    fn named(&self, at: &str) -> Option<(i32, i32)> {
        let me = (self.save.x, self.save.y);
        let on = [(0, 1), (0, -1), (-1, 0), (1, 0)][self.save.dir as usize % 4];
        if let Some(at) = at.strip_prefix('@') {
            let (n, side) = at.parse().map(|n| (n, 0)).ok().or_else(|| pair(at, ','))?;
            return Some((me.0 + on.0 * n - on.1 * side, me.1 + on.1 * n + on.0 * side));
        }
        match at {
            "hero" => Some(me),
            "ahead" => Some((me.0 + on.0, me.1 + on.1)).filter(|p| self.free(*p, None)).or_else(|| self.beside(me, 1, None)),
            "near" => self.beside(me, 2, None),
            _ => pair(at, ',').or_else(|| self.on_stage(at).map(|i| (self.map.ents[i].x, self.map.ents[i].y))),
        }
    }

    /// The same for one who goes there: who it is stands there already, so beside them.
    fn place(&self, at: &str, who: Option<usize>) -> Option<(i32, i32)> {
        let to = self.named(at)?;
        if at.starts_with('@') {
            return self.free_near(to);
        }
        if pair(at, ',').is_some() || matches!(at, "near" | "ahead") {
            return Some(to);
        }
        self.beside(to, 1, who)
    }

    /// Can somebody stand here, where nobody does?
    fn free(&self, p: (i32, i32), who: Option<usize>) -> bool {
        let taken = |e: &Ent| (e.x, e.y) == p && !matches!(e.kind, EntKind::Mark | EntKind::Trigger { .. } | EntKind::Rub { .. } | EntKind::Secret(_)) && self.ent_live(e);
        self.seen(p.0, p.1) && crate::db::walkable(self.map.tile(p.0, p.1)) && p != (self.save.x, self.save.y) && !self.map.ents.iter().enumerate().any(|(i, e)| Some(i) != who && taken(e))
    }

    /// A free tile so many steps from there; before the leader rather than behind them, on
    /// this side of a wall, and rather not where one would hide the leader from view.
    fn beside(&self, from: (i32, i32), far: i32, who: Option<usize>) -> Option<(i32, i32)> {
        let on = [(0, 1), (0, -1), (-1, 0), (1, 0)][self.save.dir as usize % 4];
        let (mut at, mut todo, mut best) = (BTreeSet::from([from]), VecDeque::from([(from, 0)]), None);
        while let Some((p, n)) = todo.pop_front() {
            if n > 0 && self.free(p, who) {
                let (dx, dy) = (p.0 - from.0, p.1 - from.1);
                let score = (n - far).abs() * 4 - (dx * on.0 + dy * on.1) * 2 + (dx * on.1 + dy * on.0).abs() + dy.max(0) * 6;
                if best.is_none_or(|(s, _)| score < s) {
                    best = Some((score, p));
                }
            }
            for (dx, dy) in [(0, 1), (0, -1), (-1, 0), (1, 0)] {
                let q = (p.0 + dx, p.1 + dy);
                if n < 5 && crate::db::walkable(self.map.tile(q.0, q.1)) && at.insert(q) {
                    todo.push_back((q, n + 1));
                }
            }
        }
        best.map(|b| b.1)
    }

    /// A thing that lies there, and is in nobody's way.
    fn put(&mut self, name: &str, (x, y): (i32, i32)) {
        // (What has a size of its own stands there, the rest lies on the ground.)
        let own = THINGS.iter().position(|t| t.0 == name);
        let sym = own.map_or(SYM + 65, |i| SYM + 0x48 + i as u32);
        let kind = EntKind::Thing(if own.is_some() || matches!(name, "lantern" | "fire") { name.to_string() } else { format!("prop:{name}") });
        self.map.ents.push(Ent { sym: char::from_u32(sym).unwrap_or('?'), x, y, kind, cond: None, nth: 0 });
        self.touch(Dirty::Some);
    }

    /// The one of this name who is to be seen here.
    pub(crate) fn on_stage(&self, id: &str) -> Option<usize> {
        self.map.ents.iter().position(|e| matches!(&e.kind, EntKind::Npc(n) if n == id) && self.ent_live(e))
    }

    /// What was put there, or stood there on the map, is gone.
    fn clear_away(&mut self, at: (i32, i32)) {
        self.map.ents.iter_mut().filter(|e| (e.x, e.y) == at && matches!(e.kind, EntKind::Thing(_))).for_each(|e| e.kind = EntKind::Mark);
    }

    /// Does this one lie where they fell, whatever the tale says of them since?
    pub(crate) fn staged_lies(&self, e: &Ent) -> bool {
        self.staged.lie.contains(&(e.sym, e.nth))
    }

    /// Asleep, though it is not the hour for it?
    pub(crate) fn staged_sleeps(&self, id: &str) -> bool {
        self.staged.slept.contains(id) || (self.db.npcs.get(id).is_some_and(|n| n.asleep) && !self.staged.woken.contains(id))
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

    /// Somebody who is not one of the map's own stands there.
    pub(crate) fn guest(&mut self, id: &str, (x, y): (i32, i32)) -> usize {
        self.staged.away.remove(id);
        self.staged.fallen.remove(id);
        self.staged.guests.insert(id.to_string());
        let own = |e: &Ent| (GUEST..GUEST + 64).contains(&(e.sym as u32));
        self.map.ents.iter_mut().filter(|e| own(e) && matches!(&e.kind, EntKind::Npc(n) if n == id)).for_each(|e| e.kind = EntKind::Mark);
        let used: BTreeSet<u32> = self.map.ents.iter().filter(|e| own(e) && !matches!(e.kind, EntKind::Mark)).map(|e| e.sym as u32).collect();
        let sym = (GUEST..GUEST + 64).find(|s| !used.contains(s)).and_then(char::from_u32).unwrap_or('?');
        self.map.ents.push(Ent { sym, x, y, kind: EntKind::Npc(id.to_string()), cond: None, nth: 0 });
        self.map.ents.len() - 1
    }

    /// The fight that is on is won. (To look at what comes after it.)
    pub fn debug_win(&mut self) {
        self.end_fight(true, false, true, true);
    }

    /// Is the leader not in this scene?
    pub(crate) fn unseen(&self) -> bool {
        self.staged.away.contains("hero")
    }

    pub(crate) fn hide(&mut self, id: &str) {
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
        if self.staged.fallen.contains(id) || self.save.var(&format!("down.{id}")) != 0 {
            return Some(laid(s));
        }
        if self.staged.knelt.contains(id) {
            return Some(super::crime::kneeling(s));
        }
        self.more_look(id, s)
    }

    /// Another map, or this one anew.
    pub(crate) fn strike(&mut self) {
        self.staged = Staged { visit: self.staged.visit, ..Default::default() };
        self.more_set();
    }

    /// The script is through: the view is back where the leader is.
    pub(crate) fn look_back(&mut self) {
        if std::mem::take(&mut self.staged.looks) {
            self.page = (self.save.x.div_euclid(PAGE_W), self.save.y.div_euclid(PAGE_H));
            self.touch(Dirty::Screen);
        }
    }

    /// The way for somebody from here to there, past all who stand about.
    pub(crate) fn way_of(&self, from: (i32, i32), to: (i32, i32), who: Option<usize>) -> Option<VecDeque<(i32, i32)>> {
        self.way_past(from, to, &[who])
    }

    fn way_past(&self, from: (i32, i32), to: (i32, i32), who: &[Option<usize>]) -> Option<VecDeque<(i32, i32)>> {
        let taken: BTreeSet<(i32, i32)> = self.map.ents.iter().enumerate().filter(|(i, e)| !who.contains(&Some(*i)) && !matches!(&e.kind, EntKind::Warp { .. } | EntKind::Mark | EntKind::Trigger { .. } | EntKind::Rub { .. } | EntKind::Secret(_)) && !matches!(&e.kind, EntKind::Thing(t) if flat(t)) && self.ent_live(e)).map(|(_, e)| (e.x, e.y)).chain((!who.contains(&None) && !self.unseen()).then_some((self.save.x, self.save.y))).collect();
        world::path(&self.map, from, to, &|x, y| (x, y) != to && taken.contains(&(x, y)) || !crate::db::walkable(self.map.tile(x, y)), 4000).map(VecDeque::from)
    }

    /// The doors and the edges of the page that is shown, the nearest to `from` first.
    pub(crate) fn ways_out(&self, from: (i32, i32)) -> Vec<((i32, i32), usize)> {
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
    pub(crate) fn send_to(&mut self, i: usize, to: (i32, i32), off: bool) {
        let at = (self.map.ents[i].x, self.map.ents[i].y);
        let seen = self.seen(at.0, at.1) || self.seen(to.0, to.1);
        match self.way_of(at, to, Some(i)).filter(|w| seen && !self.auto_win && !w.is_empty()) {
            Some(path) => self.play(Scene::of(What::Walk(vec![Walker { who: Some(i), path, off }]))),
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
                // (Of the lamplighter his lantern is left, of others nothing.)
                if matches!(&e.kind, EntKind::Npc(id) if id == "hlm_osric_night") {
                    self.map.ents.push(Ent { sym: char::from_u32(SYM + 64).unwrap_or('?'), x: e.x, y: e.y, kind: EntKind::Thing("lantern".into()), cond: None, nth: 0 });
                }
            }
            _ => {}
        }
        self.touch(Dirty::Some);
    }

    /// Where the things are that stand on this map (for `inkshot`).
    pub fn debug_things(&self) {
        self.map.ents.iter().filter(|e| matches!(e.kind, EntKind::Thing(_)) && self.ent_live(e)).for_each(|e| println!("{},{} {:?}", e.x, e.y, e.kind));
    }

    /// The fight of a script is over (for `inkshot` and the tests).
    pub fn debug_over(&mut self, won: bool) {
        self.end_fight(won, !won, true, true);
    }

    /// The night the Redactors come: every lamp of the green is out, and every window.
    pub(crate) fn lamps_out(&self) -> bool {
        self.staged.dark || self.map.id == "hlm_village" && self.save.var("hlm_night") > 1
    }

    /// This one lamp is out (`out x,y = ...` on the map), until somebody lights it.
    pub(crate) fn lamp_out(&self, x: i32, y: i32) -> bool {
        self.lamps_out() || self.lamp_empty(x, y) || self.map.ents.iter().any(|e| (e.x, e.y) == (x, y) && matches!(&e.kind, EntKind::Thing(t) if t == "cold") && self.ent_live(e)) || self.db.maps.get(&self.map.id).is_some_and(|m| m.out.iter().any(|o| (o.0, o.1) == (x, y) && o.2.eval(&self.env())))
    }

    /// Is this a lamp with nothing in it? In Mosswater they burn moths, and the moths have died.
    pub(crate) fn lamp_empty(&self, x: i32, y: i32) -> bool {
        self.map.id == "msw_hamlet" && self.save.var("q.msw_moths") < 100 && self.map.tile(x, y) == 'l'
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
                EntKind::Thing(t) if t == "lantern" || t == "lampshade" && self.ent_live(e) => Some(((e.x, e.y), 3.6)),
                EntKind::Thing(t) if matches!(t.as_str(), "stet" | "tear" | "tall_candle" | "draft1" | "draft2" | "draft3") && self.ent_live(e) => Some(((e.x, e.y), 5.0)),
                EntKind::Npc(n) if n == "hlm_osric_night" && self.ent_live(e) => Some(((e.x, e.y), 3.6)),
                // The Wyrm glows.
                EntKind::Npc(n) if n.starts_with("dph_wyrm") => Some(((e.x, e.y), 6.0)),
                _ => None,
            })
            .collect();
        // (In the mines the white is seen in the dark too.)
        if self.map.theme == "mine" && self.map.dark > 0 {
            out.extend((0..self.map.w * self.map.h).filter(|i| self.map.tiles[*i as usize] == '%').map(|i| ((i % self.map.w, i / self.map.w), 1.5)));
        }
        out.extend(self.shown_lights());
        out.extend(self.save.tiles.iter().filter(|t| t.0 == self.map.id && t.3 == '%').map(|t| ((t.1, t.2), 1.5)));
        out
    }

    /// What the light of the place depends on besides the hour.
    pub(crate) fn odd_key(&self) -> usize {
        self.map.ents.iter().filter(|e| matches!(&e.kind, EntKind::Thing(t) if matches!(t.as_str(), "fire" | "lantern" | "lampshade" | "stet" | "tear" | "tall_candle" | "draft1" | "draft2" | "draft3")) && self.ent_live(e)).count() * 2
            + self.lamps_out() as usize
            + self.db.maps.get(&self.map.id).map_or(0, |m| m.out.iter().filter(|o| o.2.eval(&self.env())).count() * 1000)
            + self.map.ents.iter().filter(|e| matches!(&e.kind, EntKind::Thing(t) if t == "cold") && self.ent_live(e)).count() * 1000
            + self.staged.more.colour as usize * 100_000
            + self.shown_lights().len() * 10_000_000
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
        What::Walk(all) => {
            // A step is two beats long.
            if s.k % 2 == 0 {
                let mut going = false;
                for w in all.iter_mut() {
                    match w.path.pop_front() {
                        Some(p) => {
                            going = true;
                            g.pace(w.who, p, 280);
                        }
                        None => {
                            if let (true, Some(EntKind::Npc(id))) = (w.off, w.who.and_then(|i| g.map.ents.get(i)).map(|e| e.kind.clone())) {
                                w.off = false;
                                g.hide(&id);
                            }
                        }
                    }
                }
                if !going {
                    s.k = i32::MAX - 1;
                }
            }
            i32::MAX
        }
        What::Fly { name, from, to, stays } => {
            let n = flight(*from, *to);
            if s.k == n && *stays {
                g.put(&name.clone(), *to);
            }
            n + 2
        }
        What::Lights(_) => RISE + 5,
        What::Fall(who) => {
            if s.k == 1 {
                g.staged.fallen.extend(who.iter().cloned());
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
        What::More(m) => g.more_beat(m, &mut s.k),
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

/// So many beats is a thing in the air.
fn flight(from: (i32, i32), to: (i32, i32)) -> i32 {
    ((to.0 - from.0).abs().max((to.1 - from.1).abs()) + 2).clamp(4, 10)
}

/// What is in the air: the picture, where it is on the ground, how high above that, and
/// whether it looks the other way.
fn aloft(s: &Scene) -> Vec<(String, f32, f32, f32, bool)> {
    match &s.what {
        What::Fly { name, from, to, .. } if s.k <= flight(*from, *to) => {
            let t = s.k as f32 / flight(*from, *to) as f32;
            let (dx, dy) = ((to.0 - from.0) as f32, (to.1 - from.1) as f32);
            // An arrow flies flat, and what is heavy or light in a bow.
            let bow = if name == "arrow" { 0.0 } else { dx.hypot(dy).clamp(1.5, 8.0) * 0.3 };
            let high = 0.7 * (1.0 - t * t) + bow * 4.0 * t * (1.0 - t);
            vec![(name.clone(), from.0 as f32 + dx * t, from.1 as f32 + dy * t, high, dx < 0.0)]
        }
        What::Lights(all) => all
            .iter()
            .filter_map(|&(x, y)| {
                let t = (s.k - (hash(x * 3, y) % 5) as i32) as f32 / RISE as f32;
                (0.0..=1.0).contains(&t).then(|| ("light".to_string(), x as f32, y as f32, 0.6 + UP * t * t, false))
            })
            .collect(),
        _ => Vec::new(),
    }
}

pub(crate) fn paint(g: &mut Game, s: &Scene) {
    g.paint_view();
    for (name, x, y, high, mirror) in aloft(s) {
        let fly = format!("{name}.fly");
        let has = |n: &str| g.sprites.has(n);
        let Some(spr) = thing_sprite(&fly, &has).or_else(|| thing_sprite(&name, &has)) else { continue };
        let (u, v) = (x - (g.page.0 * PAGE_W) as f32 + 0.5, y - (g.page.1 * PAGE_H) as f32 + FOOT);
        let (px, py, k) = g.stage.dio.cam.project(u, v, high);
        let scale = ((3.0 * k).round() as i32).max(2);
        g.act(&spr, px as i32 - 8 * scale + VIEW.x, py as i32 - 12 * scale + VIEW.y, scale, Blit { mirror, ..Blit::default() }, Act::Still, g.view());
    }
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
