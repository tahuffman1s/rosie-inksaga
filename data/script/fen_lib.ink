# The Reading: the Sunken Library and the Undertext. Ghost-text of the Second Writing.

[script fen_lib_s1]
script:
  if q.mq06 >= 50 and q.mq06 < 60
    quest mq06 60
  fx dark
  * The lamp dips. The drowned shelves stand up out of the water, whole; the black marsh-light goes gold. The room is full of people who are not there: tall, pale, unhurried, in robes the colour of pages.
  "Ghost-text": THE READING ROOM OF THE SOUTHERN GARDENS, IN THE THREE HUNDREDTH YEAR OF ASTERANE.
  * A child of perhaps nine stands at a lectern with a scrivener's glass to her eye. An old man is beside her. Neither of them casts a shadow, and both of them are laughing.
  "The child": I can see it! Master, I can see it, it's so long! Is that all me?
  "The old scholar": That is your True Name. Every Asteranean reads their own on their ninth birthday. Read me the third clause.
  "The child": "...and she shall be afraid of the dark." But I don't want to be.
  "The old scholar": Then take up the pen. Strike it. Gently: a name is a living thing. There. How is the dark now?
  "The child": ...It's only a room with the lamp out.
  * The gold light holds a moment longer. All down the hall other readers are bent to their own names with pens in their hands, making small corrections, as calm as gardeners.
  fx light
  if party saffi
    saffi: They could READ their True Names. And edit them. That is not scrivening, that is... we write glyphs in the air and hope the world agrees. They were correcting the source.
  if party corwin
    * The light does not go out for Corwin. It narrows. He is standing in a village street at dusk with a written order in his fist, and a woman in a doorway is asking him when the soldiers are coming back.
    "The woman in the doorway": You'll hold the ford, though. Ser? You said the Crown holds the ford.
    * In the vision he does what he did. He folds the order. He mounts. It is only that this time the Library makes him watch his own face while he does it, and it is the face of a man being perfectly obedient.
    corwin: ...
    corwin: That's it, then. That's what it's got. I'd thought it would be the fighting.
    choice
      "You were following an order."
        corwin: Aye. That's what's wrong with it. If I'd run, I could call it fear and be done. I didn't run. I complied.
      "Would you do it again?"
        corwin: That's the question it's asking. That's the whole of the fear, lamplighter: not that I did it. That the next time someone I trust hands me a paper, my hands will fold it before I've read it through.
      "Keep walking. It wants you to stand still."
        corwin: It does, doesn't it. Clever library. Right. Left foot. I've had worse. I've had worse this week.
  * The water is black again, and cold to the knee, and the shelves are slime. But the way down is open.

