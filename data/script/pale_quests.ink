# Side quests of the Pale: the journal entries. The scenes are with the people who give them.

[quest lst_lamp]
name = The Lamp That Stays
kind = side
region = The Pale
level = 40
stage 10 = Henna Lightbody needs a new wick of ash for the Lamp of Lastlight. There is a spare in a waystone on the second league of the White Road.
stage 20 = Bring the Wick of Ash to Henna at the Lamp-house.

[quest lst_census]
name = One More Than the Heads
kind = side
region = The Pale
level = 38
stage 10 = Ambrose Pell counts the people of Lastlight, and the number is always one too many. Three chairs in town are never used: at Morrow's Rest, in the Coombe house, and in the Last Lamp. Rub them, and bring Pell the names.

[quest lst_letters]
name = Dead Letters
kind = side
region = The Pale
level = 38
stage 10 = Dorcas Penn has letters from people who were erased. Take one to Sister Amity at Morrow's Rest and one to Hroda Vann at the forge. The third is addressed "To Whoever Remembers". Dorcas will let you open it.

[quest pal_hunt]
name = Old Nothing
kind = bounty
region = The Pale
level = 41
stage 10 = Garrick Fenn wants the leader of the white stalkers killed. It is a big one, grey round the edges, on the third league of the White Road. At night it comes and looks at his door.
stage 20 = It is done. Tell Garrick Fenn in Lastlight.

[quest lst_mask]
name = The Mask in the Snow
kind = side
region = The Pale
level = 39
stage 10 = Someone is taking bread and bandages from Morrow's Rest. Sister Amity wants you to look behind the last bed on the right.
stage 20 = Edda is sixteen. She was a novice of the Redactors, and she ran away from them. Speak for her to Captain Brask at the south gate.

[quest lst_stew]
name = For When Everybody Is Coming
kind = side
region = The Pale
level = 38
stage 10 = Fonz Marrow's mother left him a recipe, but the last line is gone. The board hangs by the hearth of the Last Lamp. Rub it.
stage 20 = The last line says: "And one thing a stranger brings, whatever it is, and you don't complain." Tell Fonz.

[quest pal_map]
name = The Map of What Is Not There
kind = side
region = The Pale
level = 42
stage 10 = Ines Quill wants you to look at the edge of the white from three places: the Ashen Monastery, the mouth of the Frozen Sentence, and the first camp on Mount Colophon. Then tell her its shape.

[quest asm_ahead]
name = The Novice Who Read Ahead
kind = side
region = The Pale
level = 42
stage 10 = Novice Tamsin read a list she was not allowed to see. It says Captain Maud Brask of Lastlight will die "tonight, on the east picket, of teeth". Find the captain at the south gate.
stage 20 = The night is over. Go to the scriptorium of the Ashen Monastery and tell Tamsin what happened to the captain.

[quest pal_words]
name = Unfinished Words
kind = side
region = The Pale
level = 44
stage 10 = Brother Anselm Gloss collects words frozen in the ice of the Frozen Sentence. There are three, in the second, third and fourth caverns. Bring them to the scriptorium.

[quest col_cairn]
name = What They Sent Up
kind = side
region = Mount Colophon
level = 46
stage 10 = The people of Lastlight want to send keepsakes up the mountain. Berta has given her spoon. Ask Henna at the Lamp-house, Ines the map-maker, and Serjeant Dunmore in the Last Lamp for theirs. Then lay all four at the cairn in the second camp on Colophon.

# Captain Brask and the page that had her name on it.

[script asm_ahead_brask]
script:
  lst_capt: So a novice read ahead, and my name's on tonight's page. I die on the east picket. "Of teeth".
  lst_capt: ... Well. At least it's clear.
  lst_capt: I took the east picket tonight because Wain's wife is about to have her baby and Holt has a cough. If I don't stand it, one of them has to. Does the page say what happens to them if I stay in the inn?
  if party corwin
    corwin: It won't. Those things never do.
  choice
    "Then stand it. We'll stand it with you."
      lst_capt: You've a mountain to climb, and you want to spend the night in a ditch with me? ... Thank you. I'd be glad of it.
      time until 23
      warp lst_picket A
      * The east picket is a ditch with a fire behind it. All round it is white. After midnight the dogs in town stop barking.
      scene friends 7,10 9,11 6,10
      scene put mon.white_thing 6,5 2
      scene put mon.white_thing 10,5 2
      scene shake
      * Something has stood up out of the snow.
      battle white_thing white_thing pale_stalker pale_stalker noflee
      scene take mon.white_thing
      time until 7
      scene kneel lst_capt
      * Dawn. Captain Brask is bandaging her own arm, and swearing.
      lst_capt: "Of teeth." Well, it did bite me. I need sixteen stitches. Then I'm having a pie.
      lst_capt: Tell your novice her book's wrong. Be kind about it.
      set asm_brask_stood
      warp lst_town 22,26
      rep crown 5
      xp 4000
      quest asm_ahead 20
    "Captain, in the Queen's name: you are off the picket tonight."
      lst_capt: In the Queen's name? You've no right to say that.
      lst_capt: But it's what she'd say, if she knew. Damn you. All right.
      time until 23
      warp lst_picket 8,13
      scene hide lst_capt
      scene come lst_capt 9,13
      scene fire 1,7 15
      * Nobody stands the east picket that night. She has the ditch filled with burning pitch, and watches from the wall with all her archers.
      scene put mon.white_thing 8,4 2
      * Something comes to the edge of the light and waits.
      time until 7
      scene take mon.white_thing
      scene out
      * At dawn it is gone.
      lst_capt: Nobody died. I feel like a coward, but nobody died. Don't you ever tell Wain.
      set asm_brask_ordered
      warp lst_town 22,26
      xp 3000
      quest asm_ahead 20
