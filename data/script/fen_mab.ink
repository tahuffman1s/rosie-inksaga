# The Moon Abbey of Morrow: the Ashen Monks, Abbot Ferrun, and the lists of the dead.

[script mab_enter]
script:
  if !mab_seen
    set mab_seen
    * The lily-road ends at an island of grey stone with a grey wall round it and one gate. No bell is ringing. From somewhere inside comes a single voice, reading aloud at walking pace, as it has without a break for eleven hundred years.
    if party elowen
      elowen: Listen. One voice, and it does not hurry, and it does not stop. I had thought I would dislike this place. I find that I only dislike how much I want to sit down in it.
    if party saffi
      saffi: The southern house of the Ashen Monks. Founded in the Year 90. Never sacked, never taxed, never once late with a funeral. Aunt... the Calligarch sends them paper every spring. I always wondered what for.
    if party brakka
      brakka: Good stone. Honest stone, nothing clever. They cut it to last and then got out of its way. ...I'll keep my voice down. I CAN, you know.
    if party nib
      nib: Nib is going in by the gate. Like a pilgrim. If a monk asks Nib about a goat's toe, nobody knows Nib, Nib is a different frog.

[npc mab_porter_gate]
name = Brother Hasp, the Porter
sprite = char.monk
face = face.folk.monk.0
script:
  if q.mq06 >= 30 and has pdw_lily_token
    mab_hasp: The lily-token. And a lamp on your belt, and the look of somebody who has been walking towards this gate for longer than they knew.
    mab_hasp: The Abbot said: "Do not let them stand in the rain." It is not raining. I have been troubled all month about whether to let you stand in the dry. Come in.
    if party nib
      mab_hasp: The Murkin also. Yes, I know you. The goat was read with full honours. It is shelved under G. You are forgiven, and you are watched.
      nib: Nib is touched. Nib is touching nothing else.
    quest mq06 40
    warp mab_abbey 21,5
  elif q.mq06 >= 10
    mab_hasp: Peace on your road. The Abbey receives who the marsh sends, and the marsh sends by the lily-road, with the Mayor of Puddlewick's token. I do not see a token.
    mab_hasp: It is not that I doubt you. A porter who started going by faces would have to start having opinions, and then where would the Order be.
  else
    mab_hasp: Peace on your road. The Abbot is reading and sees no one. He did leave word: "When the lamplighter comes carrying a feather, wake me." You carry a lamp. I see no feather.
    mab_hasp: Come back when your errand has caught up with you. The guest-loaf will keep. It has kept since Tuesday.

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
    mab_porter: The Reading Hall is the long roof to the west. He is at the desk under the three altars. He will know you are there; do not cough to announce yourself, it annoys him.
  elif q.mq06 < 80
    mab_porter: So he has sent you to the Library. He sends very few. Most who ask for the pen, he gives a cup of water and a kind word and they find by evening that they did not want it.
  elif q.mq06 == 80
    mab_porter: Back. And all of you. I had the infirmary made up, and I am pleased to have wasted the linen. Go in to him.
  else
    mab_porter: The gate will know you now, token or no. That is not a privilege. It is only that you are in the lists as a friend of the house, and I do go by the lists.
  if newmoon
    mab_porter: No moon tonight. The Reader's lamp is out. If you hear Brother Tace say good evening, do not faint; it is allowed, on the dark nights. He saves it up.

