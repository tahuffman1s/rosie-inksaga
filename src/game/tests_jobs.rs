//! The notice boards, and the work that is on them.

use super::jobs::*;
use super::tests::{game, tap};
use super::*;
use crate::state::Job;
use crate::world::{path, reach};
use std::collections::{BTreeMap, BTreeSet};

/// The towns that have a board, with all of the world open.
fn towns(g: &mut Game) -> Vec<String> {
    let db = g.db.clone();
    let mut out = Vec::new();
    for m in db.maps.values().filter(|m| m.kind == "town") {
        g.load_map(&m.id);
        if g.board_spot().is_some() {
            out.push(m.id.clone());
        }
    }
    out
}

fn open_world(g: &mut Game, level: i32) {
    let db = g.db.clone();
    for (k, v) in [("q.mq00", 100), ("q.mq01", 100), ("thw_path_open", 1), ("grv_gate_open", 1), ("pal_road_walked", 1), ("thw_glade_found", 1), ("has_ship", 1)] {
        g.save.set(k, v);
    }
    for p in db.places.keys() {
        g.save.found.insert(p.clone());
    }
    for h in &mut g.save.heroes {
        h.level = level;
    }
    g.save.heal_all(&db);
    g.save.party.truncate(1);
}

/// Read on to the field, always the first answer.
fn read_on(g: &mut Game) -> Vec<String> {
    let mut out = Vec::new();
    for _ in 0..80 {
        g.paint();
        match g.mode_name() {
            "say" => {
                out.push(g.showing());
                g.input(Input::Forward);
            }
            "choice" => {
                assert!(tap(g, 100));
            }
            _ => break,
        }
    }
    out
}

fn live(g: &Game, id: &str) -> (String, (i32, i32)) {
    let db = g.db.clone();
    db.maps.values().find_map(|m| crate::world::build(&db, &m.id).and_then(|b| b.ents.iter().find(|e| matches!(&e.kind, EntKind::Npc(n) if n == id) && g.ent_live(e)).map(|e| (m.id.clone(), (e.x, e.y))))).unwrap_or_else(|| panic!("{id} is nowhere"))
}

/// Go to somebody, and say good day.
fn talk(g: &mut Game, id: &str) -> Vec<String> {
    let (map, (x, y)) = live(g, id);
    g.vm = None;
    g.pending.clear();
    g.mode = Mode::Field;
    g.load_map(&map);
    g.save.x = x;
    g.save.y = y + 1;
    g.debug_act(x, y, "npc");
    read_on(g)
}

#[test]
fn a_board_in_every_town_and_in_nobodys_way() {
    let mut g = game(None);
    let db = g.db.clone();
    let mut n = 0;
    for m in db.maps.values().filter(|m| m.kind == "town" && !m.id.starts_with("col_")) {
        g.load_map(&m.id);
        let Some((x, y)) = g.board_spot() else {
            println!("no board in {}", m.id);
            continue;
        };
        n += 1;
        assert_eq!(g.board_spot(), Some((x, y)));
        assert!(g.map.ents.iter().any(|e| (e.x, e.y) == (x, y) && matches!(&e.kind, EntKind::Thing(t) if t == "board")), "{}", m.id);
        assert_eq!(g.map.ents.iter().filter(|e| (e.x, e.y) == (x, y)).count(), 1, "{}: it stands on something", m.id);
        // All that can be walked to without it can be walked to with it.
        let bare = crate::world::build(&db, &m.id).unwrap();
        let from = db.places.values().find(|p| p.map == m.id).and_then(|p| bare.spot(&p.entry)).or_else(|| bare.ents.iter().find(|e| matches!(&e.kind, EntKind::Mark) || matches!(&e.kind, EntKind::Warp { map, .. } if db.maps.get(map).is_some_and(|m| m.kind != "interior"))).map(|e| (e.x, e.y))).unwrap();
        let mut walled = bare.clone();
        for e in bare.ents.iter().filter(|e| e.cond.is_none() && matches!(e.kind, EntKind::Npc(_) | EntKind::Chest { .. } | EntKind::Sign(_))) {
            walled.set(e.x, e.y, '#');
        }
        let mut with = walled.clone();
        with.set(x, y, '#');
        let (a, b) = (reach(&walled, from, false), reach(&with, from, false));
        let i = |x: i32, y: i32| (y * walled.w + x) as usize;
        assert!(a[i(x, y)], "{}: nobody can get to it", m.id);
        assert!(b[i(x, y + 1)], "{}: nobody can stand before it", m.id);
        for k in 0..a.len() {
            assert!(a[k] == b[k] || k == i(x, y), "{}: it shuts off {},{}", m.id, k as i32 % walled.w, k as i32 / walled.w);
        }
        assert!((1..PAGE_W - 1).contains(&x.rem_euclid(PAGE_W)), "{}: on the seam", m.id);
    }
    assert!(n >= 22, "{n}");
    for m in ["col_ep_hollowmere", "col_ep_well", "fal_struck", "gry_gate"] {
        g.load_map(m);
        assert!(g.board_spot().is_none(), "{m}");
    }
}

