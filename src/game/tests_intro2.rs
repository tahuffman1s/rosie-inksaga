//! Boards, somebody else's courtship, a house, and the first present and evening: each is
//! met through somebody, can be read whatever one answers, and is met again if it was missed.

use super::heart::{HeartDef, CLOSE, KNOWN, LIKES};
use super::tests::{game, tap};
use super::*;

/// Read on to the field, with answer `k` of each choice. Everything that was shown.
fn read(g: &mut Game, k: usize) -> String {
    let mut all = String::new();
    for _ in 0..600 {
        g.paint();
        match g.mode_name() {
            "field" => return all,
            "say" => {
                all.push_str(&g.showing());
                all.push('\n');
                g.input(Input::Forward);
            }
            "choice" => {
                let n = g.choices();
                assert!(tap(g, 100 + (k % n) as u32));
            }
            "scene" => {
                g.now_ms += 140;
                g.input(Input::Tick);
            }
            "trace" => {
                g.debug_trace(100);
                if g.mode_name() == "trace" {
                    assert!(tap(g, 100));
                }
            }
            "blot" => assert!(tap(g, 700)),
            _ => g.input(Input::Back),
        }
    }
    panic!("does not end: {} {all}", g.mode_name());
}

/// A new game, with nothing shown yet and only these two on the road.
fn fresh(party: &[&str]) -> Game {
    let mut g = game(None);
    for f in super::intro::TAUGHT {
        g.save.set(f, 0);
    }
    g.save.party = party.iter().map(|p| p.to_string()).collect();
    g.save.set("corwin_joined", party.contains(&"corwin") as i32);
    g.save.set("intro_law_seen", 1);
    g.forced = Some((11, sky::Weather::Clear));
    g
}

fn at(g: &mut Game, map: &str, x: i32, y: i32) {
    g.vm = None;
    g.pending.clear();
    g.mode = Mode::Field;
    g.debug_go(map, "A");
    read(g, 0);
    g.debug_put(x, y);
}

fn here(g: &Game, who: &str) -> Option<(i32, i32)> {
    g.debug_ents().into_iter().find(|e| e.2 == "npc" && e.3 == who).map(|e| (e.0, e.1))
}

fn lamp(g: &Game) -> bool {
    g.map.ents.iter().any(|e| (e.x, e.y) == (12, 3) && matches!(&e.kind, EntKind::Thing(t) if t == "lampshade") && g.ent_live(e))
}

fn talk(g: &mut Game, who: &str, k: usize) -> String {
    let (x, y) = here(g, who).unwrap_or_else(|| panic!("no {who} on {}", g.map_id()));
    g.debug_act(x, y, "npc");
    read(g, k)
}

fn morning(stage: i32) -> Game {
    let mut g = fresh(&["wren"]);
    g.save.set("q.mq00", stage);
    at(&mut g, "hlm_village", 22, 14);
    g
}

#[test]
fn the_first_board_the_hat_and_the_egg() {
    for k in 0..3 {
        let mut g = morning(60);
        g.debug_act(24, 12, "trigger");
        let said = read(&mut g, k);
        assert!(said.contains("hit his thumb") && said.contains("ask that hen"), "{said}");
        assert_eq!((g.save.var("taught_board"), g.save.var("intro2_hat")), (1, 1));
        // The Reeve's note hangs there, and can be taken down.
        let i = g.notes("hlm_village").iter().position(|n| n.work == "intro2_hat").expect("it hangs there");
        g.board("read");
        assert!(tap(&mut g, 100 + i as u32) && tap(&mut g, 120), "taken");
        g.input(Input::Back);
        read(&mut g, 0);
        assert_eq!(g.save.jobs.len(), 1);
        assert!(!talk(&mut g, "hlm_reeve", 0).contains("My HAT"));
        assert!(talk(&mut g, "intro2_hen", k).contains("egg in it"));
        assert!(here(&g, "intro2_hen").is_none());
        let (gold, said) = (g.save.gold, talk(&mut g, "hlm_reeve", k));
        assert!(said.contains("My HAT") && said.contains("tears his note"), "{said}");
        assert!(g.save.gold > gold && g.save.jobs.is_empty());
        assert!(!g.notes("hlm_village").iter().any(|n| n.work == "intro2_hat"));
    }
}

