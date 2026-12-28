# Quire 5: The Blotted Flag. The main quest of the coast and the isles.

[quest mq05]
name = The Blotted Flag
past = On the coast Nib joined you, and you got a ship. You won the Plume of Tides from the Admiral while her fleet burned.
kind = main
region = Tidewrit Coast
level = 18
stage 10 = Port Sable, the free city. The Plume of Tides was given to the sea-folk. Ask what became of it at the Harbourmoot, the big hall at the top of the town.
stage 20 = The Merrow lost the Plume at dice three hundred years ago. It now hangs on the flagship of the Admiral of the Blotted Flag. Leave the Harbourmoot and find out how to see the Admiral.
stage 30 = Nib has joined the party. To see the Admiral you need a ship and your name on the quay roll. At the Blotted Flag, win Captain Fenn's sloop at cards or Captain Brannigan's in a duel. Or clear Lantern Rock lighthouse, over the causeway south-east of the city, for the Harbourmistress.
stage 40 = You have a ship. Walk into the sea from any shore to board her. Sail south to Corsair's Rest. The Admiral holds court at the Wrecker's Teeth, at the south end of that island.
stage 50 = A captain must be "sung in" before seeing the Admiral. Learn a verse of the Tide-Song from the Merrow of Merrowdeep, a sea-cave on an islet east of Lantern Rock, and sing it at the gate.
stage 55 = The Merrow cannot sing the Tide-Song without its lowest note, and the Hollow Siren has swallowed it. Go down into the Undersong beneath Merrowdeep and bring back the Low Voice.
stage 60 = You have learned a verse of the Tide-Song. Sing it to the boatswain at the gate of the Wrecker's Teeth.
stage 70 = You have been sung in. Climb the Wrecker's Teeth to the Admiral's court. Her crew will fight you on the way.
stage 80 = Admiral Marisol Vance will give up the Plume if you beat her in three rounds: blades, wits and nerve. Or settle her debt with the god Nix instead. Ask at the Shrine of the Spilled Drop in Corsair's Rest.
stage 90 = The fleet is burning, and Mister Dele is on the deck of the Unpaid Debt, where the Plume is. Go and face him. (Speak to the Admiral in her court to return to the ship.)

# ------------------------------------------------------------------ keeping the stages honest

[script isl_sync]
script:
  if q.mq05 >= 30 and q.mq05 < 40 and has_ship
    quest mq05 40
  if q.mq05 >= 40 and q.mq05 < 60 and has isl_merrow_verse
    quest mq05 60
  if q.mq05 >= 40 and q.mq05 < 70 and isl_sung_in
    quest mq05 70

[script psb_got_ship]
script:
  set has_ship
  if psb_ship == 1
    warp psb_city 40,25
  elif psb_ship == 2
    warp psb_city 41,5
  * You have a ship! Walk into the water from any shore to set sail. When you land, she will wait for you there.
  if q.mq05 >= 30 and q.mq05 < 40
    quest mq05 40
  elif q.mq05 < 30
    * You have nowhere special to sail to yet, but you can go where you like.

# ------------------------------------------------------------------ arriving

[script psb_enter]
script:
  run isl_sync
  if q.mq05 == 0 and plume_leaf or q.mq05 == 0 and plume_stone or q.mq05 == 0 and plume_dawn
    title "Chapter Five" "The Blotted Flag"
    set chapter 5
    * Port Sable. The air smells of tar, fish and hot pitch, and of the sea. {wren} has only ever read about the sea.
    scene look 41,17
    * The road ends at the harbour. Beyond the ships there is only water.
    if party corwin
      corwin: A free city. That means nobody is in charge and everyone will charge you. Keep a hand on your purse, lamplighter.
    scene look 25,6
    if party saffi
      saffi: That hall with the pillars is the Harbourmoot. They will have records. Also, I think somebody is watching my bag.
    if party elowen
      elowen: So much water. I had been told about it, but I did not believe it.
    if party brakka
      brakka: A whole city built on PLANKS. On purpose! Who said that was safe?
    scene look 2,9
    * The Plume of Tides was given to the sea-folk. Somebody here must know what they did with it.
    quest mq05 10
  elif !psb_seen
    * Port Sable, the free city. It smells of tar, fish and hot pitch. Nobody at the gate asks your business.
  set psb_seen

# ------------------------------------------------------------------ the Harbourmoot

[npc psb_harbourmistress]
name = Harbourmistress Odalys Crane
sprite = char.noble_f
face = face.folk.noble_f.0
script:
  if q.mq05 == 10
    psb_harbourmistress: I am the Harbourmistress. I can give you eleven minutes, until the tide turns. Go on.
    choice
      "I'm looking for the Plume of Tides."
        psb_harbourmistress: You are the fourth to ask this year, and the first not wearing a mask. That is in your favour. Sit.
      "The world is being erased. I need a feather to stop it."
        psb_harbourmistress: Most people who come in here only want a berth. Sit down and tell me.
      "What does eleven minutes cost?"
        psb_harbourmistress: Nothing. I charge for the twelfth. Sit.
    psb_harbourmistress: The Plume of Tides is in our books. Everything that crosses this harbour is. The very first entry says: "One feather, grey, given into the keeping of the sea-folk. No duty."
    psb_harbourmistress: The Merrow, the sea-folk, kept it for nine hundred years. Then, three hundred years ago, a pirate named Black Tam Vance went down to Merrowdeep with a set of dice.
    psb_harbourmistress: The Merrow had never seen dice before. He won the feather from them. Our book says: "One feather, grey, landed by T. Vance, declared as winnings. Duty paid in full."
    if party saffi
      saffi: You TAXED a relic of the First Pen?
      psb_harbourmistress: At the luxury rate. It is the largest sum in volume forty.
    psb_harbourmistress: The Vance family has had it ever since. Today it hangs on the figurehead of the Unpaid Debt, flagship of the Blotted Flag, the pirate league. The ship belongs to Admiral Marisol Vance. She is very cheerful and very dangerous.
    choice
      "Where do I find her?"
        psb_harbourmistress: At the Wrecker's Teeth, on the far side of Corsair's Rest. It is a fortress built out of wrecked ships.
      "Will she sell it?"
        psb_harbourmistress: No. She thinks it brings her luck. But she might gamble it. All the Vances gamble.
      "Can the Moot order her to give it up?"
        psb_harbourmistress: No. The Moot cannot order anybody. We only keep the list of who is on the quay, and only people on the quay count here. You are not on it yet.
    psb_harbourmistress: The Admiral only sees captains. A captain has a ship and a name on the quay roll. You have neither. Mother Careen keeps the roll at the Blotted Flag, the tavern at the foot of the Long Stair. Ships change hands there every night.
    psb_harbourmistress: Or you could work for one. The light on Lantern Rock has been out for a month, and something up there is killing my pilots. Clear it, and the Moot will give you a ship. Think about it on your way out.
    psb_harbourmistress: That is eleven minutes. Good day.
    set psb_light_offered
    quest mq05 20
  elif q.gul_q_light == 20
    psb_harbourmistress: The lamp on the Rock was lit last night. I saw it from this window and wrote it in the book.
    psb_harbourmistress: I have put down: "The Lantern Hag, dead. No duty to pay." What was it like, at the end?
    choice
      "She seemed lonely."
        psb_harbourmistress: ...There is no column for that.
      "Large. Wet. Angry."
        psb_harbourmistress: Then we are well rid of it.
      "Dead. You said something about a hull."
        psb_harbourmistress: I did. I don't forget what I owe.
    if !has_ship
      psb_harbourmistress: It is lying on the slip at Gullsworth: the sloop Marginal Gains. She struck the Rock the first night the light failed. Her master gave up the sea and became a baker.
      psb_harbourmistress: This is the deed to her. Take it to Okoro, the shipwright in Gullsworth. She will complain about everything, and then she will mend the boat.
      give psb_salvage_deed
      gold 300
    else
      psb_harbourmistress: I see you have found a ship elsewhere. Then the Moot will thank you in money.
      gold 900
    xp 900
    rep lodge 3
    quest gul_q_light 100
  elif q.mq05 >= 20 and q.gul_q_light == 0 and !isl_hag_dead
    psb_harbourmistress: The offer stands. Lantern Rock is south-east of the city, over the old causeway, right at the end of the land. Light the lamp again and the Moot will find you a ship.
    psb_harbourmistress: The keeper is a man named Jem Harrow, of Gullsworth. His wife has had no word of him. Please look for him.
    quest gul_q_light 10
  elif plume_tides
    psb_harbourmistress: I hear the Unpaid Debt burned down to the water, and the Admiral got away laughing in a longboat. That gave me a great deal to write down.
    psb_harbourmistress: Go carefully, lamplighter. And look after that feather. It has been at sea for three hundred years.
  elif q.mq05 >= 40
    psb_harbourmistress: You are on the roll. I read it every morning. Corsair's Rest lies due south. The Admiral will choose the game, so be careful what you bet.
  elif q.mq05 >= 20
    psb_harbourmistress: You need a ship and a name on the roll. Try the Blotted Flag, at the foot of the Long Stair. Or clear Lantern Rock for me and earn a ship. Now, I have a tide to catch.
  else
    psb_harbourmistress: The Harbourmoot meets on the first tide of the month, and that is not today. If you have a cargo, see the tally clerk at the Harbour Office.

