# The Reading: the Sunken Library and the Undertext. Ghost-text of the Second Writing.

[script fen_lib_s1]
script:
  if q.mq06 >= 50 and q.mq06 < 60
    quest mq06 60
  * The lamp goes dim, and a golden light fills the room.
  scene visit fen_vis_reading A
  * The shelves are whole again. None of these people can see you. This is a vision of the past.
  "Ghost-text": THE READING ROOM OF THE SOUTHERN GARDENS, IN THE THREE HUNDREDTH YEAR OF ASTERANE.
  * The child at the lectern is about nine. She is looking through a magic glass, and the old man beside her is laughing.
  "The child": I can see it! Master, I can see it, it's so long! Is that all me?
  "The old scholar": That is your True Name. Everything you are is written in it. Every Asteranean reads their own on their ninth birthday. Read me the third line.
  "The child": "...and she shall be afraid of the dark." But I don't want to be.
  "The old scholar": Then take the pen and cross it out. Gently. There. How is the dark now?
  "The child": ...It's only a room with the lamp out.
  scene face fen_v_child 4,9
  * The others at the desks are reading their own names too. They have pens in their hands, and they are calmly making small changes.
  scene back
  if party saffi
    saffi: They could READ their True Names. And change them! When we do magic, we write signs in the air and hope they work. These people could rewrite themselves.
  if party corwin
    * Corwin still sees something. He takes hold of your arm, and then you see it too.
    scene visit fen_vis_street A
    * It is Corwin, nine years younger, with a written order in his hand.
    "The woman in the doorway": You'll hold the ford, though. Ser? You said the Crown holds the ford.
    * He folds the order. He does what he did then.
    scene leave fen_v_corwin
    scene wait 3
    * The Library let him see his own face as he walked past. He looked quite calm.
    scene back
    corwin: ...
    corwin: So that's what I'm afraid of. I thought it would be the fighting.
    choice
      "You were following an order."
        corwin: Aye. That's what was wrong. If I'd run away, I could say I was scared. I didn't run. I just obeyed.
      "Would you do it again?"
        corwin: I'd like to say no, lamplighter. I'd have liked to say no then.
      "Keep walking. It wants you to stand still."
        corwin: Aye. You're right. Come on, then. I've had worse.
  * The shelves are covered in slime again. The way down is open.

[script fen_lib_s2]
script:
  * The golden light comes back, and the sound of a crowd.
  scene visit fen_vis_square A
  "Ghost-text": THE FOUR HUNDREDTH YEAR OF HEALTH. A NOTICE TO THE CITIZENS: TODAY THE LAST CEMETERY OF ASTERANE BECOMES A PUBLIC GARDEN.
  * The man among the graves hands his spade to a magistrate, and gets a trowel and a packet of seeds in return. Everyone claps. He was the last gravedigger in the world, and now he will be a gardener.
  "The gravedigger": There's been nobody to bury for four hundred years, your honour. I kept the graves tidy.
  "The magistrate": And now you shall grow roses. Nobody in Asterane dies any more. We have crossed out old age. We have crossed out sickness. We have even crossed out grief, and there is no longer a word for it. We have put up a plaque.
  scene walk fen_v_librarian 11,7
  * A very old woman with a ring of keys comes forward from the back. She is a librarian. She was not clapping.
  "The old librarian": A book needs a last page, your honour. I don't think it is right to leave it out.
  "The magistrate": Madam, you are four hundred and sixty. You might live for ever.
  "The old librarian": I might. But nobody asked me if I want to.
  scene leave fen_v_librarian
  * The crowd laughs, kindly. The gravedigger turns the trowel over and looks at the back.
  scene back
  if party elowen
    elowen: They crossed out their own grief. Mother Lacuna took grief away from my people too, and called it medicine. She did not put up a plaque.
  if party saffi
    saffi: Wait. I know that fountain.
    scene visit fen_vis_tutors A
    * She is in a room with blue tiles, and her tutors stand in a row with their heads bowed. She asks a question. They all agree with it.
    * Then she says something wrong on purpose. They agree with that too. They tell her how well she put it.
    "A tutor, bowing": The Lady Safiya is correct. The Lady Safiya is always correct.
    saffi: No. No, I got that WRONG, I got it wrong on purpose, somebody tell me...
    scene walk fen_v_saffi 8,3
    * Nobody does. She goes right up to them, and they bow lower.
    scene back
    saffi: ...It isn't real. I know it isn't real, because I ran away from there.
    saffi: But I don't actually know if I'm any good. Nobody told me I was wrong until I was twenty. How would I know?
    choice
      "You've made plenty of mistakes since. I was there."
        saffi: That is the nicest thing anyone has ever said to me. Stop it, or I shall cry.
      "Then ask me. I'll tell you when you're wrong."
        saffi: You will, won't you? You do it all the time. You said my ward was a doodle.
        saffi: ...It was a doodle. All right. Let's go on.
      "You told a Calligarch she was wrong, to her face."
        saffi: I was angry, that's all. ...But I was right. I even had the book to prove it. Fine. Let's go on.
  * Somewhere below, something large is moving.

