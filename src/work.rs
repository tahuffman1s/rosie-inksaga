//! Work that people have for the party, again and again: the notes on the boards and what is
//! asked in passing (`[work id]` in data/db/work_*.db, docs/CONTENT.md). Who has which work on
//! what day is worked out by `game::jobs`.

use crate::data::Block;
use crate::db::{Db, EntKind};
use crate::script::{parse_cond, Cond};
use std::collections::BTreeSet;

/// hunt bring fish cook smith letter lost cheer bounty: things to do. word: only a note.
pub const KINDS: [&str; 10] = ["hunt", "bring", "fish", "cook", "smith", "letter", "lost", "cheer", "bounty", "word"];
/// What a note may be written on.
pub const LOOKS: [&str; 7] = ["sheet", "torn", "ledger", "card", "child", "seal", "poster"];

#[derive(Clone, Debug, Default)]
pub struct Work {
    pub id: String,
    pub kind: String,
    /// Who may write it: ids of people, sprites, or groups (`game::life::groups`).
    pub who: Vec<String>,
    /// Maps, or regions (what a map's id begins with); empty: wherever who writes it lives.
    pub at: Vec<String>,
    /// Monsters, or items; empty: something that fits the place.
    pub what: Vec<String>,
    pub need: Option<(i32, i32)>,
    /// Whom a letter is for, or who is to be cheered up; `far`: someone in another town.
    pub to: Vec<String>,
    /// What is lost, and the name of a wanted beast; and who is with it.
    pub thing: String,
    pub named: String,
    pub with: Vec<String>,
    pub cond: Option<Cond>,
    /// A thing that goes on from note to note: its name, and which part this is.
    pub tale: Option<(String, i32)>,
    pub look: String,
    pub sign: String,
    /// What the book calls it.
    pub title: String,
    pub note: String,
    /// The same asked face to face, where it may be.
    pub ask: String,
    /// Said when it is done; by who got the letter; when the lost thing is found, or the
    /// wanted one; by who needs cheering, and what one can say to them (the first is right).
    pub done: String,
    pub read: String,
    pub found: String,
    pub hello: String,
    pub say: Vec<(String, String)>,
    pub rep: Option<(String, i32)>,
    /// Where the lost thing is; and a script that is played when the work is handed in (such a
    /// note hangs before all others while its `when` holds).
    pub spot: Option<(i32, i32)>,
    pub play: String,
    /// It hangs before all others on every so many days.
    pub often: i32,
}

impl Work {
    pub fn parse(b: &Block, errs: &mut Vec<String>) -> Work {
        let at = b.at();
        let list = |k: &str| -> Vec<String> { b.get(k).unwrap_or("").split_whitespace().map(|s| s.to_string()).collect() };
        let pair = |k: &str| {
            let w = list(k);
            Some((w.first()?.clone(), w.get(1).and_then(|n| n.parse::<i32>().ok()).unwrap_or(1)))
        };
        const KEYS: [&str; 25] = ["kind", "who", "where", "what", "need", "to", "thing", "named", "with", "when", "tale", "look", "sign", "title", "note", "ask", "done", "read", "found", "hello", "say", "rep", "spot", "play", "often"];
        for (k, _) in &b.props {
            if !KEYS.contains(k) {
                errs.push(format!("{at}: {k}: a work has no such thing"));
            }
        }
        let cond = b.get("when").and_then(|c| parse_cond(c).map_err(|e| errs.push(format!("{at}: when = {c}: {e}"))).ok());
        let need: Vec<i32> = list("need").iter().filter_map(|n| n.parse().ok()).collect();
        let say = b.all("say").filter_map(|s| s.split_once('|')).map(|(a, r)| (a.trim().to_string(), r.trim().to_string())).collect();
        Work {
            id: b.id.clone(),
            kind: b.str("kind", ""),
            who: list("who"),
            at: list("where"),
            what: list("what"),
            need: need.first().map(|a| (*a, *need.get(1).unwrap_or(a))),
            to: list("to"),
            thing: b.str("thing", ""),
            named: b.str("named", ""),
            with: list("with"),
            cond,
            tale: pair("tale"),
            look: b.str("look", ""),
            sign: b.str("sign", ""),
            title: b.str("title", ""),
            note: b.str("note", ""),
            ask: b.str("ask", ""),
            done: b.str("done", ""),
            read: b.str("read", ""),
            found: b.str("found", ""),
            hello: b.str("hello", ""),
            say,
            rep: pair("rep"),
            spot: b.get("spot").and_then(|s| s.split_once(',')).and_then(|(x, y)| Some((x.trim().parse().ok()?, y.trim().parse().ok()?))),
            play: b.str("play", ""),
            often: b.int("often", 0),
        }
    }

