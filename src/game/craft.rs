//! Cooking, smithing and enchanting, each with a small game of its own.

use super::{Game, Input, Mode};
#[allow(unused_imports)]
use crate::gfx;

pub(crate) struct Craft {}

impl Craft {
    /// Does time pass for it (does it want ticks, about seven a second)?
    pub fn waits(&self) -> bool {
        false
    }
}

pub(crate) fn input(g: &mut Game, _input: Input, _hit: Option<u32>) {
    let Mode::Craft(_m) = std::mem::replace(&mut g.mode, Mode::Field) else { return };
}

pub(crate) fn paint(_g: &mut Game, _m: &Craft) {}

impl Game {
    /// `craft <what>` in a script: cooking, smithing, enchanting.
    pub(crate) fn craft(&mut self, _what: &str) {}

    /// What can be made where the leader stands: skill, icon and label of a button.
    pub(crate) fn craft_here(&self) -> Option<(&'static str, &'static str, &'static str)> {
        None
    }
}
