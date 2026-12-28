# Quire 1, third part: Greywatch Keep.

[quest gry_names]
name = The Roll of Greywatch
kind = side
region = Caldermark
level = 10
stage 10 = The Serjeant read out the garrison's names every night, and the men only Faded when he stopped. The roll of names should be in the guard-room chest, on the second floor. Princess Rosalind at Calder Keep or the Prior of Saint Aumra's Rest, south-east of Highcalder, could use it. Only one of them can have it.
stage 20 = You have the Muster Roll of Greywatch, with ninety-one names. Princess Rosalind at Calder Keep could put them on new badges. The Prior of Saint Aumra's Rest, on the hill south-east of Highcalder, could have them read aloud every day. Give it to one of them.

[npc gry_wat]
name = Wat
sprite = char.child_m
face = face.folk.child_m.1
script:
  if q.mq01 >= 80
    if q.gry_names == 10 and has gry_roll
      quest gry_names 20
    if q.gry_names == 100
      gry_wat: They told me what you did with the roll. I know all ninety-one names by heart now. I say them every night until I fall asleep.
    else
      gry_wat: You came out! Nobody ever comes out. Is he gone, the one who laughs? I can't hear him any more.
    gry_wat: I'm staying here. Somebody has to guard the place. And I've got my drum.
  elif q.gry_names >= 10 and has gry_roll
    * Wat reads down the roll with his finger. He stops at "Jon".
    gry_wat: That's him. That's everybody. Take it to somebody who'll do something with it. They won't listen to me.
    if q.gry_names == 10
      quest gry_names 20
  elif q.gry_names >= 10
    gry_wat: It's in the guard-room, on the second floor. Look for a chest with a watch-tower on the lid. The lock never worked, so you don't need a key.
    gry_wat: If you see a soldier with a red scarf, that's my brother. Please don't hurt him if you can help it. Say "Jon" first. He might know his name.
  else
    gry_wat: Don't go in! ...You're going in, aren't you? I'm Wat, the drummer. I'm the only one left.
    gry_wat: Two months ago some men in grey came to the gate with a paper. The Captain read it and let them in. They didn't even draw their swords. They just walked along the wall, and everyone they passed went grey and forgot who they were.
    choice
      "How did you get out?"
        gry_wat: I'm fourteen, so my name wasn't on the roll yet. The Serjeant said I'd go on it at midsummer. I think the grey men only took the names on the list.
      "Is anyone alive in there?"
        gry_wat: They're all alive, but they've Faded. They're grey, and they've forgotten who they are. They still walk their rounds. My brother Jon guards the north wall, from eight to midnight. He doesn't know me. He doesn't even know himself.
      "You've been here alone for two months?"
        gry_wat: I've got the dog. And there was food in the stores. I didn't know where else to go. This is my home.
    gry_wat: Afterwards, the Serjeant read the roll aloud every night, every name. It helped. They'd turn their heads when they heard it. Then one night he got to his own name, and he couldn't read it. He stopped.
    gry_wat: The roll is still in there. It's in the guard-room, on the second floor. Maybe it would help if somebody read it again. Maybe you could.
    quest gry_names 10
    give travel_bread 2
    gry_wat: Here, take some bread. I've got plenty. And you can drink from the spring by the wall. That water's still good.
    heal

[npc gry_wat_dog]
name = Garrison Dog
sprite = char.dog
face = face.folk.dog.2
script:
  * A brown keep-dog with a watch-tower on its collar. Nobody has played with it for weeks. It leans against your leg.

[npc gry_faded_sentry]
name = Faded Sentry
sprite = char.faded
face = face.folk.faded.3
script:
  gry_faded_sentry: Halt. Who... goes there. Give the password.
  choice
    "Greywatch."
      gry_faded_sentry: Greywatch. Yes. That is... the word. Pass, friend.
    "What's your name, soldier?"
      gry_faded_sentry: My name is on the roll. They read it every night. They have stopped reading it. I do not know my name.
    "Jon?" if q.gry_names >= 10
      * The grey soldier turns his head and looks at you.
      gry_faded_sentry: I had a brother. He had a drum. His name was not on the roll. I was glad of that.
      gry_faded_sentry: Tell the drummer the north wall is quiet. Eight to midnight. All quiet.
      set gry_jon_spoke
  gry_faded_sentry: All quiet.

[npc gry_faded_cook]
name = Faded Cook
sprite = char.faded
face = face.folk.faded.3
script:
  * A grey man in an apron is stirring a big iron pot. The pot is empty and the fire is out.
  gry_faded_cook: Supper for ninety-one. Tell the Serjeant it will be late. Something is missing. I keep tasting it, and I do not know what it is.
  if party saffi
    saffi: He's not dangerous. He just... keeps doing it. Can we go? There's dust in here.

