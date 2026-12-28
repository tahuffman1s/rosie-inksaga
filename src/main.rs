//! Inksaga on the device: feeds the game from the panel's touches and keys, shows its
//! picture, and lends it the clock, the lamp and the accelerometer.
//!
//! The picture goes to the panel as Inkboy's and Inkfiend's does. One presenter of
//! Tusche's has the whole screen for as long as the game runs; the picture is black and
//! white dots and nothing else, so no tile ever changes between greys and a quick mode;
//! it is looked at sixty times a second while something moves, and every tile that
//! changed goes out at that look, direct where the panel can. What the panel has is only
//! ever known from what the presenter says it took. Now and then (another place, a
//! battle) the whole panel is cleaned with a flash.

use inksaga::game::{Dirty, Game, Input, H, W};
use inksaga::{data, db::Db, gfx::Sprites, panel::{Show, Times}};
use rosie_app::rosie_platform::{Waveform, Key, TouchPhase};
use rosie_app::rosie_ui::widget::{parts, El, ElExt};
use rosie_app::{run, Ctx, Flow, RosieApp, Touch};
use std::rc::Rc;
use std::time::{Duration, Instant};
use tusche::present::Flush;

/// How often the picture is looked at while something moves, and while it does not (ms).
const LOOK_MS: u64 = 16;
const IDLE_MS: u64 = 90;
/// After so long without a touch nothing moves by itself, and the panel may sleep.
const ASLEEP_MS: u64 = 90_000;
/// How often the battery is asked.
const BATTERY: Duration = Duration::from_secs(20);
/// So many whole screens (menus, pages of the map) without a flash, then one with.
const SCREENS: u32 = 10;

#[derive(Clone)]
enum Msg {
    In(Input),
}

struct App {
    game: Game,
    stroke: Vec<(i32, i32)>,
    finger: Option<u32>,
    /// The front light as the reader had it.
    light: Option<(u8, u8)>,
    dimmed: i32,
    /// Gravity when the party came to the thin place.
    rest: Option<[f32; 3]>,
    last_accel: Instant,
    last_play: Instant,
    show: Show,
    /// The display is in its mode for games.
    gaming: bool,
    /// The panel is to be cleaned with a flash.
    flash: bool,
    screens: u32,
    /// When the game's next beat (a step, a line of a battle) is due.
    beat: u64,
    touched: u64,
    started: Instant,
    /// The time the clock shows, in tens of minutes.
    minute: i64,
    /// When the battery was asked last. (It is a file of the kernel's, and slow: not at every
    /// look, sixty times a second.)
    asked: Option<Instant>,
    /// The low battery has been said once.
    warned: bool,
    /// The lamp is flaring (lightning) until then.
    flare_until: Option<Instant>,
    /// The simulator's clock is its script's, not the wall's: its ticks are counted here.
    sim_ms: u64,
}

impl App {
    fn lend(&mut self, cx: &mut Ctx) {
        let p = cx.platform_mut();
        self.game.now_unix = p.clock.unix();
        self.game.utc_offset = p.clock.utc_offset();
        let battery = if self.asked.is_none_or(|t| t.elapsed() > BATTERY) {
            self.asked = Some(Instant::now());
            let b = p.battery.as_ref().and_then(|b| b.state());
            self.game.battery = b.map(|b| b.percent);
            b
        } else {
            None
        };
        // The lamp is low: write the tale down while there is light to write by.
        match battery {
            Some(b) if b.percent <= 10 && !b.charging && !self.warned => {
                self.warned = true;
                self.game.write_save();
                self.game.notice("Battery low. Game saved.");
            }
            Some(b) if b.percent > 15 || b.charging => self.warned = false,
            _ => {}
        }
        let now = Instant::now();
        let d = now.duration_since(self.last_play).as_secs();
        if d >= 1 {
            // Time away from the page (asleep, in the settings) is not time played.
            self.game.save.play_s += d.min(120);
            self.last_play = now;
        }
    }

