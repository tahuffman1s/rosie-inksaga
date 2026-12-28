//! Cooking, smithing and enchanting.

use super::craft::{pieces, quality, recipes, Piece, Stage};
use super::craft_enchant::{signs, time, with};
use super::craft_smith::blow;
use super::tests::{game, tap};
use super::*;
use crate::db::{item_id, item_parts, Recipe};

/// At the page of a craft, with so much practice.
fn at(what: &str, skill: i32) -> Game {
    again(&game(None), what, skill)
}

/// The same in a new game with the same books (reading them takes time).
fn again(like: &Game, what: &str, skill: i32) -> Game {
    let mut g = Game::new(like.db.clone(), like.sprites.clone(), None);
    g.new_game();
    let db = g.db.clone();
    for h in db.heroes.keys() {
        g.save.join(&db, h);
    }
    g.vm = None;
    g.pending.clear();
    g.blind = true;
    g.save.skills.insert(what.into(), (skill, 0));
    g.craft(what);
    g
}

fn stock(g: &mut Game, r: &Recipe) {
    for (i, n) in &r.need {
        g.save.give(i, *n);
    }
}

fn stage(g: &Game) -> &Stage {
    let Mode::Craft(m) = &g.mode else { panic!("{}", g.mode_name()) };
    &m.stage
}

fn made(g: &Game) -> (String, i32) {
    let Stage::Done(d) = stage(g) else { panic!("not done") };
    d.item.clone().expect("something")
}

/// Press a button without looking (looking takes time).
fn press(g: &mut Game, id: u32) {
    super::craft::input(g, Input::Tap(0, 0), Some(id));
}

/// Begin a recipe by tapping its row.
fn begin(g: &mut Game, r: &Recipe) {
    let k = recipes(g, &r.craft).iter().position(|o| o.id == r.id).expect("on the page");
    for _ in 0..k / 8 {
        assert!(tap(g, 407));
    }
    assert!(tap(g, 810 + (k % 8) as u32), "{}", r.id);
    // All that one can do is there to be tapped.
    g.paint();
    let ids: &[u32] = match stage(g) {
        Stage::Cook(_) => &[830, 831, 832, 833],
        Stage::Forge(_) => &[840, 846, 850, 851, 852, 853, 854],
        _ => &[],
    };
    assert!(ids.iter().all(|i| g.hits.iter().any(|h| h.1 == *i)), "{}", r.id);
}

/// Cook it, looking at the pot (or not at all). Returns what came of it.
fn cook(g: &mut Game, r: &Recipe, looks: bool) -> (String, i32) {
    for _ in 0..60 {
        let Stage::Cook(p) = stage(g) else { break };
        let id = if looks { p.sensible() as u32 } else if p.turn >= r.turns { 3 } else { g.save.rand(3) as u32 };
        press(g, 830 + id);
    }
    made(g)
}

fn forge(g: &mut Game, looks: bool) -> (String, i32) {
    for turn in 0..200 {
        let Stage::Forge(b) = stage(g) else { break };
        let id = if looks {
            b.sensible()
        } else if turn >= 18 {
            854
        } else if turn % 2 == 0 {
            840 + g.save.rand(7) as u32
        } else {
            850 + g.save.rand(3) as u32
        };
        press(g, id);
    }
    made(g)
}

/// Draw the sign that is asked for, so many per cent of it.
fn draw(g: &mut Game, percent: usize) {
    let Stage::Runes(r) = stage(g) else { panic!() };
    let (s, a) = r.sign();
    let n = (s.len() * percent / 100).max(2);
    g.input(Input::Stroke(s[..n].iter().map(|p| (a.x + (p.0 * a.w as f32) as i32, a.y + (p.1 * a.h as f32) as i32)).collect()));
}

fn mean(v: &[i32]) -> f32 {
    v.iter().sum::<i32>() as f32 / v.len() as f32
}

