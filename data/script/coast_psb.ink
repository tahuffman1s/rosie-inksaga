# Port Sable: its people, its rubbings and its side quests.

# ------------------------------------------------------------------ quests

[quest psb_q_cards]
name = The Drowned King
kind = side
region = Tidewrit Coast
level = 20
stage 10 = Captain Fenn never loses a hand he needs. Sprat, the card-sharp at the Blotted Flag, swears Fenn's old marked deck was walled up in the Drowned Quarter when the sea took Cordwainers' Lane. The Quarter is entered from the sunken houses at the south-east corner of Port Sable.
stage 20 = You have a deck with far too many Drowned Kings in it. Show it to Fenn at the Blotted Flag, if he still has a ship to lose; or let Sprat have it.

[quest psb_q_manifest]
name = Every Third Line
kind = side
region = Tidewrit Coast
level = 19
stage 10 = Tally-clerk Quoy at the Harbour Office has "lost" the manifest of the brig Patience. He thinks it went into the Drowned Quarter with the night-soil. Someone living down there may have fished it out.
stage 20 = You have the manifest. Every third line of it has gone white. Quoy wants it back quietly, to fill the gaps with something plausible. The Moot's clerk, in the Harbourmoot, would file it as it is.

[quest psb_q_cylinder]
name = The Third Verse
kind = side
region = Tidewrit Coast
level = 22
stage 10 = Doctor Pell of Low Street has spent eleven years trying to take down a Merrow song. Carry her wax cylinder to Merrowdeep and get someone there to sing into it.
stage 20 = The nurse of the Merrow pools sang a lullaby into the cylinder, and asked that it never be written down. Doctor Pell is waiting in Port Sable.

[quest psb_q_bell]
name = The Bell Under the Water
kind = side
region = Tidewrit Coast
level = 21
stage 10 = Widow Anstice hears the bell of drowned Saint Aumra's ringing at night, as her husband the verger used to ring it. Find out who is ringing it: the chapel lies at the bottom of the Drowned Quarter.
stage 20 = The bell is quiet. Take the verger's bell-rope to Widow Anstice, in the narrow house east of the Long Stair.

[quest psb_q_stew]
name = Forty-Fathom Stew
kind = side
region = Tidewrit Coast
level = 18
stage 10 = Cook Barnaby is trying to make a stew he cannot remember the recipe for. He wants two Sable smoked eels, two pickled whelks (the Fish Hall sells both) and a gull's egg, which a child in Gullsworth is said to collect.
stage 20 = Barnaby has what he asked for. Come back when the pot has had time.

[quest psb_q_poet]
name = A Missing Verse
kind = side
region = Tidewrit Coast
level = 18
stage 10 = The poet at the Tarred Gull has lost the last verse of "The Sable Roll", a shanty everyone knows. Ask about the town for anyone who remembers how it ends: the old salt on the north pier, the fishwife in the market, the singer outside the Blotted Flag.
stage 20 = Nobody can sing the last verse. Everybody can hum it. Tell the poet.

# ------------------------------------------------------------------ the streets

[npc psb_watch_gate]
name = Harbour Watchman
sprite = char.guard
face = face.folk.guard.2
script:
  if plumes_lost
    psb_watch_gate: Highcalder's gone white, they say. Whole wards of it. We had carts through this gate all night and nobody on them would say where they were from. I don't think they knew.
  elif plume_tides
    psb_watch_gate: You're the one the Admiral's fleet burned over. Don't look at me, I've no opinion. I've a halberd and a pension. Pass.
  elif q.mq05 >= 30
    psb_watch_gate: Two in grey came through asking after a frog. I said, which frog, and they described one, and I said I'd never seen him, which is true of whichever frog I look at next.
  else
    psb_watch_gate: Port Sable. No toll, no writ, no king. If you show me a royal seal I'm obliged by ancient statute to laugh.
    psb_watch_gate: Moot's up the hill. Trouble's down it. The inn's on your left and is neither.

[npc psb_redactor_asker]
name = A Traveller in Grey
sprite = char.redactor
face = face.folk.redactor.1
script:
  psb_redactor_asker: Good day. We are making an inquiry. A Murkin. So high. A waistcoat of lily pads, a habit of rhyme. He has an item belonging to our employer. There is a reward, and it is generous, and it is the only generous thing about us.
  if party nib
    * Nib has become, by an effort of will, a rain-barrel.
  choice
    "Never seen him."
      psb_redactor_asker: No. Nobody has. It is a town of people who have never seen things. We find that restful. We shall ask again tomorrow, and the day after, until someone tires.
    "Who's your employer?"
      psb_redactor_asker: A gentleman of the theatre. He marks, he cuts, he improves. He would improve you, I think, if he had the leisure.
    "He's with me. And you're leaving."
      psb_redactor_asker: Ah. Then the reward is unnecessary, and so, regrettably, are you.
      battle redactor_censor censer_priest redactor_acolyte redactor_acolyte
      if won
        * The masks crack like plates. There are no faces under them to be sorry.
        set psb_askers_gone
        xp 500
        if party nib
          nib: The lamp-person FOUGHT for Nib. In the market. In front of the whelks. Nib is going to be unbearable about this.

[npc psb_fishwife]
name = Goody Marrable
sprite = char.villager_f
face = face.folk.villager_f.5
script:
  if q.psb_q_poet == 10 and !psb_poet_fish
    psb_fishwife: The Sable Roll? Course I know it. Sang it gutting herring since I was six. "Oh the tide came up on Cordwainers' Lane..." and round, and round, and then the last verse, the one about the...
    psb_fishwife: About the. Hm. I can feel it. It's got a ship in it. It's got a ship's NAME in it, that's the rhyme. I've sung it ten thousand times. Where's it gone?
    set psb_poet_fish
    run psb_poet_count
  elif plume_tides
    psb_fishwife: Herring's up a penny since the fleet burned. Everything's up a penny. If the world ends it'll be up a penny first.
  else
    psb_fishwife: Fresh in on the dawn boats! Well. Fresh in on the boats that came in. There's fewer every week with the Rock dark. My man goes out by day only and says his prayers by the hour.
    if isl_hag_dead
      psb_fishwife: Not now, though! Light's back. He went out last night and came in singing. I had forgotten he could. He can't, but I'd forgotten.

[script psb_poet_count]
script:
  if psb_poet_fish and psb_poet_salt and psb_poet_bard and q.psb_q_poet == 10
    * Three people, and not one of them has the last verse. All three can hum it.
    quest psb_q_poet 20

[npc psb_child_pip]
name = Pip
sprite = char.child_m
face = face.folk.child_m.1
move = wander
script:
  if nib_joined and !plume_tides
    psb_child_pip: I know who the grey men want. I'm not saying. He gave me a button once and said it was a doubloon and I KNEW it was a button and I kept it anyway.
  elif isl_hag_dead
    psb_child_pip: The light's back on! I counted it. Every nine breaths. I stayed up to make sure it kept doing it.
  else
    psb_child_pip: Do you know there's a street under the water? Cordwainers' Lane. You can see the chimneys at low tide. My gran was BORN down there. In the dry, I mean. Before.

[npc psb_old_salt]
name = Old Bartholomew
sprite = char.sailor
face = face.folk.sailor.0
script:
  if q.psb_q_poet == 10 and !psb_poet_salt
    psb_old_salt: The Roll? I sang lead on the Roll before your father was a worry. Seven verses. A ship to each verse, every one lost off this coast, so's they'd not be forgot.
    psb_old_salt: First the Merry Widow. Then the Patience, the old one. The Calder Rose, the Unwise, the Second Wind, the Betsy Gray. And the seventh...
    * He stops with his mouth open. A gull lands on the pier, considers him, and leaves.
    psb_old_salt: I've sung seven verses all my life. I know there's seven. I've the breath left over for it. But there's six ships. Count 'em. Where's my seventh ship?
    set psb_poet_salt
    run psb_poet_count
  elif has_ship
    psb_old_salt: That's yours, is it? She'll do. Talk to her. Not orders. Just talk. They go better for a bit of news.
  else
    psb_old_salt: I sit at the end of the pier so there's nothing between me and the sea but my opinion of it. Sixty years. It's never once asked.
    psb_old_salt: You'll want a ship. Everyone who walks out this far wants a ship or wants to jump. You've not the face for jumping.

