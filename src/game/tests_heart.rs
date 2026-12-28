//! Friendship, love and marriage: who can be courted, how it grows and ends, and that all of
//! it can be read with a finger.

use super::heart::*;
use super::tests::{game, tap};
use super::*;
use crate::db::walkable;

const ALL: [&str; 8] = ["aldith", "barnaby", "hazel", "hesk", "kessh", "soraya", "thyra", "tobias"];

fn world() -> Game {
    let mut g = game(None);
    g.save.party = vec!["wren".into(), "corwin".into(), "brakka".into(), "saffi".into()];
    for f in super::intro::TAUGHT {
        g.save.set(f, 1);
    }
    g.save.gold = 5000;
    g.forced = Some((12, sky::Weather::Clear));
    g
}

/// The next day, at this hour.
fn day(g: &mut Game, hour: i32) {
    g.save.clock_shift += 1440;
    g.forced = Some((hour, sky::Weather::Clear));
}

/// Read on, with `pick` for the answers (how many there are, and the first words), until
/// there is nothing more to say. What was read.
fn read(g: &mut Game, pick: &mut dyn FnMut(&[String]) -> usize) -> Vec<String> {
    let mut out = Vec::new();
    for _ in 0..400 {
        match &g.mode {
            Mode::Say { pages, page, .. } => {
                out.push(pages[*page].clone());
                g.input(Input::Forward);
            }
            Mode::Choice { labels, .. } => {
                let labels = labels.clone();
                assert!(labels.len() <= 6, "{labels:?}");
                let k = pick(&labels).min(labels.len() - 1);
                out.push(format!("> {}", labels[k]));
                assert!(tap(g, 100 + k as u32), "{labels:?}");
            }
            Mode::Field => return out,
            Mode::Trace(_) => {
                assert!(tap(g, 100));
            }
            Mode::Blot(_) => assert!(tap(g, 700)),
            Mode::Gift(_) => assert!(tap(g, 801)),
            Mode::Fish(_) => assert!(tap(g, 722)),
            Mode::Fight(_) => g.end_fight(true, false, true, true),
            Mode::Shop(_) | Mode::Craft(_) => g.input(Input::Back),
            _ => panic!("{} after {out:?}", g.mode_name()),
        }
    }
    panic!("no end to it: {:?}", &out[out.len() - 8..]);
}

fn first(_: &[String]) -> usize {
    0
}

/// Say the answer that begins like this, else goodbye.
fn say(what: &'static str) -> impl FnMut(&[String]) -> usize {
    move |l| l.iter().position(|a| a.starts_with(what)).unwrap_or(l.len() - 1)
}

fn npc(g: &Game, id: &str) -> String {
    g.db.hearts[id].npc.clone()
}

/// Go where they are now, and speak to them.
fn meet(g: &mut Game, id: &str) {
    let npc = npc(g, id);
    let db = g.db.clone();
    let h = &db.hearts[id];
    let mut maps: Vec<String> = vec![h.haunt.0.clone()];
    maps.extend(db.maps.values().filter(|m| m.ents.iter().any(|e| matches!(&e.kind, EntKind::Npc(i) if *i == npc))).map(|m| m.id.clone()));
    for m in maps {
        g.vm = None;
        g.pending.clear();
        g.mode = Mode::Field;
        g.load_map(&m);
        let at = g.map.ents.iter().find(|e| matches!(&e.kind, EntKind::Npc(i) if *i == npc) && g.ent_live(e)).map(|e| (e.x, e.y));
        if let Some((x, y)) = at {
            let spot = [(0, 1), (1, 0), (-1, 0), (0, -1)].into_iter().map(|(a, b)| (x + a, y + b)).find(|p| g.can_walk(p.0, p.1)).unwrap_or((x, y + 1));
            (g.save.x, g.save.y) = spot;
            g.page = (spot.0.div_euclid(PAGE_W), spot.1.div_euclid(PAGE_H));
            g.debug_act(x, y, "npc");
            return;
        }
    }
    panic!("{id} is nowhere");
}

