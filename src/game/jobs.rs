//! Notice boards, and the work people have for the party again and again. Which notes hang
//! where follows from the day and the town (nothing of it is saved but what was taken on,
//! and which part of a quarrel was read last). The words are in data/db/work_*.db.

use super::folk::hold_of;
use super::{life, paper, Dirty, Game, Input, Lead, Mode};
use crate::db::{Db, EntKind};
use crate::guide::Mark;
use crate::script::{Opt, Stmt};
use crate::state::Job;
use crate::work::Work;
use crate::world::{self, Ent, Map, PAGE_H, PAGE_W};
use std::collections::{HashMap, HashSet, VecDeque};
use std::rc::Rc;

/// So many jobs at once.
pub(crate) const MOST: usize = 5;
/// A job that was done is not to be had again for so many days.
const REST: i64 = 6;
/// Places nobody lives in any more, or only the party does: no board there.
const NO_BOARD: [&str; 8] = ["gry_gate", "isl_teeth_landing", "fal_struck", "fal_bridge", "fal_oldwell", "qas_tomb_gate", "vrs_forty", "lst_camp"];
/// The symbol of a thing the game has put on a map; those of jobs come after it.
const SYM: u32 = 0xE900;

/// A note as it hangs there.
#[derive(Clone, Debug, Default)]
pub(crate) struct Note {
    /// The `[work]`; empty: a word about someone who died.
    pub work: String,
    pub job: Option<Job>,
    /// The npc who wrote it.
    pub who: String,
    pub look: String,
    pub text: String,
    pub sign: String,
    /// Somebody (the party) has it: only the pin is left.
    pub taken: bool,
}

pub(crate) struct Board {
    pub town: String,
    pub name: String,
    pub notes: Vec<Note>,
    pub open: Option<usize>,
}

impl Board {
    /// Does time pass for it (does it want ticks, about seven a second)?
    pub fn waits(&self) -> bool {
        false
    }
}

pub(crate) fn hash(s: &str) -> u32 {
    let h = s.bytes().fold(2_166_136_261u32, |a, b| (a ^ b as u32).wrapping_mul(16_777_619));
    let h = (h ^ (h >> 15)).wrapping_mul(0x85EB_CA77);
    h ^ (h >> 13)
}

pub(crate) fn number(n: i32) -> String {
    const N: [&str; 13] = ["no", "one", "two", "three", "four", "five", "six", "seven", "eight", "nine", "ten", "eleven", "twelve"];
    N.get(n.max(0) as usize).map_or(n.to_string(), |s| s.to_string())
}

/// More than one of it.
pub(crate) fn plural(s: &str) -> String {
    if let Some((a, b)) = s.split_once(" of ") {
        return format!("{} of {b}", plural(a));
    }
    let end = |t: &str| s.ends_with(t);
    for (one, many) in [("wolf", "wolves"), ("man", "men"), ("tooth", "teeth"), ("moss", "moss"), ("ash", "ash"), ("dust", "dust"), ("ink", "ink"), ("moth", "moths"), ("fish", "fish"), ("trout", "trout"), ("carp", "carp"), ("pike", "pike"), ("perch", "perch"), ("sand", "sand"), ("gilt", "gilt"), ("glass", "glass"), ("eye", "eyes")] {
        if end(one) {
            return format!("{}{many}", &s[..s.len() - one.len()]);
        }
    }
    if end("s") || end("x") || end("ch") || end("sh") {
        format!("{s}es")
    } else if end("y") && !end("ay") && !end("ey") && !end("oy") {
        format!("{}ies", &s[..s.len() - 1])
    } else {
        format!("{s}s")
    }
}

/// What can be made by hand (`cook`, `smith`) by one who is so good at it.
pub(crate) fn makes(db: &Db, how: &str, skill: i32) -> Vec<String> {
    let craft = if how == "cook" { "cooking" } else { "smithing" };
    let mut out: Vec<String> = db.recipes.values().filter(|r| r.craft == craft && r.skill <= skill && db.items.get(&r.make).is_some_and(|i| i.kind != "home")).map(|r| r.make.clone()).collect();
    out.sort();
    out.dedup();
    out
}

/// A person with a name of their own, and not "A Pilgrim" or "Keep Guard".
fn named(name: &str) -> bool {
    const NOT: [&str; 34] = [
        "A", "An", "The", "Keep", "Crown", "Hall-Guard", "Halberdier", "Footman", "Acolyte", "Pilgrim", "Dominion", "Harbour", "Toll", "Door-warden", "South", "Flag", "Thin", "Sleeping", "Garrison", "Knight", "Clerk", "Inkguard", "Man", "Quay",
        "Company", "Usher", "Warden", "Town", "Lamplit", "Wool-factor", "Qasrethi", "Lute-player", "Crossing-sweeper", "Children",
    ];
    let first = name.split(' ').next().unwrap_or("");
    !NOT.contains(&first) || name.split(' ').count() > 2 && !matches!(first, "A" | "An" | "The" | "Man" | "Keep" | "Crown" | "Harbour" | "South" | "Children" | "Company") && !name.contains(" of the ")
}

/// The people of a town: its map, and the rooms one gets to from it.
pub(crate) fn rooms(db: &Db, town: &str) -> Vec<String> {
    let mut out = vec![town.to_string()];
    let mut i = 0;
    while let Some(m) = out.get(i).and_then(|m| db.maps.get(m)) {
        for e in &m.ents {
            if let EntKind::Warp { map, .. } = &e.kind {
                if db.maps.get(map).is_some_and(|m| m.kind == "interior") && !map.starts_with("gld_") && !out.contains(map) {
                    out.push(map.clone());
                }
            }
        }
        i += 1;
    }
    out
}

/// The place on the world a town belongs to: its own, or that of the town it is part of.
pub(crate) fn place_of<'a>(db: &'a Db, town: &str) -> Option<&'a crate::db::Place> {
    let region = town.split('_').next().unwrap_or(town);
    db.places.values().find(|p| p.map == town).or_else(|| db.places.values().find(|p| p.map.split('_').next() == Some(region) && db.maps.get(&p.map).is_some_and(|m| m.kind == "town")))
}

/// Those who lurk in the country round a town: the zone, and its table.
pub(crate) fn wilds(db: &Db, town: &str) -> Option<(char, String)> {
    let p = place_of(db, town)?;
    let w = db.worlds.get(&p.world)?;
    let mut z = *w.zones.get(p.page.1 as usize)?.get(p.page.0 as usize)?;
    if !w.enc.contains_key(&z) {
        z = if town.starts_with("isl") { 'i' } else { return None };
    }
    Some((z, w.enc.get(&z)?.clone()))
}

fn prey(db: &Db, table: &str) -> Vec<String> {
    let mut v: Vec<String> = db.encounters.get(table).map(|e| e.groups.iter().flat_map(|g| g.1.clone()).collect()).unwrap_or_default();
    v.sort();
    v.dedup();
    v
}

fn in_shops(db: &Db, item: &str) -> bool {
    db.shops.values().any(|s| s.items.iter().any(|i| i == item))
}

/// What a monster of this level is worth in experience (`db::monster_stats`).
fn worth(l: i32) -> f32 {
    let l = l as f32;
    4.0 + 1.5 * l + 0.22 * l * l
}