[npc psb_porter]
name = Quay Porter
sprite = char.villager_m
face = face.folk.villager_m.0
script:
  if plume_tides
    psb_porter: Half the Flag's hulls came limping in here scorched. I've carried more burnt rope this week than I've had hot dinners. The Admiral tips, I'll give her that.
  else
    psb_porter: Mind your backs! Cask coming through. Don't know what's in it. Never know what's in it. That's not porters' business; porters' business is that it's heavy.
    psb_porter: The brig Patience has been tied up a fortnight with her hatches sealed. Tally office won't clear her. Something about the paperwork having gaps.

[npc psb_quarter_watch]
name = Quarter-Warden Shale
sprite = char.guard
face = face.folk.guard.3
script:
  if q.psb_q_bell == 100
    psb_quarter_watch: Bell's stopped. First quiet night-watch I've had in a year. I thought I'd like it better than I do.
  else
    psb_quarter_watch: This is the edge of the Drowned Quarter. Sixty years ago it was the Cordwainers' ward, till the sea-wall went in one night and took four streets and a chapel.
    psb_quarter_watch: I'm not here to stop you. I'm here to count who goes in, so that when the Moot asks how many didn't come out, I've a number. There's things in the water. There's also people, which is worse; they live there because nobody collects rent.
    if !night
      psb_quarter_watch: Come by after dark sometime and listen. There's a bell. There's no bell-ringer. I've stopped reporting it.

[npc psb_nix_crier]
name = Brother Chance
sprite = char.monk
face = face.folk.monk.3
script:
  psb_nix_crier: Friend! Have you considered that you might be wrong? About everything? Nix has. Nix considers it hourly. Come in and be uncertain with us.
  choice
    "What does Nix ask of people?"
      psb_nix_crier: A coin on the altar and no complaints about how it lands. That's the whole creed. The other gods have books. Ours has a shrug.
    "I've met the gods' handiwork. I've questions."
      psb_nix_crier: Then you're the first honest pilgrim this month. The Blot was the one that spilled, they say, when the First Pen was dipped too deep. Every accident since is family. Including, between us, the sea.
    "Not today."
      psb_nix_crier: "Not today" is a bet, friend. Everything's a bet. I've put a penny on your coming back.

[npc psb_flag_bard]
name = Kit Larkspur
sprite = char.bard
face = face.folk.bard.1
script:
  if q.psb_q_poet == 10 and !psb_poet_bard
    psb_flag_bard: The Sable Roll's my bread. Seven verses, seven wrecks; I get a penny a verse and tuppence if they cry.
    psb_flag_bard: And for a month now I've been getting to the end of the sixth and playing the seventh on the fiddle alone, because the words aren't THERE. The tune is. My fingers know it. I thought I was going soft. Then I asked round and nobody has it. Not one.
    psb_flag_bard: A whole ship's gone out of the song. Which means, I think, a whole ship's gone. And we none of us know which.
    set psb_poet_bard
    run psb_poet_count
  elif plume_tides
    psb_flag_bard: I've a new one. "The Burning of the Debt." Twelve verses and the Admiral's in nine of them, laughing. She's paid me not to sing the other three.
  elif nib_joined
    psb_flag_bard: That's Nib you've got. Careful. He'll teach you a song about forty houses and a cracked bell, and it's the daftest thing you ever heard, and you'll be singing it at funerals. I don't know how he does it. I'm the professional.
  else
    psb_flag_bard: This door's the Blotted Flag. Inside, every captain of the league not presently at sea, drowned or sober. I play outside because inside they throw things, and outside they have to aim.

[npc psb_cat]
name = The Harbour Cat
sprite = char.cat
face = face.folk.cat.0
script:
  * The cat is sitting with great concentration in front of a patch of cobbles that are a little whiter than the rest. It does not look round. There may have been a fish-stall here. There may have been a person at it.
  if party elowen
    elowen: It is waiting to be fed by someone. It does not know who any more. It only knows the hour.

[npc psb_spice_merchant]
name = Farid of Tamar
sprite = char.qasrethi_m
face = face.folk.qasrethi_m.0
script:
  if party saffi
    psb_spice_merchant: Peace on your house... Forgive me. You have the look of the Zahir line about the eyes. No, no, I say nothing, I saw nothing, I sell pepper.
    saffi: You sell it at four times the Zahirat price.
    psb_spice_merchant: And there is the Zahir line about the mouth.
  elif library_burned
    psb_spice_merchant: You have heard about the Library. Of course. I had a cousin who was a page-turner on the ninth stack. He writes that he is well and has nothing to turn.
  else
    psb_spice_merchant: Pepper, saffron, salt of the white pans! I came up the coast road for one season, eleven years ago. The sea is a terrible thing. It is a desert that has learned to move. I cannot stop looking at it.

[npc psb_town_crier]
name = The Moot's Crier
sprite = char.villager_m
face = face.folk.villager_m.5
script:
  if plumes_lost
    psb_town_crier: Hear ye! The King of Caldermark is dead and his city is... the Moot has not agreed on the word. Hear ye: something has happened to Highcalder. The price of passage north is suspended. The price of passage south has tripled.
  elif plume_tides
    psb_town_crier: Hear ye! The fleet of the Blotted Flag burned at anchor off the Teeth! The Admiral lives! The Moot expresses concern, relief, and the usual harbour dues!
  elif isl_hag_dead
    psb_town_crier: Hear ye! The light on Lantern Rock is LIT! Night pilotage resumes at the customary fee! The Moot thanks a person or persons it has entered under "sundries"!
  else
    psb_town_crier: Hear ye! The light on Lantern Rock remains out! Masters enter the roads by day ONLY! The Moot offers a hull in salvage to any who relight it, and its condolences to any who try!
    psb_town_crier: Hear ye further: persons in grey making inquiries are NOT officers of the Moot and need not be answered, fed or believed!

[script psb_rub_headland]
script:
  * Under the lichen, the cliff-face has been cut with a line of marks: not letters. Notches, long and short, running east. A tide-table, kept by scratching, for nine hundred years' worth of tides.
  * The last notch is fresh. Somebody is still keeping it.
  if !psb_rub_headland_done
    * Lower down, in a different hand, small enough to miss: "The sea is what the page floats on. Mind the edge."
    xp 300
    give seed_wit 1
    set psb_rub_headland_done

# ------------------------------------------------------------------ the Tarred Gull

[npc psb_innkeeper]
name = Dorcas Whelk
sprite = char.innkeeper
face = face.folk.innkeeper.4
script:
  psb_innkeeper: The Tarred Gull. Beds are dry, sheets are mostly dry, and the stew is my brother-in-law Barnaby's so I take no responsibility. Twenty-five the night.
  choice
    "A room."
      inn 25
    "What's the news on the quay?"
      if plume_tides
        psb_innkeeper: You are, by all accounts. I've had three captains in here saying they were on the deck of the Debt when it burned, and by my count the deck would have sunk under them.
      elif q.mq05 >= 30
        psb_innkeeper: Grey cloaks asking after a Murkin. I told them all frogs look alike to me. One of them wrote that down. I don't think he'd met a joke before.
      else
        psb_innkeeper: Rock's dark, pilots are scared, the brig Patience can't land a cargo for paperwork, and my poet in the corner hasn't paid since he lost his verse. A normal week, bar the poet.
    "Nothing."

