# The Wayfarers' Lodge: stewards, regulars, and the ten jobs that end under the Barrowdowns.

# ================================================================ Brindleford

[npc gld_hetty]
name = Hetty Marl
sprite = char.innkeeper
face = face.folk.innkeeper.6
script:
  if !gld_met_hetty
    set gld_met_hetty
    gld_hetty: Let me see your boots. Vale mud, and you walked on the grass to save the leather. Sensible. I drove cattle for thirty years. I always look at the feet first.
    gld_hetty: I'm Hetty Marl. I run the Lodge hall here in Brindleford.
  elif aldric_dead
    gld_hetty: The fair's cancelled, with the king dead. That hasn't happened since my grandmother's day. I've folded the bunting and put it away. We'll need it again.
  elif gld_member
    gld_hetty: There's my lamplighter. Are you well? Good. Sit down before you ask me anything. You look tired.
  else
    gld_hetty: Back again? Then I think you're interested in the Lodge.
  run gld_desk

[script gld_work_brf]
script:
  if q.gld_l01 == 0
    gld_hetty: You want work? The Lodge isn't a guild. We have a job board, and a wall with a hook for each member. We don't ask who you were before. We only ask if you finished the job.
    gld_hetty: Finish one job and you get a hook of your own.
    run gld_join_begin
  elif q.gld_l01 == 10
    gld_hetty: The board's behind you. Pick a job. Be careful, most of them are dangerous.
  elif q.gld_l01 == 20
    gld_hetty: Is it done? And you came back to tell me. Most people forget that part. Hold still.
    run gld_join_finish
    gld_hetty: There's your token. Don't lose it.
  elif q.gld_l02 == 0
    gld_hetty: I have a job I didn't put on the board. A drover called Garrow Pike says the Grey Sow came out of the hedge at the fair field and gored two of his bullocks. He'll pay forty gold to have her dead. Pike never pays that much for anything.
    gld_hetty: She's a quillboar as big as a hay cart. She's lived in that hedge for thirty years and never touched the cattle. Go and find out what changed. The fair field is past the bridge. Look for the pens.
    quest gld_l02 10
  elif q.gld_l02 == 10
    scene visit gld_job_fair A
    scene hero 9,10
    * That is the Grey Sow, by the hedge. Her quills are like spears. She is watching you.
    * The pen is Pike's own, and it is tied shut with his twine. The seven piglets in it are squealing. Their new quills are tipped with ink.
    choice
      "Cut the twine. Let her take them home."
        tile gld_job_fair 9,7 .
        scene leap gld_piglet_4 7,8
        scene leap gld_piglet_1 7,6
        scene leap gld_piglet_6 8,9
        * The Sow does not charge, but two of her grown young do.
        scene foes 8,8 quillboar quillboar hedge_sprite
        battle quillboar quillboar hedge_sprite
        if won
          scene foes
          scene hide gld_piglet_1
          scene hide gld_piglet_2
          scene hide gld_piglet_3
          scene hide gld_piglet_4
          scene hide gld_piglet_5
          scene hide gld_piglet_6
          scene hide gld_piglet_7
          scene leave gld_sow
          * She has gone through the hedge, and all seven went after her. She has left you one quill, a foot long.
          set gld_sow_spared
          quest gld_l02 20
      "Kill her. That's what the notice says."
        battle quillboar_sow quillboar
        if won
          scene fall gld_sow
          * The piglets in the pen go quiet.
          quest gld_l02 20
      "Not yet."
    scene back
  elif q.gld_l02 == 20
    if gld_sow_spared
      gld_hetty: So Pike locked up her piglets for the quills. They write without ink, and the Athenaeum pays a shilling each. The mother came to get them back, and his bullocks were in the way.
      gld_hetty: You did the job right, so you get Pike's forty and a bit from me. And I won't forget what Pike did.
      gold 60
      give light_2
      rep lodge 3
    else
      gld_hetty: She's dead, then. That's what the notice asked for. Were there piglets in his pen? ... Yes. I thought there might be.
      gld_hetty: Here's Pike's forty. I won't add to it.
      gold 40
      rep lodge 1
    xp 90
    add gld_jobs 1
    quest gld_l02 100
    gld_hetty: Bram Oakhand at the Highcalder hall will have more work for you. Tell him Hetty sent you.
  else
    gld_hetty: I have nothing special today. There are new jobs on the board, and the Highcalder hall always needs help.
    if gld_jobs >= 4
      gld_hetty: The carters talk about you now. They say you can be trusted.

[quest gld_l02]
name = The Grey Sow's Share
kind = guild
region = Caldermark
level = 5
stage 10 = A drover wants the Grey Sow of the fair field dead. Hetty wants to know what changed after thirty quiet years. Ask Hetty for work again to walk out to the fair field.
stage 20 = The trouble with the Grey Sow is over. Tell Hetty Marl how it ended.

[npc gld_pell]
name = Old Pell
sprite = char.elder_m
face = face.folk.elder_m.0
script:
  if tom_named
    gld_pell: Tom Cartwright! He snored all night. He owed me four pence and a boot lace. How could I forget him? I'm ashamed of us both.
  elif tom_c2
    gld_pell: I keep looking at that second bed. I've had that room for six years, and I've made both beds every morning. I never asked myself why.
  elif osric_taken and !gld_pell_asked
    set gld_pell_asked
    gld_pell: You're from near Hollowmere? Who keeps the lamps there now? There was a... no. I had a name, and now I can't remember it.
    choice
      "Osric Vane. He raised me."
        gld_pell: Osric. No, I don't remember him. But I believe you. I'll say his name tonight before I sleep. Somebody ought to.
      "Never mind."
        gld_pell: But I do mind. I'm upset, and I don't even know what about.
  else
    gld_pell: I was a wayfarer for forty-four years. All I got was a bad knee, a bunk by the stove, and the right to tell young Jory he's doing it wrong. I loved it.
    gld_pell: We had a song on the road. "Old Tom Nobody knocks at the door, asks you his name and he asks you once more..." There was a third line, but I can't remember it.

[npc gld_jory]
name = Jory Stubbs
sprite = char.villager_m
face = face.folk.villager_m.3
move = wander
script:
  if gld_barrow_done
    gld_jory: You went down into the King's Barrow and came back! Hetty says I'm not to ask what it was like. What was it like? ... No, don't tell me. I'll go and do another turnip job.
  elif gld_bounties >= 10
    gld_jory: I've done three jobs now! Two cellars full of rats, and a goose. Hetty says the goose doesn't count. But it had a knife!
  elif gld_member
    gld_jory: You have a token! I got mine a month ago. I keep checking that my name's still on it. Hetty says that's a bad habit, but she checks hers too.
  else
    gld_jory: Are you joining? You should! You get a hook and a bunk, and Old Pell tells you everything you're doing wrong.

# ================================================================ Highcalder

[npc gld_bram]
name = Bram Oakhand
sprite = char.knight
face = face.folk.knight.1
script:
  if !gld_met_bram
    set gld_met_bram
    * He is a very big man with a quiet voice. His right hand is made of oak, with joints, and the grip is worn dark.
    gld_bram: Careful with the hand. It's stronger than I mean it to be. I'm Bram Oakhand. I'm the Lodgemaster here.
    gld_bram: There are forty-one hooks on that wall. I count them every night. These days people get erased, and the number can change.
  elif hesper_erased and !gld_barrow_done
    gld_bram: The hall stays open. I've barred the back door, and sixty people from the Low Wards are sleeping in the bunk room. If the white masks come for them, they'll have to get past me.
  elif gld_barrow_done
    gld_bram: I can sleep now, right through the night. For thirty years I woke up at the hour we went into the barrow. Now I wake up when the bread comes.
  elif gld_member
    gld_bram: {wren}. Sit down. Is your left foot hurting? ... No? Then I'm fussing over nothing. Sit down anyway.
  else
    gld_bram: Come in off the street. Everyone is welcome here.
  run gld_desk

