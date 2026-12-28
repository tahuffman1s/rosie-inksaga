# Inksaga: The Palimpsest Crown — Story Bible

Read `WORLD.md` first. This file fixes the characters, their voices, the main quest
chapter by chapter, and the endings. Quest ids and flag names given here are canon;
content files must use them.

---

## 1. The party

Up to four fight at once; the rest wait at camp and can be swapped at any inn or
camp-fire. All of them are adults. Everyone has a **voice**. Dialogue must be recognisable with the
name covered.

### WREN — the hero (id `wren`; the player may rename)
An Unwritten foundling, nineteen, left as a baby in the lamp-oil cupboard of
Hollowmere's lamplighter. Apprentice lamplighter, decent with a sling and a
quill-knife. The player speaks through choices: Wren's lines are **short, plain,
often a choice of three tempers** — *kind*, *wry*, *blunt*. Wren never
monologues. Role: all-rounder; unique command **Rewrite** (later).
- kind: "You don't have to carry that alone."
- wry: "I light lamps. This is a little outside my duties."
- blunt: "Move, or be moved."

### SER CORWIN HALE — "the Rusted" (id `corwin`)
Fifty-six. Once Knight-Commander of Caldermark; resigned nine years ago after the
Greywatch retreat, where he obeyed an order to abandon a village. Drinks at the
Brindleford inn and mends fences. Shield-brother of Dame Isolde. Gruff, dry,
funnier than he intends, guilty to the bone. Calls Wren "lamplighter", later
"lad/lass" never; later "Wren", once, when it matters. Role: tank, cover, taunt.
- "I've had worse. I've had worse this week."
- "A knight is a man who keeps a promise after it stops being convenient. I was
  one, for a while."
- "Don't thank me. Thank the armour. It did the work."

### SAFIYA AL-ZAHIR — "Saffi" (id `saffi`)
Twenty-two. Scholarship student at the Athenaeum from Zahirat; secretly the
Calligarch's niece, run away from a palace. Brilliant, impatient, corrects
people's grammar mid-battle, terrified of being ordinary. Talks fast, in lists.
Role: black mage (Ember, Storm, Rime).
- "Three things. One: that is not a ward, that is a doodle. Two: stand behind me.
  Three: I have never actually done this outside a classroom."
- "I am not showing off. This is simply what competence looks like."
- (quiet) "At home nobody ever told me no. You'd think I'd have liked it more."

### ELOWEN ASHBOUGH (id `elowen`)
Sylvar, two hundred and ten (young). Thornwarden ranger and leaf-singer. Her
skin-script is fading from the wrist upward: she is being *forgotten*, and when
it reaches her heart she will be gone and no one will know. Serene, precise,
quietly furious. Speaks in complete, slightly formal sentences; never
contracts ("I do not", "it is"). Role: healer / archer (Leaf, Dawn).
- "Sit. You are bleeding on a very old root, and it will remember."
- "I am not afraid of dying. I am afraid of never having been."
- "Your people burn so quickly. I find I envy the warmth."

### BRAKKA IRONVOW (id `brakka`)
Dvarrin runesmith, a hundred and four, niece of the High Graver. Built like an
anvil, laughs like a rockslide, will litigate. Carries a maul named *Counter-
argument*. Believes everything can be fixed with the right tool and enough
shouting. Role: heavy hitter, armour-breaker, rune buffs (Stone).
- "HA! Now THAT is what I call a rebuttal!"
- "Ink runs. Stone stays. You want to be remembered? Get carved."
- "I swore on my beard-tags. Do you know what my grandmother would do to me?"

### NIB (id `nib`)
Murkin, age "several". Thief, ballad-monger, self-declared Greatest Jumper of the
Lower Lilies. Speaks in the third person and in bad rhyme. Stole something from
Mister Dele once and has been running since. Underneath: the last of a village
that was erased; he jokes because nobody else remembers it. Role: thief (steal,
speed, debuffs, luck).
- "Nib is not a thief. Nib is a *redistributor of unattended sparkles*."
- "Big folk walk like they are angry at the ground."
- (the one time he says "I") "I had a mother. I'm almost sure."

