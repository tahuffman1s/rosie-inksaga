# The Barrowdowns, Saint Aumra's Rest and its crypt.

[quest bar_letter]
name = Unsent
kind = side
region = Caldermark
level = 7
stage 10 = A ghost in the Barrowdowns gave you a letter he never sent, to "my Odalys, in the Wards". It is four hundred years old. The Low Wards of Highcalder are through the city's west arch. (Mistress Folio, at the bookstall in the Lanternmarket, would buy it.)

[quest cal_verse]
name = The Fourth Verse
kind = side
region = Caldermark
level = 9
stage 10 = The Lauds of the Hand is a song with five verses. There seems to be a verse missing after the third. Brother Cantor thinks the whole song is carved on the crypt walls, on the second level down. The crypt door is in the abbey's north-east corner. Take charcoal to rub the wall.
stage 20 = You have a rubbing of the lost verse. It gives thanks to a sixth god. Take it to Brother Cantor in the abbey church.

# ------------------------------------------------------------------ the Barrowdowns

[npc bar_shade]
name = A Soldier of the Downs
sprite = char.ghost
face = face.folk.ghost.0
script:
  if q.bar_letter >= 10
    bar_shade: Do you still have it? Or have you delivered it? No, do not tell me.
  else
    * A man in a leather cap stands in the passage. You can see the wall through him. His whole body is made of lines of pale handwriting. He is a ghost.
    bar_shade: Halt and... no. I am not on guard any more. Are you here to carry letters?
    choice
      "I'm a lamplighter."
        bar_shade: Then you go from house to house. That will do.
      "Who are you?"
        bar_shade: I was a spearman for the King of the Downs, long before there was a Caldermark. We came up here to stop the white. I do not think we stopped it.
      "Are you a ghost?"
        bar_shade: We were erased. But erased people are not quite gone. We are on the other side of the page, and sometimes you can see us through it.
    bar_shade: I wrote a letter the night before the battle. It is for my Odalys, in the Wards, by the old well under the hill. I did not send it. I thought I would be home soon and could tell her myself.
    bar_shade: I have held it for four hundred years. Will you carry it for me?
    choice
      "I'll carry it."
        bar_shade: Take it to Odalys, in the Wards. She will not be there now. But perhaps some of her family still are.
        give bar_letter
        quest bar_letter 10
        * He gives you the letter. Then he looks at his empty hand, and he smiles.
      "She's been dead four hundred years."
        bar_shade: I know. So have I. Please take it anyway.
        give bar_letter
        quest bar_letter 10
      "I can't."
        bar_shade: No. I understand. I will hold it a little longer.

[script bar_guardian]
script:
  if !bar_guardian_done
    scene slay bar_knight
    scene stand bar_knight 28,18
    * The last chamber of the barrow. A knight lies on a stone bed next to a rotten flag. He is a ghost, drawn in pale lines, and there is tiny writing all over his armour. It is the story of his life.
    scene rise bar_knight
    scene wait 4
    scene stand bar_wight_a 27,17
    scene stand bar_wight_b 30,17
    * Two crowned ghosts have come out of the walls.
    "The Palimpsest Knight": WHO READS US?
    battle palimpsest_knight barrow_wight barrow_wight
    if won
      scene hide bar_wight_a
      scene hide bar_wight_b
      scene slay bar_knight
      * The writing runs off his armour like water.
      * There are stairs behind the stone bed. They lead down to a long, dry passage under the hills. The builders left their mark on the walls. It is much older than Caldermark.
      * The air from the passage smells of canal water.
      set bar_guardian_done
      xp 350
      rep lodge 2
      if party corwin
        corwin: The old kings' road! They say it comes out under Highcalder, by the oldest well. I used to tell that story to the recruits. I never thought it was true.
    else
      scene hero 29,24
      scene hide bar_wight_a
      scene hide bar_wight_b
      scene slay bar_knight
      * You are back in the passage. Behind you it is quiet again.
  else
    * There is only dust on the stone bed. The stairs behind it lead down. You can smell canal water.

[script bar_rub_first]
script:
  * The stone over the door of the first barrow. You rub it with charcoal, and words show up under the lichen:
  "The lintel": WE WERE THE KINGS OF THE DOWNS. WE STOOD HERE AGAINST THE WHITE. IT IS WRITTEN SO THAT IT WAS.
  if !bar_rub_first_done
    xp 30
    set bar_rub_first_done

