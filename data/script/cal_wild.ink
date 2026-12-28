# The Barrowdowns, Saint Aumra's Rest and its crypt.

[quest bar_letter]
name = Unsent
kind = side
region = Caldermark
level = 7
stage 10 = A shade in the Barrowdowns gave you a letter he never sent: "To my Odalys, in the Wards, if I am not back by lambing." It is four hundred years late. The Low Wards of Highcalder lie through the city's west arch. (Mistress Folio of the book-barrow in the Lanternmarket buys such things, if you would rather.)

[quest cal_verse]
name = The Fourth Verse
kind = side
region = Caldermark
level = 9
stage 10 = The Lauds of the Hand has five verses and a breath after the third where a verse once was. Brother Cantor thinks the first brothers cut the whole office into the crypt walls, on the second level down. The crypt door is in the abbey's north-east corner. Take charcoal.
stage 20 = You have a rubbing of the lost verse. It gives thanks to six. Take it to Brother Cantor in the abbey church.

# ------------------------------------------------------------------ the Barrowdowns

[npc bar_shade]
name = A Soldier of the Downs
sprite = char.ghost
face = face.folk.ghost.0
script:
  if q.bar_letter >= 10
    bar_shade: You have it still? Or it is delivered? Do not tell me which. I have only just learned to hope, and I should like to practise a while.
  else
    * A man is standing at the turn of the passage, in a leather cap and a jack sewn with horn. You can see the wall through him. He is made of pale handwriting, line on line, and it moves when he breathes.
    bar_shade: Halt and... no. I have no post. I was never told the word. Are you the carrier?
    choice
      "I'm a lamplighter."
        bar_shade: Then you go from house to house. That is near enough a carrier.
      "Who are you?"
        bar_shade: I had it written down. I was a spearman of the King of the Downs, before there was a Calder. We came up here to stop something. I do not think we stopped it.
      "Are you a ghost?"
        bar_shade: I am what was pressed through. They scraped us, and here we are on the other side of the sheet, showing faintly. On damp nights we come up darker.
    bar_shade: I wrote a letter, the night before. To my Odalys, in the Wards, under the hill where the well is. I did not send it. I thought: I shall be back by lambing and say it better aloud.
    bar_shade: I have been holding it four hundred years. My arm is tired. Will you carry it?
    choice
      "I'll carry it."
        bar_shade: To Odalys. In the Wards. If she is not there... she will not be there. But someone may be keeping the door.
        give bar_letter
        quest bar_letter 10
        * The shade's hand is lighter by one letter. He looks at it, and flexes it, and for a moment almost has a face.
      "She's four hundred years dead."
        bar_shade: So am I, and I am still waiting on her answer. Humour the dead, carrier. We have so few amusements.
        give bar_letter
        quest bar_letter 10
      "I can't."
        bar_shade: No. Nobody can, yet. I shall hold it a little longer.

[script bar_guardian]
script:
  if !bar_guardian_done
    * The last chamber of the barrow. A stone bier, a rotted standard, and on the bier a knight lying in state, drawn in pale lines: every plate of his armour covered in small faint text, as if someone had written his whole life on him so that he should not lose it.
    * As your light crosses the threshold he sits up. Two crowned things come out of the walls on either side, with their eyes alight.
    "The Palimpsest Knight": WHO READS US?
    battle palimpsest_knight barrow_wight barrow_wight
    if won
      * The text runs off the armour like rain off slate, and the knight lies back down, blank and easy.
      * Behind the bier a stair goes down, and then a passage goes on, straight and dry, under the whole width of the downs. The walls are cut with a road-maker's mark, square and proud. Somebody built this before Caldermark had a name.
      * There is a draught in it that smells of canal.
      set bar_guardian_done
      xp 350
      rep lodge 2
      if party corwin
        corwin: The old kings' road. There's a tale it comes out under Highcalder, by the oldest well. Soldiers tell it to recruits. I told it myself. Didn't believe a word.
    else
      * You are driven back up the passage. Behind you the knight lies down again, patiently, to wait for a better reader.
  else
    * The bier is empty of everything but dust. The stair behind it goes down toward the smell of canal.

[script bar_rub_first]
script:
  * The lintel of the first barrow. Lichen, and under the lichen, when you rub:
  "The lintel": WE WERE THE KINGS OF THE DOWNS. WE STOOD HERE AGAINST THE WHITE. IT IS WRITTEN SO THAT IT WAS.
  * The cutting is four hundred years old. They had a word for it already.
  if !bar_rub_first_done
    xp 30
    set bar_rub_first_done

