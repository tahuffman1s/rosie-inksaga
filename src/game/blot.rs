//! Blot, the card game of the coast, for gold. Three cards each; the best suit is Tide,
//! then Lamp, then Anchor, then Gull; the Drowned King stands for any card. One may change
//! cards once, then show, or raise and hope to be believed.

use super::stage::Act;
use super::{Dirty, Game, Input, Mode, H, W};
use crate::db::Gambler;
use crate::gfx::{self, rect, Blit};
use rosie_app::rosie_ui::text::Align;

/// 0 Gull, 1 Anchor, 2 Lamp, 3 Tide; and the rank, 1 to 9. The King is suit 4, rank 10.
#[derive(Clone, Copy, Debug, PartialEq, Eq)]
pub struct Card {
    pub suit: u8,
    pub rank: u8,
}

const KING: Card = Card { suit: 4, rank: 10 };
const SUITS: [&str; 4] = ["gull", "anchor", "lamp", "tide"];
const HANDS: [&str; 5] = ["High card", "Pair", "Run", "Fleet", "Crew"];

fn deck() -> Vec<Card> {
    (0..4).flat_map(|suit| (1..=9).map(move |rank| Card { suit, rank })).chain([KING]).collect()
}

/// How good a hand is: what it is ([`HANDS`]), and what decides between two of the same.
pub fn worth(hand: &[Card; 3]) -> (u8, u32) {
    if let Some(i) = hand.iter().position(|c| *c == KING) {
        // Whatever serves best.
        return deck()
            .into_iter()
            .filter(|c| *c != KING && !hand.contains(c))
            .map(|c| {
                let mut h = *hand;
                h[i] = c;
                worth(&h)
            })
            .max()
            .unwrap_or_default();
    }
    let mut h = *hand;
    h.sort_by_key(|c| (c.rank, c.suit));
    let r = h.map(|c| c.rank as u32);
    let s = h.map(|c| c.suit as u32);
    let high = r[2] * 1000 + r[1] * 100 + r[0] * 10 + s[2];
    if r[0] == r[2] {
        (4, r[0])
    } else if s[0] == s[1] && s[1] == s[2] {
        (3, s[0] * 10_000 + high)
    } else if r[1] == r[0] + 1 && r[2] == r[1] + 1 {
        (2, high)
    } else if r[0] == r[1] {
        (1, r[1] * 1000 + r[2] * 10 + s[1])
    } else if r[1] == r[2] {
        (1, r[1] * 1000 + r[0] * 10 + s[2])
    } else {
        (0, high)
    }
}

/// Which cards a sensible player gives away.
pub fn change(hand: &[Card; 3]) -> [bool; 3] {
    if worth(hand).0 >= 2 {
        return [false; 3];
    }
    let mate = |i: usize, f: &dyn Fn(Card) -> u8| (0..3).any(|k| k != i && f(hand[k]) == f(hand[i]));
    let paired: [bool; 3] = std::array::from_fn(|i| hand[i] == KING || mate(i, &|c| c.rank));
    if paired.iter().filter(|p| **p).count() >= 2 {
        return paired.map(|p| !p);
    }
    let suited: [bool; 3] = std::array::from_fn(|i| mate(i, &|c| c.suit));
    if suited.iter().any(|p| *p) {
        return suited.map(|p| !p);
    }
    let best = (0..3).max_by_key(|i| (hand[*i].rank, hand[*i].suit)).unwrap_or(0);
    std::array::from_fn(|i| i != best)
}

#[derive(Clone, Copy, Debug, PartialEq)]
enum Phase {
    Bet,
    Change,
    Decide,
    /// They have raised.
    Answer,
    Over(bool),
}

pub(crate) struct Blot {
    who: Gambler,
    stake: i32,
    /// What it is played for now.
    pot: i32,
    me: [Card; 3],
    them: [Card; 3],
    deck: Vec<Card>,
    give: [bool; 3],
    phase: Phase,
    /// What they say, and what happened.
    says: String,
    note: String,
    /// The line about their face can be trusted only so far.
    won: i32,
}

