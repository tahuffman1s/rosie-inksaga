//! What hangs on a notice board, drawn: sheets of several shapes, a little crooked, each in
//! the hand of whoever wrote it.

use super::jobs::{crier, hash, Board, Note};
use super::{Game, H, W};
use crate::gfx::{self, rect, Blit};
use rosie_app::rosie_platform::Rect;
use rosie_app::rosie_ui::canvas::Canvas;
use rosie_app::rosie_ui::text::Align;
use rosie_app::rosie_ui::theme::{Family, TextStyle};

/// How somebody writes: with what, how unsteadily, and whether all in capitals.
struct Hand {
    style: TextStyle,
    shake: i32,
    caps: bool,
}

fn hand_of(g: &Game, n: &Note) -> Hand {
    let sprite = g.db.npcs.get(&n.who).map_or(String::new(), |p| p.sprite.clone());
    let groups = super::life::groups(&sprite);
    let is = |x: &str| groups.contains(&x);
    let serif = |w: u16| TextStyle::new(Family::Serif, 13.0, w, 1.25);
    let (style, shake, caps) = match () {
        _ if n.look == "black" => (serif(500), 0, false),
        _ if is("child") => (TextStyle::new(Family::Sans, 13.0, 600, 1.35), 4, false),
        _ if is("dvarrin") || sprite == "char.dvarrin_guard" => (TextStyle::new(Family::Mono, 11.0, 700, 1.3), 0, true),
        _ if is("guard") => (TextStyle::new(Family::Sans, 12.0, 500, 1.3), 0, false),
        _ if is("learned") || is("noble") || is("holy") => (serif(500).italic(), 0, false),
        _ if is("murkin") => (TextStyle::new(Family::Sans, 12.5, 500, 1.35), 2, false),
        _ if is("elder") => (serif(500).italic(), 2, false),
        _ if is("rogue") || is("serrak") => (TextStyle::new(Family::Mono, 11.0, 400, 1.3), 1, false),
        _ => match hash(&n.who) % 3 {
            0 => (serif(500), 1, false),
            1 => (serif(600).italic(), 1, false),
            _ => (TextStyle::new(Family::Sans, 12.0, 500, 1.35), 1, false),
        },
    };
    Hand { style, shake, caps }
}

/// The words set by hand in lines `w` wide: each word, and where it stands. And how high.
fn set(g: &mut Game, text: &str, h: &Hand, w: i32, pt: f32) -> (Vec<(String, i32, i32)>, i32, i32) {
    let style = TextStyle { size_pt: pt, ..h.style };
    let px = style.px();
    let (line, space) = ((px * style.line_height) as i32, (px * if h.style.family == Family::Mono { 0.5 } else { 0.29 }) as i32);
    let (mut x, mut y, mut out) = (0, 0, Vec::new());
    let text = if h.caps { text.to_uppercase() } else { text.to_string() };
    for (k, word) in text.split_whitespace().enumerate() {
        let ww = g.text.width(word, &style) as i32;
        if x > 0 && x + ww > w {
            x = 0;
            y += line;
        }
        let r = hash(&format!("{word}{k}")) as i32 & 0xffff;
        let up = if h.shake > 0 { r % (h.shake * 2 + 1) - h.shake } else { 0 };
        out.push((word.to_string(), x, y + up));
        x += ww + space + if h.shake > 0 { r / 9 % 3 } else { 0 };
    }
    (out, y + line, line)
}

/// The empty edges of a sheet: left, right, top and foot.
fn edges(look: &str, big: bool) -> (i32, i32, i32, i32) {
    match look {
        "ledger" => (46, 22, 26, 48),
        "seal" => (34, 34, 36, if big { 84 } else { 72 }),
        "poster" => (26, 26, if big { 236 } else { 150 }, if big { 62 } else { 46 }),
        "black" => (36, 36, 40, 34),
        "torn" => (24, 24, 34, 58),
        "child" => (24, 24, 34, if big { 96 } else { 74 }),
        _ => (26, 26, 34, 50),
    }
}

/// How large one can write it (points).
pub(super) fn size_of(g: &mut Game, n: &Note, w: i32, most: i32, big: bool) -> f32 {
    let hand = hand_of(g, n);
    let (left, right, top, foot) = edges(&n.look, big);
    let mut pt = if big { 17.0 } else { 12.5 };
    while pt > 8.0 && set(g, &n.text, &hand, w - left - right, pt).1 + top + foot > most {
        pt -= 0.5;
    }
    pt
}

