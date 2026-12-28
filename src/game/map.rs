//! The maps in the menu: the place the party is in, drawn small from its own tiles, and
//! the world as a chart. The land is on the chart from the start; walking a page fills
//! in its roads and draws it firmly, and places appear when they are found.

use super::menu::Menu;
use super::stage::Act;
use super::{Game, H, W};
use crate::gfx::{self, rect, Blit};
use crate::world::{self, Map, PAGE_H, PAGE_W};
use rosie_app::rosie_platform::Rect;
use rosie_app::rosie_ui::text::Align;

/// Which of the little buildings stands for a place.
pub(crate) fn place_icon(sym: char) -> &'static str {
    match sym {
        'C' => "city",
        'V' => "village",
        'D' => "cave",
        'R' => "ruin",
        'T' => "tower",
        'K' => "keep",
        'P' => "port",
        'A' => "abbey",
        'S' => "stone",
        'M' => "camp",
        'F' => "forest",
        'X' => "peak",
        _ => "town",
    }
}

/// Where the maps are drawn, at most.
const ROOM: Rect = Rect::new(42, 222, (W - 84) as u32, 560);

pub(crate) fn paint(g: &mut Game, m: &Menu) {
    let outside = g.map.kind == "world";
    let wide = outside || m.wide.unwrap_or(false);
    let world = if g.map.verso { "The Verso" } else { "Aumeren" };
    let here = g.map.name.clone();
    g.button(rect(50, 146, 358, 62), if outside { "Not in a town" } else { &here }, 480, !wide, outside);
    g.button(rect(417, 146, 358, 62), world, 481, wide, false);
    let bottom = if wide { chart(g, m) } else { plan(g) };
    quests(g, bottom + 16);
}

/// What the main quest asks next, under the map.
fn quests(g: &mut Game, y: i32) {
    let db = g.db.clone();
    let main = db.quests.values().filter(|q| q.kind == "main").find_map(|q| {
        let st = g.save.var(&format!("q.{}", q.id));
        (st > 0 && st < 100).then(|| (q.name.clone(), q.stages.iter().rev().find(|(n, _)| *n <= st).map_or(String::new(), |(_, t)| t.clone())))
    });
    let Some((name, text)) = g.job_followed().or(main) else { return };
    let lines = ((H - 140 - y - 32) / 27).clamp(0, 5) as usize;
    if lines == 0 {
        return;
    }
    g.icon("icon.crown", 48, y, 2, Act::Hint { every: 700 });
    gfx::text_in(&mut g.canvas, &mut g.text, &name, &gfx::UI_B, rect(92, y + 4, W - 140, 28), Align::Left, Some(1));
    let h = gfx::text_in(&mut g.canvas, &mut g.text, &text, &gfx::UI, rect(50, y + 38, W - 100, lines as i32 * 27), Align::Left, Some(lines));
    // The star, in words.
    if let Some(l) = g.lead().filter(|_| g.save.settings.guide) {
        let go = if l.here {
            "It is on this map.".to_string()
        } else if l.edge {
            format!("Next: {}. Leave by the edge of this map.", l.name)
        } else {
            format!("Next: {}.", l.name)
        };
        g.sprite("icon.star", 48, y + 44 + h, 2, Blit::default());
        let (style, _) = g.style_for(&go, W - 144, &[gfx::UI_B, gfx::SMALL]);
        gfx::text_in(&mut g.canvas, &mut g.text, &go, &style, rect(92, y + 48 + h, W - 140, 28), Align::Left, Some(1));
    }
}

fn edge(g: &mut Game, r: Rect) {
    let out = rect(r.x - 6, r.y - 6, r.w as i32 + 12, r.h as i32 + 12);
    gfx::frame(&mut g.canvas, out, 3, 0);
    gfx::frame(&mut g.canvas, rect(r.x - 2, r.y - 2, r.w as i32 + 4, r.h as i32 + 4), 1, 0);
}

/// An arrow that points at a place, and does not keep still.
fn pointer(g: &mut Game, x: i32, y: i32) {
    g.act("icon.arrow.d", x - 24, y - 50, 3, Blit::default(), Act::Hint { every: 450 }, rect(0, 0, W, H));
}

// ---------------------------------------------------------------- the place

