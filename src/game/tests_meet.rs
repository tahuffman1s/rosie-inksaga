//! Where the law, pockets, locks, crafts, boards, cards and fish meet each other.

use super::jobs::MOST;
use super::tests::{game, tap};
use super::*;
use crate::db::item_id;
use crate::state::Job;
use std::collections::BTreeSet;

fn read(g: &mut Game) -> String {
    let mut out = String::new();
    for _ in 0..80 {
        g.paint();
        if g.mode_name() != "say" {
            break;
        }
        out.push_str(&g.showing());
        out.push('\n');
        g.input(Input::Forward);
    }
    out
}

fn clear(g: &mut Game) {
    g.mode = Mode::Field;
    g.vm = None;
    g.pending.clear();
    g.notes.clear();
    g.path.clear();
    g.toast = None;
}

fn at(map: &str) -> Game {
    let mut g = game(None);
    g.save.set("q.mq01", 100);
    g.debug_go(map, "A");
    clear(&mut g);
    g.forced = Some((12, super::sky::Weather::Clear));
    g
}

fn who(g: &Game, id: &str) -> usize {
    g.map.ents.iter().position(|e| matches!(&e.kind, EntKind::Npc(n) if n == id)).unwrap_or_else(|| panic!("no {id}"))
}

/// Somebody here who can be killed, has a purse, and is in no uniform.
fn victim(g: &Game) -> usize {
    (0..g.map.ents.len()).find(|i| g.sheet_of(*i).is_some_and(|s| !s.1.essential && !s.1.spared) && !g.is_guard(*i) && g.ent_live(&g.map.ents[*i])).expect("a victim")
}

// ------------------------------------------------------------ what is not theirs

#[test]
fn what_is_worn_is_still_stolen() {
    let mut g = at("brf_town");
    let sword = g.db.items.keys().find(|i| *i == "sword_2").unwrap().clone();
    g.save.give(&sword, 1);
    g.save.stolen.insert(sword.clone(), 1);
    // Put on, a few steps, taken off again: no shop is fooled.
    g.save.give(&sword, -1);
    let old = g.save.heroes[1].weapon.replace(sword.clone());
    g.law_step();
    clear(&mut g);
    g.save.heroes[1].weapon = old.clone();
    g.save.give(&sword, 1);
    assert_eq!(g.hot(&sword), 1);
    // Worn when they are stopped: it goes on the wall with the rest.
    g.save.give(&sword, -1);
    g.save.heroes[1].weapon = Some(sword.clone());
    g.save.bounty.insert("caldermark".into(), 60);
    g.save.gold = 500;
    let i = who(&g, "law_watch_caldermark_1");
    g.law_talk(i);
    let said = read(&mut g);
    assert_eq!(g.mode_name(), "choice", "{said}");
    assert_eq!(g.save.var("law_hot"), 1);
    assert!(tap(&mut g, 100));
    read(&mut g);
    assert_eq!((g.wanted(), g.save.heroes[1].weapon.clone(), g.save.count(&sword)), (0, None, 0));
    assert!(g.save.stolen.is_empty());
}

#[test]
fn a_stolen_thing_that_is_made_better_is_still_stolen() {
    use super::craft::Piece;
    let mut g = at("brf_town");
    g.save.give("sword_2", 1);
    g.save.stolen.insert("sword_2".into(), 1);
    Piece { id: "sword_2".into(), worn: None }.becomes(&mut g, "sword_2~q1");
    assert_eq!(g.hot("sword_2~q1"), 1);
    // Of two, the honest one is taken to the anvil.
    g.save.give("sword_3", 2);
    g.save.stolen.insert("sword_3".into(), 1);
    Piece { id: "sword_3".into(), worn: None }.becomes(&mut g, "sword_3~ember1");
    assert_eq!((g.hot("sword_3"), g.hot("sword_3~ember1")), (1, 0));
}