/// Who finds the hat without having taken the note down is paid as well.
#[test]
fn the_hat_without_the_note() {
    let mut g = morning(60);
    assert!(talk(&mut g, "intro2_hen", 0).contains("does not get up"));
    g.debug_act(22, 12, "trigger");
    read(&mut g, 0);
    talk(&mut g, "intro2_hen", 2);
    let gold = g.save.gold;
    talk(&mut g, "hlm_reeve", 1);
    assert!(g.save.gold > gold && g.save.jobs.is_empty());
}

/// To touch a board is to meet it: before the Reeve has got that far, after the well, and in
/// the two other towns of the first days.
#[test]
fn a_board_that_is_touched_first() {
    for (map, stage, who) in [("hlm_village", 20, "Reeve"), ("hlm_village", 70, "Pip"), ("hlm_village", 100, "Pip"), ("brf_town", 100, "Wenna"), ("hcl_city", 100, "Tansy")] {
        let mut g = fresh(&["wren", "corwin"]);
        g.save.set("q.mq00", stage);
        g.save.set("osric_taken", (stage == 100) as i32);
        g.save.set("hcl_got_in", 1);
        at(&mut g, map, 1, 1);
        let (x, y) = g.board_spot().unwrap();
        g.debug_put(x, y + 1);
        g.interact(x, y);
        assert_ne!(g.mode_name(), "board", "{map}");
        let mut said = String::new();
        while g.mode_name() != "board" {
            assert_ne!(g.mode_name(), "field", "{said}");
            said.push_str(&g.showing());
            match g.mode_name() {
                "scene" => {
                    g.now_ms += 140;
                    g.input(Input::Tick);
                }
                "choice" => assert!(tap(&mut g, 100)),
                _ => g.input(Input::Forward),
            }
        }
        assert!(said.contains(who), "{map} {stage}: {said}");
        read(&mut g, 0);
        assert_eq!(g.save.var("taught_board"), 1);
        g.interact(x, y);
        assert_eq!(g.mode_name(), "board", "and from then on it is a board");
    }
}

#[test]
fn a_cow_a_lampshade_and_tilly() {
    for k in 0..3 {
        let mut g = fresh(&["wren", "corwin"]);
        at(&mut g, "brf_town", 15, 17);
        let said = talk(&mut g, "brf_drover", k);
        assert!(said.contains("talking to a cow") && said.contains("TILY"), "{said}");
        assert_eq!(g.save.var("taught_court"), 1);
        // He goes in when the hero does.
        g.debug_go("brf_inn", "B");
        let said = read(&mut g, k);
        assert!(said.contains("Duchess, will you marry me") && said.contains("DICKON, and TILLY"), "{said}");
        assert!(if k == 0 { said.contains("squeezed in an L") } else { said.contains("Who's Tily") });
        assert!(lamp(&g));
        g.debug_go("brf_inn", "B");
        assert_eq!(read(&mut g, 0), "", "only the once");
        assert!(lamp(&g), "it goes on burning");
        // And it is seen from outside, at night.
        g.forced = Some((22, sky::Weather::Clear));
        at(&mut g, "brf_town", 6, 8);
        g.debug_act(6, 7, "trigger");
        assert!(read(&mut g, 0).contains("lamp in the window"));
    }
}

#[test]
fn who_missed_the_cow_meets_the_crumbs() {
    for k in 0..3 {
        let mut g = fresh(&["wren", "corwin"]);
        g.save.set("hcl_got_in", 1);
        at(&mut g, "hcl_city", 7, 22);
        assert!(talk(&mut g, "intro2_ida", k).contains("lampshade"));
        assert_eq!(g.save.var("taught_court"), 1);
        assert!(talk(&mut g, "intro2_walter", k).contains("GULLSWORTH"));
    }
}

