# Quire 5: The Blotted Flag. The main quest of the coast and the isles.

[quest mq05]
name = The Blotted Flag
kind = main
region = Tidewrit Coast
level = 18
stage 10 = Port Sable, the free city. The Plume of Tides was given to the sea-folk. Ask at the Harbourmoot, the big hall at the top of the town, what became of it.
stage 20 = The Merrow lost the Plume at dice three hundred years ago. It is now the figurehead-charm of the Admiral of the Blotted Flag. Leave the Harbourmoot and find out how one gets to see an Admiral.
stage 30 = Nib has attached himself to the company. To see the Admiral you need a ship and a name on the quay. At the Blotted Flag tavern, at the foot of the Long Stair: win Captain Fenn's sloop at cards, win Captain Brannigan's by duel, or do it the honest way and clear Lantern Rock lighthouse (over the causeway south-east of the city) for the Harbourmistress.
stage 40 = You have a ship. Walk into the sea from any shore to board her. Sail south to Corsair's Rest; the Admiral holds court at the Wrecker's Teeth, at the south end of that island.
stage 50 = No captain comes before the Admiral who has not been "sung in". Bring the gate a verse of the Tide-Song from the Merrow of Merrowdeep, a sea-cave on an islet east of Lantern Rock.
stage 55 = The Merrow will not sing a tide-song without its lowest note, and the Hollow Siren has swallowed that. Go down into the Undersong beneath Merrowdeep and bring back the Low Voice.
stage 60 = You carry a verse of the Tide-Song (you could not get rid of it if you tried). Sing it to the boatswain at the gate of the Wrecker's Teeth.
stage 70 = You have been sung in. Climb the Wrecker's Teeth to the Admiral's court. If you arrive, you had an appointment.
stage 80 = Admiral Marisol Vance will give up the Plume to whoever beats her at her own game: blades, wits, nerve. Or to whoever settles her debt with Nix; ask at the Shrine of the Spilled Drop in Corsair's Rest.
stage 90 = The fleet is burning and Mister Dele is on the deck of the Unpaid Debt, where the Plume is. Go down to him (speak to the Admiral in her court to return to the ship).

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
  fx page
  * From now on the sea is a road. Walk into the water from any shore of the world and the company puts out; come to land and she waits for you.
  if q.mq05 >= 30 and q.mq05 < 40
    quest mq05 40
  elif q.mq05 < 30
    * (A ship, and nowhere in particular to be. There are worse conditions.)

# ------------------------------------------------------------------ arriving

[script psb_enter]
script:
  run isl_sync
  if q.mq05 == 0 and plume_leaf or q.mq05 == 0 and plume_stone or q.mq05 == 0 and plume_dawn
    title "Chapter Five" "The Blotted Flag"
    set chapter 5
    * Port Sable comes at you nose first: tar, fish, hot pitch, and under them the cold iron smell of the sea, which {wren} has read about.
    * The road ends in masts. Beyond the masts there is no more land to stand on. Everything written from here on is written on water.
    if party corwin
      corwin: A free city. That means nobody is in charge and everyone will charge you. Keep a hand on your purse, lamplighter.
    if party saffi
      saffi: Two things. One: that is the Harbourmoot, the hall with the pillars; they will have records. Two: something is looking at my bag. I do not know what. I merely know.
    if party elowen
      elowen: So much water, and none of it remembers anything. I had been told. I did not believe it.
    if party brakka
      brakka: A whole city built on PLANKS. On purpose! I want a word with whoever swore that was sound.
    * The Plume of Tides was given to the sea-folk. Somebody here will know which sea-folk, and what they did with it.
    quest mq05 10
  elif !psb_seen
    * Port Sable. Tar, fish and hot pitch; a city with its back to the land. Nobody at the gate asks your business, which is how you know they will find it out anyway.
  set psb_seen

# ------------------------------------------------------------------ the Harbourmoot

[npc psb_harbourmistress]
name = Harbourmistress Odalys Crane
sprite = char.noble_f
face = face.folk.noble_f.0
script:
  if q.mq05 == 10
    psb_harbourmistress: You want the Harbourmistress. You have her until the tide turns, which is eleven minutes. Begin.
    choice
      "I'm looking for the Plume of Tides."
        psb_harbourmistress: Then you are the fourth this year, and the first not wearing a mask. That is to your credit. Sit.
      "The world is being erased. I need a feather to stop it."
        psb_harbourmistress: I have heard worse openings from men who only wanted a berth. Sit.
      "How much does eleven minutes cost?"
        psb_harbourmistress: Nothing. The twelfth is where I make my money. Sit.
    psb_harbourmistress: The Plume of Tides is in our books, because everything that crosses this harbour is in our books. Entry the first, volume the first: "One feather, grey, given into the keeping of the sea-folk, duty waived."
    psb_harbourmistress: The Merrow kept it nine hundred years. They do not write, so they did not lose the receipt. Then, three hundred years ago, a pirate named Black Tam Vance sat down in Merrowdeep with a set of dice.
    psb_harbourmistress: The Merrow say the dice were honest. The Merrow had never seen dice before. Entry: "One feather, grey, landed by T. Vance, declared as 'winnings'. Duty paid in full." We are a free city. We taxed it and waved.
    if party saffi
      saffi: You TAXED a relic of the First Pen.
      psb_harbourmistress: At the luxury rate. It is still the largest single sum in volume forty.
    psb_harbourmistress: It has gone from Vance to Vance ever since. Today it hangs on the figurehead of the Unpaid Debt, flagship of the Blotted Flag, and the hand on it belongs to Admiral Marisol Vance. Black Marisol. She is cheerful. Do not be reassured.
    choice
      "Where do I find her?"
        psb_harbourmistress: The Wrecker's Teeth, on the far side of Corsair's Rest. A fortress built out of other people's ships.
      "Will she sell it?"
        psb_harbourmistress: She will not sell her luck. She may be persuaded to gamble it. It is a family weakness, and the reason the family has the feather at all.
      "Can the Moot order her to give it up?"
        psb_harbourmistress: The Moot orders nobody. The Moot keeps the list of who is on the quay. Law here is whoever is on the quay. You are, at present, not.
    psb_harbourmistress: The Admiral receives captains. A captain is a person with a ship and a name on the quay roll. You have neither. The roll is kept at the Blotted Flag, the tavern at the foot of the Long Stair, by a woman called Mother Careen. Ships change hands there nightly.
    psb_harbourmistress: Or there is honest work. The light on Lantern Rock has been out a month and something up there is eating my pilots. The Moot would be grateful to the extent of one hull. Think about it on the way down the steps.
    psb_harbourmistress: That is eleven minutes.
    set psb_light_offered
    quest mq05 20
  elif q.gul_q_light == 20
    psb_harbourmistress: The lamp on the Rock was lit at the turn of last night's tide. I saw it from this window and I have entered it, so it is true.
    psb_harbourmistress: Volume four hundred and two: "The Lantern Hag, deceased. No duty payable." What did it look like, at the end?
    choice
      "Like something that had been lonely a long time."
        psb_harbourmistress: ...I shall not enter that. But I shall remember it, which in this city is the lesser honour and the kinder one.
      "Large. Wet. Disappointed."
        psb_harbourmistress: Then it died as it lived, a hazard to navigation.
      "Dead. You said something about a hull."
        psb_harbourmistress: I did. I like a creditor who keeps the page open.
    if !has_ship
      psb_harbourmistress: The Moot's gratitude, as lying on the slip at Gullsworth: the sloop Marginal Gains. She struck the Rock the first night the light failed. Her master took it as a sign and became a baker.
      psb_harbourmistress: This is her deed of salvage. Take it to Okoro, the shipwright there. She will complain about the state of the keel, the state of the Moot, and the state of you. Then she will mend the boat. She cannot help it.
      give psb_salvage_deed
      gold 300
    else
      psb_harbourmistress: You have found a hull elsewhere, I see; it is on my list and I did not put it there. So the Moot's gratitude will have to be the vulgar kind.
      gold 900
    xp 900
    rep lodge 3
    quest gul_q_light 100
  elif q.mq05 >= 20 and q.gul_q_light == 0 and !isl_hag_dead
    psb_harbourmistress: Still on the steps? The offer stands. Lantern Rock: south-east of the city, over the old causeway, until the land runs out. Bring back a lit lamp and the Moot will find you a hull.
    psb_harbourmistress: The keeper is a man named Jem Harrow, of Gullsworth. If any of him is left, his wife would like it.
    quest gul_q_light 10
  elif plume_tides
    psb_harbourmistress: The Unpaid Debt burned to the waterline, I hear, and the Admiral was seen laughing in a longboat. Volume four hundred and two, a great many entries. I have you down under "weather".
    psb_harbourmistress: Go carefully, lamplighter. A feather that has been on the sea three hundred years will not like being kept dry.
  elif q.mq05 >= 40
    psb_harbourmistress: You are on the roll. I read it every morning; it is the nearest thing this city has to scripture. Corsair's Rest lies due south. Do not let the Admiral choose the game, which she will, so do not let her choose the stakes.
  elif q.mq05 >= 20
    psb_harbourmistress: A ship and a name. The Blotted Flag, the Long Stair. Or the Rock, and an honest hull. I have a tide to catch even if you have not.
  else
    psb_harbourmistress: The Harbourmoot sits on the first tide of the month. This is not it. If you have a cargo, see the tally clerk at the Harbour Office. If you have a grievance, see everybody else.

