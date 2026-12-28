//! Maps as the game walks them: drawn ones from the data files, dungeon floors and the
//! world itself made from their descriptions, always the same from the same seed.

use crate::db::{walkable, Db, DungeonDef, EntDef, EntKind, MapDef, WorldDef};
use crate::script::Cond;

/// A page of a map: what the screen shows at once.
pub const PAGE_W: i32 = 17;
pub const PAGE_H: i32 = 15;

#[derive(Clone, Debug)]
pub struct Ent {
    pub sym: char,
    pub x: i32,
    pub y: i32,
    pub kind: EntKind,
    pub cond: Option<Cond>,
    /// Which of the things with this symbol (for a chest's own flag).
    pub nth: usize,
}

#[derive(Clone, Debug, Default)]
pub struct Map {
    pub id: String,
    pub name: String,
    pub theme: String,
    pub kind: String,
    pub verso: bool,
    pub dark: i32,
    pub enc: Option<String>,
    pub level: i32,
    pub world: Option<String>,
    pub enter: Option<String>,
    pub w: i32,
    pub h: i32,
    pub tiles: Vec<char>,
    pub ents: Vec<Ent>,
    /// The world: which zone each page belongs to (its encounters).
    pub zones: Vec<char>,
}

impl Map {
    pub fn tile(&self, x: i32, y: i32) -> char {
        if x < 0 || y < 0 || x >= self.w || y >= self.h {
            ' '
        } else {
            self.tiles[(y * self.w + x) as usize]
        }
    }
    pub fn set(&mut self, x: i32, y: i32, ch: char) {
        if x >= 0 && y >= 0 && x < self.w && y < self.h {
            self.tiles[(y * self.w + x) as usize] = ch;
        }
    }
    pub fn inside(&self, x: i32, y: i32) -> bool {
        x >= 0 && y >= 0 && x < self.w && y < self.h
    }
    /// Where the things with symbol `sym` are.
    pub fn find(&self, sym: char) -> Option<(i32, i32)> {
        self.ents.iter().find(|e| e.sym == sym).map(|e| (e.x, e.y))
    }
    /// A place named in a script or a warp: a symbol, or "x,y".
    pub fn spot(&self, to: &str) -> Option<(i32, i32)> {
        if let Some((x, y)) = to.split_once(',') {
            return Some((x.trim().parse().ok()?, y.trim().parse().ok()?));
        }
        let mut cs = to.chars();
        match (cs.next(), cs.next()) {
            (Some(c), None) => self.find(c),
            _ => None,
        }
    }
    pub fn zone(&self, x: i32, y: i32) -> char {
        if self.zones.is_empty() {
            return ' ';
        }
        let pw = (self.w / PAGE_W).max(1);
        let (px, py) = ((x / PAGE_W).clamp(0, pw - 1), (y / PAGE_H).max(0));
        self.zones.get((py * pw + px) as usize).copied().unwrap_or(' ')
    }
}

/// A small generator of numbers, the same on every machine.
#[derive(Clone)]
pub struct Rng(pub u64);

impl Rng {
    pub fn new(seed: u64) -> Rng {
        Rng(seed.wrapping_mul(0x9E37_79B9_7F4A_7C15) ^ 0xD1B5_4A32_D192_ED03)
    }
    pub fn next(&mut self) -> u32 {
        self.0 ^= self.0 << 13;
        self.0 ^= self.0 >> 7;
        self.0 ^= self.0 << 17;
        (self.0 >> 16) as u32
    }
    /// 0..n
    pub fn below(&mut self, n: i32) -> i32 {
        if n <= 0 {
            0
        } else {
            (self.next() % n as u32) as i32
        }
    }
    pub fn range(&mut self, lo: i32, hi: i32) -> i32 {
        lo + self.below(hi - lo + 1)
    }
    pub fn chance(&mut self, percent: i32) -> bool {
        self.below(100) < percent
    }
}

fn hash2(x: i32, y: i32, seed: u32) -> u32 {
    let mut h = (x as u32).wrapping_mul(0x85EB_CA6B) ^ (y as u32).wrapping_mul(0xC2B2_AE35) ^ seed.wrapping_mul(0x27D4_EB2F);
    h ^= h >> 15;
    h = h.wrapping_mul(0x2C1B_3C6D);
    h ^= h >> 12;
    h = h.wrapping_mul(0x297A_2D39);
    h ^ (h >> 15)
}

/// Smooth noise in 0..1 with features about `cell` tiles wide.
fn noise(x: i32, y: i32, cell: i32, seed: u32) -> f32 {
    let (gx, gy) = (x.div_euclid(cell), y.div_euclid(cell));
    let (fx, fy) = (x.rem_euclid(cell) as f32 / cell as f32, y.rem_euclid(cell) as f32 / cell as f32);
    let v = |ix: i32, iy: i32| (hash2(ix, iy, seed) & 0xffff) as f32 / 65535.0;
    let s = |t: f32| t * t * (3.0 - 2.0 * t);
    let (sx, sy) = (s(fx), s(fy));
    let top = v(gx, gy) * (1.0 - sx) + v(gx + 1, gy) * sx;
    let bot = v(gx, gy + 1) * (1.0 - sx) + v(gx + 1, gy + 1) * sx;
    top * (1.0 - sy) + bot * sy
}