[npc psb_guest_dvarrin]
name = Hod Saltbraid
sprite = char.dvarrin_m
face = face.folk.dvarrin_m.3
script:
  if party brakka
    psb_guest_dvarrin: Ironvow! Dorrin's niece, in a tavern that MOVES when the tide comes in! Does your uncle know you're keeping company with water?
    brakka: My uncle knows what I carve on his door. Sit down, Hod. You owe my aunt for a grindstone; it's on your left braid, I can read it from here.
  elif moot_swayed
    psb_guest_dvarrin: Word from home: the gates are open and the Hammers are arming. Never thought I'd see it. I'm selling up here. A Dvarrin ought to be standing on rock when it matters.
  else
    psb_guest_dvarrin: Salt. I buy salt. Twenty years I've come down out of Brannoch to this wet town for salt, and every year it's a little damper and the contracts are a little vaguer.
    psb_guest_dvarrin: They write their bargains in INK here. On PAPER. In a town where the air is one part sea. I carve mine on the bar. Dorcas charges me for the bar.

[npc psb_guest_poet]
name = Ellis Thrum
sprite = char.bard
face = face.folk.bard.0
script:
  if q.psb_q_poet == 100
    psb_guest_poet: They're singing it. My verse. The one about the gap. I heard a girl on the fish-quay get it wrong this morning, which is how you know a song's alive.
  elif q.psb_q_poet == 20
    psb_guest_poet: Well? Did anyone have it?
    choice
      "Nobody. But everybody can hum it."
        psb_guest_poet: Hum it. Yes. The shape's still there. Like a bed someone's just got out of.
      "There were seven ships. Now there are six. One's been erased."
        psb_guest_poet: Erased. Not sunk; sunk we could sing. Sunk is what the song is FOR.
      "The verse is gone. Write another."
        psb_guest_poet: You make it sound like mending a net. ...Perhaps it is like mending a net.
    psb_guest_poet: Then I can't restore it. I'm not clever enough to remember what the whole town's forgotten. But I can do the other thing. I can write the seventh verse about the seventh verse. "And one more went, we know not which, we only know the tune." How should it end?
    choice
      "\"...so sing her home regardless, boys, and leave a lamp for one.\""
        psb_guest_poet: Leave a lamp. Oh, that's kind. That'll make the widows cry; that's tuppence a verse.
      "\"...she owes us for the chorus still, and never paid for none.\""
        psb_guest_poet: Ha! They'll roar that in the Flag. A ship that skipped out on her own shanty.
      "\"...and if you took her, hear us now: we noticed she was gone.\""
        psb_guest_poet: ...That's not a line, that's a threat. I'll keep it exactly as it is.
    * Ellis Thrum writes for some time, lips moving. He has ink on his nose when he looks up.
    psb_guest_poet: Take this, it's all a poet has: other people's luck. A captain left it on the table instead of paying.
    give lucky_coin
    gold 150
    xp 500
    quest psb_q_poet 100
  elif q.psb_q_poet == 10
    psb_guest_poet: Old Bartholomew on the north pier. Goody Marrable in the market. Kit Larkspur outside the Flag. If the three of them haven't got it between them, it isn't in Port Sable.
  else
    psb_guest_poet: Do you sing? No. Don't, I only meant: do you know "The Sable Roll"? Everyone does. Seven verses, a wreck to each.
    psb_guest_poet: I was copying it fair for the Moot's book. I got to the end of the sixth, dipped my pen, and there was nothing to write. I KNOW that song. I learned it before I could walk. And the last verse is a white room in my head.
    choice
      "I'll ask around for it."
        psb_guest_poet: Would you? I'm ashamed to. A poet who's lost his own town's shanty. Try the old ones; old people keep songs the way they keep string.
        quest psb_q_poet 10
      "That might be more than forgetfulness."
        psb_guest_poet: Don't. I've thought it. I've thought it at three in the morning. Ask about for me. If it's only me, I'm a fool. If it's everyone...
        quest psb_q_poet 10
      "Songs get lost."
        psb_guest_poet: Not this one. This one is how we count.

# ------------------------------------------------------------------ shops

[npc psb_shop_general]
name = Prudence Whelk
sprite = char.merchant
face = face.folk.merchant.6
script:
  psb_shop_general: Whelk and Daughter. I'm the daughter. Mother's the Whelk, and she's at the Gull pretending to run an inn. What'll it be? Everything's waxed against the damp, including me.
  shop psb_general

[npc psb_shop_customer]
name = A Pilot's Wife
sprite = char.villager_f
face = face.folk.villager_f.2
script:
  if isl_hag_dead
    psb_shop_customer: Lamp-oil, please, Prudence, the good stuff. He's on nights again. I never thought I'd be glad to have the bed to myself.
  else
    psb_shop_customer: Three pilots went up the Rock to see about the light. Mine wanted to be the fourth. I hid his boots. I've been buying him tobacco ever since to make up for it; he thinks I've gone soft.

[npc psb_shop_smith]
name = Gideon Strake
sprite = char.smith
face = face.folk.smith.3
script:
  psb_shop_smith: The Careened Anvil. Sea-steel, tinned against rust, every blade tested on a mooring post. If it'll cut wet rope it'll cut what you've got in mind.
  shop psb_armoury

[npc psb_smith_prentice]
name = Wick
sprite = char.child_m
face = face.folk.child_m.4
script:
  if party brakka
    psb_smith_prentice: Is that a real Dvarrin maul? Does it have a name? Master Strake says tools don't need names.
    brakka: Counter-argument. And your master's wrong; you can tell him I said so, loudly, and that I'm available to discuss it.
  else
    psb_smith_prentice: I'm on bellows. I've been on bellows two years. Master says when I can keep the fire one colour for a whole tide he'll let me hit something.

[npc psb_cartographer]
name = Ysolde Marrin
sprite = char.scholar
face = face.folk.scholar.7
script:
  if q.isl_q_remedy == 100
    psb_cartographer: The Sovereign Remedy. On my chart at last, in ink, with a little wreck beside it. Do you know what it is to finish a map? No. Nobody does. I shall start doubting it by Thursday.
  elif q.isl_q_remedy == 30
    psb_cartographer: You found her. Don't tell me about the cask, I don't care about the cask. WHERE?
    * {wren} puts a finger on the chart: south-east shore, under the red cliff, bows-on to the shingle. Ysolde Marrin inks a very small wreck there, with a hand that is not quite steady, and blows on it.
    psb_cartographer: Reckon put her in on your copy. In ink. I know his hand. Did he say anything?
    choice
      "That he can still draw a lee shore."
        psb_cartographer: He never could. ...He could. Don't tell him. Eleven years. I suppose one of us will have to take a boat.
      "That your Gullsworth soundings are a fathom shy."
        psb_cartographer: They are NOT. I'll go down there myself and prove it. To his face. This week. Purely for the soundings.
      "He burned his half to spite you. And kept every bearing."
        psb_cartographer: Of course he did. Stubborn old... he kept them? All of them? Hm.
    psb_cartographer: Here. A surveyor's fee, and my own glass. It's ground for reading small print on wet charts; it finds things that would rather not be found.
    gold 500
    give seed_wit 1
    give clear_lens
    xp 800
    quest isl_q_remedy 100
  elif q.isl_q_remedy >= 10
    psb_cartographer: The other half of that chart went south with my old pilot, Reckon, when he retired to Corsair's Rest out of spite. Put the halves together and the X will mean something.
  elif has_ship
    psb_cartographer: A captain! With a real keel! Then I've a proposition. Look at this.
    * She unrolls a chart that stops, in a ragged line, halfway down an island.
    psb_cartographer: The Sovereign Remedy. A Crown physic-ship, lost in 1140 carrying a cask of the stuff for a dying queen. She's somewhere on the south shore of the Rest island. THIS is the north half of the only survey. The south half my pilot took when we quarrelled.
    psb_cartographer: Find him. Old Reckon, at Corsair's Rest. Find her. I don't want the cask; I want the position. A wreck nobody can place is a hole in my map, and I can't abide a hole.
    give isl_chart_scrap
    quest isl_q_remedy 10
  else
    psb_cartographer: Marrin, Charts and Soundings. I map the coast. The coast moves. It's a good trade for someone who likes being contradicted.
    psb_cartographer: Lately it's worse than moving. Look: Gannet Skerry, north of the Rock. On every survey since my grandmother's. I sailed out last month to check the soundings and there's no skerry. No shoal. Clean deep water, and a white patch on the surface like spilled milk.
    psb_cartographer: I haven't taken it off the chart. I won't. Somebody has to keep saying where things were.

