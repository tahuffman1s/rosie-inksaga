//! The books under Quests: the monsters met, the fish caught, and the story so far, which
//! is also shown when a save is opened after some time ("Last time...").

use super::menu::{self, Menu};
use super::stage::Act;
use super::{Game, H, W};
use crate::db::{Db, Monster};
use crate::gfx::{self, rect, Blit};
use rosie_app::rosie_ui::text::Align;

pub(crate) const PAGES: [(&str, &str); 7] = [("Quests", "icon.quest"), ("Monsters", "icon.skull"), ("Fish", "icon.fish"), ("Story", "icon.book"), ("Jobs", "icon.page"), ("Skills", "icon.star"), ("People", "icon.heart")];
/// Where the button of each stands: four, and three under them.
pub(crate) const PLACES: [(i32, i32); 7] = [(0, 0), (0, 1), (1, 1), (2, 0), (1, 0), (2, 1), (3, 0)];

/// So many beaten, and one knows what hurts them and what they carry.
const KNOWN: i32 = 3;

/// The monsters met, by level.
pub(crate) fn met(g: &Game) -> Vec<String> {
    let mut v: Vec<&Monster> = g.db.monsters.values().filter(|m| g.save.seen.contains(&m.id) || g.save.beaten.contains_key(&m.id)).collect();
    v.sort_by_key(|m| (m.level, m.name.clone()));
    v.into_iter().map(|m| m.id.clone()).collect()
}

/// Where a monster is found, as the encounters tell.
pub fn haunts(db: &Db, id: &str) -> Vec<String> {
    let tables: Vec<&String> = db.encounters.values().filter(|e| e.groups.iter().any(|(_, g)| g.iter().any(|m| m == id))).map(|e| &e.id).collect();
    let mut out: Vec<String> = Vec::new();
    let mut add = |s: String| {
        if !s.is_empty() && !out.contains(&s) {
            out.push(s);
        }
    };
    for w in db.worlds.values() {
        for (zone, t) in &w.enc {
            if tables.contains(&t) {
                add(if w.verso { "The Verso".into() } else { country(*zone).into() });
            }
        }
    }
    for d in db.dungeons.values().filter(|d| d.enc.as_ref().is_some_and(|e| tables.contains(&e))) {
        add(d.name.clone());
    }
    for m in db.maps.values().filter(|m| m.enc.as_ref().is_some_and(|e| tables.contains(&e))) {
        add(m.name.clone());
    }
    out
}

/// The name of a zone of the world (`data/world/atlas.db`).
fn country(zone: char) -> &'static str {
    match zone {
        'a' => "Tamsin Vale",
        'b' => "Caldermark",
        'c' => "The north march",
        't' => "The Thornwald",
        'T' => "The deep Thornwald",
        'g' => "The Brannoch hills",
        'G' => "The high Brannoch",
        'q' => "Qasreth",
        'Q' => "The deep desert",
        'e' => "The Tidewrit Coast",
        'i' => "The isles",
        'o' => "The open sea",
        'm' => "Gloamfen",
        'M' => "The deep fen",
        'n' => "The snowfields",
        'w' => "The Pale",
        'x' => "Mount Colophon",
        _ => "",
    }
}

const ROWS: usize = 8;
const ROW_H: i32 = 98;
const TOP: i32 = 276;

pub(crate) fn rows() -> usize {
    ROWS
}

