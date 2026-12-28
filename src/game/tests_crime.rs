//! The law: who sees what, what it costs, the guards, prison and the way out of it.

use super::crime::{Crime, JAIL};
use super::tests::{game, tap};
use super::*;

/// Read on until the player has something to choose, or stands in the field.
fn read(g: &mut Game) -> Vec<String> {
    let mut out = Vec::new();
    for _ in 0..60 {
        g.paint();
        if g.mode_name() != "say" {
            break;
        }
        out.push(g.showing());
        g.input(Input::Forward);
    }
    out
}

/// Take the answer that has this in it.
fn answer(g: &mut Game, with: &str) {
    let Mode::Choice { labels, .. } = &g.mode else { panic!("{} {}", g.mode_name(), g.showing()) };
    let i = labels.iter().position(|l| l.contains(with)).unwrap_or_else(|| panic!("{with}: {labels:?}"));
    assert!(tap(g, 100 + i as u32));
}

fn who(g: &Game, id: &str) -> usize {
    g.map.ents.iter().position(|e| matches!(&e.kind, EntKind::Npc(n) if n == id)).unwrap_or_else(|| panic!("no {id}"))
}

/// Stand beside this person, and quietly.
fn beside(g: &mut Game, id: &str) -> usize {
    let i = who(g, id);
    let (x, y) = (g.map.ents[i].x, g.map.ents[i].y);
    let (dx, dy) = [(0, 1), (1, 0), (-1, 0), (0, -1)].into_iter().find(|d| g.can_walk(x + d.0, y + d.1)).expect("room beside them");
    g.debug_put(x + dx, y + dy);
    g.save.sneak = true;
    g.page = (g.save.x.div_euclid(PAGE_W), g.save.y.div_euclid(PAGE_H));
    i
}

fn town() -> Game {
    let mut g = game(None);
    g.debug_go("brf_town", "A");
    read(&mut g);
    g.mode = Mode::Field;
    g.vm = None;
    g.pending.clear();
    g.forced = Some((12, super::sky::Weather::Clear));
    g
}

/// Alone with the first guard of the town, who looks at the leader.
fn wanted(sum: i32) -> Game {
    let mut g = town();
    g.save.bounty.insert("caldermark".into(), sum);
    let i = who(&g, "law_watch_caldermark_1");
    let (x, y) = (g.map.ents[i].x, g.map.ents[i].y);
    g.facing.insert(i, 0);
    g.debug_put(x, y + 1);
    g.save.sneak = false;
    g.law_step();
    g
}

#[test]
fn the_tale_can_spare_the_dead() {
    // Kill everyone who can be killed, everywhere.
    let g = game(None);
    let db = g.db.clone();
    let mut all: Vec<(String, i32)> = db.maps.values().flat_map(|m| m.ents.iter().filter_map(|e| if let EntKind::Npc(n) = &e.kind { Some((n.clone(), m.level)) } else { None })).collect();
    all.extend(db.dungeons.values().flat_map(|d| d.ents.iter().filter_map(|e| if let EntKind::Npc(n) = &e.1.kind { Some((n.clone(), d.level)) } else { None })));
    let mut g = g;
    for (id, level) in &all {
        if !folk::sheet(&db, id, *level).essential {
            g.save.dead.insert(id.clone(), g.today());
        }
    }
    println!("{} of {} can die", g.save.dead.len(), all.len());
    assert!(g.save.dead.len() > 40, "{}", g.save.dead.len());
    for (id, _) in &all {
        let Some(b) = &db.npcs[id].script else { continue };
        let mut needed = false;
        crate::script::visit(b, &mut |s| needed |= matches!(s, Stmt::Quest(..) | Stmt::Shop(_) | Stmt::Join(_) | Stmt::Inn(_) | Stmt::Give(..) | Stmt::Run(_)));
        if needed {
            assert!(!g.gone(id), "{id} is needed and gone");
        }
    }
    // Whoever is the next step of a main quest is still there.
    for q in db.quests.values().filter(|q| q.kind == "main") {
        for (stage, _) in &q.stages {
            for m in g.guide.next(&q.id, *stage) {
                let Some(map) = db.maps.get(&m.map) else { continue };
                if let Some(e) = map.ents.iter().find(|e| Some(e.sym) == m.sym) {
                    if let EntKind::Npc(n) = &e.kind {
                        assert!(!g.gone(n), "{}: {n}", q.id);
                    }
                }
            }
        }
    }
}