[script fen_lib_s2]
script:
  fx dark
  * Gold light again, and the sound of a great many people not being in any hurry.
  "Ghost-text": THE FOUR HUNDREDTH YEAR OF HEALTH. A NOTICE TO THE CITIZENS: THE LAST CEMETERY OF ASTERANE IS THIS DAY MADE A PUBLIC GARDEN.
  * A square, and a crowd, and a man in a mason's apron handing a spade to a magistrate, who hands him back a trowel and a packet of seed. Everyone applauds. He is the last gravedigger in the world and he is being retrained.
  "The gravedigger": Four hundred years since I had a customer, your honour. I've kept the edges trim. It seemed only right.
  "The magistrate": And now you shall keep roses. No one in Asterane has died in your lifetime or mine, and no one need. Age is struck. Sickness is struck. Grief is struck: there is no longer a word for it in the lexicon; we have put up a plaque.
  * At the back of the crowd one very old woman, a librarian by her keys, is not clapping.
  "The old librarian": A book with no last page is not a longer book. It is only one that is never finished. I have shelved a great many, your honour. Nobody reads those twice.
  "The magistrate": Madam, you are four hundred and sixty. You might live for ever.
  "The old librarian": I might. I notice nobody has asked me what for.
  * The crowd laughs, kindly. They are very happy. It is the happiest crowd {wren} has ever seen, and something in the back of the neck does not like it.
  fx light
  if party elowen
    elowen: They wrote out grief. Mother Lacuna took it out of my people a jar at a time, and called it medicine. These did it to themselves, all at once, and called it health. I want to despise them. I only see how tired one would have to be.
  if party saffi
    * The gold light keeps hold of Saffi. She is in a room she knows: blue tile, a fountain, forty tutors in a row with their heads bowed. She asks a question. They all agree with it.
    * She says something that is wrong, deliberately, a schoolgirl's error. They agree with that too. They praise the phrasing.
    "A tutor, bowing": The Lady Safiya is correct. The Lady Safiya is always correct.
    saffi: No. No, I got that WRONG, I got it wrong on purpose, somebody tell me...
    * Nobody will. It is a palace. In the vision she is seventy years old and has never once been contradicted, and has never found out whether she was clever, or only obeyed.
    saffi: ...Three things. One. That isn't real. Two. I know it isn't real because I ran away from it. Three...
    saffi: Three. I don't actually know if I'm any good. Nobody told me no until I was sixteen. Everything I think I know, I learned in a room where I couldn't fail.
    choice
      "You've failed plenty since. I was there. You were excellent at it."
        saffi: That is the nicest thing anyone has ever said to me and I am going to pretend you didn't, or I shall cry on an archaeological site.
      "Then ask me. I'll tell you no."
        saffi: You will, won't you. You do it all the time. You said my ward was a doodle.
        saffi: ...It was a doodle. All right. All right. Onward.
      "You corrected a Calligarch to her face. Ordinary people don't."
        saffi: That wasn't cleverness. That was temper. ...Though I did have the citation ready. Fine. Onward.
  * The water closes over the square. Somewhere below, something large turns a page.

[script fen_lib_s3]
script:
  fx dark
  * This time the light is not gold. It is the flat white of a sky before snow, and the Asteraneans in the reading-room have all stopped and are looking up.
  "Ghost-text": THE NINE HUNDREDTH YEAR. OBSERVATIONS OF THE COLLEGE OF WEATHER: THE SKY IS HAVING A DISAGREEMENT.
  * There is no ceiling in the vision. Where the ceiling should be is the edge of something, as the edge of a page is seen from an ant's height. Six shapes lean over it. They are too large to have faces.
  "A voice like noon": They have read themselves. They are rewriting what We wrote. There is no clause of ours left in them that they have not improved.
  "A voice like stone": They do not die. A thing that does not end cannot be bound. We made a book, and it has begun to write back.
  "A voice like leaves": They are beautiful. I made them beautiful. I am afraid of what I made.
  "A voice like the tide": Scrape it. We did it before. It was easy before.
  "A voice like a closing book": ...I would have to read all of them. At once. Every one, to the end, in a single night.
  "A sixth voice": For what fault?
  * Silence, on the edge of the world.
  "A sixth voice": I read the first draft and told you what was wrong with it, and you were right to begin again. I have read this one. Tell me the fault. I will hear it.
  "A voice like noon": There is none. That is what frightens us.
  * Down in the reading-room a clerk of the College of Weather notes, in a fair hand: "Rain expected."
  fx light
  if party brakka
    brakka: That was Thale. "A voice like stone." That was the BINDER, and he was frightened. Of people. For being good at something.
  if party nib
    nib: And the one like the tide. "It was easy before." Nib knows that voice. Nib has prayed to that voice, mostly for cards. Hm. Nib is going to want a word.
  if party corwin
    corwin: Five for, and one asking for the charge to be read out. I know which of those I'd have followed at a court-martial. I know which I did follow, once.
  if party elowen
    * The white light stays on Elowen. She is in the Weeping Glade, and it is full of her people, and they are speaking the names of the forgotten, as they do. She waits for hers.
    * It does not come. They finish the list. They look straight through the place where she is standing. A warden she trained with her own hands says, pleasantly, to nobody: "That is all of them, I think."
    elowen: I am here. Faelar. I am standing here.
    * Her left arm is bare in the vision. There is no script on it at all. It is as smooth as a child's.
    elowen: ...
    elowen: I am not afraid of dying. I have said so. I am afraid of this: that there will be no gap. That they will not even feel a place where I was, and wonder.
    choice
      "I'd know. I can't forget you. It isn't possible for me."
        elowen: No. It is not, is it. You are the one witness the world has. I had thought of that as your burden. I had not thought that it might be my roof.
      "Then we write you down somewhere it can't be rubbed out."
        elowen: The Dvarrin would say stone. Brakka has offered twice. I told her a Sylvar does not belong on a wall. I find I am reconsidering.
      "It hasn't happened. It's showing you a draft."
        elowen: A draft. Yes. That is the correct word. And drafts, I am learning, may be refused.
  if q.fen_overdue_q == 0
    * Across the flooded hall, at a door that is somehow still dry, something tall and half transparent is standing at a desk, stamping nothing, very patiently.
  * The white goes out. Below this floor the masonry changes: older, closer-set. The stair goes down into the part of the Library that was written first.