pub(crate) fn paint_monsters(g: &mut Game, m: &Menu) {
    let db = g.db.clone();
    if let Some(mon) = m.monster.as_ref().and_then(|id| db.monsters.get(id)) {
        paint_monster(g, mon);
        return;
    }
    let ids = met(g);
    let pages = ids.len().div_ceil(ROWS).max(1);
    let page = m.page.min(pages - 1);
    for (k, id) in ids.iter().skip(page * ROWS).take(ROWS).enumerate() {
        let Some(mon) = db.monsters.get(id) else { continue };
        let r = rect(36, TOP + k as i32 * ROW_H, W - 72, ROW_H - 8);
        gfx::plate(&mut g.canvas, r, 255, 3);
        if let Some(s) = g.sprites.get(&mon.sprite).cloned() {
            let scale = (80 / s.w.max(s.h)).max(1);
            gfx::blit(&mut g.canvas, &s, r.x + 50 - s.w * scale / 2, r.y + 45 - s.h * scale / 2, scale, Blit::default());
        }
        let n = g.save.beaten.get(id).copied().unwrap_or(0);
        gfx::text_in(&mut g.canvas, &mut g.text, &mon.name, &gfx::UI_B, rect(r.x + 112, r.y + 14, 380, 30), Align::Left, Some(1));
        gfx::text_in(&mut g.canvas, &mut g.text, &format!("Level {}{}", mon.level, if mon.boss { ".  Boss" } else { "" }), &gfx::SMALL, rect(r.x + 112, r.y + 48, 380, 24), Align::Left, Some(1));
        gfx::text_in(&mut g.canvas, &mut g.text, &if n > 0 { format!("Beaten: {n}") } else { "Not beaten yet".into() }, &gfx::UI, rect(r.x + 480, r.y + 30, r.w as i32 - 500, 30), Align::Right, Some(1));
        g.hit(r, 470 + k as u32);
    }
    if ids.is_empty() {
        gfx::text_in(&mut g.canvas, &mut g.text, "You have not met any monsters yet.", &gfx::STORY_I, rect(50, 296, W - 100, 40), Align::Left, Some(1));
    }
    gfx::text_in(&mut g.canvas, &mut g.text, &format!("{} of {}", ids.len(), db.monsters.len()), &gfx::UI_B, rect(320, H - 104, 250, 28), Align::Center, Some(1));
    menu::pager(g, page, pages);
}

fn paint_monster(g: &mut Game, mon: &Monster) {
    let db = g.db.clone();
    let n = g.save.beaten.get(&mon.id).copied().unwrap_or(0);
    page_title(g, "Monsters");
    let known = n >= KNOWN || (mon.boss && n > 0) || g.save.seen.contains(&format!("scan.{}", mon.id));
    // Its picture, on a page of its own.
    let r = rect(50, 214, 330, 330);
    gfx::window(&mut g.canvas, r);
    if let Some(s) = g.sprites.get(&mon.sprite).cloned() {
        let k = (270 / s.w.max(s.h)).max(1);
        g.act(&mon.sprite, r.x + (330 - s.w * k) / 2, r.y + 300 - s.h * k, k, Blit::default(), Act::Foe { phase: 0, hurt: 0 }, r);
    }
    let (x, w) = (410, W - 460);
    gfx::text_in(&mut g.canvas, &mut g.text, &mon.name, &gfx::HEAD, rect(x, 214, w, 84), Align::Left, Some(2));
    let kind = format!("Level {}{}.  {}", mon.level, if mon.boss { ", boss" } else { "" }, mon.family);
    gfx::text_in(&mut g.canvas, &mut g.text, &kind, &gfx::UI, rect(x, 304, w, 30), Align::Left, Some(1));
    gfx::text_in(&mut g.canvas, &mut g.text, &format!("Beaten: {n}"), &gfx::UI_B, rect(x, 340, w, 30), Align::Left, Some(1));
    let stats = [("Health", mon.stats[0]), ("Attack", mon.stats[1]), ("Defence", mon.stats[2]), ("Magic", mon.stats[3]), ("Speed", mon.stats[5])];
    for (i, (label, v)) in stats.into_iter().enumerate() {
        let y = 384 + i as i32 * 32;
        gfx::text_in(&mut g.canvas, &mut g.text, label, &gfx::UI, rect(x, y, 160, 28), Align::Left, Some(1));
        gfx::text_in(&mut g.canvas, &mut g.text, &if known { v.to_string() } else { "?".into() }, &gfx::UI_B, rect(x + 150, y, 90, 28), Align::Right, Some(1));
    }
    let desc = if n > 0 { mon.desc.as_str() } else { "Beat one to learn more about it." };
    gfx::text_in(&mut g.canvas, &mut g.text, desc, &gfx::STORY, rect(56, 566, W - 112, 140), Align::Left, Some(4));
    gfx::rule(&mut g.canvas, 50, 716, W - 100);
    let mut y = 742;
    for (label, list) in [("Weak to", &mon.weak), ("Resists", &mon.resist)] {
        gfx::text_in(&mut g.canvas, &mut g.text, label, &gfx::UI_B, rect(56, y + 6, 130, 30), Align::Left, Some(1));
        if !known || list.is_empty() {
            gfx::text_in(&mut g.canvas, &mut g.text, if known { "Nothing" } else { "?" }, &gfx::UI, rect(190, y + 6, 200, 30), Align::Left, Some(1));
        } else {
            let mut x = 190;
            for e in list {
                g.sprite(&format!("icon.el.{e}"), x, y + 2, 2, Blit::default());
                let name = format!("{}{}", e[..1].to_uppercase(), &e[1..]);
                let w = g.text.width(&name, &gfx::UI) as i32;
                gfx::text_in(&mut g.canvas, &mut g.text, &name, &gfx::UI, rect(x + 40, y + 6, w + 6, 30), Align::Left, Some(1));
                x += w + 66;
            }
        }
        y += 46;
    }
    let drops: Vec<String> = mon.drops.iter().filter_map(|(i, _)| db.items.get(i)).map(|i| i.name.clone()).collect();
    let homes = haunts(&db, &mon.id);
    for (label, text) in [("Drops", if !known { "?".into() } else if drops.is_empty() { "Nothing".into() } else { drops.join(", ") }), ("Lives in", if n == 0 { "?".into() } else if homes.is_empty() { "Met only once, in the story.".to_string() } else { homes.join(", ") })] {
        gfx::text_in(&mut g.canvas, &mut g.text, label, &gfx::UI_B, rect(56, y + 6, 130, 30), Align::Left, Some(1));
        gfx::text_in(&mut g.canvas, &mut g.text, &text, &gfx::UI, rect(190, y + 6, W - 250, 90), Align::Left, Some(3));
        y += 98;
    }
    if !known && n > 0 {
        gfx::text_in(&mut g.canvas, &mut g.text, &format!("Beat {} more to learn the rest.", KNOWN - n), &gfx::SMALL, rect(56, H - 104, 340, 26), Align::Left, Some(1));
    }
    g.icon_button(rect(W - 456, H - 128, 196, 76), Some("icon.arrow.l"), "Back", 483, false, false);
}

