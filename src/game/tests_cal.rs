//! Caldermark: what is told there is seen (data/script/cal_*.ink, intro.ink).

use super::sky::Weather;
use super::tests::{game, tap};
use super::*;
use std::collections::BTreeSet;

fn at(map: &str, spot: &str, vars: &[(&str, i32)]) -> Game {
    let mut g = game(None);
    g.forced = Some((12, Weather::Clear));
    g.save.party = vec!["wren".into(), "corwin".into(), "saffi".into()];
    vars.iter().for_each(|(k, v)| g.save.set(k, *v));
    g.debug_go(map, spot);
    g.vm = None;
    g.pending.clear();
    g.mode = Mode::Field;
    g
}

/// Where this one is seen, if they are.
fn see(g: &Game, id: &str) -> Option<(i32, i32)> {
    g.map.ents.iter().find(|e| matches!(&e.kind, EntKind::Npc(n) if n == id) && g.ent_live(e)).map(|e| (e.x, e.y))
}
fn thing(g: &Game, what: &str) -> Option<(i32, i32)> {
    g.map.ents.iter().find(|e| matches!(&e.kind, EntKind::Thing(t) if t == what || scene::more::prop(t).is_some_and(|p| p.0 == what)) && g.ent_live(e)).map(|e| (e.x, e.y))
}
fn beside(a: (i32, i32), b: (i32, i32)) -> bool {
    (a.0 - b.0).abs() + (a.1 - b.1).abs() == 1
}

/// Play a script to its end, always with this answer and every fight won (or not). At each
/// box in which one of these is said, what is seen then must be so. Nobody waits long for
/// the next box, and the leader never stands in a wall.
fn told(g: &mut Game, script: &str, answer: u32, won: bool, look: &[(&str, &dyn Fn(&Game) -> bool)]) {
    g.debug_run(script);
    let mut seen = BTreeSet::new();
    let mut beats = 0;
    for _ in 0..3000 {
        g.paint();
        let now = g.showing();
        for (i, (what, so)) in look.iter().enumerate() {
            if now.contains(what) && seen.insert(i) {
                assert!(so(g), "{script}: {what}");
            }
        }
        if g.map.w > 0 {
            assert!(crate::db::walkable(g.map.tile(g.save.x, g.save.y)), "{script}: the leader stands on {:?}", g.map.tile(g.save.x, g.save.y));
        }
        g.now_ms += 140;
        beats = if g.mode_name() == "scene" { beats + 1 } else { 0 };
        assert!(beats < 30, "{script}: {beats} beats without a word after {:?}", g.said.2);
        match g.mode_name() {
            "choice" => {
                let n = g.choices() as u32;
                assert!(tap(g, 100 + answer.min(n - 1)));
            }
            "scene" => g.input(Input::Tick),
            "fight" => g.debug_over(won),
            "trace" => g.debug_trace(100),
            "field" if g.vm.is_none() => break,
            "say" | "card" => g.input(Input::Forward),
            _ => g.input(Input::Back),
        }
    }
    let missed: Vec<&str> = look.iter().enumerate().filter(|(i, _)| !seen.contains(i)).map(|l| l.1 .0).collect();
    assert!(missed.is_empty(), "{script}: never said: {missed:?}");
    assert!(g.in_field() && g.vm.is_none(), "{script} ends in {}", g.mode_name());
}

#[test]
fn a_lamp_burns_when_it_is_lit() {
    let mut g = at("hlm_village", "20,5", &[("q.mq00", 30)]);
    let lamps = [(20, 4), (29, 4), (24, 10)];
    assert!(lamps.iter().all(|l| g.map.tile(l.0, l.1) == 'l' && g.lamp_out(l.0, l.1)));
    let key = g.odd_key();
    told(&mut g, "hlm_lamp1", 0, true, &[("One lamp is lit", &|g| !g.lamp_out(20, 4) && g.lamp_out(29, 4))]);
    assert_ne!(key, g.odd_key(), "the picture is drawn anew");
    told(&mut g, "hlm_lamp2", 0, true, &[]);
    told(&mut g, "hlm_lamp3", 0, true, &[("All three", &|g| !g.lamp_out(24, 10))]);
    // The morning after they are out, until somebody lights them; who did so in an older save has.
    g.save.set("osric_taken", 1);
    g.save.set("q.mq00", 100);
    assert!(lamps.iter().all(|l| g.lamp_out(l.0, l.1)));
    g.save.set("hlm_lit_for_osric", 1);
    assert!(lamps.iter().all(|l| !g.lamp_out(l.0, l.1)));
    // Dark Row, by night: the light comes with the lamp.
    let mut g = at("hcl_wards", "21,19", &[("q.hcl_darkrow", 10)]);
    g.forced = Some((23, Weather::Clear));
    let near = |g: &Game| g.sky().lights.len();
    let was = near(&g);
    told(&mut g, "hcl_dark1", 0, true, &[]);
    assert_eq!(near(&g), was + 1);
    // To tap a lamp that is out is to walk up to it, as ever.
    let mut g = at("hlm_village", "20,8", &[("q.mq00", 30)]);
    g.walk_to(20, 4);
    assert_eq!(g.path.back(), Some(&(20, 5)));
}

