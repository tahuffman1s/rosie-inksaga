//! Enchanting: two or three signs of the school, drawn one after the other on the thing
//! before the ink dries.

use super::craft::{pieces, quality, Done, Piece};
use super::menu::icon_of;
use super::stage::Act;
use super::trace::{praise, Trace};
use super::{Dirty, Game, Input, W};
use crate::db::{item_id, item_parts, Recipe};
use crate::gfx::{self, rect};
use crate::glyph::Pt;
use crate::symbol::{symbol, BOTCHED};
use rosie_app::rosie_platform::Rect;
use rosie_app::rosie_ui::text::Align;

pub(crate) struct Runes {
    r: Recipe,
    on: Piece,
    signs: Vec<Vec<Pt>>,
    pub scores: Vec<i32>,
    trace: Trace,
}

/// `ember2`: the school and the power.
fn parts(make: &str) -> (&str, i32) {
    let at = make.len().saturating_sub(1);
    (&make[..at], make[at..].parse().unwrap_or(1))
}

/// The id of the thing with such an enchantment on it (and no other).
pub(crate) fn with(id: &str, make: &str) -> String {
    let (base, q, _) = item_parts(id);
    item_id(base, q, Some(parts(make)))
}

/// What it can go on: all gear that does not have it already.
pub(crate) fn fits(g: &Game, r: &Recipe) -> Vec<Piece> {
    let (school, n) = parts(&r.make);
    let mut v = pieces(g);
    v.retain(|p| item_parts(&p.id).2.is_none_or(|(s, m)| s != school || m < n));
    v
}

/// The signs of an enchantment. No spell has the same.
pub(crate) fn signs(make: &str) -> Vec<Vec<Pt>> {
    let (school, n) = parts(make);
    (0..if n == 1 { 2 } else { 3 }).map(|k| symbol(school, (n + k as i32) % 3 + 1, 40 + n as usize * 5 + k * 3)).collect()
}

/// How long one has for one sign (ms): longer with practice, shorter for strong ones.
pub(crate) fn time(skill: i32, hard: i32) -> u64 {
    (11_000 + skill as i64 * 170 - hard as i64 * 90).clamp(7_000, 20_000) as u64
}

const AREA: Rect = Rect::new(W / 2 - 230, 330, 460, 460);

impl Runes {
    pub fn new(g: &Game, r: Recipe, on: Piece) -> Runes {
        let signs = signs(&r.make);
        let trace = Self::sheet_for(g, &r, &signs[0]);
        Runes { r, on, signs, scores: Vec::new(), trace }
    }

    fn sheet_for(g: &Game, r: &Recipe, sign: &[Pt]) -> Trace {
        let skill = g.skill("enchanting");
        Trace::rune(g, sign.to_vec(), AREA, time(skill, r.skill), skill)
    }

    pub fn sheet(&self) -> Option<Rect> {
        Some(rect(AREA.x - 30, AREA.y - 30, AREA.w as i32 + 60, AREA.h as i32 + 60))
    }

    /// The sign that is to be drawn now.
    #[cfg(test)]
    pub fn sign(&self) -> (Vec<Pt>, Rect) {
        (self.signs[self.scores.len()].clone(), AREA)
    }

    pub fn input(&mut self, g: &mut Game, input: &Input, hit: Option<u32>) -> Option<Done> {
        let mut done = !g.save.settings.draw && hit == Some(860);
        match input {
            Input::Stroke(s) if g.save.settings.draw => {
                self.trace.strokes.push(s.clone());
                done = self.trace.whole(g);
                g.touch(Dirty::Some);
            }
            // (Who does not draw is not hurried.)
            Input::Tick => done = g.save.settings.draw && self.trace.over(g.now_ms),
            _ if hit == Some(860) => done = true,
            _ => {}
        }
        if !done {
            return None;
        }
        g.touch(Dirty::Some);
        let score = if g.save.settings.draw { self.trace.score(g) } else { 48 + g.skill("enchanting") + g.save.rand(24) };
        self.scores.push(score.min(100));
        if self.scores.len() < self.signs.len() && score >= BOTCHED {
            self.trace = Self::sheet_for(g, &self.r, &self.signs[self.scores.len()]);
            return None;
        }
        Some(self.end(g, score < BOTCHED))
    }

