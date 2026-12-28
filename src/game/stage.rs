//! What moves in the picture. `Game::paint` draws everything that stands still and puts
//! the rest on the stage as actors: people, water, grass, fires, faces, foes. After that
//! [`Stage::act`] can be asked at any moment what the actors look like then: it draws
//! again only those that changed, over the picture kept from beneath them. Frames are
//! made from the one sprite each thing has (a breath, a step, a ripple), except the
//! faces, which have drawn ones (`<face>.blink`, `<face>.talk`).

use super::diorama::{Diorama, VW};
use super::life::{Idle, COMES_MS, GOES_MS};
use super::VIEW;
use crate::gfx::{rect, Blit, Sprite, CLEAR};
use rosie_app::rosie_platform::Rect;
use rosie_app::rosie_ui::canvas::Canvas;
use std::rc::Rc;

/// How a sprite is bent for one frame.
#[derive(Clone, Copy, Debug, PartialEq, Eq)]
pub enum Pose {
    Still,
    /// Everything above this row is one pixel lower: a breath.
    Breath(i32),
    /// One foot is off the ground: the left (0) or the right.
    Step(u8),
    /// The whole tile moved sideways, what leaves on one side coming in on the other.
    Roll(i32),
    /// The upper part leans sideways, the foot stays.
    Lean(i32),
    /// The inner part mirrored: a flame.
    Flame,
    Mirror,
    /// Narrower: this many tenths of its width (a coin that turns).
    Narrow(i32),
    /// The cloth of a flag: its columns up and down by turns.
    Ripple(i32),
    /// What is above this row is one pixel higher.
    Lift(i32),
    /// The first so many columns are of the sprite, the rest of the other one (a bar).
    Fill(i32),
}

/// What an actor does with its time (all times in ms).
#[derive(Clone, Copy, Debug, PartialEq)]
pub enum Act {
    Still,
    /// A person who stands (breathes), or walks from a place on the screen to theirs.
    /// Standing, they do what their kind does (`idle`); the actor's `blink` is their side.
    Person { phase: u64, from: (i32, i32), since: u64, takes: u64, idle: Idle },
    /// `row` is the tile's row on the map: rows ripple against each other.
    Water { row: i32 },
    /// Grass, flowers, bushes, trees: the wind comes over the page in gusts.
    Wind { at: (i32, i32), slow: bool },
    Flame { phase: u64 },
    Shimmer { phase: u64 },
    /// A portrait: blinks, and speaks until then. Shaken when hurt at that moment.
    Face { phase: u64, talks: u64, hurt: u64 },
    /// A monster in battle: breathes; recoils when hurt at that moment.
    Foe { phase: u64, hurt: u64 },
    /// One who strikes at that moment: a lunge towards the other side (`up`: a hero's).
    Fighter { phase: u64, hurt: u64, strikes: u64, up: bool },
    /// An effect that is seen for a moment.
    Burst { since: u64 },
    /// An icon that calls for a look: up and down, or to and fro.
    Bob { phase: u64, every: u64 },
    Nudge { phase: u64 },
    /// A coin that turned over at that moment (when the gold changed), and lies still else.
    /// What stays in one place must rest: a dot of the panel turns only so many times.
    Coin { since: u64 },
    /// A flag that waves for a while from that moment on.
    Flag { since: u64 },
    /// An icon that calls for a look now and then: three times up and down, and a rest.
    Hint { every: u64 },
    /// The crown over the book, which is above this row.
    Float { row: i32 },
    /// A bar on its way from so many columns to so many since then. The actor's `blink` is
    /// the empty bar.
    Bar { from: i32, to: i32, since: u64 },
    /// A drop of rain or a flake: down, somewhere else each time.
    Fall { seed: u64, snow: bool },
    /// Smoke from a chimney: puffs that rise, spread and thin out.
    Smoke { phase: u64 },
    /// A speech bubble: it runs together out of drops, and dries up into them.
    Bubble { since: u64, life: u64 },
    /// The `k`-th of so many pieces of an outline, of which so many are seen at a time.
    Come { k: u64, of: u64, seen: u64, since: u64 },
    /// A bar that runs out. The actor's `blink` is the empty bar.
    Drain { since: u64, takes: u64 },
    /// A number that springs up and settles.
    Pop { since: u64 },
}

pub const BAR_MS: u64 = 550;
pub const POP_MS: u64 = 260;
/// How long a flag waves, and how often an icon calls for a look.
pub const WAVE_MS: u64 = 3400;
pub const HINT_MS: u64 = 12_000;

pub const HURT_MS: u64 = 420;
pub const LUNGE_MS: u64 = 360;
pub const BURST_MS: u64 = 620;

