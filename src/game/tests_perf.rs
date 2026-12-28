//! How much work the game makes for the reader. Two that are run by hand (`--ignored`):
//! `measure` goes over every page of every map and tells what is slowest, and `pictures`
//! writes down what everything looks like, to see that a change for speed changed nothing.

use super::menu::Tab;
use super::sky::Weather;
use super::tests::game;
use super::*;
use std::time::{Duration, Instant};

/// Counts what is asked of the heap, for each thread by itself.
struct Counting;
thread_local!(static ASKED: std::cell::Cell<u64> = const { std::cell::Cell::new(0) });

// SAFETY: everything is handed on to the system's as it is.
unsafe impl std::alloc::GlobalAlloc for Counting {
    unsafe fn alloc(&self, l: std::alloc::Layout) -> *mut u8 {
        let _ = ASKED.try_with(|a| a.set(a.get() + 1));
        std::alloc::System.alloc(l)
    }
    unsafe fn dealloc(&self, p: *mut u8, l: std::alloc::Layout) {
        std::alloc::System.dealloc(p, l)
    }
    unsafe fn alloc_zeroed(&self, l: std::alloc::Layout) -> *mut u8 {
        let _ = ASKED.try_with(|a| a.set(a.get() + 1));
        std::alloc::System.alloc_zeroed(l)
    }
    unsafe fn realloc(&self, p: *mut u8, l: std::alloc::Layout, n: usize) -> *mut u8 {
        let _ = ASKED.try_with(|a| a.set(a.get() + 1));
        std::alloc::System.realloc(p, l, n)
    }
}
#[global_allocator]
static HEAP: Counting = Counting;

fn asked(f: impl FnOnce()) -> u64 {
    let was = ASKED.get();
    f();
    ASKED.get() - was
}

/// Every map there is, with its size and how dark it is.
fn all_maps(g: &Game) -> Vec<(String, i32, i32, i32)> {
    let db = &g.db;
    let floors = db.dungeons.values().flat_map(|d| (1..=d.floors).map(move |n| format!("{}_{n}", d.id)));
    db.maps.keys().cloned().chain(floors).chain(db.worlds.keys().cloned()).filter_map(|id| world::build(db, &id).map(|m| (id, m.w, m.h, m.dark))).collect()
}

/// Its pages, each with a tile in the middle that is stood on.
fn pages(w: i32, h: i32) -> Vec<(i32, i32)> {
    (0..=(h - 1) / PAGE_H).flat_map(|py| (0..=(w - 1) / PAGE_W).map(move |px| ((px * PAGE_W + 8).min(w - 1), (py * PAGE_H + 7).min(h - 1)))).collect()
}

fn quiet(g: &mut Game) {
    g.vm = None;
    g.pending.clear();
    g.notes.clear();
    g.toast = None;
    g.mode = Mode::Field;
    g.path.clear();
    g.onward = None;
    g.hush();
}

/// The least of three: the machine has other things to do as well.
fn time(mut f: impl FnMut()) -> Duration {
    (0..3)
        .map(|_| {
            let t = Instant::now();
            f();
            t.elapsed()
        })
        .min()
        .unwrap_or_default()
}

fn table(what: &str, mut all: Vec<(Duration, String)>) {
    all.sort_by(|a, b| b.cmp(a));
    let n = all.len().max(1) as u32;
    let sum: Duration = all.iter().map(|a| a.0).sum();
    println!("\n{what}: {} measured, middle {:?}, mean {:?}, most {:?}", all.len(), all.get(all.len() / 2).map(|a| a.0).unwrap_or_default(), sum / n, all.first().map(|a| a.0).unwrap_or_default());
    for (d, s) in all.iter().take(10) {
        println!("  {d:>10.1?}  {s}");
    }
}

