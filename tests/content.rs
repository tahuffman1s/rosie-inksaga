//! The content holds together, and the tale can be read to its end.

use inksaga::game::{Game, Input};
use inksaga::{check, data, db::Db, gfx::Sprites, solve};
use std::rc::Rc;

fn load() -> (Rc<Db>, Rc<Sprites>, Vec<String>) {
    let files = data::embedded();
    let (db, mut errs) = Db::load(&files);
    let (sprites, serrs) = Sprites::load(&files);
    errs.extend(serrs);
    (Rc::new(db), Rc::new(sprites), errs)
}

#[test]
fn the_checker_finds_no_errors() {
    let (db, sprites, errs) = load();
    let r = check::check(&db, &sprites);
    let errors: Vec<&String> = errs.iter().filter(|e| !e.starts_with("warning")).chain(&r.errors).collect();
    for e in errors.iter().take(60) {
        eprintln!("{e}");
    }
    assert!(errors.is_empty(), "{} errors in the content", errors.len());
    assert!(r.missing_sprites.is_empty(), "sprites named and not drawn: {:?}", r.missing_sprites);
}

#[test]
fn the_tale_can_be_read_to_its_end() {
    let (db, sprites, _) = load();
    let w = solve::walk(db, sprites, 400);
    for (q, s) in &w.quests {
        eprintln!("{s:>4} {q}");
    }
    for q in ["mq00", "mq01", "mq02", "mq03", "mq04", "mq05", "mq06", "mq07", "mq08", "mq09", "mq10"] {
        assert!(w.quests.get(q).is_some_and(|s| *s >= 100), "the walker could not finish {q} (stage {:?}) in {} sweeps", w.quests.get(q), w.sweeps);
    }
    assert!(w.endings.contains(&1) && w.endings.contains(&2), "endings reached: {:?}", w.endings);
    assert!(w.endings.contains(&3), "the third ending (Palimpsest) was not reached: {:?}", w.endings);
    for h in ["corwin", "saffi", "elowen", "brakka", "nib", "mari"] {
        assert!(w.heroes.iter().any(|x| x == h), "{h} never joined");
    }
}

#[test]
fn a_fight_by_hand_and_by_glyph() {
    let (db, sprites, _) = load();
    let dir = tempfile::tempdir().unwrap();
    let mut g = Game::new(db.clone(), sprites, Some(dir.path().to_path_buf()));
    g.new_game();
    for _ in 0..300 {
        g.paint();
        match g.mode_name() {
            "say" | "card" => g.input(Input::Forward),
            "choice" => g.input(Input::Tap(400, 800)),
            "namer" => g.input(Input::Tap(412, 888)),
            _ => break,
        }
    }
    assert_eq!(g.mode_name(), "field", "{}", g.showing());
    for h in &mut g.save.heroes {
        h.level = 5;
    }
    g.save.heal_all(&db);
    g.debug_fight(&["blot".to_string(), "blot".to_string()]);
    g.paint();
    assert_eq!(g.mode_name(), "fight");
    // The symbol of Kindle drawn from memory casts it; then strokes until it is over.
    g.input(Input::Stroke(db.symbols["kindle"].iter().map(|p| (300 + (p.0 * 190.0) as i32, 200 + (p.1 * 190.0) as i32)).collect()));
    assert!(g.save.skills.contains_key("magic"), "a symbol that is known is cast");
    let mut rounds = 0;
    while g.mode_name() == "fight" && rounds < 400 {
        g.paint();
        g.input(Input::Stroke(vec![(200, 300), (320, 360), (460, 430)]));
        g.paint();
        g.input(Input::Forward);
        rounds += 1;
    }
    assert_ne!(g.mode_name(), "fight", "the fight never ended");
    // The picture is the right size, and a save was written and reads back.
    assert_eq!(g.frame().len(), 825 * 1200);
    g.write_save();
    let mut h = Game::new(db, Rc::new(Sprites::default()), Some(dir.path().to_path_buf()));
    assert!(h.load_save());
    assert_eq!(h.save.heroes[0].id, "wren");
}

