//! The rules of a fight. Nothing here draws: a round takes the heroes' orders and gives
//! back a list of things that happened, which the screen plays one by one.

use crate::db::{monster_stats, Db, Spell, Target};
use crate::state::Save;
use crate::world::Rng;

#[derive(Clone, Debug)]
pub struct Fighter {
    pub name: String,
    /// The hero's id, or the monster's.
    pub id: String,
    pub hero: bool,
    pub sprite: String,
    pub level: i32,
    /// hp mp atk def mag res spd lck
    pub stats: [i32; 8],
    pub hp: i32,
    pub mp: i32,
    pub status: Vec<(String, i32)>,
    /// A stat changed by per cent for some rounds.
    pub buffs: Vec<(usize, i32, i32)>,
    pub weak: Vec<String>,
    pub resist: Vec<String>,
    pub immune: Vec<String>,
    pub skills: Vec<(String, i32)>,
    pub boss: bool,
    pub guard: bool,
    /// Its weaknesses and health are known (Annotate).
    pub scanned: bool,
    pub stolen: bool,
    pub fled: bool,
    pub element: String,
    pub on_hit: Option<(String, i32)>,
}

impl Fighter {
    pub fn alive(&self) -> bool {
        self.hp > 0 && !self.fled
    }
    pub fn has(&self, status: &str) -> bool {
        self.status.iter().any(|(s, _)| s == status)
    }
    pub fn stat(&self, i: usize) -> i32 {
        let pct: i32 = self.buffs.iter().filter(|(s, _, _)| *s == i).map(|(_, p, _)| *p).sum();
        let mut v = self.stats[i] * (100 + pct.clamp(-70, 150)) / 100;
        if i == 6 {
            if self.has("haste") {
                v = v * 16 / 10;
            }
            if self.has("slow") {
                v = v * 6 / 10;
            }
        }
        v.max(1)
    }
    pub fn max_hp(&self) -> i32 {
        self.stats[0]
    }
    pub fn max_mp(&self) -> i32 {
        self.stats[1]
    }
}

#[derive(Clone, Debug, PartialEq)]
pub enum Action {
    Attack { target: usize },
    /// `fair`: how well the glyph was drawn, 0 (from the list) to 100.
    Cast { spell: String, target: usize, fair: i32 },
    Item { item: String, target: usize },
    Guard,
    Flee,
    /// The one thing left when every other order has been struck from the page: the
    /// lamplighter takes the sentence back; anyone else stands with them (and calls
    /// them back if they have fallen).
    Rewrite,
}

/// One thing that happened, for the screen to show.
#[derive(Clone, Debug, Default)]
pub struct Step {
    pub text: String,
    /// Who it happened to: hero side?, index.
    pub who: Option<(bool, usize)>,
    /// Health lost (or gained, negative).
    pub amount: Option<i32>,
    pub fx: String,
    /// Who did it, where it was a blow.
    pub by: Option<(bool, usize)>,
}

#[derive(Clone, Copy, Debug, PartialEq, Eq)]
pub enum Outcome {
    Going,
    Won,
    Lost,
    Fled,
}

pub struct Battle {
    pub heroes: Vec<Fighter>,
    pub foes: Vec<Fighter>,
    pub round: i32,
    pub rng: Rng,
    pub noflee: bool,
    pub moon: i32,
    pub outcome: Outcome,
    /// Things stolen during the fight.
    pub loot: Vec<String>,
    /// How many orders the Editor has struck from the page: Run, Guard, the Satchel,
    /// Strike, Skills, in that order.
    pub struck: usize,
}

/// The orders the Editor strikes, in the order he strikes them.
pub const STRIKES: [&str; 5] = ["Run", "Guard", "Items", "Attack", "Skills"];

fn status_rounds(s: &str) -> i32 {
    match s {
        "stun" => 1,
        "sleep" => 3,
        "poison" => 5,
        "doom" => 3,
        "taunt" => 3,
        _ => 4,
    }
}

fn status_word(s: &str) -> &'static str {
    match s {
        "poison" => "is poisoned",
        "sleep" => "falls asleep",
        "silence" => "is silenced",
        "blind" => "is blinded",
        "stun" => "is stunned",
        "burn" => "is burning",
        "regen" => "starts to regenerate",
        "haste" => "speeds up",
        "slow" => "is slowed",
        "protect" => "is shielded from blows",
        "shell" => "is shielded from magic",
        "doom" => "is doomed: three rounds left",
        "taunt" => "draws the enemy's attention",
        _ => "is affected",
    }
}

impl Battle {
    pub fn new(db: &Db, save: &Save, mons: &[String], noflee: bool, moon: i32, seed: u64) -> Battle {
        Battle::with(db, save, mons, noflee, moon, seed, None)
    }

