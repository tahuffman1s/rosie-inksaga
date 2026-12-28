//! Who sleeps where. From ten in the evening until six the streets of the towns are nearly
//! empty: people are in a house of the town, in or beside a bed. Who goes where is worked out
//! once a night for the town one is in, when a map is loaded or when the clock passes the
//! hour, and is never saved. Those who are out after dark by nature stay (`Game::keeps`).

use super::life::Idle;
use super::stage::Act;
use super::{crime, facing, folk, jobs, lock, Dirty, Game};
use crate::db::{walkable, Db, EntDef, EntKind};
use crate::gfx::{Sprite, CLEAR};
use crate::guide::Mark;
use crate::script::{self, Block, Cond, Stmt};
use crate::world::{self, Ent, Map};
use std::collections::{BTreeSet, HashMap, HashSet, VecDeque};
use std::rc::Rc;

/// To bed, and up again.
const BED: i32 = 22;
const UP: i32 = 6;
/// The symbols of those who came in from the street: the first of them.
const SYM: u32 = 0xEF00;
/// How long someone who goes home takes for a tile (ms).
const PACE: u64 = 620;

/// Rooms nobody else goes to sleep in: the player's own, and the king's.
const NOT_HERE: [&str; 2] = ["hlm_home", "fal_kings_chamber"];
/// Who belongs where, when their names do not tell.
const KIN: [(&str, &str); 6] = [("hlm_pip", "hlm_mill"), ("hlm_ames", "hlm_pell"), ("pdw_pip", "pdw_eel"), ("pdw_tadwick", "pdw_eel"), ("gul_fisher_wyn", "gul_h2"), ("hcl_w_girl", "hcl_low_tamsin")];

/// How someone sleeps.
#[derive(Clone, Copy, Debug, PartialEq, Eq)]
pub(crate) enum Pose {
    /// On their feet, behind a counter.
    Stand,
    /// On the floor.
    Sit,
    /// In a bed.
    Lie,
}

/// What someone does when it gets late.
#[derive(Clone, Copy, Debug, PartialEq, Eq)]
enum Keep {
    /// Is up and about.
    Up,
    /// Goes to sleep where they are.
    Here,
    Home,
}

/// Someone of the street who is not in it.
#[derive(Clone, Debug)]
struct Sleeper {
    npc: String,
    /// Which thing of the town they are.
    key: (char, usize),
    /// The room, the place in it, and whether that is a bed. `None`: behind some locked door.
    berth: Option<(String, (i32, i32), bool)>,
    /// Which thing of the room.
    sym: char,
}

/// What a room is, whoever is in it.
#[derive(Clone, Default)]
struct Room {
    /// The town it belongs to (a town to itself).
    town: String,
    inn: bool,
    public: bool,
}

/// One town, one night.
#[derive(Default)]
struct Plan {
    out: Vec<Sleeper>,
    /// Those who live in the rooms, and the bed each of them has.
    beds: HashMap<String, HashMap<(char, usize), (i32, i32)>>,
}

/// Someone on their way home, or back.
struct Mover {
    ent: usize,
    path: VecDeque<(i32, i32)>,
    /// How they sleep when they are there; `None`: they stay up.
    then: Option<Pose>,
    /// They go through a door at the end, and belong here again tomorrow.
    gone: Option<(i32, i32)>,
    /// So many beats before they set out.
    wait: u32,
    /// So many beats that somebody has been in their way.
    stuck: u32,
}

#[derive(Default)]
pub(crate) struct Night {
    /// As the map is now, it is late.
    late: bool,
    /// And it is known who sleeps here.
    known: bool,
    /// The night the plans are for.
    date: i64,
    plans: HashMap<String, Rc<Plan>>,
    /// The rooms of the towns.
    rooms: HashMap<String, Room>,
    /// Things of this map that are not here tonight.
    hidden: HashSet<(char, usize)>,
    pose: HashMap<usize, Pose>,
    /// Sleepers who were woken.
    woken: HashSet<usize>,
    /// Those who had something to say about the hour already.
    met: BTreeSet<String>,
    movers: Vec<Mover>,
    next: u64,
    /// Windows behind which nobody is up.
    dark: HashSet<(i32, i32)>,
    pics: HashMap<String, Rc<Sprite>>,
}

/// Look at every statement of a script, and of those it runs.
fn all(db: &Db, b: &Block, seen: &mut HashSet<String>, f: &mut dyn FnMut(&Stmt)) {
    let mut more = Vec::new();
    script::visit(b, &mut |s| {
        if let Stmt::Run(id) = s {
            more.push(id.clone());
        }
        f(s);
    });
    for id in more {
        if let Some(b) = db.scripts.get(&id).filter(|_| seen.insert(id.clone())) {
            all(db, b, seen, f);
        }
    }
}

fn says(db: &Db, npc: &str, is: impl Fn(&Stmt) -> bool) -> bool {
    let mut out = false;
    if let Some(b) = db.npcs.get(npc).and_then(|n| n.script.as_ref()) {
        all(db, b, &mut HashSet::new(), &mut |s| out |= is(s));
    }
    out
}

/// Nothing is lost if this person only grumbles.
fn idle_talk(db: &Db, npc: &str) -> bool {
    !folk::sheet(db, npc, 1).essential && !says(db, npc, |s| matches!(s, Stmt::Gold(_) | Stmt::Xp(_) | Stmt::Heal | Stmt::Craft(_) | Stmt::Board(_) | Stmt::Pick(_) | Stmt::Trace(_) | Stmt::Law(_) | Stmt::Save | Stmt::Party))
}

fn is(db: &Db, npc: &str, group: &str) -> bool {
    let sprite = db.npcs.get(npc).map_or("", |n| n.sprite.strip_prefix("char.").unwrap_or(&n.sprite));
    sprite == group || super::life::groups(sprite).contains(&group)
}

