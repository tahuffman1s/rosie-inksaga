//! The things beside the road: talk, fish, cards, books, looks, and beginning again.

use super::look::{Look, PARTS};
use super::sky::Weather;
use super::*;
use super::stage::Act;

pub(super) fn game(dir: Option<PathBuf>) -> Game {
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
pub(super) fn tap(g: &mut Game, id: u32) -> bool {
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
        g.save.clock_shift += 1440;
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
    assert_eq!((look.skin, look.hair, look.cloth), (1, 1, 2));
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
        g.save.time += 21_600;
        *n.entry(g.weather()).or_insert(0) += 1;
    }
    println!("{n:?}");
    assert!(n[&Weather::Clear] > 600 && n[&Weather::Rain] > 60 && !n.contains_key(&Weather::Snow));
}

/// Let time go by in the street; what is said, by whom.
fn street(g: &mut Game, seconds: u64) -> Vec<String> {
    let mut said = Vec::new();
    let mut was = g.save.heard.len();
    for _ in 0..seconds * 4 {
        g.now_ms += 250;
        if g.toast.is_some() {
            g.input(Input::Tick);
        }
        g.animate();
        if g.save.heard.len() != was {
            was = g.save.heard.len();
            said.push(g.save.heard[was - 1]);
        }
    }
    said.iter().filter_map(|h| g.db.barks.iter().flat_map(|b| &b.lines).find(|l| super::life::line_id(l) == *h)).cloned().collect()
}

#[test]
fn the_street_talks_and_does_not_repeat_itself() {
    let mut g = game(None);
    g.save.party = vec!["wren".into(), "saffi".into(), "nib".into()];
    g.forced = Some((12, Weather::Clear));
    g.debug_go("brf_town", "0,0");
    g.vm = None;
    g.pending.clear();
    g.mode = Mode::Field;
    g.debug_put(8, 11);
    g.paint();
    let all = street(&mut g, 420);
    println!("{} lines in seven minutes: {:#?}", all.len(), &all[..12.min(all.len())]);
    assert!(all.len() > 35, "{}", all.len());
    let mut once = all.clone();
    once.sort();
    once.dedup();
    assert_eq!(once.len(), all.len(), "nothing is heard twice");
    // At night, in the rain, other things are said.
    let about = |g: &Game, l: &str| g.db.barks.iter().find(|b| b.lines.iter().any(|x| x == l)).unwrap().id.clone();
    assert!(all.iter().all(|l| !about(&g, l).contains("night") && !about(&g, l).contains("rain")));
    g.forced = Some((23, Weather::Rain));
    let wet = street(&mut g, 240);
    assert!(wet.iter().any(|l| about(&g, l).contains("rain") || about(&g, l).contains("night")), "{wet:?}");
    // And it is written down with the save.
    let text = toml::to_string(&g.save).expect("it can be written");
    assert!(Save::from_text(&text).expect("and read").heard.len() >= all.len());
}