[script bar_rub_letter]
script:
  * A niche full of small rolled lead strips, the kind soldiers scratch a message on. Most are blank now. One takes the charcoal:
  "The strip": Tell my mother the boots fit.
  * Another, under it: "Tell Aldith I was not afraid. (I was. Tell her anyway.)"
  * The unread letters that flutter in these passages are not monsters, exactly. They are only very tired of not arriving.
  if !bar_rub_letter_done
    xp 30
    set bar_rub_letter_done

[script bar_rub_verse]
script:
  * Behind the bier, low down, where a kneeling man would see it. The stone is worn by knees. Your charcoal brings up a door-mark: a crown, and under it a seal of nine knots, and the words:
  "The stone": THE KING SLEEPS BELOW AND IS NOT TO BE WOKEN FOR LESS THAN THE END. THE WAYFARERS KEEP THE KEY.
  * There is no door that you can find. Whoever keeps the key keeps the door as well.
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
    cal_gatekeeper: The gate is open to anyone from the city. We have straw, soup, and no questions. Go in.
  else
    cal_gatekeeper: Saint Aumra's Rest. She was a lamplighter, you know, before she was a saint. She walked the High Road every dusk for sixty years lighting the way-lamps, and when she sat down here to rest, she didn't get up. We built round her.
    cal_gatekeeper: You've the coat. Go in; you're family.

[npc cal_pilgrim]
name = Pilgrim
sprite = char.villager_f
face = face.folk.villager_f.0
script:
  cal_pilgrim: I walked from Gullsworth to pray for my son. He's at sea. Or he was lost at sea. Or I never had a son. I've walked eleven days and I change my mind at every milestone.

[npc cal_novice]
name = Novice Hew
sprite = char.monk
face = face.folk.monk.3
move = wander
script:
  cal_novice: I'm on well duty. Our water's still the right colour. Brother Infirmarian has me check it every hour and write "clear" in a book. Two months of "clear". I've started doing it in different hands, for variety.

[npc cal_herbalist]
name = Brother Simples
sprite = char.monk
face = face.folk.monk.3
script:
  cal_herbalist: Feverfew, comfrey, self-heal. And rue, for remembrance; I've planted three beds of it this year. I don't know that it works. It's what I can do.
  if jars_kept
    cal_herbalist: A Sylvar came through at harvest. She'd had a sorrow lifted clean out, she said, by a kind woman in the Thornwald. She was very calm. She stood in my rue for an hour and didn't know why she couldn't leave.

[npc cal_sexton]
name = Brother Delver
sprite = char.monk
face = face.folk.monk.2
script:
  cal_sexton: Crypt's through that door. First brothers are down there, three levels of them, and they were quiet for five hundred years. This spring they've started reading. Aloud. I hear the office going up through the floor at night, and it's got a verse in it I don't know.
  cal_sexton: Prior says not to go down. Prior also says not to stop people who are armed and determined. I'd take a light. It's black as a hat.

[npc cal_prior]
name = Prior Benedek
sprite = char.priest
face = face.folk.priest.3
script:
  if q.gry_names < 100 and has gry_roll
    cal_prior: What is that you carry? A muster roll. Greywatch. ...Ninety-one, and their villages.
    cal_prior: The Crown would know what to do with this. Pensions, badges. I know only one thing to do with a list of names, and it is the oldest thing: I can have them said. Every morning at Lauds, all ninety-one, for as long as this house stands.
    choice
      "Say them. That's what kept them, before."
        take gry_roll
        cal_prior: Then we begin tomorrow. Ashby, Hugh. I shall take the first week myself.
        * By the time you leave, a brother is already copying the roll in a fair hand, and another is cutting the first names into the cloister wall, where it will take more than a knife to get them out.
        give dawn_ward
        give cal_abbey_cordial 3
        rep monks 4
        set gry_roll_end 2
        quest gry_names 100
        xp 250
      "It should go to the Princess."
        cal_prior: Then take it to her with my blessing. She will strike them in metal. That is a kind of saying too.
  elif aldric_dead
    cal_prior: We are saying the King's name at every office. And the Princess's. And, since yesterday, the city's. One does not think one will ever need to pray for a city by name.
  elif q.cal_verse == 100 and cal_verse_sung
    cal_prior: The verse is sung. I have had two letters from the Bishop about it and I have put them both in the fire. If thanking the Sixth is heresy, then so is finishing a sentence.
  elif q.cal_verse == 100
    cal_prior: The breath stays a breath. I think that was wise. I also think I shall lie awake wondering what was in it. Wisdom is rarely restful.
  else
    cal_prior: Be welcome. This house keeps the old office: Lauds of the Hand at dawn, the reading of names at dusk. It is not much against what is coming. A candle is not much against the night, either, and yet one notices when it goes out.
    choice
      "What do you know of the Fading?"
        cal_prior: That it is older than the court admits. There are graves in our yard with the name cut off square. The first brothers called it "the white", and they built the crypt deep, and they wrote on every wall. I think they were trying to be hard to erase.
      "May I rest here?"
        cal_prior: It is in the name of the house.
        inn 0
      "Bless you, Father."
        cal_prior: And you, child. You have her coat. Mind you sit down sometimes.