#[test]
fn every_day_other_notes_by_people_of_the_town() {
    let mut g = game(None);
    open_world(&mut g, 55);
    let db = g.db.clone();
    let mut hung: BTreeSet<String> = BTreeSet::new();
    let (mut same, mut days) = (0, 0);
    let mut towns = towns(&mut g);
    towns.push("candle week".into());
    for t in towns {
        let t = if t == "candle week" {
            g.save.set("q.mq07", 20);
            "fal_bunting".to_string()
        } else {
            g.save.set("q.mq07", 0);
            t
        };
        g.load_map(&t);
        let mut before: Vec<String> = Vec::new();
        for day in 0..60 {
            g.save.clock_shift = day * 1440;
            let notes = g.notes(&t);
            if t == "fal_bunting" && g.save.var("q.mq07") == 0 {
                assert!(notes.is_empty());
                continue;
            }
            assert_eq!(notes.iter().map(|n| n.text.clone()).collect::<Vec<_>>(), g.notes(&t).iter().map(|n| n.text.clone()).collect::<Vec<_>>(), "the same all day");
            assert!((3..=5).contains(&notes.len()), "{t}, day {day}: {} notes", notes.len());
            assert!(notes.iter().filter(|n| n.job.is_some()).count() >= 2, "{t}, day {day}: {:?}", notes.iter().map(|n| &n.work).collect::<Vec<_>>());
            let who: BTreeSet<&String> = notes.iter().map(|n| &n.who).collect();
            assert_eq!(who.len(), notes.len(), "{t}: one note from each");
            let home = rooms(&db, &t);
            for n in &notes {
                assert!(home.iter().any(|m| db.maps[m].ents.iter().any(|e| matches!(&e.kind, EntKind::Npc(x) if *x == n.who))), "{} is not of {t}", n.who);
                assert!(!n.text.contains('{') && !n.text.is_empty() && !n.text.contains("  "), "{}: {}", n.work, n.text);
                hung.insert(n.work.clone());
            }
            let now: Vec<String> = notes.iter().map(|n| n.work.clone()).collect();
            days += 1;
            same += (now == before) as i32;
            before = now;
            g.board("read");
            assert_eq!(g.mode_name(), "board");
            g.mode = Mode::Field;
        }
        g.save.clock_shift = 0;
    }
    assert!(same * 25 < days, "{same} of {days} days are like the one before");
    // Nothing was written for nobody.
    let never: Vec<&String> = db.works.keys().filter(|w| !hung.contains(*w)).collect();
    println!("{} of {} notes were seen in {days} days; not {never:?}", hung.len(), db.works.len());
    assert!(never.len() * 12 < db.works.len(), "{never:?}");
}