#[test]
fn a_house_is_seen_before_it_is_bought() {
    for k in 0..3 {
        let mut g = fresh(&["wren", "corwin"]);
        g.save.gold = 0;
        at(&mut g, "brf_town", 25, 12);
        g.debug_act(26, 12, "trigger");
        assert!(read(&mut g, 0).contains("OTHER left"));
        assert_eq!(g.map.tile(29, 26), 'm', "the table is in the door");
        g.debug_put(26, 24);
        g.debug_act(26, 25, "trigger");
        let said = read(&mut g, k);
        assert!(said.contains("Three hundred and fifty") && g.save.var("taught_house") == 1, "{said}");
        assert_eq!(said.contains("Berta's chair"), k % 2 == 0, "through the room, if one likes");
        assert_eq!((g.map_id(), g.map.tile(29, 26)), ("brf_town", '+'));
        // Without the money it is not to be had; with it, it is.
        talk(&mut g, "home_len", 0);
        assert_eq!(g.save.var("home_own_brf"), 0);
        g.save.gold = 400;
        assert!(talk(&mut g, "home_len", 0).contains("on his head"));
        assert_eq!((g.save.var("home_own_brf"), g.save.gold), (1, 50));
        for who in ["home_len", "intro2_nan", "intro2_cart_horse"] {
            assert!(here(&g, who).is_none(), "{who}");
        }
        // The first evening.
        g.debug_go("home_brf", "A");
        let said = read(&mut g, k);
        assert_eq!(g.save.count("home_stool_hen"), (k % 2 == 0) as i32, "{said}");
        g.forced = Some((21, sky::Weather::Clear));
        g.debug_go("home_brf", "A");
        read(&mut g, k);
        assert_eq!(g.save.count("home_stool_hen"), 1);
        g.debug_go("home_brf", "A");
        assert_eq!(read(&mut g, 0), "");
    }
}

/// The rooms over the candles have an evening of their own; and Len can be met by night.
#[test]
fn other_ways_to_a_house() {
    let mut g = fresh(&["wren", "corwin"]);
    g.home_do("buy_hcl");
    g.forced = Some((21, sky::Weather::Clear));
    g.debug_go("home_hcl", "A");
    assert!(read(&mut g, 0).contains("MY CHAIR"));
    assert_eq!(g.save.count("home_chair"), 1);
    // A note for who never came that way.
    let mut g = fresh(&["wren", "corwin"]);
    at(&mut g, "brf_town", 5, 12);
    let seen = (0..30).filter(|d| {
        g.save.clock_shift = d * 1440;
        g.notes("brf_town").iter().any(|n| n.work == "intro2_cottage")
    });
    let seen = seen.count();
    assert!((6..=24).contains(&seen), "{seen}");
    // The law has its scene when it had not: not in the middle of Len's.
    g.save.set("intro_law_seen", 0);
    g.debug_run("intro2_len_in");
    assert!(!read(&mut g, 0).contains("grey horse"));
    assert_eq!(g.save.var("intro_law_seen"), 0);
}

#[test]
fn no_room_at_the_hen() {
    for corwin in [false, true] {
        let mut g = fresh(if corwin { &["wren", "corwin"] } else { &["wren"] });
        for k in 0..3 {
            g.save.set("intro2_hen_full", 0);
            at(&mut g, "brf_inn", 7, 5);
            g.debug_run("intro2_hen_full");
            assert!(read(&mut g, k).contains("hundred and fifty"));
        }
        g.debug_run("intro2_hen_full");
        assert_eq!(read(&mut g, 0), "");
    }
}

