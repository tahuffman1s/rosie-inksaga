//! What stands about because a tale says so, and who steps out from behind the leader.
//!
//! On a map: `A = show tile.fire 1.5 on . if ..`: this picture stands there, so large (1.6 is a
//! person); nobody walks through it, and nothing comes of touching it. `fx.smoke` is a column of
//! smoke, a flame flickers, and what shines gives light.
//! In a script: `scene prop SPRITE 3,4 1.2` and `scene strike SPRITE`: the same, until the map is
//! entered anew. `scene tile 3,4 z`: another tile, as long.
//! `scene beside NPC` (or `NPC 3,4`): one of the party, who are all where the leader is, steps out
//! to a free place next to them; `scene behind NPC`: back again (they do so by themselves when the
//! script ends). `scene near NPC`: like `come`, to a free place by the leader, wherever that is.
//! `scene cross NPC 3,4 5,6`: they come on at the first place and go to the second.

use super::stage::{Act, Actor};
use super::{hash, Dirty, Game, Input, FOOT, PAGE_H, PAGE_W, VIEW};
use crate::db::{walkable, EntKind};
use crate::gfx::Blit;
use crate::world::Ent;

/// The symbols of what a scene has put there.
const SYM: u32 = 0xEB60;

/// What is shown (`=SPRITE SIZE`, as the map reader writes it).
pub fn shown(what: &str) -> Option<(&str, f32)> {
    let (name, size) = what.strip_prefix('=')?.split_once(' ')?;
    Some((name, size.parse().ok()?))
}

/// `show SPRITE [SIZE]`, from a map or a script.
pub fn show(name: &str, size: Option<&str>) -> Option<EntKind> {
    let size = size.map_or(Some(1.0), |s| s.parse::<f32>().ok())?;
    Some(EntKind::Thing(format!("={name} {size}")))
}

/// Does it give light, and how far?
fn shines(name: &str) -> Option<f32> {
    match name {
        "tile.fire" => Some(3.0),
        n if n.contains("lamp") || n.contains("candle") => Some(3.6),
        n if n.starts_with("icon.plume") => Some(4.5),
        _ => None,
    }
}

fn pair(s: &str) -> Option<(i32, i32)> {
    let (a, b) = s.split_once(',')?;
    Some((a.parse().ok()?, b.parse().ok()?))
}

/// Can this be played? (For the script reader.)
pub fn fits(w: &[&str]) -> bool {
    match w {
        ["prop", _, at] => pair(at).is_some(),
        ["prop", _, at, size] => pair(at).is_some() && size.parse::<f32>().is_ok(),
        ["tile", at, ch] => pair(at).is_some() && ch.chars().count() == 1,
        ["strike" | "beside" | "behind" | "near", _] => true,
        ["beside", _, at] => pair(at).is_some(),
        ["cross", _, from, to] => pair(from).is_some() && pair(to).is_some(),
        _ => false,
    }
}

impl Game {
    /// `false`: that is none of these.
    pub(crate) fn prop_scene(&mut self, w: &[&str]) -> bool {
        match w {
            ["prop", name, at, size @ ..] => {
                let (Some((x, y)), Some(kind)) = (pair(at), show(name, size.first().copied())) else { return true };
                let n = self.map.ents.iter().filter(|e| (SYM..SYM + 0x20).contains(&(e.sym as u32))).count() as u32;
                self.map.ents.push(Ent { sym: char::from_u32(SYM + n % 0x20).unwrap_or('?'), x, y, kind, cond: None, nth: 0 });
            }
            ["strike", name] => self.map.ents.retain(|e| !matches!(&e.kind, EntKind::Thing(t) if (SYM..SYM + 0x20).contains(&(e.sym as u32)) && shown(t).is_some_and(|s| s.0 == *name))),
            ["tile", at, ch] => {
                if let (Some((x, y)), Some(ch)) = (pair(at), ch.chars().next()) {
                    self.map.set(x, y, ch);
                    self.staged.tiles = self.staged.tiles.wrapping_mul(31).wrapping_add(hash(x, y) as usize + ch as usize) % 9_999_991;
                }
            }
            ["beside", id, at @ ..] => {
                let me = (self.save.x, self.save.y);
                let Some(to) = at.first().and_then(|a| pair(a)).or_else(|| self.free_by(1)) else { return true };
                let i = match self.on_stage(id) {
                    Some(i) => i,
                    None => self.guest(id, me),
                };
                self.staged.along.insert(id.to_string());
                self.send_to(i, to, false);
            }
            ["behind", id] => {
                self.staged.along.remove(*id);
                if let Some(i) = self.on_stage(id) {
                    self.send_to(i, (self.save.x, self.save.y), true);
                }
            }
            ["near", id] => {
                let Some(to) = self.free_by(2) else { return true };
                let from = self.ways_out(to).into_iter().next().map_or(to, |w| w.0);
                // (In a cave that may be far: then they are seen when they are near.)
                let way = self.way_of(from, to, None).unwrap_or_default();
                let from = if way.len() > 7 { way[way.len() - 7] } else { from };
                let i = self.guest(id, from);
                self.send_to(i, to, false);
            }
            ["cross", id, from, to] => {
                let (Some(from), Some(to)) = (pair(from), pair(to)) else { return true };
                let i = self.guest(id, from);
                self.send_to(i, to, false);
            }
            _ => return false,
        }
        self.touch(Dirty::Some);
        true
    }