#[derive(Clone)]
pub struct Actor {
    pub spr: Rc<Sprite>,
    /// A face with its eyes shut, and with its mouth open.
    pub blink: Option<Rc<Sprite>>,
    pub talk: Option<Rc<Sprite>>,
    pub x: i32,
    pub y: i32,
    pub scale: i32,
    pub how: Blit,
    pub act: Act,
    /// Nothing is drawn outside this.
    pub within: Rect,
    /// On the map, how it stands there; `None`: it is a picture of the interface.
    pub on: On,
}

/// How an actor is part of the diorama.
#[derive(Clone, Copy, Debug, PartialEq)]
pub enum On {
    /// Of the interface: `scale` dots a pixel, over everything.
    Screen,
    /// Upright: so many dots across and high, so near (`diorama::depth_at`). What stands
    /// nearer hides it; `ghost`: but one sees through that who is there.
    Upright { size: (i32, i32), depth: u16, ghost: bool, shadow: bool },
    /// It is the ground of this tile (`diorama::id`).
    Ground(u32),
}

impl Actor {
    /// A picture of the interface.
    pub fn new(spr: Rc<Sprite>, x: i32, y: i32, scale: i32, act: Act, within: Rect) -> Actor {
        Actor { spr, blink: None, talk: None, x, y, scale, how: Blit::default(), act, within, on: On::Screen }
    }
}

#[derive(Clone)]
struct Drawn {
    spr: Rc<Sprite>,
    x: i32,
    y: i32,
    scale: i32,
    how: Blit,
    pose: Pose,
    within: Rect,
    /// The empty bar under a full one.
    other: Option<Rc<Sprite>>,
    on: On,
}

impl PartialEq for Drawn {
    fn eq(&self, o: &Drawn) -> bool {
        // (A picture that was made anew may still be the same one.)
        (Rc::ptr_eq(&self.spr, &o.spr) || (self.spr.w == o.spr.w && self.spr.px == o.spr.px)) && (self.x, self.y, self.scale, self.pose, self.how, self.on) == (o.x, o.y, o.scale, o.pose, o.how, o.on)
    }
}

impl Drawn {
    /// Where it may have drawn: a lean reaches one pixel past the sprite.
    fn area(&self) -> Rect {
        let s = self.scale;
        match self.on {
            On::Ground(_) => return self.within,
            // And its shadow below it.
            On::Upright { size: (w, h), .. } => return rect(self.x - 4, self.y - 1, w + 8 + w / 6, h + 2 + w / 9).intersect(&self.within),
            On::Screen => {}
        }
        rect(self.x - s, self.y, (self.spr.w + 2) * s, self.spr.h * s).intersect(&self.within)
    }
}

