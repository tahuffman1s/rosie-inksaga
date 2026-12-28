//! What people do when nothing is asked of them: they talk to each other, to animals and
//! to themselves in small bubbles, and say something to who comes by. The lines are in
//! `[bark]` blocks (docs/CONTENT.md); each says who may speak it, where and when. A line
//! that was heard is not heard again before hundreds of others were. Some of them give
//! something away: a thing hidden near by, a quest nobody would have told.

use super::stage::{Act, Actor};
use super::{diorama, facing, Game, FOOT, PAGE_H, PAGE_W, PERSON, VIEW};
use crate::db::{Bark, EntKind};
use crate::gfx::{self, rect, Sprite, CLEAR};
use rosie_app::rosie_ui::canvas::Canvas;
use rosie_app::rosie_ui::text::Align;
use std::collections::{HashMap, VecDeque};
use std::rc::Rc;

/// How long a bubble comes, and how long it takes to go (ms).
pub const COMES_MS: u64 = 180;
pub const GOES_MS: u64 = 1500;
/// How long one sees what someone feels.
const FEELS_MS: u64 = 1700;
/// So many lines are remembered as heard.
const HEARD: usize = 700;

struct Bubble {
    /// The thing of the map who speaks; `None`: someone of the party, over the leader.
    who: Option<usize>,
    spr: Rc<Sprite>,
    since: u64,
    life: u64,
}

struct Turn {
    at: u64,
    who: Option<usize>,
    text: String,
}

#[derive(Default)]
pub(crate) struct Life {
    bubbles: Vec<Bubble>,
    queue: VecDeque<Turn>,
    next: u64,
    /// The bark that is being said, for what it brings about when it has been said.
    said: Option<(Rc<Bark>, u64)>,
    /// When each person last spoke to the player.
    greeted: HashMap<usize, u64>,
}

/// The groups a person of this sprite belongs to, besides the sprite's own name.
pub fn groups(sprite: &str) -> &'static [&'static str] {
    match sprite.strip_prefix("char.").unwrap_or(sprite) {
        "villager_m" | "villager_f" | "farmer" | "merchant" | "innkeeper" | "smith" | "bard" | "sailor" => &["folk", "grown"],
        "noble_m" | "noble_f" => &["noble", "grown"],
        "child_m" | "child_f" => &["child"],
        "elder_m" | "elder_f" => &["elder", "folk", "grown"],
        "guard" | "knight" | "qasrethi_guard" | "dvarrin_guard" | "sylvar_warden" => &["guard", "grown"],
        "scholar" | "mage" => &["learned", "grown"],
        "monk" | "priest" => &["holy", "grown"],
        "sylvar_m" | "sylvar_f" => &["sylvar", "grown"],
        "dvarrin_m" | "dvarrin_f" => &["dvarrin", "grown"],
        "murkin_a" | "murkin_b" => &["murkin", "grown"],
        "qasrethi_m" | "qasrethi_f" => &["qasrethi", "folk", "grown"],
        "pirate" | "thief" => &["rogue", "grown"],
        "merrow" => &["merrow", "grown"],
        "serrak" => &["serrak", "grown"],
        "ghost" | "faded" => &["ghost"],
        "dog" | "cat" | "horse" | "cow" => &["animal", "beast"],
        "chicken" | "crow" => &["animal", "bird"],
        "frog" | "piglet" | "duchess" => &["animal"],
        s if s.starts_with("mon.") => &["animal"],
        _ => &[],
    }
}

/// All of them, for the checker.
pub const GROUPS: [&str; 19] = ["folk", "grown", "noble", "child", "elder", "guard", "learned", "holy", "sylvar", "dvarrin", "murkin", "qasrethi", "rogue", "merrow", "serrak", "ghost", "animal", "beast", "bird"];