#[test]
fn a_quarrel_goes_on_from_note_to_note() {
    let mut g = game(None);
    open_world(&mut g, 8);
    let t = "brf_town";
    g.load_map(t);
    let mut parts: Vec<String> = Vec::new();
    for day in 0..40 {
        g.save.clock_shift = day * 1440;
        // Not everybody reads it every day; and it waits.
        if day % 3 == 1 {
            continue;
        }
        for _ in 0..2 {
            g.board("read");
            let Mode::Board(b) = &g.mode else { panic!() };
            for n in &b.notes {
                if let Some((_, k)) = g.db.works.get(&n.work).and_then(|w| w.tale.as_ref()) {
                    let s = format!("{}{k}", n.work.trim_end_matches(|c: char| c.is_ascii_digit()));
                    if parts.last() != Some(&s) {
                        parts.push(s);
                    }
                }
            }
            g.mode = Mode::Field;
        }
    }
    assert!(parts.starts_with(&["brf_cheese1", "brf_cheese2", "brf_cheese3", "brf_cheese4", "brf_cheese5"].map(String::from)), "{parts:?}");
    // And everywhere the parts are all there, one after the other.
    let mut tales: BTreeMap<String, Vec<i32>> = BTreeMap::new();
    for w in g.db.works.values() {
        if let Some((t, k)) = &w.tale {
            tales.entry(t.clone()).or_default().push(*k);
        }
    }
    assert!(tales.len() >= 20);
    for (t, mut v) in tales {
        v.sort();
        assert_eq!(v, (1..=v.len() as i32).collect::<Vec<_>>(), "{t}");
    }
}