impl Actor {
    fn at(&self, now: u64, awake: bool) -> Option<Drawn> {
        let (mut x, mut y, mut pose, mut spr, mut how) = (self.x, self.y, Pose::Still, &self.spr, self.how);
        let s = self.scale;
        // Three quarters of the way down, the shoulders of a small figure.
        let chest = self.spr.h * 11 / 16;
        // A breath: out for most of it, in for a little.
        let breath = |phase: u64, every: u64| awake && (now + phase) % every < every * 2 / 5;
        let recoil = |hurt: u64, x: &mut i32| {
            let t = now.saturating_sub(hurt);
            let struck = hurt > 0 && t < HURT_MS;
            if struck {
                *x += if t / 90 % 2 == 0 { s * 2 } else { -s * 2 };
            }
            struck
        };
        match self.act {
            Act::Still => {}
            Act::Bob { phase, every } => {
                if awake && (now + phase) / every % 2 == 1 {
                    y -= s;
                }
            }
            Act::Nudge { phase } => {
                if awake && (now + phase) / 600 % 2 == 1 {
                    x += s;
                }
            }
            Act::Coin { since } if awake && since > 0 => {
                let t = now.saturating_sub(since) / 110;
                pose = [Pose::Narrow(6), Pose::Narrow(2), Pose::Narrow(6), Pose::Still, Pose::Narrow(6), Pose::Narrow(2), Pose::Narrow(6)].get(t as usize).copied().unwrap_or(Pose::Still);
            }
            Act::Flag { since } if awake && since > 0 && now < since + WAVE_MS => pose = Pose::Ripple((now / 420 % 4) as i32),
            Act::Float { row } if awake && now / 900 % 8 == 1 => pose = Pose::Lift(row),
            Act::Coin { .. } | Act::Flag { .. } | Act::Float { .. } => {}
            Act::Hint { every } => {
                let k = now % HINT_MS / every;
                if awake && k < 6 && k % 2 == 1 {
                    y -= s;
                }
            }
            Act::Bar { from, to, since } => {
                let t = now.saturating_sub(since).min(BAR_MS) as i64;
                pose = Pose::Fill(from + ((to - from) as i64 * t / BAR_MS as i64) as i32);
            }
            Act::Pop { since } => {
                // Up past its place, and back.
                y += match now.saturating_sub(since) {
                    0..=79 => 22,
                    80..=159 => -10,
                    160..=POP_MS => -4,
                    _ => 0,
                };
            }
            Act::Come { k, of, seen, since } => {
                let t = now.saturating_sub(since) / 650 + of - seen / 2;
                let place = (k + of * 4 - t % of) % of;
                if place >= seen {
                    return None;
                }
                // At the ends of what is seen it is on its way.
                if place == 0 || place + 1 == seen {
                    how.thin = 8;
                }
            }
            Act::Drain { since, takes } => {
                let left = 32 - (now.saturating_sub(since) * 32 / takes.max(1)).min(32) as i32;
                pose = Pose::Fill(self.spr.w * left / 32);
            }
            Act::Bubble { since, life } => {
                let t = now.saturating_sub(since);
                if t >= life {
                    return None;
                }
                let left = life - t;
                if t < COMES_MS {
                    how.thin = if t * 2 < COMES_MS { 10 } else { 5 };
                } else if left < GOES_MS {
                    let k = ((GOES_MS - left) * 7 / GOES_MS) as i32;
                    how.thin = [2, 4, 6, 8, 10, 12, 14][k.clamp(0, 6) as usize];
                    y -= k * 3;
                }
            }
            Act::Person { phase, from, since, takes, idle } => {
                let t = now.saturating_sub(since);
                if t < takes {
                    // Whole pixels of the sprite: it keeps to its own grid.
                    let go = |a: i32, b: i32| b + ((a - b) as i64 * (takes - t) as i64 / takes as i64 / s as i64) as i32 * s;
                    (x, y) = (go(from.0, x), go(from.1, y));
                    if takes == super::scene::LEAP {
                        y -= (150 * t * (takes - t) / (takes * takes)) as i32 / s * s;
                    }
                    let half = takes.clamp(120, 300);
                    if t % half < half * 3 / 5 {
                        pose = Pose::Step(((since / half + t / half + phase) % 2) as u8);
                    }
                } else {
                    // After a while of standing there, something of their own; no two at once.
                    let every = 6200 + phase % 5300;
                    let k = (now + phase * 13) % every;
                    let settled = awake && now > since + takes + 2600;
                    let mut busy = true;
                    let mut aside = |right: bool, pose: &mut Pose| {
                        if let Some(b) = &self.blink {
                            spr = b;
                            if right {
                                *pose = Pose::Mirror;
                            }
                        }
                    };
                    match (idle, k) {
                        _ if !settled => busy = false,
                        (Idle::Look, 0..=899) => aside(false, &mut pose),
                        (Idle::Look, 1300..=2199) => aside(true, &mut pose),
                        (Idle::Look, 3400..=3649) => pose = Pose::Breath(chest - 2),
                        (Idle::Hop, 0..=139 | 300..=439) => y -= 2 * s,
                        (Idle::Hop, 1500..=2199) => aside(phase % 2 == 0, &mut pose),
                        (Idle::Hop, 2500..=2639) => y -= s,
                        (Idle::Peck, 0..=1199) if k / 200 % 2 == 0 => y += s,
                        (Idle::Peck, 2000..=4199) => pose = Pose::Mirror,
                        (Idle::Pet, 0..=2599) => pose = Pose::Mirror,
                        (Idle::Pet, 3200..=3999) if k / 200 % 2 == 0 => pose = Pose::Lean(1),
                        (Idle::Work, 0..=2399) if k / 300 % 2 == 0 => pose = Pose::Lift(chest),
                        (Idle::Work, 3300..=3999) => aside(phase % 2 == 0, &mut pose),
                        (Idle::Guard, 0..=399) => pose = Pose::Step((phase % 2) as u8),
                        (Idle::Guard, 1200..=2399) => aside(phase % 2 == 0, &mut pose),
                        (Idle::Float, _) if k / 1100 % 2 == 0 => y -= s,
                        _ => busy = false,
                    }
                    if !busy && breath(phase, 1500) {
                        pose = Pose::Breath(chest);
                    }
                }
            }
            Act::Water { row } if awake => {
                let k = [0, 1, 2, 1][((now / 700 + row as u64 * 2) % 4) as usize];
                pose = Pose::Roll(if row % 2 == 0 { k } else { -k });
            }
            Act::Wind { at, slow } if awake => {
                let every = if slow { 900 } else { 450 };
                match (now / every + (60 - at.0 as u64 % 60) + at.1 as u64 / 2) % 7 {
                    0 | 2 => pose = Pose::Lean(1),
                    1 if !slow => pose = Pose::Lean(2),
                    _ => {}
                }
            }
            Act::Flame { phase } if awake => {
                if (now + phase) / 280 % 2 == 1 {
                    pose = Pose::Flame;
                }
            }
            Act::Shimmer { phase } if awake => {
                if (now + phase) / 500 % 2 == 1 {
                    pose = Pose::Mirror;
                }
            }
            Act::Water { .. } | Act::Wind { .. } | Act::Flame { .. } | Act::Shimmer { .. } => {}
            Act::Face { phase, talks, hurt } => {
                recoil(hurt, &mut x);
                let every = 2900 + phase % 2300;
                let t = (now + phase) % every;
                // Now and then twice.
                let shut = t < 230 || (phase % 3 == 0 && (430..640).contains(&t));
                if awake && shut && self.blink.is_some() {
                    spr = self.blink.as_ref().unwrap_or(spr);
                } else if now < talks && (now / 170 * 7 + phase) % 5 < 3 && self.talk.is_some() {
                    spr = self.talk.as_ref().unwrap_or(spr);
                }
                if breath(phase * 7, 2600) {
                    pose = Pose::Breath(self.spr.h - 5);
                }
            }
            Act::Foe { phase, hurt } => {
                if recoil(hurt, &mut x) {
                    how.shade = now.saturating_sub(hurt) < 110;
                } else if breath(phase, 1300 + self.spr.h as u64 * 12) {
                    pose = Pose::Breath(self.spr.h * 2 / 3);
                }
            }
            Act::Fighter { phase, hurt, strikes, up } => {
                let t = now.saturating_sub(strikes);
                if strikes > 0 && t < LUNGE_MS {
                    // Drawn back, then at them, then home.
                    let far = [-1, 3, 5, 4, 2, 1][(t * 6 / LUNGE_MS) as usize] * s;
                    y += if up { -far } else { far };
                } else if recoil(hurt, &mut x) {
                    how.shade = now.saturating_sub(hurt) < 110;
                } else if breath(phase, 1300 + self.spr.h as u64 * 12) {
                    pose = Pose::Breath(self.spr.h * 2 / 3);
                }
            }
            Act::Smoke { phase } => {
                if !awake {
                    how.glass = 120;
                } else {
                    let k = ((now + phase) % 5200 / 1300) as i32;
                    how.glass = [90, 130, 170, 210][k as usize];
                    y -= k * 9 * s;
                    x += [0, 2, 3, 6][k as usize] * s;
                    if k % 2 == 1 {
                        pose = Pose::Mirror;
                    }
                }
            }
            Act::Fall { seed, snow } => {
                if !awake {
                    return None;
                }
                let life = if snow { 5600 } else { 960 };
                let t = now + seed * life * 7 / 11;
                let n = (t / life).wrapping_mul(2654435761) ^ (seed + 1).wrapping_mul(40503);
                let n = (n ^ (n >> 13)).wrapping_mul(1274126177) >> 7;
                let (w, h) = (self.within.w as u64 - 24, self.within.h as u64 - 130);
                x += (n % w) as i32;
                y += 100 + (n / w % h) as i32;
                if snow {
                    let k = (t % life / 700) as i32;
                    y += (k - 7) * 13;
                    x += [0, 5, 7, 5, 0, -5, -7, -5][k as usize % 8];
                } else {
                    match t % life / 160 {
                        0 => (x, y) = (x + 14, y - 60),
                        1 => (x, y) = (x + 7, y - 30),
                        2 | 3 if self.talk.is_some() => {
                            spr = self.talk.as_ref().unwrap_or(spr);
                            (x, y) = (x - 6, y + 16);
                        }
                        _ => return None,
                    }
                }
            }
            Act::Burst { since } => {
                let t = now.saturating_sub(since);
                if t >= BURST_MS {
                    return None;
                }
                if t / 150 % 2 == 1 {
                    pose = Pose::Mirror;
                }
                y -= (t / 150) as i32 * s;
            }
        }
        Some(Drawn { spr: spr.clone(), x, y, scale: s, how, pose, within: self.within, other: if matches!(self.act, Act::Bar { .. } | Act::Drain { .. }) || matches!(self.on, On::Ground(_)) { self.blink.clone() } else { None }, on: self.on })
    }

