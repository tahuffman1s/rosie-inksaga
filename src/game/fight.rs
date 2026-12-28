//! The battle screen: orders by tap, by list, or by a glyph drawn over the foe; then the
//! round plays itself, one thing at a time.

use super::diorama::{self, Cam, Diorama, Light};
use super::stage::{Act, Actor, On};
use super::trace::{praise, Trace};
use super::{Dirty, Game, Input, Mode, PANEL, VIEW};
use crate::battle::{Action, Battle, Outcome, Step};
use crate::db::{Db, Target};
use crate::gfx::{self, rect, Blit};
use crate::glyph;
use crate::state::Save;
use crate::world::Map;
use rosie_app::rosie_platform::Rect;
use rosie_app::rosie_ui::text::Align;
use std::collections::VecDeque;
use std::rc::Rc;

#[derive(Clone, PartialEq)]
enum Sub {
    None,
    /// The symbol of a spell is being drawn for this order.
    Draw(Box<Trace>, Action),
    Skills(usize),
    Items(usize),
    /// An order that still needs its foe, or its ally.
    PickFoe(Action),
    PickAlly(Action),
}

enum Phase {
    Orders,
    Playing,
    Won { lines: Vec<String>, at: usize },
}

pub(crate) struct Fight {
    pub b: Battle,
    orders: Vec<Option<Action>>,
    last: Vec<Action>,
    cur: usize,
    phase: Phase,
    sub: Sub,
    steps: VecDeque<Step>,
    msg: String,
    mark: Option<(bool, usize, Option<i32>)>,
    shown_h: Vec<i32>,
    shown_f: Vec<i32>,
    gone: Vec<bool>,
    ticks: i32,
    scripted: bool,
    nolose: bool,
    /// Lightning was shown: the lamp may flare.
    flare: bool,
    /// What is seen over the one it happens to, and since when.
    fx: String,
    since: u64,
    /// Who strikes the blow that is told.
    by: Option<(bool, usize)>,
}

impl Fight {
    #[allow(clippy::too_many_arguments)]
    pub fn new(db: &Db, save: &Save, mons: &[String], noflee: bool, nolose: bool, scripted: bool, moon: i32, seed: u64, alone: Option<&str>) -> Fight {
        let b = Battle::with(db, save, mons, noflee, moon, seed, alone);
        let names: Vec<String> = b.foes.iter().map(|f| f.name.clone()).collect();
        let msg = match names.len() {
            0 => "No enemies.".to_string(),
            // (People seldom begin it.)
            _ if b.foes.iter().all(|f| f.id.starts_with("folk:")) => format!("{} won't go down easily.", names[0]),
            1 => format!("{} attacks!", names[0]),
            _ => format!("{} and {} more attack!", names[0], names.len() - 1),
        };
        let mut f = Fight {
            orders: vec![None; b.heroes.len()],
            last: Vec::new(),
            cur: 0,
            phase: Phase::Orders,
            sub: Sub::None,
            steps: VecDeque::new(),
            msg,
            mark: None,
            shown_h: b.heroes.iter().map(|h| h.hp).collect(),
            shown_f: b.foes.iter().map(|h| h.hp).collect(),
            gone: vec![false; b.foes.len()],
            ticks: 0,
            scripted,
            nolose,
            flare: false,
            fx: String::new(),
            since: 0,
            by: None,
            b,
        };
        f.cur = f.next_hero(0).unwrap_or(0);
        f
    }

    pub fn sheet(&self) -> Option<(String, Rect)> {
        match &self.sub {
            Sub::Draw(t, _) => Some((t.spell.clone(), t.area)),
            _ => None,
        }
    }

    /// All that this round still has to tell, for tests.
    #[cfg(test)]
    pub fn told(&self) -> Vec<String> {
        std::iter::once(self.msg.clone()).chain(self.steps.iter().map(|s| s.text.clone())).collect()
    }

    /// Is it the player's turn to say what is done?
    #[cfg(test)]
    pub fn orders(&self) -> bool {
        matches!(self.phase, Phase::Orders)
    }

    pub fn drawing(&self) -> bool {
        matches!((&self.phase, &self.sub), (Phase::Orders, Sub::Draw(..)))
    }

    pub fn playing(&self, save: &Save) -> bool {
        matches!(self.phase, Phase::Playing) && save.settings.auto_text
    }

    fn can_act(&self, i: usize) -> bool {
        self.b.heroes[i].alive() && !self.b.heroes[i].has("sleep") && !self.b.heroes[i].has("stun")
    }

    /// The first hero from `i` on who can be given an order and has none.
    fn next_hero(&self, i: usize) -> Option<usize> {
        (i..self.b.heroes.len()).find(|&k| self.can_act(k) && self.orders[k].is_none())
    }

    /// How many of an item the orders of this round will use.
    fn spoken_for(&self, item: &str) -> i32 {
        self.orders.iter().flatten().filter(|o| matches!(o, Action::Item { item: i, .. } if i == item)).count() as i32
    }

    fn start_round(&mut self, db: &Db) {
        let orders: Vec<Action> = self.orders.iter().map(|o| o.clone().unwrap_or(Action::Guard)).collect();
        self.shown_h = self.b.heroes.iter().map(|h| h.hp).collect();
        self.shown_f = self.b.foes.iter().map(|h| h.hp).collect();
        self.last = orders.clone();
        self.steps = self.b.round(db, &orders).into();
        self.phase = Phase::Playing;
        self.sub = Sub::None;
        self.ticks = 0;
        self.advance();
    }

    fn give(&mut self, db: &Db, a: Action) {
        if !self.b.allowed(&a) {
            self.msg = "The Editor has blocked that command.".into();
            self.sub = Sub::None;
            return;
        }
        self.orders[self.cur] = Some(a);
        self.sub = Sub::None;
        match self.next_hero(self.cur + 1) {
            Some(n) => self.cur = n,
            None => self.start_round(db),
        }
    }