#[test]
fn someone_beside_you_when_you_sneak() {
    let mut g = town();
    let child = g.db.maps["brf_town"].ents.iter().find_map(|e| if let EntKind::Npc(n) = &e.kind { g.db.npcs[n].sprite.contains("child").then(|| n.clone()) } else { None });
    let i = beside(&mut g, "law_watch_caldermark_1");
    let (x, y) = (g.map.ents[i].x, g.map.ents[i].y);
    let at = g.spot_of(x, y);
    g.paint();
    g.input(Input::Tap(at.0, at.1));
    assert_eq!(g.mode_name(), "deed");
    assert!(tap(&mut g, 763));
    assert_eq!(g.mode_name(), "field");
    // To talk is to talk.
    g.tapped_person(i);
    assert!(tap(&mut g, 760));
    assert_eq!(g.mode_name(), "say");
    read(&mut g);
    // A weapon is drawn, and then used.
    g.tapped_person(i);
    assert!(tap(&mut g, 762));
    assert_eq!(g.mode_name(), "deed");
    assert!(tap(&mut g, 762));
    assert_eq!(g.mode_name(), "fight");
    // Nobody can lift a hand against a child: the button does nothing.
    if let Some(c) = child {
        let mut g = town();
        let i = who(&g, &c);
        g.mode = Mode::Field;
        g.debug_put(g.map.ents[i].x, g.map.ents[i].y + 1);
        g.tapped_person(i);
        assert!(!tap(&mut g, 762));
    }
}

#[test]
fn some_die_and_some_get_up() {
    let mut g = town();
    let i = beside(&mut g, "law_watch_caldermark_1");
    let gold = g.save.gold;
    g.attack(i);
    g.end_fight(true, false, false, true);
    let said = read(&mut g).join("\n");
    assert!(said.contains("dead"), "{said}");
    assert!(g.save.gold >= gold);
    assert!(g.gone("law_watch_caldermark_1"));
    // In another town of the country somebody else has that name.
    g.debug_go("hcl_city", "A");
    assert!(!g.gone("law_watch_caldermark_1"));
    g.debug_go("brf_town", "A");
    g.save.clock_shift += 2 * 1440;
    assert!(!g.gone("law_watch_caldermark_1"), "somebody new stands there");
    // The sergeant has things to do in the tale.
    let mut g = town();
    let i = g.people_of("brf_town").into_iter().find(|i| g.sheet_of(*i).is_some_and(|s| s.1.essential && !s.1.spared)).unwrap();
    let id = g.sheet_of(i).unwrap().0;
    beside(&mut g, &id);
    g.attack(i);
    g.end_fight(true, false, false, true);
    read(&mut g);
    assert!(!g.gone(&id) && g.is_down(i));
    assert!(g.wanted() >= 40, "they can tell who it was");
    g.now_ms += 61_000;
    assert!(!g.is_down(i));
}

impl Game {
    fn people_of(&self, map: &str) -> Vec<usize> {
        assert_eq!(self.map.id, map);
        (0..self.map.ents.len()).filter(|i| self.sheet_of(*i).is_some() && self.ent_live(&self.map.ents[*i])).collect()
    }
}

#[test]
fn it_matters_who_looks() {
    let mut g = town();
    let i = who(&g, "law_watch_caldermark_1");
    g.map.ents.retain(|e| !matches!(e.kind, EntKind::Npc(_)) || matches!(&e.kind, EntKind::Npc(n) if n == "law_watch_caldermark_1"));
    let i = i.min(who(&g, "law_watch_caldermark_1"));
    let (x, y) = (g.map.ents[i].x, g.map.ents[i].y);
    let seen = |g: &mut Game, dir: u8, hands: i32, dy: i32| {
        g.debug_put(x, y + dy);
        g.facing.insert(i, dir);
        g.save.skills.insert("hands".into(), (hands, 0));
        let n = (0..300).filter(|_| {
            g.facing.insert(i, dir);
            g.crime(Crime::Theft(20), None)
        });
        n.count()
    };
    g.save.sneak = true;
    let (front, back, deft) = (seen(&mut g, 0, 0, 1), seen(&mut g, 1, 0, 1), seen(&mut g, 0, 50, 1));
    println!("of 300: {front} before their eyes, {back} at their back, {deft} with quick hands");
    assert!(front > 200 && back == 0 && deft < 120 && deft > 20);
    g.save.bounty.clear();
    assert!(g.crime(Crime::Lock, None) || g.wanted() == 0);
    g.save.bounty.clear();
    g.caught(Crime::Pocket, i);
    assert_eq!(g.wanted(), 25);
}