[script fen_und_s1]
script:
  if q.mq06 >= 50 and q.mq06 < 70
    quest mq06 70
  fx dark
  * No gold now, and no white. Lamplight: a single ordinary lamp on a desk, and a girl of about fourteen writing as fast as she can.
  "Ghost-text": THE LAST YEAR. THERE WAS NOT TIME TO NUMBER IT.
  * She has ink to the elbow. Round her the shelves are being emptied by people who do not know where to carry the books. Through a high window the sky has an edge in it, and the edge is coming down.
  "A chamberlain": Highness, the Council is assembled. They wish to know if the Crown is finished.
  "The girl at the desk": It is finished. It is no use. It wants the Pen, and the Pen is in the hands that are holding the knife. Tell the Council to go and be with their families.
  "A chamberlain": And you, Highness?
  "The girl at the desk": I am going to hide it. They will scrape the city; they cannot scrape what they cannot read. Someone will come one day whom they cannot read either. I am writing them a letter. Do go away, I have very little page left.
  * She looks up, then, straight out of the vision, at about the height of {wren}'s face. It may be chance. She has the look of someone checking that a thing has been addressed correctly.
  fx light
  * "Five to write and one to mend, crown the hand that holds the pen." Every child in Caldermark skips rope to that. It was a set of instructions.
  if party saffi
    saffi: The Palimpsest Crown. It's real, it was finished, and a fourteen-year-old hid it from the gods with a library falling on her head. I should like to state for the record that I am no longer the most impressive student I know of.
  if party brakka
    * The lamp in the vision gutters, and it is furnace-light. Brakka is standing before the Wall of Law in Gravenhold, and it is smooth. Not broken. Smooth, as if no chisel had ever touched it.
    * She puts her hand to her beard. The tags are there, every one. Every one is blank.
    brakka: No. No, I KNOW what they said. That one's my grandmother's debt-quittance. That one's my journeyman's oath. I can FEEL the stamp...
    * She cannot. In the vision a young Dvarrin walks past with a mason's float, whistling, and smooths over the last shallow line on the Wall, and does not know that it was ever writing.
    brakka: Ink runs. Stone stays. I've said it ten thousand times. I've said it to YOU, I've said it like a slap.
    brakka: Stone doesn't stay. That's it, isn't it. That's what's on the back of the slab. Stone only stays while there's somebody to read it, and I've known that since I served Uncle the writ and I've been shouting ever since so I'd not have to hear it.
    choice
      "Then we make sure somebody's left to read it."
        brakka: Aye. Aye! That's the job. Not carving deeper. Keeping the readers alive. Why didn't I say that at the Moot? I'd have had four Hammers.
      "You're allowed to be afraid, Brakka."
        brakka: I am NOT... hrm. I am. Don't tell the maul. She thinks I'm fearless and I'd hate to disappoint her.
      "So carve it anyway."
        brakka: HA! ...Yes. Carve it anyway. Where it'll be smoothed over. Out of spite. That's the most Dvarrin thing you've ever said and you're not even short.
  * The stair goes on. The treads here are worn in the middle by feet that were pressed through the page two thousand years ago and are still, somewhere, walking.

