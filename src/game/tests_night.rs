//! After ten the streets are empty, everybody sleeps somewhere, and nobody is stuck for it.

use super::sky::Weather;
use super::tests::{game, tap};
use super::*;
use std::collections::BTreeMap;

fn at(g: &mut Game, hour: i32, map: &str) {
    g.forced = Some((hour, Weather::Clear));
    g.vm = None;
    g.pending.clear();
    g.load_map(map);
    g.mode = Mode::Field;
}

fn towns(g: &Game) -> Vec<String> {
    g.db.maps.values().filter(|m| m.kind == "town" && !m.verso && !m.id.starts_with("col_")).map(|m| m.id.clone()).collect()
}

fn folk_here(g: &Game) -> Vec<(String, (i32, i32))> {
    g.map.ents.iter().filter(|e| g.ent_live(e)).filter_map(|e| if let EntKind::Npc(n) = &e.kind { Some((n.clone(), (e.x, e.y))) } else { None }).collect()
}

/// What can be walked to from the door.
fn reached(g: &Game) -> std::collections::HashSet<(i32, i32)> {
    let from = g.map.ents.iter().find(|e| matches!(e.kind, EntKind::Warp { .. } | EntKind::Mark) && g.can_walk(e.x, e.y)).map(|e| (e.x, e.y)).expect("a way in");
    let mut seen = std::collections::HashSet::from([from]);
    let mut todo = vec![from];
    while let Some((x, y)) = todo.pop() {
        for n in [(x + 1, y), (x - 1, y), (x, y + 1), (x, y - 1)] {
            if g.can_walk(n.0, n.1) && seen.insert(n) {
                todo.push(n);
            }
        }
    }
    seen
}

/// Can one stand beside this place, or across a counter from it?
fn beside(g: &Game, seen: &std::collections::HashSet<(i32, i32)>, p: (i32, i32)) -> bool {
    [(1, 0), (-1, 0), (0, 1), (0, -1)].iter().any(|(a, b)| seen.contains(&(p.0 + a, p.1 + b)) || matches!(g.map.tile(p.0 + a, p.1 + b), 'c' | 'm') && seen.contains(&(p.0 + 2 * a, p.1 + 2 * b)))
}

#[test]
fn everybody_sleeps_somewhere() {
    let mut g = game(None);
    let (mut went, mut housed, mut all) = (0, 0, 0);
    for town in towns(&g) {
        at(&mut g, 12, &town);
        let day = folk_here(&g);
        at(&mut g, 23, &town);
        let night = folk_here(&g);
        let map: BTreeMap<String, _> = g.asleep_from(&town).into_iter().collect();
        println!("{town}: {} by day, {} at night, {} in houses", day.len(), night.len(), map.values().filter(|b| b.is_some()).count());
        all += day.len();
        went += day.len() - night.len().min(day.len());
        for (who, _) in &day {
            if night.iter().any(|n| n.0 == *who) {
                continue;
            }
            let Some(Some((room, spot, bed))) = map.get(who).cloned() else {
                assert!(g.only_grumbles(who), "{who} of {town} is nowhere, and may be needed");
                println!("   {who}: behind a locked door");
                continue;
            };
            println!("   {who}: {room} {spot:?}{}", if bed { " bed" } else { "" });
            housed += 1;
            at(&mut g, 23, &room);
            assert!(folk_here(&g).contains(&(who.clone(), spot)), "{who} is not in {room}");
            assert!(beside(&g, &reached(&g), spot), "one cannot get to {who} in {room}");
            let i = g.map.ents.iter().position(|e| (e.x, e.y) == spot && matches!(e.kind, EntKind::Npc(_))).unwrap();
            assert!(g.sleeps(i) && !g.can_see(i));
            g.debug_put(spot.0, spot.1);
            g.paint();
        }
    }
    println!("{went} of {all} leave the street, {housed} of them are in a room");
    assert!(went * 2 > all && housed * 3 > went * 2, "{went} {housed} {all}");
}

