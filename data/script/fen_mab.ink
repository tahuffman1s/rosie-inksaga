# The Moon Abbey of Morrow: the Ashen Monks, Abbot Ferrun, and the lists of the dead.

[script mab_enter]
script:
  if !mab_seen
    set mab_seen
    * The lily-road ends at a small island with a grey wall round it and one gate. From inside comes a single voice, reading aloud. The monks have taken turns at it, day and night, for eleven hundred years.
    if party elowen
      elowen: Listen. One voice, and it never stops. I expected to dislike this place, but I would like to sit down here for a while.
    if party saffi
      saffi: The southern house of the Ashen Monks. It was founded in the Year 90. Aunt... the Calligarch sends them paper every spring. I always wondered what for.
    if party brakka
      brakka: Good plain stone. This was built to last. I'll keep my voice down. I CAN, you know.
    if party nib
      nib: Nib is going in by the gate, like a pilgrim. If a monk asks about a goat's toe, nobody knows Nib. Nib is a different frog.

[npc mab_porter_gate]
name = Brother Hasp, the Porter
sprite = char.monk
face = face.folk.monk.0
script:
  if q.mq06 >= 30 and has pdw_lily_token
    mab_hasp: That's the lily-token. And you have a lamp on your belt. You must be the one the Abbot is waiting for.
    mab_hasp: The Abbot said: "Do not let them stand in the rain." It isn't raining, but come in anyway.
    if party nib
      mab_hasp: And the Murkin. Yes, I know you. We gave the goat a proper Reading. It is shelved under G. You are forgiven, but I will be watching you.
      nib: Nib is touched. Nib will touch nothing else.
    quest mq06 40
    warp mab_abbey 21,5
  elif q.mq06 >= 10
    mab_hasp: Peace on your road. Visitors must come by the lily-road, with the token of the Mayor of Puddlewick. I don't see a token.
    mab_hasp: I'm sorry. You look honest, but I can't let anyone in on their looks.
  else
    mab_hasp: Peace on your road. The Abbot is reading and sees no one. He did leave word: "When the lamplighter comes carrying a feather, wake me." You have a lamp, but I see no feather.
    mab_hasp: Come back later in your journey. We'll keep a loaf for you.

[npc mab_hasp]
name = Brother Hasp
sprite = char.monk
face = face.folk.monk.0
script:
  mab_hasp: Peace on your road.

[npc mab_porter]
name = Brother Hasp, the Porter
sprite = char.monk
face = face.folk.monk.0
script:
  if q.mq06 == 40
    mab_porter: The Reading Hall is the long roof to the west. The Abbot is at the desk under the three altars. He'll know you are there, so don't cough. It annoys him.
  elif q.mq06 < 80
    mab_porter: So he has sent you to the Library. He sends very few people there. Take care.
  elif q.mq06 == 80
    mab_porter: You're back, all of you! I had beds ready in the infirmary, and I'm glad you don't need them. Go in to him.
  else
    mab_porter: You can come in any time now, with or without the token. You are in our lists as a friend of the house.
  if newmoon
    mab_porter: No moon tonight. If you hear Brother Tace say good evening, don't be alarmed. He is allowed to speak on nights without a moon.

[npc mab_ferrun]
name = Abbot Ferrun
sprite = char.ferrun
face = face.ferrun
script:
  if q.mq06 < 40
    mab_ferrun: Not yet, child. Go round by the gate and let Hasp welcome you. He enjoys it.
  elif q.mq06 == 40
    run mab_ferrun_first
  elif q.mq06 < 80
    run mab_ferrun_waiting
  elif q.mq06 == 80
    run mab_finale
  else
    run mab_ferrun_after