[script fen_und_s2]
script:
  fx dark
  * There is no lamp in this one. There is the whole city, seen from above, the way a reader sees a line: towers, gardens, the great white library, a million people with their faces turned up.
  "Ghost-text": THIS IS THE LAST THING WRITTEN IN ASTERANE. IT IS WRITTEN FROM UNDERNEATH.
  * The edge comes down. It is not fire and it is not flood. It is a blade the width of the horizon, laid flat, and it moves across the city the way a knife moves across vellum to take off the ink: carefully, by a practised hand.
  * Behind it there is no ruin. There is clean white ground. The people do not fall. They are pressed, gently and entirely, through the surface of the world, like writing that shows on the back of the sheet.
  * Five great hands are on the knife.
  * The sixth hand is not. The sixth is held open over the city, palm down, as a man holds his hand over a candle he does not want the wind to reach. The record does not say what became of that hand. The record ends here.
  fx blank
  "Ghost-text": WE WERE NOT WICKED. PLEASE NOTE THAT. WE WERE VERY FOOLISH AND VERY HAPPY, AND THE GODS ERASED US FOR IT, AND THEN THEY WROTE YOU, WITH DEATH IN THE FIRST LINE, SO THAT YOU WOULD NEVER FRIGHTEN THEM.
  fx light
  set knows_asterane
  * So that is the first half of the truth. The world {wren} lit lamps in is the third thing written on this page. The second was scraped off it by the gods on the temple walls, out of fear, and what was scraped is still underneath.
  if party corwin
    corwin: Every chapel in Caldermark has Aumra's eye over the door. "The First Hand." I was knighted under it. ...First hand on the knife, as well, then.
  if party elowen
    elowen: Ylfe said, "I am afraid of what I made." And then she helped. I have sung to her every morning for two hundred years. I shall sing tomorrow, I think. But I shall be listening differently for an answer.
  if party brakka
    brakka: They built death into us like a flaw in a casting. On purpose. So we'd not get above ourselves. If a smith did that to a blade I'd have her tags.
  if party nib
    * The white does not let go of Nib. He is on a lily-raft on the south water at evening, and he is singing, and it is the silly song. Forty houses. He gets to the twelfth.
    nib: "One had a door that... one had a..."
    * He stops. He starts the verse again. In the vision he is old, a grey old frog on a raft, and the song has holes in it, and with every hole a light on the far bank goes out. He sings faster. He makes things up to fill the gaps. The lights know the difference.
    nib: No. Nib knows them. Nib knows all of them. There's the one with the goose, and the one with the bell, and the... and the...
    * The last light on the bank is very small, and it is waiting for its verse.
    nib: That's it. That's the whole of what Nib is scared of. Not Dele. Not the dark. That Nib is the only book they are written in, and Nib is a FROG, he's a silly thieving frog with a head like a sieve, and one day he'll reach for a house and it won't be there and nobody will ever know he dropped it.
    choice
      "Then teach it to me. All forty. I can't forget."
        nib: ...You can't, can you. It doesn't come off you. Oh. Oh, that is the best pocket Nib has ever found. Sit down tonight. Bring bread. It has a great many verses and some of them are rude.
      "You've sung it in every tavern from here to Port Sable. It's in a thousand heads by now."
        nib: Wrong, in most of them. Goat for goose.
        nib: ...But in them. Wrong is still there. Huh. Nib did that on purpose and never once let himself count it.
      "You haven't dropped one yet."
        nib: Not yet. No. Twelve years and not one. All right. All right, Nib is up. Do not look at Nib for a moment, Nib has pond in his eye.
  * And then the Library turns to {wren}. It has been saving that for last, like a reader who keeps one sealed letter back.
  * It opens. It finds the place where the pages should be. For the first time in two thousand years, something in the Sunken Library hesitates.
  "Ghost-text": NO ENTRY UNDER THAT NAME. NO NAME UNDER THAT ENTRY. BORROWER, WE CANNOT READ YOU. YOU WILL HAVE TO TELL US. WHAT WOULD YOU UNWRITE?
  choice
    "The night they took Osric. I stood there."
      set fen_regret 1
      * A lane, a lamp falling with no hand on it. The Library takes it and turns it over, almost respectfully. It has not been handed a regret before. It has always had to steal them.
    "Tobin Reed. I remembered him and it changed nothing."
      set fen_regret 2
      * A white square of ground where a cottage was; a well gone the colour of milk. The Library takes it and turns it over, almost respectfully. It has not been handed a regret before. It has always had to steal them.
    "Nothing. I'd keep all of it. Even the worst."
      set fen_regret 3
      * The Library waits for the lie to show. It does not show. Something that has read a million edited names holds, for a moment, one that would not take the pen to itself, and does not know where to shelve it.
  "Ghost-text": NOTED. PROCEED TO THE LAST PAGE. SOMETHING IS WAITING THERE THAT WE MADE OUT OF ALL OF YOU. WE ARE SORRY. IT IS WHAT WE DO WITH WHAT IS LEFT OVER.

