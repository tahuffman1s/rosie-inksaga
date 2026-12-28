//! What a game in progress is: the company, what they carry, where they stand and every
//! variable the story has set. This is the save file.

use crate::db::{Db, HeroDef};
use serde::{Deserialize, Serialize};
use std::collections::{BTreeMap, BTreeSet};

#[derive(Clone, Debug, Default, Serialize, Deserialize)]
pub struct Hero {
    pub id: String,
    pub name: String,
    pub level: i32,
    pub xp: i32,
    pub hp: i32,
    pub mp: i32,
    #[serde(default)]
    pub weapon: Option<String>,
    #[serde(default)]
    pub armor: Option<String>,
    #[serde(default)]
    pub charms: [String; 2],
    #[serde(default)]
    pub spells: Vec<String>,
    /// What seeds have added, for each of [`crate::db::STATS`].
    #[serde(default)]
    pub bonus: [i32; 8],
}

#[derive(Clone, Debug, Serialize, Deserialize)]
pub struct Settings {
    /// How fast the company walks: 1 to 3.
    pub stride: i32,
    /// On the Verso the picture is upside down and the reader is held so.
    pub turn_reader: bool,
    /// The front light follows the game (dark in caves).
    pub living_lamp: bool,
    /// Battles play their messages by themselves.
    pub auto_text: bool,
    /// People, water, grass and faces move by themselves.
    #[serde(default = "yes")]
    pub motion: bool,
    /// Times are told as 18:41 and not as 6:41 PM.
    #[serde(default)]
    pub clock24: bool,
    /// How hard foes are: 0 easy, 1 normal, 2 hard.
    #[serde(default = "normal")]
    pub foes: i32,
    /// An arrow shows where the main quest goes on.
    #[serde(default = "yes")]
    pub guide: bool,
}

fn normal() -> i32 {
    1
}

fn yes() -> bool {
    true
}

impl Default for Settings {
    fn default() -> Self {
        Settings { stride: 2, turn_reader: true, living_lamp: true, auto_text: true, motion: true, clock24: false, foes: 1, guide: true }
    }
}

/// The kind of save file written now. 2: the walking speeds are slow, normal, fast (before,
/// 1 was the usual one).
pub const SAVE_KIND: u32 = 2;

#[derive(Clone, Debug, Default, Serialize, Deserialize)]
pub struct Save {
    #[serde(default)]
    pub kind: u32,
    pub vars: BTreeMap<String, i32>,
    /// Everyone who has joined, in the order they did.
    pub heroes: Vec<Hero>,
    /// Who walks and fights (ids), at most four.
    pub party: Vec<String>,
    pub items: BTreeMap<String, i32>,
    pub gold: i32,
    pub map: String,
    pub x: i32,
    pub y: i32,
    pub dir: u8,
    pub steps: u32,
    pub play_s: u64,
    /// Tiles the story changed for good: map, x, y, tile.
    #[serde(default)]
    pub tiles: Vec<(String, i32, i32, char)>,
    /// Minutes that rests have moved the game's clock from the real one.
    #[serde(default)]
    pub clock_shift: i32,
    #[serde(default)]
    pub seen: BTreeSet<String>,
    /// Pages of the worlds that have been walked: "world:px:py".
    #[serde(default)]
    pub pages: BTreeSet<String>,
    /// Places entered at least once.
    #[serde(default)]
    pub found: BTreeSet<String>,
    #[serde(default)]
    pub rng: u64,
    #[serde(default)]
    pub settings: Settings,
    #[serde(default)]
    pub ended: i32,
}

/// Experience needed to go from `level` to the next.
pub fn xp_need(level: i32) -> i32 {
    20 + 12 * level + 4 * level * level
}

pub const MAX_LEVEL: i32 = 60;