/// Tiles that are free, and where something may stand without being in anybody's way: all
/// that could be walked to still can be. The first in the order of `rank` (smaller first).
pub(super) fn free_spot(m: &Map, from: (i32, i32), not: &[(i32, i32)], rank: &dyn Fn(i32, i32) -> Option<i64>) -> Option<(i32, i32)> {
    // (Who stands there only for a while does not count, but is left room as well.)
    let solid: HashSet<(i32, i32)> = m.ents.iter().filter(|e| e.cond.is_none() && matches!(e.kind, EntKind::Npc(_) | EntKind::Chest { .. } | EntKind::Sign(_) | EntKind::Thing(_))).map(|e| (e.x, e.y)).chain(not.iter().copied()).collect();
    let flood = |more: Option<(i32, i32)>| -> HashSet<(i32, i32)> {
        let mut seen = HashSet::from([from]);
        let mut q = VecDeque::from([from]);
        while let Some((x, y)) = q.pop_front() {
            for n in [(x + 1, y), (x - 1, y), (x, y + 1), (x, y - 1)] {
                if m.inside(n.0, n.1) && crate::db::walkable(m.tile(n.0, n.1)) && !solid.contains(&n) && Some(n) != more && seen.insert(n) {
                    q.push_back(n);
                }
            }
        }
        seen
    };
    let all = flood(None);
    let mut can: Vec<(i64, i32, i32)> = all
        .iter()
        .filter(|(x, y)| {
            let (px, py) = (x.rem_euclid(PAGE_W), y.rem_euclid(PAGE_H));
            matches!(m.tile(*x, *y), '.' | ',' | '_' | '*')
                && (1..PAGE_W - 1).contains(&px)
                && (2..PAGE_H - 1).contains(&py)
                && all.contains(&(*x, *y + 1))
                && !m.ents.iter().any(|e| (e.x - x).abs() <= 1 && (e.y - y).abs() <= 1)
                && !not.iter().any(|n| (n.0 - x).abs() <= 1 && (n.1 - y).abs() <= 1)
        })
        .filter_map(|(x, y)| Some((rank(*x, *y)?, *x, *y)))
        .collect();
    can.sort();
    can.into_iter().map(|c| (c.1, c.2)).find(|p| flood(Some(*p)).len() + 1 == all.len())
}

/// Where one comes into a town.
pub(super) fn way_in(db: &Db, m: &Map) -> Option<(i32, i32)> {
    let beside = |e: &Ent| [(e.x, e.y + 1), (e.x, e.y - 1), (e.x + 1, e.y), (e.x - 1, e.y), (e.x, e.y)].into_iter().find(|p| crate::db::walkable(m.tile(p.0, p.1)));
    let ways = |town: bool| m.ents.iter().filter(move |e| matches!(&e.kind, EntKind::Warp { map, .. } if !town || db.maps.get(map).is_some_and(|m| m.kind != "interior"))).find_map(beside);
    let p = db.places.values().find(|p| p.map == m.id).and_then(|p| m.spot(&p.entry));
    p.or_else(|| m.ents.iter().find(|e| matches!(e.kind, EntKind::Mark)).map(|e| (e.x, e.y))).or_else(|| ways(true)).or_else(|| ways(false))
}

impl Job {
    pub(crate) fn letter(&self) -> bool {
        self.kind == "letter"
    }
}

impl Game {
    /// The town the party is in, be it in one of its rooms.
    pub(crate) fn town_here(&self) -> Option<String> {
        if self.map.kind == "town" {
            return Some(self.map.id.clone());
        }
        let region = self.map.id.split('_').next()?;
        self.db.maps.values().filter(|m| m.kind == "town" && m.id.split('_').next() == Some(region)).find(|m| rooms(&self.db, &m.id).contains(&self.map.id)).map(|m| m.id.clone())
    }

    /// Can one still go there?
    fn town_open(&self, town: &str) -> bool {
        // Highcalder is not itself any more once the feathers were brought there.
        if town.starts_with("hcl_") && self.save.var("q.mq07") >= 10 || town == "fal_bunting" && self.save.var("q.mq07") >= 40 {
            return false;
        }
        place_of(&self.db, town).is_none_or(|p| p.cond.as_ref().is_none_or(|c| c.eval(&self.env())))
    }

    pub(crate) fn dead(&self, npc: &str) -> bool {
        self.fell(npc)
    }

    /// Who lives there now: the person, and the map they are on.
    pub(crate) fn residents(&self, town: &str) -> Vec<(String, String)> {
        let env = self.env();
        let mut out: Vec<(String, String)> = Vec::new();
        for m in rooms(&self.db, town) {
            let Some(def) = self.db.maps.get(&m) else { continue };
            for e in &def.ents {
                let EntKind::Npc(id) = &e.kind else { continue };
                if e.cond.as_ref().is_none_or(|c| c.eval(&env)) && !self.dead(id) && !out.iter().any(|o| o.0 == *id) {
                    out.push((id.clone(), m.clone()));
                }
            }
        }
        out
    }

    /// The notice board of this map: where it stands, if it has one.
    pub(crate) fn board_spot(&self) -> Option<(i32, i32)> {
        let m = &self.map;
        if m.kind != "town" || m.id.starts_with("col_") || NO_BOARD.contains(&m.id.as_str()) {
            return None;
        }
        if let Some(e) = m.ents.iter().find(|e| matches!(&e.kind, EntKind::Thing(t) if t == "board")) {
            return Some((e.x, e.y));
        }
        let from = way_in(&self.db, m)?;
        // By the inn; else by the well, or in the middle of things.
        let inn = m.ents.iter().find(|e| matches!(&e.kind, EntKind::Warp { map, .. } if map.contains("_inn"))).map(|e| (e.x, e.y + 1));
        let well = || (0..m.h).flat_map(|y| (0..m.w).map(move |x| (x, y))).find(|(x, y)| m.tile(*x, *y) == 'w');
        let folk: Vec<&Ent> = m.ents.iter().filter(|e| matches!(e.kind, EntKind::Npc(_))).collect();
        let n = folk.len().max(1) as i32;
        let mid = inn.or_else(well).unwrap_or((folk.iter().map(|e| e.x).sum::<i32>() / n, folk.iter().map(|e| e.y).sum::<i32>() / n));
        let other: Vec<(i32, i32)> = self.coffer().into_iter().collect();
        free_spot(m, from, &other, &|x, y| {
            let d = (x - mid.0).abs() + (y - mid.1).abs();
            // With something behind it, and a road before it, it is seen and in nobody's way.
            let back = !crate::db::walkable(m.tile(x, y - 1));
            let road = (1..=2).any(|k| m.tile(x, y + k) == ':');
            (d >= 2).then_some((d * 10 + if back { 0 } else { 12 } + if road { 0 } else { 14 }) as i64)
        })
    }

