//! The little language that dialogue, quests and events are written in (docs/CONTENT.md).
//!
//! Indentation makes blocks. A line is a spoken line (`who: text`), narration (`* text`)
//! or a command. The parser turns a raw section into statements; [`Vm`] runs them, stopping
//! wherever the player has to read, choose, fight or shop.

use crate::data::words;
use std::rc::Rc;

#[derive(Clone, Debug, PartialEq)]
pub enum Cond {
    /// `name`: the variable is not 0.
    Var(String),
    Not(Box<Cond>),
    Cmp(String, Op, i32),
    And(Box<Cond>, Box<Cond>),
    Or(Box<Cond>, Box<Cond>),
}

#[derive(Clone, Copy, Debug, PartialEq, Eq)]
pub enum Op {
    Eq,
    Ne,
    Lt,
    Le,
    Gt,
    Ge,
}

#[derive(Clone, Debug, PartialEq)]
pub enum Stmt {
    /// `who` empty: narration.
    Say { who: String, text: String },
    Choice(Vec<Opt>),
    If(Vec<(Cond, Block)>, Option<Block>),
    Set(String, i32),
    Add(String, i32),
    Give(String, i32),
    Take(String, i32),
    Gold(i32),
    Xp(i32),
    Join(String),
    Leave(String),
    Quest(String, i32),
    /// `alone`: one hero fights it by themselves (a duel), if they are of the company.
    Battle { mons: Vec<String>, noflee: bool, nolose: bool, alone: Option<String> },
    Shop(String),
    /// Something of the law, of the crafts, or of the notice boards: see `Game::law`,
    /// `Game::craft`, `Game::board`.
    Law(String),
    Craft(String),
    Board(String),
    /// Something between the hero and somebody (`Game::heart`): `heart aldith 3`.
    Heart(String),
    /// Something is seen to happen (`game::scene`).
    Scene(String),
    /// Trace the symbol of a spell with somebody looking on; then `traced` and `won`.
    Trace(String),
    /// A lock on something that is no door; then `won`.
    Pick(i32),
    /// Play Blot for gold against this gambler.
    Cards(String),
    Inn(i32),
    Warp { map: String, to: String },
    Heal,
    Learn(String, String),
    Rep(String, i32),
    Run(String),
    End,
    Ending(i32),
    /// A device effect: flash, shake, dark, light, blank, page.
    Fx(String),
    /// Something about a house of one's own (`game::home`).
    Home(String),
    /// Change a tile of a map for good: map, the symbol or "x,y", the new tile character.
    Tile { map: String, at: String, ch: char },
    /// A chapter card.
    Title(String, String),
    Save,
    /// Let the player name a hero.
    Name(String),
    /// Go through the page at a thin place (to the map and symbol given).
    Flip { map: String, to: String },
    /// Pass game time, in minutes.
    Time(i32),
    /// Pass game time until it is this hour (`time until 7`).
    Until(i32),
    /// Open the party chooser.
    Party,
}

pub type Block = Rc<Vec<Stmt>>;

#[derive(Clone, Debug, PartialEq)]
pub struct Opt {
    pub label: String,
    pub cond: Option<Cond>,
    pub body: Block,
}

/// What conditions are asked of.
pub trait Vars {
    fn var(&self, name: &str) -> i32;
}

impl Cond {
    pub fn eval(&self, v: &dyn Vars) -> bool {
        match self {
            Cond::Var(n) => v.var(n) != 0,
            Cond::Not(c) => !c.eval(v),
            Cond::And(a, b) => a.eval(v) && b.eval(v),
            Cond::Or(a, b) => a.eval(v) || b.eval(v),
            Cond::Cmp(n, op, k) => {
                let x = v.var(n);
                match op {
                    Op::Eq => x == *k,
                    Op::Ne => x != *k,
                    Op::Lt => x < *k,
                    Op::Le => x <= *k,
                    Op::Gt => x > *k,
                    Op::Ge => x >= *k,
                }
            }
        }
    }

