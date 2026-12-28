//! The files under `data/`: blocks of `key = value` lines with one raw section at the end.
//!
//! ```text
//! [kind id]
//! key = value
//! script:            (or `grid:`: a line that is one word and a colon)
//!   raw lines, kept as they are, to the next block
//! ```
//!
//! `#` starts a comment at the beginning of a line outside a raw section. Sprite files
//! (`.spr`) have their own form, see [`crate::gfx`].

use std::path::Path;

mod embedded {
    include!(concat!(env!("OUT_DIR"), "/embedded.rs"));
}

#[derive(Clone, Debug)]
pub struct Block<'a> {
    pub kind: String,
    pub id: String,
    pub props: Vec<(&'a str, &'a str)>,
    /// The raw section: its name and its lines (line number, text with its indent).
    pub raw: Option<(&'a str, Vec<(usize, &'a str)>)>,
    pub file: &'a str,
    pub line: usize,
}

impl Block<'_> {
    pub fn get(&self, key: &str) -> Option<&str> {
        self.props.iter().find(|(k, _)| *k == key).map(|(_, v)| *v)
    }
    pub fn all<'b>(&'b self, key: &'b str) -> impl Iterator<Item = &'b str> + 'b {
        self.props.iter().filter(move |(k, _)| *k == key).map(|(_, v)| *v)
    }
    pub fn str(&self, key: &str, default: &str) -> String {
        self.get(key).unwrap_or(default).to_string()
    }
    pub fn int(&self, key: &str, default: i32) -> i32 {
        self.get(key).and_then(|v| v.trim().parse().ok()).unwrap_or(default)
    }
    pub fn flag(&self, key: &str) -> bool {
        matches!(self.get(key), Some("yes" | "true" | "1"))
    }
    pub fn at(&self) -> String {
        format!("{}:{} [{} {}]", self.file, self.line, self.kind, self.id)
    }
    pub fn raw_named(&self, name: &str) -> Option<&[(usize, &str)]> {
        self.raw.as_ref().filter(|(n, _)| *n == name).map(|(_, l)| l.as_slice())
    }
}

fn header(line: &str) -> Option<(String, String)> {
    let l = line.trim_end();
    if !l.starts_with('[') || !l.ends_with(']') {
        return None;
    }
    let inner = &l[1..l.len() - 1];
    let (kind, id) = inner.split_once(' ')?;
    let ok = |s: &str, extra: &str| !s.is_empty() && s.chars().all(|c| c.is_ascii_lowercase() || c.is_ascii_digit() || extra.contains(c));
    (ok(kind, "") && ok(id, "_.")).then(|| (kind.to_string(), id.to_string()))
}

/// The blocks of one file. Problems go to `errs` ("file:line: what").
pub fn parse_blocks<'a>(file: &'a str, text: &'a str, errs: &mut Vec<String>) -> Vec<Block<'a>> {
    let mut out: Vec<Block> = Vec::new();
    let mut in_raw = false;
    for (i, line) in text.lines().enumerate() {
        let n = i + 1;
        if let Some((kind, id)) = header(line) {
            out.push(Block { kind, id, props: Vec::new(), raw: None, file, line: n });
            in_raw = false;
            continue;
        }
        let Some(b) = out.last_mut() else {
            if !line.trim().is_empty() && !line.trim_start().starts_with('#') {
                errs.push(format!("{file}:{n}: text before the first [block]"));
            }
            continue;
        };
        if in_raw {
            if let Some((_, lines)) = &mut b.raw {
                lines.push((n, line.trim_end()));
            }
            continue;
        }
        let t = line.trim();
        if t.is_empty() || t.starts_with('#') {
            continue;
        }
        if let Some(name) = t.strip_suffix(':').filter(|s| !s.is_empty() && s.chars().all(|c| c.is_ascii_lowercase())) {
            b.raw = Some((name, Vec::new()));
            in_raw = true;
            continue;
        }
        match t.split_once('=') {
            Some((k, v)) => b.props.push((k.trim(), v.trim())),
            None => errs.push(format!("{file}:{n}: expected `key = value`, got {t:?}")),
        }
    }
    out
}

/// Every data file as (path below data/, text).
pub fn embedded() -> Vec<(String, String)> {
    embedded::FILES.iter().map(|(p, t)| (p.to_string(), t.to_string())).collect()
}

/// The same as they lie in the binary, without a copy of them.
pub fn in_binary() -> &'static [(&'static str, &'static str)] {
    embedded::FILES
}

/// The same from a folder on disk (the checker, tests of content in progress).
pub fn from_dir(root: &Path) -> std::io::Result<Vec<(String, String)>> {
    fn walk(root: &Path, dir: &Path, out: &mut Vec<(String, String)>) -> std::io::Result<()> {
        let mut entries: Vec<_> = std::fs::read_dir(dir)?.collect::<Result<Vec<_>, _>>()?.into_iter().map(|e| e.path()).collect();
        entries.sort();
        for p in entries {
            if p.is_dir() {
                walk(root, &p, out)?;
            } else if matches!(p.extension().and_then(|e| e.to_str()), Some("db" | "map" | "ink" | "spr")) {
                let rel = p.strip_prefix(root).unwrap().to_string_lossy().replace('\\', "/");
                out.push((rel, std::fs::read_to_string(&p)?));
            }
        }
        Ok(())
    }
    let mut out = Vec::new();
    walk(root, root, &mut out)?;
    Ok(out)
}

/// Words of a line, with "quoted strings" as one word (quotes removed, `\"` kept as `"`).
pub fn words(s: &str) -> Vec<String> {
    let mut out = Vec::new();
    let mut cur = String::new();
    let mut quoted = false;
    let mut was_quoted = false;
    let mut chars = s.chars().peekable();
    while let Some(c) = chars.next() {
        match c {
            '\\' if quoted && chars.peek() == Some(&'"') => {
                cur.push('"');
                chars.next();
            }
            '"' => {
                quoted = !quoted;
                was_quoted = true;
            }
            c if c.is_whitespace() && !quoted => {
                if !cur.is_empty() || was_quoted {
                    out.push(std::mem::take(&mut cur));
                }
                was_quoted = false;
            }
            c => cur.push(c),
        }
    }
    if !cur.is_empty() || was_quoted {
        out.push(cur);
    }
    out
}

#[cfg(test)]
mod tests {
    use super::*;

    #[test]
    fn blocks_and_raw() {
        let mut e = Vec::new();
        let b = parse_blocks("f", "# c\n[npc a_b]\nname = A B\nscript:\n  a: hi\n\n  # x\n[item x]\nprice = 3\n", &mut e);
        assert!(e.is_empty(), "{e:?}");
        assert_eq!(b.len(), 2);
        assert_eq!(b[0].get("name"), Some("A B"));
        assert_eq!(b[0].raw_named("script").unwrap().len(), 3);
        assert_eq!(b[1].int("price", 0), 3);
    }

    #[test]
    fn quoted_words() {
        assert_eq!(words(r#"say "a b" c "" "x\"y""#), ["say", "a b", "c", "", "x\"y"]);
    }
}