#[test]
fn a_gift_that_cannot_be_sold_stays_so() {
    let g = game(None);
    for (id, it) in g.db.items.iter().filter(|(_, i)| i.price == 0 && matches!(i.kind.as_str(), "weapon" | "armor" | "charm")) {
        let made = g.db.items.get(&item_id(id, 2, Some(("ember", 3)))).unwrap();
        assert_eq!(made.price, 0, "{}", it.name);
    }
    // And a whistle with a spell on it is a whistle.
    let mut g = g;
    g.save.give("pdw_reed_whistle~leaf1", 1);
    assert_eq!(g.env().var("has.pdw_reed_whistle"), 1);
}

#[test]
fn a_page_that_is_gone_is_not_tapped_on() {
    let mut g = at("brf_town");
    g.save.items.clear();
    let ids: Vec<String> = g.db.items.values().filter(|i| i.kind == "loot" && i.price > 0).map(|i| i.id.clone()).collect();
    for i in &ids[..60] {
        g.save.give(i, 1);
    }
    g.debug_shop("brf_general");
    assert!(tap(&mut g, 601));
    for _ in 0..30 {
        g.input(Input::Forward);
    }
    // All the way down, and each tap sells one.
    for k in (0..60).rev() {
        assert!(tap(&mut g, 610), "{k}");
        assert_eq!(g.save.items.len(), k, "a tap that did nothing");
    }
    for i in &ids[..60] {
        g.save.give(i, 1);
    }
    g.debug_menu(1);
    for _ in 0..30 {
        g.input(Input::Forward);
    }
    assert!(tap(&mut g, 450));
    g.paint();
    let Mode::Menu(m) = &g.mode else { panic!() };
    assert!(!m.note.is_empty(), "it says what it is");
    assert!(tap(&mut g, 406));
    g.paint();
    let Mode::Menu(m) = &g.mode else { panic!() };
    assert!(m.page + 1 < 60usize.div_ceil(8), "one page back is one page back");
}

// ------------------------------------------------------------ people

#[test]
fn who_had_a_hand_in_their_pocket_remembers() {
    let mut g = at("brf_town");
    let i = victim(&g);
    let id = g.sheet_of(i).unwrap().0;
    let (x, y) = (g.map.ents[i].x, g.map.ents[i].y);
    g.debug_put(x, y + 1);
    // A little before midnight.
    g.save.time = 100 * 86_400 - 60;
    g.save.clock_shift = 0;
    g.save.taken.insert(format!("wary:{id}"), g.today());
    g.save.time += 120;
    super::pocket::start(&mut g, i);
    assert_eq!(g.mode_name(), "say", "two seconds later");
    clear(&mut g);
    g.save.time += 3 * 86_400;
    super::pocket::start(&mut g, i);
    assert_eq!(g.mode_name(), "pocket");
    clear(&mut g);
    // Nobody asks a favour of a thief.
    let mut asked = 0;
    for d in 0..400 {
        g.save.time += 86_400;
        g.save.jobs.clear();
        for who in ["brf_drover", "brf_carter", "brf_angler", "brf_tollman"] {
            asked += !g.jobs_talk(who).is_empty() as i32;
            g.save.taken.insert(format!("wary:{who}"), g.today());
        }
        if d == 0 {
            asked = 0;
        }
    }
    assert_eq!(asked, 0);
}

#[test]
fn a_guard_who_was_replaced_is_somebody() {
    let mut g = at("hcl_city");
    // One in uniform with a name of their own, whom the tale can spare.
    let db = g.db.clone();
    let id = db.npcs.values().find(|n| super::life::groups(&n.sprite).contains(&"guard") && !n.id.starts_with("law_") && !folk::sheet(&db, &n.id, 5).essential).unwrap().id.clone();
    g.save.dead.insert(id.clone(), g.today());
    assert!(g.gone(&id) && g.dead(&id));
    g.save.clock_shift += 3 * 1440;
    assert!(!g.gone(&id));
    // They stand there, and so their work is not that of a dead one.
    g.save.jobs = vec![Job { kind: "hunt".into(), who: id.clone(), map: "hcl_city".into(), what: "margin_wolf".into(), need: 3, work: "x".into(), ..Default::default() }];
    g.tidy_jobs();
    assert_eq!(g.save.jobs.len(), 1);
}

