//! The desert and the coast: what is told there is seen.
use super::tests::game;
use super::*;

/// Is this person, or this picture (`=..`), to be seen at that place now?
fn here(g: &Game, what: &str, at: Option<(i32, i32)>) -> bool {
    g.map.ents.iter().any(|e| {
        let it = match &e.kind {
            EntKind::Npc(n) => n == what,
            EntKind::Thing(t) => prop::shown(t).is_some_and(|s| Some(s.0) == what.strip_prefix('=')),
            _ => false,
        };
        it && g.ent_live(e) && at.is_none_or(|p| p == (e.x, e.y))
    })
}

/// Play what runs to its end; `look` at every box. The longest time (in beats) nobody could read on.
fn play(g: &mut Game, answers: &[usize], look: &mut dyn FnMut(&Game, &str)) -> i32 {
    let (mut picks, mut wait, mut most, mut last) = (answers.iter(), 0, 0, String::new());
    for _ in 0..6000 {
        let now = g.showing();
        if !now.is_empty() {
            look(g, &now);
            last = now;
        }
        wait = if g.mode_name() == "scene" { wait + 1 } else { 0 };
        if wait > 26 {
            println!("{wait} beats on {} after {last}", g.map.id);
        }
        most = most.max(wait);
        let pick = if g.mode_name() == "choice" { picks.next().copied().unwrap_or(0) } else { 0 };
        if !g.debug_on(pick) {
            return most;
        }
    }
    panic!("no end: {}", g.showing());
}

#[test]
fn who_and_what_a_scene_names_exists() {
    let g = game(None);
    let mut seen = 0;
    let mut look = |b: &crate::script::Block| {
        crate::script::visit(b, &mut |s| {
            let crate::script::Stmt::Scene(w) = s else { return };
            seen += 1;
            match w.split(' ').collect::<Vec<_>>().as_slice() {
                [what @ ("beside" | "behind" | "near" | "cross" | "walk" | "come" | "leave" | "hide" | "fall" | "rise"), id, ..] => assert!(g.db.npcs.contains_key(*id), "scene {what}: nobody is {id}"),
                ["prop" | "strike", name, ..] => assert!(g.sprites.has(name), "{w}"),
                _ => {}
            }
        })
    };
    let ours = |id: &str| ["qas_", "zah_", "tmr_", "slt_", "psb_", "gul_", "isl_"].iter().any(|p| id.starts_with(p));
    g.db.scripts.iter().filter(|s| ours(s.0)).for_each(|s| look(s.1));
    g.db.npcs.values().filter(|n| ours(&n.id)).filter_map(|n| n.script.as_ref()).for_each(&mut look);
    assert!(seen > 100, "{seen}");
    let kinds = g.db.maps.values().flat_map(|m| m.ents.iter()).chain(g.db.dungeons.values().flat_map(|d| d.more.iter().map(|e| &e.3)));
    for (name, _) in kinds.filter_map(|e| if let EntKind::Thing(t) = &e.kind { prop::shown(t) } else { None }) {
        assert!(g.sprites.has(name), "{name}");
    }
}

#[test]
fn somebody_steps_out_and_falls_in_again() {
    let mut g = game(None);
    g.debug_go("zah_palace", "8,5");
    play(&mut g, &[], &mut |_, _| {});
    let me = (g.save.x, g.save.y);
    g.vm = Some(Vm::new(Rc::new(vec![crate::script::Stmt::Say { who: String::new(), text: "A.".into() }, crate::script::Stmt::Say { who: String::new(), text: "B.".into() }])));
    g.prop_scene(&["beside", "crew_saffi"]);
    g.prop_scene(&["prop", "tile.fire", "6,6", "1.2"]);
    g.prop_scene(&["tile", "5,5", "z"]);
    let mut n = 0;
    play(&mut g, &[], &mut |g, _| {
        n += 1;
        let e = g.map.ents.iter().find(|e| matches!(&e.kind, EntKind::Npc(n) if n == "crew_saffi")).unwrap();
        assert_eq!((e.x - me.0).abs() + (e.y - me.1).abs(), 1);
        assert!(here(g, "=tile.fire", Some((6, 6))) && g.solid_ent(6, 6) && g.map.tile(5, 5) == 'z');
        assert!(g.odd_lights().iter().any(|l| l.0 == (6, 6)));
    });
    assert!(n >= 2 && !here(&g, "crew_saffi", None), "{n}");
    g.prop_scene(&["strike", "tile.fire"]);
    assert!(!here(&g, "=tile.fire", None));
    g.debug_go("zah_palace", "8,5");
    assert_eq!(g.map.tile(5, 5), '.');
}