    /// Put what the jobs left lying about on this map.
    pub(crate) fn job_things(&mut self) {
        self.map.ents.retain(|e| e.sym as u32 <= SYM || e.sym as u32 > SYM + 64);
        let db = self.db.clone();
        for i in 0..self.save.jobs.len() {
            let j = self.save.jobs[i].clone();
            if j.done >= j.need {
                continue;
            }
            let what = match j.kind.as_str() {
                "lost" if j.map == self.map.id => "lost",
                "bounty" if self.map.kind == "world" && place_of(&db, &j.map).is_some_and(|p| p.world == self.map.id) => "lair",
                _ => continue,
            };
            if j.at.is_none() {
                self.save.jobs[i].at = db.works.get(&j.work).and_then(|w| w.spot);
            }
            if self.save.jobs[i].at.is_none() {
                self.save.jobs[i].at = if what == "lair" {
                    self.wild_spot(&j.map, hash(&j.work) ^ j.day as u32, 7, 15)
                } else {
                    let salt = hash(&format!("{}{}", j.work, j.day));
                    way_in(&db, &self.map).and_then(|from| {
                        free_spot(&self.map, from, &[], &|x, y| {
                            let far = (x - from.0).abs() + (y - from.1).abs() > 8;
                            (far && (1..=2).all(|k| self.map.tile(x, y + k) != ':')).then_some((hash(&format!("{x},{y},{salt}"))) as i64)
                        })
                    })
                };
            }
            // (Somebody may be sitting on it.)
            if let Some((x, y)) = self.save.jobs[i].at.filter(|p| !self.map.ents.iter().any(|e| (e.x, e.y) == *p && matches!(e.kind, EntKind::Npc(_)))) {
                let sym = char::from_u32(SYM + 1 + i as u32).unwrap_or('?');
                self.map.ents.push(Ent { sym, x, y, kind: EntKind::Thing(what.into()), cond: None, nth: 0 });
            }
        }
    }

    /// A tile of the wild near a town, on the map of the world that is walked: so many steps
    /// from it, where those of its country are met.
    fn wild_spot(&self, town: &str, salt: u32, lo: i32, hi: i32) -> Option<(i32, i32)> {
        let from = world::place_at(place_of(&self.db, town)?);
        let zone = wilds(&self.db, town)?.0;
        let sail = self.save.var("has_ship") != 0;
        let mut steps: HashMap<(i32, i32), i32> = HashMap::from([(from, 0)]);
        let mut q = VecDeque::from([from]);
        while let Some((x, y)) = q.pop_front() {
            let d = steps[&(x, y)];
            for n in [(x + 1, y), (x - 1, y), (x, y + 1), (x, y - 1)] {
                let ch = self.map.tile(n.0, n.1);
                let door = self.map.ents.iter().any(|e| (e.x, e.y) == n);
                if d < hi && self.map.inside(n.0, n.1) && !door && (crate::db::walkable(ch) || sail && ch == '~') && !steps.contains_key(&n) {
                    steps.insert(n, d + 1);
                    q.push_back(n);
                }
            }
        }
        let good = |lo: i32| {
            steps
                .iter()
                .filter(|((x, y), d)| {
                    let ch = self.map.tile(*x, *y);
                    let here = if ch == '~' { 'o' } else { self.map.zone(*x, *y) };
                    **d >= lo && here == zone && !matches!(ch, ':' | '=' | '+' | '~') && (1..PAGE_W - 1).contains(&x.rem_euclid(PAGE_W)) && (1..PAGE_H - 1).contains(&y.rem_euclid(PAGE_H)) && [(1, 0), (-1, 0), (0, 1), (0, -1)].iter().filter(|(a, b)| crate::db::walkable(self.map.tile(x + a, y + b))).count() >= 3
                })
                .map(|(p, _)| *p)
                .min_by_key(|(x, y)| (hash(&format!("{x},{y},{salt}")), *x, *y))
        };
        good(lo).or_else(|| good(1))
    }

    /// Can this be asked for here and now, by this person? With all that belongs to it.
    pub(crate) fn job_from(&self, w: &Work, who: &str, town: &str, seed: u32) -> Option<Job> {
        let db = &self.db;
        let home = db.maps.get(town)?;
        let level = home.level.max(1);
        let lead = self.save.avg_level().max(self.save.lead_level());
        let pick = |v: &[String], k: u32| -> Option<String> { v.get((hash(&format!("{seed}{k}")) as usize) % v.len().max(1)).cloned() };
        let between = |lo: i32, hi: i32| w.need.map_or(lo + (seed / 7 % (hi - lo + 1).max(1) as u32) as i32, |(a, b)| a + (seed / 7 % (b - a + 1).max(1) as u32) as i32);
        let mut j = Job { kind: w.kind.clone(), work: w.id.clone(), who: who.into(), map: town.into(), need: 1, day: self.today(), ..Default::default() };
        let mut pay = 8.0 + 2.0 * level as f32;
        let mut xp = 1.2 * worth(level);
        let table = wilds(db, town).map(|t| prey(db, &t.1)).unwrap_or_default();
        // Nothing far from home while the tale is only beginning.
        if self.save.var("q.mq00") < 100 && !matches!(w.kind.as_str(), "lost" | "cheer" | "word") && !(w.kind == "letter" && !w.to.contains(&"far".to_string())) {
            return None;
        }
        match w.kind.as_str() {
            "hunt" | "bounty" => {
                let can: Vec<String> = table.iter().filter(|m| (w.what.is_empty() || w.what.contains(m)) && db.monsters.get(m).is_some_and(|m| !m.boss && m.level <= lead + 5)).cloned().collect();
                let m = db.monsters.get(&pick(&can, 1)?)?;
                if w.kind == "hunt" {
                    j.what = m.id.clone();
                    j.need = between(3, 5);
                    pay = 8.0 + j.need as f32 * (4.0 + 1.6 * m.level as f32);
                    xp = 0.5 * j.need as f32 * worth(m.level);
                } else {
                    let l = (m.level + 2).max(level);
                    j.what = format!("famed:{}:{l}:{}", m.id, w.named);
                    pay = 25.0 + 14.0 * l as f32;
                    xp = 3.0 * worth(l);
                }
            }
            "bring" => {
                // What those of the country carry, and no shop sells.
                let mut can: Vec<String> = table.iter().filter_map(|m| db.monsters.get(m)).filter(|m| m.level <= lead + 5).flat_map(|m| m.drops.iter().map(|d| d.0.clone())).filter(|i| (w.what.is_empty() || w.what.contains(i)) && db.items.get(i).is_some_and(|i| i.kind == "loot" && i.price > 0) && !in_shops(db, i)).collect();
                can.sort();
                can.dedup();
                j.what = pick(&can, 2)?;
                let price = db.items.get(&j.what)?.price;
                j.need = between(2, 4);
                // Dear things are wanted one at a time.
                if price > 60 + 4 * level {
                    j.need = 1;
                }
                pay = 6.0 + 1.5 * level as f32 + 0.8 * (price * j.need) as f32;
                xp = 0.45 * j.need as f32 * worth(level);
            }
            "fish" => {
                if !self.waters(town) {
                    return None;
                }
                let water = super::fish::water_of(&home.theme);
                let can: Vec<String> = db.fish.values().filter(|f| f.waters.iter().any(|x| x == water) && f.often >= 7 && f.fight <= 2 + level / 6 && f.when.is_none()).map(|f| format!("fish_{}", f.id)).filter(|i| (w.what.is_empty() || w.what.contains(i)) && db.items.get(i).is_some_and(|i| i.price > 0) && !in_shops(db, i)).collect();
                j.what = pick(&can, 3)?;
                let price = db.items.get(&j.what)?.price;
                j.need = between(2, 3);
                if price > 45 {
                    j.need = 1;
                }
                pay = 6.0 + 1.5 * level as f32 + 0.85 * (price * j.need) as f32;
                xp = 0.4 * j.need as f32 * worth(level);
            }
            "cook" | "smith" => {
                let skill = self.skill(if w.kind == "cook" { "cooking" } else { "smithing" });
                let can: Vec<String> = makes(db, &w.kind, skill + 1).into_iter().filter(|i| (w.what.is_empty() || w.what.contains(i)) && db.items.get(i).is_some_and(|i| i.price > 0 && i.price <= 60 + 40 * level)).collect();
                j.what = pick(&can, 4)?;
                j.quality = (seed as i32 & 1).min(skill / 6) + (skill / 20).min(1);
                // (Some things are made more of, and not better.)
                if !super::craft::graded(db, &j.what) {
                    j.quality = 0;
                }
                let price = db.items.get(&crate::db::item_id(&j.what, j.quality, None))?.price;
                pay = 8.0 + 2.0 * level as f32 + 0.85 * price as f32;
            }
            "letter" => {
                if w.to.iter().any(|t| t == "far") {
                    let here = place_of(db, town).map(|p| p.world.clone());
                    let mut can: Vec<String> = Vec::new();
                    for p in db.places.values().filter(|p| self.save.found.contains(&p.id) && p.map != town && Some(&p.world) == here.as_ref() && db.maps.get(&p.map).is_some_and(|m| m.kind == "town") && !NO_BOARD.contains(&p.map.as_str()) && self.town_open(&p.map)) {
                        can.extend(self.writers(&p.map).into_iter().map(|r| r.0));
                    }
                    j.what = pick(&can, 5)?;
                    pay = 14.0 + 5.0 * level as f32;
                    xp = 2.5 * worth(level);
                } else {
                    let live = self.residents(town);
                    let can: Vec<String> = if w.to.is_empty() { self.writers(town).into_iter().map(|r| r.0).collect() } else { w.to.iter().filter(|t| live.iter().any(|r| r.0 == **t)).cloned().collect() };
                    let can: Vec<String> = can.into_iter().filter(|c| c != who).collect();
                    j.what = pick(&can, 5)?;
                }
            }
            "cheer" => {
                let live = self.residents(town);
                j.what = w.to.iter().find(|t| live.iter().any(|r| r.0 == **t)).cloned()?;
            }
            "lost" | "word" => {}
            _ => return None,
        }
        j.gold = (pay.round() as i32).max(1);
        j.xp = (xp.round() as i32).max(1);
        // Now and then there is something with it.
        let most = if w.kind == "bounty" { 40 + 10 * level } else { 12 + 4 * level };
        if w.kind == "bounty" || seed % 4 == 1 {
            let mut all: Vec<(i32, String)> = ["travel_bread", "tincture", "ink_vial", "salve", "honey_cake", "strong_tea", "antidote", "draught", "ink_flask", "smoke_bomb", "fire_flask", "frost_flask", "smelling_salts", "camp_kit", "sun_shard"].iter().filter_map(|i| Some((db.items.get(i)?.price, i.to_string()))).filter(|i| i.0 <= most).collect();
            all.sort();
            let best: Vec<String> = all.into_iter().rev().take(4).map(|i| i.1).collect();
            j.item = pick(&best, 6).unwrap_or_default();
        }
        j.text = self.fill(&w.note, &j, w);
        j.title = self.fill(&w.title, &j, w);
        Some(j)
    }

