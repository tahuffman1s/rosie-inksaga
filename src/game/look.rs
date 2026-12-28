//! A hero of one's own: what they look like, put together from parts (tools/art/maker.py),
//! and the page where they are made.

use super::stage::Act;
use super::{Dirty, Game, Input, Mode, H, W};
use crate::gfx::{self, rect, Blit, Sprite, Sprites, CLEAR};
use rosie_app::rosie_ui::text::Align;
use serde::{Deserialize, Serialize};
use std::rc::Rc;

/// Which part of each kind.
#[derive(Clone, Copy, Debug, Default, PartialEq, Eq, Serialize, Deserialize)]
pub struct Look {
    pub skin: u8,
    pub face: u8,
    pub eyes: u8,
    pub hair: u8,
    pub tone: u8,
    pub extra: u8,
    pub wear: u8,
    pub cloth: u8,
}

/// What can be chosen: the name of it, and of each of its parts.
pub const PARTS: [(&str, &[&str]); 8] = [
    ("Skin", &["Pale", "Fair", "Tan", "Brown", "Dark", "Deep"]),
    ("Face", &["Round", "Narrow", "Broad"]),
    ("Eyes", &["Open", "Calm", "Wide", "Sharp", "Sleepy"]),
    ("Extra", &["None", "Glasses", "Freckles", "Scar", "Eye patch", "Earrings", "Beard", "Moustache"]),
    ("Hair", &["Messy", "Short", "Side part", "Long", "Bob", "Braids", "Bun", "Curly", "Ponytail", "Bald"]),
    ("Hair colour", &["Black", "Dark", "Brown", "Fair", "White"]),
    ("Clothes", &["Scarf", "Tunic", "Coat", "Robe", "Mail"]),
    ("Colour", &["Black", "Dark", "Grey", "Light", "White"]),
];
/// What one is good at, and what it adds to [`crate::db::STATS`].
const GIFTS: [(&str, &str, [i32; 8]); 5] = [
    ("Strong", "Attack +2", [0, 0, 2, 0, 0, 0, 0, 0]),
    ("Tough", "Health +8, Defence +1", [8, 0, 0, 1, 0, 0, 0, 0]),
    ("Clever", "Ink +4, Magic +1", [0, 4, 0, 0, 1, 0, 0, 0]),
    ("Quick", "Speed +2", [0, 0, 0, 0, 0, 0, 2, 0]),
    ("Lucky", "Luck +3", [0, 0, 0, 0, 0, 0, 0, 3]),
];

const SKINS: [(u8, u8); 6] = [(14, 11), (12, 9), (11, 8), (9, 6), (7, 5), (6, 4)];
/// Dark, itself, light.
const TONES: [[u8; 3]; 5] = [[1, 2, 5], [2, 4, 8], [4, 6, 10], [7, 10, 14], [10, 14, 15]];
const CLOTHS: [[u8; 3]; 5] = [[1, 2, 5], [2, 4, 7], [4, 7, 10], [7, 10, 13], [10, 13, 15]];

/// The drawn portrait of the hero, as near as the parts come to it: what is called what on
/// the page, and where one begins who changes something.
const DRAWN: Look = Look { skin: 0, face: 0, eyes: 1, hair: 0, tone: 1, extra: 0, wear: 0, cloth: 1 };

impl Look {
    fn part(&mut self, i: usize) -> &mut u8 {
        match i {
            0 => &mut self.skin,
            1 => &mut self.face,
            2 => &mut self.eyes,
            3 => &mut self.extra,
            4 => &mut self.hair,
            5 => &mut self.tone,
            6 => &mut self.wear,
            _ => &mut self.cloth,
        }
    }

    /// The greys that stand for skin, hair and cloth, as they are for this one.
    fn greys(&self, figure: bool) -> [u8; 16] {
        let mut m: [u8; 16] = std::array::from_fn(|i| i as u8);
        let (skin, shade) = SKINS[self.skin as usize % 6];
        let (hair, cloth) = (TONES[self.tone as usize % 5], CLOTHS[self.cloth as usize % 5]);
        (m[13], m[11]) = (skin, shade);
        if figure {
            (m[2], m[3], m[4]) = (hair[0], hair[1], hair[2]);
            (m[5], m[6], m[7]) = (cloth[0], cloth[1], cloth[2]);
        }
        m
    }

