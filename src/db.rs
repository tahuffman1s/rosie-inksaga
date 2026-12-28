//! Everything the game is made of, read from the data files: heroes, spells, items,
//! monsters, shops, people, quests, scripts, maps and the world. Read once at start.

use crate::data::{parse_blocks, words, Block};
use crate::script::{self, parse_cond, Cond};
use std::collections::BTreeMap;
use std::rc::Rc;

pub const STATS: [&str; 8] = ["hp", "mp", "atk", "def", "mag", "res", "spd", "lck"];
pub const SCHOOLS: [&str; 9] = ["ember", "rime", "storm", "stone", "leaf", "dawn", "dusk", "blank", "tech"];
pub const STATUSES: [&str; 13] = ["poison", "sleep", "silence", "blind", "stun", "burn", "regen", "haste", "slow", "protect", "shell", "doom", "taunt"];
pub const FACTIONS: [(&str, &str); 9] = [
    ("crown", "The Crown of Caldermark"),
    ("lamplit", "The Lamplit Order"),
    ("lodge", "The Wayfarers' Lodge"),
    ("marginals", "The Marginals"),
    ("wardens", "The Thornwardens"),
    ("graven", "The Graven Guild"),
    ("calligarchy", "The Calligarchy"),
    ("flag", "The Blotted Flag"),
    ("monks", "The Ashen Monks"),
];
pub const GLYPHS: [&str; 16] = [
    "line", "caret", "vee", "zig", "square", "circle", "triangle", "spiral", "wave", "check", "arrow", "ell", "loop", "eight", "star", "hook",
];

#[derive(Clone, Debug, Default)]
pub struct HeroDef {
    pub id: String,
    pub name: String,
    pub title: String,
    pub sprite: String,
    pub face: String,
    /// Base and growth per level (in tenths) for each of [`STATS`].
    pub base: [i32; 8],
    pub grow: [i32; 8],
    pub classes: Vec<String>,
    pub start: Vec<String>,
    pub learn: Vec<(i32, String)>,
    pub level: i32,
    pub desc: String,
}

#[derive(Clone, Debug, Default, PartialEq, Eq)]
pub enum Target {
    #[default]
    Foe,
    Foes,
    Ally,
    Allies,
    Slf,
}

#[derive(Clone, Debug, Default)]
pub struct Spell {
    pub id: String,
    pub name: String,
    pub school: String,
    pub glyph: String,
    pub tier: i32,
    pub cost: i32,
    pub power: i32,
    pub target: Target,
    /// dmg heal status buff debuff revive steal cure drain flee scan
    pub kind: String,
    /// Uses attack against defence (a blow), not magic against resistance.
    pub phys: bool,
    pub hits: i32,
    /// A status it lays on, and the chance in per cent.
    pub status: Option<(String, i32)>,
    /// A stat it raises or lowers: stat, per cent, rounds.
    pub buff: Option<(String, i32, i32)>,
    pub desc: String,
}

#[derive(Clone, Debug, Default)]
pub struct Item {
    pub id: String,
    pub name: String,
    /// use weapon armor charm key tome loot
    pub kind: String,
    pub class: String,
    pub price: i32,
    pub stats: [i32; 8],
    pub use_: Option<(String, String)>,
    pub element: String,
    pub status: Option<(String, i32)>,
    pub resist: Vec<String>,
    pub icon: String,
    pub desc: String,
}

#[derive(Clone, Debug, Default)]
pub struct Monster {
    pub id: String,
    pub name: String,
    pub sprite: String,
    pub level: i32,
    pub role: String,
    pub family: String,
    pub weak: Vec<String>,
    pub resist: Vec<String>,
    pub immune: Vec<String>,
    pub skills: Vec<(String, i32)>,
    pub drops: Vec<(String, i32)>,
    pub steal: Option<String>,
    pub boss: bool,
    /// hp atk def mag res spd, then xp and gold.
    pub stats: [i32; 8],
    pub desc: String,
}

#[derive(Clone, Debug, Default)]
pub struct Npc {
    pub id: String,
    pub name: String,
    pub sprite: String,
    pub face: String,
    pub wander: bool,
    /// Drawn as nobody has coloured it in.
    pub white: bool,
    /// So many times as large as a person (a bear, a giant); 0: by their picture.
    pub size: f32,
    /// By day too, until a scene wakes them.
    pub asleep: bool,
    pub script: Option<script::Block>,
}

#[derive(Clone, Debug, Default)]
pub struct Quest {
    pub id: String,
    pub name: String,
    pub kind: String,
    pub region: String,
    pub level: i32,
    pub stages: Vec<(i32, String)>,
    /// What happened in it, for the story so far.
    pub past: String,
}

/// A talk between those who walk together.
#[derive(Clone, Debug, Default)]
pub struct Chat {
    pub id: String,
    /// inn, or road.
    pub place: String,
    pub cond: Option<Cond>,
    pub script: script::Block,
}

/// What people say in passing.
#[derive(Clone, Debug, Default)]
pub struct Bark {
    pub id: String,
    /// Ids of people, sprites, groups (`game::life::groups`), or heroes.
    pub who: Vec<String>,
    /// To one of these, who answers every second part of a line.
    pub with: Vec<String>,
    /// Maps, regions (what a map's id begins with), themes, kinds; empty: anywhere.
    pub at: Vec<String>,
    pub cond: Option<Cond>,
    /// Said to the player who comes near.
    pub near: bool,
    /// Said before their own words, when they are spoken to.
    pub talk: bool,
    /// Said until this is set, which it then is; and the quest it begins.
    pub once: Option<String>,
    pub quest: Option<(String, i32)>,
    pub lines: Vec<String>,
}

/// Something hidden on a map until one has heard of it.
#[derive(Clone, Debug, Default)]
pub struct Secret {
    pub id: String,
    pub map: String,
    pub at: (i32, i32),
    pub cond: Option<Cond>,
    pub item: String,
    pub n: i32,
    pub quest: Option<(String, i32)>,
    pub text: String,
}

#[derive(Clone, Debug, Default)]
pub struct Fish {
    pub id: String,
    pub name: String,
    /// river marsh sea snow desert forest
    pub waters: Vec<String>,
    /// From so many centimetres to so many.
    pub size: (i32, i32),
    /// How hard it fights: 1 to 5.
    pub fight: i32,
    /// How often it bites, against the others.
    pub often: i32,
    pub when: Option<Cond>,
    pub desc: String,
}

/// Something one can make (`game::craft`).
#[derive(Clone, Debug, Default)]
pub struct Recipe {
    pub id: String,
    /// cooking smithing enchanting
    pub craft: String,
    /// The item that comes of it; or a school and a power (`ember1`).
    pub make: String,
    pub need: Vec<(String, i32)>,
    /// How good one has to be at the craft.
    pub skill: i32,
    /// A dish: the heat it wants (0 to 10), what its fire is like (steady quick wild), how
    /// many turns it takes, whether it is done in a pan, and who says what about it.
    pub heat: (i32, i32),
    pub temper: String,
    pub turns: i32,
    pub pan: bool,
    pub hint: String,
}