    /// Give the order; but if it is a spell that must be drawn, draw it first.
    fn order(&mut self, g: &Game, a: Action) {
        if let Action::Cast { spell, fair: 0, .. } = &a {
            if g.save.settings.draw && self.b.allowed(&a) && g.db.spells.get(spell).is_some_and(|s| s.drawn()) {
                let foes: Vec<i32> = self.b.foes.iter().filter(|f| f.alive()).map(|f| f.level).collect();
                let edge = self.b.heroes[self.cur].level - foes.iter().sum::<i32>() / foes.len().max(1) as i32;
                let t = Trace::new(g, spell, rect(VIEW.x + 208, VIEW.y + 96, 400, 400), edge);
                self.sub = Sub::Draw(Box::new(t), a);
                return;
            }
        }
        let db = g.db.clone();
        self.give(&db, a);
    }

    /// The symbol is done, or the time is up.
    fn drawn(&mut self, g: &mut Game) {
        let Sub::Draw(t, Action::Cast { spell, target, .. }) = std::mem::replace(&mut self.sub, Sub::None) else { return };
        let score = t.score(g);
        g.practise("magic", 1 + score / 12);
        let fair = if score < crate::symbol::BOTCHED { -1 } else { score };
        let db = g.db.clone();
        self.give(&db, Action::Cast { spell, target, fair });
        if matches!(self.phase, Phase::Orders) {
            self.msg = praise(score).into();
        }
    }

    /// Show the next thing that happened. `false`: the round has been told.
    fn advance(&mut self) -> bool {
        let Some(s) = self.steps.pop_front() else { return false };
        self.msg = s.text;
        self.mark = s.who.map(|(h, i)| (h, i, s.amount));
        if let (Some((hero, i)), Some(a)) = (s.who, s.amount) {
            let (shown, max) = if hero { (&mut self.shown_h[i], self.b.heroes[i].max_hp()) } else { (&mut self.shown_f[i], self.b.foes[i].max_hp()) };
            *shown = (*shown - a).clamp(0, max);
        }
        self.fx = s.fx.clone();
        // A spell's first line is about the one who casts it.
        self.by = s.by.or(s.who.filter(|_| s.amount.is_none() && !matches!(s.fx.as_str(), "" | "miss" | "fall" | "heal" | "buff" | "debuff" | "scan")));
        if s.fx == "storm" {
            self.flare = true;
        }
        if s.fx == "fall" {
            if let Some((false, i)) = s.who {
                self.gone[i] = true;
            }
        }
        self.ticks = 0;
        true
    }

    fn foe_rects(&self, g: &Game) -> Vec<Rect> {
        let sizes: Vec<i32> = self.b.foes.iter().map(|f| g.sprites.get(&f.sprite).map_or(32, |s| s.w.max(s.h))).collect();
        let total: i32 = sizes.iter().sum();
        let n = sizes.len().max(1) as i32;
        let tall = sizes.iter().copied().max().unwrap_or(32);
        let scale = [9, 6, 5, 4, 3, 2].into_iter().find(|s| total * s + (n - 1) * 16 <= 780 && tall * s <= if tall < 24 { 160 } else { 384 }).unwrap_or(2);
        let gap = ((800 - total * scale) / (n + 1)).clamp(8, 90);
        let width = total * scale + gap * (n - 1);
        let mut x = VIEW.x + (VIEW.w as i32 - width) / 2;
        let base = VIEW.y + FOOT;
        sizes
            .iter()
            .map(|s| {
                let r = rect(x, base - s * scale, s * scale, s * scale);
                x += s * scale + gap;
                r
            })
            .collect()
    }
}

/// Where the foes stand, and where the party does (down from the top of the view).
const FOOT: i32 = 488;
const RANK: i32 = 562;

/// The country a battle is fought in, which decides what stands around it.
fn scene_of(theme: &str, kind: &str, tile: char) -> &'static str {
    if kind == "world" {
        return match tile {
            '~' => "sea",
            '_' | '+' => "desert",
            '-' => "marsh",
            'q' => "snow",
            'd' | '%' => "pale",
            _ => "plains",
        };
    }
    match theme {
        "village" | "city" => "town",
        "port" => "harbour",
        "sylvar" | "forest" => "forest",
        "marsh" => "marsh",
        "snow" => "snow",
        "pale" => "pale",
        "desert_city" => "town",
        "dunes" => "desert",
        "ship" => "sea",
        "cave" | "seacave" | "sewer" | "ice" => "cave",
        "mine" => "mine",
        "ruin" | "tomb" => "crypt",
        "library" => "library",
        "house" | "tent" => "room",
        "forge" => "forge",
        "hall" | "keep" | "cells" | "abbey" | "dvarrin" | "asterane" | "colophon" => "hall",
        _ => "plains",
    }
}

/// Where the open ground of a battle begins on its map (tiles), and how large that map is.
const AX: i32 = 13;
const AY: i32 = 25;
const AW: i32 = 43;
const AH: i32 = 42;

