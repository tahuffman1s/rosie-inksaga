# The Wayfarers' Lodge: the desk every steward keeps, and the bounty board in every hall.

[script gld_desk]
script:
  choice
    "Is there work?"
      if gld_hall == 1
        run gld_work_brf
      elif gld_hall == 2
        run gld_work_hcl
      elif gld_hall == 3
        run gld_work_ilv
      elif gld_hall == 4
        run gld_work_grv
      elif gld_hall == 5
        run gld_work_zah
      elif gld_hall == 6
        run gld_work_psb
      elif gld_hall == 7
        run gld_work_pdw
      else
        run gld_work_lst
    "A bed for the night."
      if gld_hall <= 2
        inn 8
      elif gld_hall <= 5
        inn 20
      elif gld_hall <= 7
        inn 40
      else
        inn 80
    "Show me the stores."
      if gld_hall <= 2
        shop gld_shop_lodge_a
      elif gld_hall <= 5
        shop gld_shop_lodge_b
      elif gld_hall <= 7
        shop gld_shop_lodge_c
      else
        shop gld_shop_lodge_d
    "I want to change the party."
      * Your friends are sitting by the fire. Who comes with you, and who stays here to rest?
      party
    "Nothing just now."

# Joining is the same at every desk: the steward says it in their own way, then this.
[script gld_join_begin]
script:
  quest gld_l01 10
  * The Lodge only takes people who have finished a job. Take one notice from a bounty board in any Lodge hall and get it done.

[script gld_join_finish]
script:
  * The steward takes a blank brass disc from a drawer and asks how you spell your name. Then the steward punches the letters into it with a small hammer.
  give gld_token
  set gld_member
  rep lodge 5
  xp 60
  quest gld_l01 100
  * Your name now hangs on a hook by the door with the others. You are a member of the Wayfarers' Lodge.

[quest gld_l01]
name = A Name on the Board
kind = guild
region = Caldermark
level = 4
stage 10 = The Wayfarers' Lodge takes anyone who has finished one job. Take a notice from the bounty board in any Lodge hall and get it done.
stage 20 = You have finished one bounty. Tell the steward of any Lodge hall and get your token.

# ---------------------------------------------------------------- the board

[script gld_board]
script:
  if q.gld_l01 == 0
    * The bounty board is thick with notices. A card at the top says: MEMBERS ONLY, AND THOSE WHO WANT TO JOIN. ASK AT THE DESK.
    end
  set gld_take 0
  if gld_hall == 1
    run gld_board_brf
  elif gld_hall == 2
    run gld_board_hcl
  elif gld_hall == 3
    run gld_board_ilv
  elif gld_hall == 4
    run gld_board_grv
  elif gld_hall == 5
    run gld_board_zah
  elif gld_hall == 6
    run gld_board_psb
  elif gld_hall == 7
    run gld_board_pdw
  else
    run gld_board_lst

[script gld_take_it]
script:
  choice
    "Take the notice."
      set gld_take 1
      * You unpin the notice and set out.
    "Leave it for someone else."
      set gld_take 0

[script gld_pay]
script:
  scene back
  if !won
    * The job isn't done, so the notice goes back on the board. You can try again later.
    end
  if gld_hall == 1
    gold 30
  elif gld_hall == 2
    gold 60
  elif gld_hall <= 5
    gold 120
  elif gld_hall <= 7
    gold 200
  else
    gold 400
  rep lodge 1
  add gld_bounties 1
  * The job is done. The steward pays you and files the notice.
  if q.gld_l01 == 10
    quest gld_l01 20
  if gld_bounties == 5
    * Someone has left a seed wrapped in paper on the shelf under your hook. The note says: "Five jobs. Well done."
    give seed_life
  elif gld_bounties == 15
    * There is a pair of mended boots under your hook, with a note. "Fifteen jobs. These were Hollis's. He'd want someone to wear them."
    give boots_swift
  elif gld_bounties == 30
    * Under your hook are a seed and a coin with a hole in it. Eight people have signed the note. "Thirty jobs. Go home sometimes."
    give seed_luck
    give lucky_coin
  elif gld_bounties == 50
    * Two seeds are waiting under your hook. The hook itself is new. It is brass, and all the others are iron.
    give seed_might
    give seed_haste