[script bar_rub_letter]
script:
  * A hole in the wall, full of small rolled strips of lead. Soldiers scratched messages on them. Most are blank now. You rub one with charcoal:
  "The strip": Tell my mother the boots fit.
  * There is another one under it: "Tell Aldith I was not afraid. (I was. Tell her anyway.)"
  * These letters were never delivered. The paper monsters in these passages are old letters too.
  if !bar_rub_letter_done
    xp 30
    set bar_rub_letter_done

[script bar_rub_verse]
script:
  * The wall behind the stone bed, low down. You rub it with charcoal. A crown shows up, and a seal with nine knots, and these words:
  "The stone": THE KING SLEEPS BELOW. DO NOT WAKE HIM FOR LESS THAN THE END. THE WAYFARERS KEEP THE KEY.
  * You cannot find a door. The Wayfarers' Lodge may know more.
  if !bar_rub_verse_done
    xp 40
    set bar_rub_verse_done

# ------------------------------------------------------------------ Saint Aumra's Rest

[npc cal_gatekeeper]
name = Brother Porter
sprite = char.monk
face = face.folk.monk.0
script:
  if aldric_dead
    cal_gatekeeper: Our gate is open to everyone from the city. We have beds and soup. Go in.
  else
    cal_gatekeeper: This is Saint Aumra's Rest. She was a lamplighter before she was a saint. She lit the lamps on the High Road every night for sixty years. This is where she died, and we built the abbey here.
    cal_gatekeeper: You're a lamplighter too, I see. Then you're very welcome. Go in.

[npc cal_pilgrim]
name = Pilgrim
sprite = char.villager_f
face = face.folk.villager_f.0
script:
  cal_pilgrim: I walked eleven days from Gullsworth to pray for my son. He's at sea. Or he was lost at sea. Or I never had a son. I can't remember any more.

[npc cal_novice]
name = Novice Hew
sprite = char.monk
face = face.folk.monk.3
move = wander
script:
  cal_novice: I have to look after the well. Our water isn't white yet. Brother Infirmarian makes me check it every hour and write "clear" in a book. I've done it for two months.

[npc cal_herbalist]
name = Brother Simples
sprite = char.monk
face = face.folk.monk.3
script:
  cal_herbalist: I grow feverfew and comfrey for the sick. And rue, to help people remember. I've planted three beds of it this year. I don't know if it works, but I have to do something.
  if jars_kept
    cal_herbalist: A Sylvar woman came by at harvest. She said a kind lady in the Thornwald had taken away her sadness. She was very calm. She stood by my rue for an hour, and she didn't know why.

[npc cal_sexton]
name = Brother Delver
sprite = char.monk
face = face.folk.monk.2
script:
  cal_sexton: The crypt is through that door. The first brothers are buried there, on three levels. They were quiet for five hundred years. This spring they started to sing. I hear them at night through the floor, and there's a verse in it I don't know.
  cal_sexton: The Prior says nobody should go down. But I won't stop you, if you can fight. Take a light. It's very dark.

[npc cal_prior]
name = Prior Benedek
sprite = char.priest
face = face.folk.priest.3
script:
  if q.gry_names < 100 and has gry_roll
    cal_prior: What do you have there? The muster roll of Greywatch. ...Ninety-one names.
    cal_prior: The Princess could use this to make badges for the families. I can only do one thing with it. We can read the names aloud. Every morning, all ninety-one, for as long as this abbey stands.
    choice
      "Read them aloud. It helped them before."
        take gry_roll
        cal_prior: Then we start tomorrow. "Ashby, Hugh." I will read them myself for the first week.
        * A brother starts to copy the roll at once. Another carves the first names into the cloister wall. They will be hard to erase from there.
        give dawn_ward
        give cal_abbey_cordial 3
        rep monks 4
        set gry_roll_end 2
        quest gry_names 100
        xp 250
      "It should go to the Princess."
        cal_prior: Then take it to her, with my blessing. She will take good care of it.
  elif aldric_dead
    cal_prior: We pray for the King every day, and for the Princess. Now we pray for the city too. I never thought we would have to.
  elif q.cal_verse == 100 and cal_verse_sung
    cal_prior: We sing the verse now. The Bishop has sent me two angry letters about it. I put them both in the fire.
  elif q.cal_verse == 100
    cal_prior: We leave the gap in the song as it was. I think that was wise. But I would still love to know what was in it.
  else
    cal_prior: Welcome. We sing the Lauds of the Hand here at dawn, and we read out the names of the dead at dusk. It is not much, but it helps people remember.
    choice
      "What do you know about the Fading?"
        cal_prior: It is older than the court says. There are graves in our yard with the names cut off. The first brothers called it "the white". They carved words on every wall of the crypt. I think they were afraid of being erased.
      "May I rest here?"
        cal_prior: Of course. That is what this house is for.
        inn 0
      "Bless you, Father."
        cal_prior: And you. You are a lamplighter, as she was. Remember to rest sometimes.

