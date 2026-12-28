//! The things beside the road: talk, fish, cards, books, looks, and beginning again.

use super::look::{Look, PARTS};
use super::sky::Weather;
use super::*;

fn game(dir: Option<PathBuf>) -> Game {
    let files = crate::data::from_dir(std::path::Path::new(concat!(env!("CARGO_MANIFEST_DIR"), "/data"))).unwrap();
    let mut g = Game::new(Rc::new(Db::load(&files).0), Rc::new(Sprites::load(&files).0), dir);
    g.new_game();
    let db = g.db.clone();
    for h in db.heroes.keys() {
        g.save.join(&db, h);
    }
    g.vm = None;
    g.pending.clear();
    g.save.set("q.mq00", 100);
    g.debug_go("hlm_village", "A");
    g.mode = Mode::Field;
    g.vm = None;
    g
}

/// Tap the thing of this number, as it was painted.
fn tap(g: &mut Game, id: u32) -> bool {
    g.paint();
    let Some(r) = g.hits.iter().rev().find(|h| h.1 == id).map(|h| h.0) else { return false };
    g.input(Input::Tap(r.x + r.w as i32 / 2, r.y + r.h as i32 / 2));
    true
}

#[test]
fn every_talk_can_be_had() {
    let mut g = game(None);
    let db = g.db.clone();
    assert!(db.chats.len() >= 40, "{}", db.chats.len());
    for c in db.chats.values() {
        g.save.seen.clear();
        // Those who speak in it walk along.
        let mut who = vec!["wren".to_string()];
        crate::script::visit(&c.script, &mut |s| {
            if let Stmt::Say { who: w, .. } = s {
                if db.heroes.contains_key(w) && !who.contains(w) {
                    who.push(w.clone());
                }
            }
        });
        assert!(who.len() <= 4, "{}: too many speak", c.id);
        g.save.party = who;
        g.chat(&c.id);
        g.step_script();
        for _ in 0..60 {
            match g.mode_name() {
                "say" => g.input(Input::Forward),
                "choice" => {
                    let n = g.choices();
                    assert!((2..=3).contains(&n), "{}", c.id);
                    let pick = g.save.steps as usize % n;
                    g.save.steps += 1;
                    assert!(tap(&mut g, 100 + pick as u32), "{}", c.id);
                }
                _ => break,
            }
        }
        assert_eq!(g.mode_name(), "field", "{} does not end", c.id);
        assert!(g.save.seen.contains(&format!("chat.{}", c.id)));
    }
}

#[test]
fn a_talk_is_offered_on_the_road() {
    let mut g = game(None);
    g.save.party = vec!["wren".into(), "corwin".into()];
    g.save.set("corwin_joined", 1);
    g.save.steps = 500;
    assert!(g.corner_now().0);
    assert!(tap(&mut g, 14));
    assert_eq!(g.mode_name(), "say");
    assert!(!g.corner_now().0, "not another at once");
}

#[test]
fn blot_is_a_fair_game() {
    for who in ["drover", "tarry", "orrel"] {
        let mut g = game(None);
        g.save.gold = 1_000_000;
        g.now_unix += 86_400;
        let max = g.db.gamblers[who].max;
        g.debug_cards(who);
        let mut hands = 0;
        while hands < 500 {
            g.save.blot.1 = 0;
            let Mode::Blot(b) = &g.mode else { panic!("{}", g.mode_name()) };
            let next = b.sensible();
            if next == 709 {
                hands += 1;
            }
            assert!(tap(&mut g, next), "{next}");
        }
        // One who only plays their cards neither starves nor grows rich.
        let net = (g.save.gold - 1_000_000) as f32 / (hands * max / 8) as f32;
        println!("{who}: {net:.2} of a small bet a hand");
        assert!((-0.45..0.6).contains(&net), "{who}: {net}");
    }
}

#[test]
fn fish_are_caught_by_who_looks() {
    let mut g = game(None);
    g.debug_put(32, 11);
    g.blind = true;
    let (mut good, mut bad) = (0, 0);
    for round in 0..400 {
        g.mode = Mode::Field;
        g.go_fishing();
        assert!(tap(&mut g, 721));
        for _ in 0..40 {
            g.input(Input::Tick);
        }
        for turn in 0..80 {
            let Mode::Fish(f) = &g.mode else { panic!() };
            let Some(best) = f.sensible() else { break };
            let id = if round % 2 == 0 { best } else { 723 + (round + turn) % 3 };
            assert!(tap(&mut g, id as u32));
        }
        let Mode::Fish(f) = &g.mode else { panic!() };
        if f.landed() {
            if round % 2 == 0 { good += 1 } else { bad += 1 }
        }
    }
    println!("caught of 200: {good} with care, {bad} without");
    assert!(good > 150 && bad < 120 && good > bad + 60, "{good} {bad}");
    assert!(g.save.fish.len() >= 4);
    // The books can be opened with all this in them.
    for sub in 484..488 {
        g.debug_menu(2);
        assert!(tap(&mut g, sub));
        g.paint();
    }
}

#[test]
fn the_monster_book_fills_in() {
    let mut g = game(None);
    let db = g.db.clone();
    for m in db.monsters.keys() {
        g.save.seen.insert(m.clone());
        g.save.beaten.insert(m.clone(), 3);
    }
    g.debug_menu(2);
    assert!(tap(&mut g, 485));
    assert_eq!(super::book::met(&g).len(), db.monsters.len());
    assert!(tap(&mut g, 470));
    g.paint();
    assert!(tap(&mut g, 483), "back to the list");
    // Those of the encounters have a home.
    for e in db.encounters.values() {
        for m in e.groups.iter().flat_map(|g| &g.1) {
            assert!(!super::book::haunts(&db, m).is_empty() || !db.dungeons.values().any(|d| d.enc.as_ref() == Some(&e.id)), "{m}");
        }
    }
}