[script gld_work_hcl]
script:
  if q.gld_l01 == 0
    gld_bram: You want work? We aren't knights, and we aren't soldiers. When a village needs help and nobody else comes, they send for us. That happens a lot.
    gld_bram: Do one job and come back to tell us. Then you get a hook.
    run gld_join_begin
  elif q.gld_l01 == 10
    gld_bram: The board's by the fireplace. Take a small job first. Big ones get beginners killed.
  elif q.gld_l01 == 20
    gld_bram: You finished it and came back. Good. I'll make your token myself. My left hand does the fine work now. The oak one holds the punch still.
    run gld_join_finish
    gld_bram: That makes forty-two. Forty-one and you. I'll count again tonight.
  elif q.gld_l03 == 0
    gld_bram: This notice has two names on it. Ansel Voss put it up two weeks ago. There are wights on the Downs road, walking in daylight, with something fluttering round them. Nobody else would take the job, so he took it himself.
    gld_bram: He hasn't come back, and neither has his token. We always bring a wayfarer's token home, {wren}. That's the one promise we make.
    gld_bram: Finish his job and bring me the token. The Downs road is west of here. Look for the place where the crows won't land.
    quest gld_l03 10
  elif q.gld_l03 == 10
    set down.gld_voss
    scene visit gld_job_downs A
    scene foes 7,4 barrow_wight barrow_wight unread_letter
    scene hero 9,8
    * Here is the place on the Downs road. The crows keep well away from it.
    battle barrow_wight barrow_wight unread_letter
    if won
      scene foes
      scene hero 7,6
      * Ansel Voss is dead. The token is in his fist. The paper that fought you lies beside him. It is a sealed letter. On it is written "Mother, at the Lodge."
      give gld_voss_token
      give gld_voss_letter
      quest gld_l03 20
    scene back
  elif q.gld_l03 == 20
    take gld_voss_token
    * Bram takes the token in his oak hand and closes the hand gently.
    gld_bram: Eleven notches. He was proud of those. ... And a letter to his mother. She's done the Lodge's washing for thirty years. She's out at the back now with the sheets.
    gld_bram: It's still sealed, and you say it fought you. That happens to letters nobody reads. They go bad and attack people. This one is only two weeks old. He must have really wanted her to have it.
    choice
      "Give it to her sealed. It's hers."
        gld_bram: Yes, that's right. I'll stay with her while she reads it. I've done this before. You don't say anything. You just make sure she has a chair.
        set gld_voss_sealed
      "Read it first. If it's cruel, she needn't know."
        * Bram breaks the seal with his thumb and reads slowly.
        gld_bram: "Mother. I have taken the Downs job because nobody else would, and because I am tired of always being careful. If this goes badly, the money under the third floorboard is for the roof. Do not let Bram blame himself. He will try."
        gld_bram: ... He knew me well. It isn't cruel. I'll give it to her open, and tell her I read it. I don't want to lie to her.
      "Burn it. Let her remember him as he was."
        gld_bram: No. I won't do that. She's out there with the sheets. I'd have to walk past her. Don't ask me again.
        set gld_voss_sealed
    take gld_voss_letter
    gold 150
    give heavy_3
    xp 220
    rep lodge 4
    add gld_jobs 1
    quest gld_l03 100
    gld_bram: That's his pay, and his spare mail. She was his only family, and she can't wear it. His token goes back on the hook, facing the wall. We do that for the ones who died.
  elif gld_jobs >= 6 and q.gld_l10 == 0
    run gld_barrow_offer
  elif q.gld_l10 >= 10 and q.gld_l10 < 100
    run gld_barrow_talk
  else
    gld_bram: I have nothing today, but the other halls need help. There's Tamsel in Ilvanwy, Hulda in Gravenhold, Farid in Zahirat, Josune at Port Sable, and Mudge in the fen. And Annic at Lastlight, if you ever go that far north.
    if gld_jobs >= 3 and gld_jobs < 6
      gld_bram: There's one more notice, the oldest one on the board. You aren't ready for it yet. Work for a few more halls first, and then I'll show you.

[quest gld_l03]
name = Dead Man's Bounty
kind = guild
region = Caldermark
level = 8
stage 10 = Ansel Voss posted a bounty for wights on the Downs road, took it himself, and has not come back. Ask Bram for work again to go out after him.
stage 20 = Voss is dead, and his job is done. Take his token and his letter back to Bram Oakhand.

[npc gld_kit]
name = Kit Larkin
sprite = char.villager_f
face = face.folk.villager_f.1
move = wander
script:
  if hesper_erased
    gld_kit: I'm guarding the door tonight. Bram says if they come, they'll come in the front. I've got a boat hook. It's a good boat hook.
  elif pryce_exposed and !gld_kit_pryce
    set gld_kit_pryce
    gld_kit: Chancellor Pryce! I carried a letter for him once, and he tipped me! I thought he was nice!
  elif gld_jobs >= 5
    gld_kit: Your notches have filled a line in the day-book, so they've started a second one. Only Bram and a woman called Hask ever had two lines. Hask's hook faces the wall.
  else
    gld_kit: Don't sit on the bench under the wall of names. You're allowed to, but Bram comes and stands next to you and looks sad, and then you can't eat.
    gld_kit: I did the bookwyrm job on Binders' Row. There were two of them, and one ate my spare boots while I fought the other. Sib won't pay for new ones.

[npc gld_sib]
name = Quartermaster Sib
sprite = char.merchant
face = face.folk.merchant.4
script:
  if !gld_member
    gld_sib: The stores are for members. You need a hook on the wall first. You can look for free.
  else
    gld_sib: Everything on these shelves came back from a job. Sometimes the owner didn't. I don't say which ones. It's all been washed.
    choice
      "Let me see the stores."
        shop gld_shop_lodge_a
      "Which things came back without an owner?"
        gld_sib: The good boots. People with bad boots turn back sooner.
      "Nothing."

[npc gld_maud_lodge]
name = Maud
sprite = char.elder_f
face = face.folk.elder_f.1
script:
  if q.gld_t10 >= 100
    gld_maud_lodge: Violets for the wall, dear, same as every week. Don't look at me like that in here. In here I'm just an old woman with a basket. That's how I like it.
    choice
      "A posy, then. Tuppence."
        if gold >= 2
          gold -2
          give gld_violet
          gld_maud_lodge: There you are. Take care, dear. You look like you've been learning secrets.
        else
          gld_maud_lodge: No tuppence? Then it's a gift, and you owe me a favour. I always collect.
          give gld_violet
      "Carry on, Maud."
        gld_maud_lodge: I always do.
  else
    if aldric_dead
      gld_maud_lodge: I've brought twice as many violets this week. Bram won't take them without paying, the dear man. So I let him pay, and then I put the money in the widows' box on my way out.
    else
      gld_maud_lodge: Violets, dear? I bring them for the wall of names every week. Forty-one little bunches. Bram counts them. So do I, but I don't tell him.
    choice
      "A posy. Tuppence."
        if gold >= 2
          gold -2
          give gld_violet
          gld_maud_lodge: Bless you, dear. Put it somewhere you'll find it again later. It will cheer you up.
        else
          gld_maud_lodge: You don't have a penny? Dear me. Take it anyway. I've been poor too.
          give gld_violet
      "You're at the market too, aren't you?"
        gld_maud_lodge: Yes, on the corner of the Lanternmarket, for forty years. You'd be amazed who walks past a flower stall. Nobody looks at the flower seller.
      "No, thank you."
        gld_maud_lodge: Another day, then. They'll keep a while.