    /// Does it move from one moment to the next, and not only now and then?
    fn quick(&self, now: u64) -> bool {
        match self.act {
            Act::Person { since, takes, .. } => now < since + takes,
            Act::Face { hurt, .. } | Act::Foe { hurt, .. } => hurt > 0 && now < hurt + HURT_MS,
            Act::Fighter { hurt, strikes, .. } => (hurt > 0 && now < hurt + HURT_MS) || (strikes > 0 && now < strikes + LUNGE_MS),
            Act::Burst { since } => now < since + BURST_MS,
            Act::Bar { from, to, since } => from != to && now < since + BAR_MS,
            Act::Pop { since } => now < since + POP_MS,
            _ => false,
        }
    }
}

/// A number below 16 for each place: which spots go first.
fn spot(x: i32, y: i32) -> u8 {
    let n = (x as u32).wrapping_mul(0x9E37_79B1) ^ (y as u32).wrapping_mul(0x85EB_CA77);
    ((n ^ (n >> 15)).wrapping_mul(0xC2B2_AE3D) >> 28) as u8
}

#[derive(Default)]
pub struct Stage {
    pub cast: Vec<Actor>,
    drawn: Vec<Option<Drawn>>,
    /// The picture without its actors.
    under: Vec<u8>,
    /// What lies over the actors (a message): they do not draw here.
    pub lid: Option<Rect>,
    /// Actors before this one belong to the view, and are put up again at a step.
    pub in_view: usize,
    /// The button under the finger: black for white. Nothing moves meanwhile.
    pressed: Option<Rect>,
    /// The map as it is drawn, for the actors that stand in it.
    pub dio: Rc<Diorama>,
    /// What stands still was painted anew here: the next look brings it to the picture.
    stale: Vec<Rect>,
    /// The picture is what lies under the actors, and none of them is on it yet.
    clean: bool,
    /// Where the picture was drawn on since somebody asked.
    pub damage: std::cell::RefCell<Vec<Rect>>,
}

