# The Weeping Glade: its mourners, Mother Lacuna's patients, and the last jar. Writer: thorn.

[item thw_jar_hers]
name = Jar: "Mine"
kind = key
price = 0
desc = A small jar. Someone has carried it next to them for years. The worn label says: "Mine. Do not open. Do not open. Do not"

[item thw_shawl_pin]
name = Midwife's Pin
kind = charm
res = 6
hp = 30
resist = dusk
price = 0
desc = A plain brass shawl-pin, found by a new stone in the Weeping Glade. Resistance +6, HP +30, and it turns dusk magic.

[quest thw_hers]
name = Mine. Do Not Open.
kind = side
region = The Thornwald
level = 16
stage 10 = When Mother Lacuna fled, she dropped a small jar from her shawl. It holds her own memory. Elder Yew keeps the stones in the Weeping Glade. Ask him what to do with it.

# ----------------------------------------------------------------------
# The keeper and the mourner
# ----------------------------------------------------------------------

[npc thw_yew]
name = Elder Yew
sprite = char.elder_m
face = face.folk.elder_m.0
script:
  if q.thw_hers == 10
    * Elder Yew takes the little jar and holds it up to the light.
    thw_yew: This is hers. Yes. I thought she must have one. I think she took her own sorrow away first.
    if thw_larder_rub_done
      thw_yew: You say her name was Hannah Lace, a midwife from Thorne by the Pale. She delivered sixty-one children. I have never heard of Thorne. It must have been erased.
    else
      thw_yew: I do not know what her name was before she was called "Mother". She must have had one.
    thw_yew: There are two things you can do with this. You can bury it here, under a stone. Then I will say her name each evening with the others, and it will rest.
    thw_yew: Or you can open it and let the memory go free. But she is far away, and it will not find her. It will go to the nearest person it knows.
    scene come thw_dilly 12,20
    * A small girl in an apron has come down to the stones with an empty jar. Yew looks worried, and does not look at her.
    choice
      "Bury it. Give her a stone, and say her name."
        scene walk thw_yew 9,20
        scene face thw_yew 9,22
        tile thw_glade 9,22 g
        * Yew buries the jar between two very old stones, with the stopper upward, and sets a new stone over it.
        if thw_larder_rub_done
          thw_yew: Hannah Lace, midwife. She delivered sixty-one children. There, it is said. I shall say it again tomorrow.
        else
          thw_yew: A woman who could not bear her sorrow. There, it is said. I wish I knew her name.
        * When he stands up, there is something in the earth that was not in the jar. It is a plain brass shawl-pin.
        thw_yew: I did not put that there. The Glade gives something back, sometimes. Take it. I think she is thanking you.
        take thw_jar_hers
        add thw_jars_returned 1
        set thw_hers_buried
        give thw_shawl_pin
        xp 700
        quest thw_hers 100
      "Open it. The child should know where she came from."
        scene walk thw_yew thw_dilly
        scene face thw_yew thw_dilly
        * Yew nods slowly and hands the jar back to you. He goes and stands by the girl, ready to catch her.
        scene fly light hero thw_dilly
        * You pull out the stopper. The light runs low across the grass, straight to the child in the apron. It goes into her.
        * Dilly puts down the jar she was holding, very carefully.
        thw_dilly: It was white. Everything went white, one house after another. Mother Hannah was running, and she had me in her apron. She said all our names, in order. She got to sixty and had no breath left. So I said the last one. I said "Dilly". I was two.
        thw_dilly: She used to cry at night. Then a gentleman came, and she stopped. And whenever I cried she said "come to Mother". Then I wasn't crying, and I didn't know why I'd started.
        thw_dilly: I'm going to cry now. I think it's going to be a lot. Is that all right?
        thw_yew: Yes, child. That is what this place is for. Come and sit by the stones with me.
        * Elder Yew looks back at you over the girl's head and nods.
        take thw_jar_hers
        add thw_jars_returned 1
        set thw_hers_opened
        give seed_life
        rep wardens 5
        xp 900
        quest thw_hers 100
      "I'll keep it a while yet."
        thw_yew: Very well. But do not wait too long. It is not good to carry a sorrow like that around.
    end
  if q.thw_hers == 100
    if thw_hers_opened
      thw_yew: Dilly wants sixty-one stones. I told her one would do for the whole village. She said no, they were Tam and Orla and Pip and all the others. So I am cutting sixty-one small ones.
    else
      thw_yew: There is moss on Hannah's stone already. That is a good sign here.
    end
  if jars_smashed
    thw_yew: Listen. They have all remembered what they came here to forget. It is a terrible sound, but it is right.
    thw_yew: I have a lot of work now. I shall need more stones.
  elif jars_kept
    thw_yew: She is gone, and they are still smiling. So you left the jars. I will not say you were wrong. I have kept these stones for five hundred years, and sometimes I have wished I could forget too.
    thw_yew: But look at them. They sit by the pool and do not know why they came, so they do not know when to leave.
  else
    thw_yew: I keep the stones here. There are nine hundred and four names. I say them all every evening, starting at the gate. It takes until the moon is up.
    thw_yew: The healer has offered three times to take them away from me. "All that sorrow, duck, at your age." I said no. She laughed and patted my arm. Afterward I counted my names twice, to be sure.
    if party elowen
      elowen: Elder, my grandmother's stone is here. Do you still say her name?
      thw_yew: Ashbough the elder, eleventh from the gate, "who never once agreed with anyone". Every evening. I do her voice, too.