#[test]
fn a_new_guard_has_a_purse_of_their_own() {
    let mut g = at("brf_town");
    let i = who(&g, "law_watch_caldermark_1");
    let has = g.belongings(i);
    assert!(!has.is_empty());
    for (id, _) in &has {
        g.save.taken.insert(format!("law_watch_caldermark_1@brf_town:{id}"), g.today());
    }
    assert!(g.belongings(i).is_empty(), "robbed");
    g.attack(i);
    g.end_fight(true, false, false, true);
    clear(&mut g);
    g.save.clock_shift += 2 * 1440;
    assert_eq!(g.belongings(i), has);
}

/// Talk, fish and cook at once: none of the buttons hides another.
#[test]
fn there_is_room_for_the_buttons_in_the_corner() {
    let mut g = game(None);
    let db = g.db.clone();
    g.save.set("taught_fishing", 1);
    g.save.set("taught_sneak", 1);
    let mut n = 0;
    for m in db.maps.values().filter(|m| m.kind != "world") {
        g.load_map(&m.id);
        for i in 0..g.map.w * g.map.h {
            (g.save.x, g.save.y) = (i % g.map.w, i / g.map.w);
            if !crate::db::walkable(g.map.tile(g.save.x, g.save.y)) || g.craft_here().is_none() || n > 60 && g.fishing_spot().is_none() {
                continue;
            }
            n += 1;
            clear(&mut g);
            g.page = (g.save.x.div_euclid(PAGE_W), g.save.y.div_euclid(PAGE_H));
            for folded in [false, true] {
                g.save.settings.folded = folded;
                g.paint();
                assert!(hidden(&g).is_empty(), "{} {:?}: {:?}", m.id, g.pos(), hidden(&g));
            }
        }
    }
    assert!(n > 60);
}

#[test]
fn the_dead_leave_their_key() {
    let mut g = game(None);
    let db = g.db.clone();
    let mut n = 0;
    for m in db.maps.values().filter(|m| m.kind == "interior") {
        g.load_map(&m.id);
        clear(&mut g);
        let Some((id, Some(i))) = g.coffer().and_then(|_| g.coffer_owner()) else { continue };
        if g.sheet_of(i).is_none_or(|s| s.1.essential || s.1.spared) {
            continue;
        }
        n += 1;
        let key = format!("key_{}", m.id);
        (g.save.x, g.save.y) = (g.map.ents[i].x, g.map.ents[i].y + 1);
        g.attack(i);
        g.end_fight(true, false, false, true);
        read(&mut g);
        assert_eq!(g.save.count(&key), 1, "{id} had it round the neck");
        clear(&mut g);
        g.open_coffer();
        assert_eq!(g.mode_name(), "lock");
        assert!(tap(&mut g, 746));
        clear(&mut g);
    }
    assert!(n > 0, "nobody to ask");
}

#[test]
fn another_game_knows_nothing_of_this_one() {
    let dir = std::env::temp_dir().join(format!("inksaga-meet-{}", std::process::id()));
    std::fs::create_dir_all(&dir).unwrap();
    let mut g = at("brf_town");
    g.save_dir = Some(dir.clone());
    g.write_save();
    let i = who(&g, "brf_sergeant");
    g.attack(i);
    g.end_fight(true, false, false, true);
    read(&mut g);
    clear(&mut g);
    let was = who(&g, "brf_sergeant");
    g.crimes.quiet = 99;
    assert!(g.is_down(was));
    assert!(g.load_save());
    assert_eq!(g.crimes.quiet, 0);
    clear(&mut g);
    let i = who(&g, "brf_sergeant");
    g.law_talk(i);
    assert!(g.pending.is_empty(), "she speaks of what never happened");
    std::fs::remove_dir_all(&dir).ok();
}

