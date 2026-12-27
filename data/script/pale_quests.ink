# Side quests of the Pale: the journal entries. The scenes are with the people who give them.

[quest lst_lamp]
name = The Lamp That Stays
kind = side
region = The Pale
level = 40
stage 10 = Henna Lightbody needs a new wick of ash for the Lamp of Lastlight. A spare lies coiled in a waystone on the second league of the White Road.
stage 20 = Bring the Wick of Ash to Henna at the Lamp-house.

[quest lst_census]
name = One More Than the Heads
kind = side
region = The Pale
level = 38
stage 10 = Ambrose Pell's count of Lastlight is always out by one. Three chairs in town are never used and never moved: at Morrow's Rest, in the Coombe house, and in the Last Lamp. Rub them, and bring Pell the names.

[quest lst_letters]
name = Dead Letters
kind = side
region = The Pale
level = 38
stage 10 = Dorcas Penn has letters whose senders were erased. Put one in Sister Amity's hand at Morrow's Rest and one in Hroda Vann's at the forge. The third is addressed "To Whoever Remembers": Dorcas will let you open it.

[quest pal_hunt]
name = Old Nothing
kind = bounty
region = The Pale
level = 41
stage 10 = Garrick Fenn wants the leader of the white stalkers dead: a big one, grey round the edges, on the third league of the White Road. It stands at night looking at his door.
stage 20 = It is settled. Tell Garrick Fenn in Lastlight.

[quest lst_mask]
name = The Mask in the Snow
kind = side
region = The Pale
level = 39
stage 10 = Someone is taking bread and bandages from Morrow's Rest and folding what they leave. Sister Amity would rather not look behind the last bed on the right herself.
stage 20 = Edda, a Redactor novice of sixteen, ran because the forgetting did not hurt. Speak for her to Captain Brask at the south gate.

[quest lst_stew]
name = For When Everybody Is Coming
kind = side
region = The Pale
level = 38
stage 10 = Fonz Marrow's mother's recipe has lost its last line. The board hangs by the hearth of the Last Lamp. Rub it.
stage 20 = "And one thing a stranger brings, whatever it is, and you don't complain." Tell Fonz.

[quest pal_map]
name = The Map of What Is Not There
kind = side
region = The Pale
level = 42
stage 10 = Ines Quill wants three sightings of the edge of the white: from the Ashen Monastery, from the mouth of the Frozen Sentence, and from the first camp on Mount Colophon. Then tell her its shape.

[quest asm_ahead]
name = The Novice Who Read Ahead
kind = side
region = The Pale
level = 42
stage 10 = Novice Tamsin read a list she should not have: Captain Maud Brask of Lastlight, "tonight, on the east picket, of teeth". Find the captain at the south gate.
stage 20 = The night has passed. Tell Tamsin in the scriptorium of the Ashen Monastery what became of her page.

[quest pal_words]
name = Unfinished Words
kind = side
region = The Pale
level = 44
stage 10 = Brother Anselm Gloss collects words stopped in the ice of the Frozen Sentence. Three lie in its second, third and fourth caverns. Bring them to the scriptorium.

[quest col_cairn]
name = What They Sent Up
kind = side
region = Mount Colophon
level = 46
stage 10 = Lastlight is sending the mountain its keepsakes. Berta has given her spoon. Ask Henna at the Lamp-house, Ines the map-maker, and Serjeant Dunmore in the Last Lamp for theirs, then lay all four at the cairn in the second camp on Colophon.

# Captain Brask and the page that had her name on it.

[script asm_ahead_brask]
script:
  lst_capt: A novice. Reading ahead. And my name's on tonight's page: "of teeth".
  lst_capt: ... Well, it's specific. I'll give the Order that. Most prophecy's all eagles and rivers.
  lst_capt: I've the east picket tonight. I took it because Wain's wife is near her time and Holt's got the cough. If I don't stand it, one of them does. Does the page say what happens to them, if I go and hide in the inn with a pie?
  if party corwin
    corwin: It won't. They never do. A prophecy is an order from someone who won't sign it.
  choice
    "Then stand it. We'll stand it with you."
      lst_capt: You've a mountain to climb and you want to spend the night in a ditch with me. ... I'll not pretend I mind.
      * The east picket: a ditch, a brazier, four leagues of white. Past midnight the dogs in town all stop at once, and the snow in front of the ditch stands up.
      battle white_thing white_thing pale_stalker pale_stalker noflee
      * Dawn. Captain Brask is sitting on the lip of the ditch, binding her own forearm with her teeth and one hand, and swearing with great care and variety.
      lst_capt: "Of teeth." It had a go, I'll say that. I've sixteen stitches coming and an appointment with a pie.
      lst_capt: Tell your novice her book's wrong. Tell her kindly. I've been wrong in front of people; it's not pleasant.
      set asm_brask_stood
      rep crown 5
      xp 4000
      quest asm_ahead 20
    "Captain, in the Queen's name: you are off the picket tonight."
      lst_capt: In the... You've no more right to use that than my horse has.
      lst_capt: But she'd say it. If she knew. Damn you. She'd say it with her chin up and I'd have to salute.
      * She stands down. Nobody stands the east picket at all that night; she has the ditch filled with pitch-fires instead and watches from the wall with every bow she has. Something comes to the edge of the firelight, and waits, and at dawn is not there.
      lst_capt: Nobody died. I feel like a coward and nobody died. I'll take the trade. Don't you ever tell Wain.
      set asm_brask_ordered
      xp 3000
      quest asm_ahead 20