    /// Is there water to fish in, where one can stand beside it?
    fn waters(&self, town: &str) -> bool {
        let Some(m) = world::build(&self.db, town) else { return false };
        water_edge(&self.db, &m).is_some()
    }

    /// Put the names and numbers into the words of a note.
    fn fill(&self, text: &str, j: &Job, w: &Work) -> String {
        if !text.contains('{') {
            return text.to_string();
        }
        let db = &self.db;
        let name = |n: &str| db.npcs.get(n).map_or(String::new(), |n| n.name.clone());
        let what = db.monsters.get(&j.what).map(|m| m.name.clone()).or_else(|| db.items.get(&j.what).map(|i| i.name.clone())).unwrap_or_default();
        let low = what.to_lowercase();
        let town_of = |n: &str| db.maps.values().filter(|m| m.kind == "town").find(|m| rooms(db, &m.id).iter().any(|r| db.maps[r].ents.iter().any(|e| matches!(&e.kind, EntKind::Npc(x) if x == n)))).map_or(String::new(), |m| place_of(db, &m.id).map_or(m.name.clone(), |p| p.name.clone()));
        let mut out = String::new();
        let mut rest = text;
        while let Some((before, after)) = rest.split_once('{') {
            out.push_str(before);
            let (key, tail) = after.split_once('}').unwrap_or((after, ""));
            let v = match key {
                "n" => number(j.need),
                "whats" => if j.need == 1 { low.clone() } else { plural(&low) },
                "many" => plural(&low),
                "what" => low.clone(),
                "thing" => w.thing.clone(),
                "named" => w.named.clone(),
                "who" => name(&j.who),
                "to" => name(&j.what),
                "town" => town_of(&j.what),
                other => format!("{{{other}}}"),
            };
            // A sentence begins with it.
            let first = out.is_empty() || out.ends_with(". ") || out.ends_with("? ") || out.ends_with("! ") || out.ends_with(": ");
            let mut cs = v.chars();
            match cs.next().filter(|_| first) {
                Some(c) => out.extend(c.to_uppercase().chain(cs)),
                None => out.push_str(&v),
            }
            rest = tail;
        }
        out + rest
    }

    /// Those of a town who have a name of their own, and could write a note.
    pub(crate) fn writers(&self, town: &str) -> Vec<(String, String)> {
        self.residents(town).into_iter().filter(|(id, _)| self.db.npcs.get(id).is_some_and(|n| named(&n.name) && !n.face.is_empty() && !life::groups(&n.sprite).iter().any(|g| matches!(*g, "animal" | "child")) && !life::groups(&n.sprite).is_empty())).collect()
    }

    /// Who of these could have written it?
    pub(crate) fn authors(&self, w: &Work, live: &[(String, String)], named: &[(String, String)]) -> Vec<String> {
        let own: Vec<String> = live.iter().filter(|r| w.who.contains(&r.0)).map(|r| r.0.clone()).collect();
        if !own.is_empty() {
            return own;
        }
        named.iter().filter(|r| self.db.npcs.get(&r.0).is_some_and(|n| w.who.iter().any(|t| n.sprite.strip_prefix("char.") == Some(t) || life::groups(&n.sprite).contains(&t.as_str())))).map(|r| r.0.clone()).collect()
    }

    pub(crate) fn here_goes(&self, w: &Work, town: &str) -> bool {
        let region = town.split('_').next().unwrap_or(town);
        (w.at.is_empty() || w.at.iter().any(|a| a == town || a == region)) && w.cond.as_ref().is_none_or(|c| c.eval(&self.env()))
    }

    pub(crate) fn note_of(&self, w: &Work, who: &str, job: Job) -> Note {
        let n = self.db.npcs.get(who);
        let groups = n.map_or(&[][..], |n| life::groups(&n.sprite));
        let own = match () {
            _ if w.kind == "bounty" => "poster",
            _ if groups.contains(&"child") => "child",
            _ if groups.contains(&"noble") || groups.contains(&"guard") => "seal",
            _ if groups.contains(&"learned") => "ledger",
            _ => ["sheet", "torn", "card", "sheet", "ledger"][(hash(who) % 5) as usize],
        };
        let taken = self.save.jobs.iter().any(|j| j.work == w.id && j.map == job.map) || self.save.board.get(&format!("did.{}.{}", job.map, w.id)) == Some(&self.today());
        Note {
            work: w.id.clone(),
            who: who.into(),
            look: if w.look.is_empty() { own.into() } else { w.look.clone() },
            text: job.text.clone(),
            sign: if w.sign.is_empty() { n.map_or(String::new(), |n| n.name.clone()) } else { w.sign.clone() },
            taken: taken && w.is_job(),
            job: w.is_job().then_some(job),
        }
    }