/// More for shops to sell (those that have one of `beside`, and those of `shops`), or for
/// monsters to drop: items, with a chance in per cent.
#[derive(Clone, Debug, Default)]
struct Stock {
    at: String,
    beside: Vec<String>,
    shops: Vec<String>,
    monsters: Vec<String>,
    items: Vec<(String, i32)>,
}

/// Someone who plays Blot for gold.
#[derive(Clone, Debug, Default)]
pub struct Gambler {
    pub id: String,
    pub name: String,
    pub face: String,
    /// The most they stake on a hand.
    pub max: i32,
    /// How often (of 100) they raise on nothing, and how often their face gives them away.
    pub bluff: i32,
    pub tell: i32,
    pub hello: String,
    pub good: String,
    pub bad: String,
    pub win: String,
    pub lose: String,
}

#[derive(Clone, Debug, Default)]
pub struct Shop {
    pub id: String,
    pub name: String,
    pub items: Vec<String>,
}

#[derive(Clone, Debug, Default)]
pub struct Encounters {
    pub id: String,
    /// Chance of a fight per step, in tenths of a per cent.
    pub rate: i32,
    pub groups: Vec<(i32, Vec<String>)>,
}

#[derive(Clone, Debug, PartialEq)]
pub enum EntKind {
    Npc(String),
    Warp { map: String, to: String },
    Chest { item: String, n: i32 },
    Sign(String),
    /// Stepped on, it runs a script. `touch`: it belongs to a thing (a well, a lamp, a desk),
    /// and only counts for who walks up to that, not for who walks past it.
    Trigger { script: String, once: bool, touch: bool },
    /// A thin place: the way to the other side of the page.
    Thin { map: String, to: String },
    /// Something hidden that a rubbing shows.
    Rub { script: String },
    /// Something hidden (`[secret]`), there once one knows of it.
    Secret(String),
    /// Something the game puts there by itself: `coffer`, `board`, `evidence` (`Game::load_map`);
    /// or a picture that stands there for the looks of it (`thing tile.home.candle`), or, on a
    /// lamp, `thing cold`: it is out.
    Thing(String),
    /// A named spot and nothing else (where a warp arrives).
    Mark,
}

#[derive(Clone, Debug)]
pub struct EntDef {
    pub sym: char,
    pub kind: EntKind,
    pub cond: Option<Cond>,
    /// The tile under it, if not the map's floor.
    pub under: Option<char>,
}

#[derive(Clone, Debug, Default)]
pub struct MapDef {
    pub id: String,
    pub name: String,
    pub theme: String,
    /// town field dungeon interior world
    pub kind: String,
    pub verso: bool,
    pub dark: i32,
    /// What of it nobody has coloured in: from where, how large.
    pub white: Vec<(i32, i32, i32, i32)>,
    pub enc: Option<String>,
    pub level: i32,
    pub floor: char,
    /// The place on the world map one comes out at when walking off the edge.
    pub world: Option<String>,
    pub enter: Option<String>,
    pub ents: Vec<EntDef>,
    pub grid: Vec<Vec<char>>,
    /// Lamps that are out as long as a condition holds: `out 21,24 = !vrs_lamp_2`.
    pub out: Vec<(i32, i32, Cond)>,
    /// Things that `[more <map>]` puts there: their symbols (from [`MORE`] on), and where.
    pub more: Vec<(char, i32, i32)>,
    pub at: String,
}

/// The first symbol of things added to a map by a `[more]` block.
pub const MORE: u32 = 0xEA00;

#[derive(Clone, Debug, Default)]
pub struct DungeonDef {
    pub id: String,
    pub name: String,
    pub theme: String,
    /// rooms cave maze grove
    pub gen: String,
    pub floors: i32,
    pub size: (i32, i32),
    pub level: i32,
    pub enc: Option<String>,
    pub seed: u32,
    pub dark: i32,
    /// Water stands on the floor, in patches: so many hundredths of it.
    pub wet: i32,
    pub verso: bool,
    pub world: Option<String>,
    /// Where the stairs up of the first floor lead, if not to the world.
    pub up: Option<(String, String)>,
    /// Where the way on from the last floor leads, if anywhere.
    pub down: Option<(String, String)>,
    /// Things put on a floor: floor (1-based) and the entity.
    pub ents: Vec<(i32, EntDef)>,
    /// What `[more <floor>]` puts there, once the floor is grown: floor, place, tile.
    pub tiles: Vec<(i32, i32, i32, char)>,
    pub more: Vec<(i32, i32, i32, EntDef)>,
    pub at: String,
}

#[derive(Clone, Debug, Default)]
pub struct Place {
    pub id: String,
    pub name: String,
    pub world: String,
    pub page: (i32, i32),
    pub at: (i32, i32),
    pub map: String,
    pub entry: String,
    pub icon: String,
    pub cond: Option<Cond>,
    pub roads: Vec<String>,
}

#[derive(Clone, Debug, Default)]
pub struct WorldDef {
    pub id: String,
    pub name: String,
    pub verso: bool,
    pub atlas: Vec<Vec<char>>,
    /// The zone of each page: a letter that picks its encounters and its name.
    pub zones: Vec<Vec<char>>,
    /// Encounters by zone character.
    pub enc: BTreeMap<char, String>,
    pub seed: u32,
    /// The world whose land this one shares.
    pub like: Option<String>,
}

#[derive(Clone, Debug, Default)]
pub struct Theme {
    pub id: String,
    /// Tile character to the names of its sprites (variants).
    pub tiles: BTreeMap<char, Vec<String>>,
    /// The battle backdrop: sprite names for sky and ground.
    pub sky: String,
    pub ground: String,
}

#[derive(Default)]
pub struct Db {
    pub heroes: BTreeMap<String, HeroDef>,
    pub spells: BTreeMap<String, Spell>,
    pub items: Book<Item>,
    pub monsters: Book<Monster>,
    pub npcs: BTreeMap<String, Npc>,
    pub quests: BTreeMap<String, Quest>,
    pub shops: BTreeMap<String, Shop>,
    pub scripts: BTreeMap<String, script::Block>,
    pub encounters: BTreeMap<String, Encounters>,
    pub maps: BTreeMap<String, MapDef>,
    pub dungeons: BTreeMap<String, DungeonDef>,
    pub places: BTreeMap<String, Place>,
    pub worlds: BTreeMap<String, WorldDef>,
    pub themes: BTreeMap<String, Theme>,
    pub templates: BTreeMap<String, MapDef>,
    /// The symbol of each spell that is drawn.
    pub symbols: BTreeMap<String, Vec<(f32, f32)>>,
    pub chats: BTreeMap<String, Chat>,
    pub barks: Vec<Rc<Bark>>,
    pub secrets: BTreeMap<String, Secret>,
    pub fish: BTreeMap<String, Fish>,
    pub gamblers: BTreeMap<String, Gambler>,
    /// Who can be courted.
    pub hearts: BTreeMap<String, Rc<crate::game::heart::HeartDef>>,
    /// What people do while a hand is in their pocket, and what their strongboxes hold.
    pub habits: Vec<crate::game::pocket::Habit>,
    pub coffers: Vec<crate::game::lock::Stock>,
    /// People the tale cannot do without (`game::folk::needed`).
    pub needed: std::collections::BTreeSet<String>,
    pub recipes: BTreeMap<String, Recipe>,
    stock: Vec<Stock>,
    pub works: BTreeMap<String, crate::work::Work>,
    /// Houses, what can stand in them, and who writes.
    pub lore: crate::game::home::Lore,
    /// Where it was written, the map, and what it puts there.
    more: Vec<(String, String, Vec<(String, String)>)>,
    /// Where each block was defined (for messages).
    pub origin: BTreeMap<String, String>,
}