impl Hero {
    pub fn new(db: &Db, def: &HeroDef, level: i32) -> Hero {
        let mut h = Hero { id: def.id.clone(), name: def.name.clone(), level: level.max(def.level).max(1), ..Default::default() };
        for i in &def.start {
            match db.items.get(i).map(|it| it.kind.as_str()) {
                Some("weapon") => h.weapon = Some(i.clone()),
                Some("armor") => h.armor = Some(i.clone()),
                _ => {}
            }
        }
        h.learn(def);
        let s = h.stats(db);
        h.hp = s[0];
        h.mp = s[1];
        h
    }

    /// Learn what the level gives. Returns the new spells.
    pub fn learn(&mut self, def: &HeroDef) -> Vec<String> {
        let mut new = Vec::new();
        for (lv, sp) in &def.learn {
            if *lv <= self.level && !self.spells.contains(sp) {
                self.spells.push(sp.clone());
                new.push(sp.clone());
            }
        }
        new
    }

    /// hp mp atk def mag res spd lck, with what is worn.
    pub fn stats(&self, db: &Db) -> [i32; 8] {
        let mut s = [0; 8];
        if let Some(def) = db.heroes.get(&self.id) {
            for i in 0..8 {
                s[i] = def.base[i] + def.grow[i] * (self.level - 1) / 10 + self.bonus[i];
            }
        }
        for it in self.worn() {
            if let Some(item) = db.items.get(it) {
                for i in 0..8 {
                    s[i] += item.stats[i];
                }
            }
        }
        s.map(|v| v.max(1))
    }

    /// The ids of what is worn and held.
    pub fn worn(&self) -> Vec<&String> {
        self.weapon.iter().chain(self.armor.iter()).chain(self.charms.iter().filter(|c| !c.is_empty())).collect()
    }

    pub fn alive(&self) -> bool {
        self.hp > 0
    }

    /// Add experience; returns the levels gained.
    pub fn gain(&mut self, db: &Db, xp: i32) -> Vec<(i32, Vec<String>)> {
        let mut ups = Vec::new();
        self.xp += xp;
        while self.level < MAX_LEVEL && self.xp >= xp_need(self.level) {
            self.xp -= xp_need(self.level);
            let before = self.stats(db);
            self.level += 1;
            let after = self.stats(db);
            // A new level brings what it adds, so a hurt hero is not healed by it.
            self.hp = (self.hp + after[0] - before[0]).min(after[0]);
            self.mp = (self.mp + after[1] - before[1]).min(after[1]);
            let new = db.heroes.get(&self.id).map(|d| self.learn(d)).unwrap_or_default();
            ups.push((self.level, new));
        }
        ups
    }

    pub fn resists(&self, db: &Db, what: &str) -> bool {
        self.worn().into_iter().any(|i| db.items.get(i).is_some_and(|it| it.resist.iter().any(|r| r == what)))
    }
}

impl Save {
    pub fn var(&self, name: &str) -> i32 {
        self.vars.get(name).copied().unwrap_or(0)
    }
    pub fn set(&mut self, name: &str, v: i32) {
        if v == 0 {
            self.vars.remove(name);
        } else {
            self.vars.insert(name.to_string(), v);
        }
    }
    pub fn count(&self, item: &str) -> i32 {
        self.items.get(item).copied().unwrap_or(0)
    }
    pub fn give(&mut self, item: &str, n: i32) {
        let c = (self.count(item) + n).clamp(0, 99);
        if c == 0 {
            self.items.remove(item);
        } else {
            self.items.insert(item.to_string(), c);
        }
    }
    pub fn hero(&self, id: &str) -> Option<&Hero> {
        self.heroes.iter().find(|h| h.id == id)
    }
    pub fn hero_mut(&mut self, id: &str) -> Option<&mut Hero> {
        self.heroes.iter_mut().find(|h| h.id == id)
    }
    /// The heroes who walk, in order.
    pub fn active(&self) -> Vec<&Hero> {
        self.party.iter().filter_map(|id| self.hero(id)).collect()
    }
    pub fn lead_level(&self) -> i32 {
        self.heroes.first().map_or(1, |h| h.level)
    }
    pub fn avg_level(&self) -> i32 {
        let a = self.active();
        if a.is_empty() {
            1
        } else {
            a.iter().map(|h| h.level).sum::<i32>() / a.len() as i32
        }
    }

