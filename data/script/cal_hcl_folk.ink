# Highcalder's people, and the side quests of the city.

[quest hcl_overdue]
name = Overdue
kind = side
region = Caldermark
level = 6
stage 10 = Mistress Quarto of the Athenaeum Stacks wants three overdue books recovered: "Tables of the Tides" (a fishmonger in the Lanternmarket), "A Child's Bestiary" (the Tamsins, in the Low Wards) and "On the Seating of Dukes" (Lady Ottoline Marsh, on King's Hill).
stage 20 = All three books are accounted for, one way or another. Report to Mistress Quarto in the Stacks.

[quest hcl_candle]
name = A Thumb of Wax
kind = side
region = Caldermark
level = 6
stage 20 = You carry a copy of the King's candle, made a finger shorter than the true one, ordered in secret by a clerk from the Keep. Under-clerk Sprote in the Long Hall will pay for it. Princess Rosalind would want to see it. Father Ansel, at the temple on King's Hill, knows what candles are for.

[quest hcl_darkrow]
name = The Dark Row
kind = side
region = Caldermark
level = 5
stage 10 = The four lamps of Dark Row, the walled lane south of the canal in the Low Wards, have not been lit since winter. Old Jory cannot manage the ladder. You are a lamplighter. Stand before each lamp.
stage 20 = Dark Row is lit. Tell old Jory in the Wards, who asked for nothing; or claim the Hall's lighting-fee from Warden Holt at the Lamplighters' Hall, who will then have to send a man every night.

[quest hcl_posy]
name = Violets and Rue
kind = side
region = Caldermark
level = 6
stage 10 = Maud the flower-seller wants a posy carried to Under-clerk Sprote, in the Long Hall of Calder Keep. There is a twist of paper among the stems. She did not mention it.
stage 20 = The posy is delivered. Tell Maud, in the Lanternmarket.
stage 30 = The Chancellor's household has scattered and Sprote with it. Take the posy back to Maud.

# ------------------------------------------------------------------ the Lanternmarket

[npc hcl_crier]
name = The City Crier
sprite = char.villager_m
face = face.folk.villager_m.2
script:
  if aldric_dead
    hcl_crier: Oyez. Oyez. The candle is out. There is no more news. There will be no more news until somebody tells me what to cry.
  elif plume_leaf and plume_stone and plume_dawn and plume_tides and plume_dusk
    hcl_crier: Oyez! By the King's command, bunting on every house! The Lamplighter of Hollowmere returns! The Five Plumes come home to Highcalder! Oyez! ...Is it you? It IS you. Stand still, I want to say I saw you first.
  elif plume_leaf and plume_stone and plume_dawn
    hcl_crier: Oyez! Three of the Five in loyal hands! The muster stands at four thousand! White stains to be reported to the Watch and NOT, I repeat NOT, poked with sticks!
  elif pryce_exposed
    hcl_crier: Oyez! Edmund Pryce, late Chancellor, is proclaimed traitor and Redactor! All orders under his seal are void! The Brindle bridge is open! Her Highness the Princess sits in council! God save King Aldric, whose candle burns yet!
  else
    hcl_crier: Oyez! The west road is closed by order of the Chancellor! The price of cheese is consequently beyond belief! All is well in the north, the Chancellor's office assures us, and no further questions will be cried!

[npc hcl_stall_fish]
name = Barnaby Gudgeon
sprite = char.merchant
face = face.folk.merchant.2
script:
  if q.hcl_overdue == 10 and !hcl_bk_tides
    hcl_stall_fish: "Tables of the Tides"? That's not overdue, that's in USE. How d'you think I know when the Sable boats come up-river? I look in the book. Book says Thursday, I'm on the quay Thursday.
    choice
      "The Athenaeum wants it back."
        hcl_stall_fish: The Athenaeum can want. ...Oh, don't stand there looking like a writ. Let me copy out this month and next on a bit of wrapping, and it's yours. Hold these whelks.
      "Six months overdue. There'll be a fine."
        hcl_stall_fish: A FINE? For reading? No wonder nobody's educated. Here. Take it. It smells of mackerel and it's the better for it.
      "Keep it till the season's done. I'll say you'd moved stalls."
        hcl_stall_fish: Would you? That's handsome. No; no, take it. If I get known for keeping library books they'll never lend me the one about eels.
    give hcl_book_tides
    set hcl_bk_tides
    run hcl_overdue_check
  elif plume_tides
    hcl_stall_fish: Sable boats say there's a lamplighter in Port Sable with a ship of his own. Or her own. Stories lose the particulars round about Gullsworth.
  elif aldric_dead
    hcl_stall_fish: Nobody's buying. You can't sell fish to a city that's holding its breath.
  else
    hcl_stall_fish: Fresh up from Port Sable! Three days fresh! Well. It was fresh three days ago, which is what I said.
    hcl_stall_fish: They say there's a pirate admiral down that coast with a feather on her figurehead that calms the sea. Sailors will say anything. It's the salt.

[npc hcl_stall_books]
name = Mistress Folio
sprite = char.scholar
face = face.folk.scholar.4
script:
  if has bar_letter and q.bar_letter == 10
    hcl_stall_books: What have you... oh. Oh, my. That's a barrow letter. Ghost-text on real vellum, four hundred years if it's a day, seal unbroken. I have a collector in Zahirat who would pay two hundred and fifty for that and never ask where it walked from.
    choice
      "It's addressed to someone. I'll deliver it."
        hcl_stall_books: To a woman four centuries dead? You're a romantic. There's no money in it. ...The Wards, it says? There are Fanes in the Wards. There have always been Fanes in the Wards. Go on, then.
      "Two hundred and fifty. Done."
        take bar_letter
        gold 250
        hcl_stall_books: A pleasure. It will be very well looked after, under glass, by a man who will never read it.
        * You have been paid a great deal for a letter that waited four hundred years to be read and now will not be.
        set bar_letter_end 2
        quest bar_letter 100
        xp 80
      "Not today."
  else
    hcl_stall_books: Second-hand books, third-hand opinions. Ink, lenses, and a charm to keep your tongue from being tied, which I recommend to anyone who must speak to a magister.
    shop hcl_books

[npc hcl_stall_spice]
name = Farid of Tamar
sprite = char.qasrethi_m
face = face.folk.qasrethi_m.0
script:
  if library_burned
    hcl_stall_spice: You were in Zahirat when the Library burned. I can see it on you. No; do not tell me. I have a cousin who was a shelf-boy there. Buy something or go, and forgive me which.
  elif plume_dawn
    hcl_stall_spice: A caravan came in from Tamar singing your name with too many syllables. They say the Calligarch herself stood up for you. She does not stand up for the sunrise.
  elif has_writ
    hcl_stall_spice: South, for Qasreth? The caravan road runs down through the dry hills to the oasis of Tamar. Go no further without water and a guide; the desert has no malice, it simply does not keep accounts.
    shop hcl_spice
  else
    hcl_stall_spice: Tea from Tamar, balm for burns, fire in a flask. In Zahirat they say Caldermark has no cooking, only heating. I am here to help.
    shop hcl_spice

[npc hcl_stall_tinker]
name = Hod Flintpot
sprite = char.dvarrin_m
face = face.folk.dvarrin_m.1
script:
  if plume_stone
    hcl_stall_tinker: HA! The one that walked under Brannoch and out again! My cousin carved it on a tankard. It's a poor likeness. You're taller on the tankard.
    shop hcl_tinker
  elif has_writ
    hcl_stall_tinker: The Deepholds? North-east, where the road stops being polite. Cinderfoot first, at the mountain's foot. The gates of Gravenhold are shut by vote, and when my people vote a thing shut, it has HINGES.
    shop hcl_tinker
  else
    hcl_stall_tinker: Pots mended, pins sold, wards against stone-fall. I came down for the spring trade and the Moot shut the gates behind me. Forty years a citizen and I'm locked out with the tourists.
    shop hcl_tinker

[npc hcl_sylvar_herbwife]
name = Saelith
sprite = char.sylvar_f
face = face.folk.sylvar_f.1
script:
  if jars_smashed
    hcl_sylvar_herbwife: I woke one morning remembering my sister's funeral. I had not known I had forgotten it. I wept all day, and at dusk I was glad. I am told I have you to thank. It is a strange gift. I thank you.
    shop hcl_herbs
  elif plume_leaf
    hcl_sylvar_herbwife: The forest has spoken of you. The news came on the amber-carts. I did not think the Hollow King would give to a human. But then you are not, quite, are you? Forgive me. That was not courteous.
    shop hcl_herbs
  else
    hcl_sylvar_herbwife: Leaf and root, from the eaves of the Thornwald. I have sold here sixty of your years.
    hcl_sylvar_herbwife: Do not stare at my arm; it is not polite. ...It is fading, yes. From the wrist. The years I spent here are going first. I find I do not know which stall was mine before this one.
    if has_writ
      hcl_sylvar_herbwife: You are going to the forest? Go by Mosswater, north and west, and wait to be met. Do not step off the path to be clever. The paths are not where they were.
    shop hcl_herbs

[npc hcl_maud]
name = Maud
sprite = char.elder_f
face = face.folk.elder_f.1
script:
  if q.hcl_posy == 20
    if hcl_posy_read
      hcl_maud: Delivered. And read on the way; don't trouble to deny it, the thread's tied in a granny and I tie a reef.
      hcl_maud: A messenger who reads. That's either useful or it's dead. I've had a think and decided on useful. Here's for the walk.
      gold 60
      hcl_maud: And a word for nothing: if you ever need a thing found that's been mislaid on purpose, there's a shabby door in the south-east corner, by the rubbish. Knock like you owe money.
      rep marginals 1
    else
      hcl_maud: Delivered, and the thread still in my knot. Well, well. An honest pair of hands. You'd be surprised how seldom I meet one. You'd be surprised how seldom I need one.
      gold 90
      give smoke_bomb 2
      hcl_maud: Violets for faithfulness. That's the old language of it. Nobody learns it now.
      rep marginals 3
    quest hcl_posy 100
    xp 120
  elif q.hcl_posy == 30 or q.hcl_posy == 10 and pryce_exposed
    hcl_maud: Gone, has he? And his little clerk after him. I'd heard. I hear most things; it's the flowers, people talk over flowers as if they were deaf.
    hcl_maud: Keep the posy, dear. The paper in it's only a bill now, for a debt that's been called in another way.
    if has hcl_maud_posy
      take hcl_maud_posy
    gold 40
    quest hcl_posy 100
    xp 60
  elif q.hcl_posy == 10
    hcl_maud: Under-clerk Sprote, in the Long Hall. Thin, with a neck like a heron. Put it in his own hand and say "from an admirer". Watch his face; it's worth the climb.
  elif q.mq01 >= 60 and !pryce_exposed and !aldric_dead
    hcl_maud: You've been up at the Keep. Don't look startled; you've King's Hill dust on your boots and nobody goes up there for the view.
    hcl_maud: Do an old woman a kindness. I've a posy wants carrying to a gentleman in the Long Hall, and my knees don't do hills. Under-clerk Sprote. He's expecting something of the sort, though he'll wish he weren't.
    choice
      "Glad to."
        give hcl_maud_posy
        quest hcl_posy 10
        hcl_maud: There's a dear. Violets and rue. Don't shake it about.
      "What's in it?"
        hcl_maud: Violets. And rue. And a sweet thought. Will you carry it or shall I ask the boy?
        choice
          "I'll carry it."
            give hcl_maud_posy
            quest hcl_posy 10
            hcl_maud: Good. Don't shake it about.
          "Ask the boy."
            hcl_maud: The boy can't be trusted past a pie-stall. Well. If you change your mind.
      "I'm no errand-runner."
        hcl_maud: Everybody's an errand-runner, dear. It's only a question of whose.
  elif aldric_dead
    hcl_maud: White flowers only, today. I'll not charge. Take one. Lay it where you like.
  elif plume_leaf and plume_stone and plume_dawn
    hcl_maud: Three feathers in your cap, I'm told. Not by anyone you'd know. Mind who you show them to, dear. Great houses have great cellars.
  else
    hcl_maud: Violets, stocks, sweet william. A flower for your coat? No charge to lamplighters; you're the only ones up as early as I am.
    hcl_maud: I've sold flowers on this corner forty years. You see everything from a flower-stall. Who's courting, who's burying. Who's buying white this spring. A great many people are buying white.

[npc hcl_goodwife]
name = Goodwife Tansy
sprite = char.villager_f
face = face.folk.villager_f.2
script:
  if pryce_exposed
    hcl_goodwife: My husband clerked for Pryce. Came home the night it broke and burned his good coat in the yard. Said it had the man's hand on the shoulder of it, and he could feel it yet.
  else
    hcl_goodwife: Three farthings for an egg! It's the bridge. Everything's the bridge. I asked the Chancellor's man why it's shut and he said "for our protection", and I said from what, and he wrote my name down.

[npc hcl_urchin]
name = Nim
sprite = char.child_f
face = face.folk.child_f.4
move = wander
script:
  if q.hcl_darkrow == 100
    hcl_urchin: Dark Row's lit! We play there now. It's rubbish. It was better when it was haunted.
  else
    hcl_urchin: Give us a penny and I'll tell you a secret. ...No penny? I'll tell you anyway, it's a rubbish secret. The flower lady never sleeps. I've watched. I fell asleep watching.

[npc hcl_bard]
name = Jongleur
sprite = char.bard
face = face.folk.bard.0
script:
  if plume_leaf and plume_stone and plume_dawn
    hcl_bard: I have a new one. "The Lamplighter's Round." Five verses, one per feather, and I've left the last two blank for you to finish. No hurry. But I do eat by this.
  elif saffi_joined
    hcl_bard: "Five to write and one to mend, crown the hand that holds the pen." I get asked for it at every wedding. Nobody knows the second verse. I don't think there is one. I think somebody took it.
  else
    hcl_bard: A ballad? I've "The Candle King", "Black Marisol's Wager", and "Old Tom Nobody", though mothers pay me not to sing that one before dark.

[npc hcl_beggar]
name = Blind Peter
sprite = char.elder_m
face = face.folk.elder_m.0
script:
  hcl_beggar: Alms for a man who can't see. Though I'll tell you for nothing, it's got easier lately. There's parts of this street I can see as well as you can now. The white parts. They look the same to everybody.
  choice
    "Here." if gold >= 5
      gold -5
      hcl_beggar: Aumra keep you legible. ...You walk oddly, you know. No echo off you. Most people, I can hear where they're going to be. You, I can only hear where you are.
    "Not today."
      hcl_beggar: No. It never is.

[npc hcl_watchman]
name = Watchman Dodd
sprite = char.guard
face = face.folk.guard.2
script:
  if aldric_dead
    hcl_watchman: Stay off the streets. I know that's no use. I'm saying it anyway.
  elif pryce_exposed
    hcl_watchman: White stains are to be reported, by the Princess's order. I've a book of them. Eleven in the city. I walk round each one every night and I count the houses either side. So far the houses have stayed the same number. So far.
  else
    hcl_watchman: Move along, or don't, it's a market. Mind your purse near the south-east corner. The door by the rubbish heap isn't a door, officially, and the people who use it aren't people.

[npc hcl_lookout]
name = Idle Fellow
sprite = char.thief
face = face.folk.thief.3
script:
  if rep.marginals >= 5
    hcl_lookout: Evening. Door's on the latch for friends.
  else
    hcl_lookout: Nothing down here but rubbish and a wall. I'm leaning on it for the Corporation. It's a skilled trade.

[npc hcl_horse]
name = Dray Horse
sprite = char.horse
face = face.folk.horse.1
script:
  * A grey dray-horse the size of a small chapel. It breathes on you, warmly, with complete goodwill.

[npc hcl_student_a]
name = Ambrose
sprite = char.scholar
face = face.folk.scholar.2
script:
  if plume_dawn
    hcl_student_a: Is it true about Saffi? That she's... that her aunt is... She used to borrow my notes! I lent my notes to the blood of the Calligarchs and she said my handwriting was "a cry for help"!
  elif saffi_joined
    hcl_student_a: Saffi's gone with you? Then I'm top of the Ember class at last. By default. It doesn't feel the way I thought.
  else
    hcl_student_a: First-years write Kindle five hundred times before they're let near a second glyph. A caret. Up, down. I see it in my sleep.
    hcl_student_a: There's a tale of a lamplighter who learned only that one and could write it a hundred times in a breath. A hedge of fire. The masters say it's a parable about focus. I think they just don't know how he did it.

[npc hcl_student_b]
name = Clemence
sprite = char.mage
face = face.folk.mage.7
script:
  hcl_student_b: Small glyph, small spell. Draw it large and, if you've learned the greater form, that's what answers. Draw it FAIR and it comes out illuminated: stronger, and rather pretty. Draw it like a spider fell in the ink and you get what you deserve.
  hcl_student_b: Dusk and Leaf pull harder under a full moon. Dawn's best at the new. I didn't believe it either until I failed a practical on the wrong night.

[npc hcl_gardener]
name = Old Bartlemy
sprite = char.farmer
face = face.folk.farmer.2
script:
  hcl_gardener: Forty years I've clipped this garden for the Order. Two statues: the Founder, and the one opposite. Don't ask me who the one opposite is. There's a plinth and a name-plate, and the name-plate's blank, and I polish it every Friday same as the other.

# ------------------------------------------------------------------ the Athenaeum Stacks

[npc hcl_librarian]
name = Mistress Quarto
sprite = char.scholar
face = face.folk.scholar.5
script:
  if q.hcl_overdue == 20
    hcl_librarian: Well?
    if hcl_bk_tides
      take hcl_book_tides
    if hcl_bk_dukes
      take hcl_book_etiquette
    hcl_librarian: Tides. Faintly of mackerel; I shall air it. Dukes, spine uncracked, eleven years. I'd fine her for NOT reading it if I could.
    if hcl_bk_best == 1
      take hcl_book_bestiary
      hcl_librarian: And the Bestiary. Somebody has written in it. Under every beast. In pencil, I grant. "Wulf." "Bare." ..."Quillboar", correctly, on the last page. Somebody learned to read in this.
      hcl_librarian: And you took it away from them. Hm. It was my instruction. One doesn't always like to see one's instructions carried out.
      gold 150
      rep lamplit 2
    else
      hcl_librarian: And the Bestiary?
      choice
        "A child in the Wards is learning to read from it. I left it."
          hcl_librarian: You left a library book with a borrower two years in arrears.
          hcl_librarian: ...Is she getting on?
          hcl_librarian: Then it is not overdue. It is working. I shall mark it "on extended loan to a scholar" and anyone who queries the entry may bring the query to me.
          hcl_librarian: You understand what a library is for. That is rarer among magisters than you would hope. Here. This was mine when I was a student.
          gold 120
          give clear_lens
          rep lamplit 4
        "Lost. I'll pay the fine." if gold >= 20
          gold -20
          hcl_librarian: Lost. I see. You are a poor liar, and I approve of your reasons without knowing them. Fine received.
          gold 120
          rep lamplit 2
        "Lost."
          hcl_librarian: Lost. Then two of three, and I pay for two of three.
          gold 80
    quest hcl_overdue 100
    xp 150
  elif q.hcl_overdue == 10
    hcl_librarian: Tides, from the fishmonger. Dukes, from Lady Marsh. The Bestiary, from the Tamsins in the Low Wards. I want the books. I am indifferent to the excuses.
  elif q.hcl_overdue == 100
    hcl_librarian: Sixty thousand volumes and I know where every one is. Most days that is a comfort. This spring I find gaps on the shelves the width of a book, and no slip, and no memory of what stood there. I dust the gaps. It seems only right.
  else
    hcl_librarian: Silence in the Stacks. ...You're Lune's witness. You look like someone who can walk into a house and come out with what they went in for.
    hcl_librarian: I have three books overdue and no porter to send, since my porter has run off to have adventures. Will you fetch them? The Order pays. Slowly, but it pays.
    choice
      "I'll fetch them."
        hcl_librarian: "Tables of the Tides": Gudgeon, the fishmonger in the Lanternmarket. "On the Seating of Dukes": Lady Ottoline Marsh, King's Hill. "A Child's Bestiary": a family called Tamsin, in the Low Wards, through the west arch.
        quest hcl_overdue 10
      "I'm not a bailiff."
        hcl_librarian: No. A bailiff would have said yes.

[script hcl_overdue_check]
script:
  if q.hcl_overdue == 10 and hcl_bk_tides and hcl_bk_dukes and hcl_bk_best
    * That is all three books accounted for.
    quest hcl_overdue 20

[npc hcl_ath_reader]
name = Magister Thessaly
sprite = char.mage
face = face.folk.mage.6
script:
  if saffi_joined
    hcl_ath_reader: An Unwritten person is a contradiction in terms. I proved it in four theorems. I am told one has been walking about the building. I intend to ignore it until it goes away, which, by my proof, it already has.
  else
    hcl_ath_reader: Do not disturb the Fourth Proof. It is very nearly elegant.

[npc hcl_ath_sleeper]
name = Sleeping Student
sprite = char.scholar
face = face.folk.scholar.1
script:
  * Face down in "A Concordance of Storm Glyphs", volume nine. He has drooled on the lightning.

[npc hcl_ath_dvarrin]
name = Runewright Halla
sprite = char.dvarrin_f
face = face.folk.dvarrin_f.3
script:
  hcl_ath_dvarrin: I am here on exchange from Gravenhold to study your "ink". Twenty years of it. My findings: it runs. You people keep your law in something that RUNS.
  if plume_stone
    hcl_ath_dvarrin: They tell me the Wall of Law has blank patches. Stone, blank. I did not believe it until my own beard-tag for my journeyman's oath came up smooth. I have not slept well.
  else
    hcl_ath_dvarrin: At home we carve. A child's first word on a pebble, kept for life. Mine was "no". My mother says it was prophetic.

[npc hcl_ath_lector]
name = Lector Brome
sprite = char.scholar
face = face.folk.scholar.3
script:
  hcl_ath_lector: I lecture on the Scrivener Wars. Nine hundred: Qasreth and Caldermark burning each other's fields with sentences. This Order was founded to keep magic out of kings' hands.
  hcl_ath_lector: It has worked for three hundred years, chiefly because kings have not thought to ask nicely.

[npc hcl_ath_cat]
name = The Stacks Cat
sprite = char.cat
face = face.folk.cat.0
script:
  * A black cat asleep on the returns desk, on top of a slip that says DO NOT PUT THINGS ON THE RETURNS DESK.

# ------------------------------------------------------------------ trade

[npc hcl_orla]
name = Dame Orla Finch
sprite = char.innkeeper
face = face.folk.innkeeper.4
script:
  hcl_orla: The Inkwell Arms. Clean sheets, hot water, and no magisters on the top floor since the incident.
  choice
    "A room."
      inn 25
    "What's the talk?"
      if aldric_dead
        hcl_orla: There isn't any. Listen. A full common-room and you could hear a pin. I've kept an inn thirty years and never been frightened of quiet before.
      elif plume_tides or plume_dusk
        hcl_orla: The talk's all of you, and I've told them you stay here, which you do, and that you tip, which I trust you'll bear out.
      elif pryce_exposed
        hcl_orla: Pryce dined here Tuesdays. Corner table, back to the wall, a single glass of the Tamar red. He once told me my ledgers were the best kept in the city. I was PROUD. I've had the table planed.
      else
        hcl_orla: The King's candle, the price of bread, and whether Greywatch has fallen down a hole. In that order, till the third drink, and then the other way about.
    "The incident?"
      hcl_orla: A second-year, a Storm glyph, and a feather bed. We found most of the feathers.
    "Nothing."

[npc hcl_potboy]
name = Wilkin
sprite = char.child_m
face = face.folk.child_m.1
script:
  hcl_potboy: I'm to say "what'll it be" and not to say what's in the stew. So: what'll it be?

[npc hcl_inn_dvarrin]
name = Borin Coldchisel
sprite = char.dvarrin_m
face = face.folk.dvarrin_m.0
script:
  if moot_swayed
    hcl_inn_dvarrin: The gates are OPEN! By vote! Four hammers to three, and my own cousin the fourth! I am going home, and I am going to walk in through the front, slowly, so everyone sees.
  elif plume_stone
    hcl_inn_dvarrin: You've been under the mountain and I haven't, and I was born there. There's no justice. Sit. Tell me how the Thousand Anvils sounded. Tell me slowly.
  else
    hcl_inn_dvarrin: Factor for the Graven Guild. I came out with a load of rune-iron and the Moot voted the gates shut behind me. "Deepeners." They'd seal the mountain and wait for the world to finish.
    hcl_inn_dvarrin: The High Graver's own niece is camped at the gate at Cinderfoot, serving writs on him by catapult. Now THAT'S a Dvarrin. I'd vote for her for anything.

[npc hcl_inn_caravan]
name = Caravan-master Yusra
sprite = char.qasrethi_f
face = face.folk.qasrethi_f.1
script:
  if library_saved
    hcl_inn_caravan: The Library stands! I heard it at Tamar and bought the whole oasis a round, which at Tamar is water, and expensive. You have the thanks of every literate person south of the hills.
  elif saffi_revealed
    hcl_inn_caravan: The little scholar is the Calligarch's NIECE? I carried that child's trunk from Zahirat three years ago! She tipped me in corrections to my bill of lading!
  else
    hcl_inn_caravan: Forty camels in your Corporation stable, eating at your Corporation's prices. In Zahirat we have a saying: the north is where money goes to catch cold.
    hcl_inn_caravan: There is a sickness in the Great Library, they tell me. Books going white on the shelves. The Calligarch has taken on a physician for it. A soft-voiced man. Clean hands. I did not like to shake one.

[npc hcl_inn_gossip]
name = Mistress Pym
sprite = char.villager_f
face = face.folk.villager_f.1
script:
  if pryce_exposed
    hcl_inn_gossip: I always said there was something about Pryce. I said it to my sister. She says I never said it. She'd say that; she liked him.
  else
    hcl_inn_gossip: They say the King's candle's down to a thumb. They say the Princess rides out alone at night to count villages. They say the Chancellor never sleeps. I say two of those are true, and I'd not care to guess which.

[npc hcl_inn_minstrel]
name = Harper Lowen
sprite = char.bard
face = face.folk.bard.3
script:
  hcl_inn_minstrel: "The Candle King" has eleven verses, one for each king whose candle I can find record of. There ought to be twelve; the tune turns as if for a twelfth. I've stopped being surprised by that sort of thing. I've started leaving the room for it.

[npc hcl_inn_sailor]
name = Bosun Tolly
sprite = char.sailor
face = face.folk.sailor.0
script:
  if has_ship
    hcl_inn_sailor: You've a ship! The Marginal Gains! I heard. I know that hull. She leaks at the third strake and she's lucky as sin. Don't ever paint her.
  else
    hcl_inn_sailor: Up from Port Sable with a cargo. No law there but who's standing on the quay. The pirates have a parliament in a tavern and a flag with a blot on it, and their admiral owes money to a god.
    hcl_inn_sailor: I'm not making it up. I couldn't. I've no imagination; the purser said so.

[npc hcl_armourer]
name = Marian Hale
sprite = char.smith
face = face.folk.smith.7
script:
  if party corwin
    hcl_armourer: Corwin Hale. Nine years, and you walk into my shop in my husband's brother's face and THAT mail.
    corwin: Marian. You look well. The girls?
    hcl_armourer: Grown. Smiths, both. They think their uncle's dead or a legend; I let them pick. Take that shirt off, I'll not have it seen leaving my door. No? Then at least buy something to stand next to it.
  else
    hcl_armourer: Hale and Daughters. My husband's name, my daughters' work. Third-pattern blades in, if you've the arm for them.
  shop hcl_arms

[npc hcl_armour_girl]
name = Joan Hale
sprite = char.villager_f
face = face.folk.villager_f.0
script:
  if party corwin
    hcl_armour_girl: Mother, is that HIM? He's not seven feet tall at all.
  else
    hcl_armour_girl: Mind the rack. Everything on it's sharp except my sister, and she's coming on.

[npc hcl_sorrel]
name = Fenwick Sorrel
sprite = char.scholar
face = face.folk.scholar.0
script:
  hcl_sorrel: Sorrel's Remedies. For wounds, salve. For Ink-weariness, a vial. For death, a phoenix quill, which works more often than not, and I don't ask how.
  if !pryce_exposed
    hcl_sorrel: I've people coming in for something to cure "a feeling of having lost a thing". I sell them strong tea. It doesn't help. But they've been listened to, and that's half of physic.
  shop hcl_apoth

[npc hcl_cougher]
name = Thin Clerk
sprite = char.villager_m
face = face.folk.villager_m.1
script:
  hcl_cougher: I copy for the Chancery. Lately my own hand looks strange to me. As if someone had been practising it.

[npc hcl_marlow]
name = Dick Marlow
sprite = char.merchant
face = face.folk.merchant.0
script:
  hcl_marlow: Marlow's. Bread that keeps, tea that wakes, and a camp-kit that'll get three nights out of one fire. Going far?
  if has_writ
    hcl_marlow: With THAT in your coat? Then you're going very far. Take two of everything. On the road, a camp-fire's where you rest and where your company changes places.
  shop hcl_general

[npc hcl_cook_shopper]
name = Keep's Cook
sprite = char.villager_f
face = face.folk.villager_f.5
script:
  if aldric_dead
    hcl_cook_shopper: I made his broth forty years. I made it this morning. I'd got the bowl out before I remembered.
  else
    hcl_cook_shopper: Broth for His Majesty. It's all he takes. I put a marrow-bone in and tell him it's only barley. Forty years he's pretended to believe me.

[npc hcl_wicke]
name = Mistress Wicke
sprite = char.merchant
face = face.folk.merchant.7
script:
  if aldric_dead
    hcl_wicke: My grandmother poured that candle. Forty years it burned. People will say that's a good candle. It's the only one I ever wanted to see fail slower.
  else
    hcl_wicke: Wicke and Wax. We've poured the crowning-candle for every king since Aldric the Fourth. One candle a reign. It's poor business and the only work I'm proud of.
    hcl_wicke: Don't mind my apprentice. He's been dropping things all week. If he's in love, I hope she's worth the breakages.

[npc hcl_tam]
name = Tam
sprite = char.child_m
face = face.folk.child_m.0
script:
  if q.hcl_candle == 100
    if hcl_candle_end == 2
      hcl_tam: You sold it him. I saw the purse. ...I made it. I can't say anything. But I'll know, every time I look up at that window.
    else
      hcl_tam: It's gone, then? Properly gone? I can sleep. I'll never pour another I can't put my mark on, not for a gold piece. Not for ten.
  elif q.hcl_candle == 20
    hcl_tam: Have you still got it? Don't show me! Get it out of the city, or to someone who'll... I don't know. Somebody who's allowed to know things.
  elif aldric_dead
    hcl_tam: Mistress is crying in the back. I've to mind the shop. I don't know what anything costs.
  else
    hcl_tam: Are you... you came in with the Archmagister's name, I heard. You're not from the Keep? Swear you're not from the Keep.
    choice
      "I'm a lamplighter. From the Vale."
        hcl_tam: A lamplighter. That's nearly a chandler. All right.
      "What's the matter, Tam?"
        hcl_tam: Shh! Not so she hears.
      "I'm in a hurry."
        hcl_tam: Please. One minute. I've nobody.
        end
    hcl_tam: A clerk came from the Keep. Thin, like a heron. Ten gold pieces. He wanted a candle made: the same wax as the King's, same wick, same seal on the foot. I've the moulds. I've watched Mistress do it.
    hcl_tam: Only he wanted it a finger shorter. Than the real one is NOW. He'd measured. He had it on a bit of string.
    hcl_tam: I made it. I didn't think, I just... ten gold. Then I thought. If that goes on the pricket instead of the true one, everybody'll believe the King's nearer gone than he is. And who wants that believed?
    hcl_tam: He's coming for it tonight. I can't give it him and I can't keep it. Take it. Please. You'll know what to do. You've a face that knows what to do.
    give hcl_false_candle
    quest hcl_candle 20

[script hcl_candle_rosalind]
script:
  * You put the short candle in the Princess's hands. She understands it before you have finished the first sentence.
  take hcl_false_candle
  hcl_rosalind: A finger shorter. So that the court wakes one morning and thinks: sooner than we feared. And every lord who has been waiting to see which way to jump, jumps.
  hcl_rosalind: I have spent a year being told I imagine things. Do you know what it is to hold one in your hand?
  if pryce_exposed
    hcl_rosalind: Pryce's last errand, then, and his clerk too frightened to collect. Good. Let him stay frightened.
  else
    hcl_rosalind: Sprote. That is Pryce's creature. I cannot touch the Chancellor on a candle. But I can have every measurement of the true one witnessed at dawn and dusk by three knights, and I can let it be known that I do.
  hcl_rosalind: The boy who made it: is he to be punished?
  choice
    "He's fourteen and he was frightened. He gave it up himself."
      hcl_rosalind: Then he has more conscience than my council. He shall pour my crowning-candle, when the day comes. May it not come soon.
    "That's for you to say."
      hcl_rosalind: It is. I say no. I have real enemies; I need not manufacture small ones.
  gold 150
  rep crown 4
  set hcl_candle_end 1
  quest hcl_candle 100
  xp 180

[script hcl_candle_clerk]
script:
  hcl_pryce_clerk: You have... from the chandler's? The boy sent YOU? Not so loud. Give it here.
  choice
    "Ten gold was the boy's price. Mine's two hundred."
      take hcl_false_candle
      hcl_pryce_clerk: Two hund... yes. Yes, very well. The Chancellor's purse is deep where discretion is concerned. You were never here and nor was I.
      gold 200
      * The clerk tucks the candle inside his gown like a stolen loaf. Up the hall, through the open door, you can see the real one burning. It seems, for a moment, to lean.
      rep crown -4
      rep marginals 1
      set hcl_candle_end 2
      quest hcl_candle 100
      xp 100
    "I only wanted to see who'd reach for it."
      hcl_pryce_clerk: I... I don't know what you mean. I am allergic to beeswax. Good day.
      * He goes the colour of tallow. You keep the candle.

[npc hcl_holt]
name = Warden Holt
sprite = char.elder_m
face = face.folk.elder_m.2
script:
  if q.hcl_darkrow == 20
    hcl_holt: Dark Row? Lit? By whom? ...By you. A country lamplighter, on a Hall round, without a Hall ticket.
    hcl_holt: Well, it's done, and a lit lamp's a claim on the Hall. That's the charter: what's lit must be kept. I'll have to put a man on it. Every night. At a loss.
    choice
      "Then pay the lighting-fee, Warden. It's the charter."
        hcl_holt: Four lamps at thirty. There. You know your charter better than you know your place.
        gold 120
        hcl_holt: ...Thank you. I'd been ashamed of that Row for a year and couldn't see how to un-be. Now I've no choice. It's a relief, having no choice.
        rep lamplit 1
        set hcl_darkrow_end 1
        quest hcl_darkrow 100
        xp 140
      "Never mind. I'll take it up with the Wards."
        hcl_holt: Do. They'll thank you. I'd only have paid you.
  elif osric_taken and !hcl_holt_talked
    hcl_holt: A lamplighter! From the Vale, by your coat. Welcome to the Hall, brother; sister; whichever. Every lamplighter in Caldermark is on our books. What's your round?
    choice
      "Hollowmere. I was apprenticed to Osric Vane."
        hcl_holt: Hollowmere... here. "Hollowmere round, three lamps and the mill bridge." Kept by... hm. Kept by. And apprentice.
        hcl_holt: The clerk's left the name out. Twenty years of entries and the name left out of every one. That's not like old Simm; he was particular.
      "Hollowmere. I keep it alone."
        hcl_holt: Alone? The book says "and apprentice", twenty years running. You can't be the apprentice AND the... well. Books.
    hcl_holt: The ledger's on the stand there, if you care to look. I can make nothing of it.
    set hcl_holt_talked
  else
    hcl_holt: Four hundred lamps in Highcalder and thirty men to light them. We lose a lamp a year to the budget and a man a year to his knees. I've had to let the poor streets go dark. I don't sleep well on it.

[script hcl_ledger]
script:
  * The round-book of the Lamplighters' Hall, open on its stand. You find the page. HOLLOWMERE, in the Tamsin Vale: three lamps and the mill bridge.
  * Twenty years of quarterly entries, each in the same column: "Kept by ________ and apprentice. Oil drawn. Wicks sound."
  * The gap is the same width every time. About the width of two short words.
  if has cal_osric_letter
    * You hold the letter beside it. His hand on the envelope; the gap in the book. They are the same size.
  choice
    "Write his name in."
      * You take the Hall's pen and write OSRIC VANE in the latest gap. The ink sits on the page, wet, black, and stays.
      * It will not bring him back. But the next clerk to turn this page will read a name, and wonder, and for a moment there will be three of you.
      if !hcl_ledger_done
        set hcl_ledger_done
        xp 60
        rep lamplit 1
    "Leave it."
      * You leave the gap. It has been there twenty years, in a sense, and only since last month in another.

[npc hcl_lamper_a]
name = Lamplighter Gil
sprite = char.villager_m
face = face.folk.villager_m.1
script:
  if q.hcl_darkrow == 100
    hcl_lamper_a: Dark Row's on my round now. Some up-country prentice lit it and shamed the Warden. Good. It's a foul walk, but it was fouler knowing it was dark.
  else
    hcl_lamper_a: City lamps are a different beast. Draw too hard on the well under the street and the wick spits ink. You'd not have that trouble in the country.

[npc hcl_lamper_b]
name = Lamplighter Sukey
sprite = char.villager_f
face = face.folk.villager_f.1
script:
  hcl_lamper_b: You carry your own lantern? Dented, too. You want to get that seen to. ...No. Perhaps you don't. Some dents you keep.

[npc hcl_vellacott]
name = Mistress Vellacott
sprite = char.scholar
face = face.folk.scholar.7
script:
  hcl_vellacott: Maps. Drawn from survey, not from hearsay; I walked every league of Caldermark before my hip went.
  choice
    "Where does the road go from here?"
      hcl_vellacott: West, the High Road to Brindleford and the Tamsin Vale. North, the march road to Greywatch. East a short way, the hill of Saint Aumra's Rest.
      hcl_vellacott: Beyond the kingdom: north-west, Mosswater and the Thornwald. North-east, Cinderfoot and the Deepholds of Brannoch. South, over the dry hills, Tamar and all Qasreth. East, the coast road to Port Sable. South-west, the Gloamfen, where I advise boots.
      if !has_writ
        hcl_vellacott: Not that you'll pass a border-post without a writ, this year.
    "Your maps have white patches."
      hcl_vellacott: They do, and I did not put them there. I open a sheet I drew twenty years ago and there is a blank the size of a parish, with my own contour lines running up to its edge and stopping, like a path at a cliff.
      hcl_vellacott: I am a surveyor. I do not leave things out. Something has been at my maps, and I think it has been at the country first.
    "I'd like to buy."
      shop hcl_maps
    "Good day."

[npc hcl_carto_boy]
name = Inky Ned
sprite = char.child_m
face = face.folk.child_m.4
script:
  hcl_carto_boy: I do the sea. Wavy lines. Mistress says when I'm good at the sea I can do a hill.

# ------------------------------------------------------------------ King's Hill

[npc hcl_royal_gardener]
name = Gardener Moss
sprite = char.farmer
face = face.folk.farmer.2
script:
  if aldric_dead
    hcl_royal_gardener: He liked the stocks. I'll keep the stocks going.
  else
    hcl_royal_gardener: His Majesty used to walk here. Now I cut what's best each morning and it goes up to the window. He names them back to me through the Chamberlain. Never gets one wrong.

[npc hcl_knight_drill]
name = Dame Brenna
sprite = char.knight
face = face.folk.knight.7
script:
  if party corwin
    hcl_knight_drill: Shields UP, you... Commander. Ser. I'd heard you were dead of drink in a cattle town.
    corwin: Only wounded. Your left's dropping, Brenna. It dropped at Ashford too.
    hcl_knight_drill: ...Nine years, and that's the first true thing anyone's told me about my left. Squire! Watch this man. This is what a wall looks like when it walks.
  elif aldric_dead
    hcl_knight_drill: We drill. What else is there? A knight who stops drilling has decided how it ends.
  else
    hcl_knight_drill: A front-rank fighter takes the blow meant for the one behind. That's all of it. The rest is polish.

[npc hcl_squire]
name = Squire Tib
sprite = char.child_m
face = face.folk.child_m.0
script:
  hcl_squire: I've been hitting this post since Lady Day. Dame Brenna says the post is winning on points.

[npc hcl_acolyte_sun]
name = Acolyte
sprite = char.priest
face = face.folk.priest.2
script:
  hcl_acolyte_sun: The Temple of the First Hand. Aumra wrote the first word, and the word was a name. Go in; Father Ansel hears anyone. He says a name spoken aloud is harder to lose.

[npc hcl_pryce_footman]
name = Footman
sprite = char.villager_m
face = face.folk.villager_m.3
script:
  hcl_pryce_footman: The Chancellor is not at home. The Chancellor is never at home. I have served this house six years and I have never once seen him eat.

[npc hcl_seal_guard]
name = Crown Serjeant
sprite = char.guard
face = face.folk.guard.0
script:
  hcl_seal_guard: The traitor's house, sealed by the Princess's order. You're the witness? Then go in. She said you'd earned a look. Touch what you like; we've been afraid to.

[npc hcl_lady_stroll]
name = Lady Amabel
sprite = char.noble_f
face = face.folk.noble_f.1
script:
  if pryce_exposed
    hcl_lady_stroll: One dined with that man. One laughed at his little jokes about filing. I have had the dining-chairs burned and I still feel he is sitting in one.
  else
    hcl_lady_stroll: The Princess wears riding leathers to council. Under the gown, but one can tell. Her grandmother did the same, and ran the kingdom thirty years from the saddle. I say nothing. I merely remember.

[npc hcl_old_soldier]
name = Pensioner Rook
sprite = char.elder_m
face = face.folk.elder_m.5
script:
  if party corwin
    hcl_old_soldier: Commander Hale! I was at the Greywatch retreat, ser. I've never said this to a soul. I KNOW we left something behind on that road. I can't tell you what. I only know I've been ashamed nine years and couldn't find the reason.
    corwin: A village, Rook. Harrow's Ford. Forty-one households.
    hcl_old_soldier: ...Harrow's Ford. Aye. There was a bell. Thank you, ser. A man can carry a thing if he knows what it weighs.
  else
    hcl_old_soldier: I sit by the kings' graves of an afternoon. Eleven stones. I count them and it's eleven, and my feet keep trying to walk on to a twelfth.

[npc hcl_ansel]
name = Father Ansel
sprite = char.priest
face = face.folk.priest.3
script:
  if q.hcl_candle == 20 and has hcl_false_candle
    hcl_ansel: What is it you are carrying so carefully? ...Ah. I have blessed the true one every Candlemas for thirty years. This is its shadow.
    hcl_ansel: Someone meant this to be mistaken for a king's life. A wicked use for honest wax. Shall I tell you what a temple does with a candle that was made for a lie?
    choice
      "Tell me."
        hcl_ansel: It burns it for the truth instead. On the altar, to the First Hand, for the King's health, with the doors open, so that anyone may come and see how long a finger of good beeswax really lasts.
        take hcl_false_candle
        * Father Ansel lights the short candle from the altar lamp. It burns steady and clear. By evening half of King's Hill has come to look at it, and to say the King's name aloud.
        give well_water 2
        rep monks 2
        rep crown 2
        set hcl_candle_end 3
        quest hcl_candle 100
        xp 160
      "I'll keep it a while."
        hcl_ansel: As you judge. But do not keep it long. Things made to deceive grow heavy.
  elif aldric_dead
    hcl_ansel: Aldric. Aldric. Aldric. Say it with me. It is the only service I know how to hold.
  else
    hcl_ansel: Welcome. You carry a grief; I can always tell, they stand a little to one side of it.
    choice
      "Say a name for me. Osric Vane."
        hcl_ansel: Osric Vane. Osric Vane. Osric Vane. There. I do not know him, and I have said him three times before the Hand. He is that much harder to lose.
        heal
      "Do the gods hear?"
        hcl_ansel: Rarely and crookedly. I have come to think they are ashamed of something. One does not say so from the pulpit.
      "I only came in from the wind."
        hcl_ansel: That is what it is for.

[npc hcl_temple_widow]
name = A Widow
sprite = char.elder_f
face = face.folk.elder_f.0
script:
  hcl_temple_widow: I light one for my husband every Thursday. Last Thursday I lit it and couldn't think of his face. Just for a breath. I've not been so frightened since he died.

[npc hcl_temple_novice]
name = Novice Piers
sprite = char.monk
face = face.folk.monk.0
script:
  hcl_temple_novice: I am supposed to be contemplating the Open Eye. I keep contemplating lunch. Father Ansel says the Hand wrote lunch as well.

[npc hcl_ottoline]
name = Lady Ottoline Marsh
sprite = char.noble_f
face = face.folk.noble_f.4
script:
  if q.hcl_overdue == 10 and !hcl_bk_dukes
    hcl_ottoline: A LIBRARY book? In this house? I do not borrow. I am lent to. There is a distinction, and people of quality observe it.
    choice
      "'On the Seating of Dukes.' Eleven years, my lady."
        hcl_ottoline: Eleven... that was the year of the Qasrethi embassy. I put the Duke of Ashford below the salt and he has not spoken to me since. I sent for the book the NEXT morning. Much use it was by then.
        hcl_ottoline: I have never opened it. I could not bear to learn how wrong I had been. Hodge! The book. Take it away. Take it away and let me never be seated again.
      "I can see it from here. Propping up the fire-screen."
        hcl_ottoline: Hodge, is that what that is? I thought it was a brick. Give it to the person. One has no use for bricks with opinions.
    hcl_butler: The book, my lady. I have dusted it annually.
    give hcl_book_etiquette
    set hcl_bk_dukes
    run hcl_overdue_check
  elif aldric_dead
    hcl_ottoline: There is no precedence for this. I have looked. Who goes in first, to a room where the King is not?
  else
    hcl_ottoline: You are tracking the Lanternmarket across my carpet. No, stay; one sees so few people who have been anywhere. Is it true the Princess means to raise the muster? In my day we raised an eyebrow, and it sufficed.

[npc hcl_butler]
name = Hodge
sprite = char.elder_m
face = face.folk.elder_m.3
script:
  hcl_butler: Her ladyship is at home to very few. I am at home to no one. It has been a satisfactory arrangement.

[npc hcl_pryce_maid]
name = Hester
sprite = char.villager_f
face = face.folk.villager_f.1
script:
  hcl_pryce_maid: I kept this house six years and I couldn't tell you one thing about him. No letters from family. No portrait. He'd no favourite dish. I used to think: that's what a great man is, all work.
  hcl_pryce_maid: I think now there was just less of him than there is of most people. As if he'd been tidying himself away, a bit at a time, for years.

[script hcl_pryce_desk]
script:
  * The Chancellor's desk. Every drawer is labelled. Every label is in the same small, perfect hand.
  if !hcl_pryce_desk_done
    * In the last drawer, under a false bottom so well made it seems a pity to find it: a list. Villages of the north march, in a column. Each is struck through with a single ruled line. Beside each, a date.
    * You cannot read the names under the lines. You try. Your eye slides off them. But you can count them. There are thirty-one.
    * At the foot of the page, not yet struck: BRINDLEFORD. HOLLOWMERE. HIGHCALDER.
    set hcl_pryce_desk_done
    xp 120
    give ink_flask
    if party corwin
      corwin: Thirty-one. And I thought I was carrying the only one.
    if party saffi
      saffi: He kept a LIST. He ruled the lines with a straight-edge. One: that's monstrous. Two: it's evidence; we take it. Three: I am never going to feel the same about tidy handwriting.
  else
    * Thirty-one ruled lines. Three names waiting.

# ------------------------------------------------------------------ the Low Wards

[npc hcl_w_ratcatcher]
name = Ratcatcher Sim
sprite = char.villager_m
face = face.folk.villager_m.1
script:
  hcl_w_ratcatcher: Rats is down this year. You'd think I'd be glad. But they've not died and they've not moved. They've just... there's fewer. I find the nests, warm, and nobody home.

[npc hcl_w_girl]
name = Jenny Wren
sprite = char.child_f
face = face.folk.child_f.4
move = wander
script:
  hcl_w_girl: That's MY name. Wren. Jenny Wren. You can't have it. ...You can share it. But I had it first.

[npc hcl_w_docker]
name = Canal-man Abel
sprite = char.sailor
face = face.folk.sailor.0
script:
  if aldric_dead
    hcl_w_docker: I've a barge. If it comes to it, I can get twenty down the canal and out by the water-gate. Tell people. Quietly.
  else
    hcl_w_docker: They don't light our lamps and they don't mend our bridges, but by the Hand they collect our rates. Dark Row's been black since winter. Something's moved into it. I hear it drip.

[npc hcl_w_cat]
name = Wards Cat
sprite = char.cat
face = face.folk.cat.1
script:
  * A one-eared tom, sitting on a wall that is slightly too white. He will not sit on the white part.

[npc hcl_w_wellwife]
name = Mother Dunk
sprite = char.elder_f
face = face.folk.elder_f.0
script:
  hcl_w_wellwife: This is the oldest well in Highcalder. Older than the Keep. Older than the walls. My gran said the city was built round it, like a pearl round grit.
  hcl_w_wellwife: Don't look down it at night. I'm not being fanciful. You see the stars in it, and they're the wrong stars.

[script hcl_oldwell]
script:
  * The oldest well in the city. The stone lip is worn in a pattern that might once have been letters. You look down.
  * Very far below there is water, and in the water there is a sky. It is not this sky. It is dark where this one is light, and there are towers in it, faint and tall, where no towers are.
  * The knife on your belt is warm. Then the bucket-chain creaks, and it is only a well.

[npc hcl_w_drunk]
name = Soused Tom
sprite = char.villager_m
face = face.folk.villager_m.3
script:
  hcl_w_drunk: I'm not Old Tom Nobody. People ask. I'm Tom Somebody. Tom Pargeter. I've a wife who'll tell you so at length.
  hcl_w_drunk: I met HIM, though. On the High Road, by the barrows. Grey old fellow, polite. Asked me what his name was. I said, how should I know? He said, that's what everybody says. He said it very tired.

[npc hcl_tamsin_ma]
name = Bet Tamsin
sprite = char.villager_f
face = face.folk.villager_f.4
script:
  if hcl_bk_best == 2
    hcl_tamsin_ma: She's on the bookwyrms now. Sounds it out with her finger. Her father couldn't read his own name on a pay-chit. Whatever you told them at the big library, bless you for it.
  elif hcl_bk_best == 1
    hcl_tamsin_ma: It was theirs by rights. I know it. She's been writing her letters in the hearth-ash since, with a stick. She'll manage. We do.
  elif q.hcl_overdue == 10
    hcl_tamsin_ma: The library book. I knew they'd send someone. My man borrowed it for Posy before he went on the barges, and then he didn't come back off the barges, and I hadn't the heart.
    hcl_tamsin_ma: It's hers to give or keep. Ask her. I'll not have it said a Tamsin hid behind her mother.
  else
    hcl_tamsin_ma: Mind the step, it's the only one we've got. Posy! Company! Put the book down and say good day.

[npc hcl_posy]
name = Posy
sprite = char.child_f
face = face.folk.child_f.1
script:
  if hcl_bk_best == 2
    hcl_posy: "The book-wyrm is a lar-val dragon that eats li-braries." What's larval?
  elif hcl_bk_best == 1
    hcl_posy: I can still do most of them from remembering. Wolf, bear, boar, bat. I've forgot how you spell "wyrm".
  elif q.hcl_overdue == 10
    * A girl of seven or so is sitting under the table with a large book open on her knees, one finger under a word, lips moving. Under every picture, in pencil, in a hand that gets better page by page, somebody has written the name.
    hcl_posy: This is the quillboar. Q, U, I, L, L. It has feathers but it's a pig. Are you taking my book?
    choice
      "It belongs to the library, Posy. They want it back."
        hcl_posy: Oh.
        * She closes it very carefully, squares it up, and holds it out with both hands, the way you would hand over something alive.
        hcl_posy: I didn't tear any. I wrote in it but only in pencil. Dad said pencil doesn't count.
        give hcl_book_bestiary
        set hcl_bk_best 1
      "No. You keep it. I'll square it with them."
        hcl_posy: For always?
        * You tell her: until she has read every page, and then she must take it back herself, and ask for another.
        hcl_posy: I'm on "bookwyrm". There's eleven more after bookwyrm.
        set hcl_bk_best 2
      "I've met a quillboar. It sat on me."
        hcl_posy: It SAT on you? Does it say that in the book? It doesn't say that. Can I write it in?
        * She writes it in. In pencil. "sits on lamp liters."
        * You find you are not going to be able to take this book away.
        set hcl_bk_best 2
    run hcl_overdue_check
  else
    hcl_posy: I'm reading. This is the bat. B, A, T. It's made of paper, it says, and it has writing on its wings, but you can't read it because it won't keep still.

[npc hcl_goody_kerr]
name = Goody Kerr
sprite = char.elder_f
face = face.folk.elder_f.1
script:
  if party corwin and !hcl_kerr_met
    * The old woman looks up from her mending, and looks at Corwin for rather a long time.
    hcl_goody_kerr: I know you, ser. Don't I? You've sat at that table. You ate a great deal and said my pastry was a sound defensive work.
    corwin: Mistress Kerr. I... yes. I came with... I was a friend of your...
    hcl_goody_kerr: Of my what, ser?
    * Corwin looks at the second bed, made up, never slept in. At the small boots by the door, forty years old, kept oiled.
    corwin: ...Of the house, mistress. A friend of the house.
    hcl_goody_kerr: Well, you're welcome in it. I never had children, you know. I keep the other bed aired all the same. A body likes to be ready.
    set hcl_kerr_met
  else
    hcl_goody_kerr: I never had children. I say so because people ask, on account of the second bed. I keep it aired. I couldn't tell you who for. It would feel like a lie to let it go damp.
    if isolde_spared
      hcl_goody_kerr: A woman came by in the spring. Grey, tall, a soldier's walk. She stood at the door and didn't speak, and I said, you'll want feeding, and she ate at that table and I cried the whole time and didn't know why. She's to come back Sundays.

[script hcl_kerr_sampler]
script:
  * A child's sampler on the wall, framed. An alphabet, a house, a crooked dog. At the bottom, where the maker's name is stitched, the thread has been unpicked, every stitch, leaving only the needle-holes.
  * You can count the holes. Six letters. The first might have been an I.
  if party corwin
    corwin: She was nine when she made that. She told me once the dog was meant to be a horse. Don't read it out, lamplighter. Not here. Not to her.

[npc hcl_washer_a]
name = Doll Lather
sprite = char.villager_f
face = face.folk.villager_f.3
script:
  hcl_washer_a: We wash for the Hill. You learn a house from its linen. The Chancellor's? Never a stain. Not ink, not wine, not sweat. Six years. That's not clean. That's something else.

[npc hcl_washer_b]
name = Young Sal
sprite = char.villager_f
face = face.folk.villager_f.5
script:
  if q.hcl_darkrow == 100
    hcl_washer_b: I walk home down the Row now. First time since Martinmas. You don't know what it is, a lit street, till you've had to go the long way round the dark one with the wet washing.
  else
    hcl_washer_b: I go the long way home, by the canal. Not down the Row. There's lamps there but nobody lights them, and things that like that.

[npc hcl_odalys]
name = Odalys Fane
sprite = char.elder_f
face = face.folk.elder_f.5
script:
  if q.bar_letter == 100
    if bar_letter_end == 1
      hcl_odalys: I read it to my granddaughter every night. She's Odalys too. She says he sounds nice. He does. He sounds like a man who meant to come home.
    else
      hcl_odalys: Good day to you. I'm Odalys. Yes, another one. Don't ask me what we're waiting for; nobody's known for two hundred years. We just wait. It's a family that's good at it.
  elif has bar_letter
    hcl_odalys: Odalys Fane. And before you say it's an odd name: it's the only one we've got. Every eldest girl in this family is Odalys. My mother, her mother, back and back. "In case he writes," they'd say. Nobody knew who "he" was any more. It was just what you said.
    * You hold out the letter. "To my Odalys, in the Wards, if I am not back by lambing."
    * She does not take it at once. She wipes her hands on her apron, twice.
    hcl_odalys: Four hundred years. We kept the name four hundred years so the letter would know where to come.
    take bar_letter
    * She breaks the thumb-seal. The writing inside is pale, the way ghost-text is, but it holds still for her.
    "The letter": Odalys. The King has called us to the Downs and I do not think it is a war we win. If I am not back by lambing, the ewe with the black ear is yours, and so is everything else. I never said it right. I am saying it now. Wait for me a little. Not too long.
    hcl_odalys: "Not too long." Oh, you foolish man. We overdid it, rather.
    hcl_odalys: This was hers. It has come down with the name. I think it was waiting to be given to whoever brought the post.
    give ring_will
    set bar_letter_end 1
    rep monks 2
    quest bar_letter 100
    xp 200
  else
    hcl_odalys: I'm Odalys Fane, as was my mother and hers. We've lived in this room since before the canal was cut. We're waiting for something. It's a family joke that nobody remembers what.

[npc hcl_jory]
name = Old Jory
sprite = char.elder_m
face = face.folk.elder_m.1
script:
  if q.hcl_darkrow == 100
    if hcl_darkrow_end == 2
      hcl_jory: I sat at the window last night and watched four lamps burn that I'd given up for dead. I don't mind telling you I blubbed like a prentice.
    else
      hcl_jory: The Hall sends a man down the Row every dusk now. Young Gil. He complains the whole length of it. Music, that is.
  elif q.hcl_darkrow == 20
    hcl_jory: Lit? All four? I can see the glow from here, I thought my eyes were at it again.
    choice
      "It's done. No charge. Lamplighter's courtesy."
        hcl_jory: Courtesy. I've not heard that word on a round in thirty years. There was a prentice from the Vale used to say it, when I was a journeyman; quick hands, pinched a wick like he was shaking its hand. Now what was his...
        hcl_jory: It's gone. But I remember the hands. Here. My ward. It's kept my sleeves from the flame fifty years, and I've no ladder to wear it up.
        give ember_ward
        * You tell him the Row will need lighting again tomorrow, and the day after. Jory looks out at the Wards. "They'll see to it," he says. "They've seen it lit now. You can't make folk un-see a thing."
        rep marginals 2
        set hcl_darkrow_end 2
        quest hcl_darkrow 100
        xp 160
      "I'm going to make the Hall pay for it."
        hcl_jory: Ha! Holt'll choke. Do it. Then he'll have to keep it lit, by charter. That's cleverer than kind, and I'm not sure it isn't kinder.
  elif q.hcl_darkrow == 10
    hcl_jory: Four lamps. East end, mid-wall, the dog-leg, and the far corner. Mind the dog-leg. If a thing wanted to live in the dark, that's where I'd live.
  else
    hcl_jory: That's a lamplighter's coat, or I never wore one. Sit down. Fifty years I kept the Wards' lamps, till my knees gave notice.
    hcl_jory: See that wall across the water? Dark Row. Four lamps. The Hall struck them off the round last winter: "no ratepayers." Nobody's lit them since. People go the long way now, and something's taken up in there that drips.
    hcl_jory: I'd do it myself. I get as far as the bridge and my legs laugh at me.
    choice
      "I'll light them. It's what I'm for."
        hcl_jory: It's what we're for. That's it exactly. Take the short ladder, it's behind the door.
        quest hcl_darkrow 10
      "What drips?"
        hcl_jory: Ink, I think. Spilt lumen. It gathers where there's no light to tell it what shape to be. It doesn't like a lit lamp. Nothing bad does.
        quest hcl_darkrow 10
      "It's not my round."
        hcl_jory: No. It's nobody's. That's the trouble with it.

[script hcl_dark1]
script:
  if q.hcl_darkrow == 10 and !hcl_dark1
    * The east lamp of Dark Row. The font is dry and the panes are furred with soot. You clean, fill, pinch, and draw the caret: up, and down.
    fx flash
    * Light, for the first time since winter. The shadows in the Row draw back a yard, like a tide, and wait.
    set hcl_dark1
    add hcl_darklamps 1
    run hcl_dark_count
  elif hcl_dark1
    * Burning true.
  else
    * A dead street-lamp, furred with soot.

[script hcl_dark2]
script:
  if q.hcl_darkrow == 10 and !hcl_dark2
    * The mid-wall lamp. Somebody has hung a dead rat from the bracket, as a comment. You remove the comment, fill, pinch, and draw the caret.
    fx flash
    * Two. You can see the length of the middle lane now. It is only a lane.
    set hcl_dark2
    add hcl_darklamps 1
    run hcl_dark_count
  elif hcl_dark2
    * Burning true.
  else
    * A dead street-lamp, with a rat on it.

[script hcl_dark3]
script:
  if q.hcl_darkrow == 10 and !hcl_dark3
    * The dog-leg. The lamp here is slick to the touch, and the dark under it is not the ordinary absence of light. It has a surface. It has, when you raise your lantern, two white eyes. Then four. Then a shape like a dog made of spillage.
    battle blot blot inkhound
    if won
      * What is left of them runs down between the cobbles. You wipe the lamp with your sleeve, fill, pinch, and draw the caret with a hand that is very nearly steady.
      fx flash
      * Three.
      set hcl_dark3
      add hcl_darklamps 1
      run hcl_dark_count
    else
      * You back out of the dog-leg. The dark settles again behind you, pleased with itself.
  elif hcl_dark3
    * Burning true. There is a stain on the cobbles under it, shaped like a dog. It is only a stain.
  else
    * A dead street-lamp at a bend in the lane. The dark under it seems thicker than it should be.

[script hcl_dark4]
script:
  if q.hcl_darkrow == 10 and !hcl_dark4
    * The far corner. The last lamp of Dark Row. Fill, pinch, caret: up, and down.
    fx flash
    * Four. From somewhere beyond the wall you hear a shutter open, and a woman's voice say, "Well, I'm blessed."
    set hcl_dark4
    add hcl_darklamps 1
    run hcl_dark_count
  elif hcl_dark4
    * Burning true.
  else
    * A dead street-lamp in a dead end.

[script hcl_dark_count]
script:
  if hcl_darklamps >= 4
    * Dark Row is lit from end to end. It will need a new name.
    quest hcl_darkrow 20

[script hcl_posy_clerk]
script:
  hcl_pryce_clerk: For me? From... an admirer? I have no admirers. I have made a point of it.
  choice
    "Hand it over."
      take hcl_maud_posy
      * He finds the twist of paper at once, as if he had known where it would be. He reads it. His neck seems to get longer.
      hcl_pryce_clerk: "The Footnote sees the candle. The Margin has a price, and your master has not met it." Who gave you this? No. Don't say. If I don't know I can't be asked.
      hcl_pryce_clerk: Take this. For your silence. And tell the admirer the matter is... is in hand.
      gold 60
      quest hcl_posy 20
    "Read the paper first, where he can't see."
      * You turn aside and work the paper out of the stems. A small neat hand:
      "The note": The Footnote sees the candle. The Margin has a price, and your master has not met it.
      * You tuck it back and retie the thread as best you can.
      set hcl_posy_read
      take hcl_maud_posy
      hcl_pryce_clerk: This thread has been retied. ...It doesn't matter. It doesn't matter WHO knows, if she knows. Go away. Here. Go away.
      gold 60
      quest hcl_posy 20
    "Not yet."

# ------------------------------------------------------------------ rubbings

[script hcl_rub_stacks]
script:
  * The end of a shelf in the Stacks, where a brass label has been unscrewed. Under your charcoal the ghost of the engraving comes up:
  "The label": V. E. VAEL, ROYAL ARCHIVIST. HIS GIFT. FOR LIESEL, WHEN SHE IS OLD ENOUGH.
  * The shelf is empty. Nine books' width. Somebody dusts it.
  if !hcl_rub_stacks_done
    xp 50
    set hcl_rub_stacks_done
    if party saffi
      saffi: Vael. He was the best student this house ever had; his marks are still the ones you're measured against. Then one year he's just... not in the registers. I asked the Archmagister who Liesel was. She said "who?" And then she went white, and gave me porter duty.

[script hcl_rub_hall]
script:
  * A pillar in the Long Hall, at about the height of a child's shoulder. Under the polish, cut with something small and determined:
  "The pillar": ROSALIND WAS HERE AND WAS BORED. AGED 8.
  * Below it, in an adult hand, neatly incised: "Noted. A. Rex."
  if !hcl_rub_hall_done
    xp 30
    set hcl_rub_hall_done

[script hcl_rub_temple]
script:
  * The wall beside the last pew. The plaster here is newer. Under it, painted long ago in the old square letters, a line of the creed that no one recites:
  "The wall": AND THE SIXTH, WHO READ WHAT WE WROTE AND TOLD US TRUE.
  * Someone has plastered over it at least three times. It keeps coming through.
  if !hcl_rub_temple_done
    xp 50
    set hcl_rub_temple_done

[script hcl_rub_kings]
script:
  * The kings' plot. Between the eleventh stone and the wall there is a space exactly one grave wide. You rub the turf-line of the wall behind it.
  "The wall": ...DRIC THE SEVENTH. HE WAS KIND TO HIS ENEMIES AND IT WAS HELD AGAINST HIM.
  * The chroniclers count from Aldric the Sixth to Aldric the Eighth without a pause. So does everyone.
  if !hcl_rub_kings_done
    xp 50
    set hcl_rub_kings_done

[script hcl_rub_pryce]
script:
  * The wall behind the Chancellor's bed. Bare, like every wall in the house. You rub it without much hope. Something comes up anyway: not carved, but pressed, as if written on paper held against the plaster, night after night, in the same place.
  "The wall": her name was her name was her name was
  * It does not say what the name was. He had tidied that away too. But he had needed to write the rest.
  if !hcl_rub_pryce_done
    xp 60
    set hcl_rub_pryce_done

[script hcl_rub_row]
script:
  * The dead end of Dark Row. Under the soot, in chalk gone hard as paint, a child's hopscotch grid climbs the wall instead of the ground, and beside it:
  "The wall": FIVE TO WRITE AND ONE TO MEND. CROWN THE HAND THAT HOLDS THE PEN. SIX TO...
  * The rest has been scrubbed away, with real effort, by someone who knew the next line.
  if !hcl_rub_row_done
    xp 40
    set hcl_rub_row_done
