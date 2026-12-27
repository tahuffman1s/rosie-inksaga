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
    "A bunk for the night."
      if gld_hall <= 2
        inn 8
      elif gld_hall <= 5
        inn 20
      elif gld_hall <= 7
        inn 40
      else
        inn 80
    "The stores."
      if gld_hall <= 2
        shop gld_shop_lodge_a
      elif gld_hall <= 5
        shop gld_shop_lodge_b
      elif gld_hall <= 7
        shop gld_shop_lodge_c
      else
        shop gld_shop_lodge_d
    "Who walks, who waits."
      * The Lodge keeps a fire for those who sit one out. You look round your company.
      party
    "Nothing just now."

# Joining is the same at every desk: the steward says it in their own way, then this.
[script gld_join_begin]
script:
  quest gld_l01 10
  * The rule of the Lodge: nobody is put on the books for talking. Take one notice off a board, any board, and bring it back done.

[script gld_join_finish]
script:
  * The steward takes a blank brass disc from a drawer, a punch and a small hammer, and asks how you spell it. Six blows.
  give gld_token
  set gld_member
  rep lodge 5
  xp 60
  quest gld_l01 100
  * Your name hangs on a hook by the door with the others. It is an odd thing to see your name on a wall.

[quest gld_l01]
name = A Name on the Board
kind = guild
region = Caldermark
level = 4
stage 10 = The Wayfarers' Lodge takes anyone who has finished one job. Take a notice from the bounty board in any Lodge hall and see it done.
stage 20 = One bounty done. Tell the steward of any Lodge hall and have your token struck.

# ---------------------------------------------------------------- the board

[script gld_board]
script:
  if q.gld_l01 == 0
    * The bounty board: notices four deep, pinned over older notices, pinned over the ghosts of pins. A card at the top says MEMBERS, AND THOSE ABOUT TO BE. ASK AT THE DESK.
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
      * You unpin it. The pin goes back in the board: pins are Lodge property. You track them down outside town.
    "Leave it for someone hungrier."
      set gld_take 0

[script gld_pay]
script:
  if !won
    * They got away, or you did. The notice goes back on the board with a second pin-hole in it. Nobody says anything, which is the Lodge's way of saying something.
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
  * Done, witnessed, paid. The notice goes on the spike.
  if q.gld_l01 == 10
    quest gld_l01 20
  if gld_bounties == 5
    * Under your hook, on the little shelf, somebody has left a seed in a twist of paper. "Five. You'll do." No signature.
    give seed_life
  elif gld_bounties == 15
    * Under your hook: a pair of boots, resoled, with a note. "Fifteen. These were Hollis's. He'd want them walked."
    give boots_swift
  elif gld_bounties == 30
    * Under your hook: a seed, a coin with a hole in it, and a note in eight different hands. "Thirty. Go home sometimes."
    give seed_luck
    give lucky_coin
  elif gld_bounties == 50
    * Under your hook: nothing. Then you see that your hook is brass now, where the others are iron.
    give seed_might
    give seed_haste

[script gld_board_brf]
script:
  if rand < 25
    * In chalk on a slate: "QUILLBOARS in my turnip clamp. Three. They have eaten the turnips and are starting on the clamp. 30 gold. Widow Aske, Low Farm."
    run gld_take_it
    if gld_take
      battle quillboar quillboar quillboar
      run gld_pay
  elif rand < 33
    * A neat card: "The crows at the fairground have learned what a purse is. A sprite is teaching them. I am a pie-seller, not a general. 30 gold."
    run gld_take_it
    if gld_take
      battle crow_thief crow_thief hedge_sprite
      run gld_pay
  elif rand < 50
    * On the back of a feed bill: "Two black dogs on the drove road, dripping. Not mine. Not anybody's. The cattle won't pass. 30 gold from the drovers' box."
    run gld_take_it
    if gld_take
      battle inkhound inkhound
      run gld_pay
  else
    * A child's hand, corrected by an adult's: "There is BLOTS in the school well and Miss Perrin says we can not have lessons. Please do not hurry." And underneath: "Please hurry. 30 gold. E. Perrin."
    run gld_take_it
    if gld_take
      battle blot blot blot blot
      run gld_pay