[npc psb_chart_clerk]
name = Inky Tobias
sprite = char.villager_m
face = face.folk.villager_m.3
script:
  psb_chart_clerk: I do the lettering. "Here be shoals." "Here be more shoals." Mistress Marrin won't let me do sea-serpents. She says we've real ones and they don't need the encouragement.
  if knows_asterane
    psb_chart_clerk: You've a look as if you've seen an older map than ours. Don't tell her. She'd want to copy it, and I'd be the one lettering.

# ------------------------------------------------------------------ the Harbourmoot

[npc psb_moot_fenwick]
name = Moot-Member Fenwick
sprite = char.noble_m
face = face.folk.noble_m.0
script:
  if plume_tides
    psb_moot_fenwick: The Admiral without her feather. Do you know what that does to insurance? No, of course not. You simply did it.
  else
    psb_moot_fenwick: I represent the Chandlers. Madam Sabra, opposite, represents the Shipowners. We have been disagreeing about the harbour chain since before either of us held the seat. I inherited the disagreement from my father.
    psb_moot_fenwick: It is the most stable institution in the city. I would not dream of winning.

[npc psb_moot_sabra]
name = Moot-Member Sabra
sprite = char.noble_f
face = face.folk.noble_f.3
script:
  if plumes_lost
    psb_moot_sabra: Caldermark is finished as a market. I say that with real grief; they paid on time. The Moot must decide whether Port Sable is a city or a lifeboat. I shall vote lifeboat.
  else
    psb_moot_sabra: Fenwick will have told you about the chain. Ignore him. The question before this Moot is the white water. Four hulls lost this year with no wreck, no flotsam, no widow who can describe her husband.
    psb_moot_sabra: I proposed we enter them as "lost at sea". The Harbourmistress refused. She entered them as "lost". I begin to see the distinction.

[npc psb_moot_clerk]
name = Clerk of the Moot
sprite = char.scholar
face = face.folk.scholar.0
script:
  if q.psb_q_manifest == 20 and has psb_manifest
    psb_moot_clerk: A manifest? Of the Patience? With... oh. Oh, I see. Every third line.
    psb_moot_clerk: You understand what Quoy will want to do with this. He'll want to make it tidy. He's a good clerk. Tidy is what good clerks do.
    choice
      "File it as it is. Gaps and all."
        psb_moot_clerk: Then I shall. Volume four hundred and two: "Manifest of the brig Patience, one-third absent, cause: erasure." It is the first time that word has gone in our books. The Harbourmistress will want to see you. She will not say thank you. She will lower the dues, which is the same.
        take psb_manifest
        set psb_manifest_filed
        give clear_lens
        gold 200
        xp 700
        rep lodge 3
        quest psb_q_manifest 100
      "Not yet. Quoy asked for it first."
        psb_moot_clerk: As you like. But a gap that's been papered over is still a gap. It's only that nobody can find it afterwards.
  elif psb_manifest_filed
    psb_moot_clerk: We've a new column in the ledger now. "Erased." Eleven entries since yours. I rule the lines for it every morning and hope not to use them.
  else
    psb_moot_clerk: Every hull, cargo and soul through this harbour since the founding. Four hundred and two volumes. I'm on the four hundred and second. It's a strange thing to hold a pen over the newest page of a book that long. One tries not to blot.

[npc psb_petitioner]
name = A Petitioner
sprite = char.farmer
face = face.folk.farmer.6
script:
  psb_petitioner: I've come about my brother. He was a pilot. He went up the Rock, and I want him entered. In the book. They say there's no body so there's no entry, and I say: I've a brother-shaped hole at my table, what more do you want?
  if isl_hag_dead
    psb_petitioner: They've entered him. Yesterday, after the light came back. The keeper had kept a list in his head, all month, under a mattress. Fancy that. All that time, somebody had him written down.

# ------------------------------------------------------------------ the Chapel of the Blot

[npc psb_nix_priest]
name = Mother Hazard
sprite = char.priest
face = face.folk.priest.7
script:
  psb_nix_priest: The altar's there. Put a coin on it and spin it. If it lands drop-up, Nix has heard you. If it lands drop-down, Nix has heard you and finds it funny.
  choice
    "(Spin a coin: 10 gold.)" if gold >= 10
      gold -10
      if rand < 45
        * The coin rings, wobbles, and falls drop-up. Mother Hazard nods as if she had arranged it.
        psb_nix_priest: Heard. Go on with whatever it was. You'd have gone on anyway; that's the secret of the faith.
        heal
      else
        * The coin rolls off the altar, across the floor, and into a crack. Somewhere under the chapel it lands, distinctly, in water.
        psb_nix_priest: Ah. The sea's taken it. That's a blessing too, of the sort that takes years to look like one.
    "Admiral Vance is said to owe your god."
      psb_nix_priest: Everybody owes my god; it's what he's for. But yes. That one's particular. I don't keep that account. My sister in the cloth does, at the shrine on Corsair's Rest. They call her Aunt Sixes. Don't play dice with her. Don't play dice with anyone called Sixes.
    "Why worship the Blot?"
      psb_nix_priest: Because the other four planned the world and look at it. Nix was the accident. The sea's an accident, laughing's an accident, you're very likely an accident. I find it's the accidents I'm fond of.

[npc psb_nix_gambler]
name = A Ruined Gentleman
sprite = char.noble_m
face = face.folk.noble_m.4
script:
  if psb_ship == 1
    psb_nix_gambler: Fenn LOST? To you? I've prayed for that for nine years. I'd like to say it's restored my faith but it was never Nix I doubted. It was Fenn's cuffs.
  else
    psb_nix_gambler: I lost a warehouse to Ambrose Fenn at Blot. Then a second warehouse. I am praying for the humility not to stake the third. So far Nix has sent me only the urge.
    psb_nix_gambler: He always has the Drowned King. Always. A man can't be that lucky. A man can only be that lucky if he's brought his luck with him in his sleeve.

[script psb_rub_chapel]
script:
  * The chapel wall is scratched all over with tallies: wins, losses, IOUs to a god. The rubbing brings up something beneath them, much older, cut by someone who did not usually carve:
  * "T. VANCE HIS MARK. I TOOK IT FAIR BY THEIR RULES AND FOUL BY MINE. NIX KEEP THE DIFFERENCE."
  if !psb_rub_chapel_done
    xp 250
    set psb_rub_chapel_done

# ------------------------------------------------------------------ the Harbour Office