### MARGINALIA — "Mari" (id `mari`)
A ghost-text young woman of Asterane, twenty when it was scraped, or two thousand. Found on
the Verso. Formal, archaic, startled by ordinary things (rain, bread, dogs).
She is the last Princess-Scribe of Asterane, and she is the one who hid the
Crown. Role: Dusk/Blank mage, time tricks.
- "Is that a *dog*? We wrote about those. I did not think they would be so sincere."
- "Do not pity us. We were very foolish and very happy. Few can say both."
- "I have waited two thousand years for someone I could not read."

### DAME ISOLDE KERR (id `isolde`, optional, late)
Joins only if the side quest *The Struck Name* is completed and she is spared
at Highcalder. Terse. Speaks as if every word costs her. Role: dark knight.
- "I struck my name so that no one could use it against the people I loved. It
  worked. They do not know me."

---

## 2. Structure

Ten chapters (**Quires**). Chapters 2, 3 and 4 may be done **in any order**, and
5 and 6 in either order; side content is open from Chapter 1. The world scales
gently: regions have level bands, but nothing but danger stops a player walking
anywhere. Main quest ids: `mq00` … `mq10`. A quest's stage is the variable
`q.<id>`; `0` = not begun, `100` = done.

| Quire | Title | Region | Lv | New ally | Plume |
|---|---|---|---|---|---|
| 0 | The Blank Morning | Hollowmere | 1–3 | — | — |
| 1 | The King's Peace | Caldermark | 3–10 | Corwin, Saffi | — |
| 2 | What the Leaves Remember | Thornwald | 10–18 | Elowen | Leaf |
| 3 | Ink Runs, Stone Stays | Deepholds | 10–18 | Brakka | Stone |
| 4 | The City of Ten Thousand Scrolls | Qasreth | 10–18 | — (Saffi's arc) | Dawn |
| 5 | The Blotted Flag | Tidewrit Coast, Isles | 18–26 | Nib | Tides |
| 6 | The Moon Reads You | Gloamfen | 18–26 | — | Dusk |
| 7 | The Candle Gutters | Highcalder | 26–30 | (lose the Plumes) | — |
| 8 | The Back of the Page | the Verso | 30–38 | Mari | — |
| 9 | Lastlight | the Pale | 38–45 | (allies gather) | — |
| 10 | Colophon | Mount Colophon | 45–55 | — | — |

---

## 3. The main quest

### Quire 0 — The Blank Morning (`mq00`)
Spring, Hollowmere. Wren wakes late; Osric has already gone to trim the green's
lamps. Tutorial errands: fetch oil from Marta's store, light the three lamps
(first symbol: **Kindle**, two strokes like a roof), chase a quillboar out of the miller's
garden (first battle).

At the well, the water has turned **white**. Old **Tobin Reed**, who has drawn
that well for sixty years, is not there, and nobody knows who Wren means. "The
well-keeper? We've never had one, dear." His cottage is a white square of
ground. Only Wren remembers. Osric goes very still.

> OSRIC: You remember him. Wren, listen to me carefully. *You remember him.*
> OSRIC: I had hoped to be dead of something ordinary before this conversation.

That night he gives Wren a **quill-knife** wrapped in oilcloth (the *Stylus*:
Wren's weapon, and a fragment of the First Pen's shaft, though no one knows it)
and begins to explain. Blank-masked **Redactors** come down the mill road led by
**Mister Dele**. They are not here for the village; they are here for the knife
and for *whoever remembered*.

> DELE: Stet, stet, stet... no. *Dele.* [He draws a line in the air and the
> Moot Oak is not there.]

Osric holds the lane with a glyph Wren has never seen him use, and is taken:
erased from the lane mid-sentence, the lamp he was holding falling with no hand
on it. The village does not remember him by morning. Wren does. Wren leaves by
the mill road with the knife, a lamp, and a letter addressed in Osric's hand to
*Archmagister H. Lune, the Athenaeum, Highcalder*.

Flags: `osric_taken`. Quest ends on leaving Hollowmere.

### Quire 1 — The King's Peace (`mq01`)
**Brindleford.** The bridge is closed; the toll-sergeant wants a writ. In the
Speckled Hen, Ser **Corwin** is drunk, in debt and being leaned on by two
toll-bullies. Help him (fight) or pay his slate (gold); either way he has seen
blank-masks before, at Greywatch, and walks Wren to Highcalder "to see the
bridge keeps its word". Side: the cattle fair, the Wayfarers' Lodge (join).

**The High Road** and **the Barrowdowns** (first dungeon, optional shortcut):
ghost-text bleeding out of old kings' barrows.

**Highcalder.** The letter gets Wren into the Athenaeum. **Saffi** is the porter
on punishment duty; she reads the letter upside down through the envelope.
**Archmagister Hesper Lune** reads it properly and sits down.

> HESPER: Osric Vane. Twenty years, and he writes to me as if we'd had supper
> on Tuesday. ... He says you are *Unwritten*. Do you know what that means?
> HESPER: It means that when I look for your name in the Margin, there is a
> space the shape of a person. It means prophecy cannot find you, and the knife
> cannot find you either. It means you are the only witness the world has.

She explains the Fading, the Redactors, and her fear: someone is gathering the
**Five Plumes**. She sends Wren, with Saffi "to carry the books", to warn the
court. At Calder Keep the dying **King Aldric** listens; **Princess Rosalind**
believes; **Chancellor Pryce** smiles and has the party sent to inspect
**Greywatch Keep**, which has stopped answering letters.

**Greywatch Keep** (dungeon). The garrison is Faded: grey soldiers walking their
rounds, not knowing their names. At the top, Mister Dele, and the first sight of
**Dame Isolde** (not fought): she and Corwin recognise each other.

> ISOLDE: Corwin. You got old.
> CORWIN: You got dead. We held a service. I spoke.
> ISOLDE: I know. I was there. No one could see who I was. It was a good speech.

**Boss: Mister Dele (I).** He flees laughing. In the commander's desk: orders
bearing Pryce's seal. Return: Pryce is exposed (or, if the player warned him,
has fled); Rosalind gives Wren the **Royal Writ** (opens every border) and the
charge: *reach the Plumes before the Redactors do.* Hesper names three within
reach: Leaf, Stone, Dawn.