#[test]
fn every_secret_can_be_heard_and_found() {
    let mut g = game(None);
    let db = g.db.clone();
    for (k, v) in [("q.mq01", 60), ("q.mq09", 10)] {
        g.save.set(k, v);
    }
    let mut heard = 0;
    for b in db.barks.iter().filter(|b| b.once.is_some()) {
        let flag = b.once.clone().unwrap();
        // Somewhere on some map there is one who says it.
        let mut out = false;
        'maps: for m in db.maps.values().filter(|m| b.at.iter().any(|a| *a == m.id || m.id.split('_').next() == Some(a)) && m.kind == "town") {
            for (hour, w) in [(23, Weather::Rain), (12, Weather::Clear)] {
                g.forced = Some((hour, w));
                g.load_map(&m.id);
                for i in 0..g.map.ents.len() {
                    g.debug_put(g.map.ents[i].x, g.map.ents[i].y);
                    let people = g.people();
                    if people.contains(&i) && b.cond.as_ref().is_none_or(|c| c.eval(&g.env())) && g.is_any(i, &b.who) {
                        let to = if b.with.is_empty() { None } else { people.iter().copied().find(|p| *p != i && g.is_any(*p, &b.with)) };
                        if b.with.is_empty() || to.is_some() {
                            g.paint();
                            g.begin_bark(Some(i), to, b.clone(), b.lines[0].clone());
                            assert!(g.live());
                            assert!(g.bubbles() > 0);
                            for _ in 0..80 {
                                g.now_ms += 250;
                                g.live();
                            }
                            out = true;
                            break 'maps;
                        }
                    }
                }
            }
        }
        assert!(out, "{}: nobody is there to say it", b.id);
        assert_eq!(g.save.var(&flag), 1, "{}", b.id);
        heard += 1;
    }
    assert!(heard >= 12);
    for s in db.secrets.values() {
        // It lies there now, one can walk to it, and a step onto it finds it.
        g.load_map(&s.map);
        g.vm = None;
        g.mode = Mode::Field;
        let (x, y) = s.at;
        assert!(g.map.ents.iter().any(|e| (e.x, e.y) == s.at && matches!(e.kind, EntKind::Secret(_)) && g.ent_live(e)), "{}", s.id);
        assert!(g.can_walk(x, y), "{}", s.id);
        let from = [(1, 0), (-1, 0), (0, 1), (0, -1)].into_iter().map(|(a, b)| (x + a, y + b)).find(|p| g.can_walk(p.0, p.1)).unwrap();
        g.debug_put(from.0, from.1);
        g.step(x, y);
        for _ in 0..12 {
            if g.mode_name() == "say" {
                g.input(Input::Forward);
            }
        }
        assert_eq!(g.save.var(&format!("secret.{}", s.id)), 1);
        assert!(!g.map.ents.iter().any(|e| (e.x, e.y) == s.at && matches!(e.kind, EntKind::Secret(_)) && g.ent_live(e)), "it is found once");
        // The quest it belongs to is finished by the one who spoke of it.
        if let Some((q, _)) = &s.quest {
            let who = db.barks.iter().find(|b| b.quest.as_ref().is_some_and(|x| x.0 == *q)).unwrap().who[0].clone();
            g.vm = None;
            g.run(db.npcs[&who].script.clone().unwrap());
            for _ in 0..40 {
                match g.mode_name() {
                    "say" => g.input(Input::Forward),
                    "choice" => {
                        assert!(tap(&mut g, 100));
                    }
                    _ => break,
                }
            }
            assert_eq!(g.save.var(&format!("q.{q}")), 100, "{q}");
        }
    }
}

#[test]
fn every_spell_has_a_symbol_of_its_own() {
    let g = game(None);
    let all: Vec<_> = g.db.symbols.iter().collect();
    assert!(all.len() > 35, "{}", all.len());
    let mut closest = (0, "", "");
    for (i, (a, p)) in all.iter().enumerate() {
        assert!(p.iter().all(|p| (0.0..=1.0).contains(&p.0) && (0.0..=1.0).contains(&p.1)), "{a}");
        assert_eq!(crate::symbol::score(&[p.to_vec()], p), 100, "{a}");
        for (b, q) in &all[i + 1..] {
            let like = crate::symbol::score(&[p.to_vec()], q).min(crate::symbol::score(&[q.to_vec()], p));
            if like > closest.0 {
                closest = (like, a, b);
            }
        }
    }
    println!("the most alike: {closest:?}");
    assert!(closest.0 < 90, "{closest:?}");
}

#[test]
fn a_spell_is_as_good_as_its_symbol() {
    // In battle: well drawn, badly drawn, and out of time.
    let mut hurt = Vec::new();
    for percent in [100, 72, 12] {
        let mut g = game(None);
        for h in &mut g.save.heroes {
            h.level = 20;
        }
        let db = g.db.clone();
        g.save.heal_all(&db);
        g.save.party = vec!["wren".into()];
        g.debug_fight(&["moss_troll".to_string()]);
        assert!(tap(&mut g, 341) && tap(&mut g, 350), "skills, and the first of them");
        assert!(g.wants_tick() && g.wants_ink());
        g.debug_trace(percent);
        let hp = |g: &Game| if let Mode::Fight(f) = &g.mode { (f.b.heroes[0].hp, f.b.foes[0].hp) } else { panic!() };
        if percent == 12 {
            while matches!(&g.mode, Mode::Fight(f) if f.drawing()) {
                g.now_ms += 140;
                g.input(Input::Tick);
            }
        } else if percent == 72 {
            assert!(tap(&mut g, 363));
        }
        let Mode::Fight(f) = &g.mode else { panic!() };
        assert!(!f.drawing(), "{percent}");
        let said = f.told();
        hurt.push((hp(&g), said));
    }
    println!("{hurt:#?}");
    assert!(hurt[0].1.iter().any(|t| t.contains("perfect symbol")));
    assert!(!hurt[1].1.iter().any(|t| t.contains("perfect")));
    assert!(hurt[2].1.iter().any(|t| t.contains("backfires")));
    // In the field, and with the time a better mage has.
    let mut g = game(None);
    let t = |g: &Game, edge| super::trace::Trace::new(g, "mend", rect(0, 0, 100, 100), edge).limit;
    let plain = t(&g, 0);
    assert!(t(&g, 10) > plain && t(&g, -10) < plain);
    g.save.skills.insert("magic".into(), (30, 0));
    assert!(t(&g, 0) > plain);
    g.save.heroes[0].level = 5;
    g.save.heroes[0].spells = vec!["mend".into()];
    g.save.heroes[0].hp = 5;
    g.save.heroes[0].mp = 20;
    g.debug_menu(0);
    assert!(tap(&mut g, 430) && tap(&mut g, 424) && tap(&mut g, 450));
    g.paint();
    g.debug_trace(100);
    assert!(g.save.heroes[0].hp > 5);
}

