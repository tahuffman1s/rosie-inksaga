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
    /// It gets dark outside in the evening.
    #[serde(default = "yes")]
    pub nights: bool,
    /// Rain, snow and fog.
    #[serde(default = "yes")]
    pub weather: bool,
    /// Spells are drawn; else they are only chosen.
    #[serde(default = "yes")]
    pub draw: bool,
    /// The panel under the map is folded away.
    #[serde(default)]
    pub folded: bool,
}

#[derive(Clone, Debug, Default, PartialEq, Serialize, Deserialize)]
pub struct Jail {
    pub hold: String,
    pub map: String,
    pub x: i32,
    pub y: i32,
    pub days: i32,
    /// What the party had to give up at the door.
    #[serde(default)]
    pub evidence: BTreeMap<String, i32>,
}

/// A piece of work for somebody, of which there is always more.
#[derive(Clone, Debug, Default, PartialEq, Serialize, Deserialize)]
pub struct Job {
    /// hunt bring fish cook smith letter ...
    pub kind: String,
    /// The npc who wants it done, and the map they are on.
    pub who: String,
    pub map: String,
    /// What it is about: a monster, an item, an npc.
    pub what: String,
    pub need: i32,
    pub done: i32,
    pub gold: i32,
    pub text: String,
    /// The `[work]` it is, what the book calls it, and since what day of the game.
    #[serde(default)]
    pub work: String,
    #[serde(default)]
    pub title: String,
    #[serde(default)]
    pub day: i64,
    /// What else is paid: experience, and an item.
    #[serde(default)]
    pub xp: i32,
    #[serde(default)]
    pub item: String,
    /// How well a thing must be made.
    #[serde(default)]
    pub quality: i32,
    /// Where what is looked for lies, once that was worked out.
    #[serde(default)]
    pub at: Option<(i32, i32)>,
}

/// How well the hero knows somebody, and what there was between them. Days are days of the game.
#[derive(Clone, Debug, Default, PartialEq, Serialize, Deserialize)]
#[serde(default)]
pub struct Heart {
    pub know: i32,
    /// 0, or one of `game::heart::{FRIENDS, SWEET, PROMISED, WED, PARTED}`.
    pub love: i32,
    pub talked: i64,
    /// How much closer one came on that day.
    pub warm: i32,
    pub warm_day: i64,
    /// Small talk had, and when last; and what came up in the marriage.
    pub topics: i32,
    pub topic_day: i64,
    pub matters: i32,
    pub scene_day: i64,
    pub gift_day: i64,
    /// What gifts have done so far.
    pub gifts: i32,
    pub kind_day: i64,
    pub play_day: i64,
    pub wanted_day: i64,
    /// Robbed on that day, and knows it.
    pub wary: i64,
    /// Not to be asked again before this day.
    pub cool: i64,
    /// Going out: since what day they wait for it, how often, when last.
    pub date: i64,
    pub dates: i32,
    pub date_day: i64,
    pub hurt: bool,
    pub lied: bool,
    pub given: Vec<String>,
    /// The scripts that were played.
    pub done: BTreeSet<String>,
}

fn normal() -> i32 {
    1
}

fn yes() -> bool {
    true
}

impl Default for Settings {
    fn default() -> Self {
        Settings { stride: 2, turn_reader: true, living_lamp: true, auto_text: true, motion: true, clock24: false, foes: 1, guide: true, nights: true, weather: true, draw: true, folded: false }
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
    /// The game's own time, in its seconds: a day of it is 24 minutes of walking about
    /// (`Game::pass`). 0: a save from when the clock was the real one.
    #[serde(default)]
    pub time: i64,
    /// Minutes that rests and the tale have moved the clock on.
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
    #[serde(default, with = "signed")]
    pub rng: u64,
    #[serde(default)]
    pub settings: Settings,
    #[serde(default)]
    pub ended: i32,
    /// What the leader looks like, if not as Wren is drawn.
    #[serde(default)]
    pub look: Option<crate::game::look::Look>,
    /// The lines of the street that were heard lately.
    #[serde(default)]
    pub heard: Vec<u32>,
    /// What the leader has practised: level, and how far to the next.
    #[serde(default)]
    pub skills: BTreeMap<String, (i32, i32)>,
    /// Steps for which the light of a spell lasts.
    #[serde(default)]
    pub glow: i32,
    /// What the law wants of the party, by country (`game::folk::hold_of`), in gold.
    #[serde(default)]
    pub bounty: BTreeMap<String, i32>,
    /// So many of these items are not theirs.
    #[serde(default)]
    pub stolen: BTreeMap<String, i32>,
    /// People who are dead: since what day of the game.
    #[serde(default)]
    pub dead: BTreeMap<String, i64>,
    /// What was taken from people (`npc:item`) and out of places, and on what day.
    #[serde(default)]
    pub taken: BTreeMap<String, i64>,
    /// In prison: where from (map, x, y), and what is locked away there.
    #[serde(default)]
    pub jail: Option<Jail>,
    /// Work taken on from the notice boards, or from someone.
    #[serde(default)]
    pub jobs: Vec<Job>,
    /// What the notice boards remember: work done, tales read, and on what day.
    #[serde(default)]
    pub board: BTreeMap<String, i64>,
    /// The people one has come to know (`game::heart`), who one is married to (an npc), and
    /// who was close in the games before this.
    #[serde(default)]
    pub spouse: Option<String>,
    #[serde(default)]
    pub old_loves: BTreeSet<String>,
    #[serde(default)]
    pub hearts: BTreeMap<String, Heart>,
    /// Moving quietly.
    #[serde(default)]
    pub sneak: bool,
    /// The houses that are theirs, and what is in the chests.
    #[serde(default)]
    pub home: crate::game::home::Homes,
    /// The endings seen, in this game and those before it.
    #[serde(default)]
    pub endings: BTreeSet<i32>,
    /// How many times the tale was begun again with what was won in it.
    #[serde(default)]
    pub plus: i32,
    /// Monsters beaten, by kind.
    #[serde(default)]
    pub beaten: BTreeMap<String, i32>,
    /// Fish caught: how many, and the largest (centimetres).
    #[serde(default)]
    pub fish: BTreeMap<String, (i32, i32)>,
    /// The quest the arrow follows; empty: the main one.
    #[serde(default)]
    pub follow: String,
    /// The last things that happened, the newest last.
    #[serde(default)]
    pub log: Vec<String>,
    /// When it was written (unix seconds).
    #[serde(default)]
    pub saved_at: i64,
    /// The steps at which the party last talked on the road.
    #[serde(default)]
    pub chat_at: u32,
    /// Gold won at cards in all, and today; and what day that is.
    #[serde(default)]
    pub blot: (i32, i32, i64),
    /// The companions of the game before, who come back as they were (New Game Plus).
    #[serde(default)]
    pub old_friends: Vec<Hero>,
}

/// TOML knows no number as large as half of these are: they are written as signed ones.
mod signed {
    use serde::{Deserialize, Deserializer, Serializer};

