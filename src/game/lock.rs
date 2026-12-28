//! Picking locks: tumblers that rise and fall. One pushes a pin with the pick; it jumps up,
//! hangs for a moment and falls, slower or quicker each time, and it is set while it is up.
//! And the strongboxes such locks are on: where they stand, whose they are, what is in them.

use super::crime::Crime;
use super::stage::Act;
use super::{Dirty, Game, Input, Mode, PANEL, VIEW, W};
use crate::data::Block;
use crate::db::{walkable, Db, EntKind, Item, MapDef};
use crate::gfx::{self, rect, Blit};
use crate::world::Map;
use rosie_app::rosie_ui::text::Align;

/// How far a tumbler rises, in steps that one sees.
const STEPS: i32 = 4;
/// So long before and after a tumbler is up it still counts (ms): the panel is slow.
pub(crate) const GRACE: u64 = 150;
const NAMES: [&str; 5] = ["Very easy", "Easy", "Average", "Hard", "Very hard"];

// ------------------------------------------------------------ strongboxes

/// What lies in the strongboxes of some people (`[coffer x]`, data/db/pockets.db).
pub struct Stock {
    pub who: Vec<String>,
    pub items: Vec<String>,
}

impl Stock {
    pub fn read(b: &Block) -> Stock {
        let list = |k: &str| b.get(k).unwrap_or("").split_whitespace().map(|s| s.to_string()).collect();
        Stock { who: list("who"), items: list("items") }
    }
}

pub(super) fn seed_of(id: &str) -> u32 {
    let mut h = super::life::line_id(id);
    h ^= h >> 15;
    h = h.wrapping_mul(0x85EB_CA6B);
    h ^ (h >> 13)
}

/// Is a person of this sprite one of those (sprites, groups, or `all`)?
pub(super) fn fits(sprite: &str, who: &[String]) -> bool {
    let bare = sprite.strip_prefix("char.").unwrap_or(sprite);
    who.iter().any(|w| w == "all" || w == bare || super::life::groups(bare).contains(&w.as_str()))
}

/// How strong a place is. Rooms seldom say it themselves: then as strong as their country.
pub(crate) fn level_of(map: &str, own: i32) -> i32 {
    if own > 1 {
        return own;
    }
    match map.split('_').next().unwrap_or(map) {
        "brf" => 4,
        "hcl" => 6,
        "gry" | "cal" | "gld" => 8,
        "msw" | "cdf" | "tmr" => 10,
        "thw" => 11,
        "ilv" | "grv" | "slt" => 12,
        "dph" | "zah" => 14,
        "qas" => 15,
        "psb" | "gul" => 18,
        "pdw" => 20,
        "isl" | "mab" | "fen" => 22,
        "fal" => 26,
        "vrs" => 31,
        "ast" => 32,
        "lst" => 38,
        "asm" | "pal" => 42,
        "col" => 50,
        _ => own.max(1),
    }
}

/// What someone is called for short: "Hobb Tanner" is Hobb, "Widow Pell" stays so, "Mother
/// Gullet" too, and "A Corsair, Regretting It" is the corsair.
pub(crate) fn short(name: &str) -> String {
    const TITLES: &str = " High Graver Reeve Needle Long Op Company Porter Mister Mr Mrs Miss Master Mistress Magister Archmagister Lady Lord Ser Dame Madam Doctor Surgeon Physician Captain Admiral Serjeant Guardsman Warden Overseer Paymaster Registrar Auditor Keeper Librarian Lector Archivist Steward Chamberlain Chancellor King Queen Princess Prince Abbot Prior Brother Sister Father Mother Aunt Auntie Mama Mam Gran Granny Granfer Gaffer Goody Goodwife Widow Old Young Little Elder Novice Cook Pilot Clerk Harper Skald Apprentice Senator Navigator Emeritus Royal Water Harbourmistress Quartermaster Lamplighter Petitioner Hospitaller Surveyor Inky Bosun Clerk Sutler ";
    let name = name.replace(['"', '('], "");
    let name = name.split(" of the ").next().unwrap_or("").split(',').next().unwrap_or("").trim().to_string();
    let w: Vec<&str> = name.split_whitespace().collect();
    if let Some("A" | "An" | "The") = w.first().copied() {
        return format!("the {}", w[1..].join(" ").to_lowercase());
    }
    let title = |s: &str| TITLES.contains(&format!(" {s} ")) || s.contains('-') && s.split('-').next_back().is_some_and(|t| t.chars().next().is_some_and(|c| c.is_uppercase()));
    match w.iter().position(|s| !title(s)) {
        // "Old Orrin" is called that; of several titles the last will do.
        Some(i) => w[i.saturating_sub(1)..=i].join(" "),
        None => name,
    }
}

/// The same at the beginning of a sentence.
pub(crate) fn upper(s: &str) -> String {
    let mut c = s.chars();
    c.next().map_or(String::new(), |f| f.to_uppercase().collect::<String>() + c.as_str())
}