/// The map of the place the party is in. Returns where it ends.
fn plan(g: &mut Game) -> i32 {
    let db = g.db.clone();
    let (w, h) = (g.map.w.max(1), g.map.h.max(1));
    // Whole or half pixels of the tiles where they fit; else as large as may be.
    let most = (ROOM.w as i32 / w).min(ROOM.h as i32 / h);
    let c = [32, 16, 8].into_iter().find(|c| *c <= most).unwrap_or(most.max(1));
    let r = rect(ROOM.x + (ROOM.w as i32 - w * c) / 2, ROOM.y + 8, w * c, h * c);
    edge(g, r);
    // A town is known; of a cave only what was walked.
    let known = matches!(g.map.kind.as_str(), "town" | "interior");
    let seen = |g: &Game, x: i32, y: i32| {
        let p = (x.div_euclid(PAGE_W), y.div_euclid(PAGE_H));
        known || p == (g.save.x.div_euclid(PAGE_W), g.save.y.div_euclid(PAGE_H)) || g.save.pages.contains(&format!("{}:{}:{}", g.map.id, p.0, p.1))
    };
    for y in 0..h {
        for x in 0..w {
            let at = rect(r.x + x * c, r.y + y * c, c, c);
            if !seen(g, x, y) {
                g.canvas.fill_rect(at, 255);
                if (x + y) % 2 == 0 {
                    g.canvas.fill_rect(rect(at.x + c / 2, at.y + c / 2, 1, 1), 0);
                }
                continue;
            }
            let ch = g.map.tile(x, y);
            g.canvas.fill_rect(at, if ch == ' ' { 0 } else { 255 });
            // The ground is left white, so that what stands on it is seen.
            if matches!(ch, ' ' | '.' | ',' | '_' | ':') {
                continue;
            }
            let Some(s) = g.tile_sprite(ch, x, y) else { continue };
            for j in 0..c {
                for i in 0..c {
                    let p = s.px[((j * s.h / c) * s.w + i * s.w / c) as usize];
                    if p != gfx::CLEAR {
                        g.canvas.pixels[((at.y + j) * W + at.x + i) as usize] = p * 17;
                    }
                }
            }
        }
    }
    // The ways out, numbered, and where they lead.
    let mut ways: Vec<(String, i32, i32)> = Vec::new();
    for e in g.map.ents.clone() {
        if let crate::db::EntKind::Warp { map, .. } = &e.kind {
            let name = match db.maps.get(map) {
                Some(m) => m.name.clone(),
                None if map == "@world" => "Way out".to_string(),
                None => continue,
            };
            if g.ent_live(&e) && seen(g, e.x, e.y) && !ways.iter().any(|w| w.0 == name) {
                ways.push((name, e.x, e.y));
            }
        }
    }
    ways.truncate(12);
    for (k, (_, x, y)) in ways.iter().enumerate() {
        badge(g, r.x + x * c + c / 2, r.y + y * c + c / 2, k + 1);
    }
    pointer(g, r.x + g.save.x * c + c / 2, r.y + g.save.y * c + 2);
    if g.save.settings.guide {
        if let Some((x, y)) = g.lead().and_then(|l| l.at) {
            star(g, r.x + x * c + c / 2, r.y + y * c + c / 2);
        }
    }
    let mut y = r.bottom() + 18;
    for (k, (name, _, _)) in ways.iter().enumerate() {
        let x = 50 + (k as i32 % 3) * 245;
        badge(g, x + 12, y + 12, k + 1);
        gfx::text_in(&mut g.canvas, &mut g.text, name, &gfx::SMALL, rect(x + 32, y + 2, 208, 22), Align::Left, Some(1));
        if k % 3 == 2 || k + 1 == ways.len() {
            y += 30;
        }
    }
    y
}

/// Where the main quest goes on.
fn star(g: &mut Game, x: i32, y: i32) {
    g.act("icon.star", x - 24, y - 26, 3, Blit::default(), Act::Hint { every: 450 }, rect(0, 0, W, H));
}

fn badge(g: &mut Game, x: i32, y: i32, n: usize) {
    g.canvas.fill_rect(rect(x - 12, y - 9, 24, 18), 0);
    g.canvas.fill_rect(rect(x - 9, y - 12, 18, 24), 0);
    gfx::text_in(&mut g.canvas, &mut g.text, &n.to_string(), &gfx::SMALL.color(255), rect(x - 14, y - 11, 28, 22), Align::Center, Some(1));
}

// ---------------------------------------------------------------- the world

/// Marks of a chart, a character a dot.
const PEAK: [&str; 7] = ["....#....", "...#o#...", "...#o##..", "..#oo##..", "..#ooo##.", ".#oooo##.", "#oooooo##"];
const TREE: [&str; 7] = ["..###..", ".#ooo#.", "#ooo###", "#oo####", ".#####.", "...#...", "...#..."];
const HILL: [&str; 4] = ["..####...", ".#oooo#..", "#oooooo#.", "#oooooo##"];
const REED: [&str; 4] = [".#..#..", ".#.##.#", "#####.#", ".######"];
const DUNE: [&str; 3] = ["...##....", ".##..##..", "#......##"];
const WAVE: [&str; 3] = [".##...##.", "#..#.#..#", "....#...."];

fn mark(g: &mut Game, art: &[&str], x: i32, y: i32, firm: bool, inside: Rect) {
    for (j, row) in art.iter().enumerate() {
        for (i, ch) in row.bytes().enumerate() {
            let (px, py) = (x + i as i32, y + j as i32);
            if ch == b'.' || !inside.contains(px, py) {
                continue;
            }
            // Land that was only heard of is drawn in broken lines.
            let v = if ch == b'o' || (!firm && (px + py) % 2 == 0) { 255 } else { 0 };
            g.canvas.pixels[(py * W + px) as usize] = v;
        }
    }
}

