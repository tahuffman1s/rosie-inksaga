//! Houses of one's own: every one can be bought, reached, entered and left; whatever is put
//! where, nobody is walled in; and nothing that was put in a chest is ever lost.

use super::home::{self, Homes, On, Ui};
use super::home_store;
use super::tests::{game, tap};
use super::*;
use crate::world::{path, reach};

const HOUSES: [&str; 5] = ["brf", "hcl", "psb", "zah", "lst"];

/// The first house, bought, and the leader in it.
fn at_home(id: &str) -> Game {
    let mut g = game(None);
    g.forced = Some((12, sky::Weather::Clear));
    g.debug_home(&["own", id]);
    g.vm = None;
    g.mode = Mode::Field;
    g
}

fn read_on(g: &mut Game) -> Vec<String> {
    let mut out = Vec::new();
    for _ in 0..80 {
        g.paint();
        if g.mode_name() != "say" {
            break;
        }
        out.push(g.showing());
        g.input(Input::Forward);
    }
    out
}

/// People walk about in a scene until there is something to read again.
fn walked(g: &mut Game) {
    while g.mode_name() == "scene" {
        g.now_ms += 140;
        g.input(Input::Tick);
    }
}

fn front(g: &Game) -> (i32, i32) {
    home::room_of(&g.db, &g.map.id).unwrap().front()
}

fn things(g: &Game) -> Vec<String> {
    g.db.lore.pieces.keys().cloned().collect()
}

#[test]
fn every_house_is_sold_and_can_be_lived_in() {
    let mut last = 0;
    let mut prices = Vec::new();
    for id in HOUSES {
        let mut g = game(None);
        let db = g.db.clone();
        g.forced = Some((12, sky::Weather::Clear));
        for (k, v) in [("q.mq01", 100), ("has_ship", 1), ("corwin_joined", 1)] {
            g.save.set(k, v);
        }
        // Whoever sells it stands somewhere, and can be walked up to.
        let sellers: Vec<(String, String)> = db.maps.values().flat_map(|m| m.ents.iter().map(move |e| (m, e))).filter_map(|(m, e)| if let EntKind::Npc(n) = &e.kind { Some((m.id.clone(), n.clone())) } else { None }).filter(|(_, n)| db.npcs[n].script.as_ref().is_some_and(|s| { let mut b = false; crate::script::visit(s, &mut |s| b |= *s == Stmt::Home(format!("buy_{id}"))); b })).collect();
        assert_eq!(sellers.len(), 1, "{id}: {sellers:?}");
        let (town, who) = sellers[0].clone();
        g.load_map(&town);
        let e = g.map.ents.iter().find(|e| matches!(&e.kind, EntKind::Npc(n) if *n == who)).unwrap().clone();
        // The way in is shut until then.
        assert!(!g.map.ents.iter().any(|e| matches!(&e.kind, EntKind::Warp { map, .. } if *map == format!("home_{id}")) && g.ent_live(e)));
        let beside = home::around((e.x, e.y)).into_iter().find(|p| g.can_walk(p.0, p.1)).expect("beside them");
        for (gold, buys) in [(5, false), (99_999, true)] {
            g.mode = Mode::Field;
            g.debug_put(beside.0, beside.1);
            g.save.gold = gold;
            g.interact(e.x, e.y);
            for _ in 0..30 {
                walked(&mut g);
                g.paint();
                match g.mode_name() {
                    "say" => g.input(Input::Forward),
                    "choice" => {
                        let Mode::Choice { labels, bodies } = &g.mode else { panic!() };
                        let buy = bodies.iter().position(|b| b.iter().any(|s| matches!(s, Stmt::Home(_))));
                        assert!(buy.is_none() || buys, "{id}: for nothing");
                        let k = buy.unwrap_or(labels.len() - 1);
                        assert!(tap(&mut g, 100 + k as u32));
                    }
                    _ => break,
                }
            }
            assert_eq!(g.mode_name(), "field", "{id}");
            assert_eq!(g.save.home.own.contains_key(id), buys);
        }
        let price = 99_999 - g.save.gold;
        prices.push(price);
        assert!(price >= 300, "{id}: {price}");
        last = last.max(price);
        // They have gone, and one walks in from where one comes into the town, and out again.
        assert!(!g.map.ents.iter().any(|e| matches!(&e.kind, EntKind::Npc(n) if *n == who) && g.ent_live(e)));
        let home = g.home().unwrap();
        assert_eq!((home.id.as_str(), home.door.0.as_str()), (id, town.as_str()));
        let start = jobs::way_in(&db, &g.map).unwrap();
        let shut = |x: i32, y: i32| !g.can_walk(x, y);
        assert!(path(&g.map, start, (home.door.1, home.door.2), &shut, 20_000).is_some(), "{id}: no way to the door");
        let step = home::around((home.door.1, home.door.2)).into_iter().find(|p| g.can_walk(p.0, p.1)).unwrap();
        g.debug_put(step.0, step.1);
        g.step(home.door.1, home.door.2);
        assert_eq!(g.map.id, home.map, "{id}");
        read_on(&mut g);
        // Two bare rooms: one may sit down in them, or go again.
        if g.mode_name() == "choice" {
            let n = g.choices() as u32;
            assert!(tap(&mut g, 99 + n));
        }
        assert_eq!(g.mode_name(), "field", "{id}");
        let (x, y) = g.pos();
        g.step(home.inside.0, home.inside.1);
        assert_eq!(g.pos(), home.inside, "{id}");
        g.step(x, y);
        assert_eq!((g.map.id.as_str(), g.pos()), (town.as_str(), (home.door.1, home.door.2)), "{id}");
    }
    println!("prices: {prices:?}");
    // The first is for people who have only begun.
    assert!(prices[0] <= 400 && last >= 2000);
}