    /// The nearest free place to the leader, so many steps away: at their side rather than before them.
    fn free_by(&self, far: i32) -> Option<(i32, i32)> {
        let me = (self.save.x, self.save.y);
        let (dx, dy) = [(0, 1), (0, -1), (-1, 0), (1, 0)][self.save.dir as usize % 4];
        let page = (me.0.div_euclid(PAGE_W), me.1.div_euclid(PAGE_H));
        let taken = self.solids();
        let doors: Vec<(i32, i32)> = self.map.ents.iter().filter(|e| matches!(e.kind, EntKind::Warp { .. } | EntKind::Trigger { .. })).map(|e| (e.x, e.y)).collect();
        let open = |p: (i32, i32)| (p.0.div_euclid(PAGE_W), p.1.div_euclid(PAGE_H)) == page && self.map.inside(p.0, p.1) && walkable(self.map.tile(p.0, p.1)) && !taken.contains(&p);
        (-3..=3)
            .flat_map(|i| (-3..=3).map(move |j| (me.0 + i, me.1 + j)))
            .filter(|p| *p != me && open(*p))
            .filter_map(|p| {
                let steps = self.way_of(me, p, None)?.len() as i32;
                let ahead = (p.0 - me.0) * dx + (p.1 - me.1) * dy;
                Some(((steps - far).abs() * 4 + if doors.contains(&p) { 6 } else { 0 } + if far > 1 { (ahead - 2).abs() } else { ahead.abs() }, p))
            })
            .min()
            .map(|p| p.1)
    }

    /// Somebody who is not one of the map's own (or is somewhere else on it) is at this place.
    pub(crate) fn guest(&mut self, id: &str, at: (i32, i32)) -> usize {
        let guests = super::scene::GUEST..super::scene::GUEST + 64;
        self.staged.away.remove(id);
        self.staged.fallen.remove(id);
        self.staged.guests.insert(id.to_string());
        self.map.ents.retain(|e| !guests.contains(&(e.sym as u32)) || !matches!(&e.kind, EntKind::Npc(n) if n == id));
        let sym = guests.filter_map(char::from_u32).find(|c| self.map.ents.iter().all(|e| e.sym != *c)).unwrap_or('?');
        self.map.ents.push(Ent { sym, x: at.0, y: at.1, kind: EntKind::Npc(id.to_string()), cond: None, nth: 0 });
        self.map.ents.len() - 1
    }

    /// The script is through: whoever stepped out is one of the party again.
    pub(crate) fn fall_in(&mut self) {
        for id in std::mem::take(&mut self.staged.along) {
            self.hide(&id);
        }
    }

    /// For pictures and tests: what a person says when spoken to.
    pub fn debug_talk(&mut self, npc: &str) {
        if let Some(s) = self.db.npcs.get(npc).and_then(|n| n.script.clone()) {
            self.run(s);
        }
    }

    /// One step further in a tale: read on, take that answer, win the fight, draw the symbol.
    /// `false`: it is over.
    pub fn debug_on(&mut self, answer: usize) -> bool {
        self.now_ms += 140;
        match self.mode_name() {
            "scene" => self.input(Input::Tick),
            "fight" => self.end_fight(true, false, true, true),
            "trace" => self.debug_trace(100),
            "choice" => {
                self.paint();
                let to = |id: u32| self.hits.iter().rev().find(|h| h.1 == id).map(|h| h.0);
                if let Some(r) = to(100 + answer as u32).or_else(|| to(100)) {
                    self.input(Input::Tap(r.x + r.w as i32 / 2, r.y + r.h as i32 / 2));
                }
            }
            "field" if self.vm.is_none() => return false,
            "namer" => self.input(Input::Tap(412, 888)),
            "shop" | "inn" | "blot" => self.input(Input::Back),
            _ => self.input(Input::Forward),
        }
        self.paint();
        true
    }

    /// What of this gives light.
    pub(crate) fn shown_lights(&self) -> Vec<((i32, i32), f32)> {
        self.map.ents.iter().filter_map(|e| if let EntKind::Thing(t) = &e.kind { shown(t).and_then(|s| shines(s.0)).filter(|_| self.ent_live(e)).map(|r| ((e.x, e.y), r)) } else { None }).collect()
    }

    pub(crate) fn cast_shown(&mut self, what: &str, x: i32, y: i32, how: Blit) {
        let Some((name, size)) = shown(what) else { return };
        let Some(spr) = self.sprite_of(name) else { return };
        let at = ((x - self.page.0 * PAGE_W) as f32 + 0.5, (y - self.page.1 * PAGE_H) as f32 + FOOT);
        let phase = hash(x, y) as u64;
        if name == "fx.smoke" {
            let r = self.stage.dio.cam.standing(at.0, at.1, size);
            let scale = (size * 2.0).round().clamp(1.0, 8.0) as i32;
            for puff in 0..4 {
                let act = Act::Smoke { phase: phase % 1300 + puff * 1300 };
                self.stage.cast.push(Actor { how, ..Actor::new(spr.clone(), r.x + r.w as i32 / 2 - 6 * scale + VIEW.x, r.bottom() - 13 * scale + VIEW.y, scale, act, self.view()) });
            }
            return;
        }
        let act = if shines(name).is_some() && !name.starts_with("icon") { Act::Flame { phase: phase % 560 } } else { Act::Still };
        self.stand(spr, at, size, how, act, false);
    }
}
