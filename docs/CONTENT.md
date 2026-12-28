# Content guide: how the game's data is written

Everything the game contains is text under `data/`. `cargo run --bin inkcheck`
reads all of it and reports every broken reference; **content is not done until
inkcheck reports 0 errors** for your files (`inkcheck only script/yourfile`
filters the messages by file prefix). Read `WORLD.md` and `STORY.md` first.

```
data/db/       heroes, spells, items, monsters, shops, encounters, themes   (*.db)
data/maps/     drawn maps and dungeon descriptions                           (*.map)
data/script/   people, dialogue, quests, events                              (*.ink)
data/world/    the world atlas and its places                                (*.db)
data/sprites/  art (see ART.md)                                              (*.spr)
```

The extension does not matter to the game; any block may be in any file. Keep one
region or subject to a file, and prefix your ids so they cannot collide with
another file's (`brf_` for Brindleford, and so on).

## Blocks

```text
# a comment (only at the start of a line, only outside script: and grid:)
[kind id]
key = value
script:
  raw lines up to the next [block]
```

An id is lowercase letters, digits and `_` (sprites also use `.`). A block has at
most one raw section (`script:` or `grid:`), and it comes last.

## People

```text
[npc brf_innkeeper]
name = Hobb Tanner
sprite = char.innkeeper        # a char.* sprite name without the .d/.u/.l, or a monster (mon.quillboar)
face = face.hesper             # their portrait; without the line, run tools/art/assign_faces.py
move = wander                  # optional: strolls a step now and then over open ground near where they stand. Default: stands
script:
  brf_innkeeper: Welcome to the Speckled Hen. Mind the step. Everyone minds the step.
  choice
    "A room for the night."
      inn 10
    "What's the news?"
      brf_innkeeper: Bridge is shut. Sergeant wants a writ. I want a holiday.
    "Nothing."
```

Generic sprites to use for people (all exist as `char.<name>`): `villager_m`
`villager_f` `child_m` `child_f` `elder_m` `elder_f` `farmer` `merchant`
`innkeeper` `smith` `guard` `knight` `noble_m` `noble_f` `scholar` `mage`
`priest` `monk` `sailor` `pirate` `thief` `bard` `sylvar_m` `sylvar_f`
`sylvar_warden` `dvarrin_m` `dvarrin_f` `dvarrin_guard` `murkin_a` `murkin_b`
`serrak` `merrow` `qasrethi_m` `qasrethi_f` `qasrethi_guard` `redactor` `faded`
`ghost` `dog` `cat` `chicken` `horse` `frog` `crow`. Named people with sprites of
their own: `wren corwin saffi elowen brakka nib mari isolde osric hesper rosalind
aldric pryce vael dele lacuna sallow aelin dorrin nasrin marisol ferrun glub
oblivar tom`. The same have portraits `face.<id>`.

A person stands on a map because a map names them (`A = npc brf_innkeeper`). A
person exists only where a map puts them; to move someone as the story moves,
define two people (`osric_home`, `osric_verso`) or give the map line a condition.

## The script language

Indent with **two spaces**; deeper lines belong to the line above. One statement
a line.

### Speaking

```text
brf_innkeeper: Text to the end of the line.      an [npc] or [hero] id, then colon, then the words
corwin: I've had worse.                          a party member speaks (only write this if `party corwin`)
"Voice from the well": Who am I?                 a name of the moment, in quotes
* The lamp gutters. Narration, in italics.
```

- Keep a line under about 280 characters; the game pages longer ones itself, but
  short lines read better on the page. Several lines by the same speaker are fine.
- `{wren}` in a text is the hero's name (the player may rename the hero).
  Always write `{wren}`, never "Wren", in spoken text and narration.
- Plain text only: no markup. Use real typographic care: "double quotes" inside
  speech are fine.
- Party members interject **only under** `if party <id>`.

### Choosing

```text
choice
  "Kind answer."
    statements
  "Wry answer."
    statements
  "Only if you have it." if has royal_writ
    statements
```

Two to five answers. An answer with a false condition is not shown. After the
chosen answer's statements the script goes on below the choice. Wren's own voice
is these answers: offer **kind / wry / blunt** tempers where it matters.

### Deciding

```text
if q.mq01 >= 30 and !brf_bridge_open
  ...
elif has oil 2 or party corwin
  ...
else
  ...
```

