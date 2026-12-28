//! Every tile from all four sides. The sprites are drawn as seen from the front (facing
//! us, south); here they are turned: what lies on the ground is rotated, what stands is
//! made narrower, mirrored or shown from behind.

use crate::gfx::{Sprite, CLEAR};

/// Which way a tile faces (or, of a path, how it runs), clockwise from us.
#[derive(Clone, Copy, Debug, PartialEq, Eq)]
pub enum Way {
    South,
    West,
    North,
    East,
}
pub const WAYS: [Way; 4] = [Way::South, Way::West, Way::North, Way::East];

/// How a kind of tile turns.
#[derive(Clone, Copy, Debug, PartialEq)]
pub enum Kind {
    /// It lies flat: rotated.
    Flat,
    /// Tufts and pebbles that are drawn upright: mirrored and shifted.
    Tuft,
    /// It is about as deep as it is wide.
    Round,
    /// It has a front and a back, and is this wide from the side.
    Faced(f32),
}

pub fn kind(ch: char) -> Kind {
    match ch {
        '.' | ',' | '"' | '*' | '%' => Kind::Tuft,
        't' | 'y' | 'o' | 'w' | 'u' | 'p' | 'q' | 'z' | '|' | '^' | 'j' | 'l' => Kind::Round,
        's' | 'g' => Kind::Faced(0.35),
        'i' | 'n' => Kind::Faced(0.6),
        'm' => Kind::Faced(0.7),
        'k' | 'c' | 'h' | 'a' | 'x' => Kind::Faced(0.55),
        _ => Kind::Flat,
    }
}

/// The sprite of a tile, turned.
pub fn turned(s: &Sprite, ch: char, way: Way) -> Sprite {
    if way == Way::South {
        return s.clone();
    }
    match kind(ch) {
        Kind::Flat => match way {
            Way::West => quarter(s),
            Way::North => quarter(&quarter(s)),
            _ => quarter(&quarter(&quarter(s))),
        },
        Kind::Tuft => match way {
            Way::West => mirror(s),
            Way::North => shift(s),
            _ => shift(&mirror(s)),
        },
        Kind::Round => match way {
            Way::West => narrow(s, 0.88),
            Way::North => mirror(s),
            _ => mirror(&narrow(s, 0.88)),
        },
        Kind::Faced(f) => match way {
            Way::West => narrow(&plain(s), f),
            Way::North => mirror(&plain(s)),
            _ => mirror(&narrow(&plain(s), f)),
        },
    }
}

fn map(s: &Sprite, f: impl Fn(i32, i32) -> (i32, i32)) -> Sprite {
    let mut px = Vec::with_capacity(s.px.len());
    for y in 0..s.h {
        for x in 0..s.w {
            let (sx, sy) = f(x, y);
            px.push(s.px[(sy * s.w + sx) as usize]);
        }
    }
    Sprite { w: s.w, h: s.h, px }
}

pub fn mirror(s: &Sprite) -> Sprite {
    map(s, |x, y| (s.w - 1 - x, y))
}

fn shift(s: &Sprite) -> Sprite {
    map(s, |x, y| ((x + s.w / 2) % s.w, (y + s.h / 2) % s.h))
}

/// A quarter turn clockwise: what was in front is at the left.
fn quarter(s: &Sprite) -> Sprite {
    if s.w != s.h {
        return s.clone();
    }
    map(s, |x, y| (y, s.h - 1 - x))
}

/// As wide as `f` of it, in the middle.
fn narrow(s: &Sprite, f: f32) -> Sprite {
    let w = ((s.w as f32 * f).round() as i32).clamp(3, s.w);
    let x0 = (s.w - w) / 2;
    let mut out = Sprite { w: s.w, h: s.h, px: vec![CLEAR; s.px.len()] };
    for y in 0..s.h {
        for x in 0..w {
            // Its outermost pixels stay the outline.
            let sx = x * (s.w - 1) / (w - 1);
            out.px[(y * s.w + x0 + x) as usize] = s.px[(y * s.w + sx) as usize];
        }
    }
    out
}

/// The grey there is most of, leaving out the outline.
pub fn common(s: &Sprite) -> u8 {
    let mut n = [0; 16];
    for p in s.px.iter().filter(|p| **p != CLEAR && **p > 3) {
        n[*p as usize & 15] += 1;
    }
    (0..16).max_by_key(|i| n[*i]).unwrap_or(8) as u8
}