/// A drawn map: the grid's letters and digits become things, standing on the floor.
pub fn from_def(def: &MapDef) -> Map {
    let h = def.grid.len() as i32;
    let w = def.grid.first().map_or(0, |r| r.len()) as i32;
    let mut m = Map {
        id: def.id.clone(),
        name: def.name.clone(),
        theme: def.theme.clone(),
        kind: def.kind.clone(),
        verso: def.verso,
        dark: def.dark,
        enc: def.enc.clone(),
        level: def.level,
        world: def.world.clone(),
        enter: def.enter.clone(),
        w,
        h,
        tiles: Vec::with_capacity((w * h) as usize),
        ..Default::default()
    };
    let mut counts = std::collections::HashMap::new();
    for (y, row) in def.grid.iter().enumerate() {
        for (x, &ch) in row.iter().enumerate() {
            if ch.is_ascii_uppercase() || ch.is_ascii_digit() {
                // (Several may share a place, each at its time.)
                let mut here = def.ents.iter().filter(|e| e.sym == ch).peekable();
                m.tiles.push(here.peek().and_then(|e| e.under).unwrap_or(def.floor));
                if here.peek().is_some() {
                    let nth = counts.entry(ch).or_insert(0usize);
                    m.ents.extend(here.map(|e| Ent { sym: ch, x: x as i32, y: y as i32, kind: e.kind.clone(), cond: e.cond.clone(), nth: *nth }));
                    *nth += 1;
                }
            } else {
                m.tiles.push(ch);
            }
        }
    }
    for (sym, x, y) in &def.more {
        if let Some(e) = def.ents.iter().find(|e| e.sym == *sym) {
            m.ents.push(Ent { sym: *sym, x: *x, y: *y, kind: e.kind.clone(), cond: e.cond.clone(), nth: 0 });
        }
    }
    m
}

/// The map of this name: drawn, a floor of a dungeon (`<dungeon>_<n>`), or a world.
/// The symbol of the i-th secret: none that a map can have.
pub fn secret_sym(i: usize) -> char {
    char::from_u32(0xE000 + i as u32).unwrap_or('?')
}

pub fn build(db: &Db, id: &str) -> Option<Map> {
    if let Some(def) = db.maps.get(id) {
        let mut m = from_def(def);
        for (i, s) in db.secrets.values().enumerate().filter(|(_, s)| s.map == id) {
            m.ents.push(Ent { sym: secret_sym(i), x: s.at.0, y: s.at.1, kind: EntKind::Secret(s.id.clone()), cond: s.cond.clone(), nth: 0 });
        }
        return Some(m);
    }
    if let Some(w) = db.worlds.get(id) {
        return Some(world(db, w));
    }
    let (name, n) = id.rsplit_once('_')?;
    let n: i32 = n.parse().ok()?;
    let d = db.dungeons.get(name)?;
    (n >= 1 && n <= d.floors).then(|| dungeon(d, n))
}

/// Does a map of this name exist?
pub fn exists(db: &Db, id: &str) -> bool {
    db.maps.contains_key(id)
        || db.worlds.contains_key(id)
        || id.rsplit_once('_').is_some_and(|(name, n)| db.dungeons.get(name).is_some_and(|d| n.parse::<i32>().is_ok_and(|n| n >= 1 && n <= d.floors)))
}

// ---------------------------------------------------------------- dungeons

fn flood(m: &Map, from: (i32, i32)) -> Vec<i32> {
    let mut dist = vec![-1; (m.w * m.h) as usize];
    let mut q = std::collections::VecDeque::new();
    dist[(from.1 * m.w + from.0) as usize] = 0;
    q.push_back(from);
    while let Some((x, y)) = q.pop_front() {
        let d = dist[(y * m.w + x) as usize];
        for (dx, dy) in [(1, 0), (-1, 0), (0, 1), (0, -1)] {
            let (nx, ny) = (x + dx, y + dy);
            if m.inside(nx, ny) && walkable(m.tile(nx, ny)) && dist[(ny * m.w + nx) as usize] < 0 {
                dist[(ny * m.w + nx) as usize] = d + 1;
                q.push_back((nx, ny));
            }
        }
    }
    dist
}

#[derive(Clone, Copy)]
struct Room {
    x: i32,
    y: i32,
    w: i32,
    h: i32,
}

impl Room {
    fn centre(&self) -> (i32, i32) {
        (self.x + self.w / 2, self.y + self.h / 2)
    }
}