    /// The lamp: darker in the dark places, if the player wants it so.
    fn lamp(&mut self, cx: &mut Ctx) {
        let living = self.game.save.settings.living_lamp;
        // Lightning: the lamp leaps for a moment, then is as it was.
        if std::mem::take(&mut self.game.flare) && living {
            if let Some(l) = cx.platform_mut().light.as_mut() {
                let (b, w) = *self.light.get_or_insert_with(|| l.get());
                if b > 0 {
                    let _ = l.set(b.saturating_add(35).min(100), w);
                    self.flare_until = Some(Instant::now() + Duration::from_millis(350));
                }
            }
            return;
        }
        if self.flare_until.is_some_and(|t| Instant::now() < t) {
            return;
        }
        if self.flare_until.take().is_some() {
            self.dimmed = -1;
        }
        let dark = if living { self.game.darkness() } else { 0 };
        if dark == self.dimmed {
            return;
        }
        if let Some(l) = cx.platform_mut().light.as_mut() {
            let (b, w) = *self.light.get_or_insert_with(|| l.get());
            let b2 = match dark {
                0 => b,
                1 => (b as u32 * 65 / 100) as u8,
                _ => (b as u32 * 35 / 100) as u8,
            };
            let _ = l.set(b2, w);
        }
        self.dimmed = dark;
    }

    /// At a thin place: has the reader been turned over since the party arrived?
    fn turned(&mut self, cx: &mut Ctx) -> bool {
        if !self.game.at_thin_place() || !self.game.save.settings.turn_reader {
            self.rest = None;
            return false;
        }
        if self.last_accel.elapsed() < Duration::from_millis(700) {
            return false;
        }
        self.last_accel = Instant::now();
        let Some(a) = cx.platform_mut().accel.as_mut().and_then(|a| a.read().ok()) else { return false };
        let Some(r) = self.rest else {
            self.rest = Some(a);
            return false;
        };
        // In the plane of the screen gravity now points the other way.
        let dot = a[0] * r[0] + a[1] * r[1];
        let (la, lr) = ((a[0] * a[0] + a[1] * a[1]).sqrt(), (r[0] * r[0] + r[1] * r[1]).sqrt());
        la > 5.0 && lr > 5.0 && dot < -0.6 * la * lr
    }

    fn now_ms(&self) -> u64 {
        self.started.elapsed().as_millis() as u64 + self.sim_ms
    }

    /// How long the panel takes over things, by what the display knows of it.
    fn times(&self, cx: &mut Ctx) -> Times {
        let own = Times::default();
        cx.platform_mut().display.caps().times.map_or(own, |t| Times {
            quick_ms: (t.quick_ms as u64).max(100),
            direct_ms: (t.direct_ms as u64).max(100),
            // (A flash is a grey update of every dot, and some waveforms take longer over it.)
            flash_ms: (t.grey_ms as u64 * 9 / 8).clamp(own.flash_ms, 4000),
        })
    }

    /// Give the panel the picture as it is now.
    fn send(&mut self, cx: &mut Ctx) {
        let now = self.now_ms();
        if !self.gaming {
            // From here on the panel turns dots round on their way, and stays warm.
            cx.platform_mut().display.game_mode(true);
            self.gaming = true;
        }
        self.show.look(&self.game);
        let quick = tusche_rosie::quickest(cx);
        // Where the display has a top-up, what stands is driven the rest of the way.
        let top_up = tusche_rosie::top_up(cx);
        let times = self.times(cx);
        let mut display = tusche_rosie::Display::new(cx, quick);
        {
            let direct = display.direct;
            let wanted = self.flash;
            let sent = self.show.go(now, &mut display, top_up, &mut self.flash, times);
            if wanted && !self.flash {
                self.screens = 0;
            }
            let s = &mut self.game.screen;
            s.way = match (direct, quick) {
                (true, _) => "Direct",
                (false, Waveform::Fast) => "Fast",
                _ => "A2",
            };
            s.top_up = top_up.is_some();
            match sent {
                Flush::Sent { .. } if direct => s.direct += 1,
                Flush::Sent { .. } => s.other += 1,
                Flush::Full => s.busy += 1,
                Flush::Failed => {
                    s.failed += 1;
                    eprintln!("inksaga: the display did not take the picture");
                }
                _ => {}
            }
            s.warmth = cx.platform_mut().display.caps().temperature.map(|t| t as i32);
        }
    }