    /// The part of a tale that hangs here today, if one goes on in this town.
    fn tale_now(&self, town: &str) -> Option<&Work> {
        let today = self.today();
        let live = self.residents(town);
        let mut tales: Vec<&str> = self.db.works.values().filter(|w| self.here_goes(w, town) && w.who.iter().any(|x| live.iter().any(|r| r.0 == *x))).filter_map(|w| w.tale.as_ref()).map(|t| t.0.as_str()).collect();
        tales.sort_by_key(|t| (hash(&format!("{town}{t}")), t.to_string()));
        tales.dedup();
        for t in tales {
            let (part, day) = (self.save.board.get(&format!("tale.{t}")).copied().unwrap_or(0) as i32, self.save.board.get(&format!("tale.{t}.day")).copied().unwrap_or(0));
            let last = self.db.works.values().filter_map(|w| w.tale.as_ref()).filter(|x| x.0 == t).map(|x| x.1).max().unwrap_or(0);
            // Told to its end: after a month it may begin again.
            if part >= last && day != today {
                if today - day < 2 {
                    return None;
                } else if today - day < 30 {
                    continue;
                }
            }
            let part = if day == today && part > 0 { part } else { part % last + 1 };
            let w = self.db.works.values().find(|w| w.tale == Some((t.to_string(), part)))?;
            // Whoever would have written it is not there: nobody goes on with it.
            return (live.iter().any(|r| w.who.contains(&r.0)) && self.here_goes(w, town)).then_some(w);
        }
        None
    }

    /// The notes of a town today.
    pub(crate) fn notes(&self, town: &str) -> Vec<Note> {
        if !self.town_open(town) {
            return Vec::new();
        }
        let (today, live, named) = (self.today(), self.residents(town), self.writers(town));
        let db = self.db.clone();
        let seed = |id: &str| hash(&format!("{town}.{id}.{today}"));
        let mut out: Vec<Note> = Vec::new();
        // Who died this week.
        for m in rooms(&db, town) {
            for e in db.maps.get(&m).map(|m| m.ents.as_slice()).unwrap_or_default() {
                let EntKind::Npc(id) = &e.kind else { continue };
                if out.is_empty() && self.dead(id) && self.save.dead.get(id).is_some_and(|d| (0..7).contains(&(today - d))) {
                    let name = db.npcs.get(id).map_or("", |n| n.name.as_str());
                    let text = match hash(id) % 3 {
                        0 => format!("{name} is dead. The burial is on the next dry morning. Whatever {name} asked for on this board is off."),
                        1 => format!("We have taken down what {name} had pinned here. If you owe the house something, leave it with a neighbour."),
                        _ => format!("In memory of {name}. Work that was promised to the dead need not be done."),
                    };
                    out.push(Note { who: id.clone(), look: "black".into(), text, ..Default::default() });
                }
            }
        }
        if let Some(w) = self.tale_now(town).filter(|_| out.is_empty()) {
            let who = w.who.iter().find(|x| live.iter().any(|r| r.0 == **x)).cloned().unwrap_or_default();
            if let Some(j) = self.job_from(w, &who, town, seed(&w.id)) {
                out.push(self.note_of(w, &who, j));
            }
        }
        let most = out.len() + 3 + (seed("many") % 2) as usize;
        let mut all: Vec<(u32, &Work, Vec<String>)> = db
            .works
            .values()
            .filter(|w| w.tale.is_none() && self.here_goes(w, town))
            .filter(|w| self.save.board.get(&format!("did.{town}.{}", w.id)).is_none_or(|d| *d == today || today - d >= REST))
            .filter(|w| !self.save.jobs.iter().any(|j| j.work == w.id && !(j.map == town && j.day == today)))
            .map(|w| (w, self.authors(w, &live, &named)))
            .filter(|(_, a)| !a.is_empty())
            .map(|(w, a)| {
                let own = w.who.iter().any(|x| live.iter().any(|r| r.0 == *x));
                // What only this one could want comes before what anybody might.
                (if !w.play.is_empty() || w.often > 0 && today % w.often as i64 == 0 { return (0, w, a) } else { seed(&w.id) % 1000 } + if (hash(&w.id) as i64 % 3 + today) % 3 == 0 { 0 } else { 1000 } + if own { 0 } else { 420 } + if w.kind == "bounty" && today % 2 == 0 { 0 } else if w.kind == "bounty" { 300 } else { 0 }, w, a)
            })
            .collect();
        all.sort_by_key(|a| (a.0, a.1.id.clone()));
        for (_, w, a) in all {
            if out.len() >= most.min(5) {
                break;
            }
            let same = out.iter().filter(|n| db.works.get(&n.work).is_some_and(|o| o.kind == w.kind)).count();
            if w.often == 0 && same >= if matches!(w.kind.as_str(), "bounty" | "word") { 1 } else { 2 } {
                continue;
            }
            let free: Vec<&String> = a.iter().filter(|x| !out.iter().any(|n| n.who == **x)).collect();
            let Some(who) = free.get(seed(&w.id) as usize % free.len().max(1)) else { continue };
            if let Some(j) = self.job_from(w, who, town, seed(&w.id)) {
                // Not twice the same thing.
                if !j.what.is_empty() && out.iter().filter_map(|n| n.job.as_ref()).any(|o| o.what == j.what) {
                    continue;
                }
                out.push(self.note_of(w, who, j));
            }
        }
        out
    }

    /// `board <what>` in a script: `read` (or nothing) opens the board of the town, `take
    /// <work>` takes on what was just asked, `cheered <work>` means that somebody was.
    pub(crate) fn board(&mut self, what: &str) {
        let (verb, arg) = what.split_once(' ').unwrap_or((what, ""));
        match verb {
            "take" => {
                let (work, who) = arg.split_once(' ').unwrap_or((arg, ""));
                let Some(town) = self.town_here() else { return };
                let seed = hash(&format!("{town}.{work}.{}", self.today()));
                if let Some(j) = self.db.clone().works.get(work).and_then(|w| self.job_from(w, who, &town, seed)) {
                    self.take_job(j);
                }
            }
            "cheered" => {
                if let Some(j) = self.save.jobs.iter_mut().find(|j| j.work == arg) {
                    j.done = j.need;
                }
            }
            _ => {
                let Some(town) = self.town_here() else { return };
                self.tidy_jobs();
                let tale = self.tale_now(&town).and_then(|w| w.tale.clone());
                let notes = self.notes(&town);
                // A tale goes on tomorrow, if it was read today.
                if let Some((t, part)) = tale.filter(|t| notes.iter().any(|n| self.db.works.get(&n.work).is_some_and(|w| w.tale.as_ref() == Some(t)))) {
                    self.save.board.insert(format!("tale.{t}"), part as i64);
                    self.save.board.insert(format!("tale.{t}.day"), self.today());
                }
                let name = self.db.maps.get(&town).map_or(String::new(), |m| m.name.clone());
                self.mode = Mode::Board(Box::new(Board { town, name, notes, open: None }));
                self.touch(Dirty::Screen);
            }
        }
    }

