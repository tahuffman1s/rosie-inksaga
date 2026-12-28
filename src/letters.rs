//! Words on the picture. Setting a line of text (choosing glyphs, breaking lines, trying
//! where to cut it) is the slowest thing the reader does for a page, and nearly every line
//! is one that was there a moment ago: so what was set is kept, as the dots it covers.

use rosie_app::rosie_platform::Rect;
use rosie_app::rosie_ui::canvas::Canvas;
use rosie_app::rosie_ui::text::Align;
use rosie_app::rosie_ui::theme::TextStyle;
use std::collections::HashMap;

/// So many texts, and runs of dots (8 bytes each), are kept at the most.
const TEXTS: usize = 2000;
const RUNS: usize = 400_000;

/// A run of dots of one row, from the corner of the text. `on`: it is ink; else the soft
/// edge of a letter, which stays as it was.
struct Run {
    y: i16,
    x0: i16,
    x1: i16,
    on: bool,
}

struct Cached<T> {
    /// What it is of: only as good a key as its hash is, and so compared.
    text: Box<str>,
    how: How,
    is: T,
}

#[derive(Clone, Copy, PartialEq)]
struct How {
    style: TextStyle,
    w: Option<u32>,
    h: u32,
    lines: Option<usize>,
    align: Align,
}

impl How {
    fn key(&self, s: &str) -> u64 {
        let st = &self.style;
        let rest = [st.family as u32, st.size_pt.to_bits(), st.weight as u32 | (st.italic as u32) << 16 | (st.color as u32) << 24, st.line_height.to_bits(), self.w.map_or(u32::MAX, |w| w), self.h, self.lines.map_or(u32::MAX, |l| l as u32), self.align as u32];
        let h = s.bytes().fold(0xcbf2_9ce4_8422_2325u64, |h, b| (h ^ b as u64).wrapping_mul(0x100_0000_01b3));
        rest.iter().fold(h, |h, v| (h ^ *v as u64).wrapping_mul(0x100_0000_01b3))
    }
}

pub struct Text {
    set: rosie_app::rosie_ui::text::Text,
    sizes: HashMap<u64, Cached<(u32, u32, usize)>>,
    drawn: HashMap<u64, Cached<(Vec<Run>, i32)>>,
    runs: usize,
    /// How often a text had to be set, for the tests.
    pub worked: u64,
}

impl Default for Text {
    fn default() -> Text {
        Text::new()
    }
}

impl Text {
    pub fn new() -> Text {
        Text { set: rosie_app::rosie_ui::text::Text::new(), sizes: HashMap::new(), drawn: HashMap::new(), runs: 0, worked: 0 }
    }

    /// Width, height and number of lines of `s`, broken at `w`, cut after so many lines.
    pub fn measure_lines(&mut self, s: &str, style: &TextStyle, w: Option<u32>, lines: Option<usize>) -> (u32, u32, usize) {
        let how = How { style: *style, w, h: 0, lines, align: Align::Left };
        let key = how.key(s);
        if let Some(c) = self.sizes.get(&key).filter(|c| c.how == how && *c.text == *s) {
            return c.is;
        }
        self.worked += 1;
        let is = self.set.measure_lines(s, style, w, lines);
        if self.sizes.len() >= TEXTS {
            self.sizes.clear();
        }
        self.sizes.insert(key, Cached { text: s.into(), how, is });
        is
    }
    pub fn measure(&mut self, s: &str, style: &TextStyle, w: Option<u32>, lines: Option<usize>) -> (u32, u32) {
        let (w, h, _) = self.measure_lines(s, style, w, lines);
        (w, h)
    }
    pub fn width(&mut self, s: &str, style: &TextStyle) -> u32 {
        self.measure(s, style, None, None).0
    }

    /// Letters in black or white with nothing between: the picture is shown in dots, and
    /// the soft edges of letters would be dots too. Returns the height drawn.
    pub fn letters(&mut self, c: &mut Canvas, s: &str, style: &TextStyle, r: Rect, align: Align, lines: Option<usize>) -> i32 {
        let ink = style.color;
        if r.is_empty() || s.is_empty() || !matches!(ink, 0 | 255) || c.get_clip().is_some() {
            return self.blended(c, s, style, r, align, lines);
        }
        let how = How { style: *style, w: Some(r.w), h: r.h, lines, align };
        let key = how.key(s);
        if !self.drawn.get(&key).is_some_and(|c| c.how == how && *c.text == *s) {
            let made = self.make(s, style, r, align, lines);
            if self.drawn.len() >= TEXTS || self.runs + made.0.len() > RUNS {
                self.drawn.clear();
                self.runs = 0;
            }
            self.runs += made.0.len();
            self.drawn.insert(key, Cached { text: s.into(), how, is: made });
        }
        let (runs, h) = &self.drawn[&key].is;
        // Where it falls on the picture.
        let (cw, ch) = (c.width as i32, c.height as i32);
        let place = |u: &Run| {
            let y = r.y + u.y as i32;
            let (a, b) = ((r.x + u.x0 as i32).max(0), (r.x + u.x1 as i32).min(cw));
            ((0..ch).contains(&y) && a < b).then(|| (y * cw + a) as usize..(y * cw + b) as usize)
        };
        // On paper or on ink. Over a grey the letters have to be looked at one by one.
        if runs.iter().filter_map(place).any(|at| c.pixels[at].iter().any(|p| !matches!(p, 0 | 255))) {
            return self.blended(c, s, style, r, align, lines);
        }
        for at in runs.iter().filter(|u| u.on).filter_map(place) {
            c.pixels[at].fill(ink);
        }
        *h
    }

