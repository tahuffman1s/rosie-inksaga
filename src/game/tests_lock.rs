//! Locks, strongboxes and pockets.

use super::lock::{coffer_at, force, loot, owner, push, short, snaps, GRACE};
use super::tests::{game, tap};
use super::*;
use std::collections::BTreeSet;

/// A small throw of dice for the simulations.
struct Dice(u64);
impl Dice {
    fn roll(&mut self, n: i32) -> i32 {
        self.0 ^= self.0 << 13;
        self.0 ^= self.0 >> 7;
        self.0 ^= self.0 << 17;
        ((self.0 >> 20) % n.max(1) as u64) as i32
    }
}

/// Everything one can get to from the doors: tiles walked on, and things stood beside.
fn reach(m: &Map, people: bool) -> (BTreeSet<(i32, i32)>, BTreeSet<(i32, i32)>) {
    let solid = |x: i32, y: i32| m.ents.iter().any(|e| (e.x, e.y) == (x, y) && match &e.kind {
        EntKind::Thing(_) => true,
        EntKind::Npc(_) | EntKind::Chest { .. } | EntKind::Sign(_) => people,
        _ => false,
    });
    let mut seen = BTreeSet::new();
    let mut todo: Vec<(i32, i32)> = m.ents.iter().filter(|e| matches!(e.kind, EntKind::Warp { .. } | EntKind::Mark | EntKind::Thin { .. })).map(|e| (e.x, e.y)).collect();
    while let Some((x, y)) = todo.pop() {
        if crate::db::walkable(m.tile(x, y)) && !solid(x, y) && seen.insert((x, y)) {
            todo.extend([(x + 1, y), (x - 1, y), (x, y + 1), (x, y - 1)]);
        }
    }
    let mut met = BTreeSet::new();
    for &(x, y) in &seen {
        for (dx, dy) in [(1, 0), (-1, 0), (0, 1), (0, -1)] {
            met.insert((x + dx, y + dy));
            if matches!(m.tile(x + dx, y + dy), 'c' | 'm') {
                met.insert((x + 2 * dx, y + 2 * dy));
            }
        }
    }
    (seen, met)
}

#[test]
fn strongboxes_stand_out_of_the_way() {
    let mut g = game(None);
    let db = g.db.clone();
    // Where scripts put the party down.
    let mut spots: BTreeSet<(String, i32, i32)> = BTreeSet::new();
    let mut look = |b: &Block| {
        crate::script::visit(b, &mut |s| {
            if let Stmt::Warp { map, to } | Stmt::Flip { map, to } | Stmt::Tile { map, at: to, .. } = s {
                if let Some((x, y)) = to.split_once(',') {
                    spots.insert((map.clone(), x.trim().parse().unwrap_or(-1), y.trim().parse().unwrap_or(-1)));
                }
            }
        })
    };
    db.scripts.values().for_each(&mut look);
    db.npcs.values().filter_map(|n| n.script.as_ref()).for_each(&mut look);
    let (mut could, mut have, mut levels) = (0, 0, [0; 6]);
    for (id, def) in &db.maps {
        let m = world::build(&db, id).unwrap();
        let at = coffer_at(&db, &m);
        if def.kind != "interior" {
            assert_eq!(at, None, "{id}");
            continue;
        }
        could += def.ents.iter().any(|e| matches!(e.kind, EntKind::Npc(_))) as i32;
        let Some((x, y)) = at else { continue };
        have += 1;
        let who = owner(&db, def).unwrap();
        assert!(db.items.contains_key(&format!("key_{id}")), "{id}: no key");
        assert!(matches!(m.tile(x, y), '.' | ',' | '_'), "{id}");
        assert!([(1, 0), (-1, 0), (0, 1), (0, -1)].iter().any(|d| matches!(m.tile(x + d.0, y + d.1), '#' | 'v' | '^')), "{id}: against a wall");
        assert!(!spots.contains(&(id.clone(), x, y)), "{id}: a script arrives there");
        for e in &m.ents {
            assert!((e.x - x).abs() > 1 || (e.y - y).abs() > 1, "{id}: beside {:?}", e.kind);
        }
        for (dx, dy) in (-1..=1).flat_map(|a| (-1..=1).map(move |b| (a, b))) {
            assert!(!matches!(m.tile(x + dx, y + dy), '+' | '<' | '>' | 'd'), "{id}: in a doorway");
        }
        let mut with = world::build(&db, id).unwrap();
        with.ents.push(Ent { sym: '\u{E800}', x, y, kind: EntKind::Thing("coffer".into()), cond: None, nth: 0 });
        for people in [false, true] {
            let (a, met) = reach(&m, people);
            let (b, met_with) = reach(&with, people);
            assert!(met_with.contains(&(x, y)), "{id}: it cannot be reached");
            let lost: Vec<_> = a.difference(&b).filter(|p| **p != (x, y)).collect();
            assert!(lost.is_empty(), "{id}: {lost:?} is cut off");
            for e in m.ents.iter().filter(|e| met.contains(&(e.x, e.y))) {
                assert!(met_with.contains(&(e.x, e.y)), "{id}: {:?} is cut off", e.kind);
            }
        }
        // The same after it is loaded, and always the same things in it.
        g.load_map(id);
        assert_eq!(g.coffer(), Some((x, y)), "{id}");
        let l = loot(&db, id, def.level, &who);
        assert_eq!(l, loot(&db, id, def.level, &who));
        assert!(l.0 > 0 && !l.1.is_empty(), "{id}: {l:?}");
        let lock = super::lock::lock_level(&db, id, def.level, &who);
        levels[lock as usize] += 1;
        println!("{id}: {} | lock {lock} | {} gold {:?}", db.items[&format!("key_{id}")].name, l.0, l.1);
    }
    println!("{have} strongboxes in {could} rooms, locks {levels:?}");
    assert!((52..=66).contains(&(have * 100 / could)), "{have} of {could}");
    assert!(levels[1..].iter().all(|n| *n > 0), "{levels:?}");
}