fn carve_rooms(m: &mut Map, rng: &mut Rng) -> Vec<Room> {
    let mut rooms: Vec<Room> = Vec::new();
    let want = (m.w * m.h / 110).max(4);
    for _ in 0..want * 30 {
        if rooms.len() as i32 >= want {
            break;
        }
        let (w, h) = (rng.range(4, 9), rng.range(3, 6));
        let (x, y) = (rng.range(2, m.w - w - 2), rng.range(2, m.h - h - 2));
        if rooms.iter().any(|r| x < r.x + r.w + 2 && r.x < x + w + 2 && y < r.y + r.h + 2 && r.y < y + h + 2) {
            continue;
        }
        for yy in y..y + h {
            for xx in x..x + w {
                m.set(xx, yy, '.');
            }
        }
        rooms.push(Room { x, y, w, h });
    }
    // Join each room to the nearest one already joined, then add a few ways round.
    let mut joined = vec![0usize];
    let mut pairs = Vec::new();
    while joined.len() < rooms.len() {
        let mut best: Option<(i32, usize, usize)> = None;
        for &a in &joined {
            for b in 0..rooms.len() {
                if joined.contains(&b) {
                    continue;
                }
                let (ca, cb) = (rooms[a].centre(), rooms[b].centre());
                let d = (ca.0 - cb.0).abs() + (ca.1 - cb.1).abs();
                if best.is_none_or(|(bd, _, _)| d < bd) {
                    best = Some((d, a, b));
                }
            }
        }
        let Some((_, a, b)) = best else { break };
        joined.push(b);
        pairs.push((a, b));
    }
    for _ in 0..rooms.len() / 3 {
        let (a, b) = (rng.below(rooms.len() as i32) as usize, rng.below(rooms.len() as i32) as usize);
        if a != b {
            pairs.push((a, b));
        }
    }
    for (a, b) in pairs {
        let ((ax, ay), (bx, by)) = (rooms[a].centre(), rooms[b].centre());
        let across_first = rng.chance(50);
        let (mut x, mut y) = (ax, ay);
        let step = |x: &mut i32, y: &mut i32, tx: i32, ty: i32, across: bool, m: &mut Map| {
            if across {
                while *x != tx {
                    *x += (tx - *x).signum();
                    m.set(*x, *y, '.');
                }
            } else {
                while *y != ty {
                    *y += (ty - *y).signum();
                    m.set(*x, *y, '.');
                }
            }
        };
        step(&mut x, &mut y, bx, by, across_first, m);
        step(&mut x, &mut y, bx, by, !across_first, m);
    }
    rooms
}

fn carve_cave(m: &mut Map, rng: &mut Rng) {
    let (w, h) = (m.w, m.h);
    let mut open: Vec<bool> = (0..w * h)
        .map(|i| {
            let (x, y) = (i % w, i / w);
            x > 1 && y > 1 && x < w - 2 && y < h - 2 && rng.chance(56)
        })
        .collect();
    for _ in 0..4 {
        let old = open.clone();
        for y in 1..h - 1 {
            for x in 1..w - 1 {
                let n = (-1..=1).flat_map(|dy| (-1..=1).map(move |dx| (dx, dy))).filter(|&(dx, dy)| old[((y + dy) * w + x + dx) as usize]).count();
                open[(y * w + x) as usize] = n >= 5 && x > 1 && y > 1 && x < w - 2 && y < h - 2;
            }
        }
    }
    for (i, o) in open.iter().enumerate() {
        if *o {
            m.tiles[i] = if rng.chance(8) { ',' } else { '.' };
        }
    }
    join_regions(m, rng);
}

/// Dig straight tunnels until every open tile can be reached from every other.
fn join_regions(m: &mut Map, _rng: &mut Rng) {
    loop {
        let Some(start) = (0..m.w * m.h).find(|&i| walkable(m.tiles[i as usize])) else { return };
        let dist = flood(m, (start % m.w, start / m.w));
        let Some(lost) = (0..m.w * m.h).find(|&i| walkable(m.tiles[i as usize]) && dist[i as usize] < 0) else { return };
        // The reached tile nearest to the lost one.
        let (lx, ly) = (lost % m.w, lost / m.w);
        let mut best = (i32::MAX, 0, 0);
        for i in 0..m.w * m.h {
            if dist[i as usize] >= 0 {
                let (x, y) = (i % m.w, i / m.w);
                let d = (x - lx).abs() + (y - ly).abs();
                if d < best.0 {
                    best = (d, x, y);
                }
            }
        }
        let (mut x, mut y) = (lx, ly);
        while x != best.1 {
            x += (best.1 - x).signum();
            m.set(x, y, '.');
        }
        while y != best.2 {
            y += (best.2 - y).signum();
            m.set(x, y, '.');
        }
    }
}

fn carve_maze(m: &mut Map, rng: &mut Rng) {
    // Cells three tiles apart, corridors two wide.
    let (cw, ch) = ((m.w - 3) / 3, (m.h - 3) / 3);
    let mut seen = vec![false; (cw * ch) as usize];
    let mut stack = vec![(0, 0)];
    seen[0] = true;
    let open = |m: &mut Map, cx: i32, cy: i32| {
        for dy in 0..2 {
            for dx in 0..2 {
                m.set(2 + cx * 3 + dx, 2 + cy * 3 + dy, '.');
            }
        }
    };
    open(m, 0, 0);
    while let Some(&(cx, cy)) = stack.last() {
        let mut dirs = [(1, 0), (-1, 0), (0, 1), (0, -1)];
        for i in (1..4).rev() {
            dirs.swap(i, rng.below(i as i32 + 1) as usize);
        }
        let next = dirs.iter().map(|(dx, dy)| (cx + dx, cy + dy)).find(|&(nx, ny)| nx >= 0 && ny >= 0 && nx < cw && ny < ch && !seen[(ny * cw + nx) as usize]);
        match next {
            Some((nx, ny)) => {
                seen[(ny * cw + nx) as usize] = true;
                open(m, nx, ny);
                // The wall between.
                let (bx, by) = (2 + cx * 3 + (nx - cx).max(0) * 2 + (nx - cx).min(0), 2 + cy * 3 + (ny - cy).max(0) * 2 + (ny - cy).min(0));
                for d in 0..2 {
                    if nx != cx {
                        m.set(bx, by + d, '.');
                    } else {
                        m.set(bx + d, by, '.');
                    }
                }
                stack.push((nx, ny));
            }
            None => {
                stack.pop();
            }
        }
    }
    // A few walls knocked through, so that it is not one long road.
    for _ in 0..(cw * ch / 6) {
        let (x, y) = (rng.range(3, m.w - 4), rng.range(3, m.h - 4));
        if m.tile(x, y) == '#' && ((walkable(m.tile(x - 1, y)) && walkable(m.tile(x + 1, y))) || (walkable(m.tile(x, y - 1)) && walkable(m.tile(x, y + 1)))) {
            m.set(x, y, '.');
        }
    }
}