fn know(g: &Game, id: &str) -> i32 {
    g.save.hearts.get(id).map_or(0, |h| h.know)
}

fn love(g: &Game, id: &str) -> i32 {
    g.save.hearts.get(id).map_or(0, |h| h.love)
}

#[test]
fn only_grown_people_are_courted() {
    let g = game(None);
    let db = &g.db;
    // The list is closed: whoever adds somebody has to come by here, and think.
    assert_eq!(db.hearts.keys().map(|k| k.as_str()).collect::<Vec<_>>(), ALL);
    let who: Vec<&str> = db.hearts.values().map(|h| h.npc.as_str()).collect();
    assert_eq!(who, ["brf_smith", "hcl_stall_fish", "ilv_hazel", "pdw_bask", "tmr_serrak", "zah_spicer", "grv_advocate", "psb_chart_clerk"]);
    for h in db.hearts.values() {
        assert!(h.age >= 21 && h.age >= h.grown, "{}: {}", h.id, h.age);
        assert!(!h.trade.is_empty(), "{}", h.id);
        let n = &db.npcs[&h.npc];
        for s in [&n.sprite, &n.face, &n.name] {
            let s = s.to_lowercase();
            assert!(!s.contains("child") && !s.contains("kid") && !s.contains("tadpole") && !s.contains("hatchling"), "{}: {s}", h.id);
        }
        let groups = life::groups(&n.sprite);
        assert!(groups.contains(&"grown") && !groups.contains(&"child"), "{}: {groups:?}", h.id);
        for never in NEVER {
            assert!(!h.npc.contains(never) && !n.sprite.contains(never), "{}", h.id);
        }
        // Two to three of each kind of place, and no two of a town.
        assert!(db.hearts.values().filter(|o| o.haunt.0 == h.haunt.0).count() == 1);
    }
    assert!(faults(db).is_empty(), "{:?}", faults(db));
}

#[test]
fn the_words_are_plain() {
    let files = crate::data::from_dir(std::path::Path::new(concat!(env!("CARGO_MANIFEST_DIR"), "/data"))).unwrap();
    let mut n = 0;
    for (name, text) in files.iter().filter(|f| f.0.contains("heart")) {
        for (i, l) in text.lines().enumerate().filter(|l| !l.1.starts_with('#')) {
            n += 1;
            for bad in ["\u{2014}", "\u{2013}", "; ", "husband and wife", "(tap", "can now"] {
                assert!(!l.contains(bad), "{name}:{}: {l}", i + 1);
            }
        }
    }
    assert!(n > 3000, "{n}");
}

#[test]
fn every_scene_can_be_read_in_every_way() {
    let mut g = world();
    g.blind = false;
    let db = g.db.clone();
    let mut names: Vec<String> = db.scripts.keys().filter(|s| s.starts_with("hrt_")).cloned().collect();
    names.sort();
    assert!(names.len() >= 8 * SCRIPTS.len());
    let mut boxes = 0;
    for name in names {
        let id = name.split('_').nth(1).unwrap_or("").to_string();
        for way in 0..7usize {
            for i in ["troll_moss", "pearl", "kraken_ink", "rune_chip", "heron_feather", "glass_scale", "toad_helm", "scorpion_tail"] {
                g.save.items.insert(i.into(), 3);
            }
            if db.hearts.contains_key(&id) {
                g.debug_heart(&id, 70, if way % 2 == 0 { SWEET } else { WED });
                g.save.spouse = None;
                g.save.set(&format!("hrt_{id}_want"), (way % 2) as i32);
            }
            for f in ["bar_rub_letter_done", "library_saved"] {
                g.save.set(f, (way % 2) as i32);
            }
            g.save.party = [["wren", "corwin", "brakka", "saffi"], ["wren", "elowen", "nib", "mari"], ["wren", "isolde", "nib", "saffi"]][way % 3].map(String::from).to_vec();
            g.debug_go("brf_town", "A");
            read(&mut g, &mut first);
            let mut turn = way;
            g.debug_run(&name);
            let said = read(&mut g, &mut |l| {
                turn += 1;
                turn % l.len()
            });
            assert!(!said.is_empty(), "{name}");
            // (Those that go by the name of a scene are scenes, and not novels.)
            if way == 0 && ["1", "2", "3", "4", "5"].iter().any(|s| name.ends_with(&format!("_{s}"))) {
                let n = said.iter().filter(|s| !s.starts_with("> ")).count();
                assert!((5..=22).contains(&n), "{name}: {n}");
                boxes += n;
            }
            assert_eq!(g.save.var("hrt_feast"), 0, "{name}");
        }
    }
    println!("{} boxes in a scene", boxes / 40);
}

