# Port Sable: its people, its rubbings and its side quests.

# ------------------------------------------------------------------ quests

[quest psb_q_cards]
name = The Drowned King
kind = side
region = Tidewrit Coast
level = 20
stage 10 = Captain Fenn never loses an important hand of cards. Sprat, a card-player at the Blotted Flag, says Fenn's old marked deck is hidden in a wall in the Drowned Quarter, the part of town the sea took. The way in is through the sunken houses at the south-east corner of Port Sable.
stage 20 = You have a deck with far too many Drowned Kings in it. Show it to Fenn at the Blotted Flag, if he still has a ship to lose, or sell it to Sprat.

[quest psb_q_manifest]
name = Every Third Line
kind = side
region = Tidewrit Coast
level = 19
stage 10 = Tally-clerk Quoy at the Harbour Office has "lost" the manifest of the brig Patience, the list of her cargo. He thinks it ended up in the Drowned Quarter. Someone living down there may have found it.
stage 20 = You have the manifest. Every third line of it has gone white. Quoy wants it back quietly, so he can fill the gaps with made-up cargo. The Moot's clerk, in the Harbourmoot, would file it as it is.

[quest psb_q_cylinder]
name = The Third Verse
kind = side
region = Tidewrit Coast
level = 22
stage 10 = Doctor Pell of Low Street has spent eleven years trying to record a song of the Merrow, the sea people. Carry her wax cylinder to Merrowdeep and get someone there to sing into it.
stage 20 = The nurse of the Merrow pools sang a lullaby into the cylinder. She asked that it never be written down. Doctor Pell is waiting in Port Sable.

[quest psb_q_bell]
name = The Bell Under the Water
kind = side
region = Tidewrit Coast
level = 21
stage 10 = Widow Anstice hears the bell of Saint Aumra's ringing at night, although the chapel is under water. Her husband, the verger, used to ring it. Find out who is ringing it now. The chapel is at the bottom of the Drowned Quarter.
stage 20 = The bell is quiet. Take the verger's bell-rope to Widow Anstice, in the narrow house east of the Long Stair.

[quest psb_q_stew]
name = Forty-Fathom Stew
kind = side
region = Tidewrit Coast
level = 18
stage 10 = Cook Barnaby has forgotten the recipe for his best stew and wants to try to make it again. He needs two Sable smoked eels, two pickled whelks (the Fish Hall sells both) and a gull's egg. A child in Gullsworth collects those.
stage 20 = Barnaby has everything he asked for. Come back when the stew has had time to cook.

[quest psb_q_poet]
name = A Missing Verse
kind = side
region = Tidewrit Coast
level = 18
stage 10 = The poet at the Tarred Gull has forgotten the last verse of "The Sable Roll", a shanty everyone knows. Ask if anyone remembers how it ends: the old salt on the north pier, the fishwife in the market, and the singer outside the Blotted Flag.
stage 20 = Nobody can sing the last verse, but everybody can hum it. Tell the poet.

# ------------------------------------------------------------------ the streets

[npc psb_watch_gate]
name = Harbour Watchman
sprite = char.guard
face = face.folk.guard.2
script:
  if plumes_lost
    psb_watch_gate: They say half of Highcalder's gone white. We had carts coming through this gate all night. I asked the people on them where they were from, and they couldn't tell me.
  elif plume_tides
    psb_watch_gate: You were there when the Admiral's fleet burned, weren't you? Don't worry, I'm not asking. Go on in.
  elif q.mq05 >= 30
    psb_watch_gate: Two people in grey came through, asking after a frog. I said I'd never seen him. I don't like the look of them.
  else
    psb_watch_gate: Welcome to Port Sable. We have no toll here, and no king.
    psb_watch_gate: The Harbourmoot, where the council sits, is up the hill. The taverns and the trouble are down it. The inn's on your left.

[npc psb_redactor_asker]
name = A Traveller in Grey
sprite = char.redactor
face = face.folk.redactor.1
script:
  psb_redactor_asker: Good day. We are looking for a Murkin, a frog, about so high. He wears a waistcoat of lily pads and he speaks in rhyme. He has something that belongs to our employer. There is a large reward.
  if party nib
    * Nib is hiding behind you and trying hard to look like a rain-barrel.
  choice
    "Never seen him."
      psb_redactor_asker: No. Nobody here ever has. We shall ask again tomorrow, and the day after that.
    "Who's your employer?"
      psb_redactor_asker: A gentleman of the theatre. He likes to cut out things he finds untidy. I think he would find you untidy.
    "He's with me. And you're leaving."
      psb_redactor_asker: Ah. Then we do not need to pay you. We will simply take him.
      battle redactor_censor censer_priest redactor_acolyte redactor_acolyte
      if won
        scene fall psb_redactor_asker
        * The masks crack. There are no faces under them.
        set psb_askers_gone
        xp 500
        if party nib
          nib: The lamp-person FOUGHT for Nib! In the market, in front of everyone! Nib will never stop talking about this.

[npc psb_fishwife]
name = Goody Marrable
sprite = char.villager_f
face = face.folk.villager_f.5
script:
  if q.psb_q_poet == 10 and !psb_poet_fish
    psb_fishwife: The Sable Roll? Of course I know it. I've sung it gutting herring since I was six. "Oh the tide came up on Cordwainers' Lane..." And so on, and then the last verse, the one about the...
    psb_fishwife: About the... Hm. It has a ship's name in it. That's the rhyme. I've sung it ten thousand times! Where's it gone?
    set psb_poet_fish
    run psb_poet_count
  elif plume_tides
    psb_fishwife: Herring's gone up a penny since the fleet burned. Everything's gone up a penny.
  else
    psb_fishwife: Fresh fish, in on the dawn boats! There are fewer boats every week, with the lighthouse dark. My man only goes out by day now.
    if isl_hag_dead
      psb_fishwife: Not any more, though! The light's back. He went out last night and came home singing. He's a terrible singer. I was so glad to hear it.

[script psb_poet_count]
script:
  if psb_poet_fish and psb_poet_salt and psb_poet_bard and q.psb_q_poet == 10
    * You have asked all three, and nobody remembers the last verse. But all three can hum it.
    quest psb_q_poet 20

[npc psb_child_pip]
name = Pip
sprite = char.child_m
face = face.folk.child_m.1
move = wander
script:
  if nib_joined and !plume_tides
    psb_child_pip: I know who the grey men want, and I'm not telling. He gave me a button once and said it was a doubloon. I KNEW it was a button, but I kept it anyway.
  elif isl_hag_dead
    psb_child_pip: The light's back on! I counted it. It comes round every nine breaths. I stayed up all night to watch.
  else
    psb_child_pip: Did you know there's a street under the water? Cordwainers' Lane. You can see the chimneys at low tide. My gran was BORN down there, before the sea came in.

