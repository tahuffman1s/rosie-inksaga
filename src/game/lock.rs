//! Picking locks: tumblers that rise and fall.

use super::{Game, Input, Mode};
#[allow(unused_imports)]
use crate::gfx;

pub(crate) struct Lock {}

impl Lock {
    /// Does time pass for it (does it want ticks, about seven a second)?
    pub fn waits(&self) -> bool {
        false
    }
}

pub(crate) fn input(g: &mut Game, _input: Input, _hit: Option<u32>) {
    let Mode::Lock(_m) = std::mem::replace(&mut g.mode, Mode::Field) else { return };
}

pub(crate) fn paint(_g: &mut Game, _m: &Lock) {}

/// The lock of a door. `script` is run when it gives.
pub(crate) fn start_door(g: &mut Game, _level: i32, script: &str) {
    g.debug_run(script);
}

impl Game {
    /// A strongbox of this map: where it stands, if it has one.
    pub(crate) fn coffer(&self) -> Option<(i32, i32)> {
        None
    }

    /// The leader opens (or tries to open) it.
    pub(crate) fn open_coffer(&mut self) {}
}
