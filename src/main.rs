//! Inksaga on the device: feeds the game from the panel's touches and keys, shows its
//! picture, and lends it the clock, the lamp and the accelerometer.

use inksaga::game::{Dirty, Game, Input, H, VIEW, W};
use inksaga::{data, db::Db, gfx::Sprites, panel};
use rosie_app::rosie_platform::{Key, Rect, TouchPhase};
use rosie_app::rosie_ui::canvas::Canvas;
use rosie_app::rosie_ui::refresh::Change;
use rosie_app::rosie_ui::widget::{parts, El, ElExt};
use rosie_app::{run, Ctx, Flow, RosieApp, Touch};
use std::rc::Rc;
use std::time::{Duration, Instant};
use tusche::present::{Flush, Options, Pass, Presenter, Rest};
use tusche::Pace;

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
    /// The picture as the panel was last asked to show it, and while something moves:
    /// the moving part of the screen in the display's mode for games.
    sent: Canvas,
    moving: Option<Presenter>,
    /// When a tile last changed, and whether the moving part has been cleaned since.
    moved_at: u64,
    rested: bool,
    /// The game's own last picture (greys), to see which tiles a step changed.
    clean: Vec<u8>,
    /// The last picture the ordinary refresh was given.
    planned: Vec<u8>,
    started: Instant,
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
        let battery = p.battery.as_ref().and_then(|b| b.state());
        self.game.battery = battery.map(|b| b.percent);
        // The lamp is low: write the tale down while there is light to write by.
        match battery {
            Some(b) if b.percent <= 10 && !b.charging && !self.warned => {
                self.warned = true;
                self.game.write_save();
                self.game.notice("The lamp is low. The tale so far is written down.");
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

    /// Where the map and the battlefield are on the panel (the other end of it when the
    /// reader is held upside down).
    fn view_on_panel(&self) -> Rect {
        if self.game.upside_down {
            Rect::new(W - VIEW.x - VIEW.w as i32, H - VIEW.y - VIEW.h as i32, VIEW.w, VIEW.h)
        } else {
            VIEW
        }
    }

    /// Tusche's presenter for the moving part, as the display is now; the display goes
    /// into its mode for moving pictures.
    fn presenter(&mut self, cx: &mut Ctx) -> Presenter {
        let d = &mut cx.platform_mut().display;
        d.game_mode(true);
        let caps = d.caps();
        // What was shown quick is shown once more in greys when the picture stands.
        let mut opts = Options { rest: Some(Rest::default()), ..Options::default() };
        let pace = match tusche_rosie::profile(&caps) {
            Some(p) => {
                opts = opts.with_profile(&p);
                Pace::of(&p)
            }
            None => Pace::default(),
        };
        let mut show = Presenter::new(tusche_rosie::to_tusche(self.view_on_panel()), 48, pace, opts);
        // The panel has what the ordinary refresh last sent, in greys.
        show.redrawn(&tusche::Frame { pixels: &self.sent.pixels, width: W as usize, height: H as usize });
        self.rested = false;
        show
    }

    /// Send what is due of the moving part: a tile that changed goes out quick, its
    /// greys as dots; when the picture has stood still it goes once more in its greys.
    fn flush(&mut self, cx: &mut Ctx, at_ms: u64) -> Flush {
        let Some(show) = self.moving.as_mut() else { return Flush::Idle };
        let frame = self.game.frame();
        let quick = tusche_rosie::quickest(cx);
        let mut display = tusche_rosie::Display::new(cx, quick);
        let w = W as usize;
        let done = show.flush(at_ms, &mut display, &mut self.sent.pixels, w, |_, r, pass, pixels| panel::copy_part(pixels, &frame, w, tusche_rosie::rect(r), pass == Pass::Quick));
        if matches!(done, Flush::Rested { .. }) {
            self.rested = true;
        }
        done
    }

    fn mark(&mut self, tiles: &[Rect], now: u64) {
        if let Some(show) = self.moving.as_mut() {
            for r in tiles {
                show.mark_rect(tusche_rosie::to_tusche(*r));
            }
            show.looked(tiles.len());
        }
        if !tiles.is_empty() {
            self.moved_at = now;
            self.rested = false;
        }
    }

    fn leave_moving(&mut self, cx: &mut Ctx) {
        if self.moving.take().is_some() {
            cx.platform_mut().display.game_mode(false);
        }
    }

    /// A step, or ink under the finger: only the tiles that changed go out.
    fn show_quick(&mut self, cx: &mut Ctx) {
        let area = self.view_on_panel();
        let now = self.now_ms();
        let frame = self.game.frame();
        if self.moving.is_none() {
            self.moving = Some(self.presenter(cx));
        }
        // Against the picture as it is, not as its dots.
        let tiles = panel::changed_tiles(&self.clean, &frame, W as usize, area, 48);
        self.clean = frame;
        self.mark(&tiles, now);
        self.flush(cx, now);
    }

    /// While nothing moves: let the presenter clean what it sent quick, and when that
    /// is done leave the mode for moving pictures (it costs battery).
    fn rest(&mut self, cx: &mut Ctx) {
        if self.moving.is_none() {
            return;
        }
        let now = self.now_ms();
        let done = self.flush(cx, now);
        let idle = self.moving.as_ref().is_some_and(|s| s.at_rest()) && done == Flush::Idle;
        if idle && (self.rested || now > self.moved_at + 4000) {
            self.leave_moving(cx);
        }
    }

    /// Something other than a step is to be shown: first bring what moved to rest in its
    /// greys, and leave the mode for moving pictures. The ordinary refresh that follows
    /// sends what differs from the last picture it sent; where the new picture is the
    /// same as that one but the panel has something else (ink that was drawn and is gone
    /// again), the tile is put right here.
    fn settle(&mut self, cx: &mut Ctx) {
        if self.moving.is_none() {
            return;
        }
        let area = self.view_on_panel();
        let now = self.now_ms();
        let frame = self.game.frame();
        let theirs = panel::changed_tiles(&self.planned, &frame, W as usize, area, 48);
        let ours: Vec<Rect> = panel::changed_tiles(&self.sent.pixels, &frame, W as usize, area, 48).into_iter().filter(|r| !theirs.contains(r)).collect();
        self.clean = frame;
        self.mark(&ours, now);
        self.flush(cx, now);
        // The rest, brought forward: this presenter is not asked again after it.
        for k in 1..=4 {
            if self.rested || self.flush(cx, now + k * 60_000) == Flush::Idle {
                break;
            }
        }
        self.leave_moving(cx);
    }

    fn restore_light(&mut self, cx: &mut Ctx) {
        if let (Some((b, w)), Some(l)) = (self.light, cx.platform_mut().light.as_mut()) {
            let _ = l.set(b, w);
        }
    }
}

impl RosieApp for App {
    type Msg = Msg;

    fn view(&mut self, _: &Ctx) -> El<Msg> {
        let frame = self.game.frame();
        self.sent.pixels.copy_from_slice(&frame);
        self.clean.clone_from(&frame);
        self.planned.clone_from(&frame);
        parts::raw(Rc::new(frame), W as u32, H as u32).el()
    }

    fn update(&mut self, msg: Msg, cx: &mut Ctx) -> Flow {
        self.lend(cx);
        let Msg::In(input) = msg;
        self.game.input(input);
        if self.game.quit {
            self.game.write_save();
            self.restore_light(cx);
            return Flow::Exit(0);
        }
        self.lamp(cx);
        let d = std::mem::replace(&mut self.game.dirty, Dirty::None);
        if d == Dirty::None {
            self.rest(cx);
            return Flow::Stay;
        }
        self.game.paint();
        if d == Dirty::Quick {
            self.show_quick(cx);
            return Flow::Stay;
        }
        self.settle(cx);
        if d == Dirty::Full {
            cx.request_full_refresh();
        }
        Flow::Redraw(match d {
            Dirty::Quick => Change::Drag,
            Dirty::Some => Change::Content,
            _ => Change::Screen,
        })
    }

    fn raw_touch(&self) -> bool {
        true
    }

    fn touch(&mut self, t: Touch, _: &mut Ctx) -> Option<Msg> {
        let (x, y) = self.game.from_panel(t.x, t.y);
        match t.phase {
            TouchPhase::Down => {
                if self.finger.is_none() {
                    self.finger = Some(t.id);
                    self.stroke = vec![(x, y)];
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
                // Ink follows the finger once it is plainly a stroke.
                (self.game.wants_ink() && self.stroke.len() > 3).then_some(Msg::In(Input::Ink(last, (x, y))))
            }
            TouchPhase::Up => {
                if self.finger != Some(t.id) {
                    return None;
                }
                self.finger = None;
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
                self.settle(cx);
                self.restore_light(cx);
                None
            }
            Key::Power => {
                self.game.write_save();
                self.settle(cx);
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
        if self.turned(cx) {
            self.rest = None;
            return Some(Msg::In(Input::Flipped));
        }
        if self.game.wants_tick() {
            return Some(Msg::In(Input::Tick));
        }
        // Nothing moves any more: what was sent quick comes to rest in its greys.
        self.rest(cx);
        None
    }

    fn tick_every(&self) -> Option<Duration> {
        Some(Duration::from_millis(if self.game.wants_tick() { 140 } else if self.moving.is_some() || self.flare_until.is_some() { 100 } else { 700 }))
    }
}

fn main() {
    let files = data::embedded();
    let (db, errs) = Db::load(&files);
    let (sprites, serrs) = Sprites::load(&files);
    for e in errs.iter().chain(&serrs).filter(|e| !e.starts_with("warning")) {
        eprintln!("inksaga: {e}");
    }
    let dir = std::env::var_os("ROSIE_APP_DATA").map(std::path::PathBuf::from);
    let game = Game::new(Rc::new(db), Rc::new(sprites), dir);
    run(App { game, stroke: Vec::new(), finger: None, light: None, dimmed: 0, rest: None, last_accel: Instant::now(), last_play: Instant::now(), sent: Canvas::new(W as u32, H as u32), moving: None, moved_at: 0, rested: false, clean: vec![255; (W * H) as usize], planned: vec![255; (W * H) as usize], started: Instant::now(), warned: false, flare_until: None, sim_ms: 0 })
}
