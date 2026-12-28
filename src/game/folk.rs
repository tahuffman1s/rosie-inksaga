//! Who people are besides what they say: how strong, what they carry, whether the tale can do
//! without them. It follows from who and where they are, and never changes; nothing of it is
//! shown or saved. And whose law holds where.

use super::Game;
use crate::db::{Db, EntKind};
use crate::script::{self, Cond, Stmt};
use std::collections::{BTreeMap, BTreeSet};

/// The countries that have a law of their own: id, name, and the regions (the start of a
/// map's id) in them.
pub const HOLDS: [(&str, &str, &[&str]); 9] = [
    ("caldermark", "Caldermark", &["hlm", "brf", "hcl", "cal", "gry", "fal"]),
    ("thornwald", "the Thornwald", &["ilv", "msw", "thw"]),
    ("deepholds", "the Deepholds", &["cdf", "grv", "dph"]),
    ("qasreth", "Qasreth", &["zah", "tmr", "slt", "qas"]),
    ("coast", "the Coast", &["psb", "gul"]),
    ("isles", "the Isles", &["isl"]),
    ("gloamfen", "Gloamfen", &["pdw", "mab", "fen"]),
    ("pale", "Lastlight", &["lst", "asm", "pal", "col"]),
    ("verso", "the Verso", &["vrs", "ast"]),
];

pub fn hold_of(map: &str) -> Option<(&'static str, &'static str)> {
    // (`gld_lodge_brf` is in Brindleford, whoever owns the house.)
    let region = |w: &str| HOLDS.iter().find(|h| h.2.contains(&w)).map(|h| (h.0, h.1));
    map.split('_').find_map(region).or_else(|| (map == "gld_lamplit").then(|| (HOLDS[0].0, HOLDS[0].1)))
}

#[derive(Clone, Debug, PartialEq)]
pub struct Sheet {
    pub level: i32,
    /// brute tank swift caster normal minion (`db::monster_stats`)
    pub role: &'static str,
    /// The tale needs them: they can be hurt, but not killed.
    pub essential: bool,
    /// Nobody lifts a hand against a child, and animals are left alone.
    pub spared: bool,
    pub gold: i32,
    pub items: Vec<(String, i32)>,
}

fn seed_of(id: &str) -> u32 {
    id.bytes().fold(2_166_136_261u32, |a, b| (a ^ b as u32).wrapping_mul(16_777_619))
}

/// Does what they say do anything for the tale, or for trade?
fn matters(db: &Db, id: &str) -> bool {
    let Some(s) = db.npcs.get(id).and_then(|n| n.script.as_ref()) else { return false };
    let mut out = false;
    script::visit(s, &mut |s| {
        out |= matches!(
            s,
            Stmt::Quest(..) | Stmt::Join(_) | Stmt::Leave(_) | Stmt::Shop(_) | Stmt::Inn(_) | Stmt::Cards(_) | Stmt::Warp { .. } | Stmt::Flip { .. } | Stmt::Battle { .. } | Stmt::Ending(_) | Stmt::Run(_) | Stmt::Learn(..) | Stmt::Give(..) | Stmt::Take(..) | Stmt::Tile { .. } | Stmt::Rep(..) | Stmt::Name(_)
        )
    });
    out
}

/// People the tale needs though their own words do not show it (`Db::needed`): they speak in
/// somebody else's scene, or remember something that is asked for elsewhere.
pub fn needed(db: &Db) -> BTreeSet<String> {
    let mut out: BTreeSet<String> = ["law_warder", "law_cellmate"].map(String::from).into();
    // Who reads a variable, and who lets whom speak. (The talk of the street decides nothing.)
    let mut readers: BTreeMap<String, BTreeSet<String>> = BTreeMap::new();
    let mut read = |c: &Cond, by: &str| {
        let mut names = Vec::new();
        c.names(&mut names);
        names.into_iter().for_each(|n| {
            readers.entry(n).or_default().insert(by.to_string());
        });
    };
    let blocks: Vec<(String, &script::Block)> = db.npcs.values().filter_map(|n| Some((n.id.clone(), n.script.as_ref()?))).chain(db.scripts.iter().map(|(k, b)| (format!("script {k}"), b))).collect();
    for (by, b) in &blocks {
        script::visit_conds(b, &mut |c| read(c, by));
        script::visit(b, &mut |s| {
            if let Stmt::Say { who, .. } = s {
                if who != by && db.npcs.contains_key(who) {
                    out.insert(who.clone());
                }
            }
        });
    }
    let on_maps = db.maps.values().flat_map(|m| m.ents.iter()).chain(db.dungeons.values().flat_map(|d| d.ents.iter().map(|e| &e.1)));
    on_maps.filter_map(|e| e.cond.as_ref()).chain(db.places.values().filter_map(|p| p.cond.as_ref())).for_each(|c| read(c, "map"));
    for n in db.npcs.values() {
        let Some(b) = &n.script else { continue };
        script::visit(b, &mut |s| {
            if let Stmt::Set(v, _) | Stmt::Add(v, _) = s {
                if readers.get(v).is_some_and(|r| r.iter().any(|w| *w != n.id)) {
                    out.insert(n.id.clone());
                }
            }
        });
    }
    out
}