/// All of a town that could be reached without the houses still can be.
#[test]
fn the_new_doors_and_people_are_in_nobodys_way() {
    let g = game(None);
    for id in ["brf_town", "hcl_wards", "hcl_chandler", "psb_city", "zah_city", "lst_town"] {
        let m = crate::world::build(&g.db, id).unwrap();
        let new: Vec<(i32, i32)> = m.ents.iter().filter(|e| e.sym as u32 >= crate::db::MORE && matches!(e.kind, EntKind::Npc(_))).map(|e| (e.x, e.y)).collect();
        let start = jobs::way_in(&g.db, &m).unwrap();
        let solid: Vec<(i32, i32)> = m.ents.iter().filter(|e| matches!(e.kind, EntKind::Npc(_) | EntKind::Sign(_) | EntKind::Chest { .. })).map(|e| (e.x, e.y)).collect();
        // The same with the new people as walls.
        let mut walled = m.clone();
        for p in &new {
            walled.set(p.0, p.1, '#');
        }
        let (a, b) = (reach(&m, start, false), reach(&walled, start, false));
        for (i, (a, b)) in a.iter().zip(&b).enumerate() {
            let p = (i as i32 % m.w, i as i32 / m.w);
            assert!(a == b || new.contains(&p) || solid.contains(&p), "{id}: {p:?} is cut off");
        }
        assert!(m.ents.iter().filter(|e| matches!(e.kind, EntKind::Warp { .. })).all(|e| b[(e.y * m.w + e.x) as usize]), "{id}");
    }
}

#[test]
fn there_is_enough_to_choose_from() {
    let g = game(None);
    let db = &g.db;
    let on = |o: On| db.lore.pieces.values().filter(|p| p.on == o).count();
    assert!(on(On::Floor) + on(On::Rug) + on(On::Wall) + on(On::Window) >= 50);
    assert!(on(On::Paper) >= 5 && on(On::Boards) >= 4);
    for id in db.lore.pieces.keys() {
        let sold = db.shops.values().any(|s| s.items.contains(id));
        let sent = db.lore.letters.values().any(|l| l.gives.as_ref().is_some_and(|g| g.0 == *id));
        assert!(sold || sent, "{id} is not to be had");
        assert!(!sold || db.items[id].price > 0, "{id} is free");
    }
    // The first house can be lived in for little more than its price.
    let cheap: i32 = ["home_bed_plain", "home_chest", "home_chair"].iter().map(|i| db.items[*i].price).sum();
    assert!(cheap <= 150, "{cheap}");
}

