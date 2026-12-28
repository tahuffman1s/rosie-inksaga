//! Sprites made of other sprites (turned, cut out, out of focus, lit from behind), and
//! which sprite a tile has: each is made once and kept. A page has over a thousand tiles
//! to look up, and a picture made anew is another picture to the stage, which then draws
//! it again at every step.

use super::turn::{self, Way};
use super::{cut_out, lit_window};
use crate::gfx::{Sprite, Sprites};
use std::collections::HashMap;
use std::rc::Rc;

/// So many are kept at the most.
const MOST: usize = 6000;

#[derive(Clone, Copy, PartialEq, Eq, Hash)]
enum How {
    Turned(char, u8),
    /// Without the ground it was drawn with (the address of that).
    Cut(usize),
    Soft(i32),
    Lit,
    /// A lamp that is out.
    Unlit,
    White,
    /// Only its right half, or its left.
    Half(bool),
}

/// The sprites of a kind of tile: each with that of the top of a wall of it.
pub type Kinds = Rc<Vec<(Option<Rc<Sprite>>, Option<Rc<Sprite>>)>>;

#[derive(Default)]
pub struct Made {
    /// What was made, with what it is made of, so that nothing else can come to lie where
    /// that is.
    made: HashMap<(usize, How), (Rc<Sprite>, Rc<Sprite>, Option<Rc<Sprite>>)>,
    grain: HashMap<usize, (Rc<Sprite>, Option<bool>)>,
    /// The tiles of this theme, of these sprites, by their letter.
    of: (String, Option<Rc<Sprites>>),
    tiles: HashMap<char, Option<Kinds>>,
    /// How many there were to make, for the tests.
    pub worked: u64,
}

fn at(s: &Rc<Sprite>) -> usize {
    Rc::as_ptr(s) as usize
}

impl Made {
    fn get(&mut self, s: &Rc<Sprite>, how: How, with: Option<&Rc<Sprite>>, make: impl FnOnce() -> Rc<Sprite>) -> Rc<Sprite> {
        if let Some(m) = self.made.get(&(at(s), how)) {
            return m.0.clone();
        }
        if self.made.len() >= MOST {
            self.made.clear();
        }
        self.worked += 1;
        let out = make();
        self.made.insert((at(s), how), (out.clone(), s.clone(), with.cloned()));
        out
    }

    pub fn turned(&mut self, s: &Rc<Sprite>, ch: char, way: Way) -> Rc<Sprite> {
        if way == Way::South {
            return s.clone();
        }
        self.get(s, How::Turned(ch, way as u8), None, || Rc::new(turn::turned(s, ch, way)))
    }
    pub fn cut(&mut self, s: &Rc<Sprite>, ground: &Rc<Sprite>) -> Rc<Sprite> {
        self.get(s, How::Cut(at(ground)), Some(ground), || cut_out(s, ground))
    }
    pub fn soft(&mut self, s: &Rc<Sprite>, n: i32) -> Rc<Sprite> {
        self.get(s, How::Soft(n), None, || Rc::new(turn::soft(s, n)))
    }
    pub fn lit(&mut self, s: &Rc<Sprite>) -> Rc<Sprite> {
        self.get(s, How::Lit, None, || lit_window(s))
    }
    pub fn unlit(&mut self, s: &Rc<Sprite>) -> Rc<Sprite> {
        // The glass is in the upper half, and what is white of it was the light.
        self.get(s, How::Unlit, None, || {
            let glass = |(i, p): (usize, &u8)| if (i as i32) < s.w * s.h * 9 / 16 && (0xe..=0xf).contains(p) { 5 } else { *p };
            Rc::new(Sprite { w: s.w, h: s.h, px: s.px.iter().enumerate().map(glass).collect() })
        })
    }
    pub fn white(&mut self, s: &Rc<Sprite>) -> Rc<Sprite> {
        self.get(s, How::White, None, || Rc::new(super::scene::more::whitened(s)))
    }
    pub fn half(&mut self, s: &Rc<Sprite>, right: bool, make: impl FnOnce() -> Rc<Sprite>) -> Rc<Sprite> {
        self.get(s, How::Half(right), None, make)
    }
    pub fn grain(&mut self, s: &Rc<Sprite>) -> Option<bool> {
        self.grain.entry(at(s)).or_insert_with(|| (s.clone(), turn::grain(s))).1
    }

    /// The sprites of a kind of tile in a theme; `find` looks them up the first time.
    pub fn kinds(&mut self, theme: &str, sprites: &Rc<Sprites>, ch: char, find: impl FnOnce() -> Option<Kinds>) -> Option<Kinds> {
        if self.of.0 != theme || !self.of.1.as_ref().is_some_and(|s| Rc::ptr_eq(s, sprites)) {
            self.of = (theme.to_string(), Some(sprites.clone()));
            self.tiles.clear();
        }
        self.tiles.entry(ch).or_insert_with(find).clone()
    }
}