/// A sheet, with what is written on it, `w` wide and as high as it needs, at most `most`.
/// The second value says which dots belong to it.
fn sheet(g: &mut Game, n: &Note, w: i32, most: i32, big: bool) -> (Canvas, Vec<bool>) {
    let hand = hand_of(g, n);
    let look = n.look.as_str();
    let seed = hash(&format!("{}{}", n.work, n.who)) as i32 & 0xff_ffff;
    let (left, right, top, foot) = edges(look, big);
    let pt = size_of(g, n, w, most, big);
    let (words, high, line) = set(g, &n.text, &hand, w - left - right, pt);
    let h = (top + high + foot).max(if big { 330 } else { 210 }).min(most);
    let mut c = Canvas::new(w as u32, h as u32);
    c.fill(255);
    // Its shape.
    let mut on = vec![true; (w * h) as usize];
    let jag = |x: i32| (hash(&format!("{}{seed}", x / 9)) % 9) as i32 + (hash(&format!("{}{seed}", x / 23)) % 8) as i32;
    for y in 0..h {
        for x in 0..w {
            let edge = |r: i32| {
                let (dx, dy) = ((r - x).max(x - (w - 1 - r)).max(0), (r - y).max(y - (h - 1 - r)).max(0));
                dx * dx + dy * dy <= r * r
            };
            on[(y * w + x) as usize] = match look {
                "torn" => y < h - 2 - jag(x),
                "card" => edge(14),
                "child" => x + y > 20 + (seed % 14) && y < h - (x * (seed % 5) / 60),
                "poster" => (y > 3 || (x / 14) % 2 == 0) && (y < h - 4 || (x / 17) % 2 == 0),
                // A corner that is gone, or turned over.
                "sheet" => (w - x) + (h - y) > 26 + seed % 16,
                _ => true,
            };
        }
    }
    let ink = |c: &mut Canvas, r: Rect, v: u8| c.fill_rect(r, v);
    match look {
        "ledger" => {
            for k in 1..=(h - top) / line.max(1) {
                ink(&mut c, rect(0, top + k * line - 3, w, 1), 150);
            }
            ink(&mut c, rect(34, 0, 1, h), 0);
            ink(&mut c, rect(37, 0, 1, h), 120);
        }
        "seal" => {
            gfx::frame(&mut c, rect(9, 9, w - 18, h - 18), 2, 0);
            gfx::frame(&mut c, rect(14, 14, w - 28, h - 28), 1, 0);
            let (cx, cy) = (46.0, h as f32 - 46.0);
            c.fill_circle(cx, cy, 21.0, 0);
            c.fill_circle(cx, cy, 15.0, 255);
            c.fill_circle(cx, cy, 12.0, 70);
            if let Some(s) = g.sprites.get("icon.star").cloned() {
                gfx::blit(&mut c, &s, 38, h - 54, 1, Blit::default());
            }
        }
        "card" => c.stroke_rounded(rect(8, 8, w as i32 - 16, h - 16), 10.0, 1.5, 0),
        "black" => gfx::frame(&mut c, rect(0, 0, w, h), 14, 0),
        "child" => {
            // A house, somebody beside it, and the sun over them.
            let (x, y, k) = (30.0, h as f32 - 14.0, if big { 1.4 } else { 1.0 });
            let mut l = |a: f32, b: f32, d: f32, e: f32| c.line(x + a * k, y - b * k, x + d * k, y - e * k, 2.2, 0);
            for (a, b, d, e) in [(0.0, 0.0, 1.0, 26.0), (1.0, 26.0, 34.0, 25.0), (34.0, 25.0, 33.0, 0.0), (0.0, 0.0, 33.0, 0.0), (-4.0, 25.0, 16.0, 44.0), (16.0, 44.0, 39.0, 24.0), (13.0, 0.0, 13.0, 14.0), (13.0, 14.0, 22.0, 14.0), (22.0, 14.0, 22.0, 0.0), (56.0, 24.0, 56.0, 10.0), (56.0, 10.0, 50.0, 0.0), (56.0, 10.0, 62.0, 0.0), (47.0, 21.0, 65.0, 17.0)] {
                l(a, b, d, e);
            }
            c.stroke_circle(x + 56.0 * k, y - 30.0 * k, 6.0 * k, 2.0, 0);
        }
        "poster" => {
            gfx::frame(&mut c, rect(10, 12, w - 20, h - 24), 2, 0);
            let style = TextStyle::new(Family::Serif, if big { 26.0 } else { 17.0 }, 700, 1.1);
            gfx::text_in(&mut c, &mut g.text, "WANTED", &style, rect(16, if big { 28 } else { 24 }, w - 32, 60), Align::Center, Some(1));
            let mon = n.job.as_ref().and_then(|j| g.db.monsters.get(&j.what).cloned());
            if let Some((mon, spr)) = mon.and_then(|m| Some((m.clone(), g.sprites.get(&m.sprite).cloned()?))) {
                let side = if big { 120 } else { 80 };
                let k = (side / spr.w.max(spr.h)).max(1);
                let y = if big { 92 } else { 62 };
                gfx::frame(&mut c, rect(28, y - 4, side + 8, side + 8), 2, 0);
                gfx::blit(&mut c, &spr, 32 + (side - spr.w * k) / 2, y + side - spr.h * k, k, Blit::default());
                let x = 28 + side + 22;
                let name = TextStyle::new(Family::Serif, if big { 19.0 } else { 13.0 }, 700, 1.12);
                gfx::text_in(&mut c, &mut g.text, &mon.name, &name, rect(x, y - 2, w - x - 20, side * 2 / 3), Align::Left, Some(2));
                let gold = n.job.as_ref().map_or(0, |j| j.gold);
                gfx::text_in(&mut c, &mut g.text, &format!("{gold} gold"), &TextStyle { size_pt: if big { 16.0 } else { 11.5 }, ..name }, rect(x, y + side - if big { 34 } else { 22 }, w - x - 20, 40), Align::Left, Some(1));
            }
        }
        _ => {}
    }
    let style = TextStyle { size_pt: pt, ..hand.style };
    for (word, x, y) in &words {
        gfx::text_in(&mut c, &mut g.text, word, &style, rect(left + x, top + y, w - x, line + 6), Align::Left, Some(1));
    }
    if !n.sign.is_empty() {
        let name = if hand.caps { n.sign.to_uppercase() } else { n.sign.clone() };
        let s = TextStyle { size_pt: if big { 14.0 } else { 11.0 }, italic: !matches!(hand.style.family, Family::Mono), family: if hand.style.family == Family::Mono { Family::Mono } else { Family::Serif }, weight: if hand.caps { 700 } else { 600 }, ..hand.style };
        let mut s = s;
        while s.size_pt > 8.0 && g.text.width(&name, &s) as i32 > w - right - 6 - if matches!(look, "child" | "seal") { 90 } else { left } - 4 {
            s.size_pt -= 0.5;
        }
        let y = h - foot + if look == "child" { if big { 26 } else { 20 } } else if look == "seal" { 16 } else { 2 };
        let x = if matches!(look, "child" | "seal") { 90 } else { left };
        gfx::text_in(&mut c, &mut g.text, &name, &s, rect(x, y, w - x - right - 6, 40), Align::Right, Some(1));
    }
    (c, on)
}