/// A stage for a battle, made of the tiles of the place it happens in: open ground before,
/// and behind and beside it what one sees there.
fn arena(from: &Map, tile: char, seed: u32) -> Map {
    let scene = scene_of(&from.theme, &from.kind, tile);
    let theme = match (scene, from.kind.as_str()) {
        ("sea", _) => "port",
        ("plains", _) => "village",
        ("desert", "world") => "dunes",
        ("marsh", "world") => "marsh",
        ("snow", "world") => "snow",
        ("pale", "world") => "pale",
        _ if from.id.starts_with("col_w_") => "colophon",
        _ => from.theme.as_str(),
    };
    let mut m = Map { id: "arena".into(), theme: theme.into(), kind: "arena".into(), verso: from.verso, w: AW, h: AH, tiles: vec!['.'; (AW * AH) as usize], ..Default::default() };
    let roll = |x: i32, y: i32, n: u32| super::hash(x * 7 + seed as i32, y * 13 + (seed >> 9) as i32) % n;
    for y in 0..AH {
        for x in 0..AW {
            // As seen from the open ground: `u` and `v` on the page.
            let (u, v) = (x - AX, y - AY);
            // How far outside the open ground it is, behind and beside.
            let (back, side) = (4 - v, (1 - u).max(u - 15));
            let wild = back.max(if v < 11 { side } else { 0 });
            let r = roll(x, y, 100);
            let ch = match scene {
                "sea" => {
                    if back > 0 || side > 1 {
                        '~'
                    } else if back == 0 || side == 1 {
                        'f'
                    } else {
                        '='
                    }
                }
                "town" | "harbour" => {
                    // Two houses and a lane between them.
                    let house = (0..=6).contains(&u) || (10..=16).contains(&u);
                    let k = if u < 8 { u } else { u - 10 };
                    match v {
                        1 | 2 | 0 if house => 'r',
                        3 if house => ['#', 'v', '#', '+', '#', 'v', '#'][k.clamp(0, 6) as usize],
                        5 if u == 8 || u == -1 || u == 17 => 'l',
                        _ if v < 0 && scene == "harbour" => '~',
                        _ if (v < 0 || side > 1) && r < 70 => 't',
                        _ if u == 8 && v < 6 => ':',
                        _ if r < 6 => ',',
                        _ => '.',
                    }
                }
                "forest" => match wild {
                    3.. => 't',
                    1..=2 if r < 72 => 't',
                    1..=2 => 'y',
                    _ if r < 12 => '"',
                    _ if r < 18 => ',',
                    _ => '.',
                },
                "plains" => match wild {
                    4.. if r < 42 => 't',
                    2.. if r < 20 => 't',
                    1.. if r < 30 => ['y', 'o', '"'][r as usize % 3],
                    _ if r < 10 => '"',
                    _ if r < 15 => ',',
                    _ => '.',
                },
                "marsh" => match wild {
                    2.. if r < 45 => '-',
                    2.. if r < 70 => 't',
                    1.. if r < 50 => '"',
                    _ if r < 9 => '-',
                    _ if r < 20 => '"',
                    _ => '.',
                },
                "snow" | "pale" => match wild {
                    2.. if r < if scene == "snow" { 58 } else { 24 } => 't',
                    1.. if r < 14 => 'o',
                    _ if r < 9 => ',',
                    _ => '.',
                },
                "desert" => match wild {
                    8.. if r < 40 => '^',
                    2.. if r < 12 => 't',
                    1.. if r < 24 => ['o', 'y'][r as usize % 2],
                    _ if r < 8 => ',',
                    _ => '.',
                },
                // Under a roof: a wall behind, open to us.
                _ => {
                    let front = v == 4;
                    if v < 4 || side > 3 {
                        if v == 3 && side <= 3 && scene != "cave" && scene != "mine" && scene != "crypt" && u.rem_euclid(5) == 3 { 'v' } else { '#' }
                    } else {
                        match scene {
                            "library" if front => 'k',
                            "library" if side >= 2 && v % 3 != 0 => 'k',
                            "forge" if front && u % 6 == 2 => 'h',
                            "forge" if side == 2 && v % 4 == 1 => 'n',
                            "room" if front && u == 8 => 'h',
                            "room" if front && (u < 4 || u > 13) => 'k',
                            "room" if side == 2 && v % 3 == 0 => 'u',
                            "hall" if (front && u % 4 == 1) || (side == 2 && v % 4 == 0) => '|',
                            "hall" if front && u % 4 == 3 => 'l',
                            "crypt" if front && u % 3 == 1 => 'g',
                            "crypt" if side == 2 && v % 4 == 0 => '|',
                            "mine" if side == 2 && v % 3 == 0 => '|',
                            "mine" if front && u % 5 == 1 => 'u',
                            "cave" | "mine" | "crypt" if (front || side >= 2) && r < 42 => ['o', 'z'][r as usize % 2],
                            _ if r < 7 => ',',
                            _ => '.',
                        }
                    }
                }
            };
            m.set(x, y, ch);
        }
    }
    m
}

/// The view of a battle: made once, when it begins (or the light changes).
fn look(g: &mut Game) {
    let tile = g.map.tile(g.save.x, g.save.y);
    let key = format!("fight {} {} {} {:?}", g.map.id, g.save.steps, g.ambient(), g.weather());
    if g.dio_key == key {
        return;
    }
    let place = super::hash(g.save.x + g.map.id.len() as i32 * 31, g.save.y);
    let mut sky = g.sky();
    if g.map.dark > 0 {
        sky.ambient = 0.3;
        sky.lights = vec![Light { u: 8.5, v: 10.5, r: 13.0, front: false }];
    } else if sky.ambient < 1.0 {
        // The lamp the party carries, and what lamps stand there.
        sky.ambient = sky.ambient.max(0.45);
        sky.lights = vec![Light { u: 8.5, v: 12.0, r: 9.0, front: false }];
        sky.lights.extend([-1.0, 8.0, 17.0].map(|u| Light { u: u + 0.5, v: 5.8, r: 3.0, front: false }));
    }
    let arena = arena(&g.map, tile, place);
    let (map, page) = (std::mem::replace(&mut g.map, arena), std::mem::replace(&mut g.page, (-99, -99)));
    sky.open = !g.indoors() && g.map.dark == 0;
    if g.indoors() {
        sky.fog = 0;
    }
    let d = Diorama::render(diorama::VH, Cam::battle(), AX, AY, &sky, |x, y| g.cell(x, y));
    g.map = map;
    g.page = page;
    g.stage.dio = Rc::new(d);
    g.dio_key = key;
}

/// Where the heroes stand: x of each, 64 dots wide.
fn rank_x(n: usize, i: usize) -> i32 {
    let step = 150.min(700 / n.max(1) as i32);
    VIEW.x + (VIEW.w as i32 - step * n as i32) / 2 + step * i as i32 + (step - 64) / 2
}

fn battle_items(g: &Game) -> Vec<(String, i32)> {
    g.save.items.iter().filter(|(id, _)| g.db.items.get(*id).is_some_and(|it| it.kind == "use" && it.use_.as_ref().is_some_and(|(v, _)| matches!(v.as_str(), "heal" | "feast" | "mp" | "revive" | "cure" | "elixir" | "cast")))).map(|(id, n)| (id.clone(), *n)).collect()
}

