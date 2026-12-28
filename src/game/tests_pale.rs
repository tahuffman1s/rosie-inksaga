//! The Pale, the mountain and the endings: what is told is on the screen while it is read.

use super::tests::{game, tap};
use super::*;

fn there(g: &Game, id: &str) -> Option<(i32, i32)> {
    g.map.ents.iter().find(|e| matches!(&e.kind, EntKind::Npc(n) if n == id) && g.ent_live(e)).map(|e| (e.x, e.y))
}
fn shown(g: &Game, sprite: &str) -> usize {
    g.map.ents.iter().filter(|e| matches!(&e.kind, EntKind::Thing(t) if scene::more::prop(t).is_some_and(|p| p.0 == sprite)) && g.ent_live(e)).count()
}

/// Read on, with every fight won and always this answer, and look at each text of `told` when it
/// comes: is the picture right? Everything of `told` has to come.
fn read(g: &mut Game, answer: u32, told: &[(&str, &dyn Fn(&Game) -> bool)]) {
    let mut left: Vec<&str> = told.iter().map(|t| t.0).collect();
    let (mut beats, mut slow) = (0, Vec::new());
    for _ in 0..6000 {
        let now = g.showing();
        for (what, right) in told {
            if now.contains(what) && left.contains(what) {
                assert!(right(g), "{what} ({} {:?})", g.map.id, g.pos());
                left.retain(|l| l != what);
            }
        }
        g.now_ms += 140;
        beats = if g.mode_name() == "scene" { beats + 1 } else { 0 };
        // About four seconds at the most between two texts.
        if beats == 30 {
            slow.push(g.said.2.clone());
        }
        match g.mode_name() {
            "field" if g.vm.is_none() && g.pending.is_empty() => break,
            "ending" => break,
            "scene" => g.input(Input::Tick),
            "fight" => g.debug_won(),
            "trace" => g.debug_trace(100),
            "choice" => assert!(tap(g, 100 + answer) || tap(g, 100)),
            _ => g.input(Input::Forward),
        }
        g.paint();
    }
    assert!(slow.is_empty(), "too long to wait after {slow:?}");
    assert!(left.is_empty(), "never told: {left:?} (now {} {})", g.mode_name(), g.map.id);
}

fn climber(party: &[&str]) -> Game {
    let mut g = game(None);
    g.debug_won();
    let db = g.db.clone();
    for h in ["corwin", "saffi", "elowen", "brakka", "nib", "mari"] {
        g.save.join(&db, h);
        g.save.set(&format!("{h}_joined"), 1);
    }
    g.save.party = std::iter::once("wren").chain(party.iter().copied()).map(|s| s.to_string()).collect();
    for v in ["allies", "met_oblivar", "tom_named", "isolde_spared", "crown_taken", "lst_arrived"] {
        g.save.set(v, if v == "allies" { 5 } else { 1 });
    }
    g
}