/// Play through one of them as somebody would who likes them. The days it took to be married.
fn court(g: &mut Game, id: &str) -> i32 {
    g.save.give(SHADE, 1);
    let mut days = 0;
    for _ in 0..80 {
        day(g, 20);
        days += 1;
        for _ in 0..3 {
            meet(g, id);
            let l = love(g, id);
            let dates = g.save.hearts.get(id).map_or(0, |h| h.dates);
            let mut asked = false;
            read(g, &mut |o| {
                let at = |s: &str| o.iter().position(|a| a.starts_with(s));
                if asked {
                    return at("See you").or(at("Never mind")).or(at("Another time")).unwrap_or(0);
                }
                let k = if l < SWEET { at("Would you go out") } else if l == SWEET && dates < 2 { at("Shall we go") } else if l == SWEET { at("Will you marry") } else { at("Shall we do it") };
                asked = k.is_some();
                k.or_else(|| if l == SWEET && dates < 2 { at("Have you got an hour") } else { at("There's something I want") }).or(at("See you")).unwrap_or(0)
            });
            if love(g, id) == WED {
                return days;
            }
        }
    }
    panic!("{id}: {:?}", g.save.hearts.get(id));
}

#[test]
fn each_of_them_can_be_won_and_married() {
    for id in ALL {
        let mut g = world();
        let days = court(&mut g, id);
        println!("{id}: {days} days");
        assert!((8..=40).contains(&days), "{id}: {days}");
        assert_eq!(g.save.spouse, Some(npc(&g, id)));
        assert_eq!(g.save.count(SHADE), 0, "it hangs on the lamp now");
        assert_eq!(g.save.var("hrt_feast"), 0);
        // The save holds it.
        let b = Save::from_text(&g.save.to_text()).unwrap();
        assert_eq!((b.spouse, b.hearts), (g.save.spouse.clone(), g.save.hearts.clone()));
        // They are at home, and nobody can lay hands on them.
        g.forced = Some((13, sky::Weather::Clear));
        meet(&mut g, id);
        let said = read(&mut g, &mut say("See you"));
        assert!(said.iter().any(|s| s.contains("See you")), "{said:?}");
        let i = g.map.ents.iter().position(|e| matches!(&e.kind, EntKind::Npc(n) if *n == g.db.hearts[id].npc) && g.ent_live(e)).unwrap();
        let s = g.sheet_of(i).unwrap().1;
        assert!(s.essential && s.spared);
        g.attack(i);
        assert_eq!(g.mode_name(), "field");
        // Nobody else can be asked now.
        let other = ALL[(ALL.iter().position(|a| *a == id).unwrap() + 1) % ALL.len()];
        g.debug_heart(other, 60, 0);
        g.save.spouse = Some(npc(&g, id));
        g.heart(&format!("{other} say"));
        if let Mode::Field = g.mode {
            g.step_script();
        }
        let Mode::Choice { labels, .. } = &g.mode else { panic!("{}", g.mode_name()) };
        assert!(!labels.iter().any(|l| l.contains("go out")), "{labels:?}");
    }
}