/// What someone does with themselves while they stand there.
#[derive(Clone, Copy, Debug, Default, PartialEq, Eq)]
pub enum Idle {
    #[default]
    None,
    /// Looks left and right now and then, and nods.
    Look,
    /// Cannot stand still.
    Hop,
    /// Pecks at the ground.
    Peck,
    /// Turns round and lies in wait.
    Pet,
    /// Has something to do with their hands.
    Work,
    /// Shifts from one foot to the other.
    Guard,
    /// Does not quite touch the ground.
    Float,
}

pub fn idle_of(sprite: &str) -> Idle {
    match sprite.strip_prefix("char.").unwrap_or(sprite) {
        "child_m" | "child_f" | "murkin_a" | "murkin_b" | "frog" => Idle::Hop,
        "chicken" | "crow" | "piglet" | "mon.quillboar" => Idle::Peck,
        "dog" | "cat" | "horse" | "cow" => Idle::Pet,
        "smith" | "farmer" | "innkeeper" | "bard" => Idle::Work,
        "guard" | "knight" | "qasrethi_guard" | "dvarrin_guard" | "sylvar_warden" => Idle::Guard,
        "ghost" | "faded" => Idle::Float,
        s if s.starts_with("mon.") => Idle::None,
        _ => Idle::Look,
    }
}

pub(super) fn line_id(text: &str) -> u32 {
    text.bytes().fold(2_166_136_261u32, |a, b| (a ^ b as u32).wrapping_mul(16_777_619))
}

impl Game {
    pub(crate) fn hush(&mut self) {
        self.life = Life { next: self.now_ms + 1800, ..Default::default() };
    }

    fn sprite_kind(&self, i: usize) -> Option<(&str, &str)> {
        let EntKind::Npc(id) = &self.map.ents.get(i)?.kind else { return None };
        let n = self.db.npcs.get(id)?;
        Some((id.as_str(), n.sprite.strip_prefix("char.").unwrap_or(&n.sprite)))
    }

    /// Is this one of those: by id, by sprite, or by group?
    pub(super) fn is_any(&self, i: usize, names: &[String]) -> bool {
        let Some((id, sprite)) = self.sprite_kind(i) else { return false };
        names.iter().any(|n| n == id || n == sprite || groups(sprite).contains(&n.as_str()))
    }

    fn here(&self, b: &Bark) -> bool {
        let region = self.map.id.split('_').next().unwrap_or("");
        b.at.is_empty() || b.at.iter().any(|a| *a == self.map.id || a == region || *a == self.map.theme || *a == self.map.kind)
    }

    /// Those who stand on the page and are awake to talk.
    pub(super) fn people(&self) -> Vec<usize> {
        (0..self.map.ents.len()).filter(|i| matches!(self.map.ents[*i].kind, EntKind::Npc(_)) && self.seen(self.map.ents[*i].x, self.map.ents[*i].y) && self.ent_live(&self.map.ents[*i])).collect()
    }

    fn apart(&self, a: usize, b: (i32, i32)) -> i32 {
        let e = &self.map.ents[a];
        (e.x - b.0).abs().max((e.y - b.1).abs())
    }