# ------------------------------------------------------------------ Nib

[script psb_nib_scene]
script:
  * The Moot steps are busy: porters, petitioners, a man selling whelks from a bucket. Somebody small bumps {wren} at the hip and croaks an apology without stopping.
  * It is an excellent bump. {wren} would never have noticed it, except that the Stylus has not been out of reach since Hollowmere, and its going is like a tooth that is suddenly not there.
  choice
    "Stop! Thief!"
      * Nobody on the steps turns round. In Port Sable that is a greeting.
    "Nicely done. Now give it back."
      * The small figure, ten yards off already, raises one webbed hand in acknowledgement of a fellow professional. It does not slow down.
    "..."
      * {wren} is already running.
  * A Murkin in a waistcoat of stitched lily pads, no taller than a water-butt, has stopped by the statue to see what he has won. He shakes the quill-knife out of its oilcloth. He looks at it.
  * It looks at him.
  "Small wet person": AAAAAAAAH!
  fx flash
  * He throws it. Not away: back, underarm, hilt first, straight into {wren}'s hand, the way one returns a thing to a cook when it turns out to be hot.
  "Small wet person": It LOOKED at Nib! Knives do not look! Purses do not look! Nib has picked nine hundred pockets and not one of them has ever looked back!
  choice
    "It does that. Who's Nib?"
      "Nib": Nib is Nib! Greatest Jumper of the Lower Lilies, ballad-monger, and NOT a thief.
    "You stole from the wrong lamplighter."
      "Nib": Nib did not steal. Nib is not a thief.
    "Are you hurt?"
      "Nib": ...Nobody asks Nib that. Nib is suspicious of it. No. Nib is not hurt. Nib is not a thief, either, before the tall one starts.
  "Nib": Nib is a redistributor of unattended sparkles. Yours was attended. By ITSELF. This was not made clear at the time of redistribution.
  if party corwin
    corwin: I've arrested men for less than that sentence.
    "Nib": And did it make the big knight happy? No. Look at his face. That is the face of a man who arrests.
  if party brakka
    brakka: HA! He threw it back! Thirty years I've waited to see a thief with manners. Can we keep him?
  if party saffi
    saffi: "Redistributor of unattended sparkles." Three errors of law and one of grammar, and I am, against my will, charmed.
  * Then the frog stops talking, which seems to cost him something. He is looking past {wren}, down the square.
  * Two figures in grey travelling cloaks are speaking to the whelk-seller. One holds up a hand at about the height of a water-butt. When the nearer one turns, there is no face under the hood: only a mask, smooth and white as a peeled egg.
  if party elowen
    elowen: Redactors. Here, in daylight, asking questions like tax-men. They have grown very sure of themselves.
  "Nib": Oh, lilies. Oh, mud and lilies. The white-faces. They are asking for a frog. Nib happens to know which frog.
  * He is behind {wren}'s legs before the sentence is finished.
  "Nib": There is a man. All in black and white, like a page. He talks in little scratches: "stet", he says, and "dele", and then the thing he said it to is not there. Mister Dele. Nib took something out of his pocket, once. He has been turning out the world's pockets for Nib ever since.
  choice
    "I've met him. He took my father."
      "Nib": ...Then the lamp-person knows. Then Nib does not have to explain the worst part, which is that he LAUGHS.
    "What did you take?"
      "Nib": Nib is still deciding what it is. Nib will tell the lamp-person when Nib knows. That is nearly a promise.
    "And you'd like to hide behind me."
      "Nib": Behind the KNIFE. The lamp-person is merely where the knife is kept. No offence is intended and some is probably taken.
  "Nib": Listen. Quick, while the white-faces argue with the whelks. The lamp-person wants a ship. Everybody on these steps wants a ship; it is that kind of steps. Nib knows the Blotted Flag. Nib knows which captain cheats and which captain only loses. Nib knows the Admiral's quartermaster by the back of her head.
  "Nib": And a knife that looks at people is the one safe thing in Port Sable to stand behind. So. Nib will come along, for a small while, and be useful, and steal nothing that is looking.
  choice
    "Come on, then. Stay close."
      "Nib": Close! Nib will be so close. The lamp-person will keep finding Nib in their coat.
    "You're hired. The pay is not being erased."
      "Nib": Best wage Nib was ever offered. Nib accepts before the lamp-person does the sums.
    "Fine. Touch the knife again and I'll let it look at you properly."
      "Nib": Nib hears a kind heart under that. Deep under. Nib will dig.
  join nib
  set nib_joined
  * Nib joins the company. The two grey cloaks have moved on towards the market, asking their question of everyone they meet. It will not be long before somebody answers it.
  if has_ship
    "Nib": The lamp-person has a boat ALREADY? Then why are we standing on steps? South! Corsair's Rest, and then the Teeth, where the Admiral keeps her hat.
    quest mq05 40
  else
    "Nib": The Flag is down the Long Stair, where the town gets wet. Three ways to a ship, big folk: cards with Captain Fenn, who cheats; blades with Tall Hester, who does not need to; or the honest way, up a dark lighthouse, which Nib mentions only for completeness.
    quest mq05 30

# ------------------------------------------------------------------ the Blotted Flag: three ways to a ship

[npc psb_mother_careen]
name = Mother Careen
sprite = char.innkeeper
face = face.folk.innkeeper.7
script:
  if !psb_careen_met
    psb_mother_careen: New boots on my floor. Good boots, bad polish, country mud. You'll be wanting the Roll.
    psb_mother_careen: I'm Careen. This is the Blotted Flag: tavern on the ground, parliament after the third bottle. Every captain of the league has a name in my book, and no name goes in it without a hull under it. That's the whole of our law. It fits on a bar-cloth.
    set psb_careen_met
  if has_ship and !psb_on_roll
    psb_mother_careen: Well, look at that. She floats, she's yours, and three people have already told me how you came by her, all differently.
    if psb_ship == 1
      psb_mother_careen: Fenn's Second Opinion. He's telling the room the cards were cold. The cards are always cold, Ambrose. It's your hands that were warm.
    elif psb_ship == 2
      psb_mother_careen: Hester's Regret Nothing. She's had four drinks on the strength of losing and is in the best mood I've seen since her mother died. You did that woman a favour and took her ship. That's Port Sable.
    else
      psb_mother_careen: The Marginal Gains! Okoro got her off the slip? I had money on that boat sinking in the yard. Well. I've lost on worse.
    psb_mother_careen: Name for the Roll?
    choice
      "{wren}. Lamplighter, of Hollowmere."
        psb_mother_careen: "Lamplighter." I'll put it down as a title. We've a Duke of Nowhere and two Queens; it'll sit nicely.
      "Captain {wren}, if it has to be 'Captain'."
        psb_mother_careen: It has to be. You'll grow into it or drown out of it.
      "Put whatever gets me to the Admiral."
        psb_mother_careen: Then I'll put the truth, it's quickest. She can smell the other thing.
    * Mother Careen writes in a book the size of a hatch-cover. The ink is very black. For a moment {wren} watches it dry, and thinks about what it means that it does.
    psb_mother_careen: There. You're on the quay. Sail south for Corsair's Rest. And a word, Captain: the Teeth won't open to a name alone. The league has its customs and that gate has the oldest. They'll tell you when you get there. It's better heard there.
    set psb_on_roll
    rep flag 5
    if party nib
      nib: Captain Lamp-person! Nib has sailed under worse. Nib has sailed under a man who was mostly beard.
  elif has_ship
    psb_mother_careen: You're on the Roll and the tide's wasting. South, Captain. And if Black Marisol offers you double or nothing, remember it's her that owns both.
  else
    psb_mother_careen: No hull, no name. So: three roads to a hull, and I'll tell you them free, because I get a drink out of whichever you pick.
    psb_mother_careen: Ambrose Fenn, by the middle table, will stake his sloop at Blot against four hundred in coin. He plays like a man with a secret and loses like a man with two.
    psb_mother_careen: Hester Brannigan, there under the lamp, will fight anybody for anything, crew against crew, on the duelling pier. She's put up her ship before. Nobody's collected.
    psb_mother_careen: Or the Moot wants Lantern Rock cleared and has a wreck to give for it. That's the honest road. It's uphill and there's a hag at the top, like most honest roads.
    if q.mq05 == 20
      psb_mother_careen: You've the look of someone who hasn't been robbed yet today. Go back up to the Moot steps; it'll happen directly, and you'll be the better for it.