/// Things thrown about by a madman, for a long time, in every house: whatever stands, stands so
/// that one gets to all that is of use.
#[test]
fn nobody_is_walled_in() {
    for (k, id) in HOUSES.iter().enumerate() {
        let mut g = at_home(id);
        g.blind = true;
        let all = things(&g);
        let (mut put, mut refused, mut full) = (0, 0, 0);
        for turn in 0..900 {
            let r = g.save.rand(100);
            let n = g.house_len();
            if r < 62 {
                let item = all[g.save.rand(all.len() as i32) as usize].clone();
                let at = (g.save.rand(17), g.save.rand(13));
                g.save.items.insert(item.clone(), 1);
                match g.debug_put_down(&item, at) {
                    Some(_) => put += 1,
                    None => refused += 1,
                }
            } else if r < 80 && n > 0 {
                let i = g.save.rand(n as i32) as usize;
                let at = (g.save.rand(17), g.save.rand(13));
                let _ = g.debug_move(i, at);
            } else if r < 86 && n > 20 {
                g.debug_take(g.save.steps as usize % n);
            } else {
                // The leader walks about.
                let free: Vec<(i32, i32)> = (0..17 * 15).map(|i| (i % 17, i / 17)).filter(|p| g.can_walk(p.0, p.1)).collect();
                let me = g.pos();
                let to = free[g.save.rand(free.len() as i32) as usize];
                if path(&g.map, me, to, &|x, y| !g.can_walk(x, y), 4000).is_some() {
                    g.debug_put(to.0, to.1);
                }
            }
            let door = home::room_of(&g.db, &g.map.id).unwrap();
            let me = g.pos();
            let out = g.map.ents.iter().find(|e| matches!(e.kind, EntKind::Warp { .. })).map(|e| (e.x, e.y)).unwrap();
            assert!(me == out || path(&g.map, me, out, &|x, y| !g.can_walk(x, y), 4000).is_some(), "{id} turn {turn} {k}: shut in at {me:?}");
            assert!(g.can_walk(door.front().0, door.front().1));
            for p in g.of_use() {
                assert!(home::around(p).iter().any(|n| *n == me || g.can_walk(n.0, n.1) && path(&g.map, me, *n, &|x, y| !g.can_walk(x, y), 4000).is_some()), "{id} turn {turn}: nobody gets to {p:?}");
            }
            full = full.max(g.house_len());
        }
        println!("{id}: {put} put, {refused} refused, {full} at once");
        assert!(put > 25 && full > 20);
    }
}

#[test]
fn a_room_is_arranged_by_tapping() {
    let mut g = at_home("brf");
    g.save.give("home_chair", 2);
    g.save.give("home_paper_rose", 1);
    g.save.give("home_floor_oak", 1);
    g.save.give("home_rug_rag", 1);
    assert!(tap(&mut g, 19));
    assert_eq!(g.mode_name(), "home");
    let at = |g: &mut Game, x: i32, y: i32| {
        g.paint();
        let (x, y) = g.spot_of(x, y);
        g.input(Input::Tap(x, y));
    };
    // Out with a rug, then a chair on it, and another beside it.
    assert!(tap(&mut g, 903));
    let k = 920 + rows_of(&g).iter().position(|i| i == "home_rug_rag").unwrap() as u32;
    assert!(tap(&mut g, k));
    at(&mut g, 6, 7);
    assert_eq!(g.house_len(), 1);
    assert!(tap(&mut g, 903));
    assert!(tap(&mut g, 920));
    at(&mut g, 6, 7);
    assert_eq!((g.house_len(), g.save.count("home_chair")), (2, 1));
    let way = g.debug_piece(1).way;
    assert!(tap(&mut g, 900));
    assert_ne!(g.debug_piece(1).way, way);
    assert!(tap(&mut g, 901));
    at(&mut g, 8, 7);
    assert_eq!((g.house_len(), g.save.count("home_chair")), (3, 0));
    // Moved to where there is room.
    at(&mut g, 9, 8);
    assert_eq!((g.debug_piece(2).x, g.debug_piece(2).y), (9, 8));
    // Tapped twice where a chair stands on a rug: the rug.
    at(&mut g, 6, 7);
    at(&mut g, 6, 7);
    assert!(tap(&mut g, 902));
    assert_eq!((g.house_len(), g.save.count("home_rug_rag")), (2, 1));
    // Paper and floor, and off again.
    assert!(tap(&mut g, 904));
    assert!(tap(&mut g, 920));
    assert_eq!((g.save.count("home_paper_rose"), g.save.home.own["brf"].wall.as_str()), (0, "home_paper_rose"));
    assert!(tap(&mut g, 904));
    assert!(tap(&mut g, 912));
    assert!(tap(&mut g, 920));
    assert_eq!(g.save.home.own["brf"].floor, "home_floor_oak");
    assert!(tap(&mut g, 904));
    assert!(tap(&mut g, 920));
    assert_eq!((g.save.count("home_paper_rose"), g.save.home.own["brf"].wall.as_str()), (1, ""));
    assert!(tap(&mut g, 905));
    assert_eq!(g.mode_name(), "field");
}