/// A book of things by id, which also knows things that are written nowhere: a sword that was
/// forged well, a guard one has quarrelled with. Such an id says how to make the thing
/// ([`Item::make`], [`Monster::make`]); it is made once and kept for good.
#[derive(Default)]
pub struct Book<T: 'static> {
    map: BTreeMap<String, T>,
    made: std::cell::RefCell<std::collections::HashMap<String, Option<&'static T>>>,
}

pub trait Made: Sized {
    fn make(book: &BTreeMap<String, Self>, id: &str) -> Option<Self>;
}

impl<T: Made> Book<T> {
    pub fn get(&self, id: &str) -> Option<&T> {
        self.map.get(id).or_else(|| *self.made.borrow_mut().entry(id.to_string()).or_insert_with(|| T::make(&self.map, id).map(|t| &*Box::leak(Box::new(t)))))
    }
    pub fn contains_key(&self, id: &str) -> bool {
        self.get(id).is_some()
    }
}
impl<T> std::ops::Deref for Book<T> {
    type Target = BTreeMap<String, T>;
    fn deref(&self) -> &Self::Target {
        &self.map
    }
}
impl<T> std::ops::DerefMut for Book<T> {
    fn deref_mut(&mut self) -> &mut Self::Target {
        &mut self.map
    }
}

/// How well a thing was made: `~q1` to `~q3` at the end of its id.
pub const QUALITIES: [&str; 4] = ["", "Fine", "Superb", "Masterly"];

/// `sword_3~q2~ember1`: a superb one of it, with the first enchantment of Ember.
pub fn item_id(base: &str, quality: i32, enchant: Option<(&str, i32)>) -> String {
    let mut s = base.split('~').next().unwrap_or(base).to_string();
    if quality > 0 {
        s.push_str(&format!("~q{}", quality.min(3)));
    }
    if let Some((school, power)) = enchant {
        s.push_str(&format!("~{school}{}", power.clamp(1, 3)));
    }
    s
}

/// The quality and the enchantment that an id tells of.
pub fn item_parts(id: &str) -> (&str, i32, Option<(&str, i32)>) {
    let mut w = id.split('~');
    let base = w.next().unwrap_or(id);
    let (mut q, mut e) = (0, None);
    for p in w {
        match p.strip_prefix('q').and_then(|n| n.parse().ok()) {
            Some(n) => q = n,
            None => {
                let at = p.len().saturating_sub(1);
                e = p.get(at..).and_then(|n| n.parse().ok()).map(|n| (&p[..at], n));
            }
        }
    }
    (base, q, e)
}

impl Made for Item {
    fn make(book: &BTreeMap<String, Item>, id: &str) -> Option<Item> {
        if !id.contains('~') {
            return None;
        }
        let (base, q, enchant) = item_parts(id);
        let mut it = book.get(base)?.clone();
        it.id = id.to_string();
        let gear = matches!(it.kind.as_str(), "weapon" | "armor" | "charm");
        if q > 0 {
            let k = q.clamp(1, 3) as usize;
            it.name = format!("{} {}", QUALITIES[k], it.name);
            it.price = it.price * [100, 115, 130, 150][k] / 100;
            for v in it.stats.iter_mut().filter(|v| **v > 0) {
                *v = (*v * [100, 112, 125, 140][k] / 100).max(*v + k as i32);
            }
            if let Some((verb, arg)) = &mut it.use_ {
                if let (true, Ok(n)) = (matches!(verb.as_str(), "heal" | "feast" | "mp" | "revive"), arg.parse::<i32>()) {
                    let better = n * [100, 125, 160, 200][k] / 100;
                    it.desc = it.desc.replace(&n.to_string(), &better.to_string());
                    *arg = better.to_string();
                }
            }
        }
        if let Some((school, power)) = enchant.filter(|_| gear) {
            let n = power.clamp(1, 3);
            // hp mp atk def mag res spd lck
            let (of, stat, add) = match school {
                "ember" => ("Embers", 2, 2),
                "rime" => ("Frost", 4, 2),
                "storm" => ("Storms", 6, 2),
                "stone" => ("Stone", 3, 3),
                "leaf" => ("Leaves", 0, 15),
                "dawn" => ("the Dawn", 5, 3),
                "dusk" => ("the Dusk", 7, 3),
                _ => return None,
            };
            it.stats[stat] += add * n;
            if it.kind == "weapon" {
                it.element = school.to_string();
            } else if !it.resist.iter().any(|r| r == school) {
                it.resist.push(school.to_string());
            }
            it.name = format!("{} of {of}{}", it.name, ["", " II", " III"][n as usize - 1]);
            // What cannot be sold still cannot.
            if it.price > 0 {
                it.price += 120 * n * n;
            }
        }
        Some(it)
    }
}

impl Made for Monster {
    /// `folk:char.guard:12:tank:Captain Hild`: a person as a foe (sprite, level, role, name).
    /// `famed:margin_wolf:7:Old Split-Ear`: one of its kind that has made a name for itself.
    fn make(book: &BTreeMap<String, Monster>, id: &str) -> Option<Monster> {
        if let Some(f) = id.strip_prefix("famed:") {
            let mut w = f.splitn(3, ':');
            let (base, level, name) = (book.get(w.next()?)?, w.next()?.parse::<i32>().ok()?, w.next()?);
            let mut stats = monster_stats(level, "elite", false);
            stats[0] = stats[0] * 3 / 2;
            return Some(Monster { id: id.to_string(), name: name.to_string(), level, stats, ..base.clone() });
        }
        let mut w = id.strip_prefix("folk:")?.splitn(4, ':');
        let (sprite, level, role, name) = (w.next()?, w.next()?.parse::<i32>().ok()?, w.next()?, w.next()?);
        let skills = match role {
            "tank" => vec![("shield_bash", 2), ("stun_blow", 1)],
            "caster" => vec![("ember1", 2), ("rime1", 1)],
            "swift" => vec![("flurry", 1), ("sting", 1)],
            _ => vec![("slam", 1)],
        };
        Some(Monster { id: id.to_string(), name: name.to_string(), sprite: format!("{sprite}.d"), level, role: role.to_string(), family: "folk".into(), skills: skills.into_iter().map(|(s, n)| (s.to_string(), n)).collect(), stats: monster_stats(level, role, false), ..Default::default() })
    }
}

fn list(s: &str) -> Vec<String> {
    s.split_whitespace().map(|x| x.to_string()).collect()
}

/// `quest = id stage`.
fn quest_stage(s: Option<&str>, errs: &mut Vec<String>, at: &str) -> Option<(String, i32)> {
    let w = list(s?);
    match (w.first(), w.get(1).and_then(|n| n.parse().ok())) {
        (Some(q), Some(n)) => Some((q.clone(), n)),
        _ => {
            errs.push(format!("{at}: quest = id stage"));
            None
        }
    }
}

