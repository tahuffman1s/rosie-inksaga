//! The fall of Highcalder and the Verso: what is told there is seen.

use super::tests::{game, tap};
use super::*;
use crate::db::EntKind;

fn here(g: &Game, id: &str) -> Option<(i32, i32)> {
    g.map.ents.iter().find(|e| matches!(&e.kind, EntKind::Npc(n) if n == id) && g.ent_live(e)).map(|e| (e.x, e.y))
}
fn thing(g: &Game, what: &str) -> bool {
    g.map.ents.iter().any(|e| matches!(&e.kind, EntKind::Thing(t) if t == what) && g.ent_live(e))
}

/// Read a scene to its end, and look at the stage when each of these is said.
#[allow(clippy::type_complexity)]
fn read(g: &mut Game, looks: &[(&str, &dyn Fn(&Game) -> bool)]) {
    let mut told = 0;
    let mut waited = 0;
    g.paint();
    for _ in 0..4000 {
        if let Some((what, right)) = looks.get(told) {
            if g.showing().contains(what) {
                assert!(right(g), "{what}");
                told += 1;
            }
        }
        g.now_ms += 140;
        let mode = g.mode_name();
        match mode {
            "choice" => assert!(tap(g, 100)),
            "scene" => g.input(Input::Tick),
            "fight" => g.debug_win(),
            "field" if g.vm.is_none() => break,
            _ => g.input(Input::Forward),
        }
        g.paint();
        // Nobody waits longer than some five seconds for the next words.
        waited = if mode == "scene" { waited + 1 } else { 0 };
        assert!(waited < 38, "so long before {:?}", looks.get(told).map(|l| l.0));
    }
    assert_eq!(told, looks.len(), "never said: {:?}", looks.get(told).map(|l| l.0));
}

/// The orders the scenes of the fall brought with them.
#[test]
fn people_and_things_are_put_on_the_stage() {
    let mut g = game(None);
    g.debug_go("fal_vault", "A");
    let play = |g: &mut Game, what: &str| {
        assert!(scene::fits(&what.split(' ').collect::<Vec<_>>()), "{what}");
        g.mode = Mode::Field;
        g.vm = None;
        g.scene(what);
        let mut beats = 0;
        while g.mode_name() == "scene" {
            g.now_ms += 140;
            g.input(Input::Tick);
            g.paint();
            beats += 1;
            assert!(beats < 100, "{what} does not end");
        }
        beats
    };
    assert_eq!(play(&mut g, "here fal_vael 9,3"), 0);
    assert_eq!(here(&g, "fal_vael"), Some((9, 3)));
    play(&mut g, "here fal_redactor_a near");
    let (a, me) = (here(&g, "fal_redactor_a").unwrap(), g.pos());
    assert!((a.0 - me.0).abs().max((a.1 - me.1).abs()) == 1);
    // Both walk at the same time: as long as the longer way, and not as both.
    let beats = play(&mut g, "troop fal_vael 9,8 hero 8,9");
    assert!((9..=12).contains(&beats), "{beats}");
    assert_eq!((here(&g, "fal_vael"), g.pos()), (Some((9, 8)), (8, 9)));
    play(&mut g, "put stet 8,8");
    assert!(thing(&g, "stet") && g.solid_ent(8, 8));
    play(&mut g, "lift stet");
    assert!(!thing(&g, "stet"));
    // One walks over a circle of chalk.
    assert!(thing(&g, "circle") && !g.solid_ent(9, 7));
    play(&mut g, "hide fal_vael fal_redactor_a hero");
    assert!(here(&g, "fal_vael").is_none() && here(&g, "fal_redactor_a").is_none() && g.unseen());
    play(&mut g, "white hcl_city 1,2 2x2");
    assert_eq!(g.save.tiles.iter().filter(|t| t.0 == "hcl_city" && t.3 == '%').count(), 4);
    for bad in ["put bell", "troop fal_vael", "here fal_vael", "white hcl_city 1,2"] {
        assert!(!scene::fits(&bad.split(' ').collect::<Vec<_>>()), "{bad}");
    }
    assert_eq!(scene::whom(&["troop", "fal_vael", "9,8", "hero", "8,9"]).0, ["fal_vael"]);
}