/// Whose strongbox stands on this map, if there is to be one: someone with a name who lives
/// there for good.
pub(crate) fn owner(db: &Db, m: &MapDef) -> Option<String> {
    if m.kind != "interior" || seed_of(&m.id) % 100 >= 67 {
        return None;
    }
    m.ents
        .iter()
        .filter(|e| e.cond.is_none())
        .filter_map(|e| if let EntKind::Npc(id) = &e.kind { db.npcs.get(id) } else { None })
        .find(|n| {
            let g = super::life::groups(&n.sprite);
            !["A ", "An ", "The "].iter().any(|a| n.name.starts_with(a)) && !g.contains(&"child") && !g.contains(&"animal")
        })
        .map(|n| n.id.clone())
}

/// A key for each of them.
pub(crate) fn cut_keys(db: &mut Db) {
    let keys: Vec<Item> = db
        .maps
        .values()
        .filter_map(|m| {
            let who = short(&db.npcs[&owner(db, m)?].name);
            let id = format!("key_{}", m.id);
            Some(Item { id, name: format!("{}'s Key", upper(&who)), kind: "key".into(), icon: "icon.key".into(), desc: format!("Small and worn. It opens the strongbox in {}.", in_the(&m.name)), ..Default::default() })
        })
        .collect();
    for k in keys {
        db.items.entry(k.id.clone()).or_insert(k);
    }
}

/// A place's name in the middle of a sentence.
fn in_the(name: &str) -> String {
    ["The ", "A ", "An "].iter().find(|a| name.starts_with(**a)).map_or(name.to_string(), |a| format!("{}{}", a.to_lowercase(), &name[a.len()..]))
}

/// Where the strongbox stands: on the floor against a wall, best in a corner, away from
/// everything else, and so that nothing is cut off by it.
pub(crate) fn coffer_at(db: &Db, m: &Map) -> Option<(i32, i32)> {
    owner(db, db.maps.get(&m.id)?)?;
    let salt = seed_of(&m.id);
    let around = [(0, -1), (1, 0), (0, 1), (-1, 0)];
    let mut free: Vec<(i32, (i32, i32))> = Vec::new();
    for y in 0..m.h {
        for x in 0..m.w {
            if !matches!(m.tile(x, y), '.' | ',' | '_') {
                continue;
            }
            let near = |f: &dyn Fn(char) -> bool| (-1..=1).any(|a| (-1..=1).any(|b| f(m.tile(x + a, y + b))));
            let beside = |f: &dyn Fn(char) -> bool| around.iter().any(|d| f(m.tile(x + d.0, y + d.1)));
            // Doorways, stairs; and where one stands to talk over a counter, cook or forge.
            if near(&|c| matches!(c, '+' | '<' | '>' | 'd')) || beside(&|c| matches!(c, 'c' | 'm' | 'h' | 'n' | 'q')) {
                continue;
            }
            if m.ents.iter().any(|e| (e.x - x).abs() <= 1 && (e.y - y).abs() <= 1) {
                continue;
            }
            let wall = |d: (i32, i32)| matches!(m.tile(x + d.0, y + d.1), '#' | 'v' | '^');
            let walls = around.iter().filter(|d| wall(**d)).count() as i32;
            if walls == 0 || !beside(&walkable) {
                continue;
            }
            // Behind a near wall one does not see it.
            let score = walls.min(2) * 10 + if wall((0, -1)) { 12 } else { 0 } - if wall((0, 1)) { 9 } else { 0 };
            free.push((score * 8 + (salt.rotate_left((x * 5 + y * 3) as u32 % 32) % 8) as i32, (x, y)));
        }
    }
    free.sort_by(|a, b| b.cmp(a));
    free.into_iter().map(|f| f.1).find(|at| !cuts(m, *at))
}

/// Would something that stands here part one side from the other (with everybody in their
/// place, or with nobody there)?
fn cuts(m: &Map, at: (i32, i32)) -> bool {
    [false, true].into_iter().any(|people| {
        let mut shut: Vec<bool> = m.tiles.iter().map(|c| !walkable(*c)).collect();
        if people {
            for e in &m.ents {
                if matches!(e.kind, EntKind::Npc(_) | EntKind::Chest { .. } | EntKind::Sign(_) | EntKind::Thing(_)) && m.inside(e.x, e.y) {
                    shut[(e.y * m.w + e.x) as usize] = true;
                }
            }
        }
        let beside: Vec<(i32, i32)> = [(0, -1), (1, 0), (0, 1), (-1, 0)].iter().map(|d| (at.0 + d.0, at.1 + d.1)).filter(|p| m.inside(p.0, p.1) && !shut[(p.1 * m.w + p.0) as usize]).collect();
        let Some(first) = beside.first().copied() else { return true };
        shut[(at.1 * m.w + at.0) as usize] = true;
        let mut todo = vec![first];
        while let Some((x, y)) = todo.pop() {
            if !m.inside(x, y) || std::mem::replace(&mut shut[(y * m.w + x) as usize], true) {
                continue;
            }
            todo.extend([(x + 1, y), (x - 1, y), (x, y + 1), (x, y - 1)]);
        }
        // Whoever could be reached from here still can, and it from the door.
        let gone = |x: i32, y: i32| m.inside(x, y) && shut[(y * m.w + x) as usize];
        beside.iter().any(|p| !gone(p.0, p.1)) || !m.ents.iter().any(|e| matches!(e.kind, EntKind::Warp { .. } | EntKind::Mark) && walkable(m.tile(e.x, e.y)) && gone(e.x, e.y))
    })
}