#[test]
fn the_panel_folds_away() {
    let mut g = game(None);
    g.paint();
    let spot = g.spot_of(5, 5);
    assert!(tap(&mut g, 16));
    g.paint();
    assert!(g.save.settings.folded && g.view().h > 1100);
    assert_eq!(g.spot_of(5, 5), spot, "the page stays where it was");
    assert!(g.stage.dio.high > 1100);
    assert!(tap(&mut g, 16));
    g.paint();
    assert_eq!(g.view(), VIEW);
}

/// The panel's dots turn only so many times: what stands in one place rests.
#[test]
fn the_coin_and_the_flag_rest() {
    let mut g = game(None);
    g.now_ms = 50_000;
    g.load_map("hlm_village");
    g.forced = Some((12, Weather::Clear));
    g.paint();
    // How often something moves in a corner of the screen, in so many ms.
    let turns = |g: &mut Game, r: Rect, ms: u64| {
        let part = |g: &Game| (r.y..r.bottom()).flat_map(|y| (r.x..r.right()).map(move |x| (x, y))).map(|(x, y)| g.canvas.pixels[(y * W + x) as usize]).collect::<Vec<u8>>();
        let (mut n, mut was) = (0, part(g));
        for _ in 0..ms / 50 {
            g.now_ms += 50;
            g.stage.act(&mut g.canvas, g.now_ms, true);
            let now = part(g);
            n += (now != was) as i32;
            was = now;
        }
        n
    };
    let (flag, coin) = (rect(10, 8, 56, 56), rect(W - 190, 70, 180, 50));
    assert!(turns(&mut g, flag, 3500) > 3, "it waves when one arrives");
    assert_eq!(turns(&mut g, flag, 60_000), 0, "and then it hangs");
    assert_eq!(turns(&mut g, coin, 60_000), 0);
    g.save.gold += 5;
    g.paint();
    assert!(turns(&mut g, coin, 1000) > 3, "the coin turns over once");
    assert_eq!(turns(&mut g, coin, 60_000), 0);
}

#[test]
fn two_may_share_a_place_in_turn() {
    let mut g = game(None);
    let who = |g: &Game| g.map.ents.iter().filter(|e| e.sym == '1' && g.ent_live(e)).filter_map(|e| if let EntKind::Npc(n) = &e.kind { Some(n.clone()) } else { None }).collect::<Vec<_>>();
    g.load_map("hcl_ath_lobby");
    assert_eq!(who(&g), ["hcl_saffi"]);
    g.save.set("saffi_joined", 1);
    assert_eq!(who(&g), ["hcl_porter"]);
}

#[test]
fn before_the_first_page_there_is_no_clock() {
    let mut g = game(None);
    g.new_game();
    g.map = Default::default();
    g.paint();
    assert_eq!(g.mode_name(), "card");
    g.input(Input::Forward);
    g.paint();
    assert_eq!(g.mode_name(), "say");
    let top = &g.canvas.pixels[..(W * 120) as usize];
    assert!(top.iter().all(|p| *p == 255), "nothing is drawn at the top");
}