/// Every kind of work, from the board to the money.
#[test]
fn all_work_can_be_done() {
    let mut g = game(None);
    let db = g.db.clone();
    let mut kinds: BTreeMap<String, i32> = BTreeMap::new();
    let mut homes: BTreeMap<String, Vec<String>> = BTreeMap::new();
    for t in towns(&mut g) {
        for m in rooms(&db, &t) {
            homes.entry(m).or_insert_with(|| vec![t.clone()]);
        }
    }
    let all: BTreeSet<String> = homes.values().map(|v| v[0].clone()).collect();
    for t in all {
        for w in db.works.values().filter(|w| w.is_job()) {
            g.save.jobs.clear();
            g.save.items.clear();
            open_world(&mut g, 55);
            g.save.set("q.mq07", if t == "fal_bunting" { 20 } else { 0 });
            g.load_map(&t);
            if !g.here_goes(w, &t) {
                continue;
            }
            g.debug_job(&w.id);
            let Some(j) = g.save.jobs.first().cloned() else { continue };
            // What anybody may ask is tried in one town in three.
            if w.who.iter().all(|x| !db.npcs.contains_key(x)) && kinds.get(&w.kind).copied().unwrap_or(0) % 3 == 1 && !matches!(w.kind.as_str(), "cook" | "smith") {
                *kinds.entry(w.kind.clone()).or_default() += 1;
                continue;
            }
            *kinds.entry(w.kind.clone()).or_default() += 1;
            let at = |g: &Game| g.job_stage("job:0").unwrap();
            assert!(at(&g) < 99 || j.kind == "letter", "{}: done before it is begun", w.id);
            assert!(!g.job_line(&j).contains("{") && !j.title.is_empty());
            // The arrow knows where.
            g.save.follow = "job:0".into();
            assert_eq!(g.followed().unwrap().0, "job:0");
            g.lead = None;
            assert!(g.lead().is_some(), "{} in {t}: nobody knows the way", w.id);
            let gold = g.save.gold;
            match j.kind.as_str() {
                "hunt" => {
                    let world = place_of(&db, &t).unwrap();
                    g.load_map(&world.world);
                    (g.save.x, g.save.y) = world::place_at(world);
                    g.lead = None;
                    let (x, y) = g.lead().and_then(|l| l.at).unwrap_or_else(|| panic!("{}: no wild near {t}", w.id));
                    // There, off the road, they are met.
                    let zone = if g.map.tile(x, y) == '~' { 'o' } else { g.map.zone(x, y) };
                    let table = &db.encounters[&db.worlds[&g.map.id].enc[&zone]];
                    assert!(table.groups.iter().any(|q| q.1.contains(&j.what)), "{}: no {} there", w.id, j.what);
                    assert!(path(&g.map, (g.save.x, g.save.y), (x, y), &|a, b| !g.can_walk(a, b), 40_000).is_some());
                    for _ in 0..j.need {
                        g.jobs_beaten(&[j.what.clone()]);
                    }
                }
                "bounty" => {
                    let world = place_of(&db, &t).unwrap();
                    g.load_map(&world.world);
                    let (x, y) = g.save.jobs[0].at.unwrap_or_else(|| panic!("{}: no lair", w.id));
                    (g.save.x, g.save.y) = world::place_at(world);
                    assert!(path(&g.map, (g.save.x, g.save.y), (x, y), &|a, b| !g.can_walk(a, b), 40_000).is_some(), "{}", w.id);
                    g.mode = Mode::Field;
                    g.interact(x, y);
                    assert_eq!(g.mode_name(), "say");
                    g.paint();
                    while g.mode_name() == "say" {
                        g.input(Input::Forward);
                    }
                    let Mode::Fight(f) = &g.mode else { panic!("{}: no fight", w.id) };
                    assert_eq!(f.b.foes[0].name, w.named);
                    let mons: Vec<String> = f.b.foes.iter().map(|f| f.id.clone()).collect();
                    g.paint();
                    g.jobs_beaten(&mons);
                    g.vm = None;
                    g.mode = Mode::Field;
                    assert!(!g.map.ents.iter().any(|e| matches!(&e.kind, EntKind::Thing(t) if t == "lair")));
                }
                "bring" | "fish" => g.save.give(&j.what, j.need),
                "cook" | "smith" => g.save.give(&crate::db::item_id(&j.what, j.quality, None), j.need),
                "lost" => {
                    g.load_map(&t);
                    let (x, y) = g.save.jobs[0].at.unwrap_or_else(|| panic!("{} in {t}: nowhere to lose it", w.id));
                    assert_ne!(Some((x, y)), g.board_spot());
                    g.mode = Mode::Field;
                    g.interact(x, y);
                    read_on(&mut g);
                }
                "cheer" => {
                    // The wrong word helps nobody.
                    g.mode = Mode::Field;
                    let (map, (x, y)) = live(&g, &j.what);
                    g.load_map(&map);
                    (g.save.x, g.save.y) = (x, y + 1);
                    g.debug_act(x, y, "npc");
                    g.paint();
                    while g.mode_name() == "say" {
                        g.input(Input::Forward);
                    }
                    let Mode::Choice { labels, .. } = &g.mode else { panic!("{}: nothing to say", w.id) };
                    let (good, bad) = (labels.iter().position(|l| *l == w.say[0].0).unwrap(), labels.iter().position(|l| *l == w.say[1].0).unwrap());
                    assert!(tap(&mut g, 100 + bad as u32));
                    read_on(&mut g);
                    assert!(at(&g) < 99, "{}", w.id);
                    g.vm = None;
                    g.mode = Mode::Field;
                    g.debug_act(x, y, "npc");
                    g.paint();
                    while g.mode_name() == "say" {
                        g.input(Input::Forward);
                    }
                    assert!(tap(&mut g, 100 + good as u32));
                    read_on(&mut g);
                }
                _ => {}
            }
            let to = if j.kind == "letter" { j.what.clone() } else { j.who.clone() };
            if j.kind != "letter" {
                assert_eq!(at(&g), 99, "{} in {t}", w.id);
                g.lead = None;
                g.load_map("hlm_village");
                assert!(g.lead().is_some(), "{}: the way back", w.id);
            }
            let owes = talk(&mut g, &to);
            assert!(g.save.jobs.is_empty(), "{} in {t}: {to} did not take it: {owes:?}", w.id);
            assert!(g.save.follow.is_empty());
            assert!(g.save.gold > gold, "{}", w.id);
            assert!(!g.save.items.contains_key(&j.what), "{}: what was asked for is still there", w.id);
            assert!(g.notes(&t).iter().all(|n| n.work != w.id || n.taken), "it is not asked for again at once");
        }
    }
    println!("{kinds:?}");
    for (k, n) in [("hunt", 20), ("bring", 20), ("fish", 5), ("letter", 20), ("lost", 15), ("cheer", 10), ("bounty", 10)] {
        assert!(kinds.get(k).copied().unwrap_or(0) >= n, "{k}");
    }
}