[script mab_ferrun_first]
script:
  * The Reading Hall is long and bare. A monk is reading aloud to empty benches. At the desk under the three altars sits an old man with blind grey eyes. He lifts his head and turns it straight to {wren}.
  mab_ferrun: There you are. Sit down. You came over the lilies, I can hear it. Your boots are wet.
  mab_ferrun: I am Ferrun. I keep the lists of the dead. I have been blind for forty years, but I don't need eyes for this. I hold a dead person's page in my hands, and I hear their voice.
  choice
    "You were expecting me."
      mab_ferrun: For nineteen years. The last month was the hardest. Hasp has swept that gate every hour.
    "I've come for the Plume of Dusk."
      mab_ferrun: I know. It is right here on my desk. We will get to it. First there is something I have wanted to tell you for a long time.
    "Who told you I was coming?"
      mab_ferrun: Nobody. Nobody can tell me anything about you. I only knew that someone would have to come, and that it would be the one person I could not read.
  mab_ferrun: I have read ten thousand lives, child. I held yours once. It was a blank sheet, and it was warm. Someone had only just lifted the pen.
  choice
    "Whose pen?"
      mab_ferrun: I know whose. I am not going to tell you.
      mab_ferrun: I'm not being cruel. If I told you now, you would think of nothing else, and you have work to do. You will hear it when the time is right.
    "Warm?"
      mab_ferrun: Ink stays warm for an hour after it is written. Every other sheet I have held was cold and full. Yours was warm and empty. Somebody had tried with all their strength to write on it, and the ink would not hold.
      mab_ferrun: I have thought about that sheet every day for nineteen years. I only ever get to see how lives end. That was the one time I saw one begin.
    "They say I have no name in the Margin."
      mab_ferrun: They say it as if you had lost something. Everyone else's life is already written down somewhere. Yours isn't. You can still decide all of it yourself. Don't let anyone pity you for that.
  mab_ferrun: Now, let me tell you what we do here.
  mab_ferrun: When a person dies, their story comes to us: a line in the lists, and a book on the shelf. We read the book aloud once, from start to finish, so that somebody has heard it. Then we shelve it. We don't judge anyone.
  mab_ferrun: For nine years the lists have had gaps. A line comes with nothing on it, and no book follows. These people have not died, child. Something else has happened to them, and we don't know what to do with the blank lines.
  mab_ferrun: We leave the lines blank. Our Rule says we must never guess. I have novices who cry at night for these people and don't know their names.
  if party corwin
    corwin: Greywatch. There were a hundred and twelve men there. I'd bet you have a hundred and twelve blank lines for them.
    mab_ferrun: A hundred and eleven. One of them died of a fever the week before. We read him. He was very proud of his horse. I'm glad, Ser Corwin, that I can tell you about one of them.
  if party elowen
    elowen: Abbot. If someone who is fading came to you while they were still here... if they asked to be read early, so that somebody had heard it...
    mab_ferrun: I cannot read the living, Elowen Ashbough. But I can tell you this. Your book is not on my shelves, and there is no blank line for you. I checked this morning. Whatever is happening to you, it is not over, and it can still change.
  mab_ferrun: Now, the Plume. You will have seen the grey pen on my desk. We write the lists with it. It has written the last line of everyone in the south for eleven centuries. At night Sister Vesper rinses it and puts it back in the inkwell.
  mab_ferrun: Last winter a man in a blank mask stood where you are standing. He looked straight at it, and asked me politely where we kept the Plume. He never thought we would simply use it. That is all that has kept it safe.
  choice
    "Then give it to me."
      mab_ferrun: I would, right now. Our Rule does not allow it.
    "What does the Rule say?"
      mab_ferrun: One line. It is a short Rule.
    "There's a trial. There's always a trial."
      mab_ferrun: Ha. Yes. I'm sorry. I expect you have had several.
  mab_ferrun: "The pen that writes the last line goes only to one who has been read." That means your whole life, from the first word until now. For anyone else I would take down their book, and we would be done by supper.
  mab_ferrun: You have no book, so you must be read the old way. A day south of Puddlewick, across the heron-flats, there is a ruin half sunk in the marsh: the Sunken Library. The people of Asterane built it, long before our world. It can read living people.
  mab_ferrun: It will try to read you and find nothing. Then it will read your friends instead, and show what they fear most in front of everyone. They should know that before they follow you.
  if party saffi
    saffi: It reads people. Fine. I have nothing to hide. No, that's a lie. I'm coming anyway. Does it give marks out of ten?
  if party brakka
    brakka: Let it read me! I've got no secrets. I've shouted everything I think at a tribunal!
    mab_ferrun: It won't read what you shout, Runesmith. It will read what you keep to yourself.
    brakka: ...Hrm.
  if party nib
    nib: Nib would like to wait outside. But the ones who wait outside get forgotten. So Nib is coming too.
  if party corwin
    corwin: I know what it'll find in me, Abbot. I've thought about it every night for nine years. I'm going.
  mab_ferrun: At the bottom there is a thing we call the Unfinished. The Library makes it out of the regrets it reads in you. Defeat it, then come back, and I will put the pen in your hand myself.
  mab_ferrun: One more thing. On the way down, the walls will show you an old story. It is true. The Order has kept quiet about it for a thousand years, because nobody could have done anything about it. Listen to all of it.
  set fen_reading_open
  quest mq06 50
  * The Sunken Library is marked on the map now, south of Puddlewick.

[script mab_ferrun_waiting]
script:
  mab_ferrun: You haven't been through the Library yet. I can hear it in your step.
  choice
    "How do I find the Library?"
      mab_ferrun: Go back to Puddlewick by the lilies, then a day south across the flats. Look for a white stair going down into black water.
    "What is the Unfinished?"
      mab_ferrun: It usually looks like a knight, drawn in outline, with pieces missing. It will be a little like each of you: the way you stand, or something you wish you had not said. It isn't wicked. It is made of regrets, and it has been alone for a very long time.
      mab_ferrun: Don't hold back when you fight it. It wants to be ended.
    "Why does Asterane matter?"
      mab_ferrun: Because our world is the third one the gods wrote on this page. Asterane was the second. You should know who destroyed it, and why. The walls of the Library will show you.
    "Sister Inkle has been rewriting the lists." if q.mab_kind == 20
      run mab_kind_report
    "I'll go."
      mab_ferrun: Morrow read you kindly. ...Forgive me, that is what we always say. Morrow can't read you. So I will say: go well.