# ================================================================ Ilvanwy

[npc gld_tamsel]
name = Tamsel Rowanwake
sprite = char.sylvar_warden
face = face.folk.sylvar_warden.6
script:
  if !gld_met_tamsel
    set gld_met_tamsel
    gld_tamsel: Welcome. I am Tamsel Rowanwake, and I keep this hall. Our board is the living branch beside you. We pin the notices up with thorns. The tree says it does not mind.
    gld_tamsel: You may find us slow. Here, a bounty may hang for ten years before anyone thinks it is urgent. Our human members do not like that. They are very loud, but we get on.
  elif jars_smashed
    gld_tamsel: My people have their memories back. They are weeping and cursing, and remembering where they left things forty years ago. It is hard, but it is the best week this city has had in a century. Thank you.
  elif jars_kept
    gld_tamsel: Some of us chose not to take our sad memories back. I see them smiling on the bridges. I do not blame them. But none of them has taken a bounty since. They no longer worry about anyone.
  else
    gld_tamsel: You walk more quietly than last time. The forest is teaching you. Mostly it teaches people where the roots are.
  run gld_desk

[script gld_work_ilv]
script:
  if q.gld_l01 == 0
    gld_tamsel: You are not in the Lodge yet. That is easily changed. Finish one job, and your name will hang with ours.
    run gld_join_begin
  elif q.gld_l01 == 10
    gld_tamsel: The notices are on the branch. Choose one. Mind the thorns.
  elif q.gld_l01 == 20
    gld_tamsel: It is done already? That was quick. Hold out your hand.
    run gld_join_finish
    gld_tamsel: It is brass. It will last some centuries longer than you will. I meant that kindly.
  elif q.gld_l04 == 0
    gld_tamsel: There is a bear. She has come out of Harrow Holt, south of the forest's edge, three times this spring. She breaks into the trappers' stores but eats nothing. She stands there looking confused, and then goes home.
    gld_tamsel: The Mosswater families will pay a hundred and fifty gold to have her killed. I have known that bear for sixty years. She used to know me too. Take this honey. Find out what is wrong with her before you fight her.
    give gld_honey
    quest gld_l04 10
  elif q.gld_l04 == 10
    gld_tamsel: Harrow Holt is to the south and west, where the Thornwald thins out near the marsh. Her den is deep inside. Do you have the honey?
  elif q.gld_l04 == 20
    if gld_bear_saved
      gld_tamsel: A memory-eater was riding on her back and drinking her memories. So she was not raiding the stores. She was looking for something and could not remember what.
      gld_tamsel: The families will pay you for killing the real pest, and I will add to it. When the bees have some to spare I will take her honey, and see if she knows me.
      gold 220
      give bow_4
      give seed_life
      rep lodge 4
      rep wardens 2
    else
      gld_tamsel: She is dead. ... Yes. That is what the notice asked for. Nine families were frightened, and you did what they wanted. I will not call that wrong.
      gld_tamsel: Here is their gold. I will not add to it. I knew that bear for sixty years. I will miss her.
      gold 150
      rep lodge 1
    xp 420
    add gld_jobs 1
    quest gld_l04 100
  else
    gld_tamsel: There is nothing more except the notices on the branch. If you travel on, Hulda Keelstone keeps the hall in Gravenhold. She has never smiled at me, but she sends me a carved stone every midwinter. I have forty of them.

[quest gld_l04]
name = The Bear Who Forgot
kind = guild
region = Thornwald
level = 14
stage 10 = A bear from Harrow Holt keeps breaking into trappers' stores and taking nothing. Tamsel gave you honey and asked you to find out what is wrong. Harrow Holt is on the southern edge of the Thornwald, toward the fen. Her den is on its second level.
stage 20 = The bear will not trouble anyone again. Tell Tamsel Rowanwake at the Ilvanwy hall.

[script gld_bear_scene]
script:
  if q.gld_l04 != 10
    end
  scene here gld_bear @3
  * The bear looks at you, then at her paws. She seems to have forgotten what she was doing.
  * There is something on her shoulder, hard to see in the fur. It has a long snout, a hunched back, and a row of little jars that clink.
  choice
    "Open the honey, and get that thing off her."
      scene walk gld_bear @1
      scene foes @3 memory_eater jar_thing jar_thing
      * She has her nose in the honey. The thing on her back has lost its balance and dropped off.
      take gld_honey
      battle memory_eater jar_thing jar_thing
      if won
        scene foes
        * The jars break, and her memories come out: the smell of snow, a cub on her back, the way to a stream. The bear lifts her head from the honey and looks at the trees. She knows where she is.
        scene leave gld_bear
        * She has gone to find her stream. She did not look back.
        set gld_bear_saved
        quest gld_l04 20
    "She's the bounty. Finish it."
      battle forgetful_bear
      if won
        scene fall gld_bear
        * She fought badly at first, then harder as she remembered how. A hunched shape jumps off her back and runs into the bracken with its jars full.
        take gld_honey
        quest gld_l04 20
    "Back away."

[npc gld_dunmore]
name = Dunmore the Trapper
sprite = char.farmer
face = face.folk.farmer.2
script:
  if jars_smashed
    gld_dunmore: I found my way home! I walked straight there. My wife said I'd been gone eleven days. I told her the paths moved. She said they didn't move to the alehouse. But they did!
  else
    gld_dunmore: I live a mile from here. I've been trying to walk home for eleven days, but the paths keep bringing me back to this door. Tamsel says the forest is confused. I pay for my bunk by the week now.
    gld_dunmore: You used to be able to ask a Warden the way. Now he points, and then he looks at his hand as if he's forgotten what he was doing.

[npc gld_ysolt]
name = Ysolt Fernhallow
sprite = char.sylvar_f
face = face.folk.sylvar_f.0
move = wander
script:
  if elowen_joined and !gld_ysolt_elowen
    set gld_ysolt_elowen
    gld_ysolt: Elowen Ashbough is with you. She trained me for eighty years. She used to correct the way I drew my bow every day. She has not done it lately. I miss it.
  elif gld_jobs >= 4
    gld_ysolt: I have seen your notches. You finish things. We Sylvar are not good at that. We always think there is more time.
  else
    gld_ysolt: I took a bounty in the year of the long frost. I am still thinking about how to begin. Do not laugh. The thornling is still there too. We nod to each other.

# ================================================================ Gravenhold

