//! The map as a little stage: seen from above and in front, with perspective. The ground
//! runs away from us, water lies lower, walls stand up and roofs slope; trees, furniture
//! and people are flat pictures that stand upright on it. The camera does not move within
//! a page, so all that stands still is drawn once ([`Diorama::render`]) and kept, with
//! what each dot of it shows: which tile and which pixel of its sprite (so that water can
//! ripple in place), how near it is (so that people pass behind houses) and how well lit.
//!
//! It is painted from the back to the front, a sixteenth of a tile at a time.

use super::turn::{self, Way};
use super::VIEW;
use crate::gfx::{Sprite, CLEAR};
use crate::world::{PAGE_H, PAGE_W};
use rosie_app::rosie_platform::Rect;
use std::collections::HashMap;
use std::rc::Rc;

pub const VW: i32 = VIEW.w as i32;
pub const VH: i32 = VIEW.h as i32;

/// A tile at the front of the page, across (dots); and how much of that it is deep.
pub const ACROSS: f32 = 48.0;
const DEEP: f32 = 37.0;
/// How far the eye is from the front of the page (tiles): less is more perspective.
const EYE: f32 = 31.0;
/// Rows beyond the page that are drawn, and the page's front edge above the view's.
const BEYOND: i32 = 24;
const FRONT: f32 = 10.0;

/// The eye: it sees the whole page, or comes nearer to a small room.
#[derive(Clone, Copy, Debug, PartialEq)]
pub struct Cam {
    zoom: f32,
    /// What is moved to the middle of the view (dots, before the zoom).
    x: f32,
    y: f32,
    /// How deep a tile looks: less is seen from lower.
    deep: f32,
}

impl Default for Cam {
    fn default() -> Cam {
        Cam { zoom: 1.0, x: VW as f32 / 2.0, y: VH as f32 / 2.0, deep: DEEP }
    }
}

impl Cam {
    /// Near enough that the tiles from (`x0`, `y0`) to (`x1`, `y1`) of the page fill the
    /// view, with a wall's height above them.
    pub fn on(x0: i32, y0: i32, x1: i32, y1: i32) -> Cam {
        let all = Cam::default();
        let (l, front, _) = all.project(x0 as f32, y1 as f32 + 1.0, 0.0);
        let (r, _, _) = all.project(x1 as f32 + 1.0, y1 as f32 + 1.0, 0.0);
        let (_, back, _) = all.project(0.0, y0 as f32, 1.5);
        let zoom = (VW as f32 / (r - l + 70.0)).min(VH as f32 / (front - back + 60.0)).clamp(1.0, 1.9);
        Cam { zoom, x: (l + r) / 2.0, y: (front + back) / 2.0, deep: DEEP }
    }

    /// A battle: from lower and nearer, so that the ground runs away to the horizon.
    pub fn battle() -> Cam {
        Cam { zoom: 1.25, x: VW as f32 / 2.0, y: 527.0, deep: 24.0 }
    }

    /// The row of the page whose ground is so many dots down the view.
    pub fn row_at(&self, y: f32) -> f32 {
        (0..=160).map(|i| i as f32 / 10.0).min_by_key(|v| ((self.project(0.0, *v, 0.0).1 - y).abs() * 10.0) as i32).unwrap_or(0.0)
    }

    /// Where a point of the page is in the view: `u` tiles from its left, `v` from its
    /// back, `h` tiles high. And how large things are there (1 at the front of a page).
    pub fn project(&self, u: f32, v: f32, h: f32) -> (f32, f32, f32) {
        let s = EYE / (EYE + PAGE_H as f32 - v);
        let x = VW as f32 / 2.0 + (u - PAGE_W as f32 / 2.0) * ACROSS * s;
        let y = VH as f32 - FRONT - self.deep * EYE * (1.0 - s) - h * ACROSS * s;
        ((x - self.x) * self.zoom + VW as f32 / 2.0, (y - self.y) * self.zoom + VH as f32 / 2.0, s * self.zoom)
    }

    /// The same for all of a row of the page: what is alike in it is worked out once.
    fn strip(&self, v: f32) -> Strip {
        let s = EYE / (EYE + PAGE_H as f32 - v);
        Strip { cam: *self, s, y: VH as f32 - FRONT - self.deep * EYE * (1.0 - s) }
    }

    /// Where a picture `size` tiles across that stands at a place is, in the view.
    pub fn standing(&self, u: f32, v: f32, size: f32) -> Rect {
        let (x, y, s) = self.project(u, v, 0.0);
        let w = (ACROSS * s * size).round().max(1.0);
        Rect::new((x - w / 2.0).round() as i32, (y - w).round() as i32 + 1, w as u32, w as u32)
    }
}

struct Strip {
    cam: Cam,
    s: f32,
    y: f32,
}

impl Strip {
    fn x(&self, u: f32) -> f32 {
        let x = VW as f32 / 2.0 + (u - PAGE_W as f32 / 2.0) * ACROSS * self.s;
        (x - self.cam.x) * self.cam.zoom + VW as f32 / 2.0
    }
    fn y(&self, h: f32) -> f32 {
        let y = self.y - h * ACROSS * self.s;
        (y - self.cam.y) * self.cam.zoom + VH as f32 / 2.0
    }
}

/// How a tile stands.
#[derive(Clone)]
pub enum Shape {
    Flat { top: Rc<Sprite>, under: Option<Rc<Sprite>>, h: f32 },
    /// A block: how high at its back and at its front (and where between, 0..1, is a ridge,
    /// how high; 0: none), what is on top, and on its face.
    /// `face_at`: how far from its back the face is (sixteenths); before it is ground.
    Block { back: f32, ridge: (f32, f32), front: f32, top: Rc<Sprite>, face: Rc<Sprite>, face_at: i32, ground: Rc<Sprite>, trim: Trim },
    Void,
}

/// The edges of a roof that are its ends, seen from us.
#[derive(Clone, Copy, Default)]
pub struct Trim {
    pub left: bool,
    pub right: bool,
    pub back: bool,
    pub front: bool,
    /// Its face gives light: a window in the evening.
    pub glow: bool,
}

/// What stands on a tile and does not move: its picture, how large it is, how far from the
/// middle of the tile, and how high up.
pub struct Stands {
    pub spr: Rc<Sprite>,
    pub size: f32,
    pub at: (f32, f32),
    pub up: f32,
}