/// Does a condition ask for the hour or the weather?
fn by_the_clock(cond: &Option<Cond>) -> bool {
    let mut names = Vec::new();
    if let Some(c) = cond {
        c.names(&mut names);
    }
    names.iter().any(|n| matches!(n.as_str(), "night" | "day" | "hour" | "moon" | "fullmoon" | "newmoon" | "rain" | "snowing" | "foggy" | "rand"))
}

/// The words of an id that say something about whose it is.
fn stems(id: &str) -> Vec<&str> {
    const COMMON: [&str; 34] = ["guard", "gate", "shop", "store", "house", "child", "elder", "smith", "general", "inn", "old", "stall", "watch", "rest", "low", "bard", "crier", "hall", "keep", "town", "room", "arms", "office", "clerk", "a", "b", "w", "h1", "h2", "h3", "h4", "h5", "h6", "up"];
    id.split('_').skip(1).filter(|w| w.len() > 2 && !COMMON.contains(w)).collect()
}

fn round4(p: (i32, i32)) -> [(i32, i32); 4] {
    [(p.0, p.1 - 1), (p.0 + 1, p.1), (p.0, p.1 + 1), (p.0 - 1, p.1)]
}

/// Someone with their eyes shut: of an eye two dots high, the lower one is left.
fn eyes_shut(s: &Rc<Sprite>) -> Rc<Sprite> {
    let at = |x: i32, y: i32| s.px[(y * s.w + x) as usize];
    let skin = |p: u8| p != CLEAR && p >= 8;
    let mut px = s.px.clone();
    for y in 1..(s.h * 5 / 8).min(s.h - 1) {
        for x in 1..s.w - 1 {
            if at(x, y) <= 3 && at(x, y + 1) <= 3 && skin(at(x - 1, y)) && skin(at(x + 1, y)) && skin(at(x - 1, y + 1)) && skin(at(x + 1, y + 1)) {
                px[(y * s.w + x) as usize] = at(x - 1, y);
            }
        }
    }
    Rc::new(Sprite { w: s.w, h: s.h, px })
}

/// The beds of a room, and places on its floor (so many at most), where someone can sleep
/// without being in anybody's way: what could be walked to still can be, and one can get to
/// each of them.
fn berths(m: &Map, coffer: Option<(i32, i32)>, most: usize) -> (Vec<(i32, i32)>, Vec<(i32, i32)>) {
    let at = |p: (i32, i32)| (p.1 * m.w + p.0) as usize;
    let stands = |k: &EntKind| matches!(k, EntKind::Npc(_) | EntKind::Chest { .. } | EntKind::Sign(_) | EntKind::Thing(_));
    let open = |p: (i32, i32)| m.inside(p.0, p.1) && walkable(m.tile(p.0, p.1));
    let Some(from) = m.ents.iter().find(|e| matches!(e.kind, EntKind::Warp { .. }) && open((e.x, e.y))).map(|e| (e.x, e.y)) else { return Default::default() };
    let mut shut: Vec<bool> = m.tiles.iter().map(|c| !walkable(*c)).collect();
    m.ents.iter().filter(|e| stands(&e.kind) && m.inside(e.x, e.y)).map(|e| (e.x, e.y)).chain(coffer).for_each(|p| shut[at(p)] = true);
    let flood = |shut: &[bool]| {
        let mut seen = vec![false; shut.len()];
        let (mut n, mut todo) = (0, vec![from]);
        while let Some(p) = todo.pop() {
            if m.inside(p.0, p.1) && !shut[at(p)] && !std::mem::replace(&mut seen[at(p)], true) {
                n += 1;
                todo.extend(round4(p));
            }
        }
        (seen, n)
    };
    let (mut can, mut n) = flood(&shut);
    let tiles = || (0..m.h).flat_map(|y| (0..m.w).map(move |x| (x, y)));
    let near = |can: &[bool], p: (i32, i32)| round4(p).into_iter().any(|q| m.inside(q.0, q.1) && can[at(q)]);
    let beds: Vec<(i32, i32)> = tiles().filter(|p| m.tile(p.0, p.1) == 'b' && !m.ents.iter().any(|e| (e.x, e.y) == *p) && near(&can, *p)).collect();
    // Where nobody may lie: by the ways in and out, before a counter, a hearth or a chest,
    // beside anyone, and where something happens.
    let clear = |p: (i32, i32)| {
        let far = |q: (i32, i32)| (p.0 - q.0).abs().max((p.1 - q.1).abs());
        coffer.is_none_or(|c| far(c) > 1)
            && round4(p).into_iter().all(|q| !matches!(m.tile(q.0, q.1), 'c' | 'm' | 'h' | 'n' | 'a' | '+' | '<' | '>'))
            && m.ents.iter().all(|e| match &e.kind {
                k if stands(k) => (p.0 - e.x).abs() + (p.1 - e.y).abs() > 1,
                EntKind::Rub { .. } | EntKind::Secret(_) => (p.0 - e.x).abs() + (p.1 - e.y).abs() > 1,
                _ => far((e.x, e.y)) > 1,
            })
    };
    let wall = |x: i32, y: i32| matches!(m.tile(x, y), '#' | 'v' | '^' | 'k');
    let mut floor: Vec<(i32, (i32, i32))> = tiles()
        .filter(|p| matches!(m.tile(p.0, p.1), '.' | ',' | '_') && can[at(*p)] && clear(*p))
        .map(|p| {
            let bed = round4(p).into_iter().any(|q| m.tile(q.0, q.1) == 'b');
            let score = if bed { 60 } else { 0 } + if wall(p.0, p.1 - 1) { 30 } else { 0 } + if wall(p.0 - 1, p.1) || wall(p.0 + 1, p.1) { 20 } else { 0 } - if wall(p.0, p.1 + 1) { 25 } else { 0 };
            (-(score + super::hash(p.0, p.1) as i32 % 9), p)
        })
        .collect();
    floor.sort();
    let mut out: Vec<(i32, i32)> = Vec::new();
    for (_, p) in floor {
        if out.len() >= most {
            break;
        }
        shut[at(p)] = true;
        let (seen, k) = flood(&shut);
        if k == n - 1 && near(&seen, p) && beds.iter().chain(&out).all(|q| near(&seen, *q)) && out.iter().all(|q| (q.0 - p.0).abs() + (q.1 - p.1).abs() > 1) {
            (can, n) = (seen, k);
            out.push(p);
        } else {
            shut[at(p)] = false;
        }
    }
    let _ = can;
    (beds, out)
}

