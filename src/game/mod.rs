//! The game: it takes what the player does and paints a picture. It knows nothing of the
//! device, so the panel, the simulator and the tests all drive the same thing.

mod fight;
mod menu;

use crate::db::{Db, EntKind};
use crate::gfx::{self, rect, Blit, Sprite, Sprites};
use crate::script::{Block, Stmt, Vars, Vm};
use crate::state::{moon_phase, Save};
use crate::world::{self, Ent, Map, PAGE_H, PAGE_W};
use rosie_app::rosie_platform::Rect;
use rosie_app::rosie_ui::canvas::Canvas;
use rosie_app::rosie_ui::text::{Align, Text};
use std::collections::VecDeque;
use std::path::PathBuf;
use std::rc::Rc;

pub const W: i32 = 825;
pub const H: i32 = 1200;
/// A tile on the screen.
pub const T: i32 = 48;
pub const VIEW: Rect = Rect::new(4, 44, 816, 720);
pub const PANEL: Rect = Rect::new(4, 770, 816, 388);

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
    Say { name: String, face: Option<Rc<Sprite>>, pages: Vec<String>, page: usize },
    Choice { labels: Vec<String>, bodies: Vec<Block> },
    Fight(Box<fight::Fight>),
    Menu(Box<menu::Menu>),
    Shop(Box<menu::ShopUi>),
    Inn { price: i32 },
    Card { a: String, b: String },
    Thin { map: String, to: String },
    Namer { hero: String, name: String },
    GameOver,
    Ending { n: i32, page: usize },
}

pub struct Game {
    pub db: Rc<Db>,
    pub sprites: Rc<Sprites>,
    pub save: Save,
    pub canvas: Canvas,
    pub text: Text,
    pub(crate) map: Map,
    pub(crate) mode: Mode,
    vm: Option<Vm>,
    pending: VecDeque<Stmt>,
    notes: Vec<String>,
    path: VecDeque<(i32, i32)>,
    /// What to do on arriving: talk to the thing at this tile.
    goal: Option<(i32, i32)>,
    /// One more step off the page after the walk, this way.
    onward: Option<(i32, i32)>,
    pub now_unix: i64,
    pub utc_offset: i32,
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
}

pub(crate) struct Env<'a> {
    pub save: &'a Save,
    pub unix: i64,
    pub offset: i32,
    pub verso: bool,
    pub battery: Option<u8>,
    pub rand: &'a std::cell::Cell<u64>,
}