fn pairs(s: &str, default: i32, errs: &mut Vec<String>, at: &str) -> Vec<(String, i32)> {
    s.split_whitespace()
        .map(|x| match x.split_once(':') {
            Some((a, n)) => (
                a.to_string(),
                n.parse().unwrap_or_else(|_| {
                    errs.push(format!("{at}: bad number in {x:?}"));
                    default
                }),
            ),
            None => (x.to_string(), default),
        })
        .collect()
}

/// Monster statistics from level and role; a block's own numbers go over them.
pub fn monster_stats(level: i32, role: &str, boss: bool) -> [i32; 8] {
    let l = level as f32;
    let mut hp = 10.0 + 7.0 * l + 0.25 * l * l;
    let mut atk = 6.0 + 2.6 * l;
    let mut def = 3.0 + 1.9 * l;
    let mut mag = 5.0 + 2.5 * l;
    let mut res = 3.0 + 1.8 * l;
    let mut spd = 5.0 + 1.2 * l;
    let mut xp = 4.0 + 1.5 * l + 0.22 * l * l;
    let mut gold = 3.0 + 2.0 * l;
    let m: [f32; 8] = match role {
        "brute" => [1.25, 1.25, 1.0, 0.7, 0.8, 0.85, 1.1, 1.0],
        "tank" => [1.4, 0.9, 1.5, 0.8, 1.2, 0.7, 1.1, 1.0],
        "swift" => [0.8, 1.05, 0.85, 0.9, 0.9, 1.45, 1.0, 1.0],
        "caster" => [0.85, 0.75, 0.8, 1.3, 1.3, 1.0, 1.1, 1.1],
        "minion" => [0.55, 0.85, 0.8, 0.85, 0.8, 1.0, 0.55, 0.5],
        "elite" => [1.9, 1.2, 1.2, 1.2, 1.2, 1.1, 2.4, 2.5],
        _ => [1.0; 8],
    };
    for (v, k) in [&mut hp, &mut atk, &mut def, &mut mag, &mut res, &mut spd, &mut xp, &mut gold].into_iter().zip(m) {
        *v *= k;
    }
    if boss {
        hp *= 9.0;
        atk *= 1.3;
        mag *= 1.3;
        def *= 1.1;
        res *= 1.1;
        xp *= 9.0;
        gold *= 8.0;
    }
    [hp, atk, def, mag, res, spd, xp, gold].map(|v| v.round().max(1.0) as i32)
}

/// One entity line of a map: `npc id`, `warp map SYM`, `chest item [n]`, `sign "text"`,
/// `trigger script [once]`, `thin map SYM`, `rub script`, `mark`; then ` on <tile>` and
/// ` if <condition>` may follow.
pub fn parse_ent(sym: char, value: &str) -> Result<EntDef, String> {
    let (value, cond) = match value.split_once(" if ") {
        Some((v, c)) if !v.trim_start().starts_with("sign") => (v.trim(), Some(parse_cond(c)?)),
        _ => (value, None),
    };
    // `on "` (tall grass): the quote is a tile here, not the start of a string.
    let (value, grass) = match value.trim_end().strip_suffix(" on \"") {
        Some(v) if !v.trim_start().starts_with("sign") => (v, true),
        _ => (value, false),
    };
    let mut w = words(value);
    let mut under = if grass { Some('"') } else { None };
    if w.len() >= 2 && w[w.len() - 2] == "on" && w[0] != "sign" {
        let t = w.pop().unwrap();
        w.pop();
        let mut cs = t.chars();
        under = match (cs.next(), cs.next()) {
            (Some(c), None) => Some(c),
            _ => return Err(format!("`on` takes one tile character, got {t:?}")),
        };
    }
    let a = |i: usize| w.get(i).cloned().ok_or_else(|| format!("`{}` needs more words", w[0]));
    let kind = match w.first().map(|s| s.as_str()) {
        Some("npc") => EntKind::Npc(a(1)?),
        Some("warp" | "door") => EntKind::Warp { map: a(1)?, to: a(2)? },
        Some("chest") => EntKind::Chest { item: a(1)?, n: w.get(2).map_or(Ok(1), |n| n.parse().map_err(|_| format!("bad count {n:?}")))? },
        Some("sign") => EntKind::Sign(a(1)?),
        Some("trigger") => EntKind::Trigger { script: a(1)?, once: w.iter().skip(2).any(|x| x == "once"), touch: w.iter().skip(2).any(|x| x == "touch") },
        Some("thin") => EntKind::Thin { map: a(1)?, to: a(2)? },
        Some("rub") => EntKind::Rub { script: a(1)? },
        Some("mark") => EntKind::Mark,
        // Something that is only looked at (`game::scene::THINGS`), or large and without a tile
        // of its own (a cart).
        // (`board`: else the game finds a place for it, `Game::board_spot`.)
        Some("thing") if crate::game::scene::TOUCHED.contains(&a(1)?.as_str()) || a(1)? == "fire" || crate::game::scene::thing_size(&a(1)?).is_some() => EntKind::Thing(a(1)?),
        // Any picture by its whole name; and, on a lamp, `cold`: it is out.
        Some("thing") if a(1)? == "cold" || crate::game::scene::full(&a(1)?) => EntKind::Thing(a(1)?),
        Some("thing") => EntKind::Thing(format!("set:{}", a(1)?)),
        // A picture that stands there and is nothing one would bump into: its sprite, its size.
        Some("prop") => EntKind::Thing(format!(":{} {}", a(1)?, w[2..].join(" "))),
        // A picture that stands there (`game/prop.rs`).
        Some("show") => crate::game::prop::show(&a(1)?, w.get(2).map(|s| s.as_str())).ok_or("`show SPRITE [SIZE]`")?,
        other => return Err(format!("unknown kind of thing {other:?} (npc warp chest sign trigger thin rub mark thing prop show)")),
    };
    Ok(EntDef { sym, kind, cond, under })
}

fn is_sym(k: &str) -> Option<char> {
    let mut cs = k.chars();
    match (cs.next(), cs.next()) {
        (Some(c), None) if c.is_ascii_uppercase() || c.is_ascii_digit() => Some(c),
        _ => None,
    }
}

/// `white = 1`: all of a map; `white = 3,4 5x3 ..`: these tiles of it.
fn white_of(s: &str) -> Vec<(i32, i32, i32, i32)> {
    let two = |s: &str, by: char| s.split_once(by).and_then(|(a, b)| Some((a.parse::<i32>().ok()?, b.parse::<i32>().ok()?)));
    let w: Vec<&str> = s.split_whitespace().collect();
    match w.as_slice() {
        ["1"] => vec![(-999, -999, 9999, 9999)],
        w => w.chunks(2).filter_map(|c| Some((two(c[0], ',')?, two(c.get(1)?, 'x')?))).map(|(a, s)| (a.0, a.1, s.0, s.1)).collect(),
    }
}