[npc cal_cantor]
name = Brother Cantor
sprite = char.monk
face = face.folk.monk.1
script:
  if q.cal_verse == 20 and has cal_verse
    * You give him the rubbing. He reads it moving his lips, then hums it, fitting the words to the breath after the third verse. They fit. They were made to.
    cal_cantor: "And thanks be to the Sixth, who read what we were and did not flinch; who said, this is not finished; who would not lift the knife."
    cal_cantor: ...The Sixth. We do not name the Sixth. We do not THANK the Sixth. And yet here it is in the founders' own cutting, and my throat has been leaving room for it all my life.
    cal_cantor: I am a singer, not a theologian. Tell me what to do with it, lamplighter. You found it.
    choice
      "Sing it. It was taken out. Put it back."
        take cal_verse
        cal_cantor: Then tomorrow at Lauds there will be six verses, and the Prior may do as he likes about it.
        * He sings it once, there, under his breath, to try it. It is the first time in a very long while that the Lauds of the Hand has not had a hole in it. The lamps on the altar stand up straighter.
        set cal_verse_sung
        give seed_will
        rep monks 3
        rep lamplit 1
      "Leave the breath. Some gaps are there for a reason."
        take cal_verse
        cal_cantor: Perhaps so. I shall keep the rubbing in my breviary, and keep the breath, and know what the breath is for. That is more than I knew yesterday.
        give seed_wit
        rep monks 2
    quest cal_verse 100
    xp 220
  elif q.cal_verse == 10
    cal_cantor: The crypt, second level. The first brothers cut the offices into the walls so they could sing them without a book. Rub the stone; the old cutting comes up pale.
  elif q.cal_verse == 100
    if cal_verse_sung
      cal_cantor: Six verses. The novices think it has always been six. I let them. It HAS always been six; we had only mislaid one.
    else
      cal_cantor: Five verses and a breath. I take the breath gladly now. It is like leaving a chair for someone.
  else
    cal_cantor: I have sung the Lauds of the Hand ten thousand mornings. Five verses. After the third, every choir in Caldermark takes a full breath: four beats, the length of a verse. It is written into the chant-books as a rest. No one knows why.
    cal_cantor: This spring I woke in the night certain that it is not a rest. It is a verse. We have simply stopped singing the words.
    choice
      "Where would the words be?"
        cal_cantor: In the crypt, if anywhere. But the dead are restless down there, and I have a tenor's courage, which is to say none.
        quest cal_verse 10
      "I'll look for it."
        cal_cantor: Would you? The second level. Take charcoal and paper. And if something down there is singing, listen to the fourth verse before you... before you do whatever it is that you people do.
        quest cal_verse 10
      "A rest is a rest."
        cal_cantor: That is what the Bishop's man said. He did not sound as if he believed it either.

[npc cal_penitent]
name = Old Knight
sprite = char.elder_m
face = face.folk.elder_m.5
script:
  if party corwin
    cal_penitent: Hale? Corwin Hale? They said you'd... well. They said the same of me. I took the cowl after the retreat. It's quieter than drink and the hours are worse.
    corwin: Aubrey. You were my second. You asked me that night what we were retreating FROM, and I told you to mind your horse.
    cal_penitent: And I've been minding it nine years. Did you ever find out?
    corwin: I'm finding out now. Pray for me, if that's what you do here.
    cal_penitent: It is exactly what I do here. I've had you on the list since the day I came.
  else
    cal_penitent: I was a knight. I am here to remember something I did, and I cannot remember what it was. So I pray for all of it, on the principle of a wide net.

