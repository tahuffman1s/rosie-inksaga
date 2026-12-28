//! What a tale shows and does not only tell: something is wiped off the page while one looks
//! on, a fire spreads across a lane. `scene <what>` in a script; it goes on when that is done.
//!
//! `scene erase <map> 24,5 2x2 [quill]`: these tiles go white (`%`), the thing on them first.
//! `scene erase who <npc> [quill]`: that person; `gone.<npc>` is then 1, and what they put
//! down stays (a lantern). `scene fire 19,8 9`: so many flames in a row. `scene out`: they go out.

use super::stage::{Act, Actor};
use super::{diorama, hash, Dirty, Game, Input, Mode, FOOT, PAGE_H, PAGE_W, PANEL, PERSON, VIEW};
use crate::db::EntKind;
use crate::gfx::{self, Blit, Sprite, CLEAR};
use crate::world::Ent;
use rosie_app::rosie_platform::Rect;
use std::rc::Rc;

/// The symbols of what is put on the map here.
const SYM: u32 = 0xEB00;
/// So many beats until all of it is white, and then a few to look at it.
const WIPE: i32 = 12;
const HOLD: i32 = 3;

enum What {
    Tiles(Vec<(i32, i32)>),
    Who(usize),
    Fire(Vec<(i32, i32)>),
}

pub(crate) struct Scene {
    what: What,
    k: i32,
    quill: bool,
    /// What is wiped away: where it is on the screen, and which dots of that are its own.
    area: Rect,
    mask: Vec<bool>,
}

fn pair(s: &str, by: char) -> Option<(i32, i32)> {
    let (a, b) = s.split_once(by)?;
    Some((a.trim().parse().ok()?, b.trim().parse().ok()?))
}

/// Is this a scene that can be played? (For the script reader.)
pub fn fits(w: &[&str]) -> bool {
    match w {
        ["erase", "who", _] | ["erase", "who", _, "quill"] => true,
        ["erase", _, at, size] | ["erase", _, at, size, "quill"] => pair(at, ',').is_some() && pair(size, 'x').is_some(),
        ["fire", at, n] => pair(at, ',').is_some() && n.parse::<i32>().is_ok(),
        ["out"] => true,
        _ => false,
    }
}

impl Game {
    pub(crate) fn scene(&mut self, what: &str) {
        let w: Vec<&str> = what.split_whitespace().collect();
        let quill = w.last() == Some(&"quill");
        match w.as_slice() {
            ["erase", "who", id, ..] => {
                let Some(i) = self.map.ents.iter().position(|e| matches!(&e.kind, EntKind::Npc(n) if n == id) && self.ent_live(e)) else {
                    self.save.set(&format!("gone.{id}"), 1);
                    return;
                };
                let e = &self.map.ents[i];
                let (u, v) = ((e.x - self.page.0 * PAGE_W) as f32 + 0.5, (e.y - self.page.1 * PAGE_H) as f32 + FOOT);
                let r = self.stage.dio.cam.standing(u, v, PERSON);
                let spr = self.db.npcs.get(*id).and_then(|n| self.sprites.get(&format!("{}.d", n.sprite)).cloned());
                let Some(spr) = spr.filter(|_| !self.auto_win && self.seen(e.x, e.y)) else { return self.erased(&What::Who(i)) };
                let mask = (0..r.h as i32 * r.w as i32).map(|o| spr.px[((o / r.w as i32 * spr.h / r.h as i32) * spr.w + o % r.w as i32 * spr.w / r.w as i32) as usize] != CLEAR).collect();
                self.play(Scene { what: What::Who(i), k: 0, quill, area: Rect::new(r.x + VIEW.x, r.y + VIEW.y, r.w, r.h), mask });
            }
            ["erase", map, at, size, ..] => {
                let (Some((x, y)), Some((w, h))) = (pair(at, ','), pair(size, 'x')) else { return };
                let spots: Vec<(i32, i32)> = (0..w * h).map(|i| (x + i % w, y + i / w)).collect();
                if *map != self.map.id {
                    self.save.tiles.extend(spots.iter().map(|p| (map.to_string(), p.0, p.1, '%')));
                    return;
                }
                // The dots of the picture that belong to these tiles, and to what stands there.
                let ids: Vec<u32> = spots.iter().map(|p| diorama::id(p.0, p.1)).collect();
                let (vw, high) = (diorama::VW, VIEW.h as i32);
                let own: Vec<i32> = (0..vw * high).filter(|o| self.stage.dio.owner.get(*o as usize).is_some_and(|w| ids.contains(w))).collect();
                if self.auto_win || own.len() < 60 {
                    return self.erased(&What::Tiles(spots));
                }
                let (x0, x1) = (own.iter().map(|o| o % vw).min().unwrap_or(0), own.iter().map(|o| o % vw).max().unwrap_or(0) + 1);
                let (y0, y1) = (own[0] / vw, own[own.len() - 1] / vw + 1);
                let mut mask = vec![false; ((x1 - x0) * (y1 - y0)) as usize];
                own.iter().for_each(|o| mask[((o / vw - y0) * (x1 - x0) + o % vw - x0) as usize] = true);
                self.play(Scene { what: What::Tiles(spots), k: 0, quill, area: Rect::new(VIEW.x + x0, VIEW.y + y0, (x1 - x0) as u32, (y1 - y0) as u32), mask });
            }
            ["fire", at, n] => {
                let (Some((x, y)), Ok(n)) = (pair(at, ','), n.parse::<i32>()) else { return };
                if !self.auto_win {
                    self.play(Scene { what: What::Fire((0..n).map(|i| (x + i, y)).collect()), k: 0, quill: false, area: Rect::new(0, 0, 0, 0), mask: Vec::new() });
                }
            }
            _ => {
                self.map.ents.retain(|e| !matches!(&e.kind, EntKind::Thing(t) if t == "fire"));
                self.touch(Dirty::Some);
            }
        }
    }