# ------------------------------------------------------------------ Nib

[script psb_nib_scene]
script:
  scene cross crew_nib 31,8 27,6
  * Somebody small bumps into {wren}, croaks "sorry" and hurries on.
  scene walk crew_nib 21,6
  * {wren} reaches for the Stylus. It is gone!
  choice
    "Stop! Thief!"
      * Nobody on the steps even turns round.
    "Nicely done. Now give it back."
      * The small figure waves one webbed hand and does not slow down.
    "..."
      * {wren} is already running.
  scene hero 22,6
  scene face hero 21,6
  scene face crew_nib 21,9
  * By the statue, the thief stops to see what he has won. He is a Murkin, a frog person, in a waistcoat of stitched lily pads. He shakes the quill-knife out of its oilcloth and looks at it.
  * An eye opens on the knife and looks back at him.
  "Small wet person": AAAAAAAAH!
  fx flash
  * He throws it straight back into {wren}'s hand, hilt first, as if it were burning hot.
  "Small wet person": It LOOKED at Nib! Knives do not look! Nib has picked nine hundred pockets, and nothing in them ever looked back!
  choice
    "It does that. Who's Nib?"
      "Nib": Nib is Nib! Greatest Jumper of the Lower Lilies, maker of songs, and NOT a thief.
    "You stole from the wrong lamplighter."
      "Nib": Nib did not steal. Nib is not a thief.
    "Are you hurt?"
      "Nib": ...Nobody asks Nib that. No. Nib is not hurt. And Nib is not a thief, either.
  "Nib": Nib only finds shiny things that nobody is watching. Yours was watching ITSELF. Nib was not told.
  if party corwin
    corwin: I've arrested men for less than that.
    "Nib": And did it make the big knight happy? No. Look at his face.
  if party brakka
    brakka: HA! He threw it back! A thief with manners. Can we keep him?
  if party saffi
    saffi: That is the worst excuse I have ever heard. I rather like him.
  scene face crew_nib 23,6
  * Then the frog stops talking. He is staring past {wren}, down the square.
  scene cross psb_watch_grey_a 25,14 25,9
  scene cross psb_watch_grey_b 25,14 26,8
  scene face hero 25,8
  * Two figures in grey cloaks are speaking to the crier. One holds up a hand to show how tall Nib is. The nearer one turns. Under the hood there is no face, only a smooth white mask.
  if party elowen
    elowen: Redactors. Mister Dele's servants. They used to hide, and now they walk about in daylight.
  "Nib": Oh, mud and lilies. The white-faces. They are looking for a frog. Nib knows which frog.
  * He hides behind {wren}'s legs.
  "Nib": There is a man all in black and white, called Mister Dele. He says "dele" to a thing, and then the thing is gone. Nib took something out of his pocket once. He has been hunting Nib ever since.
  choice
    "I've met him. He took my father."
      "Nib": ...Then the lamp-person knows. And knows that he LAUGHS when he does it.
    "What did you take?"
      "Nib": Nib is not sure what it is. Nib will tell the lamp-person when Nib knows.
    "And you want to hide behind me."
      "Nib": Behind the KNIFE. The lamp-person is just the one holding it.
  "Nib": Listen, quick, while they are busy. The lamp-person wants a ship. Everybody on these steps wants a ship. Nib knows the Blotted Flag. Nib knows which captain cheats at cards. Nib even knows the Admiral.
  "Nib": And that knife scares people. It is the safest thing in Port Sable to stand behind. So Nib will come along, and be useful, and steal nothing that has eyes.
  choice
    "Come on, then. Stay close."
      "Nib": Close! Nib will be so close. The lamp-person will find Nib in their coat.
    "You're hired. I'll try to keep you from being erased."
      "Nib": That is the best wage anyone ever offered Nib. Nib accepts!
    "Fine. But touch the knife again and you'll be sorry."
      "Nib": Nib will not touch it. Nib does not even want to look at it.
  scene hide crew_nib
  join nib
  set nib_joined
  scene leave psb_watch_grey_a
  scene leave psb_watch_grey_b
  * The two grey cloaks have moved on towards the market, asking everyone about a frog.
  if has_ship
    "Nib": The lamp-person has a boat ALREADY? Then why are we standing here? South, to Corsair's Rest! Then on to the Wrecker's Teeth, where the Admiral lives.
    quest mq05 40
  else
    "Nib": The Blotted Flag is down the Long Stair. There are three ways to get a ship, big folk. Play cards with Captain Fenn, who cheats. Fight Hester Brannigan, who is very good. Or do it the honest way and clear the dark lighthouse.
    quest mq05 30
  if !taught_sneak
    run intro_sneak_nib

# ------------------------------------------------------------------ the Blotted Flag: three ways to a ship

[npc psb_mother_careen]
name = Mother Careen
sprite = char.innkeeper
face = face.folk.innkeeper.7
script:
  if !psb_careen_met
    psb_mother_careen: New faces. That's country mud on your boots. You'll be here about the Roll.
    psb_mother_careen: I'm Careen, and this is the Blotted Flag. Every captain in the league has a name in my book, and nobody gets in the book without a ship. That's the only law we have.
    set psb_careen_met
  if has_ship and !psb_on_roll
    psb_mother_careen: Well, look at that. You've got a ship. Three people have already told me how you got her, and none of them agree.
    if psb_ship == 1
      psb_mother_careen: Fenn's Second Opinion. He's telling the whole room the cards were against him. They always are, Ambrose.
    elif psb_ship == 2
      psb_mother_careen: Hester's Regret Nothing. She's had four drinks since you beat her, and she's in the best mood I've seen in years.
    else
      psb_mother_careen: The Marginal Gains! Okoro got her off the slip? I bet money she'd sink in the yard. Oh well.
    psb_mother_careen: What name shall I put on the Roll?
    choice
      "{wren}. Lamplighter, of Hollowmere."
        psb_mother_careen: Lamplighter. I'll put it down as a title. We've already got a Duke and two Queens.
      "Captain {wren}, if I have to be a captain."
        psb_mother_careen: You do. You'll get used to it.
      "Put whatever gets me to the Admiral."
        psb_mother_careen: Then I'll put your real name. She can always tell when somebody lies.
    * Mother Careen writes the name in a book as big as a hatch-cover. {wren} watches the ink dry. It does not fade.
    psb_mother_careen: There. You're on the Roll. Sail south for Corsair's Rest. One more thing, Captain. A name alone won't open the gate at the Teeth. The league has an old custom, and they'll explain it when you get there.
    set psb_on_roll
    rep flag 5
    if party nib
      nib: Captain Lamp-person! Nib has sailed under worse. One was mostly beard.
  elif has_ship
    psb_mother_careen: You're on the Roll, so get going. South, Captain. And if Marisol offers you double or nothing, say no.
  else
    psb_mother_careen: You need a ship before I can write your name. There are three ways to get one, and I'll tell you for free.
    psb_mother_careen: Ambrose Fenn, by the middle table, will bet his sloop against four hundred gold at a card game called Blot. He loses a lot. He cheats a bit, too.
    psb_mother_careen: Hester Brannigan, there under the lamp, will fight anybody, crew against crew, on the duelling pier. She's bet her ship before. Nobody has won it yet.
    psb_mother_careen: Or clear Lantern Rock for the Moot. They have a wreck to give away for it. That's the honest way, but there's a hag at the top.
    if q.mq05 == 20
      psb_mother_careen: You look as if nobody's robbed you yet today. Go back up to the Moot steps first. There's somebody there you ought to meet.