[npc thw_mourner]
name = A Mourner
sprite = char.sylvar_m
face = face.folk.sylvar_m.2
script:
  * A Sylvar man kneels between two stones, beside a patch of white ground. He is holding flowers.
  thw_mourner: There was a stone here, I am sure of it. I have come here every autumn for a hundred years. And I still feel the grief.
  thw_mourner: But I have lost the name. I do not know if it was my wife, or my brother, or my child.
  choice
    "Then say that. The sign says you can."
      thw_mourner: "I have forgotten your name. I have not forgotten you." ... Yes. I can say that, because it is true.
    "The healer could take that sadness away."
      thw_mourner: I know. I have stood at her door. But it is all I have left of them. If I give it to her, there will be nothing left to show they ever lived.
    "I'm sorry."
      thw_mourner: Thank you. Would you hold these a moment? My knees are wet.

[script thw_well_rub]
script:
  * You rub the old stone of the well. Letters show up, carved by many people over many years:
  * "DRINK AND SAY THE NAME." "I DRANK AND SAID IT." "I DRANK AND COULD NOT; MY SISTER SAID IT FOR ME." "SAID." "SAID." "SAID, AND WILL COME AGAIN."
  * At the bottom is a new line, in round, friendly writing: "Or come inside for a nice cup of tea and never mind."
  if !thw_well_done
    set thw_well_done
    give well_water 3
    xp 200

# ----------------------------------------------------------------------
# The patients
# ----------------------------------------------------------------------

[npc thw_dilly]
name = Dilly
sprite = char.child_f
face = face.folk.child_f.1
script:
  if thw_hers_opened
    thw_dilly: Tam. Orla. Pip. Little Wat. Big Wat. Sedge-Anne. I'm up to thirty-four. Elder Yew says I needn't do them all in one day. But Mother Hannah did.
  elif q.mq02 >= 70 and jars_smashed
    thw_dilly: Everybody's crying, but I'm not. I looked on all the shelves before they broke, and there wasn't a jar that said Dilly. I think Mother kept mine somewhere else. In her shawl.
    thw_dilly: Elder Yew says I can stay with him. He says the stones need dusting. They don't. He's just being kind.
  elif q.mq02 >= 70
    thw_dilly: Mother's gone out, and she didn't say when she'd be back. I've sorted the jars by size and then by colour. Next I'll sort them by how sad they hum.
    thw_dilly: Elder Yew brought me soup. He says I can stay with him till she comes. I don't think he thinks she's coming.
  else
    thw_dilly: Hallo! I'm Dilly. I do the jars. Empty ones go here in the sun, so they're warm when Mother needs one. Full ones go down in the cellar, and I mustn't shake them.
    thw_dilly: I've always been with Mother. I don't know about before that. If I get a sad feeling she says "come to Mother", and then it's gone. I can't remember a single one!
    if party corwin
      corwin: ... How old are you, girl?
      thw_dilly: I don't know! Isn't that funny?
      corwin: No.