[script gld_board_hcl]
script:
  if rand < 25
    * Under the Carters' Guild seal: "Three men at the fourth milestone, one with a bow, taking a toll the Crown never set. 60 gold, and the carters will buy the beer."
    run gld_take_it
    if gld_take
      battle road_bandit road_bandit bandit_archer
      run gld_pay
  elif rand < 33
    * A shepherd's mark and a scribe's hand: "Pale wolves with writing on them, in the lambing fold. I can't read. My dog can't either but he will not go near what it says. 60 gold."
    run gld_take_it
    if gld_take
      battle margin_wolf margin_wolf margin_wolf
      run gld_pay
  elif rand < 50
    * "My scarecrow has left its post. I would not mind, but it has taken up with sprites, and they come back at night and STAND there. 60 gold. Burn it kindly. J. Thrupp, Calder Bottoms."
    run gld_take_it
    if gld_take
      battle scarecrow hedge_sprite hedge_sprite
      run gld_pay
  else
    * On Athenaeum paper, blotted with haste: "Two bookwyrm grubs loose in the binders' row. They have had a dictionary and are up to M. 60 gold before they reach anything I care about."
    run gld_take_it
    if gld_take
      battle bookwyrm_larva bookwyrm_larva
      run gld_pay

[script gld_board_ilv]
script:
  if rand < 25
    * Pinned with a thorn: "The thornlings under the ninth oak have organised. There are four and they have a plan. I do not know the plan. 120 gold."
    run gld_take_it
    if gld_take
      battle thornling thornling thornling thornling
      run gld_pay
  elif rand < 33
    * In flowing Sylvar script with a human translation squeezed beneath: "A briar stag has forgotten the truce of the paths and gores what it meets. Its squirrels are no better. 120 gold. End it cleanly."
    run gld_take_it
    if gld_take
      battle briar_stag hollow_squirrel hollow_squirrel
      run gld_pay
  elif rand < 50
    * "Root serpents in the rope-bridge moorings. Two. The bridge is still up. I would like that to continue. 120 gold. Bridgewright Ennet."
    run gld_take_it
    if gld_take
      battle root_serpent root_serpent
      run gld_pay
  else
    * A human hand, shaky: "Moss troll sat down on the Mosswater path Tuesday. Has not got up. We have tried asking. 120 gold between nine families."
    run gld_take_it
    if gld_take
      battle moss_troll
      run gld_pay

[script gld_board_grv]
script:
  if rand < 25
    * Carved on a slate tile: "SLAG CRABS, TWO, IN THE COOLING CHANNEL OF ANVIL 614. THEY ARE LIVING IN MY SLAG. IT IS MY SLAG. 120 GOLD."
    run gld_take_it
    if gld_take
      battle slag_crab slag_crab
      run gld_pay
  elif rand < 33
    * Carved, with a countersignature: "KOBOLDS IN THE CANDLE STORE. FOUR. THEY WEAR THE CANDLES. FIRE RISK ASSESSED AS: YES. 120 GOLD."
    run gld_take_it
    if gld_take
      battle mine_kobold mine_kobold mine_kobold mine_kobold
      run gld_pay
  elif rand < 50
    * "EMBER BEETLES IN THE COAL. AN OOZE IN THE BEETLES. I DO NOT WISH TO KNOW MORE. 120 GOLD ON COMPLETION, RECEIPT REQUIRED."
    run gld_take_it
    if gld_take
      battle ember_beetle ember_beetle rust_ooze
      run gld_pay
  else
    * A slab, cracked across and mended: "TROLL, DEEP, ONE, AT THE SEVENTH SUMP. HAS BEEN SERVED WITH NOTICE TO QUIT. ATE THE NOTICE. 120 GOLD."
    run gld_take_it
    if gld_take
      battle deep_troll
      run gld_pay