    /// `alone`: a duel. That hero fights by themselves, and the foe holds back: it is
    /// one against one, not one against a company's worth.
    pub fn with(db: &Db, save: &Save, mons: &[String], noflee: bool, moon: i32, seed: u64, alone: Option<&str>) -> Battle {
        let mut heroes = Vec::new();
        let duel = alone.and_then(|id| save.hero(id));
        let who: Vec<&crate::state::Hero> = match duel {
            Some(h) => vec![h],
            None => save.active(),
        };
        for h in who {
            let stats = h.stats(db);
            let weapon = h.weapon.as_ref().and_then(|w| db.items.get(w));
            heroes.push(Fighter {
                name: h.name.clone(),
                id: h.id.clone(),
                hero: true,
                sprite: db.heroes.get(&h.id).map(|d| d.face.clone()).unwrap_or_default(),
                level: h.level,
                stats,
                // (To a duel one gets up.)
                hp: h.hp.min(stats[0]).max(duel.is_some() as i32),
                mp: h.mp.min(stats[1]),
                status: Vec::new(),
                buffs: Vec::new(),
                weak: Vec::new(),
                resist: h.worn().iter().filter_map(|i| db.items.get(*i)).flat_map(|i| i.resist.clone()).collect(),
                immune: Vec::new(),
                skills: h.spells.iter().map(|s| (s.clone(), 1)).collect(),
                boss: false,
                guard: false,
                scanned: true,
                stolen: false,
                fled: false,
                element: weapon.map(|w| w.element.clone()).unwrap_or_default(),
                on_hit: weapon.and_then(|w| w.status.clone()),
            });
        }
        let party_level = save.avg_level();
        let mut foes = Vec::new();
        let mut names: std::collections::HashMap<String, i32> = std::collections::HashMap::new();
        for id in mons {
            let Some(m) = db.monsters.get(id) else { continue };
            // A foe far below the company is a little stronger than written.
            let up = (party_level - m.level - 2).clamp(0, if m.boss { 8 } else { 6 });
            let (a, b) = (monster_stats(m.level, &m.role, m.boss), monster_stats(m.level + up, &m.role, m.boss));
            let mut scaled: Vec<i32> = (0..8).map(|i| (m.stats[i] as i64 * b[i] as i64 / a[i].max(1) as i64) as i32).collect();
            if duel.is_some() {
                scaled[0] = scaled[0] * 42 / 100;
                scaled[1] = scaled[1] * 85 / 100;
                scaled[3] = scaled[3] * 85 / 100;
            }
            // As hard as the player asked for.
            let (life, blows) = [(80, 75), (100, 100), (120, 112)][save.settings.foes.clamp(0, 2) as usize];
            scaled[0] = (scaled[0] * life / 100).max(1);
            scaled[1] = scaled[1] * blows / 100;
            scaled[3] = scaled[3] * blows / 100;
            let n = names.entry(m.name.clone()).or_insert(0);
            *n += 1;
            let many = mons.iter().filter(|x| db.monsters.get(*x).is_some_and(|o| o.name == m.name)).count() > 1;
            foes.push(Fighter {
                name: if many { format!("{} {}", m.name, (b'A' + (*n - 1) as u8) as char) } else { m.name.clone() },
                id: m.id.clone(),
                hero: false,
                sprite: m.sprite.clone(),
                level: m.level + up,
                // hp, (xp), atk, def, mag, res, spd, (gold): see `xp_gold`.
                stats: [scaled[0], 999, scaled[1], scaled[2], scaled[3], scaled[4], scaled[5], 5 + m.level / 4],
                hp: scaled[0],
                mp: 999,
                status: Vec::new(),
                buffs: Vec::new(),
                weak: m.weak.clone(),
                resist: m.resist.clone(),
                immune: m.immune.clone(),
                skills: m.skills.clone(),
                boss: m.boss && duel.is_none(),
                guard: false,
                scanned: save.seen.contains(&format!("scan.{}", m.id)),
                stolen: false,
                fled: false,
                element: String::new(),
                on_hit: None,
            });
        }
        Battle { heroes, foes, round: 0, rng: Rng::new(seed | 1), noflee, moon, outcome: Outcome::Going, loot: Vec::new(), struck: 0 }
    }

    /// May this order still be given, or has it been struck?
    pub fn allowed(&self, a: &Action) -> bool {
        let n = match a {
            Action::Flee => 1,
            Action::Guard => 2,
            Action::Item { .. } => 3,
            Action::Attack { .. } => 4,
            Action::Cast { .. } => 5,
            Action::Rewrite => 0,
        };
        self.struck < n || n == 0
    }

    fn side(&self, hero: bool) -> &Vec<Fighter> {
        if hero {
            &self.heroes
        } else {
            &self.foes
        }
    }
    fn get(&mut self, who: (bool, usize)) -> &mut Fighter {
        if who.0 {
            &mut self.heroes[who.1]
        } else {
            &mut self.foes[who.1]
        }
    }

    /// The first living fighter of a side at or after `i`, wrapping.
    fn living_from(&self, hero: bool, i: usize) -> Option<usize> {
        let s = self.side(hero);
        (0..s.len()).map(|k| (i + k) % s.len().max(1)).find(|&k| s[k].alive())
    }

    fn moon_bonus(&self, school: &str) -> i32 {
        match (self.moon, school) {
            (4, "dusk" | "leaf") | (0, "dawn") => 120,
            (3 | 5, "dusk" | "leaf") | (1 | 7, "dawn") => 110,
            _ => 100,
        }
    }

    fn apply_status(&mut self, who: (bool, usize), status: &str, chance: i32, steps: &mut Vec<Step>) {
        if status == "ko" {
            return;
        }
        let roll = self.rng.below(100);
        let t = self.get(who);
        if !t.alive() {
            return;
        }
        let good = matches!(status, "regen" | "haste" | "protect" | "shell" | "taunt");
        if !good {
            if t.immune.iter().any(|s| s == status) || t.resist.iter().any(|s| s == status) {
                steps.push(Step { text: format!("{} resists.", t.name), who: Some(who), ..Default::default() });
                return;
            }
            let chance = if t.boss { chance / 2 } else { chance };
            if roll >= chance {
                return;
            }
        }
        // Quick and slow undo each other.
        let undo = match status {
            "haste" => "slow",
            "slow" => "haste",
            _ => "",
        };
        if t.has(undo) {
            t.status.retain(|(s, _)| s != undo);
        }
        t.status.retain(|(s, _)| s != status);
        t.status.push((status.to_string(), status_rounds(status)));
        steps.push(Step { text: format!("{} {}.", t.name, status_word(status)), who: Some(who), fx: if good { "buff".into() } else { "debuff".into() }, ..Default::default() });
    }

    fn hurt(&mut self, who: (bool, usize), dmg: i32, steps: &mut Vec<Step>, text: String, fx: &str) {
        let t = self.get(who);
        t.hp = (t.hp - dmg).max(0);
        // A blow wakes a sleeper.
        t.status.retain(|(s, _)| s != "sleep");
        let name = t.name.clone();
        let dead = t.hp == 0;
        let hero = t.hero;
        steps.push(Step { text, who: Some(who), amount: Some(dmg), fx: fx.to_string(), by: None });
        if dead {
            steps.push(Step { text: if hero { format!("{name} falls.") } else { format!("{name} is defeated.") }, who: Some(who), fx: "fall".into(), ..Default::default() });
        }
    }