A condition is terms joined by `and` / `or` (`and` binds tighter; no brackets):

| Term | True when |
|---|---|
| `name` / `!name` / `not name` | the variable is not 0 / is 0 |
| `name >= 3` (also `== != < <= >`) | comparison with a number |
| `q.<quest> >= 20` | a quest's stage (0 not begun, 100 done) |
| `has <item>` / `has <item> 3` | carrying one / at least 3 |
| `party <hero>` | the hero is in the active party |
| `rep.<faction> >= 10` | standing with a faction |
| `gold >= 100`, `level >= 12` | money; the hero's level |
| `night`, `day`, `hour >= 18` | the game's own clock: a day is 24 minutes of walking about (`Game::pass`) |
| `rain`, `snowing`, `foggy`, `outdoors` | the weather, and being under the open sky |
| `fullmoon`, `newmoon`, `moon == 4` | the moon's phase, by the game's days, 0 new .. 4 full .. 7 |
| `verso` | the party is on the back of the page |
| `heart.aldith >= 40` | how well the hero knows somebody (0 to 100). `heart.aldith.love`: 1 friends by choice, 2 going out, 3 promised, 4 married, 5 parted. `heart.aldith.before`: close in a game before this |
| `heart.wed`, `heart.sweet` | married, going out, with anybody. Also `heart.wanted` (all fines), `heart.sword` `heart.coat` `heart.light` (what the hero wears), `heart.dish` `heart.burnt` (in the bag) |
| `won` | the last `battle` was won (or the last `trace`, `pick` or `craft` went well) |
| `traced >= 75` | how good the last `trace` was |
| `rand < 50` | a new number 0..99 each time it is read |

Factions: `crown lamplit lodge marginals wardens graven calligarchy flag monks`.

### Doing