[npc gld_hulda]
name = Hulda Keelstone
sprite = char.dvarrin_f
face = face.folk.dvarrin_f.2
script:
  if !gld_met_hulda
    set gld_met_hulda
    gld_hulda: STATE YOUR BUSINESS! No, you needn't answer. The rules say I have to shout it. I am Hulda Keelstone, Registrar of Bounties and Small Claims at the Gravenhold Lodge. Sit on that stone. Not the other one. The other one is evidence.
  elif moot_swayed
    gld_hulda: The gates are open, and I have had FORTY-SIX new notices in a week! Forty-six people who want something done and put it in writing! I could cry, but it would mark the slate.
  elif brakka_joined
    gld_hulda: You travel with Brakka Ironvow. She has filed sixty claims against a mountain, and I have stamped every one. She will never win, but the paperwork is perfect. I won't hear a word against it.
  else
    gld_hulda: The Moot has shut the city gates. But the Lodge's charter says OUR door opens to anyone who knocks. I wrote to the Moot about it, and the Moot wrote back. We are both enjoying it very much.
  run gld_desk

[script gld_work_grv]
script:
  if q.gld_l01 == 0
    gld_hulda: You are not a member. Then you want Form One: do one job, and come back. There is no Form Two. Humans designed the Lodge.
    run gld_join_begin
  elif q.gld_l01 == 10
    gld_hulda: The board is that rack of slates. Take one tile. Do NOT take two. The last man who took two needed rescuing.
  elif q.gld_l01 == 20
    gld_hulda: The job is done and witnessed. Hold still. I strike a token once, and I do it correctly.
    run gld_join_finish
    gld_hulda: People will still be able to read that name in four hundred years. You are welcome.
  elif q.gld_l05 == 0
    gld_hulda: I have a case. A surveyor, Odda Brightseam, was eaten last month by a troll at the Seventh Sump. Her family claims weregild. That is money owed for a killing, and the troll owes it.
    gld_hulda: The law is clear. Notice must be given to the killer BY HAND, and the killer must be alive to get it. The troll has no purse. So after that, we may collect from what it leaves behind when it dies.
    gld_hulda: So give this slate to the troll. Then kill it. In THAT order, or the claim fails and I have to start again.
    give gld_slate
    quest gld_l05 10
  elif q.gld_l05 == 10
    scene visit gld_job_sump A
    scene hero 7,8
    * The water of the Seventh Sump smells of old pennies. The troll is blind. It turns its head toward your footsteps. You hold up the heavy slate and read it aloud.
    scene walk gld_troll 7,7
    * The troll listens to the end. Then it eats the slate.
    take gld_slate
    battle deep_troll gravel_imp gravel_imp
    if won
      scene fall gld_troll
      * The notice was given. In the troll's hoard, among goat bones and boots, you find a surveyor's chain and a measuring rod. On a cord round the troll's wrist is a stamped brass beard-tag.
      * The tag reads: OWED BY ODDA BRIGHTSEAM TO THE TROLL OF THE SEVENTH SUMP, FOR SAFE PASSAGE: THREE GOATS. A later stamp says: UNPAID.
      quest gld_l05 20
    scene back
  elif q.gld_l05 == 20
    gld_hulda: Notice given, and the claim collected. What did it leave? A chain, a rod... What is that in your hand?
    choice
      "A debt-tag. She owed the troll three goats."
        gld_hulda: ... She had a deal with the troll, and she DID NOT PAY. So the troll was collecting a debt. By eating her. I have NEVER had a case like this!
        gld_hulda: The family is still owed weregild. But they also owe three goats, and the troll's goods are yours now. So they owe you about a goat and a half.
        gld_hulda: I will let them off. But I am CARVING it. "Brightseam v. A Troll." They will teach this case for years!
        rep graven 3
        rep lodge 4
        give seed_guard
      "Nothing. Scrap."
        gld_hulda: Hm. You closed your hand quickly. Very well. The family is paid and the troll is dead. You are hiding something, and I can't put it in the record. I do not like that.
        rep lodge 2
    gold 250
    give maul_4
    xp 480
    add gld_jobs 1
    quest gld_l05 100
  else
    gld_hulda: I have no more cases. There are tiles on the rack. If you go south, Farid al-Qalam at Zahirat does everything in three copies on PAPER. I wrote to tell him it is a mistake. He wrote back three times.

[quest gld_l05]
name = Posthumous Proceedings
kind = guild
region = Deepholds
level = 14
stage 10 = A troll at the Seventh Sump ate a surveyor, and her family wants weregild. By Dvarrin law the notice must be given to the troll by hand while it lives. Ask Hulda for work again to go down to the Sump.
stage 20 = The notice was given, and the troll is dead. Report to Hulda Keelstone at the Gravenhold hall.

[npc gld_grettir]
name = Odd Grettir
sprite = char.dvarrin_m
face = face.folk.dvarrin_m.2
script:
  if q.gld_l05 >= 100
    gld_grettir: "Brightseam v. A Troll"! I heard about it. If a troll can be owed a debt, then my slag-crab can be a tenant! I'll have to file my whole case again. Ha! Wonderful!
  elif plume_stone
    gld_grettir: They say the Wyrm woke up, and that you were there. Did anyone write down what it said? No. Nobody ever does. It was the last creature of the first world, and we have nothing on slate.
  else
    gld_grettir: I am suing a rockfall. It killed my cousin. The court says it's over, so there is nothing to sue. I say it is lying in the tunnel in four hundred pieces, and each one is guilty.
    gld_grettir: You laugh. Brakka Ironvow is suing a whole mountain, and nobody laughs at HER. Well, they do. But from further away.

[npc gld_marta_slate]
name = Brenna Chalkhand
sprite = char.dvarrin_f
face = face.folk.dvarrin_f.4
move = wander
script:
  if moot_swayed
    gld_marta_slate: The gates are open. I'd forgotten what rain and wind smell like. I went out and stood in it for an hour.
  else
    gld_marta_slate: I carve the tiles for the board. I write in chalk first, then use the chisel. Three times this month I turned round for the chisel, and the chalk was gone. I couldn't remember what it had said, either.
    gld_marta_slate: So now I carve straight away. What's cut in stone stays there.

# ================================================================ Zahirat

[npc gld_farid]
name = Farid al-Qalam
sprite = char.qasrethi_m
face = face.folk.qasrethi_m.2
script:
  if !gld_met_farid
    set gld_met_farid
    gld_farid: Peace, guest. Here is a cool cup, and a seat out of the sun. I am Farid al-Qalam. I am the steward of the Zahirat hall.
    gld_farid: I write everything here three times. One copy is for the Lodge, and one is for the Calligarchy. The third goes to the Serrak, who keep it in the dunes. Nobody ever asks for that one, but I trust it most.
  elif library_burned
    gld_farid: I can still smell the smoke on my sleeves. Ten thousand scrolls... I have copied every sheet in this hall since the fire. My hand shakes, but I keep copying. I don't know what else to do.
  elif library_saved
    gld_farid: They say some foreigners carried water to save the Great Library. I have written it in the day-book, three times. Then I wrote it once more, because it made me happy.
  else
    gld_farid: Welcome back to the shade. These are strange days. People are coughing in the Library, and the Calligarch has a new doctor. And my third copies come back from the dunes with white corners.
  if q.tom_name >= 10 and !tom_c4
    run tom_clue_farid
  run gld_desk

