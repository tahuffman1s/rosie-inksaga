//! A house of one's own: who owns which, what stands in it and where, and what it is good
//! for. The houses, the furniture and the letters are data (`data/db/home.db`: `[house]`
//! `[piece]` `[letter]` `[page]`; doors are put on the maps of the towns by `[more]` blocks in
//! `data/maps/homes.map`). A piece of furniture is an item of the kind `home` while it is
//! carried. What stands in the houses is in [`Homes`], a part of the save. The chests are
//! in `home_store`.
//!
//! For others: [`Game::home`] is the house that counts as home, and [`Game::spouse_spot`] a
//! free place in it.

use super::home_store::{self, Store};
use super::menu::{icon_of, pager, row_in, Row};
use super::stage::Act;
use super::turn::{self, Way, WAYS};
use super::{lock, Dirty, Game, Input, Mode, H, PANEL, VIEW, W};
use crate::data::Block;
use crate::db::{item_parts, walkable, Db, EntKind};
use crate::gfx::{self, rect, Blit, Sprite, Sprites, CLEAR};
use crate::script::{parse_cond, Cond, Opt, Stmt};
use crate::world::{self, Ent, Map};
use rosie_app::rosie_platform::Rect;
use rosie_app::rosie_ui::text::Align;
use serde::{Deserialize, Serialize};
use std::collections::{BTreeMap, BTreeSet, VecDeque};
use std::rc::Rc;

/// The symbols of what the houses put on the map: furniture, and who is at home.
const SYM: u32 = 0xEC00;
const FOLK: u32 = 0xED00;

// ------------------------------------------------------------ what there is

#[derive(Clone, Copy, Debug, Default, PartialEq, Eq)]
pub enum On {
    #[default]
    Floor,
    /// Under everything else: a rug.
    Rug,
    Wall,
    Window,
    /// On all the walls, or all over the floor.
    Paper,
    Boards,
}

/// What an item of the kind `home` is when it stands somewhere.
#[derive(Clone, Debug, Default)]
pub struct Fitting {
    pub id: String,
    /// The tile it is on the map (`db::TILE_NAMES`): how it stands, whether one can walk on it.
    pub ch: char,
    pub on: On,
    pub sprite: String,
    /// What it is good for: sleep store desk mirror read fish trophy bath.
    pub does: String,
    /// What it is to those who look at it: plant lamp book fish ...
    pub tags: Vec<String>,
    /// What there is to say about it.
    pub words: Vec<String>,
}

#[derive(Clone, Debug, Default)]
pub struct HouseDef {
    pub id: String,
    pub name: String,
    /// The region it is in (what a map's id begins with).
    pub region: String,
}

/// Post.
#[derive(Clone, Debug, Default)]
pub struct Letter {
    pub id: String,
    pub from: String,
    pub cond: Option<Cond>,
    pub gives: Option<(String, i32)>,
    pub text: Vec<String>,
}

#[derive(Clone, Debug, Default)]
pub struct Lore {
    pub pieces: BTreeMap<String, Fitting>,
    pub houses: BTreeMap<String, HouseDef>,
    pub letters: BTreeMap<String, Letter>,
    /// What one can read in the books on the shelf.
    pub pages: Vec<String>,
}

impl Lore {
    pub fn read(&mut self, b: &Block, errs: &mut Vec<String>) {
        let at = b.at();
        let id = b.id.clone();
        let list = |k: &str| -> Vec<String> { b.get(k).unwrap_or("").split_whitespace().map(|s| s.to_string()).collect() };
        let lines: Vec<String> = b.raw_named("script").map(|l| l.iter().map(|(_, t)| t.trim().to_string()).filter(|t| !t.is_empty() && !t.starts_with('#')).collect()).unwrap_or_default();
        match b.kind.as_str() {
            "piece" => {
                let on = match b.str("on", "floor").as_str() {
                    "floor" => On::Floor,
                    "rug" => On::Rug,
                    "wall" => On::Wall,
                    "window" => On::Window,
                    "paper" => On::Paper,
                    "boards" => On::Boards,
                    o => {
                        errs.push(format!("{at}: on = {o}: floor rug wall window paper boards"));
                        On::Floor
                    }
                };
                let ch = b.str("as", ".").chars().next().unwrap_or('.');
                self.pieces.insert(id.clone(), Fitting { id, ch, on, sprite: b.str("sprite", ""), does: b.str("does", ""), tags: list("tags"), words: lines });
            }
            "house" => {
                self.houses.insert(id.clone(), HouseDef { name: b.str("name", &id), region: b.str("region", &id), id });
            }
            "letter" => {
                let cond = b.get("when").and_then(|c| parse_cond(c).map_err(|e| errs.push(format!("{at}: when = {c}: {e}"))).ok());
                let gives = list("gives");
                let gives = gives.first().map(|i| (i.clone(), gives.get(1).and_then(|n| n.parse().ok()).unwrap_or(1)));
                self.letters.insert(id.clone(), Letter { id, from: b.str("from", ""), cond, gives, text: lines });
            }
            _ => self.pages.extend(lines),
        }
    }

    /// What a carried thing would be if it stood somewhere (a better one is still the same).
    pub fn fitting(&self, item: &str) -> Option<&Fitting> {
        self.pieces.get(item_parts(item).0)
    }

    /// For the checker.
    pub fn faults(&self, db: &Db, sprites: &Sprites) -> Vec<(String, String)> {
        let mut out = Vec::new();
        for p in self.pieces.values() {
            let at = format!("piece {}", p.id);
            if db.items.get(&p.id).is_none_or(|i| i.kind != "home") {
                out.push((at.clone(), "no [item] of the kind home has its name".into()));
            }
            if !sprites.has(&p.sprite) {
                out.push((at.clone(), format!("no sprite {:?}", p.sprite)));
            }
            if p.on == On::Floor && !crate::db::TILE_NAMES.iter().any(|t| t.0 == p.ch) {
                out.push((at, format!("as = {}: no such tile", p.ch)));
            }
        }
        for i in db.items.values().filter(|i| i.kind == "home" && !self.pieces.contains_key(&i.id)) {
            out.push((format!("item {}", i.id), "there is no [piece] for it".into()));
        }
        for h in self.houses.keys().filter(|h| !db.maps.contains_key(&format!("home_{h}"))) {
            out.push((format!("house {h}"), format!("no map home_{h}")));
        }
        for l in self.letters.values() {
            let at = format!("letter {}", l.id);
            if !db.npcs.contains_key(&l.from) && !l.from.contains(' ') {
                out.push((at.clone(), format!("from = {}: nobody", l.from)));
            }
            if l.gives.as_ref().is_some_and(|(i, _)| !db.items.contains_key(i)) || l.text.is_empty() {
                out.push((at, "gives = an item, and some text".into()));
            }
        }
        out
    }
}

// ------------------------------------------------------------ what is theirs

#[derive(Clone, Debug, Default, PartialEq, Serialize, Deserialize)]
#[serde(default)]
pub struct Placed {
    /// The item it was, and will be again.
    pub id: String,
    pub x: i32,
    pub y: i32,
    /// Which of [`WAYS`] it faces.
    pub way: u8,
    /// Which chest of [`Homes::chests`] it is, which fish (`pike:84`) or whose head.
    pub what: String,
}

#[derive(Clone, Debug, Default, PartialEq, Serialize, Deserialize)]
#[serde(default)]
pub struct House {
    /// Since what day of the game.
    pub since: i64,
    pub wall: String,
    pub floor: String,
    pub pieces: Vec<Placed>,
}

#[derive(Clone, Debug, Default, PartialEq, Serialize, Deserialize)]
#[serde(default)]
pub struct Chest {
    pub name: String,
    pub gold: i32,
    pub items: BTreeMap<String, i32>,
    /// So many of these are not theirs.
    pub hot: BTreeMap<String, i32>,
}

impl Chest {
    pub fn empty(&self) -> bool {
        self.gold == 0 && self.items.is_empty()
    }
    pub fn count(&self) -> i32 {
        self.items.values().sum()
    }
}

/// A chest that was taken up with everything in it.
#[derive(Clone, Debug, Default, PartialEq, Serialize, Deserialize)]
pub struct Packed {
    pub id: String,
    pub chest: String,
}

#[derive(Clone, Debug, Default, PartialEq, Serialize, Deserialize)]
#[serde(default)]
pub struct Homes {
    /// The house they slept in last, or bought first.
    pub main: String,
    pub next: u32,
    /// The day of the last letter, and those that were read.
    pub post: i64,
    pub had: BTreeSet<String>,
    /// The day the cat came in, or comes back; 0: there is none.
    pub cat: i64,
    pub own: BTreeMap<String, House>,
    pub chests: BTreeMap<String, Chest>,
    pub packed: Vec<Packed>,
}