/// Tapping a thing one cannot stand on (a lamp, a well) walks the company up to it, onto
/// the tile where something happens; and tapping it again from there does that thing.
#[test]
fn a_lamp_can_be_tapped() {
    let (db, sprites, _) = load();
    let mut g = Game::new(db.clone(), sprites, None);
    g.new_game();
    for _ in 0..300 {
        g.paint();
        match g.mode_name() {
            "say" | "card" => g.input(Input::Forward),
            "choice" => g.input(Input::Tap(400, 800)),
            "namer" => g.input(Input::Tap(412, 888)),
            _ => break,
        }
    }
    // Read through whatever a place has to say on arrival.
    fn read_on(g: &mut Game) {
        for _ in 0..200 {
            g.paint();
            match g.mode_name() {
                "say" | "card" => g.input(Input::Forward),
                "choice" => g.input(Input::Tap(400, 800)),
                _ => break,
            }
        }
    }
    // Every town map: a trigger with a solid tile beside it and open ground two steps off.
    let mut tried = 0;
    for map in db.maps.values().filter(|m| m.kind == "town") {
        g.debug_go(&map.id, "0,0");
        read_on(&mut g);
        if g.mode_name() != "field" || g.map_id() != map.id {
            continue;
        }
        let spots: Vec<(i32, i32)> = g.debug_ents().into_iter().filter(|e| e.2 == "trigger").map(|e| (e.0, e.1)).collect();
        for (tx, ty) in spots {
            // A solid tile north of the trigger, and room to stand two tiles south of it.
            let (solid, start) = ((tx, ty - 1), (tx, ty + 2));
            let page = |p: (i32, i32)| (p.0.div_euclid(17), p.1.div_euclid(15));
            let walk = |c: char| matches!(c, '.' | ',' | ':' | '_');
            if !matches!(g.debug_tile(solid.0, solid.1), 'l' | 'w' | '#' | 's') || !walk(g.debug_tile(start.0, start.1)) || !walk(g.debug_tile(tx, ty + 1)) || page(solid) != page(start) {
                continue;
            }
            if g.debug_ents().iter().any(|e| (e.0, e.1) == start || (e.0, e.1) == (tx, ty + 1) || (e.0, e.1) == solid) {
                continue;
            }
            g.debug_go(&map.id, &format!("{},{}", start.0, start.1));
            read_on(&mut g);
            if g.mode_name() != "field" || g.pos() != start {
                continue;
            }
            g.paint();
            let (px, py) = g.spot_of(solid.0, solid.1);
            g.input(Input::Tap(px, py));
            for _ in 0..12 {
                g.input(Input::Tick);
            }
            assert!(g.pos() == (tx, ty) || g.mode_name() != "field" || g.map_id() != map.id, "{}: tapping the thing at {solid:?} from {start:?} left the company at {:?}", map.id, g.pos());
            tried += 1;
            break;
        }
        if tried >= 3 {
            break;
        }
    }
    assert!(tried >= 1, "no town has a trigger in front of a solid thing to try this on");
}