/// A room where people drink and sleep for money.
fn is_inn(db: &Db, room: &str) -> bool {
    room.contains("_inn") || db.maps.get(room).is_some_and(|m| m.ents.iter().any(|e| matches!(&e.kind, EntKind::Npc(n) if says(db, n, |s| matches!(s, Stmt::Inn(_))))))
}

/// A room that belongs to nobody: a hall, a church, a library. Nobody sleeps there.
fn public(db: &Db, room: &str) -> bool {
    let Some(m) = db.maps.get(room) else { return true };
    !is_inn(db, room) && matches!(m.theme.as_str(), "keep" | "hall" | "library" | "abbey" | "ship" | "seacave" | "asterane") && !m.grid.iter().any(|r| r.contains(&'b')) && !m.ents.iter().any(|e| matches!(&e.kind, EntKind::Npc(n) if says(db, n, |s| matches!(s, Stmt::Shop(_)))))
}

/// How well a room suits someone as a place to sleep; `None`: not at all.
fn suits(db: &Db, npc: &str, room: &str, kind: &Room) -> Option<i32> {
    let m = db.maps.get(room)?;
    if NOT_HERE.contains(&room) || KIN.iter().any(|k| k.0 == npc) && !KIN.contains(&(npc, room)) {
        return None;
    }
    let mine = stems(npc);
    let named = |id: &str| stems(id).iter().any(|w| mine.iter().any(|v| v == w || v.len() > 3 && w.starts_with(v) || w.len() > 3 && v.starts_with(w)));
    let people: Vec<&String> = m.ents.iter().filter_map(|e| if let EntKind::Npc(n) = &e.kind { Some(n) } else { None }).collect();
    let kin = if KIN.contains(&(npc, room)) || named(room) {
        200
    } else if people.iter().any(|n| named(n)) {
        140
    } else {
        0
    };
    let inn = kind.inn;
    let theme = m.theme.as_str();
    let holy = is(db, npc, "holy") && theme == "abbey";
    let books = is(db, npc, "learned") && theme == "library";
    let craft = (is(db, npc, "smith") || is(db, npc, "dvarrin")) && theme == "forge";
    // Nobody lives in it: it is not for the first who comes.
    if people.is_empty() || m.dark > 0 || kind.public && !holy && !books {
        return None;
    }
    let beds = m.grid.iter().any(|r| r.contains(&'b'));
    let guest = ["merchant", "bard", "scholar", "sailor", "noble", "rogue", "holy"].iter().any(|g| is(db, npc, g));
    Some(kin + if holy || books { 80 } else { 0 } + if craft { 50 } else { 0 } + if beds { 30 } else { 10 } + if inn { if guest { 40 } else { -15 } } else { 0 } + (super::hash(npc.len() as i32 * 31 + room.len() as i32, npc.bytes().map(i32::from).sum::<i32>()) % 9) as i32)
}

impl Game {
    /// Is it the time when people sleep? (Not before the tale has left its first day.)
    fn late_now(&self) -> bool {
        let hour = self.forced.map_or_else(|| self.time().rem_euclid(86_400) as i32 / 3600, |f| f.0);
        !(UP..BED).contains(&hour) && self.save.settings.nights && self.save.var("q.mq00") >= 100
    }

    /// Another tale: nothing is known of its nights.
    pub(crate) fn new_nights(&mut self) {
        self.night = Night::default();
    }

    /// Not here tonight?
    pub(crate) fn away(&self, e: &Ent) -> bool {
        !self.night.hidden.is_empty() && self.night.hidden.contains(&(e.sym, e.nth))
    }

    /// Asleep in bed, on the floor, or at the counter?
    pub(crate) fn abed(&self, i: usize) -> bool {
        self.night.pose.contains_key(&i) && !self.night.woken.contains(&i)
    }

    /// Has it been worked out who sleeps on this map?
    pub(crate) fn night_known(&self) -> bool {
        self.night.known
    }

    /// Settled for the night, or on their way: they do not stroll.
    pub(crate) fn settled(&self, i: usize) -> bool {
        self.night.pose.contains_key(&i) || self.night.movers.iter().any(|m| m.ent == i)
    }

    /// The town whose night it is here: this one, or the one this room is in.
    fn night_town(&mut self) -> Option<String> {
        if self.night.rooms.is_empty() {
            let db = self.db.clone();
            for m in db.maps.values().filter(|m| m.kind == "town" && !m.verso && !m.id.starts_with("col_")) {
                for r in jobs::rooms(&db, &m.id) {
                    if !self.night.rooms.contains_key(&r) {
                        let room = Room { town: m.id.clone(), inn: r != m.id && is_inn(&db, &r), public: r != m.id && public(&db, &r) };
                        self.night.rooms.insert(r, room);
                    }
                }
            }
        }
        // (No houses: a city on fire, a bridge. Nobody sleeps there but in a camp.)
        self.night.rooms.get(&self.map.id).map(|r| r.town.clone()).filter(|t| !matches!(t.as_str(), "fal_struck" | "fal_bridge" | "fal_oldwell" | "isl_teeth_landing"))
    }

    fn room(&self, id: &str) -> Room {
        self.night.rooms.get(id).cloned().unwrap_or_default()
    }

    /// Those whom an open quest or a job waits for now.
    fn wanted_now(&self) -> HashSet<String> {
        let mut out: HashSet<String> = self.save.jobs.iter().flat_map(|j| [j.who.clone(), j.what.clone()]).collect();
        for q in self.db.quests.keys() {
            let stage = self.save.var(&format!("q.{q}"));
            if stage <= 0 || stage >= 100 {
                continue;
            }
            for m in self.guide.next(q, stage) {
                let Some(map) = self.db.maps.get(&m.map) else { continue };
                out.extend(map.ents.iter().filter(|e| Some(e.sym) == m.sym).filter_map(|e| if let EntKind::Npc(n) = &e.kind { Some(n.clone()) } else { None }));
            }
        }
        out
    }