    /// The damage of a blow or a spell from `a` to `t`.
    fn damage(&mut self, a: &Fighter, t: &Fighter, power: i32, phys: bool, school: &str, fair: i32) -> (i32, bool, &'static str) {
        let (atk, def) = if phys { (a.stat(2), t.stat(3)) } else { (a.stat(4), t.stat(5)) };
        let mut d = atk as i64 * atk as i64 * power as i64 / ((atk + def).max(1) as i64 * 100);
        d = d * self.rng.range(90, 110) as i64 / 100;
        // A fair hand.
        d = d * crate::symbol::worth(fair) as i64 / 100;
        let mut note = "";
        if !school.is_empty() && school != "tech" {
            if t.weak.iter().any(|w| w == school) {
                d = d * 3 / 2;
                note = " It strikes true!";
            } else if t.resist.iter().any(|w| w == school) {
                d /= 2;
                note = " It is turned aside.";
            }
            d = d * self.moon_bonus(school) as i64 / 100;
        }
        let crit = phys && self.rng.below(100) < (4 + a.stat(7) / 4).min(40);
        if crit {
            d = d * 3 / 2;
        }
        if t.guard {
            d /= 2;
        }
        if (phys && t.has("protect")) || (!phys && t.has("shell")) {
            d = d * 2 / 3;
        }
        ((d as i32).max(1), crit, note)
    }

    fn attack(&mut self, me: (bool, usize), target: usize, steps: &mut Vec<Step>) {
        let Some(ti) = self.living_from(!me.0, target) else { return };
        let a = self.get(me).clone();
        let t = self.side(!me.0)[ti].clone();
        if a.has("blind") && self.rng.chance(50) {
            steps.push(Step { text: format!("{} attacks {} and misses.", a.name, t.name), who: Some((!me.0, ti)), fx: "miss".into(), ..Default::default() });
            return;
        }
        let (d, crit, note) = self.damage(&a, &t, 100, true, &a.element, 0);
        let text = format!("{} {} {}.{}{}", a.name, if a.hero { "hits" } else { "attacks" }, t.name, if crit { " Critical hit!" } else { "" }, note);
        let at = steps.len();
        self.hurt((!me.0, ti), d, steps, text, "slash");
        steps[at].by = Some(me);
        if let Some((st, ch)) = a.on_hit.clone() {
            self.apply_status((!me.0, ti), &st, ch, steps);
        }
    }

