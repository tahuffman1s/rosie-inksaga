//! What was once wrong in the tale stays right: people who gave twice, spoke of what was
//! long past, or stood in the way of each other's errands.

use super::tests::{game, tap};
use super::*;

/// Talk to somebody (the first answer each time) and hear all that is said.
fn talk(g: &mut Game, who: &str) -> String {
    let s = g.db.npcs[who].script.clone().unwrap();
    g.run(s);
    let mut heard = String::new();
    for _ in 0..200 {
        g.paint();
        match g.mode_name() {
            "field" => break,
            "say" | "card" => {
                heard += &g.showing();
                heard.push('\n');
                g.input(Input::Forward);
            }
            "choice" => assert!(tap(g, 100)),
            m => panic!("{who}: {m}"),
        }
    }
    assert_eq!(g.mode_name(), "field", "{who} never stops talking");
    heard
}

#[test]
fn a_gift_is_given_once() {
    let mut g = game(None);
    g.save.set("q.ilv_ink", 10);
    let had = g.save.count("ink_vial");
    talk(&mut g, "ilv_corriel");
    let n = g.save.count("ink_vial");
    assert_eq!(n, had + 3);
    talk(&mut g, "ilv_corriel");
    assert_eq!(g.save.count("ink_vial"), n, "Corriel gives ink at every visit");
}

#[test]
fn the_pawnbroker_minds_two_errands_at_once() {
    let mut g = game(None);
    g.save.set("q.cmp_houses", 20);
    g.save.set("q.cmp_notes", 20);
    g.save.gold = 0;
    talk(&mut g, "cmp_pawnbroker");
    assert_eq!(g.save.var("q.cmp_notes"), 30, "no book without paying for the bell first");
    assert!(g.save.count("cmp_book_three") > 0);
}

#[test]
fn corwin_knows_that_isolde_fell() {
    for (stage, wrong) in [(0, "She's alive"), (50, "We'll meet her again")] {
        for fell in [false, true] {
            let mut g = game(None);
            g.save.set("has_writ", 1);
            g.save.set("q.cmp_struck", stage);
            g.save.set("fal_isolde_done", fell as i32);
            let heard = talk(&mut g, "cmp_corwin");
            assert_eq!(heard.contains(wrong), !fell, "{stage} {fell}: {heard}");
        }
    }
}

#[test]
fn a_scene_can_wait_for_an_hour() {
    let mut g = game(None);
    let until = |g: &mut Game, h: i32| {
        let s = crate::script::parse(&[(1, format!("time until {h}").as_str())]).unwrap();
        g.run(s);
        assert_eq!(g.env().hour(), h);
    };
    for h in [7, 23, 0, 12] {
        until(&mut g, h);
    }
    // No day is lost when it is that hour already.
    let shift = g.save.clock_shift;
    until(&mut g, 12);
    assert!((g.save.clock_shift - shift).abs() < 60, "{shift} {}", g.save.clock_shift);
}
