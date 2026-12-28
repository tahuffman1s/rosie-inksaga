//! The engine under a hand that does anything at all: taps, strokes, keys, sleep, saving and
//! loading at random, from many different places in the tale. And the bugs that were found
//! that way, or by reading, each with a test of its own.

use super::sky::Weather;
use super::tests::{game, tap};
use super::*;
use std::cell::RefCell;
use std::collections::{BTreeMap, BTreeSet};

/// Numbers for the hand.
struct Dice(u64);

impl Dice {
    fn next(&mut self, n: usize) -> usize {
        self.0 ^= self.0 << 13;
        self.0 ^= self.0 >> 7;
        self.0 ^= self.0 << 17;
        ((self.0 >> 16) % n.max(1) as u64) as usize
    }
    fn pick<'a, T>(&mut self, v: &'a [T]) -> &'a T {
        &v[self.next(v.len())]
    }
    fn chance(&mut self, percent: usize) -> bool {
        self.next(100) < percent
    }
}

/// What was done last: told when something goes wrong.
struct Story {
    seed: u64,
    did: Vec<String>,
}

impl Drop for Story {
    fn drop(&mut self) {
        if std::thread::panicking() {
            eprintln!("seed {}: ... {}", self.seed, self.did[self.did.len().saturating_sub(25)..].join("; "));
        }
    }
}

thread_local! {
    static WRONG: RefCell<BTreeMap<String, String>> = const { RefCell::new(BTreeMap::new()) };
}

/// Something is not as it should be: noted once of its kind, with where it was seen first.
fn wrong(kind: String, story: &Story) {
    WRONG.with(|w| {
        w.borrow_mut().entry(kind).or_insert_with(|| format!("seed {}: {}", story.seed, story.did[story.did.len().saturating_sub(6)..].join("; ")));
    });
}

/// Every map there is, floors too.
fn maps_of(db: &Db) -> Vec<String> {
    db.maps.keys().chain(db.worlds.keys()).cloned().chain(db.dungeons.values().flat_map(|d| (1..=d.floors).map(move |n| format!("{}_{n}", d.id)))).collect()
}

/// Stand somewhere in the tale, as somebody.
fn anywhere(g: &mut Game, d: &mut Dice) -> String {
    let db = g.db.clone();
    g.new_game();
    g.vm = None;
    g.pending.clear();
    g.toast = None;
    g.path.clear();
    // How far the tale is.
    let mut mains: Vec<&crate::db::Quest> = db.quests.values().filter(|q| q.kind == "main").collect();
    mains.sort_by_key(|q| q.id.clone());
    let at = d.next(mains.len());
    for q in &mains[..at] {
        g.save.set(&format!("q.{}", q.id), 100);
    }
    if let Some(s) = mains.get(at).filter(|q| !q.stages.is_empty()).map(|q| d.pick(&q.stages).0) {
        g.save.set(&format!("q.{}", mains[at].id), s);
    }
    for q in db.quests.values().filter(|q| q.kind != "main" && !q.stages.is_empty()) {
        if d.chance(20) {
            g.save.set(&format!("q.{}", q.id), d.pick(&q.stages).0);
        }
    }
    // (Isolde never walks with them.)
    let ids: Vec<&String> = db.heroes.keys().filter(|h| *h != "isolde").collect();
    for _ in 0..d.next(ids.len() + 1) {
        let id = *d.pick(&ids);
        g.save.join(&db, id);
        g.save.set(&format!("{id}_joined"), 1);
    }
    let level = 1 + d.next(60) as i32;
    for i in 0..g.save.heroes.len() {
        g.save.heroes[i].level = (level + d.next(5) as i32 - 2).clamp(1, 60);
        let def = db.heroes[&g.save.heroes[i].id].clone();
        g.save.heroes[i].learn(&def);
        let s = g.save.heroes[i].stats(&db);
        g.save.heroes[i].hp = if i > 0 && d.chance(15) { 0 } else { 1 + d.next(s[0] as usize) as i32 };
        g.save.heroes[i].mp = d.next(s[1] as usize + 1) as i32;
    }
    let items: Vec<&String> = db.items.keys().collect();
    for _ in 0..d.next(40) {
        let (id, n) = ((*d.pick(&items)).clone(), 1 + d.next(4) as i32);
        g.save.give(&id, n);
    }
    g.save.gold = d.next(3000) as i32;
    for f in super::intro::TAUGHT {
        g.save.set(f, d.chance(70) as i32);
    }
    let s = &mut g.save.settings;
    (s.motion, s.nights, s.weather, s.draw, s.auto_text, s.folded) = (d.chance(80), d.chance(80), d.chance(80), d.chance(70), d.chance(70), d.chance(30));
    (s.foes, s.stride) = (d.next(3) as i32, 1 + d.next(3) as i32);
    g.save.time += d.next(86_400 * 3) as i64;
    g.save.sneak = d.chance(20);
    if d.chance(20) {
        g.save.bounty.insert(super::folk::hold_of("brf").unwrap().0.to_string(), d.next(900) as i32);
    }
    let map = d.pick(&maps_of(&db)).clone();
    g.load_map(&map);
    let open: Vec<(i32, i32)> = (0..g.map.h).flat_map(|y| (0..g.map.w).map(move |x| (x, y))).filter(|p| g.can_walk(p.0, p.1)).collect();
    let p = if open.is_empty() { (g.map.w / 2, g.map.h / 2) } else { *d.pick(&open) };
    g.debug_put(p.0, p.1);
    g.upside_down = g.map.verso && g.save.settings.turn_reader;
    g.mode = Mode::Field;
    format!("{map} at {p:?}, level {level}, party {:?}", g.save.party)
}