[script gld_board_zah]
script:
  if rand < 25
    * In triplicate, each copy stamped: "Scorpions, dune, two, at the caravanserai well. Form of payment: 120 gold. Form of scorpion: large."
    run gld_take_it
    if gld_take
      battle dune_scorpion dune_scorpion
      run gld_pay
  elif rand < 33
    * In triplicate: "Raiders in jackal masks on the Tamar road. Three. The masks are not a legal defence. 120 gold from the Caravan-masters' Diwan."
    run gld_take_it
    if gld_take
      battle jackal_raider jackal_raider jackal_raider
      run gld_pay
  elif rand < 50
    * In triplicate, the third copy chewed: "A scroll in the tax office bit a clerk. It has accomplices. The Calligarchy thanks you in advance for your discretion. 120 gold."
    run gld_take_it
    if gld_take
      battle scroll_mimic tomb_scarab tomb_scarab tomb_scarab
      run gld_pay
  else
    * In triplicate, sand in the folds: "Something walks the salt road at noon and pours away when looked at. It has a wind with it. Drovers will not go. 120 gold."
    run gld_take_it
    if gld_take
      battle sand_wraith dust_devil
      run gld_pay

[script gld_board_psb]
script:
  if rand < 25
    * Tarred paper, nailed not pinned: "Three of the crew of the Good Intent came back. The Good Intent went down in '91. They want their pay. 200 gold to whoever settles up."
    run gld_take_it
    if gld_take
      battle drowned_sailor drowned_sailor drowned_sailor
      run gld_pay
  elif rand < 33
    * "HARPIES on the fish quay. Two, and something in the bait barrel. They have opinions about my wife. 200 gold. G. Marrable, Fishmonger."
    run gld_take_it
    if gld_take
      battle gull_harpy gull_harpy leech_swarm
      run gld_pay
  elif rand < 50
    * A mother's hand, pressed hard: "A press gang took my son off Rope Walk on Friday. I do not want vengeance. I want Friday back. Failing that, 200 gold and you may keep their boots."
    run gld_take_it
    if gld_take
      battle press_ganger smuggler smuggler
      run gld_pay
  else
    * Harbourmoot seal: "A young kraken has taken up residence under Pier Nine and is charging mooring fees. 200 gold. Do not negotiate. It is better at it than you."
    run gld_take_it
    if gld_take
      battle krakenling
      run gld_pay

[script gld_board_pdw]
script:
  if rand < 25
    * On a lily pad, in waterproof ink: "Wisps on the eel road. Three. They lead the eels astray and the eels are not bright to begin with. 200 gold or equivalent in eel."
    run gld_take_it
    if gld_take
      battle bog_wisp bog_wisp bog_wisp
      run gld_pay
  elif rand < 33
    * On a lily pad: "HERONS. Two. Tall as a house. Plip's cousin has been eaten up to the knee and says it is not serious. It is serious. 200 gold."
    run gld_take_it
    if gld_take
      battle giant_heron giant_heron
      run gld_pay
  elif rand < 50
    * On a lily pad, soberly: "A toad in a helmet is holding the Reedgate with two of ours who have gone grey and do not answer to their names. Put the toad down. Be gentle with the others. 200 gold."
    run gld_take_it
    if gld_take
      battle toad_knight faded_murkin faded_murkin
      run gld_pay
  else
    * On a lily pad, with a bite out of it: "Something with eyes under Third Stilt. This notice was longer. 200 gold."
    run gld_take_it
    if gld_take
      battle marsh_lurker leech_swarm
      run gld_pay

[script gld_board_lst]
script:
  if rand < 25
    * The one notice, in a hand you are coming to know: "Wights on the south fence, and the snow they walk in is not only snow. 400 gold, or what is in the box. A. Varr."
    run gld_take_it
    if gld_take
      battle rime_wight rime_wight snow_blot snow_blot
      run gld_pay
  elif rand < 33
    * The one notice: "A white shape at the woodpile. We saw it by what it stood in front of. 400 gold, or what is in the box."
    run gld_take_it
    if gld_take
      battle white_thing
      run gld_pay
  elif rand < 50
    * The one notice: "Two stalkers following the last supply sled. They have not attacked. They are waiting to see what we forget first. 400 gold."
    run gld_take_it
    if gld_take
      battle pale_stalker pale_stalker
      run gld_pay
  else
    * The one notice: "A monk came to the gate with no face in his hood and a word frozen in a block beside him like a dog. We did not open. 400 gold."
    run gld_take_it
    if gld_take
      battle frozen_word hollow_monk
      run gld_pay