[script fen_lib_s3]
script:
  * This time the light is white and cold, like the sky before snow.
  scene visit fen_vis_reading A
  scene face fen_v_reader_c 4,0
  scene face fen_v_reader_d 12,0
  scene face fen_v_scholar 8,0
  * It is the reading room again, six hundred years later. They have all stopped, and they are looking up.
  "Ghost-text": THE NINE HUNDREDTH YEAR. NOTES OF THE COLLEGE OF WEATHER: SOMETHING IS WRONG WITH THE SKY.
  scene visit fen_vis_dark A
  scene shake
  * There is no ceiling. Six huge figures lean over the world and look down, and they take the light away. They are the Six Gods. You cannot see their faces. They are too large.
  "A voice like noon": They have read their own names, and they are changing them. They have rewritten everything We wrote in them.
  "A voice like stone": They do not die any more. We cannot control people who do not die. We made them, and now they do as they like.
  "A voice like leaves": They are beautiful. I made them beautiful. I am afraid of what I made.
  "A voice like the tide": Erase them. We erased the first world. It was easy.
  "A voice like a closing book": ...I would have to read all of their lives to the end. Every one, in a single night.
  "A sixth voice": What have they done wrong?
  * Nobody answers.
  "A sixth voice": When We erased the first world, I told you what was wrong with it, and you agreed. Now tell me what is wrong with this one.
  "A voice like noon": Nothing. That is why We are afraid.
  scene walk fen_v_reader_c 5,11
  * One of the readers is a clerk of the College of Weather. He looks at the dark sky and writes: "Rain expected."
  scene back
  if party brakka
    brakka: That was Thale. "A voice like stone." That was the BINDER, and he was frightened. Of people!
  if party nib
    nib: And the one like the tide was Nix. "It was easy." Nib has prayed to that voice, mostly for cards. Nib is going to have a word with him.
  if party corwin
    corwin: Five for it, and one asking why. I've sat at that table. I was one of the five.
  if party elowen
    * Elowen has not moved. She still sees something.
    scene visit fen_vis_glade A
    * Her people are round the water in the Weeping Glade. They are speaking the names of those who have been forgotten, as they always do. She waits for hers.
    * It does not come. They finish the list. They look straight through her. A warden she trained herself says, to nobody: "That is all of them, I think."
    scene walk fen_v_elowen 8,8
    elowen: I am here. Faelar. I am standing here.
    scene leave fen_v_warden_e
    * There is no writing on her left arm at all.
    scene back
    elowen: ...
    elowen: They did not even stop at the place where my name should be.
    choice
      "I'd know. I can't forget you. I never forget anyone."
        elowen: No. You cannot, can you? Say it, then. My name. Once is enough.
      "Then we'll write you down somewhere it can't be rubbed out."
        elowen: Brakka has offered twice to carve my name in stone. I told her that is not our way. I think I will say yes.
      "It hasn't happened. And it doesn't have to."
        elowen: No. It does not. Thank you.
  if q.fen_overdue_q == 0
    * From somewhere on this floor comes a steady thump, like a stamp on paper.
  * Below this floor the walls are older. The stair goes down into the oldest part of the Library, the Undertext.