#[test]
fn presents_alone_win_nobody() {
    let mut g = world();
    for id in ALL {
        g.debug_heart(id, 10, 0);
        let loved = g.db.hearts[id].love.clone();
        let mut best = 0;
        for d in 0..60 {
            day(&mut g, 12);
            let i = &loved[d % loved.len()];
            g.save.give(i, 1);
            let had = g.save.count(i);
            g.heart_given(id, i);
            read(&mut g, &mut first);
            assert_eq!(g.save.count(i), had - 1);
            g.heart_given(id, i);
            read(&mut g, &mut first);
            best = best.max(know(&g, id));
        }
        assert!(best < LIKES, "{id}: {best}");
        assert!(best > 15, "{id}: {best}");
        // What they cannot stand, and what is not one's own.
        let was = know(&g, id);
        day(&mut g, 12);
        let bad = g.db.hearts[id].dislike[0].clone();
        g.save.items.insert(bad.clone(), 1);
        g.heart_given(id, &bad);
        read(&mut g, &mut first);
        assert!(know(&g, id) < was, "{id}");
        day(&mut g, 12);
        g.save.items.insert("gemstone".into(), 1);
        g.save.stolen.insert("gemstone".into(), 1);
        g.heart_given(id, "gemstone");
        read(&mut g, &mut first);
        assert_eq!(g.save.count("gemstone"), 1, "{id} does not take stolen goods");
        g.save.stolen.clear();
        g.save.items.remove("gemstone");
    }
}

#[test]
fn it_goes_wrong_as_well() {
    for id in ALL {
        let mut g = world();
        // Too soon.
        g.debug_heart(id, 20, 0);
        g.heart(&format!("{id} asked"));
        g.step_script();
        read(&mut g, &mut first);
        assert_eq!(love(&g, id), 0);
        // Left waiting: only by who was there to play.
        g.debug_heart(id, 60, SWEET);
        g.save.hearts.get_mut(id).unwrap().dates = 0;
        g.forced = Some((12, sky::Weather::Clear));
        g.heart(&format!("{id} go"));
        g.step_script();
        read(&mut g, &mut first);
        assert!(g.save.hearts[id].date > 0, "{id}");
        // One may be late, by a day or two.
        day(&mut g, 12);
        meet(&mut g, id);
        read(&mut g, &mut say("See you"));
        assert!(know(&g, id) >= 60 && g.save.hearts[id].date > 0, "{id}");
        for _ in 0..WAITS {
            day(&mut g, 12);
        }
        let was = know(&g, id);
        meet(&mut g, id);
        let said = read(&mut g, &mut say("See you"));
        let sad = g.db.hearts[id].lines("stood")[0].clone();
        assert!(said.iter().any(|s| sad.contains(&s[..s.len().min(20)])), "{id}: {said:?}");
        assert!(know(&g, id) < was);
        // No shade, no wedding; and not before its time.
        g.debug_heart(id, 50, SWEET);
        for shade in [0, 1] {
            g.save.items.insert(SHADE.into(), shade);
            g.heart(&format!("{id} marry"));
            g.step_script();
            read(&mut g, &mut first);
            assert_eq!(love(&g, id), SWEET, "{id}");
        }
        // Two at once, and a lie about it.
        let other = ALL[(ALL.iter().position(|a| *a == id).unwrap() + 3) % ALL.len()];
        g.debug_heart(other, 60, 0);
        g.heart(&format!("{other} asked"));
        g.step_script();
        read(&mut g, &mut |l| l.iter().position(|a| a.starts_with("That? ")).unwrap_or(0));
        assert_eq!((love(&g, other), love(&g, id)), (SWEET, SWEET));
        day(&mut g, 12);
        meet(&mut g, other);
        read(&mut g, &mut say("See you"));
        assert_eq!(love(&g, other), PARTED, "{other} has heard of {id}");
        // Robbed, and hurt.
        let was = know(&g, id);
        let who = npc(&g, id);
        g.save.taken.insert(format!("wary:{who}"), g.today());
        meet(&mut g, id);
        read(&mut g, &mut say("See you"));
        assert!(know(&g, id) <= was - 10, "{id}");
    }
}

