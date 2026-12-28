//! The opening played as one plays it: walking from tile to tile, tapping what is on the
//! screen, drawing, picking, cooking, leaving things half done. From the first page to the
//! court in Highcalder, well, badly, and saying no to all that can be said no to.

use super::tests::tap;
use super::*;

struct Player {
    g: Game,
    /// How well things are drawn and picked (0: not at all, and every pot is left).
    skill: i32,
    /// Which answer is taken: 0 the first, 9 the last.
    answer: usize,
    said: Vec<String>,
}

impl Player {
    fn new(skill: i32, answer: usize) -> Player {
        let files = crate::data::from_dir(std::path::Path::new(concat!(env!("CARGO_MANIFEST_DIR"), "/data"))).unwrap();
        let mut g = Game::new(Rc::new(Db::load(&files).0), Rc::new(Sprites::load(&files).0), None);
        g.blind = true;
        g.now_unix = 1_700_000_000;
        g.now_ms = 1000;
        g.new_game();
        let mut p = Player { g, skill, answer, said: Vec::new() };
        p.read();
        p
    }

    /// Until one stands in the field again.
    fn read(&mut self) {
        for n in 0..2500 {
            let g = &mut self.g;
            g.paint();
            match g.mode_name() {
                "field" => return,
                "say" | "card" => {
                    self.said.push(g.showing());
                    g.input(Input::Forward);
                }
                "choice" => {
                    let k = self.answer.min(g.choices() - 1);
                    self.said.push(format!("   [{}] {}", k, g.showing()));
                    assert!(tap(g, 100 + k as u32));
                }
                "namer" => g.input(Input::Tap(412, 888)),
                // It goes on by itself.
                "scene" => {
                    g.now_ms += 140;
                    g.input(Input::Tick);
                }
                "trace" => {
                    if self.skill > 0 {
                        g.debug_trace(self.skill);
                    }
                    if g.mode_name() == "trace" {
                        assert!(tap(g, 100));
                    }
                    self.said.push(format!("   (traced {})", g.save.var("traced")));
                }
                "lock" if self.skill > 0 => {
                    assert!(tap(g, 741));
                    if let Mode::Lock(l) = &g.mode {
                        g.now_ms += l.state().3.map_or(400, |s| s.rise + 20);
                        assert!(tap(g, 742));
                    }
                }
                "fight" => {
                    g.input(Input::Stroke(vec![(200, 300), (320, 360), (460, 430)]));
                    g.paint();
                    g.input(Input::Forward);
                }
                // Looked at, and left with the button for it.
                "shop" | "inn" | "menu" | "lock" | "craft" | "board" | "blot" => {
                    self.said.push(format!("   <{}>", g.mode_name()));
                    g.now_ms += 500;
                    g.input(Input::Back);
                    assert!(n < 2400, "{} cannot be left", g.mode_name());
                }
                m => panic!("{m}: {:?}", &self.said[self.said.len().saturating_sub(6)..]),
            }
        }
        panic!("does not end: {} {:?}", self.g.mode_name(), &self.said[self.said.len().saturating_sub(8)..]);
    }

    /// Walk there, tap by tap, through whatever happens on the way.
    fn walk(&mut self, x: i32, y: i32) {
        let map = self.g.map_id().to_string();
        for _ in 0..12 {
            self.g.quiet_steps = 99;
            self.g.walk_to(x, y);
            for _ in 0..400 {
                if self.g.mode_name() != "field" || self.g.map_id() != map || self.g.path.is_empty() && self.g.goal.is_none() {
                    break;
                }
                self.g.quiet_steps = 99;
                self.g.now_ms += 500;
                self.g.input(Input::Tick);
            }
            if self.g.mode_name() != "field" {
                self.read();
                return;
            }
            if self.g.map_id() != map || self.g.pos() == (x, y) {
                return;
            }
        }
        panic!("{map}: no way to {x},{y} from {:?}; {:?}", self.g.pos(), &self.said[self.said.len().saturating_sub(4)..]);
    }

