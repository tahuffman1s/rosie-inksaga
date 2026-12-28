//! Notice boards, and the work people have for the party again and again.

use super::{Game, Input, Mode};
#[allow(unused_imports)]
use crate::gfx;

pub(crate) struct Board {}

impl Board {
    /// Does time pass for it (does it want ticks, about seven a second)?
    pub fn waits(&self) -> bool {
        false
    }
}

pub(crate) fn input(g: &mut Game, _input: Input, _hit: Option<u32>) {
    let Mode::Board(_m) = std::mem::replace(&mut g.mode, Mode::Field) else { return };
}

pub(crate) fn paint(_g: &mut Game, _m: &Board) {}

impl Game {
    /// `board <what>` in a script.
    pub(crate) fn board(&mut self, _what: &str) {}

    /// The notice board of this map: where it stands, if it has one.
    pub(crate) fn board_spot(&self) -> Option<(i32, i32)> {
        None
    }

    /// These were beaten.
    pub(crate) fn jobs_beaten(&mut self, _mons: &[String]) {}

    /// Someone is spoken to: is a job for them done, or have they one? Statements to say first.
    pub(crate) fn jobs_talk(&mut self, _npc: &str) -> Vec<crate::script::Stmt> {
        Vec::new()
    }
}