pub(super) fn finish(g: &mut Game, f: &mut Fight) {
    // What the fight did to the company stays done.
    for h in &f.b.heroes {
        let won = f.b.outcome == Outcome::Won;
        if let Some(s) = g.save.hero_mut(&h.id) {
            s.hp = if h.hp == 0 && won { 1 } else { h.hp };
            s.mp = h.mp;
        }
    }
    if f.b.outcome == Outcome::Fled {
        // What was stolen is in the bag. (Of a fight that is won: `Battle::spoils`.)
        for item in std::mem::take(&mut f.b.loot) {
            g.save.give(&item, 1);
        }
    }
    if f.b.outcome == Outcome::Won {
        let mons: Vec<String> = f.b.foes.iter().filter(|f| !f.fled).map(|f| f.id.clone()).collect();
        g.jobs_beaten(&mons);
    }
    for foe in &f.b.foes {
        if f.b.outcome == Outcome::Won && !foe.fled && !foe.id.starts_with("folk:") {
            *g.save.beaten.entry(foe.id.clone()).or_insert(0) += 1;
            if g.db.monsters.get(&foe.id).is_some_and(|m| m.boss) {
                g.save.tell(format!("You beat {}.", foe.name));
            }
        }
        if foe.scanned {
            g.save.seen.insert(format!("scan.{}", foe.id));
        }
    }
}

fn glyph_likeness(db: &Db, spell: &str, stroke: &[(i32, i32)]) -> Option<i32> {
    db.symbols.get(spell).map(|s| crate::symbol::likeness(stroke, s))
}

pub(crate) fn input(g: &mut Game, input: Input, hit: Option<u32>) {
    let Mode::Fight(mut f) = std::mem::replace(&mut g.mode, Mode::Field) else { return };
    let db = g.db.clone();
    g.touch(Dirty::Some);
    let mut done: Option<(bool, bool)> = None;
    f.flare = false;
    let ordering = matches!(f.phase, Phase::Orders);
    match &mut f.phase {
        Phase::Playing => {
            let go = match input {
                Input::Tap(..) | Input::Forward | Input::Stroke(_) => true,
                Input::Tick => {
                    f.ticks += 1;
                    g.save.settings.auto_text && f.ticks >= 5
                }
                _ => false,
            };
            if !go {
                g.dirty = if g.dirty == Dirty::Some { Dirty::None } else { g.dirty };
            }
            let told = go && f.advance();
            if told {
                f.since = g.now_ms;
            }
            if go && !told {
                f.mark = None;
                f.shown_h = f.b.heroes.iter().map(|h| h.hp).collect();
                f.shown_f = f.b.foes.iter().map(|h| h.hp).collect();
                match f.b.outcome {
                    Outcome::Going => {
                        f.phase = Phase::Orders;
                        f.orders = vec![None; f.b.heroes.len()];
                        f.msg = String::new();
                        match f.next_hero(0) {
                            Some(n) => f.cur = n,
                            // Nobody can act: the round goes by.
                            None => f.start_round(&db),
                        }
                    }
                    Outcome::Won => {
                        finish(g, &mut f);
                        let (xp, gold, drops) = f.b.spoils(&db);
                        g.save.gold += gold;
                        let mut lines = vec![format!("Victory! {xp} XP and {gold} gold.")];
                        for d in drops {
                            g.save.give(&d, 1);
                            lines.push(format!("Found: {}.", db.items.get(&d).map_or(d.clone(), |i| i.name.clone())));
                        }
                        lines.extend(g.gain_xp(xp));
                        f.msg = lines[0].clone();
                        f.phase = Phase::Won { lines, at: 0 };
                    }
                    Outcome::Lost => {
                        finish(g, &mut f);
                        done = Some((false, true));
                    }
                    Outcome::Fled => {
                        finish(g, &mut f);
                        done = Some((false, false));
                    }
                }
            }
        }
        Phase::Won { lines, at } => {
            if matches!(input, Input::Tap(..) | Input::Forward) {
                *at += 1;
                if *at >= lines.len() {
                    done = Some((true, false));
                } else {
                    f.msg = lines[*at].clone();
                }
            }
        }
        Phase::Orders if input == Input::Tick => {
            g.dirty = Dirty::None;
            if matches!(&f.sub, Sub::Draw(t, _) if t.over(g.now_ms)) {
                f.drawn(g);
                g.touch(Dirty::Some);
            }
        }
        Phase::Orders => {
            orders_input(g, &mut f, input, hit);
            f.since = g.now_ms;
        }
    }
    if ordering && matches!(f.phase, Phase::Playing) {
        // What was ordered to be used is spent when the round starts.
        for a in &f.last {
            if let Action::Item { item, .. } = a {
                g.save.give(item, -1);
            }
        }
    }
    if f.flare {
        g.flare = true;
    }
    match done {
        Some((won, lost)) => g.end_fight(won, lost, f.scripted, f.nolose),
        None => g.mode = Mode::Fight(f),
    }
}