[script cal_rub_church]
script:
  * The base of Saint Aumra's statue. She is carved with a taper in one hand and a lantern in the other; the lantern has a dent in it, which the guides call damage. Under the moss:
  "The plinth": SHE LIT THE ROAD AND ASKED NO ONE'S NAME. WHAT SHE COULD NOT SAVE SHE REMEMBERED.
  * You look at the dented lantern in your own hand for a little while.
  if !cal_rub_church_done
    xp 40
    set cal_rub_church_done

[script cal_rub_grave]
script:
  * A grave in the brothers' plot with the name sheared off square. You rub the stone below the cut, where the mason added the usual line:
  "The stone": ...WHOM WE SAY DAILY, THAT HE BE NOT LOST.
  * They are still saying him. They no longer know who he is. The rule only says "daily".
  if !cal_rub_grave_done
    xp 30
    set cal_rub_grave_done

[npc cal_infirmarian]
name = Brother Leech
sprite = char.monk
face = face.folk.monk.2
script:
  cal_infirmarian: We have one patient. A carter found him on the north road, walking south, grey to the lips. He has no fever. He has no anything. I ask his name and he says "it's read at night".
  cal_infirmarian: I have tried broth, I have tried bleeding, I have tried shouting. The only thing that makes him turn his head is the dusk reading of names. So I have him carried in for it. It is not physic. It is all I have.
  if q.gry_names == 100 and gry_roll_end == 2
    cal_infirmarian: Since the Prior began reading the Greywatch roll, he turns at one of them. "Carter, Hob." Every morning. Yesterday he said "here". I have written it in the book in red.

[npc cal_faded_patient]
name = Grey Man
sprite = char.faded
face = face.folk.faded.0
script:
  if q.gry_names == 100 and gry_roll_end == 2
    cal_faded_patient: Here. ...Here. Hob Carter. Here, Serjeant.
    * He does not see you. But he has said three words together, and one of them was his own.
  else
    cal_faded_patient: It's read at night. I answer to it. Is it night?

[npc cal_hosteller]
name = Brother Hosteller
sprite = char.monk
face = face.folk.monk.0
script:
  cal_hosteller: Guests eat what the brothers eat, which is a penance, and drink what the brothers distil, which makes up for it. The still-room sells to travellers. For the roof.
  shop cal_abbey_shop

# ------------------------------------------------------------------ the crypt

[script cal_rub_crypt]
script:
  * The second level of the crypt. Here the first brothers cut the whole of the Lauds into the wall in letters a hand high, so that it could be sung in the dark. One, two, three verses. Then a panel that has been chiselled flat.
  * Chiselled, but not deep. You lay the paper on it and work the charcoal across, and the fourth verse rises out of the stone like breath on a window:
  "The wall": AND THANKS BE TO THE SIXTH, WHO READ WHAT WE WERE AND DID NOT FLINCH; WHO SAID, THIS IS NOT FINISHED; WHO WOULD NOT LIFT THE KNIFE.
  * You have never heard the Sixth thanked for anything. You have barely heard the Sixth mentioned. Somebody went to some trouble to make sure of that.
  if !cal_rub_crypt_done
    give cal_verse
    set cal_rub_crypt_done
    xp 60
    if q.cal_verse < 20
      quest cal_verse 20
    if party saffi
      saffi: "Who would not lift the knife." Lift it against WHAT? One: this predates every catechism I know. Two: someone chiselled it out on purpose. Three: I want to go home and reread everything.

[script cal_crypt_end]
script:
  if !cal_crypt_done
    * The lowest chamber. A ring of stone stalls, and in every stall a dead brother sitting upright in his cowl, and all of them singing. It is the Lauds of the Hand. It has six verses.
    * In the centre, two knights of pale script stand guard over a crowned thing in an abbot's chair. It is beating time with a crozier. When it sees your light it stops, and the choir stops with it.
    "The First Prior": YOU HAVE NOT THE WORD. YOU ARE NOT IN THE BOOK. YOU ARE NOT IN ANY BOOK.
    battle palimpsest_knight palimpsest_knight barrow_wight
    if won
      * The crozier falls. The choir, one by one, bow their heads and are only bones again, at rest in their stalls, the office finished.
      * On the abbot's chair lies a little horn-paned lantern, five hundred years old, with a dent in it.
      give dawn_ward
      give phoenix_quill
      set cal_crypt_done
      xp 400
      rep monks 3
    else
      * You retreat up the stair. Below, after a pause, the singing begins again from the first verse.
  else
    * The stalls are quiet. The brothers have finished the office. It took them five hundred years to get through the fourth verse.