/// What is in it: the same every time.
pub(crate) fn loot(db: &Db, map: &str, own: i32, owner: &str) -> (i32, Vec<(String, i32)>) {
    let level = level_of(map, own);
    let seed = seed_of(map) ^ seed_of(owner);
    let roll = |k: u32, n: u32| seed_of(&format!("{map}{k}{seed}")) % n.max(1);
    let sprite = db.npcs.get(owner).map_or("", |n| n.sprite.as_str());
    let is = |w: &str| fits(sprite, &[w.to_string()]);
    let rich = if is("noble") { 20 } else if is("merchant") || is("innkeeper") { 15 } else { 10 };
    let gold = (14 + 9 * level) * rich / 10 * (70 + roll(1, 70) as i32) / 100;
    let mut items: Vec<(String, i32)> = Vec::new();
    // Something of their trade that is not worth too much for the place.
    let pool: Vec<&String> = db.coffers.iter().find(|c| fits(sprite, &c.who)).map(|c| c.items.iter().filter(|i| db.items.get(i).is_some_and(|i| i.price <= 60 + level * 45)).collect()).unwrap_or_default();
    for k in 0..1 + roll(2, 2) {
        if let Some(i) = pool.get(roll(3 + k, pool.len() as u32) as usize) {
            if !items.iter().any(|o| o.0 == **i) {
                items.push((i.to_string(), 1));
            }
        }
    }
    if is("smith") {
        let base = ["sword", "knife", "maul", "bow", "heavy", "light"][roll(7, 6) as usize];
        items.push((crate::db::item_id(&format!("{base}_{}", ((level + 4) / 5).clamp(1, 9)), 1, None), 1));
    } else if roll(8, 100) < 55 {
        let with = match level {
            ..=9 => "tincture",
            10..=24 => "salve",
            25..=37 => "draught",
            _ => "ink_flask",
        };
        if !items.iter().any(|o| o.0 == with) {
            items.push((with.into(), 1 + roll(9, 2) as i32));
        }
    }
    items.retain(|i| db.items.contains_key(&i.0));
    (gold, items)
}

/// How hard its lock is, 1 to 5.
pub(crate) fn lock_level(db: &Db, map: &str, own: i32, owner: &str) -> i32 {
    let l = match level_of(map, own) {
        ..=3 => 1,
        4..=9 => 2,
        10..=17 => 3,
        18..=30 => 4,
        _ => 5,
    };
    let sprite = db.npcs.get(owner).map_or("", |n| n.sprite.as_str());
    let more = if fits(sprite, &["noble".into(), "smith".into(), "merchant".into()]) { 1 } else { -1 };
    (l + if seed_of(map) / 128 % 3 == 0 { more } else { 0 }).clamp(1, 5)
}

impl Game {
    /// A strongbox of this map: where it stands, if it has one.
    pub(crate) fn coffer(&self) -> Option<(i32, i32)> {
        // Once worked out it is a thing of the map.
        match self.map.ents.iter().find(|e| matches!(&e.kind, EntKind::Thing(t) if t == "coffer")) {
            Some(e) => Some((e.x, e.y)),
            None => coffer_at(&self.db, &self.map),
        }
    }

    /// Whose it is: their id, and which thing of the map they are, if they are here.
    pub(crate) fn coffer_owner(&self) -> Option<(String, Option<usize>)> {
        let id = owner(&self.db, self.db.maps.get(&self.map.id)?)?;
        let at = self.map.ents.iter().position(|e| matches!(&e.kind, EntKind::Npc(n) if *n == id) && self.ent_live(e));
        Some((id, at))
    }

    /// Has it been opened?
    pub(crate) fn coffer_open(&self) -> bool {
        self.save.taken.contains_key(&format!("open:{}", self.map.id))
    }