/// Something flat that stands along the way we look (a fence, an open door): its picture
/// as seen from its side, and which part of the tile (sixteenths from the back) it takes.
pub struct Run {
    /// A rail with posts, and not a leaf of a door.
    pub fence: bool,
    pub spr: Rc<Sprite>,
    pub from: i32,
    pub to: i32,
    pub thick: f32,
}

/// A piece of furniture: a box, `x0..x1` across and `v0..v1` deep in its tile.
pub struct Prop {
    pub x0: f32,
    pub x1: f32,
    pub v0: f32,
    pub v1: f32,
    pub high: f32,
    pub way: Way,
    pub front: Rc<Sprite>,
    pub side: Rc<Sprite>,
    pub top: Rc<Sprite>,
}

pub struct Cell {
    pub shape: Shape,
    pub stands: Option<Stands>,
    pub run: Option<Run>,
    pub prop: Option<Prop>,
}

impl Cell {
    pub fn of(shape: Shape) -> Cell {
        Cell { shape, stands: None, run: None, prop: None }
    }

    /// Another picture for each of its own.
    pub fn each(&mut self, other: &mut dyn FnMut(&Rc<Sprite>) -> Rc<Sprite>) {
        self.blur(0, &mut |s, _| other(s));
        if let Some(p) = &mut self.prop {
            [&mut p.front, &mut p.side, &mut p.top].into_iter().for_each(|s| *s = other(s));
        }
    }

    /// Out of focus.
    fn blur(&mut self, n: i32, soften: &mut dyn FnMut(&Rc<Sprite>, i32) -> Rc<Sprite>) {
        let mut soft = |s: &mut Rc<Sprite>| *s = soften(s, n);
        match &mut self.shape {
            Shape::Flat { top, under, .. } => {
                soft(top);
                under.iter_mut().for_each(&mut soft);
            }
            Shape::Block { top, face, ground, .. } => [top, face, ground].into_iter().for_each(&mut soft),
            Shape::Void => {}
        }
        self.stands.iter_mut().for_each(|s| soft(&mut s.spr));
        self.run.iter_mut().for_each(|s| soft(&mut s.spr));
    }
}

#[derive(Clone)]
/// Something that gives light: where (tiles from the page's corner), and how far.
pub struct Light {
    pub u: f32,
    pub v: f32,
    pub r: f32,
    /// It shines to the front only: a window.
    pub front: bool,
}

/// The light a page is seen in.
#[derive(Clone, Default)]
pub struct Sky {
    /// How light it is where no lamp is (0..1).
    pub ambient: f32,
    pub lights: Vec<Light>,
    /// What far things fade into, by day.
    pub fog: u8,
    /// How much of a mist lies over the page itself (0..1).
    pub haze: f32,
    /// The moon is up: its phase.
    pub moon: Option<i32>,
    /// There is a sky, and hills under it.
    pub open: bool,
}

#[derive(Default)]
pub struct Diorama {
    pub cam: Cam,
    /// How many rows of dots it has: `VH`, or more where the panel below is folded away.
    pub high: i32,
    /// The picture, `VW` wide.
    pub px: Vec<u8>,
    /// The tile each dot is of ([`id`]), and which pixel of its sprite.
    pub owner: Vec<u32>,
    pub tex: Vec<u8>,
    /// How near: sixteenths of a tile from far beyond the page.
    pub depth: Vec<u16>,
    /// 255: as it is; less: darker.
    pub light: Vec<u8>,
    /// Where the dots of a flat tile are.
    pub area: HashMap<u32, Rect>,
    /// What was drawn on (of the view), and the grey of the rest.
    pub used: Rect,
    blank: u8,
    fog: u8,
    inks: Inks,
    /// The dots of the tiles of the row that is drawn, until it is done.
    spans: Vec<Rect>,
    /// Room for a row of a sprite.
    greys: Vec<u8>,
    runs: Vec<(usize, usize)>,
}

/// What stands on a page and round it, as far as one sees: it is looked up once, and drawn
/// again when only the light is another.
#[derive(Default)]
pub struct Land {
    high: i32,
    cam: Cam,
    ox: i32,
    oy: i32,
    last: i32,
    rows: Vec<Vec<Cell>>,
}

impl Land {
    /// `cell` says what is on a tile of the map; `soften` makes a sprite that is out of focus
    /// by so many pixels.
    pub fn new(high: i32, cam: Cam, ox: i32, oy: i32, mut cell: impl FnMut(i32, i32) -> Cell, soften: &mut dyn FnMut(&Rc<Sprite>, i32) -> Rc<Sprite>) -> Land {
        // Rows before the page, down to the lower edge.
        let last = (PAGE_H..PAGE_H + 14).find(|v| cam.project(0.0, *v as f32, 0.0).1 >= high as f32).unwrap_or(PAGE_H);
        let mut l = Land { high, cam, ox, oy, last, rows: Vec::new() };
        for v in -BEYOND..=last {
            let k = l.reach(v);
            l.rows.push((-k..PAGE_W + k).map(|u| cell(ox + u, oy + v)).collect());
        }
        // What is far beyond the page is out of focus.
        for (n, from, to) in [(4, 0, BEYOND - 9), (2, BEYOND - 9, BEYOND - 2)] {
            l.rows[from as usize..to as usize].iter_mut().flatten().for_each(|c| c.blur(n, soften));
        }
        l
    }

    /// Where the tiles lie: elsewhere when they were looked up anew (for the tests).
    #[cfg(test)]
    pub fn rows_at(&self) -> *const Vec<Cell> {
        self.rows.as_ptr()
    }

    /// What is seen of a row of tiles: so many beyond the page on each side, more the
    /// farther it is.
    fn reach(&self, v: i32) -> i32 {
        let s = self.cam.project(0.0, v as f32, 0.0).2.min(1.0);
        ((PAGE_W as f32 / s - PAGE_W as f32) / 2.0).ceil() as i32 + 1
    }
}

/// A tile as a number that is not 0.
pub fn id(x: i32, y: i32) -> u32 {
    (((x + 1000) as u32) << 16) | (y + 1000) as u32
}
pub fn tile_of(id: u32) -> (i32, i32) {
    ((id >> 16) as i32 - 1000, (id & 0xffff) as i32 - 1000)
}