[npc psb_tally_clerk]
name = Tally-Clerk Quoy
sprite = char.scholar
face = face.folk.scholar.2
script:
  if q.psb_q_manifest == 100
    if psb_manifest_filed
      psb_tally_clerk: You gave it to the Moot. As it was. With the holes showing. ...I couldn't have. I've been sitting here trying to be angry and I find I'm only tired. The Patience unloaded this morning. Two-thirds of a cargo. Nobody asked for the rest.
    else
      psb_tally_clerk: "Fourteen bales, sundry." "Nine casks, sundry." I've a very fine hand for "sundry" now. The Patience has cleared. The books balance. I check them every night, in case they've stopped.
  elif q.psb_q_manifest == 20 and has psb_manifest
    psb_tally_clerk: You found it! Oh, well done, give it... you've read it. I can see you've read it.
    psb_tally_clerk: I didn't lose it. I threw it in the Quarter. I came in one morning and every third line was white. Not scraped. Not faded. As if the cargo on those lines had never been loaded, at any port, by anyone. And the hold's a third empty. And the crew swear it was always so.
    psb_tally_clerk: I can make it right. Let me have it. I'll write something in the gaps, something reasonable, and the ship clears, and nobody has to look at a white line and wonder what else is missing.
    choice
      "Here. Make the books balance."
        psb_tally_clerk: Thank you. Thank you. It's not a lie. It's a courtesy. One can't have holes in a ledger; people fall into them.
        take psb_manifest
        gold 350
        xp 500
        quest psb_q_manifest 100
      "No. The holes are the truth. The Moot should have it."
        psb_tally_clerk: Then take it up the hill, and don't tell me what they say. I'd sooner balance a wrong book than read a right one. I know what that makes me.
      "What do you think was on those lines?"
        psb_tally_clerk: That's the thing. I checked the Patience out of Saltreach myself. I'd have seen every bale. And I can remember the two-thirds. I cannot remember there being MORE. But I remember being tired that evening, as if I'd counted longer than that.
  elif q.psb_q_manifest == 10
    psb_tally_clerk: The Drowned Quarter, down past the Flag. Things that go in the harbour wash up there. Somebody will have it. They fish out everything in that place, in case it's food.
  else
    psb_tally_clerk: Harbour Office. Cargo in, cargo out, dues on both. If you've nothing to declare, declare that. There's a form.
    psb_tally_clerk: ...You've an honest face, and I'm in a difficulty. The brig Patience can't clear because I can't produce her manifest. It was, ah. Lost. Into the Drowned Quarter. By the wind.
    choice
      "I'll look for it."
        psb_tally_clerk: Would you? Quietly? There'd be something in it for you. Don't read it. That's not a condition. Just advice.
        quest psb_q_manifest 10
      "The wind took a ship's manifest out of a shut office."
        psb_tally_clerk: A strong wind. Look, will you find it or won't you? ...Thank you. Don't read it.
        quest psb_q_manifest 10
      "Not my trouble."
        psb_tally_clerk: No. No, it's mine. That's rather the point of me.

[npc psb_pilot_retired]
name = Pilot Gaunt
sprite = char.sailor
face = face.folk.sailor.3
script:
  if isl_hag_dead
    psb_pilot_retired: Lit. I can go back to work. I'd half hoped it'd stay dark, do you know that? I'm sixty-one. I was enjoying the excuse.
  else
    psb_pilot_retired: Thirty-eight years bringing ships past Lantern Rock, and I'll not go near it now. You know what a pilot is without a light? A passenger with opinions.
    psb_pilot_retired: Three of ours went up to see. Marsh, Ollery and the Petch boy. Marsh was the best of us. If Marsh didn't come down, it's nothing a pilot can deal with.

# ------------------------------------------------------------------ houses

[npc psb_widow_anstice]
name = Widow Anstice
sprite = char.elder_f
face = face.folk.elder_f.2
script:
  if q.psb_q_bell == 100
    if psb_bell_rung
      psb_widow_anstice: You rang it with him. He'd have liked that. Forty years he rang alone, and never once asked for a second pair of hands, and always wanted one.
    else
      psb_widow_anstice: It's quiet now. I sleep. I thought I wanted that. I keep the rope on his side of the bed.
  elif q.psb_q_bell == 20
    psb_widow_anstice: That's his rope. That's his knot; nobody else could tie it and I never could undo it. Where...? No. Tell me slowly.
    choice
      "He was still ringing. For the ones nobody remembers. He's stopped now."
        psb_widow_anstice: He'd say a bell's a kind of list. Every stroke, a name. He must have had so many names by the end, and no one to ring them to.
      "There was something wearing his coat. It's at rest."
        psb_widow_anstice: Then it was him enough. A coat and a duty; there wasn't much more to Abel when he was alive. I mean that as praise.
      "The bell won't trouble you again."
        psb_widow_anstice: It never troubled me. It was the not knowing who.
    take psb_chapel_bell_rope
    psb_widow_anstice: I've nothing to pay you with but this. It was his: he wore it ringing storms in. Said it kept his head on straight.
    give wakeful_pin
    xp 700
    quest psb_q_bell 100
  elif q.psb_q_bell == 10
    psb_widow_anstice: The chapel's at the very bottom, they say, where the lane ended. Saint Aumra's. You'll know it by the bell-tower; it's the only thing that still comes up for air.
  else
    psb_widow_anstice: Come in off the step, you'll let the damp in. Not that it needs letting.
    psb_widow_anstice: My husband was verger of Saint Aumra's-by-the-Wall. The night the sea came in he went back for the bell. That was sixty years ago. I was nineteen. I have been a widow three times as long as I was a wife.
    psb_widow_anstice: And this past year the bell RINGS. At night. From under the water. Evensong, and then the long toll, the one for the dead of the parish. He always rang it too slow. It's too slow now.
    choice
      "I'll go down and see who's ringing."
        psb_widow_anstice: Would you? I'm past ninety. I can't go and look. And I can't not know.
        quest psb_q_bell 10
      "Does anyone else hear it?"
        psb_widow_anstice: The warden at the Quarter does. He's stopped saying so. People stop saying things, in this town, when saying them gets no answer. Will you go?
        quest psb_q_bell 10
      "It may be only the tide in the tower."
        psb_widow_anstice: The tide doesn't ring too slow, child. Only Abel ever did that.

[npc psb_captain_orrery]
name = Captain Orrery
sprite = char.elder_m
face = face.folk.elder_m.3
script:
  if isl_kraken_dead
    psb_captain_orrery: Dead. You're sure. You saw the eye go out.
    psb_captain_orrery: Thirty years I've had that thing between me and the horizon. Now there's just horizon. I don't know what I'll look at. ...I'll think of something. Sit down. Tell it again, slowly, from where it came up.
    if !psb_orrery_paid
      psb_captain_orrery: Here. My sea-chest's been packed for a voyage I was never going to make. You have it.
      give seed_life 1
      gold 1200
      set psb_orrery_paid
  elif isl_maw_known
    psb_captain_orrery: South and east of the Teeth, where the chart says "The Maw" and shows nothing. Heave to and wait. It comes up to look at you. That's its mistake; it's curious. It was curious about my leg.
  else
    psb_captain_orrery: Don't mind the leg. It's whalebone. I like to think of it as a trophy, though strictly the trophy went the other way.
    psb_captain_orrery: I had the barque Constance. South-east of the Teeth there's a deep the corsairs call the Maw, and in it there's a thing with arms like the masts of a first-rate and one eye, which I have looked into. It took my ship the way you'd take a biscuit.
    choice
      "Where exactly?"
        psb_captain_orrery: You're serious. Nobody's serious. Give me your chart. ...There. That's as near as a frightened man could fix it. If you kill it, come and tell me what colour the eye goes.
        set isl_maw_known
        quest isl_q_kraken 10
      "Why tell a stranger?"
        psb_captain_orrery: Because the corsairs have a bounty on it and no takers, and I'm too old to hold a grudge properly. A grudge wants exercise. Take mine out for me.
        set isl_maw_known
        quest isl_q_kraken 10
      "I'll leave it where it is."
        psb_captain_orrery: Wise. That's what I ought to have said to the Constance.

[npc psb_murkin_ma]
name = Mama Plash
sprite = char.murkin_a
face = face.folk.murkin_a.4
script:
  if party nib
    psb_murkin_ma: NIB. Wipe those feet. Has Nib eaten? Nib has not eaten. Sit. Big folk, sit, there are flies in honey, nobody leaves Plash's hungry.
    nib: Mama Plash is not Nib's mama. Mama Plash is everyone's mama. It is a title, like Admiral, but with more soup.
    psb_murkin_ma: He turned up at this door eleven winters ago, so high, singing a song about houses. Would not say where from. Plash asked in every lily-town from here to Puddlewick. Nobody had lost a tadpole. Nobody had heard of his village. Plash stopped asking. He minded the asking.
  elif plume_tides
    psb_murkin_ma: The lamp-person looked after our Nib on the fire-boat. Plash heard. Plash hears everything; Plash has a cousin under every pier. There is honey-fly in the pot. No arguing.
  else
    psb_murkin_ma: Plash's Lily-Lodging. Murkin sleep free, big folk pay double, wet boots stay at the door. Plash does not make the rules. Plash absolutely makes the rules.

