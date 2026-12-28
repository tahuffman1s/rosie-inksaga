//! The picture as the panel gets it: black and white dots of Tusche's pattern, fixed to
//! the screen, and never greys (a tile that goes from greys to the quick modes and back
//! leaves black squares and shadows). Tusche's presenter decides what goes out when
//! (`main.rs`); these are the two parts of it that are the game's own and need no device:
//! which tiles of the picture changed, and a tile copied as dots or as it is.

use crate::game::{Game, H, W};
use rosie_app::rosie_platform::Rect;
use std::sync::OnceLock;
use tusche::present::{Flush, Options, Presenter, TopUp};
use tusche::{Leave, Mode, Pace, Panel, Refused, Update};

/// The screen's tiles: the largest squares that cut both 825 and 1200 whole.
pub const TILE: u32 = 25;

/// As Inkboy's QUICK 60: a tile may go at every look, nothing waits for the picture to
/// stand still, and an update is counted in flight for what the panel takes over it.
fn pace(direct: bool) -> Pace {
    Pace {
        gap_ms: 14,
        big_percent: 35,
        settle_ms: None,
        max_in_flight: 48,
        flight_ms: if direct { 220 } else { 430 },
        backoff_ms: 80,
        backoff_most_ms: 640,
        max_rects: 3,
        leave: Leave::Together,
    }
}

/// After a flash another is not worth it for so long.
const AGAIN_MS: u64 = 4000;

/// How long the panel takes over things now (longer when it is cold).
#[derive(Clone, Copy, Debug)]
pub struct Times {
    pub quick_ms: u64,
    pub direct_ms: u64,
    pub flash_ms: u64,
}

impl Default for Times {
    fn default() -> Times {
        Times { quick_ms: 430, direct_ms: 220, flash_ms: 1500 }
    }
}

fn screen() -> Rect {
    Rect::new(0, 0, W as u32, H as u32)
}

/// The game's picture on its way to the panel: one presenter for the whole screen, for as
/// long as the game runs. What the panel has is known only from what the presenter says
/// it took, never guessed from what was meant to be sent.
pub struct Show {
    /// The screen in dots.
    pub dots: Vec<u8>,
    presenter: Presenter,
    /// The game's picture (greys) as last looked at, and whether that was upside down.
    seen: Vec<u8>,
    over: bool,
    /// When something was sent last, and until when the panel is busy with a flash.
    sent: u64,
    flashing: u64,
}

impl Default for Show {
    fn default() -> Show {
        let all = (W * H) as usize;
        let presenter = Presenter::new(tusche::Rect::new(0, 0, W as u32, H as u32), TILE, pace(false), Options { whole_after_full: true, ..Options::default() });
        Show { dots: vec![255; all], presenter, seen: vec![255; all], over: false, sent: 0, flashing: 0 }
    }
}

impl Show {
    /// All of the picture in dots, which is then shown by other means (with a flash).
    pub fn whole(&mut self, game: &Game) {
        game.drawn_on();
        self.over = game.upside_down;
        game.frame_into(&mut self.seen);
        self.dot_all();
        self.shown();
    }
    fn dot_all(&mut self) {
        copy_part(&mut self.dots, &self.seen, W as usize, screen(), true);
    }
    fn shown(&mut self) {
        self.presenter.redrawn(&tusche::Frame { pixels: &self.dots, width: W as usize, height: H as usize });
    }

    /// Take the game's picture as it is now: the tiles of it that changed are marked. Only
    /// where the game has drawn is it looked at: this is asked sixty times a second.
    pub fn look(&mut self, game: &Game) {
        let mut on = game.drawn_on();
        if self.over != game.upside_down {
            self.over = game.upside_down;
            on = vec![screen()];
        }
        let (w, all, tile) = (W as usize, (W * H) as usize, TILE as i32);
        let cols = (W / tile) as usize;
        let mut look = vec![false; if on.is_empty() { 0 } else { cols * (H / tile) as usize }];
        for r in on {
            let r = r.intersect(&screen());
            if r.is_empty() {
                continue;
            }
            let r = if self.over { Rect::new(W - r.right(), H - r.bottom(), r.w, r.h) } else { r };
            for ty in r.y / tile..=(r.bottom() - 1) / tile {
                let row = ty as usize * cols;
                look[row + (r.x / tile) as usize..=row + ((r.right() - 1) / tile) as usize].fill(true);
            }
        }
        let mut changed = 0;
        for i in (0..look.len()).filter(|i| look[*i]) {
            let (x, y) = ((i % cols) * TILE as usize, (i / cols) * TILE as usize);
            let mut differs = false;
            for o in (y..y + TILE as usize).map(|y| y * w + x) {
                let old = &mut self.seen[o..o + TILE as usize];
                if self.over {
                    for (a, b) in old.iter_mut().zip(game.canvas.pixels[all - o - TILE as usize..all - o].iter().rev()) {
                        differs |= a != b;
                        *a = *b;
                    }
                } else {
                    let new = &game.canvas.pixels[o..o + TILE as usize];
                    if old != new {
                        differs = true;
                        old.copy_from_slice(new);
                    }
                }
            }
            if differs {
                changed += 1;
                self.presenter.mark_rect(tusche::Rect::new(x as i32, y as i32, TILE, TILE));
            }
        }
        self.presenter.looked(changed);
    }