    /// Something to do, and not only something to read?
    pub fn is_job(&self) -> bool {
        self.kind != "word"
    }
}

/// What is wrong with the notes, for the checker: where, and what.
pub fn faults(db: &Db) -> Vec<(String, String)> {
    let mut out = Vec::new();
    let stands: BTreeSet<&String> = db.maps.values().flat_map(|m| &m.ents).filter_map(|e| if let EntKind::Npc(id) = &e.kind { Some(id) } else { None }).collect();
    for w in db.works.values() {
        let at = db.origin.get(&format!("work {}", w.id)).cloned().unwrap_or_default();
        let mut bad = |s: String| out.push((at.clone(), s));
        let somebody = |t: &String| stands.contains(t) || crate::game::life::GROUPS.contains(&t.as_str()) || db.npcs.values().any(|n| n.sprite.strip_prefix("char.") == Some(t.as_str()));
        if !KINDS.contains(&w.kind.as_str()) {
            bad(format!("kind = {}: one of {}", w.kind, KINDS.join(" ")));
        }
        if !w.look.is_empty() && !LOOKS.contains(&w.look.as_str()) {
            bad(format!("look = {}: one of {}", w.look, LOOKS.join(" ")));
        }
        if w.who.is_empty() {
            bad("nobody writes it (who =)".into());
        }
        for t in w.who.iter().filter(|t| !somebody(t)) {
            bad(format!("who: nobody is {t:?}"));
        }
        for t in w.to.iter().filter(|t| *t != "far" && !stands.contains(t)) {
            bad(format!("to: {t:?} stands on no map"));
        }
        for m in w.at.iter().filter(|a| !db.maps.keys().any(|m| m == *a || m.split('_').next() == Some(a))) {
            bad(format!("where: no map or region {m:?}"));
        }
        if !w.play.is_empty() && !db.scripts.contains_key(&w.play) {
            bad(format!("play: no script {:?}", w.play));
        }
        let hunts = matches!(w.kind.as_str(), "hunt" | "bounty");
        for x in w.what.iter().chain(&w.with) {
            let there = if hunts { db.monsters.contains_key(x) } else { db.items.get(x).is_some_and(|i| i.kind != "key") };
            if !there {
                bad(format!("what: no {} {x:?}", if hunts { "monster" } else { "item that may be asked for" }));
            }
        }
        if let Some((f, _)) = &w.rep {
            if !crate::db::FACTIONS.iter().any(|x| x.0 == f) {
                bad(format!("rep: no faction {f:?}"));
            }
        }
        let mut must = vec![("note", w.note.is_empty())];
        if w.is_job() {
            must.extend([("title", w.title.is_empty()), ("done", w.done.is_empty() && w.kind != "letter")]);
        }
        match w.kind.as_str() {
            "letter" => must.push(("read", w.read.is_empty())),
            "lost" => must.push(("thing", w.thing.is_empty())),
            "cheer" => must.extend([("hello", w.hello.is_empty()), ("to", w.to.is_empty()), ("three things to say (say =)", w.say.len() != 3)]),
            "bounty" => must.extend([("named", w.named.is_empty()), ("what", w.what.is_empty()), ("found", w.found.is_empty())]),
            _ => {}
        }
        for (k, _) in must.into_iter().filter(|m| m.1) {
            bad(format!("a {} needs {k}", w.kind));
        }
    }
    out
}