    /// The lines of a bark not heard lately.
    fn fresh<'a>(&self, b: &'a Bark) -> Vec<&'a String> {
        b.lines.iter().filter(|l| !self.save.heard.contains(&line_id(l))).collect()
    }

    pub(super) fn remember(&mut self, line: &str) {
        self.save.heard.push(line_id(line));
        let over = self.save.heard.len().saturating_sub(HEARD);
        self.save.heard.drain(..over);
    }

    /// Something to say for one of the map, or for the party (`None`): the bark, the line,
    /// and who it is said to.
    fn choose(&mut self, who: Option<usize>, near: bool, people: &[usize]) -> Option<(Rc<Bark>, String, Option<usize>)> {
        let db = self.db.clone();
        let env = self.env();
        let mut all: Vec<(i32, &Rc<Bark>, Option<usize>)> = Vec::new();
        for b in db.barks.iter().filter(|b| b.near == near && !b.talk && self.here(b)) {
            let speaks = match who {
                Some(i) => self.is_any(i, &b.who),
                None => b.who.iter().any(|w| w != "wren" && self.save.party.contains(w)) || (b.who.iter().any(|w| w == "wren")),
            };
            // A thing given away once is given away.
            if !speaks || b.once.as_ref().is_some_and(|f| self.save.var(f) != 0) || !b.cond.as_ref().is_none_or(|c| c.eval(&env)) {
                continue;
            }
            let to = if b.with.is_empty() {
                None
            } else {
                let me = who.map(|i| (self.map.ents[i].x, self.map.ents[i].y)).unwrap_or((self.save.x, self.save.y));
                let Some(p) = people.iter().copied().filter(|p| Some(*p) != who && self.apart(*p, me) <= 6 && self.is_any(*p, &b.with)).min_by_key(|p| self.apart(*p, me)) else { continue };
                Some(p)
            };
            if self.fresh(b).is_empty() {
                continue;
            }
            // What is about someone, or about now, before what can always be said.
            let own = who.and_then(|i| self.sprite_kind(i)).is_some_and(|(id, _)| b.who.iter().any(|w| w == id));
            let weight = 2 + if b.once.is_some() { 14 } else { 0 } + if own { 8 } else { 0 } + if b.cond.is_some() { 4 } else { 0 } + if to.is_some() { 4 } else { 0 } + if b.at.is_empty() { 0 } else { 2 };
            all.push((weight, b, to));
        }
        let total: i32 = all.iter().map(|a| a.0).sum();
        if total == 0 {
            return None;
        }
        let mut roll = self.rand_free(total);
        let (_, b, to) = all.into_iter().find(|a| {
            roll -= a.0;
            roll < 0
        })?;
        let lines = self.fresh(b);
        let line = lines[self.rand_free(lines.len() as i32) as usize].clone();
        Some((b.clone(), line, to))
    }

    /// A number that has nothing to do with the tale (its dice are not touched).
    pub(super) fn rand_free(&self, n: i32) -> i32 {
        let mut x = self.rand.get();
        x ^= x << 13;
        x ^= x >> 7;
        x ^= x << 17;
        self.rand.set(x);
        ((x >> 16) % n.max(1) as u64) as i32
    }

    /// Say it: each part of the line (parted by ` / `) by one of the two in turn.
    pub(super) fn begin_bark(&mut self, who: Option<usize>, to: Option<usize>, b: Rc<Bark>, line: String) {
        if who.is_some() {
            self.remember(&line);
        }
        let mut at = self.now_ms;
        for (k, part) in line.split(" / ").enumerate() {
            let speaker = if k % 2 == 1 && to.is_some() { to } else { who };
            self.life.queue.push_back(Turn { at, who: speaker, text: part.trim().to_string() });
            at += 1500 + part.chars().count() as u64 * 42;
        }
        // They look at each other.
        let place = |g: &Game, i: Option<usize>| i.map(|i| (g.map.ents[i].x, g.map.ents[i].y)).unwrap_or((g.save.x, g.save.y));
        let (a, c) = (place(self, who), place(self, if b.near { None } else { to }));
        if let (Some(i), true) = (who, b.near || to.is_some()) {
            self.facing.insert(i, facing(c.0 - a.0, c.1 - a.1));
        }
        if let Some(i) = to {
            self.facing.insert(i, facing(a.0 - c.0, a.1 - c.1));
        }
        self.life.said = Some((b, at));
    }

    /// Time goes on for the talk of the street. Has the cast changed?
    pub(crate) fn live(&mut self) -> bool {
        let now = self.now_ms;
        let before = self.life.bubbles.len();
        self.life.bubbles.retain(|b| now < b.since + b.life);
        let mut new = self.life.bubbles.len() != before;
        new |= self.homeward();
        while self.life.queue.front().is_some_and(|t| t.at <= now) {
            let Some(t) = self.life.queue.pop_front() else { break };
            if t.who.is_some_and(|i| i >= self.map.ents.len()) {
                continue;
            }
            // One speaks at a time: who speaks again is done with what they said.
            self.life.bubbles.retain(|b| b.who != t.who);
            let text = t.text.replace("{wren}", &self.save.hero("wren").map_or("Wren".to_string(), |h| h.name.clone()));
            let spr = self.bubble(&text);
            let life = COMES_MS + 1500 + text.chars().count() as u64 * 55 + GOES_MS;
            self.life.bubbles.push(Bubble { who: t.who, spr, since: now, life });
            new = true;
        }
        if self.life.queue.is_empty() && self.life.said.as_ref().is_some_and(|s| s.1 <= now) {
            if let Some((b, _)) = self.life.said.take() {
                self.came_out(&b);
            }
        }
        if self.life.bubbles.is_empty() && self.life.queue.is_empty() && now >= self.life.next && self.vm.is_none() {
            self.life.next = now + 2200 + self.rand_free(4800) as u64;
            new |= self.pipe_up();
        }
        new
    }

    /// Show for a moment what someone (`None`: the leader) feels: `alert` `question` `heart`
    /// `note` `dots` `anger` `sleep` `coin`.
    pub(crate) fn emote(&mut self, who: Option<usize>, what: &str) {
        let spr = self.icon_bubble(what);
        self.life.bubbles.retain(|b| b.who != who);
        self.life.bubbles.push(Bubble { who, spr, since: self.now_ms, life: COMES_MS + FEELS_MS + GOES_MS / 2 });
    }

    /// The same, and then they say something.
    pub(crate) fn emote_and_say(&mut self, who: Option<usize>, what: &str, text: &str) {
        self.emote(who, what);
        self.life.queue.push_back(Turn { at: self.now_ms + 1100, who, text: text.to_string() });
    }

    /// What someone feels who is left to themselves.
    fn mood(&self, i: usize) -> Option<&'static str> {
        let is = |g: &str| self.is_any(i, &[g.to_string()]);
        if self.sleeps(i) {
            return Some("sleep");
        }
        let some: &[&str] = match () {
            _ if is("child") => &["heart", "note", "question"],
            _ if is("dog") || is("cat") => &["heart"],
            _ if is("animal") || is("ghost") => return None,
            _ if is("bard") => &["note"],
            _ if is("merchant") || is("innkeeper") => &["coin", "dots", "note"],
            _ if is("guard") => &["dots"],
            _ if is("learned") => &["question", "dots", "alert"],
            _ if is("elder") => &["heart", "dots"],
            _ => &["dots", "note", "question"],
        };
        Some(some[self.rand_free(some.len() as i32) as usize])
    }

    /// What shows on someone's face when they are spoken to. Not always.
    pub(crate) fn welcome(&mut self, i: usize) {
        if self.blind || self.auto_win || self.heart_welcome(i) || self.rand_free(100) >= 55 {
            return;
        }
        let what = if self.sleeps(i) { "alert" } else if self.is_any(i, &["child".into(), "dog".into(), "cat".into()]) { "heart" } else { ["alert", "question", "dots", "note"][self.rand_free(4) as usize] };
        self.emote(Some(i), what);
    }

    /// Someone has something to say, if anyone has.
    fn pipe_up(&mut self) -> bool {
        let people = self.people();
        // Now and then nobody says anything, and one sees it all the same.
        if !people.is_empty() && self.rand_free(100) < 24 {
            let i = people[self.rand_free(people.len() as i32) as usize];
            if let Some(what) = self.mood(i) {
                self.emote(Some(i), what);
                return true;
            }
        }
        // Nobody talks in their sleep.
        let people: Vec<usize> = people.into_iter().filter(|i| !self.sleeps(*i)).collect();
        let me = (self.save.x, self.save.y);
        let now = self.now_ms;
        // Whoever the player comes near may turn to them.
        let close = people.iter().copied().filter(|i| self.apart(*i, me) <= 3 && self.life.greeted.get(i).is_none_or(|t| now > t + 100_000)).min_by_key(|i| self.apart(*i, me));
        if let Some(i) = close {
            if self.rand_free(100) < 55 {
                self.life.greeted.insert(i, now);
                if let Some((b, line, _)) = self.choose(Some(i), true, &people) {
                    // They notice who it is, and then speak.
                    if self.rand_free(100) < 45 {
                        self.emote(Some(i), "alert");
                        self.begin_bark(Some(i), None, b, line);
                        for t in &mut self.life.queue {
                            t.at += 900;
                        }
                        if let Some(s) = &mut self.life.said {
                            s.1 += 900;
                        }
                        return true;
                    }
                    self.begin_bark(Some(i), None, b, line);
                    return self.live();
                }
            }
        }
        // Now and then it is one of the party.
        if people.is_empty() || self.rand_free(100) < 14 {
            if let Some((b, line, _)) = self.choose(None, false, &people) {
                let who = b.who.iter().find(|w| self.save.party.contains(w)).cloned().unwrap_or_default();
                let name = self.save.hero(&who).map_or(String::new(), |h| h.name.clone());
                self.remember(&line);
                let line = if who == "wren" { line } else { format!("{name}: {line}") };
                self.begin_bark(None, None, b, line);
                return self.live();
            }
        }
        for _ in 0..4 {
            if people.is_empty() {
                break;
            }
            let i = people[self.rand_free(people.len() as i32) as usize];
            if let Some((b, line, to)) = self.choose(Some(i), false, &people) {
                self.begin_bark(Some(i), to, b, line);
                return self.live();
            }
        }
        false
    }

    /// What was overheard may be of use.
    fn came_out(&mut self, b: &Bark) {
        let Some(flag) = &b.once else { return };
        if self.save.var(flag) != 0 {
            return;
        }
        self.save.set(flag, 1);
        match &b.quest {
            Some((q, stage)) if self.save.var(&format!("q.{q}")) < *stage => {
                self.save.set(&format!("q.{q}"), *stage);
                self.news = true;
                let name = self.db.quests.get(q).map_or(String::new(), |q| q.name.clone());
                self.save.tell(format!("You overheard something: {name}."));
                self.notice(&format!("You overheard a secret: {name}"));
            }
            _ => self.notice("You overheard a secret. Look around here."),
        }
        self.touch(super::Dirty::Some);
    }

    /// What someone says before what they have to say: about the hour, the weather, the
    /// news. Not always, and never twice the same.
    pub(crate) fn greeting(&mut self, i: usize) -> Option<String> {
        if self.blind || self.auto_win || self.rand_free(100) >= 60 {
            return None;
        }
        let db = self.db.clone();
        let env = self.env();
        let fits: Vec<&Rc<Bark>> = db.barks.iter().filter(|b| b.talk && self.here(b) && self.is_any(i, &b.who) && b.cond.as_ref().is_none_or(|c| c.eval(&env)) && !self.fresh(b).is_empty()).collect();
        if fits.is_empty() {
            return None;
        }
        let lines = self.fresh(fits[self.rand_free(fits.len() as i32) as usize]);
        let line = lines[self.rand_free(lines.len() as i32) as usize].clone();
        self.remember(&line);
        Some(line)
    }

    /// A bubble with these words, as a sprite of one dot a pixel.
    fn bubble(&mut self, text: &str) -> Rc<Sprite> {
        let style = &gfx::SMALL;
        let one = self.text.width(text, style) as i32 + 4;
        // Wide enough for few lines, and not wider than need be.
        let tw = if one <= 210 { one } else { (one / 2 + 24).clamp(170, 270) };
        let (_, th) = self.text.measure(text, style, Some(tw as u32), Some(5));
        let (w, h, tail) = (tw + 26, th as i32 + 16, 11);
        let mut c = Canvas::new(w as u32, (h + tail) as u32);
        c.fill(255);
        gfx::text_in(&mut c, &mut self.text, text, style, rect(13, 7, tw, th as i32 + 4), Align::Center, Some(5));
        edged(&c, w, h, tail)
    }

    /// A small one with a picture in it.
    fn icon_bubble(&mut self, what: &str) -> Rc<Sprite> {
        let (w, h, tail) = (46, 44, 11);
        let mut c = Canvas::new(w as u32, (h + tail) as u32);
        c.fill(255);
        if let Some(s) = self.sprites.get(&format!("icon.em.{what}")) {
            gfx::blit(&mut c, s, 7, 6, 2, gfx::Blit::default());
        }
        edged(&c, w, h, tail)
    }

    /// Bring the bubbles on, each over who speaks.
    pub(crate) fn cast_bubbles(&mut self) {
        let (ox, oy) = (self.page.0 * PAGE_W, self.page.1 * PAGE_H);
        let mut taken: Vec<rosie_app::rosie_platform::Rect> = Vec::new();
        for b in &self.life.bubbles {
            let (x, y) = match b.who {
                Some(i) => match self.map.ents.get(i) {
                    Some(e) if self.seen(e.x, e.y) => (e.x, e.y),
                    _ => continue,
                },
                None => (self.save.x, self.save.y),
            };
            let r = self.stage.dio.cam.standing((x - ox) as f32 + 0.5, (y - oy) as f32 + FOOT, PERSON);
            let (w, h) = (b.spr.w, b.spr.h);
            let left = (VIEW.x + r.x + r.w as i32 / 2 - w / 2).clamp(VIEW.x + 2, VIEW.x + diorama::VW - w - 2);
            let mut top = (VIEW.y + r.y - h + 2).max(VIEW.y + 70);
            // Not over what the other one says.
            for _ in 0..3 {
                let me = rect(left, top, w, h);
                if let Some(o) = taken.iter().find(|o| o.x < me.right() && me.x < o.right() && o.y < me.bottom() && me.y < o.bottom()) {
                    top = if o.y - h - 2 > VIEW.y { o.y - h - 2 } else { o.bottom() + 2 };
                }
            }
            taken.push(rect(left, top, w, h));
            let act = Act::Bubble { since: b.since, life: b.life };
            self.stage.cast.push(Actor::new(b.spr.clone(), left, top, 1, act, self.view()));
        }
    }

    /// The words in the bubbles now, for tests.
    #[cfg(test)]
    pub(crate) fn bubbles(&self) -> usize {
        self.life.bubbles.len()
    }
}