    /// The leader opens (or tries to open) it.
    pub(crate) fn open_coffer(&mut self) {
        let Some((id, at)) = self.coffer_owner() else { return };
        let who = self.db.npcs.get(&id).map_or(String::new(), |n| short(&n.name));
        self.hush();
        if self.save.taken.contains_key(&format!("coffer:{}", self.map.id)) {
            self.say("", "The strongbox is empty.");
            return;
        }
        let key = format!("key_{}", self.map.id);
        let was = self.coffer_open();
        if was || self.save.count(&key) > 0 {
            let l = Lock::new(1, What::Coffer { owner: id }, format!("{}'s strongbox", upper(&who)));
            self.mode = Mode::Lock(Box::new(l));
            opened(self);
            if let Mode::Lock(l) = &mut self.mode {
                l.note = if was { "Nobody has locked it again." } else { "The key turns twice, and the lid comes up." }.into();
            }
            return;
        }
        if self.save.count("lockpick") == 0 {
            // Whoever looks sees where the key is.
            let has = at.is_some() && !self.save.taken.contains_key(&format!("{id}:{key}"));
            let text = if has { format!("The strongbox is locked. There is a small key on a string round {who}'s neck.") } else { "The strongbox is locked.".to_string() };
            self.say("", &text);
            return;
        }
        let level = lock_level(&self.db, &self.map.id, self.map.level, &id);
        self.mode = Mode::Lock(Box::new(Lock::new(level, What::Coffer { owner: id }, format!("{}'s strongbox", upper(&who)))));
        self.touch(Dirty::Screen);
    }

    /// For pictures: a lock of this level, and the strongbox of the map.
    pub fn debug_lock(&mut self, level: i32) {
        self.save.give("lockpick", 5);
        start_door(self, level, "");
    }
    pub fn debug_coffer(&mut self) {
        println!("strongbox at {:?} of {:?}", self.coffer(), self.coffer_owner());
        self.mode = Mode::Field;
        self.open_coffer();
    }
}

// ------------------------------------------------------------ the lock

enum What {
    Door { script: String },
    Coffer { owner: String },
}

#[derive(Clone, Copy, Debug)]
pub(crate) struct Jump {
    pub since: u64,
    pub rise: u64,
    pub hang: u64,
    pub fall: u64,
}

impl Jump {
    /// How high it is by now, 0 to [`STEPS`]; `None`: it is down again.
    fn height(&self, now: u64) -> Option<i32> {
        let t = now.saturating_sub(self.since);
        let of = |t: u64, all: u64| (t * STEPS as u64 / all.max(1)) as i32;
        match t {
            _ if t < self.rise => Some(of(t, self.rise)),
            _ if t < self.rise + self.hang => Some(STEPS),
            _ if t < self.rise + self.hang + self.fall => Some(STEPS - 1 - of(t - self.rise - self.hang, self.fall)),
            _ => None,
        }
    }
    fn up(&self, now: u64) -> bool {
        let t = now.saturating_sub(self.since);
        t + GRACE >= self.rise && t <= self.rise + self.hang + GRACE
    }
}

pub(crate) struct Lock {
    what: What,
    name: String,
    level: i32,
    pins: Vec<bool>,
    at: usize,
    jump: Option<Jump>,
    /// The height that was painted.
    height: i32,
    note: String,
    /// The pick has just broken; one had none left.
    snapped: bool,
    /// Whoever minds has been told.
    begun: bool,
    /// It is open, and this is in it.
    inside: Option<(i32, Vec<(String, i32)>)>,
}

/// One push of the pick: how the tumbler jumps. In harder locks the slow ones are rarer and
/// shorter; a skilled hand has more of them.
pub(crate) fn push(level: i32, skill: i32, mut rand: impl FnMut(i32) -> i32) -> Jump {
    let l = level.clamp(1, 5) as usize - 1;
    let slow = [46, 38, 31, 25, 20][l] + skill / 3;
    let quick = ([20, 30, 38, 46, 54][l] - skill * 6 / 10).max(6);
    let r = rand(100);
    // How long it takes to rise tells how long it will stay, more or less.
    let (rise, hang, fall) = if r < slow {
        (560, [1300, 950, 640, 450, 345][l], 480)
    } else if r < 100 - quick {
        (400, [600, 450, 330, 240, 170][l], 320)
    } else {
        (240, 150, 200)
    };
    let hang = hang * (100 + skill * 2) / 100 * (65 + rand(71)) / 100;
    let rise = rise * (90 + rand(21)) / 100;
    Jump { since: 0, rise: rise as u64, hang: hang as u64, fall: fall as u64 }
}

/// The chance (of 100) that the pick breaks when a tumbler is set too late or too soon.
pub(crate) fn snaps(level: i32, skill: i32) -> i32 {
    (46 + level * 8 - skill).clamp(12, 90)
}
/// The chance that force will do.
pub(crate) fn force(level: i32, skill: i32) -> i32 {
    (45 - (level - 1) * 11 + skill * 6 / 5).clamp(4, 90)
}

/// A locked door (or whatever a script wants opened): when it is open, `script` runs.
pub(crate) fn start_door(g: &mut Game, level: i32, script: &str) {
    if g.save.count("lockpick") == 0 {
        g.say("", "It's locked, and you have nothing thin enough to put in the keyhole.");
        return;
    }
    g.mode = Mode::Lock(Box::new(Lock::new(level, What::Door { script: script.to_string() }, "The lock".into())));
    g.touch(Dirty::Screen);
}