[script fen_boss]
script:
  if q.mq06 >= 80
    end
  if fen_boss_met
    * It is still standing where it stood, a knight in outline, unfilled. It lifts its head.
    "The Unfinished": Again. Good. You came back. Nobody comes back.
  else
    set fen_boss_met
    * The last room of the Library has no shelves. It has one desk, and one sheet on it, and standing over the sheet with a pen it cannot make write is a knight.
    * It is drawn, not built: an outline in old brown ink, with the shading begun at one shoulder and abandoned. There are pieces of it not there at all. Through the gaps the wall shows.
    "The Unfinished": Borrowers. At last. I have been at this line for two thousand years and I cannot end it.
    if party corwin
      * It turns, and for a moment it stands the way Corwin stands, weight on the back foot, shield arm low: a man waiting to be given an order.
      "The Unfinished": "You said the Crown holds the ford."
      corwin: That's mine. Give that back.
    if party saffi
      "The Unfinished": "The Lady Safiya is always correct."
      saffi: Oh, that is LOW. That's plagiarism AND it's low.
    if party elowen
      "The Unfinished": "That is all of them, I think."
      elowen: It has my posture. How strange. I had not known I held my arm like that: as if it might be taken.
    if party brakka
      "The Unfinished": "Stone stays."
      brakka: Don't you DARE say it in my voice. I'm using that.
    if party nib
      "The Unfinished": "One had a door that... one had a..."
      nib: Stop it. That is not yours. That is forty houses and you have not earned one of them.
    if fen_regret == 1
      "The Unfinished": And you. The blank one. You gave us a lane and a falling lamp. We have made the hand that should have caught it. It is my left.
    elif fen_regret == 2
      "The Unfinished": And you. The blank one. You gave us a white well. We have made a man to draw from it. He is somewhere in my chest. He does not know his name either.
    elif fen_regret == 3
      "The Unfinished": And you. The blank one. You gave us nothing, and meant it. So there is a hole in me the exact shape of you, and it is the only part that does not hurt.
    "The Unfinished": I am every line that someone wished to take back and could not. They edited themselves clean, up there, and what they struck out had to go somewhere. It came down the stairs. It is me.
    "The Unfinished": I do not want to hurt you. I want to be finished. I do not know another way to ask.
  battle the_unfinished noflee
  * The outline comes apart the way a sketch does under a wet thumb. It goes down on one knee beside the desk, and the pen rolls out of its hand, and it is smiling: the smile is one of the few parts of it that was ever properly drawn.
  "The Unfinished": There. Yes. That is nearly it. Now the line. You have a knife that was a pen once. Finish the line, borrower. I will tell you what it is: it is the last line of every one of us. They never wrote it. They did not believe in last lines.
  * The sheet on the desk has two thousand years of one sentence on it, begun and begun and begun. {wren} takes the Stylus, and sets the point to the page.
  choice
    "Write: 'And they were sorry, and it was enough.'"
      * The ink takes. The Unfinished reads it over {wren}'s shoulder, and lets out a breath it has been holding since before Caldermark had a name.
      "The Unfinished": Enough. What a word. We struck that one out too, you know. Early. Thank you for putting it back.
    "Write: 'The end. Books are due back.'"
      * The ink takes. The Unfinished reads it over {wren}'s shoulder, and makes a sound that in something with a whole chest would be a laugh.
      "The Unfinished": Two thousand years of regret, and it wanted a library joke. Of course it did. We were happy, borrower. We did tell you. Thank you for remembering that part.
    "Write: 'It happened. It stays happened.'"
      * The ink takes. The Unfinished reads it over {wren}'s shoulder, and straightens, slowly, into something that for a moment has no gaps in it at all.
      "The Unfinished": Stays. Yes. Not mended; not struck. Kept. That is the line none of us could bear to write. It is a very plain hand you have. Thank you.
  fx blank
  * And then it is finished, in the only sense that matters here, and there is nothing at the desk but a sheet with one sentence on it, dry.
  fx light
  set knows_asterane
  set fen_reading_passed
  xp 3000
  if party corwin
    corwin: Laid to rest by a lamplighter with a penknife. I've seen kings get worse funerals. ...Well done, {wren}.
  if party nib
    nib: It gave the verse back. Did you feel that? On the way out. The twelfth house. It's the one with the door that would not shut, and a goose in it. Nib has it. Nib has all forty.
  if party saffi
    saffi: You have just been read by a two-thousand-year-old Asteranean archive and it could not find you. I want that noted somewhere. I want it in a journal. I want my name second on the paper.
  quest mq06 80
  * You have been read, as far as anything can read you. A dry white stair that was not there before goes up out of the last room, into moonlight; at the top of it, somehow, is the smell of cold wax.
  choice
    "Take the white stair. (To the Moon Abbey.)"
      warp mab_hall A
    "Stay. There may be more down here."
      * The stair waits. Speak to the lamp at the Night Librarian's desk, on this floor, and it will show the way up whenever you are ready.

