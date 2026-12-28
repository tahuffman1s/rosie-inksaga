//! Sprites and drawing. A sprite is a small picture in the panel's sixteen greys with
//! see-through pixels, written as text (docs/ART.md):
//!
//! ```text
//! @ tile.grass 16 16
//! ffeeffff....      one character a pixel: 0 (black) to f (white), `.` see-through
//! ```

use rosie_app::rosie_platform::Rect;
use rosie_app::rosie_ui::canvas::Canvas;
use rosie_app::rosie_ui::text::{Align, Text};
use rosie_app::rosie_ui::theme::{Family, TextStyle};
use std::collections::HashMap;
use std::rc::Rc;

pub const CLEAR: u8 = 255;

#[derive(Clone, Debug)]
pub struct Sprite {
    pub w: i32,
    pub h: i32,
    /// 0..=15, or [`CLEAR`].
    pub px: Vec<u8>,
}

#[derive(Clone, Default)]
pub struct Sprites {
    map: HashMap<String, Rc<Sprite>>,
}

impl Sprites {
    pub fn load(files: &[(String, String)]) -> (Sprites, Vec<String>) {
        let mut s = Sprites::default();
        let mut errs = Vec::new();
        for (path, text) in files.iter().filter(|(p, _)| p.ends_with(".spr")) {
            s.parse(path, text, &mut errs);
        }
        (s, errs)
    }

    fn parse(&mut self, file: &str, text: &str, errs: &mut Vec<String>) {
        let mut cur: Option<(String, Sprite, usize)> = None;
        let finish = |cur: &mut Option<(String, Sprite, usize)>, map: &mut HashMap<String, Rc<Sprite>>, errs: &mut Vec<String>| {
            if let Some((name, spr, line)) = cur.take() {
                if spr.px.len() != (spr.w * spr.h) as usize {
                    errs.push(format!("{file}:{line}: {name}: {} rows of {} given, {} expected", spr.px.len() / spr.w.max(1) as usize, spr.w, spr.h));
                } else if map.insert(name.clone(), Rc::new(spr)).is_some() {
                    errs.push(format!("{file}:{line}: {name}: a sprite of this name exists already"));
                }
            }
        };
        for (i, line) in text.lines().enumerate() {
            let n = i + 1;
            let l = line.trim_end();
            if let Some(head) = l.strip_prefix('@') {
                finish(&mut cur, &mut self.map, errs);
                let w: Vec<&str> = head.split_whitespace().collect();
                match (w.first(), w.get(1).and_then(|x| x.parse::<i32>().ok()), w.get(2).and_then(|x| x.parse::<i32>().ok())) {
                    (Some(name), Some(sw), Some(sh)) if sw > 0 && sh > 0 && sw <= 160 && sh <= 160 => {
                        cur = Some((name.to_string(), Sprite { w: sw, h: sh, px: Vec::with_capacity((sw * sh) as usize) }, n));
                    }
                    _ => errs.push(format!("{file}:{n}: expected `@ name width height`")),
                }
                continue;
            }
            if l.is_empty() || l.starts_with(';') {
                continue;
            }
            let Some((name, spr, _)) = &mut cur else {
                errs.push(format!("{file}:{n}: pixels before a `@ name w h` line"));
                continue;
            };
            if l.chars().count() != spr.w as usize {
                errs.push(format!("{file}:{n}: {name}: this row is {} wide, not {}", l.chars().count(), spr.w));
                spr.px.extend(std::iter::repeat(CLEAR).take(spr.w as usize));
                continue;
            }
            for ch in l.chars() {
                spr.px.push(match ch {
                    '.' => CLEAR,
                    c => match c.to_digit(16) {
                        Some(d) => d as u8,
                        None => {
                            errs.push(format!("{file}:{n}: {name}: {c:?} is not a grey (0-9, a-f) or `.`"));
                            CLEAR
                        }
                    },
                });
            }
        }
        finish(&mut cur, &mut self.map, errs);
    }