#[test]
fn the_lamps_go_out_one_by_one() {
    let mut g = at("hlm_home", "A", &[("q.mq00", 80), ("hlm_lamp1", 1), ("hlm_lamp2", 1), ("hlm_lamp3", 1)]);
    g.forced = Some((22, Weather::Clear));
    told(
        &mut g,
        "hlm_evening",
        0,
        true,
        &[
            ("Nobody is about", &|g| !g.lamp_out(20, 4) && !g.lamp_out(24, 10) && see(g, "hlm_dele").is_none() && see(g, "hlm_reeve").is_none() && see(g, "hlm_osric_night").is_some()),
            ("the only light", &|g| g.lamp_out(20, 4) && g.lamp_out(24, 10) && see(g, "hlm_dele").is_some()),
            ("it does not hurry", &|g| beside(see(g, "hlm_acolyte").unwrap(), g.pos())),
            ("a line of light hung", &|g| g.staged_look("hlm_acolyte", &g.sprites.get("char.redactor.d").unwrap().clone()).is_some()),
            ("You go outside", &|g| see(g, "hlm_jess").is_some_and(|p| beside(p, g.pos()))),
        ],
    );
    assert_eq!((g.save.var("hlm_night"), g.save.var("hlm_out1"), g.save.var("q.mq00")), (0, 0, 90));
}

#[test]
fn the_boar_and_its_mother() {
    for won in [true, false] {
        let mut g = at("hlm_village", "23,17", &[("q.mq00", 50)]);
        assert!(see(&g, "hlm_boar").is_some());
        told(&mut g, "hlm_garden", 0, won, &[("right across the pig", &|g| beside(see(g, "hlm_miller").unwrap(), g.pos())), ("I've grown beans", &|g| see(g, "hlm_boar").is_none())]);
        // Nobody is shut in.
        assert!(world::path(&g.map, g.pos(), (24, 20), &|x, y| !g.can_walk(x, y), 900).is_some());
    }
    for (answer, left) in [(0, false), (1, true)] {
        let mut g = at("hlm_village", "24,24", &[]);
        g.save.set("q.hlm_sow", 10);
        assert!(see(&g, "hlm_old_sow").is_some() && see(&g, "hlm_piglet_a").is_none());
        // ("Go in.", and then what becomes of them.)
        g.debug_run("hlm_copse");
        while g.mode_name() != "choice" {
            g.input(Input::Forward);
        }
        assert!(tap(&mut g, 100));
        let b = match &g.db.scripts["hlm_copse"][0] {
            Stmt::If(arms, _) => arms[0].1.clone(),
            s => panic!("{s:?}"),
        };
        let Stmt::Choice(opts) = &b[1] else { panic!() };
        g.vm = None;
        g.mode = Mode::Field;
        g.run(opts[0].body.clone());
        for _ in 0..400 {
            g.now_ms += 140;
            match g.mode_name() {
                "fight" => g.debug_over(true),
                "choice" => {
                    assert!(see(&g, "hlm_piglet_a").is_some() && see(&g, "hlm_old_sow").is_some());
                    assert!(tap(&mut g, 100 + answer));
                }
                "scene" => g.input(Input::Tick),
                "field" => break,
                _ => g.input(Input::Forward),
            }
            g.paint();
        }
        assert_eq!(see(&g, "hlm_piglet_a").is_some(), left);
        assert_eq!(g.save.var("q.hlm_sow"), if left { 30 } else { 20 });
    }
}

