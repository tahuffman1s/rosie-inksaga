//! Drawing the symbol of a spell. Its outline is there to be followed, but never all of it
//! at once: parts of it fade and others come. There is only so much time.

use super::stage::{Act, Actor};
use super::Game;
use crate::gfx::{self, rect, Sprite, CLEAR};
use crate::glyph::Pt;
use crate::symbol;
use rosie_app::rosie_platform::Rect;
use std::rc::Rc;

/// Into so many pieces the outline is cut, which come and go.
const PIECES: usize = 12;

#[derive(Clone, PartialEq)]
pub(crate) struct Trace {
    pub spell: String,
    /// Where it is drawn: a square.
    pub area: Rect,
    pub strokes: Vec<Vec<(i32, i32)>>,
    pub since: u64,
    pub limit: u64,
    /// So many of the pieces are seen at a time.
    seen: usize,
    /// A symbol that is no spell's.
    own: Option<Vec<Pt>>,
}

impl Trace {
    /// `edge`: by how many levels the one who draws is above those against them.
    pub fn new(g: &Game, spell: &str, area: Rect, edge: i32) -> Trace {
        let skill = g.skill("magic");
        // Ten seconds between equals who have never done it.
        let limit = (10_000 + edge.clamp(-20, 20) as i64 * 260 + skill as i64 * 170).clamp(4_200, 20_000) as u64;
        Trace { spell: spell.to_string(), area, strokes: Vec::new(), since: g.now_ms, limit, seen: (5 + skill as usize / 12).min(9), own: None }
    }

    /// A sign of an enchantment, for someone so good at that.
    pub fn rune(g: &Game, sign: Vec<Pt>, area: Rect, limit: u64, skill: i32) -> Trace {
        Trace { spell: String::new(), area, strokes: Vec::new(), since: g.now_ms, limit, seen: (6 + skill as usize / 12).min(10), own: Some(sign) }
    }

    /// What is to be drawn.
    pub fn sign(&self, g: &Game) -> Option<Vec<Pt>> {
        self.own.clone().or_else(|| g.db.symbols.get(&self.spell).cloned())
    }

    pub fn over(&self, now: u64) -> bool {
        now >= self.since + self.limit
    }

    /// The strokes, within 0..1 of the square.
    fn unit(&self) -> Vec<Vec<Pt>> {
        let s = self.area.w as f32;
        self.strokes.iter().map(|k| k.iter().map(|p| ((p.0 - self.area.x) as f32 / s, (p.1 - self.area.y) as f32 / s)).collect()).collect()
    }

    pub fn score(&self, g: &Game) -> i32 {
        self.sign(g).map_or(0, |s| symbol::score(&self.unit(), &s))
    }

    /// Is all of it there, so that there is nothing left to draw?
    pub fn whole(&self, g: &Game) -> bool {
        self.score(g) >= 90
    }

    pub fn paint(&self, g: &mut Game) {
        let a = self.area;
        // A sheet to draw on.
        gfx::window(&mut g.canvas, rect(a.x - 34, a.y - 34, a.w as i32 + 68, a.h as i32 + 68));
        for s in &self.strokes {
            for w in s.windows(2) {
                g.canvas.line(w[0].0 as f32, w[0].1 as f32, w[1].0 as f32, w[1].1 as f32, 8.0, 0);
            }
        }
        let Some(sym) = self.sign(g) else { return };
        let at = |p: Pt| (a.x as f32 + p.0 * a.w as f32, a.y as f32 + p.1 * a.h as f32);
        // Where to begin: a ring that stays.
        let (x, y) = at(sym[0]);
        g.canvas.fill_circle(x, y, 13.0, 0);
        g.canvas.fill_circle(x, y, 9.0, 255);
        let each = (sym.len() - 1).div_ceil(PIECES);
        for k in 0..PIECES {
            let part: Vec<Pt> = sym.iter().skip(k * each).take(each + 1).map(|p| at(*p)).collect();
            if part.len() < 2 {
                continue;
            }
            // Dots along it, as a sprite of its own box.
            let (mut x0, mut y0, mut x1, mut y1) = (f32::MAX, f32::MAX, f32::MIN, f32::MIN);
            for p in &part {
                (x0, y0, x1, y1) = (x0.min(p.0), y0.min(p.1), x1.max(p.0), y1.max(p.1));
            }
            let (ox, oy) = (x0 as i32 - 5, y0 as i32 - 5);
            let (w, h) = (x1 as i32 - ox + 6, y1 as i32 - oy + 6);
            let mut px = vec![CLEAR; (w * h) as usize];
            let len: f32 = part.windows(2).map(|p| ((p[1].0 - p[0].0).powi(2) + (p[1].1 - p[0].1).powi(2)).sqrt()).sum();
            for p in crate::glyph::resample(&part, (len / 13.0).ceil().max(2.0) as usize) {
                for dy in -3..=3 {
                    for dx in -3..=3 {
                        if dx * dx + dy * dy <= 11 {
                            let (px_, py_) = (p.0 as i32 + dx - ox, p.1 as i32 + dy - oy);
                            if px_ >= 0 && py_ >= 0 && px_ < w && py_ < h {
                                px[(py_ * w + px_) as usize] = 7;
                            }
                        }
                    }
                }
            }
            let act = Act::Come { k: k as u64, of: PIECES as u64, seen: self.seen as u64, since: self.since };
            let within = rect(a.x - 24, a.y - 24, a.w as i32 + 48, a.h as i32 + 48);
            g.stage.cast.push(Actor::new(Rc::new(Sprite { w, h, px }), ox, oy, 1, act, within));
        }
    }

    /// The time that is left, as a bar.
    pub fn paint_time(&self, g: &mut Game, r: Rect) {
        gfx::bar(&mut g.canvas, r, 1, 1, 0);
        let full = g.grab(r, None);
        gfx::bar(&mut g.canvas, r, 0, 1, 0);
        let empty = g.grab(r, None);
        g.stage.cast.push(Actor { blink: Some(empty), ..Actor::new(full, r.x, r.y, 1, Act::Drain { since: self.since, takes: self.limit }, r) });
    }
}

/// What a drawing of so many points is called.
pub(crate) fn praise(fair: i32) -> &'static str {
    match fair {
        i32::MIN..=33 => "The symbol breaks!",
        34..=54 => "A shaky symbol.",
        55..=74 => "A fair symbol.",
        75..=89 => "A fine symbol!",
        _ => "A perfect symbol!",
    }
}