#[test]
#[ignore]
fn measure() {
    // As the game is opened.
    let files = crate::data::embedded();
    println!("embedded {:?}", time(|| { std::hint::black_box(crate::data::embedded()); }));
    println!("Db::load {:?}", time(|| drop(Db::load(&files))));
    println!("Sprites::load {:?}", time(|| drop(Sprites::load(&files))));
    let (db, spr) = (Rc::new(Db::load(&files).0), Rc::new(Sprites::load(&files).0));
    println!("Guide::new {:?}", time(|| drop(crate::guide::Guide::new(&db))));
    println!("Text::new {:?}", time(|| drop(Text::new())));
    println!("Game::new (guide, text and the title with it) {:?}", time(|| drop(Game::new(db.clone(), spr.clone(), None))));

    let mut g = game(None);
    g.save.party.truncate(4);
    // (`ONLY=<map>`: that one alone, to look at it closely.)
    let only = std::env::var("ONLY").ok();
    let maps: Vec<_> = all_maps(&g).into_iter().filter(|m| only.as_ref().is_none_or(|o| *o == m.0)).collect();
    println!("{} maps, {} pages", maps.len(), maps.iter().map(|m| pages(m.1, m.2).len()).sum::<usize>());
    let (mut load, mut page, mut again, mut step, mut dark, mut idle, mut tap, mut stand) = (vec![], vec![], vec![], vec![], vec![], vec![], vec![], vec![]);
    for (id, w, h, dk) in &maps {
        load.push((time(|| {
                g.load_map(id);
            }), id.clone()));
        for (k, (x, y)) in pages(*w, *h).into_iter().enumerate() {
            // The world is large, and much of it alike.
            if g.map.kind == "world" && k % 5 != 0 {
                continue;
            }
            for (hour, weather, folded) in [(12, Weather::Clear, false), (22, Weather::Rain, false), (22, Weather::Clear, true)] {
                if hour == 22 && !g.outdoors() && !folded {
                    continue;
                }
                let at = format!("{id} {x},{y} at {hour}{}", if folded { " folded" } else { "" });
                g.forced = Some((hour, weather));
                g.save.settings.folded = folded;
                g.debug_look(id, x, y);
                quiet(&mut g);
                g.now_ms += 60_000;
                page.push((
                    time(|| {
                        g.dio_key.clear();
                        g.paint();
                    }),
                    at.clone(),
                ));
                again.push((time(|| g.paint()), at.clone()));
                // To and fro, as one who walks: what `field_input` does at a step, and the picture.
                let mut to = 1;
                let d = time(|| {
                    g.save.x += to;
                    to = -to;
                    g.slides.insert(None, ((g.save.x + to, y), g.now_ms, 160));
                    g.stroll();
                    let _ = g.corner_now();
                    g.dirty = Dirty::None;
                    g.paint_step();
                });
                if *dk > 0 { &mut dark } else { &mut step }.push((d, at.clone()));
                g.save.x = x;
                stand.push((time(|| g.paint_step()), at.clone()));
                g.now_ms += 5000;
                let t = Instant::now();
                for _ in 0..60 {
                    g.now_ms += 16;
                    g.animate();
                }
                idle.push((t.elapsed() / 60, at.clone()));
                quiet(&mut g);
                if hour == 12 {
                    let seen: Vec<(i32, i32)> = (0..PAGE_H).step_by(3).flat_map(|j| (0..PAGE_W).step_by(4).map(move |i| (i, j))).map(|(i, j)| (x.div_euclid(PAGE_W) * PAGE_W + i, y.div_euclid(PAGE_H) * PAGE_H + j)).collect();
                    let most = seen
                        .into_iter()
                        .map(|(tx, ty)| {
                            let t = Instant::now();
                            g.walk_to(tx, ty);
                            let d = t.elapsed();
                            quiet(&mut g);
                            d
                        })
                        .max()
                        .unwrap_or_default();
                    tap.push((most, at));
                }
            }
        }
    }
    table("open a map", load);
    table("another page (diorama and all)", page);
    table("paint again, the page the same", again);
    table("a step", step);
    table("a step in the dark", dark);
    table("a step's picture where nothing moved", stand);
    for map in PLACES {
        stand_on(&mut g, map, 22);
        one_step(&mut g);
        let a = asked(|| one_step(&mut g));
        g.now_ms += 1000;
        g.animate();
        g.now_ms += 1;
        println!("{map}: {a} times to the heap for a step, {} for a look", asked(|| { g.animate(); }));
    }
    table("animate, each look, standing about", idle);
    table("find the way, worst tap of a page", tap);

    // What lies over the map, and the pages of the book.
    g.save.settings.folded = false;
    g.forced = Some((12, Weather::Clear));
    g.debug_go("ilv_city", "A");
    quiet(&mut g);
    g.paint();
    let mut other = Vec::new();
    for t in 0..5 {
        g.debug_menu(t);
        other.push((time(|| g.paint()), format!("menu {t}")));
    }
    let shops: Vec<String> = g.db.shops.keys().take(6).cloned().collect();
    for s in shops {
        g.debug_shop(&s);
        other.push((time(|| g.paint()), format!("shop {s}")));
    }
    g.say("ilv_osric", "It is a long way there, and the road is bad after rain. You would do well to take somebody along who has walked it before, and to be off it by night. I would go myself, were it not for the knee.");
    other.push((time(|| g.paint()), "somebody talks".into()));
    table("a page of the book", other);
    let all: Vec<(String, String)> = g.db.scripts.values().flat_map(|b| b.iter().filter_map(|s| if let Stmt::Say { who, text } = s { Some((who.clone(), text.clone())) } else { None }).collect::<Vec<_>>()).step_by(29).collect();
    let mut said = Vec::new();
    for (who, text) in all {
        // (Once: the second time it is known.)
        let t = Instant::now();
        g.say(&who, &text);
        g.paint();
        said.push((t.elapsed(), text.chars().take(40).collect()));
    }
    table("something is said that was not said before", said);
    let mut fight = Vec::new();
    let foes: Vec<String> = g.db.encounters.values().flat_map(|e| e.groups.iter().map(|x| x.1.join(" "))).step_by(9).collect();
    for f in foes {
        let mons: Vec<String> = f.split(' ').map(|s| s.to_string()).collect();
        fight.push((time(|| {
            g.debug_fight(&mons);
            g.paint();
        }), format!("begin {f}")));
        fight.push((time(|| g.paint()), format!("paint {f}")));
    }
    table("battles", fight);
    quiet(&mut g);
    g.paint();
    let mut show = crate::panel::Show::default();
    show.whole(&g);
    println!("\nlook where nothing changed {:?}", time(|| show.look(&g)));
    for i in 0..700 {
        g.save.heard.push(i * 7919);
        g.save.set(&format!("some.flag.{i}"), 1);
    }
    println!("text of a large save {:?}, {} bytes", time(|| drop(g.save.try_text())), g.save.try_text().map_or(0, |t| t.len()));
}