#[test]
fn a_knight_gives_his_word() {
    for (answer, won) in [(0, true), (0, false), (1, true)] {
        let mut g = at("brf_inn", "8,8", &[("q.mq01", 30)]);
        g.save.gold = 60;
        assert!(g.staged_sleeps("brf_corwin") && thing(&g, "icon.sword").is_some());
        let away = |g: &Game| see(g, "brf_bully").is_none() && see(g, "brf_bully_b").is_none();
        told(&mut g, "brf_corwin_scene", answer, won, &[("opens one eye", &|g| !g.staged_sleeps("brf_corwin")), ("proper look at you", &away), ("Two things", &|g| see(g, "brf_corwin").is_some() && thing(g, "icon.sword").is_none())]);
        assert!(see(&g, "brf_corwin").is_none() && g.save.var("q.mq01") == 40);
    }
    // She stands in the way until he has said so, and then she does not.
    let mut g = at("brf_town", "23,12", &[("q.mq01", 40), ("corwin_joined", 1), ("intro_law_seen", 1)]);
    let open = |g: &Game| world::path(&g.map, (22, 12), (28, 12), &|x, y| !g.can_walk(x, y), 4000).is_some();
    assert!(!open(&g));
    let s = g.db.npcs["brf_sergeant"].script.clone().unwrap();
    g.run(s);
    for _ in 0..200 {
        g.now_ms += 140;
        match g.mode_name() {
            "scene" => g.input(Input::Tick),
            "field" => break,
            _ => g.input(Input::Forward),
        }
        g.paint();
    }
    assert!(open(&g) && see(&g, "brf_corwin").is_some());
    assert_eq!((g.save.var("q.mq01"), g.save.count("brf_bridge_token")), (45, 1));
    g.debug_go("brf_town", "A");
    assert!(open(&g));
    // Who came by the old kings' road finds her out of the way too.
    let g = at("brf_town", "A", &[("q.mq01", 70), ("corwin_joined", 1), ("intro_law_seen", 1)]);
    assert!(open(&g));
}

#[test]
fn brindleford_is_seen_at_its_work() {
    let mut g = at("brf_town", "I", &[("corwin_joined", 1)]);
    told(&mut g, "intro_law", 0, true, &[("a crowd on the square", &|g| beside(see(g, "brf_sergeant").unwrap(), see(g, "brf_horse").unwrap()) && g.page == (0, 0))]);
    assert!(see(&g, "brf_sergeant").is_some_and(|p| p.0 > 20), "she is back at her bridge");
    let mut g = at("brf_town", "22,14", &[]);
    told(&mut g, "intro_fish", 0, true, &[("The float goes under", &|g| see(g, "brf_angler").is_none()), ("looks furious", &|g| thing(g, "icon.fish").is_some()), ("does up his belt", &|g| see(g, "brf_angler").is_some())]);
    assert!(thing(&g, "icon.fish").is_none());
    let mut g = at("brf_town", "5,8", &[]);
    told(&mut g, "intro_board", 0, true, &[("at the top", &|g| beside(thing(g, "board").unwrap(), g.pos())), ("reaches past you", &|g| beside(see(g, "brf_fairgoer").unwrap(), g.pos()))]);
    // The crows; and to tap the scarecrow is to go up to it.
    let mut g = at("brf_town", "29,18", &[("q.brf_rings", 10)]);
    assert!(see(&g, "brf_crow").is_some());
    let (x, y) = thing(&g, "mon.scarecrow").unwrap();
    g.walk_to(x, y);
    assert_eq!(g.path.back(), Some(&(30, 20)));
    told(&mut g, "brf_crowfield", 0, true, &[("last of the crows", &|g| see(g, "brf_crow").is_none())]);
    let mut g = at("brf_town", "11,20", &[("q.brf_sixth", 10)]);
    assert_eq!(g.map.ents.iter().filter(|e| matches!(&e.kind, EntKind::Npc(n) if n == "brf_heifer")).count(), 5);
    told(&mut g, "brf_pen", 0, true, &[("still buckled", &|g| thing(g, "tile.prop.bell").is_some()), ("has been erased", &|g| thing(g, "tile.prop.bell").is_none())]);
}