#[test]
fn names_are_cut_short() {
    for (a, b) in [("Hobb Tanner", "Hobb"), ("Widow Pell", "Widow Pell"), ("Homa of the Folded Page", "Homa"), ("A Corsair, Regretting It", "the corsair"), ("Warden-Captain Faelar", "Warden-Captain Faelar"), ("\"Captain\" Josune Brack", "Captain Josune"), ("Marian Hale", "Marian")] {
        assert_eq!(short(a), b);
    }
}

/// One who sees the pin a moment late, and moves the finger a moment later, tries a lock with
/// so many picks. `patient`: only the slow ones are set.
fn picked(d: &mut Dice, level: i32, skill: i32, mut picks: i32, patient: bool) -> bool {
    let mut set = 0;
    for _ in 0..400 {
        let j = push(level, skill, |n| d.roll(n));
        if patient && j.rise < 480 {
            continue;
        }
        // The next tick, the panel, the eye and the hand.
        let late = (d.roll(140) + 120 + 230 + d.roll(170)) as u64;
        if late <= j.hang + GRACE {
            set += 1;
            if set == level {
                return true;
            }
        } else {
            if d.roll(100) < snaps(level, skill) {
                picks -= 1;
                if picks == 0 {
                    return false;
                }
            }
            if set > 0 && d.roll(100) < 25 + level * 9 - skill / 2 {
                set -= 1;
            }
        }
    }
    false
}

#[test]
fn a_patient_hand_opens_locks() {
    let mut d = Dice(77);
    let mut rate = |level, skill, picks, patient| (0..4000).filter(|_| picked(&mut d, level, skill, picks, patient)).count() / 40;
    for level in 1..=5 {
        println!("level {level}, 2 picks: skill 0 {}%, 20 {}%, 40 {}%; in a hurry {}%; force {}% {}%", rate(level, 0, 2, true), rate(level, 20, 2, true), rate(level, 40, 2, true), rate(level, 0, 2, false), force(level, 0), force(level, 40));
    }
    assert!(rate(1, 0, 2, true) >= 95);
    assert!((3..=30).contains(&rate(5, 0, 2, true)));
    assert!(rate(5, 40, 2, true) >= 70);
    assert!(rate(3, 0, 2, false) + 25 < rate(3, 0, 2, true), "waiting pays");
    for level in 2..=5 {
        assert!(rate(level, 0, 2, true) <= rate(level - 1, 0, 2, true) + 2);
    }
}

/// Let time go on until the pin is up (or down again).
fn until_up(g: &mut Game) -> bool {
    while let Mode::Lock(l) = &g.mode {
        let (_, _, _, jump, _) = l.state();
        let Some(j) = jump else { return false };
        if g.now_ms >= j.since + j.rise {
            return true;
        }
        g.now_ms += 40;
        g.input(Input::Tick);
    }
    false
}