/// How near something is that stands at row `v` of the page.
pub fn depth_at(v: f32) -> u16 {
    ((v + BEYOND as f32 + 1.0) * 16.0).max(0.0) as u16
}

/// How bright it is at a place (0..1).
pub fn lit(sky: &Sky, u: f32, v: f32) -> f32 {
    if sky.ambient >= 1.0 {
        return 1.0;
    }
    sky.lights
        .iter()
        .filter(|l| (u - l.u).abs() < l.r && (v - l.v).abs() < l.r && (!l.front || v > l.v - 0.2))
        .map(|l| {
            let d = ((u - l.u).powi(2) + (v - l.v).powi(2)).sqrt() / l.r;
            (1.0 - ((d - 0.5) / 0.5).max(0.0)).clamp(0.0, 1.0)
        })
        .fold(sky.ambient, f32::max)
}

/// What the sixteen greys become where it is so bright, shaded and misty: worked out once
/// for a whole strip, since the reader is slow at it.
#[derive(Clone, Copy, Default)]
struct Ink {
    grey: [u8; 16],
    light: u8,
}

fn grey(p: usize, shade: i32, l: f32, mist: f32, fog: u8) -> u8 {
    let v = (p as i32 * 17 * shade / 256) as f32;
    ((v + (fog as f32 - v) * mist) * l) as u8
}
fn light(shade: i32, l: f32, mist: f32) -> u8 {
    (l * (1.0 - mist) * shade as f32 / 256.0 * 255.0) as u8
}

/// The last ones that were worked out: a row has the same few over and over.
struct Inks(Vec<((i32, u32, u32), Ink)>);

impl Default for Inks {
    fn default() -> Inks {
        // (No strip has this shade.)
        Inks(vec![((-1, 0, 0), Ink::default()); 64])
    }
}

impl Inks {
    fn get(&mut self, shade: i32, l: f32, mist: f32, fog: u8) -> Ink {
        let key = (shade, l.to_bits(), mist.to_bits());
        let h = (key.0 as u32).wrapping_mul(0x9E37_79B1) ^ key.1.wrapping_mul(0x85EB_CA77) ^ key.2.wrapping_mul(0xC2B2_AE3D);
        let at = &mut self.0[(h >> 26) as usize];
        if at.0 != key {
            *at = (key, Ink { grey: std::array::from_fn(|p| grey(p, shade, l, mist, fog)), light: light(shade, l, mist) });
        }
        at.1
    }
}

/// One of the greys only, for a strip over which the light changes.
#[derive(Clone, Copy, Default)]
struct Part {
    l: f32,
    light: u8,
    known: u16,
    grey: [u8; 16],
}

struct Span<'a> {
    spr: &'a Sprite,
    under: Option<&'a Sprite>,
    /// The row of the sprite.
    row: i32,
    owner: u32,
    depth: u16,
    /// Of 256.
    shade: i32,
    /// Which of its row it is of.
    cell: usize,
}

impl Diorama {
    /// Draw the page whose first tile is `ox`, `oy`. `cell` says what is on a tile of the
    /// map; `fog` is what lies beyond the page fades into (white outside, black inside).
    pub fn render(high: i32, cam: Cam, ox: i32, oy: i32, sky: &Sky, cell: impl FnMut(i32, i32) -> Cell) -> Diorama {
        let mut known: HashMap<(*const Sprite, i32), (Rc<Sprite>, Rc<Sprite>)> = HashMap::new();
        // The first of the pair is kept so that its address stays its own.
        let land = Land::new(high, cam, ox, oy, cell, &mut |s, n| known.entry((Rc::as_ptr(s), n)).or_insert_with(|| (s.clone(), Rc::new(turn::soft(s, n)))).1.clone());
        let mut d = Diorama::default();
        d.draw(&land, sky);
        d
    }

    /// Nothing is drawn yet. What the last picture did not touch need not be wiped.
    fn wipe(&mut self, high: i32, blank: u8) {
        let n = (VW * high) as usize;
        if self.px.len() != n || self.blank != blank {
            self.px.clear();
            self.px.resize(n, blank);
            for (v, x) in [(&mut self.tex, 0), (&mut self.light, 255)] {
                v.clear();
                v.resize(n, x);
            }
            self.owner.clear();
            self.owner.resize(n, 0);
            self.depth.clear();
            self.depth.resize(n, 0);
        } else {
            let u = self.used;
            for y in u.y..u.bottom() {
                let at = (y * VW + u.x) as usize..(y * VW + u.right()) as usize;
                self.px[at.clone()].fill(blank);
                self.owner[at.clone()].fill(0);
                self.tex[at.clone()].fill(0);
                self.depth[at.clone()].fill(0);
                self.light[at].fill(255);
            }
        }
        (self.high, self.blank) = (high, blank);
        self.used = Rect::new(0, 0, 0, 0);
        self.area.clear();
    }

    /// Draw it in this light, in the place of what is there. Returns the part of the view
    /// that may look different now.
    pub fn draw(&mut self, land: &Land, sky: &Sky) -> Rect {
        let (was, len, blank) = (self.used, self.px.len(), self.blank);
        self.paint(land, sky);
        if self.px.len() != len || self.blank != blank {
            return Rect::new(0, 0, VW as u32, self.high as u32);
        }
        match (was.is_empty(), self.used.is_empty()) {
            (true, _) => self.used,
            (_, true) => was,
            _ => was.union(&self.used),
        }
    }