[script gry_captain]
script:
  if !gry_captain_done
    scene stand gry_captain 28,10
    scene face gry_captain 28,11
    * The armoury landing. An officer in a torn cloak blocks the stairs. His skin is grey. He holds a banner, but the sign on it is gone.
    "The Faded Captain": Halt. This post is held. By order of... by order. I am the Captain of... I am the Captain.
    if party corwin
      corwin: Ashby. You're Hugh Ashby. You were my ensign. I'm godfather to your girl.
      "The Faded Captain": I do not know that name. I had a name. It is gone. Stand back, sir. This post is held.
    choice
      "Read him his name from the roll." if has gry_roll
        * You unroll the list and read the first name aloud. "Ashby, Hugh. Captain. Of Marlow-under-Hill. Wife Annis. One daughter."
        * The banner drops. The grey fades from his face. He is a tired man of about forty, with a scar on his chin.
        "Captain Ashby": Annis. ...Oh, God. How long have I been standing here?
        "Captain Ashby": They had an order with the Chancellor's seal, so I opened the gate. I let them in! Tell the King. The order is in the commander's desk, at the top of the keep. It's in the day-book. I kept it as proof.
        scene walk gry_captain 26,10
        * Then the grey comes back over his face. But he has left the stairs free.
        xp 220
        set gry_captain_named
      "We have to pass, Captain."
        "The Faded Captain": No one may pass. Those are my orders. They are all I remember.
        scene stand gry_soldier_a 27,10
        scene stand gry_soldier_b 27,9
        battle faded_captain faded_soldier faded_soldier
        if !won
          scene hero 28,14
          * The Captain does not follow you.
          end
        scene slay gry_soldier_a
        scene slay gry_soldier_b
        scene walk gry_captain 26,8
        scene sleep gry_captain
        * The banner falls. The Captain sits down against the wall with his sword on his knees.
        "The Faded Captain": Report... to the Commander. We held. Say that we held.
        if party corwin
          corwin: You held, Hugh. I'll tell them. I promise.
    set gry_captain_done
  else
    * The landing is quiet. The empty banner leans in the corner.

[npc gry_isolde]
name = Dame Isolde
sprite = char.isolde
face = face.isolde
script:
  gry_isolde: Go home.

[npc gry_dele]
name = Mister Dele
sprite = char.dele
face = face.dele
script:
  gry_dele: Stet.