[script fen_und_s1]
script:
  if q.mq06 >= 50 and q.mq06 < 70
    quest mq06 70
  * Another vision.
  scene visit fen_vis_desk A
  * A young woman of about twenty is writing as fast as she can, by a single lamp.
  "Ghost-text": THE LAST YEAR. THERE WAS NO TIME TO NUMBER IT.
  scene walk fen_v_reader_c 5,8
  scene shake
  * There is ink all over her arms. The others are emptying the shelves, but they don't know where to take the books. Something huge is coming down out of the sky. You can see it through the high window.
  scene walk fen_v_chamberlain 9,7
  "A chamberlain": Highness, the Council is waiting. They wish to know if the Crown is finished.
  "The woman at the desk": It is finished, but it's no use. It only works with the First Pen, and the gods have that. Tell the Council to go home and be with their families.
  "A chamberlain": And you, Highness?
  "The woman at the desk": I am going to hide it. They will erase the city, but they cannot erase what they cannot read. One day someone will come whom they cannot read either. I am writing that person a letter. Please go, I have very little time.
  scene leave fen_v_chamberlain
  scene face fen_v_mari 8,12
  * She looks up, straight at {wren}.
  scene back
  * "Five to write and one to mend, crown the hand that holds the pen." Every child in Caldermark knows that skipping rhyme. It is about this Crown.
  if party saffi
    saffi: The Palimpsest Crown. It's real! They finished it, and somebody younger than me hid it from the gods. And I thought I was a good student.
  if party brakka
    brakka: Hold on. That's not HER wall. That's OURS.
    scene visit fen_vis_wall A
    * This is the Wall of Law in Gravenhold, where every law and oath of her people is carved. It is smooth. There is nothing on it.
    * She puts her hand to her beard. All her tags are there, and every one is blank.
    brakka: No. No, I KNOW what they said. That one's my grandmother's debt, paid off. That one's my journeyman's oath. I can FEEL the letters...
    scene walk fen_v_dvarrin 10,3
    * A young Dvarrin comes past, whistling, and smooths over the last line on the Wall. He does not know that it was ever writing.
    scene leave fen_v_dvarrin
    scene back
    brakka: Ink runs. Stone stays. I've said it ten thousand times. I've shouted it at YOU.
    brakka: It isn't true, is it? It stays as long as there's somebody left to read it. I've known that since I served Uncle the writ. Why d'you think I shout?
    choice
      "Then we make sure somebody's left to read it."
        brakka: Aye. Aye! That's the job. Keep the readers alive. Why didn't I say that at the Moot? I'd have had four Hammers on my side.
      "You're allowed to be afraid, Brakka."
        brakka: I am NOT... hrm. I am. Don't tell my maul.
      "Then carve it anyway."
        brakka: HA! ...Yes. Carve it anyway, even if they smooth it over. Now you sound like a Dvarrin.
  * The stair goes on down. The steps are worn in the middle. Many people walked here, two thousand years ago.

