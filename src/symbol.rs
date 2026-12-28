//! The symbols of the spells. Every spell has one of its own: the sign of its school, with
//! a flourish before and one after it that no other spell of the school has in that order.
//! It is drawn in one go, and how near the finger kept to it says how good the spell is.

use crate::glyph::{resample, Pt};
use std::f32::consts::PI;

/// Points along a symbol.
pub const N: usize = 72;

fn arc(cx: f32, cy: f32, r: f32, from: f32, to: f32, n: usize) -> Vec<Pt> {
    (0..=n).map(|i| from + (to - from) * i as f32 / n as f32).map(|a| (cx + r * a.cos(), cy + r * a.sin())).collect()
}

/// The sign of a school, larger or richer with the tier, within 0..1.
fn sign(school: &str, tier: i32) -> Vec<Pt> {
    let t = tier.clamp(1, 3);
    match school {
        // A flame.
        "ember" => {
            let mut p = vec![(0.1, 0.9), (0.28, 0.45), (0.4, 0.62), (0.5, 0.05)];
            if t > 1 {
                p.extend([(0.58, 0.4), (0.68, 0.22)]);
            }
            p.extend([(0.72, 0.6), (0.9, 0.9)]);
            if t > 2 {
                p.extend([(0.5, 0.7), (0.32, 0.92)]);
            }
            p
        }
        // A star of ice: strokes through one middle.
        "rime" => {
            let mut p = vec![(0.5, 0.0), (0.5, 1.0), (0.5, 0.5), (0.08, 0.25), (0.92, 0.75)];
            if t > 1 {
                p.extend([(0.5, 0.5), (0.92, 0.25)]);
            }
            if t > 2 {
                p.push((0.08, 0.75));
            }
            p
        }
        // Lightning.
        "storm" => {
            let n = 2 + t;
            (0..=n * 2).map(|i| (if i % 2 == 0 { 0.15 } else { 0.85 }, i as f32 / (n * 2) as f32)).collect()
        }
        // Stones laid on each other.
        "stone" => {
            let mut p = vec![(0.0, 1.0), (0.0, 0.45), (1.0, 0.45), (1.0, 1.0), (0.0, 1.0)];
            if t > 1 {
                p.extend([(0.0, 0.45), (0.2, 0.45), (0.2, 0.0), (0.8, 0.0), (0.8, 0.45)]);
            }
            if t > 2 {
                p.extend([(0.5, 0.45), (0.5, 1.0)]);
            }
            p
        }
        // A leaf and its stalk.
        "leaf" => {
            let mut p = arc(0.62, 0.42, 0.42, PI * 0.75, PI * 1.5, 10);
            p.extend(arc(0.5, 0.42, 0.42, -PI * 0.35, PI * 0.5, 10));
            p.extend([(0.33, 0.72), (0.7, 0.2)]);
            if t > 1 {
                p.extend([(0.5, 0.48), (0.75, 0.55)]);
            }
            if t > 2 {
                p.extend([(0.5, 0.48), (0.36, 0.3)]);
            }
            p
        }
        // A sun over the edge of the world.
        "dawn" => {
            let mut p = vec![(0.0, 0.8), (0.2, 0.8)];
            p.extend(arc(0.5, 0.8, 0.3, PI, 2.0 * PI, 12));
            p.push((1.0, 0.8));
            if t > 1 {
                p.extend([(0.5, 0.8), (0.5, 0.05)]);
            }
            if t > 2 {
                p.extend([(0.5, 0.3), (0.15, 0.2), (0.5, 0.3), (0.85, 0.2)]);
            }
            p
        }
        // Night, turning inwards.
        "dusk" => {
            let turns = 1.0 + t as f32 * 0.5;
            (0..=40).map(|i| i as f32 / 40.0).map(|k| (k, k * turns * 2.0 * PI)).map(|(k, a)| (0.5 + (0.5 - 0.42 * k) * a.cos(), 0.5 + (0.5 - 0.42 * k) * a.sin())).collect()
        }
        // What was written, crossed out.
        "blank" => {
            let mut p: Vec<Pt> = (0..=32).map(|i| i as f32 / 32.0 * 2.0 * PI).map(|a| (0.5 + 0.5 * a.sin(), 0.5 + 0.28 * (2.0 * a).sin())).collect();
            if t > 1 {
                p.extend([(0.5, 0.0), (0.5, 1.0)]);
            }
            if t > 2 {
                p.extend([(0.1, 0.9), (0.9, 0.1)]);
            }
            p
        }
        _ => vec![(0.0, 0.5), (1.0, 0.5), (0.65, 0.15), (1.0, 0.5), (0.65, 0.85)],
    }
}

