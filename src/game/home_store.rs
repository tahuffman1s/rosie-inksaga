//! What is in a chest: the bag on the left, the chest on the right, and a tap carries things
//! over, one, five or all of them at a time. Each chest has a content of its own
//! (`home::Homes::chests`).

use super::home::Chest;
use super::menu::icon_of;
use super::{Dirty, Game, Input, H, W};
use crate::db::Item;
use crate::gfx::{self, rect, Blit};
use rosie_app::rosie_ui::text::Align;
use std::collections::BTreeMap;

pub(super) const ROWS: usize = 10;
const KINDS: [&str; 6] = ["All", "Use", "Gear", "Books", "Loot", "House"];
const SORTS: [&str; 4] = ["By kind", "By name", "By price", "By number"];
const MUCH: [&str; 3] = ["1", "5", "All"];
const LONGEST: usize = 14;

pub(crate) struct Store {
    /// Which chest.
    pub key: String,
    pub kind: usize,
    pub sort: usize,
    /// One, five or all of a thing.
    pub much: usize,
    pub page: [usize; 2],
    pub note: String,
    /// The name that is being written on the lid.
    pub naming: Option<String>,
}

impl Store {
    pub fn new(key: &str) -> Store {
        Store { key: key.into(), kind: 0, sort: 0, much: 0, page: [0, 0], note: String::new(), naming: None }
    }
}

/// How full it is.
pub(super) fn told(c: &Chest) -> String {
    match (c.count(), c.gold) {
        (0, 0) => "Empty.".into(),
        (0, g) => format!("{g} gold in it."),
        (1, 0) => "One thing in it.".into(),
        (n, 0) => format!("{n} things in it."),
        (1, g) => format!("One thing and {g} gold in it."),
        (n, g) => format!("{n} things and {g} gold in it."),
    }
}

fn kind_of(it: &Item) -> usize {
    match it.kind.as_str() {
        "use" => 1,
        "weapon" | "armor" | "charm" => 2,
        "tome" => 3,
        "home" => 5,
        _ => 4,
    }
}

/// What is on one side (0 the bag, 1 the chest), sorted out. Gold is the first of all.
pub(super) fn rows(g: &Game, s: &Store, side: usize) -> Vec<(String, i32)> {
    let none = Chest::default();
    let chest = g.save.home.chests.get(&s.key).unwrap_or(&none);
    let items: &BTreeMap<String, i32> = if side == 0 { &g.save.items } else { &chest.items };
    let mut v: Vec<(&Item, i32)> = items.iter().filter_map(|(id, n)| Some((g.db.items.get(id)?, *n))).filter(|(it, _)| it.kind != "key" && (s.kind == 0 || kind_of(it) == s.kind)).collect();
    v.sort_by(|(a, n), (b, m)| {
        let kind = |i: &Item| (kind_of(i), i.kind.clone(), i.class.clone(), i.price);
        match s.sort {
            0 => kind(a).cmp(&kind(b)),
            1 => std::cmp::Ordering::Equal,
            2 => b.price.cmp(&a.price),
            _ => m.cmp(n),
        }
        .then_with(|| (&a.name, &a.id).cmp(&(&b.name, &b.id)))
    });
    let gold = if side == 0 { g.save.gold } else { chest.gold };
    let first = (s.kind == 0 && gold > 0).then(|| ("gold".to_string(), gold));
    first.into_iter().chain(v.into_iter().map(|(i, n)| (i.id.clone(), n))).collect()
}

impl Game {
    /// Carry so many of a thing into the chest, or out of it. How many it were. What is not
    /// theirs stays marked: it goes in first, and comes out last.
    pub(crate) fn carry(&mut self, key: &str, item: &str, n: i32, into: bool) -> i32 {
        let have = self.save.count(item);
        let hot = self.hot(item);
        let quest = self.db.items.get(item).is_none_or(|i| i.kind == "key");
        let Some(c) = self.save.home.chests.get_mut(key) else { return 0 };
        if item == "gold" {
            let n = n.min(if into { self.save.gold } else { c.gold }).max(0);
            let sign = if into { 1 } else { -1 };
            c.gold += n * sign;
            self.save.gold -= n * sign;
            return n;
        }
        if into {
            let n = n.min(have).max(0);
            if quest || n == 0 {
                return 0;
            }
            *c.items.entry(item.into()).or_insert(0) += n;
            let h = n.min(hot);
            if h > 0 {
                *c.hot.entry(item.into()).or_insert(0) += h;
            }
            for _ in 0..h {
                self.cooled(item);
            }
            self.save.give(item, -n);
            return n;
        }
        // The bag holds ninety-nine of a thing, and the rest stays where it is.
        let there = c.items.get(item).copied().unwrap_or(0);
        let n = n.min(there).min(99 - have).max(0);
        if n == 0 {
            return 0;
        }
        let marked = c.hot.get(item).copied().unwrap_or(0).min(there);
        let h = (n - (there - marked)).max(0);
        if n == there {
            c.items.remove(item);
        } else {
            c.items.insert(item.into(), there - n);
        }
        if marked - h > 0 {
            c.hot.insert(item.into(), marked - h);
        } else {
            c.hot.remove(item);
        }
        self.save.give(item, n);
        if h > 0 {
            *self.save.stolen.entry(item.into()).or_insert(0) += h;
        }
        n
    }
}