impl Stage {
    /// The picture is about to be painted anew.
    pub fn clear(&mut self) {
        self.cast.clear();
        self.drawn.clear();
        self.lid = None;
        self.pressed = None;
        self.in_view = 0;
        self.stale.clear();
        self.clean = false;
    }

    /// Something was drawn within `r`.
    pub fn damaged(&self, r: Rect) {
        self.damage.borrow_mut().push(r);
    }

    /// What stands still is painted: keep it, and bring the actors on.
    pub fn open(&mut self, c: &mut Canvas, now: u64, awake: bool) {
        self.under.clone_from(&c.pixels);
        self.clean = true;
        self.drawn.clear();
        // (All of it at once, and not one piece for every actor.)
        self.stale = vec![rect(0, 0, c.width as i32, c.height as i32)];
        *self.damage.borrow_mut() = vec![rect(0, 0, c.width as i32, c.height as i32)];
        self.act(c, now, awake);
    }

    /// The map is drawn anew in `r` (of the view): lay it under the actors.
    pub fn relay(&mut self, r: Rect, invert: bool) {
        let w = super::W as usize;
        for y in r.y..r.bottom() {
            let from = (y * VW + r.x) as usize;
            let to = (VIEW.y + y) as usize * w + (VIEW.x + r.x) as usize;
            let row = &self.dio.px[from..from + r.w as usize];
            for (a, b) in self.under[to..to + row.len()].iter_mut().zip(row) {
                *a = if invert { 255 - b } else { *b };
            }
        }
        self.stale.push(Rect::new(VIEW.x + r.x, VIEW.y + r.y, r.w, r.h));
    }

    /// The finger is on `r`, or (`None`) is off it again. Did that change the picture?
    pub fn press(&mut self, c: &mut Canvas, r: Option<Rect>) -> bool {
        if self.pressed == r {
            return false;
        }
        for r in self.pressed.iter().chain(r.iter()) {
            c.invert_rect(*r);
            self.damage.borrow_mut().push(*r);
        }
        self.pressed = r;
        true
    }

    /// Who would be seen through this (a sheet that is held up) goes.
    pub fn clear_of(&mut self, r: Rect, now: u64) {
        self.cast.retain(|a| a.at(now, false).is_none_or(|d| d.area().intersect(&r).is_empty()));
    }

    pub fn quick(&self, now: u64) -> bool {
        self.cast.iter().any(|a| a.quick(now))
    }

    /// The actors as they are at `now`. Was anything drawn?
    pub fn act(&mut self, c: &mut Canvas, now: u64, awake: bool) -> bool {
        if self.under.len() != c.pixels.len() || self.pressed.is_some() {
            return false;
        }
        let next: Vec<Option<Drawn>> = self.cast.iter().map(|a| a.at(now, awake)).collect();
        let mut dirty: Vec<Rect> = std::mem::take(&mut self.stale);
        if let Some(r) = dirty.first().copied() {
            // Who stands behind a tree is drawn otherwise as a whole, also where the ground
            // is as it was.
            let behind = |d: &Drawn| matches!(d.on, On::Upright { ghost: true, .. }) && !d.area().intersect(&r).is_empty();
            dirty.extend(self.drawn.iter().chain(&next).flatten().filter(|d| behind(d)).map(|d| d.area()));
        }
        for i in 0..next.len().max(self.drawn.len()) {
            let (old, new) = (self.drawn.get(i).and_then(|d| d.as_ref()), next.get(i).and_then(|d| d.as_ref()));
            if old == new {
                continue;
            }
            match (old, new) {
                // One that moved a little is one place, not two.
                (Some(a), Some(b)) if !a.area().intersect(&b.area()).is_empty() => dirty.push(a.area().union(&b.area())),
                _ => dirty.extend(old.iter().chain(new.iter()).map(|d| d.area())),
            }
        }
        dirty.retain(|r| !r.is_empty());
        let mut dirty = apart(dirty);
        let w = c.width as usize;
        let clean = std::mem::take(&mut self.clean);
        for r in &dirty {
            if !clean {
                copy(&mut c.pixels, &self.under, w, *r);
            }
            for d in next.iter().flatten() {
                let part = d.area().intersect(r);
                if !part.is_empty() {
                    draw(c, d, part, &self.dio);
                }
            }
            if let Some(l) = self.lid {
                copy(&mut c.pixels, &self.under, w, l.intersect(r));
            }
        }
        self.drawn = next;
        let any = !dirty.is_empty();
        self.damage.borrow_mut().append(&mut dirty);
        any
    }
}