impl Homes {
    /// The variables that go with the houses, for a tale that begins again.
    pub fn keep(&self) -> BTreeMap<String, i32> {
        self.own.keys().map(|h| (format!("home_own_{h}"), 1)).collect()
    }
}

/// Where home is.
#[derive(Clone, Debug, PartialEq)]
pub struct HomeAt {
    pub id: String,
    /// The map of its rooms, and where one stands who has come in.
    pub map: String,
    pub inside: (i32, i32),
    /// Its door: the map outside, and the tile.
    pub door: (String, i32, i32),
}

// ------------------------------------------------------------ the screens

pub(crate) enum Ui {
    Arrange(Arrange),
    Store(Store),
}

/// What is in the hand and looks for a place.
#[derive(Clone, Debug, PartialEq)]
enum Hand {
    /// One of the bag, or a chest that is carried with all that is in it.
    Bag(String),
    Packed(usize),
}

#[derive(Default)]
pub(crate) struct Arrange {
    /// Which of the pieces of the house is chosen.
    pub sel: Option<usize>,
    hand: Option<Hand>,
    note: String,
    /// The list is open: which one (things, walls, floors), and its page.
    list: Option<(usize, usize)>,
}

const LISTS: [(&str, &str); 3] = [("Things", "icon.bag"), ("Walls", "icon.home.brush"), ("Floors", "icon.home.boards")];
const ROWS: usize = 8;

/// The rooms as they were built, with nothing in them.
pub(crate) struct Room {
    base: Map,
    door: (i32, i32),
}

impl Room {
    /// The tile one steps on when one comes in.
    pub fn front(&self) -> (i32, i32) {
        around(self.door).into_iter().find(|p| walkable(self.base.tile(p.0, p.1))).unwrap_or(self.door)
    }
}

pub(super) fn around(p: (i32, i32)) -> [(i32, i32); 4] {
    [(p.0, p.1 - 1), (p.0 - 1, p.1), (p.0 + 1, p.1), (p.0, p.1 + 1)]
}


/// `top` laid over `under`.
fn over(top: &Sprite, under: &Sprite) -> Sprite {
    if (top.w, top.h) != (under.w, under.h) {
        return top.clone();
    }
    Sprite { w: under.w, h: under.h, px: top.px.iter().zip(&under.px).map(|(a, b)| if *a == CLEAR { *b } else { *a }).collect() }
}

/// A head on a board: the wall twice as fine, the board, and on it the beast made small.
fn mounted(wall: &Sprite, beast: &Sprite) -> Sprite {
    let (w, h) = (32, 32);
    let mut px: Vec<u8> = (0..w * h).map(|i| wall.px[((i / w * wall.h / h) * wall.w + i % w * wall.w / w) as usize]).collect();
    let b = turn::crop(beast, 0);
    for y in 2..29 {
        for x in 3..29 {
            // A shield: straight above, and pointed below.
            let narrow = ((y - 19).max(0) * 13 / 10).min(12);
            let (l, r) = (3 + narrow, 28 - narrow);
            if x >= l && x <= r {
                px[(y * w + x) as usize] = if x == l || x == r || y == 2 || y == 28 { 1 } else if x == l + 1 || x == r - 1 || y == 3 { 6 } else { 9 };
            }
        }
    }
    let side = b.w.max(b.h).max(1);
    let (bw, bh) = ((b.w * 20 / side).max(1), (b.h * 20 / side).max(1));
    for y in 0..bh {
        for x in 0..bw {
            // The mean of what a dot stands for, so that small things do not fall out.
            let (x0, x1, y0, y1) = (x * b.w / bw, ((x + 1) * b.w / bw).max(x * b.w / bw + 1), y * b.h / bh, ((y + 1) * b.h / bh).max(y * b.h / bh + 1));
            let on: Vec<i32> = (y0..y1).flat_map(|v| (x0..x1).map(move |u| (u, v))).map(|(u, v)| b.px[(v * b.w + u) as usize]).filter(|p| *p != CLEAR).map(|p| p as i32).collect();
            if on.len() as i32 * 2 >= (x1 - x0) * (y1 - y0) {
                let mean = on.iter().sum::<i32>() / on.len().max(1) as i32;
                // Light, before the dark board.
                px[((y + 4 + (20 - bh) / 2) * w + x + 16 - bw / 2) as usize] = if mean < 5 { 1 } else { (mean + 3).min(15) as u8 };
            }
        }
    }
    Sprite { w, h, px }
}

/// Where the lodgers' chest stands in a room with this strongbox, if it has one (`night.rs`
/// has to know as well: nobody lies down on it).
pub(super) fn box_at(db: &crate::db::Db, m: &crate::world::Map, coffer: Option<(i32, i32)>) -> Option<(i32, i32)> {
    let from = super::jobs::way_in(db, m)?;
    let not: Vec<(i32, i32)> = coffer.into_iter().collect();
    super::jobs::free_spot(m, from, &not, &|x, y| {
        let wall = |p: (i32, i32)| matches!(m.tile(p.0, p.1), '#' | 'v' | '^');
        let busy = around((x, y)).iter().any(|p| matches!(m.tile(p.0, p.1), 'c' | 'h' | 'n' | '+' | '<' | '>' | 'q'));
        let walls = around((x, y)).iter().filter(|p| wall(**p)).count() as i64;
        (!busy && walls > 0).then(|| 40 - walls * 12 - if wall((x, y - 1)) { 14 } else { 0 } + (super::hash(x, y) % 5) as i64)
    })
}

impl Game {
    // -------------------------------------------------------- for others

    /// The house that counts as home: where they slept last, else the first they bought.
    pub fn home(&self) -> Option<HomeAt> {
        let h = &self.save.home;
        let id = if h.own.contains_key(&h.main) { h.main.clone() } else { h.own.keys().next()?.clone() };
        let map = format!("home_{id}");
        let room = room_of(&self.db, &map)?;
        let door = room.base.ents.iter().find_map(|e| if let EntKind::Warp { map, to } = &e.kind { Some((map.clone(), to.clone())) } else { None })?;
        let (x, y) = world::build(&self.db, &door.0)?.spot(&door.1)?;
        Some(HomeAt { id, inside: room.front(), map, door: (door.0, x, y) })
    }

    /// A place for somebody in the house the party is in, if that is their home: free, in
    /// nobody's way, best on a chair. The same for a few hours; None: it is another map, or
    /// there is no room.
    pub(crate) fn spouse_spot(&self) -> Option<(i32, i32)> {
        if self.home()?.map != self.map.id {
            return None;
        }
        self.free_seat(17, &|_| 0)
    }

    // -------------------------------------------------------- the map

    /// The id of the house the party stands in, if it is theirs.
    pub(crate) fn home_here(&self) -> Option<&str> {
        self.map.id.strip_prefix("home_").filter(|h| self.save.home.own.contains_key(*h))
    }
    fn house(&self) -> Option<&House> {
        self.save.home.own.get(self.map.id.strip_prefix("home_")?)
    }
    fn house_mut(&mut self) -> Option<&mut House> {
        let id = self.map.id.strip_prefix("home_")?;
        self.save.home.own.get_mut(id)
    }
    fn fit(&self, p: &Placed) -> Option<&Fitting> {
        self.db.lore.fitting(&p.id)
    }

    /// A map was loaded: what the houses have to do with it.
    pub(crate) fn home_map(&mut self) {
        self.home_vars();
        if self.home_here().is_some() {
            self.home_lay();
            self.home_folk();
        } else if self.map.kind == "interior" {
            self.lodgers_chest();
        }
    }

    /// Put the furniture on the map as the save has it.
    pub(crate) fn home_lay(&mut self) {
        let Some(base) = world::build(&self.db, &self.map.id) else { return };
        let Some(house) = self.house().cloned() else { return };
        self.map.tiles = base.tiles.clone();
        self.map.dark = base.dark;
        self.map.ents.retain(|e| !(SYM..FOLK).contains(&(e.sym as u32)));
        let mut lit = base.tiles.iter().any(|c| matches!(c, 'h' | 'l'));
        for (i, p) in house.pieces.iter().enumerate() {
            let Some(f) = self.fit(p).cloned() else { continue };
            if f.on == On::Floor {
                self.map.set(p.x, p.y, f.ch);
                lit |= matches!(f.ch, 'h' | 'l');
            }
            if f.on != On::Rug && !(f.on == On::Floor && walkable(f.ch)) && (!f.does.is_empty() || !f.words.is_empty() || matches!(f.ch, 'h' | 'n')) {
                self.map.ents.push(Ent { sym: char::from_u32(SYM + i as u32).unwrap_or('?'), x: p.x, y: p.y, kind: EntKind::Thing("home".into()), cond: None, nth: 0 });
            }
        }
        // At night one sees no more than one's own lantern shows, without a lamp.
        let hour = self.env().hour();
        if !lit && self.save.settings.nights && super::sky::daylight(hour) < 0.7 {
            self.map.dark = 1;
        }
        self.dio_key.clear();
    }