impl Lock {
    fn new(level: i32, what: What, name: String) -> Lock {
        let level = level.clamp(1, 5);
        let note = ["One pin, and it sits low.", "Two pins. Both sit low.", "Three pins, all of them down.", "Four pins, all of them down.", "Five pins. Somebody paid good money for this."][level as usize - 1];
        Lock { what, name, level, pins: vec![false; level as usize], at: 0, jump: None, height: 0, note: note.into(), snapped: false, begun: false, inside: None }
    }

    /// Does time pass for it (does it want ticks, about seven a second)?
    pub fn waits(&self) -> bool {
        self.jump.is_some()
    }

    #[cfg(test)]
    pub fn state(&self) -> (usize, usize, i32, Option<Jump>, bool) {
        (self.pins.iter().filter(|p| **p).count(), self.at, self.height, self.jump, self.inside.is_some())
    }
}

/// The strongbox in `Mode::Lock` is open: what is in it is seen.
fn opened(g: &mut Game) {
    let today = g.today();
    let (map, level) = (g.map.id.clone(), g.map.level);
    g.save.taken.entry(format!("open:{map}")).or_insert(today);
    let db = g.db.clone();
    if let Mode::Lock(l) = &mut g.mode {
        if let What::Coffer { owner } = &l.what {
            l.inside = Some(loot(&db, &map, level, owner));
            l.jump = None;
            l.note = "The last pin holds, and the lid comes up.".into();
        }
    }
    g.touch(Dirty::Screen);
}

/// The lid is open and one helps oneself.
fn take(g: &mut Game, owner: &str, gold: i32, items: Vec<(String, i32)>) {
    let db = g.db.clone();
    let today = g.today();
    g.save.taken.insert(format!("coffer:{}", g.map.id), today);
    let whose = g.coffer_owner().and_then(|o| o.1);
    // Nobody misses it if they are dead.
    let theirs = !g.gone(owner);
    g.save.gold += gold;
    let mut worth = gold;
    let mut told = vec![format!("{gold} gold")];
    for (id, n) in &items {
        g.save.give(id, *n);
        if theirs {
            *g.save.stolen.entry(id.clone()).or_insert(0) += n;
        }
        if let Some(i) = db.items.get(id) {
            worth += i.price * n;
            told.push(if *n > 1 { format!("{} x{n}", i.name) } else { i.name.clone() });
        }
    }
    let text = format!("You take {}.", listed(&told));
    if theirs && g.crime(Crime::Theft(worth), whose) {
        g.toast = Some((text, 14));
    } else {
        g.say("", &text);
    }
}

pub(crate) fn listed(w: &[String]) -> String {
    match w {
        [] => "nothing".into(),
        [a] => a.clone(),
        [a @ .., b] => format!("{} and {b}", a.join(", ")),
    }
}

/// It is open.
fn done(g: &mut Game, l: Box<Lock>) {
    g.practise("locks", 2 + l.level * 2);
    match &l.what {
        What::Coffer { .. } => {
            g.mode = Mode::Lock(l);
            opened(g);
        }
        What::Door { script } => {
            g.touch(Dirty::Screen);
            if script.is_empty() {
                // A script waits to hear whether it opened (`pick`).
                g.save.set("won", 1);
                g.step_script_if_running();
                return;
            }
            match g.db.clone().scripts.get(script) {
                Some(s) => g.run(s.clone()),
                None => {
                    g.toast = Some(("The lock is open.".into(), 8));
                    g.step_script_if_running();
                }
            }
        }
    }
}

/// The pick, if it breaks.
fn wear(g: &mut Game, l: &mut Lock, chance: i32) -> bool {
    if g.save.rand(100) >= chance {
        return false;
    }
    g.save.give("lockpick", -1);
    l.snapped = true;
    true
}