    fn paint(&mut self, land: &Land, sky: &Sky) {
        let Land { high, cam, ox, oy, last, ref rows } = *land;
        let fog = sky.fog;
        self.wipe(high, (fog as f32 * sky.ambient) as u8);
        if self.fog != fog {
            self.inks = Inks::default();
        }
        (self.cam, self.fog) = (cam, fog);
        let d = self;
        let project = |u: f32, v: f32, h: f32| cam.project(u, v, h);
        // The mist over the page is thickest at its back.
        let fade = |u: f32, v: f32| (fade(u, v) + sky.haze * (1.0 - v.max(0.0) / PAGE_H as f32 * 0.8)).min(0.96);
        let reach = |v: i32| land.reach(v);
        let mut lights: Vec<Light> = Vec::with_capacity(sky.lights.len());
        if sky.open {
            d.far_hills(sky, ox, oy, project(0.0, -BEYOND as f32, 0.0).1 as i32 + 14);
        }
        let tall = high > VIEW.h as i32;
        for v in -BEYOND..=last {
            let row = &rows[(v + BEYOND) as usize];
            let k = reach(v);
            // The lights that reach this row; and where there is no other, what they reach
            // of it.
            lights.clear();
            lights.extend(sky.lights.iter().filter(|l| v as f32 - l.v < l.r && l.v - (v + 1) as f32 <= l.r).cloned());
            let mut from = 0;
            let mut to = row.len();
            if sky.ambient <= 0.0 {
                if lights.is_empty() {
                    continue;
                }
                let lo = lights.iter().map(|l| l.u - l.r).fold(f32::MAX, f32::min).floor() as i32 - 2;
                let hi = lights.iter().map(|l| l.u + l.r).fold(f32::MIN, f32::max).ceil() as i32 + 2;
                from = (lo + k).clamp(0, to as i32) as usize;
                to = (hi + k).clamp(from as i32, to as i32) as usize;
            }
            let near = Sky { ambient: sky.ambient, lights: std::mem::take(&mut lights), ..Default::default() };
            d.spans.clear();
            d.spans.resize(row.len(), Rect::new(0, 0, 0, 0));
            let (behind_k, before_k) = (if v > -BEYOND { reach(v - 1) } else { 0 }, reach(v + 1));
            // How light it is at the corners of the tiles.
            let mut lum = vec![if sky.ambient < 1.0 { 0.0 } else { 1.0 }; row.len() + 1];
            let edge = |v: f32| cam.strip(v);
            for j in 0..16 {
                let (v0, v1) = (v as f32 + j as f32 / 16.0, v as f32 + (j + 1) as f32 / 16.0);
                let depth = depth_at(v0);
                let (s0, s1) = (edge(v0), edge(v1));
                if j % 2 == 0 && sky.ambient < 1.0 {
                    for (i, l) in lum.iter_mut().enumerate().take(to + 1).skip(from) {
                        *l = lit(&near, (i as i32 - k) as f32, v0);
                    }
                }
                for (i, c) in row.iter().enumerate().take(to).skip(from) {
                    let u = i as i32 - k;
                    let (a, b) = (s0.x(u as f32), s0.x(u as f32 + 1.0));
                    if b < 0.0 || a >= VW as f32 {
                        continue;
                    }
                    let l = (lum[i] + lum[i + 1]) / 2.0;
                    if l <= 0.0 {
                        continue;
                    }
                    let mist = fade(u as f32 + 0.5, v0);
                    let own = id(ox + u, oy + v);
                    let mut span = |spr: &Sprite, under: Option<&Sprite>, tr: i32, y0: f32, y1: f32, shade: i32| {
                        d.span(a, b, y0, y1, &Span { spr, under, row: tr, owner: own, depth, shade, cell: i }, (lum[i], lum[i + 1]), mist, fog);
                    };
                    match &c.shape {
                        Shape::Void => {}
                        Shape::Flat { top, under, h } => {
                            // The foot of whatever is behind keeps the light away.
                            let behind = if v > -BEYOND { rows[(v + BEYOND - 1) as usize].get((u + behind_k) as usize).map_or(0.0, |c| front_of(&c.shape)) } else { 0.0 };
                            let shade = if behind > h + 0.1 && j < 5 { 176 + j * 14 } else { 256 };
                            span(top, under.as_deref(), j, s0.y(*h), s1.y(*h), shade);
                        }
                        Shape::Block { back, ridge, front, top, face_at, ground, trim, .. } => {
                            if j < *face_at {
                                let high = |f: f32| height(*back, *ridge, *front, f);
                                let (h0, h1) = (high(j as f32 / *face_at as f32), high((j + 1) as f32 / *face_at as f32));
                                // A slope that turns away from the light is darker.
                                span(top, None, j, s0.y(h0), s1.y(h1), if h1 > h0 + 0.001 { 180 } else { 256 });
                                let (y0, y1) = (s0.y(h0), s1.y(h1));
                                let ink = d.inks.get(256, l, mist, fog);
                                let mut line = |a: f32, b: f32, p: u8| d.line(a, b, y0, y1, p, &ink, own, depth);
                                let w = b - a;
                                // The ridge, the eaves, and the boards at the ends.
                                let peak = (ridge.0 * *face_at as f32) as i32;
                                if ridge.1 > 0.0 && (j == peak || j == peak + 1) {
                                    line(a, b, if j == peak { 14 } else { 2 });
                                }
                                if (trim.back && j == 0) || (trim.front && j + 1 == *face_at) {
                                    line(a, b, 1);
                                } else if (trim.back && j == 1) || (trim.front && j + 2 == *face_at) {
                                    line(a, b, 13);
                                }
                                if trim.left {
                                    line(a, a + w * 0.07, 1);
                                    line(a + w * 0.07, a + w * 0.16, 13);
                                }
                                if trim.right {
                                    line(b - w * 0.16, b - w * 0.07, 11);
                                    line(b - w * 0.07, b, 1);
                                }
                            } else {
                                span(ground, None, j, s0.y(0.0), s1.y(0.0), if j < face_at + 4 { 190 } else { 256 });
                            }
                        }
                    }
                }
                // The sides of blocks that look towards the middle, and the faces.
                for (i, c) in row.iter().enumerate().take(to).skip(from) {
                    let u = i as i32 - k;
                    let Shape::Block { back, ridge, front, face, face_at, trim, .. } = &c.shape else { continue };
                    let l = (lum[i] + lum[i + 1]) / 2.0;
                    if l <= 0.0 {
                        continue;
                    }
                    let mist = fade(u as f32 + 0.5, v0);
                    let own = id(ox + u, oy + v);
                    if j < *face_at {
                        let h = height(*back, *ridge, *front, j as f32 / *face_at as f32);
                        let left = (u as f32) < PAGE_W as f32 / 2.0;
                        let next = row.get(if left { i + 1 } else { i.wrapping_sub(1) });
                        let nh = next.map_or(h, |n| match &n.shape {
                            Shape::Block { back, ridge, front, face_at, .. } if j < *face_at => height(*back, *ridge, *front, j as f32 / *face_at as f32),
                            Shape::Flat { h, .. } => *h,
                            Shape::Void => h,
                            _ => 0.0,
                        });
                        if nh < h - 0.05 {
                            let edge = u as f32 + if left { 1.0 } else { 0.0 };
                            let (e0, e1) = (s0.x(edge), s1.x(edge));
                            let (a, b) = (e0.min(e1), e0.max(e1) + 1.0);
                            let (y0, y1) = (s0.y(h), s0.y(nh));
                            d.wall(a, b, y0, y1, (face, Some(if left { 15 - j } else { j })), own, depth, 150, l, mist, fog);
                        }
                    }
                    if j + 1 == *face_at {
                        // The face, down to whatever is before it.
                        let low = if *face_at < 16 {
                            0.0
                        } else {
                            rows.get((v + BEYOND + 1) as usize).and_then(|r| r.get((u + before_k) as usize)).map_or(0.0, |c| back_of(&c.shape))
                        };
                        if low < front - 0.02 {
                            let (a, b) = (s1.x(u as f32), s1.x(u as f32 + 1.0));
                            let (y0, y1) = (s1.y(*front), s1.y(low));
                            d.wall(a, b, y0, y1, (face, None), own, depth, 256, if trim.glow { 1.0 } else { l }, mist, fog);
                        }
                    }
                }
                for (i, c) in row.iter().enumerate().take(to).skip(from) {
                    let Some(run) = c.run.as_ref().filter(|r| (r.from..r.to).contains(&j) && (v != PAGE_H || tall)) else { continue };
                    let u = (i as i32 - k) as f32 + 0.5;
                    let l = (lum[i] + lum[i + 1]) / 2.0;
                    if l > 0.0 {
                        let ink = d.inks.get(225, l, fade(u, v0), fog);
                        d.run(run, u, v0, v1, j, id(ox + i as i32 - k, oy + v), &ink);
                    }
                }
            }
            // What stands on the row, before the next one is laid over it. Nothing stands
            // between us and the page (unless there is more to be seen before it).
            if v != PAGE_H || tall {
                // From the sides to the middle, where we look from.
                let mut order: Vec<usize> = (from..to).filter(|i| row[*i].stands.is_some() || row[*i].prop.is_some()).collect();
                order.sort_by_key(|i| -(2 * (*i as i32 - k) + 1 - PAGE_W).abs());
                for i in order {
                    let c = &row[i];
                    let u = (i as i32 - k) as f32 + 0.5;
                    if let Some(p) = &c.prop {
                        let l = lit(&near, u, v as f32 + 0.5);
                        if l > 0.0 {
                            d.prop(p, u - 0.5, v as f32, id(ox + i as i32 - k, oy + v), (l, i), fade(u, v as f32), fog);
                        }
                    }
                    let Some(st) = &c.stands else { continue };
                    let l = lit(&near, u, v as f32 + 0.5);
                    if l > 0.0 {
                        d.stand(st, u, v as f32 + 0.86, id(ox + i as i32 - k, oy + v), l, fade(u, v as f32), fog);
                    }
                }
            }
            for (i, r) in d.spans.iter().enumerate().filter(|(_, r)| !r.is_empty()) {
                d.area.insert(id(ox + i as i32 - k, oy + v), Rect::new(VIEW.x + r.x, VIEW.y + r.y, r.w, r.h));
            }
            lights = near.lights;
        }
    }