    /// For pictures and tests: read the board of this town; take on a `[work]`.
    pub fn debug_board(&mut self) {
        self.board("read");
    }
    pub fn debug_job(&mut self, work: &str) {
        let Some(town) = self.town_here() else { return };
        let db = self.db.clone();
        let (live, named) = (self.residents(&town), self.writers(&town));
        if let Some(w) = db.works.get(work) {
            if let Some(j) = self.authors(w, &live, &named).first().and_then(|who| self.job_from(w, who, &town, 7)) {
                self.take_job(j);
            }
        }
    }

    /// Something the game has put on the map is touched: the board, a lost thing, a lair.
    pub(crate) fn touch_thing(&mut self, what: &str, x: i32, y: i32) {
        if what == "board" {
            // The first one is met through somebody who is at it (data/script/intro2.ink).
            if self.save.var("taught_board") == 0 && self.save.var("q.mq01") < 100 {
                if let Some(s) = self.db.scripts.get(&format!("intro2_board_{}", self.map.id)).cloned() {
                    return self.run(s);
                }
            }
            self.save.set("taught_board", 1);
            return self.board("read");
        }
        let db = self.db.clone();
        // What a map has put there itself has a script of its own.
        if let Some(s) = db.scripts.get(&format!("thing_{what}")) {
            return self.run(s.clone());
        }
        let Some(i) = self.save.jobs.iter().position(|j| j.at == Some((x, y)) && j.done < j.need && (j.kind == "bounty") == (what == "lair")) else { return };
        let j = self.save.jobs[i].clone();
        let found = db.works.get(&j.work).map_or(String::new(), |w| self.fill(&w.found, &j, w));
        let say = |text: String| Stmt::Say { who: String::new(), text };
        if what == "lair" {
            let mut mons = vec![j.what.clone()];
            mons.extend(db.works.get(&j.work).map(|w| w.with.clone()).unwrap_or_default());
            self.run(Rc::new(vec![say(found), Stmt::Battle { mons, noflee: false, nolose: false, alone: None }]));
            return;
        }
        self.save.jobs[i].done = j.need;
        self.job_things();
        let thing = db.works.get(&j.work).map_or("it".into(), |w| w.thing.clone());
        self.say("", &if found.is_empty() { format!("You found {thing}.") } else { found });
    }

    /// Take it on. `false`: there is enough to do already.
    pub(crate) fn take_job(&mut self, j: Job) -> bool {
        if self.save.jobs.len() >= MOST || self.save.jobs.iter().any(|o| o.work == j.work) {
            return false;
        }
        self.save.jobs.push(j);
        self.job_things();
        self.lead = None;
        true
    }

    /// It is done, given up or no longer wanted.
    pub(crate) fn drop_job(&mut self, i: usize) {
        if i >= self.save.jobs.len() {
            return;
        }
        self.save.jobs.remove(i);
        if let Some(k) = self.save.follow.strip_prefix("job:").and_then(|n| n.parse::<usize>().ok()) {
            if k == i {
                self.save.follow.clear();
            } else if k > i {
                self.save.follow = format!("job:{}", k - 1);
            }
        }
        self.lead = None;
        self.job_things();
    }

    /// The work of the dead, and of towns one cannot go to any more, is over.
    pub(crate) fn tidy_jobs(&mut self) {
        for i in (0..self.save.jobs.len()).rev() {
            let j = self.save.jobs[i].clone();
            let to = matches!(j.kind.as_str(), "letter" | "cheer") && j.done < j.need && self.dead(&j.what);
            if self.dead(&j.who) || to || !self.town_open(&j.map) {
                let name = |id: &str| self.db.npcs.get(id).map_or(String::new(), |n| n.name.clone());
                let text = if self.dead(&j.who) {
                    format!("The note {} had pinned up was taken down.", name(&j.who))
                } else if to {
                    format!("{} is dead. You burned the note about it.", name(&j.what))
                } else {
                    format!("Nobody waits for what {} had asked for.", name(&j.who))
                };
                self.save.tell(text);
                self.drop_job(i);
            }
        }
    }

    /// So much of it is done.
    pub(crate) fn job_done(&self, j: &Job) -> i32 {
        match j.kind.as_str() {
            "bring" | "fish" | "cook" | "smith" => self.fitting(j).iter().map(|i| i.1).sum::<i32>().min(j.need),
            _ => j.done.min(j.need),
        }
    }

    /// What the party carries that would do, the plainest first. Nobody hands over a blade
    /// with a spell on it for a plain one.
    fn fitting(&self, j: &Job) -> Vec<(String, i32)> {
        let mut v: Vec<(String, i32)> = self.save.items.iter().filter(|(id, _)| matches!(crate::db::item_parts(id), (base, q, None) if base == j.what && (q >= j.quality || !super::craft::graded(&self.db, base)))).map(|(a, b)| (a.clone(), *b)).collect();
        v.sort_by_key(|(id, _)| (crate::db::item_parts(id).1, id.len()));
        v
    }

    /// These were beaten.
    pub(crate) fn jobs_beaten(&mut self, mons: &[String]) {
        let db = self.db.clone();
        let mut news: Option<String> = None;
        for i in 0..self.save.jobs.len() {
            let j = self.save.jobs[i].clone();
            if j.done >= j.need && j.kind != "bring" {
                continue;
            }
            match j.kind.as_str() {
                "hunt" => {
                    let n = mons.iter().filter(|m| **m == j.what).count() as i32;
                    if n > 0 {
                        let done = (j.done + n).min(j.need);
                        self.save.jobs[i].done = done;
                        news = Some(if done >= j.need { format!("{}: that was the last.", j.title) } else { format!("{}: {done} of {}", j.title, j.need) });
                    }
                }
                "bounty" if mons.contains(&j.what) => {
                    self.save.jobs[i].done = j.need;
                    let name = j.what.rsplit(':').next().unwrap_or("").to_string();
                    self.save.tell(format!("You beat {name}."));
                    if let Some(base) = j.what.split(':').nth(1) {
                        *self.save.beaten.entry(base.to_string()).or_insert(0) += 1;
                    }
                    self.job_things();
                }
                // One who looks for it finds it a little more often.
                "bring" if self.job_done(&j) < j.need => {
                    let from = mons.iter().filter(|m| db.monsters.get(m).is_some_and(|m| m.drops.iter().any(|d| d.0 == j.what))).count() as i32;
                    if from > 0 && self.save.rand(100) < 30 + 12 * from {
                        self.save.give(&j.what, 1);
                        let name = db.items.get(&j.what).map_or(String::new(), |i| i.name.clone());
                        news = Some(format!("{name}: {} of {}", self.job_done(&j), j.need));
                    }
                }
                _ => {}
            }
        }
        if let Some(n) = news {
            self.notice(&n);
        }
        self.lead = None;
    }