[npc psb_captain_fenn]
name = Captain Ambrose Fenn
sprite = char.pirate
face = face.folk.pirate.1
script:
  if psb_ship == 1
    psb_captain_fenn: Ah. The new owner. How is she? Does she still pull to the left? No, don't tell me. I'll only miss her.
    psb_captain_fenn: I've found work as second mate on a whelk-boat. I don't care for whelks.
    end
  if psb_fenn_barred
    psb_captain_fenn: Mother Careen says I'm not allowed to speak to you or play with you. So I'm looking at the table.
    end
  if has_ship
    psb_captain_fenn: You've got a ship already, and I'm keeping mine. No game tonight. Good evening.
    end
  psb_captain_fenn: Sit, sit! A new face! I'm Ambrose Fenn, captain of the sloop Second Opinion, and I live for the game of Blot.
  if has psb_marked_deck and !psb_fenn_exposed
    * The cards on the table have a faded anchor on their backs. So does the deck in {wren}'s coat, the one from the Drowned Quarter with too many Drowned Kings in it.
    choice
      "(Lay the marked deck on the table.) Yours, I think."
        psb_captain_fenn: ...Where did you get that? I hid that in a wall. That wall is under the SEA now.
        psb_captain_fenn: Now, let's stay calm. If people see that deck, I'm finished here. What do you want?
        choice
          "Lose to me tonight, where everyone can see."
            psb_captain_fenn: I'm good at losing. Everyone will believe it. Deal.
            * It takes three hands. Fenn groans at each one so the whole room can hear. On the last, he throws down his cards and holds his head.
            psb_captain_fenn: Ruined! Beaten by a beginner! Take her, then. Take the Second Opinion. I hope she's kinder to you than she was to me.
            take psb_marked_deck
            set psb_fenn_exposed
            set psb_ship 1
            quest psb_q_cards 100
            xp 500
            run psb_got_ship
            end
          "Mother Careen should see this."
            scene cross psb_mother_careen 9,2 9,4
            * Mother Careen turns the deck over, counts the kings, and puts down her cloth.
            psb_mother_careen: Ambrose. Twenty years I've watched you win. I KNEW it was the cards.
            psb_mother_careen: League law. A captain caught cheating at cards loses his ship to whoever caught him. Up you get, Ambrose. The whelk-boats are hiring.
            psb_captain_fenn: This is a terrible day for the game of Blot.
            take psb_marked_deck
            set psb_fenn_exposed
            set psb_fenn_barred
            set psb_ship 1
            rep flag 5
            quest psb_q_cards 100
            xp 700
            run psb_got_ship
            end
          "(Put it away.) Never mind. Deal."
            psb_captain_fenn: Yes. Good. Dealing. With my own cards. These ones here. Ha ha.
      "(Keep it in your coat.)"
  psb_captain_fenn: You bet four hundred gold, and I bet my sloop. Best of three hands. You can hold, draw a card, or raise and hope I believe you. Shall we?
  choice
    "Four hundred. Deal." if gold >= 400
      run psb_fenn_game
    "Explain the game first."
      psb_captain_fenn: Three cards each. The best suit is Tide, then Lamp, then Anchor, then Gull. Hold if your hand is good. Draw if it isn't. Or raise, and try to scare me into giving up.
      psb_captain_fenn: And the Drowned King beats everything.
      if party nib
        nib: Watch his left eye. It blinks when his hand is bad. Also, he keeps a card in his hat.
    "I don't have four hundred." if gold < 400
      psb_captain_fenn: Then I can't help you. The fellow by the barrels plays for fifty.
    "Not tonight."
      psb_captain_fenn: Come back whenever you like. I'm always here.

[script psb_fenn_game]
script:
  gold -400
  set psb_c_w 0
  * Fenn shuffles the cards quickly. First hand.
  run psb_cards_hand
  * Second hand.
  run psb_cards_hand
  if psb_c_w == 1
    * One hand each. The whole room has gone quiet to watch. Last hand.
    run psb_cards_hand
  if psb_c_w >= 2
    psb_captain_fenn: ...Well. That's that. I've lost my ship on a Gull.
    psb_captain_fenn: She's the Second Opinion, third berth on the long pier. She pulls to the left in a bad mood. Be kind to her.
    gold 400
    set psb_ship 1
    xp 500
    if party corwin
      corwin: I've seen kingdoms change hands with less fuss.
    run psb_got_ship
  else
    psb_captain_fenn: Oh, bad luck! That's four hundred to me. You played very well. Come again.
    if party nib
      nib: He had the Drowned King in his hat. Nib saw it. Next time Nib will sneeze at the right moment.
    if party saffi
      saffi: The odds were forty-four in a hundred, and that is without the card in his hat. I did try to signal to you.

[script psb_cards_hand]
script:
  if party nib and rand < 25
    * Under the table, Nib taps {wren}'s boot twice. That must mean "raise".
    * It was good advice. The other player has nothing but Gulls. You win the hand.
    add psb_c_w 1
  else
    run psb_cards_play

[script psb_cards_play]
script:
  if rand < 50
    * You are dealt the Lamp, the Anchor and a high Tide. It is a good hand.
    set psb_c_good 1
  else
    * You are dealt two Gulls and a low Anchor. It is a poor hand.
    set psb_c_good 0
  choice
    "Hold."
      if psb_c_good and rand < 72 or !psb_c_good and rand < 22
        * The cards go down. Yours are better, by a Lamp. You win the hand.
        add psb_c_w 1
      else
        * The cards go down. The other side has the Drowned King. You lose the hand.
    "Draw a card."
      if rand < 52
        * The new card is a Tide, just what you needed. You win the hand.
        add psb_c_w 1
      else
        * The new card is a Gull. You lose the hand to a pair of Anchors.
    "Raise. Look him in the eye."
      if psb_c_good and rand < 58 or !psb_c_good and rand < 46
        * A long wait. Then the other player gives up and throws in the cards. You win the hand.
        add psb_c_w 1
      else
        * A long wait. "I don't believe you," says the other player, and turns up a better hand. You lose the hand.

[npc psb_captain_brannigan]
name = Captain Hester Brannigan
sprite = char.pirate
face = face.folk.pirate.6
script:
  if psb_ship == 2
    psb_captain_brannigan: There you are! The one who beat me. Sit down, I'm buying.
    psb_captain_brannigan: I've been the best blade on this coast for fourteen years, and it was dull. Then you knocked my bosun into the harbour! Look after the Regret. She sails best with the wind behind her.
    end
  if has_ship
    psb_captain_brannigan: You've got a ship already. Pity. I only fight for a prize. If you ever lose her, come and find me.
    end
  psb_captain_brannigan: You're standing in my light. Is that a challenge or a mistake? I'm Hester Brannigan, captain of the Regret Nothing, and I haven't had a proper fight since spring.
  choice
    "A challenge. Your ship against..."
      psb_captain_brannigan: Done. League custom: crew against crew, on the duelling pier. The first side in the water loses. If I win, you've had a swim. If you win, you get my sloop.
      if party corwin
        corwin: You'd bet a ship just to have a good fight?
        psb_captain_brannigan: Old man, I'd bet two. My mother was the only one who could ever beat me, and she's dead. I'm bored.
      choice
        "The pier. Now."
          run psb_duel
        "Let me get ready first."
          psb_captain_brannigan: Take your time. Sharpen something. I'll be here.
    "A mistake. Excuse me."
      psb_captain_brannigan: Off you go, then. Mind the lamp.
    "Why would you risk your ship on a stranger?"
      psb_captain_brannigan: Because nobody I know can beat me, and I'd like a surprise. You look as if you might be one.