[npc mab_ferrun]
name = Abbot Ferrun
sprite = char.ferrun
face = face.ferrun
script:
  if q.mq06 < 40
    mab_ferrun: Not yet, child. Go round by the gate, and let Hasp have his moment. He has so few.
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
  * The Reading Hall is long and bare and smells of cold wax. At the lectern a monk is reading somebody's life to the empty benches. At the desk beneath the three altars an old man with eyes like wet slate lifts his head, and turns it, exactly, towards {wren}.
  mab_ferrun: There you are. Sit. You have come over the lilies and your boots are having an argument with my floor.
  mab_ferrun: I am Ferrun. I keep the lists. I have been blind forty years, which in this house is no hardship: the dead do not come to us as writing. They come as a weight in the hands, and then as a voice.
  choice
    "You were expecting me."
      mab_ferrun: For nineteen years. I will not pretend the last month was the easiest of them. Hasp has swept that gate so often there is a groove.
    "I've come for the Plume of Dusk."
      mab_ferrun: I know. It is a hand's breadth from my elbow. We will get to it. First let an old man say the thing he has been keeping.
    "Who told you I was coming?"
      mab_ferrun: Nobody. That is rather the point of you. Nobody can tell anybody anything about you. I merely knew that someone would have to come, and that it could only be the one I could not read.
  mab_ferrun: I have read ten thousand lives, child. I held yours once. It was a blank sheet, and it was warm. Someone had only just lifted the pen.
  choice
    "Whose pen?"
      mab_ferrun: I know whose. I am not going to tell you.
      mab_ferrun: Not from cruelty. I read endings for my living, and I have learned what it does to a story to be told its beginning too soon. It stops walking and starts looking over its shoulder. You will have it when it can no longer trip you.
    "Warm?"
      mab_ferrun: Ink keeps a warmth for an hour after it is laid. Every other sheet that has ever come into my hands was cold and full. Yours was warm and empty. A page somebody had tried with all their strength to write on, and the ink would not take.
      mab_ferrun: I have thought about that sheet every day for nineteen years. It is the only time in my life I have been handed a beginning.
    "They say I have no name in the Margin."
      mab_ferrun: They say it as if you had lost something. Listen. Every soul I have read was a sentence already finished somewhere, and only being said aloud. You are the one line in the book that is still being decided. I should be careful who I let pity you.
  mab_ferrun: Now. You have seen Puddlewick. Forty lilies. Here it is forty shelves.
  mab_ferrun: This is what the Order does. When a person dies, their story comes to us: a line in the lists, and a book on the shelf. We read it aloud, once, start to finish, so that it has been heard. Then we shelve it. That is all. We do not judge. We are the ones who listen to the end.
  mab_ferrun: For nine years the lists have had gaps. A line arrives with nothing on it. No book follows. The dead are not coming to us, child, because they are not dying. They are being ended some other way, and we, whose whole craft is endings, are left holding clean paper.
  mab_ferrun: Do you know what a monk of Morrow does with a blank line? He leaves it. We do not guess; guessing is the one sin we have. So the gaps stand, and I have novices who cry at night and cannot say for whom.
  if party corwin
    corwin: Greywatch. A hundred and twelve men on the muster. I'd wager you've a hundred and twelve blank lines for them.
    mab_ferrun: A hundred and eleven. One of them died properly, of a fever, the week before. We read him. He was very proud of a horse. I am glad, Ser Corwin, to give you one that is certain.
  if party elowen
    elowen: Abbot. If one who is fading came to you while they were still... if they asked to be read early. So that it had been heard.
    mab_ferrun: I cannot read the living, Elowen Ashbough. I can do something smaller. I can tell you that your book is on no shelf of mine, and no blank line is waiting for you. I looked this morning. Whatever is being done to you, it is not finished, and it has not been decided.
  mab_ferrun: The pen. You will have seen it on the desk. Everyone sees it and no one does. We write the lists with it. It has written the last line of everyone in the southern world for eleven centuries, and at night Sister Vesper rinses it and stands it in the well.
  mab_ferrun: A man in a blank mask stood where you are standing, last winter, and looked straight at it, and asked me very civilly where we kept the Plume. They cannot conceive of a holy thing being used. It is the only protection it has ever needed.
  choice
    "Then give it to me."
      mab_ferrun: I would, this minute. The Rule will not have it.
    "What does the Rule say?"
      mab_ferrun: One line. Most of our Rule is one line; we spend our words on other people.
    "There's a trial. There's always a trial."
      mab_ferrun: Ha. Yes. I am sorry. Somebody has plainly put you through several.
  mab_ferrun: "The pen that writes the last line goes only to one who has been read." Read through, from the first word to now, and still standing up at the end of it. For anyone else I would take down their book and we would be done by supper.
  mab_ferrun: You have no book. So you must go where the reading is done the old way. South of Puddlewick, a day across the heron-flats, the marsh has half swallowed a house of the people before: the Sunken Library. Asterane built it to read people, not to be read by them.
  mab_ferrun: It will open you like a volume it has been missing. And when it finds no pages, it will turn to whoever is standing next to you and read them instead, aloud, in front of you. They should be told that before they follow you down.
  if party saffi
    saffi: It reads people. Fine. One: I have nothing to hide. Two: that is a lie and I noticed it as I said it. Three: I'm coming anyway, so somebody had better tell me now whether it marks out of ten.
  if party brakka
    brakka: Let it read! I'm an open book. I'm an open SLAB. There's nothing on me I haven't shouted at a tribunal.
    mab_ferrun: It does not read what you have shouted, Runesmith. It reads what you carved small, on the back, where you thought no one would turn you over.
    brakka: ...Hrm.
  if party nib
    nib: Nib would like to wait outside. Nib would like to wait outside of quite a lot of things. But Nib has noticed that the ones who wait outside are the ones nobody remembers were there, so. Down we go.
  if party corwin
    corwin: I know what it'll find in me, Abbot. I've read it myself every night for nine years. It's welcome to the copy.
  mab_ferrun: At the bottom there is a thing we call the Unfinished. It is what the Library makes out of what it reads in you. Finish it. And then come back, and I will put the pen in your hand myself.
  mab_ferrun: One thing more. On the way down, the walls will tell you a story. It is an old one and it is true, and the Order has kept quiet about it for a thousand years, because there was never anyone to tell who could do anything but despair. Listen to all of it.
  set fen_reading_open
  quest mq06 50
  * The Sunken Library is marked on the map now: south of Puddlewick, where the heron-flats drown.

[script mab_ferrun_waiting]
script:
  mab_ferrun: You are still on this side of it. I can hear that. People come back from the Library with a different step: lighter in the heel.
  choice
    "How do I find the Library?"
      mab_ferrun: Back to Puddlewick by the lilies, then south across the flats, a day. You will see a white stair going down into black water, and the water standing back from it as if it had been asked to.
    "What is the Unfinished?"
      mab_ferrun: A knight, usually. Drawn in outline, with pieces not filled in. It will have something of each of you about it: a way of standing, a line you wish you had not said. It is not wicked. It is only what a regret looks like when it is given arms and left alone for a very long time.
      mab_ferrun: Do not be gentle with it. That is the mistake the kind ones make. It does not want sparing. It wants ending.
    "Why does Asterane matter?"
      mab_ferrun: Because you have been told the world was written three times, if you were told anything, and nobody has told you who held the knife the second time. Go and read it off the walls. I will not spoil the Library's one good story.
    "Sister Inkle has been rewriting the lists." if q.mab_kind == 20
      run mab_kind_report
    "I'll go."
      mab_ferrun: Morrow read you kindly. ...Forgive me. Habit. In your case I suppose I must say: go well.