fn carve_grove(m: &mut Map, rng: &mut Rng, seed: u32) {
    for y in 1..m.h - 1 {
        for x in 1..m.w - 1 {
            let n = noise(x, y, 5, seed) * 0.7 + noise(x, y, 2, seed ^ 77) * 0.3;
            let ch = if n > 0.62 {
                if hash2(x, y, seed) % 5 == 0 { 'o' } else { 't' }
            } else if n < 0.22 {
                '~'
            } else if n < 0.3 {
                '-'
            } else if rng.chance(12) {
                '"'
            } else if rng.chance(6) {
                ','
            } else {
                '.'
            };
            m.set(x, y, ch);
        }
    }
    join_regions(m, rng);
}

/// Floor `n` (from 1) of a dungeon.
pub fn dungeon(d: &DungeonDef, n: i32) -> Map {
    let mut m = grown(d, n);
    for &(_, x, y, c) in d.tiles.iter().filter(|t| t.0 == n) {
        m.set(x, y, c);
    }
    for (_, x, y, e) in d.more.iter().filter(|t| t.0 == n) {
        if let Some(c) = e.under {
            m.set(*x, *y, c);
        }
        m.ents.push(Ent { sym: e.sym, x: *x, y: *y, kind: e.kind.clone(), cond: e.cond.clone(), nth: 0 });
    }
    m
}