[script fen_und_s2]
script:
  * The last vision. You are high up.
  scene visit fen_vis_city A
  * This is the whole city, with its towers and gardens and the great white library. A million people live here. They are all looking up.
  "Ghost-text": THIS IS THE LAST THING WRITTEN IN ASTERANE. IT WAS WRITTEN FROM UNDERNEATH.
  * Something comes down out of the sky. It is a knife as wide as the horizon.
  scene erase fen_vis_city 0,0 17x7
  scene erase fen_vis_city 0,7 17x7
  * It scrapes the city away, the way a scribe scrapes old ink off a page. The people are not killed. They are pushed down through the ground, to the other side of the world.
  * Five great hands are holding the knife.
  * The sixth hand is not. It is held open over the city, trying to protect it. Nothing here says what happened to that hand. The record ends here.
  "Ghost-text": WE WERE NOT WICKED. PLEASE REMEMBER THAT. WE WERE FOOLISH AND VERY HAPPY, AND THE GODS ERASED US FOR IT. THEN THEY MADE YOU, AND THEY MADE SURE THAT YOU WOULD DIE, SO THAT YOU WOULD NEVER FRIGHTEN THEM.
  scene back
  set knows_asterane
  * So that is the first half of the truth. {wren}'s world is the third one. The second was Asterane. The gods erased it because they were afraid of it, and what they erased is still there underneath.
  if party corwin
    corwin: Every chapel in Caldermark has Aumra's eye over the door. I was knighted under it. ...And she helped hold that knife.
  if party elowen
    elowen: Ylfe said, "I am afraid of what I made." And then she helped them. I have sung to her every morning for two hundred years. I do not know what I will sing tomorrow.
  if party brakka
    brakka: They made us so that we die. On purpose! So we'd never be a danger to them. If a smith did that to a blade, I'd have her tags.
  if party nib
    * Nib still sees something. He hums, and then you are both out on the water.
    scene visit fen_vis_lake A
    * He is an old grey frog on a lily-raft, singing the silly song about his village. Forty houses. He gets to the twelfth.
    nib: "One had a door that... one had a..."
    tile fen_vis_lake 2,3 ~
    scene wait 5
    * A light on the far bank has gone out. He starts the verse again.
    tile fen_vis_lake 14,3 ~
    scene wait 5
    tile fen_vis_lake 11,5 ~
    scene wait 3
    * Each time he forgets a house, its light goes out. He makes things up to fill the gaps, but it doesn't help.
    nib: No. Nib knows them. Nib knows all of them. There's the one with the goose, and the one with the bell, and the... and the...
    * There is one small light left on the bank.
    nib: Nobody else remembers those houses. Only Nib. And Nib forgot where he put his spoon this morning.
    scene back
    choice
      "Then teach it to me. All forty. I can't forget."
        nib: ...You can't, can you? Oh. Oh, that is good. Sit down with Nib tonight. Bring bread. It has a great many verses, and some of them are rude.
      "You've sung it in every tavern from here to Port Sable. A thousand people know it by now."
        nib: Most of them get it wrong. They sing goat for goose.
        nib: ...But they do sing it. That's true. That's why Nib taught it to them.
      "You haven't dropped one yet."
        nib: Not yet. No. Nine years, and not one. All right. Nib is up. Do not look at Nib for a moment, Nib has pond in his eye.
  * Now the Library turns to {wren}, last of all.
  * It looks for {wren}'s life, and finds no pages. For a while nothing happens.
  "Ghost-text": THERE IS NOTHING UNDER THAT NAME. BORROWER, WE CANNOT READ YOU. YOU WILL HAVE TO TELL US YOURSELF. WHAT DO YOU REGRET? WHAT WOULD YOU ERASE IF YOU COULD?
  choice
    "The night they took Osric. I just stood there."
      set fen_regret 1
      * {wren} sees it again: the lane, and Osric's lamp falling. Then it fades. The Library has taken note of it.
    "Tobin Reed. I remembered him, and it changed nothing."
      set fen_regret 2
      * {wren} sees it again: the white ground where a cottage was, and a well as pale as milk. Then it fades. The Library has taken note of it.
    "Nothing. I'd keep all of it, even the worst."
      set fen_regret 3
      * The Library waits to see if this is a lie. It isn't.
  "Ghost-text": THANK YOU. GO ON TO THE LAST PAGE. SOMETHING IS WAITING THERE. WE MADE IT OUT OF ALL YOUR REGRETS. WE ARE SORRY. THAT IS WHAT THIS PLACE DOES.

