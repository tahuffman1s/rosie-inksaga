//! Does the content hold together? Every name that one file uses and another defines is
//! looked up here, every map is walked, every script read. `inkcheck` prints the result;
//! a test fails on any error.

use crate::db::{self, Db, EntKind, FACTIONS, GLYPHS, SCHOOLS, STATUSES, TILE_NAMES};
use crate::gfx::Sprites;
use crate::script::{self, Cond, Stmt};
use crate::world::{self, Map};
use std::collections::{BTreeMap, BTreeSet};

#[derive(Default)]
pub struct Report {
    pub errors: Vec<String>,
    pub warnings: Vec<String>,
    /// Sprites that something names and no file has.
    pub missing_sprites: BTreeSet<String>,
}

/// Variables the game itself answers; scripts may read them without setting them.
pub const BUILTIN_VARS: [&str; 25] = ["traced", "hurt", "again", "fish_kinds", "blot_won", "rain", "snowing", "foggy", "outdoors", "gold", "level", "moon", "hour", "night", "day", "won", "steps", "fullmoon", "newmoon", "verso", "battery", "party_size", "rand", "bounties", "glyphs"];

struct Ctx<'a> {
    db: &'a Db,
    r: Report,
    read: BTreeMap<String, String>,
    written: BTreeSet<String>,
    used_npcs: BTreeSet<String>,
    pictures: BTreeSet<String>,
    used_quests: BTreeSet<String>,
    /// Every stage that something moves a quest to.
    stages: BTreeSet<(String, i32)>,
    used_scripts: BTreeSet<String>,
    used_monsters: BTreeSet<String>,
    /// Things that scenes and maps show: a sprite of each there must be.
    things: BTreeSet<String>,
    maps: BTreeMap<String, Map>,
}