#[test]
fn a_good_cook_watches_the_pot() {
    let g = game(None);
    let all: Vec<Recipe> = g.db.recipes.values().filter(|r| r.craft == "cooking").cloned().collect();
    assert!(all.len() >= 16);
    assert!(all.iter().filter(|r| r.skill == 0).count() >= 2, "something for a beginner");
    for r in all {
        let mut q = [Vec::new(), Vec::new()];
        for (k, looks) in [(0, false), (1, true)] {
            for _ in 0..60 {
                // As good as one is when one tries it first.
                let mut g = again(&g, "cooking", r.skill + 3);
                g.save.rng = g.save.rng.wrapping_add(q[k].len() as u64 * 7919);
                stock(&mut g, &r);
                begin(&mut g, &r);
                assert!(r.need.iter().all(|(i, _)| g.save.count(i) == 0), "{} is used up", r.id);
                let (id, n) = cook(&mut g, &r, looks);
                assert!(g.db.items.contains_key(&id) && g.save.count(&id) == n);
                q[k].push(if id == "burnt_supper" { -1 } else if n > 1 { 2 } else { item_parts(&id).1 });
                assert!(g.save.skills["cooking"].1 > 0 || g.save.skills["cooking"].0 > r.skill + 3);
            }
        }
        let (bad, good) = (mean(&q[0]), mean(&q[1]));
        println!("{:14} blind {bad:5.2}  watching {good:5.2}", r.id);
        assert!(good > bad + 0.6, "{}: {good} against {bad}", r.id);
        assert!(!q[1].contains(&-1), "{}: watched, and still burnt", r.id);
        assert!(q[0].contains(&-1), "{}: it can go wrong", r.id);
    }
}

#[test]
fn a_smith_looks_at_the_line() {
    let g = game(None);
    for t in 1..=9 {
        let r = g.db.recipes[&format!("forge_{t}.sword_{t}")].clone();
        let mut q = [Vec::new(), Vec::new()];
        for (k, looks) in [(0, false), (1, true)] {
            for _ in 0..60 {
                let mut g = again(&g, "smithing", r.skill + 2);
                g.save.rng = g.save.rng.wrapping_add(q[k].len() as u64 * 104_729);
                stock(&mut g, &r);
                begin(&mut g, &r);
                let (id, _) = forge(&mut g, looks);
                q[k].push(if id == "slag_chunk" { -1 } else { item_parts(&id).1 });
            }
        }
        let (bad, good) = (mean(&q[0]), mean(&q[1]));
        println!("tier {t}: blind {bad:5.2}  looking {good:5.2}");
        assert!(good > bad + 0.8 && good > 0.5, "{t}: {good} against {bad}");
    }
    assert_eq!(quality(100, 0), 1, "nobody is a master on the first day");
    assert_eq!(quality(100, 30), 3);
    for how in 0..3 {
        let (new, old) = (blow(how, -3), blow(how, 30));
        assert!(old.1 - old.0 < new.1 - new.0 || how == 0);
        assert!(old.0 >= new.0 && old.1 <= new.1 && old.0 <= old.1, "{how}: {old:?}");
    }
}

#[test]
fn what_one_owns_can_be_made_better() {
    let mut g = at("smithing", 30);
    let hero = g.save.heroes.iter().position(|h| h.weapon.as_deref().is_some_and(|w| w.starts_with("sword_"))).unwrap_or(0);
    g.save.heroes[hero].weapon = Some("sword_3~ember1".into());
    g.save.give("steel_ingot", 9);
    assert!(tap(&mut g, 821));
    let mut tries = 0;
    while item_parts(g.save.heroes[hero].weapon.as_ref().unwrap()).1 < 2 {
        tries += 1;
        assert!(tries < 9, "never better");
        let k = super::craft_smith::betterable(&g).iter().position(|w| matches!(w, super::craft::What::Better(p, ..) if p.worn == Some((hero, 0)))).expect("on the page");
        assert!(k < 8 && tap(&mut g, 810 + k as u32));
        forge(&mut g, true);
        assert!(tap(&mut g, 801));
    }
    assert_eq!(g.save.heroes[hero].weapon.as_deref(), Some("sword_3~q2~ember1"), "it keeps its enchantment");
    assert!(g.save.count("steel_ingot") == 9 - tries);
    // Hammered to bits, it is still what it was.
    let before = pieces(&g);
    assert!(tap(&mut g, 810));
    for _ in 0..8 {
        tap(&mut g, 852);
    }
    assert!(tap(&mut g, 854));
    assert_eq!(pieces(&g), before);
}

