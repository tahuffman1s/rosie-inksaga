//! Plays the game without a device from a list of commands and writes pictures (PGM).
//!
//! ```text
//! new | load              start a new tale / read the save
//! tap X Y | fwd | back | tick [N] | flip
//! press X Y               the finger comes down there; hurt HP: the leader's health
//! stroke X0 Y0 X1 Y1 ..   a finger drawn through the points
//! glyph NAME X Y SIZE     a glyph drawn at a place
//! go MAP SPOT | fight MON.. | run SCRIPT | join HERO | set VAR N | give ITEM N | level N | menu N
//! act X Y KIND            as if one had walked up to it (npc) or onto it (trigger)
//! things | won | lost      the things the game put there; the end of the fight that is on
//! skip [N]                read on through dialogue (first answer of every choice), at most N boxes
//! home own HOUSE | home put ITEM X Y [WAY] | home paper ITEM | home arrange | home touch X Y     a house of one's own
//! days N                  so many days later; board: read the notice board; job WORK: take it on
//! sky HOUR [WEATHER]      the time of day, and rain, snow or fog
//! wait MS                 let the time go on, a look at a time
//! shot FILE.pgm           write the picture
//! dots FILE.pgm           write it as the panel shows it, in dots
//! shop ID | deed | emote WHAT | law WHAT | sneak | wanted HOLD GOLD | steal ITEM N     the law: the panel for who is nearest
//! heart ID KNOW LOVE       how well one knows somebody; heart ID WHAT: talk, feast, gift, dance ...
//! run SCRIPT | talk NPC | until TEXT       read on until that is said (fights are won, spells go well) | beats N
//! film DIR [ANSWER ..]     play the script that runs to its end, a picture of every box
//! ents | act X Y [KIND]   what is on the map; walk up to it (npc) or onto it (trigger)
//! say                     print what is on the screen
//! ```
use inksaga::game::{Game, Input};
use inksaga::{data, db::Db, gfx::Sprites};
use std::rc::Rc;