[script mab_finale]
script:
  * Ferrun is at his desk. The grey feather stands in the inkwell beside him. He turns his head before the door is fully open.
  mab_ferrun: You did it, all of you. I can hear it in your steps. Sit down, sit down. Somebody give the Runesmith a bigger chair.
  mab_ferrun: I won't ask what it read in you. That is private. Tell me what the walls showed you.
  choice
    "The gods erased Asterane."
      mab_ferrun: Yes.
    "They had got rid of death. So the gods erased them."
      mab_ferrun: Yes. They had done nothing wrong. The gods were afraid of them.
    "You knew. The Order has always known."
      mab_ferrun: Yes. I told you nobody could have done anything about it. Now perhaps you can.
  mab_ferrun: That is the first half of the truth. The Ashen Monks have kept it secret since the Year 90. The gods we pray to looked at a happy people and erased them.
  mab_ferrun: Morrow helped them. She is the goddess I serve. Since then she has read every one of us to the very end, with great care. I think it is her way of saying sorry. I serve her anyway.
  set knows_asterane
  if party elowen
    elowen: Then the Fading is not a sickness. The gods have erased people before, and now someone has learned how to do it from them.
    mab_ferrun: Yes, someone has. That is the second half of the truth, and I don't have it here. I think you will find it far below, deeper than any library.
  if party saffi
    saffi: Then all the history they teach at the Athenaeum is wrong! Everything before the Year 1 happened in somebody else's world. I'm going to write to them, and I'm going to ENJOY it. ...I think I'm going to be sick first.
  if party brakka
    brakka: Thale too? The Binder? The one we swear BY?
    mab_ferrun: All five of them helped. Only the sixth refused.
    brakka: Then every oath in Gravenhold is sworn on a god who did that. Hrm. HRM. ...Good. Then he can answer for it. I'll serve him a writ.
  if party nib
    nib: And Nix? The Blot? Nib's Nix?
    mab_ferrun: Nix too, little brother.
    nib: Huh. Nib always said the world was a joke Nix told. Nib does not think it is funny now.
  if party corwin
    corwin: They were asked to do something they knew was wrong, and five of the six did it. I once did the same, so I shouldn't judge them. I do anyway.
  mab_ferrun: Now. Hold out your hand.
  * He takes the feather out of the inkwell, wipes the nib on his sleeve, and lays it in {wren}'s palm. It weighs almost nothing. It is slightly warm.
  give plume_dusk_item
  set plume_dusk
  mab_ferrun: The Plume of Dusk. It writes only endings. Remember that, if you are ever tempted to use it as a weapon. It cannot begin anything. It can only finish things, and what it finishes stays finished.
  mab_ferrun: Vesper will write the lists with a goose quill from tonight. She won't like it.
  if plume_leaf and plume_stone and plume_dawn and plume_tides
    mab_ferrun: That makes five. I can hear them on you. They hum when they are close together. Now listen, because this is the most useful thing I can tell you.
  else
    mab_ferrun: You have others with you. I can hear them. They hum when they are close together. You don't have all five yet. When you do, remember this, because it is the most useful thing I can tell you.
  mab_ferrun: All five in one place is what the enemy wants.
  mab_ferrun: Think. To take five Plumes from five strongholds, the Clean Page would have to win five battles. If one person collects all five and carries them in one bag, they only have to win once.
  choice
    "You think I've been allowed to gather them."
      mab_ferrun: I think so. Every one of these was guarded, and you got past every guard. Nobody in a blank mask ever seriously tried to get there before you. I am blind, child, but I am not stupid.
    "Then where do I take them?"
      mab_ferrun: I don't know. But someone will ask you to bring them to a safe place, and it will be someone you trust. When that message comes, be very careful of the one who meets you.
    "Let them try."
      mab_ferrun: They won't need to. That is what I am telling you. I think someone has been watching you the whole way, and letting you do the work.
  mab_ferrun: I can't see how it ends. I have never been able to read anything about you.
  mab_ferrun: Go well, {wren}. If you ever meet Morrow, my goddess, tell her that Ferrun kept the lists straight. And ask her, from me, about the blank lines. I want a real answer.
  rep monks 10
  xp 2500
  quest mq06 100
  * The Plume of Dusk is yours. In the Reading Hall the monk is still reading. It is the life of somebody's grandmother, who kept bees.
  run plume_check

[script mab_ferrun_after]
script:
  if plumes_lost
    mab_ferrun: I heard. The lists shook when it happened. I won't scold you, child. I warned you, and you went because it was someone you loved. That was no fault of yours. They counted on it.
    mab_ferrun: The pen is gone, but you are still here. I would rather have it that way round.
  elif aldric_dead
    mab_ferrun: The Candle King's book came this morning. I read it myself. He worried about a great many people by name, and one of the names was yours.
  else
    mab_ferrun: The desk is very tidy without the pen. I keep reaching for the inkwell. I had it there for forty years.
  choice
    "Sister Inkle has been rewriting the lists." if q.mab_kind == 20
      run mab_kind_report
    "What happens to the Abbey now?"
      mab_ferrun: We go on reading for as long as there is anyone left to read. If the blank comes here, it will find us working.
    "Is there anything you can tell me about myself?"
      mab_ferrun: You take sugar when it is offered and feel you shouldn't. You count the lamps in any town you enter. I'm guessing. I can hear you doing it.
      mab_ferrun: Nothing else. Ask me again at the end. I would like to be there when you find out.
    "Only to say goodbye."
      mab_ferrun: We don't say goodbye here. We say "to be continued". It is the Order's only joke, and we are very proud of it.