#[test]
fn friends_and_partings() {
    for id in ALL {
        let mut g = world();
        g.debug_heart(id, 60, 0);
        for s in ["5"] {
            g.save.hearts.get_mut(id).unwrap().done.remove(s);
        }
        g.heart(&format!("{id} just"));
        g.step_script();
        read(&mut g, &mut first);
        assert_eq!(love(&g, id), FRIENDS);
        assert_eq!(know(&g, id), 60, "{id} takes it like a grown-up");
        // Friends have a scene of their own, and the same kindnesses.
        for _ in 0..6 {
            // (On some days somebody has a job for one instead.)
            day(&mut g, 20);
            meet(&mut g, id);
            read(&mut g, &mut say("See you"));
        }
        assert!(g.save.hearts[id].done.contains("5f"), "{id}: {:?}", g.save.hearts[id]);
        let items = g.save.items.values().sum::<i32>();
        for _ in 0..8 {
            day(&mut g, 12);
            meet(&mut g, id);
            read(&mut g, &mut say("See you"));
        }
        assert!(g.save.items.values().sum::<i32>() > items, "{id}");
        assert!(g.save.hearts[id].kind_day > 0);
        // Married, and parted.
        g.debug_heart(id, 80, WED);
        assert!(g.save.spouse.is_some());
        g.heart(&format!("{id} end"));
        g.step_script();
        read(&mut g, &mut first);
        assert_eq!((love(&g, id), g.save.spouse.clone()), (PARTED, None), "{id}");
        meet(&mut g, id);
        let said = read(&mut g, &mut say("See you"));
        assert!(said.len() >= 2, "{said:?}");
        // One can thank oneself out of it, too: the other answer changes nothing.
        g.debug_heart(id, 80, WED);
        g.heart(&format!("{id} end"));
        g.step_script();
        read(&mut g, &mut |l| l.len() - 1);
        assert_eq!(love(&g, id), WED, "{id}");
    }
}

#[test]
fn they_have_much_to_say() {
    let mut few = Vec::new();
    let mut g = world();
    let db = g.db.clone();
    for id in ALL {
        let who = npc(&g, id);
        let mine: Vec<_> = db.barks.iter().filter(|b| b.talk && b.who.contains(&who)).collect();
        let wed = format!("heart.{id}.love");
        let home: usize = mine.iter().filter(|b| b.cond.as_ref().is_some_and(|c| { let mut n = Vec::new(); c.names(&mut n); n.contains(&wed) && format!("{c:?}").contains(&format!("Cmp({wed:?}, Eq, 4)")) })).map(|b| b.lines.len()).sum();
        println!("{id}: {home} at home, {} in all", mine.iter().map(|b| b.lines.len()).sum::<usize>());
        if home < 40 {
            few.push(id);
        }
        // Something for every hour and state of things; and seldom the same twice.
        g.debug_heart(id, 90, WED);
        g.save.heard.clear();
        let mut seen = std::collections::BTreeSet::new();
        for h in 0..24 {
            for w in [sky::Weather::Clear, sky::Weather::Rain, sky::Weather::Snow, sky::Weather::Fog] {
                g.forced = Some((h, w));
                seen.insert(g.heart_line(&who).unwrap_or_else(|| panic!("{id} is silent at {h}")));
            }
        }
        assert!(seen.len() >= 18, "{id}: {}", seen.len());
        for (k, l) in [(12, 0), (40, 0), (40, FRIENDS), (60, SWEET), (70, PROMISED)] {
            g.debug_heart(id, k, l);
            assert!(g.heart_line(&who).is_some(), "{id} {k} {l}");
        }
        g.save.spouse = None;
    }
    assert!(few.is_empty(), "fewer than forty lines at home: {few:?}");
}