/// A day is 24 minutes of walking about, and the first one waits for the tale.
#[test]
fn the_clock_is_the_games_own() {
    let mut g = game(None);
    let t = g.time();
    let go = |g: &mut Game, seconds: u64| (0..seconds * 10).for_each(|_| g.pass(100));
    go(&mut g, 24 * 60);
    assert_eq!(g.time() - t, 86_400);
    g.debug_menu(0);
    go(&mut g, 60);
    assert_eq!(g.time() - t, 86_400, "not while one looks into the bag");
    // It gets dark, and light again.
    g.mode = Mode::Field;
    let mut seen = std::collections::BTreeSet::new();
    for _ in 0..24 * 6 {
        go(&mut g, 10);
        seen.insert((g.ambient() * 100.0) as i32);
        assert_eq!(g.ambient() < 0.5, !(5..20).contains(&g.env().hour()));
    }
    assert!(seen.len() >= 4, "{seen:?}");
    let again = Save::from_text(&g.save.to_text()).unwrap();
    assert_eq!((again.time, again.clock_shift), (g.save.time, g.save.clock_shift));
    // The first day: light as long as its errands take, dark in the evening, light after.
    let mut g = Game::new(g.db.clone(), g.sprites.clone(), None);
    g.new_game();
    assert_eq!((g.env().hour(), g.env().minute()), (8, 0));
    let db = g.db.clone();
    for (stage, dark) in [(10, false), (70, false), (80, true), (90, false)] {
        g.debug_go("hlm_village", "A");
        g.vm = None;
        g.pending.clear();
        g.mode = Mode::Field;
        g.run(Rc::new(vec![Stmt::Quest("mq00".into(), stage)]));
        g.vm = None;
        g.mode = Mode::Field;
        go(&mut g, 3000);
        assert_eq!(g.ambient() < 0.7, dark, "{stage} at {}", g.env().hour());
    }
    let _ = db;
}

/// Where the time goes on a page full of trees (`cargo test --release --lib how_long -- --ignored --nocapture`).
#[test]
#[ignore]
fn how_long_a_look_takes() {
    use std::time::{Duration, Instant};
    for (hour, folded, map) in [(12, false, "hlm_village"), (22, false, "hlm_village"), (12, true, "hlm_village"), (12, false, "ilv_city"), (12, false, "zah_city")] {
        let mut g = game(None);
        g.forced = Some((hour, Weather::Clear));
        g.save.settings.folded = folded;
        g.debug_go(map, "A");
        g.vm = None;
        g.mode = Mode::Field;
        g.now_ms = 20_000;
        g.paint();
        let mut show = crate::panel::Show::default();
        show.whole(&g);
        let time = |f: &mut dyn FnMut()| {
            let t = Instant::now();
            f();
            t.elapsed()
        };
        let n = 200u32;
        let (mut act, mut look, mut step, mut full, mut most) = (Duration::ZERO, Duration::ZERO, Duration::ZERO, Duration::ZERO, Duration::ZERO);
        for k in 0..n {
            g.now_ms += 16;
            let d = time(&mut || {
                g.stage.act(&mut g.canvas, g.now_ms, true);
            });
            act += d;
            most = most.max(d);
            look += time(&mut || show.look(&g));
            if k % 10 == 0 {
                step += time(&mut || g.paint_step());
                full += time(&mut || g.paint());
            }
        }
        let count = |f: &dyn Fn(&Act) -> bool| g.stage.cast.iter().filter(|a| f(&a.act)).count();
        println!("{map} {hour} folded {folded}: act {:?} (most {most:?}), look {:?}, step {:?}, paint {:?}; {} actors, {} wind, {} water", act / n, look / n, step / (n / 10), full / (n / 10), g.stage.cast.len(), count(&|a| matches!(a, Act::Wind { .. })), count(&|a| matches!(a, Act::Water { .. })));
    }
}

/// A step where nothing has changed draws nothing: else every step draws every lamp and
/// every tree of the page, which is far too slow on the device.
#[test]
fn a_step_draws_only_what_changed() {
    let mut g = game(None);
    let db = g.db.clone();
    let mut slow = Vec::new();
    for id in db.maps.keys() {
        for hour in [12, 22] {
            g.forced = Some((hour, Weather::Clear));
            g.debug_look(id, 8, 7);
            g.vm = None;
            g.pending.clear();
            g.mode = Mode::Field;
            g.now_ms += 60_000;
            g.paint();
            if g.map.dark > 0 || g.mode_name() != "field" {
                continue;
            }
            let was = g.canvas.pixels.clone();
            g.canvas.pixels.fill(7);
            g.paint_step();
            let n = g.canvas.pixels.iter().filter(|p| **p != 7).count();
            if n > 0 {
                slow.push(format!("{id} at {hour}: {n}"));
            }
            g.canvas.pixels = was;
        }
    }
    assert!(slow.is_empty(), "{} {slow:#?}", slow.len());
}