[script mab_kind_report]
script:
  mab_ferrun: Ah. So Orrin found her out. He has good eyes. I shall give him better work to do.
  mab_ferrun: I have known for six years. The Hall of Lists is quiet, and I can hear her pen. It stops where something sad happened. Then it waits, and goes on more softly. That is when she changes it.
  mab_ferrun: I let it be, because I wanted to see whether she would tell me. She has not. So she will work in the kitchens for a year and copy nothing. And you may tell her I liked the dog.
  * Ferrun does not seem angry, only sad.
  set mab_kind_told
  rep monks 4
  gold 300
  xp 500
  quest mab_kind 100

[npc mab_reader]
name = Brother Lector
sprite = char.monk
face = face.folk.monk.1
script:
  * He does not look up from the lectern, and he does not stop reading.
  if q.mq06 >= 100
    mab_reader: "...and in her seventieth year she sold the bees, all but the one hive by the door. She kept that one because she liked the noise when she went in and out..."
  elif night
    mab_reader: "...he never did learn to swim. He stood on the bank each summer and held his brother's shirt, and was quite happy with that. In his fortieth year the brother..."
  else
    mab_reader: "...the second child was called Wynn, and she was the one who laughed. He carried her on his shoulders to the fair at Brindleford. He had no money to buy her anything, but she remembered that day all her life..."
  * He goes on. It is the life of an ordinary person, and he reads it as carefully as a king's.

[npc mab_listener]
name = Mother Ripple
sprite = char.murkin_a
face = face.folk.murkin_a.1
script:
  mab_listener: Hush. That is Ripple's husband up there. That is Tolk, being read.
  mab_listener: They are at the part with the punt. Ripple told him the punt would sink. She has waited sixty years for someone to say so out loud.
  if party nib
    nib: Did they get to the bit where he was right about the eels?
    mab_listener: He was NOT right about the eels. ...They read that this morning. Ripple will be having a word with the Abbot.

[npc mab_emeric]
name = Brother Emeric
sprite = char.scholar
face = face.folk.scholar.2
script:
  if q.fen_rubbings == 0
    mab_emeric: I'm Emeric. I study ghost-text. The people of Asterane wrote on everything, and when they were erased, the writing sank under the surface. If you rub the right spot, it comes back.
    mab_emeric: There are three inscriptions in the Sunken Library and below it that none of us has ever brought back. We are readers, not fighters. If you go down, rub what you find, and tell me. I'll pay you, and tell you what they mean.
    quest fen_rubbings 10
  elif q.fen_rubbings == 10
    if fen_rub1_done and fen_rub2_done and fen_rub3_done
      mab_emeric: All three! Slowly, let me write it down. "We have removed the word." "Borrowers are reminded." And the third...
      mab_emeric: The first is an official notice. They had removed the word "grief" from their language, and put up a plaque about it. The second is a library rule. Two thousand years old, and it says to return your books!
      mab_emeric: The third is in a child's writing. "I have hidden it where the page is thin. Do not look for me. Look for it." What did she hide? Where is the page thin? I could work on that line for forty years.
      if party saffi
        saffi: A child, writing on the wall of a state library, and nobody stopped her. She must have been important. An ordinary fourteen-year-old would never be allowed.
        mab_emeric: Fourteen? Why fourteen?
        saffi: The shape of the letters. She still closed her loops like a student. I did that until I was fifteen. ...Don't look at me like that. It's simply how you date handwriting.
      give mab_grey_candle 4
      give seed_wit
      xp 900
      rep monks 3
      quest fen_rubbings 100
    else
      mab_emeric: Three inscriptions. Two are in the Library itself, among the shelves. One is below, in the part we call the Undertext. They are faint. Scribble over any wall that looks too clean.
  else
    mab_emeric: "Look for it." I've started dreaming about a small girl with ink on her sleeve. Thank you. I think.
  if q.mq06 >= 100
    mab_emeric: So it is true, what the walls say about the gods. We have a shelf for books that may not be read aloud. Now I know what is in them.

[npc mab_hosteller]
name = Brother Crumb, the Hosteller
sprite = char.monk
face = face.folk.monk.1
script:
  mab_hosteller: This is the Guesthouse. Pilgrims stay here while they wait to hear their dead read. The bread is free, and so is the bed if you are in mourning. Are you?
  choice
    "No. I'll pay."
      mab_hosteller: Thank you for being honest. Fifty for the room and a candle. The frogs are noisy, I'm afraid.
      inn 50
    "Everyone is, lately."
      mab_hosteller: ...Yes. That's true. I hadn't thought of the blank lines that way. Half price, then.
      inn 25
    "Not tonight."
  if fullmoon
    mab_hosteller: It's full moon. The brothers will be at the pool in the cloister after dark. If you see a reader there you don't know, don't ask us who it is. We don't know either. They aren't one of us.