[npc psb_old_salt]
name = Old Bartholomew
sprite = char.sailor
face = face.folk.sailor.0
script:
  if q.psb_q_poet == 10 and !psb_poet_salt
    psb_old_salt: The Roll? I was singing that before your father was born. It has seven verses, and each one's about a ship that was lost off this coast. It's so we don't forget them.
    psb_old_salt: First the Merry Widow. Then the Patience, the old one. The Calder Rose, the Unwise, the Second Wind, the Betsy Gray. And the seventh...
    * He stops with his mouth open.
    psb_old_salt: I know there are seven verses. I've sung seven all my life. But I can only count six ships. What was the seventh?
    set psb_poet_salt
    run psb_poet_count
  elif has_ship
    psb_old_salt: That's your ship, is it? She's a good one. Talk to her now and then. They sail better for it.
  else
    psb_old_salt: I like to sit at the end of the pier and look at the sea. I've done it for sixty years.
    psb_old_salt: You want a ship, don't you? Try the Blotted Flag. All the captains drink there.

[npc psb_porter]
name = Quay Porter
sprite = char.villager_m
face = face.folk.villager_m.0
script:
  if plume_tides
    psb_porter: Half the pirate ships came limping in here, all scorched. I've been carrying burnt rope all week. The Admiral tips well, I'll give her that.
  else
    psb_porter: Mind your backs! Cask coming through. Don't ask me what's in it. I only know it's heavy.
    psb_porter: The brig Patience has been tied up here for two weeks with her hatches sealed. The Harbour Office won't let her unload. There's something wrong with her papers.

[npc psb_quarter_watch]
name = Quarter-Warden Shale
sprite = char.guard
face = face.folk.guard.3
script:
  if psb_verger_done
    psb_quarter_watch: The bell's stopped. It's the first quiet night-watch I've had in a year. I thought I'd like it more than I do.
  else
    psb_quarter_watch: This is the edge of the Drowned Quarter. The shoemakers lived here, sixty years ago. Then the sea-wall broke one night, and the water took four streets and a chapel.
    psb_quarter_watch: I won't stop you going in. I just count who does, so the Moot knows how many didn't come out. There are monsters in the water. There are people living down there too, because nobody collects rent.
    if !night
      psb_quarter_watch: Come back after dark some time and listen. There's a bell ringing down there, and nobody to ring it. I've stopped reporting it.

[npc psb_nix_crier]
name = Brother Chance
sprite = char.monk
face = face.folk.monk.3
script:
  psb_nix_crier: Friend! Come in and pray to Nix, the god of luck and accidents! He never promises anything, so he never lets you down!
  choice
    "What does Nix ask of people?"
      psb_nix_crier: Put a coin on the altar, and don't complain about how it lands. That's all.
    "I've seen things the gods made. I have questions."
      psb_nix_crier: Then you've come to the right place. The gods wrote the world with the First Pen. They say it was dipped too deep and made a blot, and the blot was Nix. Every accident since has been his. Even the sea, some say.
    "Not today."
      psb_nix_crier: Another day, then. I bet a penny you'll be back.

[npc psb_flag_bard]
name = Kit Larkspur
sprite = char.bard
face = face.folk.bard.1
script:
  if q.psb_q_poet == 10 and !psb_poet_bard
    psb_flag_bard: I sing the Sable Roll for a living. Seven verses about seven wrecks. I get a penny a verse, and two if they cry.
    psb_flag_bard: But for a month now I've had to play the seventh verse on the fiddle, because I can't remember the words. The tune's still there. I thought it was just me. Then I asked around, and nobody else knows them either.
    psb_flag_bard: A ship's name has gone out of the song. I think that means the ship itself is gone, erased, and none of us knows which one it was.
    set psb_poet_bard
    run psb_poet_count
  elif plume_tides
    psb_flag_bard: I have a new song, "The Burning of the Debt". It has twelve verses. The Admiral's paying me not to sing three of them.
  elif nib_joined
    psb_flag_bard: You have Nib with you? Watch out. He'll teach you a song about forty houses and a cracked bell. It's very silly, and you won't be able to stop singing it.
  else
    psb_flag_bard: This is the door of the Blotted Flag. All the pirate captains drink in there. I play out here, because inside they throw things at me.

[npc psb_cat]
name = The Harbour Cat
sprite = char.cat
face = face.folk.cat.0
script:
  * The cat is sitting in front of a patch of cobbles that has gone white. It does not look round. Perhaps there was a fish-stall here once.
  if party elowen
    elowen: It is waiting for someone to feed it. It does not remember who. It only remembers what time they came.

[npc psb_spice_merchant]
name = Farid of Tamar
sprite = char.qasrethi_m
face = face.folk.qasrethi_m.0
script:
  if party saffi
    psb_spice_merchant: Peace on your house... Forgive me. You look very like the Zahir family. No, no, I say nothing. I only sell pepper.
    saffi: You sell it at four times what it costs in the Zahirat.
    psb_spice_merchant: And you argue like the Zahir family, too.
  elif library_burned
    psb_spice_merchant: You have heard about the Library, of course. I had a cousin who worked there, on the ninth floor. He writes that he is safe, but the books are gone.
  else
    psb_spice_merchant: Pepper, saffron, salt from the white pans! I came up here from the desert for one season, eleven years ago. I had never seen the sea before. I still can't stop looking at it.

[npc psb_town_crier]
name = The Moot's Crier
sprite = char.villager_m
face = face.folk.villager_m.5
script:
  if plumes_lost
    psb_town_crier: Hear ye! The King of Caldermark is dead! Something terrible has happened to Highcalder! No ships will sail north! The price of passage south has tripled!
  elif plume_tides
    psb_town_crier: Hear ye! The fleet of the Blotted Flag has burned at anchor off the Teeth! The Admiral is alive! Harbour dues are still payable!
  elif isl_hag_dead
    psb_town_crier: Hear ye! The light on Lantern Rock is LIT! Ships may sail by night again! The Moot thanks whoever did it!
  else
    psb_town_crier: Hear ye! The light on Lantern Rock is still out! Ships may enter the harbour by day ONLY! The Moot offers a wrecked ship to anyone who gets it lit again!
    psb_town_crier: Hear ye! The people in grey who are asking questions are NOT officers of the Moot! You do not have to answer them!

[script psb_rub_headland]
script:
  * Under the lichen, someone has cut a long row of marks into the cliff. They are not letters. They are notches, long and short, running east. It is a record of the tides, going back nine hundred years.
  * The last notch is fresh. Somebody is still adding to it.
  if !psb_rub_headland_done
    * Lower down, in small letters and a different hand: "The page floats on the sea. Mind the edge."
    xp 300
    give seed_wit 1
    set psb_rub_headland_done

# ------------------------------------------------------------------ the Tarred Gull

[npc psb_innkeeper]
name = Dorcas Whelk
sprite = char.innkeeper
face = face.folk.innkeeper.4
script:
  psb_innkeeper: Welcome to the Tarred Gull. It's twenty-five gold a night and the beds are dry. My brother-in-law Barnaby makes the stew, so don't blame me for it.
  choice
    "A room."
      inn 25
    "Does anyone play cards?"
      psb_innkeeper: Tarry Bess plays Blot at the back table. Watch her left hand.
      cards tarry
    "What's the news on the quay?"
      if plume_tides
        psb_innkeeper: You are! I've had three captains in here saying they were on the deck of the Debt when it burned. I don't believe any of them.
      elif q.mq05 >= 30
        psb_innkeeper: There are people in grey cloaks asking after a Murkin. I told them I can't tell one frog from another. One of them wrote that down.
      else
        psb_innkeeper: The lighthouse is dark and the pilots are scared. The brig Patience can't unload because of her papers. And the poet in the corner hasn't paid me since he forgot his verse.
    "Nothing."

