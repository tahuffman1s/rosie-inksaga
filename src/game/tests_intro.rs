//! What is met for the first time: every scene can be read to its end, whatever one
//! answers, and nobody goes without a button for good.

use super::intro::TAUGHT;
use super::tests::{game, tap};
use super::*;

/// Read on to the end; the answers are taken from `picks`, one digit each. Returns what
/// was asked, how many answers there were each time, and all that was shown.
fn read(g: &mut Game, mut picks: usize, percent: i32) -> (Vec<usize>, String) {
    let (mut asked, mut all) = (Vec::new(), String::new());
    for _ in 0..200 {
        g.paint();
        match g.mode_name() {
            "say" => {
                all.push_str(&g.showing());
                all.push('\n');
                g.input(Input::Forward);
            }
            "choice" => {
                let n = g.choices();
                asked.push(n);
                assert!(tap(g, 100 + (picks % 5 % n) as u32));
                picks /= 5;
            }
            "trace" => {
                if percent > 0 {
                    g.debug_trace(percent);
                }
                if g.mode_name() == "trace" {
                    assert!(tap(g, 100));
                }
            }
            "lock" => {
                // A pin is pushed, and set while it is at the top.
                assert!(tap(g, 741));
                let Mode::Lock(l) = &g.mode else { panic!() };
                g.now_ms += l.state().3.expect("it moves").rise + 20;
                assert!(tap(g, 742));
            }
            "field" => return (asked, all),
            // The other small games are the business of others.
            _ => {
                g.mode = Mode::Field;
                g.step_script();
            }
        }
    }
    panic!("does not end: {} {all}", g.mode_name());
}

const SCENES: [&str; 18] = [
    "intro_kindle", "intro_box", "intro_marta_envelope", "intro_silas_box", "intro_fish", "intro_cook", "intro_cook_potboy", "intro_smith", "intro_smith_joan", "intro_board", "intro_board_eggs", "intro_blot", "intro_law", "intro_purse", "intro_sneak", "intro_sneak_nib", "intro_enchant", "intro_enchant_halla",
];

#[test]
fn every_first_time_can_be_read() {
    let mut g = game(None);
    g.blind = true;
    for scene in SCENES {
        for picks in [0, 1, 2, 6, 12] {
            for f in TAUGHT {
                g.save.set(f, 0);
            }
            g.save.set("osric_taken", 1);
            g.save.set("intro_box_open", 0);
            g.debug_run(scene);
            let (_, all) = read(&mut g, picks, 100);
            let boxes = all.lines().count();
            assert!((3..=22).contains(&boxes), "{scene}: {boxes} boxes\n{all}");
        }
    }
}

/// Each thing is shown by two people at least, and each of these scenes does show it.
#[test]
fn everything_has_a_second_chance() {
    let g = game(None);
    for f in TAUGHT {
        let shown = |b: &Block| {
            let mut n = 0;
            crate::script::visit(b, &mut |s| n += matches!(s, Stmt::Set(v, 1) if v == f) as usize);
            n > 0
        };
        let who: Vec<&String> = g.db.scripts.iter().filter(|(_, b)| shown(b)).map(|(id, _)| id).chain(g.db.chats.values().filter(|c| shown(&c.script)).map(|c| &c.id)).collect();
        assert!(who.len() >= 2, "{f}: {who:?}");
    }
}

#[test]
fn osric_minds_how_it_is_drawn() {
    let mut said = Vec::new();
    for percent in [100, 0] {
        let mut g = game(None);
        g.debug_run("intro_kindle");
        let (_, all) = read(&mut g, 0, percent);
        assert_eq!(g.save.var("won"), (percent > 0) as i32);
        assert_eq!(g.save.var("traced") > 80, percent > 0);
        assert!(g.save.skills.contains_key("magic"));
        said.push(all);
    }
    assert!(said[0].contains("without a sound") && said[1].contains("burnt hair"), "{said:?}");
    // The time runs out by itself.
    let mut g = game(None);
    g.debug_run("intro_lamp");
    assert_eq!(g.mode_name(), "trace");
    assert!(g.wants_tick());
    g.now_ms += 60_000;
    g.input(Input::Tick);
    assert_ne!(g.mode_name(), "trace");
    assert_eq!(g.save.var("won"), 0);
    // And who will not draw is not asked to.
    let mut g = game(None);
    g.save.settings.draw = false;
    g.debug_run("intro_lamp");
    assert_ne!(g.mode_name(), "trace");
    assert_eq!(g.save.var("won"), 1);
}

#[test]
fn a_rod_first_and_then_the_fish() {
    let mut g = game(None);
    g.debug_put(32, 11);
    g.save.set("taught_fishing", 0);
    assert!(!g.corner_now().1);
    g.debug_run("intro_fish");
    read(&mut g, 1, 100);
    g.debug_put(32, 11);
    assert!(g.corner_now().1);
    assert!(tap(&mut g, 15));
    assert_eq!(g.mode_name(), "fish");
}

/// Osric's box: the wire opens it, Marta gets her money, and he is through with it.
#[test]
fn the_box_and_the_debt() {
    let mut g = game(None);
    g.save.set("osric_taken", 1);
    g.debug_run("intro_box");
    read(&mut g, 0, 100);
    assert!(g.save.var("taught_locks") == 1 && g.save.count("intro_envelope") == 1 && g.save.count("lockpick") > 0);
    let marta = g.db.npcs["hlm_marta"].script.clone().unwrap();
    g.run(marta);
    let (_, all) = read(&mut g, 0, 100);
    assert!(all.contains("one can short"), "{all}");
    assert_eq!((g.save.count("intro_envelope"), g.save.count("honey_cake")), (0, 2));
}

#[test]
fn old_saves_get_their_buttons() {
    let dir = tempfile::tempdir().unwrap();
    // (stage of mq01, stage of mq05, a save from before the scenes) and whether all is known.
    for (one, five, old, all) in [(100, 0, true, true), (40, 0, true, false), (100, 0, false, false), (100, 10, false, true)] {
        let mut g = game(Some(dir.path().to_path_buf()));
        for f in TAUGHT {
            g.save.set(f, 0);
        }
        g.save.set("intro_on", !old as i32);
        g.save.set("q.mq01", one);
        g.save.set("q.mq05", five);
        g.write_save();
        assert!(g.load_save());
        for f in TAUGHT {
            assert_eq!(g.save.var(f), all as i32, "{f}: {one} {five} {old}");
        }
    }
}