[npc mab_agnes]
name = Agnes Harrow
sprite = char.villager_f
face = face.folk.villager_f.4
script:
  if q.mab_harrow == 0
    * A woman of about sixty in a travelling cloak. There is a basket on the table, with a loaf she has not touched. She stands up quickly when {wren} comes in.
    mab_agnes: Oh. I thought you were the brother, come to say it was Tam's turn. I beg your pardon.
    mab_agnes: I'm Agnes Harrow, from near Brindleford. My husband Tam was a pikeman at Greywatch. The Keep stopped writing, and then the Crown told us the garrison was "lost". To a soldier's wife that means dead. So I walked here to hear him read.
    mab_agnes: I've waited three weeks. They've read a miller, and a Murkin with a punt, and somebody's grandmother with bees. They're very kind. But they won't tell me when it's Tam's turn, and I think something is wrong.
    choice
      "I'll ask the keeper of the lists."
        mab_agnes: Would you? They might tell you more than me. We were married forty years. I only want to hear his story.
        quest mab_harrow 10
      "I was at Greywatch."
        mab_agnes: You were... Then you'll know. Did you see him? Big man, ginger going grey, hums when he's on watch. No. Don't tell me yet. Ask the Sister first. If it's in the lists, I'll know it's true.
        quest mab_harrow 10
      "I'm sorry for your loss."
        mab_agnes: Thank you. Everyone is sorry. But nobody will read him to me.
  elif q.mab_harrow == 10
    mab_agnes: The Sister with the lists is in the hall with all the shelves, by the west wall. Her name is Vesper. She frightens me a bit.
  elif q.mab_harrow == 20
    mab_agnes: You've asked. I can see it. Sit down, then, and tell me straight. I was a soldier's wife for forty years.
    choice
      "He's not in the lists because he isn't dead. I saw the Greywatch garrison. They're Faded. They've gone grey and forgotten their names, but they still walk their rounds."
        mab_agnes: ...Walking his rounds.
        mab_agnes: He would. Oh, he would, the great fool. He'd forget his own name and still turn out for the second watch.
        mab_agnes: Not dead. Then I'm going to Greywatch. Don't tell me it's dangerous. I'm going to stand in front of that man and say "Tam Harrow, your supper's cold", and see if he remembers me.
        if party corwin
          corwin: Mistress Harrow. I commanded at Greywatch once. Go in by the east postern. The sergeant there still lets people through if you speak to him firmly. And... your husband still hums. On the north wall. I heard him, and didn't know who it was.
          mab_agnes: What tune?
          corwin: "The Miller's Grey Mare." Badly.
          mab_agnes: That's him. That's him. Oh, bless you, ser.
        mab_agnes: Take this. It was for the monks, to pay for the Reading. He won't be needing one.
        set mab_harrow_truth
        gold 400
        give draught 2
        xp 600
        quest mab_harrow 100
      "The lists are slow. It could be a year. Go home, Agnes. They'll send word."
        mab_agnes: A year. Well. They've a lot of people to get through, I suppose.
        mab_agnes: I'll go home, then. I'll keep his chair by the fire. I'd rather wait there than here. Here I keep thinking every footstep is the brother.
        mab_agnes: You're kind. I won't ask whether you told me everything. Here, for your trouble. Light a candle for him on your way out, if they'll let you.
        gold 200
        xp 300
        quest mab_harrow 100
        if party elowen
          elowen: She will wait at home for a man who is still walking a wall at Greywatch. You meant to be kind. So did Mother Lacuna.
      "I need another moment."
        mab_agnes: Take your time. I've waited three weeks. I can wait a bit longer.
  elif mab_harrow_truth
    mab_agnes: I'm off at first light. The hosteller's given me a loaf and a map. He thinks I'm mad. I haven't felt this well in a year.
  else
    mab_agnes: I'm packing. It's a long road home, and there'll be nobody there. But it's my home.

[npc mab_pilgrim]
name = Yusuf al-Katib
sprite = char.qasrethi_m
face = face.folk.qasrethi_m.4
script:
  mab_pilgrim: I'm Yusuf al-Katib, a paper merchant from Zahirat. I supply the Abbey. They have bought forty reams a year for the lists since my grandfather's time.
  mab_pilgrim: This year they bought forty and used only nineteen. I came to ask if the paper was bad. The Sister said no. She said people have stopped dying in the proper way. Then she offered me soup.
  if library_burned
    mab_pilgrim: Did you hear that the Great Library burned? I sold them half that paper. It helps to sit here for a while, with people who keep every page.
  elif library_saved
    mab_pilgrim: They say a foreigner with a lamp helped put out the fire in the Great Library. I sold them half that paper. If you ever meet that person, please thank them for me.

[npc mab_almoner]
name = Sister Thrift, the Almoner
sprite = char.priest
face = face.folk.priest.6
script:
  mab_almoner: This is the Almonry. We sell what the Abbey can spare. I am sorry about the prices. I set them myself.
  choice
    "Show me."
      shop mab_almonry
    "What are the grey candles?"
      mab_almoner: Reading-candles. Brother Tallow makes them. One burns for as long as it takes to read an ordinary life. Mages say they clear the head.
    "Nothing."