[npc psb_murkin_kid]
name = Tadpole Pol
sprite = char.murkin_b
face = face.folk.murkin_b.1
move = wander
script:
  if party nib
    psb_murkin_kid: Nib! Nib! Sing the Forty Houses! The chorus, the chorus!
    nib: "Oh there's forty little houses and they're all of them damp, and the bell goes TUNK instead of..." No. Not now, small Pol. Nib is working. Nib is being respectable. Look at the company Nib keeps.
  else
    psb_murkin_kid: Pol can jump from the bed to the door. Pol could jump further but the door is there. When Pol is big Pol will be mayor of Puddlewick. Or a pirate. Is there a kind that is both?

[npc psb_murkin_gran]
name = Granny Sedge
sprite = char.murkin_a
face = face.folk.murkin_a.2
script:
  psb_murkin_gran: Sedge is old. Sedge has laughed at four hundred and six funerals, which is manners, where Sedge is from. The world is a joke Nix told. It is rude not to laugh.
  if nib_joined
    psb_murkin_gran: That Nib, though. Sedge listens to his silly song. And Sedge will say a thing. I do not think it is a joke. I think it is a list.
  else
    psb_murkin_gran: Lately the joke has holes in it. A fen-town Sedge traded with as a girl: Sedge goes to think of its name and there is only reeds. Sedge laughs anyway. It comes out wrong.

[npc psb_fishmonger]
name = Josiah Brill
sprite = char.merchant
face = face.folk.merchant.0
script:
  psb_fishmonger: Fish Hall prices, chalked fresh every tide. Eel's smoked over tarred oak; whelks are pickled in something my wife won't name. Both keep for a voyage. Neither keeps a secret; your crew will know you've had them.
  shop psb_fish

[npc psb_merrow_trader]
name = Ssael of the Outer Shoal
sprite = char.merrow
face = face.folk.merrow.1
script:
  if has isl_merrow_verse or isl_sung_in
    psb_merrow_trader: You have been in the Deep. You are humming, dry-foot. You do not know you are. It is the homecoming verse. ...I have not heard the low part since I came up to sell fish to people who write. Stand there a moment. Do not stop.
  elif q.mq05 >= 50
    psb_merrow_trader: You want Merrowdeep. East of the Rock there is a stone that gulls will not land on. The way in is under its north face, on the flood. Leave your ink behind.
  else
    psb_merrow_trader: I trade pearls for iron hooks. I am told this makes me worldly. At home they say I have gone thin in the voice, from talking flat like you.
    psb_merrow_trader: You look at my stall for a price-board. There is none. I will sing you the price; you will not like the tune.

[npc psb_fish_buyer]
name = Cook from the Calder Rose
sprite = char.villager_f
face = face.folk.villager_f.3
script:
  if aldric_dead
    psb_fish_buyer: We're not sailing. The owners can't decide if there's still a Highcalder to sail to. I've sixty pounds of eel going off and a crew that wants paying by somebody who exists.
  else
    psb_fish_buyer: Sixty pounds of eel for the Highcalder run. The King's kitchens buy it. He can't eat it, poor man, they say he can't keep down more than broth, but the kitchen buys it every month the same. A habit's a comfort when a house is dying.

[npc psb_doctor_pell]
name = Doctor Araminta Pell
sprite = char.scholar
face = face.folk.scholar.7
script:
  if q.psb_q_cylinder == 100
    if psb_cylinder_kept
      psb_doctor_pell: I play it every evening. I have not transcribed a note. It turns out one can know a thing without pinning it to a board. I may write a paper about that. No. I may NOT write a paper about that.
    else
      psb_doctor_pell: A blank cylinder on the mantel. My colleagues think it's a failed specimen. It's the only honest piece of field-work I ever did.
  elif q.psb_q_cylinder == 20 and has psb_full_cylinder
    psb_doctor_pell: Is that... you got one. You GOT one. Eleven years. Give it here. No. Wait. You've a face on. What did they say?
    choice
      "She sang it on a promise: it's never to be written down."
        psb_doctor_pell: Never... but that's the entire purpose. Notation. A score. Eleven years.
        psb_doctor_pell: ...And if I write it, I've a drawing of a bird, and they've one less reason to sing to the next fool with a cylinder. Damn. DAMN. Give it here. I'll listen. Only listen. Hold me to it.
        take psb_full_cylinder
        set psb_cylinder_kept
        give ring_wit
        gold 300
        xp 900
        quest psb_q_cylinder 100
      "(Say nothing of the promise. Hand it over.)"
        psb_doctor_pell: Oh, listen to that. Listen to the interval. I shall have it scored by morning.
        * By morning she has it scored. She plays it to you from the page, on a little reed organ, note-perfect. It is a tune. It is only a tune. Whatever was in it at Merrowdeep has not come across.
        psb_doctor_pell: Strange. It was... it had more, on the wax. I must have the tempo wrong. I'll work on it. I've years.
        take psb_full_cylinder
        gold 600
        xp 600
        quest psb_q_cylinder 100
      "She asked that it not be written. So I'm breaking it."
        * The wax snaps cleanly. Doctor Pell makes a sound like someone treading on a cat, and then, slowly, sits down.
        psb_doctor_pell: ...You're right. Don't tell me you're right. I know what a promise is. I've simply never been on the wrong side of one with a notebook in my hand.
        take psb_full_cylinder
        give isl_singing_shell 3
        xp 900
        rep flag 2
        quest psb_q_cylinder 100
  elif q.psb_q_cylinder == 10
    psb_doctor_pell: Merrowdeep. East of Lantern Rock. Ask nicely, don't mention me, and for pity's sake keep the cylinder warm or the wax won't take.
  else
    psb_doctor_pell: Don't touch the cylinders. Doctor Pell, comparative musicology, late of the Athenaeum, where they think the Merrow "have no literature". No literature! They have nothing ELSE. They simply decline to hold still for it.
    psb_doctor_pell: I've recorded gulls, gales and one very rude seal. Never a tide-song. They stop the moment the needle drops. If you're going out to the isles, take a blank and try your luck; you've a less academic face than mine.
    choice
      "I'll take one."
        give psb_wax_cylinder
        quest psb_q_cylinder 10
      "Why do they stop?"
        psb_doctor_pell: They say a song written down is a dead one. Superstition. ...Probably superstition. Will you take a cylinder or not?
        choice
          "Yes."
            give psb_wax_cylinder
            quest psb_q_cylinder 10
          "No."
            psb_doctor_pell: Then mind the gull on your way out. The recording, not a real one. It startles people.
      "No, thank you."
        psb_doctor_pell: Then mind the gull on your way out. The recording, not a real one. It startles people.

[script psb_rub_emptyhouse]
script:
  * The house has a table laid for two and a stain like spilled milk across one wall and half the bed. The rubbing brings up, faintly, where the wallpaper is whitest, a child's height-marks: a ladder of pencil lines with dates. No name beside them. There was a name beside them.
  * The newest mark is a fortnight old.
  if party corwin
    corwin: Greywatch looked like this. Tables laid. I used to wonder if they knew. I've decided to believe they didn't.
  if !psb_rub_empty_done
    xp 300
    set psb_rub_empty_done