impl Ctx<'_> {
    fn err(&mut self, at: &str, what: String) {
        self.r.errors.push(format!("{at}: {what}"));
    }
    fn warn(&mut self, at: &str, what: String) {
        self.r.warnings.push(format!("{at}: {what}"));
    }

    fn map(&mut self, id: &str) -> Option<&Map> {
        if !self.maps.contains_key(id) {
            let m = world::build(self.db, id)?;
            self.maps.insert(id.to_string(), m);
        }
        self.maps.get(id)
    }

    fn spot(&mut self, at: &str, map: &str, to: &str) {
        if map == "@world" {
            if !self.db.places.contains_key(to) {
                self.err(at, format!("no place {to:?} on a world"));
            }
            return;
        }
        match self.map(map) {
            None => self.err(at, format!("no map {map:?}")),
            Some(m) => match m.spot(to) {
                None => self.err(at, format!("map {map:?} has no spot {to:?}")),
                Some((x, y)) if !m.inside(x, y) => self.err(at, format!("{to:?} is outside map {map:?}")),
                Some(_) => {}
            },
        }
    }

    fn cond(&mut self, at: &str, c: &Cond) {
        let mut names = Vec::new();
        c.names(&mut names);
        for n in names {
            if let Some(item) = n.strip_prefix("has.") {
                if !self.db.items.contains_key(item) {
                    self.err(at, format!("condition: no item {item:?}"));
                }
            } else if let Some(h) = n.strip_prefix("party.") {
                if !self.db.heroes.contains_key(h) {
                    self.err(at, format!("condition: no hero {h:?}"));
                }
            } else if let Some(q) = n.strip_prefix("q.") {
                if !self.db.quests.contains_key(q) {
                    self.err(at, format!("condition: no quest {q:?}"));
                }
                self.used_quests.insert(q.to_string());
            } else if let Some(f) = n.strip_prefix("rep.") {
                if !FACTIONS.iter().any(|(id, _)| *id == f) {
                    self.err(at, format!("condition: no faction {f:?}"));
                }
            } else if let Some(v) = n.strip_prefix("heart.") {
                if !crate::game::heart::is_var(self.db, v) {
                    self.err(at, format!("condition: no {n:?}"));
                }
            } else if !BUILTIN_VARS.contains(&n.as_str()) && !n.starts_with("c.") {
                self.read.entry(n).or_insert_with(|| at.to_string());
            }
        }
    }

    fn script(&mut self, at: &str, block: &script::Block) {
        let mut conds = Vec::new();
        script::visit_conds(block, &mut |c| conds.push(c.clone()));
        for c in conds {
            self.cond(at, &c);
        }
        let mut stmts = Vec::new();
        script::visit(block, &mut |s| stmts.push(s.clone()));
        for s in stmts {
            match s {
                Stmt::Say { who, text } => {
                    if !who.is_empty() && !who.starts_with('"') && !self.db.npcs.contains_key(&who) && !self.db.heroes.contains_key(&who) {
                        self.err(at, format!("{who:?} speaks, but is neither a person ([npc {who}]) nor a hero; for a name of the moment write \"Name\": text"));
                    }
                    if text.trim().is_empty() {
                        self.err(at, "an empty line of speech".into());
                    }
                    if text.split(|c: char| !c.is_alphanumeric()).any(|w| w == "Wren") && !text.contains("Jenny Wren") {
                        self.err(at, format!("the hero may have another name; write {{wren}}: {text:.40}..."));
                    }
                    if text.chars().count() > 520 {
                        self.warn(at, format!("a very long line ({} characters); break it up: {:.40}...", text.chars().count(), text));
                    }
                }
                Stmt::Give(i, _) | Stmt::Take(i, _) => {
                    if !self.db.items.contains_key(&i) {
                        self.err(at, format!("no item {i:?}"));
                    }
                }
                Stmt::Join(h) | Stmt::Leave(h) | Stmt::Name(h) => {
                    if !self.db.heroes.contains_key(&h) {
                        self.err(at, format!("no hero {h:?}"));
                    }
                }
                Stmt::Quest(q, stage) => {
                    match self.db.quests.get(&q) {
                        None => self.err(at, format!("no quest {q:?}")),
                        Some(def) => {
                            if stage != 100 && !def.stages.iter().any(|(n, _)| *n == stage) {
                                self.err(at, format!("quest {q:?} has no stage {stage} (add `stage {stage} = ...` to it)"));
                            }
                        }
                    }
                    self.stages.insert((q.clone(), stage));
                    self.used_quests.insert(q);
                }
                Stmt::Battle { mons, alone, .. } => {
                    if let Some(h) = &alone {
                        if !self.db.heroes.contains_key(h) {
                            self.err(at, format!("battle alone: no hero {h:?}"));
                        }
                    }
                    for m in mons {
                        if !self.db.monsters.contains_key(&m) {
                            self.err(at, format!("no monster {m:?}"));
                        }
                        self.used_monsters.insert(m);
                    }
                }
                Stmt::Shop(s) => {
                    if !self.db.shops.contains_key(&s) {
                        self.err(at, format!("no shop {s:?}"));
                    }
                }
                Stmt::Trace(sp) => {
                    if !self.db.symbols.contains_key(&sp) {
                        self.err(at, format!("no spell with a symbol {sp:?}"));
                    }
                }
                Stmt::Until(h) => {
                    if !(0..=23).contains(&h) {
                        self.err(at, format!("time until {h}: an hour from 0 to 23"));
                    }
                }
                Stmt::Choice(opts) => {
                    if opts.is_empty() || opts.iter().all(|o| o.cond.is_some()) {
                        self.err(at, "a choice whose every answer has an `if`: there may be nothing to say".into());
                    }
                }
                Stmt::Pick(_) => {}
                Stmt::Scene(w) => {
                    let (who, picture) = crate::game::scene::more::names(&w);
                    for n in who {
                        if !self.db.npcs.contains_key(n) {
                            self.err(at, format!("scene: no person [npc {n}]"));
                        }
                        self.used_npcs.insert(n.to_string());
                    }
                    self.pictures.extend(picture.map(|p| p.to_string()));
                    if let Some(who) = w.strip_prefix("erase who ").or_else(|| w.strip_prefix("fade ")) {
                        self.written.insert(format!("gone.{}", who.split(' ').next().unwrap_or(who)));
                    }
                    let (who, thing) = crate::game::scene::whom(&w.split(' ').collect::<Vec<_>>());
                    for id in who {
                        if !self.db.npcs.contains_key(&id) && !self.db.monsters.contains_key(&id) {
                            self.err(at, format!("scene {w}: no person [npc {id}]"));
                        }
                        self.used_npcs.insert(id);
                    }
                    self.things.extend(thing);
                    match w.split(' ').collect::<Vec<_>>().as_slice() {
                        ["visit", map, to] => self.spot(at, map, to),
                        ["foes", _, who @ ..] => {
                            for m in who.iter().filter(|m| !self.db.monsters.contains_key(**m)).collect::<Vec<_>>() {
                                self.err(at, format!("`scene foes`: no monster {m:?}"));
                            }
                        }
                        _ => {}
                    }
                }
                Stmt::Law(_) | Stmt::Craft(_) | Stmt::Board(_) | Stmt::Home(_) => {}
                Stmt::Cards(s) => {
                    if !self.db.gamblers.contains_key(&s) {
                        self.err(at, format!("no gambler {s:?}"));
                    }
                }
                Stmt::Warp { map, to } if map == "@world" => {
                    if !self.db.places.contains_key(&to) {
                        self.err(at, format!("no place {to:?}"));
                    }
                }
                Stmt::Warp { map, to } | Stmt::Flip { map, to } => self.spot(at, &map, &to),
                Stmt::Learn(h, sp) => {
                    if !self.db.heroes.contains_key(&h) {
                        self.err(at, format!("no hero {h:?}"));
                    }
                    if !self.db.spells.contains_key(&sp) {
                        self.err(at, format!("no spell {sp:?}"));
                    }
                }
                Stmt::Rep(f, _) => {
                    if !FACTIONS.iter().any(|(id, _)| *id == f) {
                        self.err(at, format!("no faction {f:?} ({})", FACTIONS.map(|f| f.0).join(" ")));
                    }
                }
                Stmt::Run(s) => {
                    if !self.db.scripts.contains_key(&s) {
                        self.err(at, format!("no script {s:?}"));
                    }
                    self.used_scripts.insert(s);
                }
                Stmt::Tile { map, at: spot, ch } => {
                    self.spot(at, &map, &spot);
                    if !TILE_NAMES.iter().any(|(c, _)| *c == ch) {
                        self.err(at, format!("no tile {ch:?}"));
                    }
                }
                Stmt::Set(n, _) | Stmt::Add(n, _) => {
                    if n.starts_with("q.") || n.starts_with("has.") || n.starts_with("party.") || BUILTIN_VARS.contains(&n.as_str()) {
                        self.err(at, format!("{n:?} cannot be set (use quest, give, join, gold)"));
                    }
                    self.written.insert(n);
                }
                Stmt::Ending(n) => {
                    if !(1..=3).contains(&n) {
                        self.err(at, format!("no ending {n}"));
                    }
                }
                _ => {}
            }
        }
    }

    fn sprite(&mut self, sprites: &Sprites, name: &str) {
        if !name.is_empty() && !sprites.has(name) {
            self.r.missing_sprites.insert(name.to_string());
        }
    }

    fn walk_map(&mut self, id: &str, at: &str) {
        let Some(m) = self.map(id).cloned() else {
            self.err(at, "cannot be built".into());
            return;
        };
        if m.w == 0 || m.h == 0 {
            self.err(at, "has no grid".into());
            return;
        }
        if m.w > 204 || m.h > 180 {
            if m.kind != "world" {
                self.err(at, format!("is {}x{}; keep maps to 6 pages (102x90) a side", m.w, m.h));
            }
        }
        // Start from a way in: a warp, a mark, or failing that any open tile.
        let start = m.ents.iter().find(|e| matches!(e.kind, EntKind::Warp { .. } | EntKind::Mark)).map(|e| (e.x, e.y)).or_else(|| (0..m.w * m.h).map(|i| (i % m.w, i / m.w)).find(|&(x, y)| db::walkable(m.tile(x, y))));
        let Some(start) = start else {
            self.err(at, "has nowhere to stand".into());
            return;
        };
        let seen = world::reach(&m, start, false);
        // Beside it, or across a counter or a table from it.
        let open = |x: i32, y: i32| m.inside(x, y) && seen[(y * m.w + x) as usize];
        let near = |x: i32, y: i32| open(x, y) || [(1, 0), (-1, 0), (0, 1), (0, -1)].iter().any(|(dx, dy)| open(x + dx, y + dy) || (matches!(m.tile(x + dx, y + dy), 'c' | 'm') && open(x + 2 * dx, y + 2 * dy)));
        for e in &m.ents {
            // (Smoke over a roof, a fire on the water.)
            if matches!(&e.kind, EntKind::Thing(t) if crate::game::prop::shown(t).is_some()) {
                continue;
            }
            let what = match &e.kind {
                EntKind::Npc(n) => format!("npc {n}"),
                EntKind::Warp { map, .. } => format!("the way to {map}"),
                EntKind::Chest { item, .. } => format!("the chest of {item}"),
                EntKind::Sign(_) => "a sign".into(),
                EntKind::Trigger { script, .. } => format!("trigger {script}"),
                EntKind::Thin { .. } => "a thin place".into(),
                EntKind::Rub { script } => format!("rubbing {script}"),
                EntKind::Secret(s) | EntKind::Thing(s) => format!("secret {s}"),
                EntKind::Mark => "a mark".into(),
            };
            let ok = match e.kind {
                EntKind::Warp { .. } | EntKind::Trigger { .. } | EntKind::Mark | EntKind::Secret(_) | EntKind::Thin { .. } => seen[(e.y * m.w + e.x) as usize],
                _ => near(e.x, e.y),
            };
            if !ok && m.kind != "world" {
                self.err(at, format!("{what} ({:?} at {},{}) cannot be reached from {},{}", e.sym, e.x, e.y, start.0, start.1));
            }
            if matches!(e.kind, EntKind::Warp { .. } | EntKind::Trigger { .. } | EntKind::Thin { .. }) && !db::walkable(m.tile(e.x, e.y)) {
                self.err(at, format!("{what} ({:?}) stands on {:?}, which cannot be walked on; add `on .`", e.sym, m.tile(e.x, e.y)));
            }
        }
        if m.world.is_some() {
            let edge_open = (0..m.w * m.h).map(|i| (i % m.w, i / m.w)).any(|(x, y)| (x == 0 || y == 0 || x == m.w - 1 || y == m.h - 1) && seen[(y * m.w + x) as usize]);
            let has_exit = m.ents.iter().any(|e| matches!(&e.kind, EntKind::Warp { map, .. } if map == "@world"));
            if !edge_open && !has_exit {
                self.err(at, "says `world = ...` but no open tile on its edge can be reached: there is no way out".into());
            }
        }
    }

    fn ents(&mut self, at: &str, ents: &[(char, EntKind, Option<Cond>)]) {
        for (sym, kind, cond) in ents {
            if let Some(c) = cond {
                self.cond(at, c);
            }
            match kind {
                EntKind::Npc(n) => {
                    if !self.db.npcs.contains_key(n) {
                        self.err(at, format!("{sym}: no person [npc {n}]"));
                    }
                    self.used_npcs.insert(n.clone());
                }
                EntKind::Warp { map, to } | EntKind::Thin { map, to } => self.spot(at, map, to),
                EntKind::Chest { item, n } => {
                    if item != "gold" && !self.db.items.contains_key(item) {
                        self.err(at, format!("{sym}: no item {item:?}"));
                    }
                    if *n < 1 {
                        self.err(at, format!("{sym}: a chest of {n}"));
                    }
                }
                EntKind::Trigger { script, .. } | EntKind::Rub { script } => {
                    if !self.db.scripts.contains_key(script) {
                        self.err(at, format!("{sym}: no script {script:?}"));
                    }
                    self.used_scripts.insert(script.clone());
                }
                EntKind::Thing(t) => {
                    self.things.extend(t.strip_prefix("set:").map(str::to_string));
                    self.pictures.extend(crate::game::scene::more::prop(t).map(|p| p.0.to_string()));
                    if crate::game::scene::TOUCHED.contains(&t.as_str()) && t != "board" {
                        let script = format!("thing_{t}");
                        if !self.db.scripts.contains_key(&script) {
                            self.err(at, format!("{sym}: no script {script:?}"));
                        }
                        self.used_scripts.insert(script);
                    }
                }
                EntKind::Sign(_) | EntKind::Mark | EntKind::Secret(_) => {}
            }
        }
    }
}