[npc mab_vesper]
name = Sister Vesper
sprite = char.priest
face = face.folk.priest.5
script:
  if q.pdw_hat == 10
    mab_vesper: I am Vesper. I keep the lists for the Gloamfen and the southern roads. You have a paper there. Give it to me, please.
    * She reads the eel-skin once. Then she goes along the shelves, takes down one ledger after another, and lays them open on the table. They are the lists of the dead for the last nine years.
    mab_vesper: There. And there. And there. You have twenty-nine names. I have twenty-nine blank lines for Puddlewick, between the spring of 1190 and this morning. I can't prove they are the same twenty-nine. But I think they are.
    mab_vesper: A blank line does not mean that someone died. Tell him that clearly. The dead are sent to us to be read. These people have not been sent to us.
    if party nib
      nib: Sister. Is there a page for a place called the Lower Lilies? South water. Forty houses and a bell.
      * Vesper looks at him for a long moment. Then she goes to the far shelf, brings back a ledger and opens it. It is a whole page of numbered lines, forty-one of them, all blank.
      mab_vesper: I ruled that page myself. I remember wondering why. Forty-one.
      nib: Forty-one is right. Forty houses, and Nib. They ruled a line for Nib.
      mab_vesper: Then I know whose line that one is. You are plainly not dead, so I can't write on it. But I will keep the page open at your line, until the others can be written next to you.
    quest pdw_hat 20
  elif q.mab_harrow == 10
    mab_vesper: Harrow, Tam, pikeman, Greywatch. Yes. His wife asks the hosteller every morning, and the hosteller asks me. I was afraid to tell her the truth, so I said "not yet".
    mab_vesper: There is no line for Tam Harrow. There are a hundred and eleven blank lines under "Greywatch, the garrison of". They all came in one night, two winters ago. I sat up and watched them appear.
    mab_vesper: I don't know what to tell her. Her husband isn't dead, and our Rule only covers the dead. You have been to Greywatch, I think. You may know more than I do. Tell her what you think is best.
    quest mab_harrow 20
  elif q.mq06 >= 100
    mab_vesper: I have to use a goose quill now. It is perfectly adequate. It spatters, but it is perfectly adequate.
  else
    mab_vesper: I am Vesper. I keep the lists. If you are looking for a name, tell me the parish and the year. And please don't stand so close.
  if q.mab_kind == 10
    mab_vesper: Somebody is changing entries? In MY hall? I check every ledger in the evening. ...I check the lists. I don't re-read the lives. We trust the copyist to do that properly.

[npc mab_orrin]
name = Novice Orrin
sprite = char.child_m
face = face.folk.child_m.2
script:
  if q.mab_kind == 0
    mab_orrin: Please. You're from outside. You won't tell anyone I told you?
    mab_orrin: I shelve the lives after they've been read. I'm not meant to read them, but I looked at one. Old Tolk the puntman's. In the book he owed his brother money when he died, and they weren't speaking. But in the Reading they'd made up again at the end. There was a bit with a dog.
    mab_orrin: Somebody is changing the lives of the dead. That's the worst thing you can do here. Will you find out who? I daren't. I'm eleven.
    quest mab_kind 10
  elif q.mab_kind == 10
    mab_orrin: Only three of us handle a life before it's read out. Me. Sister Vesper, who'd never do it. And Sister Inkle, who makes the fair copy for reading. She's nice. She gives me bits of gold leaf.
  elif q.mab_kind == 20
    mab_orrin: Was it Sister Inkle? You look like it was. What shall I do? If the Abbot hears, she'll be sent out of the Hall.
    choice
      "You were mistaken, Orrin. You shelved the wrong book. Say nothing."
        mab_orrin: ...I wasn't mistaken. But I can say I was. Brother Hasp says I'm mistaken about most things.
        * He goes back to his shelving. He handles the books more slowly than before.
        set mab_kind_kept
        xp 400
        quest mab_kind 100
      "I'll take it to the Abbot. You don't have to deal with it."
        mab_orrin: He's in the Reading Hall. I'm glad it's you and not me.
      "I haven't decided."
        mab_orrin: Me neither. I decide to tell, and then I see her feeding the cat, and I can't.
  elif mab_kind_kept
    mab_orrin: Old Tolk's widow came out of the Hall smiling. She said "fancy them knowing about the dog". There wasn't ever a dog. I don't mind any more. Is that bad?
  else
    mab_orrin: Sister Inkle is in the kitchens. She waved at me with a ladle. The Abbot's given me her desk, to learn to make copies. He said: "Copy what is there. If you ever want to improve it, come and tell me first."

[npc mab_inkle]
name = Sister Inkle
sprite = char.priest
face = face.folk.priest.6
script:
  if q.mab_kind == 10
    * A round, quick woman with gold leaf on her cuff is writing out a page. Her pen stops, waits, and then goes on more softly than before.
    mab_inkle: I'm Sister Inkle. I make the reading copies. The books of the dead have terrible handwriting, so I write them out neatly for the reader.
    choice
      "Old Tolk's book. That isn't how his life ended."
        mab_inkle: ...No.
        mab_inkle: He'd quarrelled with his brother over eleven silver and a punt. They loved each other for sixty years. He was going to go round on the Thursday and make it up. It's all through the book. But he died on the Tuesday.
        mab_inkle: His widow walked here to hear it. So I wrote that he went round on the Thursday. And I gave them a dog. I don't know why. They seemed like people who would have a dog.
        mab_inkle: I've done it for six years. Not often. Only when someone died at a bad moment, before they could put things right. I know the Rule says we mustn't guess. But I know what they meant to do.
        choice
          "You have no right to change it."
            mab_inkle: No. I know. But they ran out of time, and it seems so unfair.
          "It's a lie, but it's a kind one."
            mab_inkle: It's still a lie. I know that every time. I do it anyway, and then I say my prayers twice.
          "Does the Abbot know?"
            mab_inkle: Probably. He's blind, not deaf. He has never said anything. I think he's waiting to see what I'll do. I keep hoping he'll stop me.
        mab_inkle: Tell him, or don't. I won't ask you either way. But if you do, please tell him about the dog. I'd like someone to know about the dog.
        quest mab_kind 20
      "Nothing. Carry on."
        mab_inkle: Peace on your road.
  elif q.mab_kind == 20
    mab_inkle: You can tell him, or tell the boy he was mistaken. I don't know which is right. I'm sorry I put you in this position.
  elif mab_kind_told
    mab_inkle: I'm in the kitchens for a year. He sent word that he liked the dog. I cried into the soup.
  elif mab_kind_kept
    mab_inkle: The boy came to my desk and said he'd been mistaken. He looked so unhappy. I've stopped now. I copied the end of the miller's wife exactly as it was. It was hard to do.
  else
    mab_inkle: I'm Sister Inkle. I make the fair copies. Mind the gold leaf, it gets on everything. Even the cat.

