//! Smithing: a hot bar that has to be brought to a line. Where one strikes it goes down,
//! and a hard blow drives some of it to the sides. It gets cold with every blow.

use super::craft::{head, pieces, quality, Done, Piece, What};
use super::stage::Act;
use super::{Dirty, Game, W};
use crate::db::{item_id, item_parts, Item};
use crate::gfx::{self, rect, Blit};
use rosie_app::rosie_ui::text::Align;

pub(crate) const PLACES: usize = 7;
/// So many blows a heat lasts, and from here on the metal hardly moves.
const HOT: i32 = 9;
const COLD: i32 = 2;
/// Dots on the screen for one step of thickness.
const STEP: i32 = 6;
/// Where the bar lies.
const X0: i32 = 66;
const LONG: i32 = 693;
const MID: i32 = 420;

/// What is on the anvil.
pub(crate) struct Bar {
    /// The id of the thing it becomes, and the thing that is made better.
    make: String,
    old: Option<Piece>,
    hard: i32,
    again: What,
    /// How far each place is from the line: above 0 too thick, below 0 too thin.
    pub over: [i32; PLACES],
    pub heat: i32,
    pub fires: i32,
    pub at: usize,
    says: &'static str,
    /// Where and when the hammer came down last.
    struck: Option<(usize, u64)>,
}

/// How far the metal goes down under a light, a firm and a heavy blow: least and most.
/// `edge`: by how much one is better than the piece asks for.
pub(crate) fn blow(how: usize, edge: i32) -> (i32, i32) {
    let (a, b) = [(1, 2), (2, 4), (4, 7)][how.min(2)];
    // A sure hand.
    let sure = (edge.max(0) / 8).min(b - a);
    (a + sure / 2, b - (sure + 1) / 2)
}

/// The tier of a thing that is worth hammering on: what its id says, or from what it does.
fn tier(it: &Item) -> i32 {
    let named = it.id.strip_prefix(&it.class).and_then(|n| n.strip_prefix('_')).and_then(|n| n.parse::<i32>().ok());
    let v = if it.kind == "weapon" { it.stats[2].max(it.stats[4]) } else { it.stats[3] };
    // (A sword has 3 + 6 for each.)
    named.unwrap_or((v - 1) / 6).clamp(1, 9)
}

/// What the party has that could be made better: with what, and how hard that is.
pub(crate) fn betterable(g: &Game) -> Vec<What> {
    let mut v = Vec::new();
    for p in pieces(g) {
        let (base, q, _) = item_parts(&p.id);
        let Some(it) = g.db.items.get(base) else { continue };
        if q >= 3 || !(it.kind == "weapon" || (it.kind == "armor" && matches!(it.class.as_str(), "heavy" | "light"))) {
            continue;
        }
        let t = tier(it);
        let Some(r) = g.db.recipes.get(&format!("forge_{t}.sword_{t}")) else { continue };
        let Some(metal) = r.need.first() else { continue };
        // The best takes someone who has done it for a while (see `quality`).
        let hard = r.skill.max([0, 5, 18][q as usize]);
        v.push(What::Better(p.clone(), vec![(metal.0.clone(), 1 + q / 2)], hard));
    }
    let skill = g.skill("smithing");
    v.sort_by_key(|w| if let What::Better(p, need, hard) = w { (*hard > skill, !super::craft::has(g, need), p.worn.is_none(), p.worn, p.id.clone()) } else { (true, true, true, None, String::new()) });
    v
}

impl Bar {
    pub fn new(g: &mut Game, make: String, old: Option<Piece>, hard: i32, again: What) -> Bar {
        let mut over = [0; PLACES];
        for o in &mut over {
            *o = if old.is_some() { 1 + g.save.rand(4) } else { 3 + g.save.rand(4 + hard / 16) };
        }
        let at = (0..PLACES).max_by_key(|i| over[*i]).unwrap_or(0);
        Bar { make, old, hard, again, over, heat: HOT, fires: 2, at, says: "The bar comes out of the coals almost white.", struck: None }
    }