// ------------------------------------------------------------ work

#[test]
fn whatever_is_asked_for_can_be_made() {
    let mut g = at("brf_town");
    let db = g.db.clone();
    for h in &mut g.save.heroes {
        h.level = 50;
    }
    for skill in [0, 6, 12, 20, 50] {
        g.save.skills.insert("cooking".into(), (skill, 0));
        g.save.skills.insert("smithing".into(), (skill, 0));
        for kind in ["cook", "smith"] {
            for what in super::jobs::makes(&db, kind, 50) {
                let w = crate::work::Work { id: "x".into(), kind: kind.into(), what: vec![what.clone()], ..Default::default() };
                for seed in 0..4 {
                    let Some(j) = g.job_from(&w, "brf_hobb", "brf_town", seed) else { continue };
                    g.save.items.clear();
                    super::craft::give_made(&mut g, &what, 3);
                    assert_eq!(g.job_done(&j), 1, "{what} as good as it gets, for {j:?}");
                }
            }
        }
    }
}

#[test]
fn nobody_is_given_an_enchanted_sword_by_mistake() {
    let mut g = at("brf_town");
    g.save.items.clear();
    g.save.give("sword_3~q3~ember3", 1);
    let j = Job { kind: "smith".into(), who: "brf_hobb".into(), map: "brf_town".into(), what: "sword_3".into(), need: 1, gold: 5, work: "x".into(), ..Default::default() };
    g.save.jobs = vec![j.clone()];
    assert_eq!(g.job_done(&j), 0);
    g.jobs_talk("brf_hobb");
    assert_eq!(g.save.count("sword_3~q3~ember3"), 1);
}

// ------------------------------------------------------------ small games

#[test]
fn who_fishes_gets_better_at_it() {
    let mut g = game(None);
    g.debug_put(32, 11);
    g.blind = true;
    let catch = |g: &mut Game, skill: i32| {
        g.save.skills.insert("fishing".into(), (skill, 0));
        let (mut n, mut long) = (0, 0);
        for _ in 0..300 {
            g.save.fish.clear();
            g.mode = Mode::Field;
            g.go_fishing();
            super::fish::input(g, Input::Tap(0, 0), Some(721));
            for _ in 0..40 {
                super::fish::input(g, Input::Tick, None);
            }
            for _ in 0..80 {
                let Mode::Fish(f) = &g.mode else { panic!() };
                let Some(b) = f.sensible() else { break };
                super::fish::input(g, Input::Tap(0, 0), Some(b as u32));
            }
            for (k, (c, size)) in &g.save.fish {
                n += c;
                let (a, b) = g.db.fish[k].size;
                long += 100 * (size - a) / (b - a).max(1);
            }
        }
        (n, long / n.max(1))
    };
    let new = catch(&mut g, 0);
    assert!(g.skill("fishing") > 0, "nothing was learned");
    let old = catch(&mut g, 50);
    println!("of 300: {new:?} at first, {old:?} after years");
    assert!(old.0 >= new.0 && old.1 > new.1 + 5, "{new:?} {old:?}");
}

#[test]
fn whoever_stops_to_do_something_has_stopped() {
    let mut g = game(None);
    g.debug_put(32, 11);
    g.onward = Some((1, 0));
    g.go_fishing();
    assert!(tap(&mut g, 722));
    assert!(!g.wants_tick(), "off the page they go");
    g.onward = Some((1, 0));
    g.craft("cooking");
    g.input(Input::Back);
    assert!(g.in_field() && !g.wants_tick());
}

