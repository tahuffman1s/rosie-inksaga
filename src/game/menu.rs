//! The book of the company: who they are and what they wear, the satchel, the journal,
//! the map, and the settings. And the shops.

use super::stage::Act;
use super::trace::{praise, Trace};
use super::{book, map, Dirty, Game, Input, Mode, H, W};
use crate::db::{Shop, STATS};
use crate::gfx::{self, rect, Blit};
use crate::world::Map;
use rosie_app::rosie_platform::Rect;
use rosie_app::rosie_ui::text::Align;
use std::cell::OnceCell;

#[derive(Clone, Copy, PartialEq, Eq)]
pub(crate) enum Tab {
    Party,
    Items,
    Journal,
    Map,
    System,
}

#[derive(Clone, PartialEq)]
enum View {
    Main,
    Equip(usize),
    Spells,
    UseOn(String),
}

pub(crate) struct Menu {
    tab: Tab,
    hero: usize,
    pub(super) page: usize,
    view: View,
    pub(super) note: String,
    /// The map of the world, once it was looked at; and whether it is looked at now, and
    /// not the map of the place the party is in.
    pub(super) world: OnceCell<Option<Map>>,
    pub(super) wide: Option<bool>,
    /// Which of [`KINDS`] of items is shown.
    kind: usize,
    /// Which of [`book::PAGES`] is open, and which monster in it.
    pub(super) sub: usize,
    pub(super) monster: Option<String>,
    /// A spell that is being drawn: by which hero.
    trace: Option<(Trace, usize)>,
}

impl Menu {
    pub fn sheet_of(&self) -> Option<(String, Rect)> {
        self.trace.as_ref().map(|t| (t.0.spell.clone(), t.0.area))
    }
    /// The sheet that is drawn on.
    pub fn sheet(&self) -> Option<Rect> {
        self.trace.as_ref().map(|t| rect(t.0.area.x - 30, t.0.area.y - 30, t.0.area.w as i32 + 60, t.0.area.h as i32 + 60))
    }

    pub fn at(tab: Tab) -> Menu {
        Menu { tab, hero: 0, page: 0, view: View::Main, note: String::new(), world: OnceCell::new(), wide: None, kind: 0, sub: 0, monster: None, trace: None }
    }
}

/// So many pages has the list that is shown. (What is opened from a list keeps its page.)
fn pages(g: &Game, m: &Menu) -> usize {
    let (n, rows) = match (m.tab, &m.view) {
        (_, View::UseOn(_)) => return m.page + 1,
        (Tab::Party, View::Equip(slot)) => (fits(g, m.hero, *slot).len(), ROWS - 1),
        (Tab::Party, View::Spells) => (g.save.heroes.get(m.hero).map_or(0, |h| h.spells.len()), ROWS),
        (Tab::Items, _) => (bag(g, m.kind).len(), BAG_ROWS),
        (Tab::Journal, _) if m.monster.is_some() => return m.page + 1,
        (Tab::Journal, _) if m.sub == 0 => (journal(g).len(), QUESTS),
        (Tab::Journal, _) if m.sub == 1 => (book::met(g).len(), book::rows()),
        (Tab::Journal, _) if m.sub == 2 => (g.db.fish.len(), book::rows()),
        _ => return 1,
    };
    n.div_ceil(rows).max(1)
}

const ROWS: usize = 9;
const LIST_Y: i32 = 146;
const ROW_H: i32 = 100;
/// Quests need the room: fewer to a page, all of their text.
const QUESTS: usize = 5;
const QUEST_H: i32 = 158;

fn row_rect(k: usize) -> Rect {
    rect(36, LIST_Y + k as i32 * ROW_H, W - 72, ROW_H - 8)
}

/// The picture of an item.
pub(super) fn icon_of(it: &crate::db::Item) -> String {
    if !it.icon.is_empty() {
        return if it.icon.starts_with("icon.") || it.icon.starts_with("tile.") { it.icon.clone() } else { format!("icon.{}", it.icon) };
    }
    let name = match (it.kind.as_str(), it.class.as_str()) {
        ("weapon" | "armor", c) if !c.is_empty() => c,
        ("charm", _) => "charm",
        ("key", _) => "key",
        ("tome", _) => "tome",
        ("loot", _) => "gem",
        ("use", _) => match it.use_.as_ref().map(|u| u.0.as_str()) {
            Some("mp") => "ink",
            Some("tent") => "tent",
            Some("cast") => "flask",
            Some("stat") => "seed",
            Some("read") => "scroll",
            _ => "potion",
        },
        _ => "loot",
    };
    format!("icon.{name}")
}

/// What fits the hero's slot: 0 weapon, 1 armour, 2 and 3 charms.
fn fits(g: &Game, hero: usize, slot: usize) -> Vec<String> {
    let Some(h) = g.save.heroes.get(hero) else { return Vec::new() };
    let classes = g.db.heroes.get(&h.id).map(|d| d.classes.clone()).unwrap_or_default();
    g.save
        .items
        .keys()
        .filter(|id| {
            g.db.items.get(*id).is_some_and(|it| match slot {
                0 => it.kind == "weapon" && classes.contains(&it.class),
                1 => it.kind == "armor" && classes.contains(&it.class),
                _ => it.kind == "charm",
            })
        })
        .cloned()
        .collect()
}

/// What the items can be sorted out by.
const KINDS: [&str; 5] = ["All", "Use", "Gear", "Quest", "Loot"];
const BAG_ROWS: usize = 8;

fn kind_of(it: &crate::db::Item) -> usize {
    match it.kind.as_str() {
        "use" => 1,
        "weapon" | "armor" | "charm" => 2,
        "key" | "tome" => 3,
        _ => 4,
    }
}

/// The items carried, of one kind or (0) of all: like with like, and the best last.
fn bag(g: &Game, kind: usize) -> Vec<(String, i32)> {
    let mut v: Vec<(&crate::db::Item, i32)> = g.save.items.iter().filter_map(|(id, n)| Some((g.db.items.get(id)?, *n))).filter(|(it, _)| kind == 0 || kind_of(it) == kind).collect();
    v.sort_by(|(a, _), (b, _)| (kind_of(a), &a.kind, &a.class, a.price, &a.name).cmp(&(kind_of(b), &b.kind, &b.class, b.price, &b.name)));
    v.into_iter().map(|(it, n)| (it.id.clone(), n)).collect()
}