impl Blot {
    pub fn new(who: Gambler) -> Blot {
        Blot { says: who.hello.clone(), who, stake: 0, pot: 0, me: [KING; 3], them: [KING; 3], deck: Vec::new(), give: [false; 3], phase: Phase::Bet, note: "How much do you bet?".into(), won: 0 }
    }

    /// Of a hundred hands, how many this one beats.
    fn odds(&self, g: &mut Game, hand: &[Card; 3]) -> i32 {
        let mine = worth(hand);
        let rest: Vec<Card> = deck().into_iter().filter(|c| !hand.contains(c)).collect();
        (0..100)
            .filter(|_| {
                let mut p = rest.clone();
                let h = std::array::from_fn(|_| p.swap_remove(g.save.rand(p.len() as i32) as usize));
                worth(&h) < mine
            })
            .count() as i32
    }

    fn deal(&mut self, g: &mut Game) {
        self.deck = deck();
        for i in (1..self.deck.len()).rev() {
            self.deck.swap(i, g.save.rand(i as i32 + 1) as usize);
        }
        self.me = std::array::from_fn(|_| self.deck.pop().unwrap_or(KING));
        self.them = std::array::from_fn(|_| self.deck.pop().unwrap_or(KING));
        self.give = [false; 3];
        self.pot = self.stake;
        self.phase = Phase::Change;
        self.says = String::new();
        self.note = "Tap the cards you want to change.".into();
    }

    fn swap(&mut self, g: &mut Game) {
        for i in 0..3 {
            if std::mem::take(&mut self.give[i]) {
                self.me[i] = self.deck.pop().unwrap_or(self.me[i]);
            }
        }
        let theirs = change(&self.them);
        for i in 0..3 {
            if theirs[i] {
                self.them[i] = self.deck.pop().unwrap_or(self.them[i]);
            }
        }
        let n = theirs.iter().filter(|x| **x).count();
        let took = match n {
            0 => "keeps every card".to_string(),
            1 => "changes one card".to_string(),
            n => format!("changes {n} cards"),
        };
        // Their face: true more often than not.
        let hand = self.them;
        let good = self.odds(g, &hand) >= 60;
        let shows = if g.save.rand(100) < self.who.tell { good } else { !good };
        self.says = if shows { self.who.good.clone() } else { self.who.bad.clone() };
        self.note = format!("{} {took}.", self.who.name);
        self.phase = Phase::Decide;
    }

    fn end(&mut self, g: &mut Game, won: bool, how: String) {
        let gold = if won { self.pot } else { -self.pot };
        g.save.gold = (g.save.gold + gold).max(0);
        self.won += gold;
        let day = g.now_unix.div_euclid(86_400);
        if g.save.blot.2 != day {
            g.save.blot = (g.save.blot.0, 0, day);
        }
        g.save.blot.0 += gold;
        g.save.blot.1 += gold;
        self.says = if won { self.who.lose.clone() } else { self.who.win.clone() };
        self.note = format!("{how} {} {} gold.", if won { "You win" } else { "You lose" }, self.pot);
        self.phase = Phase::Over(won);
    }

    fn show(&mut self, g: &mut Game) {
        let (a, b) = (worth(&self.me), worth(&self.them));
        let name = |h: (u8, u32)| HANDS[h.0 as usize];
        let how = format!("{} against {}.", name(a), name(b).to_lowercase());
        self.end(g, a > b, how);
    }

    /// What one who only looks at their own cards would do now (a button).
    #[cfg(test)]
    pub fn sensible(&self) -> u32 {
        let want = change(&self.me);
        match self.phase {
            Phase::Bet => 701,
            Phase::Change => (0..3).find(|i| want[*i] != self.give[*i]).map_or(706, |i| 710 + i as u32),
            Phase::Decide => if worth(&self.me).0 >= 1 { 707 } else { 708 },
            Phase::Answer => if worth(&self.me).0 >= 1 { 707 } else { 708 },
            Phase::Over(_) => 709,
        }
    }