[script psb_duel]
script:
  warp psb_city 41,33
  scene cross psb_captain_brannigan 37,32 42,32
  scene cross psb_flag_corsair_a 36,33 39,33
  scene face hero 43,33
  scene face psb_captain_brannigan 41,32
  * Half the tavern has come along to the duelling pier to watch, carrying their drinks. People are already betting, mostly against you.
  psb_captain_brannigan: Crew against crew. No killing. The first side in the water loses. Aunt Sixes says Nix, the god of luck, loves a fair fight. Let's give him one.
  battle corsair corsair_gunner press_ganger corsair noflee nolose
  if won
    scene walk psb_pier_second 45,33
    scene hide psb_pier_second
    scene prop fx.splash 46,33 1.6
    scene shake
    scene strike fx.splash
    scene fall psb_captain_brannigan
    * Brannigan's bosun has gone off the end of the pier with a huge splash. Hester lies on the planks, soaked, and laughs until she has to hold her ribs.
    psb_captain_brannigan: Oh, that was good. That's the best fight I've had in years. She's yours. The Regret Nothing, up at the north pier, the one with the red rail.
    psb_captain_brannigan: Don't thank me. One day I'll win her back from you.
    set psb_ship 2
    xp 800
    rep flag 5
    if party brakka
      brakka: HA! What a fight! Did you see him BOUNCE?
    run psb_got_ship
  else
    * The harbour is freezing. Hands pull the party back on to the pier. Somebody puts a blanket round {wren}, and then asks to be paid for it.
    psb_captain_brannigan: Not bad. Not good, but not bad. Dry off, get some sleep, and try again. I'm not going anywhere.
    heal

[npc psb_pier_second]
name = Brannigan's Bosun
sprite = char.sailor
face = face.folk.sailor.0
script:
  if psb_ship == 2
    psb_pier_second: I hit the water so hard they heard it up at the Moot. Everyone's laughing at me.
    psb_pier_second: But the Captain's happy. I haven't seen that in fourteen years. If I'd known, I'd have jumped in years ago.
  else
    psb_pier_second: This is the duelling pier. I keep it swept. If you want the Captain, she's in the Flag, under the lamp, looking bored.
    psb_pier_second: The first side in the water loses. I'm usually the one who puts them there. No hard feelings.

# ------------------------------------------------------------------ the honest way: Lantern Rock

[quest gul_q_light]
name = The Light Is Out
kind = side
region = Tidewrit Coast
level = 20
stage 10 = The lamp on Lantern Rock has been dark for a month, and its keeper, Jem Harrow of Gullsworth, has not come home. The lighthouse stands across the causeway, south-east of Port Sable.
stage 20 = The Lantern Hag is dead and the light is burning. Tell Harbourmistress Crane at the Harbourmoot in Port Sable. Jem's wife in Gullsworth will want to hear it too.

[script isl_lantern_keeper_scene]
script:
  * In the corner of the landing a mattress is leaning against a door. Somebody behind it whispers:
  "Voice behind the door": If you're her, there's nobody in here. If you're not her, run!
  choice
    "Jem Harrow? Your wife sent the town looking."
      "Voice behind the door": Nell! Oh, Nell. Tell her I've kept the log every night. I had nothing to write with, so I learned it by heart.
    "You're the keeper? And you're hiding?"
      "Voice behind the door": I'm a LIVE keeper. Three pilots went up these stairs, all braver than me. I heard what happened to them.
    "What's up there?"
      "Voice behind the door": She came up out of the sea on the night of the big tide, and she took the lamp. She didn't break it. She picked it up and held it, like a baby.
  set isl_mattress
  scene cross isl_watch_jem 28,3 28,3
  scene face isl_watch_jem 28,4
  * The mattress moves. One eye and a great deal of beard look out.
  "Jem Harrow": She sits at the top with the lamp in her arms and won't let anyone light it. She says the light hurts, and it makes the ships look at her. She's a brine hag as big as a barn, and she's SHY.
  "Jem Harrow": If you're going up, remember that she hates anything bright. She'll go for whoever is carrying a light. But the lamp has to be lit. I wish I were brave enough.
  if party elowen
    elowen: Stay here where it is safe, keeper. Say your log over again. We will want to hear it.
  if party nib
    nib: A shy hag. Nib once knew a shy pike. It still ate his cousin.
  scene hide isl_watch_jem
  set isl_mattress 0
  if q.gul_q_light < 10
    quest gul_q_light 10

[npc isl_lantern_hag]
name = The Lantern Hag
sprite = char.merrow
face = face.folk.merrow.5
script:
  * The great lens is dark. In front of it sits something huge and wet, hung with old net. It is holding the lighthouse lamp in its arms.
  "The Lantern Hag": Shhh. Shhh, now. It's sleeping. I got it to sleep.
  "The Lantern Hag": It took me a month. It kept opening its eye. Round and round, all night, looking. And the ships would come to see what it was looking at. And it was always me.
  choice
    "The ships need it. People are drowning in the dark."
      "The Lantern Hag": I drowned too. Nobody lit a lamp for me. Nobody wrote it down. You want to know my name? So do I, dear. So do I.
    "Put the lamp down."
      "The Lantern Hag": Oh, this is a brave one. A bright one. You've got a light inside you. I can see it through your coat.
    "You've been alone up here a long time."
      "The Lantern Hag": Don't. Don't be kind to me. You're all lamps, you people. You come up here and you LOOK.
  * She stands up. She is enormous.
  battle lantern_hag noflee
  scene prop tile.show.net 6,13 1.4
  set isl_lamp_wait
  set isl_hag_dead
  * The hag falls apart like a wave. Then there is only water running down the stairs, and a great heap of net.
  * The lamp is on the floor, unbroken, but its wick is wet. {wren} has lit plenty of wet wicks at home.
  fx light
  run kindle_lamp
  set isl_lamp_wait 0
  fx flash
  * The great lens turns, and for the first time in a month the light shines out over the sea.
  scene come isl_watch_jem 7,13
  scene face isl_watch_jem 7,12
  * Jem Harrow looks at the light for a while. Then he starts to polish the brass with his sleeve.
  "Jem Harrow": I'll take it from here. It's my watch. It's been my watch all month, and I spent it under a mattress.
  "Jem Harrow": Take her net with you. It's the best rope I ever saw, but I don't want it in my tower.
  scene strike tile.show.net
  give isl_hags_net
  xp 1200
  if party corwin
    corwin: That's a good light. You can see the pier from here.
  if party saffi
    saffi: She asked us what her name was. The harbour must keep a list of the drowned. I'm going to look.
  quest gul_q_light 20

[npc gul_okoro]
name = Tamsin Okoro
sprite = char.smith
face = face.folk.smith.4
script:
  if psb_ship == 3
    gul_okoro: How's my boat? Don't just say "fine". Go and look in the bilge, then come back and tell me properly.
    if plume_tides
      gul_okoro: They tell me she was right there when the Admiral's flagship burned, and only got a singed rail. I mended that rail.
    end
  if has psb_salvage_deed and !has_ship
    gul_okoro: What's that? A deed. The Marginal Gains. So the MOOT has given you that wreck. How generous. Did they tell you about the keel?
    gul_okoro: Her ribs are sound, but her bow is smashed, her mast is cracked, and she's lost all her rigging. I've plenty of timber. What I need is rope. There's been no good rope here since the pilots stopped sailing.
    if has isl_hags_net
      * {wren} puts the hag's net on the bench. Okoro looks at it for some time. She picks up an end, bites it, and looks again.
      gul_okoro: ...That's hair. Some of this is hair. I'm not going to ask. It's the strongest rope I've had in my hands in forty years.
      gul_okoro: Right. Out of my yard, all of you. Come back when the hammering stops. Prentice! PRENTICE! Heat the pitch!
      take psb_salvage_deed
      take isl_hags_net
      fx dark
      * The hammering goes on all day and all night.
      time until 8
      set psb_ship 3
      warp gul_town 22,25
      scene cross gul_okoro 22,26 23,25
      scene prop char.ship.l 26,24 2.6
      scene face hero 26,25
      * In the morning Okoro walks round and round the hull, looking for faults. At last she cannot find any.
      gul_okoro: There. Marginal Gains. She'll never be pretty and she'll never be fast, but she'll get you home.
      gul_okoro: And don't hit the Rock. It's lit now, so you've no excuse.
      xp 600
      if party brakka
        brakka: Pegged, not nailed. Tight joints. Grain all one way. I take back what I said about planks. This is proper work!
        gul_okoro: Who's the short one? I like the short one.
      run psb_got_ship
    else
      gul_okoro: Find me rope. Good, long rope, strong enough to hold up a mast. I don't care where you get it.
  elif has_ship
    gul_okoro: You've got a ship, I see, and somebody else built it. Port Sable work. Hm. She'll do. If she springs a leak, you know where the yard is.
  elif q.gul_q_light >= 10
    gul_okoro: You're the ones going up the Rock. Good. Jem Harrow keeps that light. He's a fool, but he's our fool. I hope he's alive.
    gul_okoro: That wreck on my slip is the Marginal Gains. She belongs to the Moot. If they give her to you, bring me the deed and some rope to rig her with, and I'll mend her.
  else
    gul_okoro: I'm Okoro. The sign says "and No Sons" because people kept asking. If you want a boat built, it takes a year. If you want one mended, it takes a week.