[script mab_finale]
script:
  * Ferrun is at his desk. He has not lit a candle; he never does. The grey feather stands in the inkwell at his elbow. He turns his head before the door has finished opening.
  mab_ferrun: Lighter in the heel. All of you. Sit down, sit down. Somebody give the Runesmith two chairs.
  mab_ferrun: I will not ask what it read in you. That is yours. Tell me what the walls said.
  choice
    "The gods erased Asterane."
      mab_ferrun: Yes.
    "They'd written out death. So the Scriveners scraped them off the page."
      mab_ferrun: Yes. Not for a fault. For a fear.
    "You knew. The Order has always known."
      mab_ferrun: We have. I told you there was no one to tell. Now there is.
  mab_ferrun: That is the first half of the truth, and the Ashen Monks have sat on it since the Year 90 like a hen on a stone. The gods we pray to once looked at a happy people and reached for the knife.
  mab_ferrun: Morrow's hand was on it. My Reader. She has read every one of us since, to the very end, more carefully than anyone has ever been listened to. I have come to think it is by way of apology. I serve her anyway. One can serve an apology. Some days it is the only honest thing to serve.
  set knows_asterane
  if party elowen
    elowen: Then the Fading is not a sickness. It is a habit. They have done this before, and someone has learned it from them.
    mab_ferrun: Someone has. That is the second half, and it is not kept in my house. I think you will find it lower than any library goes.
  if party saffi
    saffi: The whole history faculty at the Athenaeum is wrong. All of it. Every date before the Year 1 is a date in somebody else's world. I'm going to have to write to them. I'm going to ENJOY writing to them. ...I'm going to be sick first.
  if party brakka
    brakka: Thale too? The Binder? The one we swear BY?
    mab_ferrun: All five.
    brakka: Then every oath in Gravenhold is sworn on a god with something to answer for. Hrm. HRM. ...Good. Let him answer. I've a writ for that.
  if party nib
    nib: And Nix? The Blot? Nib's Nix?
    mab_ferrun: All five, little brother.
    nib: Huh. Nib always said the world was a joke Nix told. Nib did not know it was the kind you tell very fast, right after you have broken something.
  if party corwin
    corwin: They had an order they knew was wrong, and five of the six carried it out. I'm in no position to throw stones at that. I'll do it anyway.
  mab_ferrun: Now. Hold out your hand.
  * He takes the feather out of the well, without fuss, as he has every morning for forty years, and wipes the nib on his sleeve, and lays it across {wren}'s palm. It weighs nothing. It is very slightly warm.
  give plume_dusk_item
  set plume_dusk
  mab_ferrun: The Plume of Dusk. It writes one thing only: the last line. Remember that, when you are tempted to think of it as a weapon. It cannot begin anything. It can only say "and that was all" and make it so.
  mab_ferrun: Vesper will write the lists with a goose quill from tonight, and tell me daily that it is perfectly adequate.
  if plume_leaf and plume_stone and plume_dawn and plume_tides
    mab_ferrun: That is five. I can hear them on you; they hum against each other, like strings tuned close. Now listen, because this is the last thing I have and the most useful.
  else
    mab_ferrun: You have others on you. I can hear them: they hum against each other, like strings tuned close. Not yet five. When it is five, remember this, because it is the last thing I have and the most useful.
  mab_ferrun: All five in one place is what the enemy wants.
  mab_ferrun: Think. Five Plumes in five strongholds is five sieges, and the Clean Page is not an army. But five Plumes in one satchel, on one road, carried by someone who trusts the door they are walking towards? That is not a siege. That is a delivery.
  choice
    "You think I've been allowed to gather them."
      mab_ferrun: I think that every one of these was guarded, and every guard has fallen to you, and nobody in a blank mask has once seriously tried to stop you getting there first. I am blind, child. I am not stupid.
    "Then where do I take them?"
      mab_ferrun: I do not know. I know where you will be asked to take them. Somewhere safe, somewhere warded, somewhere with a kind face at the door. When that summons comes, look hard at the face.
    "Let them try."
      mab_ferrun: They will not try. That is what I am telling you. Trying is for people who are behind. Someone has been reading over your shoulder the whole way, and has not once needed to reach out.
  mab_ferrun: I cannot see the end of it. I have never been able to see anything of yours. It is the most restful thing about you.
  mab_ferrun: Go well, {wren}. And if you should meet my Reader on your road, at the last page or after it, tell her that Ferrun kept the lists straight. And ask her, from me, about the blank lines. She will know I am not asking for comfort.
  rep monks 10
  xp 2500
  quest mq06 100
  * The Plume of Dusk is yours. In the Reading Hall the voice at the lectern has not paused: somebody's grandmother, who kept bees, is nearly at her end, and is being heard.
  run plume_check

[script mab_ferrun_after]
script:
  if plumes_lost
    mab_ferrun: I heard. The whole fen heard; the lists shook. Do not come to me for a scolding, child, I have none. I warned you about a door, and you walked up to it with your eyes open, because the face at it was one you loved. That is not a fault. It is only what they counted on.
    mab_ferrun: The pen is gone. The hand that held it is not. I would still rather it were you.
  elif aldric_dead
    mab_ferrun: The Candle King's book came this morning. A gentle hand, small margins. I read it myself. He worried about a great many people by name, and one of the names was yours.
  else
    mab_ferrun: The desk is very tidy without it. I keep putting my hand where the well was. Forty years; the elbow remembers.
  choice
    "Sister Inkle has been rewriting the lists." if q.mab_kind == 20
      run mab_kind_report
    "What happens to the Abbey now?"
      mab_ferrun: We go on. A monk reads until there is nobody left to read, and then, I suppose, he reads the room. If the blank comes here, it will find us in the middle of a sentence. I can think of worse ways to be found.
    "Is there anything you can tell me about myself?"
      mab_ferrun: That you take sugar when it is offered and feel you ought not. That you count lamps in any town you enter. I am guessing: I can hear you doing it.
      mab_ferrun: Of the rest, nothing. Ask me again at the end. I should like to be there when you find out; I have never in my life been surprised by a last page.
    "Only to say goodbye."
      mab_ferrun: We do not say that here. We say: "to be continued". It is a joke. It is the Order's only one. We are very proud of it.