Flags: `corwin_joined`, `saffi_joined`, `pryce_exposed`, `has_writ`.

### Quire 2 — What the Leaves Remember (`mq02`, Thornwald)
**Mosswater**: humans say the forest has "closed". **Elowen** stops the party on
the path with an arrow in the ground. The Sylvar are forgetting: skin-script
fading, elders unable to read their own arms. The Reeve, Aelin, greets Wren
three times in one audience and does not know it.

The Plume of Leaf lies in the **Hollow King's Root**, but the wardens who know
the way have forgotten it. **Mother Lacuna** has set up as a kindly healer in
the **Weeping Glade**, "taking away what hurts". Elowen's own mother is among
her patients, smiling, empty.

Dungeons: the **Moving Paths** (forest maze), **Lacuna's Cottage** (a larder of
jarred memories; each jar can be returned to its owner: side quests), the
**Hollow King's Root**.

> LACUNA: Oh, don't look at me like that, duck. She *asked*. They all ask. It's
> only the sore ones I take. Look at her. When did you last see a Sylvar smile?
> ELOWEN: That is not my mother smiling. That is a house with the lamps lit and
> no one home.

**Boss: Mother Lacuna.** Choice: smash the jars (memories return, with the
pain: the Sylvar become allies in Quire 9) or let those who chose forgetting
keep it (some thank you; Elowen is cold for a chapter). Deep in the Root the
**Hollow King**, a dead heart-oak's dreaming spirit, gives the Plume to one it
"cannot read". Elowen joins; her fading slows near Wren.

Flags: `elowen_joined`, `plume_leaf`, `jars_smashed` or `jars_kept`.

### Quire 3 — Ink Runs, Stone Stays (`mq03`, Deepholds)
**Cinderfoot**: the gates of Gravenhold are shut by vote of the Moot. **Brakka**
is at the gate serving her own uncle with a writ of grievance, carved on a
slab, by catapult. She knows a way in through the mines.