    /// For tests: is what was looked at all of the game's picture?
    pub fn has_all_of(&self, game: &Game) -> bool {
        self.seen == game.frame()
    }

    /// Give the panel what is due, in its quickest way.
    pub fn send<P: Panel>(&mut self, now_ms: u64, panel: &mut P, top_up: Option<TopUp>) -> Flush {
        let pace = pace(panel.supports(Mode::Direct));
        if *self.presenter.sender().pace() != pace {
            self.presenter.set_pace(pace);
        }
        let opts = self.presenter.options();
        if opts.top_up != top_up {
            self.presenter.set_options(Options { top_up, ..opts });
        }
        let seen = &self.seen;
        self.presenter.flush(now_ms, panel, &mut self.dots, W as usize, |_, r, _, pixels| copy_part(pixels, seen, W as usize, Rect::new(r.x, r.y, r.w, r.h), true))
    }

    /// Clean the whole panel with a flash. Refused when it has no room: ask again.
    pub fn flash<P: Panel>(&mut self, panel: &mut P) -> Result<(), Refused> {
        self.dot_all();
        let all = Update { rect: tusche::Rect::new(0, 0, W as u32, H as u32), mode: Mode::Flash };
        panel.present(&tusche::Frame { pixels: &self.dots, width: W as usize, height: H as usize }, &[all])?;
        self.shown();
        Ok(())
    }

    /// Give the panel what is due now: a flash if one is wanted (`flash`, which is then done
    /// with), else what moved. A flash takes the panel more than a second, and with its mode
    /// for games on it lets go of a dot half way if it is asked for something else meanwhile:
    /// then the last picture stays there, black for white. So nothing is sent until it is
    /// through, and none begins while dots are still on their way.
    pub fn go<P: Panel>(&mut self, now_ms: u64, panel: &mut P, top_up: Option<TopUp>, flash: &mut bool, times: Times) -> Flush {
        if now_ms < self.flashing {
            return Flush::Idle;
        }
        if *flash && self.flashing > 0 && now_ms < self.flashing + AGAIN_MS {
            // It has just been cleaned.
            *flash = false;
        }
        if !*flash {
            let done = self.send(now_ms, panel, top_up);
            if matches!(done, Flush::Sent { .. } | Flush::Rested { .. }) {
                self.sent = now_ms;
            }
            return done;
        }
        let moving = if panel.supports(Mode::Direct) { times.direct_ms } else { times.quick_ms };
        // (The panel may have no room this moment: then at the next look.)
        if now_ms >= self.sent + moving + 40 && self.flash(panel).is_ok() {
            *flash = false;
            self.cleaning(now_ms, times);
        }
        Flush::Idle
    }

    /// The whole panel is being shown with a flash, from now on.
    pub fn cleaning(&mut self, now_ms: u64, times: Times) {
        self.flashing = now_ms + times.flash_ms + 100;
    }

    /// Is the panel through with its last flash?
    pub fn clean(&self, now_ms: u64) -> bool {
        now_ms >= self.flashing
    }

    /// Nothing waits to go out.
    pub fn at_rest(&self) -> bool {
        self.presenter.at_rest()
    }
}

/// From which grey on a dot is white, by its place in the pattern (which is four dots wide
/// and high): the picture has a million dots, and each asks this.
fn levels() -> &'static [[u8; 4]; 4] {
    static P: OnceLock<[[u8; 4]; 4]> = OnceLock::new();
    P.get_or_init(|| {
        let p = tusche::Pattern::bayer4();
        std::array::from_fn(|y| std::array::from_fn(|x| (0..=255).find(|v| p.dot(tone(*v), x, y) == 255).unwrap_or(255)))
    })
}