[npc cal_cantor]
name = Brother Cantor
sprite = char.monk
face = face.folk.monk.1
script:
  if q.cal_verse == 20 and has cal_verse
    * You give him the rubbing. He reads it and starts to hum. The words fit exactly into the gap after the third verse.
    cal_cantor: "And thanks be to the Sixth, who read what we were and did not flinch; who said, this is not finished; who would not lift the knife."
    cal_cantor: ...The Sixth God. We never speak of him. We certainly never THANK him. But here he is, in the founders' own carving.
    cal_cantor: I am only a singer. Tell me what to do with it, lamplighter. You found it.
    choice
      "Sing it. It belongs in the song."
        take cal_verse
        cal_cantor: Then tomorrow we will sing six verses. I do not know what the Prior will say.
        * He sings it once, very quietly, to try it. Nobody stops for four beats.
        set cal_verse_sung
        give seed_will
        rep monks 3
        rep lamplit 1
      "Leave it out. It may have been cut for a reason."
        take cal_verse
        cal_cantor: Perhaps you are right. I will keep the rubbing in my prayer book. At least I know now what the gap is for.
        give seed_wit
        rep monks 2
    quest cal_verse 100
    xp 220
  elif q.cal_verse == 10
    cal_cantor: Go to the second level of the crypt. The first brothers carved the song into the wall there. Rub the stone with charcoal, and you will be able to read it.
  elif q.cal_verse == 100
    if cal_verse_sung
      cal_cantor: We sing six verses now. The novices think there were always six. And there were. We had just lost one.
    else
      cal_cantor: We still sing five verses. But when we come to the gap, I think of the words.
  else
    cal_cantor: I have sung the Lauds of the Hand all my life. It has five verses. After the third, every choir in Caldermark stops for four beats. That is as long as a whole verse. Nobody knows why.
    cal_cantor: This spring I woke up one night and I was sure of it. There is a verse missing there. We have forgotten the words.
    choice
      "Where could the words be?"
        cal_cantor: In the crypt, I think, on the second level. But the dead are restless down there, and I am not brave.
        quest cal_verse 10
      "I'll look for it."
        cal_cantor: Would you? Go to the second level of the crypt, and take charcoal and paper. The dead sing down there. Listen for the fourth verse.
        quest cal_verse 10
      "Maybe it's just a pause."
        cal_cantor: That is what the Bishop's man said. I do not think he believed it.

[npc cal_penitent]
name = Old Knight
sprite = char.elder_m
face = face.folk.elder_m.5
script:
  if party corwin
    cal_penitent: Hale? Corwin Hale? They said you were drinking yourself to death. I became a monk after the retreat. It's quieter.
    corwin: Aubrey. You were my second-in-command. You asked me that night what we were running from, and I wouldn't tell you.
    cal_penitent: I still wonder about it, nine years later. Did you ever find out?
    corwin: I'm finding out now. Pray for me.
    cal_penitent: I have. Every day since I came here.
  else
    cal_penitent: I was a knight. I came here because I did something wrong, and I can't remember what it was. So I pray for everything.

[script cal_rub_church]
script:
  * The base of Saint Aumra's statue. She holds a taper in one hand and a lantern in the other. The lantern has a dent in it. You rub away the moss:
  "The plinth": SHE LIT THE ROAD AND ASKED NO ONE'S NAME. WHAT SHE COULD NOT SAVE SHE REMEMBERED.
  * You look at the dented lantern in your own hand.
  if !cal_rub_church_done
    xp 40
    set cal_rub_church_done