    pub fn get(&self, name: &str) -> Option<&Rc<Sprite>> {
        self.map.get(name)
    }
    pub fn set(&mut self, name: &str, s: Rc<Sprite>) {
        self.map.insert(name.to_string(), s);
    }
    pub fn has(&self, name: &str) -> bool {
        self.map.contains_key(name)
    }
    pub fn names(&self) -> Vec<&String> {
        let mut v: Vec<&String> = self.map.keys().collect();
        v.sort();
        v
    }
}

#[derive(Clone, Copy, Debug, Default, PartialEq, Eq)]
pub struct Blit {
    pub mirror: bool,
    /// Black for white (the Verso).
    pub invert: bool,
    /// Drawn pale: a ghost, a thing half erased.
    pub pale: bool,
    /// Drawn as a black shape.
    pub shade: bool,
    /// In the dark: 0 as it is, 255 black.
    pub dim: u8,
    /// Seen through: 0 not at all, 255 there is nothing of it.
    pub glass: u8,
    /// So many of its spots, of 16, are missing.
    pub thin: u8,
}

impl Blit {
    /// Its grey over what is there already.
    pub fn over(&self, p: u8, under: u8) -> u8 {
        let (v, g) = (self.grey(p) as u32, self.glass as u32);
        ((v * (255 - g) + under as u32 * g) / 255) as u8
    }

    /// A sprite's grey (0..=15) as it is drawn (0..=255).
    pub fn grey(&self, p: u8) -> u8 {
        let mut v = p * 17;
        if self.shade {
            v = 0;
        }
        if self.pale {
            v = (136 + (v as u16 / 34) * 17).min(255) as u8;
        }
        v = (v as u32 * (255 - self.dim as u32) / 255) as u8;
        if self.invert {
            v = 255 - v;
        }
        v
    }
}

/// Draw `s` with its top left at (x, y), each pixel `scale` dots square.
pub fn blit(c: &mut Canvas, s: &Sprite, x: i32, y: i32, scale: i32, f: Blit) {
    let (cw, ch) = (c.width as i32, c.height as i32);
    for sy in 0..s.h {
        let y0 = y + sy * scale;
        if y0 >= ch || y0 + scale <= 0 {
            continue;
        }
        for sx in 0..s.w {
            let p = s.px[(sy * s.w + if f.mirror { s.w - 1 - sx } else { sx }) as usize];
            if p == CLEAR {
                continue;
            }
            let x0 = x + sx * scale;
            if x0 >= cw || x0 + scale <= 0 {
                continue;
            }
            for yy in y0.max(0)..(y0 + scale).min(ch) {
                let row = (yy * cw) as usize;
                for xx in x0.max(0)..(x0 + scale).min(cw) {
                    let at = &mut c.pixels[row + xx as usize];
                    *at = f.over(p, *at);
                }
            }
        }
    }
}

pub fn rect(x: i32, y: i32, w: i32, h: i32) -> Rect {
    Rect::new(x, y, w.max(0) as u32, h.max(0) as u32)
}

/// Letters in black or white with nothing between: the picture is shown in dots, and the
/// soft edges of letters would be dots too. Returns the height drawn.
fn letters(c: &mut Canvas, t: &mut Text, s: &str, style: &TextStyle, r: Rect, align: Align, lines: Option<usize>) -> i32 {
    // Accents and tails may reach out of the lines a little.
    let area = rect(r.x - 6, r.y - 6, r.w as i32 + 12, r.h as i32 + 12).intersect(&rect(0, 0, c.width as i32, c.height as i32));
    let w = c.width as usize;
    let rows = || (area.y.max(0)..area.bottom()).map(move |y| y as usize * w + area.x as usize);
    let was: Vec<u8> = rows().flat_map(|o| c.pixels[o..o + area.w as usize].to_vec()).collect();
    let h = t.draw(c, s, style, r, align, lines) as i32;
    let ink = style.color as i32;
    let mut i = 0;
    for o in rows() {
        for p in &mut c.pixels[o..o + area.w as usize] {
            let old = was[i];
            i += 1;
            if *p != old {
                // Thin strokes are kept: a little less than half of a dot is a dot.
                *p = if (*p as i32 - old as i32).abs() * 9 >= (ink - old as i32).abs() * 4 { style.color } else { old };
            }
        }
    }
    h
}