    fn cast(&mut self, db: &Db, me: (bool, usize), sp: &Spell, target: usize, fair: i32, free: bool, steps: &mut Vec<Step>) {
        let a = self.get(me).clone();
        if !free {
            if a.has("silence") && sp.school != "tech" {
                steps.push(Step { text: format!("{} is silenced and can't cast.", a.name), who: Some(me), ..Default::default() });
                return;
            }
            if a.mp < sp.cost {
                steps.push(Step { text: format!("{} needs more Ink for {}.", a.name, sp.name), who: Some(me), ..Default::default() });
                return;
            }
            self.get(me).mp -= sp.cost;
        }
        if fair < 0 {
            // The symbol broke: it turns on who drew it.
            steps.push(Step { text: format!("{}'s symbol breaks! {} backfires!", a.name, sp.name), who: Some(me), fx: sp.school.clone(), ..Default::default() });
            let d = (a.max_hp() / 7 + sp.power / 12).clamp(1, (a.hp - 1).max(1));
            if a.hp > 1 {
                self.hurt(me, d, steps, format!("{} takes {d}.", a.name), &sp.school);
            }
            if let Some((st, _)) = sp.status.as_ref().filter(|s| matches!(s.0.as_str(), "burn" | "slow" | "sleep" | "silence" | "blind" | "poison")) {
                self.apply_status(me, st, 50, steps);
            }
            return;
        }
        let foes_side = !me.0;
        let targets: Vec<(bool, usize)> = match sp.target {
            Target::Foe => self.living_from(foes_side, target).map(|i| (foes_side, i)).into_iter().collect(),
            Target::Foes => (0..self.side(foes_side).len()).filter(|&i| self.side(foes_side)[i].alive()).map(|i| (foes_side, i)).collect(),
            Target::Ally => {
                let n = self.side(me.0).len();
                let i = target.min(n.saturating_sub(1));
                // The fallen can only be called back, not mended.
                if sp.kind == "revive" || self.side(me.0)[i].alive() {
                    vec![(me.0, i)]
                } else {
                    self.living_from(me.0, i).map(|i| (me.0, i)).into_iter().collect()
                }
            }
            Target::Allies => (0..self.side(me.0).len()).filter(|&i| sp.kind == "revive" || self.side(me.0)[i].alive()).map(|i| (me.0, i)).collect(),
            Target::Slf => vec![me],
        };
        let fair_word = if fair >= 90 { " A perfect symbol!" } else if fair >= 75 { " A fine symbol!" } else { "" };
        let verb = if sp.school == "tech" || !a.hero { "uses" } else { "casts" };
        steps.push(Step { text: format!("{} {verb} {}.{fair_word}", a.name, sp.name), who: Some(me), fx: sp.school.clone(), ..Default::default() });
        for who in targets {
            let t = self.get(who).clone();
            match sp.kind.as_str() {
                "dmg" | "drain" => {
                    if !t.alive() {
                        continue;
                    }
                    let mut total = 0;
                    for _ in 0..sp.hits.max(1) {
                        if sp.phys && a.has("blind") && self.rng.chance(50) {
                            steps.push(Step { text: format!("It misses {}.", t.name), who: Some(who), fx: "miss".into(), ..Default::default() });
                            continue;
                        }
                        let mut power = sp.power;
                        if sp.id == "jackpot" {
                            power += a.stat(7) * 2;
                        }
                        let (d, crit, note) = self.damage(&a, &t, power, sp.phys, &sp.school, fair);
                        total += d;
                        let text = format!("{} takes {d}.{}{note}", t.name, if crit { " Critical hit!" } else { "" });
                        self.hurt(who, d, steps, text, &sp.school);
                        if !self.get(who).alive() {
                            break;
                        }
                    }
                    if sp.kind == "drain" && total > 0 {
                        let m = self.get(me);
                        let heal = (total / 2).min(m.max_hp() - m.hp);
                        m.hp += heal;
                        steps.push(Step { text: format!("{} drains {heal} health.", a.name), who: Some(me), amount: Some(-heal), fx: "heal".into(), by: None });
                    }
                    if let Some((st, ch)) = &sp.status {
                        self.apply_status(who, st, *ch, steps);
                    }
                    if let Some((stat, pct, rounds)) = &sp.buff {
                        self.buff(who, stat, *pct, *rounds, steps);
                    }
                }
                "heal" => {
                    if !t.alive() {
                        continue;
                    }
                    let mut h = a.stat(4) * sp.power / 100 + a.level * 2 + sp.power / 6;
                    h = h * self.moon_bonus(&sp.school) / 100 * crate::symbol::worth(fair) / 100;
                    let tm = self.get(who);
                    let h = h.min(tm.max_hp() - tm.hp);
                    tm.hp += h;
                    steps.push(Step { text: format!("{} recovers {h}.", t.name), who: Some(who), amount: Some(-h), fx: "heal".into(), by: None });
                    if let Some((st, ch)) = &sp.status {
                        if st == "all" {
                            self.get(who).status.retain(|(s, _)| matches!(s.as_str(), "regen" | "haste" | "protect" | "shell" | "taunt"));
                        } else {
                            self.apply_status(who, st, *ch, steps);
                        }
                    }
                }
                "mp" => {
                    let tm = self.get(who);
                    let h = sp.power.min(tm.max_mp() - tm.mp);
                    tm.mp += h;
                    steps.push(Step { text: format!("{} recovers {h} Ink.", t.name), who: Some(who), fx: "heal".into(), ..Default::default() });
                }
                "revive" => {
                    let tm = self.get(who);
                    if tm.hp > 0 {
                        steps.push(Step { text: format!("{} doesn't need it.", t.name), who: Some(who), ..Default::default() });
                    } else {
                        tm.hp = (tm.max_hp() * sp.power.clamp(1, 100) / 100).max(1);
                        tm.status.clear();
                        steps.push(Step { text: format!("{} is revived.", t.name), who: Some(who), amount: Some(-self.get(who).hp), fx: "heal".into(), by: None });
                    }
                }
                "status" => {
                    if let Some((st, ch)) = &sp.status {
                        let before = steps.len();
                        self.apply_status(who, st, *ch, steps);
                        if steps.len() == before && t.alive() {
                            steps.push(Step { text: format!("It has no effect on {}.", t.name), who: Some(who), fx: "miss".into(), ..Default::default() });
                        }
                    }
                }
                "buff" | "debuff" | "scan" => {
                    if sp.kind == "scan" {
                        let tm = self.get(who);
                        tm.scanned = true;
                        let weak = if tm.weak.is_empty() { "nothing".to_string() } else { tm.weak.join(", ") };
                        steps.push(Step { text: format!("{}: {} of {} health. Weak to {weak}.", tm.name, tm.hp, tm.max_hp()), who: Some(who), fx: "scan".into(), ..Default::default() });
                    }
                    if let Some((stat, pct, rounds)) = &sp.buff {
                        self.buff(who, stat, *pct, *rounds, steps);
                    }
                    if let Some((st, ch)) = &sp.status {
                        self.apply_status(who, st, *ch, steps);
                    }
                }
                "cure" => {
                    let tm = self.get(who);
                    let n = tm.status.len();
                    tm.status.retain(|(s, _)| matches!(s.as_str(), "regen" | "haste" | "protect" | "shell" | "taunt"));
                    tm.buffs.retain(|(_, p, _)| *p > 0);
                    let text = if tm.status.len() < n { format!("{} is cured.", t.name) } else { format!("{} had nothing to cure.", t.name) };
                    steps.push(Step { text, who: Some(who), fx: "heal".into(), ..Default::default() });
                }
                "steal" => {
                    let item = db.monsters.get(&t.id).and_then(|m| m.steal.clone());
                    let luck = 35 + a.stat(7) / 2;
                    let stolen = self.get(who).stolen;
                    let roll = self.rng.below(100);
                    match item {
                        Some(it) if !stolen && roll < luck => {
                            self.get(who).stolen = true;
                            let name = db.items.get(&it).map_or(it.clone(), |i| i.name.clone());
                            self.loot.push(it);
                            steps.push(Step { text: format!("{} steals a {name} from {}.", a.name, t.name), who: Some(who), ..Default::default() });
                        }
                        Some(_) if !stolen => steps.push(Step { text: format!("{} fails to steal.", a.name), who: Some(who), fx: "miss".into(), ..Default::default() }),
                        _ => steps.push(Step { text: format!("{} has nothing to steal.", t.name), who: Some(who), ..Default::default() }),
                    }
                }
                "flee" => {
                    if a.hero {
                        self.try_flee(steps, true);
                    } else {
                        self.get(me).fled = true;
                        steps.push(Step { text: format!("{} runs away.", a.name), who: Some(me), fx: "fall".into(), ..Default::default() });
                    }
                }
                _ => {}
            }
        }
    }

    fn buff(&mut self, who: (bool, usize), stat: &str, pct: i32, rounds: i32, steps: &mut Vec<Step>) {
        let Some(i) = crate::db::STATS.iter().position(|s| *s == stat) else { return };
        let t = self.get(who);
        if !t.alive() {
            return;
        }
        if pct < 0 && t.boss && t.buffs.iter().any(|(s, p, _)| *s == i && *p < 0) {
            return;
        }
        t.buffs.retain(|(s, p, _)| !(*s == i && (*p > 0) == (pct > 0)));
        t.buffs.push((i, pct, rounds));
        let word = match stat {
            "atk" => "strength",
            "def" => "guard",
            "mag" => "scrivening",
            "res" => "resistance",
            "spd" => "speed",
            _ => stat,
        };
        steps.push(Step { text: format!("{}'s {word} {}.", t.name, if pct > 0 { "rises" } else { "falls" }), who: Some(who), fx: if pct > 0 { "buff".into() } else { "debuff".into() }, ..Default::default() });
    }

    fn try_flee(&mut self, steps: &mut Vec<Step>, sure: bool) {
        if self.noflee {
            steps.push(Step { text: "You can't run from this fight.".into(), ..Default::default() });
            return;
        }
        let ours: i32 = self.heroes.iter().filter(|h| h.alive()).map(|h| h.stat(6)).max().unwrap_or(1);
        let theirs: i32 = self.foes.iter().filter(|h| h.alive()).map(|h| h.stat(6)).max().unwrap_or(1);
        let chance = (55 + (ours - theirs) * 2 + self.round * 10).clamp(25, 95);
        if sure || self.rng.below(100) < chance {
            self.outcome = Outcome::Fled;
            steps.push(Step { text: "You got away.".into(), ..Default::default() });
        } else {
            steps.push(Step { text: "You couldn't get away!".into(), ..Default::default() });
        }
    }