/// What the panel shows is what the game drew, however the party walks about: no figure
/// left where it was, no tile missed because the panel had no room for it.
#[test]
fn the_panel_shows_the_picture_and_nothing_else() {
    use inksaga::game::{Dirty, H, W};
    use inksaga::panel::Show;
    use tusche::{sim::SimPanel, Profile};
    let (db, sprites, _) = load();
    for direct in [false, true] {
        let mut g = Game::new(db.clone(), sprites.clone(), None);
        g.new_game();
        for _ in 0..300 {
            match g.mode_name() {
                "say" | "card" => g.input(Input::Forward),
                "choice" => g.input(Input::Tap(400, 800)),
                "namer" => {
                    g.paint();
                    g.input(Input::Tap(412, 888))
                }
                _ => break,
            }
            g.paint();
        }
        g.debug_go("hlm_village", "K");
        g.paint();
        let mut panel = SimPanel::new(W as usize, H as usize, Profile::default());
        if direct {
            panel = panel.with_direct();
        }
        let mut show = Show::default();
        show.whole(&g);
        assert!(show.flash(panel.at(0)).is_ok());
        g.dirty = Dirty::None;
        let (mut now, mut beat, mut drawn) = (3000u64, 0u64, 0);
        let taps = [(180, 350), (640, 350), (380, 300), (700, 350), (100, 350), (520, 350)];
        // Walk to and fro for eight seconds, looked at sixty times a second; in between a menu.
        for look in 0..500u64 {
            now += 16;
            g.now_ms = now;
            if look % 80 == 0 {
                let (x, y) = taps[(look / 80) as usize % taps.len()];
                g.input(Input::Tap(x, y));
            }
            if look == 200 || look == 230 {
                g.input(Input::Back);
            }
            if g.wants_tick() && now >= beat {
                g.input(Input::Tick);
                beat = now + g.beat_ms();
            }
            match std::mem::replace(&mut g.dirty, Dirty::None) {
                Dirty::None => {}
                Dirty::Quick => g.paint_step(),
                _ => g.paint(),
            }
            drawn += g.animate() as i32;
            show.look(&g);
            show.send(now, panel.at(now), None);
        }
        assert!(drawn > 60, "only {drawn} looks had anything move");
        // It stands: what waited goes, and the dots arrive.
        g.asleep = true;
        for _ in 0..200 {
            now += 16;
            g.now_ms = now;
            g.animate();
            show.look(&g);
            show.send(now, panel.at(now), None);
        }
        assert!(show.at_rest());
        assert!(show.dots.iter().all(|v| *v == 0 || *v == 255), "a grey went to the panel");
        let view = panel.view(now + 5000);
        let wrong = view.iter().zip(&show.dots).filter(|(a, b)| (**a as i32 - **b as i32).abs() > 64).count();
        assert_eq!(wrong, 0, "dots other than the picture (direct {direct})");
        // And a picture painted from nothing is the same as the one that was kept up.
        let kept = g.frame();
        g.paint();
        assert!(kept == g.frame(), "the picture kept up while it moved is not the picture");
    }
}

/// Everyone who can be spoken to has a face, and every face has its moving frames.
#[test]
fn everyone_has_a_face_that_moves() {
    let (db, sprites, _) = load();
    // (A bear or a troll that stands about in a scene has a monster's picture, and says nothing.)
    for n in db.npcs.values().filter(|n| n.sprite.starts_with("char.") || !n.face.is_empty()) {
        assert!(sprites.has(&n.face), "{} has no portrait ({:?}): run tools/art/assign_faces.py", n.id, n.face);
        assert!(sprites.has(&format!("{}.blink", n.face)) || sprites.has(&format!("{}.talk", n.face)) || n.face == "face.oblivar", "{} does not move", n.face);
    }
}

/// The arrow of the main quest: at every stage of every main quest something is known to
/// move it on, and a way there is known from where the game begins.
#[test]
fn the_guide_knows_where_the_main_quests_go() {
    let (db, _, _) = load();
    let g = inksaga::guide::Guide::new(&db);
    let mut lost = Vec::new();
    for q in db.quests.values().filter(|q| q.kind == "main") {
        for (stage, _) in &q.stages {
            let next = g.next(&q.id, *stage);
            let goals: Vec<&str> = next.iter().map(|m| m.map.as_str()).collect();
            if goals.is_empty() || (!goals.contains(&"hlm_village") && g.way_to("hlm_village", &goals).is_none()) {
                lost.push(format!("{} {stage}", q.id));
            }
        }
    }
    // The burning hall of the Library: the scene that begins the stage puts the party there.
    lost.retain(|l| l != "mq04 75");
    assert!(lost.is_empty(), "no way known: {lost:?}");
}