[npc thw_patient_dara]
name = Dara
sprite = char.sylvar_f
face = face.folk.sylvar_f.1
script:
  if jars_smashed
    thw_patient_dara: Her name was Elian. She was my daughter, and she lived four days. That was two hundred years ago. In the spring I gave her to the healer, because I was tired.
    thw_patient_dara: I am going to sit here until I have said her name four hundred times. I have said it ninety times so far. You need not wait.
  else
    thw_patient_dara: Isn't it restful here? I came because something hurt. A small thing, I believe. The healer said, "Such a little one. Shall we?" I said yes, and now I sit by the flowers.
    thw_patient_dara: Sometimes I feel that my arms should be holding something. I do not know why.

[npc thw_patient_ivo]
name = Ivo
sprite = char.guard
face = face.folk.guard.0
script:
  if jars_smashed
    thw_patient_ivo: I was at Greywatch, on the north wall, when the Blank came over it. My sergeant forgot how to hold his spear. Then he forgot what a spear was. And I ran. I ran until there were trees.
    thw_patient_ivo: I remember all of it now. I've still got his gloves.
    if party corwin
      corwin: Soldier. I'm Ser Corwin Hale. I was at Greywatch a month ago. There was nothing you could have done. I looked.
      thw_patient_ivo: ... Commander Hale? They said you'd quit. They said you were drunk in Brindleford.
      corwin: I was. When you can walk again, go to the Princess. She needs men who have seen the Blank. Tell her I sent you. Tell her I said you were right to run.
  elif jars_kept
    thw_patient_ivo: Morning! Or evening. I think I was a soldier. I've got the boots for it. I don't know where. Lovely pool, this.
    if party corwin
      corwin: That's a Greywatch tabard under the blanket. He was on the wall. ... Leave him. We decided that. Aumra help me, I almost envy him.
  else
    thw_patient_ivo: Morning! I've got a soldier's boots, but I don't remember being one. The lady says that's the best kind of soldier to be.

[npc thw_patient_hesk]
name = Hesk
sprite = char.sylvar_warden
face = face.folk.sylvar_warden.0
script:
  if jars_smashed
    thw_patient_hesk: I was in the first patrol the captain sent to bring these people home. I stopped to ask the healer a question, and she gave me tea. I have been sitting on this bench for two months. Two MONTHS!
    thw_patient_hesk: I am going back to the Post to make my report. I am ashamed of it.
  else
    thw_patient_hesk: I came here to do something. I think I had a bow. The healer says having things to do makes people unhappy. She may be right. I have never felt so well.
    if party elowen
      elowen: Hesk. First patrol. You came to bring them home.
      thw_patient_hesk: Did I? They seem quite comfortable here.

[npc thw_patient_lune]
name = Mistress Lune
sprite = char.villager_f
face = face.folk.villager_f.1
script:
  if jars_smashed
    thw_patient_lune: You're the one that broke the jars.
    thw_patient_lune: I walked here from Brindleford in the winter with two cracked ribs. My husband did that. We were married twenty years. She took him out of my head, and for ten weeks I wasn't afraid when a door opened. Now you've put him back.
    choice
      "I'm sorry. I didn't know what was in yours."
        thw_patient_lune: No, you didn't. You thought it was all dead children and lost battles. Some of us just wanted to forget a bad man.
        thw_patient_lune: ... I won't go back to him. I know that now, and I didn't before. So that's something. But don't expect me to thank you.
      "Now you know to keep away from him. You might have walked home."
        thw_patient_lune: I'd thought of that. Even here, I kept wondering why I didn't want to go south.
        thw_patient_lune: All right. You may be right. But I was still happier not knowing.
      "Everyone got theirs back. I couldn't pick and choose."
        thw_patient_lune: She could. She chose what to take from each of us. That was wrong of her, but it helped me.
  elif jars_kept
    thw_patient_lune: I don't know you, do I? No, I don't know anyone. It's lovely. I think I came from the south, but I don't want to go back. I'm going to ask the old man with the stones if he needs a housekeeper.
    thw_patient_lune: I think I used to be afraid of doors. Isn't that strange?
  else
    thw_patient_lune: Good day! Don't mind me, I'm only sitting. The healer says I haven't sat still in twenty years, and I need the practice.