/// A well or a lamp is for who goes to it: whoever only passes is left alone. And a scene
/// that bars the way still does.
#[test]
fn passing_by_is_not_touching() {
    let walk = |g: &mut Game, to: (i32, i32)| {
        g.mode = Mode::Field;
        g.walk_to(to.0, to.1);
        for _ in 0..200 {
            if !g.in_field() || g.path.is_empty() {
                break;
            }
            g.input(Input::Tick);
        }
    };
    let mut g = game(None);
    g.forced = Some((12, Weather::Clear));
    g.load_map("hlm_village");
    g.map.ents.retain(|e| !matches!(e.kind, EntKind::Npc(_)));
    let at: Vec<(i32, i32)> = g.map.ents.iter().filter(|e| matches!(&e.kind, EntKind::Trigger { script, .. } if script == "hlm_well")).map(|e| (e.x, e.y)).collect();
    let (x, y) = at.iter().copied().find(|p| g.can_walk(p.0, p.1 + 1) && g.can_walk(p.0, p.1 - 1) && g.can_walk(p.0, p.1 - 2)).expect("one can walk past it");
    g.debug_put(x, y - 2);
    // Straight over it: the way is set by hand, so that it surely goes there.
    g.path = [(x, y - 1), (x, y), (x, y + 1)].into();
    while !g.path.is_empty() {
        g.input(Input::Tick);
        assert_eq!(g.mode_name(), "field", "at {:?}", g.pos());
    }
    assert_eq!(g.pos(), (x, y + 1));
    // Tapped, it is another matter.
    let well = home_around(&g, (x, y), 'w');
    walk(&mut g, well);
    assert_eq!(g.mode_name(), "say");
    // All that belongs to a thing has the thing, or its own tile, to be tapped; gates do not.
    let db = g.db.clone();
    let touch: std::collections::BTreeSet<&str> = db.maps.values().flat_map(|m| &m.ents).filter_map(|e| if let EntKind::Trigger { script, touch: true, .. } = &e.kind { Some(script.as_str()) } else { None }).collect();
    assert!(touch.contains("hlm_lamp2") && touch.contains("gld_board"));
    for gate in ["hlm_leave", "msw_arrow_scene", "fal_isolde_scene", "vrs_warden_scene"] {
        assert!(!touch.contains(gate), "{gate}");
    }
}

fn home_around(g: &Game, p: (i32, i32), what: char) -> (i32, i32) {
    [(1, 0), (-1, 0), (0, 1), (0, -1)].iter().map(|d| (p.0 + d.0, p.1 + d.1)).find(|q| g.map.tile(q.0, q.1) == what).unwrap()
}

/// Every lamp that is lit with Kindle is lit by the player's own hand.
#[test]
fn every_lamp_is_traced() {
    for (script, vars) in [("hlm_lamp1", vec![("q.mq00", 30)]), ("hlm_lamp2", vec![("q.mq00", 30), ("hlm_lamps", 1)]), ("hlm_lamp3", vec![("q.mq00", 30), ("hlm_lamps", 2)]), ("hcl_dark1", vec![("q.hcl_darkrow", 10)]), ("hcl_dark2", vec![("q.hcl_darkrow", 10)]), ("hcl_dark4", vec![("q.hcl_darkrow", 10)])] {
        let mut g = game(None);
        vars.iter().for_each(|(k, v)| g.save.set(k, *v));
        g.debug_run(script);
        for _ in 0..5 {
            if g.mode_name() == "say" {
                g.input(Input::Forward);
            }
        }
        assert_eq!(g.mode_name(), "trace", "{script}");
    }
}