/// Three saves that leave each other alone; and a spoilt one is read from the one before.
#[test]
fn three_saves_and_a_spare() {
    let (db, sprites, _) = load();
    let dir = tempfile::tempdir().unwrap();
    let mut g = Game::new(db.clone(), sprites.clone(), Some(dir.path().to_path_buf()));
    for (slot, gold) in [(0, 10), (2, 30)] {
        g.slot = slot;
        g.new_game();
        // (In the middle of a scene, what is written is the game before it: read on.)
        for k in 0..600 {
            g.paint();
            match g.mode_name() {
                "say" | "card" => g.input(Input::Forward),
                "choice" => {
                    let (x, y) = g.choice_spot(0);
                    g.input(Input::Tap(x, y));
                }
                "namer" => g.input(Input::Tap(412, 888)),
                _ if k < 300 && g.map_id() != "hlm_village" => g.debug_go("hlm_village", "K"),
                _ => break,
            }
        }
        assert_eq!((g.mode_name(), g.map_id()), ("field", "hlm_village"));
        g.save.gold = gold;
        g.write_save();
        g.save.gold += 1;
        g.write_save();
    }
    std::fs::write(dir.path().join("save.toml"), "spoilt").unwrap();
    let mut g = Game::new(db, sprites, Some(dir.path().to_path_buf()));
    g.slot = 2;
    assert!(g.load_save());
    assert_eq!(g.save.gold, 31);
    g.slot = 0;
    assert!(g.load_save());
    assert_eq!(g.save.gold, 10);
    g.slot = 1;
    assert!(!g.load_save());
}

#[test]
fn the_clock_tells_am_and_pm() {
    use inksaga::game::clock;
    assert_eq!([clock(0, 5, false), clock(11, 59, false), clock(12, 0, false), clock(18, 41, false), clock(18, 41, true)], ["12:05 AM", "11:59 AM", "12:00 PM", "6:41 PM", "18:41"]);
}

#[test]
fn every_tile_has_four_sides() {
    use inksaga::game::turn::{turned, Kind, WAYS};
    let (db, sprites, _) = load();
    let mut seen = 0;
    for (theme, t) in &db.themes {
        for (ch, names) in &t.tiles {
            for name in names {
                let s = sprites.get(name).unwrap_or_else(|| panic!("{theme}: no sprite {name}"));
                let four: Vec<_> = WAYS.iter().map(|w| turned(s, *ch, *w)).collect();
                assert!(four.iter().all(|f| (f.w, f.h, f.px.len()) == (s.w, s.h, s.px.len())), "{name}");
                // What stands looks different from the front, the side and the back.
                if inksaga::game::turn::kind(*ch) != Kind::Flat && inksaga::game::turn::kind(*ch) != Kind::Tuft {
                    assert!(four[0].px != four[1].px, "{name} ({ch}) is the same from its side");
                }
                seen += 1;
            }
        }
    }
    assert!(seen > 500, "{seen} tiles");
}
/// Every page of a quarter of the maps, drawn: something is on it, and where the leader
/// stands can be tapped.
fn draw_all_pages(part: usize) {
    let (db, sprites, _) = load();
    let dir = tempfile::tempdir().unwrap();
    let mut g = Game::new(db.clone(), sprites, Some(dir.path().to_path_buf()));
    g.new_game();
    let mut ids: Vec<String> = db.maps.keys().cloned().collect();
    ids.extend(db.dungeons.keys().map(|d| format!("{d}_1")));
    ids.extend(db.worlds.keys().cloned());
    ids.sort();
    let mut pages = 0;
    for id in ids.iter().skip(part).step_by(4) {
        let (w, h) = g.debug_size(id);
        for py in 0..(h + 14) / 15 {
            for px in 0..(w + 16) / 17 {
                g.debug_look(id, px * 17 + 8, py * 15 + 7);
                let dots = g.debug_view();
                assert!(dots, "{id}: nothing is drawn on page {px} {py}");
                pages += 1;
            }
        }
    }
    println!("{pages} pages");
    assert!(pages > 90, "{pages}");
}

#[test]
fn every_page_can_be_drawn_1() {
    draw_all_pages(0);
}