# ------------------------------------------------------------------ Corsair's Rest and the gate

[script isl_rest_enter]
script:
  run isl_sync
  if !isl_rest_seen
    * Corsair's Rest. A town of old ship timber behind a wooden wall, with boats pulled up along the beach. Washing hangs everywhere.
    if party nib
      nib: Home of the free! Nib owes money to four people here. Hats down, big folk.
    if party corwin
      corwin: Every man here is armed, and nobody is standing guard. Don't start any arguments.
    set isl_rest_seen
    if q.mq05 >= 40 and q.mq05 < 50
      * The Wrecker's Teeth lie at the south end of the island. Go out by the south gate and down the cliff road.

[script isl_teeth_enter]
script:
  run isl_sync
  if !isl_teeth_seen
    * The Wrecker's Teeth. The whole fortress is made of ships. Its towers are hulls set on end, its gatehouse is the stern of a galleon, and old figureheads stare out of the walls.
    if party brakka
      brakka: They've built a keep out of WRECKS. No plan at all! ...It's standing, though. I don't know how, but it's standing.
    set isl_teeth_seen

[npc isl_gate_boatswain]
name = Boatswain Quarrel
sprite = char.pirate
face = face.folk.pirate.1
script:
  if has isl_merrow_verse
    isl_gate_boatswain: Back again. Did the Merrow teach you? Go on, then. League custom. Sing it for the gate.
    * {wren} takes a breath and sings the verse, four lines in no language anyone knows. The words come by themselves.
    * Somewhere in the gatehouse a ship's bell rings on its own. The boatswain takes off his hat.
    isl_gate_boatswain: That's it. That's the real one. My gran used to sing that when the boats were late. I haven't heard the low part since I was a boy.
    isl_gate_boatswain: You're sung in, and I'm the witness. The Teeth are open to you, Captain. Go straight on and up. The lads inside will fight you. It's nothing personal. She only wants to see people who can get past them.
    scene leave isl_gate_boatswain
    set isl_sung_in
    rep flag 5
    if party nib
      scene beside crew_nib
      nib: The lamp-person can SING! Badly! But Nib is a professional, and Nib was moved.
    if q.mq05 >= 40 and q.mq05 < 70
      quest mq05 70
  else
    isl_gate_boatswain: Stop there. Your name's on the Roll? Aye, I heard. Then you're a captain, and welcome to the island. But you can't come through this gate yet.
    isl_gate_boatswain: It's our oldest custom. The Flag won her luck from the Merrow, three hundred years back. So the Merrow must approve every new captain. Get them to teach you a verse of the Tide-Song, and sing it here at the gate. We call that being "sung in".
    choice
      "Where do I learn it?"
        isl_gate_boatswain: Merrowdeep. It's a cave in an islet, north of here, east of Lantern Rock. Look for the gulls. And don't write anything down while you're there. The Merrow hate it.
      "Can't you just teach me the song?"
        isl_gate_boatswain: I could, but the gate would know. Don't ask me how. It used to be the stern of the Merry Widow, and she was always an odd ship.
      "What if I fight my way in?"
        isl_gate_boatswain: Then you'd climb the Teeth, and the Admiral would ask who sang you in, and you'd say nobody. She won't play with a cheat. She'd just shoot you.
    if q.mq05 >= 40 and q.mq05 < 50
      quest mq05 50

[npc isl_stair_guard]
name = Stair-Warden
sprite = char.pirate
face = face.folk.pirate.2
script:
  isl_stair_guard: This is the Admiral's stair. It goes straight up to the court, with no fighting. It's only for people she's already met. Has she met you? No? Then go in the front way, through the yard, like everyone else.

# ------------------------------------------------------------------ Merrowdeep

[script isl_merrow_enter]
script:
  run isl_sync
  if !isl_merrow_seen
    * The boat bumps on to a shelf of rock inside the islet. It is not dark here. The water glows blue-green, and the light moves on the roof of the cave.
    * The whole cave is humming, softly, in many voices.
    if party elowen
      elowen: They are singing. Do you hear? Each passage has its own note. That is how they find their way.
    if party saffi
      saffi: There is no writing here. No signs, not one word. I keep looking for something to read.
    if party nib
      nib: Shoes off, voices down, and nobody take out a pencil. Nib did once. They all stopped humming at the same time and looked at him. Nib still dreams about it.
    set isl_merrow_seen

[npc isl_tide_singer]
name = Oonai, the Tide-Singer
sprite = char.merrow
face = face.folk.merrow.5
script:
  if has isl_low_voice
    * {wren} holds out the whelk shell. The Tide-Singer does not take it. She bends down, puts her ear to it, and closes her eyes.
    isl_tide_singer: Oh. There you are. There you are, old stone. We have sung without you for a year, and every song was wrong.
    * She tips the shell into the pool. Nothing seems to come out. But the humming in the cave drops, deeper and deeper, until it is whole again.
    scene shake
    * The choir sings. Their bass has not opened his mouth in a year. Now he opens it, and the low note goes through the rock and the water and everyone in the cave.
    isl_tide_singer: You asked for a verse, dry-foot. We do not give them away to everyone. But you carried the low note up out of the dark, and you have earned one. Stand there and hear it.
    take isl_low_voice
    give isl_merrow_verse
    * When it is over, {wren} knows four lines that are not in any language, and cannot forget them.
    isl_tide_singer: That is the verse of the homecoming. Sing it at their wooden gate. Sing it when you are lost. But never write it down. It is not meant to be written.
    xp 1000
    rep flag 3
    if party elowen
      elowen: My people write our lives on our skin. Yours only sing them? And nobody checks?
    if party nib
      nib: Nib has the tune already. Nib will not sell it. ...Nib will not sell it CHEAP.
    if q.mq05 >= 40 and q.mq05 < 60
      quest mq05 60
  elif has isl_merrow_verse or isl_sung_in
    isl_tide_singer: You are still humming it. Good. When you are old and have forgotten everything else, you will still know it.
    if plume_tides
      isl_tide_singer: The feather is with you. We heard it go by in the water, the night of the fire. The little ones swam after it.
      isl_tide_singer: We do not want it back. Tell that to anyone who asks. We were cheated, but we did bet it, and we lost.
  elif isl_verse_asked
    isl_tide_singer: The low note, dry-foot. It is under us, in the Undersong, in the throat of one who used to sing with us. The way down is past the far pools. We will keep singing here as well as we can.
    if isl_siren_dead
      isl_tide_singer: The caves below have gone quiet, but your hands are empty. Look for the shell, dry-foot. A big whelk, very heavy. Look where she fell.
  else
    isl_tide_singer: Lamp-hand. Dry-foot. You carry a strange knife, and I cannot hear your name. Sit down where it is wet, and say plainly what you want.
    choice
      "A verse of the Tide-Song, to open the pirates' gate."
        isl_tide_singer: So. Another captain for the pirates. They send us one every few years. We sing them a verse and they go away.
      "The Plume of Tides was yours. I want to put it to good use."
        isl_tide_singer: It was ours, yes. A grandmother of mine put it on a rock and bet it on three bones with dots on them. She did not know what a bet was. She thought the pirate was teaching her a dance.
      "First, what is that sound? It fills the whole cave."
        isl_tide_singer: That is us. Every Merrow born here is one note in the song. When one dies, the others slowly close the gap. You are hearing everyone who is home.
    isl_tide_singer: I would give you a verse, but I cannot. Listen to the song. Listen for the lowest note.
    * {wren} listens. It takes a while to hear what is wrong. The deepest note, the one that should be under all the others, is missing.
    isl_tide_singer: A year ago one of our choir went down into the Undersong to sing alone. We never do that. She came back with a mouth that swallows sound. She swallowed the Low Voice where he stood, and went down again. Now we call her the Hollow Siren.
    isl_tide_singer: We cannot sing the Tide-Song without its low note. It would be false, and a false verse would drown you. Bring the Low Voice up, lamp-hand. Then you will have your verse.
    if party corwin
      corwin: There's always a cellar. Every time. I've started bringing a spare lamp.
    set isl_verse_asked
    if q.mq05 >= 40 and q.mq05 < 55
      quest mq05 55