    /// Those who are looked for are met more often: another group of this table, now and then.
    pub(crate) fn job_prey(&mut self, table: &str) -> Option<Vec<String>> {
        let db = self.db.clone();
        let e = db.encounters.get(table)?;
        let mut want: Vec<String> = Vec::new();
        for j in &self.save.jobs {
            match j.kind.as_str() {
                "hunt" if j.done < j.need => want.push(j.what.clone()),
                "bring" if self.job_done(j) < j.need => want.extend(e.groups.iter().flat_map(|g| &g.1).filter(|m| db.monsters.get(m).is_some_and(|m| m.drops.iter().any(|d| d.0 == j.what))).cloned()),
                _ => {}
            }
        }
        let groups: Vec<&(i32, Vec<String>)> = e.groups.iter().filter(|g| g.1.iter().any(|m| want.contains(m))).collect();
        if groups.is_empty() || self.save.rand(100) >= 45 {
            return None;
        }
        let k = self.save.rand(groups.len() as i32) as usize;
        Some(groups[k].1.clone())
    }

    /// The thanks for job `i`: the words, and what was promised. It is over then.
    fn pay(&mut self, i: usize, words: Stmt) -> Vec<Stmt> {
        let j = self.save.jobs[i].clone();
        let mut out = Vec::new();
        if matches!(j.kind.as_str(), "bring" | "fish" | "cook" | "smith") {
            let mut left = j.need;
            for (id, n) in self.fitting(&j) {
                let k = n.min(left);
                self.save.give(&id, -k);
                left -= k;
            }
        }
        out.push(words);
        out.push(Stmt::Gold(j.gold));
        if !j.item.is_empty() {
            out.push(Stmt::Give(j.item.clone(), 1));
        }
        out.push(Stmt::Xp(j.xp));
        if let Some((f, n)) = self.db.works.get(&j.work).and_then(|w| w.rep.clone()) {
            out.push(Stmt::Rep(f, n));
        }
        self.save.board.insert(format!("did.{}.{}", j.map, j.work), self.today());
        let done = self.save.var("jobs_done") + 1;
        self.save.set("jobs_done", done);
        self.heart_deed(&j.who);
        self.drop_job(i);
        out
    }

    /// Someone is spoken to: is a job for them done, or have they one? Statements to say first.
    pub(crate) fn jobs_talk(&mut self, npc: &str) -> Vec<Stmt> {
        self.tidy_jobs();
        let db = self.db.clone();
        let words = |g: &Game, j: &Job, pick: &dyn Fn(&Work) -> String| {
            let text = db.works.get(&j.work).map(|w| g.fill(&pick(w), j, w)).filter(|t| !t.is_empty()).unwrap_or_else(|| "* You are paid what was promised.".into());
            match text.strip_prefix("* ") {
                Some(t) => Stmt::Say { who: String::new(), text: t.to_string() },
                None => Stmt::Say { who: npc.to_string(), text },
            }
        };
        let mut out = Vec::new();
        for i in (0..self.save.jobs.len()).rev() {
            let j = self.save.jobs[i].clone();
            if j.letter() && j.what == npc {
                let w = words(self, &j, &|w| w.read.clone());
                out.extend(self.pay(i, w));
            } else if !j.letter() && j.who == npc && self.job_done(&j) >= j.need {
                let play = db.works.get(&j.work).map(|w| w.play.clone()).filter(|p| !p.is_empty());
                let w = play.map_or_else(|| words(self, &j, &|w| w.done.clone()), Stmt::Run);
                out.extend(self.pay(i, w));
            }
        }
        if let Some((j, w)) = self.save.jobs.iter().find(|j| j.kind == "cheer" && j.what == npc && j.done < j.need).and_then(|j| Some((j.clone(), db.works.get(&j.work)?))) {
            out.push(words(self, &j, &|w| w.hello.clone()));
            let turn = hash(&format!("{}{}", j.work, j.day)) as usize;
            let mut opts: Vec<Opt> = Vec::new();
            for (k, (label, reply)) in w.say.iter().enumerate() {
                let mut body = vec![Stmt::Say { who: npc.to_string(), text: reply.clone() }];
                if k == 0 {
                    body.push(Stmt::Board(format!("cheered {}", w.id)));
                }
                opts.push(Opt { label: label.clone(), cond: None, body: Rc::new(body) });
            }
            let n = opts.len().max(1);
            opts.rotate_left(turn % n);
            out.push(Stmt::Choice(opts));
        } else if out.is_empty() {
            out = self.asks(npc).unwrap_or_default();
        }
        out
    }

    /// Now and then somebody has something to ask, face to face.
    fn asks(&mut self, npc: &str) -> Option<Vec<Stmt>> {
        if self.auto_win || self.blind || self.save.jobs.len() >= MOST || self.save.var("q.mq00") < 100 {
            return None;
        }
        let today = self.today();
        if hash(&format!("{npc}{today}")) % 4 != 0 || self.save.board.get("asked") == Some(&today) || self.wary(npc) || !self.calm(npc) {
            return None;
        }
        let town = self.town_here()?;
        let db = self.db.clone();
        let me: Vec<(String, String)> = vec![(npc.to_string(), self.map.id.clone())];
        let named: Vec<(String, String)> = self.writers(&town).into_iter().filter(|r| r.0 == npc).collect();
        let hangs = self.notes(&town);
        let mut all: Vec<&Work> = db.works.values().filter(|w| !w.ask.is_empty() && w.tale.is_none() && self.here_goes(w, &town) && !self.authors(w, &me, &named).is_empty()).filter(|w| !hangs.iter().any(|n| n.work == w.id) && !self.save.jobs.iter().any(|j| j.work == w.id) && self.save.board.get(&format!("did.{town}.{}", w.id)).is_none_or(|d| today - d >= REST)).collect();
        all.sort_by_key(|w| (!w.who.contains(&npc.to_string()), hash(&format!("{}{today}", w.id))));
        let (w, j) = all.into_iter().find_map(|w| Some((w, self.job_from(w, npc, &town, hash(&format!("{town}.{}.{today}", w.id)))?)))?;
        self.save.board.insert("asked".into(), today);
        let k = hash(&format!("{}{npc}", w.id)) as usize;
        let (yes, no) = ([("All right.", "Not now."), ("I'll do it.", "Ask someone else."), ("Leave it to me.", "I can't, sorry.")])[k % 3];
        let body = vec![Stmt::Board(format!("take {} {npc}", w.id)), Stmt::Say { who: String::new(), text: format!("You write it in your book: {}. {} gold.", j.title, j.gold) }];
        let opt = |label: &str, body: Vec<Stmt>| Opt { label: label.into(), cond: None, body: Rc::new(body) };
        Some(vec![Stmt::Say { who: npc.to_string(), text: self.fill(&w.ask, &j, w) }, Stmt::Choice(vec![opt(yes, body), opt(no, Vec::new())])])
    }

    /// Someone the tale does not wait for: what they have to say moves nothing.
    fn calm(&self, npc: &str) -> bool {
        let Some(s) = self.db.npcs.get(npc).and_then(|n| n.script.as_ref()) else { return false };
        let mut calm = true;
        crate::script::visit(s, &mut |s| calm &= !matches!(s, Stmt::Quest(..) | Stmt::Join(_) | Stmt::Leave(_) | Stmt::Warp { .. } | Stmt::Flip { .. } | Stmt::Battle { .. } | Stmt::Ending(_) | Stmt::Run(_) | Stmt::Learn(..) | Stmt::Give(..) | Stmt::Take(..) | Stmt::Tile { .. } | Stmt::Name(_)));
        calm
    }