/// What putting `it` on would change for a hero: `atk +4 spd -1`.
fn change(g: &Game, h: &crate::state::Hero, it: &crate::db::Item, slot: Option<usize>) -> String {
    let worn = match (it.kind.as_str(), slot) {
        ("weapon", _) => h.weapon.clone(),
        ("armor", _) => h.armor.clone(),
        (_, Some(s @ 2..=3)) => Some(h.charms[s - 2].clone()),
        // A charm goes where there is room.
        _ => h.charms.iter().find(|c| c.is_empty()).or(h.charms.first()).cloned(),
    };
    let old = worn.and_then(|w| g.db.items.get(&w)).map_or([0; 8], |i| i.stats);
    let d: Vec<String> = STATS.iter().enumerate().filter(|(i, _)| it.stats[*i] != old[*i]).map(|(i, k)| format!("{k} {:+}", it.stats[i] - old[i])).collect();
    if d.is_empty() {
        "no change".into()
    } else {
        d.join(" ")
    }
}

pub(super) fn stat_line(it: &crate::db::Item) -> String {
    let mut s: Vec<String> = STATS.iter().zip(it.stats).filter(|(_, v)| *v != 0).map(|(k, v)| format!("{k} {v:+}")).collect();
    if it.kind == "weapon" && !it.element.is_empty() {
        s.push(format!("strikes with {}", it.element));
    }
    if !it.resist.is_empty() {
        s.push(format!("wards {}", it.resist.join(", ")));
    }
    s.join("  ")
}

fn usable_in_field(it: &crate::db::Item) -> bool {
    match (&it.kind[..], &it.use_) {
        ("use", Some((v, _))) => matches!(v.as_str(), "heal" | "feast" | "mp" | "revive" | "cure" | "elixir" | "stat" | "tent"),
        ("tome", Some(_)) => true,
        _ => false,
    }
}

/// Use an item on a hero, outside battle. `Err` says why not.
fn use_item(g: &mut Game, item: &str, hero: usize) -> Result<String, String> {
    let db = g.db.clone();
    let it = db.items.get(item).ok_or("No such item.")?;
    let (verb, arg) = it.use_.clone().ok_or("You can't use that here.")?;
    let num: i32 = arg.parse().unwrap_or(0);
    if verb == "tent" {
        if !matches!(g.map.kind.as_str(), "world" | "field") {
            return Err("You can only camp outdoors.".into());
        }
        g.save.heal_all(&db);
        g.save.give(item, -1);
        g.write_save();
        g.camped = true;
        return Ok("Everyone is healed. Game saved.".into());
    }
    if verb == "feast" {
        let mut fed = false;
        for h in g.save.heroes.iter_mut().filter(|h| h.hp > 0) {
            let max = h.stats(&db)[0];
            fed |= h.hp < max;
            h.hp = (h.hp + num).min(max);
        }
        if !fed {
            return Err("Nobody is hungry.".into());
        }
        g.save.give(item, -1);
        return Ok("Everybody eats.".into());
    }
    let h = g.save.heroes.get_mut(hero).ok_or("Nobody.")?;
    let s = h.stats(&db);
    let name = h.name.clone();
    let out = match verb.as_str() {
        "heal" if h.hp > 0 && h.hp < s[0] => {
            h.hp = (h.hp + num).min(s[0]);
            format!("{name} is healed.")
        }
        "mp" if h.hp > 0 && h.mp < s[1] => {
            h.mp = (h.mp + num).min(s[1]);
            format!("{name} regains Ink.")
        }
        "elixir" if h.hp > 0 && (h.hp < s[0] || h.mp < s[1]) => {
            h.hp = s[0];
            h.mp = s[1];
            format!("{name} is fully healed.")
        }
        "revive" if h.hp == 0 => {
            h.hp = (s[0] * num.clamp(1, 100) / 100).max(1);
            format!("{name} is revived.")
        }
        "cure" => return Err("No one needs that now.".into()),
        "stat" => {
            let w: Vec<&str> = arg.split_whitespace().collect();
            let i = STATS.iter().position(|k| Some(k) == w.first()).ok_or("Nothing happens.")?;
            let n: i32 = w.get(1).and_then(|x| x.parse().ok()).unwrap_or(1);
            h.bonus[i] += if i == 0 { n * 5 } else if i == 1 { n * 3 } else { n };
            format!("{name} grows stronger.")
        }
        "learn" => {
            if h.spells.contains(&arg) {
                return Err(format!("{name} already knows it."));
            }
            h.spells.push(arg.clone());
            let sp = db.spells.get(&arg);
            format!("{name} learned {}.", sp.map_or(arg.as_str(), |s| s.name.as_str()))
        }
        _ => return Err("No effect.".into()),
    };
    g.save.give(item, -1);
    Ok(out)
}

/// A spell cast outside of battle, drawn so well (0: not drawn). Returns what to tell.
fn cast_here(g: &mut Game, hero: usize, spell: &str, score: i32) -> String {
    let db = g.db.clone();
    let Some(sp) = db.spells.get(spell) else { return String::new() };
    let caster = &g.save.heroes[hero];
    let (name, max, mag, level) = (caster.name.clone(), caster.stats(&db)[0], caster.stats(&db)[4], caster.level);
    g.save.heroes[hero].mp -= sp.cost;
    let drawn = g.save.settings.draw && sp.drawn();
    if drawn {
        g.practise("magic", 1 + score / 12);
        if score < crate::symbol::BOTCHED {
            let h = &mut g.save.heroes[hero];
            h.hp = (h.hp - max / 7).max(1);
            return format!("The symbol breaks! {} hurts {name}.", sp.name);
        }
    }
    let worth = crate::symbol::worth(if drawn { score } else { 0 });
    let how = if drawn { format!("{} ", praise(score)) } else { String::new() };
    if sp.id == "lantern" {
        g.save.glow = 220 * worth / 100;
        return format!("{how}A light goes with you for a while.");
    }
    let power = (mag * sp.power / 100 + level * 2 + sp.power / 6) * worth / 100;
    let party = g.save.party.clone();
    let mut order: Vec<usize> = (0..g.save.heroes.len()).filter(|&i| party.contains(&g.save.heroes[i].id) && g.save.heroes[i].hp > 0).collect();
    order.sort_by_key(|&i| g.save.heroes[i].hp * 100 / g.save.heroes[i].stats(&db)[0].max(1));
    let all = sp.target == crate::db::Target::Allies;
    let targets: Vec<usize> = if all { order } else { order.into_iter().take(1).collect() };
    let mut told = Vec::new();
    for i in targets {
        let max = g.save.heroes[i].stats(&db)[0];
        let was = g.save.heroes[i].hp;
        g.save.heroes[i].hp = (was + power).min(max);
        told.push(format!("{} +{}", g.save.heroes[i].name, g.save.heroes[i].hp - was));
    }
    format!("{how}{}.", told.join(", "))
}

