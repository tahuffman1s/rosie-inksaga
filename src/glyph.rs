//! Reading a stroke of the finger as a glyph.
//!
//! A stroke is resampled to a fixed number of points, moved to its centre and scaled to
//! a unit box (keeping its proportions), then held against each glyph's model, forwards
//! and backwards, and for closed shapes from every starting point. The nearest model
//! wins; how near says how fair the hand was.

use std::f32::consts::PI;

const N: usize = 32;

pub type Pt = (f32, f32);

/// The model of a glyph: its corners, in a box from 0,0 (top left) to 1,1.
pub fn model(name: &str) -> Vec<Pt> {
    let ring = |n: usize, turns: f32, r0: f32, r1: f32, start: f32| -> Vec<Pt> {
        (0..=n)
            .map(|i| {
                let t = i as f32 / n as f32;
                let a = start + t * turns * 2.0 * PI;
                let r = r0 + (r1 - r0) * t;
                (0.5 + r * a.cos(), 0.5 + r * a.sin())
            })
            .collect()
    };
    match name {
        "line" => vec![(0.0, 0.5), (1.0, 0.5)],
        "caret" => vec![(0.0, 1.0), (0.5, 0.0), (1.0, 1.0)],
        "vee" => vec![(0.0, 0.0), (0.5, 1.0), (1.0, 0.0)],
        "zig" => vec![(0.0, 0.0), (1.0, 0.0), (0.0, 1.0), (1.0, 1.0)],
        // A lintel on two posts: the stone glyph.
        "square" => vec![(0.0, 1.0), (0.0, 0.0), (1.0, 0.0), (1.0, 1.0)],
        "circle" => ring(24, 1.0, 0.5, 0.5, -PI / 2.0),
        "triangle" => vec![(0.5, 0.0), (1.0, 1.0), (0.0, 1.0), (0.5, 0.0)],
        "spiral" => ring(40, 2.25, 0.06, 0.5, 0.0),
        "wave" => (0..=24).map(|i| (i as f32 / 24.0, 0.5 - 0.22 * (i as f32 / 24.0 * 3.0 * PI).sin())).collect(),
        "check" => vec![(0.0, 0.55), (0.35, 1.0), (1.0, 0.0)],
        "arrow" => vec![(0.0, 0.0), (1.0, 0.5), (0.0, 1.0)],
        "ell" => vec![(0.0, 0.0), (0.0, 1.0), (1.0, 1.0)],
        "loop" => vec![(0.0, 0.75), (0.45, 0.7), (0.8, 0.35), (0.6, 0.0), (0.35, 0.3), (0.55, 0.75), (1.0, 1.0)],
        "eight" => (0..=32)
            .map(|i| {
                let a = i as f32 / 32.0 * 2.0 * PI;
                (0.5 + 0.5 * a.sin(), 0.5 + 0.3 * (2.0 * a).sin())
            })
            .collect(),
        "star" => {
            let p = |k: usize| {
                let a = -PI / 2.0 + k as f32 * 2.0 * PI / 5.0;
                (0.5 + 0.5 * a.cos(), 0.5 + 0.5 * a.sin())
            };
            vec![p(0), p(2), p(4), p(1), p(3), p(0)]
        }
        "hook" => vec![(0.7, 0.0), (0.7, 0.7), (0.55, 0.95), (0.3, 1.0), (0.1, 0.85), (0.0, 0.6)],
        _ => Vec::new(),
    }
}

fn closed(name: &str) -> bool {
    matches!(name, "circle" | "triangle" | "eight" | "star")
}

fn length(p: &[Pt]) -> f32 {
    p.windows(2).map(|w| ((w[1].0 - w[0].0).powi(2) + (w[1].1 - w[0].1).powi(2)).sqrt()).sum()
}