#[test]
fn shelves_are_worth_a_look_now_and_then() {
    // In every house of the game: what is taken is known to be stolen.
    let mut g = game(None);
    let db = g.db.clone();
    let (mut houses, mut things, mut worth) = (0, 0, 0);
    for m in db.maps.values().filter(|m| m.kind == "interior" && m.id != JAIL) {
        g.load_map(&m.id);
        g.mode = Mode::Field;
        if !g.owned() {
            continue;
        }
        houses += 1;
        g.map.ents.retain(|e| !matches!(e.kind, EntKind::Npc(_)) || e.sym == 'Z');
        let one = Ent { sym: 'Z', x: -9, y: -9, kind: EntKind::Npc("law_guard".into()), cond: None, nth: 0 };
        g.map.ents.push(one);
        for i in 0..g.map.w * g.map.h {
            let (x, y) = (i % g.map.w, i / g.map.w);
            (g.save.x, g.save.y) = (x, y + 1);
            let had = (g.save.gold, g.save.items.values().sum::<i32>());
            if g.tapped_thing(x, y) {
                things += 1;
                let got = g.save.items.values().sum::<i32>() - had.1;
                worth += g.save.gold - had.0;
                assert!(got <= 1);
                // Once is enough for some days.
                let n = g.save.items.values().sum::<i32>();
                assert!(g.tapped_thing(x, y));
                assert_eq!(n, g.save.items.values().sum::<i32>());
            }
        }
    }
    println!("{houses} houses, {things} shelves and jars, {worth} gold and {} things in them", g.save.items.values().sum::<i32>());
    assert!(houses > 60 && things > 300);
    assert!(!g.save.stolen.is_empty());
    let hot: i32 = g.save.stolen.keys().map(|i| g.hot(i)).sum();
    assert!(hot > things / 4, "{hot}");
    assert!(worth < things * 12, "it is no living: {worth}");
}

#[test]
fn a_shop_knows_what_is_stolen_and_a_fence_does_not_ask() {
    for (shop, buys) in [("brf_general", false), ("isl_fence", true), ("gld_shop_fence_hcl", true)] {
        let mut g = town();
        g.save.items.clear();
        g.save.give("gemstone", 2);
        g.save.stolen.insert("gemstone".into(), 1);
        let shop = g.db.shops.get(shop).or_else(|| g.db.shops.values().find(|s| !g.fence(&s.id))).unwrap().clone();
        assert_eq!(g.fence(&shop.id), buys);
        g.mode = Mode::Shop(Box::new(menu::ShopUi::new(shop)));
        assert!(tap(&mut g, 601));
        assert!(tap(&mut g, 610));
        assert_eq!(g.save.count("gemstone"), 1, "one of them is honestly theirs");
        tap(&mut g, 610);
        assert_eq!(g.save.count("gemstone"), !buys as i32);
    }
}

#[test]
fn a_guard_stops_you_and_it_can_be_settled() {
    let mut g = wanted(60);
    assert_eq!(g.mode_name(), "say", "stopped");
    g.save.gold = 500;
    g.save.set("law_can_pay", 1);
    g.save.give("gemstone", 1);
    g.save.stolen.insert("gemstone".into(), 1);
    let said = read(&mut g).join("\n");
    assert!(said.contains("60"), "{said}");
    answer(&mut g, "60 gold");
    read(&mut g);
    assert_eq!((g.save.gold, g.wanted(), g.save.count("gemstone")), (440, 0, 0));
    assert_eq!(g.mode_name(), "field");
    // Nothing is wanted, and nobody minds.
    g.law_step();
    assert_eq!(g.mode_name(), "field");
    // Every other answer comes to an end too, however it goes.
    for (sum, with) in [(60, "never touched"), (60, "purse"), (300, "purse"), (60, "out of my way"), (2000, "Lock me up")] {
        for round in 0..6 {
            let mut g = wanted(sum);
            g.save.rng = 7 + round * 991;
            g.save.gold = 5000;
            g.arrest_again();
            read(&mut g);
            answer(&mut g, with);
            read(&mut g);
            if g.mode_name() == "choice" {
                answer(&mut g, "out of my way");
                read(&mut g);
            }
            match g.mode_name() {
                "field" => assert!(g.wanted() == 0 || g.map.id == JAIL, "{with}"),
                "fight" => {
                    g.end_fight(round % 2 == 0, round % 2 == 1, false, true);
                    read(&mut g);
                    assert_eq!(g.mode_name(), "field");
                    assert_eq!(g.map.id == JAIL, round % 2 == 1);
                    assert!(g.wanted() > 0);
                }
                m => panic!("{with}: {m}"),
            }
        }
    }
}