/// What is written on `c` (black and white), with the edge of a bubble round it.
fn edged(c: &Canvas, w: i32, h: i32, tail: i32) -> Rc<Sprite> {
    let mut px: Vec<u8> = c.pixels.iter().map(|p| if *p < 128 { 0 } else { 15 }).collect();
    // The edge: round at the corners, two dots thick, and a tail in the middle.
    let r = 9;
    for y in 0..h + tail {
        for x in 0..w {
            let (dx, dy) = ((r - x).max(x - (w - 1 - r)).max(0), (r - y).max(y - (h - 1 - r)).max(0));
            let d = dx * dx + dy * dy;
            let o = (y * w + x) as usize;
            let t = y - (h - 3);
            let half = (tail - t) * 2 / 3;
            let in_tail = t >= 0 && (x - w / 2).abs() <= half;
            let line = |on: bool| if on { 0 } else { 15 };
            if in_tail && y >= h - 3 {
                px[o] = line((x - w / 2).abs() > half - 2 || t >= tail + 1);
            } else if y >= h || d > r * r {
                px[o] = CLEAR;
            } else if d > (r - 2) * (r - 2) || x < 2 || y < 2 || x >= w - 2 || y >= h - 2 {
                px[o] = 0;
            }
        }
    }
    Rc::new(Sprite { w, h: h + tail, px })
}