    /// Those who have a part in what still happens on a map by itself.
    fn cast_of(&self, map: &str) -> HashSet<String> {
        let db = &self.db;
        let mut out = HashSet::new();
        let Some(m) = db.maps.get(map) else { return out };
        let env = self.env();
        let mut scripts: Vec<&String> = m.enter.iter().collect();
        for e in &m.ents {
            if let EntKind::Trigger { script, once, .. } = &e.kind {
                let done = *once && self.save.var(format!("t.{map}.{}0", e.sym).trim_end_matches(|c: char| c.is_ascii_digit())) != 0;
                if !done && e.cond.as_ref().is_none_or(|c| c.eval(&env)) {
                    scripts.push(script);
                }
            }
        }
        for s in scripts {
            if let Some(b) = db.scripts.get(s) {
                all(db, b, &mut HashSet::new(), &mut |s| {
                    if let Stmt::Say { who, .. } = s {
                        out.insert(who.clone());
                    }
                });
            }
        }
        out
    }

    /// What this person does with the night, wherever they stand by day.
    fn keeps(&self, npc: &str, wanted: &HashSet<String>, cast: &HashSet<String>) -> Keep {
        let db = &self.db;
        if wanted.contains(npc) || cast.contains(npc) || ["guard", "animal", "ghost"].iter().any(|g| is(db, npc, g)) || npc.starts_with("law_") {
            return Keep::Up;
        }
        // Watchmen in plain clothes, those who fish at night, the ferry, whoever may come along.
        let named = |w: &[&str]| npc.split('_').any(|p| w.contains(&p));
        if named(&["watch", "watcher", "watchman", "sentry", "lookout", "angler", "lamplighter", "lampkeeper", "patient", "wounded", "gate"]) || says(db, npc, |s| matches!(s, Stmt::Warp { .. } | Stmt::Flip { .. } | Stmt::Join(_) | Stmt::Cards(_))) {
            return Keep::Up;
        }
        if named(&["beggar"]) {
            return Keep::Here;
        }
        Keep::Home
    }

    /// Who of a town sleeps where tonight.
    fn plan_of(&mut self, town: &str) -> Rc<Plan> {
        // From noon to noon it is one night.
        let date = (self.time() - 43_200).div_euclid(86_400);
        if self.night.date != date {
            self.night.date = date;
            self.night.plans.clear();
            self.night.met.clear();
        }
        if let Some(p) = self.night.plans.get(town) {
            return p.clone();
        }
        let p = Rc::new(self.make_plan(town));
        self.night.plans.insert(town.to_string(), p.clone());
        p
    }

    fn make_plan(&self, town: &str) -> Plan {
        let db = self.db.clone();
        let mut plan = Plan::default();
        let Some(def) = db.maps.get(town) else { return plan };
        let env = self.env();
        let wanted = self.wanted_now();
        let here = |e: &EntDef| e.cond.as_ref().is_none_or(|c| c.eval(&env));
        // The rooms one can get into now.
        let mut open = vec![town.to_string()];
        let mut k = 0;
        while let Some(m) = open.get(k).and_then(|m| db.maps.get(m)) {
            for e in m.ents.iter().filter(|e| here(e)) {
                if let EntKind::Warp { map, .. } = &e.kind {
                    if self.night.rooms.get(map).is_some_and(|r| r.town == town) && !open.contains(map) {
                        open.push(map.clone());
                    }
                }
            }
            k += 1;
        }
        open.remove(0);
        // What there is in each: beds first, for those who live there.
        let mut free: Vec<(String, Vec<((i32, i32), bool)>)> = Vec::new();
        for room in &open {
            let Some(mut m) = world::build(&db, room) else { continue };
            for (_, x, y, ch) in self.save.tiles.iter().filter(|t| t.0 == *room) {
                m.set(*x, *y, *ch);
            }
            let inn = self.room(room).inn;
            let coffer = lock::coffer_at(&db, &m);
            if inn || self.save.home.chests.contains_key(&format!("inn.{room}")) {
                if let Some((x, y)) = super::home::box_at(&db, &m, coffer) {
                    m.ents.push(Ent { sym: '?', x, y, kind: EntKind::Thing("home_box".into()), cond: None, nth: 0 });
                }
            }
            let (beds, floor) = berths(&m, coffer, if inn { 3 } else { 2 });
            let mut beds = VecDeque::from(beds);
            let cast = self.cast_of(room);
            for e in &m.ents {
                let EntKind::Npc(id) = &e.kind else { continue };
                let up = self.stays_in(room, id, &wanted, &cast) != Some(Pose::Sit);
                if !up && e.cond.as_ref().is_none_or(|c| c.eval(&env)) && !self.gone(id) {
                    if let Some(b) = beds.pop_front() {
                        plan.beds.entry(room.clone()).or_default().insert((e.sym, e.nth), b);
                    }
                }
            }
            // An inn keeps a bed for whoever comes late.
            if inn {
                beds.pop_back();
            }
            free.push((room.clone(), beds.into_iter().map(|b| (b, true)).chain(floor.into_iter().map(|b| (b, false))).collect()));
        }
        // Those of the street, in the order in which they were written.
        let cast = self.cast_of(town);
        let Some(m) = world::build(&db, town) else { return plan };
        let doors: Vec<(i32, i32)> = m.ents.iter().filter(|e| matches!(&e.kind, EntKind::Warp { map, .. } if self.room(map).inn)).map(|e| (e.x, e.y)).collect();
        let mut drinkers = 0;
        let mut home: Vec<&Ent> = Vec::new();
        // Something is told in passing that is only told in the rain or by night: one of those
        // who know it stays out.
        let region = town.split('_').next().unwrap_or("");
        let mut tells: Vec<&Rc<crate::db::Bark>> = db.barks.iter().filter(|b| b.once.as_ref().is_some_and(|f| self.save.var(f) == 0) && b.at.iter().any(|a| a == town || a == region) && by_the_clock(&b.cond)).collect();
        let mut folk: Vec<&Ent> = m.ents.iter().filter(|e| matches!(e.kind, EntKind::Npc(_))).collect();
        folk.sort_by_key(|e| if let EntKind::Npc(n) = &e.kind { !n.contains("drunk") } else { true });
        for e in folk {
            let EntKind::Npc(id) = &e.kind else { continue };
            let clock = def.ents.iter().any(|d| d.sym == e.sym && d.cond == e.cond && by_the_clock(&d.cond));
            if clock || !e.cond.as_ref().is_none_or(|c| c.eval(&env)) || self.keeps(id, &wanted, &cast) != Keep::Home {
                continue;
            }
            let sprite = db.npcs.get(id).map_or("", |n| n.sprite.strip_prefix("char.").unwrap_or(&n.sprite));
            if let Some(k) = tells.iter().position(|b| b.with.is_empty() && b.who.iter().any(|w| w == id || is(&db, id, w) || w == sprite)) {
                tells.remove(k);
                continue;
            }
            // A few are still on their way home from the inn.
            let near = doors.iter().any(|d| (d.0 - e.x).abs() + (d.1 - e.y).abs() <= 8);
            if drinkers < 2 && (near || id.contains("drunk")) && is(&db, id, "grown") && !["elder", "holy", "learned", "noble", "merchant"].iter().any(|g| is(&db, id, g)) {
                drinkers += 1;
                continue;
            }
            home.push(e);
        }
        // Whoever belongs somewhere goes there first.
        let kinds: Vec<Room> = open.iter().map(|r| self.room(r)).collect();
        let score = |e: &Ent, room: &str| if let EntKind::Npc(id) = &e.kind { suits(&db, id, room, &kinds[open.iter().position(|r| r == room)?]) } else { None };
        home.sort_by_cached_key(|e| (!open.iter().any(|r| score(e, r).is_some_and(|s| s >= 130)), e.y, e.x));
        let sizes: Vec<usize> = free.iter().map(|f| f.1.len()).collect();
        for (n, e) in home.into_iter().enumerate() {
            let EntKind::Npc(npc) = &e.kind else { continue };
            let best = (0..free.len()).filter(|i| !free[*i].1.is_empty()).filter_map(|i| Some((score(e, &free[i].0)? - (sizes[i] - free[i].1.len()) as i32 * 14 + if free[i].1[0].1 { 25 } else { 0 }, std::cmp::Reverse(i)))).max();
            let berth = best.map(|(_, std::cmp::Reverse(i))| {
                let (at, bed) = free[i].1.remove(0);
                (free[i].0.clone(), at, bed)
            });
            plan.out.push(Sleeper { npc: npc.clone(), key: (e.sym, e.nth), berth, sym: char::from_u32(SYM + n as u32).unwrap_or('?') });
        }
        plan
    }