#[test]
fn a_lock_is_picked_by_tapping() {
    let mut g = game(None);
    let db = g.db.clone();
    g.debug_go("brf_inn", "A");
    let id = db.maps.values().filter(|m| m.kind == "interior").find(|m| coffer_at(&db, &world::build(&db, &m.id).unwrap()).is_some()).unwrap().id.clone();
    g.load_map(&id);
    g.mode = Mode::Field;
    g.save.items.clear();
    let (x, y) = g.coffer().unwrap();
    // Nobody is in the room (who sees it is tested in tests_crime).
    g.map.ents.retain(|e| !matches!(e.kind, EntKind::Npc(_)));
    // Without a pick there is nothing to be done.
    g.interact(x, y);
    assert_eq!(g.mode_name(), "say");
    g.input(Input::Forward);
    g.save.give("lockpick", 9);
    g.interact(x, y);
    assert_eq!(g.mode_name(), "lock");
    assert!(!tap(&mut g, 742), "nothing to set yet");
    // Too soon.
    assert!(tap(&mut g, 730) && g.wants_tick());
    assert!(tap(&mut g, 742) && !g.wants_tick());
    // It falls again by itself, and is seen on its way.
    assert!(tap(&mut g, 741));
    let mut heights = BTreeSet::new();
    for _ in 0..200 {
        g.now_ms += 60;
        g.dirty = Dirty::None;
        g.input(Input::Tick);
        let Mode::Lock(l) = &g.mode else { panic!() };
        if g.dirty != Dirty::None {
            heights.insert(l.state().2);
        }
    }
    assert!(!g.wants_tick() && heights.len() >= 4, "{heights:?}");
    let gold = g.save.gold;
    for _ in 0..60 {
        let Mode::Lock(l) = &g.mode else { panic!() };
        if l.state().4 {
            break;
        }
        assert!(tap(&mut g, 741));
        assert!(until_up(&mut g));
        assert!(tap(&mut g, 742));
        g.paint();
    }
    assert!(g.coffer_open() && g.skill("locks") + g.save.skills["locks"].1 > 0);
    // Left as it is, it stays open.
    assert!(tap(&mut g, 744));
    assert_eq!((g.mode_name(), g.save.gold), ("field", gold));
    g.interact(x, y);
    assert!(tap(&mut g, 746));
    assert!(g.save.gold > gold && !g.save.stolen.is_empty());
    assert_eq!(g.mode_name(), "say");
    g.input(Input::Forward);
    g.interact(x, y);
    assert!(g.showing().contains("empty"));
    assert!(Save::from_text(&g.save.to_text()).is_some());
}

#[test]
fn the_key_opens_and_force_may() {
    let mut g = game(None);
    let db = g.db.clone();
    let id = db.maps.values().filter(|m| m.kind == "interior").find(|m| coffer_at(&db, &world::build(&db, &m.id).unwrap()).is_some()).unwrap().id.clone();
    g.load_map(&id);
    let ent = g.coffer_owner().unwrap().1.expect("they are at home");
    let key = format!("key_{id}");
    assert!(g.belongings(ent).iter().any(|i| i.0 == key), "the owner has it");
    g.save.give(&key, 1);
    let (x, y) = g.coffer().unwrap();
    g.interact(x, y);
    assert!(tap(&mut g, 746));
    // A door in a script.
    let script = db.scripts.keys().next().unwrap().clone();
    let _ = script;
    let (mut opened, mut shut) = (0, 0);
    for n in 0..300 {
        g.mode = Mode::Field;
        g.vm = None;
        g.save.items.insert("lockpick".into(), 3);
        g.save.skills.clear();
        super::lock::start_door(&mut g, 1, &format!("no_such_{n}"));
        assert!(tap(&mut g, 743));
        if g.mode_name() == "field" {
            assert_eq!(g.save.count("lockpick"), 3);
            opened += 1;
        } else {
            assert_eq!(g.save.count("lockpick"), 2);
            assert!(!tap(&mut g, 743), "one try");
            assert!(tap(&mut g, 744));
            shut += 1;
        }
    }
    println!("forced: {opened} of {}", opened + shut);
    assert!((90..180).contains(&opened));
    // The last pick.
    g.save.items.insert("lockpick".into(), 1);
    super::lock::start_door(&mut g, 5, "x");
    for _ in 0..200 {
        if g.save.count("lockpick") == 0 {
            break;
        }
        assert!(tap(&mut g, 741) && tap(&mut g, 742));
    }
    assert_eq!(g.save.count("lockpick"), 0);
    assert!(!tap(&mut g, 741) && !tap(&mut g, 743) && tap(&mut g, 744));
    super::lock::start_door(&mut g, 5, "x");
    assert_eq!(g.mode_name(), "say");
}