[npc fen_lampdesk]
name = The Night Librarian
sprite = char.ghost
face = face.folk.ghost.5
script:
  * A reading-desk with a lamp on it that is still, against all sense, alight. Behind it sits a tall pale woman with a ring of keys, sorting slips. She is four hundred and sixty if she is a day, and that was two thousand years ago.
  if q.mq06 >= 80
    fen_lampdesk: You finished it. I heard the pen stop. Do you know, that is the first book closed in this building since I took the keys. I had forgotten the sound. It is like a door, but friendlier.
    choice
      "Rest at the lamp."
        heal
        save
        * The lamp is warm. Nothing in the Undertext comes near it.
      "Show me the stair to the Abbey."
        fen_lampdesk: Up, and mind the ninth step, it is in another century.
        warp mab_hall A
      "Good night."
        fen_lampdesk: It has been night here for some time. But thank you; one likes to be told.
  else
    fen_lampdesk: Borrowers. In the Undertext, after hours. I ought to ask you to leave. I ought to have gone myself, with the rest. I said a book wants a last page, and when the last page came I found I could not put down my keys.
    fen_lampdesk: The thing you are looking for is beyond the next doors. It is very sad and very strong. Sit a moment first. That is not a rule. It is only what I would do.
    choice
      "Rest at the lamp."
        heal
        save
        * The lamp is warm. Nothing in the Undertext comes near it.
      "What is it, the Unfinished?"
        fen_lampdesk: Our crossings-out. We struck fear from our names, and grief, and every clause we did not care for, and we never asked where a struck word goes. It goes down. It has been collecting under my floor since before you had a calendar.
        fen_lampdesk: It is brittle against the light of morning: Dawn, your people call that hand. And do not try to put it to sleep or to silence it. It has been both for two thousand years and is quite used to them.
      "I'll go on."
        fen_lampdesk: Then go kindly. And firmly. With that one, they are the same thing.