Gravenhold is splitting. The Wall of Law has **blank patches**: statutes erased,
and Dvarrin who swore by them left with tags that say nothing. High Graver
Dorrin wants to seal the mountain. The Plume of Stone lies under the sleeping
**Wyrm of Brannoch** in the Forge below the Underway. **Dame Isolde** is here
for it too, alone.

Dungeons: **Cinderfoot Mines**, **the Underway**, **the Forge of the Wyrm**.

The Moot must be swayed (three of seven Hammers, each a small quest: a debt, a
duel of riddles, a lost heirloom) or defied. At the Forge, Isolde and the party
arrive together. **Boss: the Forgewyrm** (wakes when the Plume is touched), then
a duel **Corwin vs Isolde** (Corwin alone, scripted to be survivable).

> BRAKKA: Uncle, you can't brick up a mountain against *forgetting*! What'll you
> do, carve "we are still here" on the inside of the door?
> DORRIN: If need be. Stone stays.
> BRAKKA: Stone stays. And who reads it?

Flags: `brakka_joined`, `plume_stone`, `moot_swayed`, `isolde_duel_1`.

### Quire 4 — The City of Ten Thousand Scrolls (`mq04`, Qasreth)
The desert road; **Tamar**; then **Zahirat**, where Saffi goes quiet. The Great
Library has a sickness: books going blank on the shelves, a floor at a time.
**Brother Sallow** is here openly, as a physician to the court, advising the
Calligarch that the "infected" stacks be burned. The Plume of Dawn is sealed in
the **Tomb of the First Calligarch**, and only one of the blood may open it.

Saffi's secret comes out in the throne hall.

> NASRIN: Safiya. You cut your hair.
> SAFFI: Aunt. You've put on a physician.
> NASRIN: You will address me as...
> SAFFI: He's burning the *Library*. I'll address you properly when you're
> behaving like someone who deserves it.

Dungeons: **the Blank Stacks** (the library's lower floors, shelving maze, the
bookwyrms), **the Singing Dunes** (Serrak trial to earn a guide), **the Tomb of
the First Calligarch** (light-and-mirror puzzles in glyph form).

**Boss: Brother Sallow** in the burning stacks. Saffi opens the tomb; **Boss:
the Unread Djinn**, guardian of the Plume. Nasrin, shamed, pledges Qasreth.
Saffi chooses to keep travelling.

Flags: `saffi_revealed`, `plume_dawn`, `library_saved` (if the fire is put out
within the turn limit) or `library_burned`.

### Quire 5 — The Blotted Flag (`mq05`, the coast and isles)
The Plume of Tides was given to the Merrow, who lost it at dice three hundred
years ago to a pirate. It is now the figurehead-charm of the **Admiral of the
Blotted Flag**. **Port Sable**: **Nib** picks Wren's pocket, takes the Stylus,
screams and gives it back ("It *looked* at Nib!"). Mister Dele is in town
looking for Nib.

To see the Admiral you need a ship and a name on the quay: win a ship (card
game, duel, or the honest way: clear **Lantern Rock** lighthouse of the brine
hag and be given the wrecked *Marginal Gains* to repair). Sailing opens the
isles (boat travel on sea pages).

Dungeons: **Lantern Rock**, **the Drowned Quarter**, **Merrowdeep**, **the
Wrecker's Teeth** (pirate fortress).

Admiral **Marisol Vance** will give the Plume to whoever beats her at her own
game (a three-round duel: blades, wits, nerve) or settles her debt with Nix (a
side quest chain). **Boss: Mister Dele (II)** on the burning deck, with Nib's
past: Dele erased Nib's village for a wager.

> NIB: Nib remembers a place with forty lily-houses and a bell.
> NIB: Nobody else does. So Nib made it a song, and the song is very silly, so
> that people will sing it. That is how Nib carries forty houses.

Flags: `nib_joined`, `has_ship`, `plume_tides`.