[npc psb_guest_dvarrin]
name = Hod Saltbraid
sprite = char.dvarrin_m
face = face.folk.dvarrin_m.3
script:
  if party brakka
    psb_guest_dvarrin: Ironvow! Dorrin's niece, here by the sea! Does your uncle know?
    brakka: My uncle knows, I carved it on his door. Sit down, Hod. You owe my aunt for a grindstone. It says so on your left braid.
  elif moot_swayed
    psb_guest_dvarrin: I've had word from home. The gates are open and the Hammers are arming. I never thought I'd see it. I'm selling up here and going back to fight.
  else
    psb_guest_dvarrin: I buy salt. I've come down from Brannoch to this wet town every year for twenty years. It gets damper every time.
    psb_guest_dvarrin: They write their contracts in INK here, on PAPER. It all goes soggy. I carve mine on the bar. Dorcas charges me for the bar.

[npc psb_guest_poet]
name = Ellis Thrum
sprite = char.bard
face = face.folk.bard.0
script:
  if q.psb_q_poet == 100
    psb_guest_poet: They're singing my verse! A girl on the fish-quay got it wrong this morning. That's how I know it's caught on.
  elif q.psb_q_poet == 20
    psb_guest_poet: Well? Did anyone have it?
    choice
      "Nobody. But everybody can hum it."
        psb_guest_poet: They can hum it? So the tune is still there, and only the words are gone.
      "There were seven ships. Now there are six. One's been erased."
        psb_guest_poet: Erased? Not sunk. If it had sunk, we'd remember it. That's what the song is FOR.
      "The verse is gone. Write a new one."
        psb_guest_poet: Just write another? ...Yes. Perhaps I can.
    psb_guest_poet: I can't bring the old verse back if nobody remembers it. But I can write a seventh verse about the missing one. "And one more went, we know not which, we only know the tune." How should it end?
    choice
      "\"...so sing her home regardless, boys, and leave a lamp for one.\""
        psb_guest_poet: Leave a lamp. Oh, that's kind. That'll make them cry.
      "\"...she owes us for the chorus still, and never paid for none.\""
        psb_guest_poet: Ha! They'll love that in the Flag. A ship that never paid for her own song.
      "\"...and if you took her, hear us now: we noticed she was gone.\""
        psb_guest_poet: That sounds like a threat. Good. I'll keep it exactly like that.
    * Ellis Thrum writes for some time, moving his lips. When he looks up, he has ink on his nose.
    psb_guest_poet: Take this, please. A captain left it on the table instead of paying. It's meant to be lucky.
    give lucky_coin
    gold 150
    xp 500
    quest psb_q_poet 100
  elif q.psb_q_poet == 10
    psb_guest_poet: Ask Old Bartholomew on the north pier, Goody Marrable in the market, and Kit Larkspur outside the Flag. If those three don't know it, nobody in Port Sable does.
  else
    psb_guest_poet: Do you know "The Sable Roll"? Everyone here does. It has seven verses, and each one is about a shipwreck.
    psb_guest_poet: I was copying it out for the Moot. I got to the end of the sixth verse and I couldn't remember the next one. I KNOW that song. I learned it before I could walk. The last verse is just gone.
    choice
      "I'll ask around for it."
        psb_guest_poet: Would you? I'm too ashamed. A poet who's forgotten his own town's song! Try the old people. They remember songs best.
        quest psb_q_poet 10
      "This might be more than bad memory."
        psb_guest_poet: Don't say that. I lie awake thinking it. Please ask about for me. If it's only me, I'm a fool. If it's everyone...
        quest psb_q_poet 10
      "Songs get lost."
        psb_guest_poet: Not this one. This is how we remember our lost ships.

# ------------------------------------------------------------------ shops

[npc psb_shop_general]
name = Prudence Whelk
sprite = char.merchant
face = face.folk.merchant.6
script:
  psb_shop_general: This is Whelk and Daughter. I'm the daughter. Mother runs the inn, the Tarred Gull. What do you need? Everything's waxed to keep the damp out.
  shop psb_general

[npc psb_shop_customer]
name = A Pilot's Wife
sprite = char.villager_f
face = face.folk.villager_f.2
script:
  if isl_hag_dead
    psb_shop_customer: Lamp oil, please, Prudence, the good kind. My husband's working nights again. I'm so glad the light's back.
  else
    psb_shop_customer: Three pilots went up the Rock to see about the light. My husband wanted to go too, so I hid his boots. Now I keep buying him tobacco because I feel bad about it.

[npc psb_shop_smith]
name = Gideon Strake
sprite = char.smith
face = face.folk.smith.3
script:
  psb_shop_smith: This is the Careened Anvil. My steel is tinned so it won't rust, and I test every blade on a mooring post. What do you need?
  shop psb_armoury

[npc psb_smith_prentice]
name = Wick
sprite = char.child_m
face = face.folk.child_m.4
script:
  if party brakka
    psb_smith_prentice: Is that a real Dvarrin maul? Does it have a name? Master Strake says tools don't need names.
    brakka: It's called Counter-argument. And your master's wrong. Tell him I said so, loudly.
  else
    psb_smith_prentice: I work the bellows. I've done it for two years. Master Strake says he'll let me hit something when I can keep the fire one colour all day.

[npc psb_cartographer]
name = Ysolde Marrin
sprite = char.scholar
face = face.folk.scholar.7
script:
  if q.isl_q_remedy == 100
    psb_cartographer: The Sovereign Remedy is on my chart at last, in ink, with a little wreck drawn beside it. The map is finished! I expect I'll find a mistake in it by Thursday.
  elif q.isl_q_remedy == 30
    psb_cartographer: You found her? I don't care about the cask. WHERE is she?
    * {wren} points to the place on the chart: the south-east shore, under the red cliff. Ysolde Marrin draws a very small wreck there. Her hand shakes a little.
    psb_cartographer: That mark on your copy is Reckon's. I know his hand. Did he say anything?
    choice
      "He said he can still draw a coast."
        psb_cartographer: He never could! ...Well, he could. Don't tell him. It's been eleven years. I suppose one of us will have to go and visit.
      "He said your Gullsworth depths are a fathom out."
        psb_cartographer: They are NOT. I'll go down there this week and prove it to his face. Only because of the depths, you understand.
      "He burned his half to spite you. But he remembers all of it."
        psb_cartographer: Of course he burned it. Stubborn old... He remembers it? All of it? Hm.
    psb_cartographer: Here. This is your fee, and my own magnifying glass. It's good for finding things that are hard to see.
    gold 500
    give seed_wit 1
    give clear_lens
    xp 800
    quest isl_q_remedy 100
  elif q.isl_q_remedy >= 10
    psb_cartographer: My old pilot, Reckon, took the other half of that chart. He retired to Corsair's Rest. Find him, and you'll find the wreck.
  elif has_ship
    psb_cartographer: A captain, with a real ship! Then I have a job for you. Look at this.
    * She unrolls a chart. It has been torn across, halfway down an island.
    psb_cartographer: This is about the Sovereign Remedy, a royal medicine ship. She was lost in 1140, carrying a cask of medicine to a dying queen. She's somewhere on the south shore of the island of Corsair's Rest. THIS is the north half of the only chart. My pilot took the south half when we quarrelled.
    psb_cartographer: Find him. He's called Old Reckon, and he lives at Corsair's Rest. Then find the ship. You can keep the cask. I only want to know where she is, so I can put her on my map.
    give isl_chart_scrap
    quest isl_q_remedy 10
  else
    psb_cartographer: I'm Marrin. I make charts of the coast. The coast keeps moving, so there's always work.
    psb_cartographer: Lately something's wrong. Look: Gannet Skerry, a small island north of the Rock. It's been on every chart since my grandmother's. I sailed out last month and it's not there. There's only deep water, with a white patch on top.
    psb_cartographer: I haven't taken it off the chart, and I won't.