    pub fn join(&mut self, db: &Db, id: &str) -> bool {
        if self.hero(id).is_some() {
            if !self.party.iter().any(|p| p == id) && self.party.len() < 4 {
                self.party.push(id.to_string());
            }
            return false;
        }
        let Some(def) = db.heroes.get(id) else { return false };
        let level = if self.heroes.is_empty() { def.level } else { def.level.max(self.lead_level() - 1) };
        self.heroes.push(Hero::new(db, def, level));
        if self.party.len() < 4 {
            self.party.push(id.to_string());
        }
        true
    }

    pub fn leave(&mut self, id: &str) {
        self.party.retain(|p| p != id);
        self.heroes.retain(|h| h.id != id);
    }

    pub fn heal_all(&mut self, db: &Db) {
        for h in &mut self.heroes {
            let s = h.stats(db);
            h.hp = s[0];
            h.mp = s[1];
        }
    }

    pub fn rand(&mut self, n: i32) -> i32 {
        if self.rng == 0 {
            self.rng = 0x1234_5678_9ABC_DEF1;
        }
        self.rng ^= self.rng << 13;
        self.rng ^= self.rng >> 7;
        self.rng ^= self.rng << 17;
        if n <= 0 {
            0
        } else {
            ((self.rng >> 16) % n as u64) as i32
        }
    }

    pub fn to_text(&self) -> String {
        toml::to_string(self).unwrap_or_default()
    }
    pub fn from_text(s: &str) -> Option<Save> {
        let mut s: Save = toml::from_str(s).ok()?;
        if s.kind < 2 && s.settings.stride == 1 {
            s.settings.stride = 2;
        }
        s.kind = SAVE_KIND;
        Some(s)
    }
}

/// The phase of the real moon at `unix` seconds: 0 new, 2 first quarter, 4 full, 6 last.
pub fn moon_phase(unix: i64) -> i32 {
    // A new moon: 6 January 2000, 18:14 UTC. A lunation is 29.530588853 days.
    let days = (unix - 947_182_440) as f64 / 86_400.0;
    let frac = (days / 29.530_588_853).rem_euclid(1.0);
    ((frac * 8.0 + 0.5).floor() as i32).rem_euclid(8)
}

#[cfg(test)]
mod tests {
    use super::*;

    #[test]
    fn the_moon() {
        // 2026-12-24 was a full moon (about 01:28 UTC); 2026-12-09 a new moon.
        assert_eq!(moon_phase(1_798_075_680), 4);
        assert_eq!(moon_phase(1_796_800_000), 0);
    }

    #[test]
    fn an_old_save_walks_as_it_did() {
        let mut s = Save::default();
        s.settings.stride = 1;
        assert_eq!(Save::from_text(&s.to_text()).unwrap().settings.stride, 2);
        s.kind = SAVE_KIND;
        assert_eq!(Save::from_text(&s.to_text()).unwrap().settings.stride, 1);
    }

    #[test]
    fn a_save_round_trips() {
        let mut s = Save::default();
        s.set("osric_taken", 1);
        s.give("tincture", 3);
        s.tiles.push(("hlm_village".into(), 3, 4, '%'));
        s.heroes.push(Hero { id: "wren".into(), name: "Wren".into(), level: 3, charms: ["lucky_coin".into(), String::new()], ..Default::default() });
        let t = s.to_text();
        let b = Save::from_text(&t).expect(&t);
        assert_eq!(b.var("osric_taken"), 1);
        assert_eq!(b.count("tincture"), 3);
        assert_eq!(b.tiles[0].3, '%');
        assert_eq!(b.heroes[0].charms[0], "lucky_coin");
    }
}