fn grown(d: &DungeonDef, n: i32) -> Map {
    let (w, h) = (d.size.0.clamp(1, 6) * PAGE_W, d.size.1.clamp(1, 6) * PAGE_H);
    let seed = d.seed.wrapping_mul(7919).wrapping_add(n as u32 * 104_729);
    let mut rng = Rng::new(seed as u64);
    let outside = d.gen == "grove";
    let mut m = Map {
        id: format!("{}_{n}", d.id),
        name: if d.floors > 1 { format!("{}, {}", d.name, ordinal(n)) } else { d.name.clone() },
        theme: d.theme.clone(),
        kind: "dungeon".into(),
        verso: d.verso,
        dark: d.dark,
        enc: d.enc.clone(),
        level: d.level + (n - 1) / 2,
        world: None,
        enter: None,
        w,
        h,
        tiles: vec![if outside { 't' } else { '#' }; (w * h) as usize],
        ..Default::default()
    };
    let rooms = match d.gen.as_str() {
        "cave" => {
            carve_cave(&mut m, &mut rng);
            Vec::new()
        }
        "maze" => {
            carve_maze(&mut m, &mut rng);
            Vec::new()
        }
        "grove" => {
            carve_grove(&mut m, &mut rng, seed);
            Vec::new()
        }
        _ => carve_rooms(&mut m, &mut rng),
    };
    // The way in: an open tile near a corner, a different corner on each floor.
    let corner = [(2, 2), (w - 3, h - 3), (w - 3, 2), (2, h - 3)][((n + d.seed as i32) % 4) as usize];
    let open: Vec<(i32, i32)> = (0..w * h).map(|i| (i % w, i / w)).filter(|&(x, y)| m.tile(x, y) == '.').collect();
    let entry = match rooms.iter().min_by_key(|r| (r.centre().0 - corner.0).abs() + (r.centre().1 - corner.1).abs()) {
        Some(r) => r.centre(),
        None => open.iter().copied().min_by_key(|&(x, y)| (x - corner.0).abs() + (y - corner.1).abs()).unwrap_or((2, 2)),
    };
    m.set(entry.0, entry.1, '.');
    let dist = flood(&m, entry);
    // The farthest open tile that keeps away from what is placed already, and where a
    // thing can stand without shutting anything off (`walls`: what stands already).
    let far = |m: &Map, dist: &[i32], taken: &[(i32, i32)], walls: &[(i32, i32)]| -> (i32, i32) {
        let mut cands: Vec<(i32, (i32, i32))> = Vec::new();
        for &(x, y) in &open {
            let dd = dist[(y * m.w + x) as usize];
            let near = taken.iter().map(|&(tx, ty)| (tx - x).abs() + (ty - y).abs()).min().unwrap_or(99);
            if dd > 0 && near > 1 && m.tile(x, y) == '.' {
                cands.push((dd.min(near * 3), (x, y)));
            }
        }
        cands.sort_by(|a, b| b.0.cmp(&a.0));
        let total = (0..m.w * m.h).filter(|&i| walkable(m.tiles[i as usize])).count();
        for (_, at) in cands.into_iter().take(60) {
            let mut t = m.clone();
            for &(wx, wy) in walls.iter().chain([&at]) {
                t.set(wx, wy, '#');
            }
            let seen = reach(&t, entry, false).iter().filter(|s| **s).count();
            if seen == total - walls.len() - 1 {
                return at;
            }
        }
        entry
    };
    let mut taken = vec![entry];
    // The end: the far room's centre, or the farthest tile.
    let end = match rooms.iter().max_by_key(|r| dist[(r.centre().1 * w + r.centre().0) as usize]) {
        Some(r) => r.centre(),
        None => far(&m, &dist, &taken, &[]),
    };
    let end_room = rooms.iter().find(|r| r.centre() == end).copied();
    taken.push(end);
    let up = if n > 1 {
        EntKind::Warp { map: format!("{}_{}", d.id, n - 1), to: ">".into() }
    } else if let Some((map, to)) = &d.up {
        EntKind::Warp { map: map.clone(), to: to.clone() }
    } else {
        EntKind::Warp { map: "@world".into(), to: d.world.clone().unwrap_or_default() }
    };
    m.set(entry.0, entry.1, if outside { ':' } else { '<' });
    m.ents.push(Ent { sym: '<', x: entry.0, y: entry.1, kind: up, cond: None, nth: 0 });
    let last = n == d.floors;
    let mut things: Vec<&EntDef> = d.ents.iter().filter(|(f, _)| *f == n).map(|(_, e)| e).collect();
    let down = if !last {
        Some(EntKind::Warp { map: format!("{}_{}", d.id, n + 1), to: "<".into() })
    } else {
        d.down.as_ref().map(|(map, to)| EntKind::Warp { map: map.clone(), to: to.clone() })
    };
    // What guards the end: the first trigger or npc of the floor, if the floor has one.
    let guard = things.iter().position(|e| matches!(e.kind, EntKind::Trigger { .. } | EntKind::Npc(_)));
    let place = |m: &mut Map, e: &EntDef, at: (i32, i32)| {
        let nth = m.ents.iter().filter(|x| x.sym == e.sym).count();
        m.ents.push(Ent { sym: e.sym, x: at.0, y: at.1, kind: e.kind.clone(), cond: e.cond.clone(), nth });
    };
    let mut end_free = true;
    if let Some(kind) = down {
        m.set(end.0, end.1, if outside { ':' } else { '>' });
        m.ents.push(Ent { sym: '>', x: end.0, y: end.1, kind, cond: None, nth: 0 });
        end_free = false;
    }
    if let Some(gi) = guard {
        let g = things.remove(gi);
        match (&g.kind, end_room) {
            (EntKind::Trigger { .. }, Some(r)) => {
                // On every way into the end room.
                let mut doors = Vec::new();
                for x in r.x - 1..=r.x + r.w {
                    for y in r.y - 1..=r.y + r.h {
                        let edge = x == r.x - 1 || x == r.x + r.w || y == r.y - 1 || y == r.y + r.h;
                        if edge && walkable(m.tile(x, y)) {
                            doors.push((x, y));
                        }
                    }
                }
                for at in doors {
                    place(&mut m, g, at);
                }
            }
            (EntKind::Trigger { .. }, None) => {
                // No room to guard the doors of: a ring round the end that cannot be
                // stepped over (every tile two steps from it, and those nearer).
                let from_end = flood(&m, end);
                let ring: Vec<(i32, i32)> = open.iter().copied().filter(|&(x, y)| (x, y) != end && (1..=2).contains(&from_end[(y * w + x) as usize]) && walkable(m.tile(x, y))).collect();
                for at in ring {
                    place(&mut m, g, at);
                }
                if end_free {
                    place(&mut m, g, end);
                }
            }
            _ => {
                let at = if end_free {
                    end
                } else {
                    // Beside the way on.
                    [(1, 0), (-1, 0), (0, 1), (0, -1)].iter().map(|(dx, dy)| (end.0 + dx, end.1 + dy)).find(|&(x, y)| m.tile(x, y) == '.').unwrap_or(end)
                };
                place(&mut m, g, at);
                taken.push(at);
            }
        }
    }
    let stands = |k: &EntKind| matches!(k, EntKind::Npc(_) | EntKind::Chest { .. } | EntKind::Sign(_));
    let mut walls: Vec<(i32, i32)> = m.ents.iter().filter(|e| stands(&e.kind)).map(|e| (e.x, e.y)).collect();
    for e in things {
        let at = far(&m, &dist, &taken, &walls);
        if at == entry {
            // Nowhere it could stand: better left out than in the way.
            continue;
        }
        taken.push(at);
        if stands(&e.kind) {
            walls.push(at);
        }
        place(&mut m, e, at);
    }
    // Things lying about in rooms: never in a doorway, never where something stands.
    if !rooms.is_empty() {
        for r in &rooms {
            for (x, y) in [(r.x, r.y), (r.x + r.w - 1, r.y), (r.x, r.y + r.h - 1), (r.x + r.w - 1, r.y + r.h - 1)] {
                // A corner that a corridor comes in at is a way through, not a corner.
                let outside_open = [(1, 0), (-1, 0), (0, 1), (0, -1)].iter().any(|(dx, dy)| {
                    let (nx, ny) = (x + dx, y + dy);
                    let in_room = nx >= r.x && nx < r.x + r.w && ny >= r.y && ny < r.y + r.h;
                    !in_room && walkable(m.tile(nx, ny))
                });
                if !outside_open && rng.chance(30) && m.tile(x, y) == '.' && !taken.contains(&(x, y)) && m.ents.iter().all(|e| (e.x, e.y) != (x, y)) {
                    // A corner blocks nothing if both its inner neighbours stay open.
                    m.set(x, y, ['|', 'u', 'z', 'x'][rng.below(4) as usize]);
                }
            }
        }
    }
    // A scrap of floor that the furniture has cut off is no floor.
    {
        let mut t = m.clone();
        for e in m.ents.iter().filter(|e| matches!(e.kind, EntKind::Npc(_) | EntKind::Chest { .. } | EntKind::Sign(_))) {
            t.set(e.x, e.y, '#');
        }
        let seen = reach(&t, entry, false);
        for i in 0..(w * h) as usize {
            if walkable(t.tiles[i]) && !seen[i] && m.ents.iter().all(|e| (e.y * w + e.x) as usize != i) {
                m.tiles[i] = if outside { 't' } else { '#' };
            }
        }
    }
    if d.wet > 0 {
        for (x, y) in open {
            if m.tile(x, y) == '.' && noise(x, y, 4, seed) * 100.0 < d.wet as f32 {
                m.set(x, y, '-');
            }
        }
    }
    // Walls only where they border the open: the rest is the dark.
    if !outside {
        let old = m.tiles.clone();
        for y in 0..h {
            for x in 0..w {
                if old[(y * w + x) as usize] == '#' {
                    let near = (-1..=1).flat_map(|dy| (-1..=1).map(move |dx| (x + dx, y + dy))).any(|(nx, ny)| nx >= 0 && ny >= 0 && nx < w && ny < h && old[(ny * w + nx) as usize] != '#');
                    if !near {
                        m.set(x, y, ' ');
                    }
                }
            }
        }
    }
    m
}

