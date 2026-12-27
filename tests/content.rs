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
    // A caret drawn over the field is Kindle; then strokes until it is over.
    g.input(Input::Stroke(inksaga::glyph::drawn("caret", 300, 200, 120)));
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