[script gld_board_brf]
script:
  if rand < 25
    * Chalked on a slate: "Three QUILLBOARS in my turnip store. They have eaten nearly everything. 30 gold. Widow Aske, Low Farm."
    run gld_take_it
    if gld_take
      scene visit gld_out_1 A
      scene foes 10,11 quillboar quillboar quillboar
      scene hero 9,8
      battle quillboar quillboar quillboar
      run gld_pay
  elif rand < 33
    * A neat card: "Crows at the fairground are stealing purses. A sprite is teaching them how. I only sell pies and I can't stop them. 30 gold."
    run gld_take_it
    if gld_take
      scene visit gld_out_1 A
      scene foes 10,11 crow_thief crow_thief hedge_sprite
      scene hero 9,8
      battle crow_thief crow_thief hedge_sprite
      run gld_pay
  elif rand < 50
    * On the back of a feed bill: "Two black dogs on the drove road, dripping ink. Nobody owns them. The cattle won't go past. 30 gold from the drovers."
    run gld_take_it
    if gld_take
      scene visit gld_out_1 A
      scene foes 10,11 inkhound inkhound
      scene hero 9,8
      battle inkhound inkhound
      run gld_pay
  else
    * In a child's writing: "There is BLOTS in the school well and Miss Perrin says we can not have lessons. Please do not hurry." Underneath, in a grown-up's: "Please hurry. 30 gold. E. Perrin."
    run gld_take_it
    if gld_take
      scene visit gld_out_1 A
      scene foes 10,11 blot blot blot blot
      scene hero 9,8
      battle blot blot blot blot
      run gld_pay

[script gld_board_hcl]
script:
  if rand < 25
    * With the Carters' Guild seal: "Three robbers at the fourth milestone, one with a bow. They make everyone pay a toll. 60 gold, and we'll buy the beer."
    run gld_take_it
    if gld_take
      scene visit gld_out_2 A
      scene foes 6,6 road_bandit road_bandit bandit_archer
      scene hero 6,10
      battle road_bandit road_bandit bandit_archer
      run gld_pay
  elif rand < 33
    * Written for a shepherd by a scribe: "Pale wolves with writing on them have got in with my lambs. My dog will not go near them. 60 gold."
    run gld_take_it
    if gld_take
      scene visit gld_out_2 A
      scene foes 6,6 margin_wolf margin_wolf margin_wolf
      scene hero 6,10
      battle margin_wolf margin_wolf margin_wolf
      run gld_pay
  elif rand < 50
    * "My scarecrow has walked off and joined some sprites. They come back at night and stand in my field. Please burn it. 60 gold. J. Thrupp, Calder Bottoms."
    run gld_take_it
    if gld_take
      scene visit gld_out_2 A
      scene foes 6,6 scarecrow hedge_sprite hedge_sprite
      scene hero 6,10
      battle scarecrow hedge_sprite hedge_sprite
      run gld_pay
  else
    * On Athenaeum paper: "Two bookwyrm grubs are loose in the bookbinders' street. They have eaten half a dictionary. 60 gold if you stop them before they reach my books."
    run gld_take_it
    if gld_take
      scene visit gld_job_row A
      scene foes 10,6 bookwyrm_larva bookwyrm_larva
      scene hero 7,8
      battle bookwyrm_larva bookwyrm_larva
      run gld_pay

[script gld_board_ilv]
script:
  if rand < 25
    * Pinned up with a thorn: "There are four thornlings under the ninth oak. They are working together and planning something. 120 gold."
    run gld_take_it
    if gld_take
      scene visit gld_out_3 A
      scene foes 8,6 thornling thornling thornling thornling
      scene hero 8,9
      battle thornling thornling thornling thornling
      run gld_pay
  elif rand < 33
    * In Sylvar script, with a translation below: "A briar stag has gone wild and attacks people on the paths. Two squirrels fight beside it. 120 gold. Please make it quick."
    run gld_take_it
    if gld_take
      scene visit gld_out_3 A
      scene foes 8,6 briar_stag hollow_squirrel hollow_squirrel
      scene hero 8,9
      battle briar_stag hollow_squirrel hollow_squirrel
      run gld_pay
  elif rand < 50
    * "Two root serpents are chewing on the ropes that hold up the bridge. Please stop them before it falls. 120 gold. Bridgewright Ennet."
    run gld_take_it
    if gld_take
      scene visit gld_out_3 A
      scene foes 8,6 root_serpent root_serpent
      scene hero 8,9
      battle root_serpent root_serpent
      run gld_pay
  else
    * In shaky writing: "A moss troll sat down on the Mosswater path on Tuesday and won't get up. We asked it nicely. 120 gold from our nine families."
    run gld_take_it
    if gld_take
      scene visit gld_out_3 A
      scene foes 8,6 moss_troll
      scene hero 8,9
      battle moss_troll
      run gld_pay