pub(crate) fn paint_fish(g: &mut Game, m: &Menu) {
    let db = g.db.clone();
    let mut all: Vec<&crate::db::Fish> = db.fish.values().collect();
    all.sort_by_key(|f| (!g.save.fish.contains_key(&f.id), f.waters.clone(), f.size));
    let pages = all.len().div_ceil(ROWS).max(1);
    let page = m.page.min(pages - 1);
    for (k, f) in all.iter().skip(page * ROWS).take(ROWS).enumerate() {
        let r = rect(36, TOP + k as i32 * ROW_H, W - 72, ROW_H - 8);
        gfx::plate(&mut g.canvas, r, 255, 3);
        let had = g.save.fish.get(&f.id).copied();
        g.sprite("icon.fish", r.x + 20, r.y + 18, 3, Blit { pale: had.is_none(), ..Default::default() });
        let waters = f.waters.iter().map(|w| water_word(w)).collect::<Vec<_>>().join(", ");
        match had {
            Some((n, best)) => {
                gfx::text_in(&mut g.canvas, &mut g.text, &f.name, &gfx::UI_B, rect(r.x + 92, r.y + 10, 380, 30), Align::Left, Some(1));
                gfx::text_in(&mut g.canvas, &mut g.text, &format!("{n} caught, best {best} cm"), &gfx::UI, rect(r.x + 400, r.y + 10, r.w as i32 - 420, 30), Align::Right, Some(1));
                gfx::text_in(&mut g.canvas, &mut g.text, &f.desc, &gfx::SMALL, rect(r.x + 92, r.y + 44, r.w as i32 - 112, 26), Align::Left, Some(1));
            }
            None => {
                gfx::text_in(&mut g.canvas, &mut g.text, "Not caught yet", &gfx::STORY_I, rect(r.x + 92, r.y + 8, 380, 34), Align::Left, Some(1));
                gfx::text_in(&mut g.canvas, &mut g.text, &format!("Lives in {waters}."), &gfx::SMALL, rect(r.x + 92, r.y + 48, r.w as i32 - 112, 26), Align::Left, Some(1));
            }
        }
    }
    gfx::text_in(&mut g.canvas, &mut g.text, &format!("{} of {}", g.save.fish.len(), db.fish.len()), &gfx::UI_B, rect(320, H - 104, 250, 28), Align::Center, Some(1));
    menu::pager(g, page, pages);
}

fn water_word(w: &str) -> &'static str {
    match w {
        "sea" => "the sea",
        "marsh" => "the marshes",
        "snow" => "icy water",
        "desert" => "desert pools",
        "forest" => "forest streams",
        _ => "rivers and ponds",
    }
}

