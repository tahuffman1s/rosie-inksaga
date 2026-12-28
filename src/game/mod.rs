//! The game: it takes what the player does and paints a picture. It knows nothing of the
//! device, so the panel, the simulator and the tests all drive the same thing.

pub mod blot;
mod book;
pub mod diorama;
mod fish;
pub mod home;
mod home_store;
#[cfg(test)]
mod tests_home;
pub mod life;
pub mod look;
mod trace;
pub mod turn;
#[cfg(test)]
mod tests;
#[cfg(test)]
mod tests_cal;
#[cfg(test)]
mod tests_intro;
#[cfg(test)]
mod tests_intro2;
#[cfg(test)]
mod tests_opening;
#[cfg(test)]
mod tests_content;
#[cfg(test)]
mod tests_fall;
#[cfg(test)]
mod tests_lock;
#[cfg(test)]
mod tests_crime;
#[cfg(test)]
mod tests_craft;
#[cfg(test)]
mod tests_meet;
#[cfg(test)]
mod tests_engine;
mod crime;
mod craft;
mod craft_cook;
mod craft_enchant;
mod craft_smith;
mod fight;
pub mod folk;
pub mod heart;
#[cfg(test)]
mod tests_heart;
mod intro;
mod jobs;
pub mod lock;
mod made;
pub mod pocket;
mod paper;
pub mod prop;
pub mod scene;
#[cfg(test)]
mod tests_coast;
#[cfg(test)]
mod tests_jobs;
#[cfg(test)]
mod tests_perf;
#[cfg(test)]
mod tests_pale;
pub mod sky;
mod night;
#[cfg(test)]
mod tests_night;
#[cfg(test)]
mod tests_wood;
#[cfg(test)]
mod tests_show;
mod map;
mod menu;
pub mod stage;

use crate::db::{Db, EntKind};
use crate::gfx::{self, rect, Blit, Sprite, Sprites};
use crate::script::{Block, Stmt, Vars, Vm};
use crate::state::{moon_phase, Save};
use crate::world::{self, Ent, Map, PAGE_H, PAGE_W};
use rosie_app::rosie_platform::Rect;
use diorama::{Cam, Cell, Land, Prop, Run, Shape, Stands, Trim};
use turn::Way;
use stage::{Act, Actor, On, Stage};
use rosie_app::rosie_ui::canvas::Canvas;
use crate::letters::Text;
use rosie_app::rosie_ui::text::Align;
use std::collections::VecDeque;
use std::path::PathBuf;
use std::rc::Rc;

pub const W: i32 = 825;
pub const H: i32 = 1200;
pub const VIEW: Rect = Rect::new(4, 4, 816, 760);
/// The view when the panel is folded away.
pub const TALL: Rect = Rect::new(4, 4, 816, 1190);
pub const PANEL: Rect = Rect::new(4, 770, 816, 424);

#[derive(Clone, Debug, PartialEq)]
pub enum Input {
    Tap(i32, i32),
    /// A finished stroke that was not a tap.
    Stroke(Vec<(i32, i32)>),
    /// The finger moved from one point to the next (ink follows it).
    Ink((i32, i32), (i32, i32)),
    Forward,
    Back,
    /// Time passed.
    Tick,
    /// The reader was turned over.
    Flipped,
}

/// How much of the picture changed, for the panel.
#[derive(Clone, Copy, Debug, PartialEq, Eq, PartialOrd, Ord)]
pub enum Dirty {
    None,
    /// A little, and more will follow at once (walking, ink).
    Quick,
    Some,
    Screen,
    /// Clean the whole panel.
    Full,
}

pub(crate) enum Mode {
    Title,
    Field,
    Say { name: String, face: Option<String>, pages: Vec<String>, page: usize },
    Choice { labels: Vec<String>, bodies: Vec<Block> },
    Fight(Box<fight::Fight>),
    Menu(Box<menu::Menu>),
    Shop(Box<menu::ShopUi>),
    Inn { price: i32 },
    Blot(Box<blot::Blot>),
    Fish(Box<fish::Fishing>),
    Deed(Box<crime::Deed>),
    Lock(Box<lock::Lock>),
    Pocket(Box<pocket::Pocket>),
    Craft(Box<craft::Craft>),
    Board(Box<jobs::Board>),
    Home(Box<home::Ui>),
    Gift(Box<heart::Gift>),
    Scene(Box<scene::Scene>),
    /// A symbol is traced with somebody looking on.
    Trace(Box<intro::Practice>),
    /// What happened before, when a save is opened.
    Recap,
    Card { a: String, b: String },
    Thin { map: String, to: String },
    Namer { hero: String, name: String, maker: Option<Box<look::Maker>> },
    Maker(Box<look::Maker>),
    GameOver,
    Ending { n: i32, page: usize },
    /// The three saves: to go on with one, or (`new`) to begin where one is. `ask`: the
    /// one that would be lost, tapped once.
    /// `plus`: to begin again with what was won in a finished one.
    Slots { new: bool, plus: bool, ask: Option<usize> },
}

pub struct Game {
    pub db: Rc<Db>,
    pub sprites: Rc<Sprites>,
    /// The sprites as they are drawn, without the leader's own look.
    plain: Rc<Sprites>,
    pub save: Save,
    pub canvas: Canvas,
    pub text: Text,
    pub(crate) map: Map,
    pub(crate) mode: Mode,
    vm: Option<Vm>,
    /// The game as it was before the script that runs: what is written down if one leaves in
    /// the middle of it, as a script cannot be gone on with from a save.
    before: Option<Box<Save>>,
    pending: VecDeque<Stmt>,
    notes: Vec<String>,
    path: VecDeque<(i32, i32)>,
    /// What to do on arriving: talk to the thing at this tile.
    goal: Option<(i32, i32)>,
    /// One more step off the page after the walk, this way.
    onward: Option<(i32, i32)>,
    pub now_unix: i64,
    pub utc_offset: i32,
    pub screen: Screen,
    pub battery: Option<u8>,
    pub dirty: Dirty,
    pub(crate) hits: Vec<(Rect, u32)>,
    pub save_dir: Option<PathBuf>,
    pub quit: bool,
    toast: Option<(String, i32)>,
    quiet_steps: i32,
    page: (i32, i32),
    rand: std::cell::Cell<u64>,
    ink: Vec<((i32, i32), (i32, i32))>,
    /// The game is to be shown upside down (the Verso, with the reader turned).
    pub upside_down: bool,
    /// Every fight is won at once (the story walker).
    pub auto_win: bool,
    /// The next fight is this hero's alone.
    duel: Option<String>,
    /// The whole view is dark (a script's `fx dark`, until `fx light`).
    blackout: bool,
    /// The lamp should flare for a moment (lightning, a flash).
    pub flare: bool,
    /// Where the people who stroll began.
    homes: std::collections::HashMap<usize, (i32, i32)>,
    /// The time the picture is for (ms; the device lends its own).
    pub now_ms: u64,
    /// What moves in the picture.
    pub(crate) stage: Stage,
    /// Nothing moves by itself (the player is away, or wants it so).
    pub asleep: bool,
    /// Who is on the way from one tile to the next: the leader (`None`), or a thing of
    /// the map by its number. Where from, since when, and how long it takes.
    /// What the scenes of a tale have made of this place.
    pub(crate) staged: scene::Staged,
    slides: std::collections::HashMap<Option<usize>, ((i32, i32), u64, u64)>,
    strolled: u64,
    /// Sprites made of others.
    pub(crate) made: std::cell::RefCell<made::Made>,
    /// The worlds as they were made, without what a tale has changed in them.
    worlds: std::collections::HashMap<String, Map>,
    /// What stands on the page that is shown, and which page and hour that is.
    land: (String, Land),
    /// Thousandths of a second of the game's time that are not a second yet.
    part: u64,
    /// When this place was entered, and when the gold was last another sum.
    arrived: u64,
    purse: (i32, u64),
    /// The face that speaks does so until then.
    talks: u64,
    /// The bars that were shown: whose, how full (columns) they were and are, since when.
    bars: std::collections::HashMap<String, (i32, i32, u64)>,
    /// A quest has moved on since the quests were last looked at.
    news: bool,
    /// Which of the three saves is played.
    pub slot: usize,
    /// Which way the people of the map look (as `Save::dir`), where not to the front.
    facing: std::collections::HashMap<usize, u8>,
    guide: Rc<crate::guide::Guide>,
    /// What the guide said last, and what it was asked.
    lead: Option<(String, Option<Lead>)>,
    /// Leave the landscape out of the picture: for the walker of the tests, who reads only
    /// the panel (every page is drawn by a test of its own).
    pub blind: bool,
    /// What the diorama that is kept shows.
    dio_key: String,
    /// For pictures and tests: this hour and this weather.
    pub forced: Option<(i32, sky::Weather)>,
    /// The party has pitched a tent: time to talk.
    pub(crate) camped: bool,
    /// The picture that is painted has the tall view.
    tall: bool,
    /// The words over the view, as they were made.
    signs: std::collections::HashMap<String, Rc<Sprite>>,
    /// The talk of the street.
    pub(crate) life: life::Life,
    /// What was said last: by whom, their face, and the words.
    said: (String, Option<String>, String),
    /// What the law knows, and what it is doing about it.
    pub(crate) crimes: crime::Crimes,
    /// Who is asleep, and where (night.rs).
    pub(crate) night: night::Night,
    /// The buttons at the corner of the view, as they were painted.
    corner: (bool, bool, Option<&'static str>),
}

/// Where the main quest goes on.
#[derive(Clone, Debug, Default)]
pub struct Lead {
    /// The tile of this map to go to.
    pub at: Option<(i32, i32)>,
    /// It is the one who is wanted, and not the way there.
    pub here: bool,
    /// Go off the edge of the map.
    pub edge: bool,
    /// The place on the world map, and its name.
    pub place: Option<String>,
    /// The name of the map where it goes on.
    pub name: String,
}

pub(crate) struct Env<'a> {
    pub save: &'a Save,
    pub db: &'a Db,
    /// The game's time, in seconds (`Game::time`).
    pub time: i64,
    pub verso: bool,
    pub weather: sky::Weather,
    pub outdoors: bool,
    pub forced: Option<i32>,
    pub battery: Option<u8>,
    pub rand: &'a std::cell::Cell<u64>,
}

impl Env<'_> {
    pub fn hour(&self) -> i32 {
        if let Some(h) = self.forced {
            return h;
        }
        let t = self.time;
        (t.rem_euclid(86_400) / 3600) as i32
    }
    pub fn minute(&self) -> i32 {
        let t = self.time;
        (t.rem_euclid(3600) / 60) as i32
    }
    pub fn moon(&self) -> i32 {
        moon_phase(self.time)
    }
}

impl Vars for Env<'_> {
    fn var(&self, name: &str) -> i32 {
        let hour = self.hour();
        match name {
            "gold" => self.save.gold,
            "level" => self.save.lead_level(),
            "moon" => self.moon(),
            "fullmoon" => (self.moon() == 4) as i32,
            "newmoon" => (self.moon() == 0) as i32,
            "hour" => hour,
            "night" => !(6..20).contains(&hour) as i32,
            "day" => (6..20).contains(&hour) as i32,
            "verso" => self.verso as i32,
            "rain" => (self.weather == sky::Weather::Rain) as i32,
            "snowing" => (self.weather == sky::Weather::Snow) as i32,
            "foggy" => (self.weather == sky::Weather::Fog) as i32,
            "outdoors" => self.outdoors as i32,
            "battery" => self.battery.map_or(100, |b| b as i32),
            "party_size" => self.save.party.len() as i32,
            "steps" => self.save.steps as i32,
            "hurt" => self.save.active().iter().any(|h| h.hp > 0 && h.hp < 15 + h.level * 3) as i32,
            "again" => self.save.plus,
            "fish_kinds" => self.save.fish.len() as i32,
            "blot_won" => self.save.blot.0,
            "glyphs" => self.save.heroes.iter().map(|h| h.spells.len() as i32).sum(),
            "bounties" => self.save.var("gld_bounties"),
            "rand" => {
                let mut x = self.rand.get();
                x ^= x << 13;
                x ^= x >> 7;
                x ^= x << 17;
                self.rand.set(x);
                ((x >> 16) % 100) as i32
            }
            _ => {
                if let Some(item) = name.strip_prefix("has.") {
                    // One with a spell on it is one all the same.
                    let made = format!("{item}~");
                    self.save.count(item) + self.save.items.range(made.clone()..).take_while(|i| i.0.starts_with(&made)).map(|i| *i.1).sum::<i32>()
                } else if let Some(id) = name.strip_prefix("party.") {
                    self.save.party.iter().any(|p| p == id) as i32
                } else if let Some(v) = name.strip_prefix("heart.") {
                    heart::var(self.save, self.db, v)
                } else {
                    self.save.var(name)
                }
            }
        }
    }
}

/// Where on their tile people stand (from its back), and how large they are.
const FOOT: f32 = 0.8;
const PERSON: f32 = 1.12;
/// How high the wall of a house is (tiles).
const WALL: f32 = 1.35;
/// How far from its back the ridge of a roof is.
const RIDGE: f32 = 0.42;

/// The height of a roof `long` tiles deep, `t` (0..1) of the way from its back eave.
fn roof(t: f32, long: f32) -> f32 {
    let rise = (long * 0.45).clamp(0.6, 1.7);
    let t = t.clamp(0.0, 1.0);
    WALL + rise * if t < RIDGE { t / RIDGE } else { (1.0 - t) / (1.0 - RIDGE) }
}

/// Tiles whose picture stands upright, and how large it is.
fn tall(ch: char) -> Option<f32> {
    Some(match ch {
        't' => 1.6,
        '^' => 1.9,
        '|' | 'l' | 'i' => 1.4,
        'w' | 'a' | 'k' | 'h' => 1.15,
        'y' | 'o' | 's' | 'b' | 'c' | 'm' | 'u' | 'x' | 'p' | 'j' | 'g' | 'f' | 'n' | 'z' | 'q' => 1.0,
        _ => return None,
    })
}

/// A window with light behind it: its panes are white.
fn lit_window(s: &Sprite) -> Rc<Sprite> {
    let mut out = s.clone();
    let bars = |i: usize| matches!(s.px[i], 7..=9 | 12);
    let barred = (4 * s.w as usize..11 * s.w as usize).any(|i| (5..11).contains(&(i as i32 % s.w)) && bars(i));
    for (i, p) in out.px.iter_mut().enumerate() {
        let (x, y) = (i as i32 % s.w, i as i32 / s.w);
        // What is within the frame and is not a bar of it.
        if (4..=11).contains(&x) && (4..=10).contains(&y) && *p != gfx::CLEAR {
            *p = if bars(i) || (!barred && (x == 8 || y == 7)) { 6 } else { 15 };
        }
    }
    Rc::new(out)
}

/// A grey that is none of the sixteen.
const CUT: u8 = 123;
fn corner(r: Rect, (x, y): (i32, i32)) -> bool {
    (x < 6 || x >= r.w as i32 - 6) && (y < 6 || y >= r.h as i32 - 6)
}

/// A picture put on the map by a scene (`scene put`, `prop`): one walks through it.
pub(crate) fn airy(k: &EntKind) -> bool {
    matches!(k, EntKind::Thing(t) if t.starts_with(':'))
}

/// A sprite that was drawn with its ground: without it.
fn cut_out(s: &Rc<Sprite>, ground: &Rc<Sprite>) -> Rc<Sprite> {
    if s.px.contains(&gfx::CLEAR) || s.px.len() != ground.px.len() {
        return s.clone();
    }
    // From the edges inwards, as far as it is as light as the ground is.
    let low = ground.px.iter().copied().filter(|p| *p != gfx::CLEAR).min().unwrap_or(0).max(8);
    let (w, h) = (s.w, s.h);
    let mut px = s.px.clone();
    let mut todo: Vec<(i32, i32)> = (0..w).map(|x| (x, 0)).chain((0..h).flat_map(|y| [(0, y), (w - 1, y)])).collect();
    while let Some((x, y)) = todo.pop() {
        if x < 0 || y < 0 || x >= w || y >= h || px[(y * w + x) as usize] == gfx::CLEAR || px[(y * w + x) as usize] < low {
            continue;
        }
        px[(y * w + x) as usize] = gfx::CLEAR;
        todo.extend([(x + 1, y), (x - 1, y), (x, y + 1), (x, y - 1)]);
    }
    Rc::new(Sprite { w, h, px })
}

/// What can be learned by doing it: id, name, and what it is good for.
pub const SKILLS: [(&str, &str, &str); 7] = [
    ("magic", "Magic", "More time to draw a symbol, and more of it is shown."),
    ("fishing", "Fishing", "Larger fish, and a stronger line."),
    ("cooking", "Cooking", "Harder dishes, and better ones."),
    ("smithing", "Smithing", "Better metal, and finer work."),
    ("enchanting", "Enchanting", "Stronger enchantments."),
    ("locks", "Lockpicking", "Slower tumblers, and picks that last."),
    ("hands", "Light Fingers", "Pockets and shelves, and nobody the wiser."),
];

pub fn skill_name(id: &str) -> &'static str {
    SKILLS.iter().find(|s| s.0 == id).map_or("", |s| s.1)
}

/// How the picture gets to the panel, for the page of options (`main.rs` fills it in).
#[derive(Clone, Debug, Default)]
pub struct Screen {
    /// What moves is sent in this way now: `Direct`, `Fast` or `A2`. Empty: nothing yet.
    pub way: &'static str,
    /// The display drives a little further what the quick modes left short.
    pub top_up: bool,
    /// Pictures sent since the game was opened: direct, and in another way.
    pub direct: u32,
    pub other: u32,
    /// How often the panel had no room, and how often it failed.
    pub busy: u32,
    pub failed: u32,
    /// Degrees, where the panel says.
    pub warmth: Option<i32>,
}

/// How many games can be kept.
pub const SLOTS: usize = 3;

/// The time of day as the player wants it told.
pub fn clock(hour: i32, minute: i32, h24: bool) -> String {
    if h24 {
        format!("{hour}:{minute:02}")
    } else {
        format!("{}:{minute:02} {}", (hour + 11) % 12 + 1, if hour < 12 { "AM" } else { "PM" })
    }
}

/// Which way one looks who looks that way (as `Save::dir`).
fn facing(dx: i32, dy: i32) -> u8 {
    if dx.abs() > dy.abs() {
        if dx < 0 { 2 } else { 3 }
    } else if dy < 0 {
        1
    } else {
        0
    }
}

/// The sprite of that side, and whether it is mirrored.
fn side_of(dir: u8) -> (&'static str, bool) {
    match dir {
        1 => ("u", false),
        2 => ("l", false),
        3 => ("l", true),
        _ => ("d", false),
    }
}

/// How long a face speaks for a page of talk (ms).
fn talk_ms(text: &str) -> u64 {
    (text.chars().count() as u64 * 38).clamp(500, 4500)
}

/// Put a save where the last one is, which is kept beside it should this one ever be spoilt.
fn put_save(p: &std::path::Path, text: &str) -> bool {
    let (tmp, bak) = (p.with_extension("tmp"), p.with_extension("bak"));
    if let Some(dir) = p.parent() {
        let _ = std::fs::create_dir_all(dir);
    }
    if std::fs::write(&tmp, text).is_err() {
        // (Half of a save is none.)
        let _ = std::fs::remove_file(&tmp);
        return false;
    }
    let _ = std::fs::rename(p, &bak);
    std::fs::rename(&tmp, p).is_ok()
}

fn hash(x: i32, y: i32) -> u32 {
    let mut h = (x as u32).wrapping_mul(0x9E37_79B1) ^ (y as u32).wrapping_mul(0x85EB_CA77);
    h ^= h >> 13;
    h = h.wrapping_mul(0xC2B2_AE3D);
    h ^ (h >> 16)
}

/// Break `text` into boxes of at most `lines` lines.
pub(crate) fn paginate(t: &mut Text, text: &str, style: &rosie_app::rosie_ui::theme::TextStyle, width: u32, lines: usize) -> Vec<String> {
    let mut pages = Vec::new();
    for para in text.split('\n') {
        let words: Vec<&str> = para.split_whitespace().collect();
        let mut start = 0;
        while start < words.len() {
            // The most words that fit: try all of it, then halve the way down.
            let fits = |t: &mut Text, n: usize| t.measure_lines(&words[start..start + n].join(" "), style, Some(width), None).2 <= lines;
            let mut n = words.len() - start;
            if !fits(t, n) {
                let (mut lo, mut hi) = (1, n);
                while lo < hi {
                    let mid = (lo + hi + 1) / 2;
                    if fits(t, mid) {
                        lo = mid;
                    } else {
                        hi = mid - 1;
                    }
                }
                n = lo;
            }
            pages.push(words[start..start + n].join(" "));
            start += n;
        }
    }
    if pages.is_empty() {
        pages.push(String::new());
    }
    pages
}

impl Game {
    pub fn new(db: Rc<Db>, sprites: Rc<Sprites>, save_dir: Option<PathBuf>) -> Game {
        let mut g = Game {
            db,
            plain: sprites.clone(),
            sprites,
            save: Save::default(),
            canvas: Canvas::new(W as u32, H as u32),
            text: Text::new(),
            map: Map::default(),
            mode: Mode::Title,
            vm: None,
            before: None,
            pending: VecDeque::new(),
            notes: Vec::new(),
            path: VecDeque::new(),
            goal: None,
            onward: None,
            now_unix: 1_798_000_000,
            utc_offset: 0,
            battery: None,
            screen: Default::default(),
            dirty: Dirty::Full,
            hits: Vec::new(),
            save_dir,
            quit: false,
            toast: None,
            quiet_steps: 8,
            page: (0, 0),
            rand: std::cell::Cell::new(0x2545_F491_4F6C_DD1D),
            ink: Vec::new(),
            upside_down: false,
            auto_win: false,
            duel: None,
            blackout: false,
            flare: false,
            homes: std::collections::HashMap::new(),
            now_ms: 0,
            stage: Stage::default(),
            asleep: false,
            staged: Default::default(),
            slides: std::collections::HashMap::new(),
            strolled: 0,
            made: Default::default(),
            worlds: Default::default(),
            land: Default::default(),
            part: 0,
            arrived: 0,
            purse: (-1, 0),
            talks: 0,
            bars: std::collections::HashMap::new(),
            news: false,
            slot: 0,
            facing: std::collections::HashMap::new(),
            guide: Rc::default(),
            lead: None,
            blind: false,
            dio_key: String::new(),
            forced: None,
            camped: false,
            life: Default::default(),
            crimes: Default::default(),
            tall: false,
            signs: std::collections::HashMap::new(),
            said: Default::default(),
            corner: (false, false, None),
            night: Default::default(),
        };
        g.guide = Rc::new(crate::guide::Guide::new(&g.db));
        g.slot = g.last_slot().unwrap_or(0);
        // The title shows them as they were last.
        g.save.look = g.read_slot(g.slot).and_then(|s| s.look);
        g.dress();
        g.paint();
        g
    }