[npc psb_captain_fenn]
name = Captain Ambrose Fenn
sprite = char.pirate
face = face.folk.pirate.1
script:
  if psb_ship == 1
    psb_captain_fenn: Ah. The owner. How is she? Does she still pull to larboard when she's sulking? Don't tell me. I shall only pine.
    psb_captain_fenn: I've a berth as second mate on a whelk-boat. It is very bracing. One finds out who one's friends are, and it is whelks.
    end
  if psb_fenn_barred
    psb_captain_fenn: I am not permitted to speak to you, play with you, or look at you in a manner Mother Careen considers "meaningful". I am looking at the table. It is a good table. We understand each other.
    end
  if has_ship
    psb_captain_fenn: You've a hull. I've a hull. There is nothing between us but mutual respect and a deck of cards, and you shall have neither. Good evening.
    end
  psb_captain_fenn: Sit, sit! A fresh face. Fresh faces are the only honest thing left in cards. Ambrose Fenn, master and owner of the sloop Second Opinion, and a martyr to the game of Blot.
  if has psb_marked_deck and !psb_fenn_exposed
    * The pack on the table has a faded anchor on its backs. So has the pack in {wren}'s coat, the one from the Drowned Quarter with too many Drowned Kings in it.
    choice
      "(Lay the marked deck on the table.) Yours, I think."
        psb_captain_fenn: ...Where did. That was in a wall. That was in a wall under the SEA.
        psb_captain_fenn: Now. Let us be calm. Let us be two calm people. One of whom has a sloop he suddenly values much less than his good name.
        choice
          "Lose to me. Tonight. Loudly."
            psb_captain_fenn: I shall lose magnificently. I have had the practice. Deal.
            * It takes three hands. Fenn groans at each in a way the whole room can hear, and on the last he lays down the Drowned King as if it were a dead relation.
            psb_captain_fenn: Ruined! Ruined by a novice! Take her, take the Second Opinion, and may she bring you more joy than, well. She never brought me any. She's a boat.
            take psb_marked_deck
            set psb_fenn_exposed
            set psb_ship 1
            quest psb_q_cards 100
            xp 500
            run psb_got_ship
            end
          "Mother Careen should see this."
            * It is a short walk to the bar and a shorter conversation. Mother Careen turns the pack over once, counts kings, and puts down her cloth.
            psb_mother_careen: Ambrose. Twenty years. I KNEW it was the cards and I blamed the rum.
            psb_mother_careen: League law. A captain caught cold-decking forfeits his hull to whoever caught him. It's the only other thing on the bar-cloth. Up you get, Ambrose. The whelk-boats are hiring.
            psb_captain_fenn: This is a very black day for the game of Blot.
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
            psb_captain_fenn: I. Yes. Dealing. With my own cards. Which are these ones. Ha ha.
  psb_captain_fenn: The stake is four hundred sovereign against my sloop, best of three hands. Blot is simplicity: you hold, you draw, or you look me in the eye and lie. Shall we?
  choice
    "Four hundred. Deal." if gold >= 400
      run psb_fenn_game
    "Explain the game first."
      psb_captain_fenn: Three cards each. High suit is Tide, then Lamp, Anchor, Gull. Hold if you like them. Draw if you don't. Or raise me on nothing at all and see whether I blink; I very rarely blink.
      psb_captain_fenn: And the Drowned King beats everything and belongs to nobody. If you see him, be polite.
      if party nib
        nib: He blinks. Nib has counted. Left eye, when the hand is bad. Also he keeps a card in his hat, but only for the company.
    "I haven't four hundred." if gold < 400
      psb_captain_fenn: Then you have a healthy relationship with money and I can do nothing for you. The fellow by the barrels plays for fifties.
    "Not tonight."
      psb_captain_fenn: The cards will keep. They have very little else to do.

[script psb_fenn_game]
script:
  gold -400
  set psb_c_w 0
  * Fenn shuffles like a man folding a letter he has read before. First hand.
  run psb_cards_hand
  * Second hand.
  run psb_cards_hand
  if psb_c_w == 1
    * One hand each. The room has gone quiet in the way of a room pretending not to listen. Last hand.
    run psb_cards_hand
  if psb_c_w >= 2
    psb_captain_fenn: ...Well. There it is. A sloop, a good sloop, gone on a Gull and a guess.
    psb_captain_fenn: She's the Second Opinion, third berth on the long pier. She pulls to larboard when she's sulking. Be kind to her. I never was.
    gold 400
    set psb_ship 1
    xp 500
    if party corwin
      corwin: I've seen kingdoms change hands with less fuss. And less shuffling.
    run psb_got_ship
  else
    psb_captain_fenn: Oh, hard luck. Hard, hard luck. That's four hundred to the house of Fenn, and you played it beautifully, which is what I always say.
    if party nib
      nib: He had the Drowned King in his hat. Nib saw the hat sit differently. Next time Nib will sneeze at the right moment.
    if party saffi
      saffi: The odds were forty-four in a hundred, not counting the hat. I did tell you. I told you with my eyebrows.

[script psb_cards_hand]
script:
  if party nib and rand < 25
    * Nib, under the table, taps {wren}'s boot twice. It turns out to mean "raise".
    * It was good advice. The other player lays down nothing but Gulls and takes it like a gentleman, which is to say badly.
    add psb_c_w 1
  else
    run psb_cards_play

[script psb_cards_play]
script:
  if rand < 50
    * You are dealt the Lamp, the Anchor and a high Tide. A fair hand.
    set psb_c_good 1
  else
    * You are dealt two Gulls and a low Anchor. A hand to be modest about.
    set psb_c_good 0
  choice
    "Hold."
      if psb_c_good and rand < 72 or !psb_c_good and rand < 22
        * The cards go down. Yours are better, by a Lamp.
        add psb_c_w 1
      else
        * The cards go down. The Drowned King is among them, and he is not on your side of the table.
    "Draw a card."
      if rand < 52
        * The new card is a Tide. It is exactly the card. Yours, by a length.
        add psb_c_w 1
      else
        * The new card is a Gull. It is always a Gull. You lose the hand to a pair of Anchors.
    "Raise. Look him in the eye."
      if psb_c_good and rand < 58 or !psb_c_good and rand < 46
        * A long moment. Then the other hand is thrown in, face down, unseen. Yours.
        add psb_c_w 1
      else
        * A long moment. "I'll see that," says the other side of the table, and does. You lose the hand.

[npc psb_captain_brannigan]
name = Captain Hester Brannigan
sprite = char.pirate
face = face.folk.pirate.6
script:
  if psb_ship == 2
    psb_captain_brannigan: There's my conqueror. Sit. No, sit, I'm buying, it's your money now anyway.
    psb_captain_brannigan: Fourteen years I've been the best blade on this coast, and do you know what that is? It's lonely. You knocked my bosun into the harbour. I could kiss you. Look after the Regret. She likes a following sea and hates Fenn.
    end
  if has_ship
    psb_captain_brannigan: You've a hull already. Pity. I only fight for stakes; it keeps me from doing it for pleasure. If you ever lose her, come and find me. I'll be here. I'm always here.
    end
  psb_captain_brannigan: You're standing in my light. That's either a challenge or a mistake. I'm Hester Brannigan, the Regret Nothing's mine, and I've not had a proper fight since the spring. Which are you?
  choice
    "A challenge. Your ship against..."
      psb_captain_brannigan: Against the fight. That's the stake: that you give me one. League custom, crew against crew, on the duelling pier, first side in the water loses. If I win, you've had a swim. If you win, you've a sloop.
      if party corwin
        corwin: You'd stake a ship on being entertained?
        psb_captain_brannigan: Old man, I'd stake two. Look at this room. Look at Fenn. I've been bored since my mother died and she was the only one who could ever put me on my back.
      choice
        "The pier. Now."
          run psb_duel
        "Let me get ready first."
          psb_captain_brannigan: Take your time. Sharpen something. I'll not be less bored in an hour.
    "A mistake. Excuse me."
      psb_captain_brannigan: They always are. Mind the lamp.
    "Why would you risk your ship on a stranger?"
      psb_captain_brannigan: Because the people I know can't beat me, and I'd like, once before I'm old, to be surprised. You've a look. Like something nobody's written the end of.

[script psb_duel]
script:
  * The duelling pier is a spur of planking off Low Street with nothing at the end of it but harbour. Half the Flag follows to watch, carrying their drinks. Somebody is already taking bets, and the odds are not flattering.
  psb_captain_brannigan: Crew to crew. No killing; we're short-handed. First side wet loses. Aunt Sixes down at the Rest says Nix loves a fair fight, and Nix has never seen one, so let's show the old blot.
  battle corsair corsair_gunner press_ganger corsair noflee nolose
  if won
    * Brannigan's bosun goes off the end of the pier with a noise like a dropped piano. Hester herself sits down on the planks, wet to the waist, and laughs until she has to hold her ribs.
    psb_captain_brannigan: Oh. Oh, that's better. That's the best thing that's happened to me since the Calder excise sank. She's yours. The Regret Nothing, end of the long pier, the one with the red rail.
    psb_captain_brannigan: Don't thank me. I'll win her back off you some year. It gives me something to get up for.
    set psb_ship 2
    xp 800
    rep flag 5
    if party brakka
      brakka: HA! Now THAT is what I call a rebuttal! Did you see him BOUNCE?
    run psb_got_ship
  else
    * The harbour is cold and tastes of rope. Hands haul the company out on to the pier, not unkindly, and somebody puts a blanket round {wren} and charges for it.
    psb_captain_brannigan: Not bad. Not good, but not bad. Dry off and come again when you've slept. I'm not going anywhere. That's rather the trouble.
    heal