fn parse_map(b: &Block, errs: &mut Vec<String>) -> MapDef {
    let at = b.at();
    let mut m = MapDef {
        id: b.id.clone(),
        name: b.str("name", &b.id),
        theme: b.str("theme", "village"),
        kind: b.str("kind", "town"),
        verso: b.get("side") == Some("verso"),
        dark: b.int("dark", 0),
        white: white_of(b.get("white").unwrap_or("")),
        enc: b.get("encounters").filter(|e| *e != "-").map(|s| s.to_string()),
        level: b.int("level", 1),
        floor: b.get("floor").and_then(|f| f.chars().next()).unwrap_or('.'),
        world: b.get("world").map(|s| s.to_string()),
        enter: b.get("enter").map(|s| s.to_string()),
        at: at.clone(),
        ..Default::default()
    };
    for (k, v) in &b.props {
        if let Some(sym) = is_sym(k) {
            match parse_ent(sym, v) {
                Ok(e) => m.ents.push(e),
                Err(e) => errs.push(format!("{at}: {k} = {v}: {e}")),
            }
        } else if let Some(xy) = k.strip_prefix("out ") {
            match (xy.split_once(',').and_then(|(x, y)| Some((x.trim().parse().ok()?, y.trim().parse().ok()?))), parse_cond(v)) {
                (Some((x, y)), Ok(c)) => m.out.push((x, y, c)),
                _ => errs.push(format!("{at}: {k} = {v}: `out x,y = condition`")),
            }
        }
    }
    if let Some(rows) = b.raw_named("grid") {
        // Blank rows inside a grid are rows of void; those before and after it are nothing.
        let first_row = rows.iter().position(|(_, r)| !r.is_empty()).unwrap_or(0);
        let last_row = rows.iter().rposition(|(_, r)| !r.is_empty()).map_or(0, |i| i + 1);
        let rows: Vec<&(usize, &str)> = rows[first_row..last_row.max(first_row)].iter().collect();
        let w = rows.iter().map(|(_, r)| r.chars().count()).max().unwrap_or(0);
        let first = rows.first().map_or(0, |(_, r)| r.chars().count());
        for (n, row) in rows {
            let mut r: Vec<char> = row.chars().collect();
            // Spaces at the end of a row are void and may be left out; anything else is a slip.
            if r.len() != first && !r.is_empty() {
                errs.push(format!("warning: {}:{n}: this row is {} wide, the first is {first}", b.file, r.len()));
            }
            r.resize(w, ' ');
            m.grid.push(r);
        }
    }
    m
}

impl Spell {
    /// Is it magic, and so drawn? (Blows and tricks are not.)
    pub fn drawn(&self) -> bool {
        !self.phys && self.school != "tech" && !self.glyph.is_empty()
    }
}

impl Db {
    /// Give every spell its symbol: within a school, in the order of their ids.
    fn draw_symbols(&mut self) {
        let mut n: BTreeMap<String, usize> = BTreeMap::new();
        for s in self.spells.values().filter(|s| s.drawn()) {
            let k = n.entry(s.school.clone()).or_default();
            if s.id == "kindle" {
                self.symbols.insert(s.id.clone(), crate::symbol::kindle());
                continue;
            }
            self.symbols.insert(s.id.clone(), crate::symbol::symbol(&s.school, s.tier, *k));
            *k += 1;
        }
    }

    /// Put what `[more <map>]` adds on its map: `at 29,26 = warp ...` (things), and
    /// `tiles 27,24 = rrrr` (tiles, from there to the right).
    fn add_more(&mut self, errs: &mut Vec<String>) {
        for (at, map, props) in std::mem::take(&mut self.more) {
            // A floor of a dungeon (`inkcheck map` shows what is where).
            if let Some((d, n)) = map.rsplit_once('_').filter(|_| !self.maps.contains_key(&map)).and_then(|(d, n)| Some((self.dungeons.get_mut(d)?, n.parse::<i32>().ok()?))) {
                for (k, v) in &props {
                    let spot = k.split_once(' ').and_then(|(w, xy)| Some((w, xy.split_once(',')?))).and_then(|(w, (x, y))| Some((w, x.trim().parse::<i32>().ok()?, y.trim().parse::<i32>().ok()?)));
                    match spot {
                        Some(("tiles", x, y)) => d.tiles.extend(v.chars().zip(x..).map(|(c, x)| (n, x, y, c))),
                        Some(("at", x, y)) => match parse_ent(char::from_u32(MORE + d.more.len() as u32).unwrap_or('?'), v) {
                            Ok(e) => d.more.push((n, x, y, e)),
                            Err(e) => errs.push(format!("{at}: {k} = {v}: {e}")),
                        },
                        _ => errs.push(format!("{at}: {k}: `at x,y` or `tiles x,y`")),
                    }
                }
                continue;
            }
            let Some(m) = self.maps.get_mut(&map) else {
                errs.push(format!("{at}: no map {map:?}"));
                continue;
            };
            for (k, v) in &props {
                let spot = k.split_once(' ').and_then(|(w, xy)| Some((w, xy.split_once(',')?))).and_then(|(w, (x, y))| Some((w, x.trim().parse::<i32>().ok()?, y.trim().parse::<i32>().ok()?)));
                let Some((what, x, y)) = spot.filter(|s| s.2 >= 0 && m.grid.get(s.2 as usize).is_some_and(|r| (0..r.len() as i32).contains(&s.1))) else {
                    errs.push(format!("{at}: {k}: `at x,y` or `tiles x,y`, on the map"));
                    continue;
                };
                if what == "tiles" {
                    for (i, c) in v.chars().enumerate() {
                        if let Some(t) = m.grid[y as usize].get_mut(x as usize + i) {
                            *t = c;
                        }
                    }
                    continue;
                }
                let sym = char::from_u32(MORE + m.more.len() as u32).unwrap_or('?');
                match parse_ent(sym, v) {
                    Ok(e) => {
                        m.grid[y as usize][x as usize] = e.under.unwrap_or(m.floor);
                        m.more.push((sym, x, y));
                        m.ents.push(e);
                    }
                    Err(e) => errs.push(format!("{at}: {k} = {v}: {e}")),
                }
            }
        }
    }

    /// Put every `[stock]` where it belongs.
    fn fill_shelves(&mut self, errs: &mut Vec<String>) {
        for s in std::mem::take(&mut self.stock) {
            for (id, _) in s.items.iter().filter(|i| !self.items.contains_key(&i.0)) {
                errs.push(format!("{}: no item {id:?}", s.at));
            }
            for id in s.shops.iter().filter(|i| !self.shops.contains_key(*i)).chain(s.monsters.iter().filter(|i| !self.monsters.contains_key(*i))) {
                errs.push(format!("{}: no shop or monster {id:?}", s.at));
            }
            for shop in self.shops.values_mut().filter(|o| s.shops.contains(&o.id) || o.items.iter().any(|i| s.beside.contains(i))) {
                for (id, _) in &s.items {
                    if !shop.items.contains(id) {
                        shop.items.push(id.clone());
                    }
                }
            }
            for m in &s.monsters {
                if let Some(m) = self.monsters.get_mut(m) {
                    m.drops.extend(s.items.iter().cloned());
                }
            }
        }
    }