/// Hesper at the gate, and Isolde on the bridge.
#[test]
fn the_old_bridge_is_seen() {
    let mut g = game(None);
    g.save.set("q.mq07", 60);
    g.debug_go("fal_bridge", "10,7");
    assert!(here(&g, "fal_isolde").is_some());
    g.debug_run("fal_gate_scene");
    read(&mut g, &[
        ("coming down the Keep road", &|g| here(g, "fal_redactor_a").is_some_and(|p| p.0 == 1) && here(g, "fal_rosalind").is_some()),
        ("It is Hesper", &|g| here(g, "fal_hesper") == Some((8, 7))),
        ("but it holds", &|g| thing(g, "stet") && here(g, "fal_redactor_b") == Some((3, 7))),
        ("make room", &|g| here(g, "fal_dele").is_some()),
        ("still stands there without her", &|g| here(g, "fal_hesper").is_none() && thing(g, "stet") && !thing(g, "lantern")),
        ("The gate is gone too", &|g| g.map.tile(4, 7) == '%' && g.map.tile(1, 7) == '%' && !thing(g, "stet") && here(g, "fal_dele").is_none()),
    ]);
    assert_eq!((g.save.var("hesper_erased"), g.save.var("q.mq07")), (1, 70));
    assert!(g.env().hour() >= 21, "it is night");
    g.debug_go("fal_bridge", "24,7");
    g.debug_run("fal_isolde_scene");
    read(&mut g, &[
        ("She is down", &|g| g.staged_look("fal_isolde", &g.sprites.get("char.isolde.d").unwrap().clone()).is_some() && thing(g, "sword")),
        ("does not come up again", &|g| here(g, "fal_isolde").is_none()),
    ]);
    assert_eq!((g.save.var("fal_isolde_done"), g.save.var("q.mq07")), (1, 80));
}

/// The King dies in his room, and one is there to see it.
#[test]
fn the_candle_goes_out() {
    let mut g = game(None);
    g.save.set("q.mq07", 20);
    g.debug_go("fal_vault", "8,9");
    g.debug_run("fal_vault_scene");
    read(&mut g, &[
        ("behind the lectern", &|g| here(g, "fal_vael").is_some() && !g.blackout),
        ("What's that bell", &|g| g.map.id == "fal_kings_chamber" && g.unseen() && !g.lamps_out()),
        ("The candle has gone out", &|g| g.lamps_out() && g.ambient() < 0.5),
        ("does not come with you", &|g| g.map.id == "fal_vault" && !g.unseen() && here(g, "fal_hesper").is_some() && here(g, "fal_redactor_a").is_none()),
        ("She has turned grey", &|g| g.map.id == "fal_struck" && g.map.tile(12, 3) == '%' && here(g, "fal_grey_a").is_some()),
    ]);
    assert_eq!((g.save.var("aldric_dead"), g.save.var("q.mq07")), (1, 40));
}