/// `false`: the lid is shut again.
pub(super) fn input(g: &mut Game, s: &mut Store, input: &Input, hit: Option<u32>) -> bool {
    if let Some(name) = &mut s.naming {
        match (input, hit) {
            (_, Some(id)) if (930..956).contains(&id) && name.chars().count() < LONGEST => {
                let c = (b'A' + (id - 930) as u8) as char;
                let first = name.is_empty() || name.ends_with(' ');
                name.push(if first { c } else { c.to_ascii_lowercase() });
            }
            (_, Some(956)) => {
                name.pop();
            }
            (_, Some(957)) if !name.is_empty() && !name.ends_with(' ') && name.chars().count() < LONGEST => name.push(' '),
            (_, Some(958)) => {
                let name = name.trim().to_string();
                if let Some(c) = g.save.home.chests.get_mut(&s.key).filter(|_| !name.is_empty()) {
                    c.name = name;
                }
                s.naming = None;
                g.touch(Dirty::Screen);
            }
            (Input::Back, _) | (_, Some(959)) => {
                s.naming = None;
                g.touch(Dirty::Screen);
            }
            _ => {}
        }
        return true;
    }
    match (input, hit) {
        (Input::Back, _) | (_, Some(960)) => {
            g.mode = super::Mode::Field;
            g.write_save();
            return false;
        }
        (_, Some(961)) => {
            s.naming = Some(String::new());
            g.touch(Dirty::Screen);
        }
        (_, Some(962)) => {
            s.sort = (s.sort + 1) % SORTS.len();
            s.page = [0, 0];
        }
        (_, Some(id)) if (963..966).contains(&id) => s.much = (id - 963) as usize,
        (_, Some(id)) if (970..976).contains(&id) => {
            s.kind = (id - 970) as usize;
            s.page = [0, 0];
        }
        (_, Some(id)) if (980..984).contains(&id) => {
            let side = ((id - 980) / 2) as usize;
            let last = rows(g, s, side).len().div_ceil(ROWS).max(1) - 1;
            let p = s.page[side].min(last);
            s.page[side] = if id % 2 == 0 { p.saturating_sub(1) } else { (p + 1).min(last) };
        }
        (_, Some(id)) if (1000..1000 + 2 * ROWS as u32).contains(&id) => {
            let (side, k) = (((id - 1000) as usize) / ROWS, ((id - 1000) as usize) % ROWS);
            let all = rows(g, s, side);
            let page = s.page[side].min(all.len().div_ceil(ROWS).max(1) - 1);
            if let Some((item, have)) = all.get(page * ROWS + k).cloned() {
                let gold = item == "gold";
                let n = match s.much {
                    0 => if gold { 10 } else { 1 },
                    1 => if gold { 100 } else { 5 },
                    _ => have,
                };
                let key = s.key.clone();
                let n = g.carry(&key, &item, n, side == 0);
                let name = g.db.items.get(&item).map_or(String::new(), |i| i.name.clone());
                let what = if gold { format!("{n} gold") } else if n > 1 { format!("{name} x{n}") } else { name };
                s.note = match (n, side) {
                    (0, _) => "You can't carry more of those.".into(),
                    (_, 0) => format!("In: {what}"),
                    _ => format!("Out: {what}"),
                };
            }
        }
        _ => {}
    }
    true
}

const COL: i32 = 370;

pub(super) fn paint(g: &mut Game, s: &Store) {
    g.page_edge_of(3);
    let chest = g.save.home.chests.get(&s.key).cloned().unwrap_or_default();
    if let Some(name) = &s.naming {
        return paint_name(g, name, &chest.name);
    }
    gfx::text_in(&mut g.canvas, &mut g.text, &chest.name, &gfx::HEAD, rect(54, 50, 360, 44), Align::Left, Some(1));
    g.icon_button(rect(430, 36, 150, 66), Some("icon.quill"), "Name", 961, false, false);
    g.icon_button(rect(588, 36, 200, 66), Some("icon.home.sort"), SORTS[s.sort], 962, false, false);
    gfx::rule(&mut g.canvas, 36, 118, W - 72);
    for (i, label) in KINDS.into_iter().enumerate() {
        g.button(rect(36 + i as i32 * 126, 136, 120, 50), label, 970 + i as u32, i == s.kind, false);
    }
    for side in 0..2 {
        let x = 36 + side as i32 * (COL + 13);
        let all = rows(g, s, side);
        let pages = all.len().div_ceil(ROWS).max(1);
        let page = s.page[side].min(pages - 1);
        g.sprite(if side == 0 { "icon.bag" } else { "tile.home.chest" }, x + 4, 200, 2, Blit::default());
        gfx::text_in(&mut g.canvas, &mut g.text, if side == 0 { "Bag" } else { &chest.name }, &gfx::NAME, rect(x + 48, 202, COL - 60, 32), Align::Left, Some(1));
        for (k, (id, n)) in all.iter().skip(page * ROWS).take(ROWS).enumerate() {
            row(g, s, side, x, 242 + k as i32 * 72, 1000 + (side * ROWS + k) as u32, id, *n);
        }
        if all.is_empty() {
            gfx::text_in(&mut g.canvas, &mut g.text, if side == 0 { "Nothing." } else { "Empty." }, &gfx::STORY_I, rect(x + 14, 254, COL - 30, 40), Align::Left, Some(1));
        }
        if pages > 1 {
            g.button(rect(x, 974, 84, 62), "<", 980 + side as u32 * 2, false, page == 0);
            gfx::text_in(&mut g.canvas, &mut g.text, &format!("{} / {pages}", page + 1), &gfx::UI_B, rect(x + 90, 990, COL - 180, 28), Align::Center, Some(1));
            g.button(rect(x + COL - 84, 974, 84, 62), ">", 981 + side as u32 * 2, false, page + 1 >= pages);
        }
    }
    for (i, label) in MUCH.into_iter().enumerate() {
        g.button(rect(50 + i as i32 * 100, H - 128, 92, 76), label, 963 + i as u32, i == s.much, false);
    }
    gfx::text_in(&mut g.canvas, &mut g.text, &s.note, &gfx::SMALL, rect(362, H - 126, 206, 76), Align::Left, Some(3));
    g.icon_button(rect(W - 246, H - 128, 196, 76), Some("icon.x"), "Close", 960, false, false);
}

