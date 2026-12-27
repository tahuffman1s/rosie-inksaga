# Bestiary roster

The monsters of the game, by region. `data/db/monsters*.db` defines each (the id is the
first column); `sprite` is the sprite `mon.<sprite>` it is drawn with (several monsters
share one). Level and role decide the numbers (`src/db.rs`, `monster_stats`).

Roles: `minion` weak, comes in numbers; `normal`; `swift` fast and frail; `brute` hits hard;
`tank` hard to hurt; `caster` magic; `elite` a named mid-boss; `boss`.


## Tamsin Vale and Caldermark (zones a b c; the Barrowdowns; Greywatch)

| id | name | lv | role | sprite | size | look |
|---|---|---|---|---|---|---|
| `mill_rat` | Mill Rat | 1 | minion | `mon.rat` | 32 | a fat grey rat with a floury nose |
| `quillboar` | Quillboar | 1 | normal | `mon.quillboar` | 32 | a wild boar whose bristles are goose quills, ink-tipped |
| `blot` | Blot | 2 | minion | `mon.blot` | 32 | a glossy black slime with two white eyes, dripping |
| `crow_thief` | Thieving Crow | 2 | swift | `mon.crow` | 32 | a crow with a coin in its beak |
| `inkhound` | Inkhound | 3 | swift | `mon.inkhound` | 32 | a lean black hound that drips ink, white eyes |
| `hedge_sprite` | Hedge Sprite | 3 | caster | `mon.sprite` | 32 | a twiggy imp with leaf wings and a mean grin |
| `silverfish_swarm` | Silverfish Swarm | 3 | minion | `mon.silverfish` | 32 | a cloud of paper-eating insects |
| `quillboar_sow` | The Old Sow | 4 | boss | `mon.quillboar_sow` | 48 | a huge scarred quillboar, quills like spears |
| `vellum_bat` | Vellum Bat | 4 | swift | `mon.vellum_bat` | 32 | a bat with wings of written parchment |
| `toll_bully` | Toll Bully | 4 | brute | `mon.bully` | 32 | a thick-necked man with a cudgel and a bad hat |
| `road_bandit` | Road Bandit | 5 | normal | `mon.bandit` | 32 | a masked man with a short sword |
| `margin_wolf` | Margin Wolf | 5 | swift | `mon.wolf` | 32 | a pale wolf with dark script along its flanks |
| `lantern_moth` | Lantern Moth | 5 | caster | `mon.moth` | 32 | a moth with a glowing abdomen, big feathery antennae |
| `bandit_archer` | Bandit Archer | 6 | swift | `mon.bandit_archer` | 32 | a hooded archer |
| `bookwyrm_larva` | Bookwyrm Larva | 6 | brute | `mon.bookwyrm_larva` | 32 | a fat grub with a dragon's head, chewing a book |
| `scarecrow` | Strawman | 6 | tank | `mon.scarecrow` | 32 | a scarecrow that walks, button eyes |
| `grave_moth` | Grave Moth | 7 | swift | `mon.moth` | 32 | (same sprite as the lantern moth) |
| `unread_letter` | Unread Letter | 7 | swift | `mon.letter` | 32 | a folded letter with a wax-seal mouth, fluttering, furious |
| `barrow_wight` | Barrow Wight | 8 | caster | `mon.wight` | 32 | a crowned skeleton in a rotted cloak, hollow eyes alight |
| `palimpsest_knight` | Palimpsest Knight | 9 | tank | `mon.ghost_knight` | 32 | a translucent armoured knight, faint text across the plate |
| `faded_hound` | Faded Hound | 9 | swift | `mon.inkhound` | 32 | (same sprite as the inkhound) |
| `faded_soldier` | Faded Soldier | 9 | normal | `mon.faded_soldier` | 32 | a grey soldier, features smudged away, sword hanging loose |
| `redactor_acolyte` | Redactor Acolyte | 10 | normal | `mon.redactor` | 32 | a robed zealot in a blank white mask, pumice knife |
| `redactor_censor` | Redactor Censor | 11 | caster | `mon.censor` | 32 | a blank-masked priest holding a long black brush |
| `faded_captain` | The Faded Captain | 11 | elite | `mon.faded_captain` | 48 | a grey officer in a tattered cloak, a banner with no device |
| `dele_1` | Mister Dele | 12 | boss | `mon.dele` | 48 | a jester-assassin in black and white motley, a huge quill like a scythe, grinning mask |
| `barrow_king` | The Barrow King | 22 | boss | `mon.barrow_king` | 64 | a giant crowned wight on a throne of grave-goods (Lodge superboss) |

## The Thornwald (zones t T)