    /// These dots are not as they were wiped any more.
    fn touch(&mut self, r: Rect) {
        self.used = if self.used.is_empty() { r } else { self.used.union(&r) };
    }

    /// Hills on the horizon, down to the row where the land begins.
    fn far_hills(&mut self, sky: &Sky, ox: i32, oy: i32, land: i32) {
        self.touch(Rect::new(0, 0, VW as u32, self.high as u32));
        let k = (ox * 7 + oy * 13) as f32;
        let tone = |g: i32| (g as f32 * sky.fog as f32 / 255.0 * sky.ambient) as u8;
        if let Some(phase) = sky.moon {
            // Stars, and the moon as it is.
            let mut n = 77u32;
            for _ in 0..46 {
                n = n.wrapping_mul(1_103_515_245).wrapping_add(12_345);
                let (x, y) = ((n >> 8) as i32 % (VW - 3), (n >> 19) as i32 % (land - 30).max(1));
                for i in 0..if n % 5 == 0 { 9 } else { 4 } {
                    let side = if n % 5 == 0 { 3 } else { 2 };
                    self.px[((y + i / side) * VW + x + i % side) as usize] = 255;
                }
            }
            let (cx, cy, r) = (VW - 150, 34, 21);
            // The shadow comes over it from one side and leaves by the other.
            let off = (phase - 4) as f32 / 4.0 * 2.0 * r as f32;
            for y in -r..=r {
                for x in -r..=r {
                    if x * x + y * y <= r * r {
                        let (dx, dy) = (x as f32 + if phase == 4 { 999.0 } else { (2.0 * r as f32 - off.abs()) * -off.signum() }, y as f32);
                        let dark = dx * dx + dy * dy < (r * r) as f32;
                        self.px[((cy + y) * VW + cx + x) as usize] = if dark { tone(120) } else if (x * 3 + y * 5) % 11 == 0 { 210 } else { 255 };
                    }
                }
            }
        }
        for x in 0..VW {
            let f = x as f32;
            let far = 46.0 + 20.0 * ((f + k * 9.0) * 0.011).sin() + 11.0 * ((f + k * 5.0) * 0.029).sin();
            let near = 22.0 + 13.0 * ((f + k * 4.0) * 0.017 + 2.0).sin() + 5.0 * (f * 0.047).sin();
            for y in (land - far as i32).max(0)..land.min(self.high) {
                let up = land - y;
                self.px[(y * VW + x) as usize] = tone(if up == far as i32 { 150 } else if up as f32 > near { 222 } else { 205 });
            }
        }
    }

    /// The dots from `x` to `x + n` of a row: greys, owners, pixels, depths, light.
    #[allow(clippy::type_complexity)]
    fn row(&mut self, y: i32, x: i32, n: usize) -> (&mut [u8], &mut [u32], &mut [u8], &mut [u16], &mut [u8]) {
        let o = (y * VW + x) as usize;
        let at = o..o + n;
        (&mut self.px[at.clone()], &mut self.owner[at.clone()], &mut self.tex[at.clone()], &mut self.depth[at.clone()], &mut self.light[at])
    }