[script gld_work_zah]
script:
  if q.gld_l01 == 0
    gld_farid: You are not in our books yet. Finish one bounty, and I will write you in. Three times, of course.
    run gld_join_begin
  elif q.gld_l01 == 10
    gld_farid: The board is there, under the lamp. Take any notice you like. I have two more copies of each.
  elif q.gld_l01 == 20
    gld_farid: Done! And you came back to report it. Thank you. Allow me.
    run gld_join_finish
    gld_farid: There. I have written your name three times. It will not be easy to lose.
  elif q.gld_l06 == 0
    gld_farid: I have a strange problem. Every notice on my board has three copies. Lately, some have four.
    gld_farid: The fourth is always in my handwriting, but I did not write it. And they are bounties on people. A hundred gold for the baker Yusuf, dead. A water-seller. A child who flies kites near the archive window. Thank the First Hand, no wayfarer has taken one yet.
    gld_farid: Someone is forging my hand. It comes from the archive room behind this hall. I am afraid to go in there after dark. Will you look?
    quest gld_l06 10
  elif q.gld_l06 == 10
    scene visit gld_job_archive A
    scene hero 8,10
    * One of the scrolls has come out of its pigeonhole. It writes a line on itself in Farid's hand and rolls up again.
    * It is the Lodge's own bounty ledger, and it has teeth. It has been eating third copies for years. It has learned what a bounty is for.
    battle scroll_mimic scroll_mimic ink_elemental
    if won
      scene hide gld_ledger
      * Among the shreds are a dozen forged notices that were never put up. Each names something that annoyed the ledger: a cat, the kite-flying child, a scroll in the tax office. One reads "FARID AL-QALAM, STEWARD. THREE GOLD. DEAD."
      quest gld_l06 20
    scene back
  elif q.gld_l06 == 20
    gld_farid: It was the ledger? My own ledger! I talked to that scroll for nine years. I read it my poetry. ... Perhaps that was why.
    choice
      "It put one up on you. Three gold."
        gld_farid: Three? ... Only three gold? My own ledger thinks I am worth three gold!
        gld_farid: No, no, I am glad you told me. I shall frame it and hang it over the desk. It will keep me humble.
        rep lodge 4
      "It put them up on other scrolls it didn't like."
        gld_farid: So it was fighting with other scrolls. Well. I am glad it was nothing personal. I would hate to be disliked by a ledger.
        rep lodge 3
    gold 250
    give knife_4
    give seed_wit
    xp 520
    add gld_jobs 1
    quest gld_l06 100
  else
    gld_farid: There is only what is on the board. If you go to the coast, Josune Brack keeps the hall at Port Sable. She calls herself Captain. I have never asked what ship.

[quest gld_l06]
name = The Fourth Copy
kind = guild
region = Qasreth
level = 15
stage 10 = Forged bounties in Farid's own hand are appearing in the Zahirat hall. They are bounties on bakers and children. Ask Farid for work again to search the archive room.
stage 20 = The forger is destroyed. Tell Farid al-Qalam what it was.

[npc gld_ssethi]
name = Ssethi Nine-Dunes
sprite = char.serrak
face = face.folk.serrak.4
script:
  if saffi_revealed and !gld_ssethi_saffi
    set gld_ssethi_saffi
    gld_ssethi: Saffi is of the Calligarch's family. I knew it. A Serrak can smell rosewater and palaces. I said nothing. It was not my secret to tell.
  elif gld_jobs >= 5
    gld_ssethi: Your name is in the sand copy now. I have seen it. The wind did not rub it out. My people think that is a great honour.
  else
    gld_ssethi: I take the noon bounties. The warm-blooded lie in the shade at noon. They say it is wise.
    gld_ssethi: Farid asks where the third copies go. We take them to a dune and write them in the sand with a stick. The wind leaves what is true. Lately it leaves less. We are counting how much.

[npc gld_copyist]
name = Little Hamid
sprite = char.child_m
face = face.folk.child_m.3
move = wander
script:
  if library_burned
    gld_copyist: Master Farid cries when he thinks I'm not looking. So I look somewhere else. That's polite.
  else
    gld_copyist: I do the second copies! Master Farid does the first and third. I'm not allowed to do the third, because it goes to the Serrak and can't have drawings on it. I always draw something. Look, I gave this scorpion a hat!

# ================================================================ Port Sable

[npc gld_josune]
name = "Captain" Josune Brack
sprite = char.sailor
face = face.folk.sailor.6
script:
  if !gld_met_josune
    set gld_met_josune
    gld_josune: Ahoy! Come aboard! Mind the low bit. The boom. The door frame, I mean. I'm Captain Josune Brack, and I've run the Port Sable hall for forty years.
    gld_josune: Before you ask: no, I've never had a ship. I get seasick on the quay. But a hall needs a captain too. And I've never lost anyone overboard!
  elif has_ship
    gld_josune: You've got a SHIP? A real one, with a keel and everything? Don't tell me what she's like, I'll only want one. Tell me she leaks.
  elif nib_joined
    gld_josune: That's the frog who took my watch. No, let him keep it. It never told the right time, and he looks so pleased.
  else
    gld_josune: Back in port! Stow your gear and sit down. There's chowder. It's thin, but it's hot.
  run gld_desk

[script gld_work_psb]
script:
  if q.gld_l01 == 0
    gld_josune: You're not a member? Then do one job off the board, there and back. After that you're crew.
    run gld_join_begin
  elif q.gld_l01 == 10
    gld_josune: The board's on the, er, starboard wall. The right one.
  elif q.gld_l01 == 20
    gld_josune: Home again! Hold out your hand and I'll make your token. I do it with a marlinspike. I don't know what else you do with a marlinspike.
    run gld_join_finish
    gld_josune: Welcome aboard! I mean that.
  elif q.gld_l07 == 0
    gld_josune: This is Harbourmoot business, and I don't like it. When the light on Lantern Rock went out, somebody started lighting a fire on Gallows Head. Every night. Three boats have followed it onto the Teeth.
    if isl_hag_dead
      gld_josune: The Rock's lit again, thank Nix. But the fire's still up there, and now there are two lights to choose from.
    gld_josune: The Moot says it's a wrecker, and offers four hundred gold for him. I'd hang a wrecker myself. But a wrecker robs the ships, and nobody's touched these. The cargo's still washing in.
    gld_josune: Go up Gallows Head tonight. Find out who keeps that fire, and why. Then come and tell me before you tell the Moot.
    quest gld_l07 10
  elif q.gld_l07 == 10
    run gld_till_dark
    scene visit gld_job_head A
    scene fire 9,6 1
    scene foes 9,10 wreck_ghoul wreck_ghoul brine_hag
    * Dead sailors are climbing out of the sea toward the fire. The old man is trying to hold them off with a boat hook.
    scene hero 9,8
    battle wreck_ghoul wreck_ghoul brine_hag
    if won
      scene foes
      scene walk gld_tobiah 10,8
      * He lowers the boat hook. His eyes are white, and he looks a little to your left. He is blind. Round his neck is an old Lodge token, worn smooth.
      "Old man": Is the light showing? I can't see it, but I can feel it. The lamp on Lantern Rock went out, and the boats need something to guide them home.
      "Old man": I'm Tobiah Crane. I was at the Port Sable hall until my eyes went. Josune gave me a pension and a chair, but I wanted to be useful. Is it in the right place? I found Gallows Head by the feel of the wind.
      * The fire is bright, but it is on the wrong headland. Gallows Head is a mile south of the channel. The rocks called the Teeth lie between them.
      quest gld_l07 20
    scene back
  elif q.gld_l07 == 20
    gld_josune: It was Tobiah? Oh, Tobiah, you daft old man. His token's on my WALL. He taught me how to make them. And three boats...
    gld_josune: The Moot wants a wrecker. If I give them Tobiah, they'll hang him. And he was only trying to help.
    choice
      "Tell the Moot there's no wrecker. I moved his fire to the north head myself."
        gld_josune: You moved it? With him? ... And it shows the right way from there. Then there's a light on that side of the channel. There never was one before.
        gld_josune: I'll tell the Moot the Lodge has dealt with it. And I'll tell the three crews the truth. They deserve an apology.
        set gld_tobiah_light
        gold 250
        give storm_ward
        rep lodge 5
      "Three boats. The law's the law. Give them his name."
        gld_josune: ... Aye. Three boats. There are widows who have a right to know. I'll take him in myself. He'll come quietly if it's me.
        gld_josune: Here's the Moot's four hundred. Take it and go. I don't want to look at it.
        gold 400
        rep lodge 1
        rep flag -2
      "He's your friend. You decide."
        gld_josune: No, don't leave it all to me. I sent you so I wouldn't be the only one who knew. ... Fine. We'll move the fire to the north head, and we'll tell the crews. And I'll visit him every Sunday to check it.
        set gld_tobiah_light
        gold 250
        rep lodge 3
    give bow_6
    xp 900
    add gld_jobs 1
    quest gld_l07 100
  else
    if gld_tobiah_light
      gld_josune: Tobiah's light was in the right place last night. I check it every night. From the window. I'm not climbing that cliff.
    else
      gld_josune: Nothing special today. There are new jobs on the board. If you're going to the fen, Mudge keeps the Puddlewick hall. He's a wonderful steward, but he eats the paperwork when he's hungry.