const FLOURISHES: usize = 7;

/// A small figure from 0,0 outwards to the right.
fn flourish(k: usize) -> Vec<Pt> {
    match k % FLOURISHES {
        0 => vec![(0.0, 0.0), (1.0, 0.0)],
        1 => vec![(0.0, 0.0), (0.5, 0.0), (0.5, 0.9)],
        2 => (0..=14).map(|i| i as f32 / 14.0).map(|t| (0.5 + 0.45 * (PI + t * 2.0 * PI).cos(), 0.45 * (PI + t * 2.0 * PI).sin())).collect(),
        3 => vec![(0.0, 0.0), (0.5, 0.0), (0.5, -0.9)],
        4 => vec![(0.0, 0.0), (0.35, 0.6), (0.7, -0.6), (1.0, 0.1)],
        5 => (0..=12).map(|i| i as f32 / 12.0).map(|t| (t, 0.55 * (t * PI).sin())).collect(),
        _ => vec![(0.0, 0.0), (0.9, 0.0), (0.45, -0.55), (0.45, 0.55)],
    }
}

/// The symbol of the `k`-th spell among those of its school and tier: within 0..1, `N` points.
pub fn symbol(school: &str, tier: i32, k: usize) -> Vec<Pt> {
    // The sign the other way round for every other one, and on its head for every other two.
    let turn = |(x, y): Pt| (if k % 2 == 1 { 1.0 - x } else { x }, if k % 4 >= 2 { 1.0 - y } else { y });
    let core: Vec<Pt> = sign(school, tier).into_iter().map(turn).map(|(x, y)| (0.2 + x * 0.6, 0.2 + y * 0.6)).collect();
    // Pairs of flourishes, so that the first few differ in both.
    let (a, b) = (k % FLOURISHES, (k / FLOURISHES + k * 2 + 1) % FLOURISHES);
    let (first, last) = (core[0], core[core.len() - 1]);
    let put = |f: Vec<Pt>, at: Pt| -> Vec<Pt> {
        // Away from the middle, to the side that has room.
        let sx = if at.0 < 0.5 { -1.0 } else { 1.0 };
        let sy = if at.1 < 0.5 { -1.0 } else { 1.0 };
        f.into_iter().map(|(x, y)| (at.0 + sx * x * 0.27, at.1 + sy * y * 0.25)).collect()
    };
    let mut p: Vec<Pt> = put(flourish(a), first);
    p.reverse();
    p.extend(core);
    p.extend(put(flourish(b), last));
    // As large as the sheet allows.
    let (mut x0, mut y0, mut x1, mut y1) = (f32::MAX, f32::MAX, f32::MIN, f32::MIN);
    for &(x, y) in &p {
        (x0, y0, x1, y1) = (x0.min(x), y0.min(y), x1.max(x), y1.max(y));
    }
    // (What is flat is made a little taller, up to half again.)
    let (w, h) = ((x1 - x0).max(0.01), (y1 - y0).max(0.01));
    let k = 0.96 / w.max(h);
    let (kx, ky) = ((0.96 / w).min(k * 1.5), (0.96 / h).min(k * 1.5));
    let p: Vec<Pt> = p.into_iter().map(|(x, y)| (0.5 + (x - (x0 + x1) / 2.0) * kx, 0.5 + (y - (y0 + y1) / 2.0) * ky)).collect();
    resample(&p, N)
}