/// With the panel folded away one sees on past the end of the page: what stands on the
/// first row there stands in the picture as well (it was left out, fences and all).
#[test]
fn nothing_is_left_out_before_the_page() {
    let mut g = game(None);
    g.forced = Some((12, Weather::Clear));
    g.save.settings.folded = true;
    g.debug_go("hlm_village", "O");
    g.vm = None;
    g.pending.clear();
    g.mode = Mode::Field;
    g.map.ents.retain(|e| !matches!(e.kind, EntKind::Npc(_)));
    g.paint();
    let y = PAGE_H;
    let x = (g.page.0 * PAGE_W..(g.page.0 + 1) * PAGE_W).find(|x| (0..3).all(|d| g.map.tile(x + d, y) == 'f')).expect("the back fence of the garden") + 1;
    // Halfway up the fence the dots belong to it, and not to the grass behind.
    let (u, v) = ((x - g.page.0 * PAGE_W) as f32 + 0.5, (y - g.page.1 * PAGE_H) as f32 + 0.86);
    let dio = &g.stage.dio;
    let (px, py, _) = dio.cam.project(u, v, 0.35);
    let owner = dio.owner[(py as i32 * diorama::VW + px as i32) as usize];
    assert_eq!(owner, diorama::id(x, y));
}

/// The night on the green is seen, and not only told: the lamps are out, the oak goes while
/// one looks on, the fire stands across the lane, and of Osric his lantern is left.
#[test]
fn the_night_on_the_green() {
    let mut g = game(None);
    g.save.set("q.mq00", 80);
    g.keep_hours();
    g.debug_go("hlm_home", "A");
    g.debug_run("hlm_evening");
    let fires = |g: &Game| g.map.ents.iter().filter(|e| matches!(&e.kind, EntKind::Thing(t) if t == "fire")).count();
    let osric = |g: &Game| g.map.ents.iter().any(|e| matches!(&e.kind, EntKind::Npc(n) if n == "hlm_osric_night") && g.ent_live(e));
    let (mut scenes, mut told) = (0, Vec::new());
    for _ in 0..3000 {
        let was = g.mode_name();
        g.now_ms += 140;
        match g.mode_name() {
            "choice" => assert!(tap(&mut g, 100)),
            "scene" => g.input(Input::Tick),
            "field" if g.vm.is_none() => break,
            _ => g.input(Input::Forward),
        }
        g.paint();
        scenes += (g.mode_name() == "scene" && was != "scene") as i32;
        let now = g.showing();
        for (what, right) in [
            ("The green, at night", g.lamps_out() && g.sky().lights.len() == 1 && g.map.tile(24, 5) == 't'),
            ("The Moot Oak is gone", g.map.tile(24, 5) == '%' && g.map.tile(25, 6) == '%'),
            ("A wall of flame", fires(&g) == 10 && osric(&g)),
            ("Osric is gone", fires(&g) == 0 && !osric(&g)),
            ("there is only one bed", g.map.id == "hlm_home" && !g.map.ents.iter().any(|e| matches!(&e.kind, EntKind::Npc(n) if n == "hlm_osric") && g.ent_live(e))),
            ("You go outside", g.map.id == "hlm_village"),
            ("You have your quill-knife", g.map.id == "hlm_home"),
        ] {
            if now.contains(what) && !told.contains(&what) {
                assert!(right, "{what}");
                told.push(what);
            }
        }
    }
    assert_eq!((scenes >= 8, told.len()), (true, 7), "{scenes} {told:?}");
    assert!(!g.lamps_out() && g.save.var("q.mq00") == 90);
    // Whoever wants the lamps lit for him lights them; then the vale is seen, not only named.
    g.debug_go("hlm_village", "K");
    g.debug_run("hlm_leave");
    let until = |g: &mut Game, choice: u32, what: &str| {
        for _ in 0..200 {
            if g.showing().contains(what) || (g.in_field() && g.vm.is_none()) {
                break;
            }
            g.now_ms += 5000;
            match g.mode_name() {
                "choice" => assert!(tap(g, 100 + choice)),
                "trace" => g.debug_trace(100),
                _ => g.input(Input::Forward),
            }
            g.paint();
        }
    };
    until(&mut g, 0, "@@");
    assert_eq!((g.save.var("hlm_relight"), g.save.var("hlm_lit_for_osric"), g.save.var("q.mq00")), (1, 0, 90));
    for lamp in ["hlm_lamp2", "hlm_lamp3", "hlm_lamp1"] {
        g.debug_run(lamp);
        until(&mut g, 0, "@@");
    }
    assert_eq!(g.save.var("hlm_lit_for_osric"), 1);
    g.debug_run("hlm_leave");
    until(&mut g, 0, "opens out into");
    assert!(g.showing().contains("opens out into") && g.map.kind == "world", "{} on {}", g.showing(), g.map.id);
}