/// What the scenes of `scene/more.rs` do, one after the other.
#[test]
fn more_scenes_are_played() {
    let mut g = climber(&["corwin", "saffi", "nib"]);
    g.debug_go("lst_picket", "A");
    let me = g.pos();
    let play = |g: &mut Game, what: &str| {
        assert!(scene::fits(&what.split(' ').collect::<Vec<_>>()), "{what}");
        g.mode = Mode::Field;
        g.scene(what);
        let mut beats = 0;
        while g.mode_name() == "scene" {
            g.now_ms += 140;
            g.input(Input::Tick);
            g.paint();
            beats += 1;
            assert!(beats < 60, "{what} does not end");
        }
        beats
    };
    assert!(play(&mut g, "friends ~-2,0 ~2,1 ~0,2") > 2);
    assert_eq!(there(&g, "party_corwin"), Some((me.0 - 2, me.1)));
    assert!(there(&g, "party_saffi").is_some() && there(&g, "party_nib").is_some());
    play(&mut g, "friends in");
    assert!(there(&g, "party_corwin").is_none() && there(&g, "party_nib").is_none());
    play(&mut g, "come col_l_a 3,5 col_l_b 12,5");
    assert_eq!((there(&g, "col_l_a"), there(&g, "col_l_b")), (Some((3, 5)), Some((12, 5))));
    play(&mut g, "fade col_l_a");
    assert!(there(&g, "col_l_a").is_none() && !g.map.ents.iter().any(|e| matches!(&e.kind, EntKind::Thing(t) if t == "lantern")));
    assert!(play(&mut g, "emerge col_e_whole 8,5") > 6 && there(&g, "col_e_whole") == Some((8, 5)));
    let s = g.sprites.get("char.knight.d").unwrap().clone();
    assert!(g.staged_look("col_e_whole", &s).is_none());
    play(&mut g, "kneel col_e_whole");
    assert!(g.staged_look("col_e_whole", &s).is_some());
    play(&mut g, "rise col_e_whole");
    assert!(g.staged_look("col_e_whole", &s).is_none());
    play(&mut g, "sink col_e_whole");
    assert!(there(&g, "col_e_whole").is_none());
    // One walks through what is put there, and it can be taken away again.
    play(&mut g, "put mon.wyrmling 8,8 2.5 down");
    assert!(shown(&g, "mon.wyrmling") == 1 && g.can_walk(8, 8));
    play(&mut g, "take mon.wyrmling");
    assert_eq!(shown(&g, "mon.wyrmling"), 0);
    assert!(play(&mut g, "lay lst_picket 2,5 6x1 *") > 3 && g.map.tile(7, 5) == '*');
    play(&mut g, "sky rain");
    assert_eq!(g.weather(), sky::Weather::Rain);
    // A white map has its colours where a script has put something, and then everywhere.
    g.debug_go("col_w_hlm", "A");
    assert!(g.white(3, 4) && g.white(-3, 4));
    g.save.tiles.push(("col_w_hlm".into(), 3, 4, 'l'));
    assert!(!g.white(3, 4) && g.white(4, 4));
    assert!(play(&mut g, "colour") > 4 && !g.white(4, 4) && !g.white(20, 4));
    g.debug_go("col_w_hlm", "A");
    assert!(g.white(4, 4), "entered again, it is white");
}

/// The white places: each is seen, and has a way on.
#[test]
fn the_mountain_is_climbed_through_white_places() {
    let mut g = climber(&["corwin", "mari", "brakka"]);
    for n in 1..=10 {
        let (d, f) = match n {
            1..=4 => ("col_a", n),
            5..=8 => ("col_b", n - 4),
            _ => ("col_c", n - 8),
        };
        g.debug_go(&format!("{d}_{f}"), "<");
        read(&mut g, 0, &[]);
        g.debug_run(&format!("col_echo_{n}"));
        read(&mut g, 0, &[]);
        assert!(g.map.id.starts_with("col_w_") && g.white(g.save.x, g.save.y), "{n}: {}", g.map.id);
        assert!(there(&g, "party_corwin").is_none(), "{n}: they have come back");
        let on = g.map.ents.iter().find(|e| e.sym == 'X').map(|e| (e.x, e.y)).expect("a way on");
        // What bars it is done, and then one can walk there.
        for _ in 0..3 {
            let bars: Vec<(EntKind, i32, i32)> = g.map.ents.iter().filter(|e| g.ent_live(e) && (e.x - on.0).abs() + (e.y - on.1).abs() < 7 && matches!(&e.kind, EntKind::Npc(_) | EntKind::Trigger { touch: false, .. })).map(|e| (e.kind.clone(), e.x, e.y)).collect();
            for (k, x, y) in bars {
                match k {
                    EntKind::Npc(id) if there(&g, &id) == Some((x, y)) => g.debug_talk(&id),
                    EntKind::Trigger { script, .. } if g.map.ents.iter().any(|e| (e.x, e.y) == (x, y) && matches!(e.kind, EntKind::Trigger { .. }) && g.ent_live(e)) => {
                        (g.save.x, g.save.y) = (x, y);
                        g.debug_run(&script)
                    }
                    _ => continue,
                }
                read(&mut g, 0, &[]);
            }
        }
        let solid = g.solids();
        let way = world::path(&g.map, g.pos(), on, &|x, y| solid.contains(&(x, y)), 4000);
        assert!(way.is_some(), "{n}: no way on in {} from {:?}", g.map.id, g.pos());
    }
    assert!(g.save.var("col_w10_sat") == 1 && g.map.tile(8, 9) == 'q');
}

