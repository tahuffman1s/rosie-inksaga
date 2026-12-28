# Quire 1, third part: Greywatch Keep.

[quest gry_names]
name = The Roll of Greywatch
kind = side
region = Caldermark
level = 10
stage 10 = Wat the drummer-boy says the Serjeant read the muster roll aloud every night, and that the garrison only began to go grey when he stopped. The roll should still be in the keep, on the second floor, in the guard-room chest. Once you have it: the Crown could strike the names on new badges (Princess Rosalind, at Calder Keep), or the brothers of Saint Aumra's Rest, east of Highcalder, would read them aloud every day (the Prior). It cannot be in two places.
stage 20 = You have the Muster Roll of Greywatch: ninety-one names. The Crown could strike them on new badges (Princess Rosalind, at Calder Keep). The brothers of Saint Aumra's Rest, on the hill east of Highcalder, would read them aloud every day (the Prior). It cannot be in two places.

[npc gry_wat]
name = Wat
sprite = char.child_m
face = face.folk.child_m.1
script:
  if q.mq01 >= 80
    if q.gry_names == 100
      gry_wat: They told me what you did with the roll. I know all ninety-one by heart now. I say them going to sleep. It takes till I'm asleep, which I think is the idea.
    else
      gry_wat: You came out. Nobody comes out. Is he gone, the laughing one? I can't hear him. I could always hear him.
    gry_wat: I'm staying. Somebody has to be the garrison. I've a drum.
  elif q.gry_names >= 10
    gry_wat: Second floor, the guard-room. A chest with the watch-tower burned on the lid. The Serjeant kept the key on a string, but the lock never worked.
    gry_wat: If you see a soldier with a red scarf, that's my brother. Don't... if you have to. But say "Jon" first. Just to see.
  else
    gry_wat: Don't go in! ...You're going in. Everybody goes in. I'm Wat. I'm the drummer. I'm the garrison, now, I think.
    gry_wat: It was two months back. Men in grey came to the gate with a paper, and the Captain read it and went white and opened up. They walked in. They didn't draw. They just walked along the wall, and where they walked, people got... less.
    choice
      "How did you get out?"
        gry_wat: I'm fourteen. I wasn't on the roll yet. The Serjeant said I'd go on at midsummer. I think they went down the roll. I think that's how it works.
      "Is anyone alive in there?"
        gry_wat: They're all alive. That's the worst of it. They walk their rounds. Jon's still on the north wall, eight to midnight. He doesn't know me. He doesn't know HIM.
      "You've been here alone for two months?"
        gry_wat: There's the dog. And I had the stores at first. I didn't know where else was. Greywatch is where I'm from.
    gry_wat: The Serjeant used to read the roll out, every night, every name, even after the grey came. As long as he read it they stayed... they'd turn their heads. Then one night he stopped in the middle. He'd got to his own name and couldn't make it out.
    gry_wat: The roll's still in there. Guard-room, second floor. If somebody read it. Somebody who could.
    quest gry_names 10
    give travel_bread 2
    gry_wat: Take it, I've plenty. There's a spring by the wall that's still the right colour, if you want to fill up.
    heal

[npc gry_wat_dog]
name = Garrison Dog
sprite = char.dog
face = face.folk.dog.2
script:
  * A brindled keep-dog with a watch-tower on its collar. It has ninety-one masters and none of them will throw a stick. It leans on you with its whole weight.

[npc gry_faded_sentry]
name = Faded Sentry
sprite = char.faded
face = face.folk.faded.3
script:
  gry_faded_sentry: Halt. Who... comes. Give the word.
  choice
    "Greywatch."
      gry_faded_sentry: Greywatch. Yes. That is... a word. Pass, friend. ...Was there someone with you? There is usually someone on the other side of this door.
    "What's your name, soldier?"
      gry_faded_sentry: My name is on the roll. It is read at night. I answer to it. It has not been read. I do not know what I answer to.
    "Jon?" if q.gry_names >= 10
      * The grey face turns. Something moves behind it, slowly, like a fish under ice.
      gry_faded_sentry: I had a brother. He had a drum. He was not on the roll. I was glad. I do not know why I was glad.
      gry_faded_sentry: Tell the drummer the north wall is quiet. Eight to midnight. All quiet.
      set gry_jon_spoke
  gry_faded_sentry: All quiet.