[script cal_rub_grave]
script:
  * A grave in the monks' plot. The name has been cut off. You rub the stone below it:
  "The stone": ...WHOM WE SAY DAILY, THAT HE BE NOT LOST.
  * They still pray for him every day. But they no longer know who he is.
  if !cal_rub_grave_done
    xp 30
    set cal_rub_grave_done

[npc cal_infirmarian]
name = Brother Leech
sprite = char.monk
face = face.folk.monk.2
script:
  cal_infirmarian: We have one patient. A carter found him walking on the north road. He was grey all over. He isn't ill. I ask him his name, and he only says "it's read at night".
  cal_infirmarian: I have tried everything. He only turns his head when we read out the names at dusk. So we carry him in for it every evening.
  if q.gry_names == 100 and gry_roll_end == 2
    cal_infirmarian: The Prior reads the Greywatch names every morning now. When he comes to "Carter, Hob", our patient turns his head. Yesterday he said "here"!

[npc cal_faded_patient]
name = Grey Man
sprite = char.faded
face = face.folk.faded.0
script:
  if q.gry_names == 100 and gry_roll_end == 2
    cal_faded_patient: Here. ...Here. Hob Carter. Here, Serjeant.
    * He does not look at you. But he said his own name.
  else
    cal_faded_patient: It's read at night. I answer to it. Is it night?

[npc cal_hosteller]
name = Brother Hosteller
sprite = char.monk
face = face.folk.monk.0
script:
  cal_hosteller: Guests eat the same food as we do, I'm afraid. But our cordial is very good. We sell it to travellers, to pay for the roof.
  shop cal_abbey_shop

# ------------------------------------------------------------------ the crypt

[script cal_rub_crypt]
script:
  * The second level of the crypt. The first brothers carved the whole of the Lauds into the wall in big letters. You read one, two, three verses. Then there is a panel where the words have been chiselled away.
  * The marks are still there, very faint. You lay paper on the wall and rub it with charcoal. The fourth verse shows up:
  "The wall": AND THANKS BE TO THE SIXTH, WHO READ WHAT WE WERE AND DID NOT FLINCH; WHO SAID, THIS IS NOT FINISHED; WHO WOULD NOT LIFT THE KNIFE.
  * You have never heard anyone thank a sixth god. The temples only ever speak of five. Somebody wanted people to forget him.
  if !cal_rub_crypt_done
    give cal_verse
    set cal_rub_crypt_done
    xp 60
    if q.cal_verse < 20
      quest cal_verse 20
    if party saffi
      saffi: "Who would not lift the knife." The knife against WHAT? One: this is older than any prayer book I know. Two: someone cut it out on purpose. Three: I need to read everything again.

[script cal_crypt_end]
script:
  if !cal_crypt_done
    scene stand cal_first_prior 3,24
    scene stand bar_knight 2,25
    scene stand cal_dead_monk_a 2,23
    scene stand cal_dead_monk_b 5,24
    scene stand cal_dead_monk_c 4,26
    * The lowest chamber. The dead monks are all singing the Lauds of the Hand. They sing six verses.
    * The one with the crown beats time with his staff. Then he sees your light and stops. The singing stops too.
    "The First Prior": YOU DO NOT KNOW THE WORDS. YOU ARE NOT IN THE BOOK. YOU ARE NOT IN ANY BOOK.
    battle palimpsest_knight palimpsest_knight barrow_wight
    if won
      scene hide bar_knight
      scene slay cal_first_prior
      * The staff falls.
      scene hide cal_dead_monk_a
      scene hide cal_dead_monk_b
      scene hide cal_dead_monk_c
      scene hide cal_first_prior
      scene put lantern 3,24
      * There are only bones on the seats, and a little lantern. It is five hundred years old, and there is a dent in it. It must have been Saint Aumra's.
      scene take 3,24
      give dawn_ward
      give phoenix_quill
      set cal_crypt_done
      xp 400
      rep monks 3
    else
      scene hero 4,18
      * You run. Behind you, the singing starts again from the first verse.
  else
    * The seats are quiet. The monks have finished their song.