fn ordinal(n: i32) -> String {
    const W: [&str; 10] = ["first", "second", "third", "fourth", "fifth", "sixth", "seventh", "eighth", "ninth", "tenth"];
    format!("{} floor", W.get(n as usize - 1).copied().unwrap_or("deep"))
}

// ---------------------------------------------------------------- the world

/// The tile of the world at (x, y) for a biome, before roads and places.
fn biome_tile(b: char, x: i32, y: i32, seed: u32) -> char {
    let n = noise(x, y, 6, seed) * 0.6 + noise(x, y, 3, seed ^ 0x51) * 0.4;
    let r = hash2(x, y, seed ^ 0x99) % 100;
    match b {
        '~' => '~',
        'p' | 'c' => match () {
            _ if n > 0.74 => 't',
            _ if n < 0.3 && r < 55 => '"',
            _ if r < 3 => '*',
            _ if r < 5 => 'y',
            _ => '.',
        },
        'f' => match () {
            _ if n > 0.52 && r < 78 => 't',
            _ if r < 14 => '"',
            _ if r < 17 => 'y',
            _ => '.',
        },
        'F' => match () {
            _ if n > 0.4 && r < 88 => 't',
            _ if r < 25 => '"',
            _ => '.',
        },
        'h' => match () {
            _ if n > 0.66 => '^',
            _ if n > 0.52 && r < 60 => 'o',
            _ if r < 10 => '"',
            _ => ',',
        },
        'm' => match () {
            _ if n > 0.26 => '^',
            _ if r < 30 => 'o',
            _ => ',',
        },
        'd' => match () {
            _ if n > 0.8 => 'o',
            _ if r < 3 => 'y',
            _ if n < 0.2 && r < 40 => '+',
            _ => '_',
        },
        's' => match () {
            _ if n > 0.7 => '~',
            _ if n > 0.5 && r < 70 => '-',
            _ if r < 12 => 't',
            _ if r < 22 => '"',
            _ => ',',
        },
        'n' => match () {
            _ if n > 0.68 && r < 80 => 'f',
            _ if n < 0.2 && r < 50 => 'o',
            _ => 'q',
        },
        'b' => match () {
            _ if n > 0.6 && r < 75 => '%',
            _ if r < 2 => 'i',
            _ => 'd',
        },
        'l' => match () {
            _ if n > 0.38 => '~',
            _ if n > 0.3 => '-',
            _ => '.',
        },
        _ => '.',
    }
}

/// What a step costs the road builder.
fn road_cost(ch: char) -> i32 {
    match ch {
        ':' | '=' => 1,
        '.' | ',' | '_' | 'q' | 'd' | '*' | '"' | '+' => 3,
        '-' => 5,
        't' | 'y' | 'o' | 'f' | 'i' => 7,
        '%' => 10,
        '^' => 16,
        '~' => 40,
        _ => 9,
    }
}

fn road(m: &mut Map, a: (i32, i32), b: (i32, i32)) {
    use std::cmp::Reverse;
    use std::collections::BinaryHeap;
    let n = (m.w * m.h) as usize;
    let mut cost = vec![i32::MAX; n];
    let mut from = vec![u32::MAX; n];
    let mut heap = BinaryHeap::new();
    let idx = |x: i32, y: i32| (y * m.w + x) as usize;
    cost[idx(a.0, a.1)] = 0;
    heap.push(Reverse((0i32, a.0, a.1)));
    while let Some(Reverse((_, x, y))) = heap.pop() {
        if (x, y) == b {
            break;
        }
        let c = cost[idx(x, y)];
        for (dx, dy) in [(1, 0), (-1, 0), (0, 1), (0, -1)] {
            let (nx, ny) = (x + dx, y + dy);
            if nx < 1 || ny < 1 || nx >= m.w - 1 || ny >= m.h - 1 {
                continue;
            }
            // A little noise in the cost makes a road wander like one.
            let nc = c + road_cost(m.tile(nx, ny)) + (hash2(nx, ny, 5) % 3) as i32;
            if nc < cost[idx(nx, ny)] {
                cost[idx(nx, ny)] = nc;
                from[idx(nx, ny)] = idx(x, y) as u32;
                let h = (nx - b.0).abs() + (ny - b.1).abs();
                heap.push(Reverse((nc + h, nx, ny)));
            }
        }
    }
    let mut at = idx(b.0, b.1);
    let mut guard = 0;
    while at != idx(a.0, a.1) && from[at] != u32::MAX && guard < 100_000 {
        let ch = m.tiles[at];
        m.tiles[at] = if ch == '~' || ch == '=' { '=' } else { ':' };
        at = from[at] as usize;
        guard += 1;
    }
}