pub fn check(db: &Db, sprites: &Sprites) -> Report {
    let mut cx = Ctx { db, r: Report::default(), read: BTreeMap::new(), written: BTreeSet::new(), used_npcs: BTreeSet::new(), pictures: BTreeSet::new(), used_quests: BTreeSet::new(), stages: BTreeSet::new(), used_scripts: BTreeSet::new(), used_monsters: BTreeSet::new(), things: BTreeSet::new(), maps: BTreeMap::new() };
    let at_of = |kind: &str, id: &str| db.origin.get(&format!("{kind} {id}")).cloned().unwrap_or_else(|| format!("[{kind} {id}]"));

    for h in db.heroes.values() {
        let at = at_of("hero", &h.id);
        for i in &h.start {
            if !db.items.contains_key(i) {
                cx.err(&at, format!("start: no item {i:?}"));
            }
        }
        for (_, s) in &h.learn {
            if !db.spells.contains_key(s) {
                cx.err(&at, format!("learn: no spell {s:?}"));
            }
        }
        for d in ["d", "u", "l"] {
            cx.sprite(sprites, &format!("{}.{d}", h.sprite));
        }
        cx.sprite(sprites, &h.face);
    }
    for s in db.spells.values() {
        let at = at_of("spell", &s.id);
        if !SCHOOLS.contains(&s.school.as_str()) {
            cx.err(&at, format!("school = {}: one of {}", s.school, SCHOOLS.join(" ")));
        }
        if !s.glyph.is_empty() && !GLYPHS.contains(&s.glyph.as_str()) {
            cx.err(&at, format!("glyph = {}: one of {}", s.glyph, GLYPHS.join(" ")));
        }
        if !["dmg", "heal", "status", "buff", "debuff", "revive", "steal", "cure", "drain", "flee", "scan", "mp"].contains(&s.kind.as_str()) {
            cx.err(&at, format!("kind = {}: unknown", s.kind));
        }
        if let Some((st, _)) = &s.status {
            if !STATUSES.contains(&st.as_str()) && st != "all" && st != "ko" {
                cx.err(&at, format!("status {st:?}: one of {}", STATUSES.join(" ")));
            }
        }
        if let Some((st, _, _)) = &s.buff {
            if !db::STATS.contains(&st.as_str()) {
                cx.err(&at, format!("buff of {st:?}: one of {}", db::STATS.join(" ")));
            }
        }
    }
    for i in db.items.values() {
        let at = at_of("item", &i.id);
        if !["use", "weapon", "armor", "charm", "key", "tome", "loot", "home"].contains(&i.kind.as_str()) {
            cx.err(&at, format!("kind = {}: one of use weapon armor charm key tome loot", i.kind));
        }
        if let Some((verb, arg)) = &i.use_ {
            match verb.as_str() {
                "heal" | "feast" | "mp" | "revive" | "elixir" | "tent" => {
                    if verb != "elixir" && verb != "tent" && arg.parse::<i32>().is_err() {
                        cx.err(&at, format!("use = {verb} {arg}: needs a number"));
                    }
                }
                "cure" => {
                    if arg != "all" && !STATUSES.contains(&arg.as_str()) {
                        cx.err(&at, format!("use = cure {arg}: no such status"));
                    }
                }
                "cast" | "learn" => {
                    if !db.spells.contains_key(arg) {
                        cx.err(&at, format!("use = {verb} {arg}: no such spell"));
                    }
                }
                "stat" => {
                    let w: Vec<&str> = arg.split_whitespace().collect();
                    if w.len() != 2 || !db::STATS.contains(&w[0]) || w[1].parse::<i32>().is_err() {
                        cx.err(&at, format!("use = stat {arg}: expected `stat <which> <n>`"));
                    }
                }
                "read" => {
                    if !db.scripts.contains_key(arg) {
                        cx.err(&at, format!("use = read {arg}: no such script"));
                    }
                    cx.used_scripts.insert(arg.clone());
                }
                v => cx.err(&at, format!("use = {v}: one of heal feast mp revive elixir tent cure cast learn stat read")),
            }
        }
        if matches!(i.kind.as_str(), "weapon" | "armor") && i.class.is_empty() {
            cx.err(&at, "a weapon or armour needs `class = ...`".into());
        }
        if !i.icon.is_empty() {
            cx.sprite(sprites, &i.icon);
        }
    }
    for m in db.monsters.values() {
        let at = at_of("monster", &m.id);
        for (s, _) in &m.skills {
            if !db.spells.contains_key(s) {
                cx.err(&at, format!("skills: no spell {s:?}"));
            }
        }
        for (i, _) in &m.drops {
            if !db.items.contains_key(i) {
                cx.err(&at, format!("drops: no item {i:?}"));
            }
        }
        if let Some(i) = &m.steal {
            if !db.items.contains_key(i) {
                cx.err(&at, format!("steal: no item {i:?}"));
            }
        }
        for e in m.weak.iter().chain(&m.resist) {
            if !SCHOOLS.contains(&e.as_str()) {
                cx.err(&at, format!("weak/resist: no school {e:?}"));
            }
        }
        if !(1..=70).contains(&m.level) {
            cx.err(&at, format!("level {}", m.level));
        }
        cx.sprite(sprites, &m.sprite);
    }
    for r in db.recipes.values() {
        let at = format!("recipe {}", r.id);
        for (i, n) in &r.need {
            if !db.items.contains_key(i) || *n < 1 {
                cx.err(&at, format!("need: no item {i:?}"));
            }
        }
        let made = if r.craft == "enchanting" { db::item_id("sword_1", 0, None) + "~" + &r.make } else { r.make.clone() };
        if !db.items.contains_key(&made) {
            cx.err(&at, format!("make = {}: no such thing", r.make));
        }
        if r.need.is_empty() || !["cooking", "smithing", "enchanting"].contains(&r.craft.as_str()) || !(0..=50).contains(&r.skill) {
            cx.err(&at, "craft = cooking, smithing or enchanting, need = item:n ..., skill = 0 to 50".into());
        }
        if r.craft == "cooking" && (r.heat.0 >= r.heat.1 || r.heat.0 < 1 || r.heat.1 > 9 || !["steady", "quick", "wild"].contains(&r.temper.as_str()) || !(4..=14).contains(&r.turns)) {
            cx.err(&at, "heat = lowest highest (1 to 9), temper = steady, quick or wild, turns = 4 to 14".into());
        }
    }
    for s in db.shops.values() {
        for i in &s.items {
            if !db.items.contains_key(i) {
                cx.err(&at_of("shop", &s.id), format!("no item {i:?}"));
            }
        }
    }
    for e in db.encounters.values() {
        let at = at_of("encounters", &e.id);
        if e.groups.is_empty() {
            cx.err(&at, "no groups".into());
        }
        for (_, g) in &e.groups {
            for m in g {
                if !db.monsters.contains_key(m) {
                    cx.err(&at, format!("no monster {m:?}"));
                }
                cx.used_monsters.insert(m.clone());
            }
        }
    }
    for n in db.npcs.values() {
        let at = at_of("npc", &n.id);
        if let Some(s) = &n.script {
            cx.script(&at, s);
        }
        cx.sprite(sprites, &if sprites.has(&n.sprite) { n.sprite.clone() } else { format!("{}.d", n.sprite) });
        if !n.face.is_empty() {
            cx.sprite(sprites, &n.face);
        }
    }
    for (id, s) in &db.scripts {
        cx.script(&at_of("script", id), s);
    }
    for c in db.chats.values() {
        let at = at_of("chat", &c.id);
        if !["road", "inn"].contains(&c.place.as_str()) {
            cx.err(&at, format!("where = {}: road or inn", c.place));
        }
        if let Some(w) = &c.cond {
            cx.cond(&at, w);
        }
        cx.script(&at, &c.script);
    }
    for b in &db.barks {
        let at = at_of("bark", &b.id);
        if let Some(w) = &b.cond {
            cx.cond(&at, w);
        }
        if let Some(f) = &b.once {
            cx.written.insert(f.clone());
        }
        for w in b.who.iter().chain(&b.with) {
            let known = db.npcs.contains_key(w) || db.heroes.contains_key(w) || sprites.has(&format!("char.{w}.d")) || crate::game::life::GROUPS.contains(&w.as_str());
            if !known {
                cx.err(&at, format!("nobody is called {w:?}, and it is no sprite or group"));
            }
        }
        for a in &b.at {
            if !db.maps.keys().any(|m| m == a || m.split('_').next() == Some(a)) && !db.themes.contains_key(a) && !["town", "field", "dungeon", "interior", "world"].contains(&a.as_str()) {
                cx.err(&at, format!("where: no map, region, theme or kind {a:?}"));
            }
        }
        for l in &b.lines {
            for p in l.split(" / ") {
                if p.chars().count() > 110 {
                    cx.err(&at, format!("too long for a bubble ({}): {p}", p.chars().count()));
                }
            }
            if b.with.is_empty() == l.contains(" / ") {
                cx.warn(&at, format!("a talk of two needs `with =` and ` / ` in its lines: {l}"));
            }
        }
        if let Some((q, n)) = &b.quest {
            cx.used_quests.insert(q.clone());
            cx.stages.insert((q.clone(), *n));
            if !db.quests.get(q).is_some_and(|q| q.stages.iter().any(|s| s.0 == *n)) {
                cx.err(&at, format!("no quest {q} with a stage {n}"));
            }
        }
    }
    for s in db.secrets.values() {
        let at = at_of("secret", &s.id);
        if !db.maps.contains_key(&s.map) {
            cx.err(&at, format!("no map {:?}", s.map));
        }
        if let Some(w) = &s.cond {
            cx.cond(&at, w);
        }
        if !s.item.is_empty() && s.item != "gold" && !db.items.contains_key(&s.item) {
            cx.err(&at, format!("no item {:?}", s.item));
        }
        if let Some((q, n)) = &s.quest {
            cx.used_quests.insert(q.clone());
            cx.stages.insert((q.clone(), *n));
            if !db.quests.get(q).is_some_and(|q| q.stages.iter().any(|s| s.0 == *n)) {
                cx.err(&at, format!("no quest {q} with a stage {n}"));
            }
        }
    }
    for f in db.fish.values() {
        let at = at_of("fish", &f.id);
        if let Some(w) = &f.when {
            cx.cond(&at, w);
        }
        if let Some(w) = f.waters.iter().find(|w| !["river", "marsh", "sea", "snow", "desert", "forest"].contains(&w.as_str())) {
            cx.err(&at, format!("waters: no such water {w:?}"));
        }
    }
    for w in db.gamblers.values() {
        cx.sprite(sprites, &w.face);
    }
    if !db.scripts.contains_key("start") {
        cx.err("data", "there is no [script start]: the game cannot begin".into());
    }
    cx.used_scripts.insert("start".into());
    for t in db.themes.values() {
        for names in t.tiles.values() {
            for n in names {
                cx.sprite(sprites, n);
            }
        }
    }
    for m in db.maps.values() {
        for t in m.ents.iter().filter_map(|e| if let EntKind::Thing(t) = &e.kind { Some(t) } else { None }) {
            // (`:SPRITE ..` and `=SPRITE ..` name the picture itself; `set:` is looked at below.)
            match t.strip_prefix([':', '=']) {
                Some(p) => cx.sprite(sprites, p.split(' ').next().unwrap_or(p)),
                None if t.starts_with("set:") => {}
                None if t == "cold" || sprites.has(&format!("icon.{t}")) => {}
                None if crate::game::scene::full(t) => cx.sprite(sprites, t),
                None => cx.sprite(sprites, &format!("tile.{t}")),
            }
        }
        let at = m.at.clone();
        if !db.themes.contains_key(&m.theme) {
            cx.err(&at, format!("no theme {:?}", m.theme));
        }
        if !["town", "field", "dungeon", "interior"].contains(&m.kind.as_str()) {
            cx.err(&at, format!("kind = {}: one of town field dungeon interior", m.kind));
        }
        if let Some(e) = &m.enc {
            if !db.encounters.contains_key(e) {
                cx.err(&at, format!("no encounters {e:?}"));
            }
        }
        if let Some(p) = &m.world {
            if !db.places.contains_key(p) {
                cx.err(&at, format!("world = {p}: no such place"));
            }
        }
        if let Some(s) = &m.enter {
            if !db.scripts.contains_key(s) {
                cx.err(&at, format!("enter = {s}: no such script"));
            }
            cx.used_scripts.insert(s.clone());
        }
        let mut in_grid = BTreeSet::new();
        for (y, row) in m.grid.iter().enumerate() {
            for (x, &ch) in row.iter().enumerate() {
                if ch.is_ascii_uppercase() || ch.is_ascii_digit() {
                    in_grid.insert(ch);
                    if !m.ents.iter().any(|e| e.sym == ch) {
                        cx.err(&at, format!("the grid has {ch:?} at {x},{y}, but there is no `{ch} = ...` line"));
                    }
                } else if !TILE_NAMES.iter().any(|(c, _)| *c == ch) {
                    cx.err(&at, format!("the grid has {ch:?} at {x},{y}, which is no tile"));
                }
            }
        }
        for e in &m.ents {
            if !in_grid.contains(&e.sym) && (e.sym as u32) < db::MORE {
                cx.err(&at, format!("`{} = ...` is given, but the grid has no {:?}", e.sym, e.sym));
            }
        }
        let ents: Vec<_> = m.ents.iter().map(|e| (e.sym, e.kind.clone(), e.cond.clone())).collect();
        cx.ents(&at, &ents);
        if m.grid.is_empty() {
            cx.err(&at, "has no `grid:`".into());
        } else {
            cx.walk_map(&m.id, &at);
        }
    }
    for d in db.dungeons.values() {
        let at = d.at.clone();
        if !db.themes.contains_key(&d.theme) {
            cx.err(&at, format!("no theme {:?}", d.theme));
        }
        if !["rooms", "cave", "maze", "grove"].contains(&d.gen.as_str()) {
            cx.err(&at, format!("gen = {}: one of rooms cave maze grove", d.gen));
        }
        if !(1..=12).contains(&d.floors) {
            cx.err(&at, format!("floors = {}", d.floors));
        }
        if let Some(e) = &d.enc {
            if !db.encounters.contains_key(e) {
                cx.err(&at, format!("no encounters {e:?}"));
            }
        }
        match (&d.world, &d.up) {
            (Some(p), _) if !db.places.contains_key(p) => cx.err(&at, format!("world = {p}: no such place")),
            (None, None) => cx.err(&at, "needs `world = <place>` or `up = <map> <spot>`: where do its first stairs lead?".into()),
            _ => {}
        }
        for (f, _) in &d.ents {
            if *f < 1 || *f > d.floors {
                cx.err(&at, format!("f{f}: there is no such floor"));
            }
        }
        let ents: Vec<_> = d.ents.iter().map(|(_, e)| e).chain(d.more.iter().map(|m| &m.3)).map(|e| (e.sym, e.kind.clone(), e.cond.clone())).collect();
        cx.ents(&at, &ents);
        if let Some((map, to)) = &d.up {
            cx.spot(&at, map, to);
        }
        if let Some((map, to)) = &d.down {
            cx.spot(&at, map, to);
        }
        for n in 1..=d.floors.clamp(1, 12) {
            cx.walk_map(&format!("{}_{n}", d.id), &format!("{at} floor {n}"));
        }
    }
    for p in db.places.values() {
        let at = at_of("place", &p.id);
        match db.worlds.get(&p.world) {
            None => cx.err(&at, format!("no world {:?}", p.world)),
            Some(w) => {
                let rows = w.atlas.len() as i32;
                let cols = w.atlas.first().map_or(0, |r| r.len()) as i32;
                if p.page.0 < 0 || p.page.1 < 0 || p.page.0 >= cols || p.page.1 >= rows {
                    cx.err(&at, format!("page {} {} is off the atlas ({cols} by {rows})", p.page.0, p.page.1));
                }
            }
        }
        cx.spot(&at, &p.map, &p.entry);
        for r in &p.roads {
            if !db.places.contains_key(r) {
                cx.err(&at, format!("road to {r:?}: no such place"));
            }
        }
        if let Some(c) = &p.cond {
            cx.cond(&at, c);
        }
    }
    for w in db.worlds.values() {
        let at = at_of("world", &w.id);
        let Some(m) = cx.map(&w.id).cloned() else { continue };
        for (z, table) in &w.enc {
            if !db.encounters.contains_key(table) {
                cx.err(&at, format!("enc {z} = {table}: no such encounters"));
            }
        }
        let mine: Vec<_> = db.places.values().filter(|p| p.world == w.id).collect();
        if let Some(first) = mine.first() {
            let foot = world::reach(&m, world::place_at(first), false);
            let sail = world::reach(&m, world::place_at(first), true);
            for p in &mine {
                let (x, y) = world::place_at(p);
                if !sail[(y * m.w + x) as usize] {
                    cx.err(&at, format!("place {} cannot be reached at all", p.id));
                } else if !foot[(y * m.w + x) as usize] {
                    cx.warn(&at, format!("place {} can only be reached by ship from {}", p.id, first.id));
                }
            }
        }
    }
    for p in std::mem::take(&mut cx.pictures) {
        cx.sprite(sprites, &p);
    }
    for (at, what) in crate::game::heart::faults(db) {
        cx.err(&at, what);
    }
    for (at, what) in crate::work::faults(db).into_iter().chain(db.lore.faults(db, sprites)) {
        cx.err(&at, what);
    }
    // What is defined and never used; what is read and never set.
    for id in db.npcs.keys() {
        if !cx.used_npcs.contains(id) && !id.starts_with("law_") && !id.starts_with("home_") && !id.starts_with("hrt_") && !id.starts_with("party_") && !script_speaker(db, id) {
            cx.warn(&at_of("npc", id), "stands on no map and speaks in no script".into());
        }
    }
    for id in db.quests.keys() {
        if !cx.used_quests.contains(id) {
            cx.warn(&at_of("quest", id), "no script ever starts it".into());
        } else {
            for (n, _) in db.quests[id].stages.iter().filter(|s| s.0 != 100).chain([&(100, String::new())]) {
                if !cx.stages.contains(&(id.clone(), *n)) {
                    cx.err(&at_of("quest", id), if *n == 100 { "nothing ever finishes it".into() } else { format!("nothing ever moves it to stage {n}") });
                }
            }
        }
    }
    for id in db.scripts.keys() {
        if !cx.used_scripts.contains(id) && !id.starts_with("law_") && !id.starts_with("home_") && !id.starts_with("hrt_") && !id.starts_with("night_") && !id.starts_with("intro2_board_") && !db.works.values().any(|w| w.play == *id) {
            cx.warn(&at_of("script", id), "nothing runs it".into());
        }
    }
    for t in std::mem::take(&mut cx.things).into_iter().filter(|t| t != "lantern") {
        if crate::game::scene::thing_sprite(&t, &|n| sprites.has(n)).is_none() {
            cx.r.missing_sprites.insert(format!("prop.{t}"));
        }
    }
    let read = std::mem::take(&mut cx.read);
    for (name, at) in read {
        if !cx.written.contains(&name) && !name.starts_with("law_") && !name.starts_with("home_") {
            cx.warn(&at, format!("reads {name:?}, which no script ever sets (a slip of the pen?)"));
        }
    }
    cx.r
}

