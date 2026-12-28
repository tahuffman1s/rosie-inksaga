//! Crimes and what follows: stealing, attacking people, bounties, guards, prison.

use super::{Game, Input, Mode};
#[allow(unused_imports)]
use crate::gfx;

#[allow(dead_code)]
pub(crate) enum Crime {
    Theft(i32),
    Lock,
    Pocket,
    Assault,
    Murder,
}

pub(crate) struct Deed {}

impl Deed {
    /// Does time pass for it (does it want ticks, about seven a second)?
    pub fn waits(&self) -> bool {
        false
    }
}

pub(crate) fn input(g: &mut Game, _input: Input, _hit: Option<u32>) {
    let Mode::Deed(_m) = std::mem::replace(&mut g.mode, Mode::Field) else { return };
}

pub(crate) fn paint(_g: &mut Game, _m: &Deed) {}

impl Game {
    pub(crate) fn crime(&mut self, _what: Crime, _victim: Option<usize>) -> bool {
        false
    }

    /// `law <what>` in a script.
    pub(crate) fn law(&mut self, _what: &str) {}

    /// The leader took a step (after what is stepped on has had its say).
    pub(crate) fn law_step(&mut self) {}

    /// A person is tapped while the leader sneaks: `true`, it was seen to.
    pub(crate) fn tapped_person(&mut self, _ent: usize) -> bool {
        false
    }

    /// Anything else is tapped while the leader sneaks and stands beside it.
    pub(crate) fn tapped_thing(&mut self, _x: i32, _y: i32) -> bool {
        false
    }

    /// Is this person gone (dead, and nobody has taken their place)?
    pub(crate) fn gone(&self, _npc: &str) -> bool {
        false
    }

    /// A fight the law had to do with is over. `true`: that has been seen to.
    pub(crate) fn law_fight_over(&mut self, _won: bool, _lost: bool) -> bool {
        false
    }
}