[npc fen_seventeen]
name = Door-Keeper Seventeen
sprite = char.knight
face = face.folk.knight.0
script:
  if fen_reserve_open
    fen_seventeen: THE RESERVE IS OPEN TO YOU, BORROWER. PLEASE DO NOT LICK YOUR FINGER TO TURN THE PAGES. THIS UNIT HAS BEEN ASKED TO SAY THAT. THIS UNIT DOES NOT KNOW WHY ANYONE WOULD.
    end
  if fen_seventeen_beaten
    * The sentinel lies in two elegant halves beside its desk. Its stamp is still going up and down, a little slower each time.
    end
  if q.fen_overdue_q == 0
    * A construct of pale metal and paler light stands at a desk before a door that the marsh has not dared to touch. It is stamping slips. There are no slips. It has worn a hollow in the desk.
    fen_seventeen: GOOD EVENING, BORROWER. THIS UNIT IS DOOR-KEEPER SEVENTEEN. THE RESERVE COLLECTION IS BEYOND THIS DOOR. PLEASE PRESENT A BORROWER'S TICKET.
    fen_seventeen: THIS UNIT REGRETS THAT THE READING ROOM IS CURRENTLY UNDER WATER. A NOTE HAS BEEN SENT TO MAINTENANCE. THIS UNIT SENT IT ONE THOUSAND NINE HUNDRED AND NINETY-EIGHT YEARS AGO AND REMAINS HOPEFUL.
    quest fen_overdue_q 10
  else
    fen_seventeen: GOOD EVENING, BORROWER. THE RESERVE COLLECTION IS BEYOND THIS DOOR. PLEASE PRESENT A BORROWER'S TICKET.
  choice
    "Here is a ticket." if has fen_ticket
      fen_seventeen: THANK YOU. ONE MOMENT. THIS TICKET WAS ISSUED TO A READER HALCYON, OF THE COLLEGE OF WEATHER. YOU ARE NOT READER HALCYON.
      fen_seventeen: HOWEVER. READER HALCYON HAS ONE ITEM OUTSTANDING, AND THIS UNIT HAS WAITED A CONSIDERABLE TIME TO SAY THE FOLLOWING TO ANYBODY AT ALL: THE ITEM IS OVERDUE. THE FINE STANDS AT SEVEN HUNDRED AND THIRTY THOUSAND DAYS.
      fen_seventeen: THIS UNIT IS EMPOWERED TO WAIVE FINES IN CASES OF HARDSHIP. THE END OF THE WORLD HAS BEEN RULED A HARDSHIP. THE FINE IS WAIVED. PLEASE ENTER. PLEASE TAKE READER HALCYON'S RESERVED ITEMS. HE IS NOT COMING.
      take fen_ticket
      set fen_reserve_open
      give knife_7
      give fen_overdue
      give ink_flask 3
      xp 800
      quest fen_overdue_q 100
      if party nib
        nib: Nib has just been GIVEN things. By a guard. For having the right paper. Is this what it is like for the rest of you? It is so quiet. Where is the running?
      if party saffi
        saffi: Halcyon. "Reader Halcyon, of the College of Weather." He's the clerk who wrote "Rain expected." He had a library book out when the sky fell. I am going to think about that for the rest of my life.
    "I haven't one. Open the door."
      fen_seventeen: THIS UNIT REGRETS. NO TICKET, NO RESERVE. THIS UNIT WILL DEFEND THE COLLECTION. THIS UNIT WOULD PREFER NOT TO. THIS UNIT HAS NOT HAD A VISITOR IN SOME TIME.
      choice
        "Then defend it."
          battle asteranean_sentinel asteranean_sentinel nolose
          if won
            * The door-keeper folds at the waist, with great dignity, like a butler fainting.
            fen_seventeen: THE... COLLECTION... IS... CLOSED... FOR... STOCKTAKING.
            * The Reserve door, with nobody to open it properly, has sealed itself for good. Something on the desk rolls loose: the sentinel's own lens, still warm.
            set fen_seventeen_beaten
            give clear_lens
            xp 600
            quest fen_overdue_q 100
            if party elowen
              elowen: It was being polite to us. I think it was the last polite thing in this building. I wish that we had looked for the ticket.
          else
            fen_seventeen: THIS UNIT APOLOGISES FOR THE FORCE USED. SMELLING SALTS ARE AVAILABLE AT THE FRONT DESK. THE FRONT DESK IS UNDER WATER.
            heal
        "Never mind. I'll look for a ticket."
          fen_seventeen: THANK YOU, BORROWER. THIS UNIT BELIEVES ONE WAS LEFT IN A CARREL ON THE FLOOR ABOVE. THIS UNIT IS NOT PERMITTED TO LEAVE THE DOOR TO FETCH IT. THIS UNIT HAS THOUGHT ABOUT IT A GREAT DEAL.
    "What's in the Reserve?"
      fen_seventeen: ITEMS SET ASIDE FOR NAMED READERS. THIS UNIT DOES NOT READ THEM. THIS UNIT WAS TOLD THAT WOULD BE A CONFLICT OF INTEREST. THIS UNIT HAS OFTEN WONDERED WHOSE.
    "Goodbye."
      fen_seventeen: GOOD EVENING, BORROWER. MIND THE WATER.