    /// Read everything. The second value lists what is wrong with the files themselves
    /// (cross-references are [`crate::check`]'s).
    pub fn load<S: AsRef<str>>(files: &[(S, S)]) -> (Db, Vec<String>) {
        let mut db = Db::default();
        let mut errs = Vec::new();
        for (path, text) in files.iter().map(|(p, t)| (p.as_ref(), t.as_ref())) {
            if path.ends_with(".spr") {
                continue;
            }
            for b in parse_blocks(path, text, &mut errs) {
                db.add(&b, &mut errs);
            }
        }
        db.add_more(&mut errs);
        db.draw_symbols();
        crate::game::lock::cut_keys(&mut db);
        db.fill_shelves(&mut errs);
        // A world that is like another has its land.
        let likes: Vec<(String, String)> = db.worlds.values().filter_map(|w| w.like.clone().map(|l| (w.id.clone(), l))).collect();
        for (id, like) in likes {
            match db.worlds.get(&like).map(|o| (o.atlas.clone(), o.zones.clone())) {
                Some((atlas, zones)) => {
                    let w = db.worlds.get_mut(&id).unwrap();
                    w.atlas = atlas;
                    w.zones = zones;
                }
                None => errs.push(format!("[world {id}]: like = {like}: no such world")),
            }
        }
        db.needed = crate::game::folk::needed(&db);
        (db, errs)
    }

