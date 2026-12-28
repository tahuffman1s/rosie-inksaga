//! Things met for the first time: a symbol traced while somebody looks on (`trace kindle` in
//! a script), a lid without a key (`pick 1`), and which buttons somebody has shown the
//! player by now (`taught_*`; the scenes are in `data/script/intro.ink`).

use super::trace::Trace;
use super::{Dirty, Game, Input, Mode, PANEL, VIEW};
use crate::gfx::{self, rect};
use rosie_app::rosie_ui::text::Align;

/// What people show the player, and the flag each of them sets. The last four are in
/// `data/script/intro2.ink`: somebody else's courtship, a house, and the first present and
/// the first evening with one of those the hero may court.
pub const TAUGHT: [&str; 11] = ["taught_sneak", "taught_locks", "taught_cooking", "taught_smithing", "taught_enchanting", "taught_board", "taught_fishing", "taught_court", "taught_house", "taught_give", "taught_hour"];

/// A symbol to trace outside of a fight. Whoever spoke last goes on standing there.
pub(crate) struct Practice {
    trace: Trace,
    name: String,
    face: Option<String>,
    words: String,
}

impl Practice {
    pub fn sheet(&self) -> (String, rosie_app::rosie_platform::Rect) {
        (self.trace.spell.clone(), self.trace.area)
    }
}

pub(crate) fn input(g: &mut Game, input: Input, hit: Option<u32>) {
    let Mode::Trace(mut p) = std::mem::replace(&mut g.mode, Mode::Field) else { return };
    let done = match (&input, hit) {
        (Input::Stroke(s), _) => {
            p.trace.strokes.push(s.clone());
            g.touch(Dirty::Some);
            p.trace.whole(g)
        }
        (Input::Tick, _) => {
            p.trace.over(g.now_ms)
        }
        (_, Some(100)) => true,
        _ => false,
    };
    if !done {
        g.mode = Mode::Trace(p);
        return;
    }
    let score = p.trace.score(g);
    g.practise("magic", 1 + score / 12);
    g.traced(score);
    g.touch(Dirty::Some);
    g.step_script();
}

pub(crate) fn paint(g: &mut Game, p: &Practice) {
    gfx::window(&mut g.canvas, PANEL);
    let mut x = PANEL.x + 34;
    if let Some(f) = &p.face {
        g.portrait(f, x, PANEL.y + 34, 4, false, g.talks, 0);
        x = PANEL.x + 188;
    }
    let (mut y, w) = (PANEL.y + 24, PANEL.x + PANEL.w as i32 - 40 - x);
    if !p.name.is_empty() {
        gfx::text_in(&mut g.canvas, &mut g.text, &p.name, &gfx::HEAD, rect(x, y, w, 38), Align::Left, Some(1));
        g.canvas.fill_rect(rect(x, y + 38, w, 2), 0);
        g.canvas.fill_rect(rect(x, y + 42, w, 1), 0);
        y += 48;
    }
    let style = if p.name.is_empty() { gfx::STORY_I } else { gfx::STORY };
    gfx::text_in(&mut g.canvas, &mut g.text, &p.words, &style, rect(x, y, w, PANEL.y + 236 - y), Align::Left, Some(4));
    gfx::text_in(&mut g.canvas, &mut g.text, "Time", &gfx::UI_B, rect(PANEL.x + 40, PANEL.y + 248, 90, 30), Align::Left, Some(1));
    p.trace.paint_time(g, rect(PANEL.x + 130, PANEL.y + 250, 640, 26));
    let name = g.db.spells.get(&p.trace.spell).map_or(String::new(), |s| s.name.clone());
    g.icon_button(rect(PANEL.x + 208, PANEL.y + 302, 400, 92), Some("icon.check"), &name, 100, false, false);
    let a = p.trace.area;
    g.stage.clear_of(rect(a.x - 34, a.y - 34, a.w as i32 + 68, a.h as i32 + 68), g.now_ms);
    p.trace.paint(g);
}

impl Game {
    fn traced(&mut self, score: i32) {
        self.save.set("traced", score);
        self.save.set("won", (score >= crate::symbol::BOTCHED) as i32);
    }

    /// `trace <spell>` in a script: `traced` is then how good it was (0 to 100), and `won`
    /// whether it was a symbol at all. There is time, as nobody means them harm.
    pub(crate) fn begin_trace(&mut self, spell: &str) {
        // Who will not draw spells casts them all the same.
        if self.auto_win || !self.save.settings.draw || !self.db.symbols.contains_key(spell) {
            self.traced(80);
            return;
        }
        let trace = Trace::new(self, spell, rect(VIEW.x + 208, VIEW.y + 150, 400, 400), 16);
        let (name, face, words) = self.said.clone();
        self.mode = Mode::Trace(Box::new(Practice { trace, name, face, words }));
        self.touch(Dirty::Some);
    }

    /// `pick <level>` in a script: a lock on something that is no door. `won` is then
    /// whether it opened.
    pub(crate) fn pick(&mut self, level: i32) {
        if self.auto_win {
            self.save.set("won", 1);
            return;
        }
        self.save.set("won", 0);
        super::lock::start_door(self, level, "");
    }

    /// Nobody goes without a button for having missed a scene. `loaded`: a save was opened,
    /// which may be older than the scenes.
    pub(crate) fn catch_up(&mut self, loaded: bool) {
        let at = |q: &str| self.save.var(q);
        let old = loaded && at("intro_on") == 0 && (at("q.mq01") >= 60 || at("q.mq02") > 0);
        // By then two of the companions have offered as well.
        let far = at("q.mq05") > 0 || at("q.mq06") > 0 || at("q.mq07") > 0;
        let before = loaded && at("intro2_on") == 0;
        if old || far {
            for f in TAUGHT {
                if self.save.var(f) == 0 {
                    self.save.set(f, 1);
                }
            }
        }
        // Who was friends with somebody before these scenes were there has nothing to be shown.
        if before && self.save.hearts.values().any(|h| h.know >= super::heart::KNOWN || h.love > 0) {
            for f in ["taught_court", "taught_give", "taught_hour"] {
                self.save.set(f, 1);
            }
        }
        if loaded {
            self.save.set("intro2_on", 1);
            self.save.set("intro_on", 1);
        }
    }
}