/// The story so far, from `y` to `bottom`: the chapters read, what happened last, and what
/// is next.
pub(crate) fn paint_story(g: &mut Game, mut y: i32, bottom: i32) {
    let db = g.db.clone();
    let (x, w) = (60, W - 120);
    let mut mains: Vec<(&crate::db::Quest, i32)> = db.quests.values().filter(|q| q.kind == "main").map(|q| (q, g.save.var(&format!("q.{}", q.id)))).filter(|(_, s)| *s > 0).collect();
    mains.sort_by_key(|(q, _)| q.id.clone());
    let done: Vec<&str> = mains.iter().filter(|(q, s)| *s >= 100 && !q.past.is_empty()).map(|(q, _)| q.past.as_str()).collect();
    let next = mains.iter().find(|(_, s)| *s < 100).map(|(q, s)| (q.name.clone(), q.stages.iter().rev().find(|(n, _)| n <= s).map_or(String::new(), |(_, t)| t.clone())));
    // What is next takes the room it needs; the past gets the rest, the newest of it.
    let need = |g: &mut Game, t: &str, style: &rosie_app::rosie_ui::theme::TextStyle| g.text.measure(t, style, Some(w as u32), None).1 as i32;
    let next_h = next.as_ref().map_or(0, |(_, t)| need(g, t, &gfx::STORY) + 76);
    let log: Vec<String> = g.save.log.iter().rev().take(5).rev().cloned().collect();
    let log_h = if log.is_empty() { 0 } else { 56 + log.len() as i32 * 32 };
    let mut from = done.len();
    let mut room = bottom - y - next_h - log_h - 20;
    while from > 0 {
        let h = need(g, done[from - 1], &gfx::STORY) + 10;
        if h > room {
            break;
        }
        room -= h;
        from -= 1;
    }
    for t in &done[from..] {
        y += gfx::text_in(&mut g.canvas, &mut g.text, t, &gfx::STORY, rect(x, y, w, 400), Align::Left, None) + 10;
    }
    if !log.is_empty() {
        y += 6;
        gfx::text_in(&mut g.canvas, &mut g.text, "Lately", &gfx::UI_B, rect(x, y, w, 30), Align::Left, Some(1));
        y += 34;
        for t in &log {
            g.canvas.fill_circle((x + 8) as f32, (y + 14) as f32, 4.0, 0);
            gfx::text_in(&mut g.canvas, &mut g.text, t, &gfx::UI, rect(x + 24, y, w - 24, 30), Align::Left, Some(1));
            y += 32;
        }
        y += 16;
    }
    if let Some((name, text)) = next {
        g.icon("icon.crown", x, y, 2, Act::Hint { every: 700 });
        gfx::text_in(&mut g.canvas, &mut g.text, &format!("Next: {name}"), &gfx::UI_B, rect(x + 44, y + 4, w - 44, 30), Align::Left, Some(1));
        gfx::text_in(&mut g.canvas, &mut g.text, &text, &gfx::STORY, rect(x, y + 42, w, bottom - y - 42), Align::Left, None);
    } else if mains.is_empty() {
        gfx::text_in(&mut g.canvas, &mut g.text, "The story has only just begun.", &gfx::STORY_I, rect(x, y, w, 40), Align::Left, Some(1));
    }
}

fn page_title(g: &mut Game, title: &str) {
    gfx::text_in(&mut g.canvas, &mut g.text, title, &gfx::HEAD, rect(50, 146, W - 100, 44), Align::Center, Some(1));
}

/// The picture of a kind of work.
fn job_icon(kind: &str) -> &'static str {
    match kind {
        "hunt" => "icon.sword",
        "bounty" => "icon.skull",
        "bring" => "icon.loot",
        "fish" => "icon.fish",
        "cook" => "icon.food",
        "smith" => "icon.maul",
        "letter" => "icon.letter",
        "cheer" => "icon.talk",
        _ => "icon.eye",
    }
}

/// How far a job is, in few words.
fn job_state(g: &Game, j: &crate::state::Job) -> String {
    let n = g.job_done(j);
    if n >= j.need {
        "Done".into()
    } else if j.need > 1 {
        format!("{n} of {}", j.need)
    } else {
        String::new()
    }
}