[npc psb_cook_barnaby]
name = Cook Barnaby
sprite = char.villager_m
face = face.folk.villager_m.1
script:
  if q.psb_q_stew == 100
    psb_cook_barnaby: I make it Sundays now. Two bowls. I don't know why two. Hetty says I've always made two.
    choice
      "(Buy a bowl of Forty-Fathom Stew: 120 gold.)" if gold >= 120
        gold -120
        give psb_barnaby_stew
      "It smells like somebody's home."
        psb_cook_barnaby: That's it exactly. I just can't think whose.
      "Good day, Barnaby."
  elif q.psb_q_stew == 20
    * The kitchen is full of a smell that has no business being as good as it is. Barnaby is standing over the pot with a spoon, and he is crying, without fuss, the way a roof drips.
    psb_cook_barnaby: That's it. That's the stew. Forty-Fathom. I've not tasted it in... I don't know how long. And I'll tell you a thing. I never invented it. I can't cook like this. This is somebody ELSE'S hand.
    psb_cook_barnaby: I taste it and I think: she put the whelks in last. Who's "she"? I never married. Hetty'll tell you. Thirty years a ship's cook, never married. So who put the whelks in last?
    choice
      "Someone you loved. She's been erased. The stew remembers."
        psb_cook_barnaby: Erased. ...There's a second hook by the door. I've hung my coat on the left one for thirty years and never used the right. I thought I was just a man who liked the left.
        psb_cook_barnaby: Then I'll keep making it. If she's in the pot, she's somewhere. Take some. Take plenty. She'd have fed you till you couldn't stand; I know that much about her and nothing else.
      "A good cook borrows. Don't trouble over it."
        psb_cook_barnaby: Aye. Aye, that'll be it. Borrowed off some galley-mate. ...Funny it should make a man cry, a borrowed stew.
      "It doesn't matter who. It matters that it's back."
        psb_cook_barnaby: That's a sailor's answer. I'll take it. Here, and take a bowl. Take three.
    give psb_barnaby_stew 3
    xp 600
    quest psb_q_stew 100
  elif q.psb_q_stew == 10
    if has psb_smoked_eel 2 and has psb_pickled_whelk 2 and has gul_gull_egg
      psb_cook_barnaby: Eel, two. Whelk, two. And an egg, speckled, unbroken. You're a marvel. Out, out, a stew wants privacy. Take a turn round the harbour and come back.
      take psb_smoked_eel 2
      take psb_pickled_whelk 2
      take gul_gull_egg
      time 120
      quest psb_q_stew 20
    else
      psb_cook_barnaby: Two smoked eels, two pickled whelks; Brill has both at the Fish Hall. And a gull's egg. There's a girl at Gullsworth, Tansy, climbs for them. Don't climb yourself. Gulls hold grudges.
  else
    psb_cook_barnaby: Thirty years cook of the Calder Rose, and I come ashore, and I can't make the one dish I was known for. Forty-Fathom Stew. I've the pot. I've the hands. I get to the middle of it and it's like reaching for a stair that isn't there.
    psb_cook_barnaby: I think if I had the right things in front of me, all at once, my hands would know. Would you fetch them? I'd go myself but Hetty says I'm not to be let near the cliffs.
    choice
      "Tell me what you need."
        psb_cook_barnaby: Two Sable smoked eels. Two pickled whelks. And one gull's egg, fresh, for the binding. A child called Tansy collects them, over at Gullsworth.
        quest psb_q_stew 10
      "A recipe's a strange thing to lose."
        psb_cook_barnaby: Isn't it? I've lost keys. I've lost a ship. I never lost a taste before. Will you help?
        choice
          "I will."
            psb_cook_barnaby: Two Sable smoked eels. Two pickled whelks. And one gull's egg, fresh. A child called Tansy collects them, over at Gullsworth.
            quest psb_q_stew 10
          "Sorry, no."
            psb_cook_barnaby: No, no. You've your own pot to stir.
      "I'm no errand-runner."
        psb_cook_barnaby: No, no. You've your own pot to stir.

[npc psb_cook_niece]
name = Hetty
sprite = char.villager_f
face = face.folk.villager_f.0
script:
  if q.psb_q_stew == 100
    psb_cook_niece: He hums when he cooks it. A tune I don't know. And I set two bowls without thinking and he doesn't say a word. I don't remember an aunt. I DON'T. But my hands lay her place.
  else
    psb_cook_niece: Uncle Barnaby's not right since he came ashore. He stands at the stove with the spoon up as if someone's about to tell him something. Then nobody does.
    psb_cook_niece: He keeps saying "ask your aunt". I haven't got an aunt. He never married. Did he?

# ------------------------------------------------------------------ the Blotted Flag: the room

[npc psb_flag_quartermaster]
name = Quartermaster Ife
sprite = char.pirate
face = face.folk.pirate.2
script:
  if plume_tides
    psb_flag_quartermaster: The Debt's gone and the Admiral's commissioning another. She wants to call it the Paid in Full. I've told her it's bad luck to gloat at a god. She said, "Ife, I've receipts."
  elif isl_sung_in
    psb_flag_quartermaster: Sung in! I had it by gull this morning. Low note and all. She'll be pleased. She'll be dangerous, I mean, but it's the same expression.
  else
    psb_flag_quartermaster: I buy for the Admiral's fleet. Powder, biscuit, and whatever Careen's got that hasn't a duty stamp. I don't discuss the Admiral.
    if party nib
      nib: Ife! It is Nib! Nib would know that back of a head anywhere!
      psb_flag_quartermaster: I'm turning round, Nib, and when I do, I want to see both your hands and my purse.
    psb_flag_quartermaster: I'll say this and no more. She's the best captain the Flag's had in a century and for twenty years her luck's been leaking. She knows why. She won't say why. She just nails that feather on tighter.

[npc psb_flag_drunk]
name = A Philosopher
sprite = char.villager_m
face = face.folk.villager_m.0
script:
  psb_flag_drunk: I'll tell you what a ship is. A ship is a hole in the water that you pour money into. I'll tell you what money is. Money is. Hm. I had that.
  if plume_tides
    psb_flag_drunk: I saw the fire from the pier. All those masts. I said to myself: that's the end of something. Then I said: no, that's a Tuesday. I was right both times.

[npc psb_card_sharp]
name = Sprat
sprite = char.thief
face = face.folk.thief.3
script:
  if has psb_marked_deck
    psb_card_sharp: Is that. Don't wave it about. Is that Fenn's wall-deck? The cold one? You went DOWN there for it?
    choice
      "It's yours for five hundred."
        psb_card_sharp: Done, and I'm robbing you. I shan't play it. I shall simply let Ambrose know that I have it, once a month, for the rest of his natural life.
        take psb_marked_deck
        gold 500
        xp 400
        rep marginals 3
        quest psb_q_cards 100
      "No. I've a use for it."
        psb_card_sharp: Then show it to him while he's still got a hull to turn pale over. Or to Careen, if you want to see a man walk a very short plank.
        if q.psb_q_cards < 20
          quest psb_q_cards 20
      "Just showing it off."
        psb_card_sharp: To a card-sharp. In a pirate tavern. You've a death wish or a sense of humour, and in here they're taxed the same.
  elif q.psb_q_cards == 0 and !has_ship
    psb_card_sharp: Sprat. I play Blot for fifties, honest as the game allows. You're eyeing Fenn's table. Don't. Not till you know what's in his deck.
    psb_card_sharp: He'd a pack once with nine Drowned Kings in it. Got nervous, sixty... no, sixteen years back, and bricked it into a cellar wall on Cordwainers' Lane. Then the sea-wall went, on the low side. It's still down there. If a person had that pack, Fenn would do anything that person liked.
    quest psb_q_cards 10
  psb_card_sharp: A friendly hand? Fifty on the table, winner takes both.
  choice
    "Fifty. Deal." if gold >= 50
      gold -50
      set psb_c_w 0
      run psb_cards_hand
      if psb_c_w >= 1
        psb_card_sharp: Yours. Take it. I'll have it back by the end of the week; I always do. It's like lending.
        gold 100
      else
        psb_card_sharp: Mine. Don't look like that. The Drowned King owes nobody an explanation.
    "No cards."
      psb_card_sharp: Sensible. It's a mug's game. I say that as a man who needs mugs.