[npc psb_pier_second]
name = Brannigan's Bosun
sprite = char.sailor
face = face.folk.sailor.0
script:
  if psb_ship == 2
    psb_pier_second: I went in like a dropped piano. I heard them say so. I've been called worse, but never by so many people at once.
    psb_pier_second: The Captain's happy. Fourteen years I've wanted to see that and all it took was me in the harbour. I'd have jumped in years ago if she'd said.
  else
    psb_pier_second: This is the duelling pier. I keep it swept. If you want the Captain she's in the Flag, under the lamp, being the best at something and hating it.
    psb_pier_second: First side in the water loses. It's me, usually, that sees to the "in the water" part. No hard feelings, before or after.

# ------------------------------------------------------------------ the honest way: Lantern Rock

[quest gul_q_light]
name = The Light Is Out
kind = side
region = Tidewrit Coast
level = 20
stage 10 = The lamp on Lantern Rock has been dark a month, and its keeper, Jem Harrow of Gullsworth, has not come home. The lighthouse stands on its rock across the causeway, south-east of Port Sable.
stage 20 = The Lantern Hag is dead and the light burns. Tell Harbourmistress Crane at the Harbourmoot in Port Sable. Jem's wife in Gullsworth will want to hear it too.

[script isl_lantern_keeper_scene]
script:
  * A door on this landing has been wedged shut from inside with a mattress. Something behind it says, very quietly:
  "Voice behind the door": If you're her, I'm not here. If you're not her, you're mad, and I'm still not here.
  choice
    "Jem Harrow? Your wife sent the town looking."
      "Voice behind the door": Nell. Oh, Nell, you daft, stubborn... tell her I've kept the log. Every night. I'd nothing to write with but I kept it in my head and I can say it all.
    "A keeper hiding in his own lighthouse."
      "Voice behind the door": A LIVE keeper hiding in his own lighthouse. There've been three pilots up these stairs braver than me and I heard what happened to each one.
    "What's up there?"
      "Voice behind the door": She came up out of the sea the night of the big tide, and she took the lamp. Not broke it. Took it, like a woman takes a baby out of a cot.
  * The mattress shifts. One eye, a great deal of beard.
  "Jem Harrow": She sits up top with the lamp in her arms and she won't have it lit. Says the light hurts. Says the ships were always coming to look at her. She's a brine hag the size of a hay-barn and she's SHY. I don't know what you do about that.
  "Jem Harrow": If you're going up: she can't abide a bright thing. She'll go for whoever's holding one. I'd hold one anyway. I would, if I were anybody else.
  if party elowen
    elowen: Stay behind your door, keeper. You have kept the log. That is the part of your work that could not be done by anyone else.
  if party nib
    nib: A shy hag. Nib once knew a shy pike. It ate his cousin very bashfully.
  if q.gul_q_light < 10
    quest gul_q_light 10

[npc isl_lantern_hag]
name = The Lantern Hag
sprite = char.merrow
face = face.folk.merrow.5
script:
  * The lamp room. The great lens is dark, and the dark has a shape: something vast and wet sits folded under the glass like a tide that forgot to go out, and in its arms, where the flame should be, it holds the lighthouse lamp.
  "The Lantern Hag": Shhh. Shhh, now. It's sleeping. I got it to sleep.
  "The Lantern Hag": A month it took. It would keep opening its eye. Round and round, all night, looking, looking. And the ships would come and look at what it was looking at. And it was always me.
  choice
    "The ships need it. People are drowning in the dark."
      "The Lantern Hag": People drown. I drowned. Nobody lit a lamp for that. Nobody wrote it down. You want to know my name? So do I, lovely. So do I.
    "Put the lamp down."
      "The Lantern Hag": Oh, it's a brave one. It's a bright one. Look at it, standing there all lit up inside. I can see you through your coat.
    "You've been alone up here a long time."
      "The Lantern Hag": Don't. Don't you be kind at me. Kind is just another lamp. You're all lamps, the walking ones. You come and you LOOK.
  * She unfolds. It goes on for some time.
  battle lantern_hag noflee
  set isl_hag_dead
  * The hag comes apart the way a wave does on a step: all at once, and then there is only water running down the stairs, and a great deal of net.
  * The lamp sits on the floor of the lamp room, unbroken. Its wick is wet. {wren} knows what to do with a wet wick; it is very nearly the only thing {wren} was ever taught.
  fx light
  * The caret of Kindle, drawn small. The flame takes. The lens catches it and throws it, slow and enormous, out over the sea, and for the first time in a month the Rock has an edge.
  * Feet on the stair. Jem Harrow, beard first, looks at the light for a while without saying anything, then goes to the brass and begins to polish it with his sleeve.
  "Jem Harrow": I'll take it from here. It's my watch. It's been my watch for a month and I've been under a mattress.
  "Jem Harrow": Take her net. I'll not have it in the tower. It's the best rope I ever saw and I never want to see it again.
  give isl_hags_net
  xp 1200
  if party corwin
    corwin: You lit it. I killed a monster and you lit a lamp, and I know which of us did the job. Don't thank me. Thank the armour.
  if party saffi
    saffi: She asked what her name was. Did anyone else... no. Never mind. It is only that I should have liked to be able to tell her.
  quest gul_q_light 20

[npc gul_okoro]
name = Tamsin Okoro
sprite = char.smith
face = face.folk.smith.4
script:
  if psb_ship == 3
    gul_okoro: How's my boat? Don't say "fine". Nobody who says "fine" has looked in the bilge. Go and look in the bilge and come back and say something specific.
    if plume_tides
      gul_okoro: They tell me she was alongside when the Admiral's flagship burned, and came out of it with a singed rail and no worse. I built that rail. Well. I mended it. Same thing, in this yard.
    end
  if has psb_salvage_deed and !has_ship
    gul_okoro: What's that? A deed. The Marginal Gains. Oh, the MOOT has given you the Marginal Gains, has it? How generous of the Moot. Did the Moot mention the keel?
    gul_okoro: She's sound in the ribs and stove in at the forefoot, the mast's sprung, and every scrap of her standing rigging went to the Rock. I can do timber. I've a yard full of timber. What I've not got is cordage. There's not forty fathom of honest rope between here and Sable since the pilots stopped sailing.
    if has isl_hags_net
      * {wren} puts the hag's net on the bench. Okoro looks at it for some time. She picks up an end, bites it, and looks at it again.
      gul_okoro: ...That's hair. Some of that is hair. I'm not asking. That is the strongest laid line I have had in my hands in forty years and I am NOT asking.
      gul_okoro: Right. Out of my yard, the lot of you. Come back when you hear the hammering stop. Prentice! PRENTICE! Get the pitch on!
      take psb_salvage_deed
      take isl_hags_net
      time 720
      fx dark
      * It takes the rest of the day, all of the night, and the part of the morning that Okoro spends walking round the hull finding fault. Then she runs out of fault, and stands there, and that is how Gullsworth knows the boat is done.
      fx light
      gul_okoro: There. Marginal Gains. She'll never be pretty and she'll never be fast, but she'll come home, which is more than her last master asked of her.
      gul_okoro: Don't hit the Rock. It's lit now. You've no excuse.
      set psb_ship 3
      xp 600
      if party brakka
        brakka: Pegged, not nailed. Scarfed joints. Grain all one way. I take back what I said about planks. This woman swore an oath to that keel and KEPT it.
        gul_okoro: Who's the short one? I like the short one.
      run psb_got_ship
    else
      gul_okoro: Find me rope. Real rope, long laid, strong enough to hang a mast on. I don't care where. I'd take it off the devil's washing line.
  elif has_ship
    gul_okoro: You've a hull, I see, and somebody else's work it is. Clinker. Hm. Sable-built. She'll do. If she opens a seam, you know where the yard is, and I'll know not to say I told you.
  elif q.gul_q_light >= 10
    gul_okoro: You're the one going up the Rock. Good. That's Harrow's light and Harrow's a fool, but he's our fool, and I launched the boat that took him out there.
    gul_okoro: That hulk on my slip is the Marginal Gains. She's the Moot's, by salvage. If they give her to you, bring me the paper and something to rig her with, and we'll see.
  else
    gul_okoro: Okoro and No Sons. I had the sign painted to save people asking. You want a boat built, it's a year. You want one mended, it's a week and an argument. You want directions, it's free: the sea's that way.

# ------------------------------------------------------------------ Corsair's Rest and the gate