/// `n` points evenly along the stroke.
pub fn resample(p: &[Pt], n: usize) -> Vec<Pt> {
    let total = length(p);
    if p.len() < 2 || total <= 0.0 {
        return vec![p.first().copied().unwrap_or((0.0, 0.0)); n];
    }
    let step = total / (n - 1) as f32;
    let mut out = vec![p[0]];
    let mut acc = 0.0;
    let mut prev = p[0];
    let mut i = 1;
    while i < p.len() && out.len() < n {
        let d = ((p[i].0 - prev.0).powi(2) + (p[i].1 - prev.1).powi(2)).sqrt();
        if acc + d >= step && d > 0.0 {
            let t = (step - acc) / d;
            let q = (prev.0 + t * (p[i].0 - prev.0), prev.1 + t * (p[i].1 - prev.1));
            out.push(q);
            prev = q;
            acc = 0.0;
        } else {
            acc += d;
            prev = p[i];
            i += 1;
        }
    }
    while out.len() < n {
        out.push(*p.last().unwrap());
    }
    out
}

/// Centre on the middle of the box and scale the longer side to 1.
fn normal(p: &[Pt]) -> Vec<Pt> {
    let (mut x0, mut y0, mut x1, mut y1) = (f32::MAX, f32::MAX, f32::MIN, f32::MIN);
    for &(x, y) in p {
        x0 = x0.min(x);
        y0 = y0.min(y);
        x1 = x1.max(x);
        y1 = y1.max(y);
    }
    let s = (x1 - x0).max(y1 - y0).max(1e-3);
    let (cx, cy) = ((x0 + x1) / 2.0, (y0 + y1) / 2.0);
    p.iter().map(|&(x, y)| ((x - cx) / s, (y - cy) / s)).collect()
}

fn dist(a: &[Pt], b: &[Pt]) -> f32 {
    a.iter().zip(b).map(|(p, q)| ((p.0 - q.0).powi(2) + (p.1 - q.1).powi(2)).sqrt()).sum::<f32>() / a.len() as f32
}

#[derive(Clone, Debug, PartialEq)]
pub struct Read {
    pub glyph: String,
    /// How fair the hand: 0..100.
    pub fair: i32,
    /// The stroke's box on the screen and its middle.
    pub size: f32,
    pub centre: Pt,
    pub ends: (Pt, Pt),
}

/// Read a stroke as one of `among` (glyph names). `None`: too short to be anything, or
/// like none of them.
pub fn read(stroke: &[(i32, i32)], among: &[&str]) -> Option<Read> {
    let p: Vec<Pt> = stroke.iter().map(|&(x, y)| (x as f32, y as f32)).collect();
    if p.len() < 2 {
        return None;
    }
    let (mut x0, mut y0, mut x1, mut y1) = (f32::MAX, f32::MAX, f32::MIN, f32::MIN);
    for &(x, y) in &p {
        x0 = x0.min(x);
        y0 = y0.min(y);
        x1 = x1.max(x);
        y1 = y1.max(y);
    }
    let size = (x1 - x0).max(y1 - y0);
    if size < 40.0 {
        return None;
    }
    let ends = (p[0], *p.last().unwrap());
    let centre = ((x0 + x1) / 2.0, (y0 + y1) / 2.0);
    // A straight stroke in any direction is a line.
    let chord = ((ends.1 .0 - ends.0 .0).powi(2) + (ends.1 .1 - ends.0 .1).powi(2)).sqrt();
    // How far the stroke strays from the straight way between its ends.
    let stray = p.iter().map(|&(x, y)| ((ends.1 .0 - ends.0 .0) * (ends.0 .1 - y) - (ends.0 .0 - x) * (ends.1 .1 - ends.0 .1)).abs() / chord.max(1.0)).fold(0.0, f32::max);
    if among.contains(&"line") && chord > size * 0.9 && stray / chord < 0.09 {
        let fair = (100.0 - stray / chord * 700.0).clamp(40.0, 100.0) as i32;
        return Some(Read { glyph: "line".into(), fair, size, centre, ends });
    }
    let cand = normal(&resample(&p, N));
    let mut best: Option<(f32, &str)> = None;
    for &name in among {
        if name == "line" {
            continue;
        }
        let m = model(name);
        if m.is_empty() {
            continue;
        }
        let m = normal(&resample(&m, N));
        let mut d = dist(&cand, &m);
        let rev: Vec<Pt> = cand.iter().rev().copied().collect();
        d = d.min(dist(&rev, &m));
        if closed(name) {
            for shift in (0..N).step_by(2) {
                for c in [&cand, &rev] {
                    let mut r = c[..N - 1].to_vec();
                    r.rotate_left(shift % (N - 1));
                    r.push(r[0]);
                    d = d.min(dist(&r, &m));
                }
            }
        }
        if best.is_none_or(|(bd, _)| d < bd) {
            best = Some((d, name));
        }
    }
    let (d, name) = best?;
    if d > 0.24 {
        return None;
    }
    let fair = ((1.0 - (d - 0.04) / 0.2) * 100.0).clamp(0.0, 100.0) as i32;
    Some(Read { glyph: name.to_string(), fair, size, centre, ends })
}