    fn check_end(&mut self) {
        if self.outcome != Outcome::Going {
            return;
        }
        if self.foes.iter().all(|f| !f.alive()) {
            self.outcome = Outcome::Won;
        } else if self.heroes.iter().all(|f| !f.alive()) {
            self.outcome = Outcome::Lost;
        }
    }

    /// What a monster does this round.
    fn monster_action(&mut self, db: &Db, i: usize) -> Action {
        let f = &self.foes[i];
        let taunt = self.heroes.iter().position(|h| h.alive() && h.has("taunt"));
        let living: Vec<usize> = (0..self.heroes.len()).filter(|&k| self.heroes[k].alive()).collect();
        let target = taunt.unwrap_or_else(|| living.get(self.rng.below(living.len() as i32) as usize).copied().unwrap_or(0));
        let use_skill = !f.skills.is_empty() && self.rng.below(100) < if f.boss { 60 } else { 38 };
        if use_skill && !f.has("silence") {
            let total: i32 = f.skills.iter().map(|(_, w)| *w).sum();
            let mut roll = self.rng.below(total.max(1));
            for (s, w) in &self.foes[i].skills {
                if roll < *w {
                    if let Some(sp) = db.spells.get(s) {
                        // No mending at full health, no running for a boss.
                        let f = &self.foes[i];
                        if (sp.kind == "heal" && f.hp * 10 > f.max_hp() * 6) || (sp.kind == "flee" && (f.boss || f.hp * 2 > f.max_hp())) {
                            break;
                        }
                        let target = if matches!(sp.target, Target::Ally) { i } else { target };
                        return Action::Cast { spell: s.clone(), target, fair: 0 };
                    }
                    break;
                }
                roll -= *w;
            }
        }
        Action::Attack { target }
    }

    /// Play one round: `orders` has an action for each hero (those who cannot act are
    /// passed over).
    pub fn round(&mut self, db: &Db, orders: &[Action]) -> Vec<Step> {
        let mut steps = Vec::new();
        self.round += 1;
        for f in self.heroes.iter_mut().chain(self.foes.iter_mut()) {
            f.guard = false;
        }
        // Guards go up first; running is tried first.
        for (i, o) in orders.iter().enumerate() {
            if *o == Action::Guard && self.heroes.get(i).is_some_and(|h| h.alive()) {
                self.heroes[i].guard = true;
            }
        }
        if orders.iter().enumerate().any(|(i, o)| *o == Action::Flee && self.heroes.get(i).is_some_and(|h| h.alive())) {
            self.try_flee(&mut steps, false);
            if self.outcome == Outcome::Fled {
                return steps;
            }
        }
        let mut order: Vec<(bool, usize, i32)> = Vec::new();
        for (i, h) in self.heroes.iter().enumerate() {
            order.push((true, i, h.stat(6)));
        }
        for (i, f) in self.foes.iter().enumerate() {
            order.push((false, i, f.stat(6)));
            // A boss acts twice in a round.
            if f.boss {
                order.push((false, i, f.stat(6) / 2));
            }
        }
        for o in &mut order {
            o.2 = o.2 * self.rng.range(85, 115) / 100;
        }
        order.sort_by(|a, b| b.2.cmp(&a.2));
        for (hero, i, _) in order {
            if self.outcome != Outcome::Going {
                break;
            }
            let me = (hero, i);
            let f = self.get(me).clone();
            if !f.alive() {
                continue;
            }
            if f.has("sleep") {
                steps.push(Step { text: format!("{} is asleep.", f.name), who: Some(me), ..Default::default() });
                continue;
            }
            if f.has("stun") {
                steps.push(Step { text: format!("{} cannot move.", f.name), who: Some(me), ..Default::default() });
                continue;
            }
            let mut action = if hero { orders.get(i).cloned().unwrap_or(Action::Guard) } else { self.monster_action(db, i) };
            if hero && !self.allowed(&action) {
                action = Action::Rewrite;
            }
            match action {
                Action::Attack { target } => self.attack(me, target, &mut steps),
                Action::Cast { spell, target, fair } => {
                    if let Some(sp) = db.spells.get(&spell).cloned() {
                        self.cast(db, me, &sp, target, fair, false, &mut steps);
                    }
                }
                Action::Item { item, target } => self.use_item(db, me, &item, target, &mut steps),
                Action::Guard => steps.push(Step { text: format!("{} guards.", f.name), who: Some(me), ..Default::default() }),
                Action::Flee => {}
                Action::Rewrite => {
                    let wren = self.heroes.iter().position(|h| h.id == "wren");
                    match (f.id == "wren", wren, db.spells.get("rewrite").cloned()) {
                        (true, _, Some(mut sp)) => {
                            // Everyone who stands with the lamplighter is in the stroke;
                            // and what was struck from the company is written back.
                            let with = self.heroes.iter().filter(|h| h.alive() && h.id != "wren").count() as i32;
                            sp.power += sp.power * 3 * with / 4;
                            for h in &mut self.heroes {
                                h.status.retain(|(s, _)| matches!(s.as_str(), "regen" | "haste" | "protect" | "shell"));
                                h.buffs.retain(|(_, p, _)| *p > 0);
                            }
                            self.cast(db, me, &sp, 0, 60, true, &mut steps)
                        }
                        (false, Some(w), _) if !self.heroes[w].alive() => {
                            let t = &mut self.heroes[w];
                            t.hp = (t.max_hp() * 30 / 100).max(1);
                            t.status.clear();
                            let name = t.name.clone();
                            steps.push(Step { text: format!("{} steps in. {name} is revived.", f.name), who: Some((true, w)), amount: Some(-self.heroes[w].hp), fx: "heal".into(), by: None });
                        }
                        _ => {
                            // Standing with the lamplighter: a hand on the shoulder
                            // that steadies them both.
                            self.get(me).guard = true;
                            let mine = (self.get(me).max_hp() * 12 / 100).min(self.get(me).max_hp() - self.get(me).hp);
                            self.get(me).hp += mine;
                            match wren {
                                Some(w) => {
                                    let t = &mut self.heroes[w];
                                    let h = (t.max_hp() * 22 / 100).min(t.max_hp() - t.hp);
                                    t.hp += h;
                                    let lead = t.name.clone();
                                    steps.push(Step { text: format!("{} stands with {lead}, and {lead} recovers a little.", f.name), who: Some((true, w)), amount: Some(-h), fx: "heal".into(), by: None });
                                }
                                None => steps.push(Step { text: format!("{} waits.", f.name), who: Some(me), ..Default::default() }),
                            }
                        }
                    }
                }
            }
            self.check_end();
        }
        if self.outcome == Outcome::Going {
            self.end_of_round(&mut steps);
            self.check_end();
        }
        steps
    }