fn main() {
    let args: Vec<String> = std::env::args().skip(1).collect();
    let script = std::fs::read_to_string(&args[0]).expect("a command file");
    let files = data::from_dir(std::path::Path::new(concat!(env!("CARGO_MANIFEST_DIR"), "/data"))).unwrap();
    let db = Rc::new(Db::load(&files).0);
    let sprites = Rc::new(Sprites::load(&files).0);
    let dir = args.get(1).map(std::path::PathBuf::from);
    let mut g = Game::new(db.clone(), sprites, dir);
    for line in script.lines() {
        let w: Vec<&str> = line.split('#').next().unwrap_or("").split_whitespace().collect();
        let n = |i: usize| w.get(i).and_then(|x| x.parse::<i32>().ok()).unwrap_or(0);
        match w.first().copied() {
            None => continue,
            Some("new") => g.new_game(),
            Some("load") => {
                g.load_save();
            }
            Some("tap") => g.input(Input::Tap(n(1), n(2))),
            Some("press") => g.press(Some((n(1), n(2)))),
            Some("hurt") => g.save.heroes[0].hp = n(1),
            Some("fwd") => g.input(Input::Forward),
            Some("back") => g.input(Input::Back),
            Some("flip") => g.input(Input::Flipped),
            Some("tick") => {
                for _ in 0..n(1).max(1) {
                    g.input(Input::Tick);
                    g.paint();
                }
            }
            Some("stroke") => g.input(Input::Stroke(w[1..].chunks(2).filter(|c| c.len() == 2).map(|c| (c[0].parse().unwrap_or(0), c[1].parse().unwrap_or(0))).collect())),
            Some("glyph") => g.input(Input::Stroke(inksaga::glyph::drawn(w[1], n(2), n(3), n(4)))),
            Some("go") => g.debug_go(w[1], w.get(2).copied().unwrap_or("A")),
            Some("fight") => g.debug_fight(&w[1..].iter().map(|s| s.to_string()).collect::<Vec<_>>()),
            Some("run") => g.debug_run(w[1]),
            Some("act") => g.debug_act(n(1), n(2), w.get(3).copied().unwrap_or("npc")),
            Some("talk") => g.debug_talk(w[1]),
            Some("sky") => {
                use inksaga::game::sky::Weather;
                g.forced = Some((n(1), match w.get(2).copied() { Some("rain") => Weather::Rain, Some("snow") => Weather::Snow, Some("fog") => Weather::Fog, _ => Weather::Clear }));
            }
            Some("menu") => g.debug_menu(n(1) as usize),
            Some("join") => {
                g.save.join(&db, w[1]);
            }
            Some("deed") => g.debug_deed(),
            Some("law") => g.debug_law(w[1]),
            Some("heart") if w.len() == 4 => g.debug_heart(w[1], n(2), n(3)),
            Some("heart") => g.debug_heart_do(&w[1..].join(" ")),
            Some("emote") => g.debug_emote(w[1]),
            Some("shop") => g.debug_shop(w[1]),
            Some("beat_them") => g.debug_beat(),
            Some("sneak") => g.save.sneak = !g.save.sneak,
            Some("ents") => g.debug_ents().iter().for_each(|e| println!("{},{} {} {}", e.0, e.1, e.2, e.3)),
            Some("things") => g.debug_things(),
            Some("won") => g.debug_over(true),
            Some("lost") => g.debug_over(false),
            Some("wanted") => {
                g.save.bounty.insert(w[1].into(), n(2));
            }
            Some("steal") => {
                g.save.stolen.insert(w[1].into(), n(2).max(1));
            }
            Some("hour") => g.save.clock_shift += n(1) * 60,
            Some("save") => {
                g.write_save();
            }
            Some("put") => g.debug_put(n(1), n(2)),
            Some("gold") => g.save.gold = n(1),
            Some("beat") => {
                g.save.beaten.insert(w[1].into(), n(2));
            }
            Some("days") => g.save.clock_shift += n(1) * 1440,
            Some("board") => g.debug_board(),
            Some("home") => g.debug_home(&w[1..]),
            Some("job") => g.debug_job(w[1]),
            Some("cards") => g.debug_cards(w[1]),
            Some("look") => g.debug_look_of(inksaga::game::look::Look { skin: n(1) as u8, face: n(2) as u8, eyes: n(3) as u8, extra: n(4) as u8, hair: n(5) as u8, tone: n(6) as u8, wear: n(7) as u8, cloth: n(8) as u8 }),
            Some("lock") => g.debug_lock(n(1)),
            Some("coffer") => g.debug_coffer(),
            Some("pocket") => g.debug_pocket(w[1]),
            Some("maker") => g.debug_maker(),
            Some("until") => {
                // Read on until something is said that has this in it (or the mode is that).
                let (t, want) = (w[1..].join(" "), 400);
                for k in 0..want {
                    if k + 1 == want {
                        eprintln!("never: {t}");
                    }
                    if g.showing().contains(&t) || g.mode_name() == t {
                        break;
                    }
                    match g.mode_name() {
                        "choice" => g.input(Input::Tap(400, 830)),
                        "scene" => g.input(Input::Tick),
                        "fight" => g.debug_win(),
                        "trace" => g.debug_trace(100),
                        _ => g.input(Input::Forward),
                    }
                    g.now_ms += 200;
                    g.paint();
                }
            }
            Some("film") => {
                // Play the tale to its end: a picture of every box. `film DIR 0 2 1`: the answers.
                let dir = std::path::Path::new(w[1]);
                std::fs::create_dir_all(dir).unwrap();
                let (mut picks, mut k, mut was) = (w[2..].iter().map(|p| p.parse().unwrap_or(0)), 0, String::new());
                for _ in 0..3000 {
                    let now = g.showing();
                    if now != was && !now.is_empty() {
                        let mut out = format!("P5\n{} {}\n255\n", inksaga::game::W, inksaga::game::H).into_bytes();
                        out.extend(g.frame());
                        std::fs::write(dir.join(format!("{k:03}.pgm")), out).unwrap();
                        println!("{k:03} [{} {:?}] {now}", g.map_id(), g.pos());
                        k += 1;
                    }
                    let pick = if g.mode_name() == "choice" { picks.next().unwrap_or(0) } else { 0 };
                    was = now;
                    if !g.debug_on(pick) {
                        break;
                    }
                }
            }
            Some("beats") => {
                for _ in 0..n(1) {
                    g.now_ms += 140;
                    g.input(Input::Tick);
                    g.paint();
                }
            }
            Some("trace") => g.debug_trace(n(1)),
            Some("craft") => g.debug_craft(w[1], w.get(2).copied().unwrap_or("")),
            Some("skill") => {
                g.save.skills.insert(w[1].into(), (n(2), 0));
            }
            Some("fold") => g.save.settings.folded = !g.save.settings.folded,
            Some("recap") => g.debug_recap(),
            Some("set") => g.save.set(w[1], n(2)),
            Some("give") => g.save.give(w[1], n(2).max(1)),
            Some("level") => {
                for h in &mut g.save.heroes {
                    h.level = n(1);
                    if let Some(d) = db.heroes.get(&h.id) {
                        h.learn(d);
                    }
                }
                g.save.heal_all(&db);
            }
            Some("skip") => {
                for _ in 0..if n(1) > 0 { n(1) } else { 500 } {
                    g.paint();
                    match g.mode_name() {
                        "say" | "card" => g.input(Input::Forward),
                        "fight" => g.debug_win(),
                        "namer" => g.input(Input::Tap(412, 888)),
                        "choice" => {
                            let (_, id) = (0, 100);
                            let _ = id;
                            g.input(Input::Tap(400, 800));
                        }
                        "scene" => {
                            g.now_ms += 140;
                            g.input(Input::Tick);
                        }
                        _ => break,
                    }
                }
            }
            Some("say") => println!("[{}] {} @ {} {:?}", g.mode_name(), g.showing(), g.map_id(), g.pos()),
            Some("wait") => {
                let mut beat = g.now_ms;
                for _ in 0..n(1) / 16 {
                    g.now_ms += 16;
                    if g.wants_tick() && g.now_ms >= beat {
                        beat = g.now_ms + g.beat_ms();
                        g.input(Input::Tick);
                        g.paint();
                    }
                    g.animate();
                }
            }
            Some(kind @ ("shot" | "dots")) => {
                let mut out = format!("P5\n{} {}\n255\n", inksaga::game::W, inksaga::game::H).into_bytes();
                let mut f = g.frame();
                if kind == "dots" {
                    let all = rosie_app::rosie_platform::Rect::new(0, 0, inksaga::game::W as u32, inksaga::game::H as u32);
                    inksaga::panel::copy_part(&mut f, &g.frame(), inksaga::game::W as usize, all, true);
                }
                out.extend(f);
                std::fs::write(w[1], out).unwrap();
            }
            Some(c) => eprintln!("unknown command {c}"),
        }
        if !matches!(w[0], "wait" | "shot" | "dots" | "press") {
            g.paint();
        }
    }
}