#[test]
fn the_places_they_go_to() {
    let mut bad: Vec<String> = Vec::new();
    let mut g = world();
    let db = g.db.clone();
    for id in ALL {
        let h = db.hearts[id].clone();
        g.save.hearts.clear();
        let stands = |g: &Game| g.map.ents.iter().filter(|e| matches!(&e.kind, EntKind::Npc(i) if *i == h.npc) && g.ent_live(e)).map(|e| (e.x, e.y)).collect::<Vec<_>>();
        for (map, at) in [(&h.haunt.0, h.haunt.1), (&h.wed.0, h.wed.1), (&h.wed.0, (h.wed.1 .0 + 1, h.wed.1 .1))] {
            assert!(g.load_map(map));
            if !walkable(g.map.tile(at.0, at.1)) || g.map.ents.iter().any(|e| (e.x, e.y) == at && e.sym != '\u{EE00}') {
                bad.push(format!("{id}: {map} {at:?} is {:?}, or somebody stands there", g.map.tile(at.0, at.1)));
                continue;
            }
            // It can be walked to, and nothing is shut off by who stands there.
            let from = g.map.ents.iter().find(|e| matches!(e.kind, EntKind::Mark | EntKind::Warp { .. }) && walkable(g.map.tile(e.x, e.y))).map(|e| (e.x, e.y)).unwrap();
            let mut m = g.map.clone();
            let before = world::reach(&m, from, false);
            let i = |x: i32, y: i32| (y * m.w + x) as usize;
            assert!(before[i(at.0, at.1)], "{id}: {map} {at:?} cannot be reached");
            m.set(at.0, at.1, '#');
            let after = world::reach(&m, from, false);
            for k in 0..before.len() {
                assert!(before[k] == after[k] || k == (at.1 * m.w + at.0) as usize, "{id} stands in the way at {map}: {},{}", k as i32 % m.w, k as i32 / m.w);
            }
            let (px, py) = (at.0.rem_euclid(PAGE_W), at.1.rem_euclid(PAGE_H));
            assert!((1..PAGE_W - 1).contains(&px) && (1..PAGE_H).contains(&py), "{id}: on the seam at {map}");
        }
        if !bad.is_empty() {
            continue;
        }
        // A stranger does not know of it. A friend finds them there, and nowhere else.
        let evening = h.haunt.2 .0 + 1;
        assert!(h.haunt.2 .0 < h.haunt.2 .1 && h.haunt.2 .1 <= 22, "{id}: by ten everybody is at home");
        g.forced = Some((evening, sky::Weather::Clear));
        g.load_map(&h.haunt.0);
        assert!(!stands(&g).contains(&h.haunt.1), "{id}");
        g.debug_heart(id, 20, 0);
        g.load_map(&h.haunt.0);
        assert_eq!(stands(&g), [h.haunt.1], "{id}");
        let homes: Vec<String> = db.maps.values().filter(|m| m.ents.iter().any(|e| matches!(&e.kind, EntKind::Npc(i) if *i == h.npc))).map(|m| m.id.clone()).collect();
        assert_eq!(homes.len(), 1, "{id}: {homes:?}");
        if homes[0] != h.haunt.0 {
            g.load_map(&homes[0]);
            assert!(stands(&g).is_empty(), "{id}");
        }
        g.forced = Some((12, sky::Weather::Clear));
        g.load_map(&homes[0]);
        assert_eq!(stands(&g).len(), 1, "{id}");
        // Out with the hero they are there at any hour, and until one leaves.
        g.debug_go("brf_town", "A");
        g.heart(&format!("{id} meet"));
        assert_eq!((stands(&g), g.map.id.as_str()), (vec![h.haunt.1], h.haunt.0.as_str()), "{id}");
        assert_eq!((g.pos().0 - h.haunt.1 .0).abs() + (g.pos().1 - h.haunt.1 .1).abs(), 1, "{id}");
        if ["barnaby", "hesk"].contains(&id) {
            g.heart(&format!("{id} fish"));
            assert_eq!(g.mode_name(), "fish", "{id}");
            g.mode = Mode::Field;
        }
        g.load_map(&homes[0]);
        assert_eq!(stands(&g).len(), 1, "{id}");
        // What they do at the counter can still be had there.
        g.forced = Some((evening, sky::Weather::Clear));
        meet(&mut g, id);
        read(&mut g, &mut say("See you"));
        meet(&mut g, id);
        let label = h.business.clone();
        let mut had = false;
        read(&mut g, &mut |l| {
            let k = l.iter().position(|a| *a == label);
            had |= k.is_some();
            k.unwrap_or(l.len() - 1)
        });
        assert!(had, "{id}");
    }
    assert!(bad.is_empty(), "{bad:#?}");
}

