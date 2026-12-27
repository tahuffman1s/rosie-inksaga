//! What moves on the panel. The quick modes of e-ink know only black and white, so a
//! part of the picture that is sent while it moves is sent as dots of Tusche's pattern,
//! fixed to the screen; when it has come to rest it is sent once more in its greys.
//! Tusche's presenter decides what goes out when (`main.rs`); these are the two parts of
//! it that are the game's own and need no device: which tiles of the picture
//! changed, and a tile copied as dots or as it is.

use rosie_app::rosie_platform::Rect;
use std::sync::OnceLock;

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

/// Copy `r` of the picture `src` into `dst`: as it is, or (`dots`) with every grey as
/// black and white dots of the pattern, which stays where it is on the screen.
pub fn copy_part(dst: &mut [u8], src: &[u8], width: usize, r: Rect, dots: bool) {
    let height = src.len() / width.max(1);
    let p = pattern();
    for y in r.y.max(0) as usize..(r.bottom().max(0) as usize).min(height) {
        for x in r.x.max(0) as usize..(r.right().max(0) as usize).min(width) {
            let v = src[y * width + x];
            dst[y * width + x] = if dots { p.dot(v, x, y) } else { v };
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