[script isl_rest_enter]
script:
  run isl_sync
  if !isl_rest_seen
    * Corsair's Rest. A palisade, a strand of hauled-up boats, and a town that looks as if it was thrown ashore in a gale and decided to stay. Nobody's flag flies over it. Several people's washing does.
    if party nib
      nib: Home of the free! Nib owes money to four people here and is owed by one, who is dead. Hats down, big folk.
    if party corwin
      corwin: Every man in sight is armed and not one of them is standing guard. That's not peace. That's a truce between people who are busy.
    set isl_rest_seen
    if q.mq05 >= 40 and q.mq05 < 50
      * The Wrecker's Teeth lie at the south end of the island: out by the south gate and down the cliff road.

[script isl_teeth_enter]
script:
  run isl_sync
  if !isl_teeth_seen
    * The Wrecker's Teeth. The fortress is made of ships: hulls set on end for towers, a galleon's stern for a gatehouse with the windows still in it, figureheads staring out of the walls like the saved.
    if party brakka
      brakka: They've built a keep out of WRECKS. No plan. No plumb-line. ...It's standing, though. It is definitely standing. I am going to be sick or impressed.
    set isl_teeth_seen

[npc isl_gate_boatswain]
name = Boatswain Quarrel
sprite = char.pirate
face = face.folk.pirate.1
script:
  if has isl_merrow_verse
    isl_gate_boatswain: Back again. And walking different. You've been under the water and come up with something in your head. Go on, then. League custom. Let the gate hear it.
    * {wren} opens their mouth without the least idea what will come out. What comes out is the verse: four lines, in no language, that sound the way deep water looks.
    * Somewhere in the gatehouse a ship's bell answers by itself. The boatswain takes off his hat.
    isl_gate_boatswain: That's it. That's the true one. My gran sang that when the boats were late. I've not heard the low part since I was a boy. Thought I'd made it up.
    isl_gate_boatswain: Sung in, and witnessed. Captain, the Teeth are open to you. Straight on and up. The lads inside will try to kill you; don't take it personal, it's how she keeps the stairs clear of time-wasters.
    set isl_sung_in
    rep flag 5
    if party nib
      nib: The lamp-person can SING. Badly! But truly. Nib is a professional and Nib says: truly beats well, two nights in three.
    if q.mq05 >= 40 and q.mq05 < 70
      quest mq05 70
  else
    isl_gate_boatswain: Hold there. Name's on the Roll? Aye, I had word. Then you're a captain, and welcome to the island, and you'll not pass this gate.
    isl_gate_boatswain: League custom, oldest we've got. The Flag won her luck from the Merrow, three hundred years back. So no new captain comes before the Admiral till the sea's vouched for them. You bring a verse of the Tide-Song, got honest from the Merrow's own mouths, and you sing it at this gate. That's being "sung in".
    choice
      "Where do I learn it?"
        isl_gate_boatswain: Merrowdeep. A hole in an islet, east of Lantern Rock, north of here; you'll see the gulls standing off it. Row in on the flood. Don't write anything down while you're there. They take it hard.
      "Can't you just teach me the song?"
        isl_gate_boatswain: I could teach you a song. The gate'd know. Don't ask me how a gate knows; it's the stern of the Merry Widow and she always was a judge of character.
      "And if I walk through you?"
        isl_gate_boatswain: Then you'll have beaten a boatswain, and you'll climb the Teeth, and the Admiral will ask who sang you in, and you'll say nobody. She'll not play with a cheat. She'll just shoot you. It's quicker, the other way.
    if q.mq05 >= 40 and q.mq05 < 50
      quest mq05 50

[npc isl_stair_guard]
name = Stair-Warden
sprite = char.pirate
face = face.folk.pirate.2
script:
  isl_stair_guard: Admiral's stair. Goes straight up to the court, no fighting, very restful. It's for people the Admiral's met. Has she met you? Then it's the front way, through the yard, same as everyone. Don't look at me like that. I didn't build the place. Nobody built the place.

# ------------------------------------------------------------------ Merrowdeep

[script isl_merrow_enter]
script:
  run isl_sync
  if !isl_merrow_seen
    * The boat grounds on a shelf of rock inside the islet. It is not dark. The water is lit from underneath, blue-green, and the light moves on the roof like handwriting that never settles into words.
    * And there is sound. Not from any one place. The whole cave is humming a chord, softly, the way a house hums when everyone in it is at home.
    if party elowen
      elowen: They are singing the walls. Do you hear? Each passage has a note. They do not need to remember the way; the way reminds them.
    if party saffi
      saffi: No inscriptions. No signs. Not one written word anywhere. I keep looking for something to read and my eyes have nothing to hold. It is like missing a stair.
    if party nib
      nib: Shoes off, voices down, and nobody take out a pencil. Nib did once. They did not shout. They just all stopped humming at the same time. Nib still dreams about it.
    set isl_merrow_seen

[npc isl_tide_singer]
name = Oonai, the Tide-Singer
sprite = char.merrow
face = face.folk.merrow.5
script:
  if has isl_low_voice
    * {wren} holds out the whelk shell. The Tide-Singer does not take it. She bends, and puts her ear to it, and her eyes close.
    isl_tide_singer: Oh. There you are. There you are, old stone. We have been singing round the hole of you for a year, and every song came out a question.
    * She tips the shell into the pool before the altar-rock. Nothing pours out that the eye can see. But the hum of the cave drops, like a foot finding the bottom stair in the dark, and is suddenly whole.
    fx shake
    * The choir sings. The bass, who has not opened his mouth in a year, opens it. It is not loud. It goes through the rock and through the water and through the long bones of everyone present, and for as long as it lasts {wren} knows exactly how deep the sea is.
    isl_tide_singer: You asked for a verse, dry-foot. We do not give them. A verse is not a fish. But you carried the low note up out of the dark, and it has been in your hands, and some of it has stayed. Listen. No. Do not listen. Only stand there.
    take isl_low_voice
    give isl_merrow_verse
    * When it is over {wren} has four lines that are not in any language. They cannot be forgotten. {wren} has tried, a little, just to see.
    isl_tide_singer: That is the verse of the homecoming. Sing it at their wooden gate. Sing it when you are lost. Do not ever write it. Written, it would be a drawing of a bird.
    xp 1000
    rep flag 3
    if party elowen
      elowen: My people write our lives on our skin so that we cannot lie about them. Yours keep theirs in the air between you. I do not know which of us is braver. I think it is not us.
    if party nib
      nib: Nib has the tune already. Nib will not sell it. ...Nib will not sell it CHEAP.
    if q.mq05 >= 40 and q.mq05 < 60
      quest mq05 60
  elif has isl_merrow_verse or isl_sung_in
    isl_tide_singer: You are still humming it. Good. It will wear a place for itself, like water in a stone. When you are old it will be the last thing you know.
    if plume_tides
      isl_tide_singer: The feather is with you. We heard it go by in the water, the night of the fire. It sounded glad. It sounded like something that has been a prize for three hundred years and is going to be a pen again.
      isl_tide_singer: We do not want it back. Say that to whoever asks. We gave it once to the game, and the game was a cheat, and still: it was ours to lose.
  elif isl_verse_asked
    isl_tide_singer: The low note, dry-foot. It is under us, in the Undersong, in the throat of a thing that used to be one of ours. The way down is past the far pools. We will keep the chord here as well as we can. It limps.
    if isl_siren_dead
      isl_tide_singer: The under-caves have gone quiet, and yet you come with empty hands. The shell, dry-foot. A whelk, heavy as grief. Look where she fell.
  else
    isl_tide_singer: Lamp-hand. Dry-foot. Walker-on-the-top. You come with a knife that has no song and a name I cannot hear. Sit where it is wet. Say what you want; say it plainly, we have no patience for the shapes you make with ink.
    choice
      "A verse of the Tide-Song, to open the pirates' gate."
        isl_tide_singer: So. Another captain for the feather-thieves' roll. They send them every few years. We sing them a verse, and they go away and are drowned or become rich, and neither is our business.
      "The Plume of Tides was yours. I mean to see it used rightly."
        isl_tide_singer: Was ours. Yes. A grandmother of mine put it on a rock for three thrown bones with dots on them. She did not know what a wager was. She thought the dry man was teaching her a dance.
      "First: what is that sound? The whole cave."
        isl_tide_singer: That is us. That is the chord of this place; every Merrow born here is a note in it, and when one dies the chord closes over, slowly, like water. You are hearing who is home.
    isl_tide_singer: I would give you a verse. I cannot. Listen to the chord. Listen underneath.
    * {wren} listens. It takes a while to hear what is missing, because it is the lowest thing: the note that should be under all the others, holding them up. It is not there. The whole harmony stands on nothing, like a house whose cellar has been stolen.
    isl_tide_singer: A year ago one of our choir went down into the Undersong to sing alone. That is not done. She came back hollow, with a mouth that takes. She swallowed the Low Voice out of our bass where he stood, and went down again with it. We call her the Hollow Siren now. We do not say what we used to call her. It would only be a hole in the song.
    isl_tide_singer: A tide-song without its low note is a lie. We will not sing you a lie; you would drown of it. Bring the Low Voice up, lamp-hand. Then there will be a verse, and it will be true.
    if party corwin
      corwin: There's always a cellar. Every time. I've stopped being surprised and started bringing a spare lamp.
    set isl_verse_asked
    if q.mq05 >= 40 and q.mq05 < 55
      quest mq05 55

