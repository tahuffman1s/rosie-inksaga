//! Fishing, wherever there is water. No quick fingers are asked for: the fish does
//! something, one sees (mostly) what, and answers it.

use super::stage::Act;
use super::{Dirty, Game, Input, Mode, PANEL, VIEW};
use crate::db::Fish as Kind;
use crate::gfx::{self, rect, Blit};
use rosie_app::rosie_ui::text::Align;

#[derive(Clone, Copy, Debug, PartialEq)]
enum Does {
    Rests,
    Runs,
    Dives,
}

enum Phase {
    Ready,
    /// So many beats until something bites.
    Waiting(i32),
    Hooked { kind: Kind, size: i32, does: Does, seems: Does, far: i32, line: i32, tired: i32 },
    Landed,
}

pub(crate) struct Fishing {
    water: &'static str,
    phase: Phase,
    note: String,
    /// Where the float is on the screen.
    spot: (i32, i32),
}

/// The waters of a country (`waters =` of a fish).
pub(crate) fn water_of(theme: &str) -> &'static str {
    match theme {
        "port" | "coastfield" => "sea",
        "marsh" => "marsh",
        "snow" | "pale" => "snow",
        "desert_city" | "dunes" => "desert",
        "forest" | "sylvar" => "forest",
        _ => "river",
    }
}

const FAR: i32 = 9;

impl Game {
    /// The water beside the leader, where one can fish.
    pub(crate) fn fishing_spot(&self) -> Option<(i32, i32)> {
        if self.map.kind == "world" || !self.outdoors() {
            return None;
        }
        let (x, y) = (self.save.x, self.save.y);
        [(0, -1), (1, 0), (-1, 0), (0, 1)].into_iter().map(|(dx, dy)| (x + dx, y + dy)).find(|(a, b)| self.map.tile(*a, *b) == '~')
    }

    pub(crate) fn go_fishing(&mut self) {
        let Some((x, y)) = self.fishing_spot() else { return };
        let (dx, dy) = (x - self.save.x, y - self.save.y);
        self.save.dir = super::facing(dx, dy);
        self.path.clear();
        self.goal = None;
        self.onward = None;
        // Farther out, if there is water there.
        let at = if self.map.tile(x + dx, y + dy) == '~' && self.on_page(x + dx, y + dy) { (x + dx, y + dy) } else { (x, y) };
        self.mode = Mode::Fish(Box::new(Fishing { water: water_of(&self.map.theme), phase: Phase::Ready, note: "The water looks deep enough. Cast your line?".into(), spot: self.spot_of(at.0, at.1) }));
        self.touch(Dirty::Some);
    }
}

fn bite(g: &mut Game, water: &str) -> Option<Phase> {
    let db = g.db.clone();
    let env = g.env();
    let here: Vec<&Kind> = db.fish.values().filter(|f| f.waters.iter().any(|w| w == water) && f.when.as_ref().is_none_or(|c| c.eval(&env))).collect();
    let total: i32 = here.iter().map(|f| f.often).sum();
    if total <= 0 {
        return None;
    }
    let mut roll = g.save.rand(total);
    let kind = here.into_iter().find(|f| {
        roll -= f.often;
        roll < 0
    })?;
    // Large ones are rare: the smaller of two throws.
    let (a, b) = kind.size;
    // (Who has done it for years more often has the larger.)
    let (one, two) = (g.save.rand(b - a + 1), g.save.rand(b - a + 1));
    let size = a + if g.save.rand(100) < g.skill("fishing") { one.max(two) } else { one.min(two) };
    let mut p = Phase::Hooked { kind: kind.clone(), size, does: Does::Runs, seems: Does::Runs, far: 3 + kind.fight.min(4), line: 3, tired: 0 };
    turn(g, &mut p);
    Some(p)
}

/// The fish decides what to do next, and one sees it, more or less.
fn turn(g: &mut Game, p: &mut Phase) {
    let Phase::Hooked { kind, does, seems, tired, .. } = p else { return };
    let any = |g: &mut Game| [Does::Runs, Does::Dives][g.save.rand(2) as usize];
    // The more tired it is, the more it rests.
    *does = if g.save.rand(100) < 34 + *tired * 9 - kind.fight * 4 { Does::Rests } else { any(g) };
    let clear = 96 - kind.fight * 7;
    *seems = if g.save.rand(100) < clear { *does } else { [Does::Rests, Does::Runs, Does::Dives][g.save.rand(3) as usize] };
}