/// What the game drew since this was asked last, in dots.
fn dots(g: &Game) -> u32 {
    g.drawn_on().iter().map(|r| r.w * r.h).sum()
}

/// The places that are walked for the tests of the work: by day, at night, in rooms, in
/// the dark, and out in the world.
const PLACES: [&str; 8] = ["hlm_village", "ilv_city", "pdw_town", "ilv_hall", "isl_merrow", "gld_cairn_1", "qas_stacks_2", "recto"];

/// One step to a tile beside, as `field_input` takes it, on a page that is shown.
fn one_step(g: &mut Game) {
    let me = g.pos();
    let to = [(1, 0), (-1, 0), (0, 1), (0, -1)].map(|d| (me.0 + d.0, me.1 + d.1)).into_iter().find(|p| g.on_page(p.0, p.1) && g.can_walk(p.0, p.1)).unwrap_or(me);
    g.slides.insert(None, (me, g.now_ms, 160));
    (g.save.x, g.save.y) = to;
    g.dirty = Dirty::None;
    g.paint_step();
}

/// Stand on a page of this map where one can take a step.
fn stand_on(g: &mut Game, map: &str, hour: i32) {
    g.forced = Some((hour, Weather::Clear));
    g.load_map(map);
    let (w, h) = (g.map.w, g.map.h);
    let free = |g: &Game, x: i32, y: i32| g.can_walk(x, y) && g.can_walk(x + 1, y);
    let (x, y) = (0..h).flat_map(|y| (0..w).map(move |x| (x, y))).filter(|p| free(g, p.0, p.1) && (2..PAGE_W - 3).contains(&(p.0 % PAGE_W))).min_by_key(|p| (p.0 - w / 2).abs() + (p.1 - h / 2).abs()).unwrap();
    g.debug_look(map, x, y);
    quiet(g);
    g.now_ms += 60_000;
    g.paint();
    g.drawn_on();
}

/// A step looks nothing up anew and draws the one who walks; in the dark the light too,
/// but nothing outside of it.
#[test]
fn a_step_is_little_work() {
    let mut g = game(None);
    for map in PLACES {
        for hour in [12, 22] {
            stand_on(&mut g, map, hour);
            one_step(&mut g);
            g.now_ms += 1000;
            g.animate();
            dots(&g);
            let (land, made, text) = (g.land.1.rows_at(), g.made.borrow().worked, g.text.worked);
            let heap = asked(|| one_step(&mut g));
            let n = dots(&g);
            let most = if g.map.dark > 0 { 816 * 760 } else { 60_000 };
            assert!(n <= most, "{map} at {hour}: {n} dots");
            assert_eq!((g.land.1.rows_at(), g.text.worked), (land, text), "{map} at {hour}");
            assert!(g.made.borrow().worked <= made + 4, "{map} at {hour}: {} sprites made", g.made.borrow().worked - made);
            assert!(heap < 1500, "{map} at {hour}: {heap} times to the heap");
        }
    }
}