    /// The bets they take: the most they go to, and less.
    fn stakes(&self) -> Vec<i32> {
        let all: Vec<i32> = [5, 10, 25, 50, 100, 200, 400, 800].into_iter().filter(|s| *s <= self.who.max).collect();
        all[all.len().saturating_sub(4)..].to_vec()
    }

    /// Have they lost enough to you for one day?
    fn broke(&self, g: &Game) -> bool {
        g.save.blot.2 == g.now_unix.div_euclid(86_400) && g.save.blot.1 >= self.who.max * 12
    }
}

pub(crate) fn input(g: &mut Game, input: Input, hit: Option<u32>) {
    let Mode::Blot(mut b) = std::mem::replace(&mut g.mode, Mode::Field) else { return };
    g.touch(Dirty::Some);
    let done = matches!(b.phase, Phase::Bet | Phase::Over(_));
    match (b.phase, hit) {
        (_, Some(700)) if done => {
            g.touch(Dirty::Screen);
            g.write_save();
            g.step_script_if_running();
            return;
        }
        _ if done && input == Input::Back => {
            g.touch(Dirty::Screen);
            g.step_script_if_running();
            return;
        }
        (Phase::Bet, Some(id)) if (701..705).contains(&id) => {
            if let Some(s) = b.stakes().get((id - 701) as usize).copied() {
                if b.broke(g) {
                    b.says = "That's enough for one day. Come back tomorrow.".into();
                } else if g.save.gold >= s * 2 {
                    b.stake = s;
                    b.deal(g);
                }
            }
        }
        (Phase::Change, Some(id)) if (710..713).contains(&id) => {
            let i = (id - 710) as usize;
            b.give[i] = !b.give[i];
        }
        (Phase::Change, Some(706)) => b.swap(g),
        (Phase::Change, _) if input == Input::Forward => b.swap(g),
        (Phase::Decide, Some(707)) => {
            // Do they believe you?
            let hand = b.them;
            let odds = b.odds(g, &hand);
            b.pot *= 2;
            if odds + g.save.rand(40) - 20 >= 45 {
                b.show(g);
            } else {
                b.pot /= 2;
                let name = b.who.name.clone();
                b.end(g, true, format!("{name} gives up."));
            }
        }
        (Phase::Decide, Some(708)) => {
            let hand = b.them;
            let odds = b.odds(g, &hand);
            if odds >= 82 || g.save.rand(100) < b.who.bluff {
                b.phase = Phase::Answer;
                b.note = format!("{} raises! It is for {} gold now.", b.who.name, b.pot * 2);
            } else {
                b.show(g);
            }
        }
        (Phase::Answer, Some(707)) => {
            b.pot *= 2;
            b.show(g);
        }
        (Phase::Answer, Some(708)) => b.end(g, false, "You give up.".into()),
        (Phase::Over(_), Some(709)) => {
            b.phase = Phase::Bet;
            b.says = String::new();
            b.note = "How much do you bet?".into();
        }
        _ => {}
    }
    g.mode = Mode::Blot(b);
}

/// A card, face up or (`None`) face down.
fn card(g: &mut Game, x: i32, y: i32, c: Option<Card>) {
    let r = rect(x, y, 150, 204);
    gfx::plate(&mut g.canvas, r, 255, 4);
    let Some(c) = c else {
        // An anchor on the back, on a net.
        for k in 0..19 {
            for j in 0..13 {
                g.canvas.fill_rect(rect(x + 13 + j * 10 + k % 2 * 5, y + 12 + k * 10, 4, 4), 0);
            }
        }
        g.canvas.fill_rect(rect(x + 41, y + 66, 68, 68), 255);
        gfx::frame(&mut g.canvas, rect(x + 41, y + 66, 68, 68), 2, 0);
        g.sprite("suit.anchor", x + 51, y + 76, 3, Blit::default());
        return;
    };
    if c == KING {
        g.sprite("suit.king", x + 11, y + 30, 4, Blit::default());
        gfx::text_in(&mut g.canvas, &mut g.text, "Drowned King", &gfx::SMALL, rect(x + 4, y + 170, 142, 22), Align::Center, Some(1));
        return;
    }
    let suit = SUITS[c.suit as usize & 3];
    gfx::text_in(&mut g.canvas, &mut g.text, &c.rank.to_string(), &gfx::BIG, rect(x + 12, y + 2, 60, 60), Align::Left, Some(1));
    g.sprite(&format!("suit.{suit}"), x + 43, y + 66, 4, Blit::default());
    let name = format!("{}{}", suit[..1].to_uppercase(), &suit[1..]);
    gfx::text_in(&mut g.canvas, &mut g.text, &name, &gfx::UI, rect(x + 4, y + 160, 142, 28), Align::Center, Some(1));
}