impl Game {
    /// As if the guard had only now come up.
    fn arrest_again(&mut self) {
        self.mode = Mode::Field;
        self.vm = None;
        self.pending.clear();
        self.law_step();
    }
}

#[test]
fn no_scene_is_interrupted_and_no_guard_no_arrest() {
    let mut g = town();
    g.save.bounty.insert("caldermark".into(), 500);
    let i = who(&g, "law_watch_caldermark_1");
    let (x, y) = (g.map.ents[i].x, g.map.ents[i].y);
    g.debug_put(x, y + 1);
    g.vm = Some(Vm::new(Rc::new(Vec::new())));
    g.law_step();
    assert_eq!(g.mode_name(), "field");
    g.vm = None;
    // Another country does not care.
    g.save.bounty.clear();
    g.save.bounty.insert("qasreth".into(), 500);
    g.law_step();
    assert_eq!(g.mode_name(), "field");
    // Nor does an empty street.
    g.save.bounty.insert("caldermark".into(), 500);
    g.map.ents.retain(|e| !matches!(e.kind, EntKind::Npc(_)));
    g.law_step();
    assert_eq!(g.mode_name(), "field");
}

#[test]
fn guards_do_not_say_the_same_thing_twice_running() {
    let db = game(None).db.clone();
    for (hold, ..) in folk::HOLDS {
        for size in ["small", "mid", "big"] {
            let n = db.scripts.keys().filter(|k| k.starts_with(&format!("law_stop_{hold}_{size}_")) || k.starts_with(&format!("law_stop_any_{size}_"))).count();
            assert!(n >= if size == "small" { 5 } else { 3 }, "{hold} {size}: {n}");
        }
        assert!(db.scripts.contains_key(&format!("law_in_{hold}")));
        for k in 1..=2 {
            assert!(db.npcs.contains_key(&format!("law_watch_{hold}_{k}")));
        }
    }
    let mut heard = Vec::new();
    let mut g = wanted(60);
    for _ in 0..5 {
        heard.push(g.showing());
        g.arrest_again();
    }
    heard.sort();
    heard.dedup();
    assert_eq!(heard.len(), 5, "{heard:?}");
}

#[test]
fn prison_is_a_few_days_and_costs_a_little() {
    let mut g = wanted(320);
    let home = (g.map.id.clone(), g.pos());
    let day = g.today();
    g.save.give("gemstone", 2);
    g.save.give("tincture", 3);
    g.save.stolen.insert("gemstone".into(), 1);
    g.save.skills.insert("magic".into(), (4, 10));
    read(&mut g);
    answer(&mut g, "Lock me up");
    read(&mut g);
    assert_eq!((g.map.id.as_str(), g.mode_name()), (JAIL, "field"));
    assert_eq!(g.save.count("tincture"), 0, "in the chest");
    // The bed.
    let (x, y) = g.map.find('S').unwrap();
    assert!(g.fire_at(x, y));
    answer(&mut g, "wait it out");
    read(&mut g);
    assert_eq!((g.map.id.clone(), g.pos()), home);
    assert_eq!(g.today(), day + 3);
    assert_eq!((g.save.count("tincture"), g.save.count("gemstone")), (3, 1));
    assert!(g.save.skills["magic"] == (4, 7) && g.wanted() == 0 && g.save.jail.is_none());
    assert!(g.save.tiles.iter().all(|t| t.0 != JAIL));
}