#[test]
fn the_day_of_the_fire() {
    for (saved, left) in [(true, 1), (false, 0)] {
        let mut g = game(None);
        g.save.set("q.mq04", 70);
        g.save.set("zah_smoke_seen", 1);
        g.save.set("qas_trial_honour", saved as i32);
        g.save.set("zah_watch", saved as i32);
        g.debug_go("zah_city", "25,21");
        assert!(here(&g, "=tile.fire", None) && here(&g, "zah_watch_fire_a", None));
        // The door does not lead into a quiet library.
        let door = g.map.ents.iter().find(|e| (e.x, e.y) == (25, 19) && g.ent_live(e)).unwrap().kind.clone();
        assert!(matches!(&door, EntKind::Trigger { script, .. } if script == "zah_fire_arrive"), "{door:?}");
        g.debug_run("zah_fire_arrive");
        let mut told = Vec::new();
        let most = play(&mut g, &[0], &mut |g, now| {
            for (what, right) in [
                ("The square is full", g.map.id == "zah_city" && here(g, "zah_registrar", None)),
                ("BUCKETS!", here(g, "crew_saffi", Some((25, 24)))),
                ("behind a fallen shelf", g.map.id == "zah_lib_fire" && here(g, "=tile.obj.shelf", None) && here(g, "zah_watch_copyist_a", None)),
                ("run straight to the bucket line", !here(g, "=tile.obj.shelf", None) && !here(g, "zah_watch_copyist_a", None)),
            ] {
                if now.contains(what) && !told.contains(&what) {
                    assert!(right, "{what}");
                    told.push(what);
                }
            }
        });
        assert!(told.len() == 4 && most <= 26, "{told:?} {most}");
        assert_eq!((g.save.var("q.mq04"), g.map.id.as_str()), (75, "zah_lib_fire"));
        g.debug_put(8, 3);
        g.debug_talk("zah_sallow_fire");
        let most = play(&mut g, &[0, left], &mut |g, now| {
            if now.contains("The fire is out") || now.contains("the dome has fallen in") {
                assert!(!here(g, "=tile.fire", None) && !here(g, "zah_watch_fire_a", None));
                assert_eq!(g.map.tile(25, 16) == 'r', saved);
            }
            if now.contains("a pair of white gloves") {
                assert!(here(g, "=tile.show.gloves", None) && !here(g, "zah_sallow_fire", None));
            }
            if now.contains("arrest him") {
                assert!(g.map.id == "zah_city" && here(g, "zah_sallow_fire", None));
            }
        });
        assert!(most <= 26, "{most}");
        assert_eq!((g.save.var("q.mq04"), g.save.var("library_saved"), g.save.var("library_burned")), (80, saved as i32, !saved as i32));
    }
}

/// An old game goes on: the library fell before anybody drew it, the tomb was open, the ship mended.
#[test]
fn old_games_look_right() {
    let mut g = game(None);
    for (v, n) in [("q.mq04", 90), ("library_burned", 1), ("psb_ship", 3), ("has_ship", 1)] {
        g.save.set(v, n);
    }
    g.debug_go("zah_city", "A");
    play(&mut g, &[], &mut |_, _| {});
    assert_ne!(g.map.tile(25, 16), 'r');
    g.debug_go("qas_tomb_gate", "A");
    assert!(!here(&g, "=tile.show.slab", None) && g.can_walk(8, 2));
    g.debug_go("gul_town", "A");
    play(&mut g, &[], &mut |_, _| {});
    assert_eq!(g.map.tile(27, 23), '~');
}