| id | name | lv | role | sprite | size | look |
|---|---|---|---|---|---|---|
| `hollow_squirrel` | Hollow Squirrel | 10 | swift | `mon.squirrel` | 32 | a big squirrel with empty white eyes |
| `thornling` | Thornling | 10 | minion | `mon.thornling` | 32 | a knee-high bundle of briars with legs |
| `path_wisp` | Path Wisp | 11 | swift | `mon.wisp` | 32 | a floating flame with a little face |
| `great_moth` | Great Lantern Moth | 12 | caster | `mon.moth` | 32 | (moth sprite) |
| `briar_stag` | Briar Stag | 12 | brute | `mon.briar_stag` | 48 | a stag whose antlers are thorn bushes in flower |
| `dryad` | Thorn Dryad | 13 | caster | `mon.dryad` | 32 | a woman of bark and leaves |
| `jar_thing` | Jar-thing | 13 | normal | `mon.jar_thing` | 32 | a clay jar on spider legs, a face pressed against the glass |
| `root_serpent` | Root Serpent | 14 | swift | `mon.root_serpent` | 32 | a snake made of twisted root |
| `moss_troll` | Moss Troll | 14 | tank | `mon.moss_troll` | 48 | a hulking troll overgrown with moss and mushrooms |
| `forgetful_bear` | Forgetful Bear | 15 | brute | `mon.bear` | 48 | a huge bear with a vague, lost expression |
| `faded_warden` | Faded Warden | 15 | swift | `mon.faded_warden` | 32 | a grey Sylvar archer, the script on the arms rubbed out |
| `briar_mother` | Briar Mother | 16 | elite | `mon.briar_mother` | 48 | a great dryad crowned with thorns |
| `memory_eater` | Memory Eater | 16 | caster | `mon.memory_eater` | 32 | a hunched thing with a long snout and jars on its back |
| `thorn_knight` | Thorn Knight | 17 | tank | `mon.thorn_knight` | 32 | armour grown from living thornwood |
| `mother_lacuna` | Mother Lacuna | 18 | boss | `mon.lacuna` | 64 | a stout smiling hedge-witch in a shawl hung with glowing jars; her shadow is a hole |
| `hollow_king_shade` | The Hollow King | 19 | boss | `mon.hollow_king` | 64 | the ghost of a vast dead oak with a crowned face in the bark |

## The Deepholds (zones g G)

| id | name | lv | role | sprite | size | look |
|---|---|---|---|---|---|---|
| `deep_bat` | Deep Bat | 10 | swift | `mon.vellum_bat` | 32 | (bat sprite) |
| `slag_crab` | Slag Crab | 10 | tank | `mon.slag_crab` | 32 | a crab with a shell of cooled slag, glowing cracks |
| `rust_ooze` | Rust Ooze | 11 | minion | `mon.blot` | 32 | (blot sprite) |
| `mine_kobold` | Mine Kobold | 11 | minion | `mon.kobold` | 32 | a small scaly miner with a candle on its head and a pick |
| `gravel_imp` | Gravel Imp | 12 | swift | `mon.gravel_imp` | 32 | a stony imp throwing pebbles |
| `ember_beetle` | Ember Beetle | 12 | normal | `mon.beetle` | 32 | a beetle with a glowing coal for a back |
| `oathless` | Oathless | 13 | normal | `mon.oathless` | 32 | a Dvarrin outcast with a shaved beard and blank tags, pickaxe |
| `foreman_golem` | The Foreman | 14 | elite | `mon.anvil_golem` | 48 | (anvil golem sprite) |
| `anvil_golem` | Anvil Golem | 14 | tank | `mon.anvil_golem` | 48 | a golem with an anvil for a head, hammer hands |
| `forge_spirit` | Forge Spirit | 15 | caster | `mon.forge_spirit` | 32 | a spirit of flame in a cracked iron mask |
| `deep_troll` | Deep Troll | 15 | brute | `mon.deep_troll` | 48 | a pale blind cave troll with a stalagmite club |
| `magma_hound` | Magma Hound | 16 | swift | `mon.magma_hound` | 32 | a hound of cooling lava |
| `tunnel_wyrmling` | Tunnel Wyrmling | 16 | brute | `mon.wyrmling` | 48 | a young wingless dragon, stone-scaled |
| `living_cairn` | Living Cairn | 17 | tank | `mon.cairn` | 48 | a pile of standing stones with one glowing rune (First Writing) |
| `forgewyrm` | The Wyrm of Brannoch | 19 | boss | `mon.forgewyrm` | 64 | an immense old dragon of stone and ember, last creature of the First Writing |
| `isolde_1` | Dame Isolde | 19 | boss | `mon.isolde` | 48 | a tall knight in dark plate with a struck-through crest, a long straight sword |