/// The last page of what is listed now.
fn last_page(g: &Game, m: &Menu) -> usize {
    let (n, rows) = match (m.tab, &m.view) {
        (Tab::Party, View::Equip(slot)) => (fits(g, m.hero, *slot).len(), ROWS - 1),
        (Tab::Party, View::Spells) => (g.save.heroes.get(m.hero).map_or(0, |h| h.spells.len()), ROWS),
        (Tab::Items, _) => (bag(g, m.kind).len(), BAG_ROWS),
        (Tab::Journal, _) if m.sub == 1 => (book::met(g).len(), book::rows()),
        (Tab::Journal, _) if m.sub == 2 => (g.db.fish.len(), book::rows()),
        (Tab::Journal, _) if m.sub == 0 => (journal(g).len(), QUESTS),
        _ => (0, 1),
    };
    n.div_ceil(rows).max(1) - 1
}

pub(crate) fn input(g: &mut Game, input: Input, hit: Option<u32>) {
    let Mode::Menu(mut m) = std::mem::replace(&mut g.mode, Mode::Field) else { return };
    let db = g.db.clone();
    let was = g.dirty;
    g.touch(Dirty::Some);
    m.page = m.page.min(last_page(g, &m));
    let mut close = false;
    let mut run = None;
    if let Some((t, hero)) = &mut m.trace {
        let mut done = false;
        match (&input, hit) {
            (Input::Stroke(s), _) => {
                t.strokes.push(s.clone());
                done = t.whole(g);
            }
            (Input::Tick, _) => {
                done = t.over(g.now_ms);
                if !done {
                    g.dirty = was;
                }
            }
            (_, Some(427)) => done = true,
            (Input::Back, _) | (_, Some(428)) => {
                m.trace = None;
                g.mode = Mode::Menu(m);
                return;
            }
            _ => {}
        }
        if done {
            let (score, hero, spell) = (t.score(g), *hero, t.spell.clone());
            m.trace = None;
            m.note = cast_here(g, hero, &spell, score);
        }
        g.mode = Mode::Menu(m);
        return;
    }
    if input == Input::Tick {
        g.mode = Mode::Menu(m);
        g.dirty = was;
        return;
    }
    match (&input, hit) {
        (Input::Back, _) | (_, Some(405)) => {
            if m.view != View::Main {
                m.view = View::Main;
                m.page = 0;
            } else if input == Input::Back && m.monster.take().is_some() {
            } else {
                close = true;
            }
        }
        (_, Some(id)) if (400..405).contains(&id) => {
            m.tab = [Tab::Party, Tab::Items, Tab::Journal, Tab::Map, Tab::System][(id - 400) as usize];
            m.view = View::Main;
            m.page = 0;
            m.sub = 0;
            m.monster = None;
            m.note.clear();
            g.touch(Dirty::Screen);
        }
        (Input::Forward, _) | (_, Some(407)) => m.page = (m.page + 1).min(pages(g, &m) - 1),
        (_, Some(406)) => m.page = m.page.saturating_sub(1),
        (_, Some(id)) if (430..440).contains(&id) => {
            let i = (id - 430) as usize;
            match m.view.clone() {
                View::UseOn(item) => {
                    m.note = match use_item(g, &item, i) {
                        Ok(s) | Err(s) => s,
                    };
                    if g.save.count(&item) == 0 {
                        m.view = View::Main;
                    }
                }
                _ => {
                    m.hero = i;
                    m.note.clear();
                }
            }
        }
        (_, Some(id)) if (420..424).contains(&id) => {
            m.view = View::Equip((id - 420) as usize);
            m.page = 0;
        }
        (_, Some(424)) => {
            m.view = View::Spells;
            m.page = 0;
        }
        (_, Some(426)) => {
            g.mode = Mode::Maker(Box::new(super::look::Maker::new(g, false)));
            g.touch(Dirty::Screen);
            return;
        }
        (_, Some(425)) => {
            // Walks with the company, or waits.
            if let Some(h) = g.save.heroes.get(m.hero) {
                let id = h.id.clone();
                if g.save.party.contains(&id) {
                    if id != "wren" && g.save.party.len() > 1 {
                        g.save.party.retain(|p| *p != id);
                    } else {
                        m.note = "The leader must stay in the party.".into();
                    }
                } else if g.save.party.len() < 4 {
                    g.save.party.push(id);
                } else {
                    m.note = "The party is full (4).".into();
                }
            }
        }
        (_, Some(449)) => {
            if let (View::Equip(slot), Some(h)) = (m.view.clone(), g.save.heroes.get_mut(m.hero)) {
                let old = match slot {
                    0 => h.weapon.take(),
                    1 => h.armor.take(),
                    s => Some(std::mem::take(&mut h.charms[s - 2])).filter(|c| !c.is_empty()),
                };
                let s = h.stats(&db);
                h.hp = h.hp.min(s[0]);
                h.mp = h.mp.min(s[1]);
                if let Some(o) = old {
                    g.save.give(&o, 1);
                }
                m.view = View::Main;
            }
        }
        (_, Some(id @ (460 | 461))) if m.tab == Tab::Journal => book::job_input(g, &mut m, id),
        (_, Some(483)) => {
            m.monster = None;
            m.note.clear();
        }
        (_, Some(id)) if (484..491).contains(&id) && m.tab == Tab::Journal => {
            m.sub = (id - 484) as usize;
            m.page = 0;
            m.monster = None;
            m.note.clear();
        }
        (_, Some(id)) if (470..480).contains(&id) && m.tab == Tab::Journal => {
            let k = (id - 470) as usize;
            if m.sub == 1 {
                m.monster = book::met(g).get(m.page * book::rows() + k).cloned();
            } else if m.sub == 4 {
                m.monster = g.save.jobs.get(k).map(|_| format!("job:{k}"));
                m.note.clear();
            } else if let Some((q, stage)) = journal(g).get(m.page * QUESTS + k) {
                // The arrow follows this one; tapped again, the main quest.
                let main = db.quests.get(q).is_none_or(|q| q.kind == "main");
                g.save.follow = if main || g.save.follow == *q || *stage >= 100 { String::new() } else { q.clone() };
                g.save.settings.guide |= *stage < 100;
                m.note = if *stage >= 100 {
                    String::new()
                } else if g.save.follow.is_empty() {
                    "The arrow follows the main quest.".into()
                } else if g.lead().is_none() {
                    "Following. Nobody knows the way from here: look for clues.".into()
                } else {
                    "The arrow now follows this quest.".into()
                };
            }
        }
        (_, Some(id)) if id == 480 || id == 481 => m.wide = Some(id == 481),
        (_, Some(id)) if (490..495).contains(&id) => {
            m.kind = (id - 490) as usize;
            m.note.clear();
            m.page = 0;
        }
        (_, Some(id)) if (450..460).contains(&id) => {
            let k = m.page * if matches!(m.view, View::Equip(_)) { ROWS - 1 } else { ROWS } + (id - 450) as usize;
            match (m.tab, m.view.clone()) {
                (Tab::Party, View::Equip(slot)) => {
                    if let Some(item) = fits(g, m.hero, slot).get(k).cloned() {
                        if let Some(h) = g.save.heroes.get_mut(m.hero) {
                            let old = match slot {
                                0 => h.weapon.replace(item.clone()),
                                1 => h.armor.replace(item.clone()),
                                s => Some(std::mem::replace(&mut h.charms[s - 2], item.clone())).filter(|c| !c.is_empty()),
                            };
                            let s = h.stats(&db);
                            h.hp = h.hp.min(s[0]);
                            h.mp = h.mp.min(s[1]);
                            g.save.give(&item, -1);
                            if let Some(o) = old {
                                g.save.give(&o, 1);
                            }
                        }
                        m.view = View::Main;
                    }
                }
                (Tab::Party, View::Spells) => {
                    // A mending spell can be cast here, on whoever needs it most.
                    let spell = g.save.heroes.get(m.hero).and_then(|h| h.spells.get(k).cloned());
                    if let Some(sp) = spell.and_then(|s| db.spells.get(&s)) {
                        let caster = &g.save.heroes[m.hero];
                        if sp.kind != "heal" && sp.id != "lantern" {
                            m.note = format!("{} It is for battle.", sp.desc);
                        } else if caster.mp < sp.cost || caster.hp == 0 {
                            m.note = "Not enough Ink.".into();
                        } else if g.save.settings.draw && sp.drawn() {
                            m.trace = Some((Trace::new(g, &sp.id, rect(W / 2 - 230, 330, 460, 460), 0), m.hero));
                        } else {
                            m.note = cast_here(g, m.hero, &sp.id, 0);
                        }
                    }
                }
                (Tab::Items, _) => {
                    let k = m.page * BAG_ROWS + (id - 450) as usize;
                    let items = bag(g, m.kind);
                    if let Some((id, _)) = items.get(k) {
                        if let Some(it) = db.items.get(id) {
                            m.note = it.desc.clone();
                            match &it.use_ {
                                Some((v, script)) if v == "read" => run = db.scripts.get(script).cloned(),
                                Some((v, _)) if v == "tent" || v == "feast" => {
                                    m.note = match use_item(g, id, 0) {
                                        Ok(s) | Err(s) => s,
                                    }
                                }
                                _ if usable_in_field(it) => m.view = View::UseOn(id.clone()),
                                _ => {}
                            }
                        }
                    }
                }
                _ => {}
            }
        }
        (_, Some(500)) => {
            g.mode = Mode::Field;
            m.note = if g.write_save() { "Game saved.".into() } else { "Could not save.".into() };
        }
        (_, Some(501)) => g.save.settings.stride = g.save.settings.stride % 3 + 1,
        (_, Some(502)) => {
            g.save.settings.turn_reader = !g.save.settings.turn_reader;
            g.upside_down = g.map.verso && g.save.settings.turn_reader;
            g.touch(Dirty::Full);
        }
        (_, Some(507)) => g.save.settings.foes = (g.save.settings.foes + 1) % 3,
        (_, Some(508)) => g.save.settings.clock24 = !g.save.settings.clock24,
        (_, Some(509)) => g.save.settings.guide = !g.save.settings.guide,
        (_, Some(512)) => g.save.settings.draw = !g.save.settings.draw,
        (_, Some(510)) => g.save.settings.nights = !g.save.settings.nights,
        (_, Some(511)) => g.save.settings.weather = !g.save.settings.weather,
        (_, Some(506)) => g.save.settings.motion = !g.save.settings.motion,
        (_, Some(503)) => g.save.settings.living_lamp = !g.save.settings.living_lamp,
        (_, Some(504)) => g.save.settings.auto_text = !g.save.settings.auto_text,
        (_, Some(505)) => {
            g.mode = Mode::Field;
            g.write_save();
            g.mode = Mode::Title;
            g.touch(Dirty::Full);
            return;
        }
        _ => {}
    }
    if let Some(s) = run {
        g.mode = Mode::Field;
        g.touch(Dirty::Screen);
        g.run(s);
    } else if close {
        g.mode = Mode::Field;
        g.touch(Dirty::Screen);
        // A script that opened the book goes on when it is shut.
        g.step_script_if_running();
    } else {
        // (The last thing on the last page may be gone.)
        m.page = m.page.min(pages(g, &m) - 1);
        g.mode = Mode::Menu(m);
    }
}