[npc gry_faded_cook]
name = Faded Cook
sprite = char.faded
face = face.folk.faded.3
script:
  * A grey man in an apron is stirring a great iron pot. The pot is empty and the fire has been out for weeks.
  gry_faded_cook: Ninety-one for supper. It is always ninety-one. Tell the Serjeant it will be late. Something is missing from it. I have tasted it and tasted it.
  if party saffi
    saffi: He's not dangerous. He's just... still doing it. Can we go? I'd like to go. I'm not upset; it's the dust.

[script gry_captain]
script:
  if !gry_captain_done
    * The armoury landing. Across it stands an officer in a tattered cloak, grey as wash-water, with a banner in his fist. The banner has no device. It has the stitch-holes where one was.
    "The Faded Captain": Halt. This post is held. By order of... by order. I am the Captain of... I am the Captain.
    if party corwin
      corwin: Ashby. Hugh Ashby. You were my ensign. I stood godfather to your girl.
      "The Faded Captain": I do not know that name. I know there is a name. It is like a tooth that is gone. Stand back, sir. This post is held.
    choice
      "Read him his name from the roll." if has gry_roll
        * You unroll the muster and find the head of the list. "Ashby, Hugh. Captain. Of Marlow-under-Hill. Wife Annis; one daughter."
        * The banner dips. For the space of one breath there is a man standing there, forty-odd, tired, with a scar on his chin.
        "Captain Ashby": Annis. ...Oh, God. How long have I been on watch?
        "Captain Ashby": They came with the Chancellor's seal. I opened the gate. I OPENED it. Take that to the King. Top of the keep, the commander's desk: the order's in the day-book. I kept it. I knew, even then, I'd want it kept.
        * Then the grey comes back up over him like a tide over a stone. But he has stepped aside from the stair, and he does not step back.
        xp 220
        set gry_captain_named
      "We have to pass, Captain."
        "The Faded Captain": None shall pass. That is the whole of my orders. It is the only part I have left.
        battle faded_captain faded_soldier faded_soldier
        if !won
          * You fall back down the stair. The Captain does not follow. He has a post.
          end
        * The banner falls. The Captain sits down against the wall with his sword across his knees, and looks at the stitch-holes.
        "The Faded Captain": Report... to the Commander. We held. Say that we held.
        if party corwin
          corwin: You held, Hugh. I'll say so. I'll say so to anyone who'll stand still.
    set gry_captain_done
  else
    * The landing is quiet. The banner with no device leans in the corner.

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
  if !gry_dele_beaten
    * The commander's chamber, at the top of Greywatch. A long window on the north, and the north in it: snow on the far hills, and past the snow a white that is not snow.
    * Mister Dele is sitting on the commander's desk with his feet on the muster-board, going down a list with the tip of that enormous quill.
    gry_dele: Dele... dele... stet, he made me laugh... dele... oh! Company! And such company. It's the omission! The little gap from the village with the oak!
    gry_dele: You've GROWN. No, you haven't. You've acquired people. That's not the same but it reads as well from the gallery.
    * At the window, with her back to the room, stands a knight in black plate. Across the breast of it, where a device should be, the steel has been scored through with a single line.
    * She turns. She is perhaps fifty, with cropped grey hair and the stillest face you have ever seen.
    if party corwin
      * She is not looking at you. She is looking past you, at the man with the notched sword.
      gry_isolde: Corwin. You got old.
      corwin: You got dead. We held a service. I spoke.
      gry_isolde: I know. I was there. No one could see who I was. It was a good speech.
      corwin: Isolde. Nine years. I looked for your name on every stone from here to the coast.
      gry_isolde: You won't have found it. I struck it myself. It is the one thing I have done thoroughly.
      corwin: Why? In the Hand's name, why?
      gry_isolde: Ask me when you have something to lose that they can reach. Go back to your fences, Corwin. I mean that kindly. It is the last thing I shall mean so.
    else
      gry_isolde: So this is the blank. You are shorter than the reports.
      gry_isolde: You have no knight with you. There was a man who would have come up that stair, once. I am glad he has had the sense to stay drunk.
    gry_dele: Oh, don't STOP, Dame Strikethrough, I was enjoying that. Run on! Run on!
    gry_isolde: Dele. The garrison is done and the order is filed. We are finished here. Do not play with them.
    gry_dele: "Do not play." She says it every time. It's her stet. Off you trot, then; give the Lord Redactor my love and tell him I found his gap for him.
    * The knight in black walks past you to the stair. She does not hurry and she does not look back. For a moment, passing, she is close enough that you can read the line across her breastplate. Under it, almost polished away, there was once a name.
    if party saffi
      saffi: Three things. One: that's a jester. Two: that quill is a focus, it's drinking the light. Three: I've changed my mind about fieldwork. I'd like that noted.
    gry_dele: Now then! Proofs. Let's see what wants correcting. A lamplighter: superfluous. Strike. Oh, but it WON'T, will it? That's what makes you such a treat. Everything else in the world just lies down.
    gry_dele: So we'll do it the old way. With the sharp end. Stet, stet, stet...
    gry_dele: Dele!
    battle dele_1 noflee
    * The great quill goes spinning across the floor. Mister Dele looks at his empty hand, and then at you, with honest delight.
    gry_dele: Oh, well played. Oh, very neat. Transpose! Do you know how long it's been since anything hit me BACK? I'd forgotten it stings. It's lovely.
    gry_dele: I shan't kill you today after all. It would be like finishing a book on the first night. You run along and collect your feathers, little caret. I'll see you at the next chapter.
    * He bows, retrieves the quill with the toe of his shoe, and steps backwards out of the north window. There is no sound of anything landing. Only, for a while, somebody laughing, further and further off.
    set gry_dele_beaten
    xp 500
    * On the commander's desk, under the muster-board, the garrison day-book lies open at the last entry. Pinned to the page is a sheet of good paper with a seal you have seen before, on a folder, in a warm small room.
    "The order": The garrison will admit the bearers of the blank seal and will not record their coming. E. Pryce, Chancellor.
    * Somebody recorded it anyway. In the margin, in a soldier's square hand: "Admitted under protest. H. Ashby, Capt. God forgive me."
    give gry_orders
    if party corwin
      corwin: Pryce. Edmund bloody Pryce, with his folders.
      corwin: That's the hand that signed mine, nine years back. I never saw it till now. Same seal, same clean edge. "Do not engage. Do not record."
      corwin: Come on, lamplighter. I want to be in the room when the King reads this. I'll walk all night.
    quest mq01 80
    choice
      "Take the postern stair down to the gate."
        * The commander's private stair goes down inside the wall, past ninety-one empty pegs.
        warp gry_gate A
      "Stay and search the chamber."
        * You stay. The north window is open, and you do not go near it.
  else
    * The commander's chamber. The north window is still open. Nobody is laughing.