/// Where a place stands on its world, in tiles.
pub fn place_at(p: &crate::db::Place) -> (i32, i32) {
    (p.page.0 * PAGE_W + p.at.0.clamp(1, PAGE_W - 2), p.page.1 * PAGE_H + p.at.1.clamp(1, PAGE_H - 2))
}

pub fn world(db: &Db, def: &WorldDef) -> Map {
    let rows = def.atlas.len() as i32;
    let cols = def.atlas.iter().map(|r| r.len()).max().unwrap_or(0) as i32;
    let (w, h) = (cols * PAGE_W, rows * PAGE_H);
    let biome = |px: i32, py: i32| -> char {
        def.atlas.get(py.clamp(0, rows - 1) as usize).and_then(|r| r.get(px.clamp(0, cols - 1) as usize)).copied().unwrap_or('~')
    };
    let mut m = Map {
        id: def.id.clone(),
        name: def.name.clone(),
        theme: if def.verso { "world_verso".into() } else { "world".into() },
        kind: "world".into(),
        verso: def.verso,
        w,
        h,
        tiles: Vec::with_capacity((w * h) as usize),
        ..Default::default()
    };
    for y in 0..h {
        for x in 0..w {
            // The borders between lands wobble.
            let wx = x + ((noise(x, y, 7, def.seed ^ 11) - 0.5) * 9.0) as i32;
            let wy = y + ((noise(x, y, 7, def.seed ^ 23) - 0.5) * 9.0) as i32;
            let b = biome(wx.div_euclid(PAGE_W), wy.div_euclid(PAGE_H));
            let edge = x == 0 || y == 0 || x == w - 1 || y == h - 1;
            m.tiles.push(if edge { '~' } else { biome_tile(b, x, y, def.seed) });
        }
    }
    for py in 0..rows {
        for px in 0..cols {
            m.zones.push(def.zones.get(py as usize).and_then(|r| r.get(px as usize)).copied().unwrap_or('~'));
        }
    }
    let places: Vec<&crate::db::Place> = db.places.values().filter(|p| p.world == def.id).collect();
    for p in &places {
        let (x, y) = place_at(p);
        for dy in -1..=1 {
            for dx in -1..=1 {
                if !walkable(m.tile(x + dx, y + dy)) {
                    m.set(x + dx, y + dy, '.');
                }
            }
        }
    }
    for p in &places {
        for other in &p.roads {
            if let Some(o) = places.iter().find(|o| &o.id == other) {
                road(&mut m, place_at(p), place_at(o));
            }
        }
    }
    // A place on the mainland that no road names gets a track to the nearest one that has.
    let roaded = |p: &crate::db::Place| !p.roads.is_empty() || places.iter().any(|o| o.roads.contains(&p.id));
    let island = |p: &crate::db::Place| matches!(def.zones.get(p.page.1 as usize).and_then(|r| r.get(p.page.0 as usize)), Some('i' | 'o'));
    for p in places.iter().filter(|p| !roaded(p) && !island(p)) {
        let (x, y) = place_at(p);
        let near = places.iter().filter(|o| roaded(o) && !island(o)).min_by_key(|o| {
            let (ox, oy) = place_at(o);
            (ox - x).abs() + (oy - y).abs()
        });
        if let Some(o) = near {
            road(&mut m, (x, y), place_at(o));
        }
    }
    for p in &places {
        let (x, y) = place_at(p);
        m.set(x, y, ':');
        let sym = match p.icon.as_str() {
            "city" => 'C',
            "village" => 'V',
            "cave" => 'D',
            "ruin" => 'R',
            "tower" => 'T',
            "keep" => 'K',
            "port" => 'P',
            "abbey" => 'A',
            "stone" => 'S',
            "camp" => 'M',
            "forest" => 'F',
            "peak" => 'X',
            _ => 'O',
        };
        m.ents.push(Ent { sym, x, y, kind: EntKind::Warp { map: p.map.clone(), to: p.entry.clone() }, cond: p.cond.clone(), nth: m.ents.len() });
    }
    m
}

/// The ways on foot from one place, looked for step by step as they are asked for: one who
/// taps a thing in a wall has up to four tiles to go to, and none may be reached.
pub struct Ways<'a> {
    map: &'a Map,
    /// Where one cannot stand.
    block: &'a dyn Fn(i32, i32) -> bool,
    from: (i32, i32),
    /// By which of the four steps each tile was come to first (0: not yet, 5: from here).
    by: Vec<u8>,
    /// The tiles in the order they were found in, and how many were known when each was.
    found: Vec<((i32, i32), u32)>,
    next: usize,
}

const STEPS: [(i32, i32); 4] = [(0, 1), (1, 0), (-1, 0), (0, -1)];