/// The quests begun, as the journal lists them: the open ones first, the main one at the top.
fn journal(g: &Game) -> Vec<(String, i32)> {
    let mut qs: Vec<(&crate::db::Quest, i32)> = g.db.quests.values().map(|q| (q, g.save.var(&format!("q.{}", q.id)))).filter(|(_, s)| *s > 0).collect();
    qs.sort_by_key(|(q, s)| (*s >= 100, q.kind != "main", q.name.clone()));
    qs.into_iter().map(|(q, s)| (q.id.clone(), s)).collect()
}

fn frame(g: &mut Game, tab: Tab) {
    g.page_edge_of(3);
    for (i, (label, icon, t)) in [("Party", "icon.shield", Tab::Party), ("Items", "icon.bag", Tab::Items), ("Quests", "icon.quest", Tab::Journal), ("Map", "icon.map", Tab::Map), ("Options", "icon.gear", Tab::System)].into_iter().enumerate() {
        g.icon_button(rect(41 + i as i32 * 150, 40, 144, 70), Some(icon), label, 400 + i as u32, t == tab, false);
    }
    gfx::rule(&mut g.canvas, 36, 126, W - 72);
    g.icon_button(rect(W - 246, H - 128, 196, 76), Some("icon.x"), "Close", 405, false, false);
}

pub(super) fn pager(g: &mut Game, page: usize, pages: usize) {
    if pages <= 1 {
        return;
    }
    g.button(rect(50, H - 128, 76, 76), "<", 406, false, page == 0);
    gfx::text_in(&mut g.canvas, &mut g.text, &format!("{} / {}", page + 1, pages), &gfx::UI_B, rect(130, H - 104, 100, 28), Align::Center, Some(1));
    g.button(rect(234, H - 128, 76, 76), ">", 407, false, page + 1 >= pages);
}

