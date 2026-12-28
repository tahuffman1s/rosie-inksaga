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
    /// The game's picture (greys) as last looked at, and room for the next.
    seen: Vec<u8>,
    next: Vec<u8>,
}

impl Default for Show {
    fn default() -> Show {
        let all = (W * H) as usize;
        let presenter = Presenter::new(tusche::Rect::new(0, 0, W as u32, H as u32), TILE, pace(false), Options { whole_after_full: true, ..Options::default() });
        Show { dots: vec![255; all], presenter, seen: vec![255; all], next: vec![255; all] }
    }
}

impl Show {
    /// All of the picture in dots, which is then shown by other means (with a flash).
    pub fn whole(&mut self, game: &Game) {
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

    /// Take the game's picture as it is now: the tiles of it that changed are marked.
    pub fn look(&mut self, game: &Game) {
        game.frame_into(&mut self.next);
        let changed = changed_tiles(&self.seen, &self.next, W as usize, screen(), TILE as i32);
        std::mem::swap(&mut self.seen, &mut self.next);
        for r in &changed {
            self.presenter.mark_rect(tusche::Rect::new(r.x, r.y, r.w, r.h));
        }
        self.presenter.looked(changed.len());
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

    /// Nothing waits to go out.
    pub fn at_rest(&self) -> bool {
        self.presenter.at_rest()
    }
}

fn pattern() -> &'static tusche::Pattern {
    static P: OnceLock<tusche::Pattern> = OnceLock::new();
    P.get_or_init(tusche::Pattern::bayer4)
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
    let p = pattern();
    for y in r.y.max(0) as usize..(r.bottom().max(0) as usize).min(height) {
        for x in r.x.max(0) as usize..(r.right().max(0) as usize).min(width) {
            let v = src[y * width + x];
            dst[y * width + x] = if dots { p.dot(tone(v), x, y) } else { v };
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