/// The work taken on.
pub(crate) fn paint_jobs(g: &mut Game, m: &Menu) {
    let follow = g.save.follow.clone();
    for (k, j) in g.save.jobs.clone().iter().enumerate() {
        let r = rect(36, 278 + k as i32 * 154, W - 72, 146);
        gfx::plate(&mut g.canvas, r, 255, 3);
        let on = g.save.settings.guide && follow == format!("job:{k}");
        if on {
            gfx::frame(&mut g.canvas, rect(r.x + 5, r.y + 5, r.w as i32 - 10, r.h as i32 - 13), 1, 0);
            g.icon("icon.star", r.x + 22, r.y + 88, 2, Act::Bob { phase: 0, every: 700 });
        }
        g.canvas.fill_rect(rect(r.x + 76, r.y + 10, 1, r.h as i32 - 23), 0);
        g.sprite(job_icon(&j.kind), r.x + 14, r.y + 22, 3, Blit::default());
        let (x, w) = (r.x + 92, r.w as i32 - 112);
        let (state, line) = (job_state(g, j), g.job_line(j));
        gfx::text_in(&mut g.canvas, &mut g.text, &j.title, &gfx::UI_B, rect(x, r.y + 14, w - 130, 30), Align::Left, Some(1));
        gfx::text_in(&mut g.canvas, &mut g.text, &state, &gfx::UI_B, rect(x + w - 130, r.y + 14, 130, 30), Align::Right, Some(1));
        gfx::text_in(&mut g.canvas, &mut g.text, &line, &gfx::UI, rect(x, r.y + 50, w, 60), Align::Left, Some(2));
        let pay = j.gold.to_string();
        g.sprite("icon.coin", x, r.y + 104, 2, Blit::default());
        gfx::text_in(&mut g.canvas, &mut g.text, &pay, &gfx::UI_B, rect(x + 40, r.y + 108, 120, 28), Align::Left, Some(1));
        if let Some(i) = g.db.items.get(&j.item).map(|i| i.name.clone()) {
            gfx::text_in(&mut g.canvas, &mut g.text, &format!("and {i}"), &gfx::UI, rect(x + 130, r.y + 108, w - 130, 28), Align::Left, Some(1));
        }
        g.hit(r, 470 + k as u32);
    }
    if g.save.jobs.is_empty() {
        gfx::text_in(&mut g.canvas, &mut g.text, "Nobody is waiting for anything from you.", &gfx::STORY_I, rect(50, 296, W - 100, 40), Align::Left, Some(1));
    }
    gfx::text_in(&mut g.canvas, &mut g.text, &m.note, &gfx::SMALL, rect(50, H - 116, 500, 60), Align::Left, Some(2));
}

/// Which job is open in the book.
fn job_of(m: &Menu) -> Option<usize> {
    m.monster.as_ref()?.strip_prefix("job:")?.parse().ok()
}

/// One of them: the note itself, how far it is, and what to do about it.
pub(crate) fn paint_job(g: &mut Game, m: &Menu) {
    let Some((i, j)) = job_of(m).and_then(|i| Some((i, g.save.jobs.get(i)?.clone()))) else { return };
    page_title(g, "Jobs");
    super::paper::paint_note(g, &super::jobs::note_of_job(g, &j), rect(110, 206, W - 220, 470), 0);
    gfx::rule(&mut g.canvas, 50, 726, W - 100);
    let (state, line) = (job_state(g, &j), g.job_line(&j));
    gfx::text_in(&mut g.canvas, &mut g.text, &j.title, &gfx::HEAD, rect(56, 752, W - 250, 40), Align::Left, Some(1));
    gfx::text_in(&mut g.canvas, &mut g.text, &state, &gfx::HEAD, rect(W - 216, 752, 160, 40), Align::Right, Some(1));
    gfx::text_in(&mut g.canvas, &mut g.text, &line, &gfx::STORY, rect(56, 800, W - 112, 76), Align::Left, Some(2));
    paint_pay(g, &j, 56, 884);
    let on = g.save.settings.guide && g.save.follow == format!("job:{i}");
    g.icon_button(rect(50, 950, 350, 84), Some("icon.star"), if on { "Following" } else { "Follow" }, 460, on, false);
    g.icon_button(rect(425, 950, 350, 84), Some("icon.x"), if m.note.is_empty() { "Give up" } else { "Really give up?" }, 461, false, false);
    g.icon_button(rect(50, H - 128, 196, 76), Some("icon.arrow.l"), "Back", 483, false, false);
}