pub(super) struct Row<'a> {
    pub icon: &'a str,
    pub title: &'a str,
    pub right: &'a str,
    pub sub: &'a str,
    pub on: bool,
}

pub(super) fn row_in(g: &mut Game, r: Rect, id: u32, row: &Row, lines: usize) {
    gfx::plate(&mut g.canvas, r, 255, 3);
    if row.on {
        gfx::frame(&mut g.canvas, rect(r.x + 5, r.y + 5, r.w as i32 - 10, r.h as i32 - 13), 1, 0);
    }
    let x = r.x + 70;
    if !row.icon.is_empty() {
        // Its picture in a square of its own.
        g.canvas.fill_rect(rect(r.x + 60, r.y + 10, 1, r.h as i32 - 23), 0);
        g.sprite(row.icon, r.x + 7, r.y + (r.h as i32 - 51) / 2, 3, Blit::default());
    }
    // Nothing under it: in the middle.
    let low = r.h < 70;
    let ty = if row.sub.is_empty() { r.y + (r.h as i32 - 30) / 2 } else if low { r.y + 4 } else { r.y + 7 };
    let rw = g.text.width(row.right, &gfx::UI) as i32 + 8;
    gfx::text_in(&mut g.canvas, &mut g.text, row.title, &gfx::UI_B, rect(x, ty, r.w as i32 - 90 - rw, 30), Align::Left, Some(1));
    gfx::text_in(&mut g.canvas, &mut g.text, row.right, &gfx::UI, rect(r.x + r.w as i32 - rw - 14, ty, rw, 30), Align::Right, Some(1));
    gfx::text_in(&mut g.canvas, &mut g.text, row.sub, &gfx::SMALL, rect(x, r.y + if low { 32 } else { 37 }, r.w as i32 - 86, lines as i32 * 24), Align::Left, Some(lines));
    g.hit(r, id);
}

fn list_row(g: &mut Game, k: usize, id: u32, row: Row) {
    row_in(g, row_rect(k), id, &row, 2);
}