| Statement | Effect |
|---|---|
| `set name` / `set name 3` | set a variable (default 1). Prefix yours: `brf_paid_slate` |
| `add name 1` / `add name -1` | add to a variable |
| `give item` / `give item 3` | the party receives it (a note is shown) |
| `take item` / `take item 3` | remove it |
| `gold 50` / `gold -10` | receive or pay money |
| `xp 120` | experience to everyone |
| `quest id 10` | set a quest's stage; the journal shows that stage's text. `100` completes it |
| `join corwin` / `leave corwin` | a hero joins or leaves the company |
| `battle quillboar quillboar blot` | a fight with one to six monsters. Then test `won` |
| `battle dele_1 noflee` | a fight one cannot run from |
| `battle isolde_1 noflee nolose` | losing does not end the game; the script goes on with `won` 0 |
| `battle isolde_1 noflee nolose alone corwin` | a duel: that hero fights by themselves (if they have joined; else the company does), and the foe is cut down to one fighter's measure |
| `shop brf_general` | open a shop |
| `law stop` | the nearest guard stops the party (the rest of `law` belongs to `data/script/law.ink`) |
| `cards tarry` | play Blot for gold against a `[gambler]` (`data/db/gamblers.db`) |
| `trace kindle` | the player traces the symbol of a spell, in no danger; whoever spoke last goes on looking on. Then `traced` is how good it was (0 to 100), and `won` whether it held (34 or more) |
| `pick 1` | a lock on something that is no door, so hard (1 is easy); then test `won` |
| `scene erase MAP 24,5 2x2 quill` | these tiles are wiped off the page while one looks on, by a quill or (without that word) by nothing. `scene erase who NPC quill`: a person (`gone.NPC` is then 1). `scene fire 18,8 10`: a row of so many flames; `scene out`: they go out |
| `scene walk NPC 12,4`, `scene hero 12,4` | they walk there, and the script goes on when they are there |
| `scene come NPC 12,4`, `scene leave NPC`, `scene hide NPC` | in from the nearest door or edge of the page (also somebody who is not on this map); off to it; away at once. Until the map is entered again: for good, use a variable and an `if` on the map |
| `scene fall NPC`, `scene rise NPC`, `scene face NPC 12,4` | goes down and lies there; gets up; turns to look there (`hero` too) |
| `scene here NPC 12,4`, `scene troop A 12,4 B 13,4` | they stand there at once; several (also `hero`) walk at the same time. `scene here` and `scene come` take `near` for a place: beside the leader. `scene hide` and `scene fall` take several names |
| `scene put stet 12,4`, `scene lift stet` | one of the `THINGS` of `scene.rs` stands there; it is gone again. On a map: `A = thing crown on a if !crown_taken` (also `ribbon`, `pennants`, `circle`) |
| `scene white MAP 3,4 2x2` | white at once, without looking on |
| `scene hide hero` | the leader is not shown: for a scene at another place, after a `warp` there |
| `scene slay NPC` | like `fall`, and they lie there whatever their `if` on the map says next, until it is entered again |
| `scene home`, `scene home NPC` | everybody (or this one) is again where the map has them |
| `scene sleep NPC` | with shut eyes, until `scene rise NPC`. A `[npc]` with `move = asleep` sleeps until a scene wakes them |
| `scene put tile.home.candle 5,4`, `scene take 5,4` | this picture stands there until the map is entered again; whatever thing is there is gone (also one of the map) |
| `scene shake`, `scene wait 6` | the view jolts; so many beats of 140 ms pass |
| `scene water MAP 3,4 6x2` | these tiles become water, from the left |
| `scene lamps off` (`on`) | every lamp and window of the map, until it is left; in a room it is dark then |
| in a scene a place is `12,4`, or `near` (free, two steps before the leader), `ahead`, `hero`, or somebody's id (then: beside them) | for the floors of dungeons, where nobody knows where the leader stands |
| `scene stand NPC near`, `scene kneel NPC` | there at once (also who is not on this map); down on one knee, until `rise`. `leave` and `hide` take several |
| `scene fly THING 4,5 hero` (`stays`) | something goes through the air: `arrow slab light`, or an icon (`plume.leaf`) |
| `scene put THING near`, `scene clear THING` | it lies there, in nobody's way (`brooch jar arrow`, or an icon), and is gone again |
| `scene lights 3,4 6x2` | a light goes up from each of these tiles |
| `scene beside NPC` (or `NPC 3,4`), `scene behind NPC` | one of the party, who are all where the leader is, steps out to a free place next to them; and back (by itself when the script ends) |
| `scene near NPC`, `scene cross NPC 3,4 5,6` | like `come`, but to a free place by the leader (in a dungeon); on at the first place and to the second |
| `scene prop SPRITE 3,4 1.2`, `scene strike SPRITE`, `scene tile 3,4 z` | a picture stands there, so large; gone again; another tile. All three until the map is entered anew. For good: `A = show SPRITE 1.2 on . if ..` on the map |
| `scene foes 8,5 blot blot`, `scene foes` | monsters stand about there before they are fought (as large as their pictures); and are gone |
| `scene leap NPC 12,4` | in one jump, over whatever lies between (`hero` too) |
| `scene visit MAP A`, `scene back` | off to another place without its `enter =`, for a scene that happens elsewhere (rooms and fields in `gld_jobs.map`, `fen_vision.map`); and back to where one stood when the script began. The way is no way for the guide |
| a place may also be `@3` or `@3,-1` | so many tiles ahead of the leader (and to the right) |
| `scene look 20,4` | the page of that place is shown until the script ends |
| `scene friends 6,8 10,8 8,9`, `scene friends in` | those who go with the leader (at most three) step out and stand there; they come back (`[npc party_corwin]` and so on) |
| `scene come A 6,4 B 8,4` | several at once; whom the map has too, but whose `if` does not hold, stays away |
| `scene fade NPC`, `scene kneel NPC` | wiped off like `erase who`, but nothing is left lying there (`gone.NPC` too); on their knees until `rise` |
| `scene emerge NPC 8,5`, `scene sink NPC` | up out of the ground there; down into it and away |
| `scene put mon.wyrmling 8,3 2.5 down`, `scene take mon.wyrmling` | any sprite stands there, so many tiles large (`down`: lies on its side); one can walk through it. Always there: `P = prop icon.crown 0.8 if ..` on the map |
| `scene lay MAP 3,4 6x2 .` | these tiles become that, from the left, for good |
| `scene sky rain` (`snow` `fog` `clear`) | what falls, until the map is entered again |
| `scene colour` | a map with `white = 1` gets its colours, from the left |
| `~2,-1` for a place in any `scene` | so far from the leader, or as near to that as one can stand: for generated floors |
| `board read` | the notice board of the town. `board take WORK WHO`: a job is taken on. `board cheered WORK`: it is done, and has only to be handed in |
| `craft cooking` | open a craft: `cooking` `smithing` `enchanting`; then test `won`: did anything come of it |
| `home buy_brf` | the house `[house brf]` is theirs now (sets `home_own_brf`) |
| `heart aldith 3` | the hero knows them so much better (or less). Also `heart aldith sweet`, `friends`, `promise`, `wed`, `part`, `cool 5` (days), `emote note`, `meet` (off to the place they like), `fish`, `feast` and `home` (a wedding begins and ends), `dance`, `sleep` |
| `inn 10` | offer a night's rest for that price (heals, saves, passes the night) |
| `heal` | heal everyone, free |
| `save` | write the save file |
| `warp map_id A` / `warp map_id 12,7` | go to a map, at a symbol or at x,y |
| `flip map_id A` | go through the page (Recto to Verso or back) to that spot |
| `learn saffi ember2` | a hero learns a spell |
| `rep lodge 5` | standing with a faction, plus or minus |
| `tile map_id B %` | change the tile at a symbol or x,y for good (here: to a blank stain) |
| `run script_id` | run a `[script]`, then go on |
| `title "Quire One" "The King's Peace"` | a chapter card |
| `fx flash` | an effect. `flash`: the panel flashes clean and the lamp leaps (lightning). `dark`: the view goes black, and the lamp low, until `fx light`, a change of map or the end of the script. `shake`, `blank`, `page`: the whole panel is redrawn at once, which on e-ink is a visible jolt |
| `time 60` | pass game time, in minutes |
| `time until 7` | pass game time until it is that hour (0 to 23): for a scene that ends at dawn |
| `name wren` | let the player name the hero |
| `party` | open the party chooser (who walks, who waits) |
| `ending 1` | play an ending (1 Stet, 2 Rewrite, 3 Palimpsest) and the credits |
| `end` | stop this script now |