#[test]
fn a_wedding_has_guests() {
    for id in ALL {
        let mut g = world();
        g.debug_heart(id, 80, PROMISED);
        g.forced = Some((20, sky::Weather::Clear));
        g.heart(&format!("{id} feast"));
        let h = g.db.hearts[id].clone();
        assert_eq!(g.map.id, h.wed.0);
        assert!(g.heart_guests() >= 12, "{id}: {}", g.heart_guests());
        let mut at = std::collections::BTreeSet::new();
        for e in g.map.ents.iter().filter(|e| matches!(e.kind, EntKind::Npc(_)) && g.ent_live(e)) {
            assert!(at.insert((e.x, e.y)), "{id}: two at {},{}", e.x, e.y);
        }
        assert!(!at.contains(&g.pos()));
        g.paint();
        let was = g.pos();
        g.heart(&format!("{id} dance"));
        assert_ne!(g.pos(), was);
        g.heart(&format!("{id} home"));
        assert_eq!(g.save.var("hrt_feast"), 0);
        assert!(g.heart_guests() <= 1);
        let there: Vec<_> = g.map.ents.iter().filter(|e| (e.x, e.y) == g.pos() && g.ent_live(e)).collect();
        assert!(g.can_walk(g.save.x, g.save.y), "{id} {:?} {there:?}", g.map.tile(g.save.x, g.save.y));
    }
}

#[test]
fn the_page_and_the_present() {
    let mut g = world();
    // Nobody yet.
    g.debug_menu(2);
    assert!(tap(&mut g, 490));
    g.paint();
    for (k, id) in ALL.iter().enumerate() {
        g.debug_heart(id, 30 + k as i32 * 8, [0, FRIENDS, SWEET, PROMISED, PARTED, 0, 0, WED][k]);
    }
    g.debug_menu(2);
    assert!(tap(&mut g, 490));
    assert!(tap(&mut g, 407), "a second page of them");
    for tab in 484..490 {
        assert!(tap(&mut g, tab));
        g.paint();
    }
    g.input(Input::Back);
    g.mode = Mode::Field;
    // The items are sorted out as before.
    g.debug_menu(1);
    assert!(tap(&mut g, 490) && tap(&mut g, 491));
    g.mode = Mode::Field;
    for i in ["pearl", "sword_2", "stylus", "tincture", "gemstone", "crow_feather", "flour", "apple", "onion", "salt", "eggs"] {
        g.save.give(i, 2);
    }
    meet(&mut g, "aldith");
    let mut n = 0;
    while !matches!(g.mode, Mode::Gift(_)) {
        match &g.mode {
            Mode::Choice { labels, .. } => {
                let k = labels.iter().position(|l| l.starts_with("I've got something")).unwrap_or(0);
                assert!(tap(&mut g, 100 + k as u32));
            }
            _ => g.input(Input::Forward),
        }
        n += 1;
        assert!(n < 40, "{}", g.mode_name());
    }
    assert!(tap(&mut g, 407) && tap(&mut g, 406));
    let had: i32 = g.save.items.values().sum();
    assert!(tap(&mut g, 811));
    read(&mut g, &mut say("See you"));
    assert_eq!(g.save.items.values().sum::<i32>(), had - 1);
    assert_eq!(g.save.count("stylus"), 2);
}