fn script_speaker(db: &Db, id: &str) -> bool {
    let mut found = false;
    let mut look = |b: &script::Block| {
        script::visit(b, &mut |s| {
            if matches!(s, Stmt::Say { who, .. } if who == id) {
                found = true;
            }
        })
    };
    db.scripts.values().for_each(&mut look);
    db.npcs.values().filter_map(|n| n.script.as_ref()).for_each(&mut look);
    found
}

/// How much there is: for the README and for pride.
pub fn stats(db: &Db) -> Vec<(String, usize)> {
    let mut words = 0;
    let mut lines = 0;
    let mut count = |b: &script::Block| {
        script::visit(b, &mut |s| {
            if let Stmt::Say { text, .. } = s {
                lines += 1;
                words += text.split_whitespace().count();
            }
        })
    };
    db.scripts.values().for_each(&mut count);
    db.npcs.values().filter_map(|n| n.script.as_ref()).for_each(&mut count);
    let floors: usize = db.dungeons.values().map(|d| d.floors as usize).sum();
    vec![
        ("words of dialogue".into(), words),
        ("lines of dialogue".into(), lines),
        ("people".into(), db.npcs.len()),
        ("quests".into(), db.quests.len()),
        ("drawn maps".into(), db.maps.len()),
        ("dungeons".into(), db.dungeons.len()),
        ("dungeon floors".into(), floors),
        ("places on the world".into(), db.places.len()),
        ("monsters".into(), db.monsters.len()),
        ("items".into(), db.items.len()),
        ("spells and skills".into(), db.spells.len()),
        ("shops".into(), db.shops.len()),
        ("recipes".into(), db.recipes.len()),
        ("scripts".into(), db.scripts.len()),
    ]
}
