//! Crimes and what follows: stealing, attacking people, who sees it, what the guards do about
//! it, and prison. What is said is in `data/script/law.ink`; `law <what>` in a script calls
//! [`Game::law`]. A crime somewhere else in the game: [`Game::crime`] (others may see it) or
//! [`Game::caught`] (it is certain that somebody did).

use super::stage::Act;
use super::{facing, folk, Dirty, Game, Input, Mode, PAGE_H, PAGE_W, PANEL};
use crate::db::{walkable, EntKind};
use crate::gfx::{self, rect, Sprite, CLEAR};
use crate::script::{Block, Opt, Stmt};
use crate::state::Jail;
use crate::world::{self, Ent};
use rosie_app::rosie_ui::text::Align;
use std::collections::{BTreeSet, HashMap};
use std::rc::Rc;

/// The one prison there is, whichever country one sits in it for.
pub(crate) const JAIL: &str = "law_jail";
/// Days until a shelf is worth a look again, and until a new guard stands where one died.
const REFILL: i64 = 5;
const REPLACED: i64 = 2;
/// How long someone stays down who cannot die (ms).
const DOWN_MS: u64 = 60_000;

#[derive(Clone, Copy, Debug, PartialEq)]
pub(crate) enum Crime {
    Pocket,
    /// Worth so much gold.
    Theft(i32),
    Lock,
    Assault,
    Murder,
}

impl Crime {
    fn bounty(self) -> i32 {
        match self {
            Crime::Pocket => 25,
            Crime::Theft(n) => n.max(5),
            Crime::Lock => 15,
            Crime::Assault => 40,
            Crime::Murder => 1000,
        }
    }
    /// Everybody turns round for it.
    fn loud(self) -> bool {
        matches!(self, Crime::Assault | Crime::Murder)
    }
    fn shout(self) -> &'static str {
        match self {
            Crime::Pocket => "law_shout_pocket",
            Crime::Theft(_) => "law_shout_theft",
            Crime::Lock => "law_shout_lock",
            Crime::Assault => "law_shout_assault",
            Crime::Murder => "law_shout_murder",
        }
    }
}

enum LawFight {
    /// The leader attacked the first of these; the others are guards who came. `seen`: by
    /// someone who has no part in it.
    Attack { who: Vec<usize>, seen: bool },
    /// They did not want to be arrested by these.
    Arrest { who: Vec<usize> },
}

#[derive(Default)]
pub(crate) struct Crimes {
    fight: Option<LawFight>,
    /// Who is down on one knee, until when.
    down: HashMap<usize, u64>,
    /// Those who were beaten and will have something to say about it.
    grudge: BTreeSet<String>,
    /// Who sees the leader, who would rather not be seen.
    eyes: BTreeSet<usize>,
    /// So many steps before a guard looks at the leader again.
    pub(crate) quiet: i32,
    /// The warder is awake.
    awake: bool,
    /// The guard who speaks to them.
    guard: Option<usize>,
}

/// Someone stands beside the leader, who sneaks: what now?
pub(crate) struct Deed {
    ent: usize,
    /// The weapon is out.
    armed: bool,
    line: String,
}

impl Deed {
    /// Does time pass for it (does it want ticks, about seven a second)?
    pub fn waits(&self) -> bool {
        false
    }
}

/// Lower: the legs are bent by so many rows.
fn squat(s: &Rc<Sprite>, by: i32) -> Rc<Sprite> {
    let k = (by * s.h / 16).max(1);
    let mut px = vec![CLEAR; s.px.len()];
    for y in 0..s.h {
        // The feet stay; the legs above them are folded away.
        let from = if y >= s.h - 2 { y } else { y - k };
        if from >= 0 {
            let (a, b) = ((from * s.w) as usize, (y * s.w) as usize);
            px[b..b + s.w as usize].copy_from_slice(&s.px[a..a + s.w as usize]);
        }
    }
    Rc::new(Sprite { w: s.w, h: s.h, px })
}

/// Someone who is down on one knee.
pub(crate) fn kneeling(s: &Rc<Sprite>) -> Rc<Sprite> {
    squat(s, 5)
}

/// Someone who walks with their knees bent.
pub(crate) fn crouching(s: &Rc<Sprite>) -> Rc<Sprite> {
    squat(s, 2)
}

/// The words of a block as this person says them (`law_guard` is whoever it is), with the sums
/// put in, and what it runs written out.
fn voiced(g: &Game, b: &Block, id: &str, fine: i32, bribe: i32) -> Block {
    let fill = |t: &str| t.replace("{days}", &g.save.var("law_days").to_string()).replace("{fine}", &fine.to_string()).replace("{bribe}", &bribe.to_string());
    let mut out = Vec::new();
    for s in b.iter() {
        match s {
            Stmt::Say { who, text } => out.push(Stmt::Say { who: if who == "law_guard" { id.to_string() } else { who.clone() }, text: fill(text) }),
            Stmt::Choice(opts) => out.push(Stmt::Choice(opts.iter().map(|o| Opt { label: fill(&o.label), cond: o.cond.clone(), body: voiced(g, &o.body, id, fine, bribe) }).collect())),
            Stmt::If(arms, other) => out.push(Stmt::If(arms.iter().map(|(c, b)| (c.clone(), voiced(g, b, id, fine, bribe))).collect(), other.as_ref().map(|b| voiced(g, b, id, fine, bribe)))),
            Stmt::Run(s) if s.starts_with("law_") => {
                if let Some(b) = g.db.scripts.get(s) {
                    out.extend(voiced(g, b, id, fine, bribe).iter().cloned());
                }
            }
            s => out.push(s.clone()),
        }
    }
    Rc::new(out)
}

fn told(text: impl Into<String>) -> Stmt {
    Stmt::Say { who: String::new(), text: text.into() }
}

pub(crate) fn input(g: &mut Game, input: Input, hit: Option<u32>) {
    let Mode::Deed(mut m) = std::mem::replace(&mut g.mode, Mode::Field) else { return };
    if input == Input::Tick {
        g.mode = Mode::Deed(m);
        return;
    }
    g.touch(Dirty::Some);
    match (hit, input) {
        (Some(760), _) => {
            let (x, y) = (g.map.ents[m.ent].x, g.map.ents[m.ent].y);
            g.interact(x, y);
        }
        (Some(761), _) => super::pocket::start(g, m.ent),
        (Some(762), _) if m.armed => g.attack(m.ent),
        (Some(762), _) => {
            m.armed = true;
            let ent = m.ent;
            m.line = g.line_for("law_threat", ent).unwrap_or_default();
            g.facing.insert(ent, facing(g.save.x - g.map.ents[ent].x, g.save.y - g.map.ents[ent].y));
            g.emote(Some(ent), "alert");
            g.mode = Mode::Deed(m);
        }
        (Some(763), _) | (_, Input::Back) => {}
        _ => g.mode = Mode::Deed(m),
    }
}