#[test]
fn a_new_game_knows_nothing_of_it() {
    let mut g = world();
    g.debug_heart("hazel", 90, WED);
    g.debug_heart("kessh", 12, 0);
    let s = g.save.begin_again(&g.db.clone());
    assert!(s.hearts.is_empty() && s.spouse.is_none());
    assert_eq!(s.old_loves.iter().collect::<Vec<_>>(), ["hazel"]);
    g.save.hearts.clear();
    g.save.spouse = None;
    g.save.old_loves = s.old_loves;
    let line = g.db.hearts["hazel"].lines("before")[0].clone();
    meet(&mut g, "hazel");
    let said = read(&mut g, &mut first);
    assert!(line.starts_with(&said[0]), "{said:?}");
    // Only the once.
    day(&mut g, 12);
    meet(&mut g, "hazel");
    assert!(!line.starts_with(&read(&mut g, &mut first)[0]));
}

#[test]
fn what_is_done_for_them_counts() {
    let mut g = world();
    for id in ALL {
        let who = npc(&g, id);
        g.heart_deed(&who);
        assert_eq!(know(&g, id), 4);
        assert!(!g.heart_safe(&who));
        // Spared from the day on which one is close.
        g.debug_heart(id, CLOSE, 0);
        assert!(g.heart_safe(&who));
    }
    // What only they can do.
    g.save.bounty.insert("caldermark".into(), 90);
    g.heart("thyra kind");
    assert_eq!(g.save.bounty["caldermark"], 60);
    let seen = g.save.seen.len();
    g.heart("hesk kind");
    assert!(g.save.seen.len() > seen);
    g.save.heroes[0].hp = 1;
    g.heart("kessh kind");
    assert!(g.save.heroes[0].hp > 1);
}

/// Who is married and has a house lives in it, and nowhere else; also when the room is
/// arranged anew.
#[test]
fn the_spouse_moves_in() {
    let mut g = game(None);
    g.forced = Some((12, crate::game::sky::Weather::Clear));
    let npc = "brf_smith".to_string();
    let here = |g: &Game| g.map.ents.iter().filter(|e| matches!(&e.kind, EntKind::Npc(n) if *n == npc) && g.ent_live(e)).count();
    g.save.spouse = Some(npc.clone());
    g.save.hearts.insert("aldith".into(), Default::default());
    let old = g.spouse_place().expect("they live somewhere");
    g.load_map(&old);
    assert_eq!(here(&g), 1, "at the old place");
    g.debug_home(&["own", "brf"]);
    assert_eq!(g.spouse_place().as_deref(), Some("home_brf"));
    g.load_map("home_brf");
    assert_eq!(here(&g), 1, "in the house");
    g.debug_home(&["put", "home_armchair", "6", "4"]);
    g.debug_home(&["put", "home_chair", "5", "4"]);
    assert_eq!(here(&g), 1, "and still once");
    let at: Vec<(i32, i32)> = g.map.ents.iter().map(|e| (e.x, e.y)).collect();
    assert_eq!(at.iter().collect::<std::collections::BTreeSet<_>>().len(), at.len(), "nobody on top of somebody: {at:?}");
    g.load_map(&old);
    assert_eq!(here(&g), 0, "not in two places");
    // Nor at night, when the others of the town go to bed.
    g.forced = Some((23, crate::game::sky::Weather::Clear));
    g.debug_go("home_brf", "A");
    g.load_map("home_brf");
    assert_eq!(here(&g), 1);
    let ids: Vec<String> = g.db.maps.keys().filter(|m| m.starts_with("brf_")).cloned().collect();
    for m in ids {
        g.load_map(&m);
        assert_eq!(here(&g), 0, "in {m} as well");
    }
}