    /// The variables that the talk is about: what is in this house, or in the window of the
    /// one in this town.
    fn home_vars(&mut self) {
        if self.save.home.own.is_empty() {
            return;
        }
        let old: Vec<String> = self.save.vars.keys().filter(|k| ["home_win_", "home_is_", "home_here", "home_many", "home_bare"].iter().any(|p| k.starts_with(p))).cloned().collect();
        for k in old {
            self.save.set(&k, 0);
        }
        let region = self.map.id.split('_').next().unwrap_or("").to_string();
        let inside = self.home_here().map(|h| h.to_string());
        let near = self.db.lore.houses.values().find(|h| self.save.home.own.contains_key(&h.id) && (inside.as_deref() == Some(&h.id) || (inside.is_none() && h.region == region))).map(|h| h.id.clone());
        let Some(id) = near else { return };
        let (Some(house), Some(room)) = (self.save.home.own.get(&id).cloned(), room_of(&self.db, &format!("home_{id}"))) else { return };
        self.save.set("home_here", 1);
        let n = house.pieces.len();
        self.save.set("home_many", (n >= 14) as i32);
        self.save.set("home_bare", (n < 4) as i32);
        for p in &house.pieces {
            let Some(f) = self.fit(p).cloned() else { continue };
            for t in &f.tags {
                self.save.set(&format!("home_is_{t}"), 1);
                // Right behind the glass, or on the frame of it.
                if room.base.tile(p.x, p.y - 1) == 'v' || room.base.tile(p.x, p.y) == 'v' {
                    self.save.set(&format!("home_win_{t}"), 1);
                }
            }
        }
        if self.save.home.cat > 0 && self.today() >= self.save.home.cat {
            self.save.set("home_is_cat", 1);
        }
    }

    /// Of the free places of this room the best by `rank` (lower is better), where somebody can
    /// stand and nothing is cut off. The same for a few hours.
    fn free_seat(&self, salt: u32, rank: &dyn Fn((i32, i32)) -> i32) -> Option<(i32, i32)> {
        let room = room_of(&self.db, &self.map.id)?;
        let front = room.front();
        let when = self.today() as u32 * 4 + self.env().hour() as u32 / 6;
        let mut can: Vec<(i32, u32, (i32, i32))> = Vec::new();
        for y in 0..self.map.h {
            for x in 0..self.map.w {
                let p = (x, y);
                let ch = self.map.tile(x, y);
                let near = (x - front.0).abs() + (y - front.1).abs() <= 1;
                if !matches!(ch, '.' | ',' | '_' | 'q') || near || p == (self.save.x, self.save.y) || self.map.ents.iter().any(|e| (e.x, e.y) == p) {
                    continue;
                }
                let seat = if ch == 'q' { 0 } else { 6 };
                can.push((rank(p) + seat, super::hash(x * 31 + salt as i32, y * 17 + when as i32), p));
            }
        }
        can.sort();
        let others: Vec<(i32, i32)> = self.map.ents.iter().filter(|e| matches!(e.kind, EntKind::Npc(_))).map(|e| (e.x, e.y)).collect();
        can.into_iter().map(|c| c.2).find(|p| {
            let mut shut = others.clone();
            shut.push(*p);
            self.all_reached(&room, &self.map, &shut)
        })
    }

    /// Those who are at home: companions who do not walk along, the cat, and the post.
    fn home_folk(&mut self) {
        self.map.ents.retain(|e| !(FOLK..FOLK + 64).contains(&(e.sym as u32)));
        let mut n = 0;
        let mut put = |g: &mut Game, kind: EntKind, at: Option<(i32, i32)>| {
            let Some((x, y)) = at else { return };
            g.map.ents.push(Ent { sym: char::from_u32(FOLK + n).unwrap_or('?'), x, y, kind, cond: None, nth: 0 });
            n += 1;
        };
        let today = self.today();
        let id = self.home_here().unwrap_or("").to_string();
        let main = self.home().is_some_and(|h| h.id == id);
        if main && self.letter().is_some() {
            let front = room_of(&self.db, &self.map.id).map_or((0, 0), |r| r.front());
            let at = self.free_seat(3, &|p| ((p.0 - front.0).abs() + (p.1 - front.1).abs()) * 10);
            put(self, EntKind::Thing("home_post".into()), at);
        }
        if main {
            let h = &self.save.home;
            let house = &h.own[&id];
            // It comes when there is something to lie on.
            if h.cat == 0 && today >= house.since + 3 && house.pieces.len() >= 5 {
                self.save.home.cat = today;
            }
            if self.save.home.cat > 0 && today >= self.save.home.cat {
                let warm: Vec<(i32, i32)> = (0..self.map.w * self.map.h).map(|i| (i % self.map.w, i / self.map.w)).filter(|p| self.map.tile(p.0, p.1) == 'h').collect();
                let rugs: Vec<(i32, i32)> = self.house().map_or(Vec::new(), |h| h.pieces.iter().filter(|p| self.fit(p).is_some_and(|f| f.on == On::Rug || f.tags.iter().any(|t| t == "basket"))).map(|p| (p.x, p.y)).collect());
                let at = self.free_seat(5, &|p| if rugs.contains(&p) { 0 } else if warm.iter().any(|w| (w.0 - p.0).abs() + (w.1 - p.1).abs() == 1) { 3 } else { 7 });
                put(self, EntKind::Npc("home_cat".into()), at);
            }
            // One or two of them at a time, and not the same ones every day.
            let mut idle: Vec<String> = self.save.heroes.iter().map(|h| h.id.clone()).filter(|h| h != "wren" && !self.save.party.contains(h) && self.db.npcs.contains_key(&format!("home_{h}"))).collect();
            idle.sort_by_key(|h| super::jobs::hash(&format!("{h}{today}")));
            for (k, h) in idle.iter().take(2).enumerate() {
                let at = self.free_seat(40 + k as u32, &|_| 0);
                put(self, EntKind::Npc(format!("home_{h}")), at);
            }
        }
        // And the one they are married to, on what seat is left.
        self.heart_map();
    }

    /// Would one get everywhere where one has to: from the door to all that is of use, and to
    /// where the leader stands? `shut`: more places one cannot walk on.
    fn all_reached(&self, room: &Room, map: &Map, shut: &[(i32, i32)]) -> bool {
        let open = |p: (i32, i32)| walkable(map.tile(p.0, p.1)) && !shut.contains(&p) && !map.ents.iter().any(|e| (e.x, e.y) == p && e.sym as u32 >= SYM && matches!(&e.kind, EntKind::Thing(t) if t == "home_post"));
        let mut seen = BTreeSet::from([room.door]);
        let mut todo = VecDeque::from([room.door]);
        while let Some(p) = todo.pop_front() {
            for n in around(p) {
                if open(n) && seen.insert(n) {
                    todo.push_back(n);
                }
            }
        }
        if seen.len() < 2 || (self.map.id == map.id && walkable(map.tile(self.save.x, self.save.y)) && self.map.inside(self.save.x, self.save.y) && !seen.contains(&(self.save.x, self.save.y))) {
            return false;
        }
        let of_use = (0..map.w * map.h).map(|i| (i % map.w, i / map.w)).filter(|p| match map.tile(p.0, p.1) {
            'h' | 'n' | 'b' => true,
            ch => !walkable(ch) && self.house().is_some_and(|h| h.pieces.iter().any(|q| (q.x, q.y) == *p && self.fit(q).is_some_and(|f| f.on == On::Floor && !f.does.is_empty()))),
        });
        let mut all = of_use.chain(shut.iter().copied());
        all.all(|p| around(p).iter().any(|n| seen.contains(n)))
    }

