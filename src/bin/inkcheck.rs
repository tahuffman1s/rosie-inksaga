//! Checks the content under data/ and shows what the generators make.
//!
//! ```text
//! inkcheck [--data DIR]              check everything; exit 1 on an error
//! inkcheck [--data DIR] map ID       print a map as text (a drawn one, `dungeon_2`, `recto`)
//! inkcheck [--data DIR] stats        how much there is
//! inkcheck [--data DIR] story [N]    walk the story (every fight won) and say how far it gets
//! inkcheck [--data DIR] only TEXT    the check, but only the messages that contain TEXT (a file's name)
//! ```

use inksaga::{check, data, db::Db, gfx::Sprites, world};

fn main() {
    let mut args: Vec<String> = std::env::args().skip(1).collect();
    let mut dir = std::path::PathBuf::from(concat!(env!("CARGO_MANIFEST_DIR"), "/data"));
    if args.first().is_some_and(|a| a == "--data") && args.len() >= 2 {
        dir = args[1].clone().into();
        args.drain(..2);
    }
    let files = match data::from_dir(&dir) {
        Ok(f) => f,
        Err(e) => {
            eprintln!("{}: {e}", dir.display());
            std::process::exit(2);
        }
    };
    let (db, mut errs) = Db::load(&files);
    let (sprites, serrs) = Sprites::load(&files);
    errs.extend(serrs);
    match args.first().map(|s| s.as_str()) {
        Some("map") => {
            let id = args.get(1).cloned().unwrap_or_default();
            match world::build(&db, &id) {
                None => {
                    eprintln!("no map {id:?}");
                    std::process::exit(1);
                }
                Some(m) => {
                    println!("{} ({}), {}x{}, theme {}", m.name, m.id, m.w, m.h, m.theme);
                    for y in 0..m.h {
                        let row: String = (0..m.w).map(|x| m.ents.iter().find(|e| (e.x, e.y) == (x, y)).map_or(m.tile(x, y), |e| e.sym)).collect();
                        println!("{row}");
                    }
                    for e in &m.ents {
                        println!("{} at {},{}: {:?}", e.sym, e.x, e.y, e.kind);
                    }
                }
            }
        }
        Some("story") => {
            let sweeps = args.get(1).and_then(|s| s.parse().ok()).unwrap_or(40);
            let w = inksaga::solve::walk(std::rc::Rc::new(db), std::rc::Rc::new(sprites), sweeps);
            for l in &w.log {
                println!("{l}");
            }
            println!("{} sweeps, {} maps reached, company: {}", w.sweeps, w.maps.len(), w.heroes.join(" "));
            for (q, s) in &w.quests {
                println!("{:>4}  {q}", if *s >= 100 { "done".to_string() } else { s.to_string() });
            }
            println!("endings reached: {:?}", w.endings);
            if let Some(pre) = args.get(2) {
                for (k, v) in w.vars.iter().filter(|(k, _)| k.contains(pre.as_str())) {
                    println!("  {k} = {v}");
                }
                for m in w.maps.iter().filter(|m| m.contains(pre.as_str())) {
                    println!("  map {m}");
                }
            }
        }
        Some("stats") => {
            for (what, n) in check::stats(&db) {
                println!("{n:>8}  {what}");
            }
            println!("{:>8}  sprites", sprites.names().len());
        }
        other => {
            let only = if other == Some("only") { args.get(1).cloned() } else { None };
            let r = check::check(&db, &sprites);
            let keep = |m: &&String| only.as_ref().is_none_or(|p| m.contains(p.as_str()));
            let (file_warn, file_err): (Vec<String>, Vec<String>) = errs.into_iter().partition(|e| e.starts_with("warning: "));
            let errors: Vec<&String> = file_err.iter().chain(&r.errors).filter(keep).collect();
            let warnings: Vec<&String> = file_warn.iter().chain(&r.warnings).filter(keep).collect();
            for w in &warnings {
                println!("warning: {}", w.trim_start_matches("warning: "));
            }
            for e in &errors {
                println!("ERROR: {e}");
            }
            if only.is_none() && !r.missing_sprites.is_empty() {
                println!("{} sprites are named and not drawn yet: {}", r.missing_sprites.len(), r.missing_sprites.iter().take(40).cloned().collect::<Vec<_>>().join(" "));
            }
            println!("{} errors, {} warnings", errors.len(), warnings.len());
            if !errors.is_empty() {
                std::process::exit(1);
            }
        }
    }
}