#[test]
fn pay_is_a_little_better_than_selling() {
    let mut g = game(None);
    let db = g.db.clone();
    for t in towns(&mut g) {
        let level = db.maps[&t].level;
        open_world(&mut g, level.max(3));
        g.load_map(&t);
        let (all, named) = (g.residents(&t), g.writers(&t));
        for w in db.works.values().filter(|w| w.is_job() && g.here_goes(w, &t) && !g.authors(w, &all, &named).is_empty()) {
            for seed in [3, 77, 1234] {
                let Some(j) = g.job_from(w, "hlm_marta", &t, seed) else { continue };
                assert!(j.gold > 0 && j.xp > 0 && j.need > 0);
                if matches!(j.kind.as_str(), "bring" | "fish") {
                    let it = db.items.get(&j.what).unwrap();
                    assert!(it.kind != "key" && it.price > 0, "{}: {}", w.id, j.what);
                    assert!(!db.shops.values().any(|s| s.items.contains(&j.what)), "{}: {} is in the shops", w.id, j.what);
                    let sold = it.price / 2 * j.need;
                    assert!(j.gold > sold, "{}: {} for what sells at {sold}", w.id, j.gold);
                    assert!(j.gold <= sold * 2 + 12 + 3 * level, "{}: {} for what sells at {sold}", w.id, j.gold);
                }
                // Nothing that is far too strong for them, and nobody gets rich in a day.
                if matches!(j.kind.as_str(), "hunt" | "bounty") {
                    let m = db.monsters.get(&j.what).unwrap();
                    assert!(m.level <= level.max(3) + 7, "{} in {t}: level {} at {level}", w.id, m.level);
                    assert!(!m.boss);
                }
                let most = if j.kind == "bounty" { 60 + 18 * level } else { 60 + 12 * level + db.items.get(&j.what).map_or(0, |i| i.price) };
                assert!(j.gold <= most, "{} in {t} (level {level}): {} gold", w.id, j.gold);
                assert!(j.xp <= crate::state::xp_need(level.max(3)), "{}: {} xp at {level}", w.id, j.xp);
                if !j.item.is_empty() {
                    assert!(db.items.get(&j.item).unwrap().price <= 40 + 10 * level);
                }
            }
        }
    }
    // While the tale begins there is only work at home.
    g.save.set("q.mq00", 0);
    g.load_map("hlm_village");
    for d in 0..30 {
        g.save.clock_shift = d * 1440;
        for n in g.notes("hlm_village") {
            assert!(n.job.is_none_or(|j| matches!(j.kind.as_str(), "lost" | "cheer" | "letter")));
        }
    }
}