/// The Last Page: Vael, Oblivar, and then each of the three endings.
#[test]
fn the_endings_are_seen() {
    let dark = |g: &Game| g.map.tile(2, 0) == '%' && g.map.tile(12, 0) == '%';
    for ending in 0..3u32 {
        let mut g = climber(&["corwin", "mari", "nib"]);
        g.debug_go("col_last_page", "A");
        assert_eq!(g.map.tile(2, 0), 't');
        read(&mut g, 0, &[("huge white page", &|g| g.page.1 == 0 && there(g, "col_vael").is_some()), ("He is very careful", &dark)]);
        assert_eq!(g.page.1, 1, "and back to where the leader is");
        g.debug_put(8, 7);
        g.debug_talk("col_vael");
        read(
            &mut g,
            0,
            &[
                ("caps the pen", &|g| there(g, "party_mari").is_some() && g.pos() == (8, 6)),
                ("nothing left behind him", &|g| g.map.tile(8, 0) == '%'),
                ("The knife has left no mark", &|g| shown(g, "icon.knife") == 1),
                ("It has rolled", &|g| shown(g, "icon.crown") == 1 && there(g, "col_vael").is_none() && there(g, "col_vael_after").is_some()),
                ("It has come up through the page", &|g| there(g, "col_editor") == Some((8, 2)) && shown(g, "icon.crown") == 0),
            ],
        );
        // He is still there, and so is Vael, when the place is entered again.
        g.debug_go("col_last_page", "A");
        read(&mut g, 0, &[]);
        assert!(there(&g, "col_editor").is_some() && there(&g, "col_vael").is_none());
        g.debug_put(8, 4);
        g.debug_talk("col_editor");
        let crown = |g: &Game| shown(g, "icon.crown") > 0 && shown(g, "icon.knife") > 0;
        let colours = |g: &Game| g.map.id == "col_w_hlm" && !g.white(5, 5) && there(g, "col_vael_after").is_some();
        let gone = |g: &Game| ["party_corwin", "party_mari", "party_nib"].iter().all(|p| there(g, p).is_none());
        match ending {
            0 => read(
                &mut g,
                0,
                &[
                    ("It is exactly your size", &crown),
                    ("The two halves are only metal", &|g| shown(g, "icon.crown.broken") == 1 && shown(g, "icon.plume.dusk") == 1 && shown(g, "icon.crown") == 0),
                    ("Where he stood", &|g| there(g, "col_editor").is_none() && shown(g, "tile.thin") == 1),
                    ("getting their colours back", &colours),
                    ("Highcalder, in spring", &|g| g.map.id == "col_ep_well"),
                ],
            ),
            1 => read(
                &mut g,
                1,
                &[
                    ("Please do not", &|g| there(g, "party_corwin").is_some()),
                    ("Who will", &|g| there(g, "party_mari").is_none() && there(g, "party_corwin").is_none()),
                    ("They did not finish", &gone),
                    ("He never climbed the mountain", &|g| there(g, "col_vael_after").is_none()),
                    ("nobody was ever locked up", &|g| there(g, "col_editor").is_none()),
                    ("Hollowmere, in the Tamsin Vale", &|g| g.map.id == "col_ep_hollowmere" && !g.white(5, 5)),
                ],
            ),
            _ => read(
                &mut g,
                2,
                &[
                    ("has turned clear", &|g| g.map.id == "col_clear" && there(g, "party_mari").is_some()),
                    ("He is holding her hand", &|g| there(g, "col_l_liesel") == Some((7, 6))),
                    ("Now they are shouting", &|g| g.map.id == "col_camp1"),
                    ("Somebody they had lost", &|g| there(g, "col_l_a").is_some() && there(g, "col_l_c").is_some()),
                    ("You start with the one", &|g| g.map.id == "col_ep_dusk" && g.lamps_out()),
                    ("is lit in a minute", &|g| !g.lamps_out()),
                ],
            ),
        }
        // And what comes after, to the end.
        match ending {
            0 => (g.debug_put(8, 6), g.debug_run("col_ep1_end")),
            1 => (g.debug_put(26, 8), g.debug_run("col_ep2_end")),
            _ => (g.debug_put(8, 3), g.debug_talk("col_e3_mari")),
        };
        match ending {
            0 => read(&mut g, 0, &[("into a street under a dark sky", &|g| g.map.id == "col_ep_street"), ("getting dark in Highcalder", &|g| there(g, "col_s_osric").is_none())]),
            1 => read(&mut g, 0, &[("lifts her down", &|g| g.pos() == (30, 8) && there(g, "col_e2_vael") == Some((26, 7))), ("have come on by themselves", &|g| g.evening() && there(g, "col_e2_liesel") == Some((24, 8)))]),
            _ => read(&mut g, 0, &[("smell wet stone", &|g| g.weather() == sky::Weather::Rain)]),
        }
        assert_eq!((g.mode_name(), g.ended()), ("ending", Some(ending as i32 + 1)));
        // New Game Plus knows nothing of it.
        let again = g.save.begin_again(&g.db);
        assert!(again.tiles.is_empty() && again.var("col_vael_fallen") == 0 && again.endings.contains(&(ending as i32 + 1)));
    }
}