#[test]
fn highcalder_is_seen_at_its_work() {
    let mut g = at("hcl_city", "N", &[("saffi_joined", 1), ("corwin_joined", 1)]);
    told(&mut g, "intro_purse", 0, true, &[("stands right behind", &|g| beside(see(g, "hcl_urchin").unwrap(), see(g, "hcl_fur").unwrap()) && g.page == (1, 0)), ("hand goes into", &|g| beside(see(g, "hcl_urchin").unwrap(), see(g, "hcl_fur").unwrap()))]);
    assert!(see(&g, "hcl_fur").is_none() && see(&g, "hcl_urchin").is_some());
    let mut g = at("hcl_city", "26,18", &[]);
    told(&mut g, "intro_sneak", 0, true, &[("cabbage leaf", &|g| g.pos().0 > see(g, "hcl_urchin").unwrap().0), ("the whole time", &|g| see(g, "brf_corwin").is_some())]);
    let mut g = at("hcl_city", "38,9", &[]);
    told(&mut g, "intro_board_eggs", 0, true, &[("ducks under", &|g| beside(see(g, "hcl_potboy").unwrap(), thing(g, "board").unwrap()))]);
    let mut g = at("hcl_wards", "20,24", &[("q.hcl_darkrow", 10)]);
    told(&mut g, "hcl_dark3", 0, true, &[("it drips", &|g| see(g, "hcl_row_hound").is_some() && see(g, "hcl_blot_b").is_some()), ("puddle", &|g| see(g, "hcl_row_hound").is_none())]);
    assert!(!g.lamp_out(19, 24));
}

#[test]
fn the_school_and_the_court() {
    let mut g = at("hcl_ath_lobby", "8,11", &[("q.mq01", 50), ("corwin_joined", 1)]);
    assert!(g.map.tile(8, 6) == 'c' && see(&g, "hcl_saffi") == Some((8, 5)), "she sits behind the desk");
    told(&mut g, "hcl_saffi_scene", 0, true, &[("on the stairs", &|g| see(g, "hcl_saffi").is_none()), ("Archmagister's study", &|g| see(g, "hcl_saffi").is_some() && see(g, "brf_corwin").is_some() && g.staged_sleeps("hcl_owl")), ("The owl has woken", &|g| !g.staged_sleeps("hcl_owl"))]);
    assert!(see(&g, "hcl_saffi").is_none() && g.save.var("q.mq01") == 60);
    let mut g = at("hcl_keep_throne", "A", &[("q.mq01", 60), ("corwin_joined", 1)]);
    assert!(thing(&g, "tile.prop.kingcandle").is_some());
    told(&mut g, "hcl_court", 0, true, &[("Hale. Corwin Hale", &|g| see(g, "brf_corwin").is_some() && see(g, "hcl_chamberlain").is_some()), ("at the door before you", &|g| beside(see(g, "hcl_rosalind").unwrap(), (g.pos().0, g.pos().1 + 1)))]);
    assert_eq!((g.save.var("q.mq01"), g.map.id.as_str()), (70, "hcl_keep_hall"));
    for fled in [0, 1] {
        let mut g = at("hcl_keep_throne", "T", &[("q.mq01", 80), ("corwin_joined", 1), ("hcl_pryce_fled", fled)]);
        g.save.give("gry_orders", 1);
        let caught: &dyn Fn(&Game) -> bool = &|g| see(g, "hcl_pryce").is_some();
        let look: &[(&str, &dyn Fn(&Game) -> bool)] = if fled == 1 { &[("a smooth white mask", &|g| see(g, "hcl_throne_knight").is_some())] } else { &[("straightening his collar", caught), ("One of them opens the desk", &|g| see(g, "hcl_pryce").is_none())] };
        told(&mut g, "hcl_court_return", 0, true, look);
        assert!(thing(&g, "tile.chest.open").is_some() && g.save.var("q.mq01") == 90);
    }
}

#[test]
fn who_waits_in_the_dark_is_seen() {
    for won in [true, false] {
        let mut g = at("gry_keep_3", "28,11", &[]);
        told(&mut g, "gry_captain", 0, won, &[("blocks the stairs", &|g| beside(see(g, "gry_captain").unwrap(), g.pos()))]);
    }
    let mut g = at("gry_keep_3", "28,11", &[]);
    g.save.give("gry_roll", 1);
    told(&mut g, "gry_captain", 0, true, &[("left the stairs free", &|g| world::path(&g.map, g.pos(), (28, 9), &|x, y| !g.can_walk(x, y), 900).is_some())]);
    let mut g = at("gry_keep_4", "8,6", &[]);
    told(&mut g, "gry_top", 1, true, &[("with her back to you", &|g| see(g, "gry_isolde").is_some() && see(g, "gry_dele").is_some()), ("She does not look back", &|g| see(g, "gry_isolde").is_none()), ("slides across", &|g| thing(g, "icon.quill").is_some()), ("do not hear him land", &|g| see(g, "gry_dele").is_none())]);
    for won in [true, false] {
        let mut g = at("bar_barrows_3", "29,20", &[]);
        told(&mut g, "bar_guardian", 0, won, &[("lies on a stone bed", &|g| see(g, "bar_knight").is_some()), ("out of the walls", &|g| see(g, "bar_wight_b").is_some())]);
        let mut g = at("cal_crypt_3", "4,22", &[]);
        told(&mut g, "cal_crypt_end", 0, won, &[("sing six verses", &|g| see(g, "cal_first_prior").is_some() && see(g, "cal_dead_monk_c").is_some())]);
        assert!(see(&g, "cal_first_prior").is_none() || !won);
    }
}