/// Without what is on its front: the outline and its shading stay.
fn plain(s: &Sprite) -> Sprite {
    let at = |x: i32, y: i32| if x < 0 || y < 0 || x >= s.w || y >= s.h { CLEAR } else { s.px[(y * s.w + x) as usize] };
    let fill = common(s);
    let mut out = s.clone();
    for y in 0..s.h {
        for x in 0..s.w {
            let deep = (-2..=2).all(|dy| (-2..=2).all(|dx| at(x + dx, y + dy) != CLEAR));
            if deep {
                out.px[(y * s.w + x) as usize] = fill;
            }
        }
    }
    out
}

/// The side of a box with this front: a plain board, a little darker.
pub fn side(front: &Sprite) -> Sprite {
    let fill = common(front).saturating_sub(2).max(3);
    let px = (0..256).map(|i| if i % 16 == 0 || i % 16 == 15 || i / 16 == 0 || i / 16 == 15 { 1 } else if i / 16 == 1 { fill + 2 } else { fill }).map(|p: u8| p.min(15)).collect();
    Sprite { w: 16, h: 16, px }
}

/// The part of it that is not see-through; `skip`: without so many rows at its top.
pub fn crop(s: &Sprite, skip: i32) -> Sprite {
    let on: Vec<(i32, i32)> = (skip..s.h).flat_map(|y| (0..s.w).map(move |x| (x, y))).filter(|(x, y)| s.px[(y * s.w + x) as usize] != CLEAR).collect();
    let (Some(x0), Some(x1), Some(y0), Some(y1)) = (on.iter().map(|p| p.0).min(), on.iter().map(|p| p.0).max(), on.iter().map(|p| p.1).min(), on.iter().map(|p| p.1).max()) else { return s.clone() };
    let px = (y0..=y1).flat_map(|y| (x0..=x1).map(move |x| (x, y))).map(|(x, y)| s.px[(y * s.w + x) as usize]).collect();
    Sprite { w: x1 - x0 + 1, h: y1 - y0 + 1, px }
}

/// Whether it is a full rectangle, so that a box can be made of it.
pub fn boxy(s: &Sprite) -> bool {
    let c = crop(s, 0);
    c.px.iter().filter(|p| **p == CLEAR).count() <= 12
}

/// Whether there are lines right through it (boards, bricks): such must stay in line with
/// the next tile. If so, whether they lie across (`true`) or run away from us.
pub fn grain(s: &Sprite) -> Option<bool> {
    let mean = |v: Vec<u8>| v.iter().filter(|p| **p != CLEAR).map(|p| *p as f32).sum::<f32>() / v.len() as f32;
    let rows: Vec<f32> = (0..s.h).map(|y| mean((0..s.w).map(|x| s.px[(y * s.w + x) as usize]).collect())).collect();
    let cols: Vec<f32> = (0..s.w).map(|x| mean((0..s.h).map(|y| s.px[(y * s.w + x) as usize]).collect())).collect();
    let spread = |v: &[f32]| v.iter().copied().fold(f32::MIN, f32::max) - v.iter().copied().fold(f32::MAX, f32::min);
    let (r, c) = (spread(&rows), spread(&cols));
    (r.max(c) > 1.6).then_some(r >= c)
}

/// Out of focus: each `n` by `n` pixels are one.
pub fn soft(s: &Sprite, n: i32) -> Sprite {
    let mut out = s.clone();
    for y0 in (0..s.h).step_by(n as usize) {
        for x0 in (0..s.w).step_by(n as usize) {
            let cells: Vec<usize> = (y0..(y0 + n).min(s.h)).flat_map(|y| (x0..(x0 + n).min(s.w)).map(move |x| (y * s.w + x) as usize)).collect();
            let on: Vec<u32> = cells.iter().map(|i| s.px[*i]).filter(|p| *p != CLEAR).map(|p| p as u32).collect();
            let v = if on.len() * 2 < cells.len() { CLEAR } else { (on.iter().sum::<u32>() / on.len() as u32) as u8 };
            for i in cells {
                out.px[i] = v;
            }
        }
    }
    out
}

#[cfg(test)]
mod tests {
    use super::*;

    #[test]
    fn four_quarter_turns_are_none() {
        let s = Sprite { w: 16, h: 16, px: (0..256).map(|i| (i * 7 % 16) as u8).collect() };
        let t = quarter(&quarter(&quarter(&quarter(&s))));
        assert_eq!(s.px, t.px);
        // The front edge is at the left after one.
        assert_eq!(quarter(&s).px[0], s.px[15 * 16]);
    }
}