[script mab_kind_report]
script:
  mab_ferrun: Ah. Orrin found her out. He has good eyes; I shall have to give them something better to look at.
  mab_ferrun: I have known for six years. I am blind, and the Hall of Lists is quiet, and her pen stops in a different place from the others': it stops where a hard thing is, and waits, and then goes on more softly. One hears a lie being decided on.
  mab_ferrun: I let it be because the dead do not mind, and because I wanted to see whether she would tell me. She has not. So. She will go to the kitchens for a year, where kindness is a virtue and not a forgery, and she will copy nothing. And you may tell her I said the dog was a good touch.
  * Ferrun does not seem angry. He seems like a man shelving a book he had hoped would end differently.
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
  * He does not look up from the lectern, and he does not stop.
  if q.mq06 >= 100
    mab_reader: "...and in her seventieth year she sold the bees, all but the one hive by the door, which she said was not for honey but for the noise. She liked to be told, as she went in and out, that something was getting on with things..."
  elif night
    mab_reader: "...he never did learn to swim. He stood on the bank each summer and held his brother's shirt, and thought that this was his part, and was not unhappy in it. In his fortieth year the brother..."
  else
    mab_reader: "...the second child was called Wynn and was the one who laughed. He carried her on his shoulders to the fair at Brindleford and bought her nothing, having nothing, and she remembered it all her life as the day she was given the whole fair..."
  * It goes on. It is nobody's life in particular. It is being read as if it were a king's.

[npc mab_listener]
name = Mother Ripple
sprite = char.murkin_a
face = face.folk.murkin_a.1
script:
  mab_listener: Hush. That is Ripple's husband up there. That is Tolk, being read.
  mab_listener: He is at the part with the punt. Ripple told him the punt would sink. Sixty years she has been waiting for someone to say out loud, in a holy place, that Ripple told him.
  if party nib
    nib: Did they get to the bit where he was right about the eels?
    mab_listener: He was NOT right about the eels. ...They read that this morning. The monk read it very fairly. Ripple will be having a word with the Abbot.

[npc mab_emeric]
name = Brother Emeric
sprite = char.scholar
face = face.folk.scholar.2
script:
  if q.fen_rubbings == 0
    mab_emeric: Emeric. I read ghost-text, which is to say I squint at walls. The people before wrote on everything, and when they were scraped away the writing went under the surface, like a bruise. Rub the place and it comes up.
    mab_emeric: There are three inscriptions in the Sunken Library and beneath it that no brother of ours has ever come back with: we are readers, not fighters. If you are going down, rub what you find, and tell me. I can pay in candle-ends and in what they say.
    quest fen_rubbings 10
  elif q.fen_rubbings == 10
    if fen_rub1_done and fen_rub2_done and fen_rub3_done
      mab_emeric: All three! Slowly, slowly, let me write. "We have removed the word." "Borrowers are reminded." And the third...
      mab_emeric: The first is a notice of triumph. They had cut "grief" out of the language, and put up a plaque. The second is a library rule, and I love it more than I can say: two thousand years, and "books must be returned".
      mab_emeric: The third is a child's hand. "I have hidden it where the page is thin. Do not look for me. Look for it." Hidden what? Thin where? I shall be forty years on that line and die happy and ignorant.
      if party saffi
        saffi: A child's hand, in a state archive, on the wall, unsupervised. Whoever she was, she had rank. Nobody lets an ordinary fourteen-year-old write on a library.
        mab_emeric: Fourteen? Why fourteen?
        saffi: The letter-forms. She was still closing her loops like a student. I did, until I was fifteen. ...Don't look at me like that, it's simply palaeography.
      give mab_grey_candle 4
      give seed_wit
      xp 900
      rep monks 3
      quest fen_rubbings 100
    else
      mab_emeric: Three inscriptions. Two in the Library proper, among the stacks; one below, in the part we call the Undertext. The marks are faint. Scribble over anything that looks too clean.
  else
    mab_emeric: "Look for it." I have started dreaming about a small determined person with ink on her sleeve. Thank you. I think.
  if q.mq06 >= 100
    mab_emeric: So it is true, what the walls say of the Scriveners. We have a shelf for books that cannot be read aloud. I had always supposed it was for indecency. It is for that.

[npc mab_hosteller]
name = Brother Crumb, the Hosteller
sprite = char.monk
face = face.folk.monk.1
script:
  mab_hosteller: The Guesthouse. Pilgrims come to hear their dead read; we give them a bed while they wait their turn. The loaf is free. The bed is free to mourners. Are you a mourner?
  choice
    "No. I'll pay."
      mab_hosteller: Honest. Fifty for the cell and the candle. The dead will not keep you awake. The frogs will.
      inn 50
    "Everyone is, lately."
      mab_hosteller: ...Yes. That is so. I had not thought of the blank lines that way. Half price, then, and I shall argue it with the Almoner.
      inn 25
    "Not tonight."
  if fullmoon
    mab_hosteller: Full moon. The brothers will be at the pool in the cloister after dark, not looking up. If you go out, walk softly, and if you see a reader there you do not know, do not ask us who it is. We do not know either. They have never been on the roster.