/// The directions a scene can give, one after the other, and what is left of them.
#[test]
fn a_scene_is_played() {
    let mut g = game(None);
    g.forced = Some((12, Weather::Clear));
    g.debug_go("hlm_village", "K");
    let (x, y) = g.pos();
    let ent = |g: &Game, id: &str| g.map.ents.iter().position(|e| matches!(&e.kind, EntKind::Npc(n) if n == id) && g.ent_live(e));
    let play = |g: &mut Game, what: &str| {
        assert!(scene::fits(&what.split(' ').collect::<Vec<_>>()), "{what}");
        g.mode = Mode::Field;
        g.scene(what);
        let mut beats = 0;
        while g.mode_name() == "scene" {
            g.now_ms += 140;
            g.input(Input::Tick);
            g.paint();
            beats += 1;
            assert!(beats < 200, "{what} does not end");
        }
        beats
    };
    // Somebody who is not on this map comes in, is seen to walk, looks round, falls and leaves.
    assert!(ent(&g, "hcl_saffi").is_none());
    assert!(play(&mut g, &format!("scene come hcl_saffi {},{}", x + 1, y)[6..].to_string()) > 4);
    let i = ent(&g, "hcl_saffi").expect("she has come");
    assert_eq!((g.map.ents[i].x, g.map.ents[i].y), (x + 1, y));
    play(&mut g, &format!("face hcl_saffi {x},{y}"));
    assert_eq!(g.facing[&i], 2);
    assert!(play(&mut g, "shake") > 3 && g.staged.jolt == 0);
    assert_eq!(play(&mut g, "wait 5"), 5);
    play(&mut g, "fall hcl_saffi");
    assert!(g.staged_look("hcl_saffi", &g.sprites.get("char.saffi.d").unwrap().clone()).is_some());
    play(&mut g, "rise hcl_saffi");
    assert!(play(&mut g, "leave hcl_saffi") > 4 && ent(&g, "hcl_saffi").is_none());
    // By the name of a place: beside the leader, before them; kneeling; two who go together.
    play(&mut g, "stand hcl_saffi near");
    let i = ent(&g, "hcl_saffi").expect("she stands there");
    let far = (g.map.ents[i].x - x).abs() + (g.map.ents[i].y - y).abs();
    assert!((1..=3).contains(&far));
    play(&mut g, "kneel hcl_saffi");
    assert!(g.staged_look("hcl_saffi", &g.sprites.get("char.saffi.d").unwrap().clone()).is_some());
    play(&mut g, "rise hcl_saffi");
    play(&mut g, "stand hcl_hesper hero");
    play(&mut g, "leave hcl_saffi hcl_hesper");
    assert!(ent(&g, "hcl_saffi").is_none() && ent(&g, "hcl_hesper").is_none());
    // Things: through the air, on the ground (nobody bumps into them), and gone; lights go up.
    let lies = |g: &Game| g.map.ents.iter().filter(|e| matches!(&e.kind, EntKind::Thing(t) if t == "prop:arrow")).map(|e| (e.x, e.y)).collect::<Vec<_>>();
    assert!(play(&mut g, &format!("fly arrow {},{y} ahead stays", x - 4)) > 4);
    assert!(lies(&g).len() == 1 && !g.solid_ent(lies(&g)[0].0, lies(&g)[0].1));
    play(&mut g, "clear arrow");
    assert!(lies(&g).is_empty());
    assert!(play(&mut g, &format!("lights {x},{y} 3x1")) > 6);
    // The leader; one of the village's own; the lamps; another page and back.
    assert!(play(&mut g, &format!("hero {x},{}", y - 3)) > 3);
    assert_eq!(g.pos(), (x, y - 3));
    play(&mut g, "hide hlm_reeve");
    assert!(ent(&g, "hlm_reeve").is_none());
    play(&mut g, "lamps off");
    assert!(g.lamps_out());
    let page = g.page;
    play(&mut g, "look 5,5");
    assert_ne!(g.page, page);
    g.mode = Mode::Field;
    g.vm = None;
    g.step_script();
    assert_eq!(g.page, page);
    let n = g.save.tiles.len();
    assert!(play(&mut g, "water hlm_village 18,6 4x1") > 3);
    assert_eq!((g.save.tiles.len(), g.map.tile(21, 6)), (n + 4, '~'));
    // Entered again, the place is as the map has it.
    g.load_map("hlm_village");
    assert!(!g.lamps_out() && ent(&g, "hlm_reeve").is_some());
}