## Qasreth (zones q Q)

| id | name | lv | role | sprite | size | look |
|---|---|---|---|---|---|---|
| `dune_scorpion` | Dune Scorpion | 10 | brute | `mon.scorpion` | 32 | a big sand scorpion |
| `tomb_scarab` | Tomb Scarab | 11 | minion | `mon.scarab` | 32 | a jewelled beetle |
| `dust_devil` | Dust Devil | 11 | swift | `mon.dust_devil` | 32 | a whirlwind with eyes |
| `glass_serpent` | Glass Serpent | 12 | swift | `mon.glass_serpent` | 32 | a snake of clear glass, light inside |
| `scroll_mimic` | Scroll Mimic | 12 | normal | `mon.scroll_mimic` | 32 | a scroll with teeth |
| `jackal_raider` | Jackal Raider | 13 | swift | `mon.jackal_raider` | 32 | a desert bandit in a jackal mask, curved blade |
| `sand_wraith` | Sand Wraith | 13 | caster | `mon.sand_wraith` | 32 | a robed figure pouring away as sand |
| `bookwyrm` | Bookwyrm | 14 | brute | `mon.bookwyrm` | 48 | a wingless dragon the size of a cart, pages stuck in its teeth |
| `paper_golem` | Paper Golem | 14 | tank | `mon.paper_golem` | 32 | a folded-paper giant |
| `serrak_exile` | Serrak Exile | 15 | normal | `mon.serrak_exile` | 32 | a lizard-folk warrior with a spear |
| `ink_elemental` | Ink Elemental | 15 | caster | `mon.ink_elemental` | 32 | a rising wave of ink with arms |
| `censer_priest` | Censer Priest | 16 | caster | `mon.censor` | 32 | (censor sprite) |
| `mirror_guardian` | Mirror Guardian | 16 | tank | `mon.mirror_guardian` | 48 | a tomb statue with a polished shield |
| `arena_champion` | Khalid the Unblotted | 17 | elite | `mon.arena_champion` | 48 | a huge pit-fighter with two scimitars |
| `brother_sallow` | Brother Sallow | 18 | boss | `mon.sallow` | 48 | a thin gentle priest in bleached robes, gloved hands, a censer of white smoke |
| `unread_djinn` | The Unread Djinn | 20 | boss | `mon.djinn` | 64 | a djinn made of unrolled scrolls, a blank face, four arms |

## The Tidewrit Coast and the Isles (zones e i o)

| id | name | lv | role | sprite | size | look |
|---|---|---|---|---|---|---|
| `drowned_sailor` | Drowned Sailor | 18 | normal | `mon.drowned_sailor` | 32 | a bloated sailor hung with weed |
| `leech_swarm` | Leech Swarm | 18 | minion | `mon.leeches` | 32 | a writhing knot of leeches |
| `gull_harpy` | Gull Harpy | 19 | swift | `mon.harpy` | 32 | a woman-faced gull |
| `smuggler` | Smuggler | 19 | normal | `mon.bandit` | 32 | (bandit sprite) |
| `reef_crab` | Reef Crab | 20 | tank | `mon.slag_crab` | 32 | (crab sprite) |
| `press_ganger` | Press-ganger | 20 | brute | `mon.bully` | 32 | (bully sprite) |
| `brine_hag` | Brine Hag | 20 | caster | `mon.brine_hag` | 48 | a sea witch in net and shell |
| `corsair` | Corsair | 21 | swift | `mon.corsair` | 32 | a pirate with cutlass and a blotted bandana |
| `krakenling` | Krakenling | 21 | brute | `mon.krakenling` | 48 | a young kraken, all arms and one eye |
| `corsair_gunner` | Corsair Gunner | 22 | caster | `mon.corsair_gunner` | 32 | a pirate with a hand-cannon |
| `wreck_ghoul` | Wreck Ghoul | 22 | brute | `mon.wreck_ghoul` | 32 | a barnacled corpse with an anchor |
| `lantern_hag` | The Lantern Hag | 22 | boss | `mon.lantern_hag` | 64 | a giant brine hag holding the lighthouse's lamp |
| `siren` | Siren | 23 | caster | `mon.siren` | 32 | a beautiful, wrong sea-singer |
| `tide_elemental` | Tide Elemental | 24 | caster | `mon.tide_elemental` | 48 | a standing wave with a face |
| `sea_serpent` | Sea Serpent | 25 | brute | `mon.sea_serpent` | 48 | a serpent rising from water |
| `admiral_vance` | Admiral Marisol Vance | 25 | boss | `mon.vance` | 48 | a cheerful pirate queen, great hat, rapier and pistol |
| `dele_2` | Mister Dele | 26 | boss | `mon.dele` | 48 | (dele sprite) |
| `kraken` | The Kraken | 28 | boss | `mon.kraken` | 64 | the full-grown kraken (optional) |