    /// The portrait: as it is, with the eyes shut, and speaking.
    fn portrait(&self, s: &Sprites) -> [Rc<Sprite>; 3] {
        let skin = self.greys(false);
        let (mut hair, mut cloth) = (skin, skin);
        let (h, c) = (TONES[self.tone as usize % 5], CLOTHS[self.cloth as usize % 5]);
        (hair[3], hair[5], hair[9]) = (h[0], h[1], h[2]);
        (cloth[4], cloth[7], cloth[10]) = (c[0], c[1], c[2]);
        let eyes = format!("mk.eyes.{}", self.eyes);
        let make = |eyes: String, talk: bool| {
            let mut out = Sprite { w: 32, h: 32, px: vec![14; 1024] };
            let layers = [
                (format!("mk.back.{}", self.hair), &hair),
                (format!("mk.body.{}", self.wear), &cloth),
                ("mk.neck".into(), &skin),
                (format!("mk.over.{}", self.wear), &skin),
                (format!("mk.head.{}", self.face), &skin),
                (eyes, &skin),
                (if talk { "mk.talk".into() } else { String::new() }, &skin),
                (format!("mk.x.{}", self.extra), if self.extra >= 6 { &hair } else { &skin }),
                (format!("mk.hair.{}", self.hair), &hair),
            ];
            for (name, greys) in layers {
                let Some(l) = s.get(&name) else { continue };
                for (o, p) in out.px.iter_mut().zip(&l.px) {
                    if *p != CLEAR {
                        *o = greys[*p as usize & 15];
                    }
                }
            }
            Rc::new(out)
        };
        [make(eyes.clone(), false), make(format!("{eyes}.blink"), false), make(eyes, true)]
    }

    fn figure(&self, s: &Sprites, side: &str) -> Option<Rc<Sprite>> {
        let spr = s.get(&format!("mk.map.{}.{}.{side}", self.hair, self.wear))?;
        let greys = self.greys(true);
        Some(Rc::new(Sprite { w: spr.w, h: spr.h, px: spr.px.iter().map(|p| if *p == CLEAR { CLEAR } else { greys[*p as usize & 15] }).collect() }))
    }

    /// Have this one stand where `face.<id>` and `char.<id>` are.
    pub fn put_on(&self, s: &mut Sprites, id: &str) {
        let [face, blink, talk] = self.portrait(s);
        s.set(&format!("face.{id}"), face);
        s.set(&format!("face.{id}.blink"), blink);
        s.set(&format!("face.{id}.talk"), talk);
        for side in ["d", "u", "l"] {
            if let Some(f) = self.figure(s, side) {
                s.set(&format!("char.{id}.{side}"), f);
            }
        }
    }
}

impl Game {
    /// Have the sprites of the leader be those of their look.
    pub(crate) fn dress(&mut self) {
        let mut s = (*self.plain).clone();
        if let Some(l) = &self.save.look {
            l.put_on(&mut s, "wren");
        }
        self.sprites = Rc::new(s);
    }
}

pub(crate) struct Maker {
    pub name: String,
    /// `None`: Wren as they are drawn.
    look: Option<Look>,
    /// At the beginning of the tale one also chooses what one is good at.
    gift: Option<usize>,
}

impl Maker {
    pub fn new(g: &Game, fresh: bool) -> Maker {
        Maker { name: g.save.hero("wren").map_or("Wren".into(), |h| h.name.clone()), look: g.save.look, gift: fresh.then_some(0) }
    }
}

pub(crate) fn input(g: &mut Game, input: Input, hit: Option<u32>) {
    let Mode::Maker(mut m) = std::mem::replace(&mut g.mode, Mode::Field) else { return };
    g.touch(Dirty::Some);
    match hit {
        Some(id) if (800..816).contains(&id) => {
            let (i, up) = ((id - 800) as usize / 2, id % 2 == 1);
            let n = PARTS[i].1.len() as u8;
            let look = m.look.get_or_insert(DRAWN);
            let p = look.part(i);
            *p = if up { (*p + 1) % n } else { (*p + n - 1) % n };
        }
        Some(id @ (816 | 817)) => {
            if let Some(k) = &mut m.gift {
                *k = if id == 817 { (*k + 1) % GIFTS.len() } else { (*k + GIFTS.len() - 1) % GIFTS.len() };
            }
        }
        Some(820) => {
            let mut l = Look::default();
            for (i, (_, names)) in PARTS.iter().enumerate() {
                *l.part(i) = g.save.rand(names.len() as i32) as u8;
            }
            // Hair one can tell from the skin.
            if (TONES[l.tone as usize][1] as i32 - SKINS[l.skin as usize].0 as i32).abs() < 3 {
                l.tone = if SKINS[l.skin as usize].0 > 8 { 1 } else { 4 };
            }
            m.look = Some(l);
        }
        Some(821) => m.look = None,
        Some(822) => {
            g.mode = Mode::Namer { hero: "wren".into(), name: m.name.clone(), maker: Some(m) };
            g.touch(Dirty::Screen);
            return;
        }
        Some(823) => {
            g.save.look = m.look;
            g.dress();
            if let Some(h) = g.save.hero_mut("wren") {
                h.name = m.name.clone();
                if let Some(k) = m.gift {
                    for (b, add) in h.bonus.iter_mut().zip(GIFTS[k].2) {
                        *b += add;
                    }
                }
            }
            g.touch(Dirty::Screen);
            if m.gift.is_some() {
                let db = g.db.clone();
                g.save.heal_all(&db);
                g.step_script();
            } else {
                g.write_save();
                g.mode = Mode::Menu(Box::new(super::menu::Menu::at(super::menu::Tab::Party)));
            }
            return;
        }
        _ if input == Input::Back && m.gift.is_none() => {
            g.touch(Dirty::Screen);
            g.mode = Mode::Menu(Box::new(super::menu::Menu::at(super::menu::Tab::Party)));
            return;
        }
        _ => {}
    }
    g.mode = Mode::Maker(m);
}