/// What a job pays, in a line.
pub(super) fn paint_pay(g: &mut Game, j: &crate::state::Job, mut x: i32, y: i32) {
    let item = g.db.items.get(&j.item).map(|i| i.name.clone());
    for (icon, text) in [("icon.coin", Some(format!("{} gold", j.gold))), ("icon.star", Some(format!("{} XP", j.xp))), ("icon.bag", item)] {
        let Some(text) = text else { continue };
        g.sprite(icon, x, y, 2, Blit::default());
        let w = g.text.width(&text, &gfx::UI_B) as i32;
        gfx::text_in(&mut g.canvas, &mut g.text, &text, &gfx::UI_B, rect(x + 40, y + 4, w + 8, 30), Align::Left, Some(1));
        x += w + 72;
    }
}

/// Follow a job, or give it up (asked twice).
pub(crate) fn job_input(g: &mut Game, m: &mut Menu, id: u32) {
    let Some(i) = job_of(m) else { return };
    if id == 460 {
        let me = format!("job:{i}");
        let on = g.save.settings.guide && g.save.follow == me;
        g.save.follow = if on { String::new() } else { me };
        g.save.settings.guide = true;
        m.monster = None;
        m.note = if on { "The arrow follows the main quest." } else if g.lead().is_some() { "The arrow shows the way." } else { "Nobody knows the way from here." }.into();
    } else if m.note.is_empty() {
        m.note = "?".into();
    } else {
        g.drop_job(i);
        m.monster = None;
        m.note.clear();
    }
}

/// What the leader has learned by doing it.
pub(crate) fn paint_skills(g: &mut Game) {
    const ICONS: [&str; 7] = ["icon.ink", "icon.rod", "icon.food", "icon.maul", "icon.gem", "icon.key", "icon.hand"];
    for (k, (id, name, what)) in super::SKILLS.into_iter().enumerate() {
        let r = rect(36, 278 + k as i32 * 112, W - 72, 104);
        let (level, part) = g.save.skills.get(id).copied().unwrap_or((0, 0));
        gfx::plate(&mut g.canvas, r, 255, 3);
        g.canvas.fill_rect(rect(r.x + 76, r.y + 10, 1, r.h as i32 - 23), 0);
        g.sprite(ICONS[k], r.x + 14, r.y + 26, 3, Blit::default());
        gfx::text_in(&mut g.canvas, &mut g.text, name, &gfx::UI_B, rect(r.x + 92, r.y + 12, 230, 30), Align::Left, Some(1));
        gfx::text_in(&mut g.canvas, &mut g.text, &format!("Level {level}"), &gfx::UI_B, rect(r.x + r.w as i32 - 140, r.y + 12, 120, 30), Align::Right, Some(1));
        g.live_bar(&format!("skill.{id}"), rect(r.x + 330, r.y + 18, 260, 18), if level >= 50 { 1 } else { part }, if level >= 50 { 1 } else { 10 + level * 4 }, 0);
        gfx::text_in(&mut g.canvas, &mut g.text, what, &gfx::UI, rect(r.x + 92, r.y + 54, r.w as i32 - 112, 30), Align::Left, Some(1));
    }
}

/// "Last time...": shown when a save is opened that has lain for a while.
pub(crate) fn paint_recap(g: &mut Game) {
    g.page_edge();
    gfx::text_in(&mut g.canvas, &mut g.text, "Last time...", &gfx::BIG, rect(40, 64, W - 80, 70), Align::Center, Some(1));
    gfx::rule(&mut g.canvas, 120, 146, W - 240);
    let db = g.db.clone();
    let faces: Vec<String> = g.save.party.iter().filter_map(|id| db.heroes.get(id)).map(|h| h.face.clone()).collect();
    let x0 = (W - faces.len() as i32 * 116 + 20) / 2;
    for (i, f) in faces.iter().enumerate() {
        g.portrait(f, x0 + i as i32 * 116, 178, 3, false, 0, 0);
    }
    gfx::text_in(&mut g.canvas, &mut g.text, &format!("You are in {}.", g.map.name), &gfx::STORY_I, rect(60, 292, W - 120, 36), Align::Center, Some(1));
    paint_story(g, 346, H - 170);
    g.icon_button(rect(262, H - 140, 300, 84), Some("icon.check"), "Go on", 1, false, false);
}