#[test]
fn a_wanted_one_is_strong_and_can_be_beaten() {
    use crate::battle::{Action, Battle, Outcome};
    let g = game(None);
    let db = g.db.clone();
    for w in db.works.values().filter(|w| w.kind == "bounty") {
        let base = db.monsters.get(&w.what[0]).unwrap();
        let level = base.level + 2;
        let id = format!("famed:{}:{level}:{}", base.id, w.named);
        let m = db.monsters.get(&id).unwrap();
        assert!(m.name == w.named && m.stats[0] > base.stats[0] * 2 && m.sprite == base.sprite);
        let (mut won, mut rounds) = (0, 0);
        for seed in 1..=20 {
            let mut save = Save::default();
            for h in ["wren", "corwin", "saffi", "elowen"].iter().take(if level < 8 { 2 } else { 4 }) {
                save.join(&db, h);
            }
            let tier = ((level + 4) / 5).clamp(1, 10);
            for h in &mut save.heroes {
                h.level = level;
                h.learn(&db.heroes[&h.id]);
                for c in &db.heroes[&h.id].classes {
                    let it = format!("{c}_{tier}");
                    match db.items.get(&it).map(|i| i.kind.as_str()) {
                        Some("weapon") => h.weapon = Some(it),
                        Some("armor") => h.armor = Some(it),
                        _ => {}
                    }
                }
            }
            save.heal_all(&db);
            let mut mons = vec![id.clone()];
            mons.extend(w.with.clone());
            let mut b = Battle::new(&db, &save, &mons, false, 2, seed);
            while b.outcome == Outcome::Going && b.round < 40 {
                let hurt = b.heroes.iter().position(|h| h.alive() && h.hp * 2 < h.max_hp());
                let orders: Vec<Action> = b.heroes.iter().map(|h| match (h.id.as_str(), hurt) {
                    ("elowen", Some(t)) if h.mp >= 4 => Action::Cast { spell: "leaf1".into(), target: t, fair: 0 },
                    ("saffi", _) if h.mp >= 4 => Action::Cast { spell: "ember1".into(), target: 0, fair: 65 },
                    _ => Action::Attack { target: 0 },
                }).collect();
                b.round(&db, &orders);
            }
            won += (b.outcome == Outcome::Won) as i32;
            rounds += b.round;
        }
        println!("{:24} level {level:2}: won {won} of 20 in {} rounds", w.named, rounds as f32 / 20.0);
        assert!(won >= 11, "{}: {won}", w.named);
        assert!(rounds >= 40, "{}: over in {rounds}/20 rounds", w.named);
    }
}

#[test]
fn those_who_are_looked_for_are_met() {
    let mut g = game(None);
    open_world(&mut g, 6);
    g.load_map("brf_town");
    let table = wilds(&g.db, "brf_town").unwrap().1;
    assert!((0..50).all(|_| g.job_prey(&table).is_none()));
    g.debug_job("brf_wolves");
    let met = (0..400).filter(|_| g.job_prey(&table).is_some_and(|m| m.contains(&"margin_wolf".to_string()))).count();
    assert!((120..240).contains(&met), "{met}");
    assert!(g.job_prey("enc_pale").is_none());
    // What is wanted off them is found by who looks for it.
    g.save.jobs.clear();
    g.debug_job("hcl_pelt");
    g.load_map("hcl_city");
    g.debug_job("hcl_pelt");
    let mut fights = 0;
    while g.job_stage("job:0").unwrap() < 99 {
        g.jobs_beaten(&["margin_wolf".into(), "margin_wolf".into()]);
        fights += 1;
        assert!(fights < 30);
    }
}

#[test]
fn the_dead_want_nothing() {
    let mut g = game(None);
    open_world(&mut g, 8);
    g.load_map("brf_town");
    g.debug_job("brf_wolves");
    g.debug_job("brf_marren_letter");
    g.debug_job("brf_hobb_spoon");
    assert_eq!(g.save.jobs.len(), 3);
    g.save.follow = "job:2".into();
    let today = g.today();
    let wolves = g.save.jobs[0].who.clone();
    g.save.dead.insert(wolves.clone(), today);
    // The letter's reader dies as well.
    g.save.dead.insert("brf_silas".into(), today);
    g.load_map("brf_town");
    assert_eq!(g.save.jobs.len(), 1);
    assert_eq!(g.save.follow, "job:0", "the arrow stays with its job");
    assert!(g.save.log.iter().any(|l| l.contains("taken down")));
    for d in 0..40 {
        g.save.clock_shift = d * 1440;
        let notes = g.notes("brf_town");
        assert_eq!(notes.iter().any(|n| n.look == "black"), d < 7, "day {d}");
        for n in notes.iter().filter(|n| n.look != "black") {
            assert!(n.who != wolves && n.who != "brf_silas", "{}", n.work);
            assert!(n.job.as_ref().is_none_or(|j| j.what != "brf_silas" && j.what != wolves));
        }
    }
}