    /// To the person, the thing or the door of this name on this map.
    fn to(&mut self, what: &str) {
        let me = self.g.pos();
        let mut all: Vec<_> = self.g.debug_ents().into_iter().filter(|e| e.3 == what).collect();
        all.sort_by_key(|e| (e.0 - me.0).abs() + (e.1 - me.1).abs());
        let e = all.first().unwrap_or_else(|| panic!("{} has no {what}", self.g.map_id())).clone();
        self.said.push(format!("-- {} {what}", self.g.map_id()));
        if e.2 == "trigger" && self.g.pos() == (e.0, e.1) {
            self.g.fire_at(e.0, e.1);
            self.read();
        } else {
            // Something may be met on the way; then on again.
            let map = self.g.map_id().to_string();
            for _ in 0..6 {
                // Some of them stroll about.
                let Some(e) = self.g.debug_ents().into_iter().filter(|x| x.3 == what && x.2 == e.2).min_by_key(|x| (x.0 - e.0).abs() + (x.1 - e.1).abs()) else { return };
                let before = self.said.len();
                self.walk(e.0, e.1);
                let (x, y) = self.g.pos();
                if self.g.map_id() != map || (x - e.0).abs() + (y - e.1).abs() <= if e.2 == "npc" { 2 } else { 0 } && (e.2 != "npc" || self.said.len() > before) {
                    return;
                }
            }
        }
    }

    /// Off this map and over the world to a place.
    fn travel(&mut self, place: &str) {
        if !self.g.db.worlds.contains_key(self.g.map_id()) {
            let (w, h) = (self.g.map.w, self.g.map.h);
            let me = self.g.pos();
            let edge = (0..w * h).map(|i| (i % w, i / w)).filter(|&(x, y)| (x == 0 || y == 0 || x == w - 1 || y == h - 1) && self.g.can_walk(x, y)).filter(|&t| t == me || world::path(&self.g.map, me, t, &|x, y| !self.g.can_walk(x, y), 9000).is_some()).max_by_key(|t| t.0).expect("a way out");
            if me != edge {
                self.walk(edge.0, edge.1);
            }
            // (The tale may have led them out already.)
            if !self.g.db.worlds.contains_key(self.g.map_id()) {
                let d = [(1, 0), (-1, 0), (0, 1), (0, -1)].into_iter().find(|d| !self.g.map.inside(edge.0 + d.0, edge.1 + d.1)).unwrap();
                self.g.step(edge.0 + d.0, edge.1 + d.1);
            }
            self.read();
        }
        self.said.push(format!("== {place}"));
        let at = world::place_at(&self.g.db.places[place]);
        self.walk(at.0, at.1);
        self.read();
        assert_eq!(self.g.map_id(), self.g.db.places[place].map, "{place}");
    }

    fn q(&self, q: &str) -> i32 {
        self.g.save.var(&format!("q.{q}"))
    }
    fn is(&self, q: &str, stage: i32) {
        assert_eq!(self.q(q), stage, "{q}: {:#?}", &self.said[self.said.len().saturating_sub(8)..]);
    }
}

fn hollowmere(p: &mut Player) {
    let night = |p: &Player| { let h = p.g.env().hour(); !(6..20).contains(&h) };
    p.is("mq00", 10);
    p.to("hlm_chair");
    p.to("hlm_cupboard_look");
    p.to("intro_box");
    p.to("hlm_village");
    // Not without work done: the road is shut, and says so.
    p.to("hlm_leave");
    p.is("mq00", 10);
    p.to("hlm_pip");
    p.to("hlm_osric");
    p.is("mq00", 20);
    p.to("hlm_osric");
    p.to("hlm_store");
    p.to("hlm_marta");
    p.to("hlm_marta");
    p.to("hlm_village");
    p.to("hlm_osric");
    p.is("mq00", 30);
    for l in ["hlm_lamp1", "hlm_lamp2", "hlm_lamp2", "hlm_lamp3"] {
        p.to(l);
    }
    p.is("mq00", 40);
    p.to("hlm_osric");
    p.is("mq00", 50);
    p.to("hlm_garden");
    p.is("mq00", 60);
    p.to("hlm_miller");
    p.to("hlm_well");
    p.is("mq00", 70);
    assert!(!night(p));
    p.to("hlm_button");
    p.to("hlm_osric");
    p.is("mq00", 80);
    p.to("hlm_home");
    assert!(night(p), "{}", p.g.env().hour());
    p.to("hlm_osric");
    p.is("mq00", 90);
    assert!(!night(p), "{}", p.g.env().hour());
    assert_eq!(p.g.map_id(), "hlm_home");
}