[npc psb_chart_clerk]
name = Inky Tobias
sprite = char.villager_m
face = face.folk.villager_m.3
script:
  psb_chart_clerk: I do the lettering on the charts. Mistress Marrin won't let me draw sea-serpents. She says there are real ones and it isn't funny.
  if knows_asterane
    psb_chart_clerk: You look as if you've seen an older map than ours. Don't tell her. She'd want to copy it, and I'd have to do the lettering.

# ------------------------------------------------------------------ the Harbourmoot

[npc psb_moot_fenwick]
name = Moot-Member Fenwick
sprite = char.noble_m
face = face.folk.noble_m.0
script:
  if plume_tides
    psb_moot_fenwick: The Admiral has lost her feather and half her fleet. Do you know what that does to the price of insurance?
  else
    psb_moot_fenwick: I speak for the Chandlers. Madam Sabra, opposite, speaks for the Shipowners. We disagree about the harbour chain. My father disagreed with the last Shipowner about it, too.
    psb_moot_fenwick: I rather enjoy it. I don't think either of us wants to win.

[npc psb_moot_sabra]
name = Moot-Member Sabra
sprite = char.noble_f
face = face.folk.noble_f.3
script:
  if plumes_lost
    psb_moot_sabra: There's nothing left to trade with in Caldermark. I am sorry for them. The Moot must decide whether we take in the people who got out, or shut the gates. I shall vote to take them in.
  else
    psb_moot_sabra: Fenwick will have told you about the chain. Ignore him. What matters is the white water. We've lost four ships this year. We found no wreckage, and the sailors' own wives can't remember their faces.
    psb_moot_sabra: I wanted to write them down as "lost at sea". The Harbourmistress would only write "lost". I think she was right.

[npc psb_moot_clerk]
name = Clerk of the Moot
sprite = char.scholar
face = face.folk.scholar.0
script:
  if q.psb_q_manifest == 20 and has psb_manifest
    psb_moot_clerk: A manifest? For the Patience? With... oh. Oh, I see. Every third line is gone.
    psb_moot_clerk: You know what Quoy will do with this, don't you? He'll make something up to fill the gaps. He's a good clerk. He likes things tidy.
    choice
      "File it as it is, gaps and all."
        psb_moot_clerk: Then I will. Volume four hundred and two: "Manifest of the brig Patience, one-third missing. Cause: erasure." We've never written that word in our books before. The Harbourmistress will be glad you brought this. Here is something for your trouble.
        take psb_manifest
        set psb_manifest_filed
        give clear_lens
        gold 200
        xp 700
        rep lodge 3
        quest psb_q_manifest 100
      "Not yet. Quoy asked for it first."
        psb_moot_clerk: As you like. But if Quoy fills in the gaps, nobody will ever know they were there.
  elif psb_manifest_filed
    psb_moot_clerk: We have a new column in the ledger now: "Erased". There have been eleven entries since yours. Every morning I hope I won't need to write another.
  else
    psb_moot_clerk: These books list every ship, cargo and person that has come through this harbour since the city was founded. There are four hundred and two volumes. I'm writing the last one. I try not to make blots.

[npc psb_petitioner]
name = A Petitioner
sprite = char.farmer
face = face.folk.farmer.6
script:
  psb_petitioner: I've come about my brother. He was a pilot. He went up the Rock and he didn't come back. I want his name in the book. They say they can't do it without a body.
  if isl_hag_dead
    psb_petitioner: They've put him in the book, yesterday, after the light came back. The lighthouse keeper remembered his name. He'd remembered all of them, the whole month.

# ------------------------------------------------------------------ the Chapel of the Blot

[npc psb_nix_priest]
name = Mother Hazard
sprite = char.priest
face = face.folk.priest.7
script:
  psb_nix_priest: The altar's there. Put a coin on it and spin it. If it lands with the drop up, Nix has heard you. If it lands with the drop down, he's heard you and he's laughing.
  choice
    "(Spin a coin: 10 gold.)" if gold >= 10
      gold -10
      if rand < 45
        * The coin spins, wobbles, and falls with the drop up. Mother Hazard nods.
        psb_nix_priest: Nix has heard you. Go on with whatever you were doing.
        heal
      else
        * The coin rolls off the altar, across the floor, and into a crack. It lands in water somewhere under the chapel.
        psb_nix_priest: Ah. The sea's taken it. That's a kind of blessing too. Probably.
    "They say Admiral Vance owes your god something."
      psb_nix_priest: Everybody owes Nix something. But yes, hers is a big one. I don't know the details. Ask at the shrine on Corsair's Rest. The priestess there is called Aunt Sixes. Don't play dice with her.
    "Why worship the Blot?"
      psb_nix_priest: The other gods planned everything, and look at the world now. Nix is the god of accidents. The sea was an accident, they say, and so was laughing. I like those best.

[npc psb_nix_gambler]
name = A Ruined Gentleman
sprite = char.noble_m
face = face.folk.noble_m.4
script:
  if psb_ship == 1
    psb_nix_gambler: Fenn LOST? To you? I've prayed for that for nine years!
  else
    psb_nix_gambler: I lost a warehouse to Ambrose Fenn, playing Blot. Then I lost a second one. I've come to pray, so that I don't bet the third.
    psb_nix_gambler: He always has the Drowned King. Always. Nobody's that lucky. I think he keeps it up his sleeve.

