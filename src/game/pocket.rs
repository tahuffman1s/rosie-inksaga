//! Picking pockets.

use super::{Game, Input, Mode};
#[allow(unused_imports)]
use crate::gfx;

pub(crate) struct Pocket {}

impl Pocket {
    /// Does time pass for it (does it want ticks, about seven a second)?
    pub fn waits(&self) -> bool {
        false
    }
}

/// Reach into the pocket of this person of the map.
pub(crate) fn start(_g: &mut Game, _ent: usize) {}

pub(crate) fn input(g: &mut Game, _input: Input, _hit: Option<u32>) {
    let Mode::Pocket(_m) = std::mem::replace(&mut g.mode, Mode::Field) else { return };
}

pub(crate) fn paint(_g: &mut Game, _m: &Pocket) {}