[quest gld_l07]
name = The Wrecker's Light
kind = guild
region = Tidewrit Coast
level = 22
stage 10 = A false light on Gallows Head has drawn three boats onto the rocks, yet nobody robs the wrecks. Ask Josune for work again to climb the Head after dark.
stage 20 = The "wrecker" is Tobiah Crane, a blind old wayfarer. He was trying to guide the boats home, but lit his fire on the wrong headland. Tell Josune Brack.

[npc gld_oyster]
name = Oyster Crabb
sprite = char.pirate
face = face.folk.pirate.1
script:
  if plume_tides
    gld_oyster: The Admiral lost her figurehead to a lamplighter! The whole quay's heard. She tells the story herself, so she must like you.
  elif gld_tobiah_light
    gld_oyster: I came in by the north head light last night. No trouble at all. It's Blind Tobiah's fire, and it's in just the right place.
  else
    gld_oyster: I sailed under the Blotted Flag for eleven years. I got tired of being a pirate. Everybody shouts at you. I joined the Lodge for some quiet.
    gld_oyster: Josune's never been to sea, but she's the best captain I've had. She never tells you a storm will blow over when it won't.

[npc gld_netta]
name = Netta Shoal
sprite = char.villager_f
face = face.folk.villager_f.4
move = wander
script:
  if dele_dead
    gld_netta: The man in motley with the grin is dead? Good. He stood at my stall on Fish Quay one morning, said "stet", laughed, and walked on. That means "let it stay". I haven't slept well since. What if he'd said the other thing?
  elif has_ship
    gld_netta: You'll want a pilot to get past the Teeth. Don't take one who says he knows them well. Nobody does.
  else
    gld_netta: I mend nets for the hall, and I take the small bounties. Rats, gulls, lost husbands. I only find the husbands! A lot of them go missing off this quay.
    gld_netta: They used to turn up drunk. Now sometimes there's just a wet place on the boards, and a wife who says she never married.

# ================================================================ Puddlewick

[npc gld_mudge]
name = Mudge
sprite = char.murkin_a
face = face.folk.murkin_a.4
script:
  if !gld_met_mudge
    set gld_met_mudge
    gld_mudge: A big-foot in Mudge's hall! Mind the floor. Some of it is missing. Mudge is steward here. Mudge keeps the board dry, the bunks damp, and the accounts in Mudge's head.
    gld_mudge: Mudge used to keep them on paper. Then there was a hungry spring, and Mudge ate them.
  elif plume_dusk
    gld_mudge: The monks let you read the moon's own book, Mudge hears. Mudge asked a monk once what Mudge's own page said. He said "short, and damp, and well liked." Mudge was very pleased.
  elif nib_joined
    gld_mudge: Is that NIB? Greatest Jumper of the Lower Lilies? He owes this hall for nine suppers and a window. ... No, let him be. A frog who sings that song eats free here. Mudge does not know why. It just feels right.
  else
    gld_mudge: The big-foot is back, and has not sunk! Mudge is impressed. Mudge has lost three tax collectors that way. Such a shame.
  run gld_desk

[script gld_work_pdw]
script:
  if q.gld_l01 == 0
    gld_mudge: Not in Mudge's books? Easy. Do one job and come back, and Mudge makes you a token. Mudge has a very small hammer for it. It was for pulling teeth.
    run gld_join_begin
  elif q.gld_l01 == 10
    gld_mudge: The board is the reed screen. The notices are lily pads. Take a fresh one. The old ones curl up, and you cannot read them right.
  elif q.gld_l01 == 20
    gld_mudge: Done and back! Hold still. Mudge will try to spell your name. Big-foot names are hard.
    run gld_join_finish
    gld_mudge: There! Mudge spelled it the way it sounds when you shout it across water.
  elif q.gld_l08 == 0
    gld_mudge: Now, business. A hydra has moved into the Eel Meres. It eats the herds, and sometimes the herders. The Council put up a bounty. The Council wrote "two hundred gold PER HEAD."
    gld_mudge: Per head! For a hydra! Mudge told them that if you cut one head off, more grow. The Council did not listen.
    gld_mudge: So go and kill it. Count the heads carefully and bring Mudge the number. Mudge will enjoy the Council meeting very much.
    quest gld_l08 10
  elif q.gld_l08 == 10
    scene visit gld_job_meres A
    scene hero 8,9
    * These are the Eel Meres. The floating pens are torn open. Three heads look down at you.
    battle mire_hydra leech_swarm leech_swarm
    if won
      scene fall gld_hydra
      * You count the heads you cut off. There were three, then five, and then more grew. That makes eight.
      * There is a lump in the last and largest neck, and it moves. You cut it open carefully.
      scene here gld_dabbet 9,7
      * A Murkin eel-herd has climbed out. He is grey all over, and he does not seem to know what the water is.
      quest gld_l08 20
    scene back
  elif q.gld_l08 == 20
    gld_mudge: EIGHT? Eight heads! Sixteen hundred gold! Oh, the Council will be angry. Mudge will read them their own notice, very slowly.
    gld_mudge: ... And one of ours was inside, you say. Swallowed whole, and grey now. That will be Dabbet, who herded the east pens. He has a wife on Second Stilt. She never asked where he was. Now Mudge knows why. She has forgotten him.
    choice
      "Take him home, even if his wife doesn't know him."
        gld_mudge: Mudge thinks so too. She can still give him a seat and some supper. Sometimes, if they stay long enough, the hands remember things the head forgot. Mudge has seen it.
        set gld_dabbet_home
        rep lodge 4
      "Let him go to the wisps. They're his people now."
        gld_mudge: The wisps, the lights on the water. Yes. They were all people like Dabbet once. He will not be lonely. ... Mudge will take his wife a fish now and then. Mudge will say it is a tax refund.
        rep lodge 3
    gld_mudge: The Council paid for four heads and said that was generous. Mudge took the rest out of their biscuit fund while they argued. Here.
    gold 800
    give light_6
    give seed_haste
    xp 1000
    add gld_jobs 1
    quest gld_l08 100
  else
    if gld_dabbet_home
      gld_mudge: Dabbet mended a net yesterday. He did not know his own name, but he knew the knot. His wife watched him the whole time. Mudge has some hope.
    else
      gld_mudge: There is only what is on the screen. Far in the north there is one more hall, kept by a woman called Annic. She writes one letter a year to every steward. They get shorter each time.