#[allow(clippy::too_many_arguments)]
fn row(g: &mut Game, s: &Store, side: usize, x: i32, y: i32, hit: u32, id: &str, n: i32) {
    let r = rect(x, y, COL, 68);
    gfx::plate(&mut g.canvas, r, 255, 3);
    let (icon, name, hot) = if id == "gold" {
        ("icon.coin".to_string(), "Gold".to_string(), 0)
    } else {
        let hot = if side == 0 { g.hot(id) } else { g.save.home.chests.get(&s.key).and_then(|c| c.hot.get(id)).copied().unwrap_or(0) };
        let it = g.db.items.get(id);
        (it.map_or(String::new(), icon_of), it.map_or(id.to_string(), |i| i.name.clone()), hot)
    };
    g.sprite(&icon, x + 7, y + 8, 3, Blit::default());
    g.canvas.fill_rect(rect(x + 60, y + 9, 1, 46), 0);
    let count = if id == "gold" { n.to_string() } else { format!("x{n}") };
    let cw = g.text.width(&count, &gfx::UI_B) as i32 + 8;
    let tw = COL - 84 - cw.max(if hot > 0 { 80 } else { 0 });
    // A long name is written smaller.
    let long = g.text.measure_lines(&name, &gfx::UI_B, Some(tw as u32), None).2 > 2;
    let style = if long { gfx::SMALL } else { gfx::UI_B };
    let (_, th) = g.text.measure(&name, &style, Some(tw as u32), Some(2));
    gfx::text_in(&mut g.canvas, &mut g.text, &name, &style, rect(x + 68, y + (62 - th as i32) / 2, tw, 60), Align::Left, Some(2));
    gfx::text_in(&mut g.canvas, &mut g.text, &count, &gfx::UI_B, rect(x + COL - cw - 12, y + if hot > 0 { 6 } else { 18 }, cw, 28), Align::Right, Some(1));
    if hot > 0 {
        let label = if hot >= n { "stolen".to_string() } else { format!("{hot} stolen") };
        gfx::text_in(&mut g.canvas, &mut g.text, &label, &gfx::SMALL, rect(x + COL - 96, y + 36, 84, 22), Align::Right, Some(1));
    }
    g.hit(r, hit);
}

/// What is to be written on the lid.
fn paint_name(g: &mut Game, name: &str, old: &str) {
    gfx::text_in(&mut g.canvas, &mut g.text, "On the lid", &gfx::HEAD, rect(40, 110, W - 80, 50), Align::Center, Some(1));
    gfx::window(&mut g.canvas, rect(142, 200, 540, 90));
    let (text, style) = if name.is_empty() { (old, gfx::STORY_I) } else { (name, gfx::BIG) };
    let y = if name.is_empty() { 228 } else { 212 };
    gfx::text_in(&mut g.canvas, &mut g.text, text, &style, rect(142, y, 540, 70), Align::Center, Some(1));
    for i in 0..26u32 {
        let (cx, cy) = ((i % 7) as i32, (i / 7) as i32);
        let label = ((b'A' + i as u8) as char).to_string();
        g.button(rect(68 + cx * 100, 340 + cy * 100, 90, 90), &label, 930 + i, false, name.chars().count() >= LONGEST);
    }
    g.button(rect(568, 640, 190, 90), "Delete", 956, false, name.is_empty());
    g.button(rect(212, 750, 400, 80), "Space", 957, false, name.is_empty() || name.ends_with(' '));
    g.icon_button(rect(100, 900, 300, 96), Some("icon.arrow.l"), "Back", 959, false, false);
    g.icon_button(rect(425, 900, 300, 96), Some("icon.check"), "Done", 958, false, name.trim().is_empty());
}