/// A frame of `t` dots around `r`, inside it.
pub fn frame(c: &mut Canvas, r: Rect, t: i32, grey: u8) {
    let (w, h) = (r.w as i32, r.h as i32);
    c.fill_rect(rect(r.x, r.y, w, t), grey);
    c.fill_rect(rect(r.x, r.y + h - t, w, t), grey);
    c.fill_rect(rect(r.x, r.y, t, h), grey);
    c.fill_rect(rect(r.x + w - t, r.y, t, h), grey);
}

/// Pixel art given as rows (`#` black, `o` white, `+` grey, anything else see-through),
/// each pixel `s` dots, mirrored across or down.
fn stamp(c: &mut Canvas, art: &[&str], x: i32, y: i32, s: i32, fx: bool, fy: bool) {
    let h = art.len() as i32;
    for (j, row) in art.iter().enumerate() {
        let w = row.len() as i32;
        for (i, ch) in row.bytes().enumerate() {
            let v = match ch {
                b'#' => 0,
                b'o' => 255,
                b'+' => 153,
                _ => continue,
            };
            let (i, j) = (if fx { w - 1 - i as i32 } else { i as i32 }, if fy { h - 1 - j as i32 } else { j as i32 });
            c.fill_rect(rect(x + i * s, y + j * s, s, s), v);
        }
    }
}

/// The corner of a page: a knot, with a tendril along each side.
const CORNER: [&str; 13] = [
    ".######......",
    "#oooooo#.....",
    "#o####o####..",
    "#o#oo#o#ooo#.",
    "#o#oo#o#o#o#.",
    "#o####o#o##..",
    "#ooooooo#....",
    ".#o####o#....",
    ".#o#ooo#.....",
    ".#o#o##......",
    ".#oo#........",
    "..##.........",
    ".............",
];
/// The same for small windows: a stud.
const STUD: [&str; 7] = ["...#...", "..#o#..", ".#ooo#.", "#oo#oo#", ".#ooo#.", "..#o#..", "...#..."];
/// The middle of a rule.
const GEM: [&str; 9] = ["....#....", "...###...", "..##o##..", ".##ooo##.", "##oo+oo##", ".##ooo##.", "..##o##..", "...###...", "....#...."];
const LEAF: [&str; 7] = [".......##...", "....###oo#..", "..##ooo+o#..", "##oo++++oo##", "..##ooo+o#..", "....###oo#..", ".......##..."];

/// The window everything is said in: a heavy edge, a thin line inside it, a knot in each
/// corner and a shadow under it.
pub fn window(c: &mut Canvas, r: Rect) {
    let (w, h) = (r.w as i32, r.h as i32);
    c.fill_rect(r, 0);
    c.fill_rect(rect(r.x + 3, r.y + 3, w - 6, h - 6), 255);
    if h < 100 {
        frame(c, rect(r.x + 6, r.y + 6, w - 12, h - 12), 1, 0);
        for (x, y) in [(r.x, r.y), (r.x + w - 14, r.y), (r.x, r.y + h - 14), (r.x + w - 14, r.y + h - 14)] {
            stamp(c, &STUD, x, y, 2, false, false);
        }
        return;
    }
    frame(c, rect(r.x + 7, r.y + 7, w - 14, h - 14), 2, 0);
    corners(c, r, 2);
}