    fn use_item(&mut self, db: &Db, me: (bool, usize), item: &str, target: usize, steps: &mut Vec<Step>) {
        let Some(it) = db.items.get(item) else { return };
        let a = self.get(me).clone();
        let Some((verb, arg)) = &it.use_ else { return };
        let n = self.side(me.0).len();
        let who = (me.0, target.min(n.saturating_sub(1)));
        let t = self.get(who).clone();
        steps.push(Step { text: format!("{} uses {}.", a.name, it.name), who: Some(me), ..Default::default() });
        let num: i32 = arg.parse().unwrap_or(0);
        match verb.as_str() {
            "heal" if t.alive() => {
                let tm = self.get(who);
                let h = num.min(tm.max_hp() - tm.hp);
                tm.hp += h;
                steps.push(Step { text: format!("{} recovers {h}.", t.name), who: Some(who), amount: Some(-h), fx: "heal".into(), by: None });
            }
            "feast" => {
                for i in (0..n).filter(|i| self.side(me.0)[*i].alive()).collect::<Vec<_>>() {
                    let tm = self.get((me.0, i));
                    let h = num.min(tm.max_hp() - tm.hp);
                    tm.hp += h;
                    let text = format!("{} recovers {h}.", tm.name);
                    steps.push(Step { text, who: Some((me.0, i)), amount: Some(-h), fx: "heal".into(), by: None });
                }
            }
            "mp" if t.alive() => {
                let tm = self.get(who);
                let h = num.min(tm.max_mp() - tm.mp);
                tm.mp += h;
                steps.push(Step { text: format!("{} recovers {h} Ink.", t.name), who: Some(who), fx: "heal".into(), ..Default::default() });
            }
            "elixir" if t.alive() => {
                let tm = self.get(who);
                tm.hp = tm.max_hp();
                tm.mp = tm.max_mp();
                let h = tm.hp - t.hp;
                steps.push(Step { text: format!("{} is fully healed.", t.name), who: Some(who), amount: Some(-h), fx: "heal".into(), by: None });
            }
            "revive" => {
                let tm = self.get(who);
                if tm.hp == 0 {
                    tm.hp = (tm.max_hp() * num.clamp(1, 100) / 100).max(1);
                    tm.status.clear();
                    let hp = tm.hp;
                    steps.push(Step { text: format!("{} is revived.", t.name), who: Some(who), amount: Some(-hp), fx: "heal".into(), by: None });
                } else {
                    steps.push(Step { text: "Nothing happens.".into(), ..Default::default() });
                }
            }
            "cure" => {
                let tm = self.get(who);
                if arg == "all" {
                    tm.status.retain(|(s, _)| matches!(s.as_str(), "regen" | "haste" | "protect" | "shell" | "taunt"));
                } else {
                    tm.status.retain(|(s, _)| s != arg);
                }
                steps.push(Step { text: format!("{} is cured.", t.name), who: Some(who), fx: "heal".into(), ..Default::default() });
            }
            "cast" => {
                if let Some(sp) = db.spells.get(arg).cloned() {
                    self.cast(db, me, &sp, target, 0, true, steps);
                }
            }
            _ => steps.push(Step { text: "Nothing happens.".into(), ..Default::default() }),
        }
    }

    fn end_of_round(&mut self, steps: &mut Vec<Step>) {
        // The Editor edits the fight itself.
        if self.struck < STRIKES.len() && self.foes.iter().any(|f| f.id == "the_editor" && f.alive()) {
            let word = STRIKES[self.struck];
            self.struck += 1;
            let text = if self.struck == STRIKES.len() { format!("The Editor removes \"{word}\". Only Rewrite is left.") } else { format!("The Editor removes the \"{word}\" command.") };
            steps.push(Step { text, fx: "blank".into(), ..Default::default() });
        }
        for hero in [true, false] {
            for i in 0..self.side(hero).len() {
                let who = (hero, i);
                let f = self.get(who).clone();
                if !f.alive() {
                    continue;
                }
                let pct = |p: i32| (f.max_hp() * p / 100).max(1);
                if f.has("poison") {
                    let d = if f.boss { pct(2) } else { pct(6) };
                    self.hurt(who, d, steps, format!("The poison takes {d} from {}.", f.name), "debuff");
                }
                if f.has("burn") && self.get(who).alive() {
                    let d = if f.boss { pct(2) } else { pct(5) };
                    self.hurt(who, d, steps, format!("{} burns for {d}.", f.name), "ember");
                }
                if f.has("regen") && self.get(who).alive() {
                    let t = self.get(who);
                    let h = pct(8).min(t.max_hp() - t.hp);
                    if h > 0 {
                        t.hp += h;
                        steps.push(Step { text: format!("{} regains {h} health.", f.name), who: Some(who), amount: Some(-h), fx: "heal".into(), by: None });
                    }
                }
                let t = self.get(who);
                let mut doomed = false;
                for s in &mut t.status {
                    s.1 -= 1;
                    if s.0 == "doom" && s.1 <= 0 {
                        doomed = true;
                    }
                }
                t.status.retain(|(_, n)| *n > 0);
                for b in &mut t.buffs {
                    b.2 -= 1;
                }
                t.buffs.retain(|(_, _, n)| *n > 0);
                if doomed && self.get(who).alive() {
                    let hp = self.get(who).hp;
                    self.hurt(who, hp, steps, format!("{} runs out of time.", f.name), "blank");
                }
            }
        }
    }