    /// Every variable name the condition reads.
    pub fn names(&self, out: &mut Vec<String>) {
        match self {
            Cond::Var(n) | Cond::Cmp(n, _, _) => out.push(n.clone()),
            Cond::Not(c) => c.names(out),
            Cond::And(a, b) | Cond::Or(a, b) => {
                a.names(out);
                b.names(out);
            }
        }
    }
}

/// `a and b or c`: `and` binds tighter. Terms: `name`, `!name`, `not name`,
/// `name >= 3`, `has item [n]`, `party id`.
pub fn parse_cond(s: &str) -> Result<Cond, String> {
    let w = words(s);
    if w.is_empty() {
        return Err("empty condition".into());
    }
    let mut ors: Vec<Cond> = Vec::new();
    for part in w.split(|t| t == "or") {
        let mut ands: Vec<Cond> = Vec::new();
        for term in part.split(|t| t == "and") {
            ands.push(parse_term(term)?);
        }
        let mut it = ands.into_iter();
        let first = it.next().ok_or("empty condition")?;
        ors.push(it.fold(first, |a, b| Cond::And(Box::new(a), Box::new(b))));
    }
    let mut it = ors.into_iter();
    let first = it.next().ok_or("empty condition")?;
    Ok(it.fold(first, |a, b| Cond::Or(Box::new(a), Box::new(b))))
}

fn ident(s: &str) -> bool {
    !s.is_empty() && s.chars().all(|c| c.is_ascii_lowercase() || c.is_ascii_digit() || c == '_' || c == '.')
}

fn parse_term(t: &[String]) -> Result<Cond, String> {
    let t: Vec<&str> = t.iter().map(|s| s.as_str()).collect();
    let name = |s: &str| if ident(s) { Ok(s.to_string()) } else { Err(format!("bad name {s:?} in a condition")) };
    let op = |s: &str| match s {
        "==" | "=" => Ok(Op::Eq),
        "!=" => Ok(Op::Ne),
        "<" => Ok(Op::Lt),
        "<=" => Ok(Op::Le),
        ">" => Ok(Op::Gt),
        ">=" => Ok(Op::Ge),
        o => Err(format!("unknown comparison {o:?}")),
    };
    let num = |s: &str| s.parse::<i32>().map_err(|_| format!("expected a number, got {s:?}"));
    match t.as_slice() {
        [] => Err("empty term in a condition".into()),
        ["not", rest @ ..] => Ok(Cond::Not(Box::new(parse_term(&rest.iter().map(|s| s.to_string()).collect::<Vec<_>>())?))),
        [n] if n.starts_with('!') => Ok(Cond::Not(Box::new(Cond::Var(name(&n[1..])?)))),
        ["has", item] => Ok(Cond::Cmp(format!("has.{}", name(item)?), Op::Ge, 1)),
        ["has", item, n] => Ok(Cond::Cmp(format!("has.{}", name(item)?), Op::Ge, num(n)?)),
        ["party", id] => Ok(Cond::Var(format!("party.{}", name(id)?))),
        [n] => Ok(Cond::Var(name(n)?)),
        [n, o, k] => Ok(Cond::Cmp(name(n)?, op(o)?, num(k)?)),
        other => Err(format!("cannot read the condition {:?}", other.join(" "))),
    }
}

struct Line<'a> {
    n: usize,
    indent: usize,
    text: &'a str,
}