[npc mab_agnes]
name = Agnes Harrow
sprite = char.villager_f
face = face.folk.villager_f.4
script:
  if q.mab_harrow == 0
    * A woman of Caldermark, sixty, in a travelling cloak that has been slept in. A basket on the table, a loaf in it untouched. She stands when {wren} comes in, as if a name might be about to be called.
    mab_agnes: Oh. I thought you were the brother, come to say it was Tam's turn. I beg your pardon.
    mab_agnes: Agnes Harrow, from Brindleford way. My husband was pikeman at Greywatch. Tam. When the Keep stopped writing, and then the Crown sent round to say the garrison was "lost", well. Lost is dead, in a soldier's wife's language. So I walked here to hear him read.
    mab_agnes: Three weeks, I've waited. They've read a miller, and a Murkin with a punt, and somebody's grandmother with bees. They're very kind. But they won't tell me when it's Tam, and I think they're being kind about that too.
    choice
      "I'll ask the keeper of the lists."
        mab_agnes: Would you? They talk to you different, I've seen it. I only want to hear it. Forty years, and I'd like to know what he made of them.
        quest mab_harrow 10
      "I was at Greywatch."
        mab_agnes: You were... Then you'll know. Did you see him? Big man, ginger going grey, hums when he's on watch. No. Don't tell me here. Ask the Sister first. I want it from the lists. If it's in the lists it's true.
        quest mab_harrow 10
      "I'm sorry for your loss."
        mab_agnes: Thank you. Everyone is. I've a basket of sorry. What I haven't got is a Reading.
  elif q.mab_harrow == 10
    mab_agnes: The Sister with the lists is in the hall with all the shelves, by the west wall. Vesper. She frightens me a bit. She looks like she knows the date of everything.
  elif q.mab_harrow == 20
    mab_agnes: You've asked. I can see you've asked. Sit down, then, and say it plain, I was a soldier's wife forty years.
    choice
      "He's not in the lists because he isn't dead. I saw the Greywatch garrison. They're Faded: grey, walking their rounds. They don't know their names."
        mab_agnes: ...Walking his rounds.
        mab_agnes: He would. Oh, he would, the great fool. Forget his own name and still turn out for the second watch.
        mab_agnes: Not dead. Then I've no business in a house for the dead, eating their bread. I'm going to Greywatch. Don't tell me it's dangerous; I've buried two children and a mother-in-law. I'm going to stand in front of that man and say "Tam Harrow, your supper's cold", and see what his feet remember.
        if party corwin
          corwin: Mistress Harrow. I commanded at Greywatch once. Take the east postern; the sergeant there still lets people through if they speak to him like a sergeant. And... he hums. Your husband. On the north wall. I heard him and didn't know who it was. He still hums.
          mab_agnes: What tune?
          corwin: "The Miller's Grey Mare." Badly.
          mab_agnes: That's him. That's him. Oh, bless you, ser.
        mab_agnes: Take this. It was for the monks, for the Reading. He'll not be needing a Reading.
        set mab_harrow_truth
        gold 400
        give draught 2
        xp 600
        quest mab_harrow 100
      "The lists are slow. It could be a year. Go home, Agnes; they'll send word."
        mab_agnes: A year. Well. They've a great many to get through, I suppose.
        mab_agnes: Home, then. I'll keep his chair by the fire. I'd rather wait there than here; here I keep thinking every footstep is the brother.
        mab_agnes: You've a kind way of saying a thing. I'll not ask whether it was the whole of it. Here, for your trouble. Light a candle for him, if they'll let you, on your way out.
        gold 200
        xp 300
        quest mab_harrow 100
        if party elowen
          elowen: She will wait by a chair for a man who is walking a wall forty leagues away. You meant it gently. So did Mother Lacuna.
      "I need another moment."
        mab_agnes: Take it. I've had three weeks of moments; I can spare you one.
  elif mab_harrow_truth
    mab_agnes: I'm away at first light. The hosteller's given me a loaf and a map and a look like I'm mad. I've not felt so well in a year.
  else
    mab_agnes: Packing. It's a long road to an empty chair, but it's mine.

[npc mab_pilgrim]
name = Yusuf al-Katib
sprite = char.qasrethi_m
face = face.folk.qasrethi_m.4
script:
  mab_pilgrim: Yusuf al-Katib, of Zahirat, dealer in paper. I supply the Abbey. Forty reams a year for the lists, the same order since my grandfather's time.
  mab_pilgrim: This year they asked for the same forty and have used nineteen. I came myself to ask if the quality had fallen off. The Sister said no. The Sister said people had stopped dying in the proper manner, and would I like some soup.
  if library_burned
    mab_pilgrim: You know that the Great Library burned. I sold them half that paper. I find I have come a long way to sit among people who keep every page, and say nothing, and be near it.
  elif library_saved
    mab_pilgrim: They say a foreigner with a lamp helped put out the fire in the Great Library. I sold them half that paper. If you ever meet that person, tell them a paper-merchant in a wet country drank their health in soup.

[npc mab_almoner]
name = Sister Thrift, the Almoner
sprite = char.priest
face = face.folk.priest.6
script:
  mab_almoner: The Almonry. What the Abbey can spare, at what the Abbey must charge. I am sorry about the prices. I say that as a formality; I set them.
  choice
    "Show me."
      shop mab_almonry
    "What are the grey candles?"
      mab_almoner: Reading-candles. Brother Tallow makes them. One burns exactly as long as it takes to read a life of ordinary length. Scriveners find they clear the head. I find they sell.
    "Nothing."