/// How far a point is from a line of points.
fn far(p: Pt, to: &[Pt]) -> f32 {
    to.windows(2)
        .map(|w| {
            let (dx, dy) = (w[1].0 - w[0].0, w[1].1 - w[0].1);
            let t = (((p.0 - w[0].0) * dx + (p.1 - w[0].1) * dy) / (dx * dx + dy * dy).max(1e-9)).clamp(0.0, 1.0);
            ((p.0 - w[0].0 - t * dx).powi(2) + (p.1 - w[0].1 - t * dy).powi(2)).sqrt()
        })
        .fold(f32::MAX, f32::min)
}

/// The first one that is learned: one stroke up and one down, like a roof.
pub fn kindle() -> Vec<Pt> {
    resample(&[(0.04, 0.9), (0.5, 0.06), (0.96, 0.9)], N)
}

/// How near what was drawn is to the symbol (0..100), both within 0..1: all of it has to be
/// there, and nothing that is not of it.
pub fn score(drawn: &[Vec<Pt>], symbol: &[Pt]) -> i32 {
    let drawn: Vec<Vec<Pt>> = drawn.iter().filter(|s| s.len() > 1).map(|s| resample(s, 120)).collect();
    let ink: Vec<Pt> = drawn.iter().flatten().copied().collect();
    if ink.len() < 8 {
        return 0;
    }
    // Within two hundredths it is on the line; at eight it is off.
    let near = |d: f32| (1.0 - (d - 0.02) / 0.06).clamp(0.0, 1.0);
    let there = symbol.iter().map(|p| near(drawn.iter().map(|s| far(*p, s)).fold(f32::MAX, f32::min))).sum::<f32>() / symbol.len() as f32;
    let clean = ink.iter().map(|p| near(far(*p, symbol))).sum::<f32>() / ink.len() as f32;
    (100.0 * there * (0.4 + 0.6 * clean)).round() as i32
}

/// Drawn from memory anywhere, at any size: how near a stroke is to a symbol (0..100).
pub fn likeness(stroke: &[(i32, i32)], symbol: &[Pt]) -> i32 {
    let unit = |p: &[Pt]| -> Vec<Pt> {
        let (mut x0, mut y0, mut x1, mut y1) = (f32::MAX, f32::MAX, f32::MIN, f32::MIN);
        for &(x, y) in p {
            (x0, y0, x1, y1) = (x0.min(x), y0.min(y), x1.max(x), y1.max(y));
        }
        let s = (x1 - x0).max(y1 - y0).max(1e-3);
        p.iter().map(|&(x, y)| ((x - (x0 + x1) / 2.0) / s + 0.5, (y - (y0 + y1) / 2.0) / s + 0.5)).collect()
    };
    let p: Vec<Pt> = stroke.iter().map(|&(x, y)| (x as f32, y as f32)).collect();
    if p.len() < 6 {
        return 0;
    }
    score(&[unit(&p)], &unit(symbol))
}

/// What a spell is worth that was drawn so well, in per cent. 0: it was not drawn (a
/// monster's, or drawing is switched off).
pub fn worth(fair: i32) -> i32 {
    if fair <= 0 {
        100
    } else {
        40 + fair * 11 / 10
    }
}

/// Under this a symbol breaks, and the spell turns on who drew it.
pub const BOTCHED: i32 = 34;

#[cfg(test)]
mod tests {
    use super::*;

    #[test]
    fn tracing_is_judged() {
        let s = symbol("leaf", 1, 0);
        assert_eq!(score(&[s.clone()], &s), 100);
        // A hand that shakes a little, one that shakes much, half of it, and a scribble.
        let shaky = |by: f32| vec![s.iter().enumerate().map(|(i, p)| (p.0 + by * (i as f32 * 1.9).sin(), p.1 + by * (i as f32 * 2.7).cos())).collect::<Vec<_>>()];
        let (a, b) = (score(&shaky(0.025), &s), score(&shaky(0.09), &s));
        assert!(a > 85 && b < a - 20, "{a} {b}");
        assert!(score(&[s[..N / 2].to_vec()], &s) < 70);
        let scribble: Vec<Pt> = (0..40).map(|i| (0.5 + 0.5 * (i as f32 * 2.3).sin(), 0.5 + 0.5 * (i as f32 * 1.7).cos())).collect();
        assert!(score(&[scribble], &s) < BOTCHED + 22);
        assert_eq!(score(&[], &s), 0);
    }
}