fn rows_of(g: &Game) -> Vec<String> {
    g.debug_list(0)
}

#[test]
fn a_chest_keeps_what_is_in_it() {
    let mut g = at_home("brf");
    g.debug_home(&["put", "home_chest", "4", "5"]);
    g.debug_home(&["put", "home_chest", "11", "5"]);
    let (a, b) = (g.debug_piece(0).what, g.debug_piece(1).what);
    assert_ne!(a, b);
    let sword = "sword_3~q2~ember1";
    g.save.give(sword, 1);
    g.save.give("tincture", 12);
    g.save.give("salve", 6);
    g.save.stolen.insert("salve".into(), 2);
    let quest = g.db.items.values().find(|i| i.kind == "key").unwrap().id.clone();
    g.save.give(&quest, 1);
    g.save.gold = 777;
    // By tapping: open it, five at a time, then all.
    g.debug_put(5, 5);
    g.interact(4, 5);
    let press = |g: &mut Game, side: usize, item: &str| {
        let Mode::Home(u) = &g.mode else { panic!("{}", g.mode_name()) };
        let Ui::Store(s) = &**u else { panic!() };
        let k = home_store::rows(g, s, side).iter().position(|r| r.0 == item).unwrap_or_else(|| panic!("no {item}"));
        assert!(tap(g, 1000 + (side * home_store::ROWS + k) as u32), "{item}");
    };
    assert!(tap(&mut g, 964));
    press(&mut g, 0, "tincture");
    assert!(tap(&mut g, 963));
    press(&mut g, 0, "tincture");
    press(&mut g, 0, sword);
    assert!(tap(&mut g, 965));
    press(&mut g, 0, "salve");
    press(&mut g, 0, "gold");
    {
        let c = &g.save.home.chests[&a];
        assert_eq!((c.items["tincture"], c.items[sword], c.items["salve"], c.hot["salve"], c.gold), (6, 1, 6, 2, 777));
        assert_eq!((g.save.gold, g.save.count("tincture"), g.hot("salve")), (0, 6, 0));
        // Nothing of the tale, and nothing in the other.
        let Mode::Home(u) = &g.mode else { panic!() };
        let Ui::Store(s) = &**u else { panic!() };
        assert!(home_store::rows(&g, s, 0).iter().all(|r| r.0 != quest));
        assert!(g.save.home.chests[&b].empty());
    }
    assert_eq!(g.carry(&a, &quest, 1, true), 0);
    // Every filter and every order can be had.
    for id in (970..976).chain([962, 962, 962, 962]) {
        assert!(tap(&mut g, id));
    }
    // A name for it.
    assert!(tap(&mut g, 961));
    for c in [945, 942] {
        assert!(tap(&mut g, c));
    }
    assert!(tap(&mut g, 958));
    assert_eq!(g.save.home.chests[&a].name, "Pm");
    assert!(tap(&mut g, 960));
    assert_eq!(g.mode_name(), "field");
    // Taken up with all that is in it, through a save, and put down in another house.
    g.debug_take(0);
    assert_eq!((g.save.home.packed.len(), g.save.count("home_chest")), (1, 0));
    g.save = Save::from_text(&g.save.to_text()).unwrap();
    g.debug_home(&["own", "psb"]);
    g.mode = Mode::Field;
    assert!(g.debug_put_packed(0, (3, 6)));
    assert_eq!(g.save.home.packed.len(), 0);
    let key = g.debug_piece(0).what;
    assert_eq!(key, a);
    // What is not theirs comes out last, and still is not theirs.
    assert_eq!(g.carry(&key, "salve", 4, false), 4);
    assert_eq!(g.hot("salve"), 0);
    assert_eq!(g.carry(&key, "salve", 4, false), 2);
    assert_eq!(g.hot("salve"), 2);
    // More than the bag holds stays.
    g.save.items.insert("tincture".into(), 97);
    assert_eq!(g.carry(&key, "tincture", 6, false), 2);
    assert_eq!(g.save.home.chests[&key].items["tincture"], 4);
    // An empty one is only a chest again.
    g.debug_home(&["own", "brf"]);
    g.mode = Mode::Field;
    g.debug_take(0);
    assert_eq!((g.save.count("home_chest"), g.save.home.chests.contains_key(&b)), (1, false));
}