/// The Crown is taken, and lost again.
#[test]
fn the_crown_is_seen() {
    let mut g = game(None);
    for v in ["mari_joined", "met_oblivar", "hesper_erased"] {
        g.save.set(v, 1);
    }
    g.save.party[1] = "nib".into();
    g.save.set("q.mq08", 90);
    g.debug_go("vrs_binding", "8,18");
    assert!(here(&g, "vrs_warden").is_some() && here(&g, "vrs_oblivar").is_some() && thing(&g, "crown"));
    g.debug_run("vrs_warden_scene");
    read(&mut g, &[("The ring has broken", &|g| here(g, "vrs_warden").is_none() && thing(g, "keys"))]);
    g.debug_go("vrs_binding", "8,6");
    g.debug_run("vrs_crown_scene");
    read(&mut g, &[
        ("A plain grey circlet", &|g| thing(g, "crown") && here(g, "vrs_mari").is_some()),
        ("She lifts the Crown", &|g| !thing(g, "crown")),
        ("as long as a scythe", &|g| here(g, "fal_dele") == Some((8, 9))),
        ("shivers", &|g| here(g, "fal_nib").is_some()),
        ("grinning mask is left", &|g| here(g, "fal_dele").is_none() && thing(g, "grin")),
        ("The air above the stone", &|g| thing(g, "tear")),
        ("The five Plumes are glowing", &|g| here(g, "fal_vael").is_some()),
        ("I've got the ladder", &|g| here(g, "vrs_osric").is_some() && thing(g, "ladder") && here(g, "fal_vael").is_none()),
        ("Up is up again", &|g| g.map.id == "recto"),
    ]);
    assert_eq!((g.save.var("crown_taken"), g.save.var("q.mq08")), (1, 100));
}

/// In Candle Week there is one Highcalder and one King; after the fall the city is open
/// again, white in many places, and every door of it can still be reached.
#[test]
fn there_is_one_highcalder() {
    let mut g = game(None);
    g.save.set("corwin_joined", 1);
    g.save.set("fal_arrived", 1);
    g.debug_go("hcl_city", "A");
    assert_eq!(g.map.id, "hcl_city");
    let doors: Vec<(i32, i32)> = g.map.ents.iter().filter(|e| matches!(e.kind, EntKind::Warp { .. } | EntKind::Npc(_))).map(|e| (e.x, e.y)).collect();
    let near = |g: &Game| {
        let r = crate::world::reach(&g.map, g.pos(), false);
        doors.iter().filter(|(x, y)| [(0, 0), (1, 0), (-1, 0), (0, 1), (0, -1)].iter().any(|d| g.map.inside(x + d.0, y + d.1) && r[((y + d.1) * g.map.w + x + d.0) as usize])).count()
    };
    let before = near(&g);
    for stage in [10, 20] {
        g.save.set("q.mq07", stage);
        g.debug_go("hcl_city", "A");
        read(&mut g, &[]);
        assert_eq!(g.map.id, "fal_bunting");
        g.debug_go("hcl_ath_lobby", "B");
        g.debug_go("hcl_city", "N");
        read(&mut g, &[]);
        assert_eq!(g.map.id, "fal_bunting");
        g.debug_go("hcl_chandler", "12,6");
        read(&mut g, &[]);
        assert_eq!(g.map.id, "fal_chandler");
    }
    for v in ["aldric_dead", "hesper_erased"] {
        g.save.set(v, 1);
    }
    g.save.set("q.mq07", 100);
    g.debug_go("hcl_city", "A");
    read(&mut g, &[("Whole streets behind it are white", &|g| g.map.tile(27, 20) == '%')]);
    assert_eq!((g.map.id.as_str(), near(&g)), ("hcl_city", before));
    g.debug_go("hcl_keep_throne", "B");
    assert!(here(&g, "hcl_aldric").is_none());
}

/// Osric's three lamps are out until somebody lights them.
#[test]
fn the_lamps_of_lamptown_are_out() {
    let mut g = game(None);
    g.save.set("vrs_arrived", 1);
    g.save.set("q.vrs_lamps", 10);
    for (map, at, n) in [("vrs_wellfoot", (15, 6), 1), ("vrs_lamptown", (31, 23), 2), ("vrs_lamptown", (20, 27), 3)] {
        g.debug_go(map, "A");
        assert!(g.map.tile(at.0, at.1) == 'l' && g.lamp_out(at.0, at.1), "{map} {n}");
        g.save.set(&format!("vrs_lamp_{n}"), 1);
        assert!(!g.lamp_out(at.0, at.1));
    }
}