fn orders_input(g: &mut Game, f: &mut Fight, input: Input, hit: Option<u32>) {
    let db = g.db.clone();
    let hero = f.b.heroes[f.cur].clone();
    // A spell chosen: who is it for?
    let aim = |g: &Game, f: &mut Fight, spell: &str, fair: i32, near: Option<usize>| {
        let Some(sp) = db.spells.get(spell) else { return };
        if hero.mp < sp.cost {
            f.msg = format!("{} needs more Ink for {} ({}).", hero.name, sp.name, sp.cost);
            return;
        }
        let a = Action::Cast { spell: spell.to_string(), target: near.unwrap_or(0), fair };
        match sp.target {
            Target::Foe if near.is_none() && f.b.foes.iter().filter(|x| x.alive()).count() > 1 => f.sub = Sub::PickFoe(a),
            Target::Ally if near.is_none() && f.b.heroes.len() > 1 => f.sub = Sub::PickAlly(a),
            _ => f.order(g, a),
        }
    };
    match (input, hit) {
        (Input::Stroke(s), _) => {
            if !s.iter().any(|p| VIEW.contains(p.0, p.1)) {
                return;
            }
            if let Sub::Draw(t, _) = &mut f.sub {
                t.strokes.push(s);
                if t.whole(g) {
                    f.drawn(g);
                }
                return;
            }
            // The foe the stroke was drawn over.
            let rects = f.foe_rects(g);
            let (cx, cy) = (s.iter().map(|p| p.0).sum::<i32>() / s.len() as i32, s.iter().map(|p| p.1).sum::<i32>() / s.len() as i32);
            let near = (0..rects.len()).filter(|&i| f.b.foes[i].alive()).min_by_key(|&i| {
                let c = (rects[i].x + rects[i].w as i32 / 2, rects[i].y + rects[i].h as i32 / 2);
                (c.0 - cx).abs() + (c.1 - cy).abs() / 2
            });
            if glyph::read(&s, &["line"]).is_some_and(|r| r.glyph == "line") {
                if let Some(t) = near {
                    f.give(&db, Action::Attack { target: t });
                }
                return;
            }
            // A symbol drawn from memory, without an outline: a little better for it.
            let best = hero.skills.iter().filter_map(|(id, _)| Some((glyph_likeness(&db, id, &s)?, id.clone()))).max();
            match best {
                Some((like, id)) if like >= 45 => {
                    let Some(sp) = db.spells.get(&id) else { return };
                    let ally = match sp.target {
                        // The one who needs it most.
                        Target::Ally => {
                            let fallen = sp.kind == "revive";
                            (0..f.b.heroes.len()).filter(|&i| f.b.heroes[i].alive() != fallen).min_by_key(|&i| f.b.heroes[i].hp * 100 / f.b.heroes[i].max_hp().max(1)).or(Some(f.cur))
                        }
                        _ => near,
                    };
                    g.practise("magic", 3 + like / 12);
                    aim(g, f, &id, (like + 10).min(100), ally);
                }
                _ => f.msg = "That is no symbol you know. Open Skills to choose a spell.".into(),
            }
        }
        (_, Some(363)) if matches!(f.sub, Sub::Draw(..)) => f.drawn(g),
        (Input::Back, _) | (_, Some(362)) => {
            if f.sub != Sub::None {
                f.sub = Sub::None;
            } else if let Some(prev) = (0..f.cur).rev().find(|&k| f.orders[k].is_some()) {
                f.orders[prev] = None;
                f.cur = prev;
            }
        }
        (Input::Forward, _) => {
            // The same again.
            if f.last.len() == f.orders.len() && f.sub == Sub::None {
                let last = f.last.clone();
                for i in f.cur..f.orders.len() {
                    if f.can_act(i) && f.orders[i].is_none() {
                        let ok = match &last[i] {
                            Action::Cast { spell, .. } => db.spells.get(spell).is_some_and(|s| s.cost <= f.b.heroes[i].mp),
                            Action::Item { item, .. } => g.save.count(item) > f.spoken_for(item),
                            Action::Flee => false,
                            _ => true,
                        };
                        let again = if ok { last[i].clone() } else { Action::Attack { target: 0 } };
                        f.orders[i] = Some(if f.b.allowed(&again) { again } else { Action::Rewrite });
                    }
                }
                f.start_round(&db);
            } else if f.sub == Sub::None {
                let a = Action::Attack { target: 0 };
                f.give(&db, if f.b.allowed(&a) { a } else { Action::Rewrite });
            }
        }
        (_, Some(id)) if (300..310).contains(&id) => {
            let t = (id - 300) as usize;
            match f.sub.clone() {
                Sub::PickFoe(Action::Cast { spell, fair, .. }) => f.order(g, Action::Cast { spell, target: t, fair }),
                Sub::PickFoe(Action::Item { item, .. }) => f.give(&db, Action::Item { item, target: t }),
                Sub::None | Sub::PickFoe(_) => f.give(&db, Action::Attack { target: t }),
                _ => {}
            }
        }
        (_, Some(id)) if (320..324).contains(&id) => {
            let t = (id - 320) as usize;
            match f.sub.clone() {
                Sub::PickAlly(Action::Cast { spell, fair, .. }) => f.order(g, Action::Cast { spell, target: t, fair }),
                Sub::PickAlly(Action::Item { item, .. }) => f.give(&db, Action::Item { item, target: t }),
                _ => {}
            }
        }
        (_, Some(345)) => f.give(&db, Action::Rewrite),
        (_, Some(340)) => f.sub = Sub::PickFoe(Action::Attack { target: 0 }),
        (_, Some(341)) => f.sub = Sub::Skills(0),
        (_, Some(342)) => f.sub = Sub::Items(0),
        (_, Some(343)) => f.give(&db, Action::Guard),
        (_, Some(344)) => f.give(&db, Action::Flee),
        (_, Some(360)) => match &mut f.sub {
            Sub::Skills(p) | Sub::Items(p) => *p = p.saturating_sub(1),
            _ => {}
        },
        (_, Some(361)) => match &mut f.sub {
            Sub::Skills(p) | Sub::Items(p) => *p += 1,
            _ => {}
        },
        (_, Some(id)) if (350..360).contains(&id) => {
            let row = (id - 350) as usize;
            match f.sub.clone() {
                Sub::Skills(page) => {
                    if let Some((sp, _)) = hero.skills.get(page * 5 + row) {
                        aim(g, f, &sp.clone(), 0, None);
                    }
                }
                Sub::Items(page) => {
                    if let Some((item, have)) = battle_items(g).get(page * 5 + row) {
                        // What others have been told to use this round is spoken for.
                        if f.spoken_for(item) >= *have {
                            f.msg = "The last one is already in use this round.".into();
                            f.sub = Sub::None;
                            return;
                        }
                        let cast_on_foe = db.items.get(item).and_then(|i| i.use_.as_ref()).is_some_and(|(v, a)| v == "cast" && db.spells.get(a).is_some_and(|s| matches!(s.target, Target::Foe | Target::Foes)));
                        let a = Action::Item { item: item.clone(), target: 0 };
                        if cast_on_foe {
                            f.give(&db, a);
                        } else if f.b.heroes.len() > 1 {
                            f.sub = Sub::PickAlly(a);
                        } else {
                            f.give(&db, a);
                        }
                    }
                }
                _ => {}
            }
        }
        _ => {}
    }
}