[script psb_rub_chapel]
script:
  * The chapel wall is covered in scratched tallies: wins, losses, and debts to Nix. The rubbing shows something much older underneath, cut in clumsy letters:
  * "T. VANCE HIS MARK. BY THEIR RULES I WON IT FAIR. BY MINE I CHEATED. NIX SAW IT."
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
      psb_tally_clerk: You gave it to the Moot, with the gaps showing. I couldn't have done that. I've tried to be angry with you, but I'm only tired. The Patience unloaded this morning. Two-thirds of a cargo. Nobody asked about the rest.
    else
      psb_tally_clerk: "Fourteen bales, sundry." "Nine casks, sundry." I made it all up. The Patience has unloaded and the books balance. I still check them every night.
  elif q.psb_q_manifest == 20 and has psb_manifest
    psb_tally_clerk: You found it! Oh, well done, give it... You've read it. I can see you've read it.
    psb_tally_clerk: I didn't lose it. I threw it away in the Quarter. I came in one morning and every third line had gone white, as if that cargo had never existed. A third of the ship's hold is empty, too. And the crew swear it always was.
    psb_tally_clerk: Let me have it. I'll write something sensible in the gaps. Then the ship can unload, and nobody has to be frightened.
    choice
      "Here. Make the books balance."
        psb_tally_clerk: Thank you. Thank you. It's better this way. People would only worry.
        take psb_manifest
        gold 350
        xp 500
        quest psb_q_manifest 100
      "No. People should know. The Moot should have it."
        psb_tally_clerk: Then take it up the hill to the Moot. Don't tell me what they say. I'm a coward, I know.
      "What do you think was on those lines?"
        psb_tally_clerk: I don't know. I checked the Patience's cargo myself, back in Saltreach. I must have seen every bale, but I only remember two-thirds of them. I do remember being very tired that evening, as if I'd counted a lot more.
  elif q.psb_q_manifest == 10
    psb_tally_clerk: Try the Drowned Quarter, down past the Flag. Things that fall in the harbour wash up there. Somebody will have it. They fish everything out of the water, in case it's food.
  else
    psb_tally_clerk: This is the Harbour Office. You pay your dues here, for cargo in and cargo out.
    psb_tally_clerk: You have an honest face, and I'm in trouble. The brig Patience can't unload because I don't have her manifest, the list of her cargo. It was, ah, lost. In the Drowned Quarter. The wind took it.
    choice
      "I'll look for it."
        psb_tally_clerk: Would you? Quietly? I'd pay you for it. And please don't read it.
        quest psb_q_manifest 10
      "The wind took it? Out of a closed office?"
        psb_tally_clerk: It was a strong wind. Look, will you find it? ...Thank you. Please don't read it.
        quest psb_q_manifest 10
      "That's not my problem."
        psb_tally_clerk: No. No, it's mine.

[npc psb_pilot_retired]
name = Pilot Gaunt
sprite = char.sailor
face = face.folk.sailor.3
script:
  if isl_hag_dead
    psb_pilot_retired: The light's back, so I can go back to work. I'm sixty-one. I was enjoying the rest, if I'm honest.
  else
    psb_pilot_retired: I've brought ships in past Lantern Rock for thirty-eight years, but I won't go near it now. I can't do it without the light.
    psb_pilot_retired: Three of our pilots went up to see what was wrong. Marsh, Ollery and the Petch boy. Marsh was the best of us. If he didn't come back, no pilot can fix it.

# ------------------------------------------------------------------ houses

[npc psb_widow_anstice]
name = Widow Anstice
sprite = char.elder_f
face = face.folk.elder_f.2
script:
  if q.psb_q_bell == 100
    if psb_bell_rung
      psb_widow_anstice: You rang it with him. He'd have liked that. He always rang it alone. I think he always wanted some help, but he never asked.
    else
      psb_widow_anstice: It's quiet now, and I can sleep. I thought that was what I wanted. I miss him. I keep the rope on his side of the bed.
  elif q.psb_q_bell == 20
    psb_widow_anstice: That's his rope. That's his knot. Nobody else could tie it. Where did you...? No. Tell me slowly.
    choice
      "He was still ringing, for the people nobody remembers. He's stopped now."
        psb_widow_anstice: He used to say every stroke of the bell was somebody's name. That's just like him.
      "It was his ghost. It's at rest now."
        psb_widow_anstice: Then it was him. He always did his duty, my Abel. Thank you.
      "The bell won't bother you again."
        psb_widow_anstice: It never bothered me. I only wanted to know who it was.
    take psb_chapel_bell_rope
    psb_widow_anstice: I can only pay you with this. It was his. He wore it when he rang on stormy nights. He said it kept him awake.
    give wakeful_pin
    xp 700
    quest psb_q_bell 100
  elif q.psb_q_bell == 10
    psb_widow_anstice: They say the chapel's at the very bottom, where the lane ended. It's called Saint Aumra's. Look for the bell-tower. The top of it still sticks out of the water.
  else
    psb_widow_anstice: Come in, come in. You'll let the damp in.
    psb_widow_anstice: My husband was the verger of Saint Aumra's-by-the-Wall. He looked after the chapel. The night the sea came in, he went back for the bell. That was sixty years ago. I never saw him again.
    psb_widow_anstice: This past year the bell has started to RING. At night, under the water. First evensong, and then the slow ringing for the dead. Abel always rang that too slowly. And it's too slow now.
    choice
      "I'll go down and see who's ringing."
        psb_widow_anstice: Would you? I'm past ninety and I can't go myself. I have to know.
        quest psb_q_bell 10
      "Does anyone else hear it?"
        psb_widow_anstice: The warden at the Quarter does, but nobody listened to him, so he's stopped saying it. Will you go?
        quest psb_q_bell 10
      "It may only be the tide moving it."
        psb_widow_anstice: The tide wouldn't ring it too slowly, dear. Only Abel did that. Please go and look.

[npc psb_captain_orrery]
name = Captain Orrery
sprite = char.elder_m
face = face.folk.elder_m.3
script:
  if isl_kraken_dead
    psb_captain_orrery: It's dead? You're sure? You saw the eye close? What colour did it go? Grey... Thank you.
    psb_captain_orrery: I've thought about that thing every day for thirty years. I don't know what I'll do now. Sit down. Tell me again, slowly, from the start.
    if !psb_orrery_paid
      psb_captain_orrery: Here. My sea-chest's been packed for years, for a voyage I was never going to make. You have what's in it.
      give seed_life 1
      gold 1200
      set psb_orrery_paid
  elif isl_maw_known
    psb_captain_orrery: Go south-east of the Teeth, where the chart says "The Maw" and nothing else. Stop the ship and wait. It will come up to look at you. It's curious.
  else
    psb_captain_orrery: Don't mind the leg. It's whalebone. A monster took the real one.
    psb_captain_orrery: I was captain of the Constance. South-east of the Teeth there's a deep place the corsairs call the Maw. The Kraken lives in it. It has arms as big as ship's masts, and one eye. It pulled my ship under in a minute.
    choice
      "Where exactly?"
        psb_captain_orrery: You mean it? Nobody ever means it. Give me your chart. There. That's as near as I can mark it. If you kill it, come and tell me what colour the eye goes.
        set isl_maw_known
        quest isl_q_kraken 10
      "Why are you telling me?"
        psb_captain_orrery: Because I'm too old to go after it myself. The corsairs have a bounty on it, and nobody's ever claimed it. Give me your chart, and I'll mark the place.
        set isl_maw_known
        quest isl_q_kraken 10
      "I'll stay away from it."
        psb_captain_orrery: Very wise. I wish I had.

[npc psb_murkin_ma]
name = Mama Plash
sprite = char.murkin_a
face = face.folk.murkin_a.4
script:
  if party nib
    psb_murkin_ma: NIB! Wipe those feet. Has Nib eaten? Nib has not eaten. Sit. Big folk, sit too. There are flies in honey. Nobody leaves Plash's house hungry.
    nib: Mama Plash is not Nib's real mama. She is everyone's mama. There is a lot of soup.
    psb_murkin_ma: Nib came to this door nine winters ago, so small, singing a song about houses. He would not say where he was from. Plash asked in every lily-town from here to Puddlewick. Nobody had heard of his village. It made Nib sad, so Plash stopped asking.
  elif plume_tides
    psb_murkin_ma: You looked after our Nib on the burning ship. Plash heard about it. Plash has cousins under every pier. There is honey-fly in the pot. Eat. No arguing.
  else
    psb_murkin_ma: This is Plash's Lily-Lodging. Murkin sleep free, big folk pay double, and wet boots stay at the door. Plash's house, Plash's rules.