pub(crate) fn paint(g: &mut Game, b: &Blot) {
    g.page_edge_of(3);
    gfx::text_in(&mut g.canvas, &mut g.text, "Blot", &gfx::HEAD, rect(54, 40, 300, 44), Align::Left, Some(1));
    let gold = g.save.gold.to_string();
    g.icon("icon.coin", W - 230, 44, 2, Act::Still);
    gfx::text_in(&mut g.canvas, &mut g.text, &gold, &gfx::UI_B, rect(W - 190, 48, 130, 30), Align::Left, Some(1));
    gfx::rule(&mut g.canvas, 36, 92, W - 72);
    // The one across the table.
    g.portrait(&b.who.face, 58, 122, 4, false, 0, 0);
    gfx::text_in(&mut g.canvas, &mut g.text, &b.who.name, &gfx::NAME, rect(210, 116, 560, 34), Align::Left, Some(1));
    gfx::text_in(&mut g.canvas, &mut g.text, &b.says, &gfx::STORY, rect(210, 154, 560, 96), Align::Left, Some(3));
    let dealt = b.phase != Phase::Bet;
    let open = matches!(b.phase, Phase::Over(_));
    let x0 = (W - 3 * 150 - 2 * 24) / 2;
    if dealt {
        for i in 0..3 {
            let x = x0 + i as i32 * 174;
            card(g, x, 268, open.then_some(b.them[i]));
            let up = if b.give[i] { 22 } else { 0 };
            card(g, x, 560 - up, Some(b.me[i]));
            if b.give[i] {
                gfx::frame(&mut g.canvas, rect(x + 5, 560 - up + 5, 140, 190), 4, 0);
            }
            if b.phase == Phase::Change {
                g.hit(rect(x - 8, 530, 166, 240), 710 + i as u32);
            }
        }
        let mine = HANDS[worth(&b.me).0 as usize];
        gfx::text_in(&mut g.canvas, &mut g.text, &format!("Your hand: {mine}.   Bet: {} gold.", b.pot), &gfx::UI_B, rect(50, 772, W - 100, 30), Align::Center, Some(1));
    } else {
        gfx::text_in(&mut g.canvas, &mut g.text, "Each player gets three cards. You may change some of them once. Then you show your hand, or raise the bet to double and hope the other player gives up. Watch their face: it often gives them away.", &gfx::STORY, rect(70, 300, W - 140, 200), Align::Left, Some(6));
        gfx::text_in(&mut g.canvas, &mut g.text, "You need twice the bet in gold, in case it is raised.", &gfx::STORY_I, rect(70, 520, W - 140, 60), Align::Left, Some(2));
        let sum = g.save.blot.0;
        if sum != 0 {
            gfx::text_in(&mut g.canvas, &mut g.text, &format!("In all your games you have {} {} gold.", if sum > 0 { "won" } else { "lost" }, sum.abs()), &gfx::UI, rect(70, 600, W - 140, 30), Align::Left, Some(1));
        }
    }
    gfx::text_in(&mut g.canvas, &mut g.text, &b.note, &gfx::STORY, rect(50, if dealt { 486 } else { 650 }, W - 100, 44), Align::Center, Some(1));
    // What can be done.
    let (y, h) = (818, 84);
    match b.phase {
        Phase::Bet => {
            let s = b.stakes();
            for (i, v) in s.iter().enumerate() {
                g.icon_button(rect(50 + i as i32 * 184, y, 172, h), Some("icon.coin"), &v.to_string(), 701 + i as u32, false, g.save.gold < v * 2);
            }
        }
        Phase::Change => {
            let n = b.give.iter().filter(|x| **x).count();
            g.button(rect(212, y, 400, h), &if n == 0 { "Keep all".to_string() } else { format!("Change {n}") }, 706, false, false);
        }
        Phase::Decide => {
            g.button(rect(80, y, 320, h), "Raise", 707, false, false);
            g.button(rect(425, y, 320, h), "Show", 708, false, false);
        }
        Phase::Answer => {
            g.button(rect(80, y, 320, h), "Accept", 707, false, false);
            g.button(rect(425, y, 320, h), "Give up", 708, false, false);
        }
        Phase::Over(_) => g.button(rect(80, y, 320, h), "Play again", 709, false, false),
    }
    if matches!(b.phase, Phase::Over(_)) {
        g.icon_button(rect(425, y, 320, h), Some("icon.x"), "Leave", 700, false, false);
    } else if b.phase == Phase::Bet {
        g.icon_button(rect(262, 712, 300, 76), Some("icon.x"), "Leave", 700, false, false);
    }
    // What beats what.
    gfx::rule(&mut g.canvas, 36, 926, W - 72);
    for (i, (name, what)) in [("Crew", "three of one number"), ("Fleet", "three of one suit"), ("Run", "three numbers in a row"), ("Pair", "two of one number"), ("High card", "the highest number")].into_iter().enumerate() {
        let y = 952 + i as i32 * 36;
        gfx::text_in(&mut g.canvas, &mut g.text, &format!("{}. {name}", i + 1), &gfx::UI_B, rect(60, y, 170, 30), Align::Left, Some(1));
        gfx::text_in(&mut g.canvas, &mut g.text, what, &gfx::UI, rect(230, y, 270, 30), Align::Left, Some(1));
    }
    for (i, s) in ["tide", "lamp", "anchor", "gull"].into_iter().enumerate() {
        let y = 950 + i as i32 * 38;
        g.sprite(&format!("suit.{s}"), 540, y, 2, Blit::default());
        gfx::text_in(&mut g.canvas, &mut g.text, ["Tide is best", "Lamp", "Anchor", "Gull"][i], &gfx::UI, rect(584, y + 2, 190, 30), Align::Left, Some(1));
    }
    gfx::text_in(&mut g.canvas, &mut g.text, "The Drowned King counts as any card.", &gfx::SMALL, rect(50, H - 58, W - 100, 24), Align::Center, Some(1));
}

#[cfg(test)]
mod tests {
    use super::*;

    fn h(s: [(u8, u8); 3]) -> [Card; 3] {
        s.map(|(suit, rank)| Card { suit, rank })
    }

    #[test]
    fn hands_are_ranked() {
        let crew = h([(0, 4), (1, 4), (2, 4)]);
        let fleet = h([(3, 1), (3, 5), (3, 9)]);
        let run = h([(0, 7), (1, 8), (2, 9)]);
        let pair = h([(0, 9), (1, 9), (2, 1)]);
        let high = h([(0, 9), (1, 7), (2, 1)]);
        let v = [high, pair, run, fleet, crew].map(|x| worth(&x));
        assert!(v.windows(2).all(|w| w[0] < w[1]), "{v:?}");
        // The King makes the best of it, and Tide beats Gull.
        assert_eq!(worth(&[KING, Card { suit: 0, rank: 4 }, Card { suit: 1, rank: 4 }]).0, 4);
        assert!(worth(&h([(3, 9), (1, 7), (2, 1)])) > worth(&high));
        assert_eq!(change(&pair), [false, false, true]);
        assert_eq!(change(&run), [false; 3]);
    }
}