pub(crate) fn input(g: &mut Game, input: Input, hit: Option<u32>) {
    let Mode::Lock(mut l) = std::mem::replace(&mut g.mode, Mode::Field) else { return };
    let skill = g.skill("locks");
    if let Some((gold, items)) = l.inside.clone() {
        match (&input, hit) {
            (_, Some(746)) | (Input::Forward, _) => {
                let owner = if let What::Coffer { owner } = &l.what { owner.clone() } else { String::new() };
                g.touch(Dirty::Screen);
                take(g, &owner, gold, items);
                return;
            }
            (_, Some(744)) | (Input::Back, _) => {
                g.touch(Dirty::Screen);
                g.write_save();
                return;
            }
            _ => {}
        }
        g.mode = Mode::Lock(l);
        return;
    }
    // The one big button does what there is to do.
    let hit = match (&input, hit) {
        (Input::Forward, _) => Some(if l.jump.is_some() { 742 } else { 741 }),
        (Input::Back, _) => Some(744),
        (_, h) => h,
    };
    let picks = g.save.count("lockpick");
    let forced = format!("force:{}", match &l.what {
        What::Coffer { .. } => &g.map.id,
        What::Door { script } => script,
    });
    let tried = g.save.taken.get(&forced) == Some(&g.today());
    let set = match hit {
        Some(id @ 730..=734) => {
            let i = (id - 730) as usize;
            if l.jump.is_none() && i < l.pins.len() && !l.pins[i] {
                l.at = i;
                Some(false)
            } else {
                None
            }
        }
        Some(741) if l.jump.is_none() => Some(false),
        Some(742) if l.jump.is_some() => Some(true),
        _ => None,
    };
    if !l.begun && picks > 0 && (set == Some(false) || hit == Some(743) && !tried) {
        l.begun = true;
        // Somebody may hear it.
        if let What::Coffer { owner } = &l.what {
            if !g.gone(owner) {
                let whose = g.coffer_owner().and_then(|o| o.1);
                if g.crime(Crime::Lock, whose) {
                    g.touch(Dirty::Screen);
                    return;
                }
            }
        }
    }
    match (set, hit) {
        (Some(false), _) if picks > 0 => {
            if l.pins[l.at] {
                l.at = l.pins.iter().position(|p| !p).unwrap_or(0);
            }
            let j = push(l.level, skill, |n| g.save.rand(n));
            l.jump = Some(Jump { since: g.now_ms, ..j });
            l.height = 0;
            l.snapped = false;
            l.note.clear();
            g.touch(Dirty::Some);
        }
        (Some(true), _) => {
            g.touch(Dirty::Some);
            let up = l.jump.take().is_some_and(|j| j.up(g.now_ms));
            l.height = 0;
            if up {
                let i = l.at;
                l.pins[i] = true;
                g.practise("locks", 1);
                match l.pins.iter().position(|p| !p) {
                    None => {
                        done(g, l);
                        return;
                    }
                    Some(next) => {
                        l.at = next;
                        l.note = "Click. It stays up.".into();
                    }
                }
            } else {
                let risk = snaps(l.level, skill);
                let broke = wear(g, &mut l, risk);
                // The jolt may shake another loose.
                let up: Vec<usize> = (0..l.pins.len()).filter(|i| l.pins[*i]).collect();
                let drop = !up.is_empty() && g.save.rand(100) < 25 + l.level * 9 - skill / 2;
                if drop {
                    let i = up[g.save.rand(up.len() as i32) as usize];
                    l.pins[i] = false;
                }
                l.note = match (broke, drop) {
                    (true, true) => "The pick snaps, and another pin drops.",
                    (true, false) => "The pick snaps.",
                    (false, true) => "It slips, and another pin drops.",
                    (false, false) => "It slips and falls back.",
                }
                .into();
                if broke && picks == 1 {
                    l.note.push_str(" That was your last one.");
                }
            }
        }
        (_, Some(743)) if picks > 0 && !tried && l.jump.is_none() => {
            g.touch(Dirty::Some);
            let today = g.today();
            g.save.taken.insert(forced, today);
            if g.save.rand(100) < force(l.level, skill) {
                g.practise("locks", 1);
                done(g, l);
                if let Mode::Lock(l) = &mut g.mode {
                    l.note = "Something breaks inside, and the lid comes up.".into();
                }
                return;
            }
            wear(g, &mut l, 100);
            l.note = "You lean on it. The pick snaps and the lock is bent.".into();
        }
        (_, Some(744)) => {
            g.touch(Dirty::Screen);
            g.step_script_if_running();
            return;
        }
        _ if input == Input::Tick => {
            // Painted again only when it has moved.
            if let Some(j) = l.jump {
                match j.height(g.now_ms) {
                    Some(h) if h != l.height => {
                        l.height = h;
                        g.touch(Dirty::Some);
                    }
                    Some(_) => {}
                    None => {
                        l.jump = None;
                        l.height = 0;
                        g.touch(Dirty::Some);
                    }
                }
            }
        }
        _ => {}
    }
    g.mode = Mode::Lock(l);
}

// ------------------------------------------------------------ the picture

/// The case of the lock.
const CASE: (i32, i32, i32, i32) = (64, 118, 640, 580);