    /// Experience and gold for the foes that fell, and what they dropped.
    pub fn spoils(&mut self, db: &Db) -> (i32, i32, Vec<String>) {
        let (mut xp, mut gold) = (0, 0);
        let mut drops = std::mem::take(&mut self.loot);
        for f in &self.foes {
            if f.fled {
                continue;
            }
            let Some(m) = db.monsters.get(&f.id) else { continue };
            let s = monster_stats(f.level, &m.role, m.boss);
            let base = monster_stats(m.level, &m.role, m.boss);
            xp += (m.stats[6] as i64 * s[6] as i64 / base[6].max(1) as i64) as i32;
            gold += (m.stats[7] as i64 * s[7] as i64 / base[7].max(1) as i64) as i32;
            for (item, chance) in &m.drops {
                if self.rng.below(100) < *chance {
                    drops.push(item.clone());
                }
            }
        }
        (xp, gold, drops)
    }
}

#[cfg(test)]
mod tests {
    use super::*;
    use crate::db::Db;

    fn db() -> Db {
        Db::load(&crate::data::embedded()).0
    }

    /// The company at a level, in gear of its tier, against foes of that level: who wins,
    /// and in how many rounds? A fight should take 2 to 6 rounds and seldom be lost.
    fn trial(db: &Db, level: i32, mons: &[&str], seed: u64) -> (Outcome, i32, i32) {
        let mut save = Save::default();
        for id in ["wren", "corwin", "saffi", "elowen"] {
            save.join(db, id);
        }
        let tier = ((level + 4) / 5).clamp(1, 10);
        for h in &mut save.heroes {
            h.level = level;
            let def = &db.heroes[&h.id];
            h.learn(def);
            for cls in &def.classes {
                let id = format!("{cls}_{tier}");
                match db.items.get(&id).map(|i| i.kind.as_str()) {
                    Some("weapon") if h.weapon.as_ref().is_none_or(|w| !w.ends_with(&format!("_{tier}"))) => h.weapon = Some(id),
                    Some("armor") if h.armor.as_ref().is_none_or(|w| !w.ends_with(&format!("_{tier}"))) => h.armor = Some(id),
                    _ => {}
                }
            }
        }
        save.heal_all(db);
        let mons: Vec<String> = mons.iter().map(|s| s.to_string()).collect();
        let mut b = Battle::new(db, &save, &mons, false, 2, seed);
        while b.outcome == Outcome::Going && b.round < 40 {
            // Plain play: the healer mends whoever is under half, everyone else strikes.
            let hurt = b.heroes.iter().position(|h| h.alive() && h.hp * 2 < h.max_hp());
            let orders: Vec<Action> = b
                .heroes
                .iter()
                .map(|h| match (h.id.as_str(), hurt) {
                    ("elowen", Some(t)) if h.mp >= 4 => Action::Cast { spell: "leaf1".into(), target: t, fair: 0 },
                    ("saffi", _) if h.mp >= 4 => Action::Cast { spell: "ember1".into(), target: 0, fair: 65 },
                    _ => Action::Attack { target: 0 },
                })
                .collect();
            b.round(db, &orders);
        }
        let left = b.heroes.iter().map(|h| h.hp * 100 / h.max_hp()).sum::<i32>() / 4;
        (b.outcome, b.round, left)
    }

    /// A boss against four of its own level who play sensibly: it should be a long fight
    /// that is usually, not always, won.
    #[test]
    fn bosses_are_hard_and_can_be_beaten() {
        bosses(1, 8);
    }
    #[test]
    fn bosses_on_hard_can_be_beaten_and_on_easy_are_easier() {
        bosses(2, 5);
        bosses(0, 24);
    }

    /// Every boss, by a company that plays sensibly, with foes that hard.
    fn bosses(foes: i32, least: i32) {
        let db = db();
        for (boss, party) in [("dele_1", 12), ("mother_lacuna", 18), ("forgewyrm", 19), ("lantern_hag", 22), ("the_unfinished", 26), ("margin_warden", 38), ("the_white_thing", 45), ("the_editor", 57)] {
            let Some(m) = db.monsters.get(boss) else { continue };
            let (mut won, mut rounds) = (0, 0);
            for seed in 1..=30 {
                let mut save = Save::default();
                for id in ["wren", "corwin", "saffi", "elowen"] {
                    save.join(&db, id);
                }
                let tier = ((party + 4) / 5).clamp(1, 10);
                for h in &mut save.heroes {
                    h.level = party;
                    let def = &db.heroes[&h.id];
                    h.learn(def);
                    for cls in &def.classes {
                        let id = format!("{cls}_{tier}");
                        match db.items.get(&id).map(|i| i.kind.as_str()) {
                            Some("weapon") => h.weapon = Some(id),
                            Some("armor") => h.armor = Some(id),
                            _ => {}
                        }
                    }
                }
                save.heal_all(&db);
                save.settings.foes = foes;
                let mut b = Battle::new(&db, &save, &[boss.to_string()], true, 2, seed);
                while b.outcome == Outcome::Going && b.round < 60 {
                    let hurt: Vec<usize> = (0..4).filter(|&i| b.heroes[i].alive() && b.heroes[i].hp * 100 < b.heroes[i].max_hp() * 55).collect();
                    let dead = (0..4).find(|&i| !b.heroes[i].alive());
                    let orders: Vec<Action> = b
                        .heroes
                        .iter()
                        .map(|h| {
                            let best = |school: &[&str], kind: &str, all: bool| {
                                h.skills.iter().filter_map(|(s, _)| db.spells.get(s)).filter(|s| s.kind == kind && s.cost <= h.mp && (school.is_empty() || school.contains(&s.school.as_str())) && (matches!(s.target, Target::Allies | Target::Foes) == all)).max_by_key(|s| s.power).map(|s| s.id.clone())
                            };
                            match h.id.as_str() {
                                "elowen" => {
                                    if let (Some(d), true) = (dead, h.skills.iter().any(|(s, _)| s == "rekindle") && h.mp >= 18) {
                                        return Action::Cast { spell: "rekindle".into(), target: d, fair: 0 };
                                    }
                                    if hurt.len() >= 2 {
                                        if let Some(s) = best(&["leaf"], "heal", true) {
                                            return Action::Cast { spell: s, target: 0, fair: 65 };
                                        }
                                    }
                                    match (hurt.first(), best(&["leaf"], "heal", false)) {
                                        (Some(t), Some(s)) => Action::Cast { spell: s, target: *t, fair: 65 },
                                        _ => best(&[], "dmg", false).map_or(Action::Attack { target: 0 }, |s| Action::Cast { spell: s, target: 0, fair: 65 }),
                                    }
                                }
                                _ => best(&[], "dmg", false).map_or(Action::Attack { target: 0 }, |s| Action::Cast { spell: s, target: 0, fair: 65 }),
                            }
                        })
                        .collect();
                    b.round(&db, &orders);
                }
                if b.outcome == Outcome::Won {
                    won += 1;
                }
                rounds += b.round;
            }
            eprintln!("{boss} (level {}) against four of level {party}: won {won}/30, {:.1} rounds", m.level, rounds as f32 / 30.0);
            assert!(won >= least, "{boss} is beaten only {won} times in 30");
            assert!(rounds >= 30 * 3, "{boss} falls in {:.1} rounds", rounds as f32 / 30.0);
        }
    }