    /// Someone who is in a room by day anyway: how they sleep there. `None`: they do not.
    fn stays_in(&self, room: &str, npc: &str, wanted: &HashSet<String>, cast: &HashSet<String>) -> Option<Pose> {
        let db = &self.db;
        match self.keeps(npc, wanted, cast) {
            Keep::Up => None,
            _ if self.room(room).inn => None,
            // Work never ends in a palace; and those with no business there go home (`leaves`).
            _ if self.room(room).public => None,
            _ if says(db, npc, |s| matches!(s, Stmt::Shop(_))) => Some(Pose::Stand),
            _ => Some(Pose::Sit),
        }
    }

    /// Who is in a hall by day for no reason goes home as well.
    fn leaves(&self, room: &str, npc: &str, wanted: &HashSet<String>, cast: &HashSet<String>) -> bool {
        self.room(room).public && idle_talk(&self.db, npc) && self.keeps(npc, wanted, cast) == Keep::Home
    }

    /// Another map: who slept on the last one, and who was away from it, is nothing to this
    /// one (whose things have the same symbols).
    pub(crate) fn night_over(&mut self) {
        let n = &mut self.night;
        n.hidden.clear();
        n.pose.clear();
        n.woken.clear();
        n.movers.clear();
        n.dark.clear();
        n.known = false;
    }

    /// A map was loaded: put to bed on it whoever sleeps, and away who is not there.
    pub(crate) fn night_map(&mut self) {
        self.night_over();
        self.night.late = self.late_now();
        if self.night.late {
            self.to_bed(false);
        }
    }