[npc mab_vesper]
name = Sister Vesper
sprite = char.priest
face = face.folk.priest.5
script:
  if q.pdw_hat == 10
    mab_vesper: Vesper. I keep the lists for the Gloamfen and the southern roads. You have a paper in your hand and a question behind it. Give me the paper.
    * She reads the eel-skin once. Then she goes along the shelves without hurrying, drawing down a ledger here, a ledger there, and lays them open on the table in a row: nine years of the lists of the dead.
    mab_vesper: There. And there. And there. Twenty-nine names, you say. I have twenty-nine blank lines for Puddlewick, between the spring of 1190 and this morning. I cannot tell you that they are the same twenty-nine. I can tell you that the arithmetic is unkind.
    mab_vesper: A blank line is not a death. Be exact about that when you tell him. We read the dead. These have not been sent to us. Whatever else they are, they are not ours yet.
    if party nib
      nib: Sister. Is there a page for a place called the Lower Lilies? South water. Forty houses and a bell.
      * Vesper looks at him for a long moment, and then, without a word, goes to the far shelf and brings back a ledger and opens it. A whole page: forty-one lines, ruled, numbered, and white.
      mab_vesper: I ruled that page myself. I remember wondering why I was ruling it. Forty-one.
      nib: Forty-one is right. Forty houses, and Nib. They ruled a line for Nib.
      mab_vesper: Then that one, at least, I may write on. Not in this book. You are plainly not dead; you are far too loud. But I shall keep the page open at your line, and when the others come to be written, they will have a neighbour.
    quest pdw_hat 20
  elif q.mab_harrow == 10
    mab_vesper: Harrow, Tam, pikeman, Greywatch. Yes. His wife asks the hosteller every morning. The hosteller asks me. I have been cowardly, and told him "not yet".
    mab_vesper: There is no line for Tam Harrow. There are a hundred and eleven blank lines under "Greywatch, the garrison of", entered all in one night two winters ago. I sat up and watched them come in. It was like watching snow fall onto a page.
    mab_vesper: I do not know what to tell a widow who is not one. The Rule gives me nothing: it was written for the dead. You have been to Greywatch, I think. You may know more than my ledgers. Tell her what you judge she can carry.
    quest mab_harrow 20
  elif q.mq06 >= 100
    mab_vesper: A goose quill. It is perfectly adequate. It spatters on the downstroke and it has no sense of occasion, but it is perfectly adequate.
  else
    mab_vesper: Vesper. The lists. If you want a name, give me the parish and the year, and do not hover; the dead are in no hurry, and so neither am I.
  if q.mab_kind == 10
    mab_vesper: Somebody changing entries? In MY hall? I check every ledger at Compline. ...I check the lists. I do not, I admit, re-read the lives. One trusts a copyist. That is what a copyist is.

[npc mab_orrin]
name = Novice Orrin
sprite = char.child_m
face = face.folk.child_m.2
script:
  if q.mab_kind == 0
    mab_orrin: Please. You're from outside. You won't tell on me for telling.
    mab_orrin: I shelve the lives after they've been read. I'm not meant to read them, only shelve. But I looked at one. Old Tolk the puntman's. And then I heard it read out in the Hall, and it was different. In the book I shelved he'd died owing his brother money, and not speaking. In the Reading they'd made it up, at the end. There was a bit with a dog.
    mab_orrin: Somebody is changing the dead. That's the worst thing you can do here. That's the only thing you can do here. Will you find out who? I daren't. I'm eleven.
    quest mab_kind 10
  elif q.mab_kind == 10
    mab_orrin: Only three of us handle a life between the shelf and the lectern. Me. Sister Vesper, who would sooner eat the ledger. And Sister Inkle, who makes the fair copy for reading. She's nice. She gives me the ends of the gold leaf.
  elif q.mab_kind == 20
    mab_orrin: Was it Sister Inkle? You've got a face like it was. What shall I do? If the Abbot hears, she'll be put out of the Hall.
    choice
      "You were mistaken, Orrin. You shelved the wrong book. Say nothing."
        mab_orrin: ...I wasn't mistaken. But I can be, if that's what's wanted. I'm quite good at it. Brother Hasp says I'm mistaken about most things.
        * He goes back to his shelving. He handles the books a little differently now: more slowly, like things that might have been written by someone he knows.
        set mab_kind_kept
        xp 400
        quest mab_kind 100
      "I'll take it to the Abbot. It isn't yours to carry."
        mab_orrin: He's in the Reading Hall. He already knows what you had for breakfast, probably. I'm glad it's you and not me.
      "I haven't decided."
        mab_orrin: Nor me. I keep deciding and then seeing her give the cat her dinner.
  elif mab_kind_kept
    mab_orrin: Old Tolk's widow came out of the Hall smiling. She said "the dog, fancy them knowing about the dog". There wasn't ever a dog. I've stopped minding. Is that bad?
  else
    mab_orrin: Sister Inkle is in the kitchens. She waved at me with a ladle. The Abbot's given me her desk, to learn the fair hand. He said: "Copy what is there. If you ever want to improve it, come and tell me first, and we shall both be tempted together."

[npc mab_inkle]
name = Sister Inkle
sprite = char.priest
face = face.folk.priest.6
script:
  if q.mab_kind == 10
    * A round, quick woman with gold leaf on her cuff, writing a fair copy. As {wren} comes near, her pen stops; waits; and goes on more softly than before.
    mab_inkle: Sister Inkle. I make the reading copies. The lives come to us in the hand they were lived in, which is to say dreadful, so I write them out fair for the lector.
    choice
      "Old Tolk's book. The ending isn't the one he lived."
        mab_inkle: ...No.
        mab_inkle: He died not speaking to his brother over eleven silver and a punt. Sixty years of love and then that, for the last page, because he happened to die on a Tuesday instead of the Thursday when he'd have gone round and mended it. He was going to. It's all through the book. He just hadn't yet.
        mab_inkle: His widow walked here to hear it. I gave them the Thursday. And a dog. I don't know why a dog. It seemed like a household that would have had a dog.
        mab_inkle: I've done it for six years. Not often. Only where the true last page is an accident, and a cruel one. I know what the Rule says. "We do not guess." I'm not guessing. I'm finishing what they meant.
        choice
          "That's not yours to finish."
            mab_inkle: No. I know. It's theirs, and they ran out of days. That is exactly my complaint.
          "It's the kindest forgery I ever heard of."
            mab_inkle: It's still a forgery. I do know that. I know it every time. I do it anyway, and then I say the long office twice.
          "Does the Abbot know?"
            mab_inkle: He's blind, not deaf, so very likely. He has never said. I think he's waiting to see what I'll do. I keep hoping he'll stop me so I needn't decide.
        mab_inkle: Tell him, or don't. I shan't ask you either way. I'd only ask that if you do, you tell him about the dog. I'd like someone to have known about the dog.
        quest mab_kind 20
      "Nothing. Carry on."
        mab_inkle: Peace on your road.
  elif q.mab_kind == 20
    mab_inkle: Tell him, or tell the boy he was mistaken. Either is a kindness to someone. That's the trouble with kindness; it's never to everybody.
  elif mab_kind_told
    mab_inkle: The kitchens, for a year. He sent word that the dog was a good touch. I cried into the stock. It improved it.
  elif mab_kind_kept
    mab_inkle: The boy came and stood by my desk and said he'd been mistaken, in a voice like a small door shutting. I gave him gold leaf. I've given the last page of the miller's wife exactly as it was. It was hard. It should be.
  else
    mab_inkle: Sister Inkle. Fair copies. Mind the gold leaf, it gets on everything; I've a cat that's worth more than the chalice.