/// A knot in each corner of `r`.
pub fn corners(c: &mut Canvas, r: Rect, s: i32) {
    let (w, h, k) = (r.w as i32, r.h as i32, 13 * s);
    for (fx, fy) in [(false, false), (true, false), (false, true), (true, true)] {
        let (x, y) = (if fx { r.x + w - k } else { r.x }, if fy { r.y + h - k } else { r.y });
        // The edge gives way to the knot.
        stamp(c, &CORNER, x, y, s, fx, fy);
    }
}

/// A rule across the page: two lines that taper, leaves, and a stone in the middle.
pub fn rule(c: &mut Canvas, x: i32, y: i32, w: i32) {
    let mid = x + w / 2;
    c.fill_rect(rect(x + 16, y - 1, w - 32, 3), 0);
    c.fill_rect(rect(x + 48, y - 5, w - 96, 1), 0);
    c.fill_rect(rect(x + 48, y + 5, w - 96, 1), 0);
    c.fill_rect(rect(mid - 48, y - 9, 96, 19), 255);
    stamp(c, &LEAF, mid - 44, y - 7, 2, true, false);
    stamp(c, &LEAF, mid + 20, y - 7, 2, false, false);
    stamp(c, &GEM, mid - 13, y - 13, 3, false, false);
    stamp(c, &STUD, x + 6, y - 7, 2, false, false);
    stamp(c, &STUD, x + w - 20, y - 7, 2, false, false);
}

/// A box with its corners cut, as rows and buttons have: `lift` dots of shadow under it.
pub fn plate(c: &mut Canvas, r: Rect, fill: u8, lift: i32) {
    let (w, h) = (r.w as i32, r.h as i32 - lift);
    for k in 0..lift {
        c.fill_rect(rect(r.x + 4 + k, r.y + h + k, w - 6, 1), 0);
        c.fill_rect(rect(r.x + w - 2 + k.min(1), r.y + 6 + k, 1, h - 6), 0);
    }
    c.fill_rect(rect(r.x + 6, r.y, w - 12, h), 0);
    c.fill_rect(rect(r.x + 3, r.y + 3, w - 6, h - 6), 0);
    c.fill_rect(rect(r.x, r.y + 6, w, h - 12), 0);
    c.fill_rect(rect(r.x + 6, r.y + 2, w - 12, h - 4), fill);
    c.fill_rect(rect(r.x + 5, r.y + 5, w - 10, h - 10), fill);
    c.fill_rect(rect(r.x + 2, r.y + 6, w - 4, h - 12), fill);
}

/// A button: a raised plate with a word on it, and a picture before the word; black when
/// `on`, and only an outline of dots when it cannot be pressed. Where its picture belongs is
/// returned; when `on` it is left out, for the stage to draw it alive.
pub fn button(c: &mut Canvas, t: &mut Text, r: Rect, icon: Option<&Sprite>, label: &str, on: bool, dim: bool) -> (i32, i32) {
    let lift = if on || dim { 0 } else { 4 };
    plate(c, r, if on { 0 } else { 255 }, lift);
    let h = r.h as i32 - lift;
    if on {
        frame(c, rect(r.x + 7, r.y + 7, r.w as i32 - 14, h - 14), 1, 255);
    }
    let style = if dim { UI.color(0) } else { UI_B.color(if on { 255 } else { 0 }) };
    let (tw, th) = t.measure(label, &style, Some(r.w), Some(1));
    let iw = if icon.is_some() { 40 } else { 0 };
    let x = r.x + (r.w as i32 - tw as i32 - iw) / 2;
    let at = (x, r.y + (h - 32) / 2);
    if let Some(i) = icon.filter(|_| !on) {
        blit(c, i, at.0, at.1, 2, Blit::default());
    }
    letters(c, t, label, &style, rect(x + iw, r.y + (h - th as i32) / 2, tw as i32 + 8, th as i32 + 4), Align::Left, Some(1));
    if dim {
        // Worn away: every other dot.
        for y in r.y..r.bottom() {
            for x in r.x..r.right() {
                if (x + y) % 2 == 0 {
                    c.fill_rect(rect(x, y, 1, 1), 255);
                }
            }
        }
    }
    at
}