[npc mab_tallow]
name = Brother Tallow
sprite = char.monk
face = face.folk.monk.2
script:
  if q.mab_candle == 0
    mab_tallow: I'm Tallow. I make the candles, one for every Reading, cut to the length of the life. I'm not much good at sums, but I manage.
    mab_tallow: I have a problem. Beeswax smokes, and the readers' eyes are going bad. The bog wisps leave a wax on the reeds that burns cold and white and steady. Three lumps would last me a season. The Lantern-Minder at Puddlewick knows where to find it. I'd go, but I've forty candles to dip.
    choice
      "I'll fetch it."
        mab_tallow: Bless you. Three lumps. Don't breathe it in. It makes you homesick.
        quest mab_candle 10
      "What is a wisp, do you know?"
        mab_tallow: Marsh gas, I always thought. Why? Is it something else? Tell me when you've got the wax.
        quest mab_candle 10
      "Not now."
  elif q.mab_candle == 10
    mab_tallow: Look for the Lantern-Minder in Puddlewick. He has a hut at the south-east of the town with too many lamps in it.
  elif q.mab_candle == 20
    mab_tallow: You've got it! I can smell it from here, like rain. Hand it over and I'll have wicks in it by this evening.
    choice
      "Here. Three lumps."
        take fen_wisp_wax 3
        mab_tallow: Lovely stuff. Look at that. It shines like the moon.
        mab_tallow: Here are some candles for you, and the Abbey's thanks. The readers will see their page tonight.
        give mab_grey_candle 5
        gold 250
        xp 500
        set mab_candle_given
        quest mab_candle 100
        if party nib
          nib: Nib is not going to say anything.
      "Wait. The wisps are people. They're Faded Murkin from Puddlewick. This wax comes from them."
        mab_tallow: ...
        mab_tallow: People. Not dead. Not read.
        * He puts down the candle frame and wipes his hands on his apron for a long time.
        mab_tallow: And I wanted to burn that wax to read for the dead, when they can't have a Reading themselves. No. Oh, no. That would be wrong.
        mab_tallow: Take it back to the Minder. Tell him I'm sorry I asked. The readers can squint. And here, for your trouble. I was going to make these from the wax. I'm glad they're only beeswax.
        give mab_grey_candle 3
        give dusk_ward
        xp 700
        rep monks 3
        take fen_wisp_wax 3
        set mab_candle_refused
        quest mab_candle 100
      "Not yet."
        mab_tallow: Don't leave it in the sun. I don't know what would happen.
  elif mab_candle_given
    mab_tallow: The wisp-wax burns well, cold and steady. But the reader says that when he uses it he keeps losing his place and ending up on a blank line. I've told him it's his eyes.
  else
    mab_tallow: Back to beeswax and squinting. I put a short candle by the pool each night, for the Puddlewick people. They can't have a Reading, but they can have a light.

[npc mab_gardener]
name = Sister Marrow
sprite = char.villager_f
face = face.folk.villager_f.3
script:
  mab_gardener: I'm Marrow. I grow leeks for the Abbey to eat, and that one bed of night-stock by the wall. It only opens after dark. The Abbot likes it, because he can smell it.
  if night
    mab_gardener: There, smell that. It's worth the midge bites.
  if q.mq06 >= 50 and q.mq06 < 80
    mab_gardener: You're going to the Library? My brother went down there, before he became a monk. He came back up and planted that flower bed. He never said why. I water it for him.

[npc mab_novice]
name = Novice Wim
sprite = char.child_f
face = face.folk.child_f.3
script:
  mab_novice: I'm sweeping. It's meant to teach me patience. So far it's taught me sweeping.
  mab_novice: There are three graves in the south corner. I asked whose they are, and Brother Hasp said "the ones who wanted to hear the frogs". That's not a name!
  if q.mq06 == 40
    mab_novice: The Abbot? He's under the big roof, over there. He knew my name before I said it. I was really cross. I'd practised saying it.

[npc mab_ringer]
name = Brother Dolour
sprite = char.monk
face = face.folk.monk.1
script:
  mab_ringer: EH? The BELL? There is no bell. I'm the bell-ringer. They took the bell down in the Year 600 because it interrupted the Reading, but they kept the job. I stand by the rope every hour and think about ringing it.
  mab_ringer: I'm stone deaf anyway. It makes no difference.