    /// May this stand there? `skip`: the piece that is moved there.
    fn may_stand(&self, room: &Room, f: &Fitting, at: (i32, i32), skip: Option<usize>) -> Result<(), &'static str> {
        let Some(house) = self.house() else { return Err("") };
        let was = room.base.tile(at.0, at.1);
        let taken = |on: &dyn Fn(On) -> bool| house.pieces.iter().enumerate().any(|(i, p)| Some(i) != skip && (p.x, p.y) == at && self.fit(p).is_some_and(|f| on(f.on)));
        match f.on {
            On::Floor => {
                if !matches!(was, '.' | ',' | '_') || room.base.ents.iter().any(|e| (e.x, e.y) == at) {
                    return Err("It has to stand on the floor.");
                }
                if taken(&|o| o == On::Floor) {
                    return Err("There is something there already.");
                }
                if walkable(f.ch) {
                    return Ok(());
                }
                if at == (self.save.x, self.save.y) {
                    return Err("You are standing there.");
                }
                if at == room.front() {
                    return Err("Nobody could come in any more.");
                }
                // As it would be.
                let mut m = Map { id: self.map.id.clone(), w: room.base.w, h: room.base.h, tiles: room.base.tiles.clone(), ..Default::default() };
                for (_, p) in house.pieces.iter().enumerate().filter(|(i, _)| Some(*i) != skip) {
                    if let Some(o) = self.fit(p).filter(|o| o.on == On::Floor) {
                        m.set(p.x, p.y, o.ch);
                    }
                }
                m.set(at.0, at.1, f.ch);
                let shut = [at];
                let must: &[(i32, i32)] = if f.does.is_empty() && !matches!(f.ch, 'h' | 'n' | 'b') { &[] } else { &shut };
                if self.all_reached(room, &m, must) { Ok(()) } else { Err("Nobody could get past it there.") }
            }
            On::Rug if !matches!(was, '.' | ',' | '_') => Err("It has to lie on the floor."),
            On::Rug if taken(&|o| o == On::Rug) => Err("There is a rug there already."),
            On::Rug => Ok(()),
            On::Wall if was != '#' || !matches!(room.base.tile(at.0, at.1 + 1), '.' | ',' | '_' | 'h') => Err("It has to hang on a wall."),
            On::Window if was != 'v' => Err("That goes on a window."),
            On::Wall | On::Window if taken(&|o| matches!(o, On::Wall | On::Window)) => Err("There is something there already."),
            On::Wall | On::Window => Ok(()),
            On::Paper | On::Boards => Err(""),
        }
    }

    // -------------------------------------------------------- how it looks

    /// The sprite of a tile in a house of theirs, where it is not that of the theme.
    pub(crate) fn home_sprite(&self, ch: char, x: i32, y: i32) -> Option<Rc<Sprite>> {
        let house = self.house()?;
        let find = |rug: bool| house.pieces.iter().filter(|p| (p.x, p.y) == (x, y)).find_map(|p| self.fit(p).filter(|f| f.on == if rug { On::Rug } else { On::Floor }).map(|f| (p, f)));
        if matches!(ch, '.' | ',') {
            let laid = self.db.lore.fitting(&house.floor).map(|f| f.sprite.clone());
            let rug = find(true);
            if laid.is_none() && rug.is_none() {
                return None;
            }
            let floor = match laid {
                Some(name) => self.sprites.get(&name).cloned(),
                None => {
                    let names = self.db.themes.get(&self.map.theme)?.tiles.get(&'.')?;
                    self.sprites.get(&names[(super::hash(x, y) % names.len().max(1) as u32) as usize]).cloned()
                }
            }?;
            let Some((p, f)) = rug else { return Some(floor) };
            let rug = self.sprites.get(&f.sprite)?;
            return Some(Rc::new(over(&turn::turned(rug, '_', WAYS[p.way as usize % 4]), &floor)));
        }
        let (p, f) = find(false).filter(|(_, f)| f.ch == ch)?;
        // Chairs and the like are drawn from their sides.
        let side = |s: &str| self.sprites.get(&format!("{}.{s}", f.sprite)).cloned();
        match WAYS[p.way as usize % 4] {
            Way::North => side("u"),
            Way::West => side("l"),
            Way::East => side("l").map(|s| Rc::new(turn::mirror(&s))),
            Way::South => None,
        }
        .or_else(|| self.sprites.get(&f.sprite).cloned())
    }

    /// Which way a tile of the house faces, if it was put there.
    pub(crate) fn home_way(&self, ch: char, x: i32, y: i32) -> Option<Way> {
        let house = self.house()?;
        if matches!(ch, '.' | ',') {
            let rug = house.pieces.iter().any(|p| (p.x, p.y) == (x, y) && self.fit(p).is_some_and(|f| f.on == On::Rug));
            return (rug || !house.floor.is_empty()).then_some(Way::South);
        }
        let (p, f) = house.pieces.iter().filter(|p| (p.x, p.y) == (x, y)).find_map(|p| Some((p, self.fit(p).filter(|f| f.on == On::Floor && f.ch == ch)?)))?;
        Some(if self.sprites.has(&format!("{}.l", f.sprite)) { Way::South } else { WAYS[p.way as usize % 4] })
    }

    /// The front of a wall: its paper, and what hangs on it. `bare`: as the theme has it.
    pub(crate) fn home_wall(&self, ch: char, x: i32, y: i32, bare: Rc<Sprite>) -> Rc<Sprite> {
        let Some(house) = self.house().filter(|_| matches!(ch, '#' | 'v')) else { return bare };
        let mut s = bare.clone();
        if let Some(paper) = self.db.lore.fitting(&house.wall).and_then(|f| self.sprites.get(&f.sprite)) {
            s = if ch == '#' {
                paper.clone()
            } else {
                // The window itself, out of the wall it is in.
                let mut cut = (*bare).clone();
                for (i, p) in cut.px.iter_mut().enumerate() {
                    let (u, v) = (i as i32 % bare.w, i as i32 / bare.w);
                    if !(3..=12).contains(&u) || !(2..=12).contains(&v) {
                        *p = CLEAR;
                    }
                }
                Rc::new(over(&cut, paper))
            };
        }
        for p in house.pieces.iter().filter(|p| (p.x, p.y) == (x, y)) {
            let Some(f) = self.fit(p).filter(|f| matches!(f.on, On::Wall | On::Window)) else { continue };
            if let Some(beast) = self.db.monsters.get(&p.what).filter(|_| f.does == "trophy").and_then(|m| self.sprites.get(&m.sprite)) {
                return Rc::new(mounted(&s, beast));
            }
            if let Some(t) = self.sprites.get(&f.sprite) {
                s = Rc::new(over(t, &s));
            }
        }
        s
    }

    /// Beside a desk where one can enchant?
    pub(crate) fn home_desk(&self) -> bool {
        let Some(house) = self.house() else { return false };
        around((self.save.x, self.save.y)).iter().any(|n| house.pieces.iter().any(|p| (p.x, p.y) == *n && self.fit(p).is_some_and(|f| f.does == "desk")))
    }

    /// The button at the corner of the view, at home.
    pub(crate) fn home_corner(&mut self) {
        if self.home_here().is_none() {
            return;
        }
        let r = rect(VIEW.right() - 176, self.view().bottom() - if self.tall { 140 } else { 74 }, 166, 64);
        self.act_drawn(r, Act::Still, |g| g.icon_button(r, Some("icon.force"), "Arrange", 19, false, false));
    }

    // -------------------------------------------------------- what it is good for

    /// One of the things to say that was not said lately.
    fn one_of(&mut self, words: &[String]) -> Option<String> {
        if words.is_empty() {
            return None;
        }
        let known = |g: &Game, s: &String| g.save.heard.iter().rposition(|h| *h == super::life::line_id(s));
        let fresh: Vec<&String> = words.iter().filter(|w| known(self, w).is_none()).collect();
        let s = if fresh.is_empty() { words.iter().min_by_key(|w| known(self, w))?.clone() } else { fresh[self.rand_free(fresh.len() as i32) as usize].clone() };
        self.save.heard.retain(|h| *h != super::life::line_id(&s));
        self.remember(&s);
        Some(s)
    }

    /// Something of the house is touched.
    pub(crate) fn home_touch(&mut self, what: &str, x: i32, y: i32) {
        match what {
            "home_post" => return self.read_post(),
            "home_box" => return self.touch_box(),
            _ => {}
        }
        let db = self.db.clone();
        let Some((i, p, f)) = self.house().and_then(|h| h.pieces.iter().enumerate().filter(|(_, p)| (p.x, p.y) == (x, y)).find_map(|(i, p)| Some((i, p.clone(), db.lore.fitting(&p.id).filter(|f| f.on != On::Rug)?)))) else { return };
        match f.does.as_str() {
            "sleep" => {
                let opt = |label: &str, what: &str, then: &str| Opt { label: label.into(), cond: None, body: Rc::new(if what.is_empty() { Vec::new() } else { vec![Stmt::Home(what.into()), Stmt::Run(then.into())] }) };
                self.run(Rc::new(vec![Stmt::Choice(vec![opt("Sleep until morning.", "sleep", "home_morning"), opt("Lie down until evening.", "nap", "home_evening"), opt("Not now.", "", "")])]));
            }
            "store" => self.open_chest(&p.what.clone()),
            "desk" => self.craft("enchanting"),
            "mirror" => {
                self.mode = Mode::Maker(Box::new(super::look::Maker::new(self, false)));
                self.touch(Dirty::Screen);
            }
            "read" => {
                if let Some(s) = self.one_of(&db.lore.pages) {
                    self.say("", &s);
                }
            }
            "fish" | "trophy" => {
                let text = self.label_of(i);
                self.say("", &text);
            }
            _ if f.ch == 'n' => self.craft("smithing"),
            _ if f.ch == 'h' => self.craft("cooking"),
            _ => {
                if let Some(s) = self.one_of(&f.words) {
                    if f.does == "bath" {
                        self.save.clock_shift += 30;
                    }
                    self.say("", &s);
                }
            }
        }
    }

    /// What is written under a fish or a head.
    fn label_of(&self, i: usize) -> String {
        let Some(p) = self.house().and_then(|h| h.pieces.get(i)) else { return String::new() };
        if let Some((fish, cm)) = p.what.split_once(':') {
            let name = self.db.fish.get(fish).map_or("", |f| f.name.as_str());
            return format!("{name}, {cm} cm. Caught by {}.", self.save.hero("wren").map_or("Wren", |h| h.name.as_str()));
        }
        match self.db.monsters.get(&p.what) {
            Some(m) => format!("{}. {} of them so far.", m.name, self.save.beaten.get(&p.what).copied().unwrap_or(1)),
            None => "An empty board, with two nails in it.".into(),
        }
    }

    /// All that could hang on such a board, the best first.
    fn mounts(&self, f: &Fitting) -> Vec<String> {
        if f.does == "fish" {
            // For its kind.
            let mut v: Vec<(i32, String)> = self.save.fish.iter().filter_map(|(id, (_, cm))| Some((cm * 100 / self.db.fish.get(id)?.size.1.max(1), format!("{id}:{cm}")))).collect();
            v.sort_by(|a, b| b.cmp(a));
            return v.into_iter().map(|v| v.1).collect();
        }
        let mut v: Vec<(bool, i32, String)> = self.save.beaten.iter().filter_map(|(id, n)| Some((self.db.monsters.get(id)?, *n))).filter(|(m, n)| (m.boss || *n >= 3) && self.sprites.has(&m.sprite)).map(|(m, _)| (m.boss, m.level, m.id.clone())).collect();
        v.sort_by(|a, b| b.cmp(a));
        v.into_iter().map(|v| v.2).collect()
    }

    /// `home <what>` in a script.
    pub(crate) fn home_do(&mut self, what: &str) {
        if let Some(id) = what.strip_prefix("buy_") {
            let since = self.today();
            if self.db.lore.houses.contains_key(id) {
                self.save.home.own.entry(id.to_string()).or_insert(House { since, ..Default::default() });
                self.save.set(&format!("home_own_{id}"), 1);
                if self.save.home.main.is_empty() {
                    self.save.home.main = id.to_string();
                }
                // Those who lived there have gone from the map with the sale.
                self.lead = None;
            }
            return;
        }
        match what {
            "arrange" if self.home_here().is_some() => {
                self.path.clear();
                self.goal = None;
                self.onward = None;
                self.hush();
                self.mode = Mode::Home(Box::new(Ui::Arrange(Arrange::default())));
                self.touch(Dirty::Screen);
            }
            "sleep" | "nap" => {
                let db = self.db.clone();
                self.save.heal_all(&db);
                let env = self.env();
                let now = env.hour() * 60 + env.minute();
                let until = if what == "sleep" { 7 } else { 19 } * 60;
                self.save.clock_shift += (until - now).rem_euclid(1440);
                if let Some(h) = self.home_here().map(|h| h.to_string()) {
                    self.save.home.main = h;
                }
                self.mode = Mode::Field;
                self.write_save();
                // Another day: who is there, and is there post?
                self.home_map();
                if let Some(id) = self.next_chat("inn").filter(|_| what == "sleep") {
                    self.chat(&id);
                }
                self.touch(Dirty::Screen);
            }
            "box" => {
                self.save.home.chests.entry(format!("inn.{}", self.map.id)).or_default();
                self.open_chest(&format!("inn.{}", self.map.id));
            }
            "cat_out" => {
                self.save.home.cat = self.today() + 1;
                self.home_folk();
                self.touch(Dirty::Some);
            }
            // Who is spoken to says something that was not said yet.
            "talk" => {
                let env = self.env();
                let at = (self.save.x, self.save.y);
                let step = [(0, 1), (0, -1), (-1, 0), (1, 0)][self.save.dir as usize % 4];
                let who = self.map.ents.iter().filter(|e| e.sym as u32 >= FOLK).filter_map(|e| if let EntKind::Npc(id) = &e.kind { Some((((e.x - at.0 - step.0).abs() + (e.y - at.1 - step.1).abs()), id.clone())) } else { None }).min();
                let Some((_, who)) = who else { return };
                let lines: Vec<String> = self.db.barks.iter().filter(|b| !b.near && b.with.is_empty() && b.who.contains(&who) && b.cond.as_ref().is_none_or(|c| c.eval(&env))).flat_map(|b| b.lines.clone()).collect();
                if let Some(text) = self.one_of(&lines) {
                    self.pending.push_front(Stmt::Say { who, text });
                }
            }
            _ => {}
        }
    }

    // -------------------------------------------------------- post

    /// The next letter that is due.
    fn letter(&self) -> Option<&Letter> {
        let h = &self.save.home;
        let (env, today) = (self.env(), self.today());
        if h.own.values().all(|o| today <= o.since) || (h.post != 0 && today < h.post + 2) {
            return None;
        }
        let mut can: Vec<&Letter> = self.db.lore.letters.values().filter(|l| !h.had.contains(&l.id) && !self.dead(&l.from) && l.cond.as_ref().is_none_or(|c| c.eval(&env))).collect();
        // Not in the order of the book, but always the same one until it is read.
        can.sort_by_key(|l| (l.cond.is_none(), super::jobs::hash(&l.id)));
        can.into_iter().next()
    }

    fn read_post(&mut self) {
        let Some(l) = self.letter().cloned() else {
            self.home_folk();
            return;
        };
        self.save.home.had.insert(l.id.clone());
        self.save.home.post = self.today();
        self.map.ents.retain(|e| !matches!(&e.kind, EntKind::Thing(t) if t == "home_post"));
        let who = if self.db.npcs.contains_key(&l.from) { l.from.clone() } else { format!("\"{}", l.from) };
        let mut b: Vec<Stmt> = l.text.iter().map(|t| Stmt::Say { who: who.clone(), text: t.clone() }).collect();
        b.extend(l.gives.map(|(i, n)| Stmt::Give(i, n)));
        self.run(Rc::new(b));
    }

    // -------------------------------------------------------- a chest at an inn

    /// Where people take a room for the night there is a chest for their things.
    fn lodgers_chest(&mut self) {
        // (Highcalder in its bunting is there for a week and never again. And whatever became of
        // the host, a chest that was let stays.)
        let let_ = self.save.home.chests.contains_key(&format!("inn.{}", self.map.id));
        if self.map.id.starts_with("fal_") || (self.host().is_none() && !let_) {
            return;
        }
        let at = box_at(&self.db, &self.map, self.coffer());
        if let Some((x, y)) = at {
            self.map.ents.push(Ent { sym: char::from_u32(SYM + 255).unwrap_or('?'), x, y, kind: EntKind::Thing("home_box".into()), cond: None, nth: 0 });
        }
    }

    /// Who lets the rooms here.
    fn host(&self) -> Option<String> {
        self.map.ents.iter().filter(|e| (e.sym as u32) < SYM).find_map(|e| {
            let EntKind::Npc(id) = &e.kind else { return None };
            let mut lets = false;
            crate::script::visit(self.db.npcs.get(id)?.script.as_ref()?, &mut |s| lets |= matches!(s, Stmt::Inn(n) if *n > 0));
            (lets && self.ent_live(e)).then(|| id.clone())
        })
    }

    fn touch_box(&mut self) {
        let key = format!("inn.{}", self.map.id);
        if self.save.home.chests.contains_key(&key) {
            return self.open_chest(&key);
        }
        let Some(who) = self.host() else {
            self.say("", "The chest is locked.");
            return;
        };
        let k = lock::seed_of(&key) % 4;
        let text = ["That chest? The last man never came back for his boots. Thirty gold, and it's yours for good. I don't look in it.", "Thirty gold for the chest, and here's the key. There's only the one, so don't lose it.", "It's empty. I checked this morning. You can have it for thirty gold, for as long as I run this house.", "You want to leave something here? Thirty gold, once. My boy sat on the lid, but it still shuts."][k as usize];
        let yes = Opt { label: "Thirty gold. All right.".into(), cond: parse_cond("gold >= 30").ok(), body: Rc::new(vec![Stmt::Gold(-30), Stmt::Home("box".into())]) };
        let no = Opt { label: "Not today.".into(), cond: None, body: Rc::default() };
        self.run(Rc::new(vec![Stmt::Say { who, text: text.into() }, Stmt::Choice(vec![yes, no])]));
    }

    pub(crate) fn open_chest(&mut self, key: &str) {
        let c = self.save.home.chests.entry(key.to_string()).or_default();
        if c.name.is_empty() {
            c.name = "Chest".into();
        }
        self.mode = Mode::Home(Box::new(Ui::Store(Store::new(key))));
        self.touch(Dirty::Screen);
    }

    // -------------------------------------------------------- arranging

    /// Which way a thing would face there by itself: away from the wall; a chair to a table.
    fn faces(&self, f: &Fitting, at: (i32, i32)) -> u8 {
        let Some(room) = room_of(&self.db, &self.map.id) else { return 0 };
        let wall = |dx: i32, dy: i32| matches!(room.base.tile(at.0 + dx, at.1 + dy), '#' | 'v' | '^' | ' ');
        let table = |dx: i32, dy: i32| matches!(self.map.tile(at.0 + dx, at.1 + dy), 'm' | 'c');
        let way = match () {
            _ if f.on != On::Floor => Way::South,
            _ if f.ch == 'q' && table(0, 1) => Way::South,
            _ if f.ch == 'q' && table(0, -1) => Way::North,
            _ if f.ch == 'q' && table(-1, 0) => Way::West,
            _ if f.ch == 'q' && table(1, 0) => Way::East,
            _ if wall(0, -1) => Way::South,
            _ if wall(-1, 0) => Way::East,
            _ if wall(1, 0) => Way::West,
            _ => Way::South,
        };
        WAYS.iter().position(|w| *w == way).unwrap_or(0) as u8
    }

    /// Put something of the hand down. The number it has then.
    fn put_down(&mut self, hand: &Hand, at: (i32, i32)) -> Result<usize, String> {
        let (id, chest) = match hand {
            Hand::Bag(id) => (id.clone(), None),
            Hand::Packed(k) => self.save.home.packed.get(*k).map(|p| (p.id.clone(), Some(p.chest.clone()))).ok_or("")?,
        };
        let db = self.db.clone();
        let f = db.lore.fitting(&id).ok_or("")?;
        let room = room_of(&db, &self.map.id).ok_or("")?;
        self.may_stand(&room, f, at, None)?;
        if chest.is_none() && self.save.count(&id) == 0 {
            return Err(String::new());
        }
        let way = self.faces(f, at);
        let what = match (f.does.as_str(), chest) {
            ("store", Some(c)) => c,
            ("store", None) => {
                // One that nobody has had yet.
                let h = &mut self.save.home;
                h.next += 1;
                let key = h.next.to_string();
                h.chests.insert(key.clone(), Chest { name: "Chest".into(), ..Default::default() });
                key
            }
            ("fish" | "trophy", _) => self.mounts(f).first().cloned().unwrap_or_default(),
            _ => String::new(),
        };
        match hand {
            Hand::Bag(id) => self.save.give(id, -1),
            Hand::Packed(k) => {
                self.save.home.packed.remove(*k);
            }
        }
        let Some(h) = self.house_mut() else { return Err(String::new()) };
        h.pieces.push(Placed { id, x: at.0, y: at.1, way, what });
        let n = h.pieces.len() - 1;
        self.changed();
        Ok(n)
    }

    /// Into the bag with it; a chest with all that is in it.
    fn take_up(&mut self, i: usize) -> Result<(), String> {
        let Some(p) = self.house().and_then(|h| h.pieces.get(i)).cloned() else { return Err(String::new()) };
        let chest = self.fit(&p).is_some_and(|f| f.does == "store");
        let full = chest && self.save.home.chests.get(&p.what).is_some_and(|c| !c.empty());
        if !full && self.save.count(&p.id) >= 99 {
            return Err("There is no room for it in the bag.".into());
        }
        if let Some(h) = self.house_mut() {
            h.pieces.remove(i);
        }
        if full {
            self.save.home.packed.push(Packed { id: p.id, chest: p.what });
        } else {
            if chest {
                self.save.home.chests.remove(&p.what);
            }
            self.save.give(&p.id, 1);
        }
        self.changed();
        Ok(())
    }

    fn move_to(&mut self, i: usize, at: (i32, i32)) -> Result<(), String> {
        let db = self.db.clone();
        let p = self.house().and_then(|h| h.pieces.get(i)).cloned().ok_or("")?;
        let f = db.lore.fitting(&p.id).ok_or("")?;
        let room = room_of(&db, &self.map.id).ok_or("")?;
        self.may_stand(&room, f, at, Some(i))?;
        let turned = self.faces(f, (p.x, p.y)) != p.way;
        let way = if turned { p.way } else { self.faces(f, at) };
        if let Some(q) = self.house_mut().and_then(|h| h.pieces.get_mut(i)) {
            (q.x, q.y, q.way) = (at.0, at.1, way);
        }
        self.changed();
        Ok(())
    }

    /// Turn it; or hang up another one.
    fn turn_it(&mut self, i: usize) {
        let Some(p) = self.house().and_then(|h| h.pieces.get(i)).cloned() else { return };
        let Some(f) = self.fit(&p).cloned() else { return };
        let mut q = p.clone();
        if matches!(f.does.as_str(), "fish" | "trophy") {
            let all = self.mounts(&f);
            let k = all.iter().position(|m| *m == p.what).map_or(0, |k| k + 1);
            q.what = all.get(k % all.len().max(1)).cloned().unwrap_or_default();
        } else {
            q.way = (p.way + 1) % 4;
        }
        if let Some(o) = self.house_mut().and_then(|h| h.pieces.get_mut(i)) {
            *o = q;
        }
        self.changed();
    }

    /// Something is another way than it was.
    fn changed(&mut self) {
        self.home_vars();
        self.home_lay();
        // Whoever sat there gets up.
        self.home_folk();
        self.write_save();
        self.touch(Dirty::Some);
    }

    /// Paper the walls, or lay a floor; what was there goes back into the bag. Nothing: bare.
    fn cover(&mut self, floor: bool, item: &str) {
        if !item.is_empty() && self.save.count(item) == 0 {
            return;
        }
        let Some(h) = self.house_mut() else { return };
        let old = std::mem::replace(if floor { &mut h.floor } else { &mut h.wall }, item.to_string());
        if !item.is_empty() {
            self.save.give(item, -1);
        }
        if !old.is_empty() {
            self.save.give(&old, 1);
        }
        self.changed();
    }

    /// The piece that is seen at a place on the screen, and the tile.
    fn piece_at(&self, x: i32, y: i32) -> Option<(i32, i32)> {
        let (vx, vy) = (x - VIEW.x, y - VIEW.y);
        let house = self.house()?;
        // Lamps move, and are not in the picture that is kept.
        let lamp = house.pieces.iter().filter(|p| self.fit(p).is_some_and(|f| f.on == On::Floor && f.ch == 'l')).filter(|p| self.stage.dio.cam.standing(p.x as f32 + 0.5, p.y as f32 + 0.86, 1.2).contains(vx, vy)).max_by_key(|p| p.y);
        if let Some(p) = lamp {
            return Some((p.x, p.y));
        }
        let o = self.stage.dio.owner.get((vy * super::diorama::VW + vx) as usize).copied().filter(|o| *o != 0)?;
        Some(super::diorama::tile_of(o)).filter(|t| self.map.inside(t.0, t.1))
    }

    /// What can be put out: things of the bag of one of the lists, with how many there are.
    fn put_out(&self, list: usize) -> Vec<(String, i32)> {
        let mut v: Vec<(&crate::db::Item, i32)> = self
            .save
            .items
            .iter()
            .filter_map(|(id, n)| Some((self.db.items.get(id)?, *n)))
            .filter(|(it, _)| {
                self.db.lore.fitting(&it.id).is_some_and(|f| match f.on {
                    On::Paper => list == 1,
                    On::Boards => list == 2,
                    _ => list == 0,
                })
            })
            .collect();
        v.sort_by(|a, b| (&a.0.class, &a.0.name).cmp(&(&b.0.class, &b.0.name)));
        v.into_iter().map(|(i, n)| (i.id.clone(), n)).collect()
    }
}