[script fen_boss]
script:
  if q.mq06 >= 80
    end
  scene visit fen_room_last A
  scene hero 8,9
  if fen_boss_met
    * The knight is standing where it stood before. It lifts its head.
    "The Unfinished": Again. Good. You came back. Nobody comes back.
  else
    set fen_boss_met
    * This is the last room of the Library. There is one sheet of paper on the desk. The knight that stands over it is holding a pen that will not write.
    * It is only a drawing, an outline in old brown ink. Parts of it are missing, and the wall shows through the gaps.
    "The Unfinished": Borrowers. At last. I have been trying to finish this line for two thousand years, and I cannot.
    if party corwin
      * It turns. For a moment it stands just the way Corwin does.
      "The Unfinished": "You said the Crown holds the ford."
      corwin: That's mine. Give that back.
    if party saffi
      "The Unfinished": "The Lady Safiya is always correct."
      saffi: Oh, that is LOW.
    if party elowen
      "The Unfinished": "That is all of them, I think."
      elowen: It stands the way I do. It holds its arm as I hold mine.
    if party brakka
      "The Unfinished": "Stone stays."
      brakka: Don't you DARE say it in my voice.
    if party nib
      "The Unfinished": "One had a door that... one had a..."
      nib: Stop it. That is not yours.
    if fen_regret == 1
      "The Unfinished": And you, the blank one. You gave us a lane and a falling lamp. We used it to make my left hand. It is the hand that should have caught the lamp.
    elif fen_regret == 2
      "The Unfinished": And you, the blank one. You gave us a white well. We used it to make my heart.
    elif fen_regret == 3
      "The Unfinished": And you, the blank one. You regret nothing. So there is a hole in me where your regret should be. It is the only part of me that does not hurt.
    "The Unfinished": The people of Asterane crossed out everything they did not like about themselves. All of it had to go somewhere. It came down here, and it became me.
    "The Unfinished": I do not want to hurt you. I want to be finished. This is the only way I know.
  battle the_unfinished noflee
  scene hero 8,7
  * The outline of the knight is fading. The pen rolls out of its hand. It is smiling.
  "The Unfinished": There. Yes. That is nearly it. Now the line. Your knife was a pen once. Write the last line for me, borrower. None of us ever wrote one. We did not want anything to end.
  * The sheet on the desk has the same sentence on it, started again and again, and never finished. {wren} takes the Stylus and puts the point to the page.
  choice
    "Write: 'And they were sorry, and it was enough.'"
      * The Stylus writes. The Unfinished reads it over {wren}'s shoulder and lets out a long breath.
      "The Unfinished": Enough. Yes. We crossed out being sorry, a long time ago. Thank you for putting it back.
    "Write: 'The end. Books are due back.'"
      * The Stylus writes. The Unfinished reads it over {wren}'s shoulder and laughs.
      "The Unfinished": Two thousand years, and it only needed a joke. We were happy people, borrower. Thank you for remembering that.
    "Write: 'It happened. It can't be erased.'"
      * The Stylus writes. The Unfinished reads it over {wren}'s shoulder and stands up straight. For a moment there are no gaps in it at all.
      "The Unfinished": Yes. That is true. None of us dared to write it. Thank you.
  fx blank
  scene hide fen_unfinished
  * There is only the sheet of paper, with one finished sentence on it.
  set knows_asterane
  set fen_reading_passed
  xp 3000
  if party corwin
    corwin: Leave the pen where it is. ...Come on, lamplighter.
  if party nib
    nib: Nib remembers the verse again! The twelfth house. It's the one with the door that would not shut, and a goose in it. Nib has all forty.
  if party saffi
    saffi: A two-thousand-year-old library tried to read you, and it couldn't. I want to write a paper about that. You can be first author.
  quest mq06 80
  scene back
  scene come fen_lampdesk @2
  fen_lampdesk: I heard the pen stop. There is a stair of mine that goes up to the Abbey, borrower. It smells of candle wax. Shall I show you?
  choice
    "Yes. Take us up."
      scene hero @1
      warp mab_hall A
    "Not yet. There may be more down here."
      fen_lampdesk: Then I shall be at my desk, with the lamp. Come to me when you want the stair.
      scene leave fen_lampdesk