A battle that is lost ends the game (back to the last save) unless it says
`nolose`. Without `noflee` the player may run; test `won` if it matters:

```text
battle toll_bully toll_bully
if won
  set brf_bullies_beaten
```

A place in a `scene` may be `@3` or `@3,-1`: so many tiles ahead of the leader and to the right,
or the nearest free tile (for floors that are generated). `set down.NPC`: that person lies on the
ground from now on. An `[npc]` with `size = 2` is drawn so many times as large as a person, and its
sprite may be a monster's (`mon.bear`).

### Quests

```text
[quest brf_slate]
name = A Knight's Slate
kind = side                 # main side guild companion bounty
region = Caldermark
level = 4
stage 10 = Ser Corwin owes the Speckled Hen 40 gold. Pay it, or deal with the men leaning on him.
stage 20 = Tell Hobb the slate is settled.
```

`quest brf_slate 10` begins it; each stage's text is what the journal shows while
the quest is at that stage; `quest brf_slate 100` completes it. Give rewards
(`gold`, `give`, `xp`, `rep`) in the script next to the `quest id 100`.
Every stage used in a script must be listed in the quest. **Every quest must be
completable**: think through how the player reaches each stage.

A main quest also has `past = ...`: what happened in it, in two or three short sentences, for
the story so far.

### Talks on the way

```text
[chat c05_brakka_law]
where = road                # road (the Talk button), or inn (after a night's rest, or a camp)
when = brakka_joined        # a condition; whoever speaks must be in the party as well
script:
  brakka: I'm writing a complaint about that last monster.
```

Heard once each, tried in the order of their ids (`data/script/chatter.ink`). At most three
companions, two or three answers, short. Fish are `[fish id]` in `data/db/fish.db`.
What can be cooked, forged and enchanted is `[recipe id]` in `data/db/crafts.db`, and
`[stock id]` puts items into many shops, or monsters' drops, at once (both explained there).

### Said in passing

```text
[bark elder_child]
who = elder                 # ids of people, sprites, or groups (folk child elder guard animal ...); or heroes
with = child                # optional: who answers; ` / ` parts the turns
where = hlm brf             # optional: maps, regions (the start of a map's id), themes, kinds
when = rain and !aldric_dead    # optional: the hour, the weather, the story
how = near                  # optional: near (to the player who comes by), talk (before their own words)
once = heard_spoon          # optional: gives something away, and sets this
quest = hq_spoon 10         # optional: and begins this
script:
  Slow down! You'll break your neck! / I only broke my arm last time!
```