    fn company(db: &Db, ids: &[&str], level: i32) -> Save {
        let mut save = Save::default();
        for id in ids {
            save.join(db, id);
        }
        let tier = ((level + 4) / 5).clamp(1, 10);
        for h in &mut save.heroes {
            h.level = level;
            let def = &db.heroes[&h.id];
            h.learn(def);
            for cls in &def.classes {
                let id = format!("{cls}_{tier}");
                match db.items.get(&id).map(|i| i.kind.as_str()) {
                    Some("weapon") => h.weapon = Some(id),
                    Some("armor") => h.armor = Some(id),
                    _ => {}
                }
            }
        }
        save.heal_all(db);
        save
    }

    /// The Editor strikes an order from the page each round, in a fixed order, until
    /// only Rewrite is left; and with only Rewrite left the fight can still be won.
    #[test]
    fn the_editor_strikes_the_orders_and_rewrite_remains() {
        let db = db();
        if !db.monsters.contains_key("the_editor") {
            return;
        }
        let mut won = 0;
        for seed in 1..=20 {
            let save = company(&db, &["wren", "corwin", "saffi", "elowen"], 57);
            let mut b = Battle::new(&db, &save, &["the_editor".to_string()], true, 2, seed);
            assert!(b.allowed(&Action::Flee) && b.allowed(&Action::Attack { target: 0 }));
            for round in 1..=5 {
                // Everyone guards while they may; then the order is turned into Rewrite.
                b.round(&db, &[Action::Guard, Action::Guard, Action::Guard, Action::Guard]);
                if b.outcome != Outcome::Going {
                    break;
                }
                assert_eq!(b.struck, round, "one order a round");
            }
            if b.outcome == Outcome::Going {
                assert!(!b.allowed(&Action::Flee) && !b.allowed(&Action::Guard));
                assert!(!b.allowed(&Action::Item { item: "tincture".into(), target: 0 }));
                assert!(!b.allowed(&Action::Attack { target: 0 }));
                assert!(!b.allowed(&Action::Cast { spell: "ember1".into(), target: 0, fair: 0 }));
                assert!(b.allowed(&Action::Rewrite));
            }
            // An order that was struck is not obeyed: it becomes Rewrite.
            while b.outcome == Outcome::Going && b.round < 80 {
                let steps = b.round(&db, &[Action::Attack { target: 0 }, Action::Guard, Action::Flee, Action::Rewrite]);
                assert!(steps.iter().all(|s| !s.text.contains("strikes The") && !s.text.contains("stands guard")), "a struck order was carried out");
            }
            if b.outcome == Outcome::Won {
                won += 1;
            }
        }
        eprintln!("the Editor, with only Rewrite: won {won}/20");
        assert!(won >= 4, "with only Rewrite left the Editor is beaten {won} times in 20");
    }

    /// Corwin against Isolde, alone: one against one, and he has a real chance.
    #[test]
    fn a_duel_is_one_against_one() {
        let db = db();
        if !db.monsters.contains_key("isolde_1") {
            return;
        }
        let mut won = 0;
        for seed in 1..=30 {
            let save = company(&db, &["wren", "corwin", "saffi"], 19);
            let mut b = Battle::with(&db, &save, &["isolde_1".to_string()], true, 2, seed, Some("corwin"));
            assert_eq!(b.heroes.len(), 1);
            assert_eq!(b.heroes[0].id, "corwin");
            while b.outcome == Outcome::Going && b.round < 60 {
                let h = &b.heroes[0];
                let a = if h.hp * 3 < h.max_hp() && h.mp >= 9 { Action::Cast { spell: "old_oath".into(), target: 0, fair: 0 } } else { Action::Attack { target: 0 } };
                b.round(&db, &[a]);
            }
            if b.outcome == Outcome::Won {
                won += 1;
            }
        }
        eprintln!("Corwin against Isolde, alone: won {won}/30");
        assert!((5..=28).contains(&won), "the duel is won {won} times in 30: it should be a real fight");
        // Someone who has not joined cannot fight alone: the company fights.
        let save = company(&db, &["wren", "saffi"], 19);
        assert_eq!(Battle::with(&db, &save, &["isolde_1".to_string()], true, 2, 1, Some("corwin")).heroes.len(), 2);
    }

    #[test]
    fn fights_are_fair_at_every_level() {
        let db = db();
        if db.monsters.is_empty() {
            return;
        }
        // Three ordinary foes of the company's level.
        for (level, mon) in [(6, "bandit_archer"), (12, "ember_beetle"), (20, "drowned_sailor"), (30, "ghost_courtier"), (40, "hollow_monk"), (50, "last_line")] {
            let Some(m) = db.monsters.get(mon) else { continue };
            assert!((m.level - level).abs() <= 3, "{mon} is level {}", m.level);
            let (mut won, mut rounds, mut left) = (0, 0, 0);
            for seed in 1..=40 {
                let (o, r, l) = trial(&db, level, &[mon, mon, mon], seed);
                if o == Outcome::Won {
                    won += 1;
                }
                rounds += r;
                left += l;
            }
            let (rounds, left) = (rounds as f32 / 40.0, left / 40);
            eprintln!("level {level} x3 {mon}: won {won}/40, {rounds:.1} rounds, {left}% health left");
            assert!(won >= 36, "level {level}: only {won} of 40 won");
            assert!((1.5..=8.0).contains(&rounds), "level {level}: {rounds} rounds");
            assert!(left < 97, "level {level}: no danger at all ({left}% left)");
        }
    }
}