/// What one does about it: 0 reels in, 1 holds, 2 gives line.
fn answer(g: &mut Game, p: &mut Phase, what: usize) -> (String, Option<bool>) {
    let Phase::Hooked { kind, does, far, line, tired, .. } = p else { return (String::new(), None) };
    // Does the line fray? Less often in a practised hand.
    let frays = g.save.rand(100) < 50 - g.skill("fishing") * 3 / 5;
    let said = match (*does, what) {
        (Does::Rests, 0) => {
            *far -= 2;
            "It was resting. You pull it closer."
        }
        (Does::Rests, 1) => {
            *tired = (*tired - 1).max(0);
            "It was resting. Now it feels better."
        }
        (Does::Rests, _) => {
            *far += 1;
            "It was resting. It drifts away a little."
        }
        (Does::Runs, 0) => {
            *line -= 1;
            "It was running! The line nearly breaks."
        }
        (Does::Runs, 1) => {
            *tired += 1;
            if frays {
                *line -= 1;
                "It runs against the line. The line frays."
            } else {
                "It runs against the line, and the line holds."
            }
        }
        (Does::Runs, _) => {
            *far += 1;
            *tired += 2;
            "It runs, and you let it. That tired it out."
        }
        (Does::Dives, 0) => {
            if frays {
                *line -= 1;
                "It was diving! The line frays."
            } else {
                *far -= 1;
                "It was diving, but you pull it up a little."
            }
        }
        (Does::Dives, 1) => {
            *tired += 2;
            "It dives, and you hold it. That tired it out."
        }
        _ => {
            *far += 2;
            "It was diving, and you gave it line. It goes deep."
        }
    };
    let end = if *far <= 0 {
        Some(true)
    } else if *line <= 0 || *far > FAR {
        Some(false)
    } else {
        None
    };
    let _ = kind;
    (said.to_string(), end)
}

pub(crate) fn input(g: &mut Game, input: Input, hit: Option<u32>) {
    let Mode::Fish(mut f) = std::mem::replace(&mut g.mode, Mode::Field) else { return };
    match (&mut f.phase, &input, hit) {
        (Phase::Hooked { .. }, _, Some(id)) if (723..726).contains(&id) => {
            g.touch(Dirty::Some);
            let (said, end) = answer(g, &mut f.phase, (id - 723) as usize);
            f.note = said;
            match end {
                None => turn(g, &mut f.phase),
                Some(false) => {
                    g.practise("fishing", 1);
                    f.note = "The line goes slack. It got away.".into();
                    f.phase = Phase::Ready;
                }
                Some(true) => {
                    if let Phase::Hooked { kind, size, .. } = &f.phase {
                        g.practise("fishing", 3 + kind.fight);
                        let was = g.save.fish.get(&kind.id).copied().unwrap_or((0, 0));
                        g.save.fish.insert(kind.id.clone(), (was.0 + 1, was.1.max(*size)));
                        g.save.give(&format!("fish_{}", kind.id), 1);
                        let more = if was.0 == 0 {
                            "You have not caught one of these before."
                        } else if *size > was.1 {
                            "It is your biggest one yet!"
                        } else {
                            ""
                        };
                        f.note = format!("You caught a {}, {size} cm long. {} {more}", kind.name, kind.desc);
                    }
                    f.phase = Phase::Landed;
                }
            }
        }
        (Phase::Waiting(n), Input::Tick, _) => {
            *n -= 1;
            if *n <= 0 {
                g.touch(Dirty::Some);
                match bite(g, f.water) {
                    Some(p) => {
                        f.phase = p;
                        f.note = "Something bites!".into();
                    }
                    None => {
                        f.phase = Phase::Ready;
                        f.note = "Nothing lives in this water.".into();
                    }
                }
            }
        }
        (Phase::Ready | Phase::Landed, _, Some(721)) => {
            g.touch(Dirty::Some);
            // In the rain they bite sooner.
            let quick = if g.weather() == super::sky::Weather::Rain { 8 } else { 16 };
            f.phase = Phase::Waiting(8 + g.save.rand(quick));
            f.note = "You wait and watch the float.".into();
        }
        (Phase::Hooked { .. }, Input::Back, _) => {}
        (_, _, Some(722)) | (_, Input::Back, _) => {
            g.touch(Dirty::Some);
            g.step_script_if_running();
            return;
        }
        _ => {}
    }
    g.mode = Mode::Fish(f);
}