/// While nothing moves, nothing is drawn and next to nothing is asked of the heap; and the
/// panel is not made to look.
#[test]
fn standing_still_costs_nothing() {
    let mut g = game(None);
    for map in PLACES {
        stand_on(&mut g, map, 12);
        g.asleep = true;
        g.animate();
        dots(&g);
        let heap = asked(|| {
            for _ in 0..10 {
                g.now_ms += 16;
                g.animate();
            }
        });
        assert_eq!(dots(&g), 0, "{map}");
        assert!(heap <= 200, "{map}: {heap} times to the heap");
        g.asleep = false;
    }
}

/// A picture that is painted again sets no text a second time.
#[test]
fn text_is_set_once() {
    let mut g = game(None);
    g.save.party.truncate(4);
    for t in 0..5 {
        g.debug_menu(t);
        g.paint();
        let was = g.text.worked;
        g.paint();
        // (Letters over a grey are not kept.)
        assert!(g.text.worked <= was + 8, "menu {t}: {}", g.text.worked - was);
    }
    g.debug_fight(&["quillboar".into()]);
    g.paint();
    let was = g.text.worked;
    g.paint();
    assert!(g.text.worked <= was + 4, "a battle: {}", g.text.worked - was);
}

/// What goes to the panel is what the game has drawn, though only a part of it is looked at.
#[test]
fn the_panel_misses_nothing() {
    let mut g = game(None);
    g.save.party.truncate(4);
    let mut show = crate::panel::Show::default();
    show.whole(&g);
    let mut n = 5u32;
    let mut any = move |m: i32| {
        n = n.wrapping_mul(1_103_515_245).wrapping_add(12_345);
        (n >> 16) as i32 % m
    };
    for (k, map) in PLACES.into_iter().chain(["vrs_margin_5"]).enumerate() {
        g.save.heal_all(&g.db.clone());
        stand_on(&mut g, map, if k % 2 == 0 { 12 } else { 22 });
        g.upside_down = k % 3 == 2;
        g.paint();
        for i in 0..160 {
            g.now_ms += 16 + any(90) as u64;
            let at = (any(W), any(H));
            match any(12) {
                0 => g.input(Input::Tap(at.0, at.1)),
                1 => {
                    g.press(Some(at));
                    show.look(&g);
                    assert!(show.has_all_of(&g), "{map} {i}: a button goes in");
                    g.press(None);
                }
                2 => {
                    let to = (at.0 + any(40), at.1 + any(40));
                    g.input(Input::Ink(at, to));
                }
                3 => g.input(Input::Stroke(vec![at, (at.0 + 90, at.1), (at.0 + 180, at.1)])),
                4 if any(3) == 0 => g.input(Input::Back),
                _ => g.input(Input::Tick),
            }
            // As `main.rs` does.
            match std::mem::replace(&mut g.dirty, Dirty::None) {
                Dirty::None => {}
                Dirty::Quick => g.paint_step(),
                _ => g.paint(),
            }
            g.animate();
            show.look(&g);
            assert!(show.has_all_of(&g), "{map} {i} in {}", g.mode_name());
        }
        g.quit = false;
    }
}

/// A step in the dark draws only where the lamp shines, or shone: what is seen is what a
/// picture made from nothing shows.
#[test]
fn a_step_in_the_dark_is_the_whole_picture() {
    let mut g = game(None);
    let dark: Vec<(String, i32, i32, i32)> = all_maps(&g).into_iter().filter(|m| m.3 > 0).collect();
    assert!(dark.len() > 10);
    for (map, ..) in dark {
        stand_on(&mut g, &map, 12);
        for _ in 0..4 {
            let to = [(1, 0), (0, 1), (-1, 0)].map(|d| (g.save.x + d.0, g.save.y + d.1)).into_iter().find(|p| g.on_page(p.0, p.1));
            (g.save.x, g.save.y) = to.unwrap_or(g.pos());
            // (As `step` does it: the buttons in the corner are not the lamp's.)
            if g.corner == g.corner_now() { g.paint_step() } else { g.paint() }
        }
        let was = g.canvas.pixels.clone();
        g.stage.dio = Rc::default();
        g.dio_key.clear();
        g.paint();
        assert!(was == g.canvas.pixels, "{map}");
    }
}