/// How many columns of a bar `w` wide are full.
pub fn bar_full(w: i32, num: i32, den: i32) -> i32 {
    let full = ((w - 6) as i64 * num.clamp(0, den.max(1)) as i64 / den.max(1) as i64) as i32;
    3 + if num > 0 { full.clamp(2, w - 6) } else { 0 }
}

/// A bar that is `num` of `den` full, with a notch at every quarter.
pub fn bar(c: &mut Canvas, r: Rect, num: i32, den: i32, grey: u8) {
    let (w, h) = (r.w as i32, r.h as i32);
    c.fill_rect(rect(r.x + 2, r.y, w - 4, h), 0);
    c.fill_rect(rect(r.x, r.y + 2, w, h - 4), 0);
    c.fill_rect(rect(r.x + 2, r.y + 2, w - 4, h - 4), 255);
    let full = ((w - 6) as i64 * num.max(0) as i64 / den.max(1) as i64) as i32;
    let full = if num > 0 { full.clamp(2, w - 6) } else { 0 };
    c.fill_rect(rect(r.x + 3, r.y + 3, full, h - 6), grey);
    for q in 1..4 {
        let x = r.x + w * q / 4;
        c.fill_rect(rect(x, r.y + 2, 1, h - 4), if x < r.x + 3 + full { 255 } else { 0 });
    }
}

pub fn text(c: &mut Canvas, t: &mut Text, s: &str, style: &TextStyle, x: i32, y: i32, w: i32) -> i32 {
    letters(c, t, s, style, rect(x, y, w, 2000), Align::Left, None)
}
pub fn text_in(c: &mut Canvas, t: &mut Text, s: &str, style: &TextStyle, r: Rect, align: Align, lines: Option<usize>) -> i32 {
    #[cfg(test)]
    cut::look(t, s, style, r, lines);
    letters(c, t, s, style, r, align, lines)
}

/// For tests: what was written where there was no room for all of it.
#[cfg(test)]
pub mod cut {
    use super::*;
    thread_local! {
        /// `None`: nobody asks.
        pub static SEEN: std::cell::RefCell<Option<std::collections::BTreeSet<String>>> = const { std::cell::RefCell::new(None) };
    }
    pub fn look(t: &mut Text, s: &str, style: &TextStyle, r: Rect, lines: Option<usize>) {
        SEEN.with(|seen| {
            if let Some(seen) = &mut *seen.borrow_mut() {
                let (_, h, n) = t.measure_lines(s, style, Some(r.w), None);
                if lines.map_or(h as i32 > r.h as i32 + 8, |l| n > l) {
                    seen.insert(format!("{s} ({}x{}, {n} lines of {lines:?})", r.w, r.h));
                }
            }
        });
    }
}

/// What the story is told in.
pub const STORY: TextStyle = TextStyle::new(Family::Serif, 13.0, 500, 1.32);
pub const STORY_I: TextStyle = TextStyle::new(Family::Serif, 13.0, 500, 1.32).italic();
pub const NAME: TextStyle = TextStyle::new(Family::Serif, 12.5, 700, 1.2);
pub const BIG: TextStyle = TextStyle::new(Family::Serif, 26.0, 700, 1.1);
pub const HEAD: TextStyle = TextStyle::new(Family::Serif, 17.0, 600, 1.15);
pub const UI: TextStyle = TextStyle::new(Family::Sans, 11.0, 500, 1.2);
pub const UI_B: TextStyle = TextStyle::new(Family::Sans, 11.5, 700, 1.2);
pub const SMALL: TextStyle = TextStyle::new(Family::Sans, 9.0, 600, 1.2);
pub const NUM: TextStyle = TextStyle::new(Family::Sans, 10.0, 700, 1.1);