[npc fen_lampdesk]
name = The Night Librarian
sprite = char.ghost
face = face.folk.ghost.5
script:
  * A tall pale woman with a ring of keys is sorting slips of paper by a lamp. She is the old librarian from the vision, or her ghost.
  if q.mq06 >= 80
    fen_lampdesk: You finished it. I heard the pen stop. That is the first book anyone has finished in this building since I came to work here. Thank you.
    choice
      "Rest at the lamp."
        heal
        save
        * The lamp is warm. Nothing in the Undertext comes near it.
      "Show me the stair to the Abbey."
        fen_lampdesk: It goes up from here. Mind the ninth step.
        warp mab_hall A
      "Good night."
        fen_lampdesk: It has been night here for a very long time. But thank you.
  else
    fen_lampdesk: Borrowers, in the Undertext, after hours. I ought to ask you to leave. I should have left myself, with the others. I said a book needs a last page. But when it came, I could not leave my library.
    fen_lampdesk: The thing you are looking for is beyond the next doors. It is very sad and very strong. Sit and rest first.
    choice
      "Rest at the lamp."
        heal
        save
        * The lamp is warm. Nothing in the Undertext comes near it.
      "What is it, the Unfinished?"
        fen_lampdesk: It is made of everything we crossed out. We took fear out of our names, and grief, and whatever else we did not like. We never asked where it went. It all came down here, under my floor.
        fen_lampdesk: It is weak against morning light. Your people call that kind of magic Dawn. Don't try to put it to sleep or to silence it. That does not work.
      "I'll go on."
        fen_lampdesk: Then don't hold back. It would not thank you.