/// The ways that are looked for bit by bit are those one finds from the beginning.
#[test]
fn ways_are_the_shortest_ones() {
    fn plain(m: &Map, a: (i32, i32), b: (i32, i32), block: &dyn Fn(i32, i32) -> bool, limit: usize) -> Option<Vec<(i32, i32)>> {
        let mut from = std::collections::HashMap::from([(a, a)]);
        let mut q = VecDeque::from([a]);
        while let Some((x, y)) = q.pop_front() {
            if from.len() > limit {
                return None;
            }
            for n in [(x, y + 1), (x + 1, y), (x - 1, y), (x, y - 1)] {
                if from.contains_key(&n) || !m.inside(n.0, n.1) || n != b && block(n.0, n.1) {
                    continue;
                }
                from.insert(n, (x, y));
                if n == b {
                    let mut out = vec![n];
                    while from[&out[out.len() - 1]] != a {
                        out.push(from[&out[out.len() - 1]]);
                    }
                    out.reverse();
                    return Some(out);
                }
                q.push_back(n);
            }
        }
        None
    }
    let mut g = game(None);
    for map in PLACES {
        stand_on(&mut g, map, 12);
        let block = |x: i32, y: i32| !g.can_walk(x, y);
        let mut ways = world::Ways::new(&g.map, g.pos(), &block);
        for i in 0..60 {
            let to = (hash(i, 3) as i32 % g.map.w, hash(i, 8) as i32 % g.map.h);
            let to = (to.0.abs(), to.1.abs());
            if to == g.pos() || !g.can_walk(to.0, to.1) {
                continue;
            }
            for limit in [900, 200, 6000] {
                assert_eq!(ways.to(to, limit), plain(&g.map, g.pos(), to, &block, limit), "{map} {to:?} {limit}");
            }
        }
    }
}

/// FNV over anything that is bytes.
fn sum(h: &mut u64, b: &[u8]) {
    for v in b {
        *h = (*h ^ *v as u64).wrapping_mul(0x100_0000_01b3);
    }
}

fn photo(g: &Game, name: String, out: &mut String) {
    let mut h = 0xcbf2_9ce4_8422_2325u64;
    sum(&mut h, &g.canvas.pixels);
    let mut d = 0xcbf2_9ce4_8422_2325u64;
    let o = &g.stage.dio;
    sum(&mut d, &o.px);
    sum(&mut d, &o.tex);
    sum(&mut d, &o.light);
    o.owner.iter().for_each(|v| sum(&mut d, &v.to_le_bytes()));
    o.depth.iter().for_each(|v| sum(&mut d, &v.to_le_bytes()));
    let mut a: Vec<_> = o.area.iter().map(|(k, r)| (*k, r.x, r.y, r.w, r.h)).collect();
    a.sort();
    sum(&mut d, format!("{a:?}").as_bytes());
    let mut hits = 0xcbf2_9ce4_8422_2325u64;
    sum(&mut hits, format!("{:?}", g.hits).as_bytes());
    out.push_str(&format!("{name} {h:016x} {d:016x} {hits:016x}\n"));
}

