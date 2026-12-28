//! A walker of the story: can the tale be read to its end?
//!
//! It plays the real game with every fight won at once, goes to every map that can be
//! reached, speaks to everyone, steps on every trigger, takes a different answer each
//! time a choice comes round, and goes on until nothing changes any more. What it has
//! done by then is what a player can do; a main quest it could not finish is one a
//! player may not be able to finish either.

use crate::db::Db;
use crate::game::{Game, Input};
use crate::gfx::Sprites;
use std::collections::{BTreeMap, BTreeSet};
use std::rc::Rc;

pub struct Walk {
    pub ending: Option<i32>,
    /// Every ending that was reached.
    pub endings: BTreeSet<i32>,
    /// Stage of every quest that was begun.
    pub quests: BTreeMap<String, i32>,
    pub maps: BTreeSet<String>,
    pub heroes: Vec<String>,
    pub sweeps: usize,
    pub log: Vec<String>,
    pub vars: BTreeMap<String, i32>,
}

fn settle(g: &mut Game, asked: &mut BTreeMap<String, usize>) {
    for _ in 0..4000 {
        match g.mode_name() {
            "say" | "card" => g.input(Input::Forward),
            "choice" => {
                g.paint();
                let key = g.showing();
                let n = g.choices().max(1);
                let k = asked.entry(key).or_insert(0);
                let pick = *k % n;
                *k += 1;
                // The answers are painted as rows of the panel: tap the middle of one.
                let (x, y) = g.choice_spot(pick);
                g.input(Input::Tap(x, y));
            }
            "inn" | "shop" | "menu" => g.input(Input::Back),
            "thin" => g.input(Input::Flipped),
            "namer" => {
                g.paint();
                g.input(Input::Tap(412, 888));
            }
            _ => return,
        }
    }
}

/// Walk the story. `prefer_ending`: 0 takes whatever the round-robin gives.
pub fn walk(db: Rc<Db>, sprites: Rc<Sprites>, max_sweeps: usize) -> Walk {
    walk_at(db, sprites, max_sweeps, None)
}

/// The same, always at this hour.
pub fn walk_at(db: Rc<Db>, sprites: Rc<Sprites>, max_sweeps: usize, hour: Option<i32>) -> Walk {
    let mut g = Game::new(db.clone(), sprites, None);
    g.forced = hour.map(|h| (h, crate::game::sky::Weather::Clear));
    g.auto_win = true;
    g.blind = true;
    let mut asked = BTreeMap::new();
    let mut log = Vec::new();
    g.new_game();
    settle(&mut g, &mut asked);
    let mut known: BTreeSet<String> = BTreeSet::new();
    known.insert(g.map_id().to_string());
    let mut sweeps = 0;
    let mut quiet = 0;
    let mut endings: BTreeSet<i32> = BTreeSet::new();
    let mut met: BTreeSet<String> = BTreeSet::new();
    // An ending is noted, and the walk goes on for the others.
    fn note(g: &mut Game, endings: &mut BTreeSet<i32>) {
        if let Some(n) = g.ended() {
            endings.insert(n);
            g.debug_reopen();
        }
    }
    while sweeps < max_sweeps && endings.len() < 3 && quiet < 4 {
        sweeps += 1;
        met.extend(g.save.heroes.iter().map(|h| h.id.clone()));
        // Who walks changes from sweep to sweep: some scenes want a certain companion.
        let all: Vec<String> = g.save.heroes.iter().map(|h| h.id.clone()).filter(|h| h != "wren").collect();
        if all.len() > 3 {
            let mut party = vec!["wren".to_string()];
            for k in 0..3 {
                party.push(all[(sweeps + k) % all.len()].clone());
            }
            g.save.party = party;
        }
        let before = (g.save.vars.clone(), g.save.items.clone(), known.len(), g.save.heroes.len(), endings.len());
        for map in known.clone() {
            note(&mut g, &mut endings);
            g.debug_go(&map, "0,0");
            settle(&mut g, &mut asked);
            if g.map_id() != map {
                known.insert(g.map_id().to_string());
                g.debug_go(&map, "0,0");
                settle(&mut g, &mut asked);
            }
            // Where its ways lead.
            if let Some(m) = db.maps.get(&map) {
                if let Some(p) = m.world.as_ref().and_then(|p| db.places.get(p)) {
                    known.insert(p.world.clone());
                }
            }
            if db.worlds.contains_key(&map) {
                // The far side of the page shares the land.
                for p in db.places.values().filter(|p| p.world == map) {
                    let _ = p;
                }
            }
            let ents = g.debug_ents();
            for (x, y, kind, what) in ents {
                note(&mut g, &mut endings);
                match kind {
                    "warp" | "thin" => {
                        if what == "@world" {
                            known.extend(db.worlds.keys().filter(|w| !db.worlds[*w].verso || map_is_verso(&db, &map)).cloned().take(1));
                        } else if crate::world::exists(&db, &what) {
                            known.insert(what);
                        }
                    }
                    "mark" => {}
                    _ => {
                        if g.map_id() != map {
                            g.debug_go(&map, "0,0");
                            settle(&mut g, &mut asked);
                        }
                        let (m0, q0) = (g.map_id().to_string(), g.save.vars.len());
                        g.debug_act(x, y, kind);
                        settle(&mut g, &mut asked);
                        known.insert(g.map_id().to_string());
                        if g.map_id() != m0 {
                            log.push(format!("sweep {sweeps}: {kind} {what} at {m0} {x},{y} led to {}", g.map_id()));
                        }
                        let _ = q0;
                    }
                }
            }
        }
        let after = (g.save.vars.clone(), g.save.items.clone(), known.len(), g.save.heroes.len(), endings.len());
        // Variables that only count visits do not make a sweep new.
        if before == after {
            quiet += 1;
        } else {
            quiet = 0;
        }
    }
    let quests = db.quests.keys().filter_map(|q| Some((q.clone(), g.save.var(&format!("q.{q}")))).filter(|(_, s)| *s > 0)).collect();
    note(&mut g, &mut endings);
    Walk { vars: g.save.vars.clone(), ending: endings.iter().next().copied(), endings, quests, maps: known, heroes: met.into_iter().collect(), sweeps, log }
}

fn map_is_verso(db: &Db, map: &str) -> bool {
    db.maps.get(map).is_some_and(|m| m.verso) || db.worlds.get(map).is_some_and(|w| w.verso)
}