fn order_word(db: &Db, f: &Fight, a: &Action) -> String {
    match a {
        Action::Attack { target } => format!("Attack {}", f.b.foes.get(*target).map_or("", |x| x.name.as_str())),
        Action::Cast { spell, .. } => db.spells.get(spell).map_or(spell.clone(), |s| s.name.clone()),
        Action::Item { item, .. } => db.items.get(item).map_or(item.clone(), |s| s.name.clone()),
        Action::Guard => "Guard".into(),
        Action::Flee => "Run".into(),
        Action::Rewrite => "Rewrite".into(),
    }
}

/// What a blow took, or (less than nothing) what was given back, over who it happened to.
fn number(g: &mut Game, x: i32, y: i32, amount: i32, since: u64) {
    let s = if amount >= 0 { format!("{amount}") } else { format!("+{}", -amount) };
    let w = g.text.width(&s, &gfx::HEAD) as i32 + 28;
    let b = rect(x - w / 2, y.max(VIEW.y + 4), w, 46);
    g.act_drawn(b, Act::Pop { since }, |g| {
        gfx::plate(&mut g.canvas, b, 255, 3);
        gfx::text_in(&mut g.canvas, &mut g.text, &s, &gfx::HEAD, rect(b.x, b.y + 2, w, 40), Align::Center, Some(1));
    });
}

/// The symbol of a spell, small, for lists.
pub(super) fn draw_symbol(g: &mut Game, spell: &str, x: i32, y: i32, size: i32, thick: f32) {
    let Some(s) = g.db.symbols.get(spell) else { return };
    let p: Vec<(f32, f32)> = s.iter().map(|p| (x as f32 + p.0 * size as f32, y as f32 + p.1 * size as f32)).collect();
    for w in p.windows(2) {
        g.canvas.line(w[0].0, w[0].1, w[1].0, w[1].1, thick, 0);
    }
    g.canvas.fill_circle(p[0].0, p[0].1, thick * 1.3, 0);
}

/// Someone on the ground of the battle, with their shadow.
fn stand(g: &mut Game, name: &str, r: Rect, scale: i32, how: Blit, act: Act) {
    let Some(spr) = g.sprites.get(name).cloned() else { return };
    let on = On::Upright { size: (r.w as i32, r.h as i32), depth: u16::MAX, ghost: false, shadow: true };
    g.stage.cast.push(Actor { how, on, ..Actor::new(spr, r.x, r.y, scale, act, VIEW) });
}

