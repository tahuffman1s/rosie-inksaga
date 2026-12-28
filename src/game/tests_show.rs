//! Scenes that are played somewhere else, and what stands about in them.

use super::tests::game;
use super::*;
use crate::script::{visit, Block, Stmt};

fn play(g: &mut Game, what: &str) {
    assert!(scene::fits(&what.split(' ').collect::<Vec<_>>()), "{what}");
    g.mode = Mode::Field;
    g.scene(what);
    for _ in 0..200 {
        if g.mode_name() != "scene" {
            return;
        }
        g.now_ms += 140;
        g.input(Input::Tick);
        g.paint();
    }
    panic!("{what} does not end");
}

fn who(g: &Game, id: &str) -> Vec<(i32, i32)> {
    g.map.ents.iter().filter(|e| matches!(&e.kind, EntKind::Npc(n) if n == id) && g.ent_live(e)).map(|e| (e.x, e.y)).collect()
}

/// Read on to the end of the script; every choice gets its `k`-th answer.
fn read(g: &mut Game, k: usize) {
    for _ in 0..3000 {
        match g.mode_name() {
            "say" | "card" => g.input(Input::Forward),
            "choice" => {
                g.paint();
                let (x, y) = g.choice_spot(k % g.choices().max(1));
                g.input(Input::Tap(x, y));
            }
            "inn" | "shop" | "menu" => g.input(Input::Back),
            _ => return,
        }
    }
    panic!("no end at {}", g.map_id());
}

#[test]
fn they_stand_where_they_are_put() {
    let mut g = game(None);
    g.forced = Some((12, sky::Weather::Clear));
    g.debug_go("hlm_village", "K");
    let (x, y) = g.pos();
    play(&mut g, &format!("here gld_bear {},{y}", x + 2));
    assert_eq!(who(&g, "gld_bear"), [(x + 2, y)]);
    play(&mut g, "leap gld_bear @-3");
    let (_, dy) = [(0, 1), (0, -1), (-1, 0), (1, 0)][g.save.dir as usize];
    assert!(dy == 0 || who(&g, "gld_bear") == [(x, y - 3 * dy)]);
    // Two of a kind, on tiles of their own, on the page; and away again.
    play(&mut g, "foes @3 blot blot quillboar");
    let all = [who(&g, "blot"), who(&g, "quillboar")].concat();
    assert_eq!((all.len(), all.iter().collect::<std::collections::BTreeSet<_>>().len()), (3, 3));
    assert!(all.iter().all(|p| g.on_page(p.0, p.1) && crate::db::walkable(g.map.tile(p.0, p.1))));
    g.paint();
    play(&mut g, "foes");
    assert!(who(&g, "blot").is_empty());
    // Down for good.
    g.save.set("down.gld_bear", 1);
    assert!(g.staged_look("gld_bear", &g.sprites.get("mon.bear").unwrap().clone()).is_some());
    // The lamps of a room go out, and it is dark there; and on again.
    g.debug_go("gld_lodge_pdw", "A");
    play(&mut g, "lamps off");
    assert_eq!(g.map.dark, 1);
    play(&mut g, "lamps on");
    assert_eq!(g.map.dark, 0);
}