### Quire 6 — The Moon Reads You (`mq06`, Gloamfen)
**Puddlewick** (comic relief with a cold spot in it: the jumping contest for
mayor; the will-o'-wisps are Faded Murkin). **The Moon Abbey**: the Ashen Monks
read the dead: every soul's story, recited once, then shelved. The lists have
gaps. Blind **Abbot Ferrun** has been expecting Wren.

> FERRUN: I have read ten thousand lives, child. I held yours once. It was a
> blank sheet, and it was *warm*. Someone had only just lifted the pen.

The Plume of Dusk is not hidden. The monks will give it to anyone who can pass
the **Reading**: a trial in the **Sunken Library**, an Asteranean ruin, where
the party walks through ghost-text scenes of the Second Writing and learns the
first half of the truth: *the gods erased Asterane.* Each companion gets a
vision (their fear). **Boss: the Unfinished** (a palimpsest knight made of the
party's regrets).

Ferrun gives the Plume and a warning: all five in one place is what the enemy
wants. Wren now holds every Plume the Redactors lack. Which is the plan.

Flags: `plume_dusk`, `knows_asterane`.

### Quire 7 — The Candle Gutters (`mq07`, Highcalder)
Summons: the King is dying; the Athenaeum will ward the Plumes. The party comes
home to bunting. In the Athenaeum vault **Hesper Lune** takes the Plumes into
her hands, and **Vael** walks out of the shadow behind her.

> HESPER: I buried a husband, Wren. And a son. He has shown me the page where
> I don't. I am so sorry. I am not sorry enough.
> VAEL: Archmagister. Thank you. ... So this is the blank. Do you know, I
> looked for you for nine years. I could not *find* you. It was like trying to
> read the gap between two words.
> VAEL: I am not going to hurt you. I am going to make a world in which no one
> ever does.

The King's candle goes out. Highcalder is struck: districts blanking, the Faded
in the streets. Escape sequence through the **Low Wards** and the **Under-
Calder** sewers with Princess Rosalind. On the bridge: **Dame Isolde**.
**Boss: Isolde.** If *The Struck Name* is complete and Corwin leads, she can be
spared and later joins; otherwise she falls into the river.

Hesper, realising what she has done, holds the gate and is erased. Her last act
is to throw Wren a key: to the oldest well in the city, a **thin place**.

Flags: `plumes_lost`, `aldric_dead`, `hesper_erased`, `isolde_spared`.

### Quire 8 — The Back of the Page (`mq08`, the Verso)
*(The player turns the reader upside down.)* The Verso: pale ground, dark sky,
Highcalder mirrored as **Asterane-Beneath**. Everything erased is here: Tobin
Reed drawing water from a well that flows upward; the Moot Oak; Nib's village;
**Osric**, who has been organising the erased into something like a town.

> OSRIC: Wren! You look terrible. Sit down. Have you eaten? ... No, I suppose
> there's the matter of the end of the world. After that, then.

**Mari** finds the party: the last Princess-Scribe, who hid the **Palimpsest
Crown** from the gods. The second half of the truth: Oblivar refused to erase
Asterane and was bound for it. Vael does not have the Crown yet; he needs it,
and it is here.

Dungeons: **Asterane-Beneath**, **the Archive of Unsent Letters**, **the Deep
Margin**. In the Deep Margin the party speaks with **Oblivar** himself.

> OBLIVAR: I read every draft. I am the only one who ever did. Do you know what
> every one of them has in common, little blank? The crying.
> OBLIVAR: He will take the Crown and write a kind world. And it will cry too.
> And I will be so *tired*.

**Boss: the Warden of the Margin.** Mari gives Wren the Crown (it will not sit
on anyone who can be read). Then Mister Dele (III, final) comes for it and Nib
gets his due. Vael, through a rent in the page, takes the Crown anyway, at the
cost of Mari stepping onto the Recto, where she begins to fade. The erased
cannot follow yet. Osric stays to lead them: "Somebody has to keep the lamps."

Flags: `mari_joined`, `crown_taken`, `met_oblivar`, `dele_dead`.

### Quire 9 — Lastlight (`mq09`, the Pale)
The gathering. Every earlier choice comes due: the Sylvar march if the jars were
smashed; the Dvarrin if the Moot was swayed; Qasreth if the Library was saved;
the Blotted Flag if the Admiral was dealt with fairly; the monks regardless.
Each ally closes one of the Pale's hazards and adds a war-asset (`allies` 0–5).

**Lastlight**, the final town. **The Ashen Monastery**: the true list of the
erased, and Wren's own page: **Wren was Liesel Vael's name-day gift**. Vael,
grieving, tried to *write a child* with a stolen scrap of the First Pen, failed
(no True Name would take), and left the result at a lamplighter's door. Osric
knew. Wren is not his daughter's replacement; Wren is a person nobody wrote,
written anyway. Vael does not know Wren lived.

Dungeons: **the White Road**, **the Ashen Monastery**, **the Frozen Sentence**
(a glacier of unfinished words). **Boss: Brother Sallow (II)** if he lived, and
**the White Thing**.

Flags: `allies` (variable), `knows_origin`.

### Quire 10 — Colophon (`mq10`, Mount Colophon)
The mountain is a spiral of every place in the game, blanked, replayed in
white. The Errata who live are fought again. At the **Last Page**: Vael,
crowned, pen in hand, the world behind him going white line by line.

> VAEL: You. The gap. I know you now. I *made* you. I wanted her back so badly
> that I tried to write her, and I got... a space the shape of a person.
> VAEL: I left you where it was warm. It was the last kind thing I did.
> (kind)  WREN: It was enough. Come down.
> (wry)   WREN: You were a terrible father for about a week. Osric did the rest.
> (blunt) WREN: Then you know I can't be erased. Put it down.

**Boss: Vael, the Lord Redactor** (three phases: the Archivist; the Author, who
rewrites the battlefield; the Father, who stops fighting at 1 HP). When Vael
falls the Crown does not; **Oblivar** rises through the Last Page into the
Crown's emptiness. **Final boss: the Editor** — who each turn *strikes* a
command from the battle menu until the player has only **Rewrite** left.

### Endings (the player chooses at the Last Page; the Crown fits only Wren)
1. **Stet** ("let it stand"). Wren breaks the Crown. The world keeps its griefs
   and its dead. The erased stay on the Verso, but the thin places stay open:
   people can visit. Osric keeps the lamps beneath. Quiet, adult, the default.
2. **Rewrite.** Wren wears the Crown and writes the kind world. Epilogue walk
   through a Hollowmere where nobody ever died, and nobody remembers Wren, and
   Liesel Vael is nine and waves from the mill bridge. Beautiful and wrong.
3. **Palimpsest** (true ending: requires `allies >= 4`, `met_oblivar`, Old Tom
   Nobody's name returned, and Isolde spared). Wren writes one line with the
   Crown and then breaks it: *"Let both sides be read."* Recto and Verso become
   one page with two texts. The erased come home, as ghost-text among the
   living; Asterane's towers stand faint over Highcalder at dusk. Oblivar is
   unbound and, for the first time, has nothing to correct. Mari sees rain.

---

## 4. Side content (summary; details in the region files)

- **Guild lines**, ten quests each: Wayfarers' Lodge (bounties, the Barrow King),
  Lamplit Order (glyph hunts, the forbidden Blank school), the Marginals (heists;
  who is the Footnote?).
- **Companion quests**: Corwin *The Struck Name* (Isolde), Saffi *Marginal Notes*
  (her mother's annotated books), Elowen *The Longest Arm* (her script), Brakka
  *Counter-argument* (a lawsuit against a mountain), Nib *Forty Houses*, Mari
  *The Sincere Dog*.
- **Old Tom Nobody**: find the erased man's name across six regions.
- **The Jars** of Mother Lacuna: return twelve memories.
- **Glyph stones**: thirty hidden glyphs to learn, found by *rubbing* walls.
- **The Arena** in Zahirat, **cards** in Port Sable, **the jumping contest** in
  Puddlewick, **fishing** nowhere (Brakka forbids it: "It's not a sport, it's
  waiting").
- **Radiant bounties** from every Lodge board, generated without end.
- **Superbosses**: the Barrow King, the Spill, the First Giant, the Proofreader.