pub(crate) fn paint(g: &mut Game, l: &Lock) {
    gfx::window(&mut g.canvas, VIEW);
    gfx::window(&mut g.canvas, PANEL);
    gfx::text_in(&mut g.canvas, &mut g.text, &l.name, &gfx::HEAD, rect(120, 26, W - 240, 40), Align::Center, Some(1));
    let (x, y, w) = (PANEL.x + 34, PANEL.y + 30, PANEL.w as i32 - 68);
    if let Some((gold, items)) = &l.inside {
        paint_inside(g, *gold, items);
        gfx::text_in(&mut g.canvas, &mut g.text, &l.note, &gfx::STORY_I, rect(x, y + 60, w, 120), Align::Center, Some(2));
        g.icon_button(rect(x, y + 250, w / 2 - 10, 96), Some("icon.hand"), "Take it", 746, false, false);
        g.icon_button(rect(x + w / 2 + 10, y + 250, w / 2 - 10, 96), Some("icon.x"), "Leave it", 744, false, false);
        return;
    }
    gfx::text_in(&mut g.canvas, &mut g.text, NAMES[l.level as usize - 1], &gfx::UI, rect(120, 68, W - 240, 30), Align::Center, Some(1));
    paint_case(g, l);
    gfx::text_in(&mut g.canvas, &mut g.text, &l.note, &gfx::STORY_I, rect(x, y, w - 150, 40), Align::Left, Some(1));
    let picks = g.save.count("lockpick");
    g.sprite("icon.pick", x + w - 120, y - 6, 3, Blit::default());
    gfx::text_in(&mut g.canvas, &mut g.text, &format!("x {picks}"), &gfx::HEAD, rect(x + w - 66, y, 70, 40), Align::Left, Some(1));
    let moving = l.jump.is_some();
    let forced = format!("force:{}", match &l.what {
        What::Coffer { .. } => &g.map.id,
        What::Door { script } => script,
    });
    let tried = g.save.taken.get(&forced) == Some(&g.today());
    let half = w / 2 - 10;
    g.icon_button(rect(x, y + 66, half, 156), Some("icon.pick"), "Push", 741, false, moving || picks == 0);
    g.button(rect(x + half + 20, y + 66, half, 156), "Set", 742, false, !moving);
    g.button(rect(x, y + 250, half, 96), "Force", 743, false, moving || picks == 0 || tried);
    g.icon_button(rect(x + half + 20, y + 250, half, 96), Some("icon.x"), "Leave", 744, false, false);
}