pub(crate) fn paint(g: &mut Game, m: &Maker) {
    g.page_edge_of(3);
    gfx::text_in(&mut g.canvas, &mut g.text, if m.gift.is_some() { "Who are you?" } else { "Change your look" }, &gfx::HEAD, rect(40, 40, W - 80, 44), Align::Center, Some(1));
    gfx::rule(&mut g.canvas, 36, 92, W - 72);
    // As they will be.
    let was = g.sprites.clone();
    let mut s = (*g.plain).clone();
    if let Some(l) = &m.look {
        l.put_on(&mut s, "wren");
    }
    g.sprites = Rc::new(s);
    g.portrait("face.wren", 64, 122, 8, false, 0, 0);
    for (i, side) in ["d", "l", "u"].into_iter().enumerate() {
        let (x, y) = (372 + i as i32 * 138, 122);
        g.canvas.fill_rect(rect(x + 12, y + 92, 72, 5), 0);
        let act = Act::Person { phase: i as u64 * 400, from: (x, y), since: 0, takes: 0, idle: super::life::Idle::Look };
        g.act(&format!("char.wren.{side}"), x, y, 6, Blit::default(), act, rect(0, 0, W, H));
    }
    g.sprites = was;
    gfx::text_in(&mut g.canvas, &mut g.text, &m.name, &gfx::BIG, rect(360, 236, 410, 66), Align::Center, Some(1));
    g.icon_button(rect(440, 312, 250, 66), Some("icon.quill"), "Change name", 822, false, false);
    let cell = |g: &mut Game, x: i32, y: i32, w: i32, label: &str, value: &str, id: u32| {
        g.icon_button(rect(x, y, 74, 76), Some("icon.arrow.l"), "", id, false, false);
        g.icon_button(rect(x + w - 74, y, 74, 76), Some("icon.arrow.r"), "", id + 1, false, false);
        gfx::text_in(&mut g.canvas, &mut g.text, label, &gfx::SMALL, rect(x + 80, y + 8, w - 160, 24), Align::Center, Some(1));
        gfx::text_in(&mut g.canvas, &mut g.text, value, &gfx::UI_B, rect(x + 80, y + 34, w - 160, 30), Align::Center, Some(1));
    };
    let mut l = m.look.unwrap_or(DRAWN);
    for (i, (label, names)) in PARTS.iter().enumerate() {
        let (x, y) = (48 + (i as i32 / 4) * 372, 412 + (i as i32 % 4) * 88);
        let value = names[*l.part(i) as usize % names.len()];
        cell(g, x, y, 356, label, value, 800 + i as u32 * 2);
    }
    if let Some(k) = m.gift {
        cell(g, 48, 768, 728, "You are good at", &format!("{}: {}", GIFTS[k].0, GIFTS[k].1), 816);
    }
    g.button(rect(48, 862, 220, 84), "Surprise me", 820, false, false);
    g.icon_button(rect(292, 862, 240, 84), Some("icon.check"), "Done", 823, false, false);
    g.button(rect(556, 862, 220, 84), "Reset", 821, false, m.look.is_none());
    let hint = if m.gift.is_some() { "You can change your look and name later, under Party." } else { "Your friends will pretend not to notice." };
    gfx::text_in(&mut g.canvas, &mut g.text, hint, &gfx::STORY_I, rect(60, 980, W - 120, 40), Align::Center, Some(1));
}