pub(crate) fn paint(g: &mut Game, m: &Menu) {
    let db = g.db.clone();
    if m.tab == Tab::Journal {
        g.news = false;
    }
    frame(g, m.tab);
    if let Some((t, hero)) = &m.trace {
        let (who, name) = (g.save.heroes[*hero].name.clone(), db.spells.get(&t.spell).map_or(String::new(), |s| s.name.clone()));
        gfx::text_in(&mut g.canvas, &mut g.text, &format!("{who} casts {name}"), &gfx::HEAD, rect(50, 156, W - 100, 44), Align::Center, Some(1));
        gfx::text_in(&mut g.canvas, &mut g.text, "Trace the symbol, from the ring on.", &gfx::STORY_I, rect(50, 204, W - 100, 40), Align::Center, Some(1));
        t.paint_time(g, rect(120, 254, W - 240, 22));
        t.paint(g);
        g.icon_button(rect(100, 880, 300, 90), Some("icon.check"), "Cast", 427, false, false);
        g.icon_button(rect(425, 880, 300, 90), Some("icon.x"), "Back", 428, false, false);
        return;
    }
    let note = |g: &mut Game, y: i32| {
        gfx::text_in(&mut g.canvas, &mut g.text, &m.note, &gfx::STORY_I, rect(50, y, W - 100, 60), Align::Left, Some(2));
    };
    match (m.tab, &m.view) {
        (Tab::Party, View::Main) | (_, View::UseOn(_)) => {
            let using = matches!(m.view, View::UseOn(_));
            if let View::UseOn(item) = &m.view {
                let name = db.items.get(item).map_or(item.clone(), |i| i.name.clone());
                gfx::text_in(&mut g.canvas, &mut g.text, &format!("Use {name} (x{}) on:", g.save.count(item)), &gfx::HEAD, rect(50, 148, W - 100, 44), Align::Left, Some(1));
            }
            let top = if using { 200 } else { 148 };
            let heroes: Vec<(String, String, i32, [i32; 4], bool)> = g
                .save
                .heroes
                .iter()
                .map(|h| {
                    let s = h.stats(&db);
                    (h.id.clone(), h.name.clone(), h.level, [h.hp, s[0], h.mp, s[1]], g.save.party.contains(&h.id))
                })
                .collect();
            // (All seven of them need the room, or the last buttons lie under "Close".)
            let many = heroes.len() > 6;
            let row_h = if many { 78 } else { 84 };
            for (i, (id, name, level, [hp, mhp, mp, mmp], walks)) in heroes.iter().enumerate() {
                let r = rect(36, top + i as i32 * row_h, W - 72, row_h - 4);
                let on = i == m.hero && !using;
                gfx::plate(&mut g.canvas, r, 255, 3);
                if on {
                    let up = if many { 3 } else { 6 };
                    gfx::frame(&mut g.canvas, rect(r.x + 4, r.y + up, r.w as i32 - 8, r.h as i32 - 3 - 2 * up), 3, 0);
                }
                let face = db.heroes.get(id).map(|h| h.face.clone()).unwrap_or_default();
                if on {
                    // Seen large below: here as on the map.
                    let sprite = db.heroes.get(id).map(|h| h.sprite.clone()).unwrap_or_default();
                    let act = Act::Person { phase: 0, from: (0, 0), since: 0, takes: 0, idle: super::life::Idle::Look };
                    g.icon(&format!("{sprite}.d"), r.x + 20, r.y + 14, 3, act);
                } else {
                    g.portrait(&face, r.x + 14, r.y + 6, 2, *hp == 0, 0, 0);
                }
                gfx::text_in(&mut g.canvas, &mut g.text, name, &gfx::NAME, rect(r.x + 96, r.y + 10, 180, 30), Align::Left, Some(1));
                gfx::text_in(&mut g.canvas, &mut g.text, &format!("Level {level}{}", if *walks { "" } else { ", in reserve" }), &gfx::SMALL, rect(r.x + 96, r.y + 44, 200, 22), Align::Left, Some(1));
                g.paint_bars(id, rect(r.x + 290, r.y + 5, r.w as i32 - 310, 68), *hp, *mhp, *mp, *mmp);
                g.hit(r, 430 + i as u32);
            }
            if using {
                note(g, H - 210);
                return;
            }
            // The chosen one, at length.
            let y = top + heroes.len() as i32 * row_h + 12;
            let (slot, last) = if many { (70, 296) } else { (84, 330) };
            let Some(h) = g.save.heroes.get(m.hero).cloned() else { return };
            let def = db.heroes.get(&h.id);
            let s = h.stats(&db);
            g.portrait(def.map_or("", |d| d.face.as_str()), 50, y + 10, 4, h.hp == 0, 0, 0);
            gfx::text_in(&mut g.canvas, &mut g.text, &h.name, &gfx::HEAD, rect(200, y, 560, 40), Align::Left, Some(1));
            gfx::text_in(&mut g.canvas, &mut g.text, &format!("{}.  {} XP to level {}", def.map_or("", |d| d.title.as_str()), (crate::state::xp_need(h.level) - h.xp).max(0), h.level + 1), &gfx::SMALL, rect(200, y + 42, 570, 22), Align::Left, Some(1));
            for (i, (label, v)) in [("Attack", s[2]), ("Defence", s[3]), ("Speed", s[6]), ("Magic", s[4]), ("Resistance", s[5]), ("Luck", s[7])].into_iter().enumerate() {
                let (cx, cy) = (200 + (i as i32 % 3) * 196, y + 74 + (i as i32 / 3) * 36);
                gfx::text_in(&mut g.canvas, &mut g.text, label, &gfx::UI, rect(cx, cy, 130, 28), Align::Left, Some(1));
                gfx::text_in(&mut g.canvas, &mut g.text, &v.to_string(), &gfx::UI_B, rect(cx + 118, cy, 56, 28), Align::Right, Some(1));
            }
            let name = |id: &Option<String>| id.as_ref().and_then(|i| db.items.get(i)).map_or(("Empty".to_string(), String::new(), String::new()), |i| (i.name.clone(), stat_line(i), icon_of(i)));
            let c = |s: &String| if s.is_empty() { None } else { Some(s.clone()) };
            let slots = [("Weapon", name(&h.weapon)), ("Armour", name(&h.armor)), ("Charm", name(&c(&h.charms[0]))), ("Charm", name(&c(&h.charms[1])))];
            for (i, (label, (what, stats, icon))) in slots.iter().enumerate() {
                let r = rect(36 + (i as i32 % 2) * 380, y + 156 + (i as i32 / 2) * slot, 373, slot - 6);
                let sub = if stats.is_empty() { label.to_string() } else { format!("{label}  {stats}") };
                // (The numbers rather than the word, where there is no room for both.)
                let sub = if g.text.width(&sub, &gfx::SMALL) > 284 { stats.clone() } else { sub };
                row_in(g, r, 420 + i as u32, &Row { icon, title: what, right: "", sub: &sub, on: false }, 1);
            }
            // The leader always walks with the party.
            let leads = h.id == "wren";
            g.icon_button(rect(36, y + last, 373, if many { 64 } else { 72 }), Some("icon.quill"), "Spells and skills", 424, false, false);
            let walks = g.save.party.contains(&h.id);
            if leads {
                g.icon_button(rect(416, y + last, 373, if many { 64 } else { 72 }), Some("icon.eye"), "Change look", 426, false, false);
            } else {
                g.icon_button(rect(416, y + last, 373, if many { 64 } else { 72 }), Some("icon.boot"), if walks { "Move to reserve" } else { "Add to party" }, 425, false, false);
            }
            if heroes.len() <= 5 {
                gfx::text_in(&mut g.canvas, &mut g.text, def.map_or("", |d| d.desc.as_str()), &gfx::STORY_I, rect(50, y + 420, W - 100, 90), Align::Left, Some(2));
            }
            gfx::text_in(&mut g.canvas, &mut g.text, &m.note, &gfx::UI, rect(50, H - 116, 500, 60), Align::Left, Some(2));
        }
        (Tab::Party, View::Equip(slot)) => {
            let items = fits(g, m.hero, *slot);
            let who = g.save.heroes.get(m.hero).map_or(String::new(), |h| h.name.clone());
            let pages = items.len().div_ceil(ROWS - 1).max(1);
            let page = m.page.min(pages - 1);
            gfx::text_in(&mut g.canvas, &mut g.text, &format!("{who}: {}", ["weapon", "armour", "charm", "charm"][*slot]), &gfx::HEAD, rect(50, 152, 480, 40), Align::Left, Some(1));
            g.button(rect(570, 148, 218, 64), "Remove", 449, false, false);
            for (k, id) in items.iter().skip(page * (ROWS - 1)).take(ROWS - 1).enumerate() {
                if let Some(it) = db.items.get(id) {
                    let n = g.save.count(id);
                    list_row(g, k + 1, 450 + k as u32, Row { icon: &icon_of(it), title: &it.name, right: &format!("x{n}"), sub: &format!("Change: {}\n{}", g.save.heroes.get(m.hero).map_or(String::new(), |h| change(g, h, it, Some(*slot))), it.desc), on: false });
                }
            }
            if items.is_empty() {
                gfx::text_in(&mut g.canvas, &mut g.text, "You have nothing to put here.", &gfx::STORY_I, rect(50, 260, W - 100, 40), Align::Left, Some(1));
            }
            pager(g, page, pages);
        }
        (Tab::Party, View::Spells) => {
            let Some(h) = g.save.heroes.get(m.hero).cloned() else { return };
            let pages = h.spells.len().div_ceil(ROWS).max(1);
            let page = m.page.min(pages - 1);
            for (k, id) in h.spells.iter().skip(page * ROWS).take(ROWS).enumerate() {
                if let Some(sp) = db.spells.get(id) {
                    let icon = if sp.drawn() { String::new() } else { Some(format!("icon.el.{}", sp.school)).filter(|i| g.sprites.has(i)).unwrap_or("icon.star".into()) };
                    list_row(g, k, 450 + k as u32, Row { icon: &icon, title: &sp.name, right: &format!("{} Ink", sp.cost), sub: &sp.desc, on: false });
                    if sp.drawn() {
                        let r = row_rect(k);
                        super::fight::draw_symbol(g, id, r.x + 8, r.y + 18, 50, 2.8);
                    }
                }
            }
            gfx::text_in(&mut g.canvas, &mut g.text, &m.note, &gfx::SMALL, rect(322, H - 126, 250, 72), Align::Left, Some(3));
            pager(g, page, pages);
        }
        (Tab::Items, _) => {
            for (i, label) in KINDS.into_iter().enumerate() {
                g.button(rect(41 + i as i32 * 150, 146, 144, 54), label, 490 + i as u32, i == m.kind, false);
            }
            let items = bag(g, m.kind);
            let pages = items.len().div_ceil(BAG_ROWS).max(1);
            let page = m.page.min(pages - 1);
            for (k, (id, n)) in items.iter().skip(page * BAG_ROWS).take(BAG_ROWS).enumerate() {
                if let Some(it) = db.items.get(id) {
                    let sub = if matches!(it.kind.as_str(), "weapon" | "armor" | "charm") { format!("{}   {}", stat_line(it), it.desc) } else { it.desc.clone() };
                    let r = row_rect(k);
                    row_in(g, rect(r.x, r.y + 62, r.w as i32, r.h as i32), 450 + k as u32, &Row { icon: &icon_of(it), title: &it.name, right: &format!("x{n}"), sub: &sub, on: false }, 2);
                }
            }
            if items.is_empty() {
                gfx::text_in(&mut g.canvas, &mut g.text, if m.kind == 0 { "No items yet." } else { "None of these." }, &gfx::STORY_I, rect(50, 230, W - 100, 40), Align::Left, Some(1));
            }
            // What came of it, or all that there is to say about it.
            gfx::text_in(&mut g.canvas, &mut g.text, &m.note, &gfx::SMALL, rect(50, 1008, W - 100, 56), Align::Left, Some(2));
            g.icon("icon.coin", 380, H - 108, 2, Act::Still);
            gfx::text_in(&mut g.canvas, &mut g.text, &g.save.gold.to_string(), &gfx::UI_B, rect(422, H - 104, 150, 30), Align::Left, Some(1));
            pager(g, page, pages);
        }
        (Tab::Journal, _) => {
            if m.monster.is_some() {
                return if m.sub == 4 { book::paint_job(g, m) } else { book::paint_monsters(g, m) };
            }
            for (i, (label, icon)) in book::PAGES.into_iter().enumerate() {
                let (x, y) = book::PLACES[i];
                g.icon_button(rect(37 + x * 189, 142 + y * 64, 182, 58), Some(icon), label, 484 + i as u32, i == m.sub, false);
            }
            match m.sub {
                1 => return book::paint_monsters(g, m),
                2 => return book::paint_fish(g, m),
                3 => return book::paint_story(g, 290, H - 150),
                4 => return book::paint_jobs(g, m),
                5 => return book::paint_skills(g),
                6 => return super::heart::paint_people(g, m.page),
                _ => {}
            }
            let qs = journal(g);
            let pages = qs.len().div_ceil(QUESTS).max(1);
            let page = m.page.min(pages - 1);
            let follow = g.followed().map(|(q, _)| q);
            for (k, (q, stage)) in qs.iter().skip(page * QUESTS).take(QUESTS).enumerate() {
                let Some(q) = db.quests.get(q) else { continue };
                let done = *stage >= 100;
                let text = if done { "Complete.".to_string() } else { q.stages.iter().rev().find(|(n, _)| n <= stage).map_or(String::new(), |(_, t)| t.clone()) };
                let kind = match q.kind.as_str() {
                    "main" => "Main quest",
                    "guild" => "Guild",
                    "companion" => "Companion",
                    "bounty" => "Bounty",
                    _ => q.region.as_str(),
                };
                let icon = if done { "icon.quest.done" } else if q.kind == "main" { "icon.crown" } else { "icon.quest" };
                let r = rect(36, 278 + k as i32 * QUEST_H, W - 72, QUEST_H - 8);
                let on = g.save.settings.guide && follow.as_ref() == Some(&q.id);
                row_in(g, r, 470 + k as u32, &Row { icon, title: &q.name, right: kind, sub: &text, on }, 4);
                if on {
                    g.icon("icon.star", r.x + 14, r.y + r.h as i32 - 48, 2, Act::Hint { every: 700 });
                }
            }
            if qs.is_empty() {
                gfx::text_in(&mut g.canvas, &mut g.text, "No quests yet.", &gfx::STORY_I, rect(50, 296, W - 100, 40), Align::Left, Some(1));
            }
            let hint = if m.note.is_empty() && !qs.is_empty() { "Tap a quest to follow it with the arrow." } else { m.note.as_str() };
            gfx::text_in(&mut g.canvas, &mut g.text, hint, &gfx::SMALL, rect(322, H - 126, 250, 74), Align::Left, Some(3));
            pager(g, page, pages);
        }
        (Tab::Map, _) => map::paint(g, m),
        (Tab::System, _) => {
            let s = g.save.settings.clone();
            let yes = |b: bool| if b { "On" } else { "Off" };
            let screen = g.screen.clone();
            // (Tapped, it is counted again.)
            let mut told = format!("Top-up {}. Sent {} direct, {} other. Busy {}.", if screen.top_up { "on" } else { "off" }, screen.direct, screen.other, screen.busy);
            if screen.failed > 0 {
                told.push_str(&format!(" Failed {}.", screen.failed));
            }
            if let Some(t) = screen.warmth {
                told.push_str(&format!(" {t} °C."));
            }
            let rows = [
                (500, "icon.quill", "Save game", "", ""),
                (501, "icon.boot", "Walking speed", ["Slow", "Normal", "Fast"][(s.stride.clamp(1, 3) - 1) as usize], ""),
                (506, "icon.eye", "Animation", yes(s.motion), "People, water, grass and faces move. Off saves battery."),
                (504, "icon.sword", "Auto battle text", yes(s.auto_text), "Off: tap for each line."),
                (507, "icon.skull", "Difficulty", ["Easy", "Normal", "Hard"][s.foes.clamp(0, 2) as usize], "How strong monsters are. Change it at any time."),
                (509, "icon.star", "Quest arrow", yes(s.guide), "Shows where to go next. Choose a quest under Quests."),
                (510, "icon.moon.2", "Day and night", yes(s.nights), "It gets dark outside in the evening."),
                (511, "icon.eye", "Weather", yes(s.weather), "Rain, snow and fog."),
                (508, "icon.sun", "Clock", if s.clock24 { "24 hours" } else { "AM / PM" }, ""),
                (503, "icon.lamp", "Dim light in caves", yes(s.living_lamp), "The front light follows the game."),
                (502, "icon.page", "Flip reader on the Verso", yes(s.turn_reader), "Play upside down on the other side of the world."),
                (512, "icon.quill", "Draw spells", yes(s.draw), "Trace a symbol to cast. Off: just choose the spell."),
                (513, "icon.page", "Screen", if screen.way.is_empty() { "-" } else { screen.way }, &told),
                (505, "icon.x", "Save and quit to title", "", ""),
            ];
            for (k, (id, icon, label, value, sub)) in rows.iter().enumerate() {
                let r = rect(60, 140 + k as i32 * 60, W - 120, 58);
                row_in(g, r, *id, &Row { icon, title: label, right: value, sub, on: false }, 1);
            }
            let t = g.save.play_s;
            gfx::text_in(&mut g.canvas, &mut g.text, &format!("Time played {} h {} min.  {} steps.", t / 3600, t / 60 % 60, g.save.steps), &gfx::UI, rect(60, 988, W - 120, 30), Align::Center, Some(1));
            note(g, 1022);
        }
    }
}