A `[secret id]` (`map at when gives quest text`) lies on a map, unseen until its `when` is true.

### Strongboxes and pockets

`data/db/pockets.db`: a `[habit id]` (`who`, then any number of `busy idle quiet look caught gone`)
is what people do and say while a hand is in their pocket. A `[coffer id]` (`who items`) is what
lies in the strongboxes of such people. `who` is as for barks, or `all`; the first block that fits
counts. Which rooms have a strongbox, where it stands and its key (`key_<map>`) follow from the
map (`src/game/lock.rs`): nothing is written for it.

### Work (the notice boards)

```text
[work brf_wolves]
who = brf_drover brf_aggie      # who may write it: ids, or groups (then anyone with a name of their own)
where = brf hcl                 # optional: maps, regions. Without it: wherever they live
kind = hunt                     # hunt bring fish cook smith letter lost cheer bounty; word: only a note
what = margin_wolf              # monsters, or items; without it: something that fits the place
need = 3 4                      # from so many to so many
when = q.mq01 >= 20             # optional
rep = crown 1                   # optional: standing, on top of the pay
title = Wolves on the drove road    # in the book
note = {n} {whats} on the drove road. ...
ask = ...                       # optional: the same asked face to face, now and then
done = ...                      # said when it is done
```

A town (`kind = town`) has a board by itself, in a place the game finds (`Game::board_spot`), with
three to five notes a day by people who live there. Pay follows from level and prices. In the
words: `{n}` a number, `{what}` `{whats}` `{many}` the thing (one, as many as asked for, several), `{to}` and
`{town}` whom a letter is for, `{thing}`, `{named}`. A hunt or a part must be of the zone of the world the
town lies in. Further lines by kind: `letter`: `to =` ids, or `far` (another town that was
found), or nothing (anyone here), and `read =` what they say (`* ` before it: narration).
`lost`: `thing =`, `found =`. `cheer`: `to =`, `hello =`, and three `say = "What you say." | What
they answer.`, the first of which helps. `bounty`: `named =`, `found =`, `with =` more monsters.
`tale = ladder 2` is part 2 of a thing that goes on from note to note, a part a day of reading.
`spot = x,y`: where the lost thing lies (else the game finds a place; if a person stands there, it is
they who have it, and their script says `board cheered ID`). `play = script`: played when it is handed in,
in place of `done`; such a note hangs before all others. `often = 3`: so does this one, every third day.
`look =` sheet torn ledger card child seal, `sign =` how they sign.

### Houses

`data/maps/homes.map` has the rooms (`[map home_<house>]`: bare floor, one door), and puts doors
and sellers on the maps of the towns with `[more <map>]` blocks, which any file may have:
`tiles 27,24 = rrrr` (tiles from there to the right) and `at 29,26 = warp home_brf A on + if ..`
(a thing, written as on a map, without needing a symbol). Such a block may be for a floor of a dungeon too
(`[more qas_tomb_5]`; what is where: `inkcheck map qas_tomb_5`). `data/db/home.db` has the furniture
(`[item]` of the kind `home` and a `[piece]` of the same id), the `[house]`s; `home_post.db` the
shops, `[letter]`s and the books. `home_is_<tag>` and `home_win_<tag>` can be asked in a `when`.
### People to know well

`data/db/hearts.db` holds a `[heart <id>]` for each person who can be courted (the keys are explained
there), and `data/script/heart_<id>.ink` what is said. Everybody has the same scripts, called
`hrt_<id>_<what>`: `t1`..`t5` small talk, one a day; `1`..`4` scenes; `5` and `5f` the last one, as a couple
or as friends; `ask`, `just` (just friends), `d1` `d2` (going out), `propose` (the hero asks), `asks` (they
ask), `wed`, `m1`..`m3` (married), `want` (they ask for something), `eve` (an evening at home), `part`.
What they say when spoken to are barks with `how = talk`, `who =` the person and a `when =` on
`heart.<id>`. Nobody under 21, nobody married, nobody who raised or taught the hero, and none of the young
ones of the party: `heart::faults` and a closed list in `tests_heart.rs` see to it.