pub(crate) fn paint(g: &mut Game, m: &Deed) {
    g.paint_view();
    g.paint_status();
    gfx::window(&mut g.canvas, PANEL);
    let Some((id, sheet)) = g.sheet_of(m.ent) else { return };
    let (name, face) = g.db.npcs.get(&id).map_or((id.clone(), String::new()), |n| (n.name.clone(), n.face.clone()));
    let beast = g.is_any(m.ent, &["animal".to_string()]);
    g.portrait(&face, PANEL.x + 34, PANEL.y + 34, 4, false, 0, 0);
    let (x, w) = (PANEL.x + 188, PANEL.w as i32 - 222);
    gfx::text_in(&mut g.canvas, &mut g.text, &name, &gfx::HEAD, rect(x, PANEL.y + 24, w - 150, 38), Align::Left, Some(1));
    g.canvas.fill_rect(rect(x, PANEL.y + 62, w, 2), 0);
    g.canvas.fill_rect(rect(x, PANEL.y + 66, w, 1), 0);
    // An eye for everyone else who looks this way.
    let eyes = g.people().into_iter().filter(|i| *i != m.ent && g.can_see(*i)).count() as i32;
    for k in 0..eyes.min(4) {
        g.icon("icon.eye", x + w - 34 - k * 38, PANEL.y + 26, 2, Act::Still);
    }
    let (line, style) = if m.armed { (m.line.as_str(), gfx::STORY) } else { (m.line.as_str(), gfx::STORY_I) };
    gfx::text_in(&mut g.canvas, &mut g.text, line, &style, rect(x, PANEL.y + 78, w, 90), Align::Left, Some(2));
    let (bx, by, bw) = (PANEL.x + 34, PANEL.y + 188, (PANEL.w as i32 - 68 - 16) / 2);
    let weapon = g.save.active().first().and_then(|h| h.weapon.clone()).and_then(|w| g.db.items.get(&w).map(|i| i.class.clone())).map_or("icon.sword".to_string(), |c| format!("icon.{c}"));
    let weapon = if g.sprites.has(&weapon) { weapon } else { "icon.sword".into() };
    for (k, (icon, label, dim)) in [("icon.talk", "Talk", false), ("icon.hand", "Pickpocket", beast), (weapon.as_str(), "Attack", sheet.spared), ("icon.boot", "Leave", false)].into_iter().enumerate() {
        let r = rect(bx + (k as i32 % 2) * (bw + 16), by + (k as i32 / 2) * 106, bw, 92);
        g.icon_button(r, Some(icon), label, 760 + k as u32, k == 2 && m.armed, dim);
    }
}

impl Game {
    // ------------------------------------------------------------ who sees what