[npc mab_tallow]
name = Brother Tallow
sprite = char.monk
face = face.folk.monk.2
script:
  if q.mab_candle == 0
    mab_tallow: Tallow. Candles. One for every Reading, cut to the length of the life. It's the one piece of arithmetic in the Order and they gave it to me, who can't count past a gross.
    mab_tallow: Here's my trouble. Beeswax smokes; tallow stinks; the lectors' eyes are going. Now, the bog wisps leave a wax on the reeds that burns cold and white and never gutters. Three lumps would do me a season's wicks. The Lantern-Minder at Puddlewick knows where it's to be had. I'd go, but I've forty dipping.
    choice
      "I'll fetch it."
        mab_tallow: Bless you. Three lumps. Don't breathe it in; it makes a man homesick for places he's not been.
        quest mab_candle 10
      "What is a wisp, do you know?"
        mab_tallow: Marsh-gas with ideas, I always took it. Why? Is it something else? Don't tell me. Fetch the wax first and then tell me, or I'll never ask.
        quest mab_candle 10
      "Not now."
  elif q.mab_candle == 10
    mab_tallow: The Lantern-Minder, in Puddlewick. A hut at the south-east of the town with too many lamps in it.
  elif q.mab_candle == 20
    mab_tallow: You've got it! I can smell it from here. Rain on somebody else's roof. Hand it over and I'll have wicks in it by Vespers.
    choice
      "Here. Three lumps."
        take fen_wisp_wax 3
        mab_tallow: Lovely stuff. Look at that. It's like holding a bit of moon.
        mab_tallow: Candles for you, as promised, and the Abbey's thanks. The lectors'll see their page tonight.
        give mab_grey_candle 5
        gold 250
        xp 500
        set mab_candle_given
        quest mab_candle 100
        if party nib
          nib: Nib is not going to say anything. Nib is going to stand here not saying it very loudly.
      "Before you take it. The wisps are people. Faded Murkin, from Puddlewick. This is what they leave."
        mab_tallow: ...
        mab_tallow: People. Not dead. Not read.
        * He puts down the dipping-frame. He wipes his hands on his apron for longer than they need.
        mab_tallow: Then I've been asking to light the Readings of the dead with the leavings of folk who can't get a Reading. No. Oh, no. There's a line somewhere and that's the far side of it.
        mab_tallow: Take it back to the Minder. Tell him the chandler's sorry he asked. The lectors can squint; squinting's honest. And here, for the walk. I was going to make these out of the wax. I'm gladder they're only bees.
        give mab_grey_candle 3
        give dusk_ward
        xp 700
        rep monks 3
        take fen_wisp_wax 3
        set mab_candle_refused
        quest mab_candle 100
      "Not yet."
        mab_tallow: Don't leave it in the sun. I don't know what it does in the sun. Nobody's dared.
  elif mab_candle_given
    mab_tallow: Burns like a dream, the wisp-wax. Cold and steady. Only, the lector says that when he reads by it he keeps losing his place and finding himself on a blank line. I've told him it's his eyes.
  else
    mab_tallow: Beeswax and squinting. I've set a short candle by the pool each night, for the Puddlewick ones. No Reading to go with it. Just so there's a light with their length on it.

[npc mab_gardener]
name = Sister Marrow
sprite = char.villager_f
face = face.folk.villager_f.3
script:
  mab_gardener: Marrow. I grow what the Abbey eats, which is leeks, and what it looks at, which is the one bed of night-stock by the wall. It only opens after dark. The Abbot likes it. He says it is the only flower with the manners to be smelled and not seen.
  if night
    mab_gardener: There, now. Smell that. Worth being bitten for.
  if q.mq06 >= 50 and q.mq06 < 80
    mab_gardener: The Library, is it? My brother went down, before he took the habit. He came up and planted that bed. Never said why. I water it.

[npc mab_novice]
name = Novice Wim
sprite = char.child_f
face = face.folk.child_f.3
script:
  mab_novice: I'm sweeping. I'm meant to be learning patience by sweeping. I'm learning sweeping.
  mab_novice: There's three graves in the south corner and I asked whose, and Brother Hasp said "the ones who wanted to hear the frogs", and I said that's not a name, and he said "No. It's better. It's a preference."
  if q.mq06 == 40
    mab_novice: The Abbot? The big roof, over there. He knew my name before I said it. I was really cross. I'd practised saying it.

[npc mab_ringer]
name = Brother Dolour
sprite = char.monk
face = face.folk.monk.1
script:
  mab_ringer: EH? The BELL? There is no bell. There is a bell-ringer; that's me. They took the bell down in the Year 600 because it interrupted the Reading. They kept the post. I stand by the rope at the hours and think the bell.
  mab_ringer: I am stone deaf. It makes no difference. Everyone agrees I think it very punctually.