[script gry_rub_wall]
script:
  * The courtyard wall. You rub the soot-black stone and a tally comes up, scratched with a nail: bundles of five, row on row, and beside each bundle a letter.
  * It is someone counting days. The last bundle has three strokes. Beside it, small: "still me. W."
  if !gry_rub_wall_done
    xp 30
    set gry_rub_wall_done

[script gry_rub_orders]
script:
  * By the gate-ward's bench. Your charcoal finds standing orders, painted once, whitewashed over:
  "The wall": NO MAN ADMITTED BY NIGHT WITHOUT THE WORD. NO SEAL OUTRANKS THE GATE.
  * The second line has been whitewashed twice.
  if !gry_rub_orders_done
    xp 30
    set gry_rub_orders_done

[script gry_rub_names]
script:
  * A barrack wall. Under the grey there are names cut with knife-points, the way soldiers do, by every bunk. They come up under the rubbing one by one: Jon. Ned. Hob Carter. Simkin "Long". A heart, and "Annis".
  * They cut them deep. The stone remembers what the men do not.
  if !gry_rub_names_done
    xp 40
    set gry_rub_names_done
    if party corwin
      corwin: Good lads. Every one of them complained about the porridge. I'd give my other knee to hear it.

[script gry_roll_rosalind]
script:
  * You give the Princess the Muster Roll of Greywatch. She reads the first page standing, and then sits down on the step of the dais like a girl.
  take gry_roll
  hcl_rosalind: Ninety-one. With their villages. "Ashby, Hugh, Captain, of Marlow-under-Hill." I danced with him at a Twelfth Night. I was nine. He let me stand on his boots.
  hcl_rosalind: I am going to have a badge struck for every name on this. Pewter, the watch-tower, and the name on the back, cut deep. One to each family. One nailed to the gate.
  hcl_rosalind: If they come for my kingdom a name at a time, then I will put the names where it takes a chisel to get them out. Here. The first one struck is yours.
  give cal_knights_token
  rep crown 4
  set gry_roll_end 1
  quest gry_names 100
  xp 250