/// The sheet of a person who lives on a map of this level.
pub fn sheet(db: &Db, id: &str, level: i32) -> Sheet {
    let sprite = db.npcs.get(id).map_or("", |n| n.sprite.strip_prefix("char.").unwrap_or(&n.sprite));
    let groups = super::life::groups(sprite);
    let is = |g: &str| groups.contains(&g) || sprite == g;
    let seed = seed_of(id);
    let roll = |k: u32, n: u32| (seed.rotate_left(k * 5 + 3) ^ (seed >> (k % 13))) % n.max(1);
    // (Nor against the party's own, who stand about in the Lodge.)
    let friend = db.heroes.values().any(|h| h.sprite.strip_prefix("char.") == Some(sprite));
    let spared = is("child") || is("animal") || friend;
    let (role, up) = match () {
        _ if spared && !friend => ("minion", -3),
        _ if is("guard") => ("tank", 7),
        _ if is("learned") => ("caster", 2),
        _ if is("holy") => ("caster", 0),
        _ if is("rogue") => ("swift", 3),
        _ if is("smith") || is("dvarrin") => ("brute", 3),
        _ if is("elder") => ("minion", -2),
        _ => ("normal", 0),
    };
    let level = (level + up + roll(1, 3) as i32).clamp(1, 60);
    let pool: &[&str] = match () {
        _ if is("animal") => &[],
        _ if is("child") => &["straw_button", "crow_feather", "sea_glass", "hollow_acorn"],
        _ if is("guard") => &["tincture", "travel_bread", "old_coin", "wax_seal"],
        _ if is("learned") => &["ink_vial", "vellum_scrap", "ink_vial", "wax_seal"],
        _ if is("holy") => &["ashen_bead", "wisp_wick", "travel_bread"],
        _ if is("rogue") => &["stolen_purse", "old_coin", "smoke_bomb", "lockpick"],
        _ if is("smith") || is("dvarrin") => &["slag_chunk", "silver_ingot", "ember_coal", "rune_chip"],
        _ if is("merchant") || is("innkeeper") => &["old_coin", "wax_seal", "gemstone", "tincture"],
        _ if is("noble") => &["gemstone", "old_coin", "wax_seal", "gold_ingot"],
        _ => &["travel_bread", "old_coin", "straw_button", "tincture"],
    };
    let mut items: Vec<(String, i32)> = Vec::new();
    for k in 0..1 + roll(2, 3) {
        let Some(id) = pool.get(roll(k + 4, pool.len() as u32) as usize) else { break };
        if db.items.contains_key(id) && !items.iter().any(|i| i.0 == *id) {
            items.push((id.to_string(), 1));
        }
    }
    let rich = if is("noble") { 6 } else if is("merchant") || is("innkeeper") { 4 } else if is("child") { 0 } else { 2 };
    let gold = if is("animal") { 0 } else { 1 + rich * (3 + level) * (60 + roll(9, 80) as i32) / 100 };
    Sheet { level, role, essential: matters(db, id) || db.needed.contains(id), spared, gold, items }
}

impl Game {
    /// The day it is in the game (inns and prisons move it on).
    pub fn today(&self) -> i64 {
        (self.now_unix + self.utc_offset as i64 + self.save.clock_shift as i64 * 60).div_euclid(86_400)
    }

    /// Whose law holds here: id and name.
    pub(crate) fn hold(&self) -> Option<(&'static str, &'static str)> {
        hold_of(&self.map.id)
    }

    /// The sheet of a thing of this map, with its id, if it is a person.
    pub(crate) fn sheet_of(&self, ent: usize) -> Option<(String, Sheet)> {
        let EntKind::Npc(id) = &self.map.ents.get(ent)?.kind else { return None };
        let mut s = sheet(&self.db, id, super::lock::level_of(&self.map.id, self.map.level));
        if self.heart_safe(id) {
            (s.essential, s.spared) = (true, true);
        }
        Some((id.clone(), s))
    }

    /// Someone in the uniform of the place?
    pub(crate) fn is_guard(&self, ent: usize) -> bool {
        // (Not everyone in the uniform of the place wears one that the sprites know.)
        self.is_any(ent, &["guard".to_string()]) || matches!(&self.map.ents[ent].kind, EntKind::Npc(id) if id.starts_with("law_watch"))
    }

    /// Can one see the other (no wall between)?
    pub(crate) fn sees(&self, a: (i32, i32), b: (i32, i32)) -> bool {
        let n = (a.0 - b.0).abs().max((a.1 - b.1).abs());
        (1..n).all(|k| {
            let (x, y) = (a.0 + ((b.0 - a.0) * k + (b.0 - a.0).signum() * n / 2) / n, a.1 + ((b.1 - a.1) * k + (b.1 - a.1).signum() * n / 2) / n);
            !matches!(self.map.tile(x, y), '#' | 'v' | 'r' | '^' | '+' | 't' | ' ')
        })
    }
}