[script gld_board_grv]
script:
  if rand < 25
    * Carved on a slate tile: "TWO SLAG CRABS IN THE COOLING CHANNEL OF ANVIL 614. THEY ARE LIVING IN MY SLAG. I WANT THEM OUT. 120 GOLD."
    run gld_take_it
    if gld_take
      scene visit gld_out_4 A
      scene foes 7,7 slag_crab slag_crab
      scene hero 7,10
      battle slag_crab slag_crab
      run gld_pay
  elif rand < 33
    * Carved and signed twice: "FOUR KOBOLDS IN THE CANDLE STORE. THEY ARE WEARING LIT CANDLES. THIS IS A FIRE RISK. 120 GOLD."
    run gld_take_it
    if gld_take
      scene visit gld_out_4 A
      scene foes 7,7 mine_kobold mine_kobold mine_kobold mine_kobold
      scene hero 7,10
      battle mine_kobold mine_kobold mine_kobold mine_kobold
      run gld_pay
  elif rand < 50
    * "TWO EMBER BEETLES IN THE COAL, AND A RUST OOZE WITH THEM. 120 GOLD WHEN DONE. RECEIPT REQUIRED."
    run gld_take_it
    if gld_take
      scene visit gld_out_4 A
      scene foes 7,7 ember_beetle ember_beetle rust_ooze
      scene hero 7,10
      battle ember_beetle ember_beetle rust_ooze
      run gld_pay
  else
    * Carved on a mended slab: "ONE DEEP TROLL AT THE SEVENTH SUMP. WE SERVED IT A NOTICE TO LEAVE. IT ATE THE NOTICE. 120 GOLD."
    run gld_take_it
    if gld_take
      scene visit gld_out_4 A
      scene foes 7,7 deep_troll
      scene hero 7,10
      battle deep_troll
      run gld_pay

[script gld_board_zah]
script:
  if rand < 25
    * Three stamped copies: "Two large dune scorpions at the caravanserai well. Travellers cannot get water. Payment: 120 gold."
    run gld_take_it
    if gld_take
      scene visit gld_out_5 A
      scene foes 10,6 dune_scorpion dune_scorpion
      scene hero 8,9
      battle dune_scorpion dune_scorpion
      run gld_pay
  elif rand < 33
    * Three stamped copies: "Three raiders in jackal masks are robbing travellers on the Tamar road. 120 gold from the Caravan-masters' Diwan."
    run gld_take_it
    if gld_take
      scene visit gld_out_5 A
      scene foes 10,6 jackal_raider jackal_raider jackal_raider
      scene hero 8,9
      battle jackal_raider jackal_raider jackal_raider
      run gld_pay
  elif rand < 50
    * Three copies, one of them chewed: "A scroll in the tax office bit a clerk. There are scarabs with it. Please do not talk about this. 120 gold."
    run gld_take_it
    if gld_take
      scene visit gld_out_5 A
      scene foes 10,6 scroll_mimic tomb_scarab tomb_scarab tomb_scarab
      scene hero 8,9
      battle scroll_mimic tomb_scarab tomb_scarab tomb_scarab
      run gld_pay
  else
    * Three copies, with sand in the folds: "A ghost made of sand walks the salt road at noon, with a whirlwind beside it. The drovers will not go there. 120 gold."
    run gld_take_it
    if gld_take
      scene visit gld_out_5 A
      scene foes 10,6 sand_wraith dust_devil
      scene hero 8,9
      battle sand_wraith dust_devil
      run gld_pay

