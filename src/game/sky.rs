//! The time of day and the weather, as they are seen: how light it is, what gives light,
//! what falls. Both are worked out from the clock, so that nothing of them is saved.

use super::diorama::{Light, Sky};
use super::stage::{Act, Actor};
use super::{hash, Game, Mode, VIEW};
use crate::db::EntKind;
use crate::world::{Map, PAGE_H, PAGE_W};
use rosie_app::rosie_platform::Rect;
use std::rc::Rc;

#[derive(Clone, Copy, Debug, PartialEq, Eq, Hash)]
pub enum Weather {
    Clear,
    Rain,
    Snow,
    Fog,
}

/// Out of a hundred, how often it rains, snows and is foggy: by the kind of country.
fn climate(map: &Map, x: i32, y: i32) -> (u32, [i32; 3]) {
    if map.kind == "world" {
        return match map.zone(x, y) {
            't' | 'T' => (3, [20, 0, 16]),
            'g' | 'G' => (4, [12, 14, 12]),
            'q' | 'Q' => (5, [2, 0, 0]),
            'e' | 'i' | 'o' => (6, [26, 0, 12]),
            'm' | 'M' => (7, [24, 0, 34]),
            'n' | 'w' | 'x' => (8, [0, 45, 10]),
            _ => (1, [18, 0, 8]),
        };
    }
    match map.theme.as_str() {
        "forest" | "sylvar" => (3, [20, 0, 16]),
        "dunes" | "desert_city" => (5, [2, 0, 0]),
        "port" | "coastfield" => (6, [26, 0, 12]),
        "marsh" => (7, [24, 0, 34]),
        "snow" | "pale" => (8, [0, 45, 10]),
        _ => (1, [18, 0, 8]),
    }
}

/// How light it is outside at a time of day: 1 by day, and steps down to the night.
pub fn daylight(hour: i32) -> f32 {
    match hour {
        7..=17 => 1.0,
        18 | 6 => 0.8,
        19 => 0.62,
        5 => 0.5,
        _ => 0.36,
    }
}

/// How fast the game's time goes: a day is 24 minutes.
const RATE: u64 = 60;

/// The hours that the first day of the tale keeps to, by the stage it is at, in minutes:
/// from when (where the clock is put if it is outside of them), until when.
fn hours_of(stage: i32) -> Option<(i64, i64)> {
    match stage {
        0..=79 => Some((8 * 60, 17 * 60)),
        80..=89 => Some((21 * 60 + 30, 23 * 60 + 50)),
        90..=99 => Some((7 * 60, 17 * 60)),
        _ => None,
    }
}

impl Game {
    /// The time in the game, in its seconds.
    pub fn time(&self) -> i64 {
        let t = if self.save.time == 0 { self.now_unix + self.utc_offset as i64 } else { self.save.time };
        t + self.save.clock_shift as i64 * 60
    }

    /// The clock as the first day wants it: on to the evening when it is evening.
    pub(crate) fn keep_hours(&mut self) {
        if self.save.time == 0 {
            self.save.time = self.now_unix + self.utc_offset as i64;
        }
        if let Some((from, until)) = hours_of(self.save.var("q.mq00")) {
            let now = self.time().rem_euclid(86_400) / 60;
            if !(from..=until).contains(&now) {
                self.save.clock_shift += (from - now).rem_euclid(1440) as i32;
            }
        }
    }

    /// So many real milliseconds have gone by. The clock goes on while one is out and about,
    /// and stands still while one reads, fights or looks into the bag.
    pub fn pass(&mut self, ms: u64) {
        if self.asleep || self.vm.is_some() || !matches!(self.mode, Mode::Field | Mode::Fish(_)) {
            return;
        }
        self.keep_hours();
        self.part += ms.min(2000) * RATE;
        let on = (self.part / 1000) as i64;
        self.part %= 1000;
        if let Some((_, until)) = hours_of(self.save.var("q.mq00")) {
            if (self.time() + on).rem_euclid(86_400) / 60 >= until {
                return;
            }
        }
        self.save.time += on;
        self.mind_the_hour();
    }

    /// Under the open sky, on our side of the world.
    pub(crate) fn outdoors(&self) -> bool {
        self.map.w > 0 && self.map.dark == 0 && !self.map.verso && !self.indoors() && !self.drawn()
    }

    /// How light it is where the party is, without lamps (0..1).
    pub(crate) fn ambient(&self) -> f32 {
        if self.map.dark > 0 {
            return 0.0;
        }
        // (A room whose candle has gone out.)
        if self.lamps_out() && !self.outdoors() {
            return 0.25;
        }
        if !self.outdoors() || !self.save.settings.nights {
            return 1.0;
        }
        if let Some((hour, _)) = self.forced {
            return daylight(hour);
        }
        daylight(self.env().hour())
    }