[npc isl_hollow_siren]
name = The Hollow Siren
sprite = char.merrow
face = face.folk.merrow.4
script:
  * The bottom of the Undersong is a flooded hall where the water stands very still. In the middle of it, waist-deep, a Merrow woman is singing. No sound comes out. Instead, sound goes IN: the drip of the roof, the party's footsteps, {wren}'s own breath, all pulled thin toward her open mouth like smoke toward a door.
  * She turns. Where the others of her kind have a chord about them, a place in the hum, she has a silence the exact shape of a person.
  if party elowen
    elowen: She has been forgotten out of her own song. I know that look. I see the beginning of it on my wrist every morning.
  if party nib
    nib: Do not sing. Nobody sing. Nib has a tune in his head RIGHT NOW and is biting it.
  * Her lips shape a word. It might be "listen". It might be "mine". The low note, a year swallowed, rolls out of her like a tide coming in under a door.
  battle siren tide_elemental siren tide_elemental noflee
  set isl_siren_dead
  * The silence goes out of her last. For a moment, before the water closes, she has a note again: thin, high, a girl's. Then that is home too, somewhere above, in the chord.
  * On the hall floor lies a whelk shell the size of a loaf. It is far too heavy. Held to the ear it does not sound like the sea. It sounds like the bottom of it.
  give isl_low_voice
  xp 1400

# ------------------------------------------------------------------ the Wrecker's Teeth

[script isl_teeth_bosun_scene]
script:
  * A long gun-deck, built into the fortress whole, tables down the middle of it. The afternoon watch looks up from its dinner.
  "The Admiral's Bosun": Well, here's a thing. Callers. Walked up the front stair, and only half of them bleeding.
  "The Admiral's Bosun": You know the rule, lads. Anybody gets this far, they get the full welcome, so that when they stand in front of Herself they've earned the carpet. Finish your soup. Then finish them.
  if party nib
    nib: Bosun Hale! It is Nib! Nib who sang at the bosun's wedding!
    "The Admiral's Bosun": You sang at my wedding and left with the spoons. Lads: the frog first.
  battle press_ganger press_ganger corsair_gunner corsair noflee
  * The bosun sits down heavily among the wreck of the dinner and waves a hand at the far stair.
  "The Admiral's Bosun": Go on up. You'll do. Tell her Hale said you'll do. Tell her the soup was cold as well, while you're at it; she'll not listen to me.
  xp 900

[npc isl_teeth_prisoner]
name = Purser Lowe
sprite = char.merchant
face = face.folk.merchant.2
script:
  if isl_lowe_freed
    isl_teeth_prisoner: I'm going. I'm composing myself. A man doesn't run out of a pirate fortress; he strolls, as if he'd been thinking of leaving anyway.
    end
  isl_teeth_prisoner: Don't, don't, I'm a hostage, I'm worth more alive! Oh. You're not crew. You're the wrong shape for crew.
  isl_teeth_prisoner: Lowe. Purser of the Qasrethi packet Diligence, taken in the spring. The Admiral's holding me to ransom and the Calligarchy keeps sending back the letter with the spelling corrected.
  choice
    "The door's open. The stairs behind us are clear."
      isl_teeth_prisoner: Clear? You CLEARED them? Aumra's eye. Then I'm for the yard, and a boat, and a very long letter to head office.
      isl_teeth_prisoner: Take this. I palmed it off the paymaster's table. It's all I have and I'd sooner you had it than them.
      give gemstone 2
      set isl_lowe_freed
      rep calligarchy 3
    "What does the Admiral want for you?"
      isl_teeth_prisoner: Four thousand, and an apology from the Calligarch for a remark made about her hat in 1195. It's the apology that's holding things up.
      isl_teeth_prisoner: She's not cruel. I'll say that. I'm fed. She comes down on Thursdays and beats me at draughts and tells me I'm improving. I'm not improving.
    "Stay put. It's safer here than on those stairs."
      isl_teeth_prisoner: That's what I've been telling myself since April. It's a comfort to hear it from someone who's seen the stairs.

[npc isl_teeth_doorman]
name = The Admiral's Chamberlain
sprite = char.sailor
face = face.folk.sailor.0
script:
  isl_teeth_doorman: Stop. Wipe your feet. That's a Zahirati carpet through there and it was very difficult to steal.
  isl_teeth_doorman: Name? ...It's on the Roll. Sung in? ...The gate says so. Bosun Hale? ...Says you'll do. Well. That's everything. I've never had everything before. Usually one sends them back down for something.
  if party saffi
    saffi: That carpet is from the Scribes' Loggia in Zahirat. I used to sit on it for lessons. There is an ink stain near the left corner and it is mine.
    isl_teeth_doorman: Then you'll know to wipe your feet, miss.
  isl_teeth_doorman: Through the hatch and up. She's in a good mood. I tell you that as a warning.

[npc isl_vance]
name = Admiral Marisol Vance
sprite = char.marisol
face = face.marisol
script:
  set isl_court_seen
  if isl_vance_done
    if isl_vance_fair
      isl_vance: Captain Lamplighter! Sit, drink, put your boots on the Calligarch's carpet. I've no flagship, no feather, and no debts, and I've not slept so well since I was nine.
      isl_vance: When your white-masked friends come for the last of the world, send word to the Teeth. The Blotted Flag doesn't fight for causes. But I find I'd fight for a creditor who played me straight. There's so few of you.
    else
      isl_vance: Captain. You've your feather. I've a burnt ship and a clear memory of a frog under my table. We're quits, you and I. Quits isn't friends.
      isl_vance: Fair winds. I mean that precisely as far as it goes.
    end
  if q.mq05 == 90
    isl_vance: What are you doing up HERE? That's my ship on fire, that's your feather on the front of it, and that's a man in a jester's suit dancing on my foredeck. I'm for the guns. You're for him. GO.
    warp isl_deck A
    end
  if q.mq05 < 20
    isl_vance: A new captain, sung in and everything, standing on my carpet with no idea what they want. Refreshing. Have a drink. Come back when you want something from me; that's when I'm at my best.
    end
  if !isl_vance_met
    * The Admiral's court is the great cabin of a first-rate, lifted whole to the top of the Teeth. She sits with her boots on a chart table: a great hat, a small glass, and the pleasant, attentive face of a cat watching a bird decide something.
    isl_vance: So you're the lamplighter. Sung in true, Quarrel tells me, low note and all, which no captain's managed in my time. Up my stairs through my afternoon watch. And travelling with... is that Nib? Under the hat? Hello, Nib. You owe me a compass.
    if party nib
      nib: Nib has no memory of a compass. Nib has a clear memory of NO compass.
      isl_vance: It points south-south-west and has my mother's name on it. Keep it. You'll need to know which way to run.
    isl_vance: And you want the Plume of Tides. Don't look surprised; nobody climbs the Teeth for my company, more's the pity. It's on the bow of the Unpaid Debt, down in the roads, where it's sat since my grandmother nailed it there. Three hundred years of Vance luck in one grey feather.
    choice
      "The world is being unwritten. That feather is one of five that can stop it."
        isl_vance: I know. I've lost four ships this year to patches of sea that aren't there any more. White water. No wreckage. Crews I can't put a face to, and I know every face in my fleet. I'm cheerful, Captain. I'm not stupid.
      "Name your price."
        isl_vance: There you go, spoiling it. If I wanted money I'd have gone into banking, like a decent thief.
      "You won't use it. I will."
        isl_vance: True. Rude, but true. It hangs there and brings me luck and I've never once asked what else it's for.
    isl_vance: Here's my trouble. A Vance won that feather at play. If I hand it over for the asking, I'm the Vance who was talked out of the family luck by a lamplighter with nice manners, and I'll not be Admiral by the next tide. The league would follow me to hell. It won't follow me to a GIFT.
    isl_vance: But lose it at play, the way it was won? That they'd understand. That they'd sing about. So. My game, three rounds: blades, then wits, then nerve. Take all three and the Plume's yours, before the whole court, fair as dice ever are.
    isl_vance: There's another way, and I'd be obliged if you didn't take it, so naturally I'm telling you. I owe a debt to Nix. Not money. Ask Aunt Sixes at the shrine in the Rest; she's been waiting twenty years for someone to ask. Settle that for me, and I'd have no luck left to lose.
    set isl_vance_met
    if q.mq05 >= 20 and q.mq05 < 80
      quest mq05 80
    if q.isl_q_debt == 0
      set isl_debt_hinted
  else
    if isl_r1 and isl_r2
      isl_vance: Two rounds to you, Captain. Only nerve left. I've been looking forward to it; it's the one I never lose.
    elif isl_r1
      isl_vance: One round to you: blades. I've a bruise the shape of your boot-heel and I'm thinking of having it framed. Wits next.
    else
      isl_vance: Back, and standing up straight. Good. Blades first. I'll try not to enjoy it too visibly.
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
      isl_vance: Black Tam won it with loaded dice from people who'd never seen a die. Every Vance since has known that, and hung it on the bow anyway, and called it luck. I think that's why it works. Nix loves a thing got crooked and kept faithfully.
      isl_vance: I'll tell you what it does, since you'll have it soon or be dead. It turns tides. Not far, not for long. Enough to float a ship off a bar or put one on. Imagine what it would do in a hand that knew how to write with it.
    "Not yet."
      isl_vance: Take your time. I've nowhere to be. I've a fortress, a fleet and a hat; the day can come to me.