// ---------------------------------------------------------------- shops

pub(crate) struct ShopUi {
    shop: Shop,
    sell: bool,
    page: usize,
    pub(super) note: String,
}

impl ShopUi {
    pub fn new(shop: Shop) -> ShopUi {
        ShopUi { shop, sell: false, page: 0, note: String::new() }
    }
}

fn sellable(g: &Game) -> Vec<String> {
    g.save.items.keys().filter(|id| g.db.items.get(*id).is_some_and(|i| i.price > 0 && i.kind != "key")).cloned().collect()
}

pub(crate) fn shop_input(g: &mut Game, input: Input, hit: Option<u32>) {
    let Mode::Shop(mut s) = std::mem::replace(&mut g.mode, Mode::Field) else { return };
    let db = g.db.clone();
    g.touch(Dirty::Some);
    // The page that is shown: there may be fewer by now.
    let last = if s.sell { sellable(g).len() } else { s.shop.items.len() }.div_ceil(ROWS).max(1) - 1;
    s.page = s.page.min(last);
    match (&input, hit) {
        (Input::Back, _) | (_, Some(602)) => {
            g.touch(Dirty::Screen);
            g.step_script_if_running();
            return;
        }
        (_, Some(600)) => {
            s.sell = false;
            s.page = 0;
        }
        (_, Some(601)) => {
            s.sell = true;
            s.page = 0;
        }
        (_, Some(406)) => s.page = s.page.saturating_sub(1),
        (Input::Forward, _) | (_, Some(407)) => s.page = (s.page + 1).min(shop_pages(g, &s) - 1),
        (_, Some(id)) if (610..620).contains(&id) => {
            let k = s.page * ROWS + (id - 610) as usize;
            if s.sell {
                if let Some(it) = sellable(g).get(k).and_then(|i| db.items.get(i)) {
                    if g.hot(&it.id) >= g.save.count(&it.id) && !g.fence(&s.shop.id) {
                        s.note = "No. I know whose that is.".into();
                        g.mode = Mode::Shop(s);
                        return;
                    }
                    g.save.give(&it.id, -1);
                    g.save.gold += it.price / 2;
                    s.note = format!("Sold {} for {} gold.", it.name, it.price / 2);
                    if g.fence(&s.shop.id) {
                        g.cooled(&it.id);
                    }
                }
            } else if let Some(it) = s.shop.items.get(k).and_then(|i| db.items.get(i)) {
                if g.save.gold < it.price {
                    s.note = "Not enough gold.".into();
                } else if g.save.count(&it.id) >= 99 {
                    s.note = "You can't carry more of those.".into();
                } else {
                    g.save.gold -= it.price;
                    g.save.give(&it.id, 1);
                    s.note = format!("Bought {}.", it.name);
                }
            }
        }
        _ => {}
    }
    s.page = s.page.min(shop_pages(g, &s) - 1);
    g.mode = Mode::Shop(s);
}