/// On the way there: the monastery, the ice, the picket, the lamp and the fire.
#[test]
fn the_pale_is_seen() {
    let mut g = climber(&["corwin", "mari", "nib"]);
    g.debug_go("asm_under_2", "<");
    g.debug_run("asm_under_voice");
    read(&mut g, 0, &[("Three hooded monks", &|g| ["a", "b", "c"].iter().all(|x| there(g, &format!("asm_hollow_{x}")).is_some()))]);
    assert!(there(&g, "asm_hollow_a").is_none());
    g.debug_go("asm_under_3", "<");
    g.debug_run("asm_sallow");
    read(&mut g, 0, &[("The last stair ends", &|g| g.map.id == "asm_desk"), ("has gone out", &|g| shown(g, "tile.home.candle") == 0)]);
    assert_eq!(g.save.var("q.mq09"), 50);
    g.debug_go("asm_list", "8,6");
    g.debug_run("asm_origin");
    read(&mut g, 0, &[("A single sheet lies", &|g| shown(g, "icon.page") == 1), ("You have read it", &|g| there(g, "asm_ferrun").is_some())]);
    assert_eq!((shown(&g, "icon.page"), g.save.var("q.mq09")), (0, 60));
    g.debug_go("pal_sentence_5", "<");
    g.debug_run("pal_white_thing");
    read(&mut g, 0, &[("no lid", &|g| shown(g, "mon.great_white_thing") == 1), ("The eye has closed", &|g| shown(g, "mon.great_white_thing") == 0), ("The white has drained", &|g| g.map.tile(8, 2) == '.'), ("ordinary snow", &|g| g.weather() == sky::Weather::Snow)]);
    assert_eq!(g.save.var("q.mq09"), 90);
    // Nobody sits at a fire that is not lit.
    g.debug_go("lst_camp", "A");
    read(&mut g, 0, &[]);
    assert!(there(&g, "lst_cf_corwin").is_none() && g.lamps_out());
    g.debug_talk("lst_tibb");
    read(&mut g, 0, &[("There is a ham", &|g| !g.lamps_out() && ["corwin", "nib", "isolde"].iter().all(|h| there(g, &format!("lst_cf_{h}")).is_some())), ("First light", &|g| g.weather() == sky::Weather::Snow && !g.evening()), ("you can see Mount Colophon", &|g| shown(g, "tile.w.peak") == 1)]);
    assert_eq!(g.save.var("q.mq10"), 10);
    g.save.set("q.asm_ahead", 10);
    for answer in 0..2 {
        g.save.set("q.asm_ahead", 10);
        g.debug_go("lst_town", "22,26");
        g.debug_run("asm_ahead_brask");
        if answer == 0 {
            read(&mut g, 0, &[("Something has stood up", &|g| g.map.id == "lst_picket" && shown(g, "mon.white_thing") == 2 && g.evening())]);
        } else {
            read(&mut g, 1, &[("Something comes to the edge", &|g| shown(g, "mon.white_thing") == 1), ("At dawn it is gone", &|g| shown(g, "mon.white_thing") == 0 && !g.evening())]);
        }
        assert_eq!((g.map.id.as_str(), g.save.var("q.asm_ahead")), ("lst_town", 20));
    }
    g.save.give("pal_ash_wick", 1);
    g.debug_go("lst_lamp", "7,3");
    g.debug_run("lst_lamp_choice");
    read(&mut g, 0, &[("He says it with her", &|g| there(g, "lst_faded_man").is_some() && there(g, "lst_henna").is_some()), ("nobody at it but Henna", &|g| there(g, "lst_faded_man").is_none())]);
    g.debug_go("lst_town", "A");
    assert!(there(&g, "lst_faded_man").is_none());
}