[script isl_vance_blades]
script:
  isl_vance: Clear the carpet. NOT with your boots, Dobbin, roll it. Thank you.
  isl_vance: Rapier and pistol against whatever you've brought. First blood's for children; we go till one of us can't. All of yours against one of me, Captain. I do like to feel wanted.
  if party corwin
    corwin: Four on one. It's not a duel, it's an ambush with an invitation.
    isl_vance: Sweet old knight. If it troubles your honour, you may fight me badly.
  battle admiral_vance noflee nolose
  if won
    * The Admiral sits down on the rolled carpet with her hat over one eye and her rapier across the room, and begins, unhurriedly, to reload a pistol she no longer needs.
    isl_vance: Oh, well done. Oh, VERY well done. Hale said you'd do. Hale's never right. I shall have to promote him and he'll hate it.
    isl_vance: That's blades. Get your breath; you'll want it for thinking with.
    set isl_r1
    xp 1500
    if party brakka
      brakka: She fought four of us in a HAT. I want to be angry and I want the hat.
  else
    * The court's surgeon is efficient and smells of rum. The Admiral leans on the chart table, not even breathing hard, and looks, if anything, sorry.
    isl_vance: No shame in it. I've been doing this since I could stand, and standing came early. Mend, and come at me again. The Plume's not going anywhere and nor, tediously, am I.
    heal

[script isl_vance_wits]
script:
  isl_vance: Wits. Three riddles; I'll have two of the three or you start again from the first. No conferring with the frog. He knows them all. He was here when I made them up.
  set isl_rw 0
  isl_vance: The first. "No hand wrote me and every pilot reads me. Twice a day I am rubbed out, and nobody has ever wept for it. What am I?"
  choice
    "A ship's log."
      isl_vance: A hand writes that. Usually a drunk one. No.
    "The tide-mark on the shore."
      isl_vance: The tide-line. Written by the sea, erased by the sea, and not one mourner. I think of that, lately, when the white patches come. That the sea's been at it forever and never did us harm by it.
      add isl_rw 1
    "The wind."
      isl_vance: Nobody reads the wind, Captain. They only say they did, afterwards. No.
  isl_vance: The second. "I've a neck and no head. I carry a letter and can't read it. I cross every sea there is and never leave the water."
  choice
    "A bottle."
      isl_vance: A bottle with a message in it. I threw one from the Daughter when I was fourteen. Never did hear back.
      add isl_rw 1
    "A gull."
      isl_vance: A gull's got a head. Small, and full of malice, but a head. No.
    "A cabin boy."
      isl_vance: Ha! Dobbin, cover your ears. No. Though I'll use that.
  isl_vance: The third, and I made it this morning when Quarrel sent up word of who'd been sung in. "Kings have theirs carved. Pirates have theirs painted out. The drowned have theirs sung. And one person at this table, I'm told, was never given one at all."
  choice
    "A grave."
      isl_vance: Close enough to shiver at. No.
    "A flag."
      isl_vance: Mine's painted out; that's why you'd say it. But no.
    "A name."
      isl_vance: A name. They say the masks can't strike yours because it was never set down. Is it true?
      choice
        "It's true. I'm trying to work out whether it's a gift."
          isl_vance: It's a hand of cards, Captain. It's neither till you play it.
        "I light lamps. The rest is other people's theories."
          isl_vance: Modest. I can't abide it, but on you it sits all right.
        "True. It's why I'll still be standing when this is over."
          isl_vance: Now THAT is how a captain answers. Write that one down. Ah. No. Don't.
      add isl_rw 1
  if isl_rw >= 2
    isl_vance: That's wits to you. I'm two down in my own game on my own carpet. I can hear the court doing sums behind me.
    set isl_r2
    xp 800
    if party saffi
      saffi: For the record, I had all three before she finished the first clause. I merely respected the rules. It was agony.
  else
    isl_vance: Not enough of them. Go and look at the sea for a bit. It helps; it's where I got them. Then we'll go again from the top.

[script isl_vance_nerve]
script:
  isl_vance: Nerve. Dobbin: the keg.
  * The cabin boy rolls a powder keg to the middle of the floor, stands it on end, and sets a chair either side of it. The court, which has seen this before, moves back to the walls with its drinks.
  isl_vance: Best corned powder, forty pound. Slow-match. You sit there. I sit here. I light it. First of us to leave the chair loses the round. If neither of us leaves, well. The Teeth have needed a skylight.
  if party corwin
    corwin: Lamplighter. I have followed you into a barrow, a keep and the sea. I am asking, for the first time, whether you have thought about this.
  if party saffi
    saffi: Three things. One: that is a real fuse. Two: I can see the grains. Three: there is no three, I am too frightened to have a third thing.
  if party elowen
    elowen: I will stand beside your chair. Do not argue. If you burn quickly, I would rather not be left to envy it from a distance.
  * She lights it with her cigarillo. The match hisses. It is about the length of a forearm.
  choice
    "(Sit still.)"
      * {wren} sits. The Admiral smiles across the keg as across a dinner table. The match is the length of a hand.
    "(Stand up.)"
      run isl_vance_nerve_lost
      end
    "(Let Nib get at the fuse.)" if party nib
      run isl_vance_nerve_cheat
      end
  isl_vance: Most go about now. There's no disgrace. I'll think the better of your sense.
  choice
    "(Sit still.)"
      * The match is the length of a finger. It is remarkable how loud a small fire is. Someone at the back of the court has begun, very quietly, to pray to Nix, which is not a thing one does for comfort.
    "(Stand up.)"
      run isl_vance_nerve_lost
      end
  isl_vance: You've a lamplighter's eyes. You're watching the flame, not me. What do you see?
  choice
    "A wick. I know how long a wick has. (Sit still.)"
      * It has this long: the spark reaches the bung, and gutters, and goes out against a plug of wet clay.
    "My father, holding a lane. (Sit still.)"
      * The spark reaches the bung. {wren} does not move. It gutters, and goes out against a plug of wet clay.
    "(Stand up.)"
      run isl_vance_nerve_lost
      end
  * Nobody breathes. Then the Admiral leans forward and raps the keg with her knuckles. It sounds like a keg of sand, because it is one.
  isl_vance: Sand. It's been sand since my mother's day. The powder's a pinch under the bung for the smell. The round isn't about the keg, Captain. It's about whether you'd sit there not KNOWING.
  isl_vance: Three rounds. Blades, wits, nerve. Before the whole court. I've been beaten at my own game on my own carpet, and I find I don't mind it nearly as much as I always supposed.
  set isl_r3
  set isl_vance_fair
  xp 1000
  rep flag 15
  run isl_plume_scene

[script isl_vance_nerve_lost]
script:
  * {wren} is out of the chair. The Admiral reaches over, without hurry, and pinches the match out between finger and thumb.
  isl_vance: There. No shame; I told you. It's the round I never lose. Have a drink, look at the sea, and sit down again when your knees have forgiven you.

[script isl_vance_nerve_cheat]
script:
  * Something small goes under the table. The match hisses on for a moment, then stops, a full hand short of the keg, with a faint smell of pond.
  * The Admiral looks at the dead fuse. She looks at {wren}. She does not look under the table; she does not need to.
  isl_vance: Hm.
  isl_vance: I'll call that the round. I'm a pirate, I can hardly stand on the point. The Plume was won crooked once; I suppose there's a symmetry.
  isl_vance: But I'd wanted, just the once, to lose it straight. Never mind. Come along, Captain. You've got what you came for.
  if party nib
    nib: Nib was only tidying. A loose fuse is a hazard. ...Nib did a wrong thing, did Nib? The Admiral has the face on.
  set isl_r3
  xp 400
  run isl_plume_scene

