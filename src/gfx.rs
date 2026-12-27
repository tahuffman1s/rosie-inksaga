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

#[derive(Default)]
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
                    (Some(name), Some(sw), Some(sh)) if sw > 0 && sh > 0 && sw <= 128 && sh <= 128 => {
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
    pub fn has(&self, name: &str) -> bool {
        self.map.contains_key(name)
    }
    pub fn names(&self) -> Vec<&String> {
        let mut v: Vec<&String> = self.map.keys().collect();
        v.sort();
        v
    }
}

#[derive(Clone, Copy, Default)]
pub struct Blit {
    pub mirror: bool,
    /// Black for white (the Verso).
    pub invert: bool,
    /// Drawn pale: a ghost, a thing half erased.
    pub pale: bool,
    /// Drawn as a black shape.
    pub shade: bool,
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
            let mut v = p * 17;
            if f.shade {
                v = 0;
            }
            if f.pale {
                v = (136 + (v as u16 / 34) * 17).min(255) as u8;
            }
            if f.invert {
                v = 255 - v;
            }
            let x0 = x + sx * scale;
            if x0 >= cw || x0 + scale <= 0 {
                continue;
            }
            for yy in y0.max(0)..(y0 + scale).min(ch) {
                let row = (yy * cw) as usize;
                for xx in x0.max(0)..(x0 + scale).min(cw) {
                    c.pixels[row + xx as usize] = v;
                }
            }
        }
    }
}

pub fn rect(x: i32, y: i32, w: i32, h: i32) -> Rect {
    Rect::new(x, y, w.max(0) as u32, h.max(0) as u32)
}

/// The window everything is said in: white, a black edge, a thin line inside it.
pub fn window(c: &mut Canvas, r: Rect) {
    c.fill_rect(r, 0);
    c.fill_rect(rect(r.x + 3, r.y + 3, r.w as i32 - 6, r.h as i32 - 6), 255);
    let (x, y, w, h) = (r.x + 6, r.y + 6, r.w as i32 - 12, r.h as i32 - 12);
    c.fill_rect(rect(x, y, w, 1), 0);
    c.fill_rect(rect(x, y + h - 1, w, 1), 0);
    c.fill_rect(rect(x, y, 1, h), 0);
    c.fill_rect(rect(x + w - 1, y, 1, h), 0);
}

/// A button: a window with a word in the middle; black on white, or the reverse when `on`.
pub fn button(c: &mut Canvas, t: &mut Text, r: Rect, label: &str, on: bool, dim: bool) {
    c.fill_rect(r, 0);
    let inner = rect(r.x + 2, r.y + 2, r.w as i32 - 4, r.h as i32 - 4);
    c.fill_rect(inner, if on { 0 } else { 255 });
    let ink = if on { 255 } else if dim { 153 } else { 0 };
    let style = UI_B.color(ink);
    let (_, h) = t.measure(label, &style, Some(r.w), Some(1));
    t.draw(c, label, &style, rect(r.x, r.y + (r.h as i32 - h as i32) / 2, r.w as i32, h as i32 + 4), Align::Center, Some(1));
}

/// A bar that is `num` of `den` full.
pub fn bar(c: &mut Canvas, r: Rect, num: i32, den: i32, grey: u8) {
    c.fill_rect(r, 0);
    c.fill_rect(rect(r.x + 1, r.y + 1, r.w as i32 - 2, r.h as i32 - 2), 255);
    let w = ((r.w as i32 - 4) as i64 * num.max(0) as i64 / den.max(1) as i64) as i32;
    c.fill_rect(rect(r.x + 2, r.y + 2, w.min(r.w as i32 - 4), r.h as i32 - 4), grey);
}

pub fn text(c: &mut Canvas, t: &mut Text, s: &str, style: &TextStyle, x: i32, y: i32, w: i32) -> i32 {
    t.draw(c, s, style, rect(x, y, w, 2000), Align::Left, None) as i32
}
pub fn text_in(c: &mut Canvas, t: &mut Text, s: &str, style: &TextStyle, r: Rect, align: Align, lines: Option<usize>) -> i32 {
    t.draw(c, s, style, r, align, lines) as i32
}

/// What the story is told in.
pub const STORY: TextStyle = TextStyle::new(Family::Serif, 13.0, 400, 1.32);
pub const STORY_I: TextStyle = TextStyle::new(Family::Serif, 13.0, 400, 1.32).italic();
pub const NAME: TextStyle = TextStyle::new(Family::Serif, 12.5, 700, 1.2);
pub const BIG: TextStyle = TextStyle::new(Family::Serif, 26.0, 700, 1.1);
pub const HEAD: TextStyle = TextStyle::new(Family::Serif, 17.0, 600, 1.15);
pub const UI: TextStyle = TextStyle::new(Family::Sans, 11.0, 500, 1.2);
pub const UI_B: TextStyle = TextStyle::new(Family::Sans, 11.5, 700, 1.2);
pub const SMALL: TextStyle = TextStyle::new(Family::Sans, 9.0, 500, 1.2);
pub const NUM: TextStyle = TextStyle::new(Family::Sans, 10.0, 700, 1.1);