/// A few words over the picture go away again, whatever is open.
#[test]
fn a_notice_goes_away() {
    let mut g = at("brf_town");
    let i = who(&g, "law_watch_caldermark_1");
    let open: [(&str, &dyn Fn(&mut Game)); 9] = [
        ("deed", &|g| {
            g.tapped_person(i);
        }),
        ("board", &|g| g.board("read")),
        ("trace", &|g| g.begin_trace("kindle")),
        ("menu", &|g| g.debug_menu(0)),
        ("lock", &|g| g.debug_lock(2)),
        ("craft", &|g| g.craft("cooking")),
        ("blot", &|g| g.debug_cards("drover")),
        ("shop", &|g| g.debug_shop("brf_general")),
        ("pocket", &|g| super::pocket::start(g, i)),
    ];
    for (name, f) in open {
        clear(&mut g);
        f(&mut g);
        assert_eq!(g.mode_name(), name);
        g.toast = Some(("So.".into(), 1));
        g.dirty = Dirty::None;
        g.input(Input::Tick);
        assert!(g.toast.is_none());
        assert_ne!(g.dirty, Dirty::None, "{name}: it stays on the picture");
    }
}

#[test]
fn a_lock_not_touched_yet_can_be_forced() {
    let mut g = at("hlm_village");
    g.save.give("lockpick", 9);
    let force = |g: &mut Game| {
        clear(g);
        g.pick(1);
        g.paint();
        tap(g, 743);
    };
    for _ in 0..3 {
        force(&mut g);
    }
    let left = g.save.count("lockpick");
    force(&mut g);
    assert_eq!(g.save.count("lockpick"), left, "once a day is enough");
    g.debug_go("brf_town", "A");
    let tries = g.save.taken.keys().filter(|k| k.starts_with("force:")).count();
    force(&mut g);
    assert_eq!(g.save.taken.keys().filter(|k| k.starts_with("force:")).count(), tries + 1, "another lock");
}

/// What people say after one had a go at the pot, the anvil or the knife fits how it went.
#[test]
fn they_have_seen_how_it_went() {
    let praise = [("intro_cook", "Nobody will die of it"), ("intro_cook_potboy", "looks like stew"), ("intro_smith_joan", "for a cousin"), ("intro_enchant", "saw how you did"), ("intro_enchant_halla", "straighter than mine")];
    let mut g = game(None);
    g.blind = true;
    for (scene, words) in praise {
        for good in [true, false] {
            clear(&mut g);
            g.debug_run(scene);
            let mut all = String::new();
            for _ in 0..80 {
                g.paint();
                match g.mode_name() {
                    "say" => {
                        all.push_str(&g.showing());
                        all.push('\n');
                        g.input(Input::Forward);
                    }
                    "choice" => assert!(tap(&mut g, 100)),
                    "craft" => {
                        if good {
                            // (How it is done well is tested elsewhere.)
                            g.save.set("won", 1);
                        }
                        g.input(Input::Back);
                    }
                    _ => break,
                }
            }
            assert_eq!(g.mode_name(), "field", "{scene}");
            assert_eq!(all.contains(words), good, "{scene}, {good}:\n{all}");
        }
    }
    // To open the page is not to have made anything; a dish is something.
    g.save.set("won", 1);
    g.save.skills.insert("cooking".into(), (50, 0));
    g.debug_craft("cooking", "porridge.dish_porridge");
    assert_eq!(g.save.var("won"), 0);
    let r = g.db.recipes["porridge.dish_porridge"].clone();
    let mut p = super::craft_cook::Pot::new(&g, r);
    for _ in 0..60 {
        if let super::craft_cook::Do::Serve = p.sensible() {
            break;
        }
        let d = p.sensible();
        p.act(&mut g, d);
    }
    p.input(&mut g, Some(833));
    assert_eq!(g.save.var("won"), 1);
}

#[test]
fn what_lies_in_the_chest_is_not_lost_with_the_tale() {
    let mut g = game(None);
    g.save.jail = Some(crate::state::Jail { evidence: [("sword_3".to_string(), 1), ("tincture".to_string(), 2)].into(), ..Default::default() });
    g.save.items = [("tincture".to_string(), 1)].into();
    let s = g.save.begin_again(&g.db);
    assert_eq!((s.count("sword_3"), s.count("tincture")), (1, 3));
}