#[test]
fn every_screen_can_be_reached_and_left() {
    let mut g = game(None);
    open_world(&mut g, 8);
    g.debug_go("brf_town", "A");
    g.vm = None;
    g.mode = Mode::Field;
    // The board is touched on the map.
    let (x, y) = g.board_spot().unwrap();
    g.debug_put(x, y + 1);
    g.interact(x, y);
    assert_eq!(g.mode_name(), "board");
    let mut took = 0;
    for day in 0..12 {
        g.save.clock_shift = day * 1440;
        g.board("read");
        let Mode::Board(b) = &g.mode else { panic!() };
        let notes: Vec<bool> = b.notes.iter().map(|n| n.job.is_some() && !n.taken).collect();
        for (k, job) in notes.into_iter().enumerate() {
            if !tap(&mut g, 100 + k as u32) {
                continue;
            }
            g.paint();
            if job && took < MOST {
                assert!(tap(&mut g, 120));
                took += 1;
                assert_eq!(g.save.jobs.len(), took);
                assert!(!tap(&mut g, 100 + k as u32), "only the pin is left");
            } else if job {
                assert!(tap(&mut g, 120));
                assert_eq!(g.save.jobs.len(), MOST, "no more than that at once");
                assert!(tap(&mut g, 121));
            } else {
                assert!(!g.hits.iter().any(|h| h.1 == 120), "there is nothing to take");
                assert!(tap(&mut g, 121));
            }
        }
        assert!(tap(&mut g, 122));
        assert_eq!(g.mode_name(), "field");
    }
    assert_eq!(took, MOST);
    // In the book: look, follow, think better of it.
    g.debug_menu(2);
    assert!(tap(&mut g, 488));
    assert!(tap(&mut g, 471));
    assert!(tap(&mut g, 460));
    assert_eq!(g.save.follow, "job:1");
    assert!(tap(&mut g, 470));
    assert!(tap(&mut g, 461));
    assert_eq!(g.save.jobs.len(), MOST, "asked twice");
    assert!(tap(&mut g, 461));
    assert_eq!(g.save.jobs.len(), MOST - 1);
    assert_eq!(g.save.follow, "job:0");
    assert!(tap(&mut g, 470));
    assert!(tap(&mut g, 483));
    assert!(tap(&mut g, 489), "the skills");
    g.paint();
    for sub in 484..490 {
        assert!(tap(&mut g, sub), "{sub}");
        // Nothing lies over anything else.
        let v = g.hits.clone();
        for (i, a) in v.iter().enumerate() {
            for b in &v[i + 1..] {
                assert!(a.0.right() <= b.0.x || b.0.right() <= a.0.x || a.0.bottom() <= b.0.y || b.0.bottom() <= a.0.y, "{sub}: {a:?} {b:?}");
            }
        }
    }
    // All of it is in the save.
    let b = Save::from_text(&g.save.try_text().unwrap()).unwrap();
    assert_eq!(b.jobs, g.save.jobs);
    assert_eq!(b.board, g.save.board);
}