## The Gloamfen (zones m M)

| id | name | lv | role | sprite | size | look |
|---|---|---|---|---|---|---|
| `bog_wisp` | Bog Wisp | 18 | swift | `mon.wisp` | 32 | (wisp sprite) |
| `faded_murkin` | Faded Murkin | 19 | normal | `mon.faded_murkin` | 32 | a grey frog-person, eyes blank |
| `drowned_page` | Drowned Page | 20 | swift | `mon.letter` | 32 | (letter sprite) |
| `giant_heron` | Giant Heron | 20 | swift | `mon.heron` | 48 | a heron as tall as a house |
| `bog_mother` | Bog Mother | 21 | caster | `mon.bog_mother` | 48 | a mound of weed with a kind terrible face |
| `toad_knight` | Toad Knight | 21 | tank | `mon.toad_knight` | 32 | a toad in a helmet with a reed lance |
| `marsh_lurker` | Marsh Lurker | 22 | brute | `mon.lurker` | 32 | eyes and a jaw rising from black water |
| `will_o_lantern` | Will-o'-Lantern | 22 | caster | `mon.will_o_lantern` | 32 | a floating lantern carried by nobody |
| `ghost_scribe` | Ghost-text Scribe | 23 | caster | `mon.ghost_scribe` | 32 | a translucent Asteranean scholar writing in the air |
| `regret` | Regret | 24 | normal | `mon.regret` | 32 | a grey figure with its face in its hands |
| `asteranean_sentinel` | Asteranean Sentinel | 24 | tank | `mon.sentinel` | 48 | an elegant ancient construct, half transparent |
| `mire_hydra` | Mire Hydra | 25 | brute | `mon.hydra` | 48 | a three-headed marsh serpent |
| `the_unfinished` | The Unfinished | 26 | boss | `mon.unfinished` | 64 | a knight drawn in outline only, pieces of it still blank, made of regrets |
| `the_spill` | The Spill | 30 | boss | `mon.spill` | 64 | a vast black tide of ink with many white eyes (Lamplit superboss) |

## The fall of Highcalder

| id | name | lv | role | sprite | size | look |
|---|---|---|---|---|---|---|
| `faded_citizen` | Faded Citizen | 26 | minion | `mon.faded_citizen` | 32 | a grey townsperson wandering |
| `redactor_scraper` | Redactor Scraper | 26 | swift | `mon.scraper` | 32 | a masked zealot with two pumice blades |
| `sewer_blot` | Sewer Blot | 26 | normal | `mon.blot` | 32 | (blot sprite) |
| `redactor_expurgator` | Expurgator | 27 | brute | `mon.expurgator` | 32 | a huge masked zealot with a great eraser-hammer |
| `blank_hound` | Blank Hound | 27 | swift | `mon.blank_hound` | 32 | a white hound with no features, only an outline |
| `faded_knight` | Faded Knight | 28 | tank | `mon.ghost_knight` | 32 | (ghost knight sprite) |
| `pryce` | Chancellor Pryce | 28 | boss | `mon.pryce` | 48 | a smooth courtier in a fur collar with a blank mask in his hand |
| `censor_engine` | Censor Engine | 29 | tank | `mon.censor_engine` | 48 | a brass machine that inks out what it sees |
| `redactor_eraser` | Eraser | 29 | caster | `mon.eraser` | 32 | a blank-masked mage, hands glowing white |
| `isolde_2` | Dame Isolde | 30 | boss | `mon.isolde` | 48 | (isolde sprite) |

## The Verso