// ------------------------------------------------------------ a monkey

struct Monkey {
    x: u64,
}

impl Monkey {
    fn n(&mut self, n: usize) -> usize {
        self.x ^= self.x << 13;
        self.x ^= self.x >> 7;
        self.x ^= self.x << 17;
        (self.x >> 16) as usize % n.max(1)
    }
}

/// What must always hold, whatever was done.
fn sound(g: &Game, seed: u64, i: usize) {
    let at = || format!("seed {seed}, {i}: {} on {}", g.mode_name(), g.map.id);
    assert!(g.save.gold >= 0, "{}", at());
    assert!(g.save.items.iter().all(|(id, n)| (1..=99).contains(n) && g.db.items.get(id).is_some()), "{}: {:?}", at(), g.save.items);
    assert!(g.save.heroes.iter().flat_map(|h| h.worn()).all(|id| g.db.items.get(id).is_some()), "{}", at());
    assert!(g.save.jobs.len() <= MOST, "{}", at());
    assert!(g.save.skills.values().all(|s| (0..=50).contains(&s.0) && s.1 >= 0), "{}: {:?}", at(), g.save.skills);
    assert!(g.save.bounty.values().all(|b| *b >= 0), "{}: {:?}", at(), g.save.bounty);
    let tile = g.map.tile(g.save.x, g.save.y);
    assert!(crate::db::walkable(tile) || tile == '~' && g.map.kind == "world", "{}: in a wall at {:?}", at(), g.pos());
    assert_eq!(g.map.id == super::crime::JAIL, g.save.map == super::crime::JAIL, "{}", at());
    assert!(g.map.id != super::crime::JAIL || g.save.jail.is_some(), "{}: in a cell for nothing", at());
    if g.in_field() {
        assert!(g.vm.is_none() && g.pending.is_empty(), "{}: a scene that nobody goes on with", at());
    }
}

/// Buttons one of which hides a part of another. (The view is under those of the field.)
fn hidden(g: &Game) -> Vec<(u32, u32)> {
    let mut out = Vec::new();
    for (i, a) in g.hits.iter().enumerate() {
        for b in &g.hits[i + 1..] {
            let (p, q) = (a.0, b.0);
            if p.x < q.right() && q.x < p.right() && p.y < q.bottom() && q.y < p.bottom() {
                out.push((a.1, b.1));
            }
        }
    }
    out
}