[npc psb_murkin_kid]
name = Tadpole Pol
sprite = char.murkin_b
face = face.folk.murkin_b.1
move = wander
script:
  if party nib
    psb_murkin_kid: Nib! Nib! Sing the Forty Houses! Do the chorus!
    nib: "Oh there's forty little houses and they're all of them damp, and the bell goes TUNK instead of..." No. Not now, small Pol. Nib is working. Nib has important friends now.
  else
    psb_murkin_kid: Pol can jump from the bed to the door! Pol could jump further, but the door is there. When Pol is big, Pol will be mayor of Puddlewick. Or a pirate. Can Pol be both?

[npc psb_murkin_gran]
name = Granny Sedge
sprite = char.murkin_a
face = face.folk.murkin_a.2
script:
  psb_murkin_gran: Sedge is old. Sedge has been to four hundred and six funerals and laughed at all of them. Where Sedge is from, that is good manners. We say Nix told the world as a joke.
  if nib_joined
    psb_murkin_gran: That Nib, though. Sedge listens to his silly song. All those houses, all those names. Sedge does not think he made them up.
  else
    psb_murkin_gran: Sedge used to trade with a town in the fen, as a girl. Now Sedge cannot think of its name. Sedge goes to look, and there are only reeds. That is not a funny joke.

[npc psb_fishmonger]
name = Josiah Brill
sprite = char.merchant
face = face.folk.merchant.0
script:
  psb_fishmonger: Welcome to the Fish Hall. The eel's smoked over oak, and the whelks are pickled. My wife won't tell me what in. Both will keep for a long voyage.
  shop psb_fish

[npc psb_merrow_trader]
name = Ssael of the Outer Shoal
sprite = char.merrow
face = face.folk.merrow.1
script:
  if has isl_merrow_verse or isl_sung_in
    psb_merrow_trader: You have been in the Deep. You are humming, dry-foot. You do not even notice. It is the homecoming verse. I have not heard the low part since I came up here to sell fish. Please stand there a moment. Do not stop.
  elif q.mq05 >= 50
    psb_merrow_trader: You want Merrowdeep? East of the Rock there is a stone that gulls will not land on. The way in is under its north side, at high tide. Do not write anything there.
  else
    psb_merrow_trader: I trade pearls for iron hooks. At home they say my voice has gone thin from talking like you.
    psb_merrow_trader: Are you looking for the prices? They are not written down. We do not write. I will sing them to you.

[npc psb_fish_buyer]
name = Cook from the Calder Rose
sprite = char.villager_f
face = face.folk.villager_f.3
script:
  if aldric_dead
    psb_fish_buyer: We're not sailing. Nobody knows if there's still a Highcalder to sail to. I have sixty pounds of eel going bad and a crew that wants to be paid.
  else
    psb_fish_buyer: I'm buying sixty pounds of eel for the King's kitchens in Highcalder. The poor man can't eat it. They say he only takes broth now. But the kitchen orders it every month, just the same.

[npc psb_doctor_pell]
name = Doctor Araminta Pell
sprite = char.scholar
face = face.folk.scholar.7
script:
  if q.psb_q_cylinder == 100
    if psb_cylinder_kept
      psb_doctor_pell: I play it every evening. I haven't written down a single note. I sit on my hands.
    else
      psb_doctor_pell: I keep a blank cylinder on the shelf. I don't think I'll try to record the Merrow again.
  elif q.psb_q_cylinder == 20 and has psb_full_cylinder
    psb_doctor_pell: Is that... You got one. You GOT one! Eleven years! Give it here. No, wait. You look worried. What did they say?
    choice
      "She made me promise that it would never be written down."
        psb_doctor_pell: Never? But that's what it's for! I was going to write it all down and publish it. Eleven years!
        psb_doctor_pell: ...But if I do, they'll never sing for anyone again. Damn. DAMN. Give it here. I'll only listen. I promise.
        take psb_full_cylinder
        set psb_cylinder_kept
        give ring_wit
        gold 300
        xp 900
        quest psb_q_cylinder 100
      "(Say nothing of the promise. Hand it over.)"
        psb_doctor_pell: Oh, listen to that! It's beautiful. I'll have it all written down by morning.
        fx dark
        time until 8
        fx light
        * By morning she has written it down. She plays it to you from the page on a little reed organ. Every note is right, but it sounds dull. It isn't the song you heard at Merrowdeep.
        psb_doctor_pell: Strange. It was better on the wax. I must have the speed wrong. I'll keep working on it.
        take psb_full_cylinder
        gold 600
        xp 600
        quest psb_q_cylinder 100
      "She asked that it not be written down. So I'm breaking it. (Break the cylinder.)"
        * The wax snaps. Doctor Pell cries out. Then, slowly, she sits down.
        psb_doctor_pell: ...You're right. I would have written it down. I couldn't have stopped myself. Take these. They're the only other Merrow things I have.
        take psb_full_cylinder
        give isl_singing_shell 3
        xp 900
        rep flag 2
        quest psb_q_cylinder 100
  elif q.psb_q_cylinder == 10
    psb_doctor_pell: Merrowdeep is east of Lantern Rock. Ask nicely, and don't mention me. And keep the cylinder warm, or the wax won't work.
  else
    psb_doctor_pell: Don't touch the cylinders! I'm Doctor Pell. I study music. The Athenaeum says the Merrow have no books, so they have nothing worth studying. Nonsense! They have songs, hundreds of them. They just won't let anyone write them down.
    psb_doctor_pell: I've recorded gulls, storms and one very rude seal, but never a Merrow song. They stop as soon as I start. If you're going out to the isles, take a blank cylinder and try. They may like you better than me.
    choice
      "I'll take one."
        give psb_wax_cylinder
        quest psb_q_cylinder 10
      "Why do they stop?"
        psb_doctor_pell: They say a song dies when you write it down. It's only a superstition. Probably. Will you take a cylinder or not?
        choice
          "Yes."
            give psb_wax_cylinder
            quest psb_q_cylinder 10
          "No."
            psb_doctor_pell: Then goodbye. If you hear a gull on the way out, it's only a recording.
      "No, thank you."
        psb_doctor_pell: Then goodbye. If you hear a gull on the way out, it's only a recording.

[script psb_rub_emptyhouse]
script:
  * The table is laid for two. One wall and half the bed have gone white. The rubbing shows pencil marks on the wall, where someone measured a child's height, with dates. There was a name beside them once. It is gone.
  * The newest mark is two weeks old.
  if party corwin
    corwin: Greywatch looked like this. The tables were laid for dinner. I hope they never knew what was happening.
  if !psb_rub_empty_done
    xp 300
    set psb_rub_empty_done