pub(crate) fn room_of(db: &Db, map: &str) -> Option<Room> {
    let base = world::build(db, map)?;
    let door = base.ents.iter().find(|e| matches!(e.kind, EntKind::Warp { .. })).map(|e| (e.x, e.y))?;
    Some(Room { base, door })
}

// ------------------------------------------------------------ input and paint

pub(crate) fn input(g: &mut Game, input: Input, hit: Option<u32>) {
    let Mode::Home(mut ui) = std::mem::replace(&mut g.mode, Mode::Field) else { return };
    if input == Input::Tick {
        g.mode = Mode::Home(ui);
        return;
    }
    g.touch(Dirty::Some);
    let stays = match &mut *ui {
        Ui::Arrange(a) => arrange(g, a, &input, hit),
        Ui::Store(s) => home_store::input(g, s, &input, hit),
    };
    if stays {
        g.mode = Mode::Home(ui);
    } else {
        g.touch(Dirty::Screen);
        // A script that opened it goes on.
        g.step_script_if_running();
    }
}

/// `false`: that was all.
fn arrange(g: &mut Game, a: &mut Arrange, input: &Input, hit: Option<u32>) -> bool {
    if let Some((list, page)) = a.list {
        let packed = if list == 0 { g.save.home.packed.len() } else { 0 };
        let bare = list > 0 && g.house().is_some_and(|h| !(if list == 1 { &h.wall } else { &h.floor }).is_empty());
        let things = g.put_out(list);
        let all = packed + bare as usize + things.len();
        match (input, hit) {
            (Input::Back, _) | (_, Some(906)) => {
                a.list = None;
                g.touch(Dirty::Screen);
            }
            (_, Some(406)) => a.list = Some((list, page.saturating_sub(1))),
            (Input::Forward, _) | (_, Some(407)) => a.list = Some((list, (page + 1).min(all.div_ceil(ROWS).max(1) - 1))),
            (_, Some(id)) if (910..913).contains(&id) => a.list = Some(((id - 910) as usize, 0)),
            (_, Some(id)) if (920..920 + ROWS as u32).contains(&id) => {
                let k = page * ROWS + (id - 920) as usize;
                g.touch(Dirty::Screen);
                a.list = None;
                a.sel = None;
                a.note.clear();
                if k < packed {
                    a.hand = Some(Hand::Packed(k));
                } else if bare && k == 0 {
                    g.cover(list == 2, "");
                } else if let Some((id, _)) = things.get(k - packed - bare as usize) {
                    match list {
                        0 => a.hand = Some(Hand::Bag(id.clone())),
                        l => g.cover(l == 2, id),
                    }
                }
            }
            _ => {}
        }
        return true;
    }
    a.note.clear();
    match (input, hit) {
        (Input::Back, _) if a.hand.is_some() || a.sel.is_some() => {
            a.hand = None;
            a.sel = None;
        }
        (Input::Back, _) | (_, Some(905)) => return false,
        (_, Some(900)) => {
            if let Some(i) = a.sel {
                g.turn_it(i);
            }
        }
        (_, Some(901)) => {
            // Another one like it.
            if let Some(id) = a.sel.and_then(|i| Some(g.house()?.pieces.get(i)?.id.clone())).filter(|id| g.save.count(id) > 0) {
                a.hand = Some(Hand::Bag(id));
                a.sel = None;
            }
        }
        (_, Some(902)) => {
            if a.hand.take().is_none() {
                if let Some(i) = a.sel {
                    match g.take_up(i) {
                        Ok(()) => a.sel = None,
                        Err(e) => a.note = e,
                    }
                }
            }
        }
        (_, Some(id @ (903 | 904))) => {
            a.list = Some(((id - 903) as usize, 0));
            a.hand = None;
            g.touch(Dirty::Screen);
        }
        (Input::Tap(x, y), None) if VIEW.contains(*x, *y) => {
            let Some(t) = g.piece_at(*x, *y) else { return true };
            if let Some(h) = a.hand.clone() {
                match g.put_down(&h, t) {
                    Ok(i) => {
                        a.hand = None;
                        a.sel = Some(i);
                    }
                    Err(e) => a.note = e,
                }
                return true;
            }
            // What is there: the thing itself, then the rug under it.
            let mut here: Vec<usize> = g.house().map_or(Vec::new(), |h| (0..h.pieces.len()).filter(|i| (h.pieces[*i].x, h.pieces[*i].y) == t).collect());
            here.sort_by_key(|i| g.house().and_then(|h| g.fit(&h.pieces[*i])).is_none_or(|f| f.on == On::Rug));
            match a.sel {
                Some(i) if here.contains(&i) => a.sel = here.iter().position(|h| *h == i).and_then(|k| here.get(k + 1)).copied(),
                Some(i) => match g.move_to(i, t) {
                    Ok(()) => {}
                    // Tapped another one.
                    Err(_) if !here.is_empty() => a.sel = here.first().copied(),
                    Err(e) => a.note = e,
                },
                None => a.sel = here.first().copied(),
            }
        }
        _ => {}
    }
    true
}