    pub fn strike(&mut self, g: &mut Game, how: usize) {
        let (a, b) = blow(how, g.skill("smithing") - self.hard);
        if self.heat <= 0 {
            self.says = "The hammer bounces off. It has gone cold.";
            return;
        }
        let mut d = a + g.save.rand(b - a + 1);
        if self.heat <= COLD {
            d = (d + 1) / 2;
        }
        self.over[self.at] -= d;
        // Some of it goes to the sides.
        let sides = [0, i32::from(g.save.rand(100) < 35), 2][how.min(2)];
        for (k, side) in [self.at.checked_sub(1), Some(self.at + 1).filter(|i| *i < PLACES)].into_iter().flatten().enumerate() {
            if sides == 2 || (sides == 1 && k == 0) {
                self.over[side] += 1;
            }
        }
        self.heat -= 1;
        self.struck = Some((self.at, g.now_ms));
        self.says = match self.over[self.at] {
            i32::MIN..=-4 => "It splits under the hammer.",
            -3..=-2 => "Too deep. There is a dent in it now.",
            _ if self.heat == 0 => "The colour is gone. It rings like a bell.",
            _ if self.heat <= COLD => "It is dull red, and it hardly gives.",
            -1..=0 => "It is down to the line.",
            _ if d >= 4 => "It gives a lot, and swells on both sides.",
            _ => "It gives a little.",
        };
    }

    pub fn score(&self, skill: i32) -> i32 {
        if self.over.iter().any(|o| *o <= -4) {
            return 10;
        }
        let off: i32 = self.over.iter().map(|o| if *o < 0 { -o * 9 } else { o * 6 }).sum();
        (100 - off - (2 - self.fires) * 3 + (skill - self.hard).clamp(0, 20) / 3).clamp(0, 100)
    }

    pub fn input(&mut self, g: &mut Game, hit: Option<u32>) -> Option<Done> {
        match hit {
            Some(id) if (840..840 + PLACES as u32).contains(&id) => self.at = (id - 840) as usize,
            Some(id) if (850..853).contains(&id) => self.strike(g, (id - 850) as usize),
            Some(853) if self.fires > 0 => {
                self.fires -= 1;
                self.heat = HOT;
                self.struck = None;
                self.says = "You pump the bellows and count to sixty.";
            }
            Some(854) => {
                g.touch(Dirty::Some);
                return Some(self.quench(g));
            }
            _ => return None,
        }
        g.touch(Dirty::Some);
        None
    }

    fn quench(&mut self, g: &mut Game) -> Done {
        let skill = g.skill("smithing");
        let score = self.score(skill);
        let q = quality(score, skill);
        g.practise("smithing", 6 + score / 8 + self.hard / 2);
        if let Some(p) = &self.old {
            let (base, was, enchant) = item_parts(&p.id);
            if q > was {
                let id = item_id(base, was + 1, enchant);
                p.becomes(g, &id);
                g.save.set("won", 1);
                return Done { item: Some((id, 1)), note: "It hisses in the water. The edge is straight now, and it sits better in the hand.".into(), again: None };
            }
            let note = if q < 0 { "The new metal splits off in the water. What was there before is still sound." } else { "It hisses in the water. It is no better than it was, but no worse." };
            return Done { item: Some((p.id.clone(), 1)), note: note.into(), again: None };
        }
        if q < 0 {
            g.save.give("slag_chunk", 1);
            return Done { item: Some(("slag_chunk".into(), 1)), note: "There is a crack, and then two pieces in the bucket.".into(), again: Some(self.again.clone()) };
        }
        let id = item_id(&self.make, q, None);
        g.save.give(&id, 1);
        g.save.set("won", 1);
        let note = ["It is a bit crooked, but it will hold.", "It hisses in the water and comes out straight.", "You hold it up to the light. There is not a dent in it.", "A hair laid across it falls in two."][q.clamp(0, 3) as usize];
        // (Not everything has an edge.)
        let edge = g.db.items.get(&id).is_some_and(|i| matches!(i.class.as_str(), "sword" | "knife"));
        let note = if q == 3 && !edge { "You turn it over twice, and cannot find where the hammer went." } else { note };
        Done { item: Some((id, 1)), note: note.into(), again: Some(self.again.clone()) }
    }