impl Env<'_> {
    pub fn hour(&self) -> i32 {
        let t = self.unix + self.offset as i64 + self.save.clock_shift as i64 * 60;
        (t.rem_euclid(86_400) / 3600) as i32
    }
    pub fn minute(&self) -> i32 {
        let t = self.unix + self.offset as i64 + self.save.clock_shift as i64 * 60;
        (t.rem_euclid(3600) / 60) as i32
    }
    pub fn moon(&self) -> i32 {
        moon_phase(self.unix + self.save.clock_shift as i64 * 60)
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
            "battery" => self.battery.map_or(100, |b| b as i32),
            "party_size" => self.save.party.len() as i32,
            "steps" => self.save.steps as i32,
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
                    self.save.count(item)
                } else if let Some(id) = name.strip_prefix("party.") {
                    self.save.party.iter().any(|p| p == id) as i32
                } else {
                    self.save.var(name)
                }
            }
        }
    }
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
            sprites,
            save: Save::default(),
            canvas: Canvas::new(W as u32, H as u32),
            text: Text::new(),
            map: Map::default(),
            mode: Mode::Title,
            vm: None,
            pending: VecDeque::new(),
            notes: Vec::new(),
            path: VecDeque::new(),
            goal: None,
            onward: None,
            now_unix: 1_798_000_000,
            utc_offset: 0,
            battery: None,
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
        };
        g.paint();
        g
    }

    pub(crate) fn env(&self) -> Env<'_> {
        Env { save: &self.save, unix: self.now_unix, offset: self.utc_offset, verso: self.map.verso, battery: self.battery, rand: &self.rand }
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
        (self.in_field() && (!self.path.is_empty() || self.onward.is_some())) || matches!(&self.mode, Mode::Fight(f) if f.playing(&self.save)) || self.toast.is_some()
    }
    /// Does a moving finger leave ink (battles, rubbings)?
    pub fn wants_ink(&self) -> bool {
        self.in_fight() || self.in_field()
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
            Mode::Card { .. } => "card",
            Mode::Thin { .. } => "thin",
            Mode::Namer { .. } => "namer",
            Mode::GameOver => "gameover",
            Mode::Ending { .. } => "ending",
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
        self.save_dir.as_ref().map(|d| d.join("save.toml"))
    }
    pub fn has_save(&self) -> bool {
        self.save_path().is_some_and(|p| p.exists())
    }
    pub fn write_save(&mut self) {
        if matches!(self.mode, Mode::Title | Mode::GameOver) || self.save.map.is_empty() {
            return;
        }
        if let Some(p) = self.save_path() {
            let tmp = p.with_extension("tmp");
            if let Some(dir) = p.parent() {
                let _ = std::fs::create_dir_all(dir);
            }
            if std::fs::write(&tmp, self.save.to_text()).is_ok() {
                let _ = std::fs::rename(&tmp, &p);
            }
        }
    }
    pub fn load_save(&mut self) -> bool {
        let Some(s) = self.save_path().and_then(|p| std::fs::read_to_string(p).ok()).and_then(|t| Save::from_text(&t)) else { return false };
        self.save = s;
        self.vm = None;
        self.pending.clear();
        self.notes.clear();
        self.path.clear();
        let (map, x, y) = (self.save.map.clone(), self.save.x, self.save.y);
        self.load_map(&map);
        self.save.x = x;
        self.save.y = y;
        self.page = (x.div_euclid(PAGE_W), y.div_euclid(PAGE_H));
        self.mode = Mode::Field;
        self.touch(Dirty::Full);
        true
    }

    pub fn new_game(&mut self) {
        self.save = Save::default();
        self.save.rng = (self.now_unix as u64) | 1;
        self.rand.set(self.save.rng.wrapping_mul(31) | 1);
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

    fn load_map(&mut self, id: &str) -> bool {
        let Some(mut m) = world::build(&self.db, id) else { return false };
        for (map, x, y, ch) in &self.save.tiles {
            if map == id {
                m.set(*x, *y, *ch);
            }
        }
        self.map = m;
        self.homes.clear();
        self.save.map = id.to_string();
        true
    }

    /// Go to a map, at a symbol or "x,y". `@world` with a place's id goes to that place
    /// on its world.
    pub(crate) fn go(&mut self, map: &str, to: &str) {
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
            self.toast = Some((format!("(the way to {map} is not written yet)"), 6));
            return;
        }
        let (x, y) = at.or_else(|| self.map.spot(to)).unwrap_or((self.map.w / 2, self.map.h / 2));
        self.save.x = x;
        self.save.y = y;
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
            self.save.found.insert(p.id.clone());
        }
        self.touch(Dirty::Screen);
        if let Some(s) = self.map.enter.clone().and_then(|s| db.scripts.get(&s).cloned()) {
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
        if self.map.kind == "world" {
            self.save.pages.insert(format!("{}:{}:{}", self.map.id, self.page.0, self.page.1));
        }
    }

    pub(crate) fn ent_live(&self, e: &Ent) -> bool {
        if !e.cond.as_ref().is_none_or(|c| c.eval(&self.env())) {
            return false;
        }
        match &e.kind {
            EntKind::Rub { .. } => true,
            _ => true,
        }
    }
    fn flag_of(&self, e: &Ent, kind: char) -> String {
        format!("{kind}.{}.{}{}", self.map.id, e.sym, e.nth)
    }
    fn ent_at(&self, x: i32, y: i32) -> Option<&Ent> {
        self.map.ents.iter().find(|e| (e.x, e.y) == (x, y) && self.ent_live(e))
    }
    /// Does something stand here that one cannot walk through?
    fn solid_ent(&self, x: i32, y: i32) -> bool {
        self.map.ents.iter().any(|e| {
            (e.x, e.y) == (x, y)
                && self.ent_live(e)
                && match &e.kind {
                    EntKind::Npc(_) | EntKind::Chest { .. } | EntKind::Sign(_) => true,
                    EntKind::Rub { .. } => false,
                    _ => false,
                }
        })
    }
    fn can_walk(&self, x: i32, y: i32) -> bool {
        let ch = self.map.tile(x, y);
        let sail = self.map.kind == "world" && self.save.var("has_ship") != 0;
        self.map.inside(x, y) && (crate::db::walkable(ch) || (sail && ch == '~')) && !self.solid_ent(x, y)
    }

    // ------------------------------------------------------------ scripts

    pub(crate) fn run(&mut self, block: Block) {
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
    pub fn debug_fight(&mut self, mons: &[String]) {
        self.start_fight(mons, false, true, false);
    }
    pub fn debug_run(&mut self, script: &str) {
        if let Some(s) = self.db.clone().scripts.get(script) {
            self.run(s.clone());
        }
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
                EntKind::Mark => (e.x, e.y, "mark", String::new()),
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
                        if let EntKind::Trigger { script, once } = &e.kind {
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
            (n.to_string(), None)
        } else if let Some(h) = db.heroes.get(who) {
            (self.save.hero(who).map_or(h.name.clone(), |x| x.name.clone()), self.sprites.get(&h.face).cloned())
        } else if let Some(n) = db.npcs.get(who) {
            (n.name.clone(), self.sprites.get(&n.face).cloned())
        } else {
            (who.to_string(), None)
        };
        let wren = self.save.hero("wren").map_or("Wren".to_string(), |h| h.name.clone());
        let text = text.replace("{wren}", &wren).replace("{gold}", &self.save.gold.to_string());
        let width = if face.is_some() { PANEL.w - 190 } else { PANEL.w - 56 };
        let style = if name.is_empty() { gfx::STORY_I } else { gfx::STORY };
        let pages = paginate(&mut self.text, &text, &style, width, 7);
        self.mode = Mode::Say { name, face, pages, page: 0 };
        self.touch(Dirty::Some);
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
                    let env = Env { save: &self.save, unix: self.now_unix, offset: self.utc_offset, verso: self.map.verso, battery: self.battery, rand: &self.rand };
                    self.vm.as_mut().and_then(|vm| vm.next(&env))
                }
            };
            // What was gathered on the way is told before the next thing is shown.
            let shows = matches!(stmt, None | Some(Stmt::Say { .. } | Stmt::Choice(_) | Stmt::Battle { .. } | Stmt::Shop(_) | Stmt::Inn(_) | Stmt::Title(..) | Stmt::Ending(_) | Stmt::Name(_) | Stmt::Party | Stmt::Warp { .. } | Stmt::Flip { .. }));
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
                self.blackout = false;
                if !matches!(self.mode, Mode::Field | Mode::Title | Mode::GameOver | Mode::Ending { .. }) {
                    self.mode = Mode::Field;
                }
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
                    self.note(format!("The company gains {n} experience."));
                    let ups = self.gain_xp(n);
                    self.notes.extend(ups);
                }
                Stmt::Join(id) => {
                    if self.save.join(&db, &id) {
                        let name = db.heroes.get(&id).map_or(id.clone(), |h| h.name.clone());
                        let waits = !self.save.party.contains(&id);
                        self.note(if waits { format!("{name} joins the company, and waits in reserve.") } else { format!("{name} joins the company.") });
                    }
                }
                Stmt::Leave(id) => self.save.leave(&id),
                Stmt::Quest(id, stage) => {
                    let key = format!("q.{id}");
                    // A tale does not run backwards: a scene met again cannot undo what came after it.
                    if self.save.var(&key) < stage {
                        let was = self.save.var(&key);
                        self.save.set(&key, stage);
                        if let Some(q) = db.quests.get(&id) {
                            if stage >= 100 {
                                self.note(format!("Quest complete: {}.", q.name));
                            } else if let Some((_, t)) = q.stages.iter().find(|(n, _)| *n == stage) {
                                self.note(format!("{}: {}\n{t}", if was == 0 { "New quest" } else { "Journal" }, q.name));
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
                    self.note("The company is rested and whole.".into());
                }
                Stmt::Learn(hero, spell) => {
                    let sp = db.spells.get(&spell).map_or(spell.clone(), |s| s.name.clone());
                    if let Some(h) = self.save.hero_mut(&hero) {
                        if !h.spells.contains(&spell) {
                            h.spells.push(spell.clone());
                            let name = h.name.clone();
                            let glyph = db.spells.get(&spell).map(|s| s.glyph.clone()).filter(|g| !g.is_empty());
                            self.note(match glyph {
                                Some(g) => format!("{name} learns {sp}. Its glyph: the {}.", glyph_word(&g)),
                                None => format!("{name} learns {sp}."),
                            });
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
                    self.write_save();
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
                Stmt::Save => self.write_save(),
                Stmt::Name(hero) => {
                    let name = self.save.hero(&hero).map_or(String::new(), |h| h.name.clone());
                    self.mode = Mode::Namer { hero, name };
                    self.touch(Dirty::Screen);
                    return;
                }
                Stmt::Time(n) => self.save.clock_shift += n,
                Stmt::Party => {
                    self.mode = Mode::Menu(Box::new(menu::Menu::at(menu::Tab::Party)));
                    self.touch(Dirty::Screen);
                    return;
                }
            }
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
                let mut s = format!("{} reaches level {level}.", h.name);
                for sp in spells {
                    if let Some(def) = db.spells.get(&sp) {
                        s.push_str(&format!(" Learns {}", def.name));
                        if !def.glyph.is_empty() {
                            s.push_str(&format!(" (the {})", glyph_word(&def.glyph)));
                        }
                        s.push('.');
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
        for m in mons {
            self.save.seen.insert(m.clone());
        }
        if self.auto_win {
            self.duel = None;
            let xp: i32 = mons.iter().filter_map(|m| db.monsters.get(m)).map(|m| m.stats[6]).sum();
            self.gain_xp(xp);
            self.end_fight(true, false, scripted, nolose);
            return;
        }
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
        self.goal = None;
        self.onward = None;
        let target_solid = self.solid_ent(tx, ty) || self.ent_at(tx, ty).is_some_and(|e| matches!(e.kind, EntKind::Rub { .. }) && self.save.var(&self.flag_of(e, 'r')) != 0);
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
                if self.can_walk(n.0, n.1) {
                    if let Some(p) = world::path(&self.map, me, n, &|x, y| !self.can_walk(x, y), 4000) {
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
        let dest = if self.can_walk(dest.0, dest.1) {
            dest
        } else {
            // Tapped a lamp, a well, a wall: walk up to it. Of the tiles beside it the
            // one where something happens when stood on is the one meant; else the nearest.
            let mut best: Option<((i32, i32), usize)> = None;
            for (dx, dy) in [(0, 1), (0, -1), (1, 0), (-1, 0)] {
                let n = (dest.0 + dx, dest.1 + dy);
                if !self.can_walk(n.0, n.1) {
                    continue;
                }
                let len = if n == me { Some(0) } else { world::path(&self.map, me, n, &|x, y| !self.can_walk(x, y), 4000).map(|p| p.len()) };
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
        match world::path(&self.map, me, dest, &|x, y| !self.can_walk(x, y), 6000) {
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
            if let EntKind::Trigger { script, once } = &e.kind {
                let flag = self.flag_of(&e, 't').trim_end_matches(|c: char| c.is_ascii_digit()).to_string();
                if *once && self.save.var(&flag) != 0 {
                    continue;
                }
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
            if !db.npcs.get(id).is_some_and(|n| n.wander) || self.save.rand(100) >= 22 {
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
        self.save.x = nx;
        self.save.y = ny;
        self.save.steps += 1;
        self.quiet_steps -= 1;
        let page = (nx.div_euclid(PAGE_W), ny.div_euclid(PAGE_H));
        if page != self.page {
            self.page = page;
            self.mark_page();
            self.touch(Dirty::Screen);
        } else {
            self.touch(Dirty::Quick);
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
                EntKind::Trigger { script, once } => {
                    let flag = self.flag_of(&e, 't');
                    // Every copy of a trigger (a wide doorway) is one trigger.
                    let flag = flag.trim_end_matches(|c: char| c.is_ascii_digit()).to_string();
                    if *once && self.save.var(&flag) != 0 {
                        continue;
                    }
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
                EntKind::Thin { map, to } => {
                    self.mode = Mode::Thin { map: map.clone(), to: to.clone() };
                    self.touch(Dirty::Some);
                    return false;
                }
                _ => {}
            }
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
                    self.start_fight(&mons, false, false, false);
                    return false;
                }
            }
        }
        true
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
                if let Some(s) = db.npcs.get(id).and_then(|n| n.script.clone()) {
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
                        self.say("", &format!("The chest holds {n} gold."));
                    } else {
                        self.save.give(item, *n);
                        let name = db.items.get(item).map_or(item.clone(), |i| i.name.clone());
                        self.say("", &if *n > 1 { format!("The chest holds {name} x{n}.") } else { format!("The chest holds {name}.") });
                    }
                }
            }
            EntKind::Sign(text) => self.say("", text),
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
        let tile = |px: i32, py: i32| (self.page.0 * PAGE_W + (px - VIEW.x).div_euclid(T), self.page.1 * PAGE_H + (py - VIEW.y).div_euclid(T));
        let (a, b) = (tile(x0, y0), tile(x1, y1));
        let found: Vec<Ent> = self.map.ents.iter().filter(|e| matches!(e.kind, EntKind::Rub { .. }) && self.ent_live(e) && e.x >= a.0 - 1 && e.x <= b.0 + 1 && e.y >= a.1 - 1 && e.y <= b.1 + 1).cloned().collect();
        self.touch(Dirty::Some);
        let mut any = false;
        for e in found {
            let flag = self.flag_of(&e, 'r');
            if self.save.var(&flag) == 0 {
                self.save.set(&flag, 1);
                any = true;
                if let EntKind::Rub { script } = &e.kind {
                    if let Some(s) = self.db.clone().scripts.get(script) {
                        self.say("", "Under the rubbing, pale letters rise out of the surface like breath on glass.");
                        self.vm = Some(Vm::new(s.clone()));
                        return;
                    }
                }
            }
        }
        if !any {
            self.toast = Some(("The rubbing shows nothing here.".into(), 5));
        }
    }

    // ------------------------------------------------------------ input

    pub fn input(&mut self, input: Input) {
        if let Input::Ink(a, b) = input {
            if self.wants_ink() && VIEW.contains(a.0, a.1) {
                self.ink.push((a, b));
                self.touch(Dirty::Quick);
            }
            return;
        }
        if !matches!(input, Input::Tick) {
            self.ink.clear();
        }
        if input == Input::Tick {
            if let Some((_, n)) = &mut self.toast {
                *n -= 1;
                if *n <= 0 {
                    self.toast = None;
                    self.touch(Dirty::Some);
                }
            }
        }
        let hit = match &input {
            Input::Tap(x, y) => self.hits.iter().rev().find(|(r, _)| r.contains(*x, *y)).map(|(_, id)| *id),
            _ => None,
        };
        match &mut self.mode {
            Mode::Title => match (input, hit) {
                (_, Some(1)) | (Input::Forward, _) if self.has_save() => {
                    self.load_save();
                }
                (_, Some(2)) => self.new_game(),
                (Input::Forward, _) => self.new_game(),
                (_, Some(3)) => self.quit = true,
                _ => {}
            },
            Mode::Field => self.field_input(input, hit),
            Mode::Say { pages, page, .. } => {
                if matches!(input, Input::Tap(..) | Input::Forward | Input::Stroke(_)) {
                    if *page + 1 < pages.len() {
                        *page += 1;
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
                        self.write_save();
                        self.say("", "The company sleeps, and wakes whole. (The game is saved.)");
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
            Mode::Namer { hero, name } => {
                match hit {
                    Some(id) if (200..226).contains(&id) && name.chars().count() < 10 => {
                        let c = (b'A' + (id - 200) as u8) as char;
                        name.push(if name.is_empty() { c } else { c.to_ascii_lowercase() });
                    }
                    Some(226) => {
                        name.pop();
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
            Mode::Fight(_) => fight::input(self, input, hit),
            Mode::Menu(_) => menu::input(self, input, hit),
            Mode::Shop(_) => menu::shop_input(self, input, hit),
        }
    }

    fn field_input(&mut self, input: Input, hit: Option<u32>) {
        match input {
            Input::Tick => {
                for _ in 0..self.save.settings.stride.clamp(1, 4) {
                    if !self.in_field() {
                        break;
                    }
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
                    } else {
                        break;
                    }
                }
            }
            Input::Tap(x, y) => {
                match hit {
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
                    _ if VIEW.contains(x, y) => {
                        let tx = self.page.0 * PAGE_W + (x - VIEW.x) / T;
                        let ty = self.page.1 * PAGE_H + (y - VIEW.y) / T;
                        self.walk_to(tx, ty);
                    }
                    _ => {}
                }
            }
            Input::Stroke(s) => {
                if !s.iter().any(|p| VIEW.contains(p.0, p.1)) {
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

    pub(crate) fn hit(&mut self, r: Rect, id: u32) {
        self.hits.push((r, id));
    }
    pub(crate) fn button(&mut self, r: Rect, label: &str, id: u32, on: bool, dim: bool) {
        gfx::button(&mut self.canvas, &mut self.text, r, label, on, dim);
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

    fn tile_sprite(&self, ch: char, x: i32, y: i32) -> Option<Rc<Sprite>> {
        let theme = if self.map.kind == "world" { "world" } else { self.map.theme.as_str() };
        let names = self.db.themes.get(theme).and_then(|t| t.tiles.get(&ch)).or_else(|| self.db.themes.get("common").and_then(|t| t.tiles.get(&ch)))?;
        if names.is_empty() {
            return None;
        }
        let name = &names[(hash(x, y) % names.len() as u32) as usize];
        // The top of a wall, where more of the same wall is below it.
        let below = self.map.tile(x, y + 1);
        if matches!(ch, '#' | 'r' | '^') && (below == ch || (ch == '#' && matches!(below, 'v' | '+' | 'd'))) {
            if let Some(s) = self.sprites.get(&format!("{name}.top")).or_else(|| self.sprites.get(&format!("{}.top", names[0]))) {
                return Some(s.clone());
            }
        }
        self.sprites.get(name).cloned()
    }

    fn paint_view(&mut self) {
        if self.map.w == 0 {
            // Before the first page: the Blank.
            self.canvas.fill_rect(VIEW, 255);
            return;
        }
        if self.blackout {
            self.canvas.fill_rect(VIEW, 0);
            return;
        }
        let (ox, oy) = (self.page.0 * PAGE_W, self.page.1 * PAGE_H);
        let inv = false;
        let ground = self.tile_sprite('.', 0, 0);
        let dark_r = match self.map.dark {
            0 => 99,
            1 => 5,
            _ => 3,
        };
        let me = (self.save.x, self.save.y);
        for ty in 0..PAGE_H {
            for tx in 0..PAGE_W {
                let (mx, my) = (ox + tx, oy + ty);
                let (px, py) = (VIEW.x + tx * T, VIEW.y + ty * T);
                let ch = self.map.tile(mx, my);
                let far = (mx - me.0).pow(2) + (my - me.1).pow(2) > dark_r * dark_r;
                if ch == ' ' || far {
                    self.canvas.fill_rect(rect(px, py, T, T), 0);
                    continue;
                }
                match self.tile_sprite(ch, mx, my) {
                    Some(s) => {
                        if s.px.contains(&gfx::CLEAR) {
                            match self.tile_sprite('.', mx, my).or(ground.clone()) {
                                Some(g) => gfx::blit(&mut self.canvas, &g, px, py, 3, Blit { invert: inv, ..Default::default() }),
                                None => self.canvas.fill_rect(rect(px, py, T, T), 238),
                            }
                        }
                        gfx::blit(&mut self.canvas, &s, px, py, 3, Blit { invert: inv, ..Default::default() });
                    }
                    None => fallback_tile(&mut self.canvas, ch, px, py),
                }
            }
        }
        // Things and people.
        let ents: Vec<Ent> = self.map.ents.iter().filter(|e| e.x >= ox && e.x < ox + PAGE_W && e.y >= oy && e.y < oy + PAGE_H && self.ent_live(e)).cloned().collect();
        for e in ents {
            if (e.x - me.0).pow(2) + (e.y - me.1).pow(2) > dark_r * dark_r {
                continue;
            }
            let (px, py) = (VIEW.x + (e.x - ox) * T, VIEW.y + (e.y - oy) * T);
            match &e.kind {
                EntKind::Npc(id) => {
                    let spr = self.db.npcs.get(id).map_or("char.villager_m".to_string(), |n| n.sprite.clone());
                    let pale = spr.ends_with("ghost") || spr.ends_with("faded");
                    if !self.sprite(&format!("{spr}.d"), px, py, 3, Blit { pale, ..Default::default() }) {
                        fallback_person(&mut self.canvas, px, py, hash(e.x, e.y));
                    }
                }
                EntKind::Chest { .. } => {
                    let open = self.save.var(&self.flag_of(&e, 'c')) != 0;
                    if !self.sprite(if open { "tile.chest.open" } else { "tile.chest" }, px, py, 3, Blit::default()) {
                        self.canvas.fill_rect(rect(px + 8, py + 14, 32, 26), 0);
                        self.canvas.fill_rect(rect(px + 11, py + 17, 26, 20), if open { 255 } else { 153 });
                    }
                }
                EntKind::Sign(_) => {
                    if let Some(s) = self.tile_sprite('s', e.x, e.y) {
                        gfx::blit(&mut self.canvas, &s, px, py, 3, Blit::default());
                    } else {
                        self.canvas.fill_rect(rect(px + 10, py + 8, 28, 20), 0);
                        self.canvas.fill_rect(rect(px + 13, py + 11, 22, 14), 255);
                        self.canvas.fill_rect(rect(px + 22, py + 28, 4, 16), 0);
                    }
                }
                EntKind::Thin { .. } => {
                    if !self.sprite("tile.thin", px, py, 3, Blit::default()) {
                        self.canvas.stroke_circle(px as f32 + 24.0, py as f32 + 24.0, 18.0, 3.0, 0);
                        self.canvas.stroke_circle(px as f32 + 24.0, py as f32 + 24.0, 10.0, 2.0, 119);
                    }
                }
                EntKind::Rub { .. } => {
                    if self.save.var(&self.flag_of(&e, 'r')) != 0 {
                        if !self.sprite("tile.rub", px, py, 3, Blit::default()) {
                            self.canvas.stroke_circle(px as f32 + 24.0, py as f32 + 24.0, 12.0, 2.0, 85);
                        }
                    } else {
                        // What bleeds through: three faint dots, for those who look.
                        for k in 0..3 {
                            self.canvas.fill_rect(rect(px + 14 + k * 9, py + 30 - k * 5, 3, 3), 187);
                        }
                    }
                }
                EntKind::Warp { .. } if self.map.kind == "world" => {
                    let icon = match e.sym {
                        'C' => "city",
                        'V' => "village",
                        'D' => "cave",
                        'R' => "ruin",
                        'T' => "tower",
                        'K' => "keep",
                        'P' => "port",
                        'A' => "abbey",
                        'S' => "stone",
                        'M' => "camp",
                        'F' => "forest",
                        'X' => "peak",
                        _ => "town",
                    };
                    if !self.sprite(&format!("tile.w.{icon}"), px, py, 3, Blit::default()) {
                        self.canvas.fill_rect(rect(px + 8, py + 12, 32, 28), 0);
                        self.canvas.fill_rect(rect(px + 12, py + 16, 24, 20), 255);
                    }
                }
                _ => {}
            }
        }
        // The leader.
        let (px, py) = (VIEW.x + (me.0 - ox) * T, VIEW.y + (me.1 - oy) * T);
        let lead = self.save.party.first().cloned().unwrap_or_else(|| "wren".into());
        let on_water = self.map.tile(me.0, me.1) == '~';
        let base = if on_water { "char.ship".to_string() } else { self.db.heroes.get(&lead).map_or("char.wren".into(), |h| h.sprite.clone()) };
        let (suffix, mirror) = match self.save.dir {
            1 => ("u", false),
            2 => ("l", false),
            3 => ("l", true),
            _ => ("d", false),
        };
        if !self.sprite(&format!("{base}.{suffix}"), px, py, 3, Blit { mirror, ..Default::default() }) && !self.sprite(&format!("{base}.d"), px, py, 3, Blit::default()) {
            fallback_person(&mut self.canvas, px, py, 7);
            self.canvas.fill_rect(rect(px + 20, py + 2, 8, 6), 0);
        }
        if self.map.verso {
            self.canvas.invert_rect(VIEW);
        }
        // Ink under the finger.
        for (a, b) in self.ink.clone() {
            self.canvas.line(a.0 as f32, a.1 as f32, b.0 as f32, b.1 as f32, 5.0, if self.map.verso { 255 } else { 0 });
        }
    }

    pub(crate) fn paint_status(&mut self) {
        self.canvas.fill_rect(rect(0, 0, W, 42), 255);
        self.canvas.fill_rect(rect(0, 41, W, 2), 0);
        let env = self.env();
        let (hour, minute, moon) = (env.hour(), env.minute(), env.moon());
        let name = if matches!(self.mode, Mode::Title) { "Inksaga".to_string() } else { self.map.name.clone() };
        gfx::text_in(&mut self.canvas, &mut self.text, &name, &gfx::UI_B, rect(12, 9, 430, 30), Align::Left, Some(1));
        let right = format!("{} gold    {hour}:{minute:02}", self.save.gold);
        gfx::text_in(&mut self.canvas, &mut self.text, &right, &gfx::UI, rect(430, 10, 330, 30), Align::Right, Some(1));
        if !self.sprite(&format!("icon.moon.{moon}"), 772, 5, 2, Blit::default()) {
            self.canvas.stroke_circle(788.0, 21.0, 11.0, 2.0, 0);
            if moon == 4 {
                self.canvas.fill_circle(788.0, 21.0, 7.0, 119);
            }
        }
    }

    /// A row for each of the company: face, name, level, health and Ink.
    pub(crate) fn paint_party(&mut self, x: i32, y: i32, w: i32, row_h: i32, mark: Option<usize>) {
        let db = self.db.clone();
        let rows: Vec<(String, String, i32, i32, i32, i32, i32)> = self
            .save
            .active()
            .iter()
            .map(|h| {
                let s = h.stats(&db);
                (h.id.clone(), h.name.clone(), h.level, h.hp, s[0], h.mp, s[1])
            })
            .collect();
        for (i, (id, name, level, hp, mhp, mp, mmp)) in rows.into_iter().enumerate() {
            let ry = y + i as i32 * row_h;
            if mark == Some(i) {
                self.canvas.fill_rect(rect(x, ry, w, row_h - 4), 221);
            }
            let face = db.heroes.get(&id).map(|h| h.face.clone()).unwrap_or_default();
            if !self.sprite(&face, x + 4, ry + 4, 2, Blit::default()) {
                self.canvas.fill_rect(rect(x + 4, ry + 4, 64, 64), 0);
                self.canvas.fill_rect(rect(x + 7, ry + 7, 58, 58), 238);
            }
            gfx::text_in(&mut self.canvas, &mut self.text, &name, &gfx::NAME, rect(x + 78, ry + 2, 200, 30), Align::Left, Some(1));
            gfx::text_in(&mut self.canvas, &mut self.text, &format!("Lv {level}"), &gfx::SMALL, rect(x + 78, ry + 32, 70, 20), Align::Left, Some(1));
            let bw = w - 300;
            gfx::bar(&mut self.canvas, rect(x + 290, ry + 10, bw, 16), hp, mhp, 0);
            gfx::bar(&mut self.canvas, rect(x + 290, ry + 40, bw, 12), mp, mmp, 119);
            gfx::text_in(&mut self.canvas, &mut self.text, &format!("{hp}/{mhp}"), &gfx::NUM, rect(x + 170, ry + 6, 112, 22), Align::Right, Some(1));
            gfx::text_in(&mut self.canvas, &mut self.text, &format!("{mp}/{mmp}"), &gfx::SMALL, rect(x + 170, ry + 36, 112, 20), Align::Right, Some(1));
        }
    }

    fn paint_field_panel(&mut self) {
        gfx::window(&mut self.canvas, PANEL);
        self.paint_party(PANEL.x + 14, PANEL.y + 14, 560, 76, None);
        let bx = PANEL.x + 596;
        for (i, (label, id)) in [("Company", 10u32), ("Journal", 11), ("Map", 12), ("Satchel", 13)].into_iter().enumerate() {
            self.button(rect(bx, PANEL.y + 16 + i as i32 * 90, 204, 76), label, id, false, false);
        }
    }

    fn paint_say(&mut self, name: &str, face: Option<&Sprite>, text: &str, more: bool) {
        gfx::window(&mut self.canvas, PANEL);
        let mut x = PANEL.x + 28;
        if let Some(f) = face {
            self.canvas.fill_rect(rect(PANEL.x + 22, PANEL.y + 22, 136, 136), 0);
            gfx::blit(&mut self.canvas, f, PANEL.x + 26, PANEL.y + 26, 4, Blit::default());
            x = PANEL.x + 176;
        }
        let mut y = PANEL.y + 22;
        if !name.is_empty() {
            gfx::text_in(&mut self.canvas, &mut self.text, name, &gfx::NAME, rect(x, y, 500, 34), Align::Left, Some(1));
            y += 38;
        }
        let style = if name.is_empty() { gfx::STORY_I } else { gfx::STORY };
        let w = PANEL.x + PANEL.w as i32 - 28 - x;
        gfx::text_in(&mut self.canvas, &mut self.text, text, &style, rect(x, y, w, PANEL.h as i32 - (y - PANEL.y) - 20), Align::Left, None);
        // A mark that there is more: a little triangle.
        let (mx, my) = (PANEL.x + PANEL.w as i32 - 44, PANEL.y + PANEL.h as i32 - 36);
        for k in 0..8 {
            self.canvas.fill_rect(rect(mx + k, my + k, 16 - 2 * k, 1), if more { 0 } else { 136 });
        }
    }

    fn paint_choice(&mut self, labels: &[String]) {
        gfx::window(&mut self.canvas, PANEL);
        let n = labels.len().max(1) as i32;
        let h = ((PANEL.h as i32 - 28) / n).min(86);
        for (i, l) in labels.iter().enumerate() {
            let r = rect(PANEL.x + 18, PANEL.y + 14 + i as i32 * h, PANEL.w as i32 - 36, h - 8);
            self.canvas.fill_rect(r, 0);
            self.canvas.fill_rect(rect(r.x + 2, r.y + 2, r.w as i32 - 4, r.h as i32 - 4), 255);
            let (_, th) = self.text.measure(l, &gfx::STORY, Some(r.w - 40), Some(2));
            gfx::text_in(&mut self.canvas, &mut self.text, l, &gfx::STORY, rect(r.x + 20, r.y + (r.h as i32 - th as i32) / 2 - 2, r.w as i32 - 40, r.h as i32), Align::Left, Some(2));
            self.hit(r, 100 + i as u32);
        }
    }

    /// Paint the picture for the state as it is. Call after every input.
    pub fn paint(&mut self) {
        self.hits.clear();
        let mode = std::mem::replace(&mut self.mode, Mode::Field);
        match &mode {
            Mode::Title => self.paint_title(),
            Mode::Field => {
                self.paint_status();
                self.paint_view();
                self.paint_field_panel();
            }
            Mode::Say { name, face, pages, page } => {
                self.paint_status();
                self.paint_view();
                self.paint_say(name, face.as_deref(), &pages[*page], *page + 1 < pages.len());
            }
            Mode::Choice { labels, .. } => {
                self.paint_status();
                self.paint_view();
                self.paint_choice(labels);
            }
            Mode::Inn { price } => {
                self.paint_status();
                self.paint_view();
                gfx::window(&mut self.canvas, PANEL);
                gfx::text_in(&mut self.canvas, &mut self.text, &format!("A bed for the night: {price} gold. The company will be healed and the game saved."), &gfx::STORY, rect(PANEL.x + 30, PANEL.y + 30, PANEL.w as i32 - 60, 120), Align::Left, None);
                self.button(rect(PANEL.x + 40, PANEL.y + 190, 340, 90), "Stay the night", 100, false, self.save.gold < *price);
                self.button(rect(PANEL.x + 430, PANEL.y + 190, 340, 90), "Not now", 101, false, false);
            }
            Mode::Thin { .. } => {
                self.paint_status();
                self.paint_view();
                gfx::window(&mut self.canvas, PANEL);
                let turn = self.save.settings.turn_reader;
                let msg = if turn { "The page is thin here. You can feel the other side of it.\nTurn the reader upside down to pass through." } else { "The page is thin here. You can feel the other side of it." };
                gfx::text_in(&mut self.canvas, &mut self.text, msg, &gfx::STORY_I, rect(PANEL.x + 30, PANEL.y + 30, PANEL.w as i32 - 60, 150), Align::Left, None);
                self.button(rect(PANEL.x + 40, PANEL.y + 220, 340, 90), "Pass through", 100, false, false);
                self.button(rect(PANEL.x + 430, PANEL.y + 220, 340, 90), "Stay", 101, false, false);
            }
            Mode::Card { a, b } => {
                self.canvas.fill(255);
                self.canvas.fill_rect(rect(120, 470, W - 240, 3), 0);
                gfx::text_in(&mut self.canvas, &mut self.text, a, &gfx::HEAD, rect(40, 400, W - 80, 60), Align::Center, Some(1));
                gfx::text_in(&mut self.canvas, &mut self.text, b, &gfx::BIG, rect(40, 500, W - 80, 200), Align::Center, Some(3));
                self.sprite("ui.emblem", W / 2 - 64, 200, 2, Blit::default());
            }
            Mode::Namer { name, .. } => self.paint_namer(name),
            Mode::GameOver => {
                self.canvas.fill(255);
                gfx::text_in(&mut self.canvas, &mut self.text, "The page goes white.", &gfx::BIG, rect(40, 380, W - 80, 80), Align::Center, Some(1));
                gfx::text_in(&mut self.canvas, &mut self.text, "But what was written once can be read again.", &gfx::STORY_I, rect(80, 470, W - 160, 80), Align::Center, None);
                let has = self.has_save();
                self.button(rect(212, 620, 400, 90), "Read on from the last save", 1, false, !has);
                self.button(rect(212, 740, 400, 90), "Close the book", 2, false, false);
            }
            Mode::Ending { n, page } => self.paint_ending(*n, *page),
            Mode::Fight(f) => fight::paint(self, f),
            Mode::Menu(m) => menu::paint(self, m),
            Mode::Shop(s) => menu::paint_shop(self, s),
        }
        self.mode = mode;
        if let Some((t, _)) = self.toast.clone() {
            let r = rect(90, VIEW.y + VIEW.h as i32 - 76, W - 180, 60);
            gfx::window(&mut self.canvas, r);
            gfx::text_in(&mut self.canvas, &mut self.text, &t, &gfx::UI, rect(r.x + 14, r.y + 18, r.w as i32 - 28, 30), Align::Center, Some(1));
        }
    }

    fn paint_title(&mut self) {
        self.canvas.fill(255);
        self.sprite("ui.emblem", W / 2 - 128, 150, 4, Blit::default());
        gfx::text_in(&mut self.canvas, &mut self.text, "INKSAGA", &gfx::BIG.color(0), rect(0, 440, W, 80), Align::Center, Some(1));
        self.canvas.fill_rect(rect(250, 520, W - 500, 2), 0);
        gfx::text_in(&mut self.canvas, &mut self.text, "The Palimpsest Crown", &gfx::HEAD, rect(0, 536, W, 50), Align::Center, Some(1));
        let has = self.has_save();
        self.button(rect(212, 680, 400, 86), "Continue", 1, false, !has);
        self.button(rect(212, 790, 400, 86), "A new tale", 2, false, false);
        self.button(rect(212, 900, 400, 86), "Close the book", 3, false, false);
        gfx::text_in(&mut self.canvas, &mut self.text, "Tap to walk and to speak. Draw glyphs to cast. Page keys: on, and back.", &gfx::SMALL, rect(40, 1080, W - 80, 30), Align::Center, Some(1));
    }

    fn paint_namer(&mut self, name: &str) {
        self.canvas.fill(255);
        gfx::text_in(&mut self.canvas, &mut self.text, "What is the lamplighter called?", &gfx::HEAD, rect(40, 120, W - 80, 50), Align::Center, Some(1));
        gfx::window(&mut self.canvas, rect(212, 210, 400, 90));
        gfx::text_in(&mut self.canvas, &mut self.text, name, &gfx::BIG, rect(212, 222, 400, 70), Align::Center, Some(1));
        for i in 0..26u32 {
            let (cx, cy) = ((i % 7) as i32, (i / 7) as i32);
            let label = ((b'A' + i as u8) as char).to_string();
            self.button(rect(68 + cx * 100, 360 + cy * 100, 90, 90), &label, 200 + i, false, false);
        }
        self.button(rect(568, 660, 190, 90), "Rub out", 226, false, name.is_empty());
        self.button(rect(212, 840, 400, 96), "That is the name", 227, false, name.is_empty());
    }

    fn paint_ending(&mut self, n: i32, page: usize) {
        self.canvas.fill(255);
        let (title, line) = match n {
            2 => ("Rewrite", "A kind world, and no one in it who remembers the price."),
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
                let text = format!("{} of Hollowmere\n\n{} hours and {} minutes on the page\n{} steps walked\nLevel {}\n{} of the bestiary met\n\nThe company:\n{}", s.heroes.first().map_or("Wren", |h| h.name.as_str()), hours, s.play_s / 60 % 60, s.steps, s.lead_level(), s.seen.iter().filter(|x| !x.starts_with("scan.")).count(), s.heroes.iter().map(|h| h.name.clone()).collect::<Vec<_>>().join(", "));
                gfx::text_in(&mut self.canvas, &mut self.text, &text, &gfx::STORY, rect(80, 300, W - 160, 600), Align::Center, None);
            }
            _ => {
                gfx::text_in(&mut self.canvas, &mut self.text, "INKSAGA", &gfx::BIG, rect(0, 420, W, 80), Align::Center, Some(1));
                gfx::text_in(&mut self.canvas, &mut self.text, "The Palimpsest Crown\n\nwritten for the page you are holding\n\nThank you for reading to the end.", &gfx::STORY, rect(80, 520, W - 160, 400), Align::Center, None);
            }
        }
    }

    /// The picture for the panel: the canvas, turned over when the reader is.
    pub fn frame(&self) -> Vec<u8> {
        let mut p = self.canvas.pixels.clone();
        if self.upside_down {
            p.reverse();
        }
        p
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

pub(crate) fn glyph_word(g: &str) -> &'static str {
    match g {
        "line" => "stroke",
        "caret" => "caret",
        "vee" => "vee",
        "zig" => "zigzag",
        "square" => "lintel",
        "circle" => "ring",
        "triangle" => "triangle",
        "spiral" => "spiral",
        "wave" => "wave",
        "check" => "tick",
        "arrow" => "arrowhead",
        "ell" => "corner",
        "loop" => "loop",
        "eight" => "figure of eight",
        "star" => "star",
        "hook" => "hook",
        _ => "glyph",
    }
}

/// A tile for which no sprite is drawn yet: plain but readable.
fn fallback_tile(c: &mut Canvas, ch: char, x: i32, y: i32) {
    let (bg, mark): (u8, Option<u8>) = match ch {
        '.' | ',' | '_' | 'q' => (238, None),
        ':' | '=' | '+' | '<' | '>' | 'd' => (204, Some(119)),
        '"' | '*' | '-' => (221, Some(153)),
        '#' | '^' | 'r' | 'v' => (85, Some(34)),
        't' | 'y' | 'f' => (238, Some(68)),
        '~' => (136, Some(204)),
        '%' => (255, None),
        _ => (238, Some(102)),
    };
    c.fill_rect(rect(x, y, T, T), bg);
    if let Some(m) = mark {
        match ch {
            't' | 'y' | 'f' => c.fill_circle(x as f32 + 24.0, y as f32 + 22.0, 18.0, m),
            '#' | '^' | 'r' | 'v' => {
                c.fill_rect(rect(x, y + 22, T, 3), m);
                c.fill_rect(rect(x + 22, y, 3, 22), m);
            }
            '~' | '-' | '"' | '*' => {
                c.fill_rect(rect(x + 8, y + 14, 14, 3), m);
                c.fill_rect(rect(x + 26, y + 30, 14, 3), m);
            }
            ':' | '=' => c.fill_rect(rect(x + 6, y + 6, 4, 4), m),
            '<' | '>' | '+' | 'd' => {
                c.fill_rect(rect(x + 8, y + 8, 32, 32), m);
                c.fill_rect(rect(x + 12, y + 12, 24, 24), if ch == 'd' { 0 } else { 238 });
            }
            _ => {
                c.fill_rect(rect(x + 10, y + 12, 28, 28), 0);
                c.fill_rect(rect(x + 13, y + 15, 22, 22), m.saturating_add(100));
            }
        }
    }
}

fn fallback_person(c: &mut Canvas, x: i32, y: i32, seed: u32) {
    let shade = [68u8, 119, 170][(seed % 3) as usize];
    c.fill_circle(x as f32 + 24.0, y as f32 + 14.0, 11.0, 0);
    c.fill_circle(x as f32 + 24.0, y as f32 + 14.0, 8.0, 238);
    c.fill_rect(rect(x + 12, y + 24, 24, 21), 0);
    c.fill_rect(rect(x + 15, y + 27, 18, 15), shade);
}