/// The same places without any two that lie over each other: where many actors stand
/// close, each dot is drawn once and not once for every one of them.
fn apart(all: Vec<Rect>) -> Vec<Rect> {
    if all.len() < 2 {
        return all;
    }
    if let Some(r) = all.iter().find(|r| all.iter().all(|o| r.union(o) == **r)) {
        return vec![*r];
    }
    let mut ys: Vec<i32> = all.iter().flat_map(|r| [r.y, r.bottom()]).collect();
    ys.sort_unstable();
    ys.dedup();
    let mut by_x = all;
    by_x.sort_unstable_by_key(|r| r.x);
    let mut out: Vec<Rect> = Vec::new();
    // The runs of the band above, which grow downwards as long as they are the same.
    let (mut last, mut now) = (0..0, Vec::<(i32, i32)>::new());
    for y in ys.windows(2) {
        now.clear();
        for r in by_x.iter().filter(|r| r.y < y[1] && r.bottom() > y[0]) {
            match now.last_mut() {
                Some(l) if r.x <= l.1 => l.1 = l.1.max(r.right()),
                _ => now.push((r.x, r.right())),
            }
        }
        let above = &mut out[last.clone()];
        if above.len() == now.len() && above.iter().zip(&now).all(|(r, n)| r.bottom() == y[0] && (r.x, r.right()) == *n) {
            above.iter_mut().for_each(|r| r.h += (y[1] - y[0]) as u32);
            continue;
        }
        let from = out.len();
        out.extend(now.iter().map(|n| rect(n.0, y[0], n.1 - n.0, y[1] - y[0])));
        last = from..out.len();
    }
    out
}

/// Copy `r` of a whole picture `w` wide into another.
fn copy(dst: &mut [u8], src: &[u8], w: usize, r: Rect) {
    if r.is_empty() {
        return;
    }
    for y in r.y as usize..r.bottom() as usize {
        let (a, b) = (y * w + r.x as usize, y * w + r.right() as usize);
        dst[a..b].copy_from_slice(&src[a..b]);
    }
}

