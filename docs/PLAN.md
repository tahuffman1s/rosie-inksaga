# Build plan

How Inksaga is built, written so that many Claude sessions can work on it at once
without stepping on each other: **every fact lives in one file, every file has one
owner, and a program (`inkcheck`) says whether the pieces fit.**

## 1. What the device gives, and what the game does with it

eros is a PocketBook InkPad Lite: a 9.7" e-ink panel (825x1200, 150 dpi, 16 greys),
touch, two page keys and Home, a front light with warmth, an accelerometer, a
clock, a battery; no sound, no colour, and a panel that takes an eighth of a
second to turn a pixel. A turn-based game of reading and choosing is what such a
panel is good at. The design leans on it:

| The device | The game |
|---|---|
| Touch, drawn strokes | **Glyph-casting.** Spells are cast by drawing their glyph with a finger over the enemy; a fair hand is stronger (illuminated), the size of the glyph picks the spell's tier, a stroke across a foe is a sword cut. Menus do the same for those who prefer them |
| | **Rubbing.** Scribble over a wall and hidden ghost-text shows through, as in a pencil rubbing |
| | Tap a tile and the party walks there; tap a person to talk |
| Accelerometer | **The Verso.** At a thin place, turn the reader upside down and the party passes through the page; the game is then played with the reader held the other way up, the world in negative |
| Page keys | Page forward: next line of dialogue, confirm, repeat last battle orders. Page back: cancel, open the journal. The story is read like a book |
| Sixteen greys, crisp pixels | 16x16 pixel art at x3 and x4, a serif face for the story |
| A slow panel | The world is shown a **page** (17x15 tiles) at a time and turns like a page at its edge; only what moves is redrawn |
| Front light | The lamp: dims in dark places and when a scene goes dark, leaps for a moment with lightning (a setting turns it off; the reader's own level is put back on leaving) |
| Clock | A day of the game is 24 minutes of walking about (inns shift it; it stands still in talk, fights and menus); the **moon** goes by those days and swells Dusk and Leaf magic when full and Dawn when new |
| Battery, sleep | Saved at every door; at a tenth of the battery the game says "the lamp is low" once and saves; sleep and wake resume |

## 2. Architecture

```
src/data.rs     blocks of key = value with one raw section   (the file format)
src/script.rs   the dialogue and event language: parser and a resumable Vm
src/db.rs       typed content: heroes, spells, items, monsters, maps, world...
src/world.rs    maps at run time; generators (dungeons, the world), paths
src/check.rs    cross-reference and reachability checks      (inkcheck)
src/gfx.rs      sprites as text, blitting, windows, type
src/letters.rs  text: set once, and kept as the dots it covers
src/state.rs    what a save file holds
src/battle.rs   the rules of a fight (pure: no drawing)
src/glyph.rs    reading a drawn stroke as a glyph
src/game.rs     the game: field, dialogue, battle, menus; takes Input, paints a Canvas
src/game/stage.rs  what moves in the picture, and how
src/game/diorama.rs the map in perspective: ground, walls, roofs, furniture, light, haze
src/game/turn.rs   every tile seen from its four sides
src/game/made.rs   sprites made of others (turned, cut out, out of focus), each made once
src/game/map.rs    the maps in the menu
src/game/sky.rs    the time of day, lamp light and the weather
src/game/book.rs   the books under Quests: monsters, fish, the story so far
src/game/fish.rs   fishing        src/game/blot.rs   Blot, the card game
src/game/lock.rs   locks and strongboxes          src/game/pocket.rs  picking pockets
src/game/life.rs   idle people: what they do and say in passing, and what one overhears
src/game/night.rs  who sleeps where after ten, how they get there, what they say when woken
src/symbol.rs      the symbol of each spell, and how well it was traced; src/game/trace.rs draws it
src/game/intro.rs  things met for the first time: a practice symbol, `taught_*` (data/script/intro.ink; boards, houses, courtship: intro2.ink)
src/game/scene.rs  what a tale shows: something erased while one looks on, a fire
src/game/crime.rs  who sees what, stealing, attacking people, guards, bounties, prison
src/game/home.rs   houses of one's own: furniture, who is at home, post; src/game/home_store.rs the chests
src/game/heart.rs  friendship, love, marriage (data/db/hearts.db, data/script/heart_*.ink)
src/game/look.rs   a hero of one's own (parts: tools/art/maker.py)
src/game/tests.rs  tests of all these
src/guide.rs    where a quest goes on, read out of the scripts
src/panel.rs    the picture on its way to the panel, as Tusche's dots
src/main.rs     the RosieApp that feeds the game from the device
```

On the panel: one presenter of Tusche's (`panel::Show`) has the whole screen for as long as
the game runs, paced as Inkboy's QUICK 60: looked at sixty times a second while something
moves, every 25 px tile that changed sent at that look, direct where the panel can. The
picture is black and white dots and **never greys**: a tile that goes from greys to the
quick modes and back leaves black squares and shadows. The panel is cleaned with a flash
when the place changes, when a battle begins, and after every ten whole screens. The SDK's
own refresh planner shows only the first picture and the one after sleep.
`tests/content.rs` walks a village on Tusche's simulated panel and compares the two.

The map is drawn as a diorama (`src/game/diorama.rs`): from above and in front, in
perspective, from the back to the front. `Game::cell` says how a tile stands: flat, a block
(walls, roofs), a picture that stands upright (trees), a box (furniture) or a run (a fence
that goes away from us). It is drawn once for a page and kept, with the tile, the depth and
the light of every dot; people are drawn over it and hidden by what is nearer. Taps are
looked up in the same picture (`Game::tile_at`), so there is no arithmetic from dots to
tiles anywhere; tests ask `Game::spot_of`. Inside, near walls are low and small rooms are
seen from nearer.

What moves (`src/game/stage.rs`): `Game::paint` draws what stands still and puts the rest on
the stage as actors; `Game::animate` draws again only the actors that look different now.
People breathe and walk pixel by pixel, water ripples, the wind goes through grass and
trees, fires flicker, foes breathe and recoil; all from the one sprite each has. Portraits
have drawn frames: `<face>.blink` and `<face>.talk`. In the menus a
bar goes to its new length, damage springs up, a button goes in under the finger, and the
icons that want a look bob; words stand still. After 90 seconds without a touch
everything stands still, so that the panel may rest.

People have three sides (`char.<id>.d` `.u` `.l`): the side and the back are made in
`tools/art/chars.py` from the recipe of the front. Battles are fought in the place itself: `arena`
in `src/game/fight.rs` lays out a small map of the theme's tiles, seen from lower down
(`Cam::battle`), the party in front with their backs to us; whoever strikes lunges.

**Speed.** The reader is some twelve times slower than a desk machine. What stands on a page
(`Land`) is looked up once and drawn again only when the light changes; in the dark only where
the lamp shines (`Stage::relay`). The panel looks only where the game says it has drawn
(`Game::drawn_on`): whoever draws on the canvas outside of `Game::paint` and the stage calls
`Stage::damaged`, and what changes how a tile looks belongs in the key in `Game::look`.
`src/game/tests_perf.rs` counts the work; by hand, `cargo test --release --lib measure --
--ignored --nocapture` tells the slowest ten of everything over all maps, and `pictures`
(`PICTURES=<file>`) writes down what 24,000 pictures look like, to compare before and after.

The quest arrow (`src/guide.rs`) needs nothing from the content: whichever person, trigger
or rubbing has a script that sets the main quest's next stage is where to go, and the shortest
way there leads through doors, stairs, places and scripted warps. A test checks that every
stage of every main quest has such a next step.

**Day, night, weather** (`src/game/sky.rs`) are worked out from the clock and never saved:
the light of a page steps down from 6 in the evening, lamps and windows glow, and the page is
drawn again only when the hour or the weather changes. The weather is the same for three
hours; each country has its own odds. What falls is a handful of actors that move a few
times a second, because many moving dots leave shadows; fog is only haze and does not move.
Nothing in the first day of the tale (`mq00`) follows the clock.

**The night** (`src/game/night.rs`, words in `data/script/night.ink`): from 22:00 to 6:00 the people
of a town's streets are in its rooms. The plan is made once a night for each town that is entered
and never saved: whom an open quest or job waits for, who speaks in a scene of the map, guards,
animals, ghosts and a few drinkers stay out; the rest get a bed or a place on a floor that blocks
nothing. `Game::tonight` moves the guide's marks to where people sleep. People who only chat grumble
and sleep on; shops sell. Whoever is on the page when the hour strikes walks to a door. By name:
`KIN` says who belongs where, `NOT_HERE` which rooms are left alone; a room nobody lives in is, too.

**Following a quest**: `Save::follow` names the quest the arrow and the map's star lead to;
empty is the main one. **New Game Plus** (`Save::begin_again`) keeps levels, spells, gear,
gold and the books, and leaves key items and the story behind; companions wait in
`old_friends` until they join again. **Last time...** is shown when a save is opened that
has lain for three hours: the `past =` of each finished chapter, `Save::log`, and what is next.

**The talk of the street** (`src/game/life.rs`): every few seconds someone on the page says a
line of a `[bark]` in a bubble that dries up into spots; the lines heard (the last 700) are in
the save and are not said again. A bark with `once =` gives something away: it sets a flag,
which makes a `[secret]` appear on a map or begins a quest. `tests.rs` hears and finds them all.

**Spells are drawn** (`src/symbol.rs`): every spell that is magic has a symbol nobody else has,
made of its school's sign and two flourishes. The outline comes and goes in pieces
(`Act::Come`); the time to trace it grows with the skill Magic and with the levels one is above
the foes. The score is the `fair` of `Action::Cast`; below `BOTCHED` the spell turns on the
caster. A symbol drawn from memory over a foe casts at once.

The view has no strip of its own for the name, the hour and the gold: they are signs over it
(`Game::sign`). The panel folds away (`Settings::folded`); the page then stays where it is, and
the land before it is seen (`TALL`).

**The law** (`src/game/crime.rs`, words in `data/script/law.ink`): a crime counts only when somebody
sees it (`Game::crime`), and is owed in the country it was done in (`Save::bounty`). A guard who sees
the leader then stops them. One prison map, `law_jail`, serves every country. Who can die is
`folk::sheet`'s `essential`, with `Db::needed` for those whom other people's scenes need. Large
towns with too few guards are given some when the map is loaded (`law_watch_<country>_<n>`).

**Notice boards** (`src/game/jobs.rs`, `src/game/paper.rs`, `src/work.rs`): which notes hang in a
town follows from the day and is not saved; `Save::jobs` is what was taken on (five at most),
`Save::board` what was done and which part of a quarrel was read. Work in `data/db/work_*.db`.
`Save::follow` may be `job:2`. A wanted beast is `famed:margin_wolf:7:Old Split-Ear` as a monster's
id.

**Houses** (`src/game/home.rs`): what stands in a house is `Save::home`; `Game::home_lay` puts it on
the map as tiles (so an anvil is an anvil to `craft_here`), and `home_sprite`, `home_way` and
`home_wall` say how it looks. `Game::may_stand` never lets anybody be walled in. Each chest has a
number and a content of its own; one that is taken up full is in `Homes::packed`. `Game::home()` is
the house they slept in last, `Game::spouse_spot()` a free place in it.
**Friends and marriage** (`src/game/heart.rs`): `Save::hearts` holds how well the hero knows each of eight
people, `Save::spouse` whom they married (an npc). It grows by at most `DAILY` a day, so that nobody is
won in an afternoon, and gifts stop counting after `GIFTS`. In the evening those the hero knows stand
somewhere else (`Game::heart_at`, an extra entity of the map that is only live then). `spouse_place` says
where the spouse lives. Whoever is close can neither be attacked nor killed (`heart_safe` in
`Game::sheet_of`). A wedding is a visit to a map with guests on it (`heart <id> feast`).

What is put on a map by code has a symbol no map can have, and each part of the game its own
range: secrets E000, board and strongbox E800, guards E810, jobs E900, `[more]` EA00, houses
EC00 and ED00, scenes EB00, hearts EE00, those who sleep somewhere EF00. (Who clears a range that is another's takes their doors away.)

**A flash is left to finish** (`Show::go`): a full clean-up of the panel takes over a second,
and in the display's mode for games whatever is sent meanwhile stops it half way, with the last
picture left on the panel, black for white. Nothing is sent before it is through, none begins
while dots are on their way, and two never follow each other within four seconds.

There are three saves (`save.toml`, `save2.toml`, `save3.toml`), each with the one before it
as `.bak`. `Save::kind` tells old files from new.

The game proper never touches the device: `Game::input` and `Game::paint` are
plain functions, so the simulator, the tests and a bot that plays the whole main
quest all run the same code.

Rules that keep it sound:
- **Numbers are central.** Monster statistics come from level and role
  (`monster_stats`), hero growth from one table, damage from two formulas.
  Content names levels, not hit points.
- **Content is data.** No region's dialogue or map is Rust.
- **inkcheck is the gate.** A reference to something that does not exist, a map
  one cannot cross, a quest stage nobody defined: all errors.

## 3. Who owns what

| Owner | Files | Contents |
|---|---|---|
| engine | `src/`, `data/world/atlas.db`, `data/db/heroes.db`, `data/db/spells.db`, `docs/` | |
| systems | `data/db/items.db`, `data/db/monsters.db`, `data/db/encounters_world.db` | all common items, all 157 monsters, the encounter table of every world zone |
| tiles-out | `data/sprites/tiles_out.spr`, `data/db/themes_out.db` | `common` and outdoor themes |
| tiles-in | `data/sprites/tiles_in.spr`, `data/db/themes_in.db` | indoor and dungeon themes |
| people | `data/sprites/chars.spr` | map sprites of everyone |
| faces | `data/sprites/faces.spr`, `crowd.spr`, `icons.spr` | portraits (the principals; everyone else and all moving frames), icons, effects |
| monsters a/b/c | `data/sprites/mon_a.spr` .. | BESTIARY.md's sprites |
| region writers | `data/maps/<region>*.map`, `data/script/<region>*.ink`, `data/world/<region>.db` | towns, interiors, dungeons, people, quests, places |

### Regions, prefixes and places

Ids carry their region's prefix. Places on the atlas (column, row):

| Writer | Quires | Prefixes | Places (page) |
|---|---|---|---|
| cal | 0, 1 | `hlm` `brf` `hcl` `bar` `gry` `cal` | hollowmere (3,5) brindleford (5,5) highcalder (6,4) barrowdowns (4,4) greywatch (5,2) aumras_rest (7,5) |
| thorn | 2 | `msw` `ilv` `thw` | mosswater (3,3) ilvanwy (2,2) weeping_glade (2,3) hollow_root (1,1) moving_paths (1,3) |
| deep | 3 | `cdf` `grv` `dph` | cinderfoot (8,3) gravenhold (10,2) cinder_mines (9,3) |
| qas | 4 | `tmr` `zah` `slt` `qas` | tamar (5,7) zahirat (6,8) saltreach (8,8) singing_dunes (6,9) first_tomb (7,9) |
| coast | 5 | `psb` `gul` `isl` | port_sable (11,5) gullsworth (10,6) lantern_rock (12,6) corsairs_rest (11,7) wreckers_teeth (12,8) merrowdeep (13,6) |
| fen | 6 | `pdw` `mab` `fen` | puddlewick (2,7) moon_abbey (1,8) sunken_library (2,9) |
| fall | 7, 8 | `fal` `vrs` `ast` | (Highcalder again) and on the verso: lamptown (6,4) asterane (6,5) unsent_archive (3,5) deep_margin (6,8) and more |
| pale | 9, 10 | `lst` `asm` `pal` `col` | lastlight (5,1) ashen_monastery (7,1) white_road (6,1) frozen_sentence (8,0) colophon (6,0) |
| guilds | all | `gld` `cmp` `tom` | guild halls, companion quests, Old Tom, superbosses, bounties |

Town map ids other writers may warp to: `hlm_village` `brf_town` `hcl_city`
`msw_hamlet` `ilv_city` `cdf_town` `grv_city` `tmr_oasis` `zah_city` `slt_town`
`psb_city` `gul_town` `pdw_town` `mab_abbey` `lst_town` `asm_monastery`
`ast_city` `vrs_lamptown`.

**Guild doors.** The guilds writer owns the guild interiors; the town's writer
puts the door on the town map and nothing more:

| Town map | Symbol | Line |
|---|---|---|
| `brf_town` `hcl_city` `ilv_city` `grv_city` `zah_city` `psb_city` `pdw_town` `lst_town` | `L` | `L = warp gld_lodge_<prefix> A on +` (the Wayfarers' Lodge; `<prefix>` is the town map's own, e.g. `gld_lodge_brf`) |
| `hcl_city` `psb_city` `zah_city` | `M` | `M = warp gld_den_<prefix> A on +` (a shabby door: the Marginals) |
| `hcl_city` | `G` | `G = warp gld_lamplit A on +` (the Lamplit Order's guild hall, beside the Athenaeum) |

and the guild interior's door leads back with `warp <town map> L` (or `M`, `G`).

### Shared flags (set by one writer, read by all)

`osric_taken` `corwin_joined` `saffi_joined` `pryce_exposed` `has_writ`
`elowen_joined` `plume_leaf` `jars_smashed` `jars_kept` `brakka_joined`
`plume_stone` `moot_swayed` `saffi_revealed` `plume_dawn` `library_saved`
`library_burned` `nib_joined` `has_ship` `plume_tides` `plume_dusk`
`knows_asterane` `plumes_lost` `aldric_dead` `hesper_erased` `isolde_spared`
`mari_joined` `crown_taken` `met_oblivar` `dele_dead` `knows_origin`
`tom_named`, the number `allies`, and `chapter` (0..10, set by `title` scenes).
`has_ship` lets the party sail the sea on the world map.

Whoever gives the party a Plume also writes `run plume_check` right after (the
fall writer owns that script: when all five are held it begins Quire 7).

### Common items every writer may use (systems defines them)

Remedies: `travel_bread` `tincture` `salve` `draught` `sovereign_remedy`
`ink_vial` `ink_flask` `well_water` `smelling_salts` `phoenix_quill` `antidote`
`eyewash` `lozenge` `strong_tea` `burn_balm` `panacea` `camp_kit`.
Thrown: `spark_stone` `fire_flask` `frost_flask` `smoke_bomb`.
Seeds (permanent +1): `seed_might` `seed_guard` `seed_wit` `seed_will`
`seed_haste` `seed_luck` `seed_life` `seed_ink`.
Gear by class and tier 1..10 (a tier suits level 5t-4): `sword_1`..`sword_10`,
`knife_`, `staff_`, `bow_`, `maul_`, armour `heavy_`, `light_`, `robe_`.
Charms: `ring_might` `ring_guard` `ring_wit` `ring_will` `boots_swift`
`lucky_coin` `ember_ward` `rime_ward` `storm_ward` `stone_ward` `leaf_ward`
`dawn_ward` `dusk_ward` `blank_ward` `wakeful_pin` `clear_lens` `iron_tongue`.
Loot to sell: `old_coin` `gemstone` `silver_ingot` `gold_ingot`.
Shops by region: Caldermark tiers 1-2 (Highcalder 3); Thornwald, Deepholds,
Qasreth 3-4; coast and fen 5-6; the Verso 7; Lastlight 8-9; tier 10 is found.
A region's own things (quest items, a famous local blade) go in its own files.

## 4. Order of work

1. Engine core: formats, checker, generators. **(done first, so content can be checked)**
2. In parallel: art; systems; nine region writers; and the engine's game layer
   (field, dialogue, battle, menus, saves, device).
3. Join: inkcheck clean over everything; sprites fill in; a bot walks the main quest.
4. Balance by simulation (thousands of fights per level band), then by play.
5. Package for the store.

## 5. Size

Ten Quires, eighteen towns, about forty dungeons, 157 monsters, seven companions,
three guild lines, three endings. A main quest of roughly thirty hours comes from
about 250 dungeon floors' worth of walking and fighting, some 150,000 words of
dialogue, and levels 1 to 55.
