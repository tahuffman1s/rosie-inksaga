//! Cooking: a fire that does what it likes, and a pot that wants to be kept as hot as the
//! dish likes it. One sees the flames, the bubbles and the food, and decides turn by turn.

use super::craft::{give_made, head, quality, Done, What};
use super::stage::Act;
use super::{Dirty, Game, W};
use crate::db::Recipe;
use crate::gfx::{self, rect, Blit};
use rosie_app::rosie_ui::text::Align;

/// What one does with a turn (buttons 830 to 833).
#[derive(Clone, Copy, PartialEq, Debug)]
pub(crate) enum Do {
    Stoke,
    Stir,
    Lift,
    Serve,
}

pub(crate) struct Pot {
    pub r: Recipe,
    /// How large the fire is, and how hot the pot: 0 to 10.
    pub fire: i32,
    pub heat: i32,
    /// Turns since it was stirred.
    pub stuck: i32,
    burnt: i32,
    /// How far it is, a hundred being done.
    pub cooked: i32,
    pub turn: i32,
    /// Of ten for each turn: how near the heat was to what it should be.
    good: i32,
    lifted: bool,
    smell: bool,
}

const POT: [&str; 6] = ["The pot is barely warm.", "It steams a little. Nothing moves in it.", "Small bubbles come up at the edge.", "It bubbles all over.", "It boils hard. The lid rattles.", "It boils over and hisses in the fire."];
const PAN: [&str; 6] = ["The fat is still in a lump.", "The fat has melted. It is quiet.", "It sizzles quietly.", "It sizzles and pops.", "Fat jumps out of the pan.", "The pan smokes."];

impl Pot {
    pub fn new(_: &Game, r: Recipe) -> Pot {
        let (lo, hi) = r.heat;
        Pot { fire: (lo + hi) / 2 + 1, heat: (lo - 1).max(1), stuck: 0, burnt: 0, cooked: 0, turn: 0, good: 0, lifted: false, smell: false, r }
    }

    pub fn act(&mut self, g: &mut Game, what: Do) {
        let (lo, hi) = self.r.heat;
        let skill = g.skill("cooking");
        self.turn += 1;
        self.stuck += 1;
        self.lifted = what == Do::Lift;
        self.smell = false;
        // The fire burns down by itself, some faster than others.
        self.fire -= if self.r.temper == "quick" { 2 } else { 1 };
        let wild = if self.r.temper == "wild" { 75 } else { 50 };
        if g.save.rand(100) < wild - (skill - self.r.skill).min(25) {
            self.fire += [-1, 1, 2][g.save.rand(3) as usize];
        }
        match what {
            Do::Stoke => self.fire += 3 + i32::from(self.r.temper == "quick"),
            Do::Stir => self.stuck = 0,
            _ => {}
        }
        self.fire = self.fire.clamp(0, 10);
        // The pot follows the fire.
        let d = self.fire - self.heat;
        self.heat += if d.abs() > 1 { d.signum() * 2 } else { d };
        self.heat -= match what {
            Do::Stir => 1,
            Do::Lift => 4,
            _ => 0,
        };
        self.heat = self.heat.clamp(0, 10);
        let off = (lo - self.heat).max(self.heat - hi).max(0);
        self.good += [10, 6, 2].get(off as usize).copied().unwrap_or(0);
        let each = 1000 / self.r.turns;
        self.cooked += if self.heat < lo { each * (10 - off * 3).max(1) / 10 } else { each * (10 + off * 2) / 10 } / 10;
        if self.heat >= hi + 2 || self.stuck >= 4 || (self.stuck == 3 && self.heat > hi) {
            self.burnt += 1;
            self.smell = true;
        }
    }

    pub fn score(&self, skill: i32) -> i32 {
        let miss = (93 - self.cooked).max(self.cooked - 122).max(0);
        let even = self.good * 10 / self.turn.max(1);
        (even - self.burnt * 11 - miss * 2 + (skill - self.r.skill).clamp(0, 20) / 2).clamp(0, 100)
    }