[npc isl_hollow_siren]
name = The Hollow Siren
sprite = char.merrow
face = face.folk.merrow.4
script:
  * The bottom of the Undersong is a flooded hall. In the middle, waist-deep, a Merrow woman is singing, but there is no sound. Her open mouth is pulling sound IN: the dripping of the roof, the party's footsteps, {wren}'s own breath.
  * She turns. The other Merrow all hum. Around her it is completely silent.
  if party elowen
    elowen: Look at her lips. She is trying to sing with the others.
  if party nib
    nib: Do not sing. Nobody sing. Nib has a tune in his head RIGHT NOW and is biting it.
  * Her lips shape a word. It might be "listen". It might be "mine". Then the low note she swallowed comes rolling out, and the water rises.
  battle siren tide_elemental siren tide_elemental noflee
  set isl_siren_dead
  * The silence ends. For a moment, before the water closes over her, she has a note again, thin and high, a girl's voice. Far above, the others are singing it too.
  * On the floor of the hall lies a whelk shell the size of a loaf. It is far too heavy. Hold it to your ear and you hear one very deep note. This is the Low Voice.
  give isl_low_voice
  xp 1400

# ------------------------------------------------------------------ the Wrecker's Teeth

[script isl_teeth_bosun_scene]
script:
  scene hero 33,4
  scene face hero 30,4
  * A long gun-deck from some old warship. The afternoon watch looks up from its dinner.
  "The Admiral's Bosun": Well, look at this. Visitors. They came up the front stair, and they're still on their feet.
  "The Admiral's Bosun": You know the rule, lads. Anybody who gets this far has to fight us before they see the Admiral. Finish your soup, then finish them.
  if party nib
    nib: Bosun Hale! It is Nib! Nib who sang at the bosun's wedding!
    "The Admiral's Bosun": You sang at my wedding and left with the spoons. Lads, get the frog first.
  battle press_ganger press_ganger corsair_gunner corsair noflee
  set isl_hale_beaten
  scene fall isl_hale
  * The bosun lies in the ruins of the dinner and waves at the stair.
  "The Admiral's Bosun": Go on up. You'll do. Tell her Hale said so. And tell her the soup was cold again. She never listens to me.
  xp 900

[npc isl_teeth_prisoner]
name = Purser Lowe
sprite = char.merchant
face = face.folk.merchant.2
script:
  if isl_lowe_freed
    isl_teeth_prisoner: I'm going, I'm going. I just need a minute. My knees are shaking.
    end
  isl_teeth_prisoner: Don't, don't, I'm a hostage, I'm worth more alive! Oh. You're not one of the crew.
  isl_teeth_prisoner: I'm Lowe, purser of the Diligence, from Qasreth. They took our ship in the spring. The Admiral wants a ransom, but the Calligarchy, our government, just sends her letters back with the spelling corrected.
  choice
    "The door's open. The stairs behind us are clear."
      isl_teeth_prisoner: Clear? You beat them ALL? Aumra's eye! Then I'm off to find a boat. And I'll have a lot to say to my employers.
      isl_teeth_prisoner: Take this. I got it off the paymaster's table. It's all I have, and I'd rather you had it than them.
      give gemstone 2
      set isl_lowe_freed
      rep calligarchy 3
    "What does the Admiral want for you?"
      isl_teeth_prisoner: Four thousand, and an apology from the Calligarch for something he said about her hat. They would pay the money. They won't apologise.
      isl_teeth_prisoner: She's not cruel. I'm well fed. She comes down on Thursdays, beats me at draughts and tells me I'm getting better. I'm not.
    "Stay put. It's safer here than on those stairs."
      isl_teeth_prisoner: That's what I've been telling myself since April. All right. I'll wait here.

[npc isl_teeth_doorman]
name = The Admiral's Chamberlain
sprite = char.sailor
face = face.folk.sailor.0
script:
  isl_teeth_doorman: Stop. Wipe your feet. That's a Zahirati carpet in there, and it was very hard to steal.
  isl_teeth_doorman: Name? ...It's on the Roll. Sung in? ...The gate says so. Bosun Hale? ...Says you'll do. Well, that's everything. Most people have to go back down for something.
  if party saffi
    saffi: That carpet is from the Scribes' Loggia in Zahirat. I used to sit on it for lessons. The ink stain near the left corner is mine.
    isl_teeth_doorman: Then you'll know to wipe your feet, miss.
  isl_teeth_doorman: Through the hatch and up. She's in a good mood, so be careful.

[npc isl_vance]
name = Admiral Marisol Vance
sprite = char.marisol
face = face.marisol
script:
  set isl_court_seen
  if isl_vance_done
    if isl_vance_fair
      isl_vance: Captain Lamplighter! Sit, drink, put your feet up. I've no flagship, no feather and no debts, and I haven't slept so well since I was nine.
      isl_vance: When you go to fight those white-masked friends of yours, send word to the Teeth. The Blotted Flag will come. You played fair with me, and I don't forget that.
    else
      isl_vance: Captain. You've got your feather, and I've got a burnt ship. I haven't forgotten the frog under my table. We're even, but we're not friends.
      isl_vance: Fair winds. Now go.
    end
  if q.mq05 == 90
    isl_vance: What are you doing up HERE? That's my ship on fire, that's your feather on the front of it, and that's a man in a jester's suit dancing on my deck! I'll man the guns. You get him. GO!
    warp isl_deck A
    end
  if q.mq05 < 20
    isl_vance: A new captain, sung in and everything, and you don't know what you want? Have a drink. Come back when you've thought of something.
    end
  if !isl_vance_met
    * The Admiral's court is the great cabin of a warship, set on top of the Teeth. She sits with her boots on the chart table, in a very large hat, smiling.
    isl_vance: So you're the lamplighter. Quarrel tells me you were sung in properly, low note and all. No captain's managed that in my time. You got past my afternoon watch, too. And is that Nib? Hello, Nib. You owe me a compass.
    if party nib
      nib: Nib does not remember a compass. Nib clearly remembers NO compass.
      isl_vance: It points south-south-west and has my mother's name on it. Oh, keep it.
    isl_vance: And you want the Plume of Tides. Don't look surprised, everyone does. It's on the bow of the Unpaid Debt, down in the harbour, where my grandmother nailed it. My family has had it for three hundred years, and it's brought us luck all that time.
    choice
      "The world is being erased. That feather is one of five that can stop it."
        isl_vance: I know. I've lost four ships this year to patches of sea that aren't there any more. White water, no wreckage. And there are crews I can't remember, when I know every face in my fleet. I believe you, Captain.
      "Name your price."
        isl_vance: If I only wanted money, I'd have gone into banking.
      "You won't use it. I will."
        isl_vance: True. Rude, but true. It hangs there and brings me luck. I've never asked what else it can do.
    isl_vance: Here's my trouble. A Vance won that feather in a game. If I just give it away, my crews will think I'm weak, and I won't be Admiral by tomorrow. I can't make it a GIFT.
    isl_vance: But if I lose it in a game, the way we won it, they'll accept that. So we play my game, three rounds: blades, then wits, then nerve. Win all three and the Plume is yours, with the whole court watching.
    isl_vance: There's one other way. I'd rather you didn't take it, but I'll be honest. I owe a debt to Nix, the god of luck, and it isn't money. Ask Aunt Sixes at the shrine in Corsair's Rest. Settle that for me, and I won't need the feather.
    set isl_vance_met
    if q.mq05 >= 20 and q.mq05 < 80
      quest mq05 80
    if q.isl_q_debt == 0
      set isl_debt_hinted
  else
    if isl_r1 and isl_r2
      isl_vance: Two rounds to you, Captain. Only nerve is left. That's the one I never lose.
    elif isl_r1
      isl_vance: You won the first round, blades. I've still got the bruise. Wits next.
    else
      isl_vance: You're back, and on your feet. Good. Blades first. I'm looking forward to this.
  choice
    "Round one: blades." if !isl_r1
      run isl_vance_blades
    "Round two: wits." if isl_r1 and !isl_r2
      run isl_vance_wits
    "Round three: nerve." if isl_r1 and isl_r2
      run isl_vance_nerve
    "(Show her the bell of the Blot's Daughter.)" if has isl_daughters_bell
      run isl_vance_debt
    "Tell me about the feather's luck."
      isl_vance: Black Tam won it with loaded dice, from people who'd never seen dice. Every Vance has known that. We hung it on the bow and called it luck anyway, and we've looked after it ever since. Nix seems to like that.
      isl_vance: I'll tell you what it does, since you may have it soon. It turns tides. Not far, and not for long, but enough to float a ship off a sandbank or put one on. In the hands of a mage, it could do much more.
    "Not yet."
      isl_vance: Take your time. I'm not going anywhere.