    fn add(&mut self, b: &Block, errs: &mut Vec<String>) {
        let at = b.at();
        let key = format!("{} {}", b.kind, b.id);
        // (Several files may add to one map.)
        if let Some(prev) = self.origin.insert(key, at.clone()).filter(|_| b.kind != "more") {
            errs.push(format!("{at}: defined before at {prev}"));
            return;
        }
        let script = |errs: &mut Vec<String>| {
            b.raw_named("script").and_then(|lines| match script::parse(lines) {
                Ok(s) => Some(s),
                Err(es) => {
                    errs.extend(es.into_iter().map(|e| format!("{}: {e}", b.file)));
                    None
                }
            })
        };
        let stats8 = |errs: &mut Vec<String>| {
            let mut s = [0; 8];
            for (i, k) in STATS.iter().enumerate() {
                if let Some(v) = b.get(k) {
                    s[i] = v.parse().unwrap_or_else(|_| {
                        errs.push(format!("{at}: {k} = {v}: not a number"));
                        0
                    });
                }
            }
            s
        };
        let id = b.id.clone();
        match b.kind.as_str() {
            "hero" => {
                let mut h = HeroDef {
                    id: id.clone(),
                    name: b.str("name", &id),
                    title: b.str("title", ""),
                    sprite: b.str("sprite", &format!("char.{id}")),
                    face: b.str("face", &format!("face.{id}")),
                    classes: list(b.get("equip").unwrap_or("")),
                    start: list(b.get("start").unwrap_or("")),
                    level: b.int("level", 1),
                    desc: b.str("desc", ""),
                    ..Default::default()
                };
                for (i, k) in STATS.iter().enumerate() {
                    let v = list(b.get(k).unwrap_or(""));
                    match (v.first().and_then(|x| x.parse::<i32>().ok()), v.get(1).and_then(|x| x.parse::<f32>().ok())) {
                        (Some(base), Some(grow)) => {
                            h.base[i] = base;
                            h.grow[i] = (grow * 10.0).round() as i32;
                        }
                        _ => errs.push(format!("{at}: {k} needs a base and a growth per level, like `{k} = 30 9.5`")),
                    }
                }
                for l in b.all("learn") {
                    let w = list(l);
                    match (w.first().and_then(|x| x.parse().ok()), w.get(1)) {
                        (Some(lv), Some(sp)) => h.learn.push((lv, sp.clone())),
                        _ => errs.push(format!("{at}: learn = {l}: expected `level spell`")),
                    }
                }
                self.heroes.insert(id, h);
            }
            "spell" => {
                let target = match b.get("target").unwrap_or("foe") {
                    "foe" => Target::Foe,
                    "foes" => Target::Foes,
                    "ally" => Target::Ally,
                    "allies" => Target::Allies,
                    "self" => Target::Slf,
                    t => {
                        errs.push(format!("{at}: target = {t}: one of foe foes ally allies self"));
                        Target::Foe
                    }
                };
                let status = b.get("status").map(|s| pairs(s, 100, errs, &at)).and_then(|mut v| v.pop());
                let buff = b.get("buff").and_then(|s| {
                    let w: Vec<&str> = s.split_whitespace().collect();
                    match (w.first(), w.get(1).and_then(|x| x.parse().ok()), w.get(2).and_then(|x| x.parse().ok())) {
                        (Some(st), Some(pct), Some(rounds)) => Some((st.to_string(), pct, rounds)),
                        _ => {
                            errs.push(format!("{at}: buff = {s}: expected `stat percent rounds`"));
                            None
                        }
                    }
                });
                self.spells.insert(
                    id.clone(),
                    Spell {
                        id,
                        name: b.str("name", &b.id),
                        school: b.str("school", "tech"),
                        glyph: b.str("glyph", ""),
                        tier: b.int("tier", 1),
                        cost: b.int("cost", 0),
                        power: b.int("power", 100),
                        target,
                        kind: b.str("kind", "dmg"),
                        phys: b.flag("phys"),
                        hits: b.int("hits", 1),
                        status,
                        buff,
                        desc: b.str("desc", ""),
                    },
                );
            }
            "item" => {
                let use_ = b.get("use").map(|u| {
                    let (a, r) = u.split_once(' ').unwrap_or((u, ""));
                    (a.to_string(), r.trim().to_string())
                });
                let status = b.get("status").map(|s| pairs(s, 100, errs, &at)).and_then(|mut v| v.pop());
                self.items.insert(
                    id.clone(),
                    Item {
                        id,
                        name: b.str("name", &b.id),
                        kind: b.str("kind", "use"),
                        class: b.str("class", ""),
                        price: b.int("price", 0),
                        stats: stats8(errs),
                        use_,
                        element: b.str("element", ""),
                        status,
                        resist: list(b.get("resist").unwrap_or("")),
                        icon: b.str("icon", ""),
                        desc: b.str("desc", ""),
                    },
                );
            }
            "monster" => {
                let level = b.int("level", 1);
                let role = b.str("role", "normal");
                let boss = b.flag("boss");
                let mut stats = monster_stats(level, &role, boss);
                for (i, k) in ["hp", "atk", "def", "mag", "res", "spd", "xp", "gold"].iter().enumerate() {
                    if let Some(v) = b.get(k) {
                        match v.parse() {
                            Ok(n) => stats[i] = n,
                            Err(_) => errs.push(format!("{at}: {k} = {v}: not a number")),
                        }
                    }
                }
                self.monsters.insert(
                    id.clone(),
                    Monster {
                        id: id.clone(),
                        name: b.str("name", &b.id),
                        sprite: b.str("sprite", &format!("mon.{id}")),
                        level,
                        role,
                        family: b.str("family", "beast"),
                        weak: list(b.get("weak").unwrap_or("")),
                        resist: list(b.get("resist").unwrap_or("")),
                        immune: list(b.get("immune").unwrap_or("")),
                        skills: pairs(b.get("skills").unwrap_or(""), 1, errs, &at),
                        drops: pairs(b.get("drops").unwrap_or(""), 10, errs, &at),
                        steal: b.get("steal").map(|s| s.to_string()),
                        boss,
                        stats,
                        desc: b.str("desc", ""),
                    },
                );
            }
            "npc" => {
                let n = Npc {
                    id: id.clone(),
                    name: b.str("name", &b.id),
                    sprite: b.str("sprite", "char.villager"),
                    face: b.str("face", ""),
                    wander: b.get("move") == Some("wander"),
                    white: b.int("white", 0) != 0,
                    size: b.get("size").and_then(|s| s.parse().ok()).unwrap_or(0.0),
                    asleep: b.get("move") == Some("asleep"),
                    script: script(errs),
                };
                self.npcs.insert(id, n);
            }
            "script" => {
                if let Some(s) = script(errs) {
                    self.scripts.insert(id, s);
                } else if b.raw_named("script").is_none() {
                    errs.push(format!("{at}: no `script:` section"));
                }
            }
            "quest" => {
                let mut q = Quest { id: id.clone(), name: b.str("name", &b.id), kind: b.str("kind", "side"), region: b.str("region", ""), level: b.int("level", 1), stages: Vec::new(), past: b.str("past", "") };
                for (k, v) in &b.props {
                    if let Some(n) = k.strip_prefix("stage ") {
                        match n.trim().parse() {
                            Ok(n) => q.stages.push((n, v.to_string())),
                            Err(_) => errs.push(format!("{at}: {k}: the stage must be a number")),
                        }
                    }
                }
                q.stages.sort();
                self.quests.insert(id, q);
            }
            "chat" => {
                let cond = b.get("when").and_then(|c| parse_cond(c).map_err(|e| errs.push(format!("{at}: when = {c}: {e}"))).ok());
                match script(errs) {
                    Some(s) => {
                        self.chats.insert(id.clone(), Chat { id, place: b.str("where", "road"), cond, script: s });
                    }
                    None => errs.push(format!("{at}: no `script:` section")),
                }
            }
            "bark" => {
                let cond = b.get("when").and_then(|c| parse_cond(c).map_err(|e| errs.push(format!("{at}: when = {c}: {e}"))).ok());
                let lines: Vec<String> = b.raw_named("script").map(|l| l.iter().map(|(_, t)| t.trim().to_string()).filter(|t| !t.is_empty() && !t.starts_with('#')).collect()).unwrap_or_default();
                if lines.is_empty() {
                    errs.push(format!("{at}: no lines under `script:`"));
                }
                let way = b.str("how", "");
                let once = b.get("once").map(|s| s.to_string());
                self.barks.push(Rc::new(Bark { id, who: list(b.get("who").unwrap_or("folk")), with: list(b.get("with").unwrap_or("")), at: list(b.get("where").unwrap_or("")), cond, near: way == "near", talk: way == "talk", once, quest: quest_stage(b.get("quest"), errs, &at), lines }));
            }
            "secret" => {
                let cond = b.get("when").and_then(|c| parse_cond(c).map_err(|e| errs.push(format!("{at}: when = {c}: {e}"))).ok());
                let xy: Vec<i32> = b.get("at").unwrap_or("").split(',').filter_map(|x| x.trim().parse().ok()).collect();
                let item = list(b.get("gives").unwrap_or(""));
                if xy.len() != 2 {
                    errs.push(format!("{at}: at = x,y"));
                    return;
                }
                let s = Secret { id: id.clone(), map: b.str("map", ""), at: (xy[0], xy[1]), cond, item: item.first().cloned().unwrap_or_default(), n: item.get(1).and_then(|n| n.parse().ok()).unwrap_or(1), quest: quest_stage(b.get("quest"), errs, &at), text: b.str("text", "You found something.") };
                self.secrets.insert(id, s);
            }
            "fish" => {
                let size: Vec<i32> = list(b.get("size").unwrap_or("")).iter().filter_map(|x| x.parse().ok()).collect();
                if size.len() != 2 || size[0] >= size[1] {
                    errs.push(format!("{at}: size = smallest largest"));
                    return;
                }
                let when = b.get("when").and_then(|c| parse_cond(c).map_err(|e| errs.push(format!("{at}: when = {c}: {e}"))).ok());
                let f = Fish { id: id.clone(), name: b.str("name", &b.id), waters: list(b.get("waters").unwrap_or("river")), size: (size[0], size[1]), fight: b.int("fight", 1), often: b.int("often", 10), when, desc: b.str("desc", "") };
                // What is caught can be eaten or sold.
                let use_ = b.get("heal").map(|n| ("heal".to_string(), n.to_string()));
                self.items.insert(format!("fish_{id}"), Item { id: format!("fish_{id}"), name: f.name.clone(), kind: if use_.is_some() { "use" } else { "loot" }.into(), price: b.int("price", 10), use_, icon: "icon.fish".into(), desc: b.str("desc", ""), ..Default::default() });
                self.fish.insert(id, f);
            }
            "recipe" => {
                // One for each thing that can be made of the same.
                let heat: Vec<i32> = list(b.get("heat").unwrap_or("4 6")).iter().filter_map(|x| x.parse().ok()).collect();
                let r = Recipe { craft: b.str("craft", ""), need: pairs(b.get("need").unwrap_or(""), 1, errs, &at), skill: b.int("skill", 0), heat: (heat.first().copied().unwrap_or(4), heat.get(1).copied().unwrap_or(6)), temper: b.str("temper", "steady"), turns: b.int("turns", 8), pan: b.get("pan").is_some(), hint: b.str("hint", ""), ..Default::default() };
                for make in list(b.get("make").unwrap_or(&b.id)) {
                    let id = format!("{id}.{make}");
                    self.recipes.insert(id.clone(), Recipe { id, make, ..r.clone() });
                }
            }
            "stock" => {
                let l = |k: &str| list(b.get(k).unwrap_or(""));
                self.stock.push(Stock { at: at.clone(), beside: l("beside"), shops: l("shops"), monsters: l("monsters"), items: pairs(b.get("items").unwrap_or(""), 100, errs, &at) });
            }
            "work" => {
                self.works.insert(id, crate::work::Work::parse(b, errs));
            }
            "gambler" => {
                self.gamblers.insert(id.clone(), Gambler { id, name: b.str("name", &b.id), face: b.str("face", ""), max: b.int("max", 50), bluff: b.int("bluff", 20), tell: b.int("tell", 60), hello: b.str("hello", ""), good: b.str("good", ""), bad: b.str("bad", ""), win: b.str("win", ""), lose: b.str("lose", "") });
            }
            "more" => self.more.push((b.at(), b.id.clone(), b.props.iter().map(|(k, v)| (k.to_string(), v.to_string())).collect())),
            "piece" | "house" | "letter" | "page" => self.lore.read(b, errs),
            "heart" => {
                self.hearts.insert(id, Rc::new(crate::game::heart::HeartDef::read(b, errs)));
            }
            "habit" => self.habits.push(crate::game::pocket::Habit::read(b)),
            "coffer" => self.coffers.push(crate::game::lock::Stock::read(b)),
            "shop" => {
                self.shops.insert(id.clone(), Shop { id, name: b.str("name", "Shop"), items: list(b.get("items").unwrap_or("")) });
            }
            "encounters" => {
                let mut e = Encounters { id: id.clone(), rate: b.int("rate", 80), groups: Vec::new() };
                for g in b.all("group") {
                    let w = list(g);
                    match w.first().and_then(|x| x.parse().ok()) {
                        Some(weight) if w.len() > 1 && w.len() <= 7 => e.groups.push((weight, w[1..].to_vec())),
                        _ => errs.push(format!("{at}: group = {g}: expected `weight monster [monster ...]` (at most six)")),
                    }
                }
                self.encounters.insert(id, e);
            }
            "map" => {
                let m = parse_map(b, errs);
                self.maps.insert(id, m);
            }
            "template" => {
                let m = parse_map(b, errs);
                self.templates.insert(id, m);
            }
            "dungeon" => {
                let two = |k: &str| {
                    let w = list(b.get(k).unwrap_or(""));
                    (w.first().cloned(), w.get(1).cloned())
                };
                let size = two("size");
                let link = |k: &str| match two(k) {
                    (Some(a), Some(b)) => Some((a, b)),
                    _ => None,
                };
                let mut d = DungeonDef {
                    id: id.clone(),
                    name: b.str("name", &b.id),
                    theme: b.str("theme", "cave"),
                    gen: b.str("gen", "rooms"),
                    floors: b.int("floors", 1),
                    size: (size.0.and_then(|x| x.parse().ok()).unwrap_or(2), size.1.and_then(|x| x.parse().ok()).unwrap_or(2)),
                    level: b.int("level", 1),
                    enc: b.get("encounters").filter(|e| *e != "-").map(|s| s.to_string()),
                    seed: b.int("seed", 1) as u32,
                    dark: b.int("dark", 1),
                    wet: b.int("wet", 0),
                    verso: b.get("side") == Some("verso"),
                    world: b.get("world").map(|s| s.to_string()),
                    up: link("up"),
                    down: link("down"),
                    ents: Vec::new(),
                    more: Vec::new(),
                    tiles: Vec::new(),
                    at: at.clone(),
                };
                let mut sym = b'a';
                for (k, v) in &b.props {
                    if let Some(n) = k.strip_prefix('f').and_then(|n| n.parse::<i32>().ok()) {
                        // Things on generated floors get private symbols.
                        match parse_ent(sym as char, v) {
                            Ok(e) => d.ents.push((n, e)),
                            Err(e) => errs.push(format!("{at}: {k} = {v}: {e}")),
                        }
                        sym = if sym == b'z' { b'a' } else { sym + 1 };
                    }
                }
                self.dungeons.insert(id, d);
            }
            "place" => {
                let two = |k: &str, errs: &mut Vec<String>| {
                    let w = list(b.get(k).unwrap_or(""));
                    match (w.first().and_then(|x| x.parse().ok()), w.get(1).and_then(|x| x.parse().ok())) {
                        (Some(a), Some(b)) => (a, b),
                        _ => {
                            errs.push(format!("{at}: {k} needs two numbers"));
                            (0, 0)
                        }
                    }
                };
                let cond = b.get("if").and_then(|c| match parse_cond(c) {
                    Ok(c) => Some(c),
                    Err(e) => {
                        errs.push(format!("{at}: if: {e}"));
                        None
                    }
                });
                let p = Place {
                    id: id.clone(),
                    name: b.str("name", &b.id),
                    world: b.str("world", "recto"),
                    page: two("page", errs),
                    at: if b.get("at").is_some() { two("at", errs) } else { (8, 7) },
                    map: b.str("map", ""),
                    entry: b.str("entry", "A"),
                    icon: b.str("icon", "town"),
                    cond,
                    roads: list(b.get("road").unwrap_or("")),
                };
                self.places.insert(id, p);
            }
            "world" => {
                let mut w = WorldDef { id: id.clone(), name: b.str("name", &b.id), verso: b.get("side") == Some("verso"), seed: b.int("seed", 1) as u32, like: b.get("like").map(|s| s.to_string()), ..Default::default() };
                for (k, v) in &b.props {
                    if let Some(c) = k.strip_prefix("enc ").and_then(|c| c.chars().next()) {
                        w.enc.insert(c, v.to_string());
                    }
                }
                if let Some(rows) = b.raw_named("grid") {
                    // A page is two characters, its land and its zone: `pa pa fb ~~`.
                    for (n, r) in rows.iter().filter(|(_, r)| !r.trim().is_empty() && !r.trim_start().starts_with('#')) {
                        let cells: Vec<Vec<char>> = r.split_whitespace().map(|c| c.chars().collect()).collect();
                        if cells.iter().any(|c| c.len() != 2) {
                            errs.push(format!("{}:{n}: a page of the atlas is two characters, land and zone", b.file));
                        }
                        w.atlas.push(cells.iter().map(|c| c[0]).collect());
                        w.zones.push(cells.iter().map(|c| c.get(1).copied().unwrap_or('~')).collect());
                    }
                }
                self.worlds.insert(id, w);
            }
            "theme" => {
                let mut t = Theme { id: id.clone(), sky: b.str("sky", ""), ground: b.str("ground_bg", ""), ..Default::default() };
                for (k, v) in &b.props {
                    if matches!(*k, "sky" | "ground_bg") {
                        continue;
                    }
                    match TILE_NAMES.iter().find(|(_, n)| n == k) {
                        Some((c, _)) => {
                            t.tiles.insert(*c, list(v));
                        }
                        None => errs.push(format!("{at}: {k}: no such tile name")),
                    }
                }
                self.themes.insert(id, t);
            }
            other => errs.push(format!("{at}: unknown kind of block {other:?}")),
        }
    }
}