    fn play(&mut self, s: Scene) {
        self.path.clear();
        self.hush();
        self.mode = Mode::Scene(Box::new(s));
        self.touch(Dirty::Some);
    }

    /// It is gone.
    fn erased(&mut self, what: &What) {
        match what {
            What::Tiles(spots) => {
                for &(x, y) in spots {
                    self.save.tiles.push((self.map.id.clone(), x, y, '%'));
                    self.map.set(x, y, '%');
                }
            }
            What::Who(i) => {
                let Some(e) = self.map.ents.get(*i).cloned() else { return };
                if let EntKind::Npc(id) = &e.kind {
                    self.save.set(&format!("gone.{id}"), 1);
                }
                self.map.ents.push(Ent { sym: char::from_u32(SYM + 64).unwrap_or('?'), x: e.x, y: e.y, kind: EntKind::Thing("lantern".into()), cond: None, nth: 0 });
            }
            What::Fire(_) => {}
        }
        self.touch(Dirty::Some);
    }

    /// The night the Redactors come: every lamp of the green is out, and every window.
    pub(crate) fn lamps_out(&self) -> bool {
        self.map.id == "hlm_village" && self.save.var("hlm_night") != 0
    }

    /// What gives light besides lamps and windows: a fire, a lantern that somebody holds or
    /// has put down; and what is blank is as white by night as by day.
    pub(crate) fn odd_lights(&self) -> Vec<((i32, i32), f32)> {
        let mut out: Vec<((i32, i32), f32)> = self
            .map
            .ents
            .iter()
            .filter_map(|e| match &e.kind {
                EntKind::Thing(t) if t == "fire" => Some(((e.x, e.y), 3.0)),
                EntKind::Thing(t) if t == "lantern" => Some(((e.x, e.y), 3.6)),
                EntKind::Npc(n) if n == "hlm_osric_night" && self.ent_live(e) => Some(((e.x, e.y), 3.6)),
                _ => None,
            })
            .collect();
        out.extend(self.save.tiles.iter().filter(|t| t.0 == self.map.id && t.3 == '%').map(|t| ((t.1, t.2), 1.5)));
        out
    }

    /// What the light of the place depends on besides the hour.
    pub(crate) fn odd_key(&self) -> usize {
        self.map.ents.iter().filter(|e| matches!(&e.kind, EntKind::Thing(t) if t == "fire" || t == "lantern")).count() * 2 + self.lamps_out() as usize
    }
}

pub(crate) fn input(g: &mut Game, input: Input) {
    let Mode::Scene(mut s) = std::mem::replace(&mut g.mode, Mode::Field) else { return };
    if input != Input::Tick {
        g.mode = Mode::Scene(s);
        return;
    }
    g.touch(Dirty::Some);
    let last = match &s.what {
        What::Fire(spots) => {
            if let Some(&(x, y)) = spots.get(s.k as usize) {
                let sym = char::from_u32(SYM + s.k as u32).unwrap_or('?');
                g.map.ents.push(Ent { sym, x, y, kind: EntKind::Thing("fire".into()), cond: None, nth: 0 });
            }
            spots.len() as i32 + HOLD
        }
        _ => WIPE + HOLD,
    };
    s.k += 1;
    if s.k < last {
        g.mode = Mode::Scene(s);
        return;
    }
    if !matches!(s.what, What::Fire(_)) {
        g.erased(&s.what);
    }
    g.step_script_if_running();
}

pub(crate) fn paint(g: &mut Game, s: &Scene) {
    g.paint_view();
    g.paint_status();
    let said = g.said.clone();
    if said.2.is_empty() {
        gfx::window(&mut g.canvas, PANEL);
    } else {
        g.paint_say(&said.0, said.1.as_deref(), &said.2, false);
    }
    if s.mask.is_empty() || s.k == 0 {
        return;
    }
    // From the left, slanting as the quill is held, with a ragged edge.
    let (w, h) = (s.area.w as i32, s.area.h as i32);
    let front = |y: i32| (w + h / 3 + 24) * s.k / WIPE - y / 3;
    let px = s
        .mask
        .iter()
        .enumerate()
        .map(|(o, own)| {
            let (x, y) = (o as i32 % w, o as i32 / w);
            let at = front(y) - (hash(x / 6, y / 6) % 24) as i32;
            match own {
                true if x < at - 5 => 15,
                true if x < at => 0,
                _ => CLEAR,
            }
        })
        .collect();
    let within = g.view();
    let wipe = Actor::new(Rc::new(Sprite { w, h, px }), s.area.x, s.area.y, 1, Act::Still, within);
    // Who stands before a tree is not wiped off with it.
    let at = if matches!(s.what, What::Tiles(_)) { 0 } else { g.stage.cast.len() };
    g.stage.cast.insert(at, wipe);
    if s.quill && s.k <= WIPE {
        g.act("icon.quill", s.area.x + front(h / 2).min(w) - 8, s.area.y + h / 2 - 60, 5, Blit::default(), Act::Still, within);
    }
}