/// Lay a sheet on the picture with its middle top at a place, leaning by `lean` thousandths.
fn lay(g: &mut Game, (c, on): &(Canvas, Vec<bool>), x0: i32, y0: i32, lean: i32) -> Rect {
    let (w, h) = (c.width as i32, c.height as i32);
    let turn = |v: i32| (v * lean).div_euclid(1000);
    // Which dot of the sheet lies there, if any.
    let at = |dx: i32, dy: i32| -> Option<usize> {
        let y = dy - turn(dx - w / 2);
        let x = dx + turn(y - h / 2);
        ((0..w).contains(&x) && (0..h).contains(&y)).then(|| (y * w + x) as usize).filter(|i| on[*i])
    };
    let m = 14;
    let mut put = |x: i32, y: i32, v: u8| {
        if (0..W).contains(&x) && (0..H).contains(&y) {
            g.canvas.pixels[(y * W + x) as usize] = v;
        }
    };
    for dy in -m..h + m {
        for dx in -m..w + m {
            if at(dx - 6, dy - 7).is_some() && at(dx, dy).is_none() {
                put(x0 + dx, y0 + dy, 40);
            }
        }
    }
    for dy in -m..h + m {
        for dx in -m..w + m {
            if let Some(i) = at(dx, dy) {
                let rim = [(2, 0), (-2, 0), (0, 2), (0, -2)].iter().any(|(a, b)| at(dx + a, dy + b).is_none());
                put(x0 + dx, y0 + dy, if rim { 0 } else { c.pixels[i] });
            }
        }
    }
    rect(x0, y0, w, h)
}

fn pin(g: &mut Game, x: i32, y: i32) {
    g.sprite("icon.pin", x - 16, y - 12, 2, Blit::default());
}

/// One note in the middle of an area, as large as it may be.
pub(crate) fn paint_note(g: &mut Game, n: &Note, area: Rect, lean: i32) -> Rect {
    let s = sheet(g, n, area.w as i32, area.h as i32, true);
    let y = area.y + (area.h as i32 - s.0.height as i32) / 2;
    let r = lay(g, &s, area.x, y, lean);
    pin(g, area.x + area.w as i32 / 2, y + 8);
    r
}