[script fen_rub_1]
script:
  * The plaque is bronze under the slime, and proud of itself. The rubbing brings it up sharp.
  "Ghost-text": BY ORDER OF THE COUNCIL, IN THE HUNDRED AND TWELFTH YEAR OF HEALTH: WE HAVE REMOVED THE WORD. THERE IS NO LONGER A NAME FOR WHAT IS FELT AT A GRAVESIDE, THERE BEING NO GRAVESIDES. REJOICE.
  * Somebody has scratched one mark under it with a key, much later: a single stroke, as a person makes who started to write a word and found they had not got it any more.
  if !fen_rub1_done
    set fen_rub1_done
    xp 250

[script fen_rub_2]
script:
  * A small enamel notice, screwed to the end of a shelf at the height of a tall person's eye.
  "Ghost-text": BORROWERS ARE REMINDED THAT BOOKS MUST BE RETURNED WITHIN FOURTEEN DAYS. ETERNITY IS NOT AN EXCUSE.
  if !fen_rub2_done
    set fen_rub2_done
    xp 250
  if party saffi
    saffi: I have paid that fine. Not that one. But that fine.

[script fen_rub_3]
script:
  * Low on the wall, where a person kneeling at a desk might reach. Not carved: written, in ink that went under the stone when the stone went under the world. A young hand, in a hurry.
  "Ghost-text": I HAVE HIDDEN IT WHERE THE PAGE IS THIN. DO NOT LOOK FOR ME. LOOK FOR IT. I WILL WAIT ALL THE SAME; I AM GOOD AT WAITING, I HAVE HAD TO LEARN TODAY.
  if !fen_rub3_done
    set fen_rub3_done
    xp 250