    /// Row `y` between `xa` and `xb` once more, below itself.
    fn again(&mut self, y: i32, xa: i32, xb: i32) {
        let (from, to) = ((y * VW + xa) as usize..(y * VW + xb) as usize, ((y + 1) * VW + xa) as usize);
        self.px.copy_within(from.clone(), to);
        self.owner.copy_within(from.clone(), to);
        self.tex.copy_within(from.clone(), to);
        self.depth.copy_within(from.clone(), to);
        self.light.copy_within(from, to);
    }

    /// A strip of a surface: one row of a sprite, from `a` to `b`, `y0` to `y1`.
    #[allow(clippy::too_many_arguments)]
    fn span(&mut self, a: f32, b: f32, y0: f32, y1: f32, s: &Span, l: (f32, f32), mist: f32, fog: u8) {
        let (ya, yb) = ((y0.round() as i32).max(0), (y1.round() as i32).min(self.high));
        let (xa, xb) = ((a.round() as i32).max(0), (b.round() as i32).min(VW));
        if ya >= yb || xa >= xb {
            return;
        }
        let ty = s.row * s.spr.h / 16;
        let w = s.spr.w as usize;
        let step = s.spr.w as f32 / (b - a);
        // The pixels of the row, with the ground where one sees through it.
        let mut line = [CLEAR; 160];
        let line = &mut line[..w];
        let o = ty as usize * w;
        line.copy_from_slice(&s.spr.px[o..o + w]);
        if let Some(g) = s.under {
            for (i, p) in line.iter_mut().enumerate().filter(|(_, p)| **p == CLEAR) {
                *p = g.px[(o + i) % g.px.len()];
            }
        }
        let holes = line.contains(&CLEAR);
        let tex = (ty * 16) as u8;
        let n = (xb - xa) as usize;
        let last = s.spr.w - 1;
        if (l.0 - l.1).abs() < 0.02 {
            // The same light all over it.
            let ink = self.inks.get(s.shade, l.0, mist, fog);
            if holes {
                for y in ya..yb {
                    let (px, owner, texs, depth, lights) = self.row(y, xa, n);
                    for i in 0..n {
                        let tx = ((((xa + i as i32) as f32 + 0.5 - a) * step) as i32).clamp(0, last);
                        let p = line[tx as usize];
                        if p != CLEAR {
                            (px[i], owner[i], texs[i], depth[i], lights[i]) = (ink.grey[p as usize & 15], s.owner, tex.wrapping_add(tx as u8), s.depth, ink.light);
                        }
                    }
                }
            } else {
                line.iter_mut().for_each(|p| *p = ink.grey[*p as usize & 15]);
                let (px, owner, texs, depth, lights) = self.row(ya, xa, n);
                for (i, (p, t)) in px.iter_mut().zip(texs).enumerate() {
                    let tx = ((((xa + i as i32) as f32 + 0.5 - a) * step) as i32).clamp(0, last);
                    *p = line[tx as usize];
                    *t = tex.wrapping_add(tx as u8);
                }
                owner.fill(s.owner);
                depth.fill(s.depth);
                lights.fill(ink.light);
            }
        } else {
            // The light changes over the tile, in eight steps.
            let mut parts = [Part::default(); 8];
            for (i, p) in parts.iter_mut().enumerate() {
                p.l = l.0 + (l.1 - l.0) * (i as f32 + 0.5) / 8.0;
                p.light = light(s.shade, p.l, mist);
            }
            for y in ya..if holes { yb } else { ya + 1 } {
                let (px, owner, texs, depth, lights) = self.row(y, xa, n);
                for i in 0..n {
                    let t = (xa + i as i32) as f32 + 0.5 - a;
                    let tx = ((t * step) as i32).clamp(0, last);
                    let p = line[tx as usize];
                    if p == CLEAR {
                        continue;
                    }
                    let p = p as usize & 15;
                    let part = &mut parts[((t / (b - a) * 8.0) as usize).min(7)];
                    if part.known & 1 << p == 0 {
                        part.known |= 1 << p;
                        part.grey[p] = grey(p, s.shade, part.l, mist, fog);
                    }
                    (px[i], owner[i], texs[i], depth[i], lights[i]) = (part.grey[p], s.owner, tex.wrapping_add(tx as u8), s.depth, part.light);
                }
            }
        }
        if !holes {
            (ya..yb - 1).for_each(|y| self.again(y, xa, xb));
        }
        let r = Rect::new(xa, ya, n as u32, (yb - ya) as u32);
        self.touch(r);
        let all = &mut self.spans[s.cell];
        *all = if all.is_empty() { r } else { all.union(&r) };
    }

    /// An upright piece: the whole sprite, or (a side) one column of it.
    #[allow(clippy::too_many_arguments)]
    fn wall(&mut self, a: f32, b: f32, y0: f32, y1: f32, of: (&Sprite, Option<i32>), owner: u32, depth: u16, shade: i32, l: f32, mist: f32, fog: u8) {
        let (spr, col) = of;
        let (ya, yb) = ((y0.round() as i32).max(0), (y1.round() as i32).min(self.high));
        let (xa, xb) = ((a.round() as i32).max(0), (b.round() as i32).min(VW));
        if ya >= yb || xa >= xb {
            return;
        }
        let ink = self.inks.get(shade, l, mist, fog);
        let n = (xb - xa) as usize;
        self.touch(Rect::new(xa, ya, n as u32, (yb - ya) as u32));
        // The row of the sprite above, if it had no holes.
        let mut above = -1;
        for y in ya..yb {
            let ty = (((y as f32 + 0.5 - y0) / (y1 - y0) * spr.h as f32) as i32).clamp(0, spr.h - 1);
            if ty == above {
                self.again(y - 1, xa, xb);
                continue;
            }
            let line = &spr.px[(ty * spr.w) as usize..((ty + 1) * spr.w) as usize];
            if let Some(col) = col {
                let p = line[col as usize];
                if p != CLEAR {
                    self.fill(y, xa, n, p, &ink, owner, depth);
                }
                above = -1;
                continue;
            }
            above = if line.contains(&CLEAR) { -1 } else { ty };
            let (px, owners, texs, depths, lights) = self.row(y, xa, n);
            for i in 0..n {
                let x = xa + i as i32;
                let tx = (((x as f32 + 0.5 - a) / (b - a) * spr.w as f32) as i32).clamp(0, spr.w - 1);
                let p = line[tx as usize];
                if p != CLEAR {
                    (px[i], owners[i], texs[i], depths[i], lights[i]) = (ink.grey[p as usize & 15], owner, 0, depth, ink.light);
                }
            }
        }
    }