#[test]
fn now_and_then_somebody_asks() {
    let mut g = game(None);
    open_world(&mut g, 8);
    g.load_map("brf_town");
    let (mut asked, mut talks) = (0, 0);
    for day in 0..40 {
        g.save.clock_shift = day * 1440;
        g.save.jobs.clear();
        for who in ["brf_drover", "brf_carter", "brf_angler", "brf_sergeant", "brf_tollman"] {
            talks += 1;
            let s = g.jobs_talk(who);
            if s.is_empty() {
                continue;
            }
            asked += 1;
            assert_ne!(who, "brf_sergeant", "she has the tale to see to");
            let [Stmt::Say { who: w, .. }, Stmt::Choice(o)] = &s[..] else { panic!("{s:?}") };
            assert_eq!(w, who);
            assert_eq!(o.len(), 2);
            // Yes means yes.
            g.vm = None;
            g.mode = Mode::Field;
            g.run(Rc::new(s.clone()));
            let said = read_on(&mut g);
            assert_eq!(g.save.jobs.len(), 1, "{said:?}");
            assert_eq!(g.save.jobs[0].who, who);
        }
    }
    assert!(asked >= 6 && asked * 5 < talks, "{asked} of {talks}");
}

#[test]
fn what_is_made_by_hand_can_be_asked_for() {
    let mut g = game(None);
    open_world(&mut g, 8);
    g.load_map("brf_town");
    // Nobody asks for more than one can do.
    assert!(makes(&g.db, "cook", 0).len() < makes(&g.db, "cook", 50).len() && !makes(&g.db, "smith", 0).is_empty());
    for kind in ["cook", "smith"] {
        let w = crate::work::Work { id: "x".into(), kind: kind.into(), ..Default::default() };
        let j = g.job_from(&w, "brf_hobb", "brf_town", 5).expect("somebody wants one");
        assert!(makes(&g.db, kind, 1).contains(&j.what) && j.quality == 0, "{j:?}");
    }
    g.take_job(Job { kind: "smith".into(), work: "x".into(), who: "brf_hobb".into(), map: "brf_town".into(), what: "sword_1".into(), need: 1, quality: 1, gold: 90, xp: 5, ..Default::default() });
    g.save.give("sword_1", 1);
    assert_eq!(g.job_stage("job:0"), Some(1), "a plain one will not do");
    g.save.give("sword_1~q3", 1);
    g.save.give("sword_1~q1", 1);
    assert_eq!(g.job_stage("job:0"), Some(99));
    talk(&mut g, "brf_hobb");
    assert!(g.save.jobs.is_empty());
    assert_eq!((g.save.count("sword_1"), g.save.count("sword_1~q1"), g.save.count("sword_1~q3")), (1, 0, 1), "the plainest that will do");
}

/// The words themselves: short enough for their paper, and written as people write.
#[test]
fn the_notes_can_be_read() {
    let mut g = game(None);
    let db = g.db.clone();
    assert!(db.works.len() >= 60);
    let mut seen: BTreeSet<String> = BTreeSet::new();
    let mut small: Vec<String> = Vec::new();
    for w in db.works.values() {
        assert!(seen.insert(w.note.clone()), "{}: written twice", w.id);
        for t in [&w.note, &w.ask, &w.done, &w.read, &w.found, &w.hello, &w.title].into_iter().chain(w.say.iter().flat_map(|s| [&s.0, &s.1])) {
            for bad in ["\u{2014}", "\u{2013}", ";", "[", "testament", "tapestry"] {
                assert!(!t.contains(bad), "{}: {bad:?} in {t:?}", w.id);
            }
        }
        for (big, wide, high) in [(false, 348, 312), (true, 605, 470)] {
            // On the paper that whoever it is writes on.
            let who = w.who.iter().find(|x| db.npcs.contains_key(*x)).cloned().unwrap_or_else(|| db.npcs.values().find(|n| w.who.iter().any(|t| super::life::groups(&n.sprite).contains(&t.as_str()))).map_or("hlm_marta".into(), |n| n.id.clone()));
            let text = w.note.replace("{whats}", "faded murkins").replace("{many}", "faded murkins").replace("{to}", "Korrik Tallystone");
            let n = g.note_of(w, &who, Job { need: 3, gold: 40, text, ..Default::default() });
            let pt = super::paper::size_of(&mut g, &n, wide, high, big);
            if pt < if big { 13.0 } else { 9.5 } {
                small.push(format!("{} {pt}", w.id));
            }
        }
    }
    assert!(small.is_empty(), "written too small: {small:?}");
}