/// The tiles of `area` (squares of `tile` pixels) in which `new` differs from `old`.
/// Both are whole pictures, `width` wide.
pub fn changed_tiles(old: &[u8], new: &[u8], width: usize, area: Rect, tile: i32) -> Vec<Rect> {
    let mut out = Vec::new();
    let (cols, rows) = ((area.w as i32 + tile - 1) / tile, (area.h as i32 + tile - 1) / tile);
    for ty in 0..rows {
        for tx in 0..cols {
            let r = Rect::new(area.x + tx * tile, area.y + ty * tile, tile as u32, tile as u32).intersect(&area);
            let differs = (r.y..r.bottom()).any(|y| {
                let o = y as usize * width + r.x as usize;
                old[o..o + r.w as usize] != new[o..o + r.w as usize]
            });
            if differs {
                out.push(r);
            }
        }
    }
    out
}

/// A grey as it is shown in dots: the lightest is paper and the darkest is ink, so that a
/// light wall is not a page of specks, and what lies between is spread out to fill the gap.
fn tone(v: u8) -> u8 {
    match v {
        0..=20 => 0,
        230..=255 => 255,
        _ => ((v as i32 - 128) * 118 / 100 + 128).clamp(0, 255) as u8,
    }
}

/// Copy `r` of the picture `src` into `dst`: as it is, or (`dots`) with every grey as
/// black and white dots of the pattern, which stays where it is on the screen.
pub fn copy_part(dst: &mut [u8], src: &[u8], width: usize, r: Rect, dots: bool) {
    let height = src.len() / width.max(1);
    let (xa, xb) = (r.x.max(0) as usize, (r.right().max(0) as usize).min(width));
    if xa >= xb {
        return;
    }
    for y in r.y.max(0) as usize..(r.bottom().max(0) as usize).min(height) {
        let at = y * width + xa..y * width + xb;
        let (dst, src) = (&mut dst[at.clone()], &src[at]);
        if !dots {
            dst.copy_from_slice(src);
            continue;
        }
        let level = levels()[y % 4];
        let level: [u8; 4] = std::array::from_fn(|i| level[(xa + i) % 4]);
        for (d, s) in dst.chunks_mut(4).zip(src.chunks(4)) {
            for ((d, s), l) in d.iter_mut().zip(s).zip(level) {
                *d = if *s >= l { 255 } else { 0 };
            }
        }
    }
}

#[cfg(test)]
mod tests {
    use super::*;

    #[test]
    fn only_the_tiles_that_changed() {
        let (w, h) = (96usize, 96usize);
        let old = vec![255u8; w * h];
        let mut new = old.clone();
        new[50 * w + 50] = 0;
        let area = Rect::new(0, 0, 96, 96);
        assert_eq!(changed_tiles(&old, &new, w, area, 48), vec![Rect::new(48, 48, 48, 48)]);
        assert!(changed_tiles(&old, &old, w, area, 48).is_empty());
    }

    #[test]
    fn the_dots_are_those_of_the_pattern() {
        let p = tusche::Pattern::bayer4();
        let src: Vec<u8> = (0..=255).cycle().take(256 * 8).collect();
        let mut dst = vec![9; src.len()];
        copy_part(&mut dst, &src, 256, Rect::new(0, 0, 256, 8), true);
        for (i, d) in dst.iter().enumerate() {
            assert_eq!(*d, p.dot(tone(src[i]), i % 256, i / 256), "{i}");
        }
        for shift in 0..4 {
            // The same grey at each place of the pattern.
            for v in 0..=255 {
                let mut out = [0; 8];
                copy_part(&mut out, &[v; 8], 8, Rect::new(shift, 0, 8, 1), true);
                (shift as usize..8).for_each(|x| assert_eq!(out[x], p.dot(tone(v), x, 0)));
            }
        }
    }

    #[test]
    fn greys_become_dots_and_black_and_white_stay() {
        let w = 16usize;
        let mut src = vec![136u8; w * 16];
        src[0] = 0;
        src[1] = 255;
        let mut dst = vec![7u8; w * 16];
        copy_part(&mut dst, &src, w, Rect::new(0, 0, 16, 8), true);
        assert_eq!((dst[0], dst[1]), (0, 255));
        assert!(dst[..w * 8].iter().all(|v| *v == 0 || *v == 255));
        // About half of a middle grey is black.
        let black = dst[..w * 8].iter().filter(|v| **v == 0).count();
        assert!((40..90).contains(&black), "{black}");
        // Outside the part nothing was touched; and the same copy again is the same dots.
        assert!(dst[w * 8..].iter().all(|v| *v == 7));
        let mut again = vec![7u8; w * 16];
        copy_part(&mut again, &src, w, Rect::new(0, 0, 16, 8), true);
        assert_eq!(dst, again);
        copy_part(&mut again, &src, w, Rect::new(0, 0, 16, 8), false);
        assert_eq!(again[2], 136);
    }
}