/// The lock cut open: a black case with a shaft for each pin, a spring over it, and the
/// keyhole below, where the pick goes in.
fn paint_case(g: &mut Game, l: &Lock) {
    let (bx, by, bw, bh) = CASE;
    let n = l.pins.len() as i32;
    // A shaft from here to the keyway; the line the pins must clear.
    let (top, line, way, deep) = (by + 78, by + 262, by + 412, 96);
    let (half, long, rests) = (38, 132, way + 24);
    let lift = (rests - long - line) / STEPS;
    let c = &mut g.canvas;
    // The case: heavy, with a bevel and a screw in each corner.
    c.fill_rect(rect(bx + 8, by + 8, bw, bh), 119);
    c.fill_rect(rect(bx, by, bw, bh), 0);
    gfx::frame(c, rect(bx + 8, by + 8, bw - 16, bh - 16), 3, 255);
    gfx::frame(c, rect(bx + 15, by + 15, bw - 30, bh - 30), 1, 255);
    for (sx, sy, turn) in [(bx + 40, by + 40, 0), (bx + bw - 40, by + 40, 1), (bx + 40, by + bh - 40, 1), (bx + bw - 40, by + bh - 40, 0)] {
        c.fill_circle(sx as f32, sy as f32, 13.0, 255);
        c.fill_circle(sx as f32, sy as f32, 10.0, 187);
        let r = if turn == 0 { rect(sx - 9, sy - 2, 18, 4) } else { rect(sx - 2, sy - 9, 4, 18) };
        c.fill_rect(r, 0);
    }
    // The iron is knurled.
    for (row, ky) in (by + 66..by + bh - 60).step_by(14).enumerate() {
        for kx in (bx + 30 + (row as i32 % 2) * 12..bx + bw - 30).step_by(24) {
            c.fill_rect(rect(kx, ky, 3, 3), 119);
        }
    }
    // The barrel that is to turn: its edge, dotted, runs through the shafts.
    let mut x = bx + 26;
    while x < bx + bw - 30 {
        c.fill_rect(rect(x, line - 2, 10, 4), 255);
        x += 18;
    }
    for (ax, dir) in [(bx + 26, 1), (bx + bw - 27, -1)] {
        for k in 0..12 {
            c.fill_rect(rect(ax + dir * k, line - 12 + k, 1, 24 - 2 * k), 255);
        }
    }
    // The keyway goes out on the right.
    c.fill_rect(rect(bx + 34, way, bw - 34, deep), 255);
    c.fill_rect(rect(bx + 34, way + deep - 14, bw - 34, 3), 0);
    let cx = |i: i32| bx + 30 + (bw - 60) * (2 * i + 1) / (2 * n);
    for i in 0..n {
        let (x, set) = (cx(i), l.pins[i as usize]);
        let up = if i as usize == l.at && l.jump.is_some() { l.height * lift } else { 0 };
        c.fill_rect(rect(x - half, top, half * 2, way - top + 1), 255);
        // The upper pin rests on the lower one, or stays up when it is set.
        let (stub, foot) = (76, rests - up);
        let under = if set { line } else { foot - long };
        let (sy, sh) = (top, under - stub - top);
        // The spring: turns that come closer as it is pressed.
        let turns = 6;
        for k in 0..turns {
            let (a, b) = (sy + sh * k / turns, sy + sh * (k + 1) / turns);
            let (l0, r0) = (x - 24, x + 24);
            for d in 0..=(r0 - l0) {
                let yy = a + (b - a) * d / (r0 - l0) / 2;
                c.fill_rect(rect(l0 + d, yy, 2, 5), 0);
                let yy = (a + b) / 2 + (b - a) * d / (r0 - l0) / 2;
                c.fill_rect(rect(r0 - d, yy, 2, 2), 119);
            }
        }
        // The upper pin: dark, with rings.
        let r = rect(x - half + 5, under - stub, half * 2 - 10, stub);
        c.fill_rect(r, 0);
        c.fill_rect(rect(r.x + 4, r.y + 4, r.w as i32 - 8, stub - 8), 85);
        c.fill_rect(rect(r.x + 10, r.y + 4, 6, stub - 8), 238);
        for k in [16, stub - 22] {
            c.fill_rect(rect(r.x, r.y + k, r.w as i32, 5), 0);
        }
        // The lower pin: bright, and pointed below.
        let (px, pw, py) = (x - half + 5, half * 2 - 10, foot - long);
        c.fill_rect(rect(px, py, pw, long - 22), 0);
        c.fill_rect(rect(px + 4, py + 4, pw - 8, long - 28), 238);
        c.fill_rect(rect(px + pw - 16, py + 6, 8, long - 32), 136);
        c.fill_rect(rect(px + 11, py + 8, 5, long - 36), 255);
        for k in 0..22 {
            let inset = k * (pw / 2 - 8) / 22;
            c.fill_rect(rect(px + inset, foot - 22 + k, pw - 2 * inset, 1), 0);
            if k < 17 {
                c.fill_rect(rect(px + inset + 5, foot - 22 + k, (pw - 2 * inset - 10).max(0), 1), 238);
            }
        }
        if set {
            // The edge of the barrel is free: the line goes through.
            c.fill_rect(rect(x - half, line, half * 2, 3), 0);
            g.sprites.get("icon.check").cloned().inspect(|s| gfx::blit(c, s, x - 16, top - 42, 2, Blit { invert: true, ..Default::default() }));
        }
        g.hits.push((rect(x - (bw - 60) / (2 * n).max(3), by + 60, (bw - 60) / n.max(2), bh - 100), 730 + i as u32));
    }
    // The pick: its handle outside, its tip under the pin.
    let (tip, y) = (cx(l.at as i32), way + 58);
    let up = if l.jump.is_some() { l.height * lift } else { 0 };
    let end = VIEW.x + VIEW.w as i32 - 16;
    if g.save.count("lockpick") > 0 || l.snapped {
        let from = if l.snapped { bx + bw - 60 } else { tip };
        c.fill_rect(rect(from, y, end - 70 - from, 9), 0);
        c.fill_rect(rect(from + 8, y + 2, end - 86 - from, 2), 187);
        if l.snapped {
            // Its other half lies in the keyway.
            c.fill_rect(rect(from - 4, y + 3, 5, 4), 0);
            for k in 0..60 {
                c.fill_rect(rect(from - 110 + k, y + 14 - k / 8, 2, 7), 0);
            }
        } else {
            let at = rests - up + 1;
            c.fill_rect(rect(tip - 4, at, 9, y + 9 - at), 0);
            c.fill_rect(rect(tip - 7, at, 15, 5), 0);
        }
        // The grip is bound with cord.
        c.fill_rect(rect(end - 80, y - 8, 72, 25), 0);
        for k in 0..7 {
            c.fill_rect(rect(end - 74 + k * 9, y - 5, 4, 19), 221);
        }
    }
}

/// The open strongbox, and what is in it.
fn paint_inside(g: &mut Game, gold: i32, items: &[(String, i32)]) {
    g.sprite("tile.coffer.open", W / 2 - 128, 130, 16, Blit::default());
    let db = g.db.clone();
    let rows: Vec<(String, String)> = std::iter::once(("icon.coin".to_string(), format!("{gold} gold")))
        .chain(items.iter().filter_map(|(id, n)| {
            let i = db.items.get(id)?;
            Some((super::menu::icon_of(i), if *n > 1 { format!("{} x{n}", i.name) } else { i.name.clone() }))
        }))
        .collect();
    let h = 62;
    let y0 = 440 + (270 - h * rows.len() as i32) / 2;
    for (k, (icon, name)) in rows.iter().enumerate() {
        let y = y0 + k as i32 * h;
        g.icon(icon, 250, y, 3, Act::Still);
        gfx::text_in(&mut g.canvas, &mut g.text, name, &gfx::HEAD, rect(318, y + 6, 440, 40), Align::Left, Some(1));
    }
}