/// The part `part` (of the screen) of an actor.
fn draw(c: &mut Canvas, d: &Drawn, part: Rect, dio: &Diorama) {
    let s = d.scale.max(1);
    let (w, h) = (d.spr.w, d.spr.h);
    let whole = !d.spr.px.contains(&CLEAR);
    let from = |x: i32, y: i32| -> Option<(i32, i32)> {
        let (mut sx, mut sy) = (x, y);
        match d.pose {
            Pose::Still => {}
            Pose::Breath(row) if y <= row => {
                sy = y - 1;
                if sy < 0 {
                    if !whole {
                        return None;
                    }
                    sy = 0;
                }
            }
            Pose::Step(k) if y >= h - 4 && (x * 2 < w) == (k == 0) => sy = y + 1,
            Pose::Roll(k) => sx = (x - k).rem_euclid(w),
            // The tile is all ground: its rows lean by turns. Else the crown leans.
            Pose::Lean(k) if whole => sx = if (0..w).contains(&x) && y / 2 % 2 == 0 { (x - k).rem_euclid(w) } else { x },
            Pose::Lean(k) if y * 8 < h * 5 => sx = x - k.min(1),
            Pose::Flame if (w / 4..w - w / 4).contains(&x) && (h / 8..h * 7 / 8).contains(&y) => sx = w - 1 - x,
            Pose::Mirror => sx = w - 1 - x,
            Pose::Narrow(k) => {
                let off = (2 * x + 1 - w) * 10 / k.max(1);
                sx = (off + w - 1).div_euclid(2);
                if !(0..w).contains(&sx) {
                    return None;
                }
            }
            Pose::Ripple(k) if x > w / 3 => sy = y - [0, 1, 1, 0][((x / 2 - k).rem_euclid(4)) as usize],
            // (The tip of the quill, far to the right, reaches up beside the crown.)
            Pose::Lift(row) if y < row && x * 6 < w * 5 => {
                sy = y + 1;
                if sy >= row {
                    return None;
                }
            }
            _ => {}
        }
        if d.how.mirror {
            sx = w - 1 - sx;
        }
        ((0..w).contains(&x) || !whole).then_some(())?;
        ((0..w).contains(&sx) && (0..h).contains(&sy)).then_some((sx, sy))
    };
    let cw = c.width as usize;
    match d.on {
        On::Screen => {}
        On::Ground(id) => {
            // Which grey each pixel of the tile has in this pose.
            let posed: [u8; 256] = std::array::from_fn(|t| {
                let p = from(t as i32 % 16, t as i32 / 16).map_or(CLEAR, |(sx, sy)| d.spr.px[(sy * w + sx) as usize]);
                match &d.other {
                    Some(g) if p == CLEAR => g.px[t % g.px.len()],
                    _ => p,
                }
            });
            let n = part.w as usize;
            for y in part.y..part.bottom() {
                let o = ((y - VIEW.y) * VW + part.x - VIEW.x) as usize;
                let to = y as usize * cw + part.x as usize;
                let (Some(owner), Some(tex), Some(light)) = (dio.owner.get(o..o + n), dio.tex.get(o..o + n), dio.light.get(o..o + n)) else { continue };
                for (((at, own), t), l) in c.pixels[to..to + n].iter_mut().zip(owner).zip(tex).zip(light) {
                    let p = posed[*t as usize];
                    if *own == id && p != CLEAR {
                        let v = (p as u32 * 17 * *l as u32 / 255) as u8;
                        *at = if d.how.invert { 255 - v } else { v };
                    }
                }
            }
            return;
        }
        On::Upright { size: (dw, dh), depth, ghost, shadow } => {
            // Behind something up to the head, one still sees that someone is there.
            let head = ((d.y + dh * 2 / 5 - VIEW.y) * VW + d.x + dw / 2 - VIEW.x) as usize;
            let ghost = ghost && dio.depth.get(head).is_some_and(|z| *z > depth);
            let (cx, foot, rx, ry) = (d.x + dw / 2 + dw / 14, d.y + dh - 1, dw * 2 / 5, (dw / 9).max(2));
            // The pixel of the sprite each column of dots shows; and the greys of a row of it.
            let col = |x: i32| ((x - d.x) * w).div_euclid(dw);
            let first = col(part.x);
            let cols: Vec<u8> = (part.x..part.right()).map(|x| (col(x) - first) as u8).collect();
            let mut line = vec![CLEAR; *cols.last().unwrap_or(&0) as usize + 1];
            let (mut of, mut none) = (i32::MIN, true);
            for y in part.y..part.bottom() {
                let sy = ((y - d.y) * h).div_euclid(dh);
                if sy != of {
                    of = sy;
                    for (i, p) in line.iter_mut().enumerate() {
                        *p = from(first + i as i32, sy).map_or(CLEAR, |(sx, sy)| d.spr.px[(sy * w + sx) as usize]);
                    }
                    none = line.iter().all(|p| *p == CLEAR);
                }
                let b = ((y - foot) * rx) as i64;
                let within = ((rx * ry) as i64).pow(2) - b * b;
                let shaded = shadow && within > 0;
                if none && !shaded {
                    continue;
                }
                let (from, to) = (((y - VIEW.y) * VW + part.x - VIEW.x) as usize, y as usize * cw + part.x as usize);
                for (i, sx) in cols.iter().enumerate() {
                    let p = line[*sx as usize];
                    if p == CLEAR && !shaded {
                        continue;
                    }
                    let hidden = dio.depth.get(from + i).is_some_and(|z| *z > depth);
                    let at = &mut c.pixels[to + i];
                    let x = part.x + i as i32;
                    if p == CLEAR {
                        let a = ((x - cx) * ry) as i64;
                        if !hidden && a * a < within {
                            *at = if d.how.invert { 255 - (255 - *at) / 2 } else { *at / 2 };
                        }
                        continue;
                    }
                    // Behind a house or a tree: only half of the dots.
                    if hidden && !(ghost && (x + y) % 2 == 0) {
                        continue;
                    }
                    *at = d.how.grey(p);
                }
            }
            return;
        }
    }
    let (x0, y0) = ((part.x - d.x).div_euclid(s), (part.y - d.y).div_euclid(s));
    let (x1, y1) = ((part.right() - 1 - d.x).div_euclid(s), (part.bottom() - 1 - d.y).div_euclid(s));
    for y in y0..=y1 {
        for x in x0..=x1 {
            let Some((sx, sy)) = from(x, y) else { continue };
            let from = match (&d.other, d.pose) {
                (Some(o), Pose::Fill(k)) if x >= k => o,
                _ => &d.spr,
            };
            let p = from.px[(sy * w + sx) as usize];
            // Drops: spots of it are not there, in the same places each time.
            if p == CLEAR || (d.how.thin > 0 && spot(sx / 3, sy / 3) < d.how.thin) {
                continue;
            }
            let dot = rect(d.x + x * s, d.y + y * s, s, s).intersect(&part);
            for yy in dot.y..dot.bottom() {
                let o = yy as usize * cw;
                c.pixels[o + dot.x as usize..o + dot.right() as usize].iter_mut().for_each(|at| *at = d.how.over(p, *at));
            }
        }
    }
}