/// Of so many tries at people of this kind, how many bring something and are not noticed.
fn tries(g: &mut Game, ent: usize, over: i32, careful: bool) -> i32 {
    let mut won = 0;
    let level = g.sheet_of(ent).unwrap().1.level;
    for _ in 0..500 {
        g.save.taken.clear();
        g.save.stolen.clear();
        g.save.skills.remove("hands");
        g.save.items.clear();
        g.save.heroes[0].level = (level - over).max(1);
        g.mode = Mode::Field;
        super::pocket::start(g, ent);
        let Mode::Pocket(p) = &g.mode else { panic!("{}", g.showing()) };
        let first = p.easiest();
        if careful {
            assert!(tap(g, first));
        }
        for _ in 0..40 {
            let Mode::Pocket(p) = &g.mode else { break };
            let id = if careful { p.sensible().0 } else { 751 + g.save.rand(3) as u32 };
            assert!(tap(g, id));
        }
        assert_ne!(g.mode_name(), "pocket");
        won += (g.save.taken.keys().any(|k| k.contains(':') && !k.starts_with("wary")) && !g.save.taken.keys().any(|k| k.starts_with("wary"))) as i32;
        g.mode = Mode::Field;
        g.vm = None;
        g.notes.clear();
    }
    won / 5
}

#[test]
fn pockets_are_picked_by_who_looks() {
    let mut g = game(None);
    g.blind = true;
    g.forced = Some((12, sky::Weather::Clear));
    let find = |g: &mut Game, map: &str, npc: &str| {
        g.load_map(map);
        g.map.ents.iter().position(|e| matches!(&e.kind, EntKind::Npc(n) if g.db.npcs[n].sprite == npc)).unwrap()
    };
    let folk = find(&mut g, "brf_inn", "char.farmer");
    let (easy, easy_blind) = (tries(&mut g, folk, 0, true), tries(&mut g, folk, 0, false));
    let guard = find(&mut g, "fal_shelter", "char.guard");
    let (hard, hard_blind) = (tries(&mut g, guard, 5, true), tries(&mut g, guard, 5, false));
    g.save.sneak = true;
    let sly = tries(&mut g, guard, 5, true);
    println!("a farmer {easy}% with care, {easy_blind}% without; a guard {hard}%, {hard_blind}%; {sly}% on quiet feet");
    assert!((73..=88).contains(&easy) && easy_blind + 25 < easy, "{easy} {easy_blind}");
    assert!((38..=53).contains(&hard) && hard_blind + 20 < hard, "{hard} {hard_blind}");
    assert!(sly > hard);
}

#[test]
fn what_is_taken_is_gone() {
    let mut g = game(None);
    let db = g.db.clone();
    let (mut kids, mut all) = (0, 0);
    for id in db.maps.keys() {
        g.load_map(id);
        for i in 0..g.map.ents.len() {
            let Some((_, sheet)) = g.sheet_of(i) else { continue };
            let has = g.belongings(i);
            all += 1;
            assert!(has.len() <= 6, "{has:?}");
            if g.is_any(i, &["child".into()]) {
                kids += 1;
                assert!(!has.is_empty() && has.iter().all(|h| matches!(h.0.as_str(), "straw_button" | "crow_feather")), "{has:?}");
            } else if sheet.spared {
                assert!(has.is_empty(), "{has:?}");
            }
        }
    }
    println!("{all} people, {kids} children");
    assert!(kids > 10);
    // Somebody is relieved of all they have.
    g.load_map("brf_inn");
    let hobb = g.map.ents.iter().position(|e| matches!(&e.kind, EntKind::Npc(n) if db.npcs[n].name == "Hobb Tanner")).unwrap();
    g.save.heroes[0].level = 60;
    g.save.skills.insert("hands".into(), (50, 0));
    for _ in 0..200 {
        if g.belongings(hobb).is_empty() {
            break;
        }
        g.save.taken.retain(|k, _| !k.starts_with("wary"));
        g.mode = Mode::Field;
        super::pocket::start(&mut g, hobb);
        for _ in 0..40 {
            if !matches!(g.mode, Mode::Pocket(_)) {
                break;
            }
            g.paint();
            assert!(tap(&mut g, 751));
        }
    }
    assert!(g.belongings(hobb).is_empty());
    g.mode = Mode::Field;
    super::pocket::start(&mut g, hobb);
    assert!(g.showing().contains("empty"), "{}", g.showing());
    // An animal has none.
    g.mode = Mode::Field;
    g.load_map("hlm_store");
    let cat = g.map.ents.iter().position(|e| matches!(&e.kind, EntKind::Npc(n) if db.npcs[n].sprite == "char.cat")).unwrap();
    super::pocket::start(&mut g, cat);
    assert!(g.showing().contains("no pockets"));
}

#[test]
fn the_data_of_pockets_is_whole() {
    let g = game(None);
    assert!(g.db.habits.last().unwrap().who.contains(&"all".to_string()));
    for h in &g.db.habits {
        assert!(h.lines.iter().all(|l| !l.is_empty()) && !h.caught.is_empty(), "{:?}", h.who);
    }
    for c in &g.db.coffers {
        for i in &c.items {
            assert!(g.db.items.contains_key(i), "{i}");
        }
    }
}