    pub fn serialize<S: Serializer>(v: &u64, s: S) -> Result<S::Ok, S::Error> {
        s.serialize_i64(*v as i64)
    }
    pub fn deserialize<'de, D: Deserializer<'de>>(d: D) -> Result<u64, D::Error> {
        i64::deserialize(d).map(|v| v as u64)
    }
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
        if let Some(i) = self.old_friends.iter().position(|h| h.id == id) {
            // They have done all this before.
            let mut h = self.old_friends.remove(i);
            let s = h.stats(db);
            (h.hp, h.mp) = (s[0], s[1]);
            self.heroes.push(h);
            if self.party.len() < 4 {
                self.party.push(id.to_string());
            }
            return true;
        }
        let level = if self.heroes.is_empty() { def.level } else { def.level.max(self.lead_level() - 1) };
        self.heroes.push(Hero::new(db, def, level));
        if self.party.len() < 4 {
            self.party.push(id.to_string());
        }
        true
    }

    /// The tale from its beginning, with what was won in this one: levels, spells, gear,
    /// gold and the books. What belongs to the story stays behind.
    pub fn begin_again(&self, db: &Db) -> Save {
        let keeps = |id: &String| db.items.get(id).is_some_and(|i| !matches!(i.kind.as_str(), "key"));
        // (What still lies in a prison is theirs too.)
        let mut all = self.items.clone();
        for (id, n) in self.jail.iter().flat_map(|j| &j.evidence) {
            let c = all.entry(id.clone()).or_insert(0);
            *c = (*c + n).min(99);
        }
        Save {
            vars: self.home.keep(),
            home: self.home.clone(),
            kind: SAVE_KIND,
            old_friends: self.heroes.iter().cloned().chain(self.old_friends.iter().cloned()).collect(),
            items: all.into_iter().filter(|(id, _)| keeps(id)).collect(),
            gold: self.gold,
            seen: self.seen.iter().filter(|s| !s.starts_with("chat.")).cloned().collect(),
            beaten: self.beaten.clone(),
            fish: self.fish.clone(),
            endings: self.endings.iter().copied().chain((self.ended > 0).then_some(self.ended)).collect(),
            plus: self.plus + 1,
            play_s: self.play_s,
            settings: self.settings.clone(),
            look: self.look,
            blot: self.blot,
            skills: self.skills.clone(),
            time: self.time,
            clock_shift: self.clock_shift,
            old_loves: self.old_loves.iter().cloned().chain(self.hearts.iter().filter(|h| h.1.know >= 40).map(|h| h.0.clone())).collect(),
            ..Save::default()
        }
    }

    /// Something worth telling the next time.
    pub fn tell(&mut self, what: String) {
        if self.log.last() != Some(&what) {
            self.log.push(what);
        }
        let over = self.log.len().saturating_sub(6);
        self.log.drain(..over);
    }

    /// They go. Should they ever come back (another time the tale is begun, too), it is as
    /// they were, with what they wear.
    pub fn leave(&mut self, id: &str) {
        self.party.retain(|p| p != id);
        if let Some(i) = self.heroes.iter().position(|h| h.id == id) {
            let h = self.heroes.remove(i);
            self.old_friends.push(h);
        }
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

    /// `None`: it cannot be written (and nothing must be put in the place of a good save).
    pub fn try_text(&self) -> Option<String> {
        toml::to_string(self).map_err(|e| eprintln!("inksaga: the save cannot be written: {e}")).ok()
    }
    pub fn to_text(&self) -> String {
        self.try_text().unwrap_or_default()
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
    fn a_save_can_be_written_whatever_the_dice_are() {
        let mut s = Save::default();
        for _ in 0..200 {
            s.rand(6);
            let b = Save::from_text(&s.try_text().expect("written")).expect("read");
            assert_eq!(b.rng, s.rng);
        }
        s.rng = u64::MAX;
        assert_eq!(Save::from_text(&s.to_text()).unwrap().rng, u64::MAX);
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