/// Things carried to and fro at random: none are lost or made.
#[test]
fn nothing_is_lost_or_made() {
    let mut g = at_home("brf");
    g.blind = true;
    g.debug_home(&["put", "home_chest", "4", "5"]);
    g.debug_home(&["put", "home_chest_oak", "11", "5"]);
    let keys = [g.debug_piece(0).what, g.debug_piece(1).what];
    let items = ["tincture", "salve", "bow_2~q1", "gold"];
    for i in &items[..3] {
        g.save.items.insert(i.to_string(), 80);
        g.save.stolen.insert(i.to_string(), 30);
    }
    g.save.gold = 500;
    let sum = |g: &Game, i: &str| -> (i32, i32) {
        if i == "gold" {
            return (g.save.gold + keys.iter().map(|k| g.save.home.chests[k].gold).sum::<i32>(), 0);
        }
        let of = |m: &std::collections::BTreeMap<String, i32>| m.get(i).copied().unwrap_or(0);
        (of(&g.save.items) + keys.iter().map(|k| of(&g.save.home.chests[k].items)).sum::<i32>(), of(&g.save.stolen) + keys.iter().map(|k| of(&g.save.home.chests[k].hot)).sum::<i32>())
    };
    let was: Vec<(i32, i32)> = items.iter().map(|i| sum(&g, i)).collect();
    for _ in 0..4000 {
        let (k, i, n, into) = (g.save.rand(2) as usize, g.save.rand(4) as usize, g.save.rand(50) + 1, g.save.rand(2) == 0);
        g.carry(&keys[k], items[i], n, into);
        assert_eq!(sum(&g, items[i]), was[i]);
        assert!(g.save.count(items[i]) <= 99 && g.hot(items[i]) <= g.save.count(items[i]));
    }
}

#[test]
fn a_bed_of_ones_own() {
    let mut g = at_home("brf");
    g.forced = None;
    g.debug_home(&["put", "home_bed_plain", "4", "7"]);
    g.save.heroes[0].hp = 1;
    let (gold, before) = (g.save.gold, g.save.clock_shift);
    g.debug_put(5, 7);
    g.interact(4, 7);
    assert_eq!(g.mode_name(), "choice");
    assert!(tap(&mut g, 100));
    for _ in 0..40 {
        g.paint();
        match g.mode_name() {
            "say" => g.input(Input::Forward),
            "choice" => {
                tap(&mut g, 100);
            }
            _ => break,
        }
    }
    let db = g.db.clone();
    assert_eq!(g.save.heroes[0].hp, g.save.heroes[0].stats(&db)[0]);
    assert_eq!((g.save.gold, g.env().hour()), (gold, 7));
    assert!(g.save.clock_shift > before && g.save.clock_shift <= before + 1440);
    // Until evening it is dark, but for the fire; without one a lamp helps.
    let mut g = at_home("psb");
    g.forced = Some((22, sky::Weather::Clear));
    g.home_lay();
    assert_eq!(g.map.dark, 1);
    g.debug_home(&["put", "home_lamp_ship", "3", "6"]);
    assert_eq!(g.map.dark, 0);
}