    #[allow(clippy::too_many_arguments)]
    fn fill(&mut self, y: i32, x: i32, n: usize, p: u8, ink: &Ink, owner: u32, depth: u16) {
        let (px, owners, texs, depths, lights) = self.row(y, x, n);
        px.fill(ink.grey[p as usize & 15]);
        owners.fill(owner);
        texs.fill(0);
        depths.fill(depth);
        lights.fill(ink.light);
    }

    /// A plain strip.
    #[allow(clippy::too_many_arguments)]
    fn line(&mut self, a: f32, b: f32, y0: f32, y1: f32, p: u8, ink: &Ink, owner: u32, depth: u16) {
        let (ya, yb) = ((y0.round() as i32).max(0), (y1.round() as i32).min(self.high));
        let (xa, xb) = ((a.round() as i32).max(0), (b.round() as i32).min(VW));
        if ya >= yb || xa >= xb {
            return;
        }
        self.touch(Rect::new(xa, ya, (xb - xa) as u32, (yb - ya) as u32));
        for y in ya..yb {
            self.fill(y, xa, (xb - xa) as usize, p, ink, owner, depth);
        }
    }

    /// The shadow of something: darker, whatever is there.
    fn shadow(&mut self, y: i32, xa: i32, xb: i32) {
        let at = (y * VW + xa) as usize..(y * VW + xb) as usize;
        for v in self.px[at.clone()].iter_mut().chain(&mut self.light[at]) {
            *v = (*v as i32 * 150 / 256) as u8;
        }
    }

    /// A sixteenth of something that stands along the way we look: one column of it.
    #[allow(clippy::too_many_arguments)]
    fn run(&mut self, r: &Run, u: f32, v0: f32, v1: f32, j: i32, owner: u32, ink: &Ink) {
        let cam = self.cam;
        if !r.fence {
            let (h, col) = (r.spr.h, (j * r.spr.w / 16).min(r.spr.w - 1));
            let (a, b) = (cam.project(u - r.thick / 2.0, v1, 0.0).0, cam.project(u + r.thick / 2.0, v1, 0.0).0);
            for ty in (0..h).rev() {
                let p = r.spr.px[(ty * r.spr.w + col) as usize];
                if p == CLEAR {
                    continue;
                }
                let high = |t: i32| (h - t) as f32 / h as f32;
                // Its top as deep as the sixteenth is, and then its front.
                let (y0, y1) = (cam.project(u, v0, high(ty)).1, cam.project(u, v1, high(ty + 1)).1);
                self.line(a, b.max(a + 2.0), y0, y1, p, ink, owner, depth_at(v1));
            }
            return;
        }
        // Seen from above a fence is its rail, with a post every half tile. (Its face, looked
        // at edge on, would be a black bar.)
        let k = j % 8;
        let post = (2..=4).contains(&k);
        let (wide, high) = if post { (r.thick * 1.7, 0.72) } else { (r.thick, 0.6) };
        let (a, b) = (cam.project(u - wide / 2.0, v1, high).0, cam.project(u + wide / 2.0, v1, high).0);
        let b = b.max(a + 3.0);
        let edge = ((b - a) * 0.2).max(1.0);
        let (top, front, foot) = (cam.project(u, v0, high).1, cam.project(u, v1, high).1, cam.project(u, v1, 0.0).1);
        let depth = depth_at(v1);
        self.line(a, b, front, foot, 0, ink, owner, depth);
        if post {
            self.line(a + edge, b - edge, front, foot, 13, ink, owner, depth);
        }
        self.line(a, b, top, front, 0, ink, owner, depth);
        if k != 2 && k != 5 {
            self.line(a + edge, b - edge, top, front, 15, ink, owner, depth);
        }
    }

    /// A piece of furniture, from the tile's corner `u`, `v`.
    #[allow(clippy::too_many_arguments)]
    fn prop(&mut self, p: &Prop, u: f32, v: f32, owner: u32, (l, cell): (f32, usize), mist: f32, fog: u8) {
        let cam = self.cam;
        let (x0, x1, z0, z1) = (u + p.x0, u + p.x1, v + p.v0, v + p.v1);
        let n = (((p.v1 - p.v0) * 16.0).round() as i32).max(1);
        let left = (x0 + x1) / 2.0 < PAGE_W as f32 / 2.0;
        // The shadow at its foot.
        let (a, b) = (cam.project(x0, z1, 0.0).0, cam.project(x1, z1, 0.0).0);
        let (y0, y1) = (cam.project(x0, z1, 0.0).1, cam.project(x0, z1 + 0.12, 0.0).1);
        let (ya, yb, xa, xb) = ((y0 as i32).max(0), (y1 as i32).min(self.high), (a as i32).max(0), (b as i32 + 3).min(VW));
        if ya < yb && xa < xb {
            self.touch(Rect::new(xa, ya, (xb - xa) as u32, (yb - ya) as u32));
            (ya..yb).for_each(|y| self.shadow(y, xa, xb));
        }
        let seen = if left { Way::East } else { Way::West };
        for i in 0..n {
            let z = |i: i32| z0 + (z1 - z0) * i as f32 / n as f32;
            let (a, b) = (cam.project(x0, z(i), 0.0).0, cam.project(x1, z(i), 0.0).0);
            let edge = if left { x1 } else { x0 };
            let (e0, e1) = (cam.project(edge, z(i), 0.0).0, cam.project(edge, z(i + 1), 0.0).0);
            let col = |w: i32| ((if left { n - 1 - i } else { i }) * w / n).clamp(0, w - 1);
            let (of, shade) = if p.way == seen { (&*p.front, 230) } else { (&*p.side, 185) };
            self.wall(e0.min(e1), e0.max(e1) + 1.0, cam.project(0.0, z(i), p.high).1, cam.project(0.0, z(i + 1), 0.0).1, (of, Some(col(of.w))), owner, depth_at(z(i)), shade, l, mist, fog);
            let (y0, y1) = (cam.project(0.0, z(i), p.high).1, cam.project(0.0, z(i + 1), p.high).1);
            self.span(a, b, y0, y1, &Span { spr: &p.top, under: None, row: i * 16 / n, owner, depth: depth_at(z(i)), shade: 256, cell }, (l, l), mist, fog);
        }
        let of = if p.way == Way::South { &p.front } else { &p.side };
        self.wall(a, b, cam.project(0.0, z1, p.high).1, cam.project(0.0, z1, 0.0).1, (of, None), owner, depth_at(z1), 256, l, mist, fog);
    }