[script isl_vance_blades]
script:
  isl_vance: Clear the floor. Not the hat, Dobbin. The hat stays on.
  isl_vance: It's my rapier and pistol against whatever you've brought. We go on until one side can't. All of you against me, Captain. That should be about even.
  if party corwin
    corwin: All of us against one? That's not a fair duel.
    isl_vance: Sweet old knight. If it troubles you, fight me badly.
  battle admiral_vance noflee nolose
  if won
    scene fall isl_vance
    * The Admiral's hat is over one eye. Her rapier is on the other side of the room.
    isl_vance: Oh, well done. VERY well done! Hale said you'd do. Hale's never right. I'll have to promote him.
    scene rise isl_vance
    isl_vance: That's blades. Get your breath back. You'll need it for the next one.
    set isl_r1
    xp 1500
    if party brakka
      brakka: She fought all of us in a HAT. I want to be angry, but I also want the hat.
  else
    * The court's surgeon patches you up. The Admiral leans on the chart table. She is not even out of breath.
    isl_vance: No shame in it. I've been doing this since I could stand. Rest a bit, and then try me again. The Plume isn't going anywhere.
    heal

[script isl_vance_wits]
script:
  isl_vance: Wits. Three riddles. Get two of them right, or you start again from the first. And no asking the frog. He was here when I made them up.
  set isl_rw 0
  isl_vance: The first. "No hand wrote me, but every pilot reads me. Twice a day I am rubbed out, and nobody minds. What am I?"
  choice
    "A ship's log."
      isl_vance: No. Somebody has to write that by hand. Usually somebody drunk.
    "The tide-mark on the shore."
      isl_vance: The tide-line. Yes! The sea draws it and the sea rubs it out.
      add isl_rw 1
    "The wind."
      isl_vance: No. You can't read the wind, Captain. People only say they can.
  isl_vance: The second. "I have a neck and no head. I carry a letter and can't read it. I cross every sea there is and never leave the water."
  choice
    "A bottle."
      isl_vance: A bottle with a message in it. Yes! I threw one off my first ship, the Daughter, when I was fourteen. Nobody ever wrote back.
      add isl_rw 1
    "A gull."
      isl_vance: No. A gull's got a head. A small, nasty one.
    "A cabin boy."
      isl_vance: Ha! Dobbin, cover your ears. No.
  isl_vance: The third. I made it up this morning, when I heard about you. "Kings have theirs carved. Pirates have theirs painted out. The drowned have theirs sung. And one person at this table, I'm told, was never given one at all."
  choice
    "A grave."
      isl_vance: Close, but no.
    "A flag."
      isl_vance: No. It's a good guess for a pirate, though.
    "A name."
      isl_vance: A name. Yes! They say the masks can't erase yours, because it was never written down. Is that true?
      choice
        "It's true. I don't know if it's a good thing yet."
          isl_vance: Ha! I've held hands like that.
        "I just light lamps. The rest is what people say."
          isl_vance: Modest. I don't usually like that, but it suits you.
        "True. It's why I'll still be here when this is over."
          isl_vance: Now THAT is how a captain answers. Somebody write that down.
      add isl_rw 1
  if isl_rw >= 2
    isl_vance: You win at wits. I've lost two rounds of my own game, and the whole court is staring at me.
    set isl_r2
    xp 800
    if party saffi
      saffi: I had all three before she finished the first line. I kept quiet because of the rules. It was agony.
  else
    isl_vance: Not enough right answers. Go and look at the sea for a bit. That's where I got them. Then we'll start again from the top.

[script isl_vance_nerve]
script:
  isl_vance: Nerve. Dobbin, bring the keg.
  scene cross isl_court_cabin_boy 13,9 9,8
  scene prop tile.show.keg 8,8 1.3
  scene tile 6,8 q
  scene tile 10,8 q
  * The court has seen this before. Everybody finds something to do by the walls.
  scene walk isl_court_cabin_boy 13,9
  scene walk isl_vance 10,8
  scene face isl_vance 8,8
  isl_vance: Forty pounds of the best gunpowder, and a slow fuse. You sit there, I sit here, and I light it. The first one to leave the chair loses. If neither of us leaves, well, we'll find out.
  if party corwin
    corwin: Lamplighter. I've followed you everywhere and never complained. Have you really thought about this?
  if party saffi
    saffi: That is a real fuse. I can see the powder. I had a third thing to say, but I am too frightened.
  if party elowen
    elowen: I will stand beside your chair. Do not argue.
  scene hero 6,8
  scene face hero 8,8
  scene prop tile.fire 8,7 0.7
  * She has lit the fuse with her cigar. It hisses. It is about as long as your forearm.
  choice
    "(Sit still.)"
      * The Admiral smiles across the keg. The fuse is as long as a hand.
    "(Stand up.)"
      run isl_vance_nerve_lost
      end
    "(Let Nib get at the fuse.)" if party nib
      run isl_vance_nerve_cheat
      end
  isl_vance: Most people leave about now. There's no shame in it.
  choice
    "(Sit still.)"
      * The fuse is as long as a finger. It hisses very loudly. Someone at the back of the court starts to pray.
    "(Stand up.)"
      run isl_vance_nerve_lost
      end
  isl_vance: You're a lamplighter. You're watching the flame, not me. What do you see?
  choice
    "It's a wick, and I know wicks. (Sit still.)"
      scene strike tile.fire
      * The spark reaches the keg, flickers, and goes out against a plug of wet clay.
    "I'm thinking of my father. He stood his ground. (Sit still.)"
      scene strike tile.fire
      * The spark reaches the keg. {wren} does not move. The spark flickers, and goes out against a plug of wet clay.
    "(Stand up.)"
      run isl_vance_nerve_lost
      end
  * Nobody breathes. Then the Admiral leans forward and knocks on the keg.
  isl_vance: Sand. It's been full of sand since my mother's day, with a pinch of powder at the top for the smell. I wanted to see if you'd sit there without KNOWING.
  isl_vance: Three rounds. Blades, wits, nerve, and the whole court saw it. You've beaten me at my own game, Captain.
  set isl_r3
  set isl_vance_fair
  xp 1000
  rep flag 15
  run isl_plume_scene

[script isl_vance_nerve_lost]
script:
  scene hero 6,10
  scene strike tile.fire
  * The Admiral reaches over and calmly pinches out the fuse.
  isl_vance: There. No shame in it. I told you I never lose this one. Have a drink, look at the sea, and sit down again when you're ready.

[script isl_vance_nerve_cheat]
script:
  scene beside crew_nib 7,9
  scene strike tile.fire
  * The fuse goes out, a full hand short of the keg, and there is a faint smell of pond.
  scene behind crew_nib
  * The Admiral looks at the dead fuse. She looks at {wren}. She does not bother to look behind {wren}.
  isl_vance: Hm.
  isl_vance: I'll call that your round. I'm a pirate, so I can't complain about cheating. We cheated to win the Plume in the first place.
  isl_vance: But just this once I wanted a fair game. Never mind. Come along, Captain. You've got what you came for.
  if party nib
    nib: Nib was only tidying. A loose fuse is dangerous. ...Did Nib do a wrong thing?
  set isl_r3
  xp 400
  run isl_plume_scene