/// Whoever sleeps in a room is in nobody's way: what could be walked to by day still can.
#[test]
fn sleepers_block_nothing() {
    let mut g = game(None);
    for town in towns(&g) {
        for room in super::jobs::rooms(&g.db.clone(), &town).into_iter().skip(1) {
            at(&mut g, 12, &room);
            let day = reached(&g);
            let things: Vec<(i32, i32)> = g.map.ents.iter().filter(|e| g.ent_live(e)).map(|e| (e.x, e.y)).filter(|p| day.contains(p) || beside(&g, &day, *p)).collect();
            at(&mut g, 23, &room);
            let night = reached(&g);
            let there: std::collections::HashSet<(i32, i32)> = folk_here(&g).into_iter().map(|f| f.1).collect();
            for p in &day {
                assert!(night.contains(p) || there.contains(p), "{room}: {p:?} is cut off");
            }
            for p in things {
                assert!(night.contains(&p) || beside(&g, &night, p) || there.contains(&p), "{room}: one cannot get to {p:?}");
            }
            for p in there {
                assert!(beside(&g, &night, p) || !beside(&g, &day, p) && !day.contains(&p), "{room}: one cannot get to who is at {p:?}");
            }
        }
    }
}

/// From a map the arrow leads to someone, or something, that is there.
fn led(g: &mut Game, from: &str) -> Result<(), String> {
    let mut map = from.to_string();
    for _ in 0..12 {
        at(g, 23, &map);
        g.lead = None;
        let Some(l) = g.lead() else { return Err(format!("no arrow on {map}")) };
        if l.here {
            let p = l.at.unwrap();
            let live = g.map.ents.iter().any(|e| (e.x, e.y) == p && g.ent_live(e));
            return if live { Ok(()) } else { Err(format!("nobody is at {p:?} of {map}")) };
        }
        let next = if l.edge {
            return Ok(());
        } else {
            g.map.ents.iter().filter(|e| Some((e.x, e.y)) == l.at).find_map(|e| if let EntKind::Warp { map, .. } = &e.kind { Some(map.clone()) } else { None })
        };
        // (By a scene, a thin place or a boat: the first town was left.)
        let Some(next) = next.filter(|n| g.db.maps.contains_key(n)) else { return Ok(()) };
        map = next;
    }
    Err("round and round".into())
}

#[test]
fn every_quest_goes_on_at_night() {
    let mut g = game(None);
    let db = g.db.clone();
    let start = g.save.clone();
    let mut n = 0;
    for q in db.quests.values() {
        for (stage, _) in &q.stages {
            if *stage >= 100 {
                continue;
            }
            for early in [false, true] {
                g.save = start.clone();
                g.new_nights();
                let marks: Vec<crate::guide::Mark> = g.guide.clone().next(&q.id, *stage).into_iter().cloned().collect();
                let begin = |g: &mut Game| {
                    if q.id != "mq00" {
                        g.save.set(&format!("q.{}", q.id), *stage);
                        g.save.follow = q.id.clone();
                    }
                };
                for m in marks.iter().filter(|m| m.sym.is_some() && db.maps.get(&m.map).is_some_and(|d| d.kind == "town" || d.kind == "interior")) {
                    // Is there anyone by day at all, as the world stands in this test?
                    begin(&mut g);
                    at(&mut g, 12, &m.map);
                    g.lead = None;
                    let Some(l) = g.lead().filter(|l| l.here && g.map.ents.iter().any(|e| Some((e.x, e.y)) == l.at && g.ent_live(e))) else { continue };
                    let _ = l;
                    if early {
                        // They had gone to bed before the quest came to them.
                        g.save = start.clone();
                        let town = g.town_here().unwrap_or(m.map.clone());
                        at(&mut g, 23, &town);
                        begin(&mut g);
                    }
                    if let Err(e) = led(&mut g, &m.map) {
                        panic!("{} {stage} (early {early}), from {}: {e}", q.id, m.map);
                    }
                    n += 1;
                }
            }
        }
    }
    println!("{n} ways followed");
    assert!(n > 200);
}