#[test]
fn one_can_work_at_home() {
    let mut g = at_home("psb");
    for (item, at, what) in [("home_stove", (3, 5), "cooking"), ("home_anvil", (8, 8), "smithing"), ("home_desk", (12, 8), "enchanting")] {
        g.debug_home(&["put", item, &at.0.to_string(), &at.1.to_string()]);
        g.debug_put(at.0, at.1 + 1);
        assert_eq!(g.craft_here().map(|c| c.0), Some(what), "{item}");
        g.interact(at.0, at.1);
        assert_eq!(g.mode_name(), "craft");
        g.mode = Mode::Field;
    }
    // The kitchen of the cottage was there before.
    let mut g = at_home("brf");
    g.debug_put(7, 6);
    assert_eq!(g.craft_here().map(|c| c.0), Some("cooking"));
}

#[test]
fn boards_for_a_fish_and_a_head() {
    let mut g = at_home("brf");
    let fish = g.db.fish.values().next().unwrap().clone();
    g.save.fish.insert(fish.id.clone(), (3, fish.size.1));
    let foes: Vec<String> = g.db.monsters.keys().take(4).cloned().collect();
    for m in &foes {
        g.save.beaten.insert(m.clone(), 5);
    }
    g.debug_home(&["put", "home_fish_board", "4", "4"]);
    g.debug_home(&["put", "home_trophy_board", "8", "4"]);
    assert_eq!(g.debug_piece(0).what, format!("{}:{}", fish.id, fish.size.1));
    let mut seen = std::collections::BTreeSet::new();
    for _ in 0..foes.len() {
        seen.insert(g.debug_piece(1).what);
        g.debug_turn(1);
    }
    assert_eq!(seen.len(), foes.len());
    g.debug_put(4, 5);
    g.interact(4, 4);
    assert!(g.showing().contains(&fish.name), "{}", g.showing());
    g.paint();
}

#[test]
fn the_house_comes_to_life() {
    let mut g = at_home("brf");
    g.forced = None;
    g.save.party = vec!["wren".into(), "corwin".into()];
    for (k, i) in ["home_bed_plain", "home_chair", "home_chair", "home_rug_rag", "home_fern", "home_bookcase"].iter().enumerate() {
        g.debug_home(&["put", i, &(4 + k).to_string(), "7"]);
    }
    let folk = |g: &Game| -> Vec<String> { g.map.ents.iter().filter_map(|e| match &e.kind { EntKind::Npc(n) => Some(n.clone()), EntKind::Thing(t) if t == "home_post" => Some(t.clone()), _ => None }).collect() };
    let door = g.home().unwrap();
    assert!(!folk(&g).iter().any(|f| f == "home_cat" || f == "home_post"));
    let (mut all, mut letters) = (std::collections::BTreeSet::new(), Vec::new());
    for _ in 0..30 {
        g.save.clock_shift += 1440;
        g.debug_go(&door.map, "A");
        read_on(&mut g);
        let here = folk(&g);
        assert!(here.iter().filter(|f| *f != "home_cat" && *f != "home_post").count() <= 2 && !here.contains(&"home_corwin".to_string()));
        all.extend(here);
        // All of them can be spoken to, and nobody stands in the way.
        let places: Vec<(i32, i32, bool)> = g.map.ents.iter().filter(|e| matches!(&e.kind, EntKind::Npc(_)) || matches!(&e.kind, EntKind::Thing(t) if t == "home_post")).map(|e| (e.x, e.y, matches!(e.kind, EntKind::Thing(_)))).collect();
        for (x, y, post) in places {
            let beside = home::around((x, y)).into_iter().find(|n| g.can_walk(n.0, n.1) && path(&g.map, front(&g), *n, &|x, y| !g.can_walk(x, y), 4000).is_some() || *n == front(&g)).expect("a way to them");
            g.debug_put(beside.0, beside.1);
            g.save.dir = facing(x - beside.0, y - beside.1);
            g.interact(x, y);
            let mut said = Vec::new();
            for _ in 0..20 {
                g.paint();
                match g.mode_name() {
                    "say" => {
                        said.push(g.showing());
                        g.input(Input::Forward);
                    }
                    "choice" => {
                        // The cat may stay.
                        assert!(tap(&mut g, 101));
                    }
                    _ => break,
                }
            }
            assert!(!said.is_empty());
            if post {
                assert!(!letters.contains(&said[0]), "the same letter twice");
                letters.push(said[0].clone());
            }
        }
    }
    println!("{all:?}, {} letters", letters.len());
    assert!(all.contains("home_cat") && all.contains("home_saffi") && letters.len() >= 5, "{all:?} {letters:?}");
    // There is a place for one more.
    let at = g.spouse_spot().expect("a place");
    assert!(g.can_walk(at.0, at.1));
}