/// The planks of the board.
fn planks(g: &mut Game) {
    let c = &mut g.canvas;
    c.fill(200);
    let step = 118;
    for k in 0..=H / step {
        let y = k * step;
        c.fill_rect(rect(0, y, W, 3), 0);
        c.fill_rect(rect(0, y + 3, W, 2), 235);
        // The grain, and a nail at each end.
        for i in 0..9 {
            let s = hash(&format!("{k}.{i}")) as i32 & 0xffff;
            let (x, w) = (s % W - 60, 90 + s / 7 % 320);
            c.fill_rect(rect(x, y + 14 + i * 11 + s % 5, w, 1), 110);
            c.fill_rect(rect(x + 20, y + 16 + i * 11 + s % 5, w / 2, 1), 150);
        }
        for x in [34, W - 40] {
            c.fill_circle(x as f32, y as f32 + 60.0, 4.0, 0);
        }
    }
    let f = rect(0, 0, W, H);
    gfx::frame(c, f, 18, 60);
    gfx::frame(c, f, 4, 0);
    gfx::frame(c, rect(16, 16, W - 32, H - 32), 3, 0);
}

pub(crate) fn paint_board(g: &mut Game, m: &Board) {
    planks(g);
    if let Some(n) = m.open.and_then(|k| m.notes.get(k)) {
        paint_note(g, n, rect(92, 60, W - 184, 660), if hash(&n.work) % 2 == 0 { 9 } else { -9 });
        let r = rect(30, 780, W - 60, 380);
        gfx::window(&mut g.canvas, r);
        match &n.job {
            Some(j) => {
                gfx::text_in(&mut g.canvas, &mut g.text, &j.title, &gfx::HEAD, rect(70, 808, W - 140, 40), Align::Left, Some(1));
                g.canvas.fill_rect(rect(70, 850, W - 140, 2), 0);
                let line = if j.kind == "bounty" { crier(&m.town) } else { g.job_line(j) };
                let line = if j.need > 1 { format!("{}: {line}", j.need) } else { line };
                gfx::text_in(&mut g.canvas, &mut g.text, &line, &gfx::STORY, rect(70, 866, W - 140, 74), Align::Left, Some(2));
                super::book::paint_pay(g, j, 70, 950);
                g.icon_button(rect(70, 1032, 330, 92), Some("icon.check"), "Take it", 120, false, false);
                g.icon_button(rect(425, 1032, 330, 92), Some("icon.x"), "Leave it", 121, false, false);
            }
            None => {
                let name = g.db.npcs.get(&n.who).map_or(String::new(), |p| p.name.clone());
                gfx::text_in(&mut g.canvas, &mut g.text, &name, &gfx::HEAD, rect(70, 836, W - 140, 40), Align::Center, Some(1));
                g.icon_button(rect(248, 960, 330, 92), Some("icon.arrow.l"), "Back", 121, false, false);
            }
        }
        return;
    }
    let title = rect(W / 2 - 230, 34, 460, 72);
    gfx::window(&mut g.canvas, title);
    gfx::text_in(&mut g.canvas, &mut g.text, &m.name, &gfx::HEAD, rect(title.x + 24, title.y + 16, title.w as i32 - 48, 42), Align::Center, Some(1));
    let n = m.notes.len();
    let (spots, most): (&[(i32, i32)], i32) = match n {
        0..=1 => (&[(226, 330)], 420),
        2 => (&[(34, 220), (420, 420)], 420),
        3 => (&[(34, 140), (420, 176), (220, 610)], 430),
        4 => (&[(34, 140), (420, 164), (30, 614), (418, 632)], 440),
        _ => (&[(34, 124), (420, 138), (30, 452), (418, 466), (130, 778)], 312),
    };
    if n == 0 {
        for (x, y) in [(180, 420), (420, 300), (610, 560), (320, 700)] {
            pin(g, x, y);
        }
    }
    for (k, note) in m.notes.iter().enumerate().take(5) {
        let (x, y) = spots[k];
        let s = hash(&format!("{}{k}", note.work)) as i32 & 0xffff;
        if note.taken {
            // The pin, and the corner that stayed under it.
            let scrap = Note { look: "torn".into(), ..Default::default() };
            let (c, on) = sheet(g, &scrap, 70, 60, false);
            let on: Vec<bool> = on.iter().enumerate().map(|(i, _)| (i as i32 / 70) < 34 - (i as i32 % 70 - 35).abs() / 2 - (i as i32 % 7)).collect();
            lay(g, &(c, on), x + 150, y + 10, 40);
            pin(g, x + 186, y + 22);
            continue;
        }
        let w = 370 - s % 22;
        let made = sheet(g, note, w, most, false);
        let lean = [-22, 15, 26, -13, 8, -28, 20][(s / 5 % 7) as usize];
        let r = lay(g, &made, x + s / 11 % 12, y + s / 13 % 14, lean);
        pin(g, r.x + r.w as i32 / 2, r.y + 8);
        g.hit(r, 100 + k as u32);
    }
    g.icon_button(rect(W - 278, H - 122, 240, 80), Some("icon.x"), "Leave", 122, false, false);
}