    /// Set a text by itself, on paper (or on ink, if it is white), and see what it covers.
    fn make(&mut self, s: &str, style: &TextStyle, r: Rect, align: Align, lines: Option<usize>) -> (Vec<Run>, i32) {
        // (Room for a line more than there is: letters hang out of theirs.)
        let tall = if r.h <= 450 { r.h } else { r.h.min(self.measure(s, style, Some(r.w), lines).1 + (style.px() * 2.0) as u32) };
        let paper = 255 - style.color;
        let mut c = Canvas::new(r.w, tall);
        c.fill(paper);
        self.worked += 1;
        let h = self.set.draw(&mut c, s, style, Rect::new(0, 0, r.w, tall), align, lines) as i32;
        let mut runs: Vec<Run> = Vec::new();
        for (y, row) in c.pixels.chunks_exact(r.w as usize).enumerate() {
            let mut x = 0;
            while x < row.len() {
                if row[x] == paper {
                    x += 1;
                    continue;
                }
                let on = covers(row[x], paper, style.color);
                let from = x;
                while x < row.len() && row[x] != paper && covers(row[x], paper, style.color) == on {
                    x += 1;
                }
                runs.push(Run { y: y as i16, x0: from as i16, x1: x as i16, on });
            }
        }
        (runs, h)
    }

    /// The same straight onto the picture, whatever is there.
    fn blended(&mut self, c: &mut Canvas, s: &str, style: &TextStyle, r: Rect, align: Align, lines: Option<usize>) -> i32 {
        // Accents and tails may reach out of the lines a little.
        let area = Rect::new(r.x - 6, r.y - 6, r.w + 12, r.h + 12).intersect(&Rect::new(0, 0, c.width, c.height));
        let w = c.width as usize;
        let rows = || (area.y.max(0)..area.bottom()).map(move |y| y as usize * w + area.x as usize);
        let mut was: Vec<u8> = Vec::with_capacity((area.w * area.h) as usize);
        rows().for_each(|o| was.extend_from_slice(&c.pixels[o..o + area.w as usize]));
        self.worked += 1;
        let h = self.set.draw(c, s, style, r, align, lines) as i32;
        for (o, was) in rows().zip(was.chunks_exact((area.w as usize).max(1))) {
            for (p, old) in c.pixels[o..o + area.w as usize].iter_mut().zip(was) {
                if p != old {
                    *p = if covers(*p, *old, style.color) { style.color } else { *old };
                }
            }
        }
        h
    }
}

/// Thin strokes are kept: a little less than half of a dot is a dot.
fn covers(now: u8, old: u8, ink: u8) -> bool {
    (now as i32 - old as i32).abs() * 9 >= (ink as i32 - old as i32).abs() * 4
}

#[cfg(test)]
mod tests {
    use super::*;
    use crate::gfx;

    /// What is kept is dot for dot what would be set anew, on paper, on ink and over greys,
    /// also where it hangs out of the picture.
    #[test]
    fn what_is_kept_is_what_would_be_set() {
        let mut t = Text::new();
        let styles = [gfx::STORY, gfx::STORY_I, gfx::BIG, gfx::HEAD, gfx::UI, gfx::UI_B, gfx::SMALL, gfx::NUM, gfx::NAME];
        let texts = ["Fjord, quay & \u{c5}gypj", "It is a long way there, and the road is bad after rain. You would do well to take somebody along.", "12/40"];
        for (i, style) in styles.iter().enumerate() {
            for s in texts {
                for (k, align) in [Align::Left, Align::Center, Align::Right].into_iter().enumerate() {
                    for (r, lines) in [(Rect::new(20, 14, 260, 200), None), (Rect::new(-9, -5, 200, 30), Some(1)), (Rect::new(150, 170, 240, 2000), Some(2))] {
                        for (paper, ink) in [(255, 0), (0, 255), (255, 255), (120, 0)] {
                            let mut a = Canvas::new(300, 240);
                            a.fill(paper);
                            a.fill_rect(Rect::new(0, 0, 90, 240), if k == 1 { 255 - paper } else { paper });
                            let mut b = Canvas::new(300, 240);
                            b.pixels.clone_from(&a.pixels);
                            let style = style.color(ink);
                            let h = t.letters(&mut a, s, &style, r, align, lines);
                            assert_eq!(h, t.blended(&mut b, s, &style, r, align, lines));
                            assert!(a.pixels == b.pixels, "style {i} {s:?} {r:?} on {paper}");
                        }
                    }
                }
            }
        }
        // A second time nothing is set.
        let mut c = Canvas::new(300, 240);
        c.fill(255);
        let mut was = 0;
        for _ in 0..2 {
            was = t.worked;
            t.letters(&mut c, texts[0], &gfx::UI.color(0), Rect::new(20, 14, 260, 200), Align::Left, None);
        }
        assert_eq!(t.worked, was);
    }
}