[script isl_vance_debt]
script:
  * {wren} puts the little green bell on the chart table. The Admiral takes her boots off the table and sits up.
  isl_vance: Where did you find that?
  choice
    "Under Merrowdeep. The wreck is in the cave roof."
      isl_vance: Upside down in the dark. Yes. That sounds like her.
    "Aunt Sixes told me what you bet."
      isl_vance: "Whatever I love best on the day I win." I was nineteen. I thought it would be a man, and that I'd be glad to be rid of him by then.
    "You scratched your initials inside it."
      isl_vance: With a sail-needle. I was nine. I'd been aboard a week, and I wanted that ship to be mine so badly.
  isl_vance: The Blot's Daughter was a little cutter with a patched sail, and my first command. The day they made me Admiral, she sank off the Maw in a flat calm, with nobody aboard. That was Nix collecting. But I never GAVE her to him. So the debt was never paid.
  isl_vance: My luck's been getting worse for twenty years. Four ships gone this year. And I held on to that feather and told myself it would be enough.
  * She picks up the bell and rings it once. It makes a small, bright sound. Half the court take off their hats.
  scene walk isl_vance 8,2
  scene face isl_vance 8,0
  * She opens the stern window and throws the bell as far as she can, out into the sea.
  scene face isl_vance 8,5
  isl_vance: There. She's yours, Nix, you old thief. I'm giving her to you. The debt is paid.
  isl_vance: Well, Captain. The debt's gone, and I don't need a lucky feather any more. I'm not going to haggle with you after that. The Plume's yours. Come and watch me take it down.
  take isl_daughters_bell
  set isl_vance_fair
  set isl_debt_paid
  rep flag 20
  xp 2000
  quest isl_q_debt 100
  run isl_plume_scene

[script isl_plume_scene]
script:
  fx flash
  scene prop tile.fire 6,1 0.9
  scene prop tile.fire 8,1 1
  scene prop tile.fire 10,1 0.9
  scene walk isl_court_mate 6,2
  scene face isl_court_mate 6,0
  isl_court_mate: Fire! Fire in the harbour! It's jumping from mast to mast! Admiral, the Unpaid Debt's alight!
  isl_court_mate: There's a man on her foredeck, all in black and white. He's turning cartwheels!
  if party nib
    nib: ...Oh. He has come himself. He never comes himself.
  isl_vance: That's my SHIP! Three hundred years of my family's luck, and that motley bastard is doing handsprings on it!
  isl_vance: Captain! That feather's yours now, the whole court saw it. So go and get it! I'll see to the fleet. Take the Admiral's stair, to the red boat. Move!
  quest mq05 90
  warp isl_deck A

[npc isl_dele_deck]
name = Mister Dele
sprite = char.dele
face = face.dele
script:
  scene hero 8,5
  scene face hero 8,3
  * At the bow is the figurehead, a woman with a blotted face. One long grey feather hangs from her on a tarred cord. It is the Plume of Tides.
  * Mister Dele is writing in the air with a quill as long as a boat-hook.
  isl_dele_deck: Insert lamplighter here. And there you are! I do love it when people do as they're told.
  isl_dele_deck: I'm not really here for you. His lordship does want the feather. But I came all this way, in a BOAT, for a frog.
  if party nib
    scene beside crew_nib
    * Nib is shaking, but he does not go back.
    nib: Nib is here, scratchy man.
    isl_dele_deck: Stet! There's my little mistake. Do you know how long I've been looking for you? You took something of mine, frog.
    nib: You took something of Nib's first.
    isl_dele_deck: Did I? I take so many things. Give me a clue.
    nib: Nib remembers a place with forty lily-houses and a bell.
    * Mister Dele's quill stops moving. He tilts his masked head.
    isl_dele_deck: Forty houses... and a bell. Oh! OH! The frog village! In the fen, by the crooked heron-post! I remember it PERFECTLY. I must be the only one who does.
    isl_dele_deck: Somebody bet me I couldn't erase a whole village before the kettle boiled. Houses, frogs, washing, bell. I did it with a minute to spare! I can't remember who the bet was with. I expect I erased him too.
    choice
      "You erased forty houses for a bet?"
        isl_dele_deck: For FUN! The bet was only sixpence.
      "Nib. Get behind me."
        nib: No. Thank you, lamp-person. Not this time.
      "You're going to be sorry you did that."
        isl_dele_deck: Oh, I'm never sorry. I never have been.
    nib: Nobody else remembers. So Nib made it a song. It is a very silly song, so that people will sing it. And they do.
    isl_dele_deck: A SONG! I erased that village, and you've had people singing about it all over the world? That's... frog, that's rather good. It's nearly a pity to stop you.
    nib: I had a mother. I'm almost sure.
    * Nib has never said "I" before. He has taken out a tiny knife, no longer than a fishbone. He is holding it wrong. He has only ever used it on locks.
    if party corwin
      corwin: Hold it lower, frog. Thumb along the flat. ...There. Now stand on my left. Nobody gets past my left.
    if party elowen
      elowen: Nib. I will remember your forty houses for five hundred years.
    if party brakka
      brakka: Forty houses. Right. RIGHT. I'm going to carve them in stone. Every door. And I'm going to start by carving HIM.
    if party saffi
      saffi: I am going to set fire to you. I am not even going to explain how.
  else
    isl_dele_deck: Where IS he? I was told he travelled with you. A small wet frog in a waistcoat. He took something out of my pocket. Before that, I erased his village. Forty houses and a bell, in the fen. I did it for a bet. Sixpence!
    scene come crew_nib 7,11
    "Nib": Nib remembers a place with forty lily-houses and a bell.
    isl_dele_deck: There he is! I'll do you first, lamplighter, and then him.
  isl_dele_deck: I've got a ship, a fire and an audience. Let's see what stays. Stet... stet... no.
  * He draws the quill through the air between you. It leaves a white line where there is nothing at all, no smoke and no ship.
  isl_dele_deck: Dele.
  battle dele_2 noflee
  fx flash
  * The great quill breaks. Mister Dele stares at the two halves. Then he looks at the party. For the first time since Hollowmere, he is not laughing.
  isl_dele_deck: ...Stet. Stet, stet, STET! You can stay. For now.
  isl_dele_deck: I'll see you again, frog. Third time, I'll get you.
  scene walk isl_dele_deck 7,2
  scene hide isl_dele_deck
  * He has stepped backward off the rail. There is no splash. A white line hangs in the smoke for a moment, then closes.
  if party nib
    scene beside crew_nib
    * Nib stands looking at the place for a while. Then he puts the little knife away.
    nib: He remembered it. The scratchy man remembered the heron-post. Nib did not think anybody else knew about the heron-post.
    nib: Nib hates that it was him. But now two people remember. And there is the song. So that is three.
    choice
      "Four. Tell me about the bell."
        nib: It was cracked. It went "tunk". Every evening: tunk, tunk, tunk. The whole village was ashamed of it. Nib misses it very much.
      "Sing me the silly song. I'll learn it."
        nib: Here? The boat is on fire, lamp-person. ...Later. Nib will teach it later. The chorus is terrible.
      "You stood your ground."
        nib: Nib's legs forgot to jump. Nib will talk to them about it.
  scene cross isl_vance 11,6 9,3
  scene face isl_vance 9,2
  * Admiral Vance has climbed over the rail with her hat on fire. She puts it out against the mast.
  isl_vance: Three hundred years.
  set isl_plume_cut
  scene shake
  * She cuts the cord with her rapier, and the Plume of Tides comes free. The whole ship sinks a little lower in the water.
  scene face isl_vance 9,5
  if isl_vance_fair
    isl_vance: You got it fairly, with witnesses. That's more than any Vance could say. It's yours, Captain. Go and use it. And when the last fight comes, look out to sea. I'll bring every ship I have left.
  else
    isl_vance: It's yours. We cheated to get it, and you cheated to get it from us. Take it and go, Captain. I've got fires to put out, and I don't want that frog under my feet.
  give plume_tides_item
  set plume_tides
  set isl_vance_done
  xp 4000
  * The Plume of Tides is cold and a little damp, and it will not dry. Hold it to your ear and you hear a harbour at night, and far away a cracked bell going tunk.
  if party elowen
    elowen: It smells of rain on leaves. How strange. I thought it would smell of salt.
  if party saffi
    saffi: The feather is wet, but the shaft is dry. That is not possible. I am going to need a bigger notebook.
  run plume_check
  quest mq05 100
  * Behind you, the Unpaid Debt burns down to the water. The Admiral's red boat is waiting to take you back.
  warp isl_teeth_court A