    /// Give the display back its own ways, before sleep or the end. The next picture is
    /// then shown whole ([`RosieApp::view`]).
    fn leave(&mut self, cx: &mut Ctx) {
        if std::mem::take(&mut self.gaming) {
            cx.platform_mut().display.game_mode(false);
        }
    }

    /// The game is told something, and its picture painted as far as that changed it.
    /// `false`: the player left.
    fn tell(&mut self, input: Input, cx: &mut Ctx) -> bool {
        self.game.now_ms = self.now_ms();
        self.lend(cx);
        self.game.input(input);
        if self.game.quit {
            self.game.write_save();
            self.restore_light(cx);
            self.leave(cx);
            return false;
        }
        self.lamp(cx);
        match std::mem::replace(&mut self.game.dirty, Dirty::None) {
            Dirty::None => {}
            Dirty::Quick => self.game.paint_step(),
            d => {
                self.game.paint();
                self.screens += (d == Dirty::Screen) as u32;
                self.flash |= d == Dirty::Full || self.screens >= SCREENS;
            }
        }
        true
    }

    /// A look: the game's time goes on, and what moved is sent.
    fn go_on(&mut self, cx: &mut Ctx) -> bool {
        let now = self.now_ms();
        self.game.pass(now.saturating_sub(self.game.now_ms));
        self.game.now_ms = now;
        self.game.asleep = now > self.touched + ASLEEP_MS;
        if self.game.wants_tick() && now >= self.beat {
            if !self.tell(Input::Tick, cx) {
                return false;
            }
            // From when it was due, so that a walk is even; from now, if that is long ago.
            let beat = self.game.beat_ms();
            self.beat = if now > self.beat + beat { now + beat } else { self.beat + beat };
        }
        let minute = self.game.time() / 600;
        if minute != self.minute && !self.game.lively() {
            self.minute = minute;
            self.game.paint();
        }
        self.game.animate();
        if self.game.asleep && !self.gaming {
            return true;
        }
        self.send(cx);
        if self.game.asleep && self.show.at_rest() && !self.flash && self.show.clean(now) {
            // Nothing moves: the panel need not be kept warm.
            self.leave(cx);
        }
        true
    }

    fn restore_light(&mut self, cx: &mut Ctx) {
        if let (Some((b, w)), Some(l)) = (self.light, cx.platform_mut().light.as_mut()) {
            let _ = l.set(b, w);
        }
    }
}

impl RosieApp for App {
    type Msg = Msg;

    /// Asked for by the app's loop as the app opens and after sleep, and shown by it with
    /// a flash: the presenter starts from there.
    fn view(&mut self, _: &Ctx) -> El<Msg> {
        self.game.now_ms = self.now_ms();
        self.game.paint();
        self.show.whole(&self.game);
        self.show.cleaning(self.now_ms(), Times::default());
        self.flash = false;
        // A finger that was down when the reader went to sleep is never told to be up.
        self.finger = None;
        self.stroke.clear();
        self.touched = self.now_ms();
        parts::raw(Rc::new(self.show.dots.clone()), W as u32, H as u32).el()
    }

    fn update(&mut self, msg: Msg, cx: &mut Ctx) -> Flow {
        let Msg::In(input) = msg;
        let now = self.now_ms();
        self.game.asleep = false;
        self.touched = now;
        if !self.game.wants_tick() {
            // Whatever this begins, begins now.
            self.beat = now;
        }
        if !self.tell(input, cx) || !self.go_on(cx) {
            return Flow::Exit(0);
        }
        Flow::Stay
    }

    fn raw_touch(&self) -> bool {
        true
    }