    // ------------------------------------------------------------ the way there

    /// `job:2`: how far it is, as the stage of a quest is told (`None`: there is no such job).
    pub(crate) fn job_stage(&self, q: &str) -> Option<i32> {
        let j = self.save.jobs.get(q.strip_prefix("job:")?.parse::<usize>().ok()?)?;
        let n = self.job_done(j);
        Some(if n >= j.need { 99 } else { 1 + n })
    }

    /// The name of the job the arrow follows, and what there is to do.
    pub(crate) fn job_followed(&self) -> Option<(String, String)> {
        let j = self.save.jobs.get(self.save.follow.strip_prefix("job:")?.parse::<usize>().ok()?)?;
        let n = self.job_done(j);
        let line = self.job_line(j);
        Some((j.title.clone(), if j.need > 1 && n < j.need { format!("{line} {n} of {}.", j.need) } else { line }))
    }

    /// Everywhere this person stands.
    fn marks_of(&self, npc: &str) -> Vec<Mark> {
        let env = self.env();
        self.db.maps.values().flat_map(|m| m.ents.iter().filter(|e| matches!(&e.kind, EntKind::Npc(id) if id == npc) && e.cond.as_ref().is_none_or(|c| c.eval(&env))).map(|e| Mark { stage: 0, map: m.id.clone(), sym: Some(e.sym) })).collect()
    }

    /// Where a job goes on: a place on this map, or marks to look for on others.
    pub(crate) fn job_lead(&self, q: &str) -> Option<Result<Lead, Vec<Mark>>> {
        let i = q.strip_prefix("job:")?.parse::<usize>().ok()?;
        let Some(j) = self.save.jobs.get(i) else { return Some(Err(Vec::new())) };
        let db = &self.db;
        let mark = |map: &str, sym: Option<char>| vec![Mark { stage: 0, map: map.to_string(), sym }];
        let world = place_of(db, &j.map).map_or("recto".to_string(), |p| p.world.clone());
        let here = |at: Option<(i32, i32)>| Ok(Lead { at, here: true, name: self.map.name.clone(), ..Default::default() });
        Some(match j.kind.as_str() {
            "letter" => Err(self.marks_of(&j.what)),
            _ if self.job_done(j) >= j.need => Err(self.marks_of(&j.who)),
            "cheer" => Err(self.marks_of(&j.what)),
            "lost" | "bounty" => {
                let map = if j.kind == "lost" { &j.map } else { &world };
                if self.map.id == *map {
                    here(j.at)
                } else {
                    Err(mark(map, None))
                }
            }
            "hunt" | "bring" if self.map.id == world => here(self.wild_spot(&j.map, hash(&j.work), 3, 12)),
            "hunt" | "bring" => Err(mark(&world, None)),
            "fish" if self.map.id == j.map => here(water_edge(db, &self.map)),
            "fish" => Err(mark(&j.map, None)),
            // It has to be made: by a fire, or an anvil, wherever one is.
            _ => Err(self.marks_of(&j.who)),
        })
    }

    /// What there is to do about a job now, in a line for the book.
    pub(crate) fn job_line(&self, j: &Job) -> String {
        let name = |id: &str| self.db.npcs.get(id).map_or(String::new(), |n| n.name.clone());
        let town = place_of(&self.db, &j.map).map_or(String::new(), |p| p.name.clone());
        let what = || self.db.monsters.get(&j.what).map(|m| m.name.clone()).or_else(|| self.db.items.get(&crate::db::item_id(&j.what, j.quality, None)).map(|i| i.name.clone())).unwrap_or_default();
        if j.letter() {
            let far: Vec<String> = self.marks_of(&j.what).into_iter().map(|m| m.map).collect();
            let place = self.db.places.values().find(|p| rooms(&self.db, &p.map).iter().any(|r| far.contains(r))).map_or(town, |p| p.name.clone());
            return format!("A letter for {}, {place}.", name(&j.what));
        }
        if self.job_done(j) >= j.need {
            return format!("Done. Go back to {}, {town}.", name(&j.who));
        }
        match j.kind.as_str() {
            "hunt" => format!("{}, in the wild around {town}.", what()),
            "bounty" => format!("{}, somewhere outside {town}.", what()),
            "bring" => format!("{}, for {}, {town}.", what(), name(&j.who)),
            "fish" => format!("{}, from the water at {town}.", what()),
            "cheer" => format!("Speak to {}, {town}.", name(&j.what)),
            "lost" => format!("Lost somewhere in {town}."),
            _ => format!("{}, made by hand, for {}, {town}.", what(), name(&j.who)),
        }
    }
}

/// The note a job was taken from, to look at it again.
pub(crate) fn note_of_job(g: &Game, j: &Job) -> Note {
    let mut n = g.db.works.get(&j.work).map_or_else(|| Note { who: j.who.clone(), text: j.text.clone(), look: "sheet".into(), ..Default::default() }, |w| g.note_of(w, &j.who, j.clone()));
    n.taken = false;
    n
}

/// A place to stand beside the water of a town, that can be walked to.
fn water_edge(db: &Db, m: &Map) -> Option<(i32, i32)> {
    let from = way_in(db, m)?;
    let seen = world::reach(m, from, false);
    (0..m.w * m.h).map(|i| (i % m.w, i / m.w)).filter(|(x, y)| seen[(y * m.w + x) as usize] && !m.ents.iter().any(|e| (e.x, e.y) == (*x, *y))).filter(|(x, y)| [(0, -1), (1, 0), (-1, 0), (0, 1)].iter().any(|(a, b)| m.tile(x + a, y + b) == '~')).min_by_key(|(x, y)| ((x - from.0).abs() + (y - from.1).abs(), *x, *y))
}

/// The country whose law holds in a town, for the head of a poster.
pub(crate) fn crier(town: &str) -> String {
    hold_of(town).map_or("Wanted".into(), |h| format!("Wanted in {}", h.1))
}


pub(crate) fn input(g: &mut Game, input: Input, hit: Option<u32>) {
    let Mode::Board(mut m) = std::mem::replace(&mut g.mode, Mode::Field) else { return };
    if input == Input::Tick {
        g.mode = Mode::Board(m);
        return;
    }
    g.touch(Dirty::Some);
    match (&input, hit, m.open) {
        (_, Some(id), None) if (100..110).contains(&id) => {
            let k = (id - 100) as usize;
            if m.notes.get(k).is_some_and(|n| !n.taken) {
                m.open = Some(k);
            }
        }
        (_, Some(120), Some(k)) => {
            if let Some(j) = m.notes[k].job.clone() {
                if g.take_job(j) {
                    m.notes[k].taken = true;
                    m.open = None;
                } else {
                    g.notice("You have five jobs already.");
                }
            }
        }
        (Input::Back, _, Some(_)) | (_, Some(121), Some(_)) => m.open = None,
        (Input::Back, _, None) | (_, Some(122), None) => {
            g.touch(Dirty::Screen);
            g.step_script_if_running();
            return;
        }
        _ => {}
    }
    g.mode = Mode::Board(m);
}

pub(crate) fn paint(g: &mut Game, m: &Board) {
    paper::paint_board(g, m);
}

/// What the world shows of it: `Mark`s need no more than the ways between the maps.
pub(crate) fn sprite_of(what: &str) -> &str {
    if what == "lost" {
        "secret"
    } else {
        what
    }
}