[npc psb_flag_corsair_a]
name = Corsair of the Regret
sprite = char.pirate
face = face.folk.pirate.2
script:
  if psb_ship == 2
    psb_flag_corsair_a: You put us in the harbour. Me, the gunner, big Tobias and the bosun, in that order. I've been swimming since I was two and I never went in so educationally.
  else
    psb_flag_corsair_a: We're Brannigan's. Best crew on the coast, and bored stiff, because nobody'll fight her. You don't happen to want a ship very badly?

[npc psb_flag_corsair_b]
name = Corsair of the Second Opinion
sprite = char.pirate
face = face.folk.pirate.0
script:
  if psb_ship == 1
    psb_flag_corsair_b: You're the owner now. Captain Fenn paid us in promises. Do you pay in promises? Only I've a drawer full and the landlady won't take them.
  else
    psb_flag_corsair_b: I sail with Fenn. I say sail. We mostly lie at anchor while he plays cards for other people's ships. We've never once had to put to sea in one. He sells them back by the Thursday.

[npc psb_flag_mute]
name = The Man Who Was Aboard
sprite = char.faded
face = face.folk.faded.1
script:
  * He is grey: not old, grey, the way a letter is grey that has been left in a window. He has a full glass in front of him and has had, by the dust on it, for some time.
  "The Man Who Was Aboard": I was... aboard. I was aboard the. We sailed out of. There were forty of us and a. A cat. I can see the cat.
  * Mother Careen, passing, sets a fresh glass beside the old one without a word, and takes nothing for it.
  if party elowen
    elowen: He is half gone. The ship went and he was only mostly on it. Sit with him a moment, {wren}. You are the one person in this room he cannot slide away from.

# ------------------------------------------------------------------ the Drowned Quarter

[script psb_drowned_ambush]
script:
  * Cordwainers' Lane, waist-deep. Ahead, where the street dips under, four grey figures are wading house to house with boat-hooks, turning over what floats. They are very thorough. One of them is humming.
  if party nib
    nib: Nib had a hole here. Under the third step of the chandler's. Nib kept things in it. They have found the third step.
    "Grey figure": There. With the lamp-bearer. Our employer will be so pleased; he does hate a loose end. Query: do we need the others? No. Strike them.
  else
    "Grey figure": The lamp-bearer. The one that cannot be struck. Still: the companions can. Our employer says there is always a way to edit round a difficulty.
  battle redactor_censor censer_priest redactor_censor censer_priest noflee
  * Four masks bob away on the tide, face up, expressionless as plates.
  xp 700
  if party nib
    * Under the third step of the chandler's there is still a hole, and in it a tobacco tin. Nib opens it, counts something inside without letting anyone see, and shuts it again.
    nib: All there. Nib is not saying what. A frog is allowed one tin.

[npc psb_drowned_squatter]
name = Old Limpet
sprite = char.elder_m
face = face.folk.elder_m.4
script:
  if psb_limpet_traded
    psb_drowned_squatter: Limpet's doing nicely, thank you for asking, nobody ever does. Tide brought me a chair this morning. Three legs. I've a wall to lean it on.
    end
  psb_drowned_squatter: Mind the step, there's no step. I'm Limpet. I live here. Rent's nothing and the neighbours are dead, which is the same as quiet.
  if q.psb_q_manifest == 10
    psb_drowned_squatter: A ship's paper? Came down the Harbour Office drain a fortnight back, all rolled up? I've got it. I was going to paper the wall. It's got a nice lot of white on it; brightens the place.
    choice
      "A hundred gold for it." if gold >= 100
        gold -100
        psb_drowned_squatter: A hundred! I'll be the richest man in four fathoms.
        give psb_manifest
        set psb_limpet_traded
        quest psb_q_manifest 20
      "Two smoked eels for it." if has psb_smoked_eel 2
        take psb_smoked_eel 2
        psb_drowned_squatter: Sable eel. Oh, you know how to talk to a man. Take your paper.
        give psb_manifest
        set psb_limpet_traded
        quest psb_q_manifest 20
      "It's not yours. Hand it over."
        psb_drowned_squatter: Not mine! It came to my door by water. That's how I get everything. That's how I got ME. ...Oh, take it, take it, you've a face like a bailiff. It was a poor sort of wallpaper anyway.
        give psb_manifest
        set psb_limpet_traded
        quest psb_q_manifest 20
      "I'll come back."
        psb_drowned_squatter: I'll be here. Where else is there? Up?
  else
    psb_drowned_squatter: You'll be going to the bottom, to the chapel. They all do. There's a bell-ringer down there who doesn't know he's finished. Be gentle or be quick. He was a decent man, they say, when there was more of him.

[script psb_rub_drowned_wall]
script:
  * The wall is slimed green. Under the rubbing a notice comes up, printed, with the Moot's seal: "CORDWAINERS' WARD. The sea-wall being unsound, householders are advised..." The rest is under the waterline. So was the advice, in the end.
  * Beneath it, in chalk that should not have lasted sixty years: "ABEL ANSTICE HAS GONE BACK FOR THE BELL. DO NOT WAIT. E."
  if !psb_rub_wall_done
    xp 300
    set psb_rub_wall_done

[npc psb_drowned_verger]
name = The Drowned Verger
sprite = char.ghost
face = face.folk.ghost.2
script:
  if psb_verger_done
    * The bell hangs still. The water under it is very calm.
    end
  * Saint Aumra's-by-the-Wall. The nave is a pool. In the stump of the tower a bell still hangs, green as a pond, and under it, up to his chest in black water, something in the rags of a verger's gown hauls on the rope. Slowly. Too slowly.
  "The Drowned Verger": ...and Margery Tull, lacemaker. And the Coombe children, three. And old Pask. And. And the next. There is a next. I had it.
  * He has not noticed the company. He is reading from a list he is holding in his other hand. The list is a blank, sodden sheet.
  "The Drowned Verger": They went white on the page. One, and one. I ring them anyway. If I stop, who has them? I had the next one. A girl. I christened her.
  choice
    "Abel Anstice. Your wife is still listening." if q.psb_q_bell >= 10
      "The Drowned Verger": ...Edith. Edith hears? All this while I thought I rang to an empty parish.
      "The Drowned Verger": I cannot get to the end. The names keep going out. It is a long toll and I am so slow. She always said I was slow.
      choice
        "Then let me take the rope with you. One last toll, for all of them at once."
          * {wren} wades in and takes the rope below his hands. It is like holding a rope with weather on the other end. Together they pull. The bell of Saint Aumra's rings once, the full round note, not slow at all, and it goes out over the drowned streets and up through the water to the town.
          "The Drowned Verger": Ah. That's the way of it. That's how it should go. Tell her I got the bell. Tell her not to wait.
          * The gown settles on the water, empty. The rope stays in {wren}'s hands, with his knot in it.
          set psb_bell_rung
          set psb_verger_done
          give psb_chapel_bell_rope
          xp 1100
          quest psb_q_bell 20
        "It's time to stop. Put the rope down."
          "The Drowned Verger": Stop? And leave them to the white? No. No, I'll not have that from the living. You've your names. Let me keep mine!
          run psb_verger_fight
    "You're finished, old man. Let go."
      "The Drowned Verger": Finished? There's a next. There's always a next. Get out of my tower!
      run psb_verger_fight
    "(Leave him to his bell.)"
      * The toll follows you back up the nave. It is too slow. It has been too slow for sixty years.

[script psb_verger_fight]
script:
  * The pool heaves. The parish comes up out of it: everyone he ever rang for, or what the sea has made of them.
  battle wreck_ghoul drowned_sailor wreck_ghoul drowned_sailor noflee
  * The bell swings once more by itself, and is still. The rope floats on the water, knotted at the end in a way only vergers know.
  set psb_verger_done
  give psb_chapel_bell_rope
  xp 900
  if q.psb_q_bell < 20
    quest psb_q_bell 20
