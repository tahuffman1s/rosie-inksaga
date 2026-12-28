# Art guide

All art is **text**: sprites in `data/sprites/*.spr`, one character a pixel.

```text
@ tile.village.ground 16 16
ddddeddddddddedd
...                 16 rows of 16 characters
```

- `@ name width height`, then exactly `height` rows of exactly `width` characters.
- `0`..`9`, `a`..`f`: sixteen greys, `0` black, `f` white. `.`: see-through.
- Lines starting with `;` are comments. Blank lines are ignored.
- Names are lowercase with dots. A name may exist once in all files.

Look at what you draw. Always:

```
python3 tools/sheet.py /tmp/x.png --scale 6 data/sprites/yourfile.spr      # then Read the PNG
python3 tools/sheet.py /tmp/x.png --match mon.quill data/sprites/*.spr
```

The tool also reports wrong row widths and bad characters. Fix every one.

You may write sprites by hand or generate them with a Python script kept in
`tools/art/` (PIL is installed; draw ellipses, polygons, noise; mirror halves;
then write `.spr`). A generator that draws shapes and outlines usually looks
better than hand-typed rows at 32x32 and above. Either way **look at the sheet
and iterate** until a stranger could say what each thing is.

## The panel

The game runs on a 9.7" e-ink panel, 825x1200, 150 dpi, sixteen greys. Sprites
are drawn at whole-number scales (tiles and people x3, monsters x4, faces x4), so
every pixel is a crisp square. The panel shows everything in pure black and
white, greys as a dot pattern (`inkshot`'s `dots` writes that picture). Therefore:

1. **Outline everything that matters in black (`0`-`2`).** People, monsters,
   objects, doors. A shape must read in pure black and white.
2. **Contrast over subtlety.** Neighbouring areas differ by at least 3 grey steps.
   Use about 5-7 greys per sprite, not all 16.
3. **Light backgrounds.** Ground tiles live in `b`..`f` with sparse darker
   texture, so that dark-outlined people stand out on them. Walls and trees are
   mid to dark. Water is mid grey (`7`-`a`) with white wave lines.
4. **Light from the top left.** Highlights top/left, shadow bottom/right.
5. **No dithering by hand inside small shapes**; flat fills and a few texture
   pixels. Checker patterns are for large areas only (grass, water, roofs).
6. Tiles must **tile**: ground, water, wall and roof repeat seamlessly.
7. Style: 16-bit console RPG of the mid-1990s (think of the SNES era's
   top-down towns and side-view battles), big heads, clear silhouettes, charm.
   Do not copy any existing game's sprites or characters.

## Kinds and sizes

| Kind | Name | Size | Notes |
|---|---|---|---|
| Map tile | `tile.<theme>.<what>` | 16x16 | ground-like tiles are opaque; objects are see-through around the object (they are drawn over the theme's ground) |
| Wall top | `tile.<theme>.wall.top` | 16x16 | optional: used for a wall tile that has the same wall below it (the roof of the wall); the plain name is the front face |
| Person on the map | `char.<id>.d` `.u` `.l` | 16x16 | facing down, up, left (right is mirrored). `tools/art/chars.py` makes `.u` and `.l` from the recipe of `.d`; animals may have only `.d`. See-through background. Fill the tile: head about 8 px, body 7 |
| Portrait | `face.<id>` | 32x32 | head and shoulders, opaque light background (`e`), black frame not needed. Its moving frames are `.blink` and `.talk`, made by `tools/art/crowd.py` |
| Monster | `mon.<id>` | 32x32, 48x48 or 64x64 | front view, see below. See-through background |
| Icon | `icon.<name>` | 16x16 | see-through background, black outline |
| Battle scene | `scene.<name>` | 136x100 | opaque; the horizon at row 52, light and calm in the middle; `tools/art/scenes.py` |
| Effect | `fx.<name>` | 32x32 | see-through background |

**Tiles have four sides.** Draw a tile once, as seen from the front; `src/game/turn.rs`
makes the other three, and `Game::way` chooses: furniture faces away from its wall, boards
lie across the way one walks, stairs lead to where one steps off. A roof may have a
`.slope` sprite: the surface only, running down the slope, without ridge or eaves (these
are added where the roof ends). Do not draw edges into anything that repeats.

**Monsters face the viewer** (front or three-quarter view, like the enemy side of a
classic first-person battle screen). See-through background. Feet or base on the
bottom rows, centred. Use the whole canvas.

## Tiles a theme needs

A theme maps the map's tile characters to sprites (`data/db/themes_*.db`):

```text
[theme village]
sky = tile.village.sky            # battle backdrop, far part (16x16, tiled)
ground_bg = tile.village.ground   # battle backdrop, near part
ground = tile.village.ground tile.village.ground.2 tile.village.ground.3
tree = tile.village.tree
...
```

Several names on a line are variants; the game picks one by position. A tile
name missing from a theme falls back to `[theme common]`.

| Char | Name | Walk | What it is (outdoors / indoors) |
|---|---|---|---|
| `.` | ground | yes | the plain floor of the place |
| `,` | detail | yes | ground with a tuft, pebble, crack |
| `:` | road | yes | path, road, corridor carpet |
| `=` | bridge | yes | planks, a bridge, a pier |
| `"` | grass | yes | tall grass, crops, reeds (monsters hide here) |
| `_` | floor | yes | a second floor: rug, sand, tiles, boards |
| `*` | flowers | yes | flowers, moss, scattered pages |
| `-` | shallows | yes | shallow water, marsh, puddle |
| `+` | door | yes | a doorway (open door, arch) |
| `<` `>` | up, down | yes | stairs up, stairs down |
| `d` | cave | yes | a dark opening: cave mouth, hole, gate |
| `q` | stool | yes | stool, cushion |
| `#` | wall | no | wall face (and `.top`) |
| `^` | peak | no | mountain, high rock, tower wall |
| `t` | tree | no | tree |
| `y` | bush | no | bush, shrub, cactus |
| `~` | water | no | deep water (ships sail it) |
| `o` | boulder | no | boulder, rock pile |
| `|` | pillar | no | pillar, post, trunk |
| `%` | blank | no | **the white stain of erasure**: almost pure white, with a faint torn, fraying edge in `d`/`e`; unsettling emptiness |
| `w` | well | no | well, fountain |
| `s` | sign | no | signpost, plaque |
| `b` `c` `h` `k` | bed, counter, hearth, shelf | no | furniture |
| `m` `u` `x` `p` `j` | table, barrel, crate, pot, jars | no | furniture |
| `v` | window | no | wall with a window |
| `l` | lamp | no | street lamp, brazier, candle stand |
| `g` `a` `i` | grave, altar, statue | no | |
| `f` | fence | no | fence, railing, hedge |
| `r` | roof | no | roof (and `.top` for the ridge row) |
| `n` | anvil | no | anvil, workbench, machine |
| `z` | rubble | no | rubble, bones, wreckage |
| (space) | void | no | nothing: black |

Also needed, in `common`: `tile.chest` and `tile.chest.open`, `tile.thin` (a thin
place: a shimmering ring on the ground), `tile.rub` (a faint mark that a rubbing
has revealed), `tile.dark` (opaque black).

### The world map theme (`world`)

The world map uses the same characters for land seen from afar (one tile is a
league): `.` meadow, `,` scrub or mud, `"` tall grass, `*` flowers, `:` road,
`=` bridge, `_` sand, `+` dunes (walkable sand ripples), `q` snow field, `d`
blank white ground of the Pale (walkable), `-` marsh, `~` sea, `t` forest
(a clump of trees), `y` palm or thicket, `o` hills, `^` mountain, `f` snowy
pines, `i` standing stone, `%` blank stain. Place markers are sprites
`tile.w.town`, `.city`, `.village`, `.cave`, `.ruin`, `.tower`, `.keep`,
`.port`, `.abbey`, `.stone`, `.camp`, `.forest`, `.peak` (see-through around
the little building). The party's ship: `char.ship.d` `.u` `.l`.

The **Verso** is drawn by the game as the negative of the same tiles. Draw
nothing special for it.