fn shop_pages(g: &Game, s: &ShopUi) -> usize {
    let n = if s.sell { sellable(g).len() } else { s.shop.items.len() };
    n.div_ceil(ROWS).max(1)
}

pub(crate) fn paint_shop(g: &mut Game, s: &ShopUi) {
    let db = g.db.clone();
    g.page_edge_of(3);
    let (style, k) = g.style_for(&s.shop.name, 376, &[gfx::HEAD, gfx::NAME]);
    gfx::text_in(&mut g.canvas, &mut g.text, &s.shop.name, &style, rect(54, 54 + k * 6, 380, 44), Align::Left, Some(1));
    g.icon_button(rect(448, 40, 164, 70), Some("icon.coin"), "Buy", 600, !s.sell, false);
    g.icon_button(rect(618, 40, 164, 70), Some("icon.bag"), "Sell", 601, s.sell, false);
    gfx::rule(&mut g.canvas, 36, 126, W - 72);
    let ids: Vec<String> = if s.sell { sellable(g) } else { s.shop.items.clone() };
    let pages = ids.len().div_ceil(ROWS).max(1);
    let page = s.page.min(pages - 1);
    for (k, id) in ids.iter().skip(page * ROWS).take(ROWS).enumerate() {
        if let Some(it) = db.items.get(id) {
            let have = g.save.count(id);
            let price = if s.sell { it.price / 2 } else { it.price };
            let who: Vec<String> = if matches!(it.kind.as_str(), "weapon" | "armor") { g.save.heroes.iter().filter(|h| db.heroes.get(&h.id).is_some_and(|d| d.classes.contains(&it.class))).map(|h| h.name.clone()).collect() } else { Vec::new() };
            let mut sub = stat_line(it);
            if !who.is_empty() && !s.sell {
                // Better or worse than what each of them has now.
                sub = who.iter().filter_map(|n| g.save.heroes.iter().find(|h| h.name == *n)).map(|h| format!("{}: {}", h.name, change(g, h, it, None))).collect::<Vec<_>>().join(".  ");
            } else if !who.is_empty() {
                sub = format!("{sub}   for {}", who.join(", "));
            }
            let sub = if sub.is_empty() { it.desc.clone() } else if who.is_empty() || s.sell { format!("{sub}   {}", it.desc) } else { sub };
            let short = if !s.sell && g.save.gold < it.price { "Too dear: " } else { "" };
            let hot = if s.sell { g.hot(id) } else { 0 };
            let right = if hot >= have && hot > 0 && !g.fence(&s.shop.id) { "stolen".into() } else if hot > 0 { format!("{price} gold, have {have}, {hot} stolen") } else { format!("{short}{price} gold, have {have}") };
            list_row(g, k, 610 + k as u32, Row { icon: &icon_of(it), title: &it.name, right: &right, sub: &sub, on: false });
        }
    }
    if ids.is_empty() {
        gfx::text_in(&mut g.canvas, &mut g.text, "Nothing to sell.", &gfx::STORY_I, rect(50, 180, W - 100, 40), Align::Left, Some(1));
    }
    let gold = g.save.gold.to_string();
    g.icon("icon.coin", 326, H - 126, 2, Act::Still);
    gfx::text_in(&mut g.canvas, &mut g.text, &gold, &gfx::UI_B, rect(366, H - 122, 150, 30), Align::Left, Some(1));
    gfx::text_in(&mut g.canvas, &mut g.text, &s.note, &gfx::SMALL, rect(326, H - 88, 246, 44), Align::Left, Some(2));
    pager(g, page, pages);
    g.icon_button(rect(W - 246, H - 128, 196, 76), Some("icon.x"), "Leave", 602, false, false);
}