fn monkey(like: &Game, seed: u64, turns: usize) -> BTreeSet<&'static str> {
    const TOWNS: [&str; 7] = ["brf_town", "hcl_city", "brf_inn", "psb_town", "zah_city", "ilv_city", "grv_city"];
    let mut m = Monkey { x: seed.wrapping_mul(0x9E37_79B9_7F4A_7C15) | 1 };
    let mut g = Game::new(like.db.clone(), like.sprites.clone(), None);
    g.new_game();
    let db = g.db.clone();
    for h in db.heroes.keys() {
        g.save.join(&db, h);
    }
    clear(&mut g);
    g.blind = true;
    for (k, v) in [("q.mq00", 100), ("q.mq01", 100), ("has_ship", 1)] {
        g.save.set(k, v);
    }
    let start = TOWNS.iter().filter(|t| db.maps.contains_key(**t)).nth(m.n(4)).unwrap();
    g.debug_go(start, "A");
    g.save.rng = seed | 1;
    let deft = [0, 25, 50][m.n(3)];
    for (s, ..) in SKILLS {
        g.save.skills.insert(s.into(), (deft, 0));
    }
    for h in &mut g.save.heroes {
        h.level = 1 + m.n(3) as i32 * 20;
    }
    g.save.heal_all(&db);
    let things: Vec<String> = db.items.keys().cloned().collect();
    let mut seen = BTreeSet::new();
    for i in 0..turns {
        if m.n(40) == 0 {
            // Some luck, or some misfortune.
            match m.n(9) {
                0 => g.save.gold += 400,
                1 => g.save.gold = 0,
                2 => g.save.give("lockpick", 3),
                3 => {
                    let r = db.recipes.values().nth(m.n(db.recipes.len())).unwrap();
                    r.need.iter().for_each(|(i, n)| g.save.give(i, *n));
                }
                4 => {
                    let id = &things[m.n(things.len())];
                    let it = &db.items[id];
                    let e = [None, Some(("ember", 3)), Some(("dusk", 1))][m.n(3)].filter(|_| matches!(it.kind.as_str(), "weapon" | "armor" | "charm"));
                    if it.kind != "key" {
                        g.save.give(&item_id(id, m.n(4) as i32, e), 1 + m.n(99) as i32);
                    }
                }
                5 => g.save.clock_shift += m.n(5000) as i32,
                6 => g.save.items.clear(),
                7 => {
                    if let Some(h) = g.hold() {
                        g.save.bounty.insert(h.0.into(), [30, 300, 3000][m.n(3)]);
                    }
                }
                _ => g.save.sneak = !g.save.sneak,
            }
        }
        if g.in_field() && m.n(6) == 0 {
            // What would take long to walk to.
            let near: Vec<usize> = g.people();
            let pick = near.get(m.n(near.len())).copied();
            match m.n(16) {
                0 => g.board("read"),
                1 => g.craft(["cooking", "smithing", "enchanting"][m.n(3)]),
                2 => g.debug_cards("drover"),
                3 => g.pick(1 + m.n(5) as i32),
                4 => g.open_coffer(),
                5 => {
                    let town = TOWNS[m.n(7)];
                    if g.map.id != super::crime::JAIL && db.maps.contains_key(town) {
                        g.debug_go(town, "A");
                    }
                }
                6 => {
                    let s = db.shops.values().nth(m.n(db.shops.len())).unwrap().id.clone();
                    g.debug_shop(&s);
                }
                7 => g.debug_menu(m.n(5)),
                8 => g.debug_run(["intro_cook", "intro_silas_box", "intro_box_try", "intro_enchant", "intro_board", "intro_smith", "law_bed", "intro_kindle", "intro_blot"][m.n(if g.map.id == super::crime::JAIL { 9 } else { 6 })]),
                9 | 10 if pick.is_some() => {
                    g.tapped_person(pick.unwrap());
                }
                11 if pick.is_some() => super::pocket::start(&mut g, pick.unwrap()),
                12 if pick.is_some() => {
                    let e = &g.map.ents[pick.unwrap()];
                    let (x, y) = (e.x, e.y);
                    g.interact(x, y);
                }
                13 if pick.is_some() => g.attack(pick.unwrap()),
                14 => {
                    for y in 0..g.map.h {
                        for x in 0..g.map.w {
                            if g.in_field() && m.n(20) == 0 {
                                g.tapped_thing(x, y);
                            }
                        }
                    }
                }
                _ => {
                    if let Some((x, y)) = g.map.find(['D', 'E', 'X'][m.n(3)]).filter(|_| g.map.id == super::crime::JAIL) {
                        if g.save.var("law_open") == 0 {
                            g.law("unlock");
                        }
                        g.walk_to(x, y);
                    } else {
                        // To the water, if there is any here.
                        let was = (g.pos(), g.page);
                        let (w, all) = (g.map.w, g.map.w * g.map.h);
                        let spot = (0..all).map(|i| (i % w, i / w)).find(|p| {
                            (g.save.x, g.save.y) = *p;
                            crate::db::walkable(g.map.tile(p.0, p.1)) && g.fishing_spot().is_some()
                        });
                        match spot {
                            Some(p) => {
                                g.debug_put(p.0, p.1);
                                g.go_fishing();
                            }
                            None => ((g.save.x, g.save.y), g.page) = was,
                        }
                    }
                }
            }
        }
        g.paint();
        seen.insert(g.mode_name());
        // Pictures of whole pages are looked at now and then only.
        let over = hidden(&g);
        assert!(over.iter().all(|(a, b)| g.mode_name() == "pocket" || (g.mode_name() == "menu" && a == b)) || matches!(g.mode_name(), "menu"), "seed {seed}, {i}: {} hides {over:?}", g.mode_name());
        if g.in_fight() {
            // Fights are the business of others.
            let (won, lost) = [(true, false), (false, true), (false, false)][m.n(3)];
            g.end_fight(won, lost, true, true);
        } else if matches!(g.mode_name(), "title" | "gameover" | "slots" | "namer" | "ending") {
            clear(&mut g);
        } else {
            let hits: Vec<Rect> = g.hits.iter().filter(|h| !(g.mode_name() == "menu" && matches!(h.1, 505 | 426))).map(|h| h.0).collect();
            let to = match m.n(12) {
                0 => Input::Back,
                1 => Input::Forward,
                2 => Input::Tick,
                3 => Input::Tap(m.n(W as usize) as i32, m.n(760) as i32),
                4 => Input::Stroke((0..5).map(|_| (180 + m.n(400) as i32, 330 + m.n(400) as i32)).collect()),
                _ if hits.is_empty() => Input::Forward,
                _ => {
                    let r = hits[m.n(hits.len())];
                    Input::Tap(r.x + r.w as i32 / 2, r.y + r.h as i32 / 2)
                }
            };
            g.input(to);
            g.now_ms += [0, 60, 200, 700, 2500, 40_000][m.n(6)];
            if g.in_field() {
                g.pass([100, 2000][m.n(2)]);
                for _ in 0..m.n(12) {
                    if g.in_field() {
                        g.input(Input::Tick);
                    }
                }
            }
        }
        sound(&g, seed, i);
        if i % 97 == 0 {
            let t = g.save.try_text().expect("it can be written");
            assert_eq!(Save::from_text(&t).expect("and read").try_text().unwrap(), t);
        }
    }
    // Everything can be left again.
    for k in 0..400 {
        if g.in_field() {
            break;
        }
        g.paint();
        if g.in_fight() {
            g.end_fight(true, false, true, true);
            continue;
        }
        g.now_ms += 3000;
        if matches!(g.mode_name(), "say" | "choice") {
            let n = g.choices().max(1);
            if g.choices() == 0 || !tap(&mut g, 100 + m.n(n) as u32) {
                g.input(Input::Forward);
            }
            continue;
        }
        let was = g.mode_name();
        g.input(if k % 3 == 2 { Input::Tick } else { Input::Back });
        if g.mode_name() == was && !g.in_field() {
            g.paint();
            let v: Vec<u32> = g.hits.iter().map(|h| h.1).filter(|h| !matches!(h, 505 | 426)).collect();
            if !v.is_empty() {
                let id = v[m.n(v.len())];
                tap(&mut g, id);
            }
        }
    }
    assert!(g.in_field() || matches!(g.mode_name(), "title" | "slots"), "seed {seed}: no way out of {}", g.mode_name());
    seen
}

#[test]
fn whatever_a_monkey_does() {
    let g = game(None);
    let mut seen = BTreeSet::new();
    let from: u64 = std::env::var("MONKEY").ok().and_then(|s| s.parse().ok()).unwrap_or(1);
    let many: u64 = std::env::var("MONKEYS").ok().and_then(|s| s.parse().ok()).unwrap_or(5);
    for seed in from..from + many {
        seen.extend(monkey(&g, seed, 400));
    }
    println!("{seen:?}");
    if many >= 5 {
        for m in ["blot", "board", "choice", "craft", "deed", "field", "fish", "lock", "menu", "pocket", "say", "shop"] {
            assert!(seen.contains(m), "never came to {m}: {seen:?}");
        }
    }
}