### Scripts on their own

```text
[script brf_bridge_scene]
script:
  ...
```

Run by `run`, by a map's `trigger`, by `enter =` of a map, or by a rubbing.
`[script start]` begins a new game; the Caldermark writer owns it (nobody else writes one).

## Maps

```text
[map brf_town]
name = Brindleford
theme = village
kind = town                 # town field dungeon interior
world = brindleford         # the place on the world map one comes out at when walking off the edge
encounters = -              # an [encounters] id, or - for none
level = 4
dark = 0                    # 0 daylight, 1 dim (lamp radius 4), 2 black (lamp radius 2)
white = 1                   # optional: drawn as nobody has coloured it in; or only `3,4 5x3 ..`. What `tile` puts there has its colours. People: `white = 1` in the [npc]
floor = .                   # the tile under people and things (default .)
enter = brf_first_visit     # optional script run each time the map is entered
out 21,24 = !vrs_lamp_2     # optional: the lamp on this tile is out while this holds
A = mark                                  # where the world map's place arrives (entry = A)
B = warp brf_inn A                        # a doorway: stepping on it goes there
C = npc brf_toll_sergeant
D = npc brf_corwin_drunk if !corwin_joined
E = chest tincture 2
F = sign "Brindleford. Toll 2 pence. No writ, no crossing."
G = trigger brf_bridge_scene once         # runs when stepped on (once: only the first time;
                                          # touch: it belongs to a thing beside it, and passing by does nothing)
J = prop icon.crown 0.8                   # a picture of that size, nothing to bump into
H = rub brf_glyphstone                    # hidden until the player rubs the spot; then runs the script
J = thing cart if !cheese_sold             # it only stands there: cart catapult seal fire, or a tile without a letter (`in.forge.door`)
J = thing lampshade if x                  # a thing, drawn as `tile.lampshade`; touched, it runs `thing_lampshade`. `thing board`: the notice board (else the game finds a place)
J = thing tile.home.candle                # only to be looked at: any picture (`mon.scarecrow`, `icon.sword`)
K = thing cold on l if !lit_it            # a lamp that is out while this is so
I = thin vrs_brindleford A                # a thin place: the way through the page to that map and spot
K = show tile.fire 1.5 on . if city_burns # a picture that stands there (`fx.smoke`: a column of it); nobody walks through
grid:
tttttttttttttttttt
t....rrrr..:.....t
t....#+##..:..C..t
...
```

- The grid is rows of tile characters (ART.md has the table) with your symbols
  (`A`-`Z`, `0`-`9`) where things stand. All rows the same length. A symbol may
  appear several times (a wide doorway: three `B`s).
- A thing stands on the map's `floor` tile. If it should stand on something else,
  say so: `B = warp brf_inn A on +` (a doorway on a door tile), `G = trigger x on :`.
- ` if <condition>` at the end makes a thing exist only while the condition holds.
- **Sizes.** The screen shows a page of **17 x 15** tiles. Make a map's width a
  multiple of 17 and its height a multiple of 15 where you can: interiors 17x15
  (one page; small rooms sit in the middle surrounded by void spaces), towns
  34x30 (four pages) or 51x30, a capital up to 51x45. Walking off the screen edge
  turns the page, so **do not put anything important on a page seam** and give
  each page something to see.
- **Ways in and out.** A town (`world = <place>`) is left by walking off any edge
  of the map: keep at least one road reaching an edge. An interior is left by its
  door: `B = warp brf_town D on +`, and the town has `D = warp brf_inn B on +` at the
  building's door. Arriving on a warp does not trigger it.
- People, chests, signs and rubbings block the way; triggers, warps, marks and
  thin places do not. Do not stand a person in a doorway or a one-tile corridor.
- inkcheck walks every map: everything must be reachable, and every warp must
  lead to a spot that exists.
- Build towns like 16-bit towns: houses are a block of `r` roof rows over a row of
  `#`/`v` wall with a `+` door (`rrrr` / `rrrr` / `#+v#`), roads `:` joining the
  doors, a square with a well `w`, lamps `l`, fences `f`, trees and flowers, water.

### Dungeons are generated