#[test]
fn an_enchantment_is_drawn() {
    let ring = |g: &mut Game| {
        g.save.items.retain(|id, _| !g.db.items.get(id).is_some_and(|i| matches!(i.kind.as_str(), "weapon" | "armor" | "charm")));
        for h in &mut g.save.heroes {
            (h.weapon, h.armor, h.charms) = (None, None, Default::default());
        }
        g.save.give("sword_3~q2", 1);
    };
    let base = game(None);
    for (percent, want) in [(100, "sword_3~q2~ember1"), (8, "sword_3")] {
        let mut some = false;
        for turn in 0..12 {
            let mut g = again(&base, "enchanting", 0);
            g.save.rng = g.save.rng.wrapping_add(turn * 7919);
            ring(&mut g);
            let r = g.db.recipes["ember_1.ember1"].clone();
            stock(&mut g, &r);
            begin(&mut g, &r);
            assert!(matches!(stage(&g), Stage::Pick(_)));
            assert_eq!(g.save.count("ember_coal"), 1, "nothing is burnt before it is chosen what for");
            assert!(tap(&mut g, 810));
            assert!(g.wants_ink() && g.wants_tick());
            for _ in 0..3 {
                if matches!(stage(&g), Stage::Runes(_)) {
                    draw(&mut g, percent);
                    if percent < 90 {
                        assert!(tap(&mut g, 860));
                    }
                }
            }
            assert_eq!(g.save.count("ember_coal"), 0);
            assert!(!g.wants_ink());
            let (id, _) = made(&g);
            assert_eq!(g.save.count(&id), 1);
            assert_eq!(pieces(&g).len(), 1, "it is never lost");
            if percent > 90 {
                assert_eq!(id, want);
            }
            some |= item_parts(&id).1 < 2 || percent > 90;
        }
        assert!(some, "a broken one can burn it");
    }
    // The time runs out by itself, and there is more of it for one who knows how.
    let mut g = at("enchanting", 20);
    ring(&mut g);
    let r = g.db.recipes["rime_2.rime2"].clone();
    stock(&mut g, &r);
    begin(&mut g, &r);
    assert!(tap(&mut g, 810));
    let mut ms = 0;
    while matches!(stage(&g), Stage::Runes(_)) {
        g.now_ms += 140;
        ms += 140;
        g.input(Input::Tick);
        assert!(ms < 30_000);
    }
    assert!(time(30, 0) > time(0, 0) && time(20, 24) < time(20, 0));
    // One who does not draw writes it all the same.
    let mut g = at("enchanting", 20);
    ring(&mut g);
    g.save.settings.draw = false;
    stock(&mut g, &r);
    begin(&mut g, &r);
    assert!(tap(&mut g, 810));
    for _ in 0..3 {
        assert!(tap(&mut g, 860));
    }
    assert_eq!(item_parts(&made(&g).0).2, Some(("rime", 2)));
    // Osric's stylus can be written on, and comes to no harm.
    assert_eq!(with("stylus", "dawn3"), "stylus~dawn3");
    assert!(g.db.items.contains_key("stylus~dawn3"));
}

#[test]
fn the_signs_are_no_spells() {
    let g = game(None);
    let all: Vec<(String, Vec<crate::glyph::Pt>)> = g.db.recipes.values().filter(|r| r.craft == "enchanting").flat_map(|r| signs(&r.make).into_iter().map(|s| (r.make.clone(), s))).collect();
    assert!(all.len() == 7 * 8);
    for (i, (a, p)) in all.iter().enumerate() {
        assert!(p.iter().all(|p| (0.0..=1.0).contains(&p.0) && (0.0..=1.0).contains(&p.1)), "{a}");
        for (b, q) in &all[i + 1..] {
            let like = crate::symbol::score(&[p.clone()], q).min(crate::symbol::score(&[q.clone()], p));
            assert!(a != b || like < 95, "{a}: the same sign twice");
        }
    }
}

/// What a recipe costs one who buys everything (what no shop has, at what it would fetch).
fn cost(db: &Db, need: &[(String, i32)]) -> i32 {
    need.iter()
        .map(|(i, n)| {
            let p = db.items[i].price;
            n * if db.shops.values().any(|s| s.items.contains(i)) { p } else { p / 2 }
        })
        .sum()
}