[npc fen_seventeen]
name = Door-Keeper Seventeen
sprite = char.knight
face = face.folk.knight.0
script:
  if fen_reserve_open
    fen_seventeen: THE RESERVE IS OPEN TO YOU, BORROWER. PLEASE DO NOT LICK YOUR FINGER TO TURN THE PAGES.
    end
  if fen_seventeen_beaten
    set down.fen_seventeen
    * The door-keeper's stamp is still going up and down, slower each time.
    end
  if q.fen_overdue_q == 0
    * It is a tall machine of pale metal. It is stamping slips of paper, but there are no slips.
    fen_seventeen: GOOD EVENING, BORROWER. THIS UNIT IS DOOR-KEEPER SEVENTEEN. THE RESERVE COLLECTION IS BEYOND THIS DOOR. PLEASE SHOW A BORROWER'S TICKET.
    fen_seventeen: THIS UNIT IS SORRY THAT THE READING ROOM IS UNDER WATER. THIS UNIT ASKED FOR REPAIRS ONE THOUSAND NINE HUNDRED AND NINETY-EIGHT YEARS AGO. SOMEBODY WILL COME SOON.
    quest fen_overdue_q 10
  else
    fen_seventeen: GOOD EVENING, BORROWER. THE RESERVE COLLECTION IS BEYOND THIS DOOR. PLEASE SHOW A BORROWER'S TICKET.
  choice
    "Here is a ticket." if has fen_ticket
      fen_seventeen: THANK YOU. ONE MOMENT. THIS TICKET BELONGS TO A READER HALCYON, OF THE COLLEGE OF WEATHER. YOU ARE NOT READER HALCYON.
      fen_seventeen: READER HALCYON HAS ONE BOOK OUT. IT IS OVERDUE. THE FINE IS FOR SEVEN HUNDRED AND THIRTY THOUSAND DAYS.
      fen_seventeen: THIS UNIT MAY CANCEL A FINE IF THE READER HAS A GOOD EXCUSE. THE END OF THE WORLD IS A GOOD EXCUSE. THE FINE IS CANCELLED. PLEASE ENTER, AND TAKE READER HALCYON'S THINGS. HE IS NOT COMING.
      take fen_ticket
      set fen_reserve_open
      give knife_7
      give fen_overdue
      give ink_flask 3
      xp 800
      quest fen_overdue_q 100
      if party nib
        nib: A guard has just GIVEN Nib things. For having the right paper. Is this what it is like for the rest of you?
      if party saffi
        saffi: Reader Halcyon, of the College of Weather. He's the clerk who wrote "Rain expected." He had a library book out when his world ended. Poor man.
    "I don't have one. Open the door."
      fen_seventeen: THIS UNIT IS SORRY. NO TICKET, NO RESERVE. THIS UNIT WILL DEFEND THE COLLECTION. THIS UNIT WOULD RATHER NOT. IT HAS NOT HAD A VISITOR IN A LONG TIME.
      choice
        "Then defend it."
          battle asteranean_sentinel asteranean_sentinel nolose
          if won
            scene fall fen_seventeen
            set down.fen_seventeen
            fen_seventeen: THE... COLLECTION... IS... CLOSED.
            * Behind it the lock of the Reserve snaps shut. Something rolls across the floor. It is the door-keeper's own lens, still warm.
            set fen_seventeen_beaten
            give clear_lens
            xp 600
            quest fen_overdue_q 100
            if party elowen
              elowen: It was polite to us. I wish we had looked for the ticket.
          else
            fen_seventeen: THIS UNIT IS SORRY FOR HURTING YOU. SMELLING SALTS ARE AT THE FRONT DESK. THE FRONT DESK IS UNDER WATER.
            heal
        "Never mind. I'll look for a ticket."
          fen_seventeen: THANK YOU, BORROWER. THIS UNIT BELIEVES THERE IS ONE AT A READING DESK ON THE FLOOR ABOVE. THIS UNIT MAY NOT LEAVE THE DOOR TO FETCH IT.
    "What's in the Reserve?"
      fen_seventeen: THINGS SET ASIDE FOR CERTAIN READERS. THIS UNIT IS NOT ALLOWED TO LOOK. THIS UNIT HAS OFTEN WONDERED.
    "Goodbye."
      fen_seventeen: GOOD EVENING, BORROWER. MIND THE WATER.

[script fen_rub_1]
script:
  * There is a bronze plaque under the slime. The rubbing brings up the words clearly.
  "Ghost-text": BY ORDER OF THE COUNCIL, IN THE HUNDRED AND TWELFTH YEAR OF HEALTH: WE HAVE REMOVED THE WORD FOR WHAT PEOPLE FEEL AT A GRAVESIDE. THERE ARE NO MORE GRAVES. REJOICE.
  * Much later, somebody scratched a single line under it with a key. It looks as if they began to write a word and could not remember it.
  if !fen_rub1_done
    set fen_rub1_done
    xp 250

[script fen_rub_2]
script:
  * A small enamel notice, screwed to the end of a shelf, higher than most people could read it.
  "Ghost-text": BORROWERS ARE REMINDED THAT BOOKS MUST BE RETURNED WITHIN FOURTEEN DAYS. LIVING FOR EVER IS NOT AN EXCUSE.
  if !fen_rub2_done
    set fen_rub2_done
    xp 250
  if party saffi
    saffi: I once had to pay a fine like that.

[script fen_rub_3]
script:
  * This one is low on the wall, next to where a desk stood. It is written in ink, quickly, by someone young.
  "Ghost-text": I HAVE HIDDEN IT WHERE THE PAGE IS THIN. DO NOT LOOK FOR ME. LOOK FOR IT. I WILL WAIT FOR YOU ALL THE SAME.
  if !fen_rub3_done
    set fen_rub3_done
    xp 250