#[cfg(test)]
mod tests {
    use super::*;

    fn dot() -> Rc<Sprite> {
        let mut px = vec![CLEAR; 256];
        px[..16].fill(0);
        px[240..].fill(0);
        Rc::new(Sprite { w: 16, h: 16, px })
    }

    fn walker(from: (i32, i32), since: u64) -> Actor {
        Actor { spr: dot(), blink: None, talk: None, x: 60, y: 60, scale: 3, how: Blit::default(), act: Act::Person { phase: 0, from, since, takes: 200, idle: Idle::None }, within: rect(0, 0, 200, 200), on: On::Screen }
    }

    #[test]
    fn a_walker_leaves_nothing_behind() {
        let mut c = Canvas::new(200, 200);
        c.fill(238);
        let clean = c.pixels.clone();
        let mut st = Stage::default();
        st.cast.push(walker((12, 60), 1000));
        st.open(&mut c, 1000, true);
        for t in 1000..1300 {
            st.act(&mut c, t, true);
        }
        // Where it came from there is only the ground.
        for y in 0..200usize {
            assert!(c.pixels[y * 200..y * 200 + 55].iter().all(|v| *v == 238), "row {y}");
        }
        assert_ne!(c.pixels, clean);
        st.cast.clear();
        st.act(&mut c, 1300, true);
        assert_eq!(c.pixels, clean);
    }

    #[test]
    fn asleep_nothing_moves_and_awake_it_breathes() {
        let mut c = Canvas::new(200, 200);
        let mut st = Stage::default();
        st.cast.push(walker((60, 60), 0));
        st.open(&mut c, 5000, false);
        assert!((5000..9000).step_by(50).all(|t| !st.act(&mut c, t, false)));
        assert!((9000..12000).step_by(50).any(|t| st.act(&mut c, t, true)));
    }

    #[test]
    fn a_bar_goes_to_its_new_length_and_a_button_comes_back_out() {
        let mut c = Canvas::new(200, 200);
        let mut st = Stage::default();
        let flat = |v: u8| Rc::new(Sprite { w: 100, h: 10, px: vec![v; 1000] });
        let act = Act::Bar { from: 80, to: 20, since: 1000 };
        st.cast.push(Actor { spr: flat(0), blink: Some(flat(15)), talk: None, x: 50, y: 50, scale: 1, how: Blit::default(), act, within: rect(0, 0, 200, 200), on: On::Screen });
        st.open(&mut c, 1000, false);
        let full = |c: &Canvas| (0..100).filter(|x| c.pixels[52 * 200 + 50 + x] == 0).count();
        assert_eq!(full(&c), 80);
        assert!(st.quick(1100));
        st.act(&mut c, 1000 + BAR_MS / 2, false);
        assert!((45..56).contains(&full(&c)), "{}", full(&c));
        st.act(&mut c, 3000, false);
        assert_eq!(full(&c), 20);
        assert!(!st.quick(3000));
        let was = c.pixels.clone();
        assert!(st.press(&mut c, Some(rect(40, 40, 60, 60))));
        assert_ne!(c.pixels, was);
        assert!(!st.act(&mut c, 4000, true));
        assert!(st.press(&mut c, None));
        assert_eq!(c.pixels, was);
    }

    /// Places cut up so that none lies over another are the same places.
    #[test]
    fn places_apart_are_the_same_places() {
        let mut n = 7u32;
        let mut any = |m: u32| {
            n = n.wrapping_mul(1_103_515_245).wrapping_add(12_345);
            ((n >> 16) % m) as i32
        };
        for _ in 0..300 {
            let all: Vec<Rect> = (0..2 + any(12)).map(|_| rect(any(40), any(40), 1 + any(20), 1 + any(20))).collect();
            let count = |v: &[Rect], x: i32, y: i32| v.iter().filter(|r| r.contains(x, y)).count();
            let out = apart(all.clone());
            for (x, y) in (0..60).flat_map(|y| (0..60).map(move |x| (x, y))) {
                assert_eq!(count(&all, x, y).min(1), count(&out, x, y), "{x},{y} of {all:?}: {out:?}");
            }
        }
    }

    #[test]
    fn a_message_lies_over_the_actors() {
        let mut c = Canvas::new(200, 200);
        c.fill(100);
        let mut st = Stage::default();
        st.cast.push(walker((60, 60), 0));
        st.lid = Some(rect(0, 50, 200, 80));
        st.open(&mut c, 5000, true);
        assert!(c.pixels.iter().all(|v| *v == 100));
    }
}