```text
[dungeon barrows]
name = The Barrowdowns
theme = ruin
gen = rooms                 # rooms (halls and corridors) cave (grown caverns) maze (hedge or shelving maze) grove (open wild land)
floors = 3
size = 2 2                  # pages wide and high, each floor (1..4 a side)
level = 6
encounters = enc_barrows
seed = 11                   # any number; change it for a different layout
dark = 1
wet = 50                    # optional: so many hundredths of the floor stand under water
world = barrowdowns         # the place its first way in comes out at (or: up = map_id SYMBOL)
down = other_map A          # optional: the last floor's way on leads there
f1 = chest tincture 2
f2 = rub glyph_barrow_stone
f3 = npc barrow_king_shade  # the first npc or trigger of a floor stands at its far end
f3 = chest old_crown
```

`[more barrows_2]` puts tiles and things on a floor once it is made, as on a map (`tiles 21,6 = %%%`,
`at 5,4 = thing fire`); look first where things are. `sprite = mon.bear` makes somebody a beast, in its size.

Its floors are maps named `barrows_1` .. `barrows_3`; warp into one with
`warp barrows_1 <` (the way in is the symbol `<`, the way on `>`). A `trigger` on
a floor guards every way into the last room; an `npc` stands at the far end (a
boss you walk up to). Look at any floor with `inkcheck map barrows_2`.

### Encounters

```text
[encounters enc_barrows]
rate = 80                   # chance per step in tenths of a per cent (80 = 8 %); 60-110 is normal
group = 4 barrow_wight
group = 3 unread_letter unread_letter
group = 2 palimpsest_knight grave_moth
group = 1 barrow_wight barrow_wight unread_letter
```

`group = weight monsters...` (one to six). In dungeons every step can meet a
group; in towns none; on `field` maps and the world only off the road (not on
`:` `=` `+`). Use the monsters of your region's level band (BESTIARY.md).
Monsters are a few levels stronger where the party is far above them, so do not
over-tune.

## The world map

`data/world/atlas.db` holds the world (do not edit it) and each region file adds
its **places**:

```text
[place brindleford]
name = Brindleford
world = recto               # recto or verso
page = 5 5                  # which page of the atlas (column, row), from 0
at = 8 7                    # where on that page (x 1..15, y 1..13); default the middle
map = brf_town              # the map one enters...
entry = A                   # ...and the symbol one arrives at
icon = town                 # town city village cave ruin tower keep port abbey stone camp forest peak
road = hollowmere highcalder     # roads are drawn from here to these places
if = has_writ               # optional: the place is only there while this holds
```

For a dungeon, `map = barrows_1` and `entry = <`.

## Shops and items

```text
[shop brf_general]
name = Tanner's Sundries
items = tincture salve lamp_oil sling_stones travel_bread
```

Items are in `data/db/items*.db` (see the file for what exists; region files may
add their own quest items and local specialities):

```text
[item old_crown]
name = Crown of the Barrow King
kind = key                  # use weapon armor charm key tome loot home
price = 0                   # what a shop asks; selling gives half; 0 cannot be sold
desc = Green with age. It hums when the moon is full.
```

Kinds: `use` (consumable: `use = heal 60`, `mp 30`, `revive 25`, `cure poison`,
`cure all`, `elixir`, `tent`, `cast <spell>`, `stat atk 1`), `weapon` and `armor`
(`class = sword`, numbers `atk = 12`, ...), `charm` (accessory: any numbers,
`resist = ember`), `key` (story things), `tome` (`use = learn <spell>` or
`use = read <script>`), `loot` (only to sell).

## Style rules for writing

**Plain words: read `docs/VOICE.md` first.** To change the words of a file and nothing
else, use `tools/retext.py`.

- Every named person has a want and a worry.
- Nobody explains the game. What can be done is met in a scene: somebody is at it, wants a hand,
  or gets caught (`data/script/intro.ink`, `intro2.ink`). Such a scene sets a `taught_*` flag and has a second
  one later, with somebody else. No text in brackets, no "tap", no "you can now".
- People react to the story: use `if` on the main quest's stage and on flags
  (`osric_taken`, `pryce_exposed`, `aldric_dead`, ...) so towns change as the world does.
- The Fading shows in small things: an empty chair nobody can explain, a song with a
  missing verse, a dog waiting at a white patch of ground.
- Sidequests should have a turn in them and, where possible, two ways to end.
