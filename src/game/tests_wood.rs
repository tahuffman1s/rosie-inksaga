//! The Thornwald and the Deepholds: what the tale says stands there, and what it says is gone is not.

use super::tests::{game, tap};
use super::*;

fn there(g: &Game, id: &str) -> bool {
    g.map.ents.iter().any(|e| matches!(&e.kind, EntKind::Npc(n) if n == id) && g.seen(e.x, e.y) && g.ent_live(e))
}

fn thing(g: &Game, name: &str) -> bool {
    g.map.ents.iter().any(|e| matches!(&e.kind, EntKind::Thing(t) if t.split(':').next_back() == Some(name)) && g.ent_live(e))
}

type Look = fn(&Game) -> bool;

/// Read on to the end of the script, each time with this answer; when the words come up, look.
fn read(g: &mut Game, answer: u32, see: &[(&str, Look)]) {
    let mut told = 0;
    for _ in 0..4000 {
        g.now_ms += 140;
        g.paint();
        if let Some((words, right)) = see.get(told).filter(|s| g.showing().contains(s.0)) {
            assert!(right(g), "{words}");
            told += 1;
        }
        match g.mode_name() {
            "choice" => {
                let n = (g.choices() as u32).min(answer + 1).max(1);
                assert!(tap(g, 99 + n));
            }
            "field" if g.vm.is_none() && g.pending.is_empty() => break,
            "scene" => g.input(Input::Tick),
            _ => g.input(Input::Forward),
        }
    }
    assert_eq!(told, see.len(), "never told: {:?}", see.get(told).map(|s| s.0));
}

fn begin(party: &[&str], set: &[(&str, i32)]) -> Game {
    let mut g = game(None);
    g.forced = Some((12, sky::Weather::Clear));
    g.save.party = party.iter().map(|s| s.to_string()).collect();
    for (k, v) in set {
        g.save.set(k, *v);
    }
    g
}

#[test]
fn the_warden_steps_out_of_the_trees() {
    let mut g = begin(&["wren", "corwin"], &[("has_writ", 1), ("msw_seen", 1), ("q.mq02", 10)]);
    g.debug_go("msw_hamlet", "14,2");
    g.debug_run("msw_arrow_scene");
    read(&mut g, 0, &[
        ("An arrow flies", |g| thing(g, "arrow") && !there(g, "thw_elowen")),
        ("steps out from between", |g| there(g, "thw_elowen")),
        ("She pulls the arrow out", |g| !thing(g, "arrow")),
        ("Lantern-moths fly up", |g| g.map.id == "thw_greenway" && there(g, "thw_elowen")),
        ("the Bough-City. It is built", |g| g.map.id == "ilv_city" && there(g, "thw_elowen")),
    ]);
    // She waits beside the Reeve's chair, and then goes along.
    g.debug_go("ilv_hall", "7,11");
    assert!(there(&g, "thw_elowen") && there(&g, "ilv_faelar"));
    g.debug_run("ilv_audience");
    read(&mut g, 0, &[("Behind you, you hear", |g| !there(g, "thw_elowen") && g.save.y > 9)]);
    g.debug_go("ilv_wardens", "S");
    assert!(there(&g, "ilv_faelar"));
}

#[test]
fn the_healer_goes_and_the_jars_break() {
    for (answer, smashed) in [(0, true), (1, false)] {
        let mut g = begin(&["wren", "elowen"], &[("q.mq02", 50), ("thw_glade_found", 1)]);
        g.auto_win = true;
        g.debug_go("thw_cottage", "7,8");
        assert!(thing(&g, "in.library.shelf"));
        g.debug_run("thw_cottage_scene");
        read(&mut g, 0, &[
            ("The cottage smells", |g| there(g, "thw_elowen") && there(g, "thw_lacuna_home")),
            ("She is gone. Something", |g| !there(g, "thw_lacuna_home") && !thing(g, "in.library.shelf")),
        ]);
        assert!(!there(&g, "thw_elowen"));
        g.debug_go("thw_larder_3", "26,25");
        g.debug_act(26, 26, "npc");
        read(&mut g, answer, &[("One small jar has rolled", |g| thing(g, "jar") && !there(g, "thw_lacuna"))]);
        assert_eq!((g.save.var("jars_smashed") != 0, g.map.id.as_str()), (smashed, "thw_cottage"));
        assert_eq!(there(&g, "thw_patient_bed"), !smashed);
        g.debug_go("thw_larder_3", "26,25");
        assert_eq!(g.map.tile(23, 25), if smashed { 'z' } else { 'j' });
        // Maelis is in one place at a time.
        for plume in [0, 1] {
            g.save.set("plume_leaf", plume);
            g.debug_go("thw_cottage", "7,8");
            let here = there(&g, "thw_maelis");
            g.debug_go("ilv_ashbough", "Q");
            assert_ne!(here, there(&g, "ilv_maelis_home"));
        }
    }
}