    /// What one who looks at the line would do now (a button).
    #[cfg(test)]
    pub fn sensible(&self) -> u32 {
        let k = (0..PLACES).max_by_key(|i| self.over[*i]).unwrap_or(0);
        let most = self.over[k];
        if most <= 0 || (self.heat <= COLD && self.fires == 0 && (most <= 1 || self.heat == 0)) {
            854
        } else if self.heat <= COLD && self.fires > 0 && self.over.iter().filter(|o| **o > 0).sum::<i32>() > 2 {
            853
        } else if self.heat == 0 {
            854
        } else if self.at != k {
            840 + k as u32
        } else {
            850 + if most >= 6 { 2 } else if most >= 3 { 1 } else { 0 }
        }
    }

    /// Half the thickness it should have at `u` (0 the left end, 1 the right).
    fn line(class: &str, u: f32) -> f32 {
        use std::f32::consts::PI;
        match class {
            "sword" if u < 0.17 => 15.0,
            "sword" if u < 0.21 => 44.0,
            "sword" => 34.0 * ((1.0 - u) / 0.16).min(1.0).max(0.04).sqrt(),
            "knife" if u < 0.3 => 18.0,
            "knife" => (46.0 * ((1.0 - u) / 0.42).min(1.0).max(0.02).powf(0.7)).max(4.0),
            "maul" if u < 0.2 || u > 0.8 => 66.0,
            "maul" => 52.0,
            "staff" if u > 0.84 => 18.0 + 26.0 * ((u - 0.84) / 0.16 * PI).sin().max(0.0),
            "staff" => 16.0,
            "bow" => 12.0 + 12.0 * (u * PI).sin(),
            "heavy" => 40.0 + 36.0 * (u * PI).sin(),
            _ => 30.0 + 30.0 * (u * PI).sin(),
        }
    }