#[test]
fn every_page_can_be_drawn_2() {
    draw_all_pages(1);
}

#[test]
fn every_page_can_be_drawn_3() {
    draw_all_pages(2);
}

#[test]
fn every_page_can_be_drawn_4() {
    draw_all_pages(3);
}

/// The battle on the green, tapped through as fast as one can: it ends with a flash of the
/// panel, and the tale asks for another at once, while words and people go on moving.
/// Nothing may reach the panel while it flashes, no flash while dots are on their way, and in
/// the end it shows the picture. (Else the battle stays on it, black for white.)
#[test]
fn a_flash_is_left_to_finish() {
    use inksaga::game::{Dirty, H, W};
    use inksaga::panel::{Show, Times};
    use tusche::{sim::SimPanel, Frame, Mode, Panel, Profile, Refused, Update};
    struct Strict {
        sim: SimPanel,
        now: u64,
        flash: u64,
        quick: u64,
        flashes: u32,
        broken: Vec<String>,
    }
    impl Panel for Strict {
        fn present(&mut self, frame: &Frame, updates: &[Update]) -> Result<(), Refused> {
            if self.now < self.flash {
                self.broken.push(format!("{} ms before the end of a flash: {:?}", self.flash - self.now, updates[0].mode));
            }
            if updates.iter().any(|u| u.mode == Mode::Flash) {
                if self.now < self.quick {
                    self.broken.push(format!("a flash {} ms too early", self.quick - self.now));
                }
                self.flash = self.now + 1450;
                self.flashes += 1;
            } else {
                self.quick = self.now + 211;
            }
            self.sim.at(self.now).present(frame, updates)
        }
        fn supports(&self, mode: Mode) -> bool {
            self.sim.supports(mode)
        }
    }
    let (db, sprites, _) = load();
    let mut g = Game::new(db.clone(), sprites, None);
    g.new_game();
    g.debug_go("hlm_village", "O");
    g.save.set("q.mq00", 80);
    g.debug_run("hlm_evening");
    let mut panel = Strict { sim: SimPanel::new(W as usize, H as usize, Profile::default()).with_direct(), now: 0, flash: 0, quick: 0, flashes: 0, broken: Vec::new() };
    let (mut show, mut flash, mut beat, mut fought) = (Show::default(), true, 0, false);
    let look = |g: &mut Game, show: &mut Show, flash: &mut bool, panel: &mut Strict, now: u64| {
        g.now_ms = now;
        match std::mem::replace(&mut g.dirty, Dirty::None) {
            Dirty::None => {}
            Dirty::Quick => g.paint_step(),
            d => {
                g.paint();
                *flash |= d == Dirty::Full;
            }
        }
        g.animate();
        show.look(g);
        panel.now = now;
        show.go(now, panel, None, flash, Times::default());
    };
    let mut now = 5000;
    for k in 0..4000u64 {
        now += 16;
        if k % 12 == 0 {
            fought |= g.mode_name() == "fight";
            match g.mode_name() {
                "choice" => g.input(Input::Tap(400, 830)),
                "field" if fought => break,
                _ => g.input(Input::Forward),
            }
        }
        if g.wants_tick() && now >= beat {
            g.input(Input::Tick);
            beat = now + g.beat_ms();
        }
        look(&mut g, &mut show, &mut flash, &mut panel, now);
    }
    assert!(fought && panel.flashes >= 2, "{fought} {}", panel.flashes);
    g.asleep = true;
    for _ in 0..400 {
        now += 16;
        look(&mut g, &mut show, &mut flash, &mut panel, now);
    }
    assert!(panel.broken.is_empty(), "{} of {:#?}", panel.broken.len(), &panel.broken[..panel.broken.len().min(6)]);
    let view = panel.sim.view(now + 5000);
    let wrong = view.iter().zip(&show.dots).filter(|(a, b)| (**a as i32 - **b as i32).abs() > 64).count();
    assert_eq!(wrong, 0, "dots other than the picture");
}