/// The first present and the first evening come from them, whoever it is, and only once.
#[test]
fn they_begin_it() {
    let g = game(None);
    let all: Vec<Rc<HeartDef>> = g.db.hearts.values().cloned().collect();
    assert_eq!(all.len(), 8);
    for h in &all {
        for k in 0..2 {
            let mut g = fresh(&["wren", "corwin"]);
            g.save.give("apple", 1);
            let labels = |g: &mut Game| {
                g.heart(&format!("{} hub", h.id));
                if g.mode_name() == "field" {
                    g.step_script();
                }
                let Mode::Choice { labels, .. } = &g.mode else { panic!("{}", g.mode_name()) };
                let l = labels.clone();
                (g.mode, g.vm) = (Mode::Field, None);
                l.join("|")
            };
            g.debug_heart(&h.id, KNOWN + 2, 0);
            assert!(!labels(&mut g).contains("got something"), "{}", h.id);
            assert_eq!(g.heart_first_of(&h.id, false).as_deref(), Some("give1"));
            g.debug_run(&format!("hrt_{}_give1", h.id));
            let had = g.save.items.values().sum::<i32>();
            let said = read(&mut g, k);
            assert!((3..=8).contains(&said.lines().count()), "{said}");
            assert!(g.save.items.values().sum::<i32>() >= had, "they gave something");
            assert_eq!(g.save.var("taught_give"), 1);
            assert!(labels(&mut g).contains("got something"));
            // The evening: only where they go in the evening.
            g.debug_heart(&h.id, LIKES, 0);
            assert!(!labels(&mut g).contains("an hour"));
            assert_eq!(g.heart_first_of(&h.id, false), None);
            assert_eq!(g.heart_first_of(&h.id, true).as_deref(), Some("hour1"));
            g.debug_run(&format!("hrt_{}_hour1", h.id));
            read(&mut g, k);
            assert_eq!(g.save.var("taught_hour"), 1);
            assert!(labels(&mut g).contains("an hour"));
            assert_eq!(g.heart_first_of(&h.id, true), None);
        }
        // Who never let it come to that finds the words all the same.
        let mut g = fresh(&["wren"]);
        g.debug_heart(&h.id, CLOSE, 0);
        g.heart(&format!("{} hub", h.id));
        if g.mode_name() == "field" {
            g.step_script();
        }
        let Mode::Choice { labels, .. } = &g.mode else { panic!() };
        assert_eq!(labels.len(), 6, "{labels:?}");
    }
}

/// Speaking to them brings it about.
#[test]
fn a_date_on_the_counter() {
    let mut g = fresh(&["wren", "corwin"]);
    g.save.set("taught_smithing", 1);
    g.save.give("apple", 1);
    g.debug_heart("aldith", KNOWN + 3, 0);
    g.debug_go("brf_smithy", "B");
    read(&mut g, 0);
    assert!(talk(&mut g, "brf_smith", 0).contains("bit. I kept putting it back"));
    assert_eq!(g.save.var("taught_give"), 1);
}

/// A save from before: whoever has friends keeps what they could do.
#[test]
fn old_friends_need_no_showing() {
    let dir = tempfile::tempdir().unwrap();
    for (know, before) in [(KNOWN, true), (2, true), (KNOWN, false)] {
        let mut g = game(Some(dir.path().to_path_buf()));
        for f in super::intro::TAUGHT {
            g.save.set(f, 0);
        }
        g.save.set("intro_on", 1);
        g.save.set("intro2_on", !before as i32);
        g.debug_heart("aldith", know, 0);
        g.write_save();
        assert!(g.load_save());
        for f in ["taught_court", "taught_give", "taught_hour"] {
            assert_eq!(g.save.var(f), (before && know >= KNOWN) as i32, "{f} {know} {before}");
        }
        assert_eq!(g.save.var("intro2_on"), 1);
    }
}

/// Nobody explains: no brackets, no "tap", nothing about how it works.
#[test]
fn nobody_explains() {
    let text = include_str!("../../data/script/intro2.ink");
    for (n, l) in text.lines().enumerate().filter(|l| !l.1.trim_start().starts_with('#')) {
        for w in [" tap ", "button", "you can now", "menu", "\u{2014}", ";"] {
            assert!(!l.to_lowercase().contains(w), "{}: {l}", n + 1);
        }
        assert!(l.len() < 300, "{}: {l}", n + 1);
    }
}