| id | name | lv | role | sprite | size | look |
|---|---|---|---|---|---|---|
| `margin_moth` | Margin Moth | 30 | minion | `mon.moth` | 32 | (moth sprite) |
| `ghost_courtier` | Ghost Courtier | 30 | caster | `mon.ghost_courtier` | 32 | a translucent noble of Asterane with a fan |
| `verso_wolf` | Verso Wolf | 31 | swift | `mon.wolf` | 32 | (wolf sprite) |
| `lost_name` | Lost Name | 32 | minion | `mon.lost_name` | 32 | a floating word that cannot be read, with teeth |
| `unsent_letter` | Unsent Letter | 32 | swift | `mon.letter` | 32 | (letter sprite) |
| `erased_thing` | Erased Thing | 33 | brute | `mon.erased_thing` | 32 | a creature mostly rubbed out: a smear with claws |
| `footnote_fiend` | Footnote Fiend | 33 | caster | `mon.footnote_fiend` | 32 | a small devil with an asterisk for a head |
| `inverted_knight` | Inverted Knight | 34 | tank | `mon.ghost_knight` | 32 | (ghost knight sprite) |
| `negative` | Negative | 35 | normal | `mon.negative` | 32 | a featureless copy of a person, dark where light should be |
| `asteranean_golem` | Asteranean Golem | 35 | tank | `mon.sentinel` | 48 | (sentinel sprite) |
| `draft_horror` | Draft Horror | 36 | brute | `mon.draft_horror` | 48 | a monster that was sketched and abandoned: too many limbs, scribbled out |
| `marginal_angel` | Marginal Angel | 37 | caster | `mon.angel` | 48 | a many-winged figure drawn in a manuscript margin |
| `dele_3` | Mister Dele | 37 | boss | `mon.dele` | 48 | (dele sprite) |
| `margin_warden` | The Warden of the Margin | 38 | boss | `mon.margin_warden` | 64 | a colossal robed gaoler with a ring of keys that are quills |

## The Pale

| id | name | lv | role | sprite | size | look |
|---|---|---|---|---|---|---|
| `snow_blot` | Snow Blot | 38 | minion | `mon.blot` | 32 | (blot sprite) |
| `rime_wight` | Rime Wight | 38 | normal | `mon.wight` | 32 | (wight sprite) |
| `frozen_word` | Frozen Word | 39 | tank | `mon.frozen_word` | 32 | a block of ice with a word inside |
| `hollow_monk` | Hollow Monk | 40 | caster | `mon.hollow_monk` | 32 | an ashen monk with no face under the hood |
| `white_thing` | White Thing | 40 | brute | `mon.white_thing` | 48 | a shape of pure white, seen only by its outline and its teeth |
| `pale_stalker` | Pale Stalker | 41 | swift | `mon.blank_hound` | 32 | (blank hound sprite) |
| `blank_elemental` | Blank Elemental | 42 | caster | `mon.blank_elemental` | 32 | a hole in the picture, roughly person-shaped |
| `redactor_paladin` | Redactor Paladin | 43 | tank | `mon.paladin` | 32 | a blank-masked knight in white plate |
| `frost_wyrm` | Frost Wyrm | 43 | brute | `mon.wyrmling` | 48 | (wyrmling sprite) |
| `erasure` | Erasure | 44 | swift | `mon.erasure` | 32 | a white streak moving through the air, like a rubber across a page |
| `redactor_hierophant` | Hierophant | 44 | caster | `mon.eraser` | 32 | (eraser sprite) |
| `sallow_2` | Brother Sallow | 44 | boss | `mon.sallow` | 48 | (sallow sprite) |
| `the_white_thing` | The White Thing | 45 | boss | `mon.great_white_thing` | 64 | the great one: a mountain-sized absence with one eye |

## Mount Colophon

| id | name | lv | role | sprite | size | look |
|---|---|---|---|---|---|---|
| `white_knight` | White Knight | 46 | tank | `mon.paladin` | 32 | (paladin sprite) |
| `errata_shade` | Errata Shade | 47 | swift | `mon.errata_shade` | 32 | a shadow of one of the Errata |
| `proof_reader` | Proof-reader | 48 | caster | `mon.proof_reader` | 32 | a tall thin figure with spectacles and a red pencil (drawn black) |
| `last_line` | Last Line | 49 | normal | `mon.last_line` | 32 | a line of handwriting standing up like a snake |
| `unwritten_beast` | Unwritten Beast | 50 | brute | `mon.unwritten_beast` | 48 | a beast of dotted outline |
| `page_golem` | Page Golem | 51 | tank | `mon.paper_golem` | 32 | (paper golem sprite) |
| `blank_seraph` | Blank Seraph | 52 | caster | `mon.angel` | 48 | (angel sprite) |
| `vael_1` | Vael, the Archivist | 52 | boss | `mon.vael` | 48 | a tall spare man in a grey scholar's coat, ink-stained cuffs, calm |
| `vael_2` | Vael, the Author | 54 | boss | `mon.vael_crowned` | 64 | Vael crowned, the pen in his hand, the world going white behind him |
| `vael_3` | Vael, the Father | 55 | boss | `mon.vael` | 48 | (vael sprite) |
| `the_editor` | Oblivar, the Editor | 58 | boss | `mon.editor` | 64 | a vast robed figure with a blank circle for a face, a pen and a knife |
| `first_giant` | The First Giant | 60 | boss | `mon.first_giant` | 64 | a giant of the First Writing, half mountain (superboss) |
| `the_proofreader` | The Proofreader | 62 | boss | `mon.proofreader_boss` | 64 | the proof-reader made huge, a storm of correction marks (superboss) |