#[test]
fn nobody_gets_rich_at_the_stove() {
    let g = game(None);
    let db = g.db.clone();
    for r in db.recipes.values() {
        // What a fight brings to a party of the level that has such a skill.
        let fight = 3 * (3 + 2 * (4 + r.skill));
        let c = cost(&db, &r.need);
        let sells = |q: i32| {
            if r.craft == "enchanting" {
                return (db.items.get(&format!("sword_1~{}", r.make)).unwrap().price - db.items["sword_1"].price) / 2;
            }
            let id = item_id(&r.make, q, None);
            let it = db.items.get(&id).unwrap();
            let more = it.kind == "use" && it.use_.as_ref().is_some_and(|u| matches!(u.0.as_str(), "cure" | "cast")) && q >= 2;
            it.price / 2 * if more { 2 } else { 1 }
        };
        let (fine, best) = (sells(1) - c, sells(3) - c);
        println!("{:22} costs {c:5}  fine {fine:5}  masterly {best:5}  a fight {fight}", r.id);
        assert!(fine < fight / 2, "{}: {fine} for a fine one", r.id);
        assert!(best < fight * 2, "{}: {best} for the best", r.id);
        // But it is worth doing for oneself.
        if r.craft != "enchanting" {
            assert!(c <= db.items[&r.make].price * if r.skill == 0 { 2 } else { 1 }, "{}: cheaper to buy", r.id);
        }
    }
    // Making better what one owns costs more than it adds.
    for t in 1..=9 {
        let metal = &db.recipes[&*format!("forge_{t}.sword_{t}")].need[0].0;
        for q in 0..3 {
            let id = |q| db.items.get(&item_id(&format!("sword_{t}"), q, None)).unwrap().price;
            assert!((id(q + 1) - id(q)) / 2 < db.items[metal].price * (1 + q / 2) + 60, "{t} {q}");
        }
    }
}

#[test]
fn the_larder_is_in_the_shops() {
    let g = game(None);
    let sold = |i: &str| g.db.shops.values().filter(|s| s.items.iter().any(|x| x == i)).count();
    for i in ["flour", "eggs", "butter", "turnip", "onion", "milk", "beans", "apple", "salt"] {
        assert!(sold(i) >= 15, "{i}: {}", sold(i));
    }
    for i in ["mushrooms", "honey", "herbs", "pepper", "dates", "iron_ingot", "steel_ingot", "graven_ingot", "ghost_ingot", "star_ingot"] {
        assert!(sold(i) >= 1, "{i}");
    }
    // In the first village one can cook at once.
    let first = &g.db.shops["hlm_store"];
    for r in g.db.recipes.values().filter(|r| r.craft == "cooking" && r.skill <= 2) {
        assert!(r.need.iter().all(|(i, _)| first.items.contains(i)), "{}", r.id);
    }
    // And everything else that is needed is sold, dropped, or caught.
    let dropped = |i: &str| g.db.monsters.values().any(|m| m.drops.iter().any(|d| d.0 == i));
    for (i, _) in g.db.recipes.values().flat_map(|r| &r.need) {
        assert!(sold(i) > 0 || dropped(i) || i.starts_with("fish_"), "{i} is nowhere");
    }
}

#[test]
fn there_is_somewhere_to_do_it() {
    let mut g = game(None);
    let maps: Vec<String> = g.db.maps.keys().cloned().collect();
    let mut found: std::collections::BTreeMap<&str, Vec<String>> = Default::default();
    for id in maps {
        g.debug_go(&id, "+");
        g.mode = Mode::Field;
        g.vm = None;
        g.pending.clear();
        for y in 0..g.map.h {
            for x in 0..g.map.w {
                if g.map.id == id && crate::db::walkable(g.map.tile(x, y)) {
                    (g.save.x, g.save.y) = (x, y);
                    if let Some((what, icon, _)) = g.craft_here() {
                        assert!(g.sprites.has(icon));
                        let v = found.entry(what).or_default();
                        if !v.contains(&id) {
                            v.push(id.clone());
                        }
                    }
                }
            }
        }
    }
    for (what, v) in &found {
        println!("{what}: {}", v.join(" "));
    }
    assert!(found["cooking"].len() > 20 && found["smithing"].len() >= 10 && found["enchanting"].len() >= 10);
    assert!(found["smithing"].iter().any(|m| m == "brf_smithy") && !found["smithing"].iter().any(|m| m == "hlm_mill"));
    // The button in the corner opens it, and one gets out again.
    let (id, what) = ("brf_smithy", "smithing");
    g.debug_go(id, "+");
    g.mode = Mode::Field;
    g.vm = None;
    'out: for y in 0..g.map.h {
        for x in 0..g.map.w {
            (g.save.x, g.save.y) = (x, y);
            if crate::db::walkable(g.map.tile(x, y)) && g.craft_here().is_some_and(|c| c.0 == what) {
                break 'out;
            }
        }
    }
    let spot = (g.save.x, g.save.y);
    g.debug_put(spot.0, spot.1);
    assert!(tap(&mut g, 18));
    assert_eq!(g.mode_name(), "craft");
    assert!(tap(&mut g, 801));
    assert_eq!(g.mode_name(), "field");
}