    pub fn input(&mut self, g: &mut Game, hit: Option<u32>) -> Option<Done> {
        let what = match hit {
            Some(830) => Do::Stoke,
            Some(831) => Do::Stir,
            Some(832) => Do::Lift,
            Some(833) => Do::Serve,
            _ => return None,
        };
        g.touch(Dirty::Some);
        if what != Do::Serve {
            self.act(g, what);
            // Nobody leaves it on for ever.
            if self.cooked < 190 && self.turn < self.r.turns * 2 + 4 {
                return None;
            }
        }
        Some(self.serve(g))
    }

    fn serve(&mut self, g: &mut Game) -> Done {
        let skill = g.skill("cooking");
        let score = self.score(skill);
        let q = quality(score, skill);
        g.practise("cooking", 5 + score / 10 + self.r.skill / 3);
        let item = if q < 0 {
            g.save.give("burnt_supper", 1);
            ("burnt_supper".to_string(), 1)
        } else {
            give_made(g, &self.r.make, q)
        };
        let taste = if self.cooked < 70 {
            "It crunches where it should not."
        } else if self.burnt > 1 {
            "You cut the black bits off."
        } else if self.cooked > 135 {
            "It has gone to mush."
        } else if self.cooked < 93 {
            "The middle could have done with another minute."
        } else if self.burnt == 1 {
            "It caught a little on one side. You turn that side down."
        } else {
            ["It will do. More salt next time.", "Somebody has already had a taste.", "The spoon goes round twice.", "The pot is empty before you find a bowl for yourself."][q.clamp(0, 3) as usize]
        };
        Done { item: Some(item), note: taste.to_string(), again: Some(What::Make(self.r.clone())) }
    }

    /// What one who watches the pot would do now.
    #[cfg(test)]
    pub fn sensible(&self) -> Do {
        let (lo, hi) = self.r.heat;
        let each = 100 / self.r.turns;
        if self.cooked + each / 2 >= 100 {
            Do::Serve
        } else if self.heat > hi && self.fire > hi {
            Do::Lift
        } else if self.stuck >= 2 {
            Do::Stir
        } else if self.fire <= (lo + hi) / 2 && self.heat < hi {
            Do::Stoke
        } else {
            Do::Stir
        }
    }