#[test]
fn seven_hammers_sit_and_three_go() {
    let seats = |g: &Game| ["grv_hroda_seat", "grv_thrain_seat", "grv_bryndis_seat", "grv_skaldi", "grv_ulf", "grv_kettil", "grv_dorrin"].iter().filter(|s| there(g, s)).count();
    let mut g = begin(&["wren", "corwin"], &[("grv_arrived", 1), ("brakka_joined", 1), ("q.mq03", 30)]);
    g.debug_go("grv_moot", "7,3");
    assert_eq!(seats(&g), 7);
    g.debug_run("grv_moot_scene");
    read(&mut g, 0, &[("It is. Brakka has come up", |g| there(g, "cdf_brakka")), ("Three votes", |g| !there(g, "grv_hroda_seat"))]);
    assert_eq!((seats(&g), g.save.var("q.mq03")), (4, 40));
    // The seal is on the door, and then it is not, and we have seen who broke it.
    g.debug_go("grv_city", "42,6");
    assert!(thing(&g, "seal") && there(&g, "grv_seal_guard"));
    g.debug_go("grv_moot", "7,3");
    g.debug_run("grv_defy_scene");
    read(&mut g, 0, &[
        ("A little later", |g| g.map.id == "grv_city" && thing(g, "seal") && there(g, "cdf_brakka") && !there(g, "grv_seal_guard")),
        ("It breaks. The noise", |g| !thing(g, "seal")),
    ]);
    assert!(g.save.var("q.mq03") == 60 && !there(&g, "cdf_brakka"));
}

#[test]
fn the_wyrm_sleeps_on_the_plume() {
    for party in [&["wren", "corwin"][..], &["wren", "brakka"]] {
        let mut g = begin(party, &[("q.mq03", 70), ("dph_isolde_met", 1)]);
        g.auto_win = true;
        g.debug_go("dph_forge_3", "29,25");
        g.debug_act(30, 25, "npc");
        read(&mut g, 0, &[
            ("The Wyrm of Brannoch is asleep. Its back", |g| there(g, "dph_wyrm") && thing(g, "plume.stone")),
            ("It comes out of the rock", |g| !thing(g, "plume.stone") && g.save.y == 23),
            ("An eye opens", |g| there(g, "dph_wyrm_awake") && !there(g, "dph_wyrm")),
            ("The eye closes", |g| !there(g, "dph_wyrm_awake") && there(g, "dph_wyrm")),
            ("They salute", |g| there(g, "dph_corwin") && there(g, "dph_isolde_forge")),
        ]);
        assert!(g.save.var("plume_stone") != 0 && g.map.id == "grv_city");
        g.debug_go("dph_forge_3", "29,24");
        assert!(there(&g, "dph_wyrm") && !there(&g, "dph_isolde_forge"));
    }
}

#[test]
fn the_king_opens_his_eyes() {
    let mut g = begin(&["wren", "elowen"], &[("q.mq02", 70), ("jars_smashed", 1), ("thw_root_known", 1)]);
    g.auto_win = true;
    g.debug_go("thw_root_5", "44,26");
    assert!(there(&g, "thw_king_asleep") && !there(&g, "thw_hollow_king"));
    g.debug_act(43, 26, "npc");
    read(&mut g, 0, &[("Slowly, the eyes open", |g| there(g, "thw_hollow_king") && !there(g, "thw_king_asleep") && there(g, "thw_elowen"))]);
    assert!(g.save.var("plume_leaf") != 0);
}

#[test]
fn the_lamps_of_mosswater_are_dark_without_moths() {
    let mut g = begin(&["wren"], &[("msw_seen", 1), ("thw_path_open", 1)]);
    g.forced = Some((22, sky::Weather::Clear));
    g.debug_go("msw_hamlet", "A");
    let lamps: Vec<(i32, i32)> = (0..g.map.w * g.map.h).map(|i| (i % g.map.w, i / g.map.w)).filter(|p| g.map.tile(p.0, p.1) == 'l').collect();
    assert_eq!(lamps.len(), 7);
    assert!(lamps.iter().all(|p| !g.window_lit(p.0, p.1)));
    g.save.set("q.msw_moths", 100);
    assert!(lamps.iter().all(|p| g.window_lit(p.0, p.1)));
}