    /// Everybody of this map goes where they belong at night; those who are seen, on foot.
    fn to_bed(&mut self, seen: bool) {
        let Some(town) = self.night_town() else { return };
        self.night.known = true;
        let plan = self.plan_of(&town);
        let wanted = self.wanted_now();
        let here = self.map.id.clone();
        let cast = self.cast_of(&here);
        let env_live: Vec<bool> = self.map.ents.iter().map(|e| self.ent_live(e)).collect();
        let camp = town == here && !self.night.rooms.iter().any(|(r, k)| k.town == town && *r != town);
        for (i, live) in env_live.into_iter().enumerate() {
            let e = self.map.ents[i].clone();
            let EntKind::Npc(id) = &e.kind else { continue };
            let key = (e.sym, e.nth);
            if town == here {
                if let Some(s) = plan.out.iter().find(|s| s.key == key) {
                    // Someone the tale cannot do without stays where they can be found.
                    let lost = s.berth.is_none() && (wanted.contains(id) || !idle_talk(&self.db, id));
                    if camp {
                        self.night.pose.insert(i, Pose::Sit);
                    } else if !lost {
                        self.goes(i, s.berth.as_ref().map(|b| b.0.clone()), seen && live);
                    }
                } else if live && self.keeps(id, &wanted, &cast) == Keep::Here {
                    self.night.pose.insert(i, Pose::Sit);
                }
            } else if let Some(pose) = self.stays_in(&here, id, &wanted, &cast) {
                match plan.beds.get(&here).and_then(|b| b.get(&key)) {
                    // (Nobody jumps into bed before one's eyes.)
                    Some(b) if !seen => {
                        (self.map.ents[i].x, self.map.ents[i].y) = *b;
                        self.night.pose.insert(i, Pose::Lie);
                    }
                    _ => {
                        self.night.pose.insert(i, pose);
                    }
                }
            } else if self.leaves(&here, id, &wanted, &cast) {
                self.goes(i, None, seen && live);
            }
        }
        if town == here {
            self.shutters(&plan);
            return;
        }
        // Those who come in from the street.
        let db = self.db.clone();
        let m = db.maps.get(&town);
        for (n, s) in plan.out.iter().enumerate() {
            let Some((_, at, bed)) = s.berth.as_ref().filter(|b| b.0 == here) else { continue };
            let cond = m.and_then(|m| m.ents.iter().find(|e| e.sym == s.key.0 && matches!(&e.kind, EntKind::Npc(n) if *n == s.npc))).and_then(|e| e.cond.clone());
            let i = self.map.ents.len();
            self.map.ents.push(Ent { sym: s.sym, x: at.0, y: at.1, kind: EntKind::Npc(s.npc.clone()), cond, nth: 0 });
            let pose = if *bed { Pose::Lie } else { Pose::Sit };
            match self.way_out(*at).filter(|_| seen) {
                Some(mut p) => {
                    p.reverse();
                    let door = p.remove(0);
                    p.push(*at);
                    (self.map.ents[i].x, self.map.ents[i].y) = door;
                    self.night.movers.push(Mover { ent: i, path: p.into(), then: Some(pose), gone: None, wait: 1 + n as u32 % 7 * 3, stuck: 0 });
                }
                None => {
                    self.night.pose.insert(i, pose);
                }
            }
        }
    }

    /// Someone leaves this map for the night: by the door of their house if it can be seen, or
    /// by any other.
    fn goes(&mut self, i: usize, room: Option<String>, on_foot: bool) {
        let e = &self.map.ents[i];
        let (at, key) = ((e.x, e.y), (e.sym, e.nth));
        if !on_foot || !self.seen(at.0, at.1) {
            self.night.hidden.insert(key);
            return;
        }
        let path = self.way_through(at, room.as_deref()).unwrap_or_default();
        let back = self.homes.get(&i).copied().unwrap_or(at);
        self.night.movers.push(Mover { ent: i, path: path.into(), then: None, gone: Some(back), wait: (i % 6) as u32, stuck: 0 });
    }

    /// The doors of the page, the one to `room` first, else the nearest: the way there.
    fn way_through(&self, at: (i32, i32), room: Option<&str>) -> Option<Vec<(i32, i32)>> {
        let mut doors: Vec<(bool, i32, (i32, i32))> = self.map.ents.iter().filter(|e| self.seen(e.x, e.y) && self.ent_live(e)).filter_map(|e| if let EntKind::Warp { map, .. } = &e.kind { Some((Some(map.as_str()) != room, (e.x - at.0).abs() + (e.y - at.1).abs(), (e.x, e.y))) } else { None }).collect();
        doors.sort();
        let me = (self.save.x, self.save.y);
        let shut = |x: i32, y: i32| !walkable(self.map.tile(x, y)) || (x, y) == me || self.map.ents.iter().any(|e| (e.x, e.y) == (x, y) && !matches!(e.kind, EntKind::Warp { .. } | EntKind::Mark) && (x, y) != at && self.ent_live(e));
        doors.into_iter().take(2).find_map(|d| world::path(&self.map, at, d.2, &shut, 1500)).filter(|p| p.iter().all(|q| self.seen(q.0, q.1)))
    }

    /// From a bed or a place on the floor to the door: every tile, the first one beside it.
    fn way_out(&self, at: (i32, i32)) -> Option<Vec<(i32, i32)>> {
        round4(at).into_iter().filter(|p| self.can_walk(p.0, p.1)).find_map(|p| {
            let mut way = self.way_through(p, None)?;
            way.insert(0, p);
            Some(way)
        })
    }

    /// The clock passes the hour while the party is here.
    pub(crate) fn mind_the_hour(&mut self) {
        let late = self.late_now();
        if late == self.night.late || self.map.w == 0 {
            return;
        }
        self.night.known = false;
        self.lead = None;
        let on_foot = !self.blind;
        // Whoever is still on the way is there.
        self.night_over_page();
        self.night.late = late;
        if late {
            self.to_bed(on_foot);
        } else {
            self.get_up(on_foot);
        }
        self.touch(Dirty::Some);
    }

    fn get_up(&mut self, on_foot: bool) {
        self.night.dark.clear();
        self.night.woken.clear();
        let poses = std::mem::take(&mut self.night.pose);
        let hidden = std::mem::take(&mut self.night.hidden);
        for i in 0..self.map.ents.len() {
            let e = &self.map.ents[i];
            let (at, key) = ((e.x, e.y), (e.sym, e.nth));
            let guest = (SYM..SYM + 256).contains(&(e.sym as u32));
            if guest {
                // Out of the door; or gone when one comes back.
                let path = self.way_out(at).unwrap_or_default();
                self.night.movers.push(Mover { ent: i, path: path.into(), then: None, gone: Some(at), wait: (i % 6) as u32 * 2, stuck: 0 });
            } else if poses.get(&i) == Some(&Pose::Lie) {
                let by = round4(at).into_iter().find(|p| self.can_walk(p.0, p.1));
                self.night.movers.push(Mover { ent: i, path: by.into_iter().collect(), then: None, gone: None, wait: 0, stuck: 0 });
            } else if hidden.contains(&key) && on_foot && self.seen(at.0, at.1) && self.ent_live(e) {
                // From the nearest door to where they stand by day.
                if let Some(mut p) = self.way_through(at, None) {
                    p.reverse();
                    let door = p.remove(0);
                    p.push(at);
                    (self.map.ents[i].x, self.map.ents[i].y) = door;
                    self.night.movers.push(Mover { ent: i, path: p.into(), then: None, gone: None, wait: (i % 9) as u32 * 2, stuck: 0 });
                }
            }
        }
    }

