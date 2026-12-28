//! Where a quest goes on. Nothing in the content says so in a line of its own: it is read
//! out of the scripts. Whoever's script moves the quest to its next stage is where to go,
//! and the doors, stairs, roads and scripted ways between the maps are how to get there.

use crate::db::{Db, EntDef, EntKind};
use crate::script::{Block, Stmt};
use std::collections::{BTreeSet, HashMap, HashSet, VecDeque};

/// How one gets from a map to the next.
#[derive(Clone, Debug, PartialEq)]
pub enum Hop {
    /// By the thing with this symbol: a door, stairs, someone who takes the party there.
    Sym(char),
    /// Over the edge of the map, onto the world.
    Edge,
    /// Into this place of the world.
    Place(String),
}

#[derive(Clone, Debug, PartialEq)]
pub struct Mark {
    pub stage: i32,
    pub map: String,
    /// The thing that moves the quest on; `None`: entering the map does.
    pub sym: Option<char>,
}

#[derive(Default)]
pub struct Guide {
    marks: HashMap<String, Vec<Mark>>,
    ways: HashMap<String, Vec<(String, Hop)>>,
}

/// What a script does that matters here: stages it sets, maps it leads to.
#[derive(Clone, Default)]
struct Does {
    quests: BTreeSet<(String, i32)>,
    warps: BTreeSet<String>,
}

fn does(db: &Db, b: &Block, seen: &mut HashSet<String>, out: &mut Does) {
    for s in b.iter() {
        match s {
            Stmt::Quest(q, n) => {
                out.quests.insert((q.clone(), *n));
            }
            Stmt::Warp { map, to } | Stmt::Flip { map, to } => {
                let map = if map == "@world" { db.places.get(to).map(|p| p.world.clone()) } else { Some(map.clone()) };
                out.warps.extend(map);
            }
            Stmt::Choice(opts) => opts.iter().for_each(|o| does(db, &o.body, seen, out)),
            Stmt::If(arms, other) => arms.iter().map(|(_, b)| b).chain(other.iter()).for_each(|b| does(db, b, seen, out)),
            Stmt::Run(id) if seen.insert(id.clone()) => {
                if let Some(s) = db.scripts.get(id) {
                    does(db, s, seen, out);
                }
            }
            _ => {}
        }
    }
}

impl Guide {
    pub fn new(db: &Db) -> Guide {
        let mut g = Guide::default();
        for m in db.maps.values() {
            for e in &m.ents {
                g.thing(db, &m.id, e);
            }
            if let Some(s) = m.enter.as_ref().and_then(|s| db.scripts.get(s)) {
                g.script(db, &m.id, None, s);
            }
            if let Some(p) = m.world.as_ref().and_then(|p| db.places.get(p)) {
                g.way(&m.id, &p.world, Hop::Edge);
            }
        }
        for (i, s) in db.secrets.values().enumerate() {
            if let Some((q, stage)) = &s.quest {
                g.marks.entry(q.clone()).or_default().push(Mark { stage: *stage, map: s.map.clone(), sym: Some(crate::world::secret_sym(i)) });
            }
        }
        for d in db.dungeons.values() {
            let floor = |n: i32| format!("{}_{n}", d.id);
            for (n, e) in d.ents.iter().map(|e| (e.0, &e.1)).chain(d.more.iter().map(|e| (e.0, &e.3))) {
                g.thing(db, &floor(n), e);
            }
            for n in 1..d.floors {
                g.way(&floor(n), &floor(n + 1), Hop::Sym('>'));
                g.way(&floor(n + 1), &floor(n), Hop::Sym('<'));
            }
            if let Some((map, _)) = &d.up {
                g.way(&floor(1), map, Hop::Sym('<'));
            } else if let Some(p) = d.world.as_ref().and_then(|p| db.places.get(p)) {
                g.way(&floor(1), &p.world, Hop::Sym('<'));
            }
            if let Some((map, _)) = &d.down {
                g.way(&floor(d.floors), map, Hop::Sym('>'));
            }
        }
        for p in db.places.values() {
            g.way(&p.world, &p.map, Hop::Place(p.id.clone()));
        }
        g
    }

    fn way(&mut self, from: &str, to: &str, hop: Hop) {
        self.ways.entry(from.to_string()).or_default().push((to.to_string(), hop));
    }

    fn thing(&mut self, db: &Db, map: &str, e: &EntDef) {
        match &e.kind {
            EntKind::Warp { map: to, to: at } | EntKind::Thin { map: to, to: at } => {
                let to = if to == "@world" { db.places.get(at).map(|p| p.world.clone()) } else { Some(to.clone()) };
                if let Some(to) = to {
                    self.way(map, &to, Hop::Sym(e.sym));
                }
            }
            EntKind::Npc(id) => {
                if let Some(s) = db.npcs.get(id).and_then(|n| n.script.as_ref()) {
                    self.script(db, map, Some(e.sym), s);
                }
            }
            EntKind::Trigger { script, .. } | EntKind::Rub { script } => {
                if let Some(s) = db.scripts.get(script) {
                    self.script(db, map, Some(e.sym), s);
                }
            }
            _ => {}
        }
    }

    fn script(&mut self, db: &Db, map: &str, sym: Option<char>, s: &Block) {
        let mut d = Does::default();
        does(db, s, &mut HashSet::new(), &mut d);
        for (q, stage) in d.quests {
            self.marks.entry(q).or_default().push(Mark { stage, map: map.to_string(), sym });
        }
        if let Some(c) = sym {
            for to in d.warps.iter().filter(|w| *w != map) {
                self.way(map, to, Hop::Sym(c));
            }
        }
    }

    /// Who or what takes quest `q` on from `stage`: everything that sets the nearest later
    /// stage that anything sets.
    pub fn next(&self, q: &str, stage: i32) -> Vec<&Mark> {
        let Some(all) = self.marks.get(q) else { return Vec::new() };
        let Some(n) = all.iter().map(|m| m.stage).filter(|s| *s > stage).min() else { return Vec::new() };
        all.iter().filter(|m| m.stage == n).collect()
    }

    /// The first step of the shortest way from `from` to one of `goals` (empty: none is
    /// known), with the goal it leads to, and every map on the way.
    pub fn way_to(&self, from: &str, goals: &[&str]) -> Option<(Hop, Vec<String>)> {
        let mut came: HashMap<&str, (&str, &Hop)> = HashMap::new();
        let mut q = VecDeque::from([from]);
        while let Some(at) = q.pop_front() {
            if at != from && goals.contains(&at) {
                let (mut cur, mut maps) = (at, vec![at.to_string()]);
                loop {
                    let (prev, hop) = came[cur];
                    if prev == from {
                        maps.reverse();
                        return Some((hop.clone(), maps));
                    }
                    maps.push(prev.to_string());
                    cur = prev;
                }
            }
            for (to, hop) in self.ways.get(at).into_iter().flatten() {
                if to != from && !came.contains_key(to.as_str()) {
                    came.insert(to, (at, hop));
                    q.push_back(to);
                }
            }
        }
        None
    }
}