    /// Whose law it is about: here, or that of the country whose prison this is.
    fn land(&self) -> Option<&'static str> {
        if self.map.id == JAIL {
            let hold = &self.save.jail.as_ref()?.hold;
            return folk::HOLDS.iter().find(|h| h.0 == hold).map(|h| h.0);
        }
        self.hold().map(|h| h.0)
    }

    /// What the law wants of the party here.
    pub(crate) fn wanted(&self) -> i32 {
        self.land().and_then(|h| self.save.bounty.get(h)).copied().unwrap_or(0)
    }

    fn want(&mut self, more: i32) {
        if let Some(h) = self.land() {
            *self.save.bounty.entry(h.to_string()).or_insert(0) += more;
        }
    }

    pub(crate) fn is_down(&self, i: usize) -> bool {
        self.crimes.down.get(&i).is_some_and(|t| self.now_ms < *t)
    }

    /// Fast asleep, standing there: the old at night, and a warder most of the time.
    pub(crate) fn sleeps(&self, i: usize) -> bool {
        let warder = matches!(&self.map.ents[i].kind, EntKind::Npc(id) if id == "law_warder");
        if warder {
            return !self.crimes.awake;
        }
        if self.night_known() {
            return self.abed(i);
        }
        let hour = self.env().hour();
        !(6..22).contains(&hour) && self.is_any(i, &["elder".to_string()]) && self.save.var("q.mq00") >= 100
    }

    /// How far off the leader is.
    fn off(&self, i: usize) -> i32 {
        let e = &self.map.ents[i];
        (e.x - self.save.x).abs().max((e.y - self.save.y).abs())
    }

    /// Would this person see what the leader does now? It is a matter of where they look, of
    /// how far it is, of the light, and of how quietly it is done.
    pub(crate) fn can_see(&self, i: usize) -> bool {
        if self.is_down(i) || self.sleeps(i) || self.is_any(i, &["animal".into(), "ghost".into()]) {
            return false;
        }
        let e = &self.map.ents[i];
        let d = self.off(i);
        let night = self.outdoors() && !(6..20).contains(&self.env().hour());
        let mut far = match self.map.dark {
            _ if self.save.glow > 0 => 8,
            0 if night => 5,
            0 => 8,
            1 => 5,
            _ => 3,
        };
        if self.save.sneak {
            far = (far * 7 / 10 - self.skill("hands") / 14).max(2);
        }
        // In front of them, beside them, or at their back.
        let (fx, fy) = [(0, 1), (0, -1), (-1, 0), (1, 0)][self.facing.get(&i).copied().unwrap_or(0) as usize % 4];
        let ahead = (self.save.x - e.x) * fx + (self.save.y - e.y) * fy;
        let far = match ahead.signum() {
            1 => far,
            0 => far / 2,
            _ if self.save.sneak => 0,
            _ => 1,
        };
        d <= far && self.sees((e.x, e.y), (self.save.x, self.save.y))
    }

    /// The leader does this, and others may see it (the one it is done to is not asked:
    /// see [`Game::caught`]). `true`: somebody did, and the law hears of it.
    pub(crate) fn crime(&mut self, what: Crime, victim: Option<usize>) -> bool {
        let quick = self.skill("hands");
        let mut seen: Vec<usize> = Vec::new();
        for i in self.people() {
            if Some(i) == victim {
                continue;
            }
            let e = &self.map.ents[i];
            let known = if what.loud() {
                let awake = !self.is_down(i) && !self.is_any(i, &["animal".into(), "ghost".into()]);
                awake && (self.off(i) <= 3 || (self.off(i) <= 9 && self.sees((e.x, e.y), (self.save.x, self.save.y))))
            } else {
                // A quick hand is missed now and then by who looks straight at it.
                let miss = 8 + quick * 6 / 5 + if self.save.sneak { 10 } else { 0 };
                self.can_see(i) && self.save.rand(100) >= miss
            };
            if known {
                seen.push(i);
            }
        }
        self.outcry(what, &seen);
        !seen.is_empty()
    }

    /// The same, but this one noticed for certain (a hand in their own pocket).
    pub(crate) fn caught(&mut self, what: Crime, by: usize) {
        let mut seen: Vec<usize> = self.people().into_iter().filter(|i| *i != by && self.can_see(*i)).collect();
        seen.insert(0, by);
        self.outcry(what, &seen);
    }

    /// Those who saw it turn round, and the nearest of them says so.
    fn outcry(&mut self, what: Crime, seen: &[usize]) {
        if seen.is_empty() {
            return;
        }
        self.want(what.bounty());
        if what == Crime::Murder {
            self.save.set("law_killed", 1);
        }
        self.path.clear();
        let mut by = seen.to_vec();
        by.sort_by_key(|i| (!self.is_guard(*i), self.off(*i)));
        for (k, i) in by.into_iter().take(4).enumerate() {
            let e = &self.map.ents[i];
            let dir = facing(self.save.x - e.x, self.save.y - e.y);
            self.facing.insert(i, dir);
            let how = if self.is_guard(i) { "anger" } else { "alert" };
            match self.line_for(what.shout(), i).filter(|_| k == 0) {
                Some(line) => self.emote_and_say(Some(i), how, &line),
                None => self.emote(Some(i), how),
            }
        }
        self.touch(Dirty::Some);
    }

    // ------------------------------------------------------------ what is said

    /// A line of this script that `fits`: one not heard lately, if there is one.
    pub(super) fn pick_line(&mut self, script: &str, fits: impl Fn(&Game, &str) -> bool) -> Option<(String, String)> {
        let b = self.db.scripts.get(script)?.clone();
        let all: Vec<(String, String)> = b.iter().filter_map(|s| if let Stmt::Say { who, text } = s { Some((who.trim_matches('"').to_string(), text.clone())) } else { None }).filter(|l| fits(self, &l.0)).collect();
        let fresh: Vec<_> = all.iter().filter(|l| !self.save.heard.contains(&super::life::line_id(&l.1))).cloned().collect();
        let from = if fresh.is_empty() { all } else { fresh };
        let l = from.get(self.rand_free(from.len() as i32) as usize)?.clone();
        self.remember(&l.1);
        Some(l)
    }

    /// Something this person would say; the lines are written for `"guard"`, `"child"` and so on.
    fn line_for(&mut self, script: &str, ent: usize) -> Option<String> {
        let own = ["guard", "child", "elder", "animal"].into_iter().find(|g| if *g == "guard" { self.is_guard(ent) } else { self.is_any(ent, &[g.to_string()]) }).unwrap_or("folk");
        self.pick_line(script, |_, who| who == own).or_else(|| self.pick_line(script, |_, who| who == "folk")).map(|l| l.1)
    }

    // ------------------------------------------------------------ the map

    /// A map was loaded: put on it what the law has there.
    pub(crate) fn law_map(&mut self) {
        self.crimes.down.clear();
        self.crimes.eyes.clear();
        self.crimes.guard = None;
        if self.map.id == JAIL {
            if let Some(m) = self.save.jail.as_ref().and_then(|j| self.db.maps.get(&j.map)) {
                self.map.level = m.level;
            }
            if let Some(e) = self.map.ents.iter_mut().find(|e| e.sym == 'E') {
                e.kind = EntKind::Thing("evidence".into());
            }
            return;
        }
        self.post_guards();
    }

    /// A town of some size has at least two who keep the peace in it.
    fn post_guards(&mut self) {
        if self.map.kind != "town" || self.map.level < 4 {
            return;
        }
        let Some((hold, _)) = self.hold() else { return };
        let people: Vec<usize> = (0..self.map.ents.len()).filter(|i| matches!(self.map.ents[*i].kind, EntKind::Npc(_)) && !self.is_any(*i, &["animal".into()])).collect();
        if people.len() <= 10 {
            return;
        }
        let env = self.env();
        let have = people.iter().filter(|i| self.is_guard(**i) && self.map.ents[**i].cond.as_ref().is_none_or(|c| c.eval(&env))).count();
        let who = if self.map.theme == "seacave" { "merrow" } else { hold };
        // One where one comes in, one where the people are.
        let gate = self.map.find('A').or_else(|| self.map.ents.iter().find(|e| matches!(e.kind, EntKind::Warp { .. } | EntKind::Mark)).map(|e| (e.x, e.y)));
        let Some(gate) = gate else { return };
        let n = people.len() as i32;
        let middle = (people.iter().map(|i| self.map.ents[*i].x).sum::<i32>() / n, people.iter().map(|i| self.map.ents[*i].y).sum::<i32>() / n);
        let reach = world::reach(&self.map, gate, false);
        for (k, by) in [middle, gate].into_iter().enumerate().take(2usize.saturating_sub(have)) {
            let id = format!("law_watch_{who}_{}", k + 1);
            if !self.db.npcs.contains_key(&id) {
                continue;
            }
            let Some((x, y)) = self.post(by, &reach) else { continue };
            self.map.ents.push(Ent { sym: char::from_u32(0xE810 + k as u32).unwrap_or('?'), x, y, kind: EntKind::Npc(id), cond: None, nth: 0 });
        }
    }

    /// The nearest place to `by` where someone can stand all day and be in nobody's way: open
    /// ground on all sides, no door and nobody near, beside a road where there are any.
    fn post(&self, by: (i32, i32), reach: &[bool]) -> Option<(i32, i32)> {
        let m = &self.map;
        let roads = m.tiles.contains(&':');
        let round = |x: i32, y: i32, r: i32| (-r..=r).flat_map(move |dy| (-r..=r).map(move |dx| (x + dx, y + dy)));
        (0..m.w * m.h)
            .map(|i| (i % m.w, i / m.w))
            .filter(|&(x, y)| (2..PAGE_W - 2).contains(&(x % PAGE_W)) && (3..PAGE_H - 2).contains(&(y % PAGE_H)))
            .filter(|&(x, y)| matches!(m.tile(x, y), '.' | ',' | '_' | 'd' | 'q'))
            .filter(|&(x, y)| round(x, y, 1).all(|(a, b)| m.inside(a, b) && walkable(m.tile(a, b)) && reach[(b * m.w + a) as usize]))
            .filter(|&(x, y)| round(x, y, 2).all(|(a, b)| m.tile(a, b) != '+' && !m.ents.iter().any(|e| (e.x, e.y) == (a, b))))
            .filter(|&(x, y)| !roads || round(x, y, 2).any(|(a, b)| m.tile(a, b) == ':'))
            .filter(|&(x, y)| !m.ents.iter().any(|e| (e.sym as u32) >= 0xE810 && (e.sym as u32) < 0xE820 && (e.x - x).abs().max((e.y - y).abs()) < 8))
            .min_by_key(|&(x, y)| ((x - by.0).abs() + (y - by.1).abs(), y, x))
    }

    /// By what name the dead are known: a posted guard is one of many who are called so.
    pub(crate) fn grave(&self, npc: &str) -> String {
        if npc.starts_with("law_watch") {
            format!("{npc}@{}", self.map.id)
        } else {
            npc.to_string()
        }
    }

    /// Is this person gone (dead, and nobody has taken their place)?
    pub(crate) fn gone(&self, npc: &str) -> bool {
        self.fell(npc) && !folk::sheet(&self.db, npc, self.map.level.max(1)).essential
    }

    /// Were they killed, and nobody has taken their place?
    pub(crate) fn fell(&self, npc: &str) -> bool {
        if self.save.dead.is_empty() {
            return false;
        }
        let Some(day) = self.save.dead.get(&self.grave(npc)) else { return false };
        let sprite = self.db.npcs.get(npc).map_or("", |n| n.sprite.as_str());
        let guard = npc.starts_with("law_watch") || super::life::groups(sprite).contains(&"guard");
        !guard || self.today() < day + REPLACED
    }

    // ------------------------------------------------------------ people

    /// A person is tapped while the leader sneaks: `true`, it was seen to.
    pub(crate) fn tapped_person(&mut self, ent: usize) -> bool {
        if self.is_down(ent) || self.sheet_of(ent).is_none() {
            return false;
        }
        self.path.clear();
        self.goal = None;
        self.onward = None;
        let e = &self.map.ents[ent];
        self.save.dir = facing(e.x - self.save.x, e.y - self.save.y);
        let line = if self.sleeps(ent) {
            "Asleep."
        } else if self.can_see(ent) {
            "Is looking at you."
        } else {
            "Has not noticed you."
        };
        self.mode = Mode::Deed(Box::new(Deed { ent, armed: false, line: line.into() }));
        self.touch(Dirty::Some);
        true
    }

    /// They as a foe.
    fn as_foe(&self, ent: usize) -> Option<String> {
        let (id, s) = self.sheet_of(ent)?;
        let n = self.db.npcs.get(&id)?;
        Some(format!("folk:{}:{}:{}:{}", n.sprite, s.level, s.role, n.name))
    }

    /// The guards on their feet who can see this place.
    fn guards_by(&self, at: (i32, i32), far: i32) -> Vec<usize> {
        let mut v: Vec<(i32, usize)> = self
            .people()
            .into_iter()
            .filter(|i| self.on_duty(*i))
            .map(|i| (((self.map.ents[i].x - at.0).abs()).max((self.map.ents[i].y - at.1).abs()), i))
            .filter(|(d, i)| *d <= far && self.sees((self.map.ents[*i].x, self.map.ents[*i].y), at))
            .collect();
        v.sort();
        v.into_iter().map(|(_, i)| i).collect()
    }

    /// A guard who can do something about it.
    fn on_duty(&self, i: usize) -> bool {
        let EntKind::Npc(id) = &self.map.ents[i].kind else { return false };
        self.is_guard(i) && !self.is_down(i) && !self.sleeps(i) && !["patient", "wounded"].iter().any(|w| id.contains(w))
    }

    pub(crate) fn attack(&mut self, ent: usize) {
        let Some((_, sheet)) = self.sheet_of(ent) else { return };
        if sheet.spared {
            return;
        }
        let seen = self.crime(Crime::Assault, Some(ent));
        self.heart_hurt(ent);
        let e = &self.map.ents[ent];
        let mut who = vec![ent];
        who.extend(self.guards_by((e.x, e.y), 7).into_iter().filter(|i| *i != ent).take(2));
        let foes: Vec<String> = who.iter().filter_map(|i| self.as_foe(*i)).collect();
        self.crimes.fight = Some(LawFight::Attack { who, seen });
        self.start_fight(&foes, false, true, false);
    }

    /// These were beaten: the tale needs some of them, who get up again; the others are dead.
    /// What to tell of it, and how many are dead.
    fn beaten(&mut self, who: &[usize]) -> (Vec<Stmt>, i32) {
        let (mut out, mut dead) = (Vec::new(), 0);
        for &i in who {
            let Some((id, s)) = self.sheet_of(i) else { continue };
            let name = self.db.npcs.get(&id).map_or(id.clone(), |n| n.name.clone());
            if s.essential {
                self.crimes.down.insert(i, self.now_ms + DOWN_MS);
                self.crimes.grudge.insert(id.clone());
                self.save.taken.insert(format!("wary:{}", self.grave(&id)), self.today());
                out.push(told(format!("{name} is down on one knee.")));
                if let Some(text) = self.line_for("law_yield", i) {
                    out.push(Stmt::Say { who: id, text });
                }
                continue;
            }
            dead += 1;
            // (What is round their neck as well.)
            let has = self.belongings(i);
            let grave = self.grave(&id);
            self.save.dead.insert(grave.clone(), self.today());
            out.push(told(format!("{name} is dead.")));
            // (The purse that is won in the fight is a part of theirs.)
            let had = self.as_foe(i).and_then(|f| self.db.monsters.get(&f).map(|m| m.stats[7])).unwrap_or(0);
            for (item, n) in has {
                if item != "gold" {
                    out.push(Stmt::Give(item, n));
                } else if s.gold > had {
                    out.push(Stmt::Gold(s.gold - had));
                }
            }
            // Whoever stands here next was never robbed.
            self.save.taken.retain(|k, _| k.strip_prefix(&grave).is_none_or(|r| !r.starts_with(':')) && k.strip_prefix("wary:") != Some(&grave));
        }
        (out, dead)
    }

    /// A fight the law had to do with is over. `true`: that has been seen to.
    pub(crate) fn law_fight_over(&mut self, won: bool, lost: bool) -> bool {
        let Some(f) = self.crimes.fight.take() else { return false };
        self.vm = None;
        self.pending.clear();
        self.mode = Mode::Field;
        for h in &mut self.save.heroes {
            h.hp = h.hp.max(1);
        }
        let mut b = Vec::new();
        match f {
            LawFight::Attack { who, seen } => {
                if won {
                    let folk = !self.is_guard(who[0]);
                    let (tell, dead) = self.beaten(&who);
                    b.extend(tell);
                    let victim_lives = self.is_down(who[0]);
                    if victim_lives && !seen {
                        self.want(Crime::Assault.bounty());
                    }
                    if dead > 0 && (seen || who.len() > 1 || victim_lives) {
                        self.want(Crime::Murder.bounty() * dead);
                        self.save.set("law_killed", 1);
                    }
                    let near = self.people().into_iter().filter(|i| !who.contains(i) && self.off(*i) <= 9 && !self.is_any(*i, &["animal".into(), "ghost".into()])).min_by_key(|i| self.off(*i));
                    if let Some((i, line)) = near.filter(|_| seen && dead > 0).and_then(|i| Some((i, self.line_for(Crime::Murder.shout(), i)?))) {
                        self.emote_and_say(Some(i), "alert", &line);
                    }
                    if folk && dead > 0 {
                        // Those who walk along have eyes too.
                        if let Some((who, text)) = self.pick_line("law_after", |g, w| g.save.party.iter().any(|p| p == w)) {
                            b.push(Stmt::Say { who, text });
                        }
                    }
                } else {
                    if !seen {
                        self.want(Crime::Assault.bounty());
                    }
                    if let Some((id, _)) = self.sheet_of(who[0]) {
                        self.crimes.grudge.insert(id);
                    }
                    self.crimes.quiet = 8;
                }
            }
            LawFight::Arrest { who } => {
                let n = who.len() as i32;
                if won {
                    let (tell, dead) = self.beaten(&who);
                    b.extend(tell);
                    if dead > 0 {
                        self.save.set("law_killed", 1);
                    }
                    self.want(250 * n);
                } else {
                    self.want(Crime::Assault.bounty());
                    self.crimes.quiet = 14;
                }
                if self.map.id == JAIL && won {
                    self.crimes.awake = false;
                }
            }
        }
        if lost {
            if self.land().is_some() {
                self.prison(true);
                return true;
            }
            b = vec![told("You wake up on the ground. Nobody helped you up.")];
        }
        self.run(Rc::new(b));
        true
    }

    /// Someone is spoken to. `true`: the law has had its say, and they say nothing else.
    pub(crate) fn law_talk(&mut self, i: usize) -> bool {
        let Some((id, _)) = self.sheet_of(i) else { return false };
        if id == "law_warder" && !self.is_down(i) && self.save.var("law_open") != 0 {
            self.wake(i);
            return true;
        }
        if self.is_down(i) {
            if let Some(text) = self.line_for("law_down", i) {
                self.say(&id, &text);
            }
            return true;
        }
        if self.wanted() > 0 && self.on_duty(i) && self.may_stop() {
            self.arrest(i);
            return true;
        }
        if self.crimes.grudge.remove(&id) {
            if let Some(text) = self.line_for("law_grudge", i) {
                self.pending.push_back(Stmt::Say { who: id, text });
            }
        }
        false
    }

    // ------------------------------------------------------------ stealing

    /// Do people live or work here, whose things these are?
    pub(super) fn owned(&self) -> bool {
        self.map.kind == "interior" && self.map.id != JAIL && self.map.ents.iter().any(|e| matches!(e.kind, EntKind::Npc(_)))
    }

    /// Anything else is tapped while the leader sneaks and stands beside it.
    pub(crate) fn tapped_thing(&mut self, x: i32, y: i32) -> bool {
        if self.coffer() == Some((x, y)) {
            self.path.clear();
            self.open_coffer();
            return true;
        }
        let tile = self.map.tile(x, y);
        if !matches!(tile, 'k' | 'j' | 'u' | 'x' | 'p') || !self.owned() || self.ent_at(x, y).is_some_and(|e| !matches!(e.kind, EntKind::Mark)) {
            return false;
        }
        self.path.clear();
        self.goal = None;
        self.onward = None;
        self.save.dir = facing(x - self.save.x, y - self.save.y);
        self.touch(Dirty::Some);
        let key = format!("{}:{x},{y}", self.map.id);
        let today = self.today();
        if self.save.taken.get(&key).is_some_and(|d| today < d + REFILL) {
            self.notice("Nothing left in there.");
            return true;
        }
        self.save.taken.insert(key, today);
        let (item, gold) = self.what_is_in(tile);
        let mut worth = gold;
        let mut got = Vec::new();
        if gold > 0 {
            self.save.gold += gold;
            got.push(format!("{gold} gold"));
        }
        if let Some(it) = item.and_then(|i| self.db.clone().items.get(i).cloned()) {
            self.save.give(&it.id, 1);
            *self.save.stolen.entry(it.id.clone()).or_insert(0) += 1;
            worth += it.price;
            got.push(it.name);
        }
        if got.is_empty() {
            let nothing = match tile {
                'k' => ["Dust.", "Plates. Chipped ones.", "Somebody's darning."],
                'j' => ["Pickled something.", "Empty jars.", "Lard."],
                'u' => ["Water.", "Turnips.", "An empty barrel."],
                'x' => ["Straw.", "Nails and straw.", "Old sacks."],
                _ => ["A dead spider.", "Buttermilk.", "Empty."],
            };
            let n = self.save.rand(3) as usize;
            self.notice(nothing[n]);
            self.practise("hands", 1);
            return true;
        }
        let seen = self.crime(Crime::Theft(worth), None);
        self.practise("hands", if seen { 1 } else { 3 });
        if seen {
            if let Some(i) = self.guards_by((self.save.x, self.save.y), 6).into_iter().find(|i| self.can_see(*i)) {
                if self.may_stop() {
                    self.arrest(i);
                    return true;
                }
            }
        }
        self.notice(&format!("Took {}.", got.join(" and ")));
        true
    }

    /// What someone who lives here keeps in one of these.
    fn what_is_in(&mut self, tile: char) -> (Option<&'static str>, i32) {
        let level = self.map.level.max(1);
        let is = |names: &[&str]| names.contains(&self.map.theme.as_str());
        let books = is(&["library", "abbey", "asterane", "colophon"]);
        let metal = is(&["forge", "dvarrin", "mine"]);
        let sea = is(&["ship", "port", "seacave"]);
        // From the plain to the dear: how far up depends on the place.
        let pool: &[&'static str] = match tile {
            'k' if books => &["vellum_scrap", "vellum_scrap", "ink_vial", "wax_seal", "ink_flask"],
            'k' if metal => &["slag_chunk", "ember_coal", "rune_chip", "silver_ingot"],
            'k' => &["straw_button", "old_coin", "wax_seal", "ink_vial", "gemstone"],
            'j' => &["empty_jar", "strong_tea", "burn_balm", "antidote", "tincture", "salve", "draught"],
            'u' if sea => &["travel_bread", "sea_glass", "sea_glass", "pearl"],
            'u' => &["travel_bread", "well_water", "travel_bread", "strong_tea"],
            'x' if metal => &["slag_chunk", "ember_coal", "spark_stone", "rune_chip", "silver_ingot"],
            'x' if sea => &["sea_glass", "lockpick", "fire_flask", "pearl"],
            'x' => &["straw_button", "travel_bread", "lockpick", "spark_stone", "smoke_bomb", "fire_flask"],
            _ => &["straw_button", "hollow_acorn", "old_coin", "wisp_wick"],
        };
        let roll = self.save.rand(100);
        let gold = if roll >= 70 { 1 + level / 3 + self.save.rand(3 + level) } else { 0 };
        if !(25..85).contains(&roll) {
            return (None, gold);
        }
        let far = (2 + level as usize / 5).clamp(2, pool.len());
        let k = self.save.rand(far as i32) as usize;
        (pool.get(k).copied().filter(|i| self.db.items.contains_key(i)), gold)
    }

    /// So many of these the party has, those that are worn as well.
    fn held(&self, item: &str) -> i32 {
        self.save.count(item) + self.save.heroes.iter().flat_map(|h| h.worn()).filter(|w| *w == item).count() as i32
    }

    /// One of these is another thing now (forged, enchanted): was it a stolen one?
    pub(crate) fn turned_into(&mut self, was: &str, is: &str) {
        let held = self.held(was);
        if let Some(n) = self.save.stolen.get_mut(was).filter(|n| **n > held) {
            *n = held;
            *self.save.stolen.entry(is.to_string()).or_insert(0) += 1;
        }
        self.save.stolen.retain(|_, n| *n > 0);
    }

    /// So many of these are not theirs.
    pub(crate) fn hot(&self, item: &str) -> i32 {
        self.save.stolen.get(item).copied().unwrap_or(0).min(self.save.count(item))
    }

    /// One of them has gone to somebody who does not ask.
    pub(crate) fn cooled(&mut self, item: &str) {
        if let Some(n) = self.save.stolen.get_mut(item) {
            *n -= 1;
            if *n <= 0 {
                self.save.stolen.remove(item);
            }
        }
    }

    /// Does this shop buy what fell off a cart?
    pub(crate) fn fence(&self, shop: &str) -> bool {
        shop.contains("fence") || folk::hold_of(shop).is_some_and(|h| h.0 == "isles")
    }

    // ------------------------------------------------------------ the guards

    /// The leader took a step (after what is stepped on has had its say).
    pub(crate) fn law_step(&mut self) {
        if !self.save.stolen.is_empty() {
            let mut stolen = std::mem::take(&mut self.save.stolen);
            stolen.retain(|i, n| {
                *n = (*n).min(self.held(i));
                *n > 0
            });
            self.save.stolen = stolen;
        }
        if self.save.sneak {
            // Who has just caught sight of them wonders.
            let now: BTreeSet<usize> = self.people().into_iter().filter(|i| self.can_see(*i)).collect();
            if let Some(i) = now.iter().copied().find(|i| !self.crimes.eyes.contains(i)) {
                self.emote(Some(i), "question");
            }
            self.crimes.eyes = now;
        }
        if self.map.id == JAIL {
            self.jail_step();
            return;
        }
        self.crimes.quiet = (self.crimes.quiet - 1).max(0);
        if self.crimes.quiet > 0 || self.wanted() <= 0 || !self.may_stop() {
            return;
        }
        if let Some(i) = self.guards_by((self.save.x, self.save.y), 5).into_iter().find(|i| self.can_see(*i)) {
            self.arrest(i);
        }
    }

    /// Is this a moment at which a guard may stop them?
    fn may_stop(&self) -> bool {
        self.in_field() && self.vm.is_none() && self.pending.is_empty() && self.land().is_some() && matches!(self.map.kind.as_str(), "town" | "interior" | "field") && self.map.id != JAIL && !self.auto_win
    }

    /// The guard has something to say to them.
    fn arrest(&mut self, i: usize) {
        let Some((id, _)) = self.sheet_of(i) else { return };
        let Some(hold) = self.land() else { return };
        let sum = self.wanted().max(1);
        self.path.clear();
        self.goal = None;
        self.onward = None;
        self.hush();
        let (dx, dy) = (self.save.x - self.map.ents[i].x, self.save.y - self.map.ents[i].y);
        self.facing.insert(i, facing(dx, dy));
        self.save.dir = facing(-dx, -dy);
        self.emote(Some(i), "anger");
        self.crimes.guard = Some(i);
        let size = match sum {
            0..=149 => "small",
            150..=999 => "mid",
            _ if self.save.var("law_killed") != 0 => "big",
            _ => "mid",
        };
        // What they begin with: something from here that was not heard yet, else from anywhere.
        let known = |g: &Game, s: &String| g.save.heard.iter().rposition(|h| *h == super::life::line_id(s));
        let from = |at: &str| {
            let p = format!("law_stop_{at}_{size}_");
            self.db.scripts.keys().filter(|k| k.starts_with(&p)).cloned().collect::<Vec<_>>()
        };
        let (here, any) = (from(hold), from("any"));
        let fresh: Vec<String> = here.iter().filter(|s| known(self, s).is_none()).cloned().collect();
        let fresh = if fresh.is_empty() { any.iter().filter(|s| known(self, s).is_none()).cloned().collect() } else { fresh };
        let first = if fresh.is_empty() { here.into_iter().chain(any).min_by_key(|s| known(self, s)) } else { fresh.get(self.rand_free(fresh.len() as i32) as usize).cloned() };
        let bribe = 20 + sum / 2;
        let times = self.save.var("law_times") + 1;
        let hot = self.save.stolen.keys().any(|i| self.held(i) > 0);
        for (name, v) in [("law_times", times), ("law_sum", sum), ("law_can_pay", (self.save.gold >= sum) as i32), ("law_can_bribe", (sum <= 400 && self.save.gold >= bribe) as i32), ("law_can_talk", (sum < 200) as i32), ("law_hot", hot as i32), ("law_ok", 0)] {
            self.save.set(name, v);
        }
        let mut b = Vec::new();
        for s in first.iter().map(|s| s.as_str()).chain(["law_ask"]) {
            if let Some(s) = self.db.scripts.get(s) {
                b.extend(voiced(self, s, &id, sum, bribe).iter().cloned());
            }
        }
        if let Some(s) = first {
            self.remember(&s);
        }
        self.run(Rc::new(b));
    }

    /// All is settled: nothing is wanted any more, and what was kept of theirs comes back.
    fn settle(&mut self) {
        if let Some(h) = self.land() {
            self.save.bounty.remove(h);
            self.save.set("law_killed", 0);
        }
        if self.map.id != JAIL {
            self.unlock_evidence();
        }
        if self.map.id != JAIL {
            self.save.jail = None;
        }
    }

    /// Their things are theirs again. Were there any?
    fn unlock_evidence(&mut self) -> bool {
        let Some(j) = &mut self.save.jail else { return false };
        let ev = std::mem::take(&mut j.evidence);
        for (i, n) in &ev {
            self.save.give(i, *n);
        }
        !ev.is_empty()
    }

    /// Give up what is not theirs.
    fn give_up_goods(&mut self) {
        let db = self.db.clone();
        for (i, n) in std::mem::take(&mut self.save.stolen) {
            let bag = n.min(self.save.count(&i));
            if bag > 0 {
                self.save.give(&i, -bag);
            }
            // What they have on they take off.
            let mut left = n - bag;
            for h in &mut self.save.heroes {
                let [a, b] = &mut h.charms;
                for slot in [&mut h.weapon, &mut h.armor] {
                    if left > 0 && slot.as_ref() == Some(&i) {
                        *slot = None;
                        left -= 1;
                    }
                }
                for slot in [a, b] {
                    if left > 0 && *slot == i {
                        slot.clear();
                        left -= 1;
                    }
                }
                let s = h.stats(&db);
                (h.hp, h.mp) = (h.hp.min(s[0]), h.mp.min(s[1]));
            }
        }
    }

    /// `law <what>` in a script.
    pub(crate) fn law(&mut self, what: &str) {
        match what {
            // The nearest guard stops them, whatever they were doing.
            "stop" => {
                if let Some(i) = self.guards_by((self.save.x, self.save.y), 16).first().copied() {
                    if self.wanted() == 0 {
                        self.want(40);
                    }
                    self.arrest(i);
                }
            }
            "pay" => {
                let sum = self.wanted();
                self.save.gold = (self.save.gold - sum).max(0);
                self.give_up_goods();
                self.settle();
            }
            "bribe" => {
                // Some of them are honest, and stay so.
                let honest = self.crimes.guard.and_then(|i| self.sheet_of(i)).is_some_and(|(id, _)| super::life::line_id(&id) % 4 == 0);
                self.save.set("law_ok", !honest as i32);
                if !honest {
                    self.save.gold = (self.save.gold - 20 - self.wanted() / 2).max(0);
                    self.settle();
                }
            }
            "talk" => {
                let rep = self.land().map_or(0, |h| self.save.var(&format!("rep.{}", friend(h))));
                let luck = self.save.active().first().map_or(0, |h| h.stats(&self.db)[7]);
                let chance = (28 + rep * 2 + luck / 2 + self.skill("hands") / 2 - self.wanted() / 6).clamp(5, 85);
                let ok = self.save.rand(100) < chance;
                self.save.set("law_ok", ok as i32);
                if ok {
                    self.settle();
                }
            }
            "resist" => {
                let at = (self.save.x, self.save.y);
                let mut who: Vec<usize> = self.crimes.guard.into_iter().filter(|i| *i < self.map.ents.len()).collect();
                who.extend(self.guards_by(at, 8).into_iter().filter(|i| Some(*i) != self.crimes.guard));
                who.truncate(3);
                let foes: Vec<String> = who.iter().filter_map(|i| self.as_foe(*i)).collect();
                if foes.is_empty() {
                    return;
                }
                self.crimes.fight = Some(LawFight::Arrest { who });
                self.start_fight(&foes, false, true, false);
            }
            "prison" => self.prison(false),
            "serve" => self.serve(),
            "door" => {
                let level = self.map.level.clamp(1, 2);
                super::lock::start_door(self, level, "law_door_open");
            }
            "unlock" => self.cell_door(true),
            "evidence" => {
                let b = if self.unlock_evidence() { "law_evidence" } else { "law_evidence_none" };
                self.save.set("law_bag", 0);
                self.debug_run(b);
            }
            "back" => self.prison(false),
            // The warder has to be talked back to sleep.
            "hush" => {
                let chance = 45 + self.skill("hands") / 2;
                let ok = self.save.rand(100) < chance;
                self.save.set("law_ok", ok as i32);
                self.crimes.awake = !ok;
            }
            "out" => self.walk_out(),
            _ => {}
        }
        self.touch(Dirty::Some);
    }

    // ------------------------------------------------------------ prison

    /// The door of the cell: barred, or open.
    fn cell_door(&mut self, open: bool) {
        let spot = self.db.maps.get(JAIL).map(world::from_def).and_then(|m| m.find('D'));
        let Some((x, y)) = spot else { return };
        self.save.tiles.retain(|t| t.0 != JAIL);
        let ch = if open { '+' } else { 'f' };
        self.save.tiles.push((JAIL.into(), x, y, ch));
        self.save.set("law_open", open as i32);
        if self.map.id == JAIL {
            self.map.set(x, y, ch);
            // (As many tiles are changed as before: the picture has to be told.)
            self.dio_key.clear();
            self.land.0.clear();
            self.touch(Dirty::Screen);
        }
    }

    /// They are put away. `beaten`: carried in.
    fn prison(&mut self, beaten: bool) {
        let Some(hold) = self.land() else { return };
        if self.wanted() == 0 {
            self.want(Crime::Assault.bounty());
        }
        self.give_up_goods();
        let old = self.save.jail.take();
        let again = self.map.id == JAIL;
        let mut j = match old {
            Some(o) if again => Jail { days: (o.days + 1).min(7), ..o },
            o => Jail { hold: hold.into(), map: self.map.id.clone(), x: self.save.x, y: self.save.y, days: (self.wanted() / 100).clamp(1, 7), evidence: o.map_or_else(Default::default, |o| o.evidence) },
        };
        // What belongs to the tale stays with them: nobody knows what it is for.
        let db = self.db.clone();
        let theirs: Vec<(String, i32)> = self.save.items.iter().filter(|(i, _)| db.items.get(*i).is_some_and(|i| i.kind != "key")).map(|(i, n)| (i.clone(), *n)).collect();
        for (i, n) in theirs {
            self.save.items.remove(&i);
            let c = j.evidence.entry(i).or_insert(0);
            *c = (*c + n).min(99);
        }
        self.save.set("law_days", j.days);
        self.save.set("law_bag", !j.evidence.is_empty() as i32);
        self.save.set("law_carried", beaten as i32);
        self.save.jail = Some(j);
        self.vm = None;
        self.pending.clear();
        self.mode = Mode::Field;
        self.crimes.awake = false;
        self.cell_door(false);
        self.go(JAIL, "A");
        let first = if again { vec!["law_in_again".to_string(), "law_in_rest".into()] } else { vec!["law_in".to_string(), format!("law_in_{hold}"), "law_in_rest".into()] };
        let b: Vec<Stmt> = first.iter().filter_map(|s| self.db.scripts.get(s)).flat_map(|b| voiced(self, b, "law_warder", 0, 0).iter().cloned().collect::<Vec<_>>()).collect();
        self.run(Rc::new(b));
    }

    /// They sleep on it until it is over.
    fn serve(&mut self) {
        let Some(j) = self.save.jail.clone() else { return };
        self.save.clock_shift += j.days * 1440;
        // Who lies on their back all day forgets a little.
        for s in self.save.skills.values_mut() {
            s.1 = s.1 * (10 - j.days.clamp(1, 7)) / 10;
        }
        self.unlock_evidence();
        self.save.bounty.remove(&j.hold);
        self.save.set("law_killed", 0);
        self.save.jail = None;
        let db = self.db.clone();
        self.save.heal_all(&db);
        self.leave_for(&j, "law_free", 10);
    }

    /// Out by the door, and nobody has said that they may.
    fn walk_out(&mut self) {
        let Some(mut j) = self.save.jail.take() else { return };
        *self.save.bounty.entry(j.hold.clone()).or_insert(0) += 100;
        if !j.evidence.is_empty() {
            j.days = 0;
            self.save.jail = Some(j.clone());
        }
        self.practise("hands", 8);
        self.leave_for(&j, "law_escaped", 30);
    }

    fn leave_for(&mut self, j: &Jail, script: &str, quiet: i32) {
        self.save.tiles.retain(|t| t.0 != JAIL);
        self.save.set("law_open", 0);
        self.vm = None;
        self.pending.clear();
        self.mode = Mode::Field;
        self.go(&j.map, &format!("{},{}", j.x, j.y));
        self.crimes.quiet = quiet;
        self.run(Rc::new(vec![Stmt::Run(script.into())]));
    }

    /// Past the warder: he sleeps lightly.
    fn jail_step(&mut self) {
        let w = self.map.ents.iter().position(|e| matches!(&e.kind, EntKind::Npc(id) if id == "law_warder"));
        let Some(w) = w.filter(|i| self.save.var("law_open") != 0 && !self.is_down(*i)) else { return };
        let d = self.off(w);
        // (In the cell, with the door ajar, nothing is to be heard.)
        let inside = self.map.find('D').is_some_and(|p| self.save.y <= p.1);
        if inside || self.vm.is_some() {
            return;
        }
        if self.crimes.awake {
            if self.can_see(w) || d <= 3 {
                self.wake(w);
            }
            return;
        }
        let chance = if self.save.sneak { [14, 9, 5, 2, 0][d.clamp(1, 5) as usize - 1] - self.skill("hands") / 8 } else { [70, 50, 34, 20, 10][d.clamp(1, 5) as usize - 1] };
        if d <= 6 && self.save.rand(100) < chance {
            self.wake(w);
        }
    }

    fn wake(&mut self, w: usize) {
        self.path.clear();
        self.onward = None;
        self.goal = None;
        self.crimes.awake = true;
        self.crimes.guard = Some(w);
        let e = &self.map.ents[w];
        self.facing.insert(w, facing(self.save.x - e.x, self.save.y - e.y));
        self.emote(Some(w), "alert");
        self.debug_run("law_wakes");
    }

    // ------------------------------------------------------------ for pictures and tests

    pub fn debug_law(&mut self, what: &str) {
        self.law(what);
    }
    pub fn debug_emote(&mut self, what: &str) {
        self.emote(None, what);
    }
    pub fn debug_shop(&mut self, id: &str) {
        if let Some(s) = self.db.shops.get(id) {
            self.mode = Mode::Shop(Box::new(super::menu::ShopUi::new(s.clone())));
        }
    }
    /// The one nearest to the leader was beaten in a fight.
    pub fn debug_beat(&mut self) {
        if let Some(i) = self.people().into_iter().min_by_key(|i| self.off(*i)) {
            self.attack(i);
            self.end_fight(true, false, false, true);
        }
    }
    /// Open the panel for the person nearest to the leader.
    pub fn debug_deed(&mut self) {
        if let Some(i) = self.people().into_iter().min_by_key(|i| self.off(*i)) {
            self.tapped_person(i);
        }
    }
}

/// Whose good word counts with the guards of a country.
fn friend(hold: &str) -> &'static str {
    match hold {
        "caldermark" => "crown",
        "thornwald" => "wardens",
        "deepholds" => "graven",
        "qasreth" => "calligarchy",
        "coast" | "isles" => "flag",
        "pale" => "monks",
        "gloamfen" => "marginals",
        _ => "lodge",
    }
}