[npc mab_tace]
name = Brother Tace
sprite = char.monk
face = face.folk.monk.1
script:
  if newmoon
    * The silent brother looks up at the black sky where no moon is, and then, carefully, as one opens a door that has been shut all month, he speaks.
    mab_tace: Good evening. Forgive the rust.
    mab_tace: I took a vow to say nothing the Reader could hear, nineteen years ago, when I found I could not stop lying. Small lies. Pleasant ones. So I speak when her lamp is out. One night in twenty-nine. I spend the others deciding what is worth it.
    mab_tace: This month it is this. Nineteen years ago I was the Abbot's eyes, in the north house, before he came south. A letter came for him from a lamplighter in Caldermark, and he had me read it aloud. Three times.
    mab_tace: I shall not tell you what was in it. That is his to give, and yours to be given. But there was one hard word in it, and on the third reading I softened it. A small lie. A pleasant one. He knew at once; he always does. He did not rebuke me. He only said: "Read what is there."
    mab_tace: That was the night I took the vow. So you see you have cost me nineteen years of conversation, and I have wanted for a long time to thank you for it. I was a tiresome talker.
    if !mab_tace_gift
      set mab_tace_gift
      mab_tace: Also this. I have had it in my sleeve for a month. It is easier to hand a thing over when one can say "here".
      give seed_will
  else
    * The brother inclines his head and lays a finger to his lips, then points upward, at wherever the moon is, and shrugs like a man who would love to chat but has a prior engagement with heaven.
    if fullmoon
      * Tonight he does not even do that. He only looks at the water in the pool, very carefully not looking up.

[npc mab_plop]
name = Brother Plop
sprite = char.murkin_b
face = face.folk.murkin_b.4
script:
  mab_plop: Brother Plop, the only Murkin in the Order. Plop reads the Murkin dead. The other brothers kept putting the "I" back in, to make it scan, and the widows complained.
  mab_plop: It is hard, being a Murkin monk. The Rule says keep silence at meals. Plop's people believe silence at meals means somebody has died. So Plop eats in a state of constant condolence.
  if party nib
    nib: A frog in a habit. Does it itch?
    mab_plop: Only the vows. Brother Plop knows you, Nib of the south water. Plop read a puntman from Lower Lilies once, long ago. Before. A whole life, forty houses in it, every one with a name.
    nib: You READ one? Out loud? Then it's... somewhere. In somebody's ears. It was said in a holy place and it happened.
    mab_plop: It is on the shelf. Third bay, under L. Nobody remembers shelving it but Plop, and Plop cannot say why he does. Plop will read it to you, any evening you come. All of it. Plop will not put the "I" in.
  if q.mq06 >= 100
    mab_plop: The gods scraped the tall-folk off the page. Well. Plop is a frog and a monk. Nix dropped the world and Morrow is sorry about it; Plop knew that already. It is more or less the catechism, if you read it damp.

[npc mab_cat]
name = Ibid
sprite = char.cat
face = face.folk.cat.2
move = wander
script:
  * A grey cat with a fleck of gold leaf on one ear. It has the air of an animal that has been read to all its life and has reservations about the prose.

[npc mab_moonreader]
name = A Reader at the Pool
sprite = char.ghost
face = face.folk.ghost.1
script:
  * A monk is kneeling at the moon-pool with a book open on the water, reading the reflection by the reflection. The habit is of a cut nobody has worn for a thousand years. The brothers pass and do not see, or have agreed not to.
  "The Reader at the Pool": ...and the one with no line. Yes. I looked for you at the full, every month, and there was never anything to read. Do you know how restful that is? A whole sky of fine print, and one clean space.
  "The Reader at the Pool": I was the first abbot here. I wanted to see how it came out, so I did not go on. Do not tell Ferrun; he would feel obliged to read me.
  if !mab_moonreader_gift
    set mab_moonreader_gift
    "The Reader at the Pool": Take the candle-end. It is from the first Reading in this house: a fisherman, forty-one years, mostly weather. It has never quite gone out.
    give well_water 2
    xp 500
  else
    "The Reader at the Pool": Go in, child. She is reading close tonight, and you make her lose her place.

[script mab_pool_scene]
script:
  if fullmoon and !mab_pool_full
    set mab_pool_full
    * The moon lies in the pool whole and white, and under it, on the black stone of the bottom, there is writing: line upon line, fine as hair, moving slowly upward the way a page moves under a reading eye. It is not possible to make out a word. It is not possible to look away for some time.
    if party elowen
      elowen: She is reading the fen. Line by line. I can feel when she reaches me; it is like being looked at across a room by someone who has not yet decided to speak.
  elif newmoon and !mab_pool_new
    set mab_pool_new
    * No moon in the pool tonight. The water is black right down, and perfectly still, and for once in this house nothing is being read. Somewhere a monk who has not spoken all month clears his throat.
  elif !mab_pool_seen
    set mab_pool_seen
    * The moon-pool. The brothers come here at night to look at the Reader's lamp the polite way, upside down, in water. Whatever the moon is tonight, the pool has it.

[script mab_rub_wall]
script:
  * In the south-east corner the Abbey wall is older than the Abbey. Under the scribble a tall thin script rises through the lime-wash like a watermark.
  "Ghost-text": INFIRMARY OF THE SOUTHERN GARDENS. CLOSED IN THE FOUR HUNDREDTH YEAR OF HEALTH, THERE BEING NO FURTHER NEED. THE BEDS HAVE BEEN GIVEN TO THE SCHOOLS.
  * The monks built a house for the dead on the foundations of a hospital that had run out of patients.
  if !mab_rub_wall_done
    set mab_rub_wall_done
    xp 200

[script mab_rub_lists]
script:
  * On the end of the last shelf, under a rubbing, in an ordinary monk's hand of perhaps a century ago:
  "Scratched in the wood": I HAVE READ 4,112 LIVES AND NOT ONE OF THEM THOUGHT IT WAS LONG ENOUGH. NOT THE HAPPY ONES. THE HAPPY ONES LEAST. BR. ANSELM, WHO IS TIRED.
  * And under that, in a blind man's careful square capitals: SO AM I, BROTHER. KEEP READING. F.
  if !mab_rub_lists_done
    set mab_rub_lists_done
    xp 200
