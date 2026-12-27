class M:
    def __init__(s, id, w, h, fill='.', **props):
        s.id, s.w, s.h = id, w, h
        s.g = [[fill] * w for _ in range(h)]
        s.props = props
        s.ents = {}
    def put(s, x, y, ch): s.g[y][x] = ch
    def get(s, x, y): return s.g[y][x]
    def rect(s, x0, y0, x1, y1, ch):
        for y in range(y0, y1 + 1):
            for x in range(x0, x1 + 1): s.g[y][x] = ch
    def hline(s, x0, x1, y, ch): s.rect(x0, y, x1, y, ch)
    def vline(s, x, y0, y1, ch): s.rect(x, y0, x, y1, ch)
    def border(s, ch):
        s.hline(0, s.w - 1, 0, ch); s.hline(0, s.w - 1, s.h - 1, ch)
        s.vline(0, 0, s.h - 1, ch); s.vline(s.w - 1, 0, s.h - 1, ch)
    def house(s, x, y, w, rh, ddx, sym, line):
        s.rect(x, y, x + w - 1, y + rh - 1, 'r')
        for i in range(w):
            s.g[y + rh][x + i] = 'v' if (i % 2 == 1 and i != ddx and 0 < i < w - 1) else '#'
        s.g[y + rh][x + ddx] = sym
        s.ents[sym] = line
    def ent(s, sym, x, y, line, on=None):
        c = s.g[y][x]
        assert c in '.:,_*"=' or (on and c in on), (s.id, sym, x, y, c)
        if c != '.' and ' on ' not in line and line.split()[0] in ('warp', 'trigger', 'mark', 'thin'):
            # keep the tile under ways and triggers
            parts = line.split(' if ', 1)
            line = parts[0] + ' on ' + c + (' if ' + parts[1] if len(parts) > 1 else '')
        s.g[y][x] = sym
        s.ents[sym] = line
    def out(s):
        o = [f'[map {s.id}]']
        for k, v in s.props.items(): o.append(f'{k} = {v}')
        for k, v in s.ents.items(): o.append(f'{k} = {v}')
        o.append('grid:')
        o += [''.join(r) for r in s.g]
        return '\n'.join(o) + '\n'

def room(id, rows, ents, **props):
    """A small hand-drawn room, set in the middle of a 17x15 page."""
    rows = [r for r in rows.strip('\n').split('\n')]
    w = max(len(r) for r in rows)
    assert all(len(r) == w for r in rows), (id, [len(r) for r in rows])
    assert w <= 17 and len(rows) <= 15, id
    left = (17 - w) // 2; top = (15 - len(rows)) // 2
    g = [' ' * 17] * top + [' ' * left + r + ' ' * (17 - w - left) for r in rows] + [' ' * 17] * (15 - len(rows) - top)
    o = [f'[map {id}]']
    for k, v in props.items(): o.append(f'{k} = {v}')
    for k, v in ents.items(): o.append(f'{k} = {v}')
    o.append('grid:'); o += g
    used = set(c for r in rows for c in r if c.isupper() or c.isdigit())
    assert used == set(ents), (id, used ^ set(ents))
    return '\n'.join(o) + '\n'