/// The clock of the game itself, on a page that is looked at.
#[test]
fn they_walk_home_and_come_back() {
    let mut g = game(None);
    g.forced = None;
    let set = |g: &mut Game, h: i64, m: i64| {
        let now = g.time().rem_euclid(86_400);
        g.save.time += (h * 3600 + m * 60 - now).rem_euclid(86_400);
    };
    set(&mut g, 21, 50);
    g.vm = None;
    g.load_map("brf_town");
    g.mode = Mode::Field;
    g.debug_put(8, 8);
    g.paint();
    let day = folk_here(&g);
    let seen = |g: &Game| g.people().len();
    let before = seen(&g);
    let go = |g: &mut Game, ms: u64| {
        for _ in 0..ms / 100 {
            g.now_ms += 100;
            g.pass(100);
            if g.toast.is_some() {
                g.input(Input::Tick);
            }
            g.animate();
        }
    };
    go(&mut g, 9_000);
    assert_eq!(folk_here(&g).len(), day.len(), "not yet ten");
    go(&mut g, 2_000);
    assert!(g.walkers() > 0, "they are on their way");
    assert!(seen(&g) + 1 >= before, "nobody is gone in a blink");
    go(&mut g, 60_000);
    println!("{before} on the page, then {}", seen(&g));
    assert!(seen(&g) < before);
    // Over the page and back: nobody waits there any more.
    g.night_over_page();
    assert_eq!(g.walkers(), 0);
    // (The beasts at the fair stay where they are.)
    let folk = |of: Vec<(String, (i32, i32))>| of.iter().filter(|f| !life::groups(&g.db.npcs[&f.0].sprite).contains(&"animal")).count();
    let (night, all) = (folk(folk_here(&g)), folk(day.clone()));
    assert!(night * 2 < all, "{night} of {all}");
    // In the morning all of them are back, where they were.
    set(&mut g, 5, 59);
    go(&mut g, 2_000);
    go(&mut g, 60_000);
    g.night_over_page();
    let names = |mut v: Vec<(String, (i32, i32))>| {
        v.sort();
        v.into_iter().map(|p| p.0).collect::<Vec<_>>()
    };
    assert_eq!(names(folk_here(&g)), names(day));
    // And in a room: the guests come in by the door, and go out by it.
    let rooms: Vec<String> = g.asleep_from("brf_town").into_iter().filter_map(|s| s.1).map(|b| b.0).collect();
    let room = rooms.iter().max_by_key(|r| rooms.iter().filter(|o| o == r).count()).unwrap().clone();
    set(&mut g, 21, 59);
    g.load_map(&room);
    let own = folk_here(&g).len();
    let door = g.map.ents.iter().find(|e| matches!(e.kind, EntKind::Warp { .. })).map(|e| (e.x, e.y)).unwrap();
    let p = reached(&g).into_iter().max_by_key(|p| (p.0 - door.0).abs() + (p.1 - door.1).abs()).unwrap();
    g.debug_put(p.0, p.1);
    go(&mut g, 2_000);
    let come = folk_here(&g).len();
    assert!(come > own && g.walkers() > 0, "{room}: {own} {come}");
    go(&mut g, 40_000);
    assert_eq!(g.walkers(), 0, "{room}: all are in bed {:#?} {} {} {:?}", g.on_their_way(), g.vm.is_some(), g.mode_name(), g.toast);
    set(&mut g, 5, 59);
    go(&mut g, 40_000);
    assert_eq!((g.walkers(), folk_here(&g).len()), (0, own), "{room}");
}