/// Begin something at random.
fn something(g: &mut Game, d: &mut Dice) -> String {
    let db = g.db.clone();
    if !g.in_field() || g.vm.is_some() {
        return "no".into();
    }
    match d.next(12) {
        0 => {
            let all: Vec<String> = db.monsters.keys().cloned().collect();
            let mons: Vec<String> = (0..1 + d.next(5)).map(|_| d.pick(&all).clone()).collect();
            g.start_fight(&mons, d.chance(20), d.chance(30), false);
            format!("fight {mons:?}")
        }
        1 => {
            let s = (*d.pick(&db.shops.keys().collect::<Vec<_>>())).clone();
            g.run(Rc::new(vec![Stmt::Shop(s.clone())]));
            format!("shop {s}")
        }
        2 => {
            let s = (*d.pick(&db.gamblers.keys().collect::<Vec<_>>())).clone();
            g.debug_cards(&s);
            format!("cards {s}")
        }
        3 => {
            let k = d.next(5);
            g.debug_menu(k);
            format!("menu {k}")
        }
        4 => {
            let what = *d.pick(&["cooking", "smithing", "enchanting"]);
            g.craft(what);
            format!("craft {what}")
        }
        5 => {
            g.run(Rc::new(vec![Stmt::Inn(d.next(60) as i32)]));
            "inn".into()
        }
        6 => {
            let near: Vec<(i32, i32, &'static str, String)> = g.debug_ents();
            if near.is_empty() {
                return "nobody".into();
            }
            let (x, y, kind, id) = d.pick(&near).clone();
            g.debug_act(x, y, kind);
            format!("act on {kind} {id}")
        }
        7..=9 => {
            let s = (*d.pick(&db.scripts.keys().collect::<Vec<_>>())).clone();
            g.debug_run(&s);
            format!("script {s}")
        }
        10 => {
            g.run(Rc::new(vec![Stmt::Party]));
            "party".into()
        }
        _ => {
            g.debug_maker();
            "maker".into()
        }
    }
}

/// What the device does after each input (`main.rs`).
fn show(g: &mut Game) {
    match std::mem::replace(&mut g.dirty, Dirty::None) {
        Dirty::None => {}
        Dirty::Quick => g.paint_step(),
        _ => g.paint(),
    }
}

fn give(g: &mut Game, i: Input) {
    g.input(i);
    show(g);
}

fn time(g: &mut Game, ms: u64) {
    g.pass(ms);
    g.now_ms += ms;
    if g.wants_tick() {
        give(g, Input::Tick);
    }
    g.animate();
}

fn fine(g: &mut Game, story: &Story) {
    let db = g.db.clone();
    let mode = g.mode_name();
    if g.save.gold < 0 {
        wrong(format!("{mode}: gold {}", g.save.gold), story);
    }
    for (i, n) in &g.save.items {
        if !(1..=99).contains(n) || !db.items.contains_key(i) {
            wrong(format!("{mode}: {n} of {i}"), story);
        }
    }
    for h in &g.save.heroes {
        let s = h.stats(&db);
        if !(0..=s[0]).contains(&h.hp) || !(0..=s[1]).contains(&h.mp) {
            wrong(format!("{mode}: {} has {}/{} health, {}/{} ink", h.id, h.hp, s[0], h.mp, s[1]), story);
        }
    }
    let known: BTreeSet<&String> = g.save.party.iter().collect();
    if !g.save.heroes.is_empty() && (known.is_empty() || known.len() != g.save.party.len() || known.len() > 4 || known.iter().any(|p| g.save.hero(p).is_none())) {
        wrong(format!("{mode}: the party is {:?}", g.save.party), story);
    }
    let text = g.save.try_text().expect("the save can be written");
    let back = Save::from_text(&text).expect("the save can be read");
    if back.to_text() != text {
        wrong(format!("{mode}: a save that is not what was saved"), story);
    }
    // What can be tapped is on the screen, and nothing lies over something else.
    for (r, id) in &g.hits {
        if r.x < 0 || r.y < 0 || r.right() > W || r.bottom() > H {
            wrong(format!("{mode}: button {id} leaves the screen: {r:?}"), story);
        }
    }
    let foes = |id: u32| mode == "fight" && (300..310).contains(&id);
    for (i, (a, ia)) in g.hits.iter().enumerate() {
        for (b, ib) in &g.hits[i + 1..] {
            let o = a.intersect(b);
            if o.w > 6 && o.h > 6 && !foes(*ia) && !foes(*ib) {
                wrong(format!("{mode}: buttons {ia} and {ib} overlap by {}x{}", o.w, o.h), story);
            }
        }
    }
}

/// Out of whatever it is, by any button there is. Did that lead to the field, or the title?
fn way_out(g: &mut Game, d: &mut Dice) -> bool {
    for k in 0..1500 {
        if (g.in_field() && g.vm.is_none()) || matches!(g.mode, Mode::Title) {
            return true;
        }
        if g.hits.is_empty() || k % 3 == 1 {
            give(g, Input::Forward);
        }
        if k % 3 == 2 {
            give(g, Input::Back);
        }
        if !g.hits.is_empty() {
            let r = d.pick(&g.hits).0;
            give(g, Input::Tap(r.x + r.w as i32 / 2, r.y + r.h as i32 / 2));
        }
        time(g, 140);
    }
    false
}

fn monkey(seed: u64, scenes: usize, steps: usize, blind: usize) {
    let dir = tempfile::tempdir().unwrap();
    let mut g = game(Some(dir.path().into()));
    // (In that one Isolde walks along, which she never does.)
    for f in std::fs::read_dir(dir.path()).unwrap().flatten() {
        std::fs::remove_file(f.path()).unwrap();
    }
    let mut d = Dice(seed.wrapping_mul(0x9E37_79B9_7F4A_7C15) | 1);
    let mut story = Story { seed, did: Vec::new() };
    let mut modes: BTreeMap<&'static str, usize> = BTreeMap::new();
    let mut cut: BTreeMap<&'static str, BTreeSet<String>> = BTreeMap::new();
    if std::env::var("CUT").is_ok() {
        gfx::cut::SEEN.with(|c| *c.borrow_mut() = Some(BTreeSet::new()));
    }
    for scene in 0..scenes {
        g.blind = d.chance(blind);
        story.did.push(format!("--- scene {scene}: {}", anywhere(&mut g, &mut d)));
        g.dirty = Dirty::Full;
        show(&mut g);
        for step in 0..steps {
            if step % 40 == 0 {
                if !g.in_field() && d.chance(60) && !way_out(&mut g, &mut d) {
                    wrong(format!("no way out of {}: {}", g.mode_name(), g.showing()), &story);
                }
                let s = something(&mut g, &mut d);
                story.did.push(s);
                g.dirty = Dirty::Full;
                show(&mut g);
            }
            *modes.entry(g.mode_name()).or_insert(0) += 1;
            let at = |d: &mut Dice| (d.next(W as usize) as i32, d.next(H as usize) as i32);
            // (Books are soon shut.)
            let shut = match g.mode {
                Mode::Menu(_) => Some(405),
                Mode::Maker(_) => Some(823),
                _ => None,
            };
            if let Some(id) = shut.filter(|_| d.chance(4)) {
                story.did.push(format!("{} shut", g.mode_name()));
                tap(&mut g, id);
                show(&mut g);
            }
            match d.next(100) {
                0..=39 if !g.hits.is_empty() => {
                    let (mut r, mut id) = *d.pick(&g.hits);
                    if g.in_field() && (10..14).contains(&id) {
                        (r, id) = *d.pick(&g.hits);
                    }
                    let p = (r.x + r.w as i32 / 2, r.y + r.h as i32 / 2);
                    story.did.push(format!("{} button {id}", g.mode_name()));
                    g.press(Some(p));
                    g.press(None);
                    give(&mut g, Input::Tap(p.0, p.1));
                }
                0..=59 => {
                    let p = at(&mut d);
                    story.did.push(format!("{} tap {p:?}", g.mode_name()));
                    give(&mut g, Input::Tap(p.0, p.1));
                }
                60..=66 => {
                    let mut p = at(&mut d);
                    let mut s = vec![p];
                    for _ in 0..d.next(24) {
                        let q = (p.0 + d.next(161) as i32 - 80, p.1 + d.next(161) as i32 - 80);
                        g.input(Input::Ink(p, q));
                        s.push(q);
                        p = q;
                    }
                    story.did.push(format!("{} stroke of {}", g.mode_name(), s.len()));
                    give(&mut g, Input::Stroke(s));
                }
                67..=69 => {
                    let n = d.next(101) as i32;
                    story.did.push(format!("{} trace {n}", g.mode_name()));
                    g.debug_trace(n);
                    show(&mut g);
                }
                70..=75 => {
                    story.did.push(format!("{} forward", g.mode_name()));
                    give(&mut g, Input::Forward);
                }
                76..=79 => {
                    story.did.push(format!("{} back", g.mode_name()));
                    give(&mut g, Input::Back);
                }
                80 => {
                    story.did.push(format!("{} flipped", g.mode_name()));
                    give(&mut g, Input::Flipped);
                }
                81 => {
                    story.did.push(format!("{} saved and opened again", g.mode_name()));
                    g.write_save();
                    if d.chance(30) {
                        g.now_unix += 5 * 3600;
                    }
                    if !matches!(g.mode, Mode::Title) {
                        g.load_save();
                    }
                    g.dirty = Dirty::Full;
                    show(&mut g);
                }
                82 => {
                    g.asleep = true;
                    time(&mut g, 700);
                    g.asleep = false;
                    // As after sleep.
                    g.paint();
                }
                83 => {
                    g.notice("Battery low. Game saved.");
                    show(&mut g);
                }
                84 => {
                    g.forced = [None, Some((23, Weather::Rain)), Some((12, Weather::Snow))][d.next(3)];
                }
                _ => {
                    let ms = [16, 140, 140, 300, 2000][d.next(5)];
                    story.did.push(format!("{} {ms} ms", g.mode_name()));
                    for _ in 0..1 + d.next(12) {
                        time(&mut g, ms);
                    }
                }
            }
            gfx::cut::SEEN.with(|c| {
                if let Some(c) = &mut *c.borrow_mut() {
                    cut.entry(g.mode_name()).or_default().append(c);
                }
            });
            if g.quit {
                g.quit = false;
            }
            if d.chance(12) {
                // What can be tapped is what would be painted now.
                let was = g.hits.clone();
                let quiet = g.dirty == Dirty::None;
                g.paint();
                if quiet && was != g.hits {
                    let odd: Vec<_> = was.iter().filter(|h| !g.hits.contains(h)).chain(g.hits.iter().filter(|h| !was.contains(h))).map(|h| h.1).collect();
                    wrong(format!("{}: buttons as they were before: {odd:?}", g.mode_name()), &story);
                }
            }
            if d.chance(25) {
                fine(&mut g, &story);
            }
            if matches!(g.mode, Mode::Title | Mode::GameOver | Mode::Ending { .. }) && d.chance(30) {
                break;
            }
        }
        let was = g.mode_name();
        if !way_out(&mut g, &mut d) {
            wrong(format!("no way out of {was} (in {}: {})", g.mode_name(), g.showing()), &story);
        }
    }
    println!("seed {seed}: {modes:?}");
    if !cut.is_empty() {
        println!("cut off: {cut:#?}");
    }
}

fn told() {
    let all = WRONG.with(|w| w.borrow_mut().split_off(""));
    for (what, first) in &all {
        println!("{what}\n      {first}");
    }
    assert!(all.is_empty(), "{} things are wrong", all.len());
}

/// A little of it, always the same (`SEED=n` for another).
#[test]
fn a_hand_that_does_anything() {
    let seed = std::env::var("SEED").ok().and_then(|s| s.parse().ok()).unwrap_or(1);
    monkey(seed, 14, 130, 80);
    told();
}

/// Much of it: `SEEDS=100..140 cargo test --lib for_hours -- --ignored --nocapture`.
#[test]
#[ignore]
fn a_hand_that_does_anything_for_hours() {
    let seeds = std::env::var("SEEDS").unwrap_or("1..20".into());
    let (a, b) = seeds.split_once("..").unwrap();
    for seed in a.parse().unwrap()..b.parse().unwrap() {
        monkey(seed, 30, 240, 60);
    }
    told();
}


// ------------------------------------------------------------ bugs that were

fn quiet(dir: &tempfile::TempDir) -> Game {
    let mut g = game(Some(dir.path().into()));
    g.save.party = vec!["wren".into()];
    let db = g.db.clone();
    g.save.heal_all(&db);
    g.write_save();
    g
}

fn on_disk(g: &Game) -> Save {
    g.read_slot(g.slot).expect("a save")
}

/// Home or the power key in the middle of a talk: the save is from before it, or what the
/// talk was for would never happen.
#[test]
fn a_talk_that_is_left_begins_again() {
    let dir = tempfile::tempdir().unwrap();
    let mut g = quiet(&dir);
    let db = g.db.clone();
    g.save.gold = 321;
    // A scene that is only there once, on a place one steps onto.
    let (map, e) = maps_of(&db)
        .into_iter()
        .find_map(|map| {
            g.load_map(&map);
            let all: Vec<Ent> = g.map.ents.iter().filter(|e| g.ent_live(e) && matches!(&e.kind, EntKind::Trigger { once: true, .. })).cloned().collect();
            all.into_iter().find_map(|e| {
                (g.vm, g.before, g.mode) = (None, None, Mode::Field);
                let from = [(1, 0), (-1, 0), (0, 1), (0, -1)].into_iter().map(|(a, b)| (e.x + a, e.y + b)).find(|p| g.can_walk(p.0, p.1) && g.can_walk(e.x, e.y))?;
                g.debug_put(from.0, from.1);
                g.step(e.x, e.y);
                (g.mode_name() == "say" && g.map.id == map).then_some((map.clone(), e))
            })
        })
        .expect("such a scene");
    let flag = g.flag_of(&e, 't').trim_end_matches(|c: char| c.is_ascii_digit()).to_string();
    assert_eq!(g.save.var(&flag), 1);
    g.write_save();
    let s = on_disk(&g);
    assert_eq!((s.map.as_str(), s.gold), (map.as_str(), 321), "what was before it is kept");
    assert_eq!(s.var(&flag), 0, "the scene is still to come");
    // What a script itself wants kept is.
    (g.vm, g.before, g.mode) = (None, None, Mode::Field);
    g.run(Rc::new(vec![Stmt::Set("kept".into(), 7), Stmt::Save, Stmt::Set("later".into(), 1), Stmt::Say { who: String::new(), text: "Well.".into() }]));
    g.write_save();
    assert_eq!((on_disk(&g).var("kept"), on_disk(&g).var("later")), (7, 0));
    g.input(Input::Forward);
    assert_eq!(on_disk(&g).var("later"), 1);
    // And so is an ending, which stands in a script.
    g.run(Rc::new(vec![Stmt::Ending(2)]));
    g.write_save();
    assert_eq!(on_disk(&g).ended, 2);
}

/// Beaten, one goes to the title and looks at the saves; the power key there must not write
/// down the party as it lies on the ground.
#[test]
fn nothing_is_saved_from_the_title() {
    let dir = tempfile::tempdir().unwrap();
    let mut g = quiet(&dir);
    g.save.heroes[0].hp = 0;
    g.mode = Mode::GameOver;
    assert!(tap(&mut g, 2));
    assert!(tap(&mut g, 4));
    assert_eq!(g.mode_name(), "slots");
    g.write_save();
    assert!(on_disk(&g).heroes[0].hp > 0);
}

/// Nothing of the game that was played before is left in the one that is opened.
#[test]
fn a_save_is_opened_clean() {
    let dir = tempfile::tempdir().unwrap();
    let mut g = quiet(&dir);
    let at = g.pos();
    // In the dark of a scene, on the other side, on the way over the edge of a page.
    g.blackout = true;
    g.upside_down = true;
    g.onward = Some((1, 0));
    g.goal = Some((3, 3));
    g.camped = true;
    assert!(g.load_save());
    assert!(!g.blackout && !g.upside_down && !g.camped && g.goal.is_none());
    g.input(Input::Tick);
    assert_eq!(g.pos(), at, "nobody walks on by themselves");
    // Saved on the other side, it is opened as it was held.
    let verso = g.db.maps.values().find(|m| m.verso).unwrap().id.clone();
    g.vm = None;
    g.pending.clear();
    g.load_map(&verso);
    g.mode = Mode::Field;
    g.write_save();
    g.upside_down = false;
    assert!(g.load_save());
    assert!(g.upside_down);
    // A new game begins on the Blank.
    g.blackout = true;
    g.path = [(1, 1)].into();
    g.onward = Some((0, 1));
    g.new_game();
    assert!(g.map.w == 0 && !g.upside_down && !g.blackout && g.path.is_empty() && g.onward.is_none());
}

/// The maps of a new version are others: whoever stood where there is a wall now stands
/// beside it, and who was on a map that is gone is somewhere.
#[test]
fn nobody_wakes_up_in_a_wall() {
    let dir = tempfile::tempdir().unwrap();
    let mut g = quiet(&dir);
    let wall = (0..g.map.h).flat_map(|y| (0..g.map.w).map(move |x| (x, y))).find(|p| g.map.tile(p.0, p.1) == 'r' && g.map.tile(p.0, p.1 - 1) == 'r').expect("a roof");
    g.debug_put(wall.0, wall.1);
    g.write_save();
    assert!(g.load_save());
    let (x, y) = g.pos();
    assert!(g.can_walk(x, y), "{:?}", g.pos());
    let out = world::reach(&g.map, (x, y), false).iter().filter(|r| **r).count();
    assert!(out > 40, "and can go somewhere: {out}");
    assert!((x - wall.0).abs() + (y - wall.1).abs() < 9, "near by");
    assert_eq!(g.page, (x.div_euclid(PAGE_W), y.div_euclid(PAGE_H)));
    for (map, x, y) in [("no_such_map", 3, 3), ("hlm_village", -400, 9000)] {
        (g.save.map, g.save.x, g.save.y) = (map.into(), x, y);
        g.write_save();
        assert!(g.load_save());
        assert!(g.map.w > 0 && g.can_walk(g.save.x, g.save.y), "{map}");
    }
}

/// The save that could not be put in its place is still a save.
#[test]
fn a_save_is_found_whatever_is_left_of_it() {
    let dir = tempfile::tempdir().unwrap();
    let mut g = quiet(&dir);
    g.save.gold = 55;
    g.write_save();
    // The power went between putting the old one aside and putting the new one there.
    std::fs::rename(dir.path().join("save.toml"), dir.path().join("save.bak")).unwrap();
    let mut h = Game::new(g.db.clone(), g.sprites.clone(), Some(dir.path().into()));
    assert!(h.has_save() && h.last_slot() == Some(0));
    assert!(tap(&mut h, 1));
    assert_eq!(h.save.gold, 55);
}

/// A full disk: it is said, and the save that is there stays.
#[test]
fn a_save_that_fails_is_told() {
    let dir = tempfile::tempdir().unwrap();
    let mut g = quiet(&dir);
    let was = on_disk(&g).gold;
    g.save.gold = was + 10;
    // (Nothing can be written over a folder.)
    std::fs::create_dir(dir.path().join("save.tmp")).unwrap();
    g.debug_menu(4);
    assert!(tap(&mut g, 500));
    let Mode::Menu(m) = &g.mode else { panic!() };
    assert_ne!(m.note, "Game saved.");
    assert_eq!(on_disk(&g).gold, was);
    g.mode = Mode::Field;
    g.toast = None;
    g.write_save();
    assert!(g.toast.is_some());
}

/// A thing is spent whoever gives the last order, and the last one only once.
#[test]
fn what_is_used_in_a_fight_is_gone() {
    let begin = |tinctures: i32| {
        let mut g = game(None);
        g.save.party = vec!["wren".into(), "corwin".into()];
        let db = g.db.clone();
        g.save.heroes.iter_mut().for_each(|h| h.level = 30);
        g.save.heal_all(&db);
        g.save.items.clear();
        g.save.give("tincture", tinctures);
        g.save.settings.auto_text = false;
        g.debug_fight(&["moss_troll".to_string()]);
        g
    };
    let spell = |g: &Game| {
        let Mode::Fight(f) = &g.mode else { panic!() };
        f.b.heroes[1].skills.iter().position(|(s, _)| g.db.spells.get(s).is_some_and(|s| s.drawn())).map(|i| i as u32)
    };
    // One drinks, the other draws until the time is up.
    let mut g = begin(3);
    g.save.party = vec!["corwin".into(), "wren".into()];
    g.debug_fight(&["moss_troll".to_string()]);
    assert!(tap(&mut g, 342) && tap(&mut g, 350) && tap(&mut g, 320));
    let k = spell(&g).expect("Wren draws");
    assert!(tap(&mut g, 341) && tap(&mut g, 350 + k));
    assert!(matches!(&g.mode, Mode::Fight(f) if f.drawing()) || tap(&mut g, 300) || tap(&mut g, 320));
    for _ in 0..400 {
        if !matches!(&g.mode, Mode::Fight(f) if f.drawing()) {
            break;
        }
        g.now_ms += 140;
        g.input(Input::Tick);
    }
    assert_eq!(g.save.count("tincture"), 2);
    // Both drink; and the same again with one left.
    let mut g = begin(3);
    for _ in 0..2 {
        assert!(tap(&mut g, 342) && tap(&mut g, 350) && tap(&mut g, 320));
    }
    assert_eq!(g.save.count("tincture"), 1);
    while matches!(&g.mode, Mode::Fight(f) if !f.orders()) {
        g.input(Input::Forward);
    }
    g.input(Input::Forward);
    let Mode::Fight(f) = &g.mode else { panic!() };
    assert_eq!(f.told().iter().filter(|t| t.contains("uses")).count(), 1, "{:?}", f.told());
    assert_eq!(g.save.count("tincture"), 0);
}

/// Who runs away was not beaten; and what was stolen before one ran is still in the bag.
#[test]
fn running_away_wins_nothing_and_loses_nothing() {
    let mut g = game(None);
    g.debug_fight(&["blot".to_string(), "blot".to_string()]);
    let Mode::Fight(mut f) = std::mem::replace(&mut g.mode, Mode::Field) else { panic!() };
    f.b.foes[0].hp = 0;
    f.b.foes[1].fled = true;
    f.b.outcome = crate::battle::Outcome::Won;
    super::fight::finish(&mut g, &mut f);
    assert_eq!(g.save.beaten.get("blot"), Some(&1));
    let had = g.save.count("tincture");
    f.b.loot = vec!["tincture".into()];
    f.b.outcome = crate::battle::Outcome::Fled;
    super::fight::finish(&mut g, &mut f);
    assert_eq!(g.save.count("tincture"), had + 1);
}

/// A duel is fought by who was knocked down in the fight before, too.
#[test]
fn a_duel_is_not_lost_before_it_begins() {
    let mut g = game(None);
    g.save.hero_mut("corwin").unwrap().hp = 0;
    let b = crate::battle::Battle::with(&g.db, &g.save, &["isolde_1".to_string()], true, 0, 7, Some("corwin"));
    assert!(b.heroes.len() == 1 && b.heroes[0].alive());
}

/// The page key turns the page of a list, and stops at its end: what is tapped is what is
/// seen there.
#[test]
fn a_list_ends_with_its_last_page() {
    let mut g = game(None);
    let db = g.db.clone();
    g.save.items.clear();
    for i in db.items.values().filter(|i| i.price > 0 && i.kind == "loot").take(12) {
        g.save.give(&i.id, 1);
    }
    let last = |g: &Game| {
        let Mode::Menu(m) = &g.mode else { panic!() };
        m.page
    };
    g.debug_menu(1);
    for _ in 0..5 {
        g.input(Input::Forward);
    }
    assert_eq!(last(&g), 1);
    assert!(tap(&mut g, 450));
    // Quests, monsters, spells.
    for q in db.quests.keys().take(8) {
        g.save.set(&format!("q.{q}"), 1);
    }
    g.debug_menu(2);
    (0..5).for_each(|_| g.input(Input::Forward));
    assert_eq!(last(&g), 1);
    for m in db.monsters.keys().take(20) {
        g.save.seen.insert(m.clone());
    }
    assert!(tap(&mut g, 485));
    (0..5).for_each(|_| g.input(Input::Forward));
    assert_eq!(last(&g), 2);
    assert!(tap(&mut g, 470));
    assert!(matches!(&g.mode, Mode::Menu(m) if m.monster.is_some()));
    // And in a shop: the page that is sold away is not looked at any more.
    let shop = db.shops.keys().next().unwrap().clone();
    g.mode = Mode::Field;
    g.save.items.clear();
    for i in db.items.values().filter(|i| i.price > 1 && i.kind == "loot").take(10) {
        g.save.give(&i.id, 1);
    }
    g.run(Rc::new(vec![Stmt::Shop(shop)]));
    assert!(tap(&mut g, 601));
    (0..4).for_each(|_| g.input(Input::Forward));
    assert!(tap(&mut g, 610), "the tenth is on the second page");
    let gold = g.save.gold;
    assert!(tap(&mut g, 610));
    assert!(g.save.gold > gold && g.save.items.len() == 8);
}

/// Taking off what gives health takes the health with it.
#[test]
fn nobody_has_more_health_than_they_can() {
    let mut g = game(None);
    let db = g.db.clone();
    let it = db.items.values().find(|i| i.stats[0] > 0 && i.kind == "charm").or_else(|| db.items.values().find(|i| i.stats[0] > 0 && i.kind == "armor")).expect("something that gives health").clone();
    if it.kind == "charm" {
        g.save.heroes[0].charms[0] = it.id.clone();
    } else {
        g.save.heroes[0].armor = Some(it.id.clone());
    }
    g.save.heal_all(&db);
    g.debug_menu(0);
    assert!(tap(&mut g, 430) && tap(&mut g, if it.kind == "charm" { 422 } else { 421 }) && tap(&mut g, 449));
    let h = &g.save.heroes[0];
    assert!(h.worn().iter().all(|i| **i != it.id));
    assert!(h.hp <= h.stats(&db)[0], "{} of {}", h.hp, h.stats(&db)[0]);
}

/// What is said over the picture for a moment goes again, whatever is being done.
#[test]
fn a_message_goes_away() {
    for what in ["fight", "menu", "deed", "fish", "blot", "field"] {
        let mut g = game(None);
        match what {
            "fight" => {
                g.save.settings.auto_text = false;
                g.debug_fight(&["blot".to_string()]);
            }
            "menu" => g.debug_menu(1),
            "deed" => {
                let who = (0..g.map.ents.len()).find(|i| g.sheet_of(*i).is_some()).unwrap();
                assert!(g.tapped_person(who));
            }
            "fish" => {
                g.debug_put(32, 11);
                g.go_fishing();
            }
            "blot" => g.debug_cards("drover"),
            _ => {}
        }
        assert_eq!(g.mode_name(), what);
        g.notice("Battery low.");
        show(&mut g);
        assert!(g.stage.lid.is_some());
        for _ in 0..60 {
            time(&mut g, 140);
        }
        assert!(g.toast.is_none() && g.stage.lid.is_none(), "{what}: it still stands there");
    }
}

/// The friends who are not there at the end of the kind ending are friends all the same.
#[test]
fn who_leaves_comes_back_as_they_were() {
    let mut g = game(None);
    let db = g.db.clone();
    let c = g.save.hero_mut("corwin").unwrap();
    (c.level, c.xp) = (47, 9);
    c.charms[0] = "lucky_coin".into();
    g.run(Rc::new(vec![Stmt::Leave("corwin".into())]));
    assert!(g.save.hero("corwin").is_none() && !g.save.party.contains(&"corwin".to_string()));
    let mut again = g.save.begin_again(&db);
    again.join(&db, "wren");
    again.join(&db, "corwin");
    let c = again.hero("corwin").unwrap();
    assert_eq!((c.level, c.charms[0].as_str()), (47, "lucky_coin"));
}

/// The arrow over somebody who strolls goes with them.
#[test]
fn the_arrow_keeps_up() {
    let mut g = game(None);
    let db = g.db.clone();
    g.save.set("q.mq01", 10);
    let (mut seen, me) = (0, g.pos());
    for m in db.maps.values().filter(|m| m.kind == "town") {
        g.load_map(&m.id);
        for q in db.quests.values().filter(|q| !q.stages.is_empty()) {
            g.save.set(&format!("q.{}", q.id), q.stages[0].0);
            g.save.follow = q.id.clone();
            let Some(l) = g.lead().filter(|l| l.here) else { continue };
            let Some(i) = g.map.ents.iter().position(|e| Some((e.x, e.y)) == l.at && matches!(e.kind, EntKind::Npc(_)) && e.nth == 0) else { continue };
            if g.map.ents.iter().filter(|e| e.sym == g.map.ents[i].sym).count() > 1 {
                continue;
            }
            g.map.ents[i].x += 1;
            let now = (g.map.ents[i].x, g.map.ents[i].y);
            assert_eq!(g.lead().unwrap().at, Some(now), "{} in {}", q.id, m.id);
            seen += 1;
        }
    }
    assert!(seen > 0, "{me:?}");
}

/// With everyone there, the last buttons of the party's page are still ones to tap.
#[test]
fn seven_have_room_on_the_page() {
    let mut g = game(None);
    g.save.leave("isolde");
    assert_eq!(g.save.heroes.len(), 7);
    g.debug_menu(0);
    assert!(tap(&mut g, 436));
    g.paint();
    fine(&mut g, &Story { seed: 0, did: Vec::new() });
    told();
    let id = g.save.heroes[6].id.clone();
    let walks = g.save.party.contains(&id);
    assert!(tap(&mut g, 425));
    assert!(g.in_field() || g.save.party.contains(&id) != walks || g.save.party.len() == 4);
    assert_eq!(g.mode_name(), "menu");
}

/// Nothing anybody says, asks or answers is cut off, nor a name on a button.
#[test]
fn all_that_is_said_can_be_read() {
    let mut g = game(None);
    let db = g.db.clone();
    // The longest name there can be.
    g.save.hero_mut("wren").unwrap().name = "Mmmmmmmmmm".into();
    g.blind = true;
    g.new_game();
    g.vm = None;
    g.map = Map::default();
    let mut asked: Vec<Vec<String>> = Vec::new();
    let mut titles: Vec<(String, String)> = Vec::new();
    let mut said: Vec<(String, String)> = Vec::new();
    let scripts = db.scripts.values().cloned().chain(db.npcs.values().filter_map(|n| n.script.clone())).chain(db.chats.values().map(|c| c.script.clone()));
    for b in scripts {
        crate::script::visit(&b, &mut |s| match s {
            Stmt::Choice(o) => asked.push(o.iter().map(|o| o.label.clone()).collect()),
            Stmt::Title(a, b) => titles.push((a.clone(), b.clone())),
            Stmt::Say { who, text } => said.push((who.clone(), text.clone())),
            _ => {}
        });
    }
    gfx::cut::SEEN.with(|c| *c.borrow_mut() = Some(BTreeSet::new()));
    for labels in asked {
        g.hits.clear();
        g.paint_choice(&labels);
        assert!(g.hits.iter().all(|(r, _)| r.h >= 44 && PANEL.contains(r.x, r.bottom() - 1)), "{labels:?}");
    }
    for (a, b) in titles {
        g.mode = Mode::Card { a, b };
        g.paint();
    }
    for (who, text) in said.iter().filter(|s| s.1.len() > 150 || s.0.len() > 24) {
        g.say(who, text);
        let Mode::Say { name, face, pages, .. } = std::mem::replace(&mut g.mode, Mode::Field) else { panic!() };
        for p in &pages {
            g.paint_say(&name, face.as_deref(), p, false);
        }
    }
    let cut = gfx::cut::SEEN.with(|c| c.borrow_mut().take()).unwrap();
    assert!(cut.is_empty(), "{} {cut:#?}", cut.len());
}

/// Why nothing happens (a tent in the middle of a town) is said where it is seen.
#[test]
fn the_bag_answers() {
    let mut g = game(None);
    let db = g.db.clone();
    let tent = db.items.values().find(|i| i.use_.as_ref().is_some_and(|u| u.0 == "tent")).unwrap().id.clone();
    g.save.items.clear();
    g.save.give(&tent, 1);
    g.debug_menu(1);
    let told = |g: &mut Game| {
        g.paint();
        g.canvas.pixels[(1004 * W) as usize..(1062 * W) as usize].iter().enumerate().filter(|(i, p)| (40..W - 40).contains(&(*i as i32 % W)) && **p < 100).count()
    };
    let before = told(&mut g);
    assert!(tap(&mut g, 450));
    assert!(told(&mut g) > before + 200, "it is said");
    assert_eq!(g.save.count(&tent), 1);
}

/// A save of the first version, which knew little of what is saved now, can be played.
#[test]
fn a_save_of_the_first_version_can_be_opened() {
    let dir = tempfile::tempdir().unwrap();
    let old = "steps = 700\nplay_s = 3600\nmap = \"brf_town\"\nx = 8\ny = 11\ndir = 0\ngold = 40\nparty = [\"wren\"]\nrng = 77\n\n[vars]\n\"q.mq00\" = 100\n\"q.mq01\" = 10\n\n[items]\ntincture = 2\n\n[[heroes]]\nid = \"wren\"\nname = \"Wren\"\nlevel = 3\nxp = 5\nhp = 20\nmp = 5\n\n[settings]\nstride = 1\nturn_reader = true\nliving_lamp = true\nauto_text = true\n";
    std::fs::write(dir.path().join("save.toml"), old).unwrap();
    let mut g = game(Some(dir.path().into()));
    assert!(g.load_save());
    assert!(g.save.time > 0 && g.save.settings.stride == 2 && g.save.settings.nights);
    let mut d = Dice(5);
    assert!(way_out(&mut g, &mut d));
    let story = Story { seed: 0, did: Vec::new() };
    g.paint();
    fine(&mut g, &story);
    told();
    let t = g.time();
    (0..100).for_each(|_| g.pass(100));
    assert_eq!(g.time() - t, 600);
    g.write_save();
    assert!(g.load_save());
}

/// Every page of every map, with the panel and without it, by day and by night.
#[test]
#[ignore]
fn every_page_can_be_painted() {
    let mut g = game(None);
    let db = g.db.clone();
    for (k, id) in maps_of(&db).into_iter().enumerate() {
        let (w, h) = g.debug_size(&id);
        for py in 0..(h + PAGE_H - 1) / PAGE_H {
            for px in 0..(w + PAGE_W - 1) / PAGE_W {
                g.save.settings.folded = (k as i32 + px + py) % 3 != 0;
                g.forced = [None, Some((23, Weather::Clear)), Some((5, Weather::Fog)), Some((21, Weather::Snow))][((px + py * 2) as usize + k) % 4];
                let (x, y) = [(0, 0), (PAGE_W - 1, 0), (0, PAGE_H - 1), (PAGE_W - 1, PAGE_H - 1)][((px * 3 + py) as usize + k) % 4];
                g.debug_look(&id, (px * PAGE_W + x).min(w - 1), (py * PAGE_H + y).min(h - 1));
                g.now_ms += 700;
                g.animate();
                for r in [PANEL, TALL] {
                    g.input(Input::Tap(r.x, r.bottom() - 1));
                }
                g.mode = Mode::Field;
                (g.vm, g.before) = (None, None);
            }
        }
    }
}