    pub fn weather(&self) -> Weather {
        if let Some(w) = self.staged.more.sky {
            return w;
        }
        if !self.outdoors() || !self.save.settings.weather {
            return Weather::Clear;
        }
        if let Some((_, w)) = self.forced {
            return w;
        }
        if self.save.var("q.mq00") < 100 {
            return Weather::Clear;
        }
        let (land, odds) = climate(&self.map, self.save.x, self.save.y);
        // The same for six hours at a time.
        let t = self.time().div_euclid(21_600);
        let mut roll = (hash(t as i32, land as i32 * 77 + 5) % 100) as i32;
        for (w, odds) in [Weather::Rain, Weather::Snow, Weather::Fog].into_iter().zip(odds) {
            if roll < odds {
                return w;
            }
            roll -= odds;
        }
        Weather::Clear
    }

    /// Is it dark enough for windows to be lit?
    pub(crate) fn evening(&self) -> bool {
        self.map.dark == 0 && self.ambient() < 0.7
    }

    /// The light of the page that is shown.
    pub(crate) fn sky(&self) -> Sky {
        let ambient = self.ambient();
        let (ox, oy) = (self.page.0 * PAGE_W, self.page.1 * PAGE_H);
        let inside = self.indoors() || self.map.dark > 0;
        let weather = self.weather();
        let mut lights = Vec::new();
        if self.map.dark > 0 {
            // The lamp of the party.
            lights.push(Light { u: (self.save.x - ox) as f32 + 0.5, v: (self.save.y - oy) as f32 + 0.6, r: if self.map.dark == 1 { 7.0 } else { 4.5 } + if self.save.glow > 0 { 4.0 } else { 0.0 }, front: false });
        }
        if ambient < 0.7 {
            let night = self.map.dark == 0;
            for y in if night { -9 } else { -3 }..PAGE_H + 1 {
                for x in -3..PAGE_W + 3 {
                    let r = match self.map.tile(ox + x, oy + y) {
                        'l' if night => 4.2,
                        'l' | 'h' => 2.6,
                        'v' if night => 2.3,
                        '%' if night && self.map.kind == "town" && (x + y) % 2 == 0 => 2.0,
                        _ => continue,
                    };
                    if !self.window_lit(ox + x, oy + y) {
                        continue;
                    }
                    let front = self.map.tile(ox + x, oy + y) == 'v';
                    lights.push(Light { u: x as f32 + 0.5, v: y as f32 + if front { 0.3 } else { 0.8 }, r, front });
                }
            }
            for ((x, y), r) in self.odd_lights() {
                lights.push(Light { u: (x - ox) as f32 + 0.5, v: (y - oy) as f32 + 0.7, r, front: false });
            }
            if self.map.kind == "world" {
                // Towns are seen from afar.
                lights.extend(self.map.ents.iter().filter(|e| matches!(e.kind, EntKind::Warp { .. }) && self.ent_live(e)).map(|e| Light { u: (e.x - ox) as f32 + 0.5, v: (e.y - oy) as f32 + 0.6, r: 2.4, front: false }));
            }
        }
        let haze = match weather {
            Weather::Fog => 0.62,
            Weather::Rain | Weather::Snow => 0.12,
            Weather::Clear => 0.0,
        };
        Sky { ambient: if weather == Weather::Rain { ambient * 0.9 } else { ambient }, lights, fog: if inside { 0 } else if ambient < 0.7 { 130 } else { 255 }, haze, moon: (ambient < 0.55 && weather == Weather::Clear).then(|| self.env().moon()), open: !inside }
    }

    /// Bring on what falls: a few drops or flakes, slowly. Each is one actor for good, that
    /// comes down somewhere else every time.
    pub(crate) fn cast_weather(&mut self, within: Rect) {
        let w = self.weather();
        let (name, n, snow) = match w {
            Weather::Rain => ("fx.rain", 11, false),
            Weather::Snow => ("fx.snow", 15, true),
            _ => return,
        };
        let (Some(spr), splash) = (self.sprites.get(name).cloned(), self.sprites.get("fx.splash").cloned()) else { return };
        for seed in 0..n {
            let mut a = Actor::new(Rc::clone(&spr), VIEW.x, VIEW.y, 2, Act::Fall { seed, snow }, within);
            a.talk = splash.clone().filter(|_| !snow);
            self.stage.cast.push(a);
        }
    }
}