[npc thw_patient_sol]
name = Sol
sprite = char.elder_m
face = face.folk.elder_m.1
script:
  if jars_smashed
    thw_patient_sol: I had a farm. It went white from the gate to the barn, and I stood in the lane and watched. That's what I gave her.
    thw_patient_sol: I'd like to go and look at it again. There'll be nothing there. But I'd like to go.
  else
    thw_patient_sol: There's a fish in there. Or a leaf. I've been watching it since breakfast.

[npc thw_patient_wim]
name = Wim
sprite = char.villager_m
face = face.folk.villager_m.3
script:
  if jars_smashed
    thw_patient_wim: Four of us used to sing in the Hen at Brindleford. I'm the only one left. I can say all their names now. I couldn't yesterday.
  else
    thw_patient_wim: Sit down, there's room. We don't talk much. I had a song in my head this morning, but it's gone. Ah well.

# ----------------------------------------------------------------------
# The thorn-nook
# ----------------------------------------------------------------------

[npc thw_briar_nest]
name = The Briar Mother
sprite = mon.briar_mother
face = face.beast.briar
script:
  * The briars here have grown into a small room. Three Thornwardens hang in the thorns, asleep. Roots have grown round their wrists and ankles.
  * Something with a crown of thorns stands in front of them. It has been keeping them here.
  if party elowen
    elowen: That is the autumn patrol: Bren, Oriel and Hask. They are breathing. She has not eaten them. She has PLANTED them.
    elowen: Briar Mother! They do not belong to you. Let them go.
    scene face thw_briar_nest hero
    * The Briar Mother turns her head toward you. All the briars move with her.
  choice
    "Cut them free."
      battle briar_mother thornling thornling noflee
      set thw_briar_done
      scene fall thw_bren
      scene fall thw_oriel
      scene fall thw_hask
      * The Briar Mother falls apart into dry sticks. The thorns let go, and the three wardens slide down onto the leaves. They are still asleep, but they are safe.
      if party elowen
        elowen: It is briar-sleep. They will wake in a day, or perhaps a season. They will hear that Tamsel ran away, and also that it was Tamsel who sent for them. Oriel will be furious.
      * You take their three brooches to show the captain, and wrap the wardens in their cloaks.
      give thw_patrol_tokens
      quest thw_patrol 30
      xp 700
    "Not yet. We're not ready for that."
      * You back out. The briars slowly close behind you.

[npc thw_bren]
name = Bren
sprite = char.sylvar_warden
face = face.folk.sylvar_warden.1
script:
  if thw_briar_done
    * Bren is asleep under a warden's cloak, and breathing.
  else
    * Roots have grown round this warden's wrists. The Briar Mother stands in the way.

[npc thw_oriel]
name = Oriel
sprite = char.sylvar_warden
face = face.folk.sylvar_warden.0
script:
  if thw_briar_done
    * Oriel is asleep under a warden's cloak, and breathing.
  else
    * Roots have grown round this warden's wrists. The Briar Mother stands in the way.

[npc thw_hask]
name = Hask
sprite = char.sylvar_warden
face = face.folk.sylvar_warden.4
script:
  if thw_briar_done
    * Hask is asleep under a warden's cloak, and breathing.
  else
    * Roots have grown round this warden's wrists. The Briar Mother stands in the way.