    fn touch(&mut self, t: Touch, cx: &mut Ctx) -> Option<Msg> {
        let (x, y) = self.game.from_panel(t.x, t.y);
        match t.phase {
            TouchPhase::Down => {
                if self.finger.is_none() {
                    self.finger = Some(t.id);
                    self.stroke = vec![(x, y)];
                    // Its button goes in at once, before anything is worked out.
                    self.game.press(Some((x, y)));
                    self.send(cx);
                }
                None
            }
            TouchPhase::Move => {
                if self.finger != Some(t.id) {
                    return None;
                }
                let last = *self.stroke.last()?;
                if (last.0 - x).abs() + (last.1 - y).abs() < 6 {
                    return None;
                }
                self.stroke.push((x, y));
                if self.stroke.len() == 4 {
                    // A stroke, not a tap.
                    self.game.press(None);
                }
                // Ink follows the finger once it is plainly a stroke.
                (self.game.wants_ink() && self.stroke.len() > 3).then_some(Msg::In(Input::Ink(last, (x, y))))
            }
            TouchPhase::Up => {
                if self.finger != Some(t.id) {
                    return None;
                }
                self.finger = None;
                self.game.press(None);
                let s = std::mem::take(&mut self.stroke);
                let (a, b) = (*s.first()?, (x, y));
                let far = s.iter().map(|p| (p.0 - a.0).abs().max((p.1 - a.1).abs())).max().unwrap_or(0).max((b.0 - a.0).abs().max((b.1 - a.1).abs()));
                Some(Msg::In(if far < 24 { Input::Tap(a.0, a.1) } else { Input::Stroke(s.into_iter().chain([b]).collect()) }))
            }
        }
    }

    fn key(&mut self, key: Key, cx: &mut Ctx) -> Option<Msg> {
        // Held the other way up, the page keys change sides with it.
        let flip = self.game.upside_down;
        match key {
            Key::PageForward | Key::Enter => Some(Msg::In(if flip && key != Key::Enter { Input::Back } else { Input::Forward })),
            Key::PageBack | Key::Back | Key::Menu => Some(Msg::In(if flip && key == Key::PageBack { Input::Forward } else { Input::Back })),
            Key::Home => {
                self.game.write_save();
                self.leave(cx);
                self.restore_light(cx);
                None
            }
            Key::Power => {
                self.game.write_save();
                self.leave(cx);
                None
            }
            _ => None,
        }
    }

    fn tick(&mut self, cx: &mut Ctx) -> Option<Msg> {
        if self.flare_until.is_some() {
            self.lamp(cx);
        }
        if cx.env().platform == "sim" {
            self.sim_ms += self.tick_every().map_or(0, |d| d.as_millis() as u64);
        }
        self.lend(cx);
        if self.turned(cx) {
            self.rest = None;
            return Some(Msg::In(Input::Flipped));
        }
        self.go_on(cx);
        None
    }

    fn tick_every(&self) -> Option<Duration> {
        let busy = self.flash || self.finger.is_some() || self.game.lively() || !self.show.at_rest() || !self.show.clean(self.now_ms());
        Some(Duration::from_millis(if busy {
            LOOK_MS
        } else if self.game.awake() {
            IDLE_MS
        } else {
            700
        }))
    }
}

fn main() {
    let files = data::in_binary();
    let (db, errs) = Db::load(files);
    let (sprites, serrs) = Sprites::load(files);
    for e in errs.iter().chain(&serrs).filter(|e| !e.starts_with("warning")) {
        eprintln!("inksaga: {e}");
    }
    let dir = std::env::var_os("ROSIE_APP_DATA").map(std::path::PathBuf::from);
    let game = Game::new(Rc::new(db), Rc::new(sprites), dir);
    let now = Instant::now();
    run(App {
        game,
        stroke: Vec::new(),
        finger: None,
        light: None,
        dimmed: 0,
        rest: None,
        last_accel: now,
        last_play: now,
        show: Show::default(),
        gaming: false,
        flash: false,
        screens: 0,
        beat: 0,
        touched: 0,
        started: now,
        minute: 0,
        asked: None,
        warned: false,
        flare_until: None,
        sim_ms: 0,
    })
}