/// Writes a line for every picture to the file `PICTURES`: every page of every map by day,
/// at night, in the rain and in fog, folded and not, as one walks and as time goes by; all
/// pages of the book, talk, shops and battles. Run it before a change and after it.
#[test]
#[ignore]
fn pictures() {
    let Some(to) = std::env::var_os("PICTURES") else { return };
    let mut out = String::new();
    let mut g = game(None);
    g.save.party.truncate(4);
    g.save.set("taught_fishing", 1);
    for (id, w, h, dark) in all_maps(&g) {
        for (k, (x, y)) in pages(w, h).into_iter().enumerate() {
            let all = [(12, Weather::Clear, false), (22, Weather::Clear, false), (19, Weather::Rain, true), (12, Weather::Fog, false), (5, Weather::Snow, false), (12, Weather::Clear, true)];
            for (n, (hour, weather, folded)) in all.into_iter().enumerate() {
                if n > 1 && (k + n + id.len()) % 4 != 0 {
                    continue;
                }
                g.forced = Some((hour, weather));
                g.save.settings.folded = folded;
                g.save.rng = 77;
                g.rand.set(99);
                g.now_ms = 1_000_000;
                g.debug_look(&id, x, y);
                quiet(&mut g);
                g.dirty = Dirty::None;
                g.paint();
                photo(&g, format!("{id} {x},{y} {n} paint"), &mut out);
                // A walk over the page, whatever is in the way.
                for s in 0..if dark > 0 { 5 } else { 2 } {
                    let (dx, dy) = [(1, 0), (0, 1), (1, 0), (0, -1), (-1, 0)][s];
                    let from = (g.save.x, g.save.y);
                    let to = (from.0 + dx, from.1 + dy);
                    if !g.on_page(to.0, to.1) {
                        continue;
                    }
                    (g.save.x, g.save.y) = to;
                    g.save.dir = facing(dx, dy);
                    g.slides.insert(None, (from, g.now_ms, 160));
                    g.stroll();
                    g.dirty = Dirty::None;
                    g.paint_step();
                    for _ in 0..3 {
                        g.now_ms += 70;
                        g.animate();
                    }
                    photo(&g, format!("{id} {x},{y} {n} step {s}"), &mut out);
                }
                g.now_ms += 9000;
                g.animate();
                photo(&g, format!("{id} {x},{y} {n} later"), &mut out);
            }
        }
    }
    g.save.settings.folded = false;
    g.forced = Some((12, Weather::Clear));
    g.debug_go("ilv_city", "A");
    quiet(&mut g);
    g.paint();
    for (t, tab) in [Tab::Party, Tab::Items, Tab::Journal, Tab::Map, Tab::System].into_iter().enumerate() {
        g.mode = Mode::Menu(Box::new(menu::Menu::at(tab)));
        g.paint();
        photo(&g, format!("menu {t}"), &mut out);
        // And everything on it that can be tapped, once.
        for i in 0..g.hits.len() {
            g.mode = Mode::Menu(Box::new(menu::Menu::at([Tab::Party, Tab::Items, Tab::Journal, Tab::Map, Tab::System][t])));
            g.paint();
            let Some((r, id)) = g.hits.get(i).copied() else { break };
            let was = g.save.clone();
            g.input(Input::Tap(r.x + r.w as i32 / 2, r.y + r.h as i32 / 2));
            g.paint();
            photo(&g, format!("menu {t} tap {id}"), &mut out);
            g.save = was;
            g.press(Some((r.x + 5, r.y + 10)));
            photo(&g, format!("menu {t} pressed {id}"), &mut out);
        }
    }
    quiet(&mut g);
    let shops: Vec<String> = g.db.shops.keys().cloned().collect();
    for s in shops {
        g.debug_shop(&s);
        g.paint();
        photo(&g, format!("shop {s}"), &mut out);
    }
    let said: Vec<(String, String)> = g.db.scripts.values().flat_map(|b| b.iter().filter_map(|s| if let Stmt::Say { who, text } = s { Some((who.clone(), text.clone())) } else { None }).collect::<Vec<_>>()).step_by(13).collect();
    for (i, (who, text)) in said.iter().enumerate() {
        g.say(who, text);
        g.paint();
        photo(&g, format!("said {i}"), &mut out);
        g.now_ms += 100;
        g.animate();
        photo(&g, format!("said {i} later"), &mut out);
    }
    quiet(&mut g);
    let foes: Vec<String> = g.db.encounters.values().flat_map(|e| e.groups.iter().map(|x| x.1.join(" "))).step_by(5).collect();
    for f in foes {
        g.save.rng = 5;
        let mons: Vec<String> = f.split(' ').map(|s| s.to_string()).collect();
        g.debug_fight(&mons);
        g.paint();
        photo(&g, format!("fight {f}"), &mut out);
        for k in 0..12 {
            g.now_ms += 140;
            g.dirty = Dirty::None;
            g.input(if k % 4 == 0 { Input::Forward } else { Input::Tick });
            match std::mem::replace(&mut g.dirty, Dirty::None) {
                Dirty::None => {}
                Dirty::Quick => g.paint_step(),
                _ => g.paint(),
            }
            g.animate();
            photo(&g, format!("fight {f} {k}"), &mut out);
        }
        quiet(&mut g);
    }
    std::fs::write(to, out).unwrap();
}