    /// Another page is looked at: whoever was on their way has got there.
    pub(crate) fn night_over_page(&mut self) {
        for m in std::mem::take(&mut self.night.movers) {
            self.arrived_home(&m);
        }
    }

    fn arrived_home(&mut self, m: &Mover) {
        let Some(e) = self.map.ents.get_mut(m.ent) else { return };
        self.slides.remove(&Some(m.ent));
        if let Some(back) = m.gone {
            (e.x, e.y) = back;
            let key = (e.sym, e.nth);
            self.night.hidden.insert(key);
            return;
        }
        if let Some(p) = m.path.back() {
            (e.x, e.y) = *p;
        }
        if let Some(p) = m.then {
            self.night.pose.insert(m.ent, p);
            self.touch(Dirty::Some);
        }
    }

    /// Those on their way take a step. Has anyone moved?
    pub(crate) fn homeward(&mut self) -> bool {
        if self.night.movers.is_empty() || self.now_ms < self.night.next || self.vm.is_some() {
            return false;
        }
        self.night.next = self.now_ms + PACE;
        let me = (self.save.x, self.save.y);
        let mut moved = false;
        let mut k = 0;
        while k < self.night.movers.len() {
            let m = &mut self.night.movers[k];
            if m.wait > 0 {
                m.wait -= 1;
                k += 1;
                continue;
            }
            let i = m.ent;
            let Some(&to) = m.path.front() else {
                // No way that one sees: they stay until one looks elsewhere.
                k += 1;
                continue;
            };
            let last = m.path.len() == 1;
            let e = &self.map.ents[i];
            let from = (e.x, e.y);
            if to == me || !last && self.solid_ent(to.0, to.1) || self.is_down(i) {
                // (Not for ever: somebody may stand in the only way.)
                let m = &mut self.night.movers[k];
                m.stuck += 1;
                if m.stuck > 20 {
                    let m = self.night.movers.remove(k);
                    self.arrived_home(&m);
                    moved = true;
                } else {
                    k += 1;
                }
                continue;
            }
            (self.map.ents[i].x, self.map.ents[i].y) = to;
            self.slides.insert(Some(i), (from, self.now_ms, PACE));
            self.facing.insert(i, facing(to.0 - from.0, to.1 - from.1));
            moved = true;
            if last {
                let mut m = self.night.movers.remove(k);
                m.path.clear();
                self.arrived_home(&m);
            } else {
                self.night.movers[k].path.pop_front();
                k += 1;
            }
        }
        moved
    }

    /// Where the guide's marks are tonight: with those who went home.
    pub(super) fn tonight(&self, marks: &[&Mark]) -> Vec<Mark> {
        let at_home = |m: &Mark| {
            let s = self.night.plans.get(&m.map)?.out.iter().find(|s| Some(s.key.0) == m.sym)?;
            Some(Mark { stage: m.stage, map: s.berth.as_ref()?.0.clone(), sym: Some(s.sym) })
        };
        marks.iter().map(|m| if self.night.late { at_home(m) } else { None }.unwrap_or_else(|| (*m).clone())).collect()
    }

    /// Somebody is asked for who is behind a locked door: they come out.
    pub(crate) fn call_out(&mut self) {
        if self.night.hidden.is_empty() || !self.night.late {
            return;
        }
        let wanted = self.wanted_now();
        let keys: Vec<(char, usize)> = self.map.ents.iter().filter(|e| self.away(e) && matches!(&e.kind, EntKind::Npc(n) if wanted.contains(n))).map(|e| (e.sym, e.nth)).collect();
        for k in keys {
            let housed = self.night.plans.get(&self.map.id).is_some_and(|p| p.out.iter().any(|s| s.key == k && s.berth.is_some()));
            if !housed {
                self.night.hidden.remove(&k);
            }
        }
    }

    // ------------------------------------------------------------ what one sees

    /// The windows behind which nobody is up: those of the houses, but for the inn and a few.
    fn shutters(&mut self, plan: &Plan) {
        let m = &self.map;
        let doors: Vec<(&String, (i32, i32))> = m.ents.iter().filter_map(|e| if let EntKind::Warp { map, .. } = &e.kind { Some((map, (e.x, e.y))) } else { None }).collect();
        let mut dark = HashSet::new();
        for i in (0..m.w * m.h).filter(|i| m.tiles[*i as usize] == 'v') {
            let (x, y) = (i % m.w, i / m.w);
            // A window belongs to the door of the same wall.
            let door = doors.iter().filter(|d| (d.1 .1 - y).abs() <= 1 && (d.1 .0 - x).abs() <= 7).filter(|d| (x.min(d.1 .0)..=x.max(d.1 .0)).all(|k| matches!(m.tile(k, y), '#' | 'v' | '+' | '|'))).min_by_key(|d| (d.1 .0 - x).abs());
            let lit = match door {
                Some((room, _)) => self.room(room).inn || !plan.beds.contains_key(*room) && room.bytes().map(u32::from).sum::<u32>() % 4 == 0,
                None => super::hash(x / 4, y) % 4 == 0,
            };
            if !lit {
                dark.insert((x, y));
            }
        }
        self.night.dark = dark;
    }

    /// Is there light behind this window?
    pub(crate) fn window_lit(&self, x: i32, y: i32) -> bool {
        !self.lamps_out() && !self.night.dark.contains(&(x, y)) && !self.lamp_out(x, y)
    }

    /// What of the night the picture of the place depends on.
    pub(crate) fn night_key(&self) -> usize {
        (self.night.pose.values().filter(|p| **p == Pose::Lie).count() * 100 + self.night.woken.len()) * 1000 + self.night.dark.len()
    }