## Sprites to draw

| sprite | size | what |
|---|---|---|
| `mon.rat` | 32x32 | Mill Rat: a fat grey rat with a floury nose |
| `mon.quillboar` | 32x32 | Quillboar: a wild boar whose bristles are goose quills, ink-tipped |
| `mon.blot` | 32x32 | Blot: a glossy black slime with two white eyes, dripping |
| `mon.crow` | 32x32 | Thieving Crow: a crow with a coin in its beak |
| `mon.inkhound` | 32x32 | Inkhound: a lean black hound that drips ink, white eyes |
| `mon.sprite` | 32x32 | Hedge Sprite: a twiggy imp with leaf wings and a mean grin |
| `mon.silverfish` | 32x32 | Silverfish Swarm: a cloud of paper-eating insects |
| `mon.quillboar_sow` | 48x48 | The Old Sow: a huge scarred quillboar, quills like spears |
| `mon.vellum_bat` | 32x32 | Vellum Bat: a bat with wings of written parchment |
| `mon.bully` | 32x32 | Toll Bully: a thick-necked man with a cudgel and a bad hat |
| `mon.bandit` | 32x32 | Road Bandit: a masked man with a short sword |
| `mon.wolf` | 32x32 | Margin Wolf: a pale wolf with dark script along its flanks |
| `mon.moth` | 32x32 | Lantern Moth: a moth with a glowing abdomen, big feathery antennae |
| `mon.bandit_archer` | 32x32 | Bandit Archer: a hooded archer |
| `mon.bookwyrm_larva` | 32x32 | Bookwyrm Larva: a fat grub with a dragon's head, chewing a book |
| `mon.scarecrow` | 32x32 | Strawman: a scarecrow that walks, button eyes |
| `mon.letter` | 32x32 | Unread Letter: a folded letter with a wax-seal mouth, fluttering, furious |
| `mon.wight` | 32x32 | Barrow Wight: a crowned skeleton in a rotted cloak, hollow eyes alight |
| `mon.ghost_knight` | 32x32 | Palimpsest Knight: a translucent armoured knight, faint text across the plate |
| `mon.faded_soldier` | 32x32 | Faded Soldier: a grey soldier, features smudged away, sword hanging loose |
| `mon.redactor` | 32x32 | Redactor Acolyte: a robed zealot in a blank white mask, pumice knife |
| `mon.censor` | 32x32 | Redactor Censor: a blank-masked priest holding a long black brush |
| `mon.faded_captain` | 48x48 | The Faded Captain: a grey officer in a tattered cloak, a banner with no device |
| `mon.dele` | 48x48 | Mister Dele: a jester-assassin in black and white motley, a huge quill like a scythe, grinning mask |
| `mon.barrow_king` | 64x64 | The Barrow King: a giant crowned wight on a throne of grave-goods (Lodge superboss) |
| `mon.squirrel` | 32x32 | Hollow Squirrel: a big squirrel with empty white eyes |
| `mon.thornling` | 32x32 | Thornling: a knee-high bundle of briars with legs |
| `mon.wisp` | 32x32 | Path Wisp: a floating flame with a little face |
| `mon.briar_stag` | 48x48 | Briar Stag: a stag whose antlers are thorn bushes in flower |
| `mon.dryad` | 32x32 | Thorn Dryad: a woman of bark and leaves |
| `mon.jar_thing` | 32x32 | Jar-thing: a clay jar on spider legs, a face pressed against the glass |
| `mon.root_serpent` | 32x32 | Root Serpent: a snake made of twisted root |
| `mon.moss_troll` | 48x48 | Moss Troll: a hulking troll overgrown with moss and mushrooms |
| `mon.bear` | 48x48 | Forgetful Bear: a huge bear with a vague, lost expression |
| `mon.faded_warden` | 32x32 | Faded Warden: a grey Sylvar archer, the script on the arms rubbed out |
| `mon.briar_mother` | 48x48 | Briar Mother: a great dryad crowned with thorns |
| `mon.memory_eater` | 32x32 | Memory Eater: a hunched thing with a long snout and jars on its back |
| `mon.thorn_knight` | 32x32 | Thorn Knight: armour grown from living thornwood |
| `mon.lacuna` | 64x64 | Mother Lacuna: a stout smiling hedge-witch in a shawl hung with glowing jars; her shadow is a hole |
| `mon.hollow_king` | 64x64 | The Hollow King: the ghost of a vast dead oak with a crowned face in the bark |
| `mon.slag_crab` | 32x32 | Slag Crab: a crab with a shell of cooled slag, glowing cracks |
| `mon.kobold` | 32x32 | Mine Kobold: a small scaly miner with a candle on its head and a pick |
| `mon.gravel_imp` | 32x32 | Gravel Imp: a stony imp throwing pebbles |
| `mon.beetle` | 32x32 | Ember Beetle: a beetle with a glowing coal for a back |
| `mon.oathless` | 32x32 | Oathless: a Dvarrin outcast with a shaved beard and blank tags, pickaxe |
| `mon.anvil_golem` | 48x48 | Anvil Golem: a golem with an anvil for a head, hammer hands |
| `mon.forge_spirit` | 32x32 | Forge Spirit: a spirit of flame in a cracked iron mask |
| `mon.deep_troll` | 48x48 | Deep Troll: a pale blind cave troll with a stalagmite club |
| `mon.magma_hound` | 32x32 | Magma Hound: a hound of cooling lava |
| `mon.wyrmling` | 48x48 | Tunnel Wyrmling: a young wingless dragon, stone-scaled |
| `mon.cairn` | 48x48 | Living Cairn: a pile of standing stones with one glowing rune (First Writing) |
| `mon.forgewyrm` | 64x64 | The Wyrm of Brannoch: an immense old dragon of stone and ember, last creature of the First Writing |
| `mon.isolde` | 48x48 | Dame Isolde: a tall knight in dark plate with a struck-through crest, a long straight sword |
| `mon.scorpion` | 32x32 | Dune Scorpion: a big sand scorpion |
| `mon.scarab` | 32x32 | Tomb Scarab: a jewelled beetle |
| `mon.dust_devil` | 32x32 | Dust Devil: a whirlwind with eyes |
| `mon.glass_serpent` | 32x32 | Glass Serpent: a snake of clear glass, light inside |
| `mon.scroll_mimic` | 32x32 | Scroll Mimic: a scroll with teeth |
| `mon.jackal_raider` | 32x32 | Jackal Raider: a desert bandit in a jackal mask, curved blade |
| `mon.sand_wraith` | 32x32 | Sand Wraith: a robed figure pouring away as sand |
| `mon.bookwyrm` | 48x48 | Bookwyrm: a wingless dragon the size of a cart, pages stuck in its teeth |
| `mon.paper_golem` | 32x32 | Paper Golem: a folded-paper giant |
| `mon.serrak_exile` | 32x32 | Serrak Exile: a lizard-folk warrior with a spear |
| `mon.ink_elemental` | 32x32 | Ink Elemental: a rising wave of ink with arms |
| `mon.mirror_guardian` | 48x48 | Mirror Guardian: a tomb statue with a polished shield |
| `mon.arena_champion` | 48x48 | Khalid the Unblotted: a huge pit-fighter with two scimitars |
| `mon.sallow` | 48x48 | Brother Sallow: a thin gentle priest in bleached robes, gloved hands, a censer of white smoke |
| `mon.djinn` | 64x64 | The Unread Djinn: a djinn made of unrolled scrolls, a blank face, four arms |
| `mon.drowned_sailor` | 32x32 | Drowned Sailor: a bloated sailor hung with weed |
| `mon.leeches` | 32x32 | Leech Swarm: a writhing knot of leeches |
| `mon.harpy` | 32x32 | Gull Harpy: a woman-faced gull |
| `mon.brine_hag` | 48x48 | Brine Hag: a sea witch in net and shell |
| `mon.corsair` | 32x32 | Corsair: a pirate with cutlass and a blotted bandana |
| `mon.krakenling` | 48x48 | Krakenling: a young kraken, all arms and one eye |
| `mon.corsair_gunner` | 32x32 | Corsair Gunner: a pirate with a hand-cannon |
| `mon.wreck_ghoul` | 32x32 | Wreck Ghoul: a barnacled corpse with an anchor |
| `mon.lantern_hag` | 64x64 | The Lantern Hag: a giant brine hag holding the lighthouse's lamp |
| `mon.siren` | 32x32 | Siren: a beautiful, wrong sea-singer |
| `mon.tide_elemental` | 48x48 | Tide Elemental: a standing wave with a face |
| `mon.sea_serpent` | 48x48 | Sea Serpent: a serpent rising from water |
| `mon.vance` | 48x48 | Admiral Marisol Vance: a cheerful pirate queen, great hat, rapier and pistol |
| `mon.kraken` | 64x64 | The Kraken: the full-grown kraken (optional) |
| `mon.faded_murkin` | 32x32 | Faded Murkin: a grey frog-person, eyes blank |
| `mon.heron` | 48x48 | Giant Heron: a heron as tall as a house |
| `mon.bog_mother` | 48x48 | Bog Mother: a mound of weed with a kind terrible face |
| `mon.toad_knight` | 32x32 | Toad Knight: a toad in a helmet with a reed lance |
| `mon.lurker` | 32x32 | Marsh Lurker: eyes and a jaw rising from black water |
| `mon.will_o_lantern` | 32x32 | Will-o'-Lantern: a floating lantern carried by nobody |
| `mon.ghost_scribe` | 32x32 | Ghost-text Scribe: a translucent Asteranean scholar writing in the air |
| `mon.regret` | 32x32 | Regret: a grey figure with its face in its hands |
| `mon.sentinel` | 48x48 | Asteranean Sentinel: an elegant ancient construct, half transparent |
| `mon.hydra` | 48x48 | Mire Hydra: a three-headed marsh serpent |
| `mon.unfinished` | 64x64 | The Unfinished: a knight drawn in outline only, pieces of it still blank, made of regrets |
| `mon.spill` | 64x64 | The Spill: a vast black tide of ink with many white eyes (Lamplit superboss) |
| `mon.faded_citizen` | 32x32 | Faded Citizen: a grey townsperson wandering |
| `mon.scraper` | 32x32 | Redactor Scraper: a masked zealot with two pumice blades |
| `mon.expurgator` | 32x32 | Expurgator: a huge masked zealot with a great eraser-hammer |
| `mon.blank_hound` | 32x32 | Blank Hound: a white hound with no features, only an outline |
| `mon.pryce` | 48x48 | Chancellor Pryce: a smooth courtier in a fur collar with a blank mask in his hand |
| `mon.censor_engine` | 48x48 | Censor Engine: a brass machine that inks out what it sees |
| `mon.eraser` | 32x32 | Eraser: a blank-masked mage, hands glowing white |
| `mon.ghost_courtier` | 32x32 | Ghost Courtier: a translucent noble of Asterane with a fan |
| `mon.lost_name` | 32x32 | Lost Name: a floating word that cannot be read, with teeth |
| `mon.erased_thing` | 32x32 | Erased Thing: a creature mostly rubbed out: a smear with claws |
| `mon.footnote_fiend` | 32x32 | Footnote Fiend: a small devil with an asterisk for a head |
| `mon.negative` | 32x32 | Negative: a featureless copy of a person, dark where light should be |
| `mon.draft_horror` | 48x48 | Draft Horror: a monster that was sketched and abandoned: too many limbs, scribbled out |
| `mon.angel` | 48x48 | Marginal Angel: a many-winged figure drawn in a manuscript margin |
| `mon.margin_warden` | 64x64 | The Warden of the Margin: a colossal robed gaoler with a ring of keys that are quills |
| `mon.frozen_word` | 32x32 | Frozen Word: a block of ice with a word inside |
| `mon.hollow_monk` | 32x32 | Hollow Monk: an ashen monk with no face under the hood |
| `mon.white_thing` | 48x48 | White Thing: a shape of pure white, seen only by its outline and its teeth |
| `mon.blank_elemental` | 32x32 | Blank Elemental: a hole in the picture, roughly person-shaped |
| `mon.paladin` | 32x32 | Redactor Paladin: a blank-masked knight in white plate |
| `mon.erasure` | 32x32 | Erasure: a white streak moving through the air, like a rubber across a page |
| `mon.great_white_thing` | 64x64 | The White Thing: the great one: a mountain-sized absence with one eye |
| `mon.errata_shade` | 32x32 | Errata Shade: a shadow of one of the Errata |
| `mon.proof_reader` | 32x32 | Proof-reader: a tall thin figure with spectacles and a red pencil (drawn black) |
| `mon.last_line` | 32x32 | Last Line: a line of handwriting standing up like a snake |
| `mon.unwritten_beast` | 48x48 | Unwritten Beast: a beast of dotted outline |
| `mon.vael` | 48x48 | Vael, the Archivist: a tall spare man in a grey scholar's coat, ink-stained cuffs, calm |
| `mon.vael_crowned` | 64x64 | Vael, the Author: Vael crowned, the pen in his hand, the world going white behind him |
| `mon.editor` | 64x64 | Oblivar, the Editor: a vast robed figure with a blank circle for a face, a pen and a knife |
| `mon.first_giant` | 64x64 | The First Giant: a giant of the First Writing, half mountain (superboss) |
| `mon.proofreader_boss` | 64x64 | The Proofreader: the proof-reader made huge, a storm of correction marks (superboss) |