[script gld_board_psb]
script:
  if rand < 25
    * Nailed up, on tarred paper: "The Good Intent sank in '91. Three of her drowned crew have come back and want their pay. 200 gold to whoever deals with them."
    run gld_take_it
    if gld_take
      scene visit gld_out_6 A
      scene foes 8,7 drowned_sailor drowned_sailor drowned_sailor
      scene hero 8,10
      battle drowned_sailor drowned_sailor drowned_sailor
      run gld_pay
  elif rand < 33
    * "Two HARPIES on the fish quay, and leeches in the bait barrel. The harpies shout rude things about my wife. 200 gold. G. Marrable, Fishmonger."
    run gld_take_it
    if gld_take
      scene visit gld_out_6 A
      scene foes 8,7 gull_harpy gull_harpy leech_swarm
      scene hero 8,10
      battle gull_harpy gull_harpy leech_swarm
      run gld_pay
  elif rand < 50
    * In a mother's writing: "A press gang took my son from Rope Walk on Friday to make him a sailor. Please bring him back. 200 gold."
    run gld_take_it
    if gld_take
      scene visit gld_out_6 A
      scene foes 8,7 press_ganger smuggler smuggler
      scene hero 8,10
      battle press_ganger smuggler smuggler
      run gld_pay
  else
    * With the Harbourmoot seal: "A young kraken has moved in under Pier Nine. It makes every boat pay to moor. 200 gold. Do not try to bargain with it."
    run gld_take_it
    if gld_take
      scene visit gld_out_6 A
      scene foes 8,7 krakenling
      scene hero 8,10
      battle krakenling
      run gld_pay

[script gld_board_pdw]
script:
  if rand < 25
    * Written on a lily pad: "Three wisps on the eel road. They lead our eels the wrong way. 200 gold, or the same in eels."
    run gld_take_it
    if gld_take
      scene visit gld_out_7 A
      scene foes 8,6 bog_wisp bog_wisp bog_wisp
      scene hero 7,9
      battle bog_wisp bog_wisp bog_wisp
      run gld_pay
  elif rand < 33
    * On a lily pad: "Two HERONS, tall as a house. One bit Plip's cousin on the leg. He says it is nothing. It is not nothing. 200 gold."
    run gld_take_it
    if gld_take
      scene visit gld_out_7 A
      scene foes 8,6 giant_heron giant_heron
      scene hero 7,9
      battle giant_heron giant_heron
      run gld_pay
  elif rand < 50
    * On a lily pad: "A toad in a helmet has taken the Reedgate. Two of our people are with him. They have turned grey and forgotten their names. Stop the toad. Be gentle with our two. 200 gold."
    run gld_take_it
    if gld_take
      scene visit gld_out_7 A
      scene foes 8,6 toad_knight faded_murkin faded_murkin
      scene hero 7,9
      battle toad_knight faded_murkin faded_murkin
      run gld_pay
  else
    * On a lily pad with a bite out of it: "Something with eyes lives under Third Stilt. It ate part of this notice. 200 gold."
    run gld_take_it
    if gld_take
      scene visit gld_out_7 A
      scene foes 8,6 marsh_lurker leech_swarm
      scene hero 7,9
      battle marsh_lurker leech_swarm
      run gld_pay

[script gld_board_lst]
script:
  if rand < 25
    * There is one notice, in handwriting you know: "Wights at the south fence, and living snow with them. 400 gold, or whatever is in the box. A. Varr."
    run gld_take_it
    if gld_take
      scene visit gld_out_8 A
      scene foes 8,7 rime_wight rime_wight snow_blot snow_blot
      scene hero 8,10
      battle rime_wight rime_wight snow_blot snow_blot
      run gld_pay
  elif rand < 33
    * There is one notice: "Something white is standing by the woodpile. It is hard to see against the snow. 400 gold, or whatever is in the box."
    run gld_take_it
    if gld_take
      scene visit gld_out_8 A
      scene foes 8,7 white_thing
      scene hero 8,10
      battle white_thing
      run gld_pay
  elif rand < 50
    * There is one notice: "Two stalkers are following the last supply sled. They have not attacked yet. They are waiting for us to start forgetting things. 400 gold."
    run gld_take_it
    if gld_take
      scene visit gld_out_8 A
      scene foes 8,7 pale_stalker pale_stalker
      scene hero 8,10
      battle pale_stalker pale_stalker
      run gld_pay
  else
    * There is one notice: "A monk with no face came to the gate. He had a word with him, frozen in a block of ice. We did not open. 400 gold."
    run gld_take_it
    if gld_take
      scene visit gld_out_8 A
      scene foes 8,7 frozen_word hollow_monk
      scene hero 8,10
      battle frozen_word hollow_monk
      run gld_pay

# Work that is done after dark: wait for it.
[script gld_till_dark]
script:
  if hour >= 5 and hour < 21
    time until 21