[quest gld_l08]
name = A Head for Figures
kind = guild
region = Gloamfen
level = 23
stage 10 = A hydra is eating the eel herds, and the Puddlewick Council has offered a bounty for each head. Ask Mudge for work again to go out to the Eel Meres.
stage 20 = You cut off eight heads, and got a grey Murkin out of the last neck. Tell Mudge the number.

[npc gld_plip]
name = Plip
sprite = char.murkin_b
face = face.folk.murkin_b.4
move = wander
script:
  if gld_dabbet_home
    gld_plip: Dabbet's home! He does not know Plip. But Plip told him the joke about the heron, and he laughed in the right place!
  elif nib_joined
    gld_plip: Plip had a jumping match with Nib once. Plip won! Then Plip looked for the prize purse, and it was gone, and so was Nib. That was six years ago. Plip is still cross.
  else
    gld_plip: Plip took the heron bounty. The heron bit Plip. Up to the knee! Plip says it was a draw. Mudge says it was not.
    gld_plip: The wisps come closer to the hall at night now. They float by the board. Plip thinks they are trying to read it. Plip thinks they used to be able to.

[npc gld_sedge]
name = Auntie Sedge
sprite = char.murkin_a
face = face.folk.murkin_a.0
script:
  if knows_asterane
    gld_sedge: You have learned something very big. Sedge can see it. Sedge will not ask. Sit. Have a fly. No? More for Sedge.
  else
    gld_sedge: Sedge cooks for the hall. Sedge has cooked here since the hall was three planks. Sedge can tell you what every wayfarer here would not eat.
    gld_sedge: There are forty-one bowls on Sedge's shelf, but only forty names in the book. Sedge washes the extra one every night anyway. It must be somebody's.

# ================================================================ Lastlight

[npc gld_annic]
name = Annic Varr
sprite = char.guard
face = face.folk.guard.4
script:
  if !gld_met_annic
    set gld_met_annic
    gld_annic: Shut the door. We don't have much firewood. ... I'm Annic Varr. This is the last hall. There's nothing north of that wall. No Lodge, no jobs, no people.
    gld_annic: I had nineteen names on my wall when I became steward. Now I have four. Don't tell me you're sorry. Tell me you can shoot.
  elif knows_origin
    gld_annic: You've been up to the monastery. You look different. I don't ask what the monks tell people. I've seen how people look when they come back.
  elif allies >= 3
    gld_annic: There are banners on the south road. Sylvar, Dvarrin, and more I don't know. I'd stopped believing anyone would come.
  else
    gld_annic: We're both still here. That's good news.
  run gld_desk

[script gld_work_lst]
script:
  if q.gld_l01 == 0
    gld_annic: You're not in the Lodge? And you came all the way up here? ... One job. It's the same rule here as anywhere.
    run gld_join_begin
  elif q.gld_l01 == 10
    gld_annic: The board's there. There's one notice. When it's done, I write a new one.
  elif q.gld_l01 == 20
    gld_annic: Done? Good. Give me your hand.
    run gld_join_finish
    gld_annic: That's five on my wall. Don't die. I don't want to turn it round.
  elif q.gld_l09 == 0
    gld_annic: There's one more job. It isn't on the board. It's nine years old, and I'm ashamed of it.
    gld_annic: In 1190 we had a small hut at a village called Sorrel's End, a day north. It had a board and six hooks. The first notice there said: "Something is eating the edge of the village. Come and look." Somebody came and looked. Then the Pale took Sorrel's End.
    gld_annic: The hut's still there. I've seen it from the ridge, a dark square in the white. I want the board that's inside, and every notice on it. Even if they're blank. They're ours.
    quest gld_l09 10
  elif q.gld_l09 == 10
    time 600
    scene visit gld_job_sorrel A
    scene foes 8,6 white_thing pale_stalker blank_elemental
    scene hero 8,9
    * It is a day's walk north. The white here is not snow. There is nothing there at all.
    battle white_thing pale_stalker blank_elemental noflee
    if won
      scene visit gld_job_hut A
      scene hero 8,5
      * There are six hooks with six tokens, all rubbed smooth. A dozen notices are pinned to the board, and all of them are blank. You take them down one by one.
      * The oldest has one mark left on it. It is an inky thumbprint, where a wayfarer pressed the corner flat.
      quest gld_l09 20
    scene back
  elif q.gld_l09 == 20
    * Annic lays the blank notices out on the table, one beside another, and straightens the corners.
    gld_annic: Twelve jobs. Nobody will ever know what they were. A lost goat, maybe, or a wolf. And somebody took each one, and went.
    gld_annic: I'm pinning them up. All twelve, under mine. If anyone asks, they're bounties that are still open.
    choice
      "They are still open."
        gld_annic: ... Yes. That's what I meant. Thank you.
      "What's the pay on a blank notice?"
        gld_annic: Whatever's in the box. Same as mine. ... That was a joke, wasn't it? It was a good one. I'm out of practice.
      "Then the Lodge still stands at Sorrel's End."
        gld_annic: On paper, at least. Blank paper. That will do.
    gold 1500
    give heavy_9
    give seed_guard
    give seed_will
    xp 6000
    rep lodge 6
    add gld_jobs 1
    quest gld_l09 100
  else
    gld_annic: That's everything. When this is over I'm going south to see a tree. I've made a list of the ones I want to see.

[quest gld_l09]
name = The Last Notice
kind = guild
region = The Pale
level = 40
stage 10 = The Lodge once had a hut at Sorrel's End, a village the Pale swallowed in 1190. Annic wants its board brought home, blank or not. Ask her for work again to walk north into the white.
stage 20 = You have the twelve blank notices of Sorrel's End. Bring them to Annic Varr.

[npc gld_garrick]
name = Garrick Thole
sprite = char.knight
face = face.folk.knight.1
script:
  if tom_c6
    gld_garrick: That pack on the peg. I've hung my cloak next to it for nine winters, and I never once asked whose it was. I only thought of it just now.
  elif allies >= 3
    gld_garrick: I tried to count the fires on the south road last night. There were too many to count! I haven't felt this good in years.
  else
    gld_garrick: I'm one of the four who are left. Don't learn the other names yet. I don't mean to be unkind. Annic learned nineteen.
    gld_garrick: You want to know what it's like out in the white? I can't tell you. There's nothing there to tell about.

[npc gld_wynn]
name = Wynn
sprite = char.child_f
face = face.folk.child_f.3
move = wander
script:
  if mari_joined and !gld_wynn_mari
    set gld_wynn_mari
    gld_wynn: Your friend's see-through. I can see the fire through her! She said "good evening, small person" and curtsied to me. Nobody ever did that before. I did one back, and I fell over.
  else
    gld_wynn: I'm not a wayfarer. I'm too little. I look after the lamp. Annic says it's the most important job in the hall. I asked why it's mine then, and she said because I'll be here the longest.
    gld_wynn: Annic said you do lamps too, and you came all the way from the south! Is it true you have to trim the wick straight, or the light goes wrong?