[npc mab_tace]
name = Brother Tace
sprite = char.monk
face = face.folk.monk.1
script:
  if newmoon
    * The silent brother looks up at the black sky, where there is no moon. Then he speaks, carefully.
    mab_tace: Good evening. Forgive me, I'm out of practice.
    mab_tace: The moon is Morrow's lamp, and she hears us by it. Nineteen years ago I could not stop telling lies, small ones. So I vowed never to speak where she could hear me. I talk only when there is no moon, one night in twenty-nine.
    mab_tace: There is something I want to tell you. Nineteen years ago, in the north house, I read aloud for the Abbot. A letter came for him from a lamplighter in Caldermark. He had me read it three times.
    mab_tace: I can't tell you what was in it. The Abbot must do that. But there was one hard word in it, and the third time I changed it to a softer one. He knew at once. He only said: "Read what is there."
    mab_tace: That was the night I took the vow. So it was because of you, in a way. I have long wanted to thank you. I talked far too much.
    if !mab_tace_gift
      set mab_tace_gift
      mab_tace: And take this. I have kept it in my sleeve for you for a month.
      give seed_will
  else
    * The brother bows his head and puts a finger to his lips. He points up at the moon and shrugs. He is not allowed to talk.
    if fullmoon
      * Tonight he only looks at the water in the pool. He takes care not to look up.

[npc mab_plop]
name = Brother Plop
sprite = char.murkin_b
face = face.folk.murkin_b.4
script:
  mab_plop: Brother Plop, the only Murkin in the Order. Plop reads the Murkin dead. The other brothers kept saying "I" when they read, and the widows complained.
  mab_plop: It is hard, being a Murkin monk. The Rule says keep silent at meals. Plop's people only do that when somebody has died. So every meal feels like a funeral.
  if party nib
    nib: A frog in a habit. Does it itch?
    mab_plop: Very much. Brother Plop knows you, Nib of the south water. Plop read a puntman from Lower Lilies once, long ago, before it was erased. There were forty houses in his life, and every one had a name.
    nib: You READ one? Out loud? Then somebody else has heard it. Then it really happened.
    mab_plop: It is on the shelf. Third bay, under L. Nobody remembers shelving it but Plop, and Plop does not know why. Plop will read it to you, any evening you come. All of it.
  if q.mq06 >= 100
    mab_plop: So the gods erased the people of Asterane. Plop's people always said Nix dropped the world and Morrow is sorry about it. It seems they were nearly right.

[npc mab_cat]
name = Ibid
sprite = char.cat
face = face.folk.cat.2
move = wander
script:
  * A grey cat with a bit of gold leaf on one ear.

[npc mab_moonreader]
name = A Reader at the Pool
sprite = char.ghost
face = face.folk.ghost.1
script:
  * A monk is kneeling at the moon-pool, reading a book by the light in the water. The habit is a thousand years out of date. The other monks walk past and do not look.
  "The Reader at the Pool": ...and the one with no line. Yes. I looked for you at every full moon, and there was never anything to read. I liked that. It was a rest.
  "The Reader at the Pool": I was the first abbot here. I wanted to see how the story came out, so I stayed. Don't tell Ferrun. He would feel he had to read me.
  if !mab_moonreader_gift
    set mab_moonreader_gift
    "The Reader at the Pool": Take this candle-end. It is from the first Reading in this house. He was a fisherman, and lived forty-one years. It has never quite gone out.
    give well_water 2
    xp 500
  else
    "The Reader at the Pool": Go in, child. Morrow is reading tonight, and you make her lose her place.

[script mab_pool_scene]
script:
  if fullmoon and !mab_pool_full
    set mab_pool_full
    * The full moon shines in the pool. Under it, on the black stone of the bottom, there is writing: many fine lines, moving slowly upward. It is too small to read.
    if party elowen
      elowen: That is Morrow, reading the fen line by line. I can feel it when she reaches me. It is like being stared at from across a room.
  elif newmoon and !mab_pool_new
    set mab_pool_new
    * There is no moon in the pool tonight. The water is black and still. Somewhere a monk who has not spoken all month clears his throat.
  elif !mab_pool_seen
    set mab_pool_seen
    * The moon-pool. They think it rude to stare at the moon, so the brothers come here at night and look at it in the water.

[script mab_rub_wall]
script:
  * In the south-east corner the wall is older than the rest of the Abbey. As you scribble, tall thin letters show through the whitewash.
  "Ghost-text": HOSPITAL OF THE SOUTHERN GARDENS. CLOSED IN THE FOUR HUNDREDTH YEAR OF HEALTH, AS IT IS NO LONGER NEEDED. THE BEDS HAVE BEEN GIVEN TO THE SCHOOLS.
  * The Abbey was built on top of a hospital from Asterane. It had closed because nobody was ill any more.
  if !mab_rub_wall_done
    set mab_rub_wall_done
    xp 200

[script mab_rub_lists]
script:
  * On the end of the last shelf there is some writing scratched in the wood. It looks about a hundred years old.
  "Scratched in the wood": I HAVE READ 4,112 LIVES. NOT ONE OF THEM THOUGHT IT WAS LONG ENOUGH, AND THE HAPPY ONES LEAST OF ALL. I AM TIRED. BR. ANSELM.
  * Under that, in careful square capitals: SO AM I, BROTHER. KEEP READING. F.
  if !mab_rub_lists_done
    set mab_rub_lists_done
    xp 200
