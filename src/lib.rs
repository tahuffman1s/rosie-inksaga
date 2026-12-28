//! Inksaga: The Palimpsest Crown. A turn-based RPG for Rosie on eros.
//!
//! The game itself ([`game`]) knows nothing of the device: it takes inputs and paints a
//! canvas, so the same code runs on the panel, in the simulator and in tests.

pub mod battle;
pub mod check;
pub mod data;
pub mod db;
pub mod gfx;
pub mod letters;
pub mod glyph;
pub mod symbol;
pub mod guide;
pub mod script;
pub mod state;
pub mod work;
pub mod world;
pub mod game;
pub mod solve;
pub mod panel;