/// Is the stroke a scribble (a rubbing): much longer than the box it stays in?
pub fn is_rubbing(stroke: &[(i32, i32)]) -> bool {
    let p: Vec<Pt> = stroke.iter().map(|&(x, y)| (x as f32, y as f32)).collect();
    if p.len() < 6 {
        return false;
    }
    let (mut x0, mut y0, mut x1, mut y1) = (f32::MAX, f32::MAX, f32::MIN, f32::MIN);
    for &(x, y) in &p {
        x0 = x0.min(x);
        y0 = y0.min(y);
        x1 = x1.max(x);
        y1 = y1.max(y);
    }
    let diag = ((x1 - x0).powi(2) + (y1 - y0).powi(2)).sqrt().max(1.0);
    // At least three passes over the same ground.
    let turns = p.windows(3).filter(|w| (w[1].0 - w[0].0) * (w[2].0 - w[1].0) + (w[1].1 - w[0].1) * (w[2].1 - w[1].1) < 0.0).count();
    length(&p) > diag * 2.6 && turns >= 2 && diag > 50.0
}

/// A model as a stroke on the screen, for tests and for showing how a glyph is drawn.
pub fn drawn(name: &str, x: i32, y: i32, size: i32) -> Vec<(i32, i32)> {
    let m = model(name);
    resample(&m, 24).iter().map(|&(px, py)| (x + (px * size as f32) as i32, y + (py * size as f32) as i32)).collect()
}

#[cfg(test)]
mod tests {
    use super::*;
    use crate::db::GLYPHS;

    #[test]
    fn every_glyph_reads_as_itself() {
        for g in GLYPHS {
            let s = drawn(g, 200, 300, 260);
            let r = read(&s, &GLYPHS).unwrap_or_else(|| panic!("{g} is not read"));
            assert_eq!(r.glyph, g, "{g} read as {}", r.glyph);
            assert!(r.fair >= 80, "{g}: fair {}", r.fair);
        }
    }

    #[test]
    fn a_shaky_hand_still_reads() {
        // Every point pushed about, the whole a little squashed, drawn backwards.
        let mut seed = 7u32;
        let mut jitter = || {
            seed = seed.wrapping_mul(1_103_515_245).wrapping_add(12_345);
            ((seed >> 16) % 23) as i32 - 11
        };
        let mut wrong = 0;
        for g in GLYPHS {
            for round in 0..6 {
                let mut s: Vec<(i32, i32)> = drawn(g, 100, 200, 300).iter().map(|&(x, y)| (x + jitter(), 200 + (y - 200) * 8 / 10 + jitter())).collect();
                if round % 2 == 1 {
                    s.reverse();
                }
                match read(&s, &GLYPHS) {
                    Some(r) if r.glyph == g => {}
                    other => {
                        wrong += 1;
                        eprintln!("{g} (round {round}) read as {:?}", other.map(|r| r.glyph));
                    }
                }
            }
        }
        assert!(wrong <= 4, "{wrong} of {} shaky glyphs misread", GLYPHS.len() * 6);
    }

    #[test]
    fn a_slash_is_a_line_and_a_scribble_a_rubbing() {
        let r = read(&[(100, 100), (180, 150), (300, 230)], &GLYPHS).unwrap();
        assert_eq!(r.glyph, "line");
        let scribble: Vec<(i32, i32)> = (0..40).map(|i| (300 + if i % 2 == 0 { 0 } else { 120 }, 400 + i * 2)).collect();
        assert!(is_rubbing(&scribble));
        assert!(!is_rubbing(&drawn("circle", 0, 0, 200)));
        assert!(read(&[(5, 5), (9, 9)], &GLYPHS).is_none());
    }
}