pub(crate) fn paint(g: &mut Game, ui: &Ui) {
    match ui {
        Ui::Store(s) => home_store::paint(g, s),
        Ui::Arrange(a) if a.list.is_some() => paint_list(g, a),
        Ui::Arrange(a) => paint_arrange(g, a),
    }
}

/// The picture of a thing, so many dots wide, in the middle of `r`.
fn picture(g: &mut Game, sprite: &str, r: Rect, scale: i32) {
    if let Some(s) = g.sprites.get(sprite).cloned() {
        gfx::blit(&mut g.canvas, &s, r.x + (r.w as i32 - s.w * scale) / 2, r.y + (r.h as i32 - s.h * scale) / 2, scale, Blit::default());
    }
}

fn paint_arrange(g: &mut Game, a: &Arrange) {
    g.paint_view();
    let db = g.db.clone();
    let chosen = a.sel.and_then(|i| g.house()?.pieces.get(i).cloned());
    let held = a.hand.as_ref().and_then(|h| match h {
        Hand::Bag(id) => Some(id.clone()),
        Hand::Packed(k) => g.save.home.packed.get(*k).map(|p| p.id.clone()),
    });
    let fit = held.as_ref().or(chosen.as_ref().map(|c| &c.id)).and_then(|id| db.lore.fitting(id)).cloned();
    // Where it could go.
    if let (Some(f), Some(room)) = (&fit, room_of(&db, &g.map.id)) {
        let cam = g.stage.dio.cam;
        let hangs = matches!(f.on, On::Wall | On::Window);
        for y in 0..g.map.h {
            for x in 0..g.map.w {
                if chosen.as_ref().is_some_and(|c| (c.x, c.y) == (x, y)) || g.may_stand(&room, f, (x, y), a.sel).is_err() {
                    continue;
                }
                let (px, py, s) = if hangs { cam.project(x as f32 + 0.5, y as f32 + 1.0, 0.75) } else { cam.project(x as f32 + 0.5, y as f32 + 0.55, 0.0) };
                let k = (4.0 * s) as i32;
                let (px, py) = (px as i32 + VIEW.x, py as i32 + VIEW.y);
                g.canvas.fill_rect(rect(px - k - 2, py - k - 2, 2 * k + 4, 2 * k + 4), 255);
                g.canvas.fill_rect(rect(px - k, py - k, 2 * k, 2 * k), 0);
            }
        }
    }
    if let (Some(c), Some(f)) = (&chosen, &fit) {
        let cam = g.stage.dio.cam;
        let up = match f.on {
            On::Wall | On::Window => (1.0, 1.25),
            On::Rug => (0.5, 0.1),
            _ => (0.8, 1.2),
        };
        let (px, py, _) = cam.project(c.x as f32 + 0.5, c.y as f32 + up.0, up.1);
        g.act("icon.arrow.d", px as i32 + VIEW.x - 24, (py as i32 + VIEW.y - 46).max(VIEW.y + 4), 3, Blit::default(), Act::Bob { phase: 0, every: 600 }, VIEW);
    }
    gfx::window(&mut g.canvas, PANEL);
    let (x, y) = (PANEL.x + 34, PANEL.y + 34);
    let frame = rect(x, y, 128, 128);
    gfx::frame(&mut g.canvas, frame, 3, 0);
    let (title, line) = match (&held, &chosen) {
        (Some(id), _) => (db.items.get(id).map_or(String::new(), |i| i.name.clone()), "Where to?".to_string()),
        (_, Some(c)) => {
            let name = db.items.get(&c.id).map_or(String::new(), |i| i.name.clone());
            let more = match g.fit(c).map(|f| f.does.clone()).as_deref() {
                Some("store") => g.save.home.chests.get(&c.what).map_or(String::new(), home_store::told),
                Some("fish" | "trophy") => g.label_of(a.sel.unwrap_or(0)),
                _ => db.items.get(&c.id).map_or(String::new(), |i| i.desc.clone()),
            };
            (name, more)
        }
        _ => {
            let n = g.put_out(0).iter().map(|i| i.1).sum::<i32>() + g.save.home.packed.len() as i32;
            (g.map.name.clone(), match n { 0 => "Nothing for the house in the bag.".into(), 1 => "One thing for the house in the bag.".into(), n => format!("{n} things for the house in the bag.") })
        }
    };
    match &fit {
        Some(f) => picture(g, &f.sprite, frame, 6),
        None => picture(g, "icon.home.key", frame, 6),
    }
    let w = PANEL.w as i32 - 222;
    gfx::text_in(&mut g.canvas, &mut g.text, &title, &gfx::HEAD, rect(x + 154, y - 4, w, 38), Align::Left, Some(1));
    g.canvas.fill_rect(rect(x + 154, y + 38, w, 2), 0);
    let line = if a.note.is_empty() { line } else { a.note.clone() };
    gfx::text_in(&mut g.canvas, &mut g.text, &line, &gfx::STORY_I, rect(x + 154, y + 52, w, 90), Align::Left, Some(2));
    let (bw, by) = ((PANEL.w as i32 - 68 - 32) / 3, PANEL.y + 188);
    let at = |k: i32, row: i32| rect(x + k * (bw + 16), by + row * 106, bw, 92);
    let hung = fit.as_ref().is_some_and(|f| matches!(f.does.as_str(), "fish" | "trophy"));
    let turns = chosen.is_some() && fit.as_ref().is_some_and(|f| hung || matches!(f.on, On::Floor | On::Rug));
    let more = chosen.as_ref().is_some_and(|c| g.save.count(&c.id) > 0);
    g.icon_button(at(0, 0), Some("icon.home.turn"), if hung { "Another" } else { "Turn" }, 900, false, !turns);
    g.icon_button(at(1, 0), Some("icon.home.plus"), "One more", 901, false, !more);
    g.icon_button(at(2, 0), Some("icon.bag"), if held.is_some() { "Put back" } else { "Take up" }, 902, false, chosen.is_none() && held.is_none());
    g.icon_button(at(0, 1), Some("icon.home.chair"), "Put out", 903, false, false);
    g.icon_button(at(1, 1), Some("icon.home.brush"), "Walls", 904, false, false);
    g.icon_button(at(2, 1), Some("icon.check"), "Done", 905, false, false);
}