#[test]
fn what_is_said_to_who_wakes_them() {
    let mut g = game(None);
    let db = g.db.clone();
    let (mut shops, mut inns, mut only, mut woken) = (0, 0, 0, 0);
    for town in towns(&g) {
        for room in super::jobs::rooms(&db, &town).into_iter().skip(1) {
            at(&mut g, 23, &room);
            for (id, p) in folk_here(&g) {
                at(&mut g, 23, &room);
                let Some(script) = db.npcs[&id].script.clone() else { continue };
                let (mut sells, mut lets) = (false, false);
                crate::script::visit(&script, &mut |s| {
                    sells |= matches!(s, Stmt::Shop(_));
                    lets |= matches!(s, Stmt::Inn(_));
                });
                let i = g.map.ents.iter().position(|e| (e.x, e.y) == p && g.ent_live(e) && matches!(&e.kind, EntKind::Npc(n) if *n == id)).unwrap();
                let slept = g.sleeps(i);
                if lets {
                    inns += 1;
                    assert!(!g.abed(i), "{id}: an inn is always open");
                }
                g.interact(p.0, p.1);
                if !slept {
                    continue;
                }
                assert_eq!(g.mode_name(), "say", "{id}");
                if g.only_grumbles(&id) {
                    only += 1;
                    assert!(g.vm.is_none(), "{id} of {room} goes back to sleep: {} {slept} {}", g.abed(i), g.showing());
                } else {
                    woken += 1;
                    assert!(g.vm.is_some() || !g.pending.is_empty(), "{id} says what there is to say");
                }
                if sells {
                    shops += 1;
                    // The first answer that leads to the shop.
                    let mut found = false;
                    'tries: for first in 0..5u32 {
                        for _ in 0..30 {
                            match g.mode_name() {
                                "say" | "card" => g.input(Input::Forward),
                                "shop" => {
                                    found = true;
                                    break 'tries;
                                }
                                "choice" => {
                                    let k = first.min(g.choices() as u32 - 1);
                                    assert!(tap(&mut g, 100 + k));
                                }
                                _ => break,
                            }
                        }
                        at(&mut g, 23, &room);
                        g.interact(p.0, p.1);
                    }
                    assert!(found, "{id} does not sell at night");
                }
            }
        }
    }
    println!("{shops} shops, {inns} inns, {only} only grumble, {woken} wake up");
    assert!(shops > 20 && inns >= 10 && only > 20 && woken > 20);
    // Those who are looked for are not in bed.
    g.save.set("q.mq01", 20);
    at(&mut g, 23, "brf_town");
    let marks: Vec<char> = g.guide.clone().next("mq01", 20).iter().filter(|m| m.map == "brf_town").filter_map(|m| m.sym).collect();
    for s in marks {
        assert!(g.map.ents.iter().filter(|e| e.sym == s).any(|e| g.ent_live(e)) || !g.map.ents.iter().any(|e| e.sym == s && e.cond.is_none()), "{s}");
    }
}

/// A job for someone who has gone home leads there; one behind a locked door comes out.
#[test]
fn a_job_finds_them_at_night() {
    let mut g = game(None);
    let mut n = 0;
    for town in towns(&g) {
        at(&mut g, 23, &town);
        for (who, _) in g.asleep_from(&town) {
            for known in [false, true] {
                g.save.jobs.clear();
                g.new_nights();
                at(&mut g, 23, &town);
                g.save.jobs.push(crate::state::Job { kind: "letter".into(), what: who.clone(), who: who.clone(), map: town.clone(), need: 1, ..Default::default() });
                g.save.follow = "job:0".into();
                if known {
                    g.new_nights();
                    at(&mut g, 23, &town);
                }
                g.tidy_jobs();
                if g.save.jobs.is_empty() {
                    // (One cannot go to that town yet.)
                    continue;
                }
                g.lead = None;
                g.call_out();
                let l = g.lead().unwrap_or_else(|| panic!("{who}: no arrow {known} {:?} {:?} {:?}", g.followed(), g.map.id, g.job_lead("job:0").map(|l| l.is_ok())));
                if !l.here {
                    led(&mut g, &town).unwrap_or_else(|e| panic!("{who}: {e}"));
                } else {
                    assert!(g.map.ents.iter().any(|e| Some((e.x, e.y)) == l.at && g.ent_live(e)), "{who}");
                }
                n += 1;
            }
        }
    }
    println!("{n} letters");
    assert!(n > 100, "{n}");
}

/// The whole tale, with the clock standing at eleven at night.
#[test]
#[ignore]
fn the_tale_can_be_read_at_night() {
    let g = game(None);
    let w = crate::solve::walk_at(g.db.clone(), g.sprites.clone(), 400, Some(23));
    for q in ["mq00", "mq01", "mq02", "mq03", "mq04", "mq05", "mq06", "mq07", "mq08", "mq09", "mq10"] {
        assert!(w.quests.get(q).is_some_and(|s| *s >= 100), "{q} (stage {:?})", w.quests.get(q));
    }
    let day = crate::solve::walk_at(g.db.clone(), g.sprites.clone(), 400, Some(12));
    for (q, s) in &day.quests {
        assert!(*s < 100 || w.quests.get(q).copied().unwrap_or(0) >= 100, "{q} is done by day ({s}), and not at night ({:?})", w.quests.get(q));
    }
    assert_eq!(w.endings, day.endings);
}