[npc psb_cook_barnaby]
name = Cook Barnaby
sprite = char.villager_m
face = face.folk.villager_m.1
script:
  if q.psb_q_stew == 100
    psb_cook_barnaby: I make it on Sundays now. I always put out two bowls. I don't know why. Hetty says I always have.
    choice
      "(Buy a bowl of Forty-Fathom Stew: 120 gold.)" if gold >= 120
        gold -120
        give psb_barnaby_stew
      "It smells like home."
        psb_cook_barnaby: It does, doesn't it? I just can't think whose.
      "Good day, Barnaby."
  elif q.psb_q_stew == 20
    * The kitchen smells wonderful. Barnaby is standing over the pot with a spoon. He is crying.
    psb_cook_barnaby: That's it. That's Forty-Fathom Stew. I haven't tasted it in I don't know how long. But I didn't invent it. I can't cook this well. Somebody else made this up.
    psb_cook_barnaby: I taste it and I think: she put the whelks in last. Who's "she"? I never married. I was a ship's cook for thirty years and I never married. So who was she?
    choice
      "Someone you loved. She's been erased, but you still remember her stew."
        psb_cook_barnaby: Erased? There are two hooks by the door. I've hung my coat on the left one for thirty years, and I never used the other. I never knew why.
        psb_cook_barnaby: Then I'll keep making it, for her. Take some. Take plenty. She'd have wanted you to eat well. I know that much about her.
      "Perhaps you learned it from another cook."
        psb_cook_barnaby: Aye. Aye, that'll be it. I got it from some other ship's cook. ...Funny that it makes me cry.
      "It doesn't matter who. You have it back now."
        psb_cook_barnaby: Aye. I do. Here, take a bowl. Take three.
    give psb_barnaby_stew 3
    xp 600
    quest psb_q_stew 100
  elif q.psb_q_stew == 10
    if has psb_smoked_eel 2 and has psb_pickled_whelk 2 and has gul_gull_egg
      psb_cook_barnaby: Two eels, two whelks, and an egg, not even cracked. You're a marvel! Now out you go, and let me cook. Take a walk round the harbour and come back.
      take psb_smoked_eel 2
      take psb_pickled_whelk 2
      take gul_gull_egg
      time 120
      warp psb_city 6
      quest psb_q_stew 20
    else
      psb_cook_barnaby: I need two smoked eels and two pickled whelks. Brill has both at the Fish Hall. And a gull's egg. There's a girl in Gullsworth called Tansy who climbs for them.
  else
    psb_cook_barnaby: I was cook on the Calder Rose for thirty years. Now I've come ashore, and I can't make the one dish I was known for. Forty-Fathom Stew. I start it, and halfway through I can't remember what comes next.
    psb_cook_barnaby: I think it would come back to me if I had the right things in front of me. Would you fetch them? Hetty won't let me near the cliffs.
    choice
      "Tell me what you need."
        psb_cook_barnaby: Two Sable smoked eels. Two pickled whelks. And one fresh gull's egg. A child called Tansy collects them, over in Gullsworth.
        quest psb_q_stew 10
      "That's a strange thing to forget."
        psb_cook_barnaby: Isn't it? I must have made it a thousand times. Will you help?
        choice
          "I will."
            psb_cook_barnaby: Two Sable smoked eels. Two pickled whelks. And one fresh gull's egg. A child called Tansy collects them, over in Gullsworth.
            quest psb_q_stew 10
          "Sorry, no."
            psb_cook_barnaby: No, no. I understand. You're busy.
      "Find someone else to run your errands."
        psb_cook_barnaby: Right you are. Sorry to have bothered you.

[npc psb_cook_niece]
name = Hetty
sprite = char.villager_f
face = face.folk.villager_f.0
script:
  if q.psb_q_stew == 100
    psb_cook_niece: He hums when he cooks it, a tune I don't know. I set two bowls without thinking. I don't remember an aunt. I DON'T. But I keep laying a place for her.
  else
    psb_cook_niece: Uncle Barnaby's not been right since he came ashore. He stands at the stove with the spoon in his hand, as if he's waiting for someone to tell him what to do.
    psb_cook_niece: He keeps saying "ask your aunt". I don't have an aunt. He never married. Did he?

# ------------------------------------------------------------------ the Blotted Flag: the room

[npc psb_flag_quartermaster]
name = Quartermaster Ife
sprite = char.pirate
face = face.folk.pirate.2
script:
  if plume_tides
    psb_flag_quartermaster: The Debt's gone, and the Admiral's having a new ship built. She wants to call it the Paid in Full. I told her that's asking for trouble from Nix. She just laughed.
  elif isl_sung_in
    psb_flag_quartermaster: You've been sung in! I heard this morning. The Admiral will be pleased. She'll want to fight you, mind.
  else
    psb_flag_quartermaster: I buy powder and food for the Admiral's fleet. I don't talk about the Admiral.
    if party nib
      nib: Ife! It is Nib! Nib knew you from behind!
      psb_flag_quartermaster: I'm turning round, Nib. When I do, I want to see both your hands, and my purse.
    psb_flag_quartermaster: All I'll say is this. She's the best captain we've had in a hundred years, but for twenty years her luck's been getting worse. She knows why, and she won't tell us. She just holds on to that feather.

[npc psb_flag_drunk]
name = A Philosopher
sprite = char.villager_m
face = face.folk.villager_m.0
script:
  psb_flag_drunk: Never buy a ship. It's a hole in the water, and you pour money into it. And money is... Hm. I had something for that.
  if plume_tides
    psb_flag_drunk: I saw the fire from the pier. All those masts burning. I came straight back in here.

[npc psb_card_sharp]
name = Sprat
sprite = char.thief
face = face.folk.thief.3
script:
  if has psb_marked_deck
    psb_card_sharp: Is that... Don't wave it about! Is that Fenn's marked deck? The one from the wall? You went DOWN there for it?
    choice
      "It's yours for five hundred."
        psb_card_sharp: Done! That's cheap. I won't play with it. I'll just remind Ambrose Fenn that I have it, once a month, for the rest of his life.
        take psb_marked_deck
        gold 500
        xp 400
        rep marginals 3
        quest psb_q_cards 100
      "No. I have a use for it."
        psb_card_sharp: Then show it to Fenn while he still has a ship to lose. Or show it to Mother Careen. She throws cheats in the harbour.
        if q.psb_q_cards < 20
          quest psb_q_cards 20
      "Just showing it off."
        psb_card_sharp: You're showing off a marked deck in a pirate tavern? Put it away, before you get us both stabbed.
  elif q.psb_q_cards == 0 and !has_ship
    psb_card_sharp: I'm Sprat. I play Blot, the card game, for fifty gold a hand. I saw you looking at Fenn's table. Don't play him. Not until you know what's in his deck.
    psb_card_sharp: He used to have a marked deck with nine Drowned Kings in it. He got scared of being caught, so he had it bricked up in a cellar wall on Cordwainers' Lane, in the Drowned Quarter. It's still down there. If you had that deck, Fenn would do anything you asked.
    quest psb_q_cards 10
  psb_card_sharp: Do you want to play a hand? Fifty gold each, and the winner takes it all.
  choice
    "Fifty. Deal." if gold >= 50
      gold -50
      set psb_c_w 0
      run psb_cards_hand
      if psb_c_w >= 1
        psb_card_sharp: You win. Take it. I'll have it back by the end of the week.
        gold 100
      else
        psb_card_sharp: I win! Don't look like that. It's only cards.
    "No cards."
      psb_card_sharp: Sensible. Come back if you change your mind.