    /// A picture that stands upright, with its shadow.
    #[allow(clippy::too_many_arguments)]
    fn stand(&mut self, st: &Stands, u: f32, v: f32, owner: u32, l: f32, mist: f32, fog: u8) {
        let (u, v) = (u + st.at.0, v + st.at.1);
        let mut r = self.cam.standing(u, v, st.size);
        r.y -= (st.up * ACROSS * self.cam.project(u, v, 0.0).2) as i32;
        let (w, h) = (r.w as i32, r.h as i32);
        let (cx, foot) = (r.x + w / 2, r.y + h);
        let (rx, ry) = (w * 9 / 20, (w / 9).max(2));
        let (xa, xb) = ((cx - rx).max(0), (cx + rx + rx / 3).min(VW));
        for y in (foot - ry * 2).max(0)..(foot + ry).min(self.high) {
            let dy = (y - foot + ry / 2) as f32 / ry as f32;
            let within = |x: i32| {
                let dx = (x - cx - rx / 8) as f32 / rx as f32;
                dx * dx + dy * dy < 1.0
            };
            // One run of dots, from its first to its last.
            if let Some(from) = (xa..xb).find(|x| within(*x)) {
                let to = (from..xb).rev().find(|x| within(*x)).unwrap_or(from) + 1;
                self.touch(Rect::new(from, y, (to - from) as u32, 1));
                self.shadow(y, from, to);
            }
        }
        let ink = self.inks.get(256, l, mist, fog);
        let (ya, yb, xa, xb) = (r.y.max(0), foot.min(self.high), r.x.max(0), (r.x + w).min(VW));
        if ya >= yb || xa >= xb {
            return;
        }
        self.touch(Rect::new(xa, ya, (xb - xa) as u32, (yb - ya) as u32));
        let depth = depth_at(v);
        // Each row of the sprite is several rows of dots: it is made once, as the greys it
        // has and the runs in which there is something.
        let n = (xb - xa) as usize;
        let (mut greys, mut runs) = (std::mem::take(&mut self.greys), std::mem::take(&mut self.runs));
        greys.resize(n, 0);
        let mut made = -1;
        for y in ya..yb {
            let ty = (y - r.y) * st.spr.h / h;
            if ty != made {
                made = ty;
                runs.clear();
                let line = &st.spr.px[(ty * st.spr.w) as usize..((ty + 1) * st.spr.w) as usize];
                let mut from = None;
                for (i, g) in greys.iter_mut().enumerate() {
                    let p = line[((xa + i as i32 - r.x) * st.spr.w / w) as usize];
                    if p != CLEAR {
                        *g = ink.grey[p as usize & 15];
                        from.get_or_insert(i);
                    } else if let Some(f) = from.take() {
                        runs.push((f, i));
                    }
                }
                runs.extend(from.map(|f| (f, n)));
            }
            let (px, owners, texs, depths, lights) = self.row(y, xa, n);
            for &(f, t) in &runs {
                px[f..t].copy_from_slice(&greys[f..t]);
                owners[f..t].fill(owner);
                texs[f..t].fill(0);
                depths[f..t].fill(depth);
                lights[f..t].fill(ink.light);
            }
        }
        (self.greys, self.runs) = (greys, runs);
    }
}

/// What is beyond the page fades, a little at the sides and more with distance.
fn fade(u: f32, v: f32) -> f32 {
    let back = if v < 0.0 { -v * 0.041 } else { 0.0 };
    let side = (-u).max(u - PAGE_W as f32).max(0.0);
    let side = side * 0.05;
    back.max(side).min(0.96)
}

fn height(back: f32, ridge: (f32, f32), front: f32, f: f32) -> f32 {
    let (at, high) = ridge;
    if high <= 0.0 {
        back + (front - back) * f
    } else if f < at {
        back + (high - back) * f / at
    } else {
        high + (front - high) * (f - at) / (1.0 - at).max(0.001)
    }
}

fn front_of(s: &Shape) -> f32 {
    match s {
        Shape::Block { front, face_at: 16, .. } => *front,
        Shape::Flat { h, .. } => *h,
        _ => 0.0,
    }
}
fn back_of(s: &Shape) -> f32 {
    match s {
        Shape::Block { back, .. } => *back,
        Shape::Flat { h, .. } => *h,
        // Nothing is seen of the outside of a room.
        Shape::Void => 99.0,
    }
}

#[cfg(test)]
mod tests {
    use super::*;

    #[test]
    fn the_page_is_in_the_view_and_smaller_at_the_back() {
        let cam = Cam::default();
        let project = |u, v, h| cam.project(u, v, h);
        let (l, front, s) = project(0.0, PAGE_H as f32, 0.0);
        assert_eq!((l, s), (0.0, 1.0));
        assert!(front <= VH as f32);
        let (l, back, s) = project(0.0, 0.0, 0.0);
        assert!(l > 0.0 && back > 0.0 && back < front - 300.0 && (0.6..0.9).contains(&s));
    }

    #[test]
    fn a_block_hides_what_is_behind_it() {
        let spr = |v: u8| Rc::new(Sprite { w: 16, h: 16, px: vec![v; 256] });
        let (g, w) = (spr(15), spr(3));
        let d = Diorama::render(VH, Cam::default(), 0, 0, &Sky { ambient: 1.0, fog: 255, open: true, ..Default::default() }, |x, y| Cell::of(if (x, y) == (8, 8) { Shape::Block { back: 1.0, ridge: (0.0, 0.0), front: 1.0, top: w.clone(), face: w.clone(), face_at: 16, ground: g.clone(), trim: Trim::default() } } else { Shape::Flat { top: g.clone(), under: None, h: 0.0 } }));
        let at = |u: f32, v: f32| {
            let (x, y, _) = Cam::default().project(u, v, 0.0);
            tile_of(d.owner[(y as i32 * VW + x as i32) as usize])
        };
        assert_eq!(at(3.5, 3.5), (3, 3));
        assert_eq!(at(8.5, 9.5), (8, 9));
        // The ground right behind the block is hidden by it.
        assert_eq!(at(8.5, 7.6), (8, 8));
    }
}