fn paint_list(g: &mut Game, a: &Arrange) {
    let Some((list, page)) = a.list else { return };
    g.page_edge_of(3);
    for (i, (label, icon)) in LISTS.into_iter().enumerate() {
        g.icon_button(rect(41 + i as i32 * 251, 40, 242, 70), Some(icon), label, 910 + i as u32, i == list, false);
    }
    gfx::rule(&mut g.canvas, 36, 126, W - 72);
    let db = g.db.clone();
    // Icon, title, right, sub.
    let mut rows: Vec<[String; 4]> = Vec::new();
    if list == 0 {
        for p in &g.save.home.packed {
            let c = g.save.home.chests.get(&p.chest).cloned().unwrap_or_default();
            let it = db.items.get(&p.id);
            rows.push([it.map_or(String::new(), icon_of), c.name.clone(), it.map_or(String::new(), |i| i.name.clone()), home_store::told(&c)]);
        }
    } else if let Some(now) = g.house().map(|h| if list == 1 { h.wall.clone() } else { h.floor.clone() }).filter(|s| !s.is_empty()) {
        let it = db.items.get(&now);
        rows.push([it.map_or(String::new(), icon_of), if list == 1 { "Take the paper down".into() } else { "Take the floor up".into() }, it.map_or(String::new(), |i| i.name.clone()), "It goes back into the bag.".into()]);
    }
    for (id, n) in g.put_out(list) {
        if let Some(it) = db.items.get(&id) {
            rows.push([icon_of(it), it.name.clone(), format!("x{n}"), it.desc.clone()]);
        }
    }
    let pages = rows.len().div_ceil(ROWS).max(1);
    let page = page.min(pages - 1);
    for (k, [icon, title, right, sub]) in rows.iter().skip(page * ROWS).take(ROWS).enumerate() {
        row_in(g, rect(36, 146 + k as i32 * 100, W - 72, 92), 920 + k as u32, &Row { icon, title, right, sub, on: false }, 2);
    }
    if rows.is_empty() {
        gfx::text_in(&mut g.canvas, &mut g.text, ["You carry no furniture.", "You have no paper or paint with you.", "You have no boards or tiles with you."][list], &gfx::STORY_I, rect(50, 180, W - 100, 40), Align::Left, Some(1));
    }
    pager(g, page, pages);
    g.icon_button(rect(W - 246, H - 128, 196, 76), Some("icon.arrow.l"), "Back", 906, false, false);
}