[script isl_vance_debt]
script:
  * {wren} sets the little green bell on the chart table. It makes no sound. The Admiral's boots come off the table.
  isl_vance: Where.
  choice
    "Under Merrowdeep. Her ribs are in the cave roof."
      isl_vance: Upside down in the dark. Yes. That'd be her. She never did anything the ordinary way.
    "Aunt Sixes told me what you staked."
      isl_vance: "Whatever I love best on the day I win." I was nineteen. I thought it'd be a man, and that I'd be glad to be rid of him by then.
    "You scratched your initials inside it."
      isl_vance: With a sail-needle. I was nine. I'd been aboard a week and I wanted it to be mine so badly my teeth hurt.
  isl_vance: The Blot's Daughter. A twelve-ton cutter with a patched main. My first command, and the day they made me Admiral she went down off the Maw with nobody aboard, in a flat calm. Nix collecting. Only he couldn't keep her, could he? I never GAVE her. A god can take what he likes; it's not paid till it's handed over.
  isl_vance: Twenty years my luck's been going sour by inches. Four ships this year. And I hung on to a feather and told myself it would hold.
  * She picks up the bell. She rings it, once. It has a small, bright, ordinary voice, and half the court takes its hat off without knowing why.
  * Then she opens the stern window and throws it, overarm, as far as she can. It is a long way down to the water. Nobody hears it land.
  isl_vance: There. Paid. Handed over. Take it, you old blot, and choke.
  isl_vance: Well, Captain. I've no luck left to lose and I'm damned if I'll hang a feather on my bow to remember where it went. A woman who's just settled with a god doesn't haggle with a lamplighter. The Plume's yours. Come and see me take it down.
  take isl_daughters_bell
  set isl_vance_fair
  set isl_debt_paid
  rep flag 20
  xp 2000
  quest isl_q_debt 100
  run isl_plume_scene

[script isl_plume_scene]
script:
  * The Admiral is halfway to the door, calling for her boat, when the window behind her turns orange.
  fx flash
  * Down in the roads, a ship is burning. Then two. The fire goes from mast to mast along the anchored fleet without seeming to cross the water between, as if someone were touching a taper to a row of candles.
  isl_court_mate: Fire-ships! Fire in the roads! Admiral, the Debt's alight, she's alight at the bow...
  * And on the foredeck of the flagship, small and sharp against the flames, a figure in black and white is turning cartwheels.
  if party nib
    nib: ...Oh. He has come himself. He never comes himself. He must be so bored.
  isl_vance: That's my SHIP. That is three hundred years of my family's luck and some motley bastard is doing handsprings on it.
  isl_vance: Captain! That feather's yours, by play or by payment, the court saw it. So that's YOUR property he's dancing on. I'll see to the fleet. The Admiral's stair, the red boat. Move!
  quest mq05 90
  warp isl_deck A

[npc isl_dele_deck]
name = Mister Dele
sprite = char.dele
face = face.dele
script:
  * The foredeck of the Unpaid Debt. Everything aft is fire. At the bow, under the bowsprit, the figurehead leans out over the water: a woman with a blotted face, and at her throat, on a tarred cord, one long grey feather that the firelight does not seem able to colour.
  * Mister Dele is sitting on the rail beside it, legs swinging, marking something in the air with a quill as long as a boat-hook.
  isl_dele_deck: Caret. Insert lamplighter here. And there you are! I do love it when the copy does as it's told.
  isl_dele_deck: I should say, I'm not here for you. Query: am I here for the feather? Marginally. His lordship does want the set. No. I came all this way, in a BOAT, for a frog.
  if party nib
    * Nib has come out from behind {wren}'s legs. He is shaking so that his waistcoat rattles. He does not go back.
    nib: Nib is here, scratchy man.
    isl_dele_deck: Stet! There's my little erratum. Do you know how long I've been turning out pockets? You took something of mine, frog.
    nib: You took something of Nib's first.
    isl_dele_deck: Did I? Run on, run on, I take so many things. Give me a clue.
    nib: Nib remembers a place with forty lily-houses and a bell.
    * The quill stops moving. Mister Dele tilts his masked head, like a man who has heard a tune he half knows.
    isl_dele_deck: Forty houses... and a bell. Oh! OH. The frog village! In the fen, by the crooked heron-post! I remember it PERFECTLY. I must be the only one who does.
    isl_dele_deck: Somebody bet me I couldn't do a whole village between the kettle going on and the kettle boiling. Houses, frogs, washing, bell. I did it with a minute to spare. Do you know, I can't for the life of me think who the bet was with? I expect I deleted him too. Sic.
    choice
      "A wager. You erased forty houses for a wager."
        isl_dele_deck: For the FUN of a wager. The stake was sixpence. Be accurate; I'm a proofreader.
      "Nib. Get behind me."
        nib: No. Thank you, lamp-person. Not this time.
      "You're going to regret remembering that."
        isl_dele_deck: Oh, I never regret. Regret is just a correction one was too slow to make.
    nib: Nobody else does. Nobody remembers. So Nib made it a song, and the song is very silly, so that people will sing it. That is how Nib carries forty houses.
    isl_dele_deck: A SONG. You've been smuggling a deleted village round the world in a comic song. That's... frog, that's rather good. That's nearly a pity.
    nib: I had a mother. I'm almost sure.
    * It is the first time anyone in the company has heard him say it that way. He has taken out a knife no longer than a fishbone. He is holding it wrong, like someone who has only ever used knives for locks.
    if party corwin
      corwin: Hold it lower, frog. Thumb along the flat. ...There. Now stand on my left. Nobody gets past my left.
    if party elowen
      elowen: Nib. I will remember your forty houses for five hundred years. I am saying so in front of him, so that he knows it did not work.
    if party brakka
      brakka: Forty houses. Right. RIGHT. I'm carving it. Every door. I don't care if it takes a mountain. And I'm going to start by carving HIM.
    if party saffi
      saffi: One thing. Only one. I am going to set fire to you, and for once I am not going to explain how.
  else
    isl_dele_deck: Where IS he? I was told he travelled with you. A small wet erratum in a waistcoat. He took something out of my pocket, and before that I took something out of the world that he was rather attached to. Forty houses and a bell, in the fen. For a wager. Sixpence!
    * Somewhere behind the company, from the boat, a small voice says: "Nib remembers a place with forty lily-houses and a bell." Mister Dele claps his hands.
    isl_dele_deck: There he is! Transpose frog and lamplighter. I'll do you first, then, and him for afters.
  isl_dele_deck: New paragraph. I've a deck, a fire, an audience and a deadline. Let's see what stands. Stet... stet... no.
  * He draws the quill across the air between them, and for an instant the smoke, the rail, the very heat of the fire has a white line through it.
  isl_dele_deck: Dele.
  battle dele_2 noflee
  fx flash
  * The great quill breaks. Mister Dele looks at the two halves of it with real, childlike dismay, and then at the company, and for the first time since Hollowmere he is not laughing.
  isl_dele_deck: ...Stet. Stet, stet, STET. Let it stand. For now. For this edition.
  isl_dele_deck: I'll see you in the third proof, frog. I always catch them by the third.
  * He steps backward off the rail. There is no splash. There is a white seam in the smoke where he was, closing like a book.
  if party nib
    * Nib stands looking at the place for a while. Then he puts the little knife away, carefully, in the pocket where he keeps things that are his.
    nib: He remembered it. The scratchy man. He remembered the heron-post. Nib did not know anybody else knew about the heron-post.
    nib: Nib hates that it was him. But it is two, now, that remember. And the song. So that is three.
    choice
      "Four. Tell me about the bell."
        nib: It was cracked. It went "tunk". Every evening: tunk, tunk, tunk. The whole village was ashamed of it. Nib would give his legs to hear it.
      "Sing it. The silly song. I'll learn it."
        nib: Here? The boat is on fire, lamp-person. ...Later. Nib will teach it later. The lamp-person will hate the chorus. Everyone does. That is how it gets in.
      "You stood your ground."
        nib: Nib's legs forgot to jump. It will not happen again. Nib has spoken to them.
  * A longboat grinds alongside. Admiral Marisol Vance comes over the rail with her hat on fire, puts it out against the mast without looking, and walks to the bow of her burning flagship.
  isl_vance: Three hundred years.
  * She cuts the cord with her own rapier. The Plume of Tides comes away from the figurehead's throat, and the whole ship settles a hand's breadth in the water, like someone letting out a breath.
  if isl_vance_fair
    isl_vance: By play or by payment, and before witnesses. It's yours, Captain. Fairly got, which is more than any Vance could ever say of it. Go and write something with it. And when the last fight comes, look to seaward. I'll bring whatever still floats.
  else
    isl_vance: Yours. It was got crooked the first time and crooked the last; perhaps that's just its nature. Take it and go, Captain. The Flag has fires to put out, and I'd as soon do it without a frog under my feet.
  give plume_tides_item
  set plume_tides
  set isl_vance_done
  xp 4000
  * The Plume of Tides is cold and a little damp, and it will not dry. Held to the ear, it sounds like a harbour at night: rope, water, a bell a long way off going tunk.
  if party elowen
    elowen: It smells of rain on leaves. How strange. I had thought it would smell of salt.
  if party saffi
    saffi: The barbs are wet and the shaft is dry. That is not possible. I am going to need a much larger notebook.
  run plume_check
  quest mq05 100
  * Behind you the Unpaid Debt burns down to her name. Ahead, the Admiral's red boat is waiting, and past it the whole dark sea, turning.
  warp isl_teeth_court A