fn play(skill: i32, answer: usize, all: bool) -> Player {
    let mut p = Player::new(skill, answer);
    hollowmere(&mut p);
    if all {
        p.to("intro_box");
    }
    p.to("hlm_village");
    if all {
        p.to("hlm_store");
        p.to("hlm_marta");
        p.to("hlm_marta");
        p.to("hlm_village");
        for who in ["hlm_reeve", "hlm_ames", "hlm_button", "hlm_fenner_field"] {
            p.to(who);
        }
    }
    if p.answer == 0 {
        // Back, and the lamps first: by hand, all three.
        p.to("hlm_leave");
        p.is("mq00", 90);
        for l in ["hlm_lamp3", "hlm_lamp1", "hlm_lamp2"] {
            p.to(l);
        }
        assert_eq!(p.g.save.var("hlm_lit_for_osric"), 1);
    }
    p.travel("brindleford");
    p.is("mq00", 100);
    p.is("mq01", 20);
    p.to("brf_sergeant");
    p.is("mq01", 30);
    if all {
        for who in ["brf_angler", "brf_piper", "brf_aggie", "brf_pen", "brf_auctioneer", "brf_aggie"] {
            p.to(who);
        }
        p.to("brf_smithy");
        p.to("brf_smith");
        p.to("brf_town");
        p.to("brf_pawn");
        p.to("brf_silas");
        p.to("brf_town");
    }
    p.to("brf_inn");
    if all {
        for who in ["brf_hobb", "brf_cook", "brf_drinker", "brf_bard"] {
            p.to(who);
        }
    }
    // Who says no to all has to say yes to somebody once.
    if p.answer > 1 {
        p.to("brf_corwin");
        p.is("mq01", 30);
        p.answer = 0;
    }
    p.to("brf_corwin");
    p.is("mq01", 40);
    p.answer = answer;
    p.to("brf_town");
    if all {
        p.to("brf_pawn");
        p.to("brf_silas");
        p.to("brf_town");
        p.to("brf_piper");
    }
    p.to("brf_sergeant");
    p.travel("highcalder");
    p.is("mq01", 50);
    p.to("hcl_ath_lobby");
    p.is("mq01", 60);
    p.to("hcl_owl");
    p.to("hcl_ath_stacks");
    p.to("hcl_ath_lobby");
    p.to("hcl_city");
    if all {
        for who in ["hcl_urchin", "hcl_goodwife", "hcl_student_b", "hcl_maud"] {
            p.to(who);
        }
    }
    p.to("hcl_hill");
    p.to("hcl_keep_hall");
    p.to("hcl_chamberlain");
    p.is("mq01", 70);
    p
}

fn check(p: &Player) {
    // No box is empty, or shows what should have been put in its place.
    for s in &p.said {
        assert!(!s.contains('{') && !s.contains('}') && !s.trim().ends_with(':'), "{s:?}");
    }
    if std::env::var("SHOW").is_ok() {
        println!("{}", p.said.join("\n"));
    }
    assert!(p.g.save.party.iter().any(|h| h == "corwin") && p.g.save.party.iter().any(|h| h == "saffi"));
}

#[test]
fn the_opening_played_well() {
    let p = play(100, 0, true);
    check(&p);
    for f in ["taught_locks", "taught_fishing", "taught_cooking", "taught_smithing", "taught_board", "taught_enchanting", "intro_box_open"] {
        assert_eq!(p.g.save.var(f), 1, "{f}");
    }
}

#[test]
fn the_opening_played_badly() {
    let p = play(0, 1, true);
    check(&p);
}

#[test]
fn the_opening_by_one_who_says_no() {
    let p = play(0, 9, false);
    check(&p);
    assert_eq!(p.g.save.var("taught_locks"), 0);
}

/// The old kings' road comes up inside Highcalder. Who came that way without a knight can
/// leave by the gate, and is sent to fetch one before Greywatch.
#[test]
fn into_the_city_by_the_back_way() {
    let mut p = Player::new(100, 0);
    hollowmere(&mut p);
    p.g.save.set("q.mq00", 100);
    p.g.save.set("q.mq01", 10);
    p.g.debug_go("hcl_city", "A");
    p.read();
    // Before the gate: still on the way, and no way past.
    p.is("mq01", 10);
    let (x, y) = p.g.pos();
    let inside = |g: &Game| world::path(&g.map, (x, y), (x, y - 5), &|x, y| !g.can_walk(x, y), 9000).is_some();
    assert!(!inside(&p.g));
    p.g.debug_go("hcl_wards", "S");
    p.read();
    p.to("hcl_city");
    p.is("mq01", 50);
    assert!(inside(&p.g), "shut in");
    p.to("hcl_ath_lobby");
    p.is("mq01", 60);
    p.g.debug_go("hcl_keep_hall", "B");
    p.to("hcl_chamberlain");
    p.is("mq01", 70);
    assert!(p.said.iter().any(|s| s.contains("Speckled Hen")));
    let open = |p: &Player| p.g.db.places["greywatch"].cond.as_ref().is_none_or(|c| c.eval(&p.g.env()));
    assert!(!open(&p));
    p.g.debug_go("brf_inn", "B");
    p.to("brf_corwin");
    assert!(open(&p) && p.q("mq01") == 70);
    assert!(!p.said.last().unwrap().contains("bridge"));
}