[npc psb_flag_corsair_a]
name = Corsair of the Regret
sprite = char.pirate
face = face.folk.pirate.2
script:
  if psb_ship == 2
    psb_flag_corsair_a: You threw us in the harbour! Me, the gunner, big Tobias and the bosun. It was a good fight.
  else
    psb_flag_corsair_a: We're Captain Brannigan's crew. We're the best on the coast, and we're bored stiff, because nobody will fight her. Do you want to win a ship?

[npc psb_flag_corsair_b]
name = Corsair of the Second Opinion
sprite = char.pirate
face = face.folk.pirate.0
script:
  if psb_ship == 1
    psb_flag_corsair_b: So you're the owner now. Captain Fenn paid us in promises. Do you pay in money? The landlady won't take promises.
  else
    psb_flag_corsair_b: I sail with Captain Fenn. Well, we mostly sit at anchor while he plays cards for other people's ships. He sells them back to them by the end of the week.

[npc psb_flag_mute]
name = The Man Who Was Aboard
sprite = char.faded
face = face.folk.faded.1
script:
  * He has gone grey all over, even his skin and clothes. There is a full glass in front of him with dust on it.
  "The Man Who Was Aboard": I was... aboard. I was aboard the... We sailed out of... There were forty of us, and a... a cat. I can see the cat.
  * Mother Careen puts a fresh glass beside the old one. She doesn't ask for money.
  if party elowen
    elowen: His ship was erased, and he is half erased with it. Sit with him a moment, {wren}. You can still remember him. The rest of us will forget.

# ------------------------------------------------------------------ the Drowned Quarter

[script psb_drowned_ambush]
script:
  scene near psb_watch_grey_a
  scene near psb_watch_grey_b
  * People in grey are wading from house to house with boat-hooks, searching everything that floats. One of them is humming.
  if party nib
    nib: Nib had a hiding place here, under the third step of the chandler's shop. Nib kept things in it. They have found the third step!
    "Grey figure": There he is, with the lamp-bearer. Our employer will be so pleased. Do we need the others? No. Erase them.
  else
    "Grey figure": The lamp-bearer. We cannot erase that one. But we can erase the friends.
  battle redactor_censor censer_priest redactor_censor censer_priest noflee
  scene hide psb_watch_grey_a
  scene hide psb_watch_grey_b
  * Four empty masks float away on the tide.
  xp 700
  if party nib
    scene beside crew_nib
    * Under the third step of the chandler's there is still a hole, with a tobacco tin in it. Nib opens it, turns away so nobody can see, and counts what is inside. Then he shuts it again.
    nib: All there. Nib is not saying what. It is private.

[npc psb_drowned_squatter]
name = Old Limpet
sprite = char.elder_m
face = face.folk.elder_m.4
script:
  if psb_limpet_traded
    psb_drowned_squatter: Limpet's doing nicely, thank you for asking. The tide brought me a chair this morning. It only has three legs, but I can lean it on the wall.
    end
  psb_drowned_squatter: Mind the step. There isn't one. I'm Limpet and I live here. There's no rent, and it's quiet.
  if q.psb_q_manifest == 10
    psb_drowned_squatter: A ship's paper? Came down the Harbour Office drain two weeks ago, all rolled up? I have it. I was going to paper the wall with it. It has a nice lot of white on it.
    choice
      "A hundred gold for it." if gold >= 100
        gold -100
        psb_drowned_squatter: A hundred! I'm rich!
        give psb_manifest
        set psb_limpet_traded
        quest psb_q_manifest 20
      "Two smoked eels for it." if has psb_smoked_eel 2
        take psb_smoked_eel 2
        psb_drowned_squatter: Sable eel! My favourite. Take your paper.
        give psb_manifest
        set psb_limpet_traded
        quest psb_q_manifest 20
      "It's not yours. Hand it over."
        psb_drowned_squatter: It came to my door! That's how I get everything. ...Oh, take it, take it. Don't shout at me.
        give psb_manifest
        set psb_limpet_traded
        quest psb_q_manifest 20
      "I'll come back."
        psb_drowned_squatter: All right. I'm not going anywhere.
  else
    psb_drowned_squatter: Are you going down to the chapel, at the bottom? There's a bell-ringer there who doesn't know he's dead. Be kind to him. They say he was a good man.

[script psb_rub_drowned_wall]
script:
  * The wall is green with slime. The rubbing shows a printed notice with the Moot's seal: "CORDWAINERS' WARD. The sea-wall is not safe. Householders are advised..." The rest is under water.
  * Beneath it, in chalk: "ABEL ANSTICE HAS GONE BACK FOR THE BELL. DO NOT WAIT. E."
  if !psb_rub_wall_done
    xp 300
    set psb_rub_wall_done

[npc psb_drowned_verger]
name = The Drowned Verger
sprite = char.ghost
face = face.folk.ghost.2
script:
  * This is Saint Aumra's-by-the-Wall. The chapel is full of water. In the broken tower a green old bell still hangs. A ghost in a ragged verger's gown stands under it and pulls the rope very slowly.
  "The Drowned Verger": ...and Margery Tull, lacemaker. And the Coombe children, three. And old Pask. And... and the next. There is a next. I had it.
  * He has not noticed the party. He is reading from a list in his other hand. The list is a blank, wet sheet of paper.
  "The Drowned Verger": The names went white on the page, one after another. I ring the bell for them anyway. If I stop, who will remember them? I had the next one. A girl. I christened her.
  choice
    "Abel Anstice. Your wife can still hear you." if q.psb_q_bell >= 10
      "The Drowned Verger": Edith? Edith can hear me? All this time I thought nobody could.
      "The Drowned Verger": I can't get to the end. The names keep disappearing. There are so many, and I am so slow. She always said I was slow.
      choice
        "Let me help you. One last ring, for all of them together."
          * {wren} takes the rope below his hands. It is very heavy. They pull together.
          scene shake
          * The bell of Saint Aumra's rings once, loud and clear, out over the drowned streets and all through the town.
          "The Drowned Verger": Ah. That's how it should sound. Tell Edith I got the bell. Tell her not to wait.
          set psb_bell_rung
          set psb_verger_done
          * The ghost is gone. His empty gown floats on the water. {wren} is still holding the rope, with his knot in it.
          give psb_chapel_bell_rope
          xp 1100
          quest psb_q_bell 20
        "It's time to stop. Put the rope down."
          "The Drowned Verger": Stop? And let them be forgotten? No! You living people have your names. Let me keep mine!
          run psb_verger_fight
    "You're dead, old man. Let go."
      "The Drowned Verger": Dead? No. There's another name. There's always another. Get out of my tower!
      run psb_verger_fight
    "(Leave him to his bell.)"
      * You can still hear the slow bell as you walk away.

[script psb_verger_fight]
script:
  * The water heaves. The drowned people of the parish rise out of it.
  battle wreck_ghoul drowned_sailor wreck_ghoul drowned_sailor noflee
  * The bell swings once more by itself, then stops. The rope floats on the water, with the verger's knot at the end.
  set psb_verger_done
  give psb_chapel_bell_rope
  xp 900
  if q.psb_q_bell < 20
    quest psb_q_bell 20