// ------------------------------------------------------------ for pictures and tests

impl Game {
    /// `own HOUSE`, `put ITEM X Y [WAY]`, `paper ITEM`, `floor ITEM`, `arrange`, `touch X Y`,
    /// `at X Y [UP]`: tap a tile, so many dots above its middle; `box` `sleep` `nap` `talk`.
    pub fn debug_home(&mut self, w: &[&str]) {
        let n = |i: usize| w.get(i).and_then(|x| x.parse::<i32>().ok()).unwrap_or(0);
        match w.first().copied() {
            Some("own") => {
                self.home_do(&format!("buy_{}", w[1]));
                self.debug_go(&format!("home_{}", w[1]), "A");
                let at = room_of(&self.db, &self.map.id).map_or((0, 0), |r| r.front());
                self.debug_put(at.0, at.1);
            }
            Some("put") => {
                self.save.give(w[1], 1);
                match self.put_down(&Hand::Bag(w[1].into()), (n(2), n(3))) {
                    Ok(i) => {
                        if let Some(p) = self.house_mut().and_then(|h| h.pieces.get_mut(i)).filter(|_| w.len() > 4) {
                            p.way = n(4) as u8;
                        }
                        self.changed();
                    }
                    Err(e) => eprintln!("{w:?}: {e}"),
                }
            }
            Some(k @ ("paper" | "floor")) => {
                self.save.give(w[1], 1);
                self.cover(k == "floor", w[1]);
            }
            Some("touch") => self.home_touch("home", n(1), n(2)),
            Some("at") => {
                let (x, y) = self.spot_of(n(1), n(2));
                self.input(Input::Tap(x, y - n(3)));
            }
            Some("box") => self.home_do("box"),
            Some(k) => self.home_do(k),
            None => {}
        }
    }
}

#[cfg(test)]
impl Game {
    pub(super) fn house_len(&self) -> usize {
        self.house().map_or(0, |h| h.pieces.len())
    }
    pub(super) fn debug_piece(&self, i: usize) -> Placed {
        self.house().unwrap().pieces[i].clone()
    }
    pub(super) fn debug_put_down(&mut self, item: &str, at: (i32, i32)) -> Option<usize> {
        self.put_down(&Hand::Bag(item.into()), at).ok()
    }
    pub(super) fn debug_put_packed(&mut self, k: usize, at: (i32, i32)) -> bool {
        self.put_down(&Hand::Packed(k), at).is_ok()
    }
    pub(super) fn debug_move(&mut self, i: usize, at: (i32, i32)) -> bool {
        self.move_to(i, at).is_ok()
    }
    pub(super) fn debug_take(&mut self, i: usize) {
        let _ = self.take_up(i);
    }
    pub(super) fn debug_turn(&mut self, i: usize) {
        self.turn_it(i);
    }
    pub(super) fn debug_list(&self, list: usize) -> Vec<String> {
        self.put_out(list).into_iter().map(|i| i.0).collect()
    }
    /// Where one has to get to.
    pub(super) fn of_use(&self) -> Vec<(i32, i32)> {
        let h = self.house().unwrap();
        h.pieces.iter().filter(|p| self.fit(p).is_some_and(|f| f.on == On::Floor && !walkable(f.ch) && (!f.does.is_empty() || matches!(f.ch, 'h' | 'n')))).map(|p| (p.x, p.y)).collect()
    }
}