impl<'a> Ways<'a> {
    pub fn new(map: &'a Map, from: (i32, i32), block: &'a dyn Fn(i32, i32) -> bool) -> Ways<'a> {
        let mut w = Ways { map, block, from, by: vec![0; (map.w * map.h) as usize], found: vec![(from, 0)], next: 0 };
        if map.inside(from.0, from.1) {
            w.by[(from.1 * map.w + from.0) as usize] = 5;
        }
        w
    }

    /// The shortest way to `b` (which may itself be blocked if it is the first asked for),
    /// without the start, as steps; at most `limit` tiles are looked at.
    pub fn to(&mut self, b: (i32, i32), limit: usize) -> Option<Vec<(i32, i32)>> {
        if self.from == b {
            return Some(Vec::new());
        }
        if !self.map.inside(b.0, b.1) {
            return None;
        }
        let at = |p: (i32, i32)| (p.1 * self.map.w + p.0) as usize;
        while self.by[at(b)] == 0 {
            // (With more leave to look, the search goes on from here another time.)
            if self.next >= self.found.len() || self.found.len() > limit {
                return None;
            }
            let (x, y) = self.found[self.next].0;
            self.next += 1;
            let known = self.found.len() as u32;
            for (k, (dx, dy)) in STEPS.into_iter().enumerate() {
                let n = (x + dx, y + dy);
                if self.map.inside(n.0, n.1) && self.by[at(n)] == 0 && (n == b || !(self.block)(n.0, n.1)) {
                    self.by[at(n)] = k as u8 + 1;
                    self.found.push((n, known));
                }
            }
        }
        // It may have been found while more was looked at than is allowed now.
        if self.found.len() > limit && self.found.iter().find(|f| f.0 == b).is_some_and(|f| f.1 as usize > limit) {
            return None;
        }
        let mut out = vec![b];
        loop {
            let p = out[out.len() - 1];
            let (dx, dy) = STEPS[self.by[at(p)] as usize - 1];
            let back = (p.0 - dx, p.1 - dy);
            if back == self.from {
                break;
            }
            out.push(back);
        }
        out.reverse();
        Some(out)
    }
}

/// The shortest way on foot from `a` to `b`, without `a`, as steps; `block` says where
/// one cannot stand. At most `limit` tiles are looked at.
pub fn path(m: &Map, a: (i32, i32), b: (i32, i32), block: &dyn Fn(i32, i32) -> bool, limit: usize) -> Option<Vec<(i32, i32)>> {
    Ways::new(m, a, block).to(b, limit)
}

/// Every tile that can be walked to from `from` (the checker).
pub fn reach(m: &Map, from: (i32, i32), sail: bool) -> Vec<bool> {
    let mut seen = vec![false; (m.w * m.h) as usize];
    let ok = |ch: char| walkable(ch) || (sail && ch == '~');
    let mut q = std::collections::VecDeque::new();
    if m.inside(from.0, from.1) {
        seen[(from.1 * m.w + from.0) as usize] = true;
        q.push_back(from);
    }
    while let Some((x, y)) = q.pop_front() {
        for (dx, dy) in [(1, 0), (-1, 0), (0, 1), (0, -1)] {
            let (nx, ny) = (x + dx, y + dy);
            if m.inside(nx, ny) && !seen[(ny * m.w + nx) as usize] && ok(m.tile(nx, ny)) {
                seen[(ny * m.w + nx) as usize] = true;
                q.push_back((nx, ny));
            }
        }
    }
    seen
}

#[cfg(test)]
mod tests {
    use super::*;
    use crate::db::parse_ent;

    /// Whatever the seed, every floor can be crossed and everything on it reached.
    #[test]
    fn every_dungeon_can_be_walked() {
        let mut bad = Vec::new();
        for gen in ["rooms", "cave", "maze", "grove"] {
            for seed in 1..=120u32 {
                let d = DungeonDef {
                    id: "t".into(),
                    name: "T".into(),
                    theme: "cave".into(),
                    gen: gen.into(),
                    floors: 2,
                    size: (2 + (seed % 2) as i32, 2),
                    level: 1,
                    seed,
                    world: Some("x".into()),
                    ents: vec![
                        (1, parse_ent('a', "chest tincture").unwrap()),
                        (1, parse_ent('b', "chest salve").unwrap()),
                        (1, parse_ent('c', "rub x").unwrap()),
                        (2, parse_ent('d', "npc boss").unwrap()),
                        (2, parse_ent('e', "chest salve").unwrap()),
                        (2, parse_ent('f', "sign \"x\"").unwrap()),
                    ],
                    ..Default::default()
                };
                for n in 1..=2 {
                    let mut m = dungeon(&d, n);
                    // What stands in the way stands in the way.
                    let solid: Vec<(i32, i32)> = m.ents.iter().filter(|e| matches!(e.kind, EntKind::Npc(_) | EntKind::Chest { .. } | EntKind::Sign(_))).map(|e| (e.x, e.y)).collect();
                    for &(x, y) in &solid {
                        m.set(x, y, '#');
                    }
                    let start = m.find('<').unwrap();
                    let seen = reach(&m, start, false);
                    let open = (0..m.w * m.h).filter(|&i| walkable(m.tiles[i as usize])).count();
                    let got = seen.iter().filter(|s| **s).count();
                    let near = |x: i32, y: i32| [(1, 0), (-1, 0), (0, 1), (0, -1)].iter().any(|(dx, dy)| m.inside(x + dx, y + dy) && seen[((y + dy) * m.w + x + dx) as usize]);
                    if got != open || solid.iter().any(|&(x, y)| !near(x, y)) || m.ents.len() < 3 {
                        bad.push(format!("{gen} seed {seed} floor {n}: {got} of {open} open tiles reached"));
                    }
                }
            }
        }
        assert!(bad.is_empty(), "{} floors cannot be walked:\n{}", bad.len(), bad[..bad.len().min(12)].join("\n"));
    }
}