/// Nobody waits long for those who walk, and every one of these comes to its end.
#[test]
fn the_scenes_are_short() {
    let all: [(&str, &str, &str, &[(&str, i32)], &str); 18] = [
        ("zah_palace", "8,10", "zah_throne_scene", &[("q.mq04", 20)], "q.mq04 30"),
        ("zah_palace", "8,3", "zah_censer_scene", &[("q.mq04", 40)], "q.mq04 50"),
        ("qas_stacks_4", "24,10", "qas_stacks_heart", &[("q.mq04", 30)], "q.mq04 40"),
        ("qas_tent_elder", "8,11", "qas_hesht_grants", &[("q.mq04", 65)], "q.mq04 70"),
        ("qas_tomb_gate", "8,3", "qas_tomb_open", &[("q.mq04", 80)], "q.mq04 90"),
        ("qas_tomb_4", "9,8", "qas_tomb_guard", &[("q.mq04", 90)], "qas_r4 1"),
        ("qas_tomb_5", "11,23", "qas_djinn_scene", &[("q.mq04", 90)], "q.mq04 100"),
        ("tmr_warden", "7,12", "tmr_pool_reading", &[("q.tmr_wells", 20)], "q.tmr_wells 20"),
        ("zah_arena", "7,12", "zah_arena_final", &[("q.zah_arena", 20)], "q.zah_arena 100"),
        ("psb_city", "26,6", "psb_nib_scene", &[("q.mq05", 20)], "q.mq05 30"),
        ("psb_flag", "3,5", "psb_duel", &[("q.mq05", 30)], "has_ship 1"),
        ("psb_drowned_2", "38,6", "psb_drowned_ambush", &[], "has_ship 0"),
        ("isl_lantern_3", "25,5", "isl_lantern_keeper_scene", &[], "q.gul_q_light 10"),
        ("isl_teeth_3", "36,4", "isl_teeth_bosun_scene", &[], "isl_hale_beaten 1"),
        ("isl_teeth_court", "7,3", "isl_vance_blades", &[("q.mq05", 80)], "isl_r1 1"),
        ("isl_teeth_court", "7,3", "isl_vance_nerve", &[("q.mq05", 80)], "q.mq05 90"),
        ("isl_teeth_court", "7,3", "isl_vance_nerve_cheat", &[("q.mq05", 80)], "q.mq05 90"),
        ("isl_maw_deck", "8,5", "isl_kraken_scene", &[], "isl_kraken_dead 1"),
    ];
    for (map, at, script, vars, after) in all {
        println!("{script}");
        let mut g = game(None);
        g.save.set("psb_seen", 1);
        vars.iter().for_each(|v| g.save.set(v.0, v.1));
        g.debug_go(map, at);
        g.debug_run(script);
        let most = play(&mut g, &[], &mut |_, _| {});
        assert!(most <= 26, "{script}: {most} beats");
        let (v, n) = after.split_once(' ').unwrap();
        assert_eq!(g.save.var(v), n.parse::<i32>().unwrap(), "{script}: {v}");
        let me = (g.save.x, g.save.y);
        assert!(!g.solid_ent(me.0, me.1), "{script}: somebody stands on the leader");
        assert!([(0, 1), (0, -1), (1, 0), (-1, 0)].iter().any(|d| g.can_walk(me.0 + d.0, me.1 + d.1)), "{script}: shut in at {me:?} on {}", g.map.id);
    }
}

/// Mister Dele, the Hag, the Purser and the Verger are gone when they are gone.
#[test]
fn the_dead_do_not_stand_about() {
    for (map, at, npc, picks, sign) in [
        ("isl_deck", "8,4", "isl_dele_deck", vec![], "The Plume of Tides is cold"),
        ("isl_lantern_5", "7,13", "isl_lantern_hag", vec![], "Then there is only water"),
        ("isl_wreck_3", "6,23", "isl_wreck_purser", vec![0, 0], "Received Cask"),
        ("psb_drowned_4", "5,7", "psb_drowned_verger", vec![0], "swings once more"),
        ("qas_tomb_5", "11,23", "qas_djinn", vec![], "narrow stair"),
    ] {
        let mut g = game(None);
        g.save.set("q.mq05", 90);
        g.save.set("q.mq04", 90);
        g.debug_go(map, at);
        assert!(here(&g, npc, None), "{npc}");
        g.debug_talk(npc);
        let mut told = false;
        play(&mut g, &picks, &mut |g, now| {
            if now.contains(sign) {
                told = true;
                assert!(npc == "psb_drowned_verger" || !here(g, npc, None), "{npc}");
            }
        });
        assert!(told, "{npc}");
        g.debug_go(map, at);
        assert!(!here(&g, npc, None), "{npc}");
    }
}