/// Whoever is taken somewhere in a scene comes back to where they stood, whatever they say.
#[test]
fn one_comes_back_from_a_visit() {
    let jobs: &[(&str, &str, &[(&str, i32)])] = &[
        ("gld_lodge_brf 9,4", "gld_work_brf", &[("q.gld_l01", 100), ("q.gld_l02", 10)]),
        ("gld_lodge_hcl 2,5", "gld_work_hcl", &[("q.gld_l01", 100), ("q.gld_l03", 10)]),
        ("gld_lodge_grv 2,5", "gld_work_grv", &[("q.gld_l01", 100), ("q.gld_l05", 10)]),
        ("gld_lodge_zah 13,4", "gld_work_zah", &[("q.gld_l01", 100), ("q.gld_l06", 10)]),
        ("gld_lodge_psb 9,5", "gld_work_psb", &[("q.gld_l01", 100), ("q.gld_l07", 10)]),
        ("gld_lodge_pdw 13,4", "gld_work_pdw", &[("q.gld_l01", 100), ("q.gld_l08", 10)]),
        ("gld_lodge_lst 2,5", "gld_work_lst", &[("q.gld_l01", 100), ("q.gld_l09", 10)]),
        ("gld_den_hcl 4,3", "gld_jobs_hcl", &[("q.gld_t01", 10)]),
        ("gld_den_hcl 4,3", "gld_jobs_hcl", &[("q.gld_t01", 100), ("q.gld_t02", 10)]),
        ("gld_den_hcl 4,3", "gld_jobs_hcl", &[("q.gld_t01", 100), ("q.gld_t02", 100), ("q.gld_t03", 10)]),
        ("gld_den_hcl 4,3", "gld_jobs_hcl", &[("q.gld_t01", 100), ("q.gld_t02", 100), ("q.gld_t03", 100), ("q.gld_t04", 10)]),
        ("gld_den_hcl 4,3", "gld_jobs_hcl", &[("q.gld_t01", 100), ("q.gld_t02", 100), ("q.gld_t03", 100), ("q.gld_t04", 100), ("q.gld_t08", 100), ("q.gld_t09", 20)]),
        ("gld_den_zah 6,3", "gld_jobs_zah", &[("gld_marginal", 1), ("q.gld_t04", 100), ("q.gld_t05", 10)]),
        ("gld_den_zah 6,3", "gld_jobs_zah", &[("gld_marginal", 1), ("q.gld_t04", 100), ("q.gld_t05", 100), ("q.gld_t06", 10)]),
        ("gld_den_psb 3,4", "gld_jobs_psb", &[("gld_marginal", 1), ("q.gld_t06", 100), ("q.gld_t07", 20)]),
        ("gld_vault_3 <", "gld_vault_boss", &[("q.gld_t07", 10)]),
        ("gld_glasswell_3 <", "gld_glasswell_boss", &[]),
        ("gld_inkmill_3 <", "gld_inkmill_boss", &[]),
        ("gld_cistern_4 <", "gld_spill_fight", &[]),
        ("gld_barrow_4 <", "gld_barrow_king", &[]),
        ("gld_cairn_4 <", "gld_giant_fight", &[]),
        ("gld_study_5 <", "gld_proof_fight", &[]),
        ("gld_holt_3 <", "cmp_holt_scene", &[("q.cmp_arm", 10)]),
        ("gld_holt_3 <", "cmp_fenn_grave", &[("q.cmp_arm", 10)]),
        ("fen_lib_1 <", "fen_lib_s1", &[]),
        ("fen_lib_2 <", "fen_lib_s2", &[]),
        ("fen_lib_3 <", "fen_lib_s3", &[]),
        ("fen_under_1 <", "fen_und_s1", &[]),
        ("fen_under_2 <", "fen_und_s2", &[]),
    ];
    let boards: Vec<(String, String, &[(&str, i32)])> = ["brf", "hcl", "ilv", "grv", "zah", "psb", "pdw", "lst"].iter().map(|t| (format!("gld_lodge_{t} 7,12"), format!("gld_board_{t}"), &[][..])).collect();
    let jobs = jobs.iter().map(|j| (j.0.to_string(), j.1.to_string(), j.2)).chain(boards);
    let mut g = game(None);
    g.auto_win = true;
    for (at, script, vars) in jobs {
        let mut went = false;
        for (k, party) in [["corwin", "saffi", "nib"], ["elowen", "brakka", "mari"], ["corwin", "elowen", "nib"], ["brakka", "saffi", "nib"]].iter().enumerate() {
            let mut fresh = game(None);
            fresh.auto_win = true;
            std::mem::swap(&mut g, &mut fresh);
            let db = g.db.clone();
            for h in party {
                g.save.join(&db, h);
            }
            g.save.gold = 5000;
            let (map, spot) = at.split_once(' ').unwrap();
            g.debug_go(map, spot);
            read(&mut g, 0);
            vars.iter().for_each(|v| g.save.set(v.0, v.1));
            let from = (g.map_id().to_string(), g.pos());
            assert_eq!(from.0, map);
            g.debug_run(&script);
            // (Everything is read, and one looks now and then where one is.)
            for _ in 0..3000 {
                went |= g.map_id() != map;
                match g.mode_name() {
                    "say" | "card" => g.input(Input::Forward),
                    "choice" => read_one(&mut g, k),
                    "inn" | "shop" | "menu" => g.input(Input::Back),
                    _ => break,
                }
            }
            assert_eq!(g.mode_name(), "field", "{script}");
            assert_eq!((g.map_id().to_string(), g.pos()), from, "{script}, answer {k}");
        }
        // (At the boards nothing is said out there: with every fight won it is over at once.)
        assert!(went || script.starts_with("gld_board"), "{script} goes nowhere");
    }
}

fn read_one(g: &mut Game, k: usize) {
    g.paint();
    let (x, y) = g.choice_spot(k % g.choices().max(1));
    g.input(Input::Tap(x, y));
}

/// Where a scene sends or puts somebody on a visit one can stand.
#[test]
fn nobody_is_sent_into_a_wall() {
    let g = game(None);
    let mut wrong = Vec::new();
    let blocks: Vec<(String, &Block)> = g.db.scripts.iter().map(|(k, b)| (k.clone(), b)).chain(g.db.npcs.iter().filter_map(|(k, n)| Some((k.clone(), n.script.as_ref()?)))).collect();
    for (id, b) in blocks {
        let mut on: Option<world::Map> = None;
        visit(b, &mut |s| {
            let Stmt::Scene(w) = s else { return };
            let w: Vec<&str> = w.split(' ').collect();
            match w.as_slice() {
                ["visit", m, _] => on = world::build(&g.db, m),
                ["back"] => on = None,
                ["hero", at] | ["walk" | "put" | "come", _, at] | ["foes", at, ..] => {
                    let Some(((x, y), m)) = at.split_once(',').and_then(|(x, y)| Some((x.parse().ok()?, y.parse().ok()?))).zip(on.as_ref()) else { return };
                    if !m.inside(x, y) || !crate::db::walkable(m.tile(x, y)) {
                        wrong.push(format!("{id}: {} on {}", w.join(" "), m.id));
                    }
                }
                _ => {}
            }
        });
    }
    assert!(wrong.is_empty(), "{}", wrong.join("\n"));
}