pub(crate) fn paint(g: &mut Game, f: &Fight) {
    let db = g.db.clone();
    // The ground of the place, running away from us.
    look(g);
    let dio = g.stage.dio.clone();
    for y in 0..diorama::VH {
        let (from, to) = ((y * diorama::VW) as usize, ((VIEW.y + y) * super::W + VIEW.x) as usize);
        g.canvas.pixels[to..to + diorama::VW as usize].copy_from_slice(&dio.px[from..from + diorama::VW as usize]);
    }
    if g.map.verso {
        g.canvas.invert_rect(VIEW);
    }
    // Who fights is seen a little better than the ground.
    let dim = if g.map.dark > 0 { 20 } else { ((1.0 - g.ambient()) * 70.0) as u8 };
    let rects = f.foe_rects(g);
    for (i, r) in rects.iter().enumerate() {
        let foe = &f.b.foes[i];
        // They step aside while a symbol is drawn.
        if f.drawing() || f.gone[i] || (!foe.alive() && !matches!(f.phase, Phase::Playing)) {
            continue;
        }
        let scale = (r.w as i32 / g.sprites.get(&foe.sprite).map_or(32, |s| s.w.max(s.h))).max(1);
        let pale = foe.sprite.contains("ghost") || foe.id.starts_with("faded");
        let struck = matches!(f.mark, Some((false, m, Some(a))) if m == i && a > 0);
        let strikes = if matches!(f.phase, Phase::Playing) && f.by == Some((false, i)) { f.since } else { 0 };
        let act = Act::Fighter { phase: i as u64 * 370, hurt: if struck { f.since } else { 0 }, strikes, up: false };
        stand(g, &foe.sprite, *r, scale, Blit { pale, dim, ..Default::default() }, act);
        let label = rect(r.x - 30, r.y + r.h as i32 + 6, r.w as i32 + 60, 24);
        let lw = g.text.width(&foe.name, &gfx::SMALL) as i32 + 16;
        gfx::plate(&mut g.canvas, rect(r.x + (r.w as i32 - lw) / 2, label.y - 1, lw, 24), 255, 0);
        gfx::text_in(&mut g.canvas, &mut g.text, &foe.name, &gfx::SMALL, label, Align::Center, Some(1));
        if foe.scanned {
            g.live_bar(&format!("foe{i}"), rect(r.x, r.y + r.h as i32 + 32, r.w as i32, 10), f.shown_f[i], foe.max_hp(), 0);
        }
        if let Some((false, mi, amount)) = f.mark {
            if mi == i {
                if let Some(a) = amount {
                    number(g, r.x + r.w as i32 / 2, r.y - 58, a, f.since);
                }
            }
        }
        if matches!((&f.phase, &f.sub), (Phase::Orders, Sub::PickFoe(_))) && foe.alive() {
            g.icon("icon.arrow.d", r.x + r.w as i32 / 2 - 24, r.y - 54, 3, Act::Bob { phase: 0, every: 380 });
        }
        g.hit(rect(r.x - 6, r.y - 6, r.w as i32 + 12, r.h as i32 + 60), 300 + i as u32);
    }
    // The party, seen from behind.
    for (i, h) in f.b.heroes.iter().enumerate() {
        let (x, y) = (rank_x(f.b.heroes.len(), i), VIEW.y + RANK);
        let sprite = db.heroes.get(&h.id).map_or("char.wren".to_string(), |d| d.sprite.clone());
        let fallen = f.shown_h[i] <= 0;
        let hit = matches!(f.mark, Some((true, m, Some(a))) if m == i && a > 0);
        let playing = matches!(f.phase, Phase::Playing);
        let act = if fallen { Act::Still } else { Act::Fighter { phase: 200 + i as u64 * 310, hurt: if hit && playing { f.since } else { 0 }, strikes: if playing && f.by == Some((true, i)) { f.since } else { 0 }, up: true } };
        stand(g, &format!("{sprite}.u"), rect(x, y, 64, 64), 4, Blit { pale: fallen, dim, ..Default::default() }, act);
        if matches!(f.phase, Phase::Orders) && i == f.cur {
            g.icon("icon.arrow.d", x + 16, y - 36, 2, Act::Bob { phase: 0, every: 420 });
        }
        if let (true, Some((true, m, Some(a)))) = (playing, f.mark) {
            if m == i {
                number(g, x + 32, y - 44, a, f.since);
            }
        }
    }
    // (Not over what is written below.)
    g.cast_weather(rect(VIEW.x, VIEW.y, VIEW.w as i32, VIEW.h as i32 - 118));
    // The blow, the flame, the frost, over whoever it fell on.
    if let (Phase::Playing, Some((hero, i, _))) = (&f.phase, f.mark) {
        let name = match f.fx.as_str() {
            "" => String::new(),
            // A beast readies itself: nothing has struck it.
            "tech" if f.mark.is_some_and(|m| m.2.is_none()) => String::new(),
            "tech" => "fx.hit".to_string(),
            x => format!("fx.{x}"),
        };
        let r = if hero { Some(rect(rank_x(f.b.heroes.len(), i), VIEW.y + RANK, 64, 64)) } else { rects.get(i).copied().filter(|_| !f.gone[i]) };
        if let Some(r) = r {
            let k = (r.w as i32 / 32).clamp(3, 7);
            g.act(&name, r.x + (r.w as i32 - 32 * k) / 2, r.y + (r.h as i32 - 32 * k) / 2, k, Blit::default(), Act::Burst { since: f.since }, VIEW);
        }
    }
    if let (Phase::Orders, Sub::Draw(t, _)) = (&f.phase, &f.sub) {
        t.paint(g);
    }
    if !f.drawing() {
        g.paint_status();
    }
    // What is happening.
    let mr = rect(VIEW.x, VIEW.y + VIEW.h as i32 - 116, VIEW.w as i32, 116);
    gfx::window(&mut g.canvas, mr);
    let hero = &f.b.heroes[f.cur.min(f.b.heroes.len().saturating_sub(1))];
    let msg = match (&f.phase, &f.sub) {
        (Phase::Orders, Sub::PickFoe(_)) => "Choose an enemy.".to_string(),
        (Phase::Orders, Sub::PickAlly(_)) => "Choose an ally.".to_string(),
        (Phase::Orders, Sub::Draw(t, _)) => format!("{}: trace the symbol of {}, from the ring on. Tap Cast when it is done.", hero.name, db.spells.get(&t.spell).map_or("", |s| s.name.as_str())),
        (Phase::Orders, _) if f.msg.is_empty() => format!("{}: tap an enemy to attack, draw a symbol to cast, or choose below.", hero.name),
        _ => f.msg.clone(),
    };
    gfx::text_in(&mut g.canvas, &mut g.text, &msg, &gfx::STORY, rect(mr.x + 20, mr.y + 16, mr.w as i32 - 40, 84), Align::Left, Some(2));
    // The company.
    gfx::window(&mut g.canvas, PANEL);
    let listing = matches!(f.sub, Sub::Skills(_) | Sub::Items(_)) && matches!(f.phase, Phase::Orders);
    if listing {
        paint_list(g, f);
        return;
    }
    if let (Phase::Orders, Sub::Draw(t, _)) = (&f.phase, &f.sub) {
        gfx::text_in(&mut g.canvas, &mut g.text, "Time", &gfx::UI_B, rect(PANEL.x + 40, PANEL.y + 36, 90, 30), Align::Left, Some(1));
        t.paint_time(g, rect(PANEL.x + 130, PANEL.y + 38, 640, 26));
        let desc = g.db.spells.get(&t.spell).map_or(String::new(), |s| s.desc.clone());
        gfx::text_in(&mut g.canvas, &mut g.text, &desc, &gfx::STORY, rect(PANEL.x + 40, PANEL.y + 92, 730, 90), Align::Left, Some(2));
        g.icon_button(rect(PANEL.x + 40, PANEL.y + 220, 350, 100), Some("icon.check"), "Cast", 363, false, false);
        g.icon_button(rect(PANEL.x + 420, PANEL.y + 220, 350, 100), Some("icon.x"), "Back", 362, false, false);
        return;
    }
    let (x, w) = (PANEL.x + 24, 566);
    for (i, h) in f.b.heroes.iter().enumerate() {
        let ry = PANEL.y + 24 + i as i32 * 95;
        let turn = matches!(f.phase, Phase::Orders) && i == f.cur;
        let marked = f.mark.filter(|m| m.0 && m.1 == i);
        if turn || marked.is_some() {
            gfx::plate(&mut g.canvas, rect(x, ry, w, 84), 255, 0);
            gfx::frame(&mut g.canvas, rect(x + 4, ry + 6, w - 8, 72), if turn { 3 } else { 1 }, 0);
        }
        let face = db.heroes.get(&h.id).map(|d| d.face.clone()).unwrap_or_default();
        let hurt = if marked.is_some_and(|m| m.2.is_some_and(|a| a > 0)) { f.since } else { 0 };
        g.portrait(&face, x + 16, ry + 10, 2, f.shown_h[i] <= 0, 0, hurt);
        gfx::text_in(&mut g.canvas, &mut g.text, &h.name, &gfx::NAME, rect(x + 94, ry + 12, 160, 30), Align::Left, Some(1));
        g.paint_bars(&h.id, rect(x + 254, ry + 8, 300, 68), f.shown_h[i], h.max_hp(), h.mp, h.max_mp());
        // Its order, or what ails it.
        let mut ails: Vec<String> = h.status.iter().map(|(s, _)| s.clone()).collect();
        let mut note = String::new();
        if let (Phase::Orders, Some(Some(o))) = (&f.phase, f.orders.get(i)) {
            note = order_word(&db, f, o);
            ails.clear();
        }
        if turn && ails.is_empty() {
            g.icon("icon.arrow.r", x + 94, ry + 42, 2, Act::Nudge { phase: 0 });
        }
        if matches!((&f.phase, &f.sub), (Phase::Orders, Sub::PickAlly(_))) {
            g.icon("icon.arrow.l", x + 212, ry + 26, 2, Act::Nudge { phase: 0 });
        }
        for (k, a) in ails.iter().take(4).enumerate() {
            let icon = format!("icon.st.{a}");
            if g.sprites.has(&icon) {
                g.sprite(&icon, x + 94 + k as i32 * 38, ry + 42, 2, Blit::default());
            } else {
                note.push_str(a);
                note.push(' ');
            }
        }
        gfx::text_in(&mut g.canvas, &mut g.text, &note, &gfx::SMALL, rect(x + 94, ry + 48, 158, 22), Align::Left, Some(1));
        g.hit(rect(x, ry, w, 86), 320 + i as u32);
    }
    let bx = PANEL.x + 596;
    if matches!(f.phase, Phase::Orders) {
        let picking = !matches!(f.sub, Sub::None);
        // Run, Guard, Satchel, Strike, Skills: the order the Editor strikes them in.
        let gone = |id: u32| f.b.struck >= [4usize, 5, 3, 2, 1][(id - 340) as usize];
        if f.b.struck >= crate::battle::STRIKES.len() {
            g.icon_button(rect(bx, PANEL.y + 120, 194, 110), Some("icon.quill"), "Rewrite", 345, true, false);
        } else {
            for (i, (label, icon, id)) in [("Attack", "icon.sword", 340u32), ("Skills", "icon.quill", 341), ("Items", "icon.bag", 342), ("Guard", "icon.shield", 343), ("Run", "icon.boot", 344)].into_iter().enumerate() {
                let dim = (id == 344 && f.b.noflee) || gone(id);
                let r = rect(bx + 2, PANEL.y + 28 + i as i32 * 75, 192, 68);
                g.icon_button(r, Some(icon), label, id, picking && id == 340 && matches!(f.sub, Sub::PickFoe(Action::Attack { .. })), dim);
                if gone(id) {
                    g.canvas.fill_rect(rect(r.x + 20, r.y + 30, 152, 3), 0);
                }
            }
        }
    } else {
        gfx::text_in(&mut g.canvas, &mut g.text, "Tap to continue", &gfx::SMALL, rect(bx, PANEL.y + 150, 204, 80), Align::Center, None);
    }
}

