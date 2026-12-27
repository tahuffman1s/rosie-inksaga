//! The book of the company: who they are and what they wear, the satchel, the journal,
//! the map, and the settings. And the shops.

use super::{glyph_word, Dirty, Game, Input, Mode, H, W};
use crate::db::{Shop, STATS};
use crate::gfx::{self, rect, Blit};
use crate::world::{self, Map, PAGE_H, PAGE_W};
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
    page: usize,
    view: View,
    note: String,
    world: OnceCell<Option<Map>>,
}

impl Menu {
    pub fn at(tab: Tab) -> Menu {
        Menu { tab, hero: 0, page: 0, view: View::Main, note: String::new(), world: OnceCell::new() }
    }
}

const ROWS: usize = 9;
const LIST_Y: i32 = 150;
const ROW_H: i32 = 96;

fn row_rect(k: usize) -> Rect {
    rect(24, LIST_Y + k as i32 * ROW_H, W - 48, ROW_H - 8)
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

fn stat_line(it: &crate::db::Item) -> String {
    let mut s: Vec<String> = STATS.iter().zip(it.stats).filter(|(_, v)| *v != 0).map(|(k, v)| format!("{k} {v:+}")).collect();
    if !it.resist.is_empty() {
        s.push(format!("wards {}", it.resist.join(", ")));
    }
    s.join("  ")
}

fn usable_in_field(it: &crate::db::Item) -> bool {
    match (&it.kind[..], &it.use_) {
        ("use", Some((v, _))) => matches!(v.as_str(), "heal" | "mp" | "revive" | "cure" | "elixir" | "stat" | "tent"),
        ("tome", Some(_)) => true,
        _ => false,
    }
}

/// Use an item on a hero, outside battle. `Err` says why not.
fn use_item(g: &mut Game, item: &str, hero: usize) -> Result<String, String> {
    let db = g.db.clone();
    let it = db.items.get(item).ok_or("No such thing.")?;
    let (verb, arg) = it.use_.clone().ok_or("It has no use here.")?;
    let num: i32 = arg.parse().unwrap_or(0);
    if verb == "tent" {
        if !matches!(g.map.kind.as_str(), "world" | "field") {
            return Err("There is no room to camp here. Out in the open, then.".into());
        }
        g.save.heal_all(&db);
        g.save.give(item, -1);
        g.write_save();
        return Ok("The company camps, and wakes whole. (Saved.)".into());
    }
    let h = g.save.heroes.get_mut(hero).ok_or("Nobody.")?;
    let s = h.stats(&db);
    let name = h.name.clone();
    let out = match verb.as_str() {
        "heal" if h.hp > 0 && h.hp < s[0] => {
            h.hp = (h.hp + num).min(s[0]);
            format!("{name} recovers.")
        }
        "mp" if h.hp > 0 && h.mp < s[1] => {
            h.mp = (h.mp + num).min(s[1]);
            format!("{name}'s Ink is refilled.")
        }
        "elixir" if h.hp > 0 && (h.hp < s[0] || h.mp < s[1]) => {
            h.hp = s[0];
            h.mp = s[1];
            format!("{name} is made whole.")
        }
        "revive" if h.hp == 0 => {
            h.hp = (s[0] * num.clamp(1, 100) / 100).max(1);
            format!("{name} is called back.")
        }
        "cure" => return Err("Nothing ails anyone outside a fight.".into()),
        "stat" => {
            let w: Vec<&str> = arg.split_whitespace().collect();
            let i = STATS.iter().position(|k| Some(k) == w.first()).ok_or("Nothing happens.")?;
            let n: i32 = w.get(1).and_then(|x| x.parse().ok()).unwrap_or(1);
            h.bonus[i] += if i == 0 { n * 5 } else if i == 1 { n * 3 } else { n };
            format!("{name} is the better for it.")
        }
        "learn" => {
            if h.spells.contains(&arg) {
                return Err(format!("{name} knows it already."));
            }
            h.spells.push(arg.clone());
            let sp = db.spells.get(&arg);
            format!("{name} learns {}{}.", sp.map_or(arg.as_str(), |s| s.name.as_str()), sp.filter(|s| !s.glyph.is_empty()).map_or(String::new(), |s| format!(" (the {})", glyph_word(&s.glyph))))
        }
        _ => return Err("It would do nothing now.".into()),
    };
    g.save.give(item, -1);
    Ok(out)
}

pub(crate) fn input(g: &mut Game, input: Input, hit: Option<u32>) {
    let Mode::Menu(mut m) = std::mem::replace(&mut g.mode, Mode::Field) else { return };
    let db = g.db.clone();
    g.touch(Dirty::Some);
    let mut close = false;
    let mut run = None;
    match (&input, hit) {
        (Input::Back, _) | (_, Some(405)) => {
            if m.view != View::Main {
                m.view = View::Main;
                m.page = 0;
            } else {
                close = true;
            }
        }
        (_, Some(id)) if (400..405).contains(&id) => {
            m.tab = [Tab::Party, Tab::Items, Tab::Journal, Tab::Map, Tab::System][(id - 400) as usize];
            m.view = View::Main;
            m.page = 0;
            m.note.clear();
            g.touch(Dirty::Screen);
        }
        (Input::Forward, _) | (_, Some(407)) => m.page += 1,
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
        (_, Some(425)) => {
            // Walks with the company, or waits.
            if let Some(h) = g.save.heroes.get(m.hero) {
                let id = h.id.clone();
                if g.save.party.contains(&id) {
                    if id != "wren" && g.save.party.len() > 1 {
                        g.save.party.retain(|p| *p != id);
                    } else {
                        m.note = "The lamplighter leads.".into();
                    }
                } else if g.save.party.len() < 4 {
                    g.save.party.push(id);
                } else {
                    m.note = "Four walk together. Let someone rest first.".into();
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
                if let Some(o) = old {
                    g.save.give(&o, 1);
                }
                m.view = View::Main;
            }
        }
        (_, Some(id)) if (450..460).contains(&id) => {
            let k = m.page * ROWS + (id - 450) as usize;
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
                        if sp.kind != "heal" {
                            m.note = sp.desc.clone();
                        } else if caster.mp < sp.cost || caster.hp == 0 {
                            m.note = "Not enough Ink.".into();
                        } else {
                            let power = caster.stats(&db)[4] * sp.power / 100 + caster.level * 2 + sp.power / 6;
                            let all = sp.target == crate::db::Target::Allies;
                            let party = g.save.party.clone();
                            let mut order: Vec<usize> = (0..g.save.heroes.len()).filter(|&i| party.contains(&g.save.heroes[i].id) && g.save.heroes[i].hp > 0).collect();
                            order.sort_by_key(|&i| g.save.heroes[i].hp * 100 / g.save.heroes[i].stats(&db)[0].max(1));
                            let targets: Vec<usize> = if all { order } else { order.into_iter().take(1).collect() };
                            for i in targets {
                                let max = g.save.heroes[i].stats(&db)[0];
                                g.save.heroes[i].hp = (g.save.heroes[i].hp + power).min(max);
                            }
                            g.save.heroes[m.hero].mp -= sp.cost;
                            m.note = format!("{} is scrived.", sp.name);
                        }
                    }
                }
                (Tab::Items, _) => {
                    let items: Vec<String> = g.save.items.keys().cloned().collect();
                    if let Some(id) = items.get(k) {
                        if let Some(it) = db.items.get(id) {
                            m.note = it.desc.clone();
                            match &it.use_ {
                                Some((v, script)) if v == "read" => run = db.scripts.get(script).cloned(),
                                Some((v, _)) if v == "tent" => {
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
            g.write_save();
            m.note = if g.save_dir.is_some() { "The tale so far is written down.".into() } else { "There is nowhere to write it.".into() };
        }
        (_, Some(501)) => g.save.settings.stride = g.save.settings.stride % 3 + 1,
        (_, Some(502)) => {
            g.save.settings.turn_reader = !g.save.settings.turn_reader;
            g.upside_down = g.map.verso && g.save.settings.turn_reader;
            g.touch(Dirty::Full);
        }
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
        g.mode = Mode::Menu(m);
    }
}

fn frame(g: &mut Game, tab: Tab) {
    g.canvas.fill(255);
    for (i, (label, t)) in [("Company", Tab::Party), ("Satchel", Tab::Items), ("Journal", Tab::Journal), ("Map", Tab::Map), ("Book", Tab::System)].into_iter().enumerate() {
        g.button(rect(24 + i as i32 * 157, 56, 149, 72), label, 400 + i as u32, t == tab, false);
    }
    g.canvas.fill_rect(rect(24, 136, W - 48, 3), 0);
    g.button(rect(W - 224, H - 130, 200, 80), "Close", 405, false, false);
}

fn pager(g: &mut Game, page: usize, pages: usize) {
    g.button(rect(24, H - 130, 170, 80), "Earlier", 406, false, page == 0);
    g.button(rect(206, H - 130, 170, 80), "Later", 407, false, page + 1 >= pages);
    gfx::text_in(&mut g.canvas, &mut g.text, &format!("{} of {}", page + 1, pages.max(1)), &gfx::SMALL, rect(390, H - 100, 120, 24), Align::Left, Some(1));
}

fn list_row(g: &mut Game, k: usize, id: u32, title: &str, right: &str, sub: &str, on: bool) {
    let r = row_rect(k);
    g.canvas.fill_rect(r, 0);
    g.canvas.fill_rect(rect(r.x + 2, r.y + 2, r.w as i32 - 4, r.h as i32 - 4), if on { 221 } else { 255 });
    gfx::text_in(&mut g.canvas, &mut g.text, title, &gfx::UI_B, rect(r.x + 18, r.y + 10, 520, 30), Align::Left, Some(1));
    gfx::text_in(&mut g.canvas, &mut g.text, right, &gfx::UI, rect(r.x + 540, r.y + 10, r.w as i32 - 558, 30), Align::Right, Some(1));
    gfx::text_in(&mut g.canvas, &mut g.text, sub, &gfx::SMALL, rect(r.x + 18, r.y + 44, r.w as i32 - 36, 40), Align::Left, Some(2));
    g.hit(r, id);
}

pub(crate) fn paint(g: &mut Game, m: &Menu) {
    let db = g.db.clone();
    g.paint_status();
    frame(g, m.tab);
    match (m.tab, &m.view) {
        (Tab::Party, View::Main) | (_, View::UseOn(_)) => {
            let using = matches!(m.view, View::UseOn(_));
            if let View::UseOn(item) = &m.view {
                let name = db.items.get(item).map_or(item.clone(), |i| i.name.clone());
                gfx::text_in(&mut g.canvas, &mut g.text, &format!("{name} (x{}): for whom?", g.save.count(item)), &gfx::HEAD, rect(30, 150, W - 60, 44), Align::Left, Some(1));
            }
            let top = if using { 200 } else { 150 };
            let heroes: Vec<(String, String, i32, i32, i32, i32, i32, bool)> = g
                .save
                .heroes
                .iter()
                .map(|h| {
                    let s = h.stats(&db);
                    (h.id.clone(), h.name.clone(), h.level, h.hp, s[0], h.mp, s[1], g.save.party.contains(&h.id))
                })
                .collect();
            for (i, (id, name, level, hp, mhp, mp, mmp, walks)) in heroes.iter().enumerate() {
                let r = rect(24, top + i as i32 * 78, W - 48, 72);
                g.canvas.fill_rect(r, 0);
                g.canvas.fill_rect(rect(r.x + 2, r.y + 2, r.w as i32 - 4, r.h as i32 - 4), if i == m.hero && !using { 221 } else { 255 });
                let face = db.heroes.get(id).map(|h| h.face.clone()).unwrap_or_default();
                g.sprite(&face, r.x + 6, r.y + 4, 2, Blit::default());
                gfx::text_in(&mut g.canvas, &mut g.text, name, &gfx::NAME, rect(r.x + 82, r.y + 6, 200, 30), Align::Left, Some(1));
                gfx::text_in(&mut g.canvas, &mut g.text, &format!("Level {level}{}", if *walks { "" } else { "  (waits)" }), &gfx::SMALL, rect(r.x + 82, r.y + 40, 220, 22), Align::Left, Some(1));
                gfx::text_in(&mut g.canvas, &mut g.text, &format!("{hp}/{mhp}"), &gfx::NUM, rect(r.x + 300, r.y + 10, 120, 22), Align::Right, Some(1));
                gfx::bar(&mut g.canvas, rect(r.x + 432, r.y + 12, 320, 16), *hp, *mhp, 0);
                gfx::text_in(&mut g.canvas, &mut g.text, &format!("{mp}/{mmp}"), &gfx::SMALL, rect(r.x + 300, r.y + 40, 120, 22), Align::Right, Some(1));
                gfx::bar(&mut g.canvas, rect(r.x + 432, r.y + 42, 320, 12), *mp, *mmp, 119);
                g.hit(r, 430 + i as u32);
            }
            if using {
                gfx::text_in(&mut g.canvas, &mut g.text, &m.note, &gfx::STORY_I, rect(30, H - 220, W - 60, 70), Align::Left, Some(2));
                return;
            }
            // The chosen one, at length.
            let y = top + heroes.len() as i32 * 78 + 10;
            let Some(h) = g.save.heroes.get(m.hero).cloned() else { return };
            let def = db.heroes.get(&h.id);
            let s = h.stats(&db);
            gfx::text_in(&mut g.canvas, &mut g.text, &format!("{}, {}", h.name, def.map_or("", |d| d.title.as_str())), &gfx::HEAD, rect(30, y, W - 60, 40), Align::Left, Some(1));
            gfx::text_in(&mut g.canvas, &mut g.text, def.map_or("", |d| d.desc.as_str()), &gfx::SMALL, rect(30, y + 42, W - 60, 44), Align::Left, Some(2));
            let line = format!("Strength {}    Guard {}    Scrivening {}    Resistance {}", s[2], s[3], s[4], s[5]);
            gfx::text_in(&mut g.canvas, &mut g.text, &line, &gfx::UI, rect(30, y + 90, W - 60, 28), Align::Left, Some(1));
            let line = format!("Speed {}    Luck {}    To the next level: {} experience", s[6], s[7], (crate::state::xp_need(h.level) - h.xp).max(0));
            gfx::text_in(&mut g.canvas, &mut g.text, &line, &gfx::UI, rect(30, y + 120, W - 60, 28), Align::Left, Some(1));
            let name = |id: &Option<String>| id.as_ref().and_then(|i| db.items.get(i)).map_or("(nothing)".to_string(), |i| i.name.clone());
            let c = |s: &String| if s.is_empty() { None } else { Some(s.clone()) };
            let slots = [("Weapon", name(&h.weapon)), ("Armour", name(&h.armor)), ("Charm", name(&c(&h.charms[0]))), ("Charm", name(&c(&h.charms[1])))];
            for (i, (label, what)) in slots.iter().enumerate() {
                let r = rect(24 + (i as i32 % 2) * 392, y + 156 + (i as i32 / 2) * 78, 384, 70);
                g.canvas.fill_rect(r, 0);
                g.canvas.fill_rect(rect(r.x + 2, r.y + 2, r.w as i32 - 4, r.h as i32 - 4), 255);
                gfx::text_in(&mut g.canvas, &mut g.text, label, &gfx::SMALL, rect(r.x + 14, r.y + 8, 200, 20), Align::Left, Some(1));
                gfx::text_in(&mut g.canvas, &mut g.text, what, &gfx::UI_B, rect(r.x + 14, r.y + 32, 360, 30), Align::Left, Some(1));
                g.hit(r, 420 + i as u32);
            }
            g.button(rect(24, y + 320, 250, 76), "Skills and glyphs", 424, false, false);
            let walks = g.save.party.contains(&h.id);
            g.button(rect(290, y + 320, 250, 76), if walks { "Let them rest" } else { "Walk with us" }, 425, false, false);
            gfx::text_in(&mut g.canvas, &mut g.text, &m.note, &gfx::STORY_I, rect(30, H - 220, W - 60, 70), Align::Left, Some(2));
        }
        (Tab::Party, View::Equip(slot)) => {
            let items = fits(g, m.hero, *slot);
            let who = g.save.heroes.get(m.hero).map_or(String::new(), |h| h.name.clone());
            let pages = items.len().div_ceil(ROWS - 1).max(1);
            let page = m.page.min(pages - 1);
            gfx::text_in(&mut g.canvas, &mut g.text, &format!("What shall {who} {}?", ["wield", "wear", "carry", "carry"][*slot]), &gfx::HEAD, rect(30, 146, 560, 40), Align::Left, Some(1));
            g.button(rect(600, 144, 200, 50), "Nothing", 449, false, false);
            for (k, id) in items.iter().skip(page * ROWS).take(ROWS - 1).enumerate() {
                if let Some(it) = db.items.get(id) {
                    let n = g.save.count(id);
                    let r = row_rect(k + 1);
                    let _ = r;
                    list_row(g, k + 1, 450 + k as u32, &it.name, &format!("x{n}"), &format!("{}   {}", stat_line(it), it.desc), false);
                }
            }
            if items.is_empty() {
                gfx::text_in(&mut g.canvas, &mut g.text, "Nothing in the satchel fits.", &gfx::STORY_I, rect(30, 260, W - 60, 40), Align::Left, Some(1));
            }
            pager(g, page, pages);
        }
        (Tab::Party, View::Spells) => {
            let Some(h) = g.save.heroes.get(m.hero).cloned() else { return };
            let pages = h.spells.len().div_ceil(ROWS).max(1);
            let page = m.page.min(pages - 1);
            for (k, id) in h.spells.iter().skip(page * ROWS).take(ROWS).enumerate() {
                if let Some(sp) = db.spells.get(id) {
                    let how = if sp.glyph.is_empty() { String::new() } else { format!("Draw the {}{}.  ", glyph_word(&sp.glyph), ["", ", small", ", middling", ", large"][sp.tier.clamp(0, 3) as usize]) };
                    list_row(g, k, 450 + k as u32, &format!("        {}", sp.name), &format!("{} Ink", sp.cost), &format!("             {how}{}", sp.desc), false);
                    if !sp.glyph.is_empty() {
                        let r = row_rect(k);
                        let pts = crate::glyph::drawn(&sp.glyph, r.x + 14, r.y + 14, 56);
                        for w in pts.windows(2) {
                            g.canvas.line(w[0].0 as f32, w[0].1 as f32, w[1].0 as f32, w[1].1 as f32, 3.5, 0);
                        }
                        g.canvas.fill_circle(pts[0].0 as f32, pts[0].1 as f32, 5.0, 0);
                    }
                }
            }
            gfx::text_in(&mut g.canvas, &mut g.text, &m.note, &gfx::STORY_I, rect(390, H - 124, 200, 70), Align::Left, Some(2));
            pager(g, page, pages);
        }
        (Tab::Items, _) => {
            let items: Vec<(String, i32)> = g.save.items.iter().map(|(k, v)| (k.clone(), *v)).collect();
            let pages = items.len().div_ceil(ROWS).max(1);
            let page = m.page.min(pages - 1);
            for (k, (id, n)) in items.iter().skip(page * ROWS).take(ROWS).enumerate() {
                if let Some(it) = db.items.get(id) {
                    let sub = if matches!(it.kind.as_str(), "weapon" | "armor" | "charm") { format!("{}   {}", stat_line(it), it.desc) } else { it.desc.clone() };
                    list_row(g, k, 450 + k as u32, &it.name, &format!("x{n}"), &sub, false);
                }
            }
            if items.is_empty() {
                gfx::text_in(&mut g.canvas, &mut g.text, "The satchel is empty.", &gfx::STORY_I, rect(30, 180, W - 60, 40), Align::Left, Some(1));
            }
            gfx::text_in(&mut g.canvas, &mut g.text, &format!("{} gold", g.save.gold), &gfx::UI_B, rect(390, H - 124, 200, 30), Align::Left, Some(1));
            pager(g, page, pages);
        }
        (Tab::Journal, _) => {
            let mut qs: Vec<(&crate::db::Quest, i32)> = db.quests.values().map(|q| (q, g.save.var(&format!("q.{}", q.id)))).filter(|(_, s)| *s > 0).collect();
            qs.sort_by_key(|(q, s)| (*s >= 100, q.kind != "main", q.name.clone()));
            let pages = qs.len().div_ceil(ROWS).max(1);
            let page = m.page.min(pages - 1);
            for (k, (q, stage)) in qs.iter().skip(page * ROWS).take(ROWS).enumerate() {
                let text = if *stage >= 100 { "Done.".to_string() } else { q.stages.iter().rev().find(|(n, _)| n <= stage).map_or(String::new(), |(_, t)| t.clone()) };
                let kind = match q.kind.as_str() {
                    "main" => "The tale",
                    "guild" => "Guild",
                    "companion" => "A friend",
                    "bounty" => "Bounty",
                    _ => q.region.as_str(),
                };
                list_row(g, k, 460 + k as u32, &q.name, kind, &text, *stage >= 100);
            }
            if qs.is_empty() {
                gfx::text_in(&mut g.canvas, &mut g.text, "Nothing is written here yet.", &gfx::STORY_I, rect(30, 180, W - 60, 40), Align::Left, Some(1));
            }
            pager(g, page, pages);
        }
        (Tab::Map, _) => paint_map(g, m),
        (Tab::System, _) => {
            let s = g.save.settings.clone();
            let rows = [
                (500, "Write the tale down (save)".to_string()),
                (501, format!("Walking: {}", ["every step is shown", "two steps at a time", "three steps at a time"][(s.stride.clamp(1, 3) - 1) as usize])),
                (502, format!("On the Verso the reader is held upside down: {}", if s.turn_reader { "yes" } else { "no" })),
                (503, format!("The front light follows the lamp: {}", if s.living_lamp { "yes" } else { "no" })),
                (504, format!("Battles tell themselves: {}", if s.auto_text { "yes" } else { "no, I turn the page" })),
                (505, "Close the tale (save, and to the title)".to_string()),
            ];
            for (k, (id, label)) in rows.iter().enumerate() {
                g.button(rect(60, 180 + k as i32 * 100, W - 120, 84), label, *id, false, false);
            }
            let t = g.save.play_s;
            gfx::text_in(&mut g.canvas, &mut g.text, &format!("{} h {} min on the page.   {} steps.", t / 3600, t / 60 % 60, g.save.steps), &gfx::UI, rect(60, 800, W - 120, 30), Align::Center, Some(1));
            gfx::text_in(&mut g.canvas, &mut g.text, &m.note, &gfx::STORY_I, rect(60, 850, W - 120, 70), Align::Center, Some(2));
            gfx::text_in(&mut g.canvas, &mut g.text, "A stroke across a foe strikes it; a glyph drawn over it casts, larger for the greater spell. Scribble over a wall to take a rubbing. At a thin place, turn the reader over.", &gfx::SMALL, rect(60, 940, W - 120, 80), Align::Center, None);
        }
        _ => {}
    }
}

fn paint_map(g: &mut Game, m: &Menu) {
    let db = g.db.clone();
    let world_id = if g.map.verso { "verso" } else { "recto" };
    let Some(wm) = m.world.get_or_init(|| world::build(&db, world_id)).as_ref() else {
        gfx::text_in(&mut g.canvas, &mut g.text, "No map of this.", &gfx::STORY_I, rect(30, 180, W - 60, 40), Align::Left, Some(1));
        return;
    };
    let s = 3;
    let (ox, oy) = ((W - wm.w * s) / 2, 160);
    g.canvas.fill_rect(rect(ox - 4, oy - 4, wm.w * s + 8, wm.h * s + 8), 0);
    g.canvas.fill_rect(rect(ox, oy, wm.w * s, wm.h * s), 238);
    for py in 0..wm.h / PAGE_H {
        for px in 0..wm.w / PAGE_W {
            if !g.save.pages.contains(&format!("{world_id}:{px}:{py}")) {
                // Unwalked: left blank but for a faint grid.
                g.canvas.fill_rect(rect(ox + px * PAGE_W * s, oy + py * PAGE_H * s, PAGE_W * s - 1, PAGE_H * s - 1), 221);
                continue;
            }
            for ty in 0..PAGE_H {
                for tx in 0..PAGE_W {
                    let (x, y) = (px * PAGE_W + tx, py * PAGE_H + ty);
                    let v: u8 = match wm.tile(x, y) {
                        '~' => 153,
                        '^' => 68,
                        't' | 'f' | 'y' => 119,
                        ':' | '=' => 0,
                        'o' => 136,
                        '%' | 'd' | 'q' => 255,
                        '_' | '+' => 221,
                        '-' => 170,
                        _ => 238,
                    };
                    g.canvas.fill_rect(rect(ox + x * s, oy + y * s, s, s), v);
                }
            }
        }
    }
    for p in db.places.values().filter(|p| p.world == world_id && g.save.found.contains(&p.id)) {
        let (x, y) = world::place_at(p);
        g.canvas.fill_rect(rect(ox + x * s - 5, oy + y * s - 5, 12, 12), 0);
        g.canvas.fill_rect(rect(ox + x * s - 2, oy + y * s - 2, 6, 6), 255);
        gfx::text_in(&mut g.canvas, &mut g.text, &p.name, &gfx::SMALL, rect(ox + x * s - 80, oy + y * s + 8, 166, 20), Align::Center, Some(1));
    }
    // Where the company is: on the world, or at the place whose map they are in.
    let at = if g.map.kind == "world" {
        Some((g.save.x, g.save.y))
    } else {
        g.map.world.as_ref().and_then(|p| db.places.get(p)).or_else(|| db.places.values().find(|p| p.map == g.map.id)).filter(|p| p.world == world_id).map(world::place_at)
    };
    if let Some((x, y)) = at {
        g.canvas.fill_circle((ox + x * s) as f32, (oy + y * s) as f32, 10.0, 0);
        g.canvas.fill_circle((ox + x * s) as f32, (oy + y * s) as f32, 6.0, 255);
        g.canvas.fill_circle((ox + x * s) as f32, (oy + y * s) as f32, 3.0, 0);
    }
    let y = oy + wm.h * s + 24;
    gfx::text_in(&mut g.canvas, &mut g.text, if g.map.verso { "The Verso: the back of the page" } else { "Aumeren" }, &gfx::HEAD, rect(30, y, W - 60, 40), Align::Left, Some(1));
    // What the tale asks next.
    let main = db.quests.values().filter(|q| q.kind == "main").filter_map(|q| {
        let st = g.save.var(&format!("q.{}", q.id));
        (st > 0 && st < 100).then(|| (q.name.clone(), q.stages.iter().rev().find(|(n, _)| *n <= st).map_or(String::new(), |(_, t)| t.clone())))
    });
    let mut yy = y + 50;
    for (name, text) in main.take(3) {
        gfx::text_in(&mut g.canvas, &mut g.text, &name, &gfx::UI_B, rect(30, yy, W - 60, 28), Align::Left, Some(1));
        yy += 30 + gfx::text_in(&mut g.canvas, &mut g.text, &text, &gfx::UI, rect(30, yy + 28, W - 60, 80), Align::Left, Some(3)) + 8;
    }
}

// ---------------------------------------------------------------- shops

pub(crate) struct ShopUi {
    shop: Shop,
    sell: bool,
    page: usize,
    note: String,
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
        (Input::Forward, _) | (_, Some(407)) => s.page += 1,
        (_, Some(id)) if (610..620).contains(&id) => {
            let k = s.page * ROWS + (id - 610) as usize;
            if s.sell {
                if let Some(it) = sellable(g).get(k).and_then(|i| db.items.get(i)) {
                    g.save.give(&it.id, -1);
                    g.save.gold += it.price / 2;
                    s.note = format!("Sold {} for {} gold.", it.name, it.price / 2);
                }
            } else if let Some(it) = s.shop.items.get(k).and_then(|i| db.items.get(i)) {
                if g.save.gold < it.price {
                    s.note = "Not enough gold.".into();
                } else if g.save.count(&it.id) >= 99 {
                    s.note = "The satchel will hold no more of those.".into();
                } else {
                    g.save.gold -= it.price;
                    g.save.give(&it.id, 1);
                    s.note = format!("Bought {}.", it.name);
                }
            }
        }
        _ => {}
    }
    g.mode = Mode::Shop(s);
}

pub(crate) fn paint_shop(g: &mut Game, s: &ShopUi) {
    let db = g.db.clone();
    g.paint_status();
    g.canvas.fill_rect(rect(0, 43, W, H - 43), 255);
    gfx::text_in(&mut g.canvas, &mut g.text, &s.shop.name, &gfx::HEAD, rect(30, 60, 420, 44), Align::Left, Some(1));
    g.button(rect(470, 56, 160, 72), "Buy", 600, !s.sell, false);
    g.button(rect(640, 56, 160, 72), "Sell", 601, s.sell, false);
    g.canvas.fill_rect(rect(24, 136, W - 48, 3), 0);
    let ids: Vec<String> = if s.sell { sellable(g) } else { s.shop.items.clone() };
    let pages = ids.len().div_ceil(ROWS).max(1);
    let page = s.page.min(pages - 1);
    for (k, id) in ids.iter().skip(page * ROWS).take(ROWS).enumerate() {
        if let Some(it) = db.items.get(id) {
            let have = g.save.count(id);
            let price = if s.sell { it.price / 2 } else { it.price };
            let who: Vec<String> = if matches!(it.kind.as_str(), "weapon" | "armor") { g.save.heroes.iter().filter(|h| db.heroes.get(&h.id).is_some_and(|d| d.classes.contains(&it.class))).map(|h| h.name.clone()).collect() } else { Vec::new() };
            let mut sub = stat_line(it);
            if !who.is_empty() {
                sub = format!("{sub}   for {}", who.join(", "));
            }
            let sub = if sub.is_empty() { it.desc.clone() } else { format!("{sub}   {}", it.desc) };
            list_row(g, k, 610 + k as u32, &it.name, &format!("{price} gold   (have {have})"), &sub, !s.sell && g.save.gold < it.price);
        }
    }
    if ids.is_empty() {
        gfx::text_in(&mut g.canvas, &mut g.text, "Nothing.", &gfx::STORY_I, rect(30, 180, W - 60, 40), Align::Left, Some(1));
    }
    gfx::text_in(&mut g.canvas, &mut g.text, &s.note, &gfx::STORY_I, rect(390, H - 128, 220, 70), Align::Left, Some(2));
    pager(g, page, pages);
    g.button(rect(W - 224, H - 130, 200, 80), "Leave", 602, false, false);
}