#[test]
fn a_side_quest_can_be_followed() {
    let mut g = game(None);
    let db = g.db.clone();
    g.save.set("q.mq01", 10);
    let (mut known, mut all) = (0, 0);
    for q in db.quests.values().filter(|q| q.kind != "main") {
        let Some(first) = q.stages.first() else { continue };
        g.save.set(&format!("q.{}", q.id), first.0);
        g.save.follow = q.id.clone();
        assert_eq!(g.followed().unwrap().0, q.id);
        g.lead = None;
        all += 1;
        known += g.lead().is_some() as i32;
        g.save.set(&format!("q.{}", q.id), 100);
        assert_eq!(g.followed().unwrap().0, "mq01", "a finished one is let go");
    }
    println!("the arrow knows the way for {known} of {all} side quests");
    assert!(known * 10 >= all * 7, "{known} of {all}");
}

#[test]
fn last_time_is_told_after_a_while() {
    let dir = tempfile::tempdir().unwrap();
    let mut g = game(Some(dir.path().into()));
    g.write_save();
    g.now_unix += 3600;
    assert!(g.load_save());
    assert_eq!(g.mode_name(), "field");
    g.now_unix += 5 * 3600;
    assert!(g.load_save());
    assert_eq!(g.mode_name(), "recap");
    g.paint();
    g.input(Input::Forward);
    assert_eq!(g.mode_name(), "field");
}

#[test]
fn the_tale_can_be_begun_again() {
    let dir = tempfile::tempdir().unwrap();
    let mut g = game(Some(dir.path().into()));
    let db = g.db.clone();
    for h in &mut g.save.heroes {
        h.level = 50;
    }
    g.save.gold = 777;
    g.save.ended = 2;
    g.save.look = Some(Look { hair: 3, ..Default::default() });
    let key = db.items.values().find(|i| i.kind == "key").unwrap().id.clone();
    g.save.give(&key, 1);
    g.save.give("tincture", 5);
    g.write_save();
    g.mode = Mode::Title;
    assert!(tap(&mut g, 5), "New Game Plus is offered");
    assert!(tap(&mut g, 1));
    assert_eq!(g.save.plus, 0, "asked first");
    assert!(tap(&mut g, 1));
    let s = &g.save;
    assert_eq!((s.plus, s.gold, s.var("q.mq00"), s.count(&key), s.count("tincture")), (1, 777, 0, 0, 5));
    assert_eq!((s.heroes.len(), s.heroes[0].level), (1, 50));
    assert!(s.endings.contains(&2) && s.look.is_some());
    // An old friend comes back as they were.
    g.save.join(&db, "corwin");
    assert_eq!(g.save.hero("corwin").unwrap().level, 50);
    let again = Save::from_text(&g.save.to_text()).expect("it can be written and read");
    assert_eq!((again.plus, again.old_friends.len()), (1, g.save.old_friends.len()));
}

#[test]
fn a_hero_of_ones_own() {
    let mut g = game(None);
    // Every part of every kind is there.
    for (i, (kind, names)) in PARTS.iter().enumerate() {
        for k in 0..names.len() {
            let name = match i {
                1 => format!("mk.head.{k}"),
                2 => format!("mk.eyes.{k}.blink"),
                3 if k > 0 => format!("mk.x.{k}"),
                4 if k < 9 => format!("mk.hair.{k}"),
                6 => format!("mk.map.9.{k}.u"),
                _ => continue,
            };
            assert!(g.sprites.has(&name), "{kind}: {name}");
        }
    }
    let old = g.sprites.get("face.wren").unwrap().clone();
    g.save.heroes[0].bonus = [0; 8];
    g.debug_maker();
    for id in (801..816).step_by(2) {
        assert!(tap(&mut g, id));
    }
    assert!(tap(&mut g, 817) && tap(&mut g, 823));
    let look = g.save.look.expect("a look");
    assert_eq!((look.skin, look.hair, look.cloth), (1, 1, 1));
    assert_eq!(g.save.heroes[0].bonus[0], 8, "tough");
    assert_ne!(g.sprites.get("face.wren").unwrap().px, old.px);
    // And as Wren again.
    g.save.look = None;
    g.dress();
    assert_eq!(g.sprites.get("face.wren").unwrap().px, old.px);
}

#[test]
fn night_weather_and_battles_everywhere() {
    let mut g = game(None);
    let db = g.db.clone();
    let mut themes = std::collections::BTreeSet::new();
    for m in db.maps.values() {
        if !themes.insert(m.theme.clone()) {
            continue;
        }
        for (hour, w) in [(12, Weather::Clear), (23, Weather::Rain), (19, Weather::Snow), (9, Weather::Fog)] {
            g.forced = Some((hour, w));
            g.debug_look(&m.id, 8, 7);
            assert!(g.debug_view(), "{} at {hour}", m.id);
        }
        g.debug_fight(&["blot".to_string()]);
        g.paint();
        assert!(g.debug_view(), "a battle in {}", m.id);
        g.mode = Mode::Field;
    }
    // Weather comes and goes, and mostly it is fine.
    g.forced = None;
    g.debug_look("hlm_village", 8, 7);
    let mut n = std::collections::HashMap::new();
    for _ in 0..1000 {
        g.now_unix += 10_800;
        *n.entry(g.weather()).or_insert(0) += 1;
    }
    println!("{n:?}");
    assert!(n[&Weather::Clear] > 600 && n[&Weather::Rain] > 60 && !n.contains_key(&Weather::Snow));
}