fn paint_list(g: &mut Game, f: &Fight) {
    let db = g.db.clone();
    let hero = &f.b.heroes[f.cur];
    let (rows, page): (Vec<(String, String, String, Option<String>, bool)>, usize) = match &f.sub {
        Sub::Skills(p) => (
            hero.skills
                .iter()
                .filter_map(|(s, _)| db.spells.get(s))
                .map(|s| {
                    (s.name.clone(), format!("{} Ink", s.cost), s.desc.clone(), s.drawn().then(|| s.id.clone()), s.cost <= hero.mp)
                })
                .collect(),
            *p,
        ),
        Sub::Items(p) => (battle_items(g).iter().map(|(id, n)| (db.items.get(id).map_or(id.clone(), |i| i.name.clone()), format!("x{n}"), db.items.get(id).map_or(String::new(), |i| i.desc.clone()), None, true)).collect(), *p),
        _ => return,
    };
    let pages = rows.len().div_ceil(5).max(1);
    let page = page.min(pages - 1);
    for (k, (name, right, desc, gl, ok)) in rows.iter().skip(page * 5).take(5).enumerate() {
        let r = rect(PANEL.x + 26, PANEL.y + 28 + k as i32 * 74, 574, 68);
        gfx::plate(&mut g.canvas, r, 255, 3);
        let mut tx = r.x + 14;
        if let Some(gl) = gl {
            draw_symbol(g, gl, r.x + 12, r.y + 10, 44, 2.6);
            tx = r.x + 62;
        }
        gfx::text_in(&mut g.canvas, &mut g.text, name, if *ok { &gfx::UI_B } else { &gfx::UI }, rect(tx, r.y + 6, 330, 26), Align::Left, Some(1));
        let right = if *ok { right.clone() } else { format!("No Ink ({right})") };
        gfx::text_in(&mut g.canvas, &mut g.text, &right, &gfx::UI, rect(r.x + 360, r.y + 6, 200, 26), Align::Right, Some(1));
        gfx::text_in(&mut g.canvas, &mut g.text, desc, &gfx::SMALL, rect(tx, r.y + 34, r.w as i32 - (tx - r.x) - 10, 22), Align::Left, Some(1));
        g.hit(r, 350 + k as u32);
    }
    if rows.is_empty() {
        gfx::text_in(&mut g.canvas, &mut g.text, "None.", &gfx::STORY_I, rect(PANEL.x + 30, PANEL.y + 40, 500, 40), Align::Left, Some(1));
    }
    let bx = PANEL.x + 612;
    g.button(rect(bx, PANEL.y + 28, 176, 76), "Back", 362, false, false);
    if pages > 1 {
        g.button(rect(bx, PANEL.y + 120, 82, 76), "<", 360, false, page == 0);
        g.button(rect(bx + 94, PANEL.y + 120, 82, 76), ">", 361, false, page + 1 >= pages);
        gfx::text_in(&mut g.canvas, &mut g.text, &format!("{} / {pages}", page + 1), &gfx::UI_B, rect(bx, PANEL.y + 208, 176, 26), Align::Center, Some(1));
    }
}