/// The directions that came with these scenes.
#[test]
fn put_meet_sleep_and_back() {
    let mut g = at("hlm_village", "K", &[]);
    let me = g.pos();
    g.scene("stand hcl_saffi near");
    let there = see(&g, "hcl_saffi").unwrap();
    assert!((2..=6).contains(&((there.0 - me.0).abs() + (there.1 - me.1).abs())) && g.can_walk(me.0, me.1));
    g.scene("sleep hcl_saffi");
    assert!(g.staged_sleeps("hcl_saffi"));
    g.scene("rise hcl_saffi");
    assert!(!g.staged_sleeps("hcl_saffi"));
    g.scene("stand hlm_reeve 26,20");
    assert_eq!(see(&g, "hlm_reeve"), Some((26, 20)));
    g.scene("home hlm_reeve");
    assert!(see(&g, "hlm_reeve").is_some_and(|p| p != (26, 20)) && see(&g, "hcl_saffi").is_some());
    g.scene("home");
    assert!(see(&g, "hcl_saffi").is_none());
    g.scene("put tile.home.candle 26,20");
    assert_eq!(thing(&g, "tile.home.candle"), Some((26, 20)));
    g.scene("take 26,20");
    assert_eq!(thing(&g, "tile.home.candle"), None);
    // Every picture that a scene or a map puts somewhere has been drawn, and every person is one.
    let db = g.db.clone();
    let drawn = |t: &str| t == "cold" || t == "lantern" || g.sprites.get(t).is_some();
    let mut n = 0;
    let blocks = db.scripts.values().chain(db.npcs.values().filter_map(|n| n.script.as_ref()));
    for b in blocks {
        crate::script::visit(b, &mut |s| {
            if let Stmt::Scene(w) = s {
                let w: Vec<&str> = w.split(' ').collect();
                match w[..] {
                    ["put", what, _, ..] if scene::full(what) => assert!(drawn(what), "{what}"),
                    ["walk" | "come" | "stand" | "leave" | "hide" | "fall" | "slay" | "rise" | "sleep" | "home", who, ..] if who != "hero" => assert!(db.npcs.contains_key(who) || db.monsters.contains_key(who), "{w:?}"),
                    _ => {}
                }
                n += 1;
            }
        });
    }
    assert!(n > 150, "{n}");
    for m in db.maps.values() {
        for e in &m.ents {
            if let Some(t) = if let EntKind::Thing(t) = &e.kind { Some(t).filter(|t| scene::full(t)) } else { None } {
                assert!(drawn(t), "{}: {t}", m.id);
            }
        }
    }
}

/// The white patches that people count are there, and nobody is cut off by them.
#[test]
fn the_city_goes_white() {
    let white = |g: &Game| g.save.tiles.iter().filter(|t| t.0.starts_with("hcl_") && t.3 == '%').count();
    for (vars, n) in [(vec![("q.mq01", 60)], 3), (vec![("q.mq01", 90), ("pryce_exposed", 1)], 10), (vec![("q.mq01", 100), ("pryce_exposed", 1), ("aldric_dead", 1), ("hesper_erased", 1), ("q.mq07", 100)], 130)] {
        let vars: Vec<(&str, i32)> = [vec![("corwin_joined", 1), ("intro_purse_seen", 1)], vars].concat();
        let mut g = at("hcl_city", "A", &vars);
        assert_eq!(white(&g), n);
        for map in ["hcl_city", "hcl_hill", "hcl_wards"] {
            g.load_map(map);
            let from = g.map.spot("A").unwrap();
            for e in g.map.ents.iter().filter(|e| matches!(e.kind, EntKind::Warp { .. }) && (e.x, e.y) != from && g.ent_live(e)) {
                assert!(world::path(&g.map, from, (e.x, e.y), &|x, y| (x, y) != (e.x, e.y) && !g.can_walk(x, y), 9000).is_some(), "{map}: {:?} {},{}", e.kind, e.x, e.y);
            }
        }
        g.debug_go("hcl_city", "A");
        assert_eq!(white(&g), n, "once is enough");
    }
}