/// The tile characters of a map and the names themes call them by.
pub const TILE_NAMES: [(char, &str); 42] = [
    ('.', "ground"),
    (',', "detail"),
    (':', "road"),
    ('=', "bridge"),
    ('#', "wall"),
    ('^', "peak"),
    ('t', "tree"),
    ('y', "bush"),
    ('~', "water"),
    ('-', "shallows"),
    ('"', "grass"),
    ('o', "boulder"),
    ('_', "floor"),
    ('+', "door"),
    ('|', "pillar"),
    ('*', "flowers"),
    ('%', "blank"),
    ('<', "up"),
    ('>', "down"),
    ('w', "well"),
    ('s', "sign"),
    ('b', "bed"),
    ('c', "counter"),
    ('h', "hearth"),
    ('k', "shelf"),
    ('m', "table"),
    ('q', "stool"),
    ('u', "barrel"),
    ('v', "window"),
    ('l', "lamp"),
    ('g', "grave"),
    ('a', "altar"),
    ('i', "statue"),
    ('f', "fence"),
    ('r', "roof"),
    ('d', "cave"),
    ('x', "crate"),
    ('p', "pot"),
    ('j', "jars"),
    ('n', "anvil"),
    ('z', "rubble"),
    (' ', "void"),
];

/// Can one walk on this tile? (`~` is for boats.)
pub fn walkable(ch: char) -> bool {
    matches!(ch, '.' | ',' | ':' | '=' | '"' | '_' | '+' | '*' | '-' | '<' | '>' | 'd' | 'q')
}