    /// The enchantment sits, or it does not.
    fn end(&self, g: &mut Game, broke: bool) -> Done {
        let mean = self.scores.iter().sum::<i32>() / self.scores.len().max(1) as i32;
        g.practise("enchanting", 6 + mean / 8 + self.r.skill / 2);
        let (base, q, had) = item_parts(&self.on.id);
        let name = g.db.items.get(base).map_or(String::new(), |i| i.name.clone());
        if broke {
            // The essence is gone, and what was fine about the thing may be too.
            let scorched = q > 0 && !base.starts_with("stylus") && g.save.rand(100) < 50;
            let (id, note) = if scorched {
                let id = item_id(base, q - 1, had);
                self.on.becomes(g, &id);
                (id, format!("The last line runs. The ink catches fire, and there is a brown burn across the {name}."))
            } else {
                (self.on.id.clone(), "The last line runs. The ink boils off, and it stinks. Nothing else happened.".to_string())
            };
            return Done { item: Some((id, 1)), note, again: None };
        }
        let (school, n) = parts(&self.r.make);
        // A shaky hand makes a weaker one; a very good one gets more out of the ink.
        let n = match mean {
            i32::MIN..=57 => n - 1,
            93.. if quality(100, g.skill("enchanting")) == 3 => (n + 1).min(3),
            _ => n,
        };
        // Never weaker than what is on it.
        if n <= 0 || had.is_some_and(|(s, m)| s == school && m >= n) {
            return Done { item: Some((self.on.id.clone(), 1)), note: "The signs glow for a moment. Then they dry, and you can wipe them off with your sleeve.".into(), again: None };
        }
        let id = item_id(base, q, Some((school, n)));
        self.on.becomes(g, &id);
        g.save.set("won", 1);
        let note = match school {
            "ember" => "It is warm now, and stays warm.",
            "rime" => "There is frost on it, and it does not melt in your hand.",
            "storm" => "Your hair stands up when you come near it.",
            "stone" => "It is no heavier, but it goes down on the table with a thump.",
            "leaf" => "It smells of cut grass.",
            "dawn" => "In the shadow under the table you can still see it well.",
            _ => "The lamp beside it burns a little lower.",
        };
        Done { item: Some((id, 1)), note: note.into(), again: None }
    }

    pub fn paint(&self, g: &mut Game) {
        let db = g.db.clone();
        let it = db.items.get(&self.on.id);
        super::craft::head(g, "enchanting", it.map_or("", |i| i.name.as_str()));
        // The thing itself, and the signs: those that are done stay on it.
        if let Some(it) = it {
            g.icon(&icon_of(it), 70, 146, 6, Act::Still);
        }
        for k in 0..self.signs.len() {
            let r = rect(200 + k as i32 * 116, 146, 100, 100);
            gfx::plate(&mut g.canvas, r, 255, 3);
            if k < self.scores.len() {
                for w in self.signs[k].windows(2) {
                    let at = |p: Pt| (r.x as f32 + 14.0 + p.0 * 72.0, r.y as f32 + 13.0 + p.1 * 72.0);
                    let (a, b) = (at(w[0]), at(w[1]));
                    g.canvas.line(a.0, a.1, b.0, b.1, 4.0, 0);
                }
            } else if k == self.scores.len() {
                gfx::frame(&mut g.canvas, rect(r.x + 6, r.y + 6, 88, 85), 3, 0);
            }
        }
        if let Some(s) = self.scores.last() {
            gfx::text_in(&mut g.canvas, &mut g.text, praise(*s), &gfx::STORY_I, rect(556, 176, 220, 40), Align::Left, Some(1));
        }
        if g.save.settings.draw {
            self.trace.paint_time(g, rect(120, 262, W - 240, 22));
        }
        self.trace.paint(g);
        g.icon_button(rect(W / 2 - 170, 880, 340, 90), Some("icon.quill"), if g.save.settings.draw { "Lift the pen" } else { "Write it" }, 860, false, false);
    }
}