#[test]
fn one_can_get_out_of_prison() {
    let (mut woken, mut out) = (0, 0);
    for round in 0..40u64 {
        let mut g = wanted(320);
        g.save.give("tincture", 3);
        read(&mut g);
        answer(&mut g, "Lock me up");
        read(&mut g);
        g.save.rng = 77 + round * 12_345;
        // The door is shut, and nothing else leads out.
        let (dx, dy) = g.map.find('D').unwrap();
        assert!(!g.can_walk(dx, dy));
        let far = g.map.find('X').unwrap();
        assert!(world::path(&g.map, g.pos(), far, &|x, y| !g.can_walk(x, y), 4000).is_none());
        // (The lock itself is tested where it is made.)
        g.debug_run("law_door_open");
        read(&mut g);
        assert!(g.can_walk(dx, dy));
        g.save.sneak = round % 4 != 3;
        let chest = g.map.find('E').unwrap();
        for goal in [chest, far] {
            for _ in 0..12 {
                g.walk_to(goal.0, goal.1);
                for _ in 0..60 {
                    if g.mode_name() != "field" || (g.path.is_empty() && g.onward.is_none()) {
                        break;
                    }
                    g.input(Input::Tick);
                }
                let said = read(&mut g);
                if g.mode_name() == "choice" {
                    let Mode::Choice { labels, .. } = &g.mode else { panic!() };
                    if labels[0] == "Out." {
                        answer(&mut g, "Out.");
                        read(&mut g);
                        break;
                    }
                    woken += 1;
                    let l = labels[0].clone();
                    answer(&mut g, &l);
                    read(&mut g);
                    if g.mode_name() == "choice" {
                        answer(&mut g, "Sorry");
                        g.end_fight(true, false, false, true);
                        read(&mut g);
                    }
                } else if goal == chest && !said.is_empty() {
                    break;
                }
            }
        }
        if g.map.id == "brf_town" {
            out += 1;
            assert_eq!(g.save.count("tincture"), 3, "with their things");
            assert!(g.wanted() > 400, "{}", g.wanted());
            assert!(g.save.jail.is_none());
        }
    }
    println!("{out} of 40 got out, and woke him {woken} times");
    assert!(out >= 36 && (4..80).contains(&woken));
}

#[test]
fn what_is_left_in_the_chest_comes_back_in_the_end() {
    let mut g = wanted(150);
    g.save.give("tincture", 3);
    read(&mut g);
    answer(&mut g, "Lock me up");
    read(&mut g);
    // A save in a cell is a save like any other.
    let s = Save::from_text(&g.save.to_text()).unwrap();
    assert!(s.jail.as_ref().is_some_and(|j| j.evidence["tincture"] == 3));
    g.law("out");
    read(&mut g);
    assert_eq!(g.save.count("tincture"), 0);
    g.save.gold = 9999;
    g.crimes.quiet = 0;
    g.arrest_again();
    read(&mut g);
    answer(&mut g, "gold");
    read(&mut g);
    assert_eq!(g.save.count("tincture"), 3);
    assert!(g.save.jail.is_none());
}

#[test]
fn large_towns_have_guards_who_stand_in_nobodys_way() {
    let mut g = game(None);
    let db = g.db.clone();
    let mut posted = 0;
    for m in db.maps.values().filter(|m| m.kind == "town") {
        g.load_map(&m.id);
        let mine: Vec<usize> = (0..g.map.ents.len()).filter(|i| matches!(&g.map.ents[*i].kind, EntKind::Npc(n) if n.starts_with("law_watch"))).collect();
        let first: Vec<(i32, i32)> = mine.iter().map(|i| (g.map.ents[*i].x, g.map.ents[*i].y)).collect();
        println!("{}: {first:?}", m.id);
        g.load_map(&m.id);
        assert!(mine.iter().zip(&first).all(|(i, p)| (g.map.ents[*i].x, g.map.ents[*i].y) == *p), "always the same");
        posted += mine.len();
        let people = (0..g.map.ents.len()).filter(|i| g.sheet_of(*i).is_some() && !g.is_any(*i, &["animal".into()]) && !mine.contains(i)).count();
        if m.level >= 4 && people > 10 && g.hold().is_some() {
            let guards = (0..g.map.ents.len()).filter(|i| g.sheet_of(*i).is_some() && g.is_guard(*i)).count();
            assert!(guards >= 2, "{}: {guards}", m.id);
        } else {
            assert!(mine.is_empty(), "{}", m.id);
        }
        for (x, y) in first {
            for (a, b) in (-1..=1).flat_map(|b| (-1..=1).map(move |a| (a, b))).filter(|d| *d != (0, 0)) {
                assert!(crate::db::walkable(g.map.tile(x + a, y + b)) && !g.solid_ent(x + a, y + b), "{}: {x},{y}", m.id);
            }
        }
    }
    println!("{posted} posted");
    assert!((8..40).contains(&posted));
}

#[test]
fn feelings_come_and_go() {
    let mut g = town();
    for what in ["alert", "question", "heart", "note", "dots", "anger", "sleep", "coin"] {
        assert!(g.sprites.has(&format!("icon.em.{what}")), "{what}");
        g.emote(None, what);
        g.paint();
        assert_eq!(g.bubbles(), 1);
    }
    g.now_ms += 6000;
    // (While something is going on nobody begins anything new.)
    g.vm = Some(Vm::new(Rc::new(Vec::new())));
    g.live();
    assert_eq!(g.bubbles(), 0);
}