/// A raw section as statements. Errors are "line N: what".
pub fn parse(lines: &[(usize, &str)]) -> Result<Block, Vec<String>> {
    let mut ls = Vec::new();
    let mut errs = Vec::new();
    for (n, raw) in lines {
        let t = raw.trim_start();
        if t.is_empty() || t.starts_with('#') {
            continue;
        }
        if raw.contains('\t') {
            errs.push(format!("line {n}: a tab; indent with spaces"));
        }
        ls.push(Line { n: *n, indent: raw.len() - t.len(), text: t.trim_end() });
    }
    let mut pos = 0;
    let indent = ls.first().map_or(0, |l| l.indent);
    let block = parse_block(&ls, &mut pos, indent, &mut errs);
    if pos < ls.len() {
        errs.push(format!("line {}: indented less than the first line of the script", ls[pos].n));
    }
    if errs.is_empty() {
        Ok(Rc::new(block))
    } else {
        Err(errs)
    }
}

/// The lines under `ls[*pos - 1]` that are indented deeper than `parent`.
fn child_block(ls: &[Line<'_>], pos: &mut usize, parent: usize, errs: &mut Vec<String>) -> Vec<Stmt> {
    match ls.get(*pos) {
        Some(l) if l.indent > parent => {
            let ind = l.indent;
            parse_block(ls, pos, ind, errs)
        }
        _ => Vec::new(),
    }
}

fn parse_block(ls: &[Line<'_>], pos: &mut usize, indent: usize, errs: &mut Vec<String>) -> Vec<Stmt> {
    let mut out = Vec::new();
    while let Some(l) = ls.get(*pos) {
        if l.indent < indent {
            break;
        }
        if l.indent > indent {
            errs.push(format!("line {}: indented deeper than expected", l.n));
            *pos += 1;
            continue;
        }
        *pos += 1;
        let t = l.text;
        let (head, rest) = t.split_once(' ').map_or((t, ""), |(a, b)| (a, b.trim()));
        match head {
            "*" => out.push(Stmt::Say { who: String::new(), text: rest.to_string() }),
            "if" => {
                let mut arms = Vec::new();
                let mut otherwise = None;
                let cond = parse_cond(rest).unwrap_or_else(|e| {
                    errs.push(format!("line {}: {e}", l.n));
                    Cond::Var("x".into())
                });
                arms.push((cond, Rc::new(child_block(ls, pos, indent, errs))));
                while let Some(nl) = ls.get(*pos).filter(|nl| nl.indent == indent) {
                    let (h, r) = nl.text.split_once(' ').map_or((nl.text, ""), |(a, b)| (a, b.trim()));
                    if h == "elif" {
                        *pos += 1;
                        let cond = parse_cond(r).unwrap_or_else(|e| {
                            errs.push(format!("line {}: {e}", nl.n));
                            Cond::Var("x".into())
                        });
                        arms.push((cond, Rc::new(child_block(ls, pos, indent, errs))));
                    } else if h == "else" {
                        *pos += 1;
                        otherwise = Some(Rc::new(child_block(ls, pos, indent, errs)));
                        break;
                    } else {
                        break;
                    }
                }
                out.push(Stmt::If(arms, otherwise));
            }
            "elif" | "else" => errs.push(format!("line {}: `{head}` without an `if` before it", l.n)),
            "choice" => {
                let mut opts = Vec::new();
                while let Some(ol) = ls.get(*pos).filter(|ol| ol.indent > indent) {
                    let oi = ol.indent;
                    if !ol.text.starts_with('"') {
                        errs.push(format!("line {}: an answer of a choice must be \"in quotes\"", ol.n));
                        *pos += 1;
                        continue;
                    }
                    *pos += 1;
                    let w = words(ol.text);
                    let label = w.first().cloned().unwrap_or_default();
                    let cond = match w.get(1).map(|s| s.as_str()) {
                        Some("if") => {
                            let c = ol.text.rsplit_once("\" if ").map(|(_, c)| c).unwrap_or("");
                            match parse_cond(c) {
                                Ok(c) => Some(c),
                                Err(e) => {
                                    errs.push(format!("line {}: {e}", ol.n));
                                    None
                                }
                            }
                        }
                        Some(x) => {
                            errs.push(format!("line {}: after the answer only `if ...` may follow, got {x:?}", ol.n));
                            None
                        }
                        None => None,
                    };
                    let body = Rc::new(child_block(ls, pos, oi, errs));
                    opts.push(Opt { label, cond, body });
                }
                if opts.is_empty() {
                    errs.push(format!("line {}: a choice without answers", l.n));
                }
                out.push(Stmt::Choice(opts));
            }
            _ => match parse_stmt(head, rest, t) {
                Ok(s) => out.push(s),
                Err(e) => errs.push(format!("line {}: {e}", l.n)),
            },
        }
        // A plain statement has no children.
        if let Some(nl) = ls.get(*pos) {
            if nl.indent > indent && !matches!(out.last(), Some(Stmt::If(..) | Stmt::Choice(..))) {
                errs.push(format!("line {}: indented under a line that takes no block", nl.n));
                while ls.get(*pos).is_some_and(|x| x.indent > indent) {
                    *pos += 1;
                }
            }
        }
    }
    out
}

fn parse_stmt(head: &str, rest: &str, whole: &str) -> Result<Stmt, String> {
    // A spoken line: `who: text` or `"Any Name": text`.
    if let Some(who) = head.strip_suffix(':') {
        if ident(who) && !rest.is_empty() {
            return Ok(Stmt::Say { who: who.to_string(), text: rest.to_string() });
        }
    }
    if whole.starts_with('"') {
        if let Some((name, text)) = whole[1..].split_once("\": ") {
            return Ok(Stmt::Say { who: format!("\"{name}"), text: text.trim().to_string() });
        }
    }
    let w = words(rest);
    let a = |i: usize| w.get(i).map(|s| s.as_str());
    let need = |i: usize, what: &str| a(i).ok_or_else(|| format!("`{head}` needs {what}"));
    let id = |i: usize, what: &str| need(i, what).and_then(|s| if ident(s) { Ok(s.to_string()) } else { Err(format!("`{head}`: bad {what} {s:?}")) });
    let int = |i: usize, default: Option<i32>| match (a(i), default) {
        (Some(s), _) => s.parse::<i32>().map_err(|_| format!("`{head}`: expected a number, got {s:?}")),
        (None, Some(d)) => Ok(d),
        (None, None) => Err(format!("`{head}` needs a number")),
    };
    let max = |n: usize| if w.len() > n { Err(format!("`{head}`: too many words ({})", w[n..].join(" "))) } else { Ok(()) };
    Ok(match head {
        "set" => {
            max(2)?;
            Stmt::Set(id(0, "a name")?, int(1, Some(1))?)
        }
        "add" => {
            max(2)?;
            Stmt::Add(id(0, "a name")?, int(1, Some(1))?)
        }
        "give" => {
            max(2)?;
            Stmt::Give(id(0, "an item")?, int(1, Some(1))?)
        }
        "take" => {
            max(2)?;
            Stmt::Take(id(0, "an item")?, int(1, Some(1))?)
        }
        "gold" => {
            max(1)?;
            Stmt::Gold(int(0, None)?)
        }
        "xp" => {
            max(1)?;
            Stmt::Xp(int(0, None)?)
        }
        "join" => Stmt::Join(id(0, "a hero")?),
        "leave" => Stmt::Leave(id(0, "a hero")?),
        "quest" => {
            max(2)?;
            Stmt::Quest(id(0, "a quest")?, int(1, None)?)
        }
        "battle" => {
            let mut mons = Vec::new();
            let (mut noflee, mut nolose) = (false, false);
            let mut alone = None;
            let mut it = w.iter();
            while let Some(x) = it.next() {
                match x.as_str() {
                    "alone" => match it.next() {
                        Some(h) if ident(h) => alone = Some(h.clone()),
                        _ => return Err("`battle ... alone` needs a hero".into()),
                    },
                    "noflee" => noflee = true,
                    "nolose" => nolose = true,
                    m if ident(m) => mons.push(m.to_string()),
                    m => return Err(format!("`battle`: bad monster {m:?}")),
                }
            }
            if mons.is_empty() || mons.len() > 6 {
                return Err("`battle` needs one to six monsters".into());
            }
            Stmt::Battle { mons, noflee, nolose, alone }
        }
        "shop" => Stmt::Shop(id(0, "a shop")?),
        "cards" => Stmt::Cards(id(0, "a gambler")?),
        "law" => Stmt::Law(id(0, "what")?),
        "craft" => Stmt::Craft(id(0, "what")?),
        "trace" => Stmt::Trace(id(0, "a spell")?),
        "pick" => Stmt::Pick(int(0, Some(1))?),
        "board" => {
            max(3)?;
            id(0, "what")?;
            Stmt::Board(w.join(" "))
        }
        "home" => Stmt::Home(id(0, "what")?),
        "heart" => {
            max(3)?;
            id(0, "somebody")?;
            need(1, "what")?;
            Stmt::Heart(w.join(" "))
        }
        "scene" => {
            let words: Vec<&str> = w.iter().map(|s| s.as_str()).collect();
            if !crate::game::scene::fits(&words) {
                return Err(format!("`scene`: {:?} is none", words.join(" ")));
            }
            Stmt::Scene(words.join(" "))
        }
        "inn" => Stmt::Inn(int(0, None)?),
        "warp" => {
            max(2)?;
            // (`@world` and a place: out on its world.)
            let map = if a(0) == Some("@world") { "@world".to_string() } else { id(0, "a map")? };
            Stmt::Warp { map, to: need(1, "a symbol or x,y")?.to_string() }
        }
        "flip" => {
            max(2)?;
            Stmt::Flip { map: id(0, "a map")?, to: need(1, "a symbol or x,y")?.to_string() }
        }
        "heal" => Stmt::Heal,
        "learn" => {
            max(2)?;
            Stmt::Learn(id(0, "a hero")?, id(1, "a spell")?)
        }
        "rep" => {
            max(2)?;
            Stmt::Rep(id(0, "a faction")?, int(1, None)?)
        }
        "run" => Stmt::Run(id(0, "a script")?),
        "end" => Stmt::End,
        "ending" => Stmt::Ending(int(0, None)?),
        "fx" => {
            let k = need(0, "an effect")?;
            if !["flash", "shake", "dark", "light", "blank", "page"].contains(&k) {
                return Err(format!("`fx`: unknown effect {k:?}"));
            }
            Stmt::Fx(k.to_string())
        }
        "tile" => {
            max(3)?;
            let ch = need(2, "a tile character")?;
            let mut cs = ch.chars();
            match (cs.next(), cs.next()) {
                (Some(c), None) => Stmt::Tile { map: id(0, "a map")?, at: need(1, "a symbol or x,y")?.to_string(), ch: c },
                _ => return Err(format!("`tile`: the tile must be one character, got {ch:?}")),
            }
        }
        "title" => Stmt::Title(need(0, "a heading")?.to_string(), a(1).unwrap_or("").to_string()),
        "save" => Stmt::Save,
        "name" => Stmt::Name(id(0, "a hero")?),
        "time" if a(0) == Some("until") => Stmt::Until(int(1, None)?),
        "time" => Stmt::Time(int(0, None)?),
        "party" => Stmt::Party,
        _ => return Err(format!("unknown command {head:?} (a spoken line is `who: text`, narration `* text`)")),
    })
}

/// Walk every statement of a block, nested ones too.
pub fn visit(block: &Block, f: &mut dyn FnMut(&Stmt)) {
    for s in block.iter() {
        f(s);
        match s {
            Stmt::Choice(opts) => opts.iter().for_each(|o| visit(&o.body, f)),
            Stmt::If(arms, other) => {
                arms.iter().for_each(|(_, b)| visit(b, f));
                if let Some(b) = other {
                    visit(b, f);
                }
            }
            _ => {}
        }
    }
}

/// Every condition of a block, nested ones too.
pub fn visit_conds(block: &Block, f: &mut dyn FnMut(&Cond)) {
    for s in block.iter() {
        match s {
            Stmt::Choice(opts) => opts.iter().for_each(|o| {
                if let Some(c) = &o.cond {
                    f(c);
                }
                visit_conds(&o.body, f)
            }),
            Stmt::If(arms, other) => {
                arms.iter().for_each(|(c, b)| {
                    f(c);
                    visit_conds(b, f)
                });
                if let Some(b) = other {
                    visit_conds(b, f);
                }
            }
            _ => {}
        }
    }
}

/// A running script: a stack of blocks and where each is.
#[derive(Clone, Default)]
pub struct Vm {
    stack: Vec<(Block, usize)>,
}

impl Vm {
    pub fn new(block: Block) -> Vm {
        Vm { stack: vec![(block, 0)] }
    }
    pub fn done(&self) -> bool {
        self.stack.is_empty()
    }
    /// The next statement to act on, or `None` at the end. `If` is resolved here; every
    /// other statement is the caller's (for a `Choice`, answer with [`Vm::enter`]).
    pub fn next(&mut self, vars: &dyn Vars) -> Option<Stmt> {
        loop {
            let (block, pc) = self.stack.last_mut()?;
            let Some(s) = block.get(*pc).cloned() else {
                self.stack.pop();
                continue;
            };
            *pc += 1;
            match s {
                Stmt::If(arms, otherwise) => {
                    let hit = arms.iter().find(|(c, _)| c.eval(vars)).map(|(_, b)| b.clone()).or(otherwise);
                    if let Some(b) = hit {
                        self.stack.push((b, 0));
                    }
                }
                Stmt::End => {
                    self.stack.clear();
                    return None;
                }
                s => return Some(s),
            }
        }
    }
    /// Run `block` next, then go on where the script was.
    pub fn enter(&mut self, block: Block) {
        self.stack.push((block, 0));
    }
}

#[cfg(test)]
mod tests {
    use super::*;
    use std::collections::HashMap;

    impl Vars for HashMap<String, i32> {
        fn var(&self, name: &str) -> i32 {
            self.get(name).copied().unwrap_or(0)
        }
    }

    fn lines(s: &str) -> Vec<(usize, &str)> {
        s.lines().enumerate().map(|(i, l)| (i + 1, l)).collect()
    }

    #[test]
    fn a_talk() {
        let src = "  osric: Morning, {wren}.\n  * He trims the wick.\n  if q.mq00 >= 10 and !met\n    set met\n    choice\n      \"Kind\" if has oil 2\n        give lamp\n      \"Blunt\"\n        battle quillboar quillboar noflee\n  elif night\n    gold -5\n  else\n    \"Old Tom\": Who am I?\n";
        let b = parse(&lines(src)).unwrap();
        assert_eq!(b.len(), 3);
        let mut v = HashMap::new();
        v.insert("q.mq00".to_string(), 10);
        let mut vm = Vm::new(b);
        assert!(matches!(vm.next(&v), Some(Stmt::Say { .. })));
        assert!(matches!(vm.next(&v), Some(Stmt::Say { who, .. }) if who.is_empty()));
        assert_eq!(vm.next(&v), Some(Stmt::Set("met".into(), 1)));
        let Some(Stmt::Choice(opts)) = vm.next(&v) else { panic!() };
        assert_eq!(opts.len(), 2);
        assert!(!opts[0].cond.as_ref().unwrap().eval(&v));
        vm.enter(opts[1].body.clone());
        assert!(matches!(vm.next(&v), Some(Stmt::Battle { noflee: true, .. })));
        assert_eq!(vm.next(&v), None);
    }

    #[test]
    fn mistakes_are_named() {
        for bad in ["frob x", "if", "choice", "give", "x: hi\n    y: deeper", "else", "battle"] {
            assert!(parse(&lines(bad)).is_err(), "{bad}");
        }
    }
}