    /// Someone in a bed is part of the bed: it with their head on the pillow.
    pub(crate) fn tucked(&self, x: i32, y: i32, bed: &Rc<Sprite>) -> Rc<Sprite> {
        if self.night.pose.is_empty() {
            return bed.clone();
        }
        let who = self.map.ents.iter().enumerate().find(|(i, e)| (e.x, e.y) == (x, y) && self.night.pose.get(i) == Some(&Pose::Lie) && self.ent_live(e));
        let Some(EntKind::Npc(id)) = who.map(|w| &w.1.kind) else { return bed.clone() };
        let Some(s) = self.db.npcs.get(id).and_then(|n| self.sprite_of(&format!("{}.d", n.sprite))) else { return bed.clone() };
        let s = if who.is_some_and(|w| self.abed(w.0)) { eyes_shut(&s) } else { s };
        if (bed.w, bed.h, s.w, s.h) != (16, 16, 16, 16) {
            return bed.clone();
        }
        let mut px = bed.px.clone();
        // The head as far as the chin; the blanket begins there.
        let top = (0..16).find(|y| (0..16).any(|x| s.px[y * 16 + x] != CLEAR)).unwrap_or(0);
        for y in 0..8 {
            for x in 2..14 {
                let p = s.px[(top + y).min(15) * 16 + x];
                if p != CLEAR {
                    px[(y + 2) * 16 + x] = p;
                }
            }
        }
        Rc::new(Sprite { w: 16, h: 16, px })
    }

    pub(crate) fn lies(&self, i: usize) -> bool {
        self.night.pose.get(&i) == Some(&Pose::Lie)
    }

    /// The picture of someone who may be asleep on the floor, made once; and what they do
    /// there: nothing.
    pub(crate) fn dozing(&mut self, i: usize, name: &str, s: &Rc<Sprite>, act: Act) -> (Rc<Sprite>, Act) {
        // (By day, too, if the tale has them so: at a table, and a cat wherever it lies.)
        let id = if let EntKind::Npc(id) = &self.map.ents[i].kind { id.as_str() } else { "" };
        let nods = self.staged_sleeps(id);
        let pose = match self.night.pose.get(&i).copied() {
            Some(p) => p,
            None if nods && !is(&self.db, id, "animal") => Pose::Sit,
            None if nods => Pose::Lie,
            None => return (s.clone(), act),
        };
        let (sits, sleeps) = (pose == Pose::Sit, nods || self.abed(i));
        let make = || {
            let s = if sleeps { eyes_shut(s) } else { s.clone() };
            if sits { crime::kneeling(&s) } else { s }
        };
        let s = self.night.pics.entry(format!("{name} {sits} {sleeps}")).or_insert_with(make).clone();
        let act = match act {
            Act::Person { phase, from, since, takes, .. } if sleeps => Act::Person { phase, from, since, takes, idle: Idle::None },
            a => a,
        };
        (s, act)
    }

    // ------------------------------------------------------------ what they say

    /// A line about the hour for this one.
    fn night_line(&mut self, script: &str, i: usize) -> Option<String> {
        const KINDS: [&str; 15] = ["child", "elder", "noble", "learned", "holy", "bard", "sailor", "rogue", "smith", "dvarrin", "murkin", "sylvar", "qasrethi", "merrow", "guard"];
        let own: Vec<&str> = KINDS.into_iter().filter(|k| self.is_any(i, &[k.to_string()])).collect();
        // Their own way of saying it more often than anybody's; children always.
        let any = !own.contains(&"child") && self.rand_free(100) < 30;
        let line = if any { None } else { self.pick_line(script, |_, who| own.contains(&who)) };
        line.or_else(|| self.pick_line(script, |_, who| who == "folk")).map(|l| l.1)
    }

    /// Does one of the party's jobs have to do with them?
    pub(crate) fn has_job(&self, npc: &str) -> bool {
        self.save.jobs.iter().any(|j| j.who == npc || j.what == npc)
    }

    /// Someone is spoken to at night. 0: as by day. 1: they said something about it first.
    /// 2: that was all.
    pub(crate) fn night_talk(&mut self, i: usize, id: &str) -> u8 {
        if !self.night.late {
            return 0;
        }
        let db = self.db.clone();
        let again = !self.night.met.insert(id.to_string());
        if self.abed(i) {
            let shop = says(&db, id, |s| matches!(s, Stmt::Shop(_)));
            let done = idle_talk(&db, id) && !self.has_job(id);
            let Some(text) = self.night_line(if again { "night_again" } else if shop { "night_shop" } else { "night_woken" }, i) else { return 0 };
            if done {
                self.say(id, &text);
                return 2;
            }
            self.night.woken.insert(i);
            self.pending.push_back(Stmt::Say { who: id.to_string(), text });
            return 1;
        }
        // Up late, and not because it is their work.
        if again || self.map.kind != "town" || self.is_guard(i) || ["animal", "ghost"].iter().any(|g| is(&db, id, g)) || self.night_town().is_none() {
            return 0;
        }
        let Some(text) = self.night_line("night_up", i) else { return 0 };
        self.pending.push_back(Stmt::Say { who: id.to_string(), text });
        1
    }
}

#[cfg(test)]
impl Game {
    /// Everybody who is not in the street tonight: who, and where they are.
    pub(super) fn asleep_from(&mut self, town: &str) -> Vec<(String, Option<(String, (i32, i32), bool)>)> {
        self.plan_of(town).out.iter().map(|s| (s.npc.clone(), s.berth.clone())).collect()
    }
    pub(super) fn on_their_way(&self) -> Vec<String> {
        self.night.movers.iter().map(|m| format!("{:?} at {},{} {:?} wait {} stuck {}", self.map.ents[m.ent].kind, self.map.ents[m.ent].x, self.map.ents[m.ent].y, m.path, m.wait, m.stuck)).collect()
    }
    pub(super) fn walkers(&self) -> usize {
        self.night.movers.len()
    }
    /// Those the tale waits for, or who only grumble.
    pub(super) fn only_grumbles(&self, npc: &str) -> bool {
        idle_talk(&self.db, npc)
    }
}