#[test]
fn a_script_goes_on_after_it() {
    let mut g = game(None);
    let lines: Vec<(usize, String)> = ["craft cooking", "set after 1"].iter().enumerate().map(|(i, s)| (i + 1, s.to_string())).collect();
    let b = crate::script::parse(&lines).unwrap_or_else(|e| panic!("{e:?}"));
    g.run(b);
    assert_eq!(g.mode_name(), "craft");
    assert_eq!(g.save.var("after"), 0);
    g.paint();
    g.input(Input::Back);
    assert_eq!((g.mode_name(), g.save.var("after")), ("field", 1));
}

#[test]
fn what_is_made_is_worn_sold_saved_and_kept() {
    let dir = std::env::temp_dir().join(format!("inksaga-craft-{}", std::process::id()));
    std::fs::create_dir_all(&dir).unwrap();
    let mut g = game(Some(dir.clone()));
    let db = g.db.clone();
    let id = "sword_3~q2~ember1";
    let who = g.save.heroes.iter().position(|h| db.heroes[&h.id].classes.iter().any(|c| c == "sword")).expect("a swordsman");
    g.save.items.clear();
    g.save.heroes[who].weapon = Some("sword_3".into());
    g.save.give(id, 1);
    g.save.give("dish_pancakes~q3", 2);
    g.save.give("dish_bean_pot~q1", 1);
    let before = g.save.heroes[who].stats(&db)[2];
    // Put on.
    g.debug_menu(0);
    assert!(tap(&mut g, 430 + who as u32) && tap(&mut g, 420) && tap(&mut g, 450));
    assert_eq!(g.save.heroes[who].weapon.as_deref(), Some(id));
    assert!(g.save.heroes[who].stats(&db)[2] > before);
    // In battle it burns.
    g.save.party = vec![g.save.heroes[who].id.clone()];
    g.debug_fight(&["moss_troll".to_string()]);
    let Mode::Fight(f) = &g.mode else { panic!() };
    assert_eq!(f.b.heroes[0].element, "ember");
    // Eaten by everybody; a better cake heals more.
    g.mode = Mode::Field;
    for h in &mut g.save.heroes {
        h.hp = 1;
    }
    g.debug_menu(1);
    g.paint();
    let bag: Vec<String> = g.save.items.keys().cloned().collect();
    assert!(bag.contains(&"dish_bean_pot~q1".to_string()));
    for k in 0..bag.len() as u32 {
        g.debug_menu(1);
        tap(&mut g, 450 + k);
        if g.save.count("dish_bean_pot~q1") == 0 {
            break;
        }
    }
    assert!(g.save.heroes.iter().all(|h| h.hp >= 20), "all of them have eaten");
    assert_eq!(db.items.get("dish_pancakes~q3").unwrap().use_.as_ref().unwrap().1, "180");
    // Kept, and read again.
    g.mode = Mode::Field;
    g.write_save();
    let mut h = Game::new(db.clone(), g.sprites.clone(), Some(dir.clone()));
    assert!(h.load_save());
    assert_eq!(h.save.heroes[who].weapon.as_deref(), Some(id));
    assert_eq!(h.save.count("dish_pancakes~q3"), 2);
    // Told of again from the beginning, it is still there.
    h.save.give(id, 1);
    let plus = h.save.begin_again(&db);
    assert_eq!(plus.count(id), 1);
    assert_eq!(plus.old_friends[who].weapon.as_deref(), Some(id));
    // And sold.
    let gold = h.save.gold;
    h.save.items.clear();
    h.save.give(id, 1);
    let shop = db.shops["brf_arms"].clone();
    h.mode = Mode::Shop(Box::new(menu::ShopUi::new(shop)));
    assert!(tap(&mut h, 601) && tap(&mut h, 610));
    assert_eq!(h.save.gold, gold + db.items.get(id).unwrap().price / 2);
    assert_eq!(h.save.count(id), 0);
    std::fs::remove_dir_all(&dir).ok();
}

#[test]
fn a_piece_changes_where_it_is() {
    let mut g = game(None);
    g.save.heroes[0].charms = ["lucky_coin".into(), String::new()];
    let p = Piece { id: "lucky_coin".into(), worn: Some((0, 2)) };
    assert!(pieces(&g).contains(&p));
    p.becomes(&mut g, "lucky_coin~leaf2");
    assert_eq!(g.save.heroes[0].charms[0], "lucky_coin~leaf2");
}