fn chart(g: &mut Game, m: &Menu) -> i32 {
    let db = g.db.clone();
    let world_id = if g.map.verso { "verso" } else { "recto" };
    let Some(wm) = m.world.get_or_init(|| world::build(&db, world_id)).as_ref() else { return ROOM.y };
    let s = 3;
    let r = rect((W - wm.w * s) / 2, ROOM.y + 8, wm.w * s, wm.h * s);
    edge(g, r);
    g.canvas.fill_rect(r, 255);
    let place = |g: &Game| {
        if g.map.kind == "world" {
            Some((g.save.x, g.save.y))
        } else {
            g.map.world.as_ref().and_then(|p| db.places.get(p)).or_else(|| db.places.values().find(|p| p.map == g.map.id)).filter(|p| p.world == world_id).map(world::place_at)
        }
    };
    let at = place(g);
    let sea = |x: i32, y: i32| !wm.inside(x, y) || wm.tile(x, y) == '~';
    for y in 0..wm.h {
        for x in 0..wm.w {
            let (px, py) = (r.x + x * s, r.y + y * s);
            if sea(x, y) {
                g.canvas.fill_rect(rect(px, py, s, s), 187);
                continue;
            }
            // The coast: a line, and the shore's shadow on the water.
            for (dx, dy, e) in [(-1, 0, rect(px, py, 1, s)), (1, 0, rect(px + s - 1, py, 1, s)), (0, -1, rect(px, py, s, 1)), (0, 1, rect(px, py + s - 1, s, 1))] {
                if wm.inside(x + dx, y + dy) && sea(x + dx, y + dy) {
                    g.canvas.fill_rect(e, 0);
                }
            }
        }
    }
    let walked: Vec<bool> = (0..wm.h / PAGE_H).flat_map(|py| (0..wm.w / PAGE_W).map(move |px| (px, py))).map(|(px, py)| g.save.pages.contains(&format!("{world_id}:{px}:{py}")) || at.is_some_and(|a| (a.0 / PAGE_W, a.1 / PAGE_H) == (px, py))).collect();
    let firm = |x: i32, y: i32| walked.get(((y / PAGE_H) * (wm.w / PAGE_W) + x / PAGE_W) as usize).copied().unwrap_or(false);
    for y in 0..wm.h {
        for x in 0..wm.w {
            let (px, py) = (r.x + x * s, r.y + y * s);
            let known = firm(x, y);
            // Roads and bridges, where they were walked.
            let ch = wm.tile(x, y);
            if known && matches!(ch, ':' | '=') {
                g.canvas.fill_rect(rect(px, py, s, s), 0);
                g.canvas.fill_rect(rect(px + 1, py + 1, 1, 1), 255);
            }
            // One mark for a few leagues, set like bricks.
            if y % 3 != 0 || (x + (y / 3 % 2) * 2) % 4 != 0 {
                continue;
            }
            let art: &[&str] = match ch {
                '^' => &PEAK,
                't' | 'f' => &TREE,
                'o' if x % 8 < 4 => &HILL,
                '-' | 'y' if x % 8 < 4 => &REED,
                '_' | '+' if (x + y) % 8 < 2 => &DUNE,
                '~' if (x * 7 + y * 5) % 48 == 0 => &WAVE,
                _ => continue,
            };
            mark(g, art, px, py, known || ch == '~', r);
        }
    }
    for p in db.places.values().filter(|p| p.world == world_id) {
        let (x, y) = world::place_at(p);
        let (px, py) = (r.x + x * s, r.y + y * s);
        if !g.save.found.contains(&p.id) {
            continue;
        }
        let icon = wm.ents.iter().find(|e| (e.x, e.y) == (x, y)).map_or("town", |e| place_icon(e.sym));
        g.sprite(&format!("tile.w.{icon}"), px - 16, py - 20, 2, Blit::default());
        let w = g.text.width(&p.name, &gfx::SMALL) as i32 + 8;
        let lx = (px - w / 2).clamp(r.x + 2, r.right() - w - 2);
        g.canvas.fill_rect(rect(lx, py + 13, w, 20), 255);
        gfx::text_in(&mut g.canvas, &mut g.text, &p.name, &gfx::SMALL, rect(lx, py + 12, w, 22), Align::Center, Some(1));
    }
    if let Some((x, y)) = at {
        pointer(g, r.x + x * s, r.y + y * s - 14);
    }
    if g.save.settings.guide {
        let lead = g.lead().and_then(|l| l.place).and_then(|p| db.places.get(&p)).filter(|p| p.world == world_id).map(world::place_at);
        if let Some((x, y)) = lead.filter(|p| Some(*p) != at) {
            star(g, r.x + x * s, r.y + y * s);
        }
    }
    let _: &Map = wm;
    r.bottom() + 6
}