    pub fn paint(&self, g: &mut Game) {
        let db = g.db.clone();
        head(g, "cooking", db.items.get(&self.r.make).map_or("", |i| i.name.as_str()));
        let (mid, floor) = (W / 2, 690);
        // The stones of the hearth, and what is behind them.
        for row in 0..3 {
            for k in 0..12 {
                let x = 44 + k * 64 - row % 2 * 32;
                let (a, b) = (x.max(44), (x + 60).min(W - 44));
                if b > a {
                    g.canvas.fill_rect(rect(a, floor + 8 + row * 18, b - a, 15), [204, 170, 221][((k * 7 + row * 5) % 3) as usize]);
                }
            }
        }
        g.sprite("craft.logs", mid - 264, floor - 74, 6, Blit::default());
        // The fire: more and taller tongues of it.
        let n = (self.fire + 1).min(8);
        for k in 0..n {
            let s = 3 + (self.fire + (k * 5) % 3) / 3;
            let x = mid + (k * 2 - n + 1) * 26 - 8 * s;
            g.icon("craft.flame", x, floor - 30 - 24 * s + (k % 2) * 10, s, Act::Flame { phase: k as u64 * 97 });
        }
        let up = if self.lifted { 56 } else { 0 };
        let done = match self.cooked {
            i32::MIN..=39 => 0,
            40..=88 => 1,
            89..=126 => 2,
            _ => 3,
        };
        // Where things come up in it: the middle of the food, and how wide that is.
        let (cx, cy, rx, ry) = if self.r.pan {
            let (x, y) = (mid - 38 * 7, floor - 420 - up);
            g.sprite("craft.pan", x, y, 7, Blit::default());
            g.sprite(&format!("craft.fry.{done}"), x + 7 * 7, y + 4 * 7, 7, Blit::default());
            (x + 32 * 7, y + 13 * 7, 150, 40)
        } else {
            // On a chain.
            let (x, y) = (mid - 36 * 6, floor - 460 - up);
            for k in 0..(y - 20 - 130) / 16 + 1 {
                g.canvas.stroke_circle(mid as f32, (y - 20 - k * 16) as f32, 8.0, 4.0, 0);
            }
            g.canvas.line(mid as f32, (y - 20) as f32, (x + 22) as f32, (y + 86) as f32, 6.0, 0);
            g.canvas.line(mid as f32, (y - 20) as f32, (x + 72 * 6 - 22) as f32, (y + 86) as f32, 6.0, 0);
            g.sprite("craft.pot", x, y, 6, Blit::default());
            g.sprite(&format!("craft.brew.{done}"), x + 10 * 6, y + 7 * 6, 6, Blit::default());
            (x + 36 * 6, y + 13 * 6, 130, 20)
        };
        let level = (self.heat / 2).min(5);
        let spots = [(-90, 10), (70, -14), (0, 14), (110, 8), (-40, -16), (36, 2), (-126, -4), (-64, 20), (90, 20), (-10, -20)];
        let bubbles = [0, 0, 3, 7, 10, 10][level as usize];
        for (k, (dx, dy)) in spots.into_iter().take(bubbles).enumerate() {
            let s = if level >= 4 || (level == 3 && k % 2 == 0) { 4 } else { 3 };
            // Small ones keep to the edge.
            let (dx, dy) = if level == 2 { ([-rx, rx - 20, -rx + 40][k % 3], [0, 6, ry / 2][k % 3]) } else { (dx, dy * ry / 24) };
            g.icon(if self.r.pan && k % 2 == 1 { "craft.spit" } else { "craft.bubble" }, cx + dx - 4 * s, cy + dy - 4 * s, s, Act::Bob { phase: k as u64 * 131, every: if level >= 4 { 240 } else { 420 } });
        }
        if level >= 4 && self.r.pan {
            for k in 0..4 {
                g.icon("craft.spit", cx - 190 + k * 110, cy - 90 - (k % 2) * 34, 3, Act::Bob { phase: k as u64 * 210, every: 260 });
            }
        }
        for k in 0..[0, 1, 2, 2, 3, 4][level as usize] {
            g.icon("fx.smoke", cx - 130 + k * 70 + 10, cy - 80, 3, Act::Smoke { phase: k as u64 * 1700 });
        }
        // What one sees, smells and feels with the spoon.
        gfx::rule(&mut g.canvas, 90, 762, W - 180);
        let hot = if self.r.pan { PAN } else { POT }[level as usize];
        let feel = match self.cooked {
            i32::MIN..=34 => "It is still raw.",
            35..=69 => "The outside is getting soft.",
            70..=92 => "The knife goes in, but it sticks in the middle.",
            93..=122 => "The knife goes in and comes out clean.",
            _ => "It is falling to pieces.",
        };
        let more = if self.smell {
            "It smells burnt!"
        } else if self.stuck >= 2 {
            "Something catches on the bottom."
        } else if self.fire <= 1 {
            "There is hardly any fire left."
        } else {
            ""
        };
        for (k, (t, style)) in [(hot, &gfx::STORY), (feel, &gfx::STORY), (more, &gfx::STORY_I)].into_iter().enumerate() {
            gfx::text_in(&mut g.canvas, &mut g.text, t, style, rect(70, 782 + k as i32 * 38, W - 140, 38), Align::Center, Some(1));
        }
        gfx::text_in(&mut g.canvas, &mut g.text, &self.r.hint, &gfx::UI, rect(70, 908, W - 140, 60), Align::Center, Some(2));
        for (k, (icon, label)) in [("icon.el.ember", "Stoke"), ("icon.spoon", "Stir"), ("icon.arrow.u", "Lift it off"), ("icon.plate", "Dish up")].into_iter().enumerate() {
            let k = k as i32;
            g.icon_button(rect(60 + k % 2 * 358, 976 + k / 2 * 92, 346, 84), Some(icon), label, 830 + k as u32, false, false);
        }
    }
}