impl Fishing {
    /// The right answer to what it seems to do (a button), while it is on the hook.
    #[cfg(test)]
    pub fn sensible(&self) -> Option<i32> {
        match &self.phase {
            Phase::Hooked { seems, .. } => Some(match seems {
                Does::Rests => 723,
                Does::Dives => 724,
                Does::Runs => 725,
            }),
            _ => None,
        }
    }
    #[cfg(test)]
    pub fn landed(&self) -> bool {
        matches!(self.phase, Phase::Landed)
    }

    /// Does time pass for it?
    pub fn waits(&self) -> bool {
        matches!(self.phase, Phase::Waiting(_))
    }
}

pub(crate) fn paint(g: &mut Game, f: &Fishing) {
    gfx::window(&mut g.canvas, PANEL);
    let (x, y, w) = (PANEL.x + 34, PANEL.y + 26, PANEL.w as i32 - 68);
    if matches!(f.phase, Phase::Waiting(_) | Phase::Hooked { .. }) {
        let every = if matches!(f.phase, Phase::Waiting(_)) { 700 } else { 260 };
        g.act("fx.float", f.spot.0 - 24, f.spot.1 - 36, 3, Blit::default(), Act::Bob { phase: 0, every }, VIEW);
    }
    let ty = if let Phase::Hooked { far, line, seems, .. } = &f.phase {
        // How far out it is, from the bank on the left.
        let (bx, bw) = (x + 60, w - 220);
        g.sprite("icon.rod", x, y, 3, Blit::default());
        g.canvas.fill_rect(rect(bx, y + 28, bw, 3), 0);
        for k in 0..=FAR {
            g.canvas.fill_rect(rect(bx + k * bw / FAR, y + 22, 2, 14), 0);
        }
        g.icon("icon.fish", bx + (*far).min(FAR) * bw / FAR - 24, y - 2, 3, Act::Nudge { phase: 0 });
        for k in 0..3 {
            g.sprite(if k < *line { "icon.heart" } else { "icon.x" }, x + w - 118 + k * 40, y + 8, 2, Blit::default());
        }
        gfx::text_in(&mut g.canvas, &mut g.text, &f.note, &gfx::STORY_I, rect(x, y + 58, w, 34), Align::Left, Some(1));
        let now = match seems {
            Does::Rests => "It looks tired. The line is loose.",
            Does::Runs => "It swims away fast. The line is tight.",
            Does::Dives => "It goes for the bottom. The rod bends.",
        };
        gfx::text_in(&mut g.canvas, &mut g.text, now, &gfx::STORY, rect(x, y + 98, w, 40), Align::Left, Some(1));
        gfx::text_in(&mut g.canvas, &mut g.text, "Reel in when it rests. Hold when it dives. Give line when it runs.", &gfx::SMALL, rect(x, y + 148, w, 24), Align::Left, Some(1));
        for (i, label) in ["Reel in", "Hold", "Give line"].into_iter().enumerate() {
            g.button(rect(x + i as i32 * (w + 14) / 3, PANEL.y + 230, w / 3 - 10, 96), label, 723 + i as u32, false, false);
        }
        return;
    } else {
        y
    };
    if matches!(f.phase, Phase::Landed) {
        g.icon("icon.fish", x, ty, 6, Act::Bob { phase: 0, every: 500 });
        gfx::text_in(&mut g.canvas, &mut g.text, &f.note, &gfx::STORY, rect(x + 120, ty, w - 120, 190), Align::Left, Some(6));
    } else {
        gfx::text_in(&mut g.canvas, &mut g.text, &f.note, &gfx::STORY, rect(x, ty, w, 80), Align::Left, Some(2));
        let (n, kinds) = (g.save.fish.values().map(|f| f.0).sum::<i32>(), g.save.fish.len());
        gfx::text_in(&mut g.canvas, &mut g.text, &format!("Fish caught: {n}.  Kinds: {kinds} of {}.", g.db.fish.len()), &gfx::UI, rect(x, ty + 90, w, 30), Align::Left, Some(1));
    }
    let waits = matches!(f.phase, Phase::Waiting(_));
    g.icon_button(rect(x, PANEL.y + 250, 340, 90), Some("icon.rod"), if matches!(f.phase, Phase::Landed) { "Cast again" } else { "Cast" }, 721, false, waits);
    g.icon_button(rect(x + w - 340, PANEL.y + 250, 340, 90), Some("icon.x"), "Stop", 722, false, false);
}