#[test]
fn a_chest_at_the_inn() {
    let mut g = game(None);
    let db = g.db.clone();
    let mut have = Vec::new();
    for m in db.maps.values().filter(|m| m.kind == "interior") {
        g.load_map(&m.id);
        let Some(e) = g.map.ents.iter().find(|e| matches!(&e.kind, EntKind::Thing(t) if t == "home_box")).cloned() else { continue };
        have.push(m.id.clone());
        // It cuts nothing off.
        let from = jobs::way_in(&db, &g.map).unwrap();
        let mut walled = g.map.clone();
        walled.set(e.x, e.y, '#');
        let (a, b) = (reach(&g.map, from, false), reach(&walled, from, false));
        assert!(a.iter().zip(&b).filter(|(a, b)| a != b).count() <= 1, "{}", m.id);
        assert!(g.coffer() != Some((e.x, e.y)));
    }
    println!("a chest in {have:?}");
    assert!(have.len() >= 8 && have.contains(&"brf_inn".to_string()), "{have:?}");
    g.load_map("brf_inn");
    g.mode = Mode::Field;
    g.save.gold = 40;
    let e = g.map.ents.iter().find(|e| matches!(&e.kind, EntKind::Thing(t) if t == "home_box")).cloned().unwrap();
    g.interact(e.x, e.y);
    read_on(&mut g);
    assert!(tap(&mut g, 100));
    read_on(&mut g);
    assert_eq!((g.mode_name(), g.save.gold), ("home", 10));
    assert!(tap(&mut g, 960));
    g.interact(e.x, e.y);
    assert_eq!((g.mode_name(), g.save.gold), ("home", 10), "it is theirs for good");
    // Whatever becomes of the innkeeper.
    let host = g.map.ents.iter().filter_map(|e| if let EntKind::Npc(n) = &e.kind { Some(n.clone()) } else { None }).collect::<Vec<_>>();
    for h in host {
        g.save.dead.insert(h, 0);
    }
    g.mode = Mode::Field;
    g.load_map("brf_inn");
    assert!(g.map.ents.iter().any(|e| matches!(&e.kind, EntKind::Thing(t) if t == "home_box")));
    assert!(!have.iter().any(|m| m.starts_with("fal_")));
}

#[test]
fn old_saves_and_new_tales() {
    // One from before there were houses.
    let old = Save { gold: 5, ..Save::default() };
    let text: String = old.to_text().split("[home").next().unwrap().to_string();
    assert_eq!(Save::from_text(&text).expect("read").home, Homes::default());
    let mut g = at_home("brf");
    g.debug_home(&["put", "home_chest", "4", "5"]);
    let key = g.debug_piece(0).what;
    g.save.give("sword_3~q2~ember1", 1);
    g.carry(&key, "sword_3~q2~ember1", 1, true);
    g.save.home.had.insert("robin".into());
    let db = g.db.clone();
    let again = Save::from_text(&g.save.begin_again(&db).to_text()).expect("read");
    // The key is still in their pocket, and what they had is where they left it.
    assert_eq!(again.home, g.save.home);
    assert_eq!((again.var("home_own_brf"), again.var("q.mq00")), (1, 0));
}