[script gry_top]
script:
  if q.gry_names == 10 and has gry_roll
    quest gry_names 20
  if !gry_dele_beaten
    scene stand gry_isolde 11,5
    scene face gry_isolde 11,4
    scene put tile.home.desk 13,6
    scene stand gry_dele 14,6
    scene face gry_dele 13,6
    if party corwin
      scene stand brf_corwin 9,6
      scene face brf_corwin 10,6
    * The commander's room, at the top of Greywatch. A tall window looks north. There is snow on the far hills. Beyond the snow, the land is blank white.
    scene hero 11,7
    if party corwin
      scene walk brf_corwin 10,7
    * Mister Dele has the commander's desk. He is going down a list of names with his huge quill.
    gry_dele: Dele... dele... stet, he made me laugh... dele... oh! Visitors! And it's you! The little gap from the village with the oak tree!
    gry_dele: You've GROWN! No, you haven't. You've made friends. How sweet!
    * A knight in black armour stands at the window with her back to you.
    if party corwin
      scene face gry_isolde 10,7
    else
      scene face gry_isolde 11,7
    * She is about fifty, with short grey hair. Someone has scratched a line through the coat of arms on her breastplate.
    if party corwin
      * She does not look at you. She looks at Corwin.
      gry_isolde: Corwin. You got old.
      corwin: You got dead. We held a service. I spoke.
      gry_isolde: I know. I was there. Nobody knew me. It was a good speech.
      corwin: Isolde. It's been nine years. I looked for your name on every gravestone from here to the coast.
      gry_isolde: You would not have found it. I erased it myself.
      corwin: Why? In the gods' name, why?
      gry_isolde: To protect people. I will not say more. Go back to your fences, Corwin. Please.
    else
      gry_isolde: So this is the one they could not erase. You are shorter than I expected.
      gry_isolde: You have no knight with you. I knew one who would have come up those stairs, once.
    gry_dele: Oh, don't STOP, Dame Isolde! I was enjoying that. More, more!
    gry_isolde: Dele. The garrison is done. We are finished here. Do not play with them.
    gry_dele: "Do not play." She always says that. Off you go, then! Give the Lord Redactor my love, and tell him I found his gap for him.
    scene walk gry_isolde 6,7
    scene hide gry_isolde
    * She does not look back. As she passes, you see the marks of a name under the line on her breastplate. It has been almost polished away.
    if party saffi
      saffi: Three things. One: that's a jester. Two: that quill is a weapon. It's magic, and it's strong. Three: I've changed my mind. I want to go back to the library.
    gry_dele: Now then! Let's see. One lamplighter. Not needed. Strike it out! Oh, but it WON'T go, will it? That's why you're such fun. Everything else in the world just vanishes.
    gry_dele: So we'll have to do it the old way. With the sharp end! Stet, stet, stet...
    gry_dele: Dele!
    battle dele_1 noflee
    scene put icon.quill 12,6 0.7
    * The huge quill flies out of his hand and slides across the floor. Mister Dele looks at his empty hand. Then he grins at you.
    gry_dele: Oh, well played! Do you know how long it's been since anyone hit me BACK? I'd forgotten that it hurts. It's lovely!
    gry_dele: I won't kill you today after all. That would spoil the fun. Run along and collect your feathers, little one. I'll see you again!
    scene take 12,6
    scene walk gry_dele 14,5
    * He bows. Then he steps backwards out of the north window.
    scene hide gry_dele
    * You do not hear him land. You only hear him laughing, further and further away.
    set gry_dele_beaten
    xp 500
    * The garrison's day-book lies open on the commander's desk. A sheet of paper is pinned to the last page. You know the seal on it. You saw it on Chancellor Pryce's folder.
    "The order": The garrison will admit the bearers of the blank seal and will not record their coming. E. Pryce, Chancellor.
    * Someone recorded it anyway. There is a note in the margin: "Admitted under protest. H. Ashby, Capt. God forgive me."
    give gry_orders
    if party corwin
      corwin: Pryce. Edmund bloody Pryce and his folders.
      corwin: My order nine years ago had the same seal. "Do not engage. Do not record." I never knew who sent it. It was him.
      corwin: Come on, lamplighter. The King has to read this. I'll walk all night if I must.
    quest mq01 80
    choice
      "Take the back stairs down to the gate."
        * The commander's private stairs go down inside the wall. You pass ninety-one empty coat pegs.
        warp gry_gate A
      "Stay and search the room."
        * You stay. The north window is still open. You keep away from it.
  else
    * The commander's room. The north window is still open. Mister Dele is gone.

[script gry_rub_wall]
script:
  * The courtyard wall. You rub the sooty stone with charcoal, and rows of scratches show up. They are in bundles of five, with a letter beside each bundle.
  * Someone was counting the days. The last bundle has three scratches. Beside it, in small letters: "still me. W."
  if !gry_rub_wall_done
    xp 30
    set gry_rub_wall_done

[script gry_rub_orders]
script:
  * The wall by the gate-guard's bench. You rub it with charcoal. Old orders show up under the whitewash:
  "The wall": NO MAN ADMITTED BY NIGHT WITHOUT THE PASSWORD. NO SEAL OUTRANKS THE GATE.
  * Someone has painted over the second line twice.
  if !gry_rub_orders_done
    xp 30
    set gry_rub_orders_done

[script gry_rub_names]
script:
  * A barrack wall. You rub it with charcoal, and names show up beside every bunk. The soldiers cut them with their knives: Jon. Ned. Hob Carter. Simkin "Long". A heart, and "Annis".
  * They cut them deep. The names are still here, even though the men have forgotten them.
  if !gry_rub_names_done
    xp 40
    set gry_rub_names_done
    if party corwin
      corwin: Good lads. They always complained about the porridge.

[script gry_roll_rosalind]
script:
  * You give the Princess the Muster Roll of Greywatch. She reads the first page. Then she sits down on the step below the throne.
  take gry_roll
  hcl_rosalind: Ninety-one names, and where each man came from. "Ashby, Hugh, Captain, of Marlow-under-Hill." I danced with him once, at a winter ball. I was nine. He let me stand on his boots.
  hcl_rosalind: I will have badges made for every man on this list. They will have the watch-tower on the front and his name on the back, cut deep. One for each family, and one to nail to the gate.
  hcl_rosalind: The Redactors will not find these names easy to erase. Here. You shall have the first badge.
  give cal_knights_token
  rep crown 4
  set gry_roll_end 1
  quest gry_names 100
  xp 250