    pub(crate) fn env(&self) -> Env<'_> {
        Env { save: &self.save, db: &self.db, weather: self.weather(), outdoors: self.outdoors(), forced: self.forced.map(|f| f.0), time: self.time(), verso: self.map.verso, battery: self.battery, rand: &self.rand }
    }

    pub(crate) fn touch(&mut self, d: Dirty) {
        if d > self.dirty {
            self.dirty = d;
        }
    }

    pub fn in_field(&self) -> bool {
        matches!(self.mode, Mode::Field)
    }
    pub fn in_fight(&self) -> bool {
        matches!(self.mode, Mode::Fight(_))
    }
    /// Is a walk in progress, or a battle playing itself: does the game want time?
    pub fn wants_tick(&self) -> bool {
        (self.in_field() && (!self.path.is_empty() || self.onward.is_some())) || matches!(&self.mode, Mode::Fight(f) if f.playing(&self.save) || f.drawing()) || matches!(&self.mode, Mode::Menu(m) if m.sheet().is_some()) || matches!(&self.mode, Mode::Fish(f) if f.waits()) || matches!(&self.mode, Mode::Deed(m) if m.waits()) || matches!(&self.mode, Mode::Lock(m) if m.waits()) || matches!(&self.mode, Mode::Pocket(m) if m.waits()) || matches!(&self.mode, Mode::Craft(m) if m.waits()) || matches!(&self.mode, Mode::Board(m) if m.waits()) || matches!(self.mode, Mode::Trace(_) | Mode::Scene(_)) || self.toast.is_some()
    }
    /// How long a step, or a beat of a battle, takes (ms).
    pub fn beat_ms(&self) -> u64 {
        if self.in_field() {
            [230, 160, 110][(self.save.settings.stride.clamp(1, 3) - 1) as usize]
        } else {
            140
        }
    }
    /// Does something move from one moment to the next (a step, a blow, ink)?
    pub fn lively(&self) -> bool {
        self.wants_tick() || self.stage.quick(self.now_ms)
    }
    /// Is there anything that moves by itself, now and then?
    pub fn awake(&self) -> bool {
        !self.asleep && self.save.settings.motion
    }
    /// Does a moving finger leave ink (battles, rubbings)?
    pub fn wants_ink(&self) -> bool {
        self.in_fight() || self.in_field() || matches!(self.mode, Mode::Trace(_)) || matches!(&self.mode, Mode::Menu(m) if m.sheet().is_some()) || matches!(&self.mode, Mode::Craft(m) if m.sheet().is_some())
    }
    /// Is the party at a thin place, waiting for the reader to be turned?
    pub fn at_thin_place(&self) -> bool {
        matches!(self.mode, Mode::Thin { .. })
    }
    /// How dark it is where the party stands: 0 daylight .. 2 black.
    pub fn darkness(&self) -> i32 {
        if matches!(self.mode, Mode::Title) {
            0
        } else if self.blackout {
            2
        } else {
            self.map.dark
        }
    }
    pub fn map_id(&self) -> &str {
        &self.map.id
    }
    pub fn mode_name(&self) -> &'static str {
        match self.mode {
            Mode::Title => "title",
            Mode::Field => "field",
            Mode::Say { .. } => "say",
            Mode::Choice { .. } => "choice",
            Mode::Fight(_) => "fight",
            Mode::Menu(_) => "menu",
            Mode::Shop(_) => "shop",
            Mode::Inn { .. } => "inn",
            Mode::Blot(_) => "blot",
            Mode::Fish(_) => "fish",
            Mode::Deed(_) => "deed",
            Mode::Lock(_) => "lock",
            Mode::Pocket(_) => "pocket",
            Mode::Craft(_) => "craft",
            Mode::Board(_) => "board",
            Mode::Home(_) => "home",
            Mode::Gift(_) => "gift",
            Mode::Scene(_) => "scene",
            Mode::Trace(_) => "trace",
            Mode::Recap => "recap",
            Mode::Card { .. } => "card",
            Mode::Thin { .. } => "thin",
            Mode::Namer { .. } | Mode::Maker(_) => "namer",
            Mode::GameOver => "gameover",
            Mode::Ending { .. } => "ending",
            Mode::Slots { .. } => "slots",
        }
    }
    /// What is being said or asked, for tests and the bot.
    pub fn showing(&self) -> String {
        match &self.mode {
            Mode::Say { name, pages, page, .. } => format!("{name}: {}", pages[*page]),
            Mode::Choice { labels, .. } => labels.join(" | "),
            Mode::Card { a, b } => format!("{a} / {b}"),
            _ => String::new(),
        }
    }
    pub fn choices(&self) -> usize {
        match &self.mode {
            Mode::Choice { labels, .. } => labels.len(),
            _ => 0,
        }
    }

    // ------------------------------------------------------------ saving

    fn save_path(&self) -> Option<PathBuf> {
        self.slot_path(self.slot)
    }
    fn slot_path(&self, slot: usize) -> Option<PathBuf> {
        self.save_dir.as_ref().map(|d| d.join(["save.toml", "save2.toml", "save3.toml"][slot % SLOTS]))
    }
    /// The save written last.
    fn last_slot(&self) -> Option<usize> {
        (0..SLOTS).filter_map(|i| Some((self.written(i)?, i))).max().map(|(_, i)| i)
    }
    /// What is in a save; if it cannot be read, in the one before it (`.bak`).
    fn read_slot(&self, slot: usize) -> Option<Save> {
        let p = self.slot_path(slot)?;
        [p.clone(), p.with_extension("bak"), p.with_extension("tmp")].iter().find_map(|p| Save::from_text(&std::fs::read_to_string(p).ok()?))
    }
    pub fn has_save(&self) -> bool {
        self.written(self.slot).is_some()
    }
    /// When a slot was written last: the save, or what is left of it (see `read_slot`).
    fn written(&self, slot: usize) -> Option<std::time::SystemTime> {
        let p = self.slot_path(slot)?;
        [p.clone(), p.with_extension("bak"), p.with_extension("tmp")].iter().filter(|p| p.is_file()).filter_map(|p| std::fs::metadata(p).ok()?.modified().ok()).max()
    }
    /// Write the game down; in the middle of a script, as it was before it. Was it written?
    pub fn write_save(&mut self) -> bool {
        if matches!(self.mode, Mode::Title | Mode::GameOver | Mode::Slots { .. }) {
            return false;
        }
        let Some(p) = self.save_path() else { return false };
        self.save.saved_at = self.now_unix;
        let running = self.vm.is_some() || !self.pending.is_empty();
        let save = match self.before.as_deref_mut().filter(|_| running) {
            Some(b) => {
                (b.saved_at, b.play_s) = (self.save.saved_at, self.save.play_s);
                &*b
            }
            None => &self.save,
        };
        if save.map.is_empty() {
            return false;
        }
        let done = save.try_text().is_some_and(|text| put_save(&p, &text));
        if !done {
            self.toast = Some(("The game could not be saved.".into(), 12));
        }
        done
    }
    /// A script says that this moment is to be kept.
    fn save_here(&mut self) {
        if self.before.is_some() {
            self.before = Some(Box::new(self.save.clone()));
        }
        self.write_save();
    }
    /// Something begins that a script goes on with: remember how it was before.
    fn keep(&mut self) {
        if self.before.is_none() && self.vm.is_none() && self.pending.is_empty() {
            self.before = Some(Box::new(self.save.clone()));
        }
    }
    /// Where the leader stood when the script that runs began, and looked.
    pub(crate) fn began(&self) -> Option<(String, i32, i32, u8)> {
        self.before.as_ref().map(|b| (b.map.clone(), b.x, b.y, b.dir))
    }
    /// Nothing is left of the game that was played.
    fn forget(&mut self) {
        self.vm = None;
        self.before = None;
        self.pending.clear();
        self.notes.clear();
        self.path.clear();
        self.goal = None;
        self.onward = None;
        self.duel = None;
        self.blackout = false;
        self.camped = false;
        self.news = false;
        self.crimes = Default::default();
    }
    pub fn load_save(&mut self) -> bool {
        let Some(s) = self.read_slot(self.slot) else { return false };
        self.save = s;
        self.new_nights();
        self.crimes = Default::default();
        self.keep_hours();
        self.catch_up(true);
        self.dress();
        self.forget();
        let (map, x, y) = (self.save.map.clone(), self.save.x, self.save.y);
        let (x, y) = if self.load_map(&map) {
            self.firm_ground(x, y)
        } else {
            // A map that is no more: home.
            self.load_map("hlm_village");
            self.map.spot("A").map_or((0, 0), |p| self.firm_ground(p.0, p.1))
        };
        self.save.x = x;
        self.save.y = y;
        self.upside_down = self.map.verso && self.save.settings.turn_reader;
        self.page = (x.div_euclid(PAGE_W), y.div_euclid(PAGE_H));
        // After three hours one may have forgotten.
        let begun = self.save.var("q.mq00") > 0;
        self.mode = if begun && self.now_unix - self.save.saved_at > 3 * 3600 { Mode::Recap } else { Mode::Field };
        self.touch(Dirty::Full);
        true
    }

    /// New Game Plus: from the beginning, with what was won in the game of this slot.
    pub fn new_game_plus(&mut self) {
        if let Some(old) = self.read_slot(self.slot) {
            let s = old.begin_again(&self.db);
            self.begin(s);
        }
    }

    pub fn new_game(&mut self) {
        self.begin(Save { kind: crate::state::SAVE_KIND, ..Save::default() });
    }

    fn begin(&mut self, save: Save) {
        self.save = save;
        self.new_nights();
        self.crimes = Default::default();
        self.dress();
        self.forget();
        // The Blank, before the first page.
        self.map = Map::default();
        self.page = (0, 0);
        self.upside_down = false;
        self.hush();
        self.save.rng = (self.now_unix as u64) | 1;
        self.rand.set(self.save.rng.wrapping_mul(31) | 1);
        self.keep_hours();
        let db = self.db.clone();
        self.save.join(&db, "wren");
        self.mode = Mode::Field;
        match db.scripts.get("start") {
            Some(s) => self.run(s.clone()),
            None => self.say("", "There is no beginning yet."),
        }
        self.touch(Dirty::Full);
    }

    // ------------------------------------------------------------ maps

    /// This place, if one can stand there; else (the map is another than it was when the game
    /// was saved) the nearest from which there is a way out.
    fn firm_ground(&self, x: i32, y: i32) -> (i32, i32) {
        let m = &self.map;
        let sail = m.kind == "world" && self.save.var("has_ship") != 0;
        if m.inside(x, y) && (crate::db::walkable(m.tile(x, y)) || (sail && m.tile(x, y) == '~')) {
            return (x, y);
        }
        let gate = m.find('A').or_else(|| m.ents.iter().find(|e| matches!(e.kind, EntKind::Warp { .. })).map(|e| (e.x, e.y)));
        let reach = gate.map(|g| world::reach(m, g, false));
        let open = |all: bool| {
            (0..m.w * m.h)
                .filter(|i| crate::db::walkable(m.tiles[*i as usize]) && (all || reach.as_ref().is_some_and(|r| r[*i as usize])))
                .map(|i| (i % m.w, i / m.w))
                .min_by_key(|p| (p.0 - x).abs() + (p.1 - y).abs())
        };
        open(false).or_else(|| open(true)).unwrap_or((x, y))
    }

    fn load_map(&mut self, id: &str) -> bool {
        // (A world takes long to make, and one goes back to it from every town.)
        let made = if self.db.worlds.contains_key(id) { if self.worlds.contains_key(id) { self.worlds.get(id).cloned() } else { world::build(&self.db, id).inspect(|m| drop(self.worlds.insert(id.to_string(), m.clone()))) } } else { world::build(&self.db, id) };
        let Some(mut m) = made else { return false };
        for (map, x, y, ch) in &self.save.tiles {
            if map == id {
                m.set(*x, *y, *ch);
            }
        }
        self.map = m;
        self.strike();
        self.night_over();
        self.homes.clear();
        self.slides.clear();
        self.facing.clear();
        self.hush();
        self.save.map = id.to_string();
        self.arrived = self.now_ms.max(1);
        // What is not drawn on the maps: a strongbox, a notice board.
        for what in ["board", "coffer"] {
            if let Some((x, y)) = if what == "board" { self.board_spot() } else { self.coffer() }.filter(|p| !self.map.ents.iter().any(|e| (e.x, e.y) == *p && matches!(e.kind, EntKind::Thing(_)))) {
                self.map.ents.push(Ent { sym: '\u{E800}', x, y, kind: EntKind::Thing(what.into()), cond: None, nth: 0 });
            }
        }
        self.law_map();
        self.tidy_jobs();
        self.job_things();
        self.home_map();
        self.heart_map();
        self.night_map();
        true
    }

    /// Go to a map, at a symbol or "x,y". `@world` with a place's id goes to that place
    /// on its world.
    pub(crate) fn go(&mut self, map: &str, to: &str) {
        self.keep();
        let db = self.db.clone();
        let (map, at) = if map == "@world" {
            match db.places.get(to) {
                Some(p) => (p.world.clone(), Some(world::place_at(p))),
                None => return,
            }
        } else {
            (map.to_string(), None)
        };
        if !self.load_map(&map) {
            self.toast = Some((format!("({map} is missing)"), 6));
            return;
        }
        let (x, y) = at.or_else(|| self.map.spot(to)).unwrap_or((self.map.w / 2, self.map.h / 2));
        self.save.x = x;
        self.save.y = y;
        self.catch_up(false);
        self.page = (x.div_euclid(PAGE_W), y.div_euclid(PAGE_H));
        self.path.clear();
        self.goal = None;
        self.onward = None;
        self.quiet_steps = 6;
        self.upside_down = self.map.verso && self.save.settings.turn_reader;
        self.blackout = false;
        self.mark_page();
        // A place that is entered is found.
        if let Some(p) = db.places.values().find(|p| p.map == self.map.id) {
            if self.save.found.insert(p.id.clone()) {
                self.save.tell(format!("You came to {} for the first time.", p.name));
            }
        }
        self.touch(Dirty::Screen);
        if let Some(s) = self.map.enter.clone().filter(|_| !self.staged.visit).and_then(|s| db.scripts.get(&s).cloned()) {
            match &mut self.vm {
                Some(vm) => vm.enter(s),
                None => self.vm = Some(Vm::new(s)),
            }
        }
        if self.vm.is_none() {
            self.write_save();
        }
    }

    fn mark_page(&mut self) {
        if matches!(self.map.kind.as_str(), "world" | "dungeon" | "field") && !self.staged.visit {
            self.save.pages.insert(format!("{}:{}:{}", self.map.id, self.page.0, self.page.1));
        }
    }

    pub(crate) fn ent_live(&self, e: &Ent) -> bool {
        if !e.cond.as_ref().is_none_or(|c| c.eval(&self.env())) && !self.staged_lies(e) {
            return false;
        }
        match &e.kind {
            // (Whom the heart has put somewhere is there, whatever the hour.)
            EntKind::Npc(id) if self.staged_off(e, id) => false,
            EntKind::Npc(id) => !self.gone(id) && self.heart_here(e) && (e.sym == heart::SYM || !self.away(e)),
            EntKind::Secret(id) => self.save.var(&format!("secret.{id}")) == 0,
            _ => true,
        }
    }
    fn flag_of(&self, e: &Ent, kind: char) -> String {
        format!("{kind}.{}.{}{}", self.map.id, e.sym, e.nth)
    }
    fn ent_at(&self, x: i32, y: i32) -> Option<&Ent> {
        self.map.ents.iter().find(|e| (e.x, e.y) == (x, y) && !airy(&e.kind) && self.ent_live(e))
    }
    /// Does something stand here that one cannot walk through?
    fn solid_ent(&self, x: i32, y: i32) -> bool {
        self.map.ents.iter().any(|e| {
            (e.x, e.y) == (x, y)
                && !airy(&e.kind)
                && self.ent_live(e)
                && match &e.kind {
                    EntKind::Thing(t) => !scene::flat(t),
                    EntKind::Npc(_) | EntKind::Chest { .. } | EntKind::Sign(_) => true,
                    EntKind::Rub { .. } => false,
                    _ => false,
                }
        })
    }
    /// All places where such a thing stands.
    fn solids(&self) -> std::collections::HashSet<(i32, i32)> {
        self.map.ents.iter().filter(|e| matches!(&e.kind, EntKind::Npc(_) | EntKind::Chest { .. } | EntKind::Sign(_)) || matches!(&e.kind, EntKind::Thing(t) if !scene::flat(t))).filter(|e| self.ent_live(e)).map(|e| (e.x, e.y)).collect()
    }
    fn can_walk(&self, x: i32, y: i32) -> bool {
        let ch = self.map.tile(x, y);
        let sail = self.map.kind == "world" && self.save.var("has_ship") != 0;
        self.map.inside(x, y) && (crate::db::walkable(ch) || (sail && ch == '~')) && !self.solid_ent(x, y)
    }

    // ------------------------------------------------------------ scripts

    pub(crate) fn run(&mut self, block: Block) {
        self.keep();
        match &mut self.vm {
            Some(vm) => vm.enter(block),
            None => self.vm = Some(Vm::new(block)),
        }
        self.step_script();
    }

    /// For tests and pictures: go somewhere, start a fight, run a script by name.
    pub fn debug_go(&mut self, map: &str, to: &str) {
        self.mode = Mode::Field;
        self.go(map, to);
        if self.vm.is_some() {
            self.step_script();
        }
    }
    /// How large a map is (tiles).
    pub fn debug_size(&mut self, map: &str) -> (i32, i32) {
        self.load_map(map);
        (self.map.w, self.map.h)
    }
    /// Look at the page of a map that a place is on; no script runs.
    pub fn debug_look(&mut self, map: &str, x: i32, y: i32) {
        if self.map.id != map {
            self.load_map(map);
        }
        (self.save.x, self.save.y) = (x, y);
        self.page = (x.div_euclid(PAGE_W), y.div_euclid(PAGE_H));
        self.mode = Mode::Field;
        self.slides.clear();
        self.paint();
    }
    /// Whether the landscape in the picture is more than one flat tone.
    pub fn debug_view(&self) -> bool {
        let mut n = [0usize; 256];
        self.stage.dio.px.iter().for_each(|p| n[*p as usize] += 1);
        n.iter().filter(|n| **n > 0).count() > 3
    }
    pub fn debug_fight(&mut self, mons: &[String]) {
        self.start_fight(mons, false, true, false);
    }
    pub fn debug_run(&mut self, script: &str) {
        let db = self.db.clone();
        if let Some(s) = db.scripts.get(script).or_else(|| db.npcs.get(script)?.script.as_ref()) {
            if self.vm.is_none() {
                self.before = None;
            }
            self.run(s.clone());
        }
    }
    /// The fight that is on is won.
    pub fn debug_won(&mut self) {
        if matches!(self.mode, Mode::Fight(_)) {
            self.end_fight(true, false, true, false);
        }
    }
    pub fn debug_put(&mut self, x: i32, y: i32) {
        (self.save.x, self.save.y) = (x, y);
        self.page = (x.div_euclid(PAGE_W), y.div_euclid(PAGE_H));
    }
    pub fn debug_cards(&mut self, who: &str) {
        if let Some(w) = self.db.clone().gamblers.get(who) {
            self.mode = Mode::Blot(Box::new(blot::Blot::new(w.clone())));
        }
    }
    pub fn debug_look_of(&mut self, look: look::Look) {
        self.save.look = Some(look);
        self.dress();
    }
    pub fn debug_maker(&mut self) {
        self.mode = Mode::Maker(Box::new(look::Maker::new(self, true)));
    }
    /// Draw the symbol that is asked for, so many per cent of it.
    pub fn debug_trace(&mut self, percent: i32) {
        let Some((spell, area)) = (match &self.mode {
            Mode::Fight(f) => f.sheet(),
            Mode::Menu(m) => m.sheet_of(),
            Mode::Trace(p) => Some(p.sheet()),
            _ => None,
        }) else { return };
        let Some(s) = self.db.symbols.get(&spell) else { return };
        let n = (s.len() as i32 * percent / 100).max(2) as usize;
        let p: Vec<(i32, i32)> = s[..n].iter().map(|p| (area.x + (p.0 * area.w as f32) as i32, area.y + (p.1 * area.h as f32) as i32)).collect();
        self.input(Input::Stroke(p));
    }
    /// Open a craft; with a recipe, begin it.
    pub fn debug_craft(&mut self, what: &str, recipe: &str) {
        self.craft(what);
        craft::debug_begin(self, recipe);
    }
    pub fn debug_recap(&mut self) {
        self.mode = Mode::Recap;
    }
    pub fn debug_menu(&mut self, tab: usize) {
        self.mode = Mode::Menu(Box::new(menu::Menu::at([menu::Tab::Party, menu::Tab::Items, menu::Tab::Journal, menu::Tab::Map, menu::Tab::System][tab % 5])));
    }
    /// The living things of the map: where, and what kind (npc chest sign trigger warp thin rub).
    pub fn debug_ents(&self) -> Vec<(i32, i32, &'static str, String)> {
        self.map
            .ents
            .iter()
            .filter(|e| self.ent_live(e))
            .map(|e| match &e.kind {
                EntKind::Npc(n) => (e.x, e.y, "npc", n.clone()),
                EntKind::Chest { .. } => (e.x, e.y, "chest", String::new()),
                EntKind::Sign(_) => (e.x, e.y, "sign", String::new()),
                EntKind::Trigger { script, .. } => (e.x, e.y, "trigger", script.clone()),
                EntKind::Warp { map, .. } => (e.x, e.y, "warp", map.clone()),
                EntKind::Thin { map, .. } => (e.x, e.y, "thin", map.clone()),
                EntKind::Rub { .. } => (e.x, e.y, "rub", String::new()),
                EntKind::Mark | EntKind::Secret(_) | EntKind::Thing(_) => (e.x, e.y, "mark", String::new()),
            })
            .collect()
    }
    /// Act on the thing at a tile as if the company had walked up to it (or onto it).
    pub fn debug_act(&mut self, x: i32, y: i32, kind: &str) {
        if !self.in_field() {
            return;
        }
        match kind {
            "trigger" => {
                self.save.x = x;
                self.save.y = y - 1;
                let was = self.save.steps;
                self.quiet_steps = 99;
                let ch = self.map.tile(x, y);
                // Step onto it from wherever: the tile itself is what matters.
                if crate::db::walkable(ch) {
                    self.save.x = x;
                    self.save.y = y;
                    let here: Vec<Ent> = self.map.ents.iter().filter(|e| (e.x, e.y) == (x, y) && self.ent_live(e)).cloned().collect();
                    for e in here {
                        if let EntKind::Trigger { script, once, .. } = &e.kind {
                            let flag = self.flag_of(&e, 't').trim_end_matches(|c: char| c.is_ascii_digit()).to_string();
                            if *once && self.save.var(&flag) != 0 {
                                continue;
                            }
                            if *once {
                                self.save.set(&flag, 1);
                            }
                            if let Some(s) = self.db.clone().scripts.get(script) {
                                self.run(s.clone());
                                break;
                            }
                        }
                    }
                }
                let _ = was;
            }
            "rub" => {
                let flag = self.map.ents.iter().find(|e| (e.x, e.y) == (x, y) && matches!(e.kind, EntKind::Rub { .. })).map(|e| self.flag_of(e, 'r'));
                if let Some(f) = flag {
                    self.save.set(&f, 1);
                }
                self.interact(x, y);
            }
            _ => self.interact(x, y),
        }
    }
    /// Something the device has to say (the battery), shown for a few moments.
    pub fn notice(&mut self, text: &str) {
        self.toast = Some((text.to_string(), 8));
        self.touch(Dirty::Some);
    }
    /// Where on the screen an answer of the choice being shown is.
    pub fn choice_spot(&self, i: usize) -> (i32, i32) {
        self.hits.iter().find(|(_, id)| *id == 100 + i as u32).map_or((400, 800), |(r, _)| (r.x + r.w as i32 / 2, r.y + r.h as i32 / 2))
    }
    /// Close the book on an ending and stand in the field again (the story walker goes
    /// on, to see whether the other endings can be had).
    pub fn debug_reopen(&mut self) {
        if matches!(self.mode, Mode::Ending { .. }) {
            self.mode = Mode::Field;
            self.vm = None;
            self.pending.clear();
        }
    }
    pub fn ended(&self) -> Option<i32> {
        match self.mode {
            Mode::Ending { n, .. } => Some(n),
            _ => None,
        }
    }
    pub fn debug_tile(&self, x: i32, y: i32) -> char {
        self.map.tile(x, y)
    }
    pub fn pos(&self) -> (i32, i32) {
        (self.save.x, self.save.y)
    }

    pub(crate) fn step_script_if_running(&mut self) {
        if self.vm.is_some() || !self.pending.is_empty() {
            self.step_script();
        } else {
            self.write_save();
        }
    }

    pub(crate) fn say(&mut self, who: &str, text: &str) {
        let db = self.db.clone();
        let (name, face) = if who.is_empty() {
            (String::new(), None)
        } else if let Some(n) = who.strip_prefix('"') {
            (n.to_string(), self.face_of(n))
        } else if let Some(h) = db.heroes.get(who) {
            (self.save.hero(who).map_or(h.name.clone(), |x| x.name.clone()), Some(h.face.clone()))
        } else if let Some(n) = db.npcs.get(who) {
            (n.name.clone(), Some(n.face.clone()).filter(|f| self.sprites.has(f)).or_else(|| self.face_of(&n.name)))
        } else {
            (who.to_string(), None)
        };
        let wren = self.save.hero("wren").map_or("Wren".to_string(), |h| h.name.clone());
        let text = text.replace("{wren}", &wren).replace("{gold}", &self.save.gold.to_string());
        let width = if face.is_some() { PANEL.w - 218 } else { PANEL.w - 62 };
        let style = if name.is_empty() { gfx::STORY_I } else { gfx::STORY };
        let pages = paginate(&mut self.text, &text, &style, width, 7);
        self.talks = self.now_ms + talk_ms(&pages[0]);
        self.said = (name.clone(), face.clone(), pages.last().cloned().unwrap_or_default());
        self.mode = Mode::Say { name, face, pages, page: 0 };
        self.touch(Dirty::Some);
    }

    /// A face for a name that is only written in a script: that of the person, hero or
    /// monster of the name, else one that fits the words of it. Voices have none.
    fn face_of(&self, name: &str) -> Option<String> {
        let bare = name.strip_prefix("The ").unwrap_or(name);
        let same = |n: &str| n == name || n.strip_prefix("The ").unwrap_or(n) == bare;
        let known = self
            .db
            .heroes
            .values()
            .find(|h| same(&h.name))
            .map(|h| h.face.clone())
            .or_else(|| self.db.npcs.values().find(|n| same(&n.name) && !n.face.is_empty()).map(|n| n.face.clone()))
            .or_else(|| self.db.npcs.values().find(|n| !n.face.starts_with("face.folk") && !n.face.is_empty() && bare.contains(n.name.split(' ').next().unwrap_or(&n.name))).map(|n| n.face.clone()))
            .or_else(|| self.db.monsters.values().find(|m| same(&m.name)).map(|m| m.sprite.clone()));
        let k = name.bytes().fold(7u32, |a, b| a.wrapping_mul(31).wrapping_add(b as u32));
        known.filter(|f| self.sprites.has(f)).or_else(|| {
            let low = bare.to_lowercase();
            let any = |w: &[&str]| low.split(|c: char| !c.is_alphanumeric()).any(|x| w.contains(&x));
            if any(&["voice", "wall", "stone", "ice", "note", "letter", "hand", "shelf", "book", "door", "plaque", "sign", "mountain"]) {
                return None;
            }
            let (kind, n) = if any(&["ghost", "text", "spirit"]) {
                ("ghost", 8)
            } else if any(&["faded", "grey", "drowned", "hollow"]) {
                ("faded", 8)
            } else if any(&["woman", "wife", "widow", "lady", "mother", "queen"]) {
                ("villager_f", 6)
            } else if any(&["child", "boy", "twin"]) {
                ("child_m", 5)
            } else if any(&["girl", "daughter"]) {
                ("child_f", 5)
            } else if any(&["guard", "warden", "soldier", "captain", "paladin", "sentry", "serjeant", "sergeant"]) {
                ("guard", 4)
            } else if any(&["scholar", "clerk", "tutor", "librarian", "reader", "scribe", "magistrate"]) {
                ("scholar", 8)
            } else if any(&["monk", "brother", "sister", "priest", "acolyte"]) {
                ("monk", 8)
            } else if any(&["murkin", "frog"]) {
                ("murkin_a", 6)
            } else if any(&["merrow"]) {
                ("merrow", 8)
            } else if any(&["bully", "man", "foreman", "bosun", "purser", "pedlar", "master", "old"]) {
                ("villager_m", 6)
            } else {
                return None;
            };
            Some(format!("face.folk.{kind}.{}", k % n)).filter(|f| self.sprites.has(f))
        })
    }

    fn note(&mut self, s: String) {
        self.notes.push(s);
    }

    /// Run the script until the player has something to read or do.
    pub(crate) fn step_script(&mut self) {
        let db = self.db.clone();
        loop {
            let stmt = match self.pending.pop_front() {
                Some(s) => Some(s),
                None => {
                    let (weather, outdoors) = (self.weather(), self.outdoors());
                    let env = Env { save: &self.save, db: &self.db, weather, outdoors, forced: self.forced.map(|f| f.0), time: self.time(), verso: self.map.verso, battery: self.battery, rand: &self.rand };
                    self.vm.as_mut().and_then(|vm| vm.next(&env))
                }
            };
            // What was gathered on the way is told before the next thing is shown.
            let shows = matches!(stmt, None | Some(Stmt::Say { .. } | Stmt::Choice(_) | Stmt::Battle { .. } | Stmt::Shop(_) | Stmt::Cards(_) | Stmt::Inn(_) | Stmt::Title(..) | Stmt::Ending(_) | Stmt::Name(_) | Stmt::Party | Stmt::Warp { .. } | Stmt::Flip { .. } | Stmt::Trace(_) | Stmt::Pick(_) | Stmt::Craft(_) | Stmt::Board(_) | Stmt::Heart(_) | Stmt::Home(_) | Stmt::Scene(_)));
            if shows && !self.notes.is_empty() {
                if let Some(s) = stmt {
                    self.pending.push_front(s);
                }
                let text = std::mem::take(&mut self.notes).join("\n");
                self.say("", &text);
                return;
            }
            let Some(stmt) = stmt else {
                self.vm = None;
                self.before = None;
                self.blackout = false;
                if !matches!(self.mode, Mode::Field | Mode::Title | Mode::GameOver | Mode::Ending { .. }) {
                    self.mode = Mode::Field;
                }
                self.look_back();
                self.fall_in();
                self.touch(Dirty::Some);
                if self.in_field() {
                    self.write_save();
                }
                return;
            };
            match stmt {
                Stmt::Say { who, text } => {
                    self.say(&who, &text);
                    return;
                }
                Stmt::Choice(opts) => {
                    let env = self.env();
                    let live: Vec<_> = opts.iter().filter(|o| o.cond.as_ref().is_none_or(|c| c.eval(&env))).collect();
                    if live.is_empty() {
                        continue;
                    }
                    let wren = self.save.hero("wren").map_or("Wren".to_string(), |h| h.name.clone());
                    self.mode = Mode::Choice { labels: live.iter().map(|o| o.label.replace("{wren}", &wren)).collect(), bodies: live.iter().map(|o| o.body.clone()).collect() };
                    self.touch(Dirty::Some);
                    return;
                }
                Stmt::If(..) | Stmt::End => {}
                Stmt::Set(n, v) => self.save.set(&n, v),
                Stmt::Add(n, v) => {
                    let x = self.save.var(&n) + v;
                    self.save.set(&n, x);
                }
                Stmt::Give(item, n) => {
                    self.save.give(&item, n);
                    let name = db.items.get(&item).map_or(item.clone(), |i| i.name.clone());
                    self.note(if n > 1 { format!("Received {name} x{n}.") } else { format!("Received {name}.") });
                }
                Stmt::Take(item, n) => {
                    if self.save.count(&item) > 0 {
                        self.save.give(&item, -n);
                    }
                }
                Stmt::Gold(n) => {
                    self.save.gold = (self.save.gold + n).max(0);
                    self.note(if n >= 0 { format!("Received {n} gold.") } else { format!("Paid {} gold.", -n) });
                }
                Stmt::Xp(n) => {
                    self.note(format!("Everyone gains {n} XP."));
                    let ups = self.gain_xp(n);
                    self.notes.extend(ups);
                }
                Stmt::Join(id) => {
                    if self.save.join(&db, &id) {
                        let name = db.heroes.get(&id).map_or(id.clone(), |h| h.name.clone());
                        let waits = !self.save.party.contains(&id);
                        self.save.tell(format!("{name} joined you."));
                        self.note(if waits { format!("{name} joined, and is in reserve.") } else { format!("{name} joined the party.") });
                    }
                }
                Stmt::Leave(id) => self.save.leave(&id),
                Stmt::Quest(id, stage) => {
                    let key = format!("q.{id}");
                    // A tale does not run backwards: a scene met again cannot undo what came after it.
                    if self.save.var(&key) < stage {
                        let was = self.save.var(&key);
                        self.save.set(&key, stage);
                        self.keep_hours();
                        self.news = true;
                        if let Some(q) = db.quests.get(&id) {
                            if stage >= 100 {
                                self.save.tell(format!("You finished \"{}\".", q.name));
                                if self.save.follow == id {
                                    self.save.follow.clear();
                                }
                                self.note(format!("Quest complete: {}.", q.name));
                            } else if let Some((_, t)) = q.stages.iter().find(|(n, _)| *n == stage) {
                                self.note(format!("{}: {}\n{t}", if was == 0 { "New quest" } else { "Quest updated" }, q.name));
                            }
                        }
                    }
                }
                Stmt::Battle { mons, noflee, nolose, alone } => {
                    self.duel = alone;
                    self.start_fight(&mons, noflee, nolose, true);
                    return;
                }
                Stmt::Shop(id) => {
                    if let Some(s) = db.shops.get(&id) {
                        self.mode = Mode::Shop(Box::new(menu::ShopUi::new(s.clone())));
                        self.touch(Dirty::Screen);
                        return;
                    }
                }
                Stmt::Law(what) => {
                    self.law(&what);
                    if !self.in_field() {
                        return;
                    }
                }
                // The walker of the story has no hands for these.
                Stmt::Craft(_) | Stmt::Board(_) if self.auto_win => self.save.set("won", 1),
                Stmt::Trace(spell) => {
                    self.begin_trace(&spell);
                    if !self.in_field() {
                        return;
                    }
                }
                Stmt::Pick(level) => {
                    self.pick(level);
                    if !self.in_field() {
                        return;
                    }
                }
                Stmt::Craft(what) => {
                    self.craft(&what);
                    if !self.in_field() {
                        return;
                    }
                }
                Stmt::Board(what) => {
                    self.board(&what);
                    if !self.in_field() {
                        return;
                    }
                }
                Stmt::Home(what) => {
                    self.home_do(&what);
                    if !self.in_field() {
                        return;
                    }
                }
                Stmt::Scene(what) => {
                    self.scene(&what);
                    if !self.in_field() {
                        return;
                    }
                }
                Stmt::Heart(what) => {
                    self.heart(&what);
                    if !self.in_field() {
                        return;
                    }
                }
                Stmt::Cards(id) => {
                    if let Some(w) = db.gamblers.get(&id) {
                        self.mode = Mode::Blot(Box::new(blot::Blot::new(w.clone())));
                        self.touch(Dirty::Screen);
                        return;
                    }
                }
                Stmt::Inn(price) => {
                    self.mode = Mode::Inn { price };
                    self.touch(Dirty::Some);
                    return;
                }
                Stmt::Warp { map, to } | Stmt::Flip { map, to } => {
                    self.mode = Mode::Field;
                    self.go(&map, &to);
                    self.touch(Dirty::Full);
                }
                Stmt::Heal => {
                    self.save.heal_all(&db);
                    self.note("Everyone is healed.".into());
                }
                Stmt::Learn(hero, spell) => {
                    let sp = db.spells.get(&spell).map_or(spell.clone(), |s| s.name.clone());
                    if let Some(h) = self.save.hero_mut(&hero) {
                        if !h.spells.contains(&spell) {
                            h.spells.push(spell.clone());
                            let name = h.name.clone();
                            self.note(format!("{name} learned {sp}."));
                        }
                    }
                }
                Stmt::Rep(f, n) => {
                    let key = format!("rep.{f}");
                    let x = self.save.var(&key) + n;
                    self.save.set(&key, x);
                    if let Some((_, name)) = crate::db::FACTIONS.iter().find(|(id, _)| *id == f) {
                        self.note(format!("{name} think{} {} of you.", if name.ends_with('s') { "" } else { "s" }, if n >= 0 { "better" } else { "worse" }));
                    }
                }
                Stmt::Run(id) => {
                    if let (Some(s), Some(vm)) = (db.scripts.get(&id), self.vm.as_mut()) {
                        vm.enter(s.clone());
                    }
                }
                Stmt::Ending(n) => {
                    self.save.ended = n;
                    self.save.endings.insert(n);
                    self.save_here();
                    self.mode = Mode::Ending { n, page: 0 };
                    self.touch(Dirty::Full);
                    return;
                }
                Stmt::Fx(k) => match k.as_str() {
                    "flash" => {
                        self.flare = true;
                        self.touch(Dirty::Full);
                    }
                    "page" | "blank" | "shake" => self.touch(Dirty::Full),
                    "dark" => {
                        self.blackout = true;
                        self.touch(Dirty::Screen);
                    }
                    "light" => {
                        self.blackout = false;
                        self.touch(Dirty::Screen);
                    }
                    _ => {}
                },
                Stmt::Tile { map, at, ch } => {
                    let spot = if map == self.map.id { self.map.spot(&at) } else { world::build(&db, &map).and_then(|m| m.spot(&at)) };
                    if let Some((x, y)) = spot {
                        self.save.tiles.push((map.clone(), x, y, ch));
                        if map == self.map.id {
                            self.map.set(x, y, ch);
                            self.touch(Dirty::Some);
                        }
                    }
                }
                Stmt::Title(a, b) => {
                    self.mode = Mode::Card { a, b };
                    self.touch(Dirty::Full);
                    return;
                }
                Stmt::Save => self.save_here(),
                Stmt::Name(hero) => {
                    let name = self.save.hero(&hero).map_or(String::new(), |h| h.name.clone());
                    self.mode = if hero == "wren" { Mode::Maker(Box::new(look::Maker::new(self, self.save.plus == 0))) } else { Mode::Namer { hero, name, maker: None } };
                    self.touch(Dirty::Screen);
                    return;
                }
                Stmt::Time(n) => self.save.clock_shift += n,
                Stmt::Until(hour) => {
                    let now = self.time().rem_euclid(86_400) / 60;
                    self.save.clock_shift += (hour as i64 * 60 - now).rem_euclid(1440) as i32;
                }
                Stmt::Party => {
                    self.mode = Mode::Menu(Box::new(menu::Menu::at(menu::Tab::Party)));
                    self.touch(Dirty::Screen);
                    return;
                }
            }
        }
    }

    /// How good the leader is at something (0 to 50).
    pub fn skill(&self, name: &str) -> i32 {
        self.save.skills.get(name).map_or(0, |s| s.0)
    }

    /// They did it, and learned from it.
    pub(crate) fn practise(&mut self, name: &str, much: i32) {
        let s = self.save.skills.entry(name.to_string()).or_insert((0, 0));
        s.1 += much.max(0);
        let mut up = false;
        while s.0 < 50 && s.1 >= 10 + s.0 * 4 {
            s.1 -= 10 + s.0 * 4;
            s.0 += 1;
            up = true;
        }
        let level = s.0;
        if up {
            self.toast = Some((format!("{} is now {level}.", skill_name(name)), 14));
        }
    }

    /// Experience to everyone (those in reserve get most of it). Returns what to tell.
    pub(crate) fn gain_xp(&mut self, xp: i32) -> Vec<String> {
        let db = self.db.clone();
        let party = self.save.party.clone();
        let mut out = Vec::new();
        for h in &mut self.save.heroes {
            let share = if party.contains(&h.id) { xp } else { xp * 7 / 10 };
            for (level, spells) in h.gain(&db, share) {
                let mut s = format!("{} is now level {level}.", h.name);
                for sp in spells {
                    if let Some(def) = db.spells.get(&sp) {
                        s.push_str(&format!(" New spell: {}.", def.name));
                    }
                }
                out.push(s);
            }
        }
        out
    }

    pub(crate) fn start_fight(&mut self, mons: &[String], noflee: bool, nolose: bool, scripted: bool) {
        let db = self.db.clone();
        let seed = self.save.rand(1 << 30) as u64 + 1;
        let moon = self.env().moon();
        for m in mons.iter().filter(|m| !m.starts_with("folk:")) {
            self.save.seen.insert(m.clone());
        }
        if self.auto_win {
            self.duel = None;
            let xp: i32 = mons.iter().filter_map(|m| db.monsters.get(m)).map(|m| m.stats[6]).sum();
            self.gain_xp(xp);
            self.end_fight(true, false, scripted, nolose);
            return;
        }
        self.bars.retain(|k, _| !k.starts_with("foe"));
        let duel = self.duel.take();
        let f = fight::Fight::new(&db, &self.save, mons, noflee, nolose, scripted, moon, seed, duel.as_deref());
        self.mode = Mode::Fight(Box::new(f));
        self.path.clear();
        self.goal = None;
        self.onward = None;
        self.touch(Dirty::Full);
    }

    /// A fight is over.
    pub(crate) fn end_fight(&mut self, won: bool, lost: bool, scripted: bool, nolose: bool) {
        self.save.set("won", won as i32);
        self.quiet_steps = 7;
        if self.law_fight_over(won, lost) {
            self.touch(Dirty::Full);
            return;
        }
        if lost && !nolose {
            self.vm = None;
            self.pending.clear();
            self.mode = Mode::GameOver;
            self.touch(Dirty::Full);
            return;
        }
        if lost {
            // The story goes on: the company is picked up, barely.
            for h in &mut self.save.heroes {
                h.hp = h.hp.max(1);
            }
        }
        self.mode = Mode::Field;
        self.touch(Dirty::Full);
        if scripted || self.vm.is_some() {
            self.step_script();
        }
    }

    // ------------------------------------------------------------ walking

    fn walk_to(&mut self, tx: i32, ty: i32) {
        let me = (self.save.x, self.save.y);
        // Who and what stands in the way, asked once and not for every tile that is tried.
        let solid = self.solids();
        let sail = self.map.kind == "world" && self.save.var("has_ship") != 0;
        let can_walk = |x: i32, y: i32| {
            let ch = self.map.tile(x, y);
            self.map.inside(x, y) && (crate::db::walkable(ch) || (sail && ch == '~')) && !solid.contains(&(x, y))
        };
        let block = |x: i32, y: i32| !can_walk(x, y);
        let mut ways = world::Ways::new(&self.map, me, &block);
        self.goal = None;
        self.onward = None;
        // (What is only looked at is walked up to, like a lamp.)
        let picture = self.ent_at(tx, ty).is_some_and(|e| matches!(&e.kind, EntKind::Thing(t) if t == "cold" || t.contains('.')));
        let target_solid = self.solid_ent(tx, ty) && !picture || self.ent_at(tx, ty).is_some_and(|e| matches!(e.kind, EntKind::Rub { .. }) && self.save.var(&self.flag_of(e, 'r')) != 0);
        let dest = if target_solid {
            self.goal = Some((tx, ty));
            // Stand beside it.
            let mut best: Option<((i32, i32), usize)> = None;
            // Beside it, or across a counter from it.
            let mut spots = Vec::new();
            for (dx, dy) in [(0, 1), (0, -1), (1, 0), (-1, 0)] {
                spots.push((tx + dx, ty + dy));
                if matches!(self.map.tile(tx + dx, ty + dy), 'c' | 'm') {
                    spots.push((tx + 2 * dx, ty + 2 * dy));
                }
            }
            for n in spots {
                if n == me {
                    best = Some((n, 0));
                    break;
                }
                if can_walk(n.0, n.1) {
                    if let Some(p) = ways.to(n, 4000) {
                        if best.is_none_or(|(_, l)| p.len() < l) {
                            best = Some((n, p.len()));
                        }
                    }
                }
            }
            match best {
                Some((n, _)) => n,
                None => {
                    self.goal = None;
                    return;
                }
            }
        } else {
            (tx, ty)
        };
        if dest == me {
            self.path.clear();
            if self.goal.is_some() {
                self.arrive();
            }
            return;
        }
        let dest = if can_walk(dest.0, dest.1) {
            dest
        } else {
            // Tapped a lamp, a well, a wall: walk up to it. Of the tiles beside it the
            // one where something happens when stood on is the one meant; else the nearest.
            let mut best: Option<((i32, i32), usize)> = None;
            for (dx, dy) in [(0, 1), (0, -1), (1, 0), (-1, 0)] {
                let n = (dest.0 + dx, dest.1 + dy);
                if !can_walk(n.0, n.1) {
                    continue;
                }
                let len = if n == me { Some(0) } else { ways.to(n, 4000).map(|p| p.len()) };
                let Some(mut len) = len else { continue };
                if self.map.ents.iter().any(|e| (e.x, e.y) == n && matches!(e.kind, EntKind::Trigger { .. }) && self.ent_live(e)) {
                    len /= 4;
                }
                if best.is_none_or(|(_, l)| len < l) {
                    best = Some((n, len));
                }
            }
            match best {
                Some((n, _)) if n != me => n,
                Some(_) => {
                    // Standing before it already: what a step there would do, is done.
                    self.fire_at(me.0, me.1);
                    return;
                }
                None => return,
            }
        };
        match ways.to(dest, 6000) {
            Some(p) => {
                self.path = p.into();
                // A tap on the page's edge means: and on to the next page.
                let (lx, ly) = (dest.0 - self.page.0 * PAGE_W, dest.1 - self.page.1 * PAGE_H);
                if self.goal.is_none() {
                    self.onward = if lx == 0 {
                        Some((-1, 0))
                    } else if lx == PAGE_W - 1 {
                        Some((1, 0))
                    } else if ly == 0 {
                        Some((0, -1))
                    } else if ly == PAGE_H - 1 {
                        Some((0, 1))
                    } else {
                        None
                    };
                }
            }
            None => self.goal = None,
        }
    }

    /// Run what a step onto this tile sets off, without the step. Was there anything?
    fn fire_at(&mut self, x: i32, y: i32) -> bool {
        let here: Vec<Ent> = self.map.ents.iter().filter(|e| (e.x, e.y) == (x, y) && self.ent_live(e)).cloned().collect();
        for e in here {
            if let EntKind::Trigger { script, once, .. } = &e.kind {
                let flag = self.flag_of(&e, 't').trim_end_matches(|c: char| c.is_ascii_digit()).to_string();
                if *once && self.save.var(&flag) != 0 {
                    continue;
                }
                self.keep();
                if *once {
                    self.save.set(&flag, 1);
                }
                if let Some(s) = self.db.clone().scripts.get(script) {
                    self.run(s.clone());
                    return true;
                }
            }
        }
        false
    }

    /// The people who stroll take a step now and then: only over open ground near where
    /// they began, so that nobody ends up standing in a doorway.
    fn stroll(&mut self) {
        let db = self.db.clone();
        let me = (self.save.x, self.save.y);
        for i in 0..self.map.ents.len() {
            let EntKind::Npc(id) = &self.map.ents[i].kind else { continue };
            if !db.npcs.get(id).is_some_and(|n| n.wander) || self.is_down(i) || self.settled(i) || self.save.rand(100) >= 22 {
                continue;
            }
            let (x, y) = (self.map.ents[i].x, self.map.ents[i].y);
            let home = *self.homes.entry(i).or_insert((x, y));
            let (dx, dy) = [(1, 0), (-1, 0), (0, 1), (0, -1)][self.save.rand(4) as usize];
            let (nx, ny) = (x + dx, y + dy);
            let open_round = (-1..=1).all(|oy| (-1..=1).all(|ox| crate::db::walkable(self.map.tile(nx + ox, ny + oy))));
            let near_home = (nx - home.0).abs() <= 2 && (ny - home.1).abs() <= 2;
            let free = (nx, ny) != me && (me.0 - nx).abs() + (me.1 - ny).abs() > 1 && !self.map.ents.iter().any(|e| (e.x, e.y) == (nx, ny));
            if matches!(self.map.tile(nx, ny), '.' | ',' | '_') && open_round && near_home && free {
                self.map.ents[i].x = nx;
                self.map.ents[i].y = ny;
                self.slides.insert(Some(i), ((x, y), self.now_ms, 620));
                self.facing.insert(i, facing(dx, dy));
                // On the page that is shown, it is seen.
                if nx.div_euclid(PAGE_W) == self.page.0 && ny.div_euclid(PAGE_H) == self.page.1 {
                    self.touch(Dirty::Quick);
                }
            }
        }
    }

    /// One step. `false`: the way is shut, or something happened that ends the walk.
    fn step(&mut self, nx: i32, ny: i32) -> bool {
        let db = self.db.clone();
        let (dx, dy) = (nx - self.save.x, ny - self.save.y);
        self.save.dir = match (dx, dy) {
            (0, -1) => 1,
            (-1, 0) => 2,
            (1, 0) => 3,
            _ => 0,
        };
        if !self.map.inside(nx, ny) {
            if let Some(place) = self.map.world.clone() {
                self.go("@world", &place);
            }
            return false;
        }
        if !self.can_walk(nx, ny) {
            self.touch(Dirty::Quick);
            return false;
        }
        self.slides.insert(None, ((self.save.x, self.save.y), self.now_ms, self.beat_ms()));
        self.save.x = nx;
        self.save.y = ny;
        self.save.steps += 1;
        self.save.glow = (self.save.glow - 1).max(0);
        self.quiet_steps -= 1;
        let page = (nx.div_euclid(PAGE_W), ny.div_euclid(PAGE_H));
        if page != self.page {
            self.page = page;
            self.night_over_page();
            self.slides.clear();
            self.hush();
            self.mark_page();
            self.touch(Dirty::Screen);
        } else {
            self.touch(Dirty::Quick);
        }
        if self.corner != self.corner_now() {
            self.touch(Dirty::Some);
        }
        self.stroll();
        // What is stepped on.
        let here: Vec<Ent> = self.map.ents.iter().filter(|e| (e.x, e.y) == (nx, ny) && self.ent_live(e)).cloned().collect();
        for e in here {
            match &e.kind {
                EntKind::Warp { map, to } => {
                    self.go(&map.clone(), &to.clone());
                    if self.vm.is_some() {
                        self.step_script();
                    }
                    return false;
                }
                // (On the way to somewhere else, or to somebody who stands beside it.)
                EntKind::Trigger { touch: true, .. } if !self.path.is_empty() || self.goal.is_some() => {}
                EntKind::Trigger { script, once, .. } => {
                    let flag = self.flag_of(&e, 't');
                    // Every copy of a trigger (a wide doorway) is one trigger.
                    let flag = flag.trim_end_matches(|c: char| c.is_ascii_digit()).to_string();
                    if *once && self.save.var(&flag) != 0 {
                        continue;
                    }
                    self.keep();
                    if *once {
                        self.save.set(&flag, 1);
                    }
                    if let Some(s) = db.scripts.get(script) {
                        self.path.clear();
                        self.onward = None;
                        self.run(s.clone());
                        return false;
                    }
                }
                EntKind::Secret(id) => {
                    let Some(s) = db.secrets.get(id) else { continue };
                    self.keep();
                    self.save.set(&format!("secret.{id}"), 1);
                    let mut b = vec![Stmt::Say { who: String::new(), text: s.text.clone() }];
                    match s.item.as_str() {
                        "" => {}
                        "gold" => b.push(Stmt::Gold(s.n)),
                        item => b.push(Stmt::Give(item.to_string(), s.n)),
                    }
                    if let Some((q, n)) = &s.quest {
                        b.push(Stmt::Quest(q.clone(), *n));
                    }
                    self.path.clear();
                    self.onward = None;
                    self.run(Rc::new(b));
                    return false;
                }
                EntKind::Thin { map, to } => {
                    self.mode = Mode::Thin { map: map.clone(), to: to.clone() };
                    self.touch(Dirty::Some);
                    return false;
                }
                _ => {}
            }
        }
        self.law_step();
        if !self.in_field() || self.vm.is_some() {
            return false;
        }
        // Who lurks.
        let tile = self.map.tile(nx, ny);
        let safe = matches!(tile, ':' | '=' | '+') && self.map.kind != "dungeon";
        let table = match self.map.kind.as_str() {
            "world" => {
                let zone = if tile == '~' { 'o' } else { self.map.zone(nx, ny) };
                db.worlds.get(&self.map.id).and_then(|w| w.enc.get(&zone)).cloned()
            }
            "town" | "interior" => None,
            _ => self.map.enc.clone(),
        };
        if let Some(t) = table.and_then(|t| db.encounters.get(&t)) {
            if !safe && self.quiet_steps <= 0 && self.save.rand(1000) < t.rate && !t.groups.is_empty() {
                let total: i32 = t.groups.iter().map(|g| g.0).sum();
                let mut roll = self.save.rand(total.max(1));
                let group = t.groups.iter().find(|g| {
                    if roll < g.0 {
                        true
                    } else {
                        roll -= g.0;
                        false
                    }
                });
                if let Some((_, mons)) = group {
                    let mons = mons.clone();
                    let mons = self.job_prey(&t.id).unwrap_or(mons);
                    self.start_fight(&mons, false, false, false);
                    return false;
                }
            }
        }
        true
    }

    // ------------------------------------------------------------ talk on the way

    /// A talk the party could have now: one not heard yet, all of whose speakers walk along.
    fn next_chat(&self, place: &str) -> Option<String> {
        let env = self.env();
        self.db
            .chats
            .values()
            .filter(|c| c.place == place && !self.save.seen.contains(&format!("chat.{}", c.id)))
            .filter(|c| c.cond.as_ref().is_none_or(|w| w.eval(&env)))
            .find(|c| {
                let mut all = true;
                crate::script::visit(&c.script, &mut |s| {
                    if let Stmt::Say { who, .. } = s {
                        all &= !self.db.heroes.contains_key(who) || self.save.party.iter().any(|p| p == who);
                    }
                });
                all
            })
            .map(|c| c.id.clone())
    }

    /// Have the talk begin at the next step of the script.
    fn chat(&mut self, id: &str) {
        let Some(c) = self.db.clone().chats.get(id).cloned() else { return };
        self.keep();
        self.save.seen.insert(format!("chat.{id}"));
        self.save.chat_at = self.save.steps;
        match &mut self.vm {
            Some(vm) => vm.enter(c.script),
            None => self.vm = Some(Vm::new(c.script)),
        }
    }

    /// Is there something to talk about, and somewhere to fish? For the corner of the view.
    fn corner_now(&self) -> (bool, bool, Option<&'static str>) {
        let rested = self.save.steps >= self.save.chat_at + 90 && self.map.kind != "interior";
        (rested && self.next_chat("road").is_some(), self.save.var("taught_fishing") != 0 && self.fishing_spot().is_some(), self.craft_here().map(|c| c.0))
    }

    fn paint_corner(&mut self) {
        self.corner = self.corner_now();
        let mut x = VIEW.x + 10;
        let make = self.craft_here().unwrap_or(("", "", ""));
        for (on, icon, label, id) in [(self.corner.0, "icon.talk", "Talk", 14u32), (self.corner.1, "icon.rod", "Fish", 15), (self.corner.2.is_some(), make.1, make.2, 18)] {
            if on {
                let r = rect(x, self.view().bottom() - if self.tall { 140 } else { 74 }, 150, 64);
                self.act_drawn(r, Act::Still, |g| g.icon_button(r, Some(icon), label, id, false, false));
                x += 160;
            }
        }
    }

    /// At the end of a walk: speak to, open or read what was tapped.
    fn arrive(&mut self) {
        let Some((gx, gy)) = self.goal.take() else { return };
        let me = (self.save.x, self.save.y);
        let (dx, dy) = (gx - me.0, gy - me.1);
        let across = (dx.abs() == 2 && dy == 0 || dy.abs() == 2 && dx == 0) && matches!(self.map.tile(me.0 + dx / 2, me.1 + dy / 2), 'c' | 'm');
        if dx.abs() + dy.abs() != 1 && !across {
            return;
        }
        self.save.dir = match (dx.signum(), dy.signum()) {
            (0, -1) => 1,
            (-1, 0) => 2,
            (1, 0) => 3,
            _ => 0,
        };
        self.interact(gx, gy);
    }

    fn interact(&mut self, x: i32, y: i32) {
        let db = self.db.clone();
        let Some(e) = self.ent_at(x, y).cloned() else { return };
        self.touch(Dirty::Some);
        match &e.kind {
            EntKind::Npc(id) => {
                self.keep();
                // They turn to whoever speaks to them.
                if let Some(i) = self.map.ents.iter().position(|o| (o.x, o.y, o.sym) == (e.x, e.y, e.sym)) {
                    self.facing.insert(i, facing(self.save.x - x, self.save.y - y));
                }
                if let Some(s) = db.npcs.get(id).and_then(|n| n.script.clone()) {
                    let me = self.map.ents.iter().position(|o| (o.x, o.y, o.sym) == (e.x, e.y, e.sym));
                    self.hush();
                    if me.is_some_and(|i| self.law_talk(i)) {
                        return;
                    }
                    if let Some(i) = me {
                        self.welcome(i);
                        // (Nobody but their own spouse gets a whole talk out of a sleeper.)
                        if (!self.abed(i) || self.save.spouse.as_ref() == Some(id)) && self.heart_talk(i) {
                            return;
                        }
                    }
                    let late = me.map_or(0, |i| self.night_talk(i, id));
                    if late == 2 {
                        return;
                    }
                    let work = if late == 1 && !self.has_job(id) { Vec::new() } else { self.jobs_talk(id) };
                    let busy = late == 1 || !work.is_empty();
                    self.pending.extend(work);
                    if let Some(text) = me.and_then(|i| self.greeting(i)).filter(|_| !busy) {
                        self.pending.push_back(Stmt::Say { who: id.clone(), text });
                    }
                    self.run(s);
                } else {
                    let name = db.npcs.get(id).map_or(id.clone(), |n| n.name.clone());
                    self.say("", &format!("{name} has nothing to say."));
                }
            }
            EntKind::Chest { item, n } => {
                let flag = self.flag_of(&e, 'c');
                if self.save.var(&flag) != 0 {
                    self.say("", "The chest is empty.");
                } else {
                    self.save.set(&flag, 1);
                    if item == "gold" {
                        self.save.gold += n;
                        self.say("", &format!("Found {n} gold."));
                    } else {
                        self.save.give(item, *n);
                        let name = db.items.get(item).map_or(item.clone(), |i| i.name.clone());
                        self.say("", &if *n > 1 { format!("Found {name} x{n}.") } else { format!("Found {name}.") });
                    }
                }
            }
            EntKind::Sign(text) => self.say("", text),
            EntKind::Thing(what) if what == "coffer" => self.open_coffer(),
            EntKind::Thing(what) if what == "evidence" => self.law("evidence"),
            EntKind::Thing(what) if what.starts_with("home") => self.home_touch(&what.clone(), x, y),
            EntKind::Thing(what) => self.touch_thing(&what.clone(), x, y),
            EntKind::Rub { script } => {
                if self.save.var(&self.flag_of(&e, 'r')) != 0 {
                    if let Some(s) = db.scripts.get(script) {
                        self.run(s.clone());
                    }
                }
            }
            _ => {}
        }
    }

    /// A rubbing over the picture: what was hidden under the scribble shows through.
    fn rub(&mut self, stroke: &[(i32, i32)]) {
        let (x0, x1) = (stroke.iter().map(|p| p.0).min().unwrap_or(0), stroke.iter().map(|p| p.0).max().unwrap_or(0));
        let (y0, y1) = (stroke.iter().map(|p| p.1).min().unwrap_or(0), stroke.iter().map(|p| p.1).max().unwrap_or(0));
        // Every tile the scribble went over.
        let over: Vec<(i32, i32)> = stroke.iter().filter_map(|p| self.tile_at(p.0, p.1)).collect();
        let (a, b) = ((over.iter().map(|t| t.0).min().unwrap_or(-9), over.iter().map(|t| t.1).min().unwrap_or(-9)), (over.iter().map(|t| t.0).max().unwrap_or(-9), over.iter().map(|t| t.1).max().unwrap_or(-9)));
        let _ = (x0, x1, y0, y1);
        let found: Vec<Ent> = self.map.ents.iter().filter(|e| matches!(e.kind, EntKind::Rub { .. }) && self.ent_live(e) && e.x >= a.0 - 1 && e.x <= b.0 + 1 && e.y >= a.1 - 1 && e.y <= b.1 + 1).cloned().collect();
        self.touch(Dirty::Some);
        let mut any = false;
        for e in found {
            let flag = self.flag_of(&e, 'r');
            if self.save.var(&flag) == 0 {
                self.keep();
                self.save.set(&flag, 1);
                any = true;
                if let EntKind::Rub { script } = &e.kind {
                    if let Some(s) = self.db.clone().scripts.get(script) {
                        self.say("", "The rubbing shows hidden writing.");
                        self.vm = Some(Vm::new(s.clone()));
                        return;
                    }
                }
            }
        }
        if !any {
            self.toast = Some(("Nothing hidden here.".into(), 5));
        }
    }

    // ------------------------------------------------------------ input

    pub fn input(&mut self, input: Input) {
        if let Input::Ink(a, b) = input {
            if self.wants_ink() && self.ink_area().contains(a.0, a.1) {
                // Straight onto the picture: nothing else of it changes.
                self.ink.push((a, b));
                self.draw_last_ink(8);
            }
            return;
        }
        if !matches!(input, Input::Tick) && !self.ink.is_empty() {
            self.ink.clear();
            self.touch(Dirty::Some);
        }
        if self.vm.is_none() && self.pending.is_empty() {
            self.before = None;
        }
        let mut faded = false;
        if input == Input::Tick {
            if let Some((_, n)) = &mut self.toast {
                *n -= 1;
                if *n <= 0 {
                    self.toast = None;
                    faded = true;
                }
            }
        }
        let hit = match &input {
            Input::Tap(x, y) => self.hits.iter().rev().find(|(r, _)| r.contains(*x, *y)).map(|(_, id)| *id),
            _ => None,
        };
        match &mut self.mode {
            Mode::Slots { new, plus, ask } => {
                let (new, plus, ask) = (*new, *plus, *ask);
                match hit {
                    Some(id @ 1..=3) => {
                        let i = id as usize - 1;
                        let used = self.read_slot(i).is_some_and(|s| !plus || s.ended > 0);
                        if (new || plus) && used && ask != Some(i) {
                            self.mode = Mode::Slots { new, plus, ask: Some(i) };
                            self.touch(Dirty::Some);
                        } else if plus {
                            if used {
                                self.slot = i;
                                self.new_game_plus();
                            }
                        } else if new {
                            self.slot = i;
                            self.new_game();
                        } else if used {
                            self.slot = i;
                            self.load_save();
                        }
                    }
                    Some(9) => {
                        self.mode = Mode::Title;
                        self.touch(Dirty::Screen);
                    }
                    _ if input == Input::Back => {
                        self.mode = Mode::Title;
                        self.touch(Dirty::Screen);
                    }
                    _ => {}
                }
            }
            Mode::Title => match (input, hit) {
                (_, Some(1)) | (Input::Forward, _) if self.has_save() => {
                    self.load_save();
                }
                (_, Some(2)) if self.last_slot().is_some() => {
                    self.mode = Mode::Slots { new: true, plus: false, ask: None };
                    self.touch(Dirty::Screen);
                }
                (_, Some(2)) => self.new_game(),
                (_, Some(4)) => {
                    self.mode = Mode::Slots { new: false, plus: false, ask: None };
                    self.touch(Dirty::Screen);
                }
                (_, Some(5)) => {
                    self.mode = Mode::Slots { new: false, plus: true, ask: None };
                    self.touch(Dirty::Screen);
                }
                (Input::Forward, _) => self.new_game(),
                (_, Some(3)) => self.quit = true,
                _ => {}
            },
            Mode::Field => self.field_input(input, hit),
            Mode::Say { pages, page, .. } => {
                if matches!(input, Input::Tap(..) | Input::Forward | Input::Stroke(_)) {
                    if *page + 1 < pages.len() {
                        *page += 1;
                        self.talks = self.now_ms + talk_ms(&pages[*page]);
                        self.touch(Dirty::Some);
                    } else {
                        self.mode = Mode::Field;
                        self.touch(Dirty::Some);
                        self.step_script();
                    }
                }
            }
            Mode::Choice { bodies, .. } => {
                let pick = match (&input, hit) {
                    (_, Some(id)) if (100..110).contains(&id) => Some((id - 100) as usize),
                    _ => None,
                };
                if let Some(body) = pick.and_then(|i| bodies.get(i).cloned()) {
                    self.mode = Mode::Field;
                    self.touch(Dirty::Some);
                    if let Some(vm) = &mut self.vm {
                        vm.enter(body);
                    }
                    self.step_script();
                }
            }
            Mode::Card { .. } => {
                if matches!(input, Input::Tap(..) | Input::Forward) {
                    self.mode = Mode::Field;
                    self.touch(Dirty::Full);
                    self.step_script();
                }
            }
            Mode::Inn { price } => {
                let price = *price;
                match hit {
                    Some(100) if self.save.gold >= price => {
                        self.save.gold -= price;
                        let db = self.db.clone();
                        self.save.heal_all(&db);
                        // To seven in the morning.
                        let env = self.env();
                        let now = env.hour() * 60 + env.minute();
                        self.save.clock_shift += (7 * 60 - now).rem_euclid(1440);
                        self.mode = Mode::Field;
                        self.save_here();
                        // Before sleep there is time to talk.
                        if let Some(id) = self.next_chat("inn") {
                            self.chat(&id);
                        }
                        self.say("", "Everyone is healed. Game saved.");
                    }
                    Some(100) => self.toast = Some(("Not enough gold.".into(), 5)),
                    Some(101) => {
                        self.mode = Mode::Field;
                        self.touch(Dirty::Some);
                        self.step_script();
                    }
                    _ => {}
                }
                if matches!(input, Input::Back) && matches!(self.mode, Mode::Inn { .. }) {
                    self.mode = Mode::Field;
                    self.touch(Dirty::Some);
                    self.step_script();
                }
            }
            Mode::Thin { map, to } => {
                let (map, to) = (map.clone(), to.clone());
                match (input, hit) {
                    (Input::Flipped, _) | (_, Some(100)) => {
                        self.mode = Mode::Field;
                        self.go(&map, &to);
                        self.touch(Dirty::Full);
                        if self.vm.is_some() {
                            self.step_script();
                        }
                    }
                    (Input::Back, _) | (_, Some(101)) => {
                        self.mode = Mode::Field;
                        self.touch(Dirty::Some);
                    }
                    _ => {}
                }
            }
            Mode::Namer { hero, name, maker } => {
                match hit {
                    Some(id) if (200..226).contains(&id) && name.chars().count() < 10 => {
                        let c = (b'A' + (id - 200) as u8) as char;
                        name.push(if name.is_empty() { c } else { c.to_ascii_lowercase() });
                    }
                    Some(226) => {
                        name.pop();
                    }
                    Some(227) if !name.is_empty() && maker.is_some() => {
                        let name = name.clone();
                        if let Some(mut m) = maker.take() {
                            m.name = name;
                            self.mode = Mode::Maker(m);
                        }
                        self.touch(Dirty::Screen);
                        return;
                    }
                    Some(227) if !name.is_empty() => {
                        let (hero, name) = (hero.clone(), name.clone());
                        if let Some(h) = self.save.hero_mut(&hero) {
                            h.name = name;
                        }
                        self.mode = Mode::Field;
                        self.touch(Dirty::Screen);
                        self.step_script();
                        return;
                    }
                    _ => {}
                }
                self.touch(Dirty::Some);
            }
            Mode::GameOver => match hit {
                Some(1) => {
                    if !self.load_save() {
                        self.mode = Mode::Title;
                    }
                    self.touch(Dirty::Full);
                }
                Some(2) => {
                    self.mode = Mode::Title;
                    self.touch(Dirty::Full);
                }
                _ => {}
            },
            Mode::Ending { page, .. } => {
                if matches!(input, Input::Tap(..) | Input::Forward) {
                    *page += 1;
                    if *page >= 3 {
                        self.mode = Mode::Title;
                    }
                    self.touch(Dirty::Full);
                }
            }
            Mode::Maker(_) => look::input(self, input, hit),
            Mode::Recap => {
                if matches!(input, Input::Tap(..) | Input::Forward | Input::Back) {
                    self.mode = Mode::Field;
                    self.touch(Dirty::Screen);
                }
            }
            Mode::Blot(_) => blot::input(self, input, hit),
            Mode::Deed(_) => crime::input(self, input, hit),
            Mode::Lock(_) => lock::input(self, input, hit),
            Mode::Pocket(_) => pocket::input(self, input, hit),
            Mode::Craft(_) => craft::input(self, input, hit),
            Mode::Board(_) => jobs::input(self, input, hit),
            Mode::Home(_) => home::input(self, input, hit),
            Mode::Gift(_) => heart::input(self, input, hit),
            Mode::Scene(_) => scene::input(self, input),
            Mode::Trace(_) => intro::input(self, input, hit),
            Mode::Fish(_) => fish::input(self, input, hit),
            Mode::Fight(_) => fight::input(self, input, hit),
            Mode::Menu(_) => {
                menu::input(self, input, hit);
                // By the fire, once the book is shut.
                if self.camped && self.in_field() && self.vm.is_none() {
                    self.camped = false;
                    if let Some(id) = self.next_chat("inn") {
                        self.chat(&id);
                        self.step_script();
                    }
                }
            }
            Mode::Shop(_) => menu::shop_input(self, input, hit),
        }
        if faded {
            // (Whatever the beat itself has changed or not.)
            self.touch(Dirty::Some);
        }
    }

    fn field_input(&mut self, input: Input, hit: Option<u32>) {
        match input {
            Input::Tick => {
                {
                    if let Some((nx, ny)) = self.path.pop_front() {
                        if !self.step(nx, ny) {
                            self.path.clear();
                            self.onward = None;
                            self.goal = None;
                        } else if self.path.is_empty() {
                            self.arrive();
                        }
                    } else if let Some((dx, dy)) = self.onward.take() {
                        let (nx, ny) = (self.save.x + dx, self.save.y + dy);
                        self.step(nx, ny);
                    }
                }
            }
            Input::Tap(x, y) => {
                match hit {
                    Some(14) => {
                        if let Some(id) = self.next_chat("road") {
                            self.path.clear();
                            self.onward = None;
                            self.goal = None;
                            self.chat(&id);
                            self.step_script();
                        }
                    }
                    Some(15) => self.go_fishing(),
                    Some(17) => {
                        self.save.sneak = !self.save.sneak;
                        self.touch(Dirty::Some);
                    }
                    Some(18) => {
                        if let Some((what, _, _)) = self.craft_here() {
                            self.path.clear();
                            self.craft(what);
                        }
                    }
                    Some(19) => self.home_do("arrange"),
                    Some(16) => {
                        self.save.settings.folded = !self.save.settings.folded;
                        self.touch(Dirty::Screen);
                    }
                    Some(10) => {
                        self.mode = Mode::Menu(Box::new(menu::Menu::at(menu::Tab::Party)));
                        self.touch(Dirty::Screen);
                    }
                    Some(11) => {
                        self.mode = Mode::Menu(Box::new(menu::Menu::at(menu::Tab::Journal)));
                        self.touch(Dirty::Screen);
                    }
                    Some(12) => {
                        self.mode = Mode::Menu(Box::new(menu::Menu::at(menu::Tab::Map)));
                        self.touch(Dirty::Screen);
                    }
                    Some(13) => {
                        self.mode = Mode::Menu(Box::new(menu::Menu::at(menu::Tab::Items)));
                        self.touch(Dirty::Screen);
                    }
                    _ if self.view().contains(x, y) => {
                        if let Some((tx, ty)) = self.tile_at(x, y) {
                            if self.save.sneak {
                                let near = (tx - self.save.x).abs() <= 1 && (ty - self.save.y).abs() <= 1;
                                let who = self.map.ents.iter().position(|e| (e.x, e.y) == (tx, ty) && matches!(e.kind, EntKind::Npc(_)) && self.ent_live(e));
                                if near && (who.is_some_and(|i| self.tapped_person(i)) || (who.is_none() && self.tapped_thing(tx, ty))) {
                                    return;
                                }
                            }
                            self.walk_to(tx, ty);
                        }
                    }
                    _ => {}
                }
            }
            Input::Stroke(s) => {
                if !s.iter().any(|p| self.view().contains(p.0, p.1)) {
                    return;
                }
                if crate::glyph::is_rubbing(&s) {
                    self.rub(&s);
                    return;
                }
                // A swipe: walk that way to the edge of the page, and over it.
                let (a, b) = (s[0], *s.last().unwrap());
                let (dx, dy) = (b.0 - a.0, b.1 - a.1);
                if dx.abs().max(dy.abs()) < 60 {
                    return;
                }
                let dir = if dx.abs() > dy.abs() { (dx.signum(), 0) } else { (0, dy.signum()) };
                self.path.clear();
                self.goal = None;
                let (mut x, mut y) = (self.save.x, self.save.y);
                loop {
                    let (nx, ny) = (x + dir.0, y + dir.1);
                    let off_page = nx.div_euclid(PAGE_W) != self.page.0 || ny.div_euclid(PAGE_H) != self.page.1;
                    if off_page || !self.can_walk(nx, ny) {
                        self.onward = (off_page || !self.map.inside(nx, ny)).then_some(dir);
                        break;
                    }
                    self.path.push_back((nx, ny));
                    x = nx;
                    y = ny;
                }
                self.touch(Dirty::Quick);
            }
            Input::Forward => {
                // Speak to what the leader faces.
                let (dx, dy) = [(0, 1), (0, -1), (-1, 0), (1, 0)][self.save.dir as usize % 4];
                let (mut x, mut y) = (self.save.x + dx, self.save.y + dy);
                if matches!(self.map.tile(x, y), 'c' | 'm') && self.ent_at(x, y).is_none() {
                    x += dx;
                    y += dy;
                }
                self.interact(x, y);
            }
            Input::Back => {
                self.mode = Mode::Menu(Box::new(menu::Menu::at(menu::Tab::Party)));
                self.touch(Dirty::Screen);
            }
            _ => {}
        }
    }

    // ------------------------------------------------------------ painting

    /// The first of these styles in which a line is no wider than that (else the last), and
    /// which one it is.
    pub(crate) fn style_for(&mut self, s: &str, w: i32, styles: &[rosie_app::rosie_ui::theme::TextStyle]) -> (rosie_app::rosie_ui::theme::TextStyle, i32) {
        let k = styles.iter().position(|t| self.text.width(s, t) as i32 <= w).unwrap_or(styles.len() - 1);
        (styles[k], k as i32)
    }
    pub(crate) fn hit(&mut self, r: Rect, id: u32) {
        self.hits.push((r, id));
    }
    pub(crate) fn button(&mut self, r: Rect, label: &str, id: u32, on: bool, dim: bool) {
        self.icon_button(r, None, label, id, on, dim);
    }
    pub(crate) fn icon_button(&mut self, r: Rect, icon: Option<&str>, label: &str, id: u32, on: bool, dim: bool) {
        let icon = icon.and_then(|i| self.sprites.get(i).cloned());
        let (x, y) = gfx::button(&mut self.canvas, &mut self.text, r, icon.as_deref(), label, on, dim);
        if let Some(spr) = icon.filter(|_| on) {
            self.stage.cast.push(Actor::new(spr, x, y, 2, Act::Bob { phase: 0, every: 550 }, r));
        }
        if !dim {
            self.hits.push((r, id));
        }
    }
    pub(crate) fn sprite(&mut self, name: &str, x: i32, y: i32, scale: i32, f: Blit) -> bool {
        match self.sprites.get(name) {
            Some(s) => {
                gfx::blit(&mut self.canvas, s, x, y, scale, f);
                true
            }
            None => false,
        }
    }

    /// Put a thing that moves on the stage: it is drawn when all that stands is painted.
    pub(crate) fn act(&mut self, name: &str, x: i32, y: i32, scale: i32, how: Blit, act: Act, within: Rect) -> bool {
        let Some(spr) = self.sprites.get(name).cloned() else { return false };
        let (blink, talk) = if matches!(act, Act::Face { .. }) { (self.sprites.get(&format!("{name}.blink")).cloned(), self.sprites.get(&format!("{name}.talk")).cloned()) } else { (None, None) };
        self.stage.cast.push(Actor { blink, talk, how, ..Actor::new(spr, x, y, scale, act, within) });
        true
    }

    /// A portrait in a frame, alive. `id` tells whose it is: nobody blinks with another.
    pub(crate) fn portrait(&mut self, face: &str, x: i32, y: i32, scale: i32, pale: bool, talks: u64, hurt: u64) {
        let side = 32 * scale;
        self.canvas.fill_rect(rect(x - 4, y - 2, side + 8, side + 4), 0);
        self.canvas.fill_rect(rect(x - 2, y - 4, side + 4, side + 8), 0);
        self.canvas.fill_rect(rect(x - 1, y - 1, side + 2, side + 2), 255);
        self.canvas.fill_rect(rect(x, y, side, side), 238);
        let phase = face.bytes().fold(11u64, |a, b| (a * 33 + b as u64) % 100_003);
        let how = Blit { pale, ..Default::default() };
        let act = if pale { Act::Still } else { Act::Face { phase, talks, hurt } };
        self.act(face, x, y, scale, how, act, rect(x, y, side, side));
    }

    /// An icon that is alive (or, where it is not there, nothing).
    pub(crate) fn icon(&mut self, name: &str, x: i32, y: i32, scale: i32, act: Act) {
        self.act(name, x, y, scale, Blit::default(), act, rect(0, 0, W, H));
    }

    /// Have `draw` paint something within `r`, and make an actor of it. What it leaves as it
    /// was at the corners is see-through.
    pub(crate) fn act_drawn(&mut self, r: Rect, act: Act, draw: impl FnOnce(&mut Game)) {
        // (What is drawn may reach out of it a little.)
        let all = rect(r.x - 24, r.y - 24, r.w as i32 + 48, r.h as i32 + 48).intersect(&rect(0, 0, W, H));
        #[cfg(test)]
        let whole = self.canvas.pixels.clone();
        let was = gfx::part(&self.canvas, all);
        // (Its corners are cut: what is left of this grey there, which nothing is drawn in, is
        // not of it, however light or dark the ground is.)
        for (x, y) in (0..r.h as i32).flat_map(|y| (0..r.w as i32).map(move |x| (x, y))).filter(|p| corner(r, *p)) {
            self.canvas.pixels[((r.y + y) * W + r.x + x) as usize] = CUT;
        }
        draw(self);
        let spr = self.grab(r);
        gfx::put_back(&mut self.canvas, &was, all);
        #[cfg(test)]
        assert!(whole == self.canvas.pixels, "something was drawn far outside of {r:?}");
        self.stage.cast.push(Actor::new(spr, r.x, r.y, 1, act, rect(0, 0, W, H)));
    }

    /// A part of the picture as a sprite.
    fn grab(&self, r: Rect) -> Rc<Sprite> {
        let (w, h) = (r.w as i32, r.h as i32);
        let mut px = Vec::with_capacity((w * h) as usize);
        for y in 0..h {
            for x in 0..w {
                let i = ((r.y + y) * W + r.x + x) as usize;
                px.push(if self.canvas.pixels[i] == CUT { gfx::CLEAR } else { self.canvas.pixels[i] / 17 });
            }
        }
        Rc::new(Sprite { w, h, px })
    }

    /// A bar that goes to its new length and does not jump there. `whose` names it.
    pub(crate) fn live_bar(&mut self, whose: &str, r: Rect, num: i32, den: i32, grey: u8) {
        let to = gfx::bar_full(r.w as i32, num, den);
        // (The same one's bar on another screen may be of another length.)
        let whose = format!("{whose}.{}", r.w);
        let now = self.now_ms;
        let b = self.bars.entry(whose).or_insert((to, to, 0));
        if b.1 != to {
            let t = now.saturating_sub(b.2).min(stage::BAR_MS) as i64;
            *b = (b.0 + ((b.1 - b.0) as i64 * t / stage::BAR_MS as i64) as i32, to, now);
        }
        let (from, to, since) = *b;
        if from == to || now >= since + stage::BAR_MS {
            gfx::bar(&mut self.canvas, r, num, den, grey);
            return;
        }
        gfx::bar(&mut self.canvas, r, 1, 1, grey);
        let spr = self.grab(r);
        gfx::bar(&mut self.canvas, r, 0, 1, grey);
        let empty = self.grab(r);
        self.stage.cast.push(Actor { blink: Some(empty), ..Actor::new(spr, r.x, r.y, 1, Act::Bar { from, to, since }, r) });
    }

    /// The finger came down here (or, `None`, it slid away): the button under it goes in.
    pub fn press(&mut self, at: Option<(i32, i32)>) {
        let r = at.and_then(|(x, y)| self.hits.iter().rev().find(|(r, _)| r.contains(x, y))).filter(|(_, id)| !(300..324).contains(id)).map(|(r, _)| rect(r.x + 3, r.y + 3, r.w as i32 - 6, r.h as i32 - 9));
        self.stage.press(&mut self.canvas, r);
    }

    fn in_view_lead(&self) -> bool {
        self.save.settings.guide && self.vm.is_none()
    }

    /// The quest the arrow follows, and its stage: the one chosen, else the main one.
    pub(crate) fn followed(&self) -> Option<(String, i32)> {
        let open = |id: &str| Some(self.save.var(&format!("q.{id}"))).filter(|s| *s > 0 && *s < 100);
        if let Some(s) = self.job_stage(&self.save.follow) {
            return Some((self.save.follow.clone(), s));
        }
        if let Some(s) = open(&self.save.follow) {
            return Some((self.save.follow.clone(), s));
        }
        self.db.quests.values().filter(|q| q.kind == "main").find_map(|q| Some((q.id.clone(), open(&q.id)?)))
    }

    /// Where the followed quest goes on from here, as far as the scripts tell.
    pub(crate) fn lead(&mut self) -> Option<Lead> {
        let db = self.db.clone();
        let (q, stage) = self.followed()?;
        // Asked at every step; worked out when something has changed, or somebody has moved.
        let stand = self.map.ents.iter().fold(self.env().hour() as u32, |a, e| a.wrapping_mul(31).wrapping_add((e.x * 256 + e.y) as u32));
        let key = format!("{}:{}:{stage}:{}:{}:{stand}", self.map.id, q, self.save.vars.len(), self.save.items.len());
        if let Some((k, l)) = &self.lead {
            if *k == key {
                return l.clone();
            }
        }
        self.call_out();
        let l = self.find_lead(&db, &q, stage);
        self.lead = Some((key, l.clone()));
        l
    }

    fn find_lead(&self, db: &Db, q: &str, stage: i32) -> Option<Lead> {
        let work = match self.job_lead(q) {
            Some(Ok(l)) => return Some(l).filter(|l| l.at.is_some()),
            Some(Err(m)) => m,
            None => Vec::new(),
        };
        let marks = if q.starts_with("job:") { work.iter().collect() } else { self.guide.next(q, stage) };
        let tonight = self.tonight(&marks);
        let marks: Vec<&crate::guide::Mark> = tonight.iter().collect();
        let name_of = |id: &str| db.maps.get(id).map(|m| m.name.clone()).or_else(|| id.rsplit_once('_').and_then(|(d, _)| db.dungeons.get(d)).map(|d| d.name.clone())).or_else(|| db.worlds.get(id).map(|w| w.name.clone())).unwrap_or_default();
        let near = |sym: char, live: bool| {
            let me = (self.save.x, self.save.y);
            self.map.ents.iter().filter(|e| e.sym == sym && (!live || self.ent_live(e))).filter(|e| !matches!(&e.kind, EntKind::Trigger { once: true, .. } if self.save.var(self.flag_of(e, 't').trim_end_matches(|c: char| c.is_ascii_digit())) != 0)).map(|e| (e.x, e.y)).min_by_key(|p| (p.0 - me.0).abs() + (p.1 - me.1).abs())
        };
        // Here?
        if let Some(at) = marks.iter().filter(|m| m.map == self.map.id).filter_map(|m| m.sym).find_map(|s| near(s, true)) {
            return Some(Lead { at: Some(at), here: true, name: self.map.name.clone(), ..Default::default() });
        }
        let goals: Vec<&str> = marks.iter().map(|m| m.map.as_str()).filter(|m| *m != self.map.id).collect();
        let (hop, maps) = self.guide.way_to(&self.map.id, &goals)?;
        let mut l = Lead { name: name_of(maps.last()?), ..Default::default() };
        // The place on the world whose map is the first of those on the way there.
        l.place = maps.iter().rev().find_map(|m| db.places.values().find(|p| p.map == *m)).map(|p| p.id.clone());
        match hop {
            crate::guide::Hop::Sym(s) => l.at = near(s, true).or_else(|| near(s, false)),
            crate::guide::Hop::Edge => l.edge = true,
            crate::guide::Hop::Place(p) => {
                l.at = db.places.get(&p).filter(|p| p.world == self.map.id).map(world::place_at);
            }
        }
        Some(l)
    }

    fn draw_ink(&mut self) {
        self.draw_last_ink(usize::MAX);
    }

    /// The last so many pieces of the stroke. (Those before them are on the picture already;
    /// to draw all of a long one again for every bit of it leaves the finger behind.)
    fn draw_last_ink(&mut self, n: usize) {
        let grey = if self.map.verso && self.in_field() { 255 } else { 0 };
        let from = self.ink.len().saturating_sub(n);
        for (a, b) in &self.ink[from..] {
            self.canvas.line(a.0 as f32, a.1 as f32, b.0 as f32, b.1 as f32, 6.0, grey);
            let (x, y) = (a.0.min(b.0) - 6, a.1.min(b.1) - 6);
            self.stage.damaged(rect(x, y, (a.0 - b.0).abs() + 12, (a.1 - b.1).abs() + 12));
        }
    }

    /// Bring what moves up to `self.now_ms`. Was anything drawn?
    pub fn animate(&mut self) -> bool {
        let mut any = false;
        if self.in_field() && self.awake() && self.path.is_empty() && self.onward.is_none() && self.now_ms > self.strolled + 1300 {
            // Nobody waits for the player to walk before they do.
            self.strolled = self.now_ms;
            let was = self.dirty;
            self.stroll();
            if self.dirty == Dirty::Quick && was == Dirty::None {
                self.dirty = Dirty::None;
                self.paint_step();
                any = true;
            }
        }
        if self.in_field() && self.awake() && !self.blackout && !self.blind && self.toast.is_none() && self.live() {
            if self.dirty == Dirty::None && self.toast.is_none() {
                self.paint_step();
            } else {
                // Something came out: the whole picture tells it.
                self.dirty = Dirty::None;
                self.paint();
            }
            any = true;
        }
        let awake = self.awake();
        any |= self.stage.act(&mut self.canvas, self.now_ms, awake);
        if any && !self.ink.is_empty() {
            self.draw_ink();
        }
        any
    }

    /// After a step: only who stands where has changed. (In the dark the lamp's light
    /// moved too.)
    pub fn paint_step(&mut self) {
        if !self.in_field() || self.toast.is_some() || self.blackout {
            self.paint();
            return;
        }
        self.stage.press(&mut self.canvas, None);
        let rest = self.stage.cast.split_off(self.stage.in_view);
        self.stage.cast.clear();
        if self.map.dark > 0 && self.map.w > 0 && !self.blind {
            // Where the lamp was and where it is; all else is black, and stays so.
            if let Some(r) = self.look() {
                self.stage.relay(r, self.map.verso);
            }
        }
        self.cast_view();
        self.stage.in_view = self.stage.cast.len();
        self.stage.cast.extend(rest);
        let awake = self.awake();
        self.stage.act(&mut self.canvas, self.now_ms, awake);
        self.draw_ink();
    }

    fn tile_sprite(&self, ch: char, x: i32, y: i32) -> Option<Rc<Sprite>> {
        if let Some(s) = self.home_sprite(ch, x, y) {
            return Some(s);
        }
        let theme = if self.map.kind == "world" { "world" } else { self.map.theme.as_str() };
        let kinds = self.made.borrow_mut().kinds(theme, &self.sprites, ch, || {
            let names = self.db.themes.get(theme).and_then(|t| t.tiles.get(&ch)).or_else(|| self.db.themes.get("common").and_then(|t| t.tiles.get(&ch)))?;
            let top = |n: &str| self.sprites.get(&format!("{n}.top")).cloned();
            Some(Rc::new(names.iter().map(|n| (self.sprites.get(n).cloned(), top(n).or_else(|| top(&names[0])))).collect()))
        })?;
        if kinds.is_empty() {
            return None;
        }
        let (own, top) = &kinds[(hash(x, y) % kinds.len() as u32) as usize];
        // The top of a wall, where more of the same wall is below it.
        let below = self.map.tile(x, y + 1);
        if matches!(ch, '#' | 'r' | '^') && (below == ch || (ch == '#' && matches!(below, 'v' | '+' | 'd'))) && top.is_some() {
            return top.clone();
        }
        own.clone()
    }

    fn sprite_of(&self, name: &str) -> Option<Rc<Sprite>> {
        self.sprites.get(name).cloned()
    }

    /// The top of Mount Colophon: there is a sky, and nothing in it.
    pub(crate) fn on_the_mountain(&self) -> bool {
        self.map.id == "col_last_page"
    }

    /// Inside: rooms and caves, whose near walls are cut low so that one sees in.
    fn indoors(&self) -> bool {
        self.map.kind != "world" && !self.on_the_mountain() && (self.map.theme != "keep" || matches!(self.map.kind.as_str(), "interior" | "dungeon" | "arena")) && !matches!(self.map.theme.as_str(), "village" | "city" | "port" | "sylvar" | "marsh" | "snow" | "pale" | "desert_city" | "forest" | "dunes" | "coastfield")
    }

    /// The tile at a place; outside, the land goes on past the edge of the map.
    fn tile_beyond(&self, x: i32, y: i32) -> char {
        if self.map.inside(x, y) || self.indoors() {
            return self.map.tile(x, y);
        }
        match self.map.tile(x.clamp(0, self.map.w - 1), y.clamp(0, self.map.h - 1)) {
            // Not half a house, a door or a sign, over and over.
            c @ ('t' | 'y' | '~' | '-' | '^' | '.' | ',' | '"' | '_' | '%' | '*') => c,
            ':' if x < 0 || x >= self.map.w => ':',
            _ => '.',
        }
    }

    /// Which way a tile faces: furniture away from its wall, stairs to where one steps
    /// off, boards across the way one walks; and what has no front, any way.
    fn way(&self, ch: char, x: i32, y: i32) -> Way {
        if let Some(w) = self.home_way(ch, x, y) {
            return w;
        }
        let at = |dx: i32, dy: i32| self.tile_beyond(x + dx, y + dy);
        let wall = |c: char| matches!(c, '#' | 'v' | '^' | ' ' | '+');
        let run = |dx: i32, dy: i32| (1..12).take_while(|k| at(dx * k, dy * k) == ch).count();
        let (across, along) = (run(1, 0) + run(-1, 0), run(0, 1) + run(0, -1));
        match ch {
            '=' | ':' | '_' => {
                let Some(grain) = self.tile_sprite(ch, x, y).and_then(|s| self.made.borrow_mut().grain(&s)) else { return Way::South };
                // A floor lies as it is laid, but for a passage.
                if across == along || (ch == '_' && across.min(along) > 1) {
                    Way::South
                } else if (along > across) == grain {
                    Way::South
                } else {
                    Way::West
                }
            }
            '~' | '-' if across < 2 && along > 2 => Way::West,
            '~' | '-' => Way::South,
            '<' | '>' | 'd' => {
                let open = |c: char| crate::db::walkable(c);
                match () {
                    _ if open(at(0, 1)) => Way::South,
                    _ if open(at(0, -1)) => Way::North,
                    _ if open(at(-1, 0)) => Way::West,
                    _ if open(at(1, 0)) => Way::East,
                    _ => Way::South,
                }
            }
            'k' | 'c' | 'h' | 'a' | 'x' | 'b' | 's' | 'g' | 'i' | 'n' | 'm' => {
                let (n, w, e, s) = (wall(at(0, -1)), wall(at(-1, 0)), wall(at(1, 0)), wall(at(0, 1)));
                let column = along > 0 && across == 0;
                match () {
                    _ if n && !(column && (w || e)) => Way::South,
                    _ if w => Way::East,
                    _ if e => Way::West,
                    // Two rows of shelves turn to the passage between them.
                    _ if column && ch != 'm' => {
                        if crate::db::walkable(at(1, 0)) { Way::East } else { Way::West }
                    }
                    _ if s && !matches!(ch, 's' | 'i' | 'g') => Way::North,
                    _ => Way::South,
                }
            }
            '.' | ',' | '"' | '*' | '%' => match self.tile_sprite(ch, x, y).and_then(|s| self.made.borrow_mut().grain(&s)) {
                Some(_) => Way::South,
                None => turn::WAYS[(hash(x * 3 + 1, y * 5) % 4) as usize],
            },
            't' | 'y' | 'o' | '^' | 'z' => turn::WAYS[(hash(x * 3 + 1, y * 5) % 4) as usize],
            _ => Way::South,
        }
    }

    /// The sprite of a tile, turned the way it faces.
    fn turned(&self, ch: char, x: i32, y: i32) -> Option<Rc<Sprite>> {
        let s = self.tile_sprite(ch, x, y)?;
        let way = self.way(ch, x, y);
        Some(self.made.borrow_mut().turned(&s, ch, way))
    }

    /// Trees and rocks do not grow in rows: how far from its place, and how much larger.
    fn grown(&self, ch: char, x: i32, y: i32) -> ((f32, f32), f32) {
        if !matches!(ch, 't' | '^' | 'y' | 'o') {
            return ((0.0, 0.0), 1.0);
        }
        let r = |k: i32| (hash(x * 13 + k * 7, y * 11 + k * 3) % 100) as f32 / 100.0;
        let much = if ch == 't' || ch == '^' { 1.0 } else { 0.4 };
        // One in front of a path is low, or it would hide who walks there.
        if crate::db::walkable(self.tile_beyond(x, y - 1)) && self.map.kind != "world" && ch != 'y' && ch != 'o' {
            return (((r(1) - 0.5) * 0.3, 0.06), 0.74 + r(3) * 0.08);
        }
        (((r(1) - 0.5) * 0.44 * much, -r(2) * 0.4 * much), 1.0 + (r(3) - 0.4) * 0.34 * much)
    }

    /// A piece of furniture as a box; `None`: it is no box.
    fn prop(&self, ch: char, x: i32, y: i32) -> Option<Prop> {
        let (deep, high) = match ch {
            'k' | 'h' => (0.5, 1.12),
            'c' => (0.6, 0.62),
            'a' => (0.6, 0.72),
            'x' => (0.75, 0.72),
            'b' => (1.0, 0.36),
            _ => return None,
        };
        let s = self.tile_sprite(ch, x, y).filter(|s| turn::boxy(s))?;
        let s = if ch == 'b' { self.tucked(x, y, &s) } else { s };
        let way = self.way(ch, x, y);
        let plain = |p: u8| Rc::new(Sprite { w: 16, h: 16, px: (0..256).map(|i| if i % 16 == 0 || i % 16 == 15 || i / 16 == 0 || i / 16 == 15 { p.saturating_sub(4) } else { p }).collect() });
        let same = |dx: i32, dy: i32| self.tile_beyond(x + dx, y + dy) == ch;
        // Across and deep; its back to the wall.
        let (mut x0, mut x1, mut v0, mut v1) = match way {
            Way::South => (0.0, 1.0, 0.0, deep),
            Way::North => (0.0, 1.0, 1.0 - deep, 1.0),
            Way::East => (0.0, deep, 0.0, 1.0),
            Way::West => (1.0 - deep, 1.0, 0.0, 1.0),
        };
        let (front, side, top) = match ch {
            // Seen from above; its head at the wall.
            'b' => {
                let blanket = plain(turn::common(&s));
                let bed = Rc::new(turn::crop(&turn::turned(&s, 'b', way), 0));
                (x0, x1, v0, v1) = (0.06, 0.94, 0.02, 0.96);
                (blanket.clone(), blanket, bed)
            }
            'c' => {
                // One counter goes round the corner.
                (x0, x1, v0, v1) = (0.2, 0.8, 0.2, 0.8);
                if same(-1, 0) || (matches!(way, Way::South | Way::North) && !same(0, 1) && !same(0, -1)) {
                    x0 = 0.0;
                }
                if same(1, 0) || (matches!(way, Way::South | Way::North) && !same(0, 1) && !same(0, -1)) {
                    x1 = 1.0;
                }
                if same(0, -1) {
                    v0 = 0.0;
                }
                if same(0, 1) {
                    v1 = 1.0;
                }
                let front = Rc::new(turn::crop(&s, 5));
                let mut top = Sprite { w: 16, h: 16, px: vec![14; 256] };
                for i in 0..16 {
                    for (on, o) in [(!same(0, -1), i), (!same(0, 1), 240 + i), (!same(-1, 0), i * 16), (!same(1, 0), i * 16 + 15)] {
                        if on {
                            top.px[o] = 1;
                        }
                    }
                }
                (front.clone(), front, Rc::new(top))
            }
            'x' => {
                (x0, x1, v0, v1) = (0.1, 0.9, 0.15, 0.15 + deep);
                let front = Rc::new(turn::crop(&s, 0));
                (front.clone(), front.clone(), plain(turn::common(&front)))
            }
            _ => {
                let front = Rc::new(turn::crop(&s, 0));
                (front.clone(), Rc::new(turn::side(&front)), plain(turn::common(&front).max(6)))
            }
        };
        Some(Prop { x0, x1, v0, v1, high, way, front, side, top })
    }

    /// The chimney of a house, if it is on this tile of the roof: how far from its middle,
    /// and how high up it stands.
    fn chimney(&self, x: i32, y: i32) -> Option<(f32, f32)> {
        if self.map.kind == "world" || !matches!(self.map.theme.as_str(), "village" | "city" | "port" | "marsh" | "snow" | "coastfield") {
            return None;
        }
        let roof_at = |dx: i32, dy: i32| self.tile_beyond(x + dx, y + dy) == 'r';
        let run = |dx: i32, dy: i32| (1..12).take_while(|k| roof_at(dx * k, dy * k)).count() as i32;
        if !roof_at(0, 0) {
            return None;
        }
        let (l, r, up, down) = (run(-1, 0), run(1, 0), run(0, -1), run(0, 1));
        let w = l + r + 1;
        let walled = matches!(self.tile_beyond(x, y + down + 1), '#' | 'v' | '+' | 'd');
        let long = (up + down + 1) as f32 + if walled { 5.0 / 16.0 } else { 0.0 };
        // Near the ridge, towards one end.
        let house = hash(x - l, y - up);
        let row = ((RIDGE * long) as i32).min(up + down);
        let at = if w < 4 { w - 1 } else if house % 2 == 0 { 1 } else { w - 2 };
        (w >= 3 && up == row && l == at).then(|| (0.0, roof((up as f32 + 0.86) / long, long) - 0.12))
    }

    /// How a tile of the map stands in the diorama; what moves is not in it.
    fn cell(&self, x: i32, y: i32) -> Cell {
        let ch = self.tile_beyond(x, y);
        let blank = || Rc::new(Sprite { w: 16, h: 16, px: vec![0; 256] });
        let ground = self.turned('.', x, y).unwrap_or_else(blank);
        let own = |ch: char| self.turned(ch, x, y).map(|s| if ch == 'b' { self.tucked(x, y, &s) } else { s }).unwrap_or_else(|| ground.clone());
        let flat = |top: Rc<Sprite>, h: f32| Cell::of(Shape::Flat { under: top.px.contains(&gfx::CLEAR).then(|| ground.clone()), top, h });
        let at = |dx: i32, dy: i32| self.tile_beyond(x + dx, y + dy);
        let (north, south) = (at(0, -1), at(0, 1));
        let inside = self.indoors();
        let wall = |c: char| matches!(c, '#' | 'v' | '^' | ' ');
        // The front of a wall, and the top of it.
        let theme = self.db.themes.get(&self.map.theme).or_else(|| self.db.themes.get("common"));
        let names = |c: char| theme.and_then(|t| t.tiles.get(&c)).or_else(|| self.db.themes.get("common").and_then(|t| t.tiles.get(&c)));
        let face = |c: char| names(c).and_then(|n| n.get((hash(x, y) % n.len().max(1) as u32) as usize)).and_then(|n| self.sprite_of(n)).unwrap_or_else(blank);
        let cap = || names('#').and_then(|n| self.sprite_of(&format!("{}.top", n.first()?))).unwrap_or_else(blank);
        // A roof as it lies on the slope: without its edges, which are where it ends.
        let slope = || {
            let n = names('r').and_then(|n| n.first());
            n.and_then(|n| self.sprite_of(&format!("{n}.slope")).or_else(|| self.sprite_of(&format!("{n}.top"))).or_else(|| self.sprite_of(n))).unwrap_or_else(blank)
        };
        let face = |c: char| self.home_wall(c, x, y, face(c));
        // In the evening there is light behind the windows.
        let glow = ch == 'v' && self.evening() && self.window_lit(x, y);
        let face = |c: char| if c == 'v' && glow { self.made.borrow_mut().lit(&face(c)) } else { face(c) };
        let block = |h: f32, top: Rc<Sprite>, face: Rc<Sprite>, face_at: i32| Cell::of(Shape::Block { back: h, ridge: (0.0, 0.0), front: h, top, face, face_at, ground: ground.clone(), trim: Trim { glow, ..Default::default() } });
        let flat_roofs = self.map.theme == "desert_city";
        // One row of a roof, `up` rows from its back.
        let roofed = |top: Rc<Sprite>, face: Rc<Sprite>, face_at: i32, up: i32, long: f32| {
            let deep = face_at as f32 / 16.0;
            let covers = |dx: i32| matches!((ch, at(dx, 0)), ('r', 'r')) || (ch != 'r' && at(dx, -1) == 'r');
            let mut trim = Trim { left: !covers(-1), right: !covers(1), back: flat_roofs && up == 0, front: up as f32 + deep >= long - 0.01, glow };
            if flat_roofs {
                trim.front = trim.front || (ch == 'r' && !matches!(south, 'r' | '#' | 'v' | '+' | 'd'));
                let h = WALL + 0.12;
                return Cell::of(Shape::Block { back: h, ridge: (0.0, 0.0), front: h, top, face, face_at, ground: ground.clone(), trim });
            }
            let high = |t: f32| roof(t / long, long);
            let peak = (RIDGE * long - up as f32) / deep;
            let ridge = if peak > 0.02 && peak < 0.98 { (peak, high(RIDGE * long)) } else { (0.0, 0.0) };
            Cell::of(Shape::Block { back: high(up as f32), ridge, front: high(up as f32 + deep), top, face, face_at, ground: ground.clone(), trim })
        };
        let above = || (1..12).take_while(|k| at(0, -k) == 'r').count() as i32;
        match ch {
            ' ' => Cell::of(Shape::Void),
            // Deep in the wall there is nothing to see.
            '#' | 'v' | '^' if inside && (-1..=1).all(|dy| (-1..=1).all(|dx| wall(at(dx, dy)) || at(dx, dy) == '+')) && self.map.kind != "arena" => Cell::of(Shape::Void),
            // Inside, a wall that has the room behind it is cut down to its foot.
            '#' | 'v' | '^' if inside || (self.map.kind == "dungeon" && ch != '^') => {
                // The next ones behind it (nearer to us) step up to their full height.
                let deep = (1..4).take_while(|k| wall(at(0, -k))).count();
                let h = if self.map.kind == "arena" { 2.6 } else { [if inside { 0.2 } else { 0.35 }, 0.62, 1.15, 1.15][deep] };
                block(h, cap(), face(if ch == '^' { '#' } else { ch }), 16)
            }
            // The walls of a city, and trees that stand like a wall.
            '^' if self.map.kind != "world" && matches!(self.map.theme.as_str(), "city" | "sylvar" | "desert_city") => {
                let h = if crate::db::walkable(north) { 0.6 } else { 1.7 };
                let mut c = block(h, if self.map.theme == "city" { cap() } else { slope() }, face(if flat_roofs { '#' } else { '^' }), 16);
                if let (Shape::Block { trim, .. }, true) = (&mut c.shape, flat_roofs) {
                    let ends = |dx: i32, dy: i32| !matches!(at(dx, dy), '^' | '#' | 'r' | 'v');
                    *trim = Trim { left: ends(-1, 0), right: ends(1, 0), back: ends(0, -1), front: ends(0, 1), glow };
                }
                c
            }
            // A door in a wall at our left or right is seen from its edge; one in the wall
            // before us is where that wall has a gap.
            '+' if wall(north) && wall(south) && !matches!(north, 'r') => {
                let run = Run { fence: false, spr: face('+'), from: 0, to: 16, thick: 0.2 };
                Cell { run: Some(run), ..flat(ground.clone(), 0.0) }
            }
            '+' if inside && crate::db::walkable(north) => flat(ground.clone(), 0.0),
            '+' | 'd' if inside && !wall(south) && !crate::db::walkable(north) => block(1.15, cap(), face(ch), 5),
            'r' => {
                let (up, down) = (above(), (1..12).take_while(|k| at(0, *k) == 'r').count() as i32);
                let walled = matches!(at(0, down + 1), '#' | 'v' | '+' | 'd');
                let long = (up + down + 1) as f32 + if walled { 5.0 / 16.0 } else { 0.0 };
                let mut c = roofed(slope(), face('#'), 16, up, long);
                if let Some((dx, high)) = self.chimney(x, y) {
                    let name = if self.map.theme == "snow" { "tile.snow.chimney" } else { "tile.obj.chimney" };
                    c.stands = self.sprite_of(name).map(|spr| Stands { spr, size: 1.1, at: (dx, 0.0), up: high });
                }
                if flat_roofs {
                    // Domes: a large one in the middle, or a row of them, with smaller ones
                    // beside it; and what people keep on their roofs.
                    let side = |d: i32| (1..12).take_while(|k| at(d * k, 0) == 'r').count() as i32;
                    let (l, w, deep) = (side(-1), side(-1) + side(1) + 1, up + down + 1);
                    let house = hash(x - l, y - up);
                    let even = if w % 2 == 0 { -0.5 } else { 0.0 };
                    let off = l - w / 2;
                    let middle = up == deep / 2;
                    let dome = |size: f32, dx: f32| Some(("tile.desert_city.dome", size, dx));
                    let thing = match (house % 3, w) {
                        _ if w < 3 => if middle && l == 0 { dome(1.0, if w == 2 { 0.5 } else { 0.0 }) } else { None },
                        // Three alike in a row.
                        (0, 5..) if middle && matches!(off, -2 | 0 | 2) && (off < 2 || w % 2 == 1 || w > 5) => dome(1.35, even),
                        // A large one between small ones.
                        (_, 5..) if middle && off == 0 => dome(1.9, even),
                        (1 | 2, 5..) if middle && (l == 0 || l == w - 1) => dome(0.95, if l == 0 { 0.15 } else { -0.15 }),
                        (_, 3 | 4) if middle && l == 0 => dome(1.35, 0.3),
                        (_, 3 | 4) if middle && l == w - 1 => dome(0.95, -0.15),
                        // By the front edge, clear of the domes.
                        _ if deep > 2 && down == 0 && l == if house % 2 == 0 { 1 } else { w - 2 } => Some((["tile.obj.pot", "tile.obj.jars", "tile.obj.crate"][(house / 3 % 3) as usize], 0.62, 0.0)),
                        _ => None,
                    };
                    c.stands = thing.and_then(|(name, size, dx)| Some(Stands { spr: self.sprite_of(name)?, size, at: (dx, 0.0), up: WALL + 0.12 }));
                }
                c
            }
            // The front of a house stands back a little, so that one can stand at the door.
            '#' | 'v' | '+' | 'd' if matches!(north, 'r' | '#' | 'v') => match above() {
                0 => block(WALL, cap(), face(ch), 5),
                up => roofed(slope(), face(ch), 5, up, up as f32 + 5.0 / 16.0),
            },
            '#' | 'v' => block(WALL, cap(), face(ch), 16),
            // A cave in the foot of a mountain.
            'd' if north == '^' => Cell { stands: Some(Stands { spr: face('d'), size: 1.25, at: (0.0, 0.0), up: 0.0 }), ..flat(ground.clone(), 0.0) },
            '~' => flat(own(ch), -0.22),
            '-' => flat(own(ch), -0.08),
            'f' if !matches!(self.map.theme.as_str(), "forest") && self.map.kind != "world" => {
                let spr = self.tile_sprite('f', x, y).unwrap_or_else(blank);
                let to = |dx: i32, dy: i32| at(dx, dy) == 'f';
                let (n, s, w, e) = (to(0, -1), to(0, 1), to(-1, 0), to(1, 0));
                let mut c = flat(ground.clone(), 0.0);
                if n || s {
                    // It stands where the rest of the fence does, 14/16 from the back.
                    c.run = Some(Run { fence: true, spr: spr.clone(), from: if n { 0 } else { 13 }, to: if s { 16 } else { 14 }, thick: 0.15 });
                }
                if w || e || !(n || s) {
                    // Only the half that goes on.
                    let half = (n || s) && w != e;
                    let part = if half { self.made.borrow_mut().half(&spr, e, || Rc::new(Sprite { w: 16, h: 16, px: spr.px.iter().enumerate().map(|(i, p)| if (i % 16 < 7 && e) || (i % 16 > 8 && w) { gfx::CLEAR } else { *p }).collect() })) } else { spr.clone() };
                    c.stands = Some(Stands { spr: part, size: 1.0, at: (0.0, 0.0), up: 0.0 });
                }
                c
            }
            _ => match tall(ch) {
                None => flat(own(ch), 0.0),
                Some(size) => {
                    if let Some(p) = self.prop(ch, x, y) {
                        return Cell { prop: Some(p), ..flat(ground.clone(), 0.0) };
                    }
                    let moves = self.tile_act(ch, x, y).is_some() && self.on_page(x, y);
                    let size = if self.map.kind == "world" { size * if ch == '^' { 1.15 } else { 0.9 } } else { size };
                    let (off, more) = self.grown(ch, x, y);
                    let own = own(ch);
                    let stands = (!moves).then(|| Stands { spr: self.made.borrow_mut().cut(&own, &ground), size: size * more, at: off, up: 0.0 });
                    Cell { stands, ..flat(ground.clone(), 0.0) }
                }
            },
        }
    }

    /// The part of the picture that shows the map.
    pub(crate) fn view(&self) -> Rect {
        if self.tall { TALL } else { VIEW }
    }

    /// Where a finger leaves ink.
    fn ink_area(&self) -> Rect {
        match &self.mode {
            Mode::Menu(m) => m.sheet().unwrap_or(VIEW),
            Mode::Craft(m) => m.sheet().unwrap_or(VIEW),
            _ => self.view(),
        }
    }

    /// Is a tile seen: on the page, or before it where the view is tall?
    pub(crate) fn seen(&self, x: i32, y: i32) -> bool {
        self.on_page(x, y) || (self.tall && x.div_euclid(PAGE_W) == self.page.0 && (0..9).contains(&(y - (self.page.1 + 1) * PAGE_H)))
    }

    fn on_page(&self, x: i32, y: i32) -> bool {
        (x.div_euclid(PAGE_W), y.div_euclid(PAGE_H)) == self.page
    }

    /// The ground and all that stands on it for good; and those who move, on the stage.
    fn paint_view(&mut self) {
        if self.map.w == 0 {
            // Before the first page: the Blank.
            self.canvas.fill_rect(self.view(), 255);
            self.icon("ui.emblem", W / 2 - 192, 150, 6, Act::Float { row: 28 });
            gfx::rule(&mut self.canvas, 150, 660, W - 300);
            return;
        }
        if self.blackout || self.blind {
            self.canvas.fill_rect(self.view(), 0);
            return;
        }
        self.look();
        let dio = self.stage.dio.clone();
        for y in 0..self.view().h as i32 {
            let (from, to) = ((y * diorama::VW) as usize, ((VIEW.y + y) * W + VIEW.x) as usize);
            // (Jolted, a little of it is out of the view, and as much is white.)
            let (w, j) = (diorama::VW as usize, self.staged.jolt);
            let (l, r) = (j.max(0) as usize, (-j).max(0) as usize);
            self.canvas.pixels[to + l..to + w - r].copy_from_slice(&dio.px[from + r..from + w - l]);
        }
        if self.map.verso {
            self.canvas.invert_rect(self.view());
        }
        self.cast_view();
    }

    /// Have the diorama of where the party is: made when the page, the map or (in the
    /// dark) the place of the lamp is another. What of the view is another then?
    fn look(&mut self) -> Option<Rect> {
        let lamp = if self.map.dark > 0 { (self.save.x, self.save.y) } else { (0, 0) };
        let key = format!("{} {:?} {:?} {} {} {} {:?}", self.map.id, self.page, lamp, self.night_key(), self.save.tiles.len() + self.save.settings.folded as usize * 100_000 + (self.save.glow > 0) as usize * 1_000_000, self.ambient(), self.weather()) + &format!(" {}", self.odd_key());
        if key == self.dio_key {
            return None;
        }
        // What stands there is looked up once, and not again when only the light changes.
        let place = format!("{} {:?} {} {} {} {}", self.map.id, self.page, self.save.tiles.len() + self.staged.tiles * 10_000, self.save.settings.folded, self.evening(), self.night_key() * 2 + self.lamps_out() as usize + self.staged.more.colour as usize * 1000);
        if place != self.land.0 || self.dio_key.is_empty() {
            let land = Land::new(if self.save.settings.folded { TALL.h } else { VIEW.h } as i32, self.camera(), self.page.0 * PAGE_W, self.page.1 * PAGE_H, |x, y| self.whiten(x, y, self.cell(x, y)), &mut |s, n| self.made.borrow_mut().soft(s, n));
            self.land = (place, land);
        }
        // Into the room of the last one, unless somebody still looks at that.
        let mut d = Rc::try_unwrap(std::mem::take(&mut self.stage.dio)).unwrap_or_default();
        let changed = d.draw(&self.land.1, &self.sky());
        self.stage.dio = Rc::new(d);
        self.dio_key = key;
        Some(changed)
    }

    /// A small room is seen from nearer.
    fn camera(&self) -> Cam {
        if self.map.kind != "interior" || self.map.w > PAGE_W || self.map.h > PAGE_H {
            return Cam::default();
        }
        let room: Vec<(i32, i32)> = (0..self.map.h).flat_map(|y| (0..self.map.w).map(move |x| (x, y))).filter(|(x, y)| !matches!(self.map.tile(*x, *y), '#' | 'v' | '^' | ' ')).collect();
        let (Some(x0), Some(x1), Some(y0), Some(y1)) = (room.iter().map(|p| p.0).min(), room.iter().map(|p| p.0).max(), room.iter().map(|p| p.1).min(), room.iter().map(|p| p.1).max()) else { return Cam::default() };
        Cam::on(x0, y0, x1, y1)
    }

    /// A thing without the ground behind it, made once: a picture made anew is another
    /// picture to the stage, which then draws it again at every step.
    fn cut(&mut self, spr: &Rc<Sprite>, ground: &Rc<Sprite>) -> Rc<Sprite> {
        self.made.borrow_mut().cut(spr, ground)
    }

    /// How a tile of this kind moves, if it does.
    fn tile_act(&self, ch: char, x: i32, y: i32) -> Option<Act> {
        let phase = hash(x, y) as u64 % 4000;
        let world = self.map.kind == "world";
        Some(match ch {
            '~' => Act::Water { row: y },
            '-' if !world => Act::Water { row: y },
            '"' | '*' => Act::Wind { at: (x, y), slow: false },
            // (Trees stand still: a wood of them, each drawn again at every step, is what made
            // walking slow on the device.)
            'h' | 'l' => Act::Flame { phase },
            _ => return None,
        })
    }

    /// Put a picture upright on the page: `at` tiles from its corner, `size` tiles large.
    fn stand(&mut self, spr: Rc<Sprite>, at: (f32, f32), size: f32, how: Blit, act: Act, ghost: bool) {
        let (u, v) = at;
        let mut r = self.stage.dio.cam.standing(u, v, size);
        r.x += self.staged.jolt;
        let on = On::Upright { size: (r.w as i32, r.h as i32), depth: diorama::depth_at(v) + 1, ghost, shadow: true };
        // Where one walks from, as a place on the screen too.
        let act = match act {
            Act::Person { phase, from, since, takes, idle } => {
                let f = self.stage.dio.cam.standing(from.0 as f32 + 0.5, from.1 as f32 + FOOT, size);
                Act::Person { phase, from: (f.x + VIEW.x + (f.w as i32 - r.w as i32) / 2, f.bottom() - r.h as i32 + VIEW.y), since, takes, idle }
            }
            a => a,
        };
        self.stage.cast.push(Actor { how, on, ..Actor::new(spr, r.x + VIEW.x, r.y + VIEW.y, 3, act, self.view()) });
    }

    /// Bring on all that moves on the page: water, grass, fires, people, the leader.
    fn cast_view(&mut self) {
        if self.map.w == 0 || self.blackout || self.blind {
            return;
        }
        let begun = self.stage.cast.len();
        let (ox, oy) = (self.page.0 * PAGE_W, self.page.1 * PAGE_H);
        let me = (self.save.x, self.save.y);
        let invert = self.map.verso;
        let sky = self.sky();
        let bright = |x: i32, y: i32| diorama::lit(&sky, (x - ox) as f32 + 0.5, (y - oy) as f32 + 0.7);
        // People are seen a little better than the ground they stand on.
        let least = if self.map.dark > 0 { 0.0 } else { 0.66 };
        let dim = |x: i32, y: i32| ((1.0 - bright(x, y).max(least)) * 255.0) as u8;
        let plain = |x: i32, y: i32| Blit { invert, dim: dim(x, y), ..Default::default() };
        for my in oy..oy + PAGE_H {
            for mx in ox..ox + PAGE_W {
                let ch = self.map.tile(mx, my);
                if ch == 'r' && !invert {
                    if let (Some((dx, high)), Some(smoke)) = (self.chimney(mx, my), self.sprite_of("fx.smoke")) {
                        let cam = self.stage.dio.cam;
                        let (x, y, s) = cam.project((mx - ox) as f32 + 0.5 + dx, (my - oy) as f32 + 0.86, high + 1.0);
                        let scale = if s > 0.8 { 2 } else { 1 };
                        let how = Blit { dim: dim(mx, my) / 2, ..Default::default() };
                        for puff in 0..2 {
                            let act = Act::Smoke { phase: hash(mx, my) as u64 % 1300 + puff * 2600 };
                            self.stage.cast.push(Actor { how, ..Actor::new(smoke.clone(), x as i32 - 6 * scale + VIEW.x, y as i32 - 13 * scale + VIEW.y, scale, act, self.view()) });
                        }
                    }
                }
                let Some(act) = self.tile_act(ch, mx, my).filter(|_| bright(mx, my) > 0.05) else { continue };
                let (Some(spr), Some(ground)) = (self.turned(ch, mx, my), self.turned('.', mx, my)) else { continue };
                // (On the Verso all is the negative, and there it is the lit glass that must be made
                // white. In Asterane lamps burn dark.)
                let out = ch == 'l' && self.lamp_out(mx, my);
                let act = if out { Act::Still } else { act };
                let spr = if ch == 'l' && out != (invert && self.map.theme != "asterane") { self.made.borrow_mut().unlit(&spr) } else { spr };
                let white = self.white(mx, my);
                let pale = |g: &Game, s: Rc<Sprite>| if white { g.made.borrow_mut().white(&s) } else { s };
                let (spr, ground) = (pale(self, spr), pale(self, ground));
                if let Some(p) = self.prop(ch, mx, my) {
                    // The fire in a hearth, if one sees into it.
                    if p.way == Way::South {
                        let cam = self.stage.dio.cam;
                        let (u, v) = ((mx - ox) as f32, (my - oy) as f32 + p.v1);
                        let (l, foot, _) = cam.project(u + p.x0, v, 0.0);
                        let (r, top, _) = cam.project(u + p.x1, v, p.high);
                        let (l, r, top, foot) = (l.round() as i32, r.round() as i32, top.round() as i32, foot.round() as i32);
                        let on = On::Upright { size: (r - l, foot - top), depth: diorama::depth_at(v) + 1, ghost: false, shadow: false };
                        self.stage.cast.push(Actor { how: plain(mx, my), on, ..Actor::new(pale(self, p.front), l + VIEW.x, top + VIEW.y, 3, act, self.view()) });
                    }
                    continue;
                }
                if let Some(size) = tall(ch) {
                    let size = if self.map.kind == "world" { size * 0.9 } else { size };
                    let (off, more) = self.grown(ch, mx, my);
                    let cut = self.cut(&spr, &ground);
                    self.stand(cut, ((mx - ox) as f32 + 0.5 + off.0, (my - oy) as f32 + 0.86 + off.1), size * more, plain(mx, my), act, false);
                } else if let Some(area) = self.stage.dio.area.get(&diorama::id(mx, my)).copied() {
                    let how = Blit { invert, ..Default::default() };
                    self.stage.cast.push(Actor { blink: Some(ground), how, on: On::Ground(diorama::id(mx, my)), ..Actor::new(spr, 0, 0, 3, act, area.intersect(&self.view())) });
                }
            }
        }
        let at = |x: i32, y: i32| ((x - ox) as f32 + 0.5, (y - oy) as f32 + FOOT);
        let now = self.now_ms;
        self.slides.retain(|_, (_, since, takes)| now < *since + *takes);
        for i in 0..self.map.ents.len() {
            let e = self.map.ents[i].clone();
            if !self.seen(e.x, e.y) || bright(e.x, e.y) <= 0.05 || !self.ent_live(&e) {
                continue;
            }
            let phase = hash(e.x * 7 + i as i32, e.y) as u64 % 4000;
            let how = plain(e.x, e.y);
            let still = |g: &mut Game, name: &str, size: f32| {
                if let Some(spr) = g.sprite_of(name) {
                    g.stand(spr, at(e.x, e.y), size, how, Act::Still, false);
                }
            };
            match &e.kind {
                EntKind::Npc(_) if self.lies(i) => {}
                // One of the great beasts, as large as it is.
                EntKind::Npc(id) if self.db.npcs.get(id).is_some_and(|n| n.sprite.starts_with("mon.")) => {
                    if let Some(s) = self.sprite_of(&self.db.npcs[id].sprite.clone()) {
                        let size = PERSON * s.h as f32 / 28.0;
                        let s = self.staged_look(id, &s).unwrap_or(s);
                        self.stand(s, at(e.x, e.y), size, how, Act::Still, true);
                    }
                }
                EntKind::Npc(id) => {
                    // (A monster that waits to be fought is as large as its picture.)
                    let foe = self.db.monsters.get(id).filter(|_| !self.db.npcs.contains_key(id));
                    let spr = self.db.npcs.get(id).map(|n| &n.sprite).or(foe.map(|m| &m.sprite)).map_or("char.villager_m".to_string(), |s| s.clone());
                    let is_foe = foe.is_some();
                    let large = self.db.npcs.get(id).map_or(0.0, |n| n.size);
                    // (The Faded are drawn pale: once more, and they were white on white.)
                    let pale = spr.ends_with("ghost") || self.db.npcs.get(id).is_some_and(|n| n.white);
                    let (from, since, takes) = self.slides.get(&Some(i)).copied().unwrap_or(((e.x, e.y), 0, 0));
                    let act = Act::Person { phase, from: (from.0 - ox, from.1 - oy), since, takes, idle: life::idle_of(&spr) };
                    let (side, mirror) = side_of(self.facing.get(&i).copied().unwrap_or(0));
                    let turned = self.sprite_of(&format!("{spr}.{side}"));
                    let mirror = mirror && turned.is_some();
                    if let Some(s) = turned.or_else(|| self.sprite_of(&format!("{spr}.d"))).or_else(|| self.sprite_of(&spr)).or_else(|| self.sprite_of("char.villager_m.d")) {
                        let (s, act) = if let Some(s) = self.staged_look(id, &s) { (s, Act::Still) } else if self.is_down(i) { (crime::kneeling(&s), act) } else { self.dozing(i, &format!("{spr}.{side}"), &s, act) };
                        // (The sixth god is no larger in his picture than others are; a beast that is looks it.)
                        let size = match () {
                            _ if large > 0.0 => PERSON * large,
                            _ if spr == "char.oblivar" => 3.4,
                            _ if is_foe => PERSON * (s.w as f32 / 32.0).max(1.0),
                            _ if s.w > 16 => s.w as f32 / 20.0,
                            _ => PERSON,
                        };
                        self.stand(s, at(e.x, e.y), size, Blit { pale, mirror, ..how }, act, true);
                        // Who looks our way can look aside.
                        if side == "d" && !self.abed(i) {
                            let aside = self.sprite_of(&format!("{spr}.l"));
                            if let Some(a) = self.stage.cast.last_mut() {
                                a.blink = aside;
                            }
                        }
                    }
                }
                EntKind::Chest { .. } => {
                    let open = self.save.var(&self.flag_of(&e, 'c')) != 0;
                    still(self, if open { "tile.chest.open" } else { "tile.chest" }, 0.95);
                }
                EntKind::Thing(what) if what == "fire" => {
                    if let Some(spr) = self.sprite_of("tile.fire") {
                        let phase = hash(e.x, e.y) as u64 % 560;
                        self.stand(spr, at(e.x, e.y), 1.5, how, Act::Flame { phase }, false);
                    }
                }
                EntKind::Thing(what) if what == "lantern" => {
                    still(self, "tile.home.lamp_brass", 0.7);
                }
                EntKind::Thing(what) if what.starts_with('=') => self.cast_shown(what, e.x, e.y, how),
                EntKind::Thing(what) if airy(&e.kind) => {
                    let Some((name, size, down)) = scene::more::prop(what) else { continue };
                    let Some(spr) = self.sprite_of(name) else { continue };
                    let act = match name {
                        "tile.thin" => Act::Shimmer { phase },
                        n if n.contains("lamp") || n == "tile.fire" => Act::Flame { phase },
                        _ => Act::Still,
                    };
                    self.stand(if down { scene::laid(&spr) } else { spr }, at(e.x, e.y), size, Blit { pale: name.starts_with("mon.") && self.white(e.x, e.y), ..how }, act, false);
                }
                EntKind::Thing(what) if scene::thing_size(what).is_some() => {
                    let name = if self.sprites.has(&format!("tile.{what}")) { format!("tile.{what}") } else { format!("icon.{what}") };
                    if let (Some(spr), Some(size)) = (self.sprite_of(&name), scene::thing_size(what)) {
                        // (White on both sides of the page: paper, daylight, masks.)
                        self.stand(spr, at(e.x, e.y), size, Blit { invert: false, ..how }, Act::Still, false);
                    }
                }
                EntKind::Thing(what) if what.contains(':') => {
                    let (lies, name) = what.split_once(':').unwrap_or(("", what));
                    if let Some(name) = scene::thing_sprite(name, &|n| self.sprites.has(n)) {
                        still(self, &name, if lies == "prop" { 0.8 } else if name.ends_with("shelf") || name.starts_with("icon") { 1.2 } else { 1.7 });
                    }
                }
                EntKind::Thing(what) if what == "cold" => {}
                EntKind::Thing(what) if scene::full(what) => {
                    let size = match what.split('.').next() {
                        Some("icon") => 0.7,
                        Some("mon") => 1.4,
                        _ => 1.0,
                    };
                    still(self, what, size);
                }
                EntKind::Thing(what) => {
                    let open = if what == "coffer" && self.coffer_open() { ".open" } else { "" };
                    still(self, &format!("tile.{}{open}", jobs::sprite_of(what)), if what == "board" { 1.3 } else { 0.95 });
                }
                EntKind::Secret(_) => {
                    still(self, "tile.secret", 0.9);
                }
                EntKind::Sign(_) => {
                    if let Some(spr) = self.turned('s', e.x, e.y) {
                        self.stand(spr, at(e.x, e.y), 1.0, how, Act::Still, false);
                    }
                }
                EntKind::Thin { .. } => {
                    if let Some(spr) = self.sprite_of("tile.thin") {
                        self.stand(spr, at(e.x, e.y), 1.0, how, Act::Shimmer { phase }, false);
                    }
                }
                EntKind::Rub { .. } => {
                    let found = self.save.var(&self.flag_of(&e, 'r')) != 0;
                    still(self, if found { "tile.rub" } else { "tile.rub.faint" }, 1.0);
                    if let Some(On::Upright { shadow, .. }) = self.stage.cast.last_mut().map(|a| &mut a.on) {
                        *shadow = false;
                    }
                }
                EntKind::Warp { .. } if self.map.kind == "world" => {
                    still(self, &format!("tile.w.{}", map::place_icon(e.sym)), 1.5);
                }
                _ => {}
            }
        }
        // The leader.
        if self.unseen() {
            self.stage.cast[begun..].sort_by_key(|a| if let On::Upright { depth, .. } = a.on { depth } else { 0 });
            return self.cast_weather(self.view());
        }
        let lead = self.save.party.first().cloned().unwrap_or_else(|| "wren".into());
        let on_water = self.map.tile(me.0, me.1) == '~';
        let base = if on_water { "char.ship".to_string() } else { self.db.heroes.get(&lead).map_or("char.wren".into(), |h| h.sprite.clone()) };
        let (suffix, mirror) = side_of(self.save.dir);
        let (from, since, takes) = self.slides.get(&None).copied().unwrap_or((me, 0, 0));
        let act = Act::Person { phase: self.save.steps as u64, from: (from.0 - ox, from.1 - oy), since, takes, idle: if on_water { life::Idle::None } else { life::Idle::Look } };
        if let Some(spr) = self.sprite_of(&format!("{base}.{suffix}")).or_else(|| self.sprite_of(&format!("{base}.d"))) {
            let spr = if self.save.sneak { crime::crouching(&spr) } else { self.staged_look("hero", &spr).unwrap_or(spr) };
            self.stand(spr, at(me.0, me.1), PERSON, Blit { mirror, invert, ..Default::default() }, act, true);
            if suffix == "d" {
                let aside = self.sprite_of(&format!("{base}.l"));
                if let Some(a) = self.stage.cast.last_mut() {
                    a.blink = aside;
                }
            }
        }
        // From the back to the front; the ground first.
        self.stage.cast[begun..].sort_by_key(|a| match a.on {
            On::Upright { depth, .. } => depth,
            _ => 0,
        });
        self.cast_weather(self.view());
        self.cast_bubbles();
        // Where the quest goes on.
        if self.in_view_lead() {
            let lead = self.lead().filter(|l| l.at != Some(me));
            if let Some((x, y)) = lead.and_then(|l| l.at) {
                let (dx, dy) = (x.div_euclid(PAGE_W) - self.page.0, y.div_euclid(PAGE_H) - self.page.1);
                let mid = |a: i32, len: u32| a + len as i32 / 2 - 24;
                let (icon, px, py, scale) = match (dx, dy) {
                    (0, 0) => {
                        let (u, v) = at(x, y);
                        let r = self.stage.dio.cam.standing(u, v, PERSON);
                        ("icon.arrow.d", r.x + r.w as i32 / 2 - 16 + VIEW.x, (r.y + VIEW.y - 36).max(VIEW.y + 2), 2)
                    }
                    // On another page of the map: at the edge that leads there.
                    (1.., _) => ("icon.arrow.r", VIEW.x + VIEW.w as i32 - 52, mid(VIEW.y, VIEW.h) + 130, 3),
                    (..=-1, _) => ("icon.arrow.l", VIEW.x + 4, mid(VIEW.y, VIEW.h) + 130, 3),
                    (_, 1..) => ("icon.arrow.d", mid(VIEW.x, VIEW.w), self.view().bottom() - 52, 3),
                    _ => ("icon.arrow.u", mid(VIEW.x, VIEW.w), VIEW.y + 200, 3),
                };
                self.act(icon, px, py, scale, Blit::default(), Act::Hint { every: 420 }, self.view());
            }
        }
    }

    /// The tile of the map that is seen at a place on the screen: whoever stands there,
    /// else the ground, the wall or the roof.
    fn tile_at(&self, x: i32, y: i32) -> Option<(i32, i32)> {
        let (vx, vy) = (x - VIEW.x, y - VIEW.y);
        let (ox, oy) = (self.page.0 * PAGE_W, self.page.1 * PAGE_H);
        let someone = self.map.ents.iter().filter(|e| self.seen(e.x, e.y) && matches!(e.kind, EntKind::Npc(_) | EntKind::Chest { .. } | EntKind::Sign(_) | EntKind::Thing(_) | EntKind::Rub { .. }) && self.ent_live(e)).filter(|e| self.stage.dio.cam.standing((e.x - ox) as f32 + 0.5, (e.y - oy) as f32 + FOOT, PERSON).contains(vx, vy)).max_by_key(|e| e.y);
        if let Some(e) = someone {
            return Some((e.x, e.y));
        }
        let o = self.stage.dio.owner.get((vy * diorama::VW + vx) as usize).copied().filter(|o| *o != 0)?;
        let t = diorama::tile_of(o);
        self.map.inside(t.0, t.1).then_some(t)
    }

    /// Where on the screen a tile of this page is (its middle), for tests.
    pub fn spot_of(&self, x: i32, y: i32) -> (i32, i32) {
        let (px, py, _) = self.stage.dio.cam.project((x - self.page.0 * PAGE_W) as f32 + 0.5, (y - self.page.1 * PAGE_H) as f32 + 0.6, 0.0);
        (px as i32 + VIEW.x, py as i32 + VIEW.y)
    }

    /// Something drawn over the view without a ground of its own: black, with a white edge
    /// so that it can be read over anything.
    fn sign(&mut self, key: &str, w: i32, h: i32, draw: impl FnOnce(&mut Canvas, &mut Text, &Sprites)) -> Rc<Sprite> {
        if let Some(s) = self.signs.get(key) {
            return s.clone();
        }
        let mut c = Canvas::new(w as u32, h as u32);
        c.fill(136);
        draw(&mut c, &mut self.text, &self.sprites);
        let ink = |x: i32, y: i32| x >= 0 && y >= 0 && x < w && y < h && c.pixels[(y * w + x) as usize] != 136;
        let mut px = vec![gfx::CLEAR; (w * h) as usize];
        // Three dots round every dot of ink; and the ink on that.
        for (x, y) in (0..h).flat_map(|y| (0..w).map(move |x| (x, y))).filter(|(x, y)| ink(*x, *y)) {
            for (dy, far) in [(-3, 1), (-2, 2), (-1, 3), (0, 3), (1, 3), (2, 2), (3, 1)].into_iter().filter(|(dy, _)| (0..h).contains(&(y + dy))) {
                let row = (y + dy) * w;
                px[(row + (x - far).max(0)) as usize..=(row + (x + far).min(w - 1)) as usize].fill(15);
            }
        }
        for (p, v) in px.iter_mut().zip(&c.pixels).filter(|(_, v)| **v != 136) {
            *p = v / 17;
        }
        let s = Rc::new(Sprite { w, h, px });
        if self.signs.len() > 40 {
            self.signs.clear();
        }
        self.signs.insert(key.to_string(), s.clone());
        s
    }

    /// The name of the place, the hour, the moon and the gold, over the view.
    pub(crate) fn paint_status(&mut self) {
        if self.map.w == 0 {
            // Before the first page there is no place, no hour and no purse.
            return;
        }
        let env = self.env();
        // (By tens: a figure that changed every second would wear out its dots.)
        let (hour, minute, moon) = (env.hour(), env.minute() / 10 * 10, env.moon());
        let within = rect(0, 0, W, H);
        let name = self.map.name.clone();
        let flourish = |c: &mut Canvas, x: i32, y: i32, w: i32| {
            // A line that thins out, and a knot in the middle.
            c.fill_rect(rect(x, y, w, 3), 0);
            c.fill_rect(rect(x + 14, y + 6, w - 28, 1), 0);
            for k in 0..9 {
                let half = 8 - (k - 4i32).abs() * 2;
                c.fill_rect(rect(x + w / 2 - half, y - 3 + k, half * 2 + 1, 1), 0);
            }
            for e in [x, x + w] {
                c.fill_circle(e as f32, y as f32 + 1.0, 4.5, 0);
            }
        };
        let (style, k) = self.style_for(&name, 464, &[gfx::HEAD, gfx::NAME, gfx::UI]);
        let tw = (self.text.width(&name, &style) as i32 + 6).min(470);
        let s = self.sign(&format!("place {name}"), tw + 70, 66, |c, t, _| {
            gfx::text_in(c, t, &name, &style, rect(58, 6 + k * 5, tw + 6, 40 - k * 5), Align::Left, Some(1));
            flourish(c, 62, 50, tw.max(60) - 8);
        });
        self.stage.cast.push(Actor::new(s, 10, 8, 1, Act::Still, within));
        // The flag, over a white shape of itself.
        let rim = self.sign("flag", 60, 60, |c, _, sprites| {
            if let Some(f) = sprites.get("icon.flag") {
                gfx::blit(c, f, 6, 6, 3, Blit::default());
                c.pixels.iter_mut().filter(|p| **p != 136).for_each(|p| *p = 255);
            }
        });
        self.stage.cast.push(Actor::new(rim, 10, 8, 1, Act::Still, within));
        self.icon("icon.flag", 16, 14, 3, Act::Flag { since: self.arrived });
        let time = clock(hour, minute, self.save.settings.clock24);
        let tw = self.text.width(&time, &gfx::HEAD) as i32 + 6;
        let w = tw + 74;
        let s = self.sign(&format!("time {time} {moon}"), w, 66, |c, t, sprites| {
            gfx::text_in(c, t, &time, &gfx::HEAD, rect(8, 6, tw + 6, 40), Align::Left, Some(1));
            if let Some(m) = sprites.get(&format!("icon.moon.{moon}")) {
                gfx::blit(c, m, tw + 18, 4, 3, Blit::default());
            }
            flourish(c, 12, 50, tw - 4);
        });
        self.stage.cast.push(Actor::new(s, W - w - 8, 8, 1, Act::Still, within));
        let gold = self.save.gold.to_string();
        let tw = self.text.width(&gold, &gfx::HEAD) as i32 + 6;
        let s = self.sign(&format!("gold {gold}"), tw + 14, 48, |c, t, _| {
            gfx::text_in(c, t, &gold, &gfx::HEAD, rect(6, 4, tw + 6, 40), Align::Left, Some(1));
        });
        self.stage.cast.push(Actor::new(s, W - tw - 24, 72, 1, Act::Still, within));
        // The coin turns over when there is more in the purse, or less.
        if self.purse.0 != self.save.gold {
            self.purse = (self.save.gold, if self.purse.0 < 0 { 0 } else { self.now_ms.max(1) });
        }
        let rim = self.sign("rim", 48, 48, |c, _, _| c.fill_circle(24.0, 24.0, 20.0, 255));
        self.stage.cast.push(Actor::new(rim, W - tw - 74, 72, 1, Act::Still, within));
        self.icon("icon.coin", W - tw - 66, 80, 2, Act::Coin { since: self.purse.1 });
    }

    /// The tab that folds the panel away, or brings it back; and folded, how the party is.
    fn paint_tab(&mut self) {
        let folded = self.save.settings.folded;
        let y = if folded { H - 58 } else { PANEL.y - 30 };
        let r = rect(W / 2 - 56, y, 112, if folded { 52 } else { 40 });
        self.act_drawn(r, Act::Still, |g| {
            gfx::plate(&mut g.canvas, r, 255, 3);
            let icon = if folded { "icon.arrow.u" } else { "icon.arrow.d" };
            g.sprite(icon, r.x + 40, r.y + if folded { 8 } else { 2 }, 2, Blit::default());
            g.hit(rect(r.x - 14, r.y - 12, 140, r.h as i32 + 16), 16);
        });
        if !folded {
            return;
        }
        let db = self.db.clone();
        let rows: Vec<(String, [i32; 4])> = self.save.active().iter().map(|h| (db.heroes.get(&h.id).map_or(String::new(), |d| d.face.clone()), [h.hp, h.stats(&db)[0], h.mp, h.stats(&db)[1]])).collect();
        for (i, (face, [hp, mhp, mp, mmp])) in rows.into_iter().enumerate() {
            let x = if i < 2 { 12 + i as i32 * 164 } else { W - 338 + (i as i32 - 2) * 164 };
            let r = rect(x, H - 62, 156, 56);
            self.act_drawn(r, Act::Still, |g| {
                gfx::plate(&mut g.canvas, r, 255, 3);
                g.sprite(&face, r.x + 8, r.y + 9, 1, Blit::default());
                gfx::bar(&mut g.canvas, rect(r.x + 48, r.y + 11, 96, 13), hp, mhp, 0);
                gfx::bar(&mut g.canvas, rect(r.x + 48, r.y + 29, 96, 11), mp, mmp, 102);
            });
        }
    }

    /// Health and Ink, each with its picture: two bars in `r`.
    #[allow(clippy::too_many_arguments)]
    pub(crate) fn paint_bars(&mut self, whose: &str, r: Rect, hp: i32, mhp: i32, mp: i32, mmp: i32) {
        let half = r.h as i32 / 2;
        let num = 96;
        for (k, (icon, a, b, grey)) in [("icon.heart", hp, mhp, 0u8), ("icon.ink", mp, mmp, 102)].into_iter().enumerate() {
            let y = r.y + k as i32 * half;
            if k == 0 && a > 0 && a * 4 <= b {
                // The heart races when little is left.
                self.icon(icon, r.x, y + half / 2 - 16, 2, Act::Bob { phase: 0, every: 260 });
            } else {
                self.sprite(icon, r.x, y + half / 2 - 16, 2, Blit::default());
            }
            self.live_bar(&format!("{whose}.{icon}"), rect(r.x + 38, y + half / 2 - 9, r.w as i32 - 38 - num, 18), a, b, grey);
            gfx::text_in(&mut self.canvas, &mut self.text, &format!("{a}/{b}"), &gfx::NUM, rect(r.x + r.w as i32 - num, y + half / 2 - 11, num, 24), Align::Right, Some(1));
        }
    }

    /// A row for each of the party: face, name, level, health and Ink. One or two of them
    /// have the room to be seen large.
    fn paint_party(&mut self, r: Rect) {
        let db = self.db.clone();
        let rows: Vec<(String, String, String, String, i32, [i32; 4], i32)> = self
            .save
            .active()
            .iter()
            .map(|h| {
                let s = h.stats(&db);
                let def = db.heroes.get(&h.id);
                let need = crate::state::xp_need(h.level);
                (h.id.clone(), h.name.clone(), def.map_or(String::new(), |d| d.title.clone()), def.map_or(String::new(), |d| d.face.clone()), h.level, [h.hp, s[0], h.mp, s[1]], (need - h.xp).max(0))
            })
            .collect();
        let large = rows.len() <= 2;
        let row_h = if large { r.h as i32 / 2 } else { r.h as i32 / 4 };
        let scale = if large { 4 } else { 2 };
        if rows.len() == 1 {
            // Alone, there is room for what to do next.
            let next = self.job_followed().or_else(|| self.followed().and_then(|(id, st)| {
                let q = db.quests.get(&id)?;
                Some((q.name.clone(), q.stages.iter().rev().find(|(n, _)| *n <= st).map_or(String::new(), |(_, t)| t.clone())))
            }));
            if let Some((name, text)) = next {
                let y = r.y + r.h as i32 / 2;
                gfx::rule(&mut self.canvas, r.x, y + 8, r.w as i32 - 8);
                self.icon("icon.quest", r.x + 6, y + 28, 2, Act::Hint { every: 700 });
                gfx::text_in(&mut self.canvas, &mut self.text, &name, &gfx::UI_B, rect(r.x + 48, y + 30, r.w as i32 - 60, 28), Align::Left, Some(1));
                gfx::text_in(&mut self.canvas, &mut self.text, &text, &gfx::SMALL, rect(r.x + 10, y + 64, r.w as i32 - 24, 120), Align::Left, Some(5));
            }
        }
        for (i, (id, name, title, face, level, [hp, mhp, mp, mmp], need)) in rows.into_iter().enumerate() {
            let y = r.y + i as i32 * row_h;
            self.portrait(&face, r.x + 6, y + (row_h - 32 * scale) / 2, scale, hp == 0, 0, 0);
            let x = r.x + 32 * scale + 26;
            let w = r.x + r.w as i32 - x;
            if large {
                gfx::text_in(&mut self.canvas, &mut self.text, &name, &gfx::HEAD, rect(x, y + 10, w - 90, 40), Align::Left, Some(1));
                gfx::text_in(&mut self.canvas, &mut self.text, &format!("Lv {level}"), &gfx::UI_B, rect(x + w - 90, y + 18, 90, 28), Align::Right, Some(1));
                let xp = format!("{need} XP to next level");
                let both = format!("{title}   {xp}");
                let line = if self.text.width(&both, &gfx::SMALL) as i32 <= w - 4 { both } else { xp };
                gfx::text_in(&mut self.canvas, &mut self.text, &line, &gfx::SMALL, rect(x, y + 50, w, 22), Align::Left, Some(1));
                self.paint_bars(&id, rect(x, y + 78, w, 72), hp, mhp, mp, mmp);
            } else {
                gfx::text_in(&mut self.canvas, &mut self.text, &name, &gfx::NAME, rect(x, y + 14, 150, 32), Align::Left, Some(1));
                gfx::text_in(&mut self.canvas, &mut self.text, &format!("Lv {level}"), &gfx::SMALL, rect(x, y + 48, 120, 22), Align::Left, Some(1));
                self.paint_bars(&id, rect(x + 150, y + 8, w - 150, row_h - 16), hp, mhp, mp, mmp);
            }
        }
    }

    fn paint_field_panel(&mut self) {
        gfx::window(&mut self.canvas, PANEL);
        self.paint_party(rect(PANEL.x + 26, PANEL.y + 18, 550, PANEL.h as i32 - 36));
        let bx = PANEL.x + 592;
        self.canvas.fill_rect(rect(bx - 10, PANEL.y + 28, 1, PANEL.h as i32 - 56), 0);
        self.canvas.fill_rect(rect(bx - 6, PANEL.y + 28, 1, PANEL.h as i32 - 56), 0);
        let mut rows = vec![("Party", "icon.shield", 10u32), ("Items", "icon.bag", 13), ("Quests", "icon.quest", 11), ("Map", "icon.map", 12)];
        // Once somebody has shown them how.
        if self.save.var("taught_sneak") != 0 {
            rows.push(("Sneak", "icon.hand", 17));
        }
        let step = 372 / rows.len() as i32;
        for (i, (label, icon, id)) in rows.into_iter().enumerate() {
            let r = rect(bx + 4, PANEL.y + 28 + i as i32 * step, 194, step - 9);
            self.icon_button(r, Some(icon), label, id, id == 17 && self.save.sneak, false);
            if id == 11 && self.news {
                // There is something new to read.
                self.icon("icon.star", r.x + 6, r.y + 6, 2, Act::Hint { every: 400 });
            }
        }
    }

    fn paint_say(&mut self, name: &str, face: Option<&str>, text: &str, more: bool) {
        gfx::window(&mut self.canvas, PANEL);
        let mut x = PANEL.x + 32;
        if let Some(f) = face {
            let (px, py) = (PANEL.x + 34, PANEL.y + 34);
            match self.sprites.get(f).cloned() {
                // A monster speaks: as it is in battle, within the same frame.
                Some(s) if s.w > 32 || f.starts_with("mon.") => {
                    self.portrait("", px, py, 4, false, 0, 0);
                    let k = (128 / s.w.max(s.h)).max(1);
                    self.act(f, px + (128 - s.w * k) / 2, py + 128 - s.h * k, k, Blit::default(), Act::Foe { phase: 0, hurt: 0 }, rect(px, py, 128, 128));
                }
                _ => self.portrait(f, px, py, 4, false, self.talks, 0),
            }
            x = PANEL.x + 188;
        }
        let mut y = PANEL.y + 24;
        let w = PANEL.x + PANEL.w as i32 - 30 - x;
        if !name.is_empty() {
            // A long name is written smaller.
            let (style, k) = self.style_for(name, w - 24, &[gfx::HEAD, gfx::NAME, gfx::UI, gfx::SMALL]);
            gfx::text_in(&mut self.canvas, &mut self.text, name, &style, rect(x, y + k * 4, w - 20, 38 - k * 4), Align::Left, Some(1));
            self.canvas.fill_rect(rect(x, y + 38, w - 20, 2), 0);
            self.canvas.fill_rect(rect(x, y + 42, w - 20, 1), 0);
            y += 48;
        }
        let style = if name.is_empty() { gfx::STORY_I } else { gfx::STORY };
        gfx::text_in(&mut self.canvas, &mut self.text, text, &style, rect(x, y, w, PANEL.h as i32 - (y - PANEL.y) - 16), Align::Left, None);
        // A mark that there is more, or that this is all.
        let more = more || self.vm.is_some() || !self.pending.is_empty();
        let icon = if more { "icon.arrow.d" } else { "icon.check" };
        self.act(icon, PANEL.x + PANEL.w as i32 - 62, PANEL.y + PANEL.h as i32 - 50, 2, Blit::default(), if more { Act::Bob { phase: 0, every: 500 } } else { Act::Still }, PANEL);
    }

    fn paint_choice(&mut self, labels: &[String]) {
        gfx::window(&mut self.canvas, PANEL);
        let n = labels.len().max(1) as i32;
        let h = ((PANEL.h as i32 - 48) / n).min(92);
        for (i, l) in labels.iter().enumerate() {
            let r = rect(PANEL.x + 30, PANEL.y + 26 + i as i32 * h, PANEL.w as i32 - 60, h - 8);
            gfx::plate(&mut self.canvas, r, 255, 4);
            let (_, th) = self.text.measure(l, &gfx::STORY, Some(r.w - 78), Some(2));
            self.icon("icon.arrow.r", r.x + 12, r.y + (r.h as i32 - 36) / 2, 2, Act::Nudge { phase: i as u64 * 150 });
            gfx::text_in(&mut self.canvas, &mut self.text, l, &gfx::STORY, rect(r.x + 58, r.y + (r.h as i32 - 4 - th as i32) / 2 - 2, r.w as i32 - 78, r.h as i32), Align::Left, Some(2));
            self.hit(r, 100 + i as u32);
        }
    }

    /// Paint the picture for the state as it is. Call after every input.
    pub fn paint(&mut self) {
        self.hits.clear();
        self.stage.clear();
        self.canvas.fill(255);
        self.tall = self.save.settings.folded && matches!(self.mode, Mode::Field);
        let mode = std::mem::replace(&mut self.mode, Mode::Field);
        match &mode {
            Mode::Title => self.paint_title(),
            Mode::Slots { new, plus, ask } => self.paint_slots(*new, *plus, *ask),
            Mode::Recap => book::paint_recap(self),
            Mode::Blot(b) => blot::paint(self, b),
            Mode::Deed(m) => crime::paint(self, m),
            Mode::Lock(m) => lock::paint(self, m),
            Mode::Pocket(m) => pocket::paint(self, m),
            Mode::Craft(m) => craft::paint(self, m),
            Mode::Board(m) => jobs::paint(self, m),
            Mode::Home(m) => home::paint(self, m),
            Mode::Gift(m) => heart::paint(self, m),
            Mode::Scene(m) => scene::paint(self, m),
            Mode::Trace(p) => {
                self.paint_view();
                intro::paint(self, p);
            }
            Mode::Fish(f) => {
                self.paint_view();
                self.paint_status();
                fish::paint(self, f);
            }
            Mode::Field => {
                self.paint_view();
                self.stage.in_view = self.stage.cast.len();
                self.paint_status();
                if !self.tall {
                    self.paint_field_panel();
                }
                self.paint_tab();
                if self.vm.is_none() && !self.blackout && !self.blind {
                    self.paint_corner();
                    self.home_corner();
                }
            }
            Mode::Say { name, face, pages, page } => {
                self.paint_view();
                self.paint_status();
                self.paint_say(name, face.as_deref(), &pages[*page], *page + 1 < pages.len());
            }
            Mode::Choice { labels, .. } => {
                self.paint_view();
                self.paint_status();
                self.paint_choice(labels);
            }
            Mode::Inn { price } => {
                self.paint_view();
                self.paint_status();
                gfx::window(&mut self.canvas, PANEL);
                gfx::text_in(&mut self.canvas, &mut self.text, &format!("A room costs {price} gold. Everyone is healed and the game is saved."), &gfx::STORY, rect(PANEL.x + 30, PANEL.y + 30, PANEL.w as i32 - 60, 120), Align::Left, None);
                self.button(rect(PANEL.x + 40, PANEL.y + 190, 340, 90), "Stay", 100, false, self.save.gold < *price);
                self.button(rect(PANEL.x + 430, PANEL.y + 190, 340, 90), "Leave", 101, false, false);
            }
            Mode::Thin { .. } => {
                self.paint_view();
                self.paint_status();
                gfx::window(&mut self.canvas, PANEL);
                let turn = self.save.settings.turn_reader;
                let msg = if turn { "You can cross to the other side here.\nTurn the reader upside down, or tap Cross." } else { "You can cross to the other side here." };
                gfx::text_in(&mut self.canvas, &mut self.text, msg, &gfx::STORY_I, rect(PANEL.x + 30, PANEL.y + 30, PANEL.w as i32 - 60, 150), Align::Left, None);
                self.button(rect(PANEL.x + 40, PANEL.y + 220, 340, 90), "Cross", 100, false, false);
                self.button(rect(PANEL.x + 430, PANEL.y + 220, 340, 90), "Stay", 101, false, false);
            }
            Mode::Card { a, b } => {
                self.page_edge();
                gfx::rule(&mut self.canvas, 120, 474, W - 240);
                gfx::text_in(&mut self.canvas, &mut self.text, a, &gfx::HEAD, rect(40, 400, W - 80, 60), Align::Center, Some(1));
                gfx::text_in(&mut self.canvas, &mut self.text, b, &gfx::BIG, rect(40, 500, W - 80, 200), Align::Center, Some(3));
                self.icon("ui.emblem", W / 2 - 64, 200, 2, Act::Float { row: 28 });
                self.tap_on();
            }
            Mode::Namer { name, .. } => self.paint_namer(name),
            Mode::Maker(m) => look::paint(self, m),
            Mode::GameOver => {
                self.page_edge();
                self.icon("icon.skull", W / 2 - 64, 220, 8, Act::Foe { phase: 0, hurt: 0 });
                gfx::text_in(&mut self.canvas, &mut self.text, "Defeated", &gfx::BIG, rect(40, 380, W - 80, 80), Align::Center, Some(1));
                gfx::text_in(&mut self.canvas, &mut self.text, "You can go on from your last save.", &gfx::STORY_I, rect(80, 470, W - 160, 80), Align::Center, None);
                let has = self.has_save();
                self.button(rect(212, 620, 400, 90), "Load last save", 1, false, !has);
                self.button(rect(212, 740, 400, 90), "Main menu", 2, false, false);
            }
            Mode::Ending { n, page } => self.paint_ending(*n, *page),
            Mode::Fight(f) => fight::paint(self, f),
            Mode::Menu(m) => menu::paint(self, m),
            Mode::Shop(s) => menu::paint_shop(self, s),
        }
        self.mode = mode;
        self.stage.lid = None;
        if let Some((t, _)) = self.toast.clone() {
            let r = rect(90, self.view().bottom() - if self.tall { 150 } else { 76 }, W - 180, 60);
            gfx::window(&mut self.canvas, r);
            gfx::text_in(&mut self.canvas, &mut self.text, &t, &gfx::UI, rect(r.x + 14, r.y + 18, r.w as i32 - 28, 30), Align::Center, Some(1));
            self.stage.lid = Some(r);
        }
        let awake = self.awake();
        self.stage.open(&mut self.canvas, self.now_ms, awake);
        self.draw_ink();
    }

    /// The edge of a whole page, and a rule under its title.
    pub(crate) fn page_edge(&mut self) {
        self.page_edge_of(5);
    }
    pub(crate) fn page_edge_of(&mut self, knot: i32) {
        self.canvas.fill(255);
        gfx::frame(&mut self.canvas, rect(8, 8, W - 16, H - 16), 4, 0);
        gfx::frame(&mut self.canvas, rect(16, 16, W - 32, H - 32), 1, 0);
        gfx::frame(&mut self.canvas, rect(20, 20, W - 40, H - 40), 1, 0);
        gfx::corners(&mut self.canvas, rect(8, 8, W - 16, H - 16), knot);
    }

    /// A page with nothing on it to choose: a finger, and what it does.
    fn tap_on(&mut self) {
        let tw = self.text.width("Tap to continue", &gfx::STORY_I) as i32;
        let x = (W - tw - 50) / 2;
        self.icon("icon.tap", x, H - 128, 2, Act::Bob { phase: 0, every: 700 });
        gfx::text_in(&mut self.canvas, &mut self.text, "Tap to continue", &gfx::STORY_I, rect(x + 50, H - 130, tw + 20, 40), Align::Left, Some(1));
    }

    fn paint_title(&mut self) {
        self.page_edge();
        self.icon("ui.emblem", W / 2 - 128, 110, 4, Act::Float { row: 28 });
        gfx::text_in(&mut self.canvas, &mut self.text, "INKSAGA", &gfx::BIG, rect(0, 396, W, 70), Align::Center, Some(1));
        gfx::rule(&mut self.canvas, 150, 480, W - 300);
        gfx::text_in(&mut self.canvas, &mut self.text, "The Palimpsest Crown", &gfx::HEAD, rect(0, 502, W, 50), Align::Center, Some(1));
        // The cast walks on.
        let folk = ["wren", "corwin", "saffi", "elowen", "brakka", "nib", "mari"];
        let x0 = (W - folk.len() as i32 * 92) / 2;
        for (i, id) in folk.iter().enumerate() {
            let (x, y) = (x0 + i as i32 * 92 + 6, 580);
            self.canvas.fill_rect(rect(x + 8, y + 76, 64, 4), 0);
            let act = Act::Person { phase: i as u64 * 430, from: (x, y), since: 0, takes: 0, idle: life::Idle::Look };
            self.act(&format!("char.{id}.d"), x, y, 5, Blit::default(), act, rect(0, 0, W, H));
        }
        let has = self.has_save();
        let mut rows = vec![("icon.book", "Continue", 1, !has), ("icon.page", "Load game", 4, !has), ("icon.quill", "New game", 2, false), ("icon.x", "Quit", 3, false)];
        if (0..SLOTS).any(|i| self.read_slot(i).is_some_and(|s| s.ended > 0)) {
            rows.insert(3, ("icon.crown", "New Game Plus", 5, false));
        }
        let step = if rows.len() > 4 { 76 } else { 92 };
        for (i, (icon, label, id, dim)) in rows.into_iter().enumerate() {
            self.icon_button(rect(212, 700 + i as i32 * step, 400, step - 10), Some(icon), label, id, false, dim);
        }
        gfx::text_in(&mut self.canvas, &mut self.text, "Tap to walk and talk. Draw a glyph to cast a spell.", &gfx::SMALL, rect(40, 1090, W - 80, 30), Align::Center, Some(1));
    }

    fn paint_slots(&mut self, new: bool, plus: bool, ask: Option<usize>) {
        self.page_edge();
        gfx::text_in(&mut self.canvas, &mut self.text, if plus { "Begin again from which game?" } else if new { "Choose a slot for the new game" } else { "Load game" }, &gfx::HEAD, rect(60, 110, W - 120, 44), Align::Center, Some(1));
        gfx::rule(&mut self.canvas, 120, 176, W - 240);
        let db = self.db.clone();
        for i in 0..SLOTS {
            let r = rect(70, 220 + i as i32 * 230, W - 140, 210);
            let save = self.read_slot(i);
            gfx::plate(&mut self.canvas, r, 255, 4);
            gfx::text_in(&mut self.canvas, &mut self.text, &format!("Slot {}{}", i + 1, save.as_ref().map_or(String::new(), |s| if s.plus > 0 { format!(".  New Game Plus {}", s.plus) } else { String::new() })), &gfx::SMALL, rect(r.x + 24, r.y + 14, 270, 22), Align::Left, Some(1));
            if plus && save.as_ref().is_some_and(|s| s.ended == 0) {
                gfx::text_in(&mut self.canvas, &mut self.text, "Not finished yet", &gfx::STORY_I, rect(r.x + 300, r.y + 14, r.w as i32 - 324, 30), Align::Right, Some(1));
            } else if new || save.is_some() {
                self.hit(r, i as u32 + 1);
            }
            let Some(s) = save else {
                gfx::text_in(&mut self.canvas, &mut self.text, "Empty", &gfx::STORY_I, rect(r.x, r.y + 84, r.w as i32, 40), Align::Center, Some(1));
                continue;
            };
            let lead = s.heroes.first().cloned().unwrap_or_default();
            let place = db.maps.get(&s.map).map(|m| m.name.clone()).or_else(|| s.map.rsplit_once('_').and_then(|(d, _)| db.dungeons.get(d)).map(|d| d.name.clone())).or_else(|| db.worlds.get(&s.map).map(|w| w.name.clone())).unwrap_or_default();
            gfx::text_in(&mut self.canvas, &mut self.text, &format!("{}, level {}", lead.name, lead.level), &gfx::HEAD, rect(r.x + 24, r.y + 40, 420, 40), Align::Left, Some(1));
            gfx::text_in(&mut self.canvas, &mut self.text, &format!("{place}.  {} h {} min.", s.play_s / 3600, s.play_s / 60 % 60), &gfx::UI, rect(r.x + 24, r.y + 86, r.w as i32 - 48, 28), Align::Left, Some(1));
            for (k, id) in s.party.iter().enumerate() {
                let face = db.heroes.get(id).map(|h| h.face.clone()).unwrap_or_default();
                // Each save has a leader of its own.
                let was = self.sprites.clone();
                if id == "wren" {
                    let mut own = (*self.plain).clone();
                    if let Some(l) = &s.look {
                        l.put_on(&mut own, "wren");
                    }
                    self.sprites = Rc::new(own);
                }
                self.portrait(&face, r.x + 26 + k as i32 * 78, r.y + 126, 2, false, 0, 0);
                self.sprites = was;
            }
            if ask == Some(i) {
                gfx::text_in(&mut self.canvas, &mut self.text, if plus { "Tap again to start over here. You keep levels, spells, gear and gold." } else { "Tap again to erase this save and start a new game here." }, &gfx::UI_B, rect(r.x + 350, r.y + 118, r.w as i32 - 370, 84), Align::Left, Some(3));
            }
        }
        self.icon_button(rect(262, 960, 300, 84), Some("icon.arrow.l"), "Back", 9, false, false);
    }

    fn paint_namer(&mut self, name: &str) {
        self.page_edge();
        gfx::text_in(&mut self.canvas, &mut self.text, "Choose a name", &gfx::HEAD, rect(40, 120, W - 80, 50), Align::Center, Some(1));
        gfx::window(&mut self.canvas, rect(212, 210, 400, 90));
        gfx::text_in(&mut self.canvas, &mut self.text, name, &gfx::BIG, rect(212, 222, 400, 70), Align::Center, Some(1));
        for i in 0..26u32 {
            let (cx, cy) = ((i % 7) as i32, (i / 7) as i32);
            let label = ((b'A' + i as u8) as char).to_string();
            self.button(rect(68 + cx * 100, 360 + cy * 100, 90, 90), &label, 200 + i, false, false);
        }
        self.button(rect(568, 660, 190, 90), "Delete", 226, false, name.is_empty());
        self.button(rect(212, 840, 400, 96), "Done", 227, false, name.is_empty());
    }

    fn paint_ending(&mut self, n: i32, page: usize) {
        self.page_edge();
        let (title, line) = match n {
            2 => ("Rewrite", "A kind world. Liesel is nine."),
            3 => ("Palimpsest", "Let both sides be read."),
            _ => ("Stet", "Let it stand."),
        };
        match page {
            0 => {
                self.sprite("ui.crown", W / 2 - 96, 260, 4, Blit::default());
                gfx::text_in(&mut self.canvas, &mut self.text, title, &gfx::BIG, rect(40, 500, W - 80, 80), Align::Center, Some(1));
                gfx::text_in(&mut self.canvas, &mut self.text, line, &gfx::STORY_I, rect(80, 600, W - 160, 120), Align::Center, None);
            }
            1 => {
                let s = &self.save;
                let hours = s.play_s / 3600;
                let text = format!("{} of Hollowmere\n\nEndings seen: {} of 3\nTime played: {} h {} min\n{} steps walked\nLevel {}\n{} monsters met\n\nParty:\n{}", s.heroes.first().map_or("Wren", |h| h.name.as_str()), s.endings.len(), hours, s.play_s / 60 % 60, s.steps, s.lead_level(), s.seen.iter().filter(|x| !x.starts_with("scan.")).count(), s.heroes.iter().map(|h| h.name.clone()).collect::<Vec<_>>().join(", "));
                gfx::text_in(&mut self.canvas, &mut self.text, &text, &gfx::STORY, rect(80, 300, W - 160, 600), Align::Center, None);
            }
            _ => {
                gfx::text_in(&mut self.canvas, &mut self.text, "INKSAGA", &gfx::BIG, rect(0, 380, W, 80), Align::Center, Some(1));
                gfx::text_in(&mut self.canvas, &mut self.text, "The Palimpsest Crown\n\nmade for eros\n\nThank you for playing.\n\nNew Game Plus is now in the main menu. You start again with your levels, spells, gear and gold. The story has other endings.", &gfx::STORY, rect(80, 480, W - 160, 400), Align::Center, None);
            }
        }
    }

    /// The picture for the panel: the canvas, turned over when the reader is.
    pub fn frame(&self) -> Vec<u8> {
        let mut p = vec![0; self.canvas.pixels.len()];
        self.frame_into(&mut p);
        p
    }
    /// The same into a picture that is there already.
    pub fn frame_into(&self, out: &mut [u8]) {
        out.copy_from_slice(&self.canvas.pixels);
        if self.upside_down {
            out.reverse();
        }
    }
    /// Where something was drawn since this was asked last (whether or not it looks
    /// different): the rest of the picture need not be looked at.
    pub fn drawn_on(&self) -> Vec<Rect> {
        self.stage.damage.take()
    }
    /// A touch on the panel, as a place in the picture.
    pub fn from_panel(&self, x: i32, y: i32) -> (i32, i32) {
        if self.upside_down {
            (W - 1 - x, H - 1 - y)
        } else {
            (x, y)
        }
    }
}