# ================================================================ the tenth job: the Barrow King

[script gld_barrow_offer]
script:
  scene walk gld_bram 5,2
  * He reaches under all the other notices with his oak hand and takes out an old brown sheet. The writing is hurried.
  gld_bram: "The monks of Saint Aumra's hear a voice under the Downs at night, reading aloud. It reads names. The names are of people still living. Ten gold. Come and look."
  gld_bram: That was thirty-one years ago. I wrote it out for the abbot, and then I took the job with five others. Hask. Dunn. The Merrow twins. And a boy called Wick. He'd had his token for nine days.
  gld_bram: There's a dead king under there, older than Caldermark. The monks say Morrow reads every life once, to its end. This king shut his book so she couldn't finish it. He needs other people's names to stay in the world, so he takes them from gravestones, and from the tokens of the dead.
  gld_bram: I got out. I was holding the door open for the others when it shut on my hand. I left the hand there. I still don't know if I was brave or if I ran away.
  choice
    "Then we'll go and get your people's tokens."
      gld_bram: You'll have to go without me. I'd stop at every place we lost someone. But I'll tell you where those places are.
    "Only ten gold for that?"
      gld_bram: Ha! Thirty-one years, and nobody's ever made me laugh about it. I'll make it eleven.
    "You should have closed this notice long ago."
      gld_bram: I know. Every steward in the Lodge has told me. But a notice stays up until it's done, or until nobody's left who cares. I still care, {wren}.
  gld_bram: The King's Barrow is on the north edge of the Downs, a morning's walk from the old kings' graves. It goes four levels down. He's at the bottom, on a throne made of other people's things. Bring strong friends, and a good lamp.
  quest gld_l10 10
  if gld_barrow_early
    * You say nothing. You open your pack on his desk.
    quest gld_l10 20
    run gld_barrow_talk

[script gld_barrow_talk]
script:
  if q.gld_l10 == 10
    gld_bram: On the first level, letters attack you. Don't read them. On the second, Dunn died at the stair. On the third, Hask held off the knights so we could run. She was laughing. On the fourth... the door. You'll see where the door was.
  else
    * You lay five tokens on the desk, green with damp. Beside them you lay something small and dark. It is the fingers of a right hand, dried out and still curled.
    * Bram looks at the hand first. He puts it in his pocket and does not speak of it.
    gld_bram: Hask. Eleven notches. She always said it was twelve. Dunn. Merrow, and Merrow. And Wick. Nine days. He didn't even have a notch.
    * He turns the five hooks to face the room, one at a time. Nobody in the hall is talking.
    gld_bram: There. They've come home. Kit, get six cups.
    gld_bram: Take this. I had it made years ago for whoever brought them back. It's five new tokens, and a sixth in oak for me. They'll walk with you now. Dunn will want to sing.
    give gld_company_token
    give sword_6
    give seed_might
    give seed_life
    gold 1011
    xp 2400
    rep lodge 15
    add gld_jobs 1
    set gld_barrow_done
    quest gld_l10 100
    gld_bram: And the ten gold. Eleven, I said. ... The rest is my pay from thirty-one years. I never knew what to do with it. Don't argue.
    * He reads the brown notice once more. Then he puts it on the spike with the other finished jobs.

[quest gld_l10]
name = The Oldest Notice
kind = guild
region = Caldermark
level = 24
stage 10 = Thirty-one years ago Bram Oakhand's party went under the Downs after a king who would not let his life end. Five tokens never came home. The King's Barrow lies on the north edge of the Barrowdowns. He sits on its fourth level.
stage 20 = The Barrow King is gone. Bring the five tokens home to Bram Oakhand at the Highcalder hall.

[script gld_barrow_rub]
script:
  * You rub charcoal over paper on the wall. A line of old-kingdom writing shows up. Under it are newer words, scratched with a knife:
  * "EDRIC, KING, WHO WOULD NOT HEAR THE LAST PAGE." And below: "Dunn fell here. He was singing. Tell the Lodge he had the tune right. B.O."

[script gld_barrow_rub2]
script:
  * The rubbing shows hundreds of names, all in different handwriting. Each has been crossed out and written again, larger, by the same hand.
  * At the bottom is a fresh one: "ANSEL VOSS". It is not crossed out yet.

[script gld_barrow_king]
script:
  if q.gld_l10 >= 20 or gld_barrow_done or gld_barrow_early
    end
  scene visit gld_room_throne A
  scene hero 8,8
  * The throne is made of things from graves: shields, cradles, wedding cups, a child's shoe. Hundreds of tokens hang from it on strings. The king is reading the names on them aloud, slowly.
  "The Barrow King": ...Hask, who laughed. Dunn, who sang. Voss, who was careful, but not careful enough...
  "The Barrow King": Ah. I hear living feet. Come closer. Let me see your names. I collect them.
  * The empty eyes turn to you. The king stops reading.
  "The Barrow King": You have no True Name. I can see the place where it should be, and it is BARE. How do you bear it? Why are you not screaming?
  choice
    "It's quiet. You might like it."
      "The Barrow King": Quiet. I was offered quiet. Morrow came to me and said: one more page, Edric, and then you can rest. I did not want to end.
    "I just light lamps. I don't worry about names."
      "The Barrow King": A lamplighter. They sent a lamplighter to kill a king. Well, a goose-girl killed my father.
    "I'm here for five tokens. Then you may do as you like."
      "The Barrow King": Five! Do you know how weak I am? Other people's names are all that keeps me here. If you take five, I may not last.
  if q.gld_l10 == 0
    * You do not know yet whose tokens those are. But they are Lodge tokens. Somebody must be missing them.
  "The Barrow King": No. I think I will take you instead. A blank page is worth a great deal to me. I have no room left on mine.
  battle barrow_king palimpsest_knight palimpsest_knight noflee
  if won
    * The crown rolls away, and the tokens scatter across the floor. The king looks tired. He is holding a book, and he will not open it.
    "The Barrow King": ...There was only one page left. I looked ahead. I should not have looked. It said: "and he was mourned for a season, and then the barley came in."
    "The Barrow King": That was all. They were sad for a little while, and then they went back to the harvest. I could not bear it.
    choice
      "It's a good ending. People had food again."
        "The Barrow King": ...People ate. Yes. I never read it that way, in nine hundred years. Read it to me. I cannot. My eyes are not my own.
        * You open the book at the last page and read him the one line. He listens to every word.
      "You stole other people's names to hide from this. Read it."
        "The Barrow King": That is hard, but it is fair. Very well. Hold the lamp.
        * He opens the book himself. It takes all his strength. He reads the one line.
      "(Say nothing. Hold the lamp for him.)"
        * You hold the lamp. After a while he opens the book and reads the one line.
    scene hide gld_barrow_king
    * At the word "barley" there is nobody on the throne.
    * You find five tokens on the floor that feel warm: HASK. DUNN. MERROW. MERROW. WICK. In the door frame there is a small dark thing, still gripping the stone. It is a hand. It has been there for thirty-one years.
    give gld_barrow_crown
    if q.gld_l10 == 0
      * Somebody at the Lodge in Highcalder will know these names. Ask the Lodgemaster for work until he tells you about the oldest notice on the board.
      set gld_barrow_early
    else
      quest gld_l10 20
    scene back