    pub fn paint(&self, g: &mut Game) {
        let db = g.db.clone();
        let it = db.items.get(&self.make);
        head(g, "smithing", it.map_or("", |i| i.name.as_str()));
        let class = it.map_or("", |i| i.class.as_str());
        g.sprite("craft.anvil", W / 2 - 350, MID + 40, 7, Blit::default());
        // How thick it is at each dot: between the places it goes over smoothly.
        let over = |x: i32| {
            let f = (x as f32 / LONG as f32 * PLACES as f32 - 0.5).clamp(0.0, PLACES as f32 - 1.0);
            let (i, t) = (f as usize, f.fract());
            let t = t * t * (3.0 - 2.0 * t);
            self.over[i] as f32 * (1.0 - t) + self.over[(i + 1).min(PLACES - 1)] as f32 * t
        };
        let glow = self.heat * 100 / HOT;
        let mut was = 0;
        for x in (0..LONG).step_by(3) {
            let line = Self::line(class, x as f32 / LONG as f32);
            let half = (line + over(x) * STEP as f32).max(3.0) as i32 / 3 * 3;
            // Its edge: also where it goes up or down at once.
            let step = was.max(half);
            for y in [-1, 1] {
                let (a, b) = (was.min(half), step + 4);
                g.canvas.fill_rect(rect(X0 + x - if was > half { 0 } else { 3 }, if y < 0 { MID - b } else { MID + a }, if (was - half).abs() > 9 { 6 } else { 3 }, b - a), 0);
            }
            was = half;
            if x < 3 || x >= LONG - 5 {
                g.canvas.fill_rect(rect(X0 + x, MID - half - 4, 3, half * 2 + 8), 0);
                continue;
            }
            for y in (-half..half).step_by(3) {
                // Bright in the middle while it is hot; steel when it is not.
                let deep = 100 - y.abs() * 100 / half.max(1);
                let grain = ((x / 3 * 7 + y / 3 * 13) ^ (x / 9)) % 5 * 5;
                let steel = if y < -half / 3 { 176 } else if y < half / 3 { 128 } else { 84 };
                let grey = (steel * (100 - glow) + (170 + deep) * glow) / 100 - grain;
                g.canvas.fill_rect(rect(X0 + x, MID + y, 3, 3), grey.clamp(40, 255) as u8);
            }
        }
        // The line, in chalk where there is metal and in soot where there is none.
        for x in (0..LONG).step_by(12) {
            let half = Self::line(class, x as f32 / LONG as f32) as i32;
            for y in [MID - half, MID + half] {
                g.canvas.fill_rect(rect(X0 + x - 1, y - 3, 9, 7), 255);
                g.canvas.fill_rect(rect(X0 + x, y - 2, 7, 5), 0);
            }
        }
        // Heat coming off it.
        for k in 0..(self.heat * 2).max(0) {
            let x = X0 + 20 + k * (LONG - 40) / (HOT * 2 - 1);
            let y = MID - 122 - (k % 3) * 10;
            let wave = |i: i32| (x as f32 + 5.0 * (i as f32 * 0.9).sin(), (y - i * 4) as f32);
            for i in 0..8 {
                let (a, b) = (wave(i), wave(i + 1));
                g.canvas.line(a.0, a.1, b.0, b.1, 3.0, 0);
            }
        }
        // Where the hammer is.
        let wide = LONG / PLACES as i32;
        let cx = |k: usize| X0 + wide * k as i32 + wide / 2;
        for k in 0..PLACES {
            g.hit(rect(X0 + wide * k as i32, MID - 230, wide, 400), 840 + k as u32);
        }
        let act = Act::Bob { phase: 0, every: 500 };
        g.icon("icon.maul", cx(self.at) - 40, MID - 240, 5, act);
        gfx::frame(&mut g.canvas, rect(cx(self.at) - wide / 2 + 4, MID + 106, wide - 8, 8), 4, 0);
        g.canvas.fill_rect(rect(cx(self.at) - wide / 2 + 6, MID + 108, wide - 12, 4), 255);
        if let Some((at, since)) = self.struck {
            for (k, (dx, dy)) in [(-70, -70), (44, -84), (-24, -110)].into_iter().enumerate() {
                g.icon("craft.spit", cx(at) + dx, MID + dy, 3 + k as i32 % 2, Act::Burst { since });
            }
        }
        gfx::text_in(&mut g.canvas, &mut g.text, self.says, &gfx::STORY, rect(60, 820, W - 120, 40), Align::Center, Some(1));
        // The hammers, and how deep each goes: to the size of the picture above.
        let skill = g.skill("smithing");
        for (k, label) in ["Light", "Firm", "Heavy"].into_iter().enumerate() {
            let r = rect(60 + k as i32 * 238, 886, 229, 104);
            g.button(r, label, 850 + k as u32, false, self.heat <= 0);
            let (a, b) = blow(k, skill - self.hard);
            let (x, y) = (r.x + r.w as i32 - 46, r.y + 26);
            g.canvas.fill_rect(rect(x - 6, y - 4, 32, 4), 0);
            gfx::frame(&mut g.canvas, rect(x, y, 20, b * STEP + 2), 2, 0);
            g.canvas.fill_rect(rect(x, y, 20, a * STEP), 0);
        }
        g.icon_button(rect(60, 1016, 348, 90), Some("icon.el.ember"), &format!("Back to the coals ({})", self.fires), 853, false, self.fires == 0);
        g.icon_button(rect(417, 1016, 348, 90), Some("icon.bucket"), "Into the water", 854, false, false);
    }
}
