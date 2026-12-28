# Tobias, whom they call Inky, letterer at Marrin's in Port Sable, twenty-five. He has the best
# hand on the coast and he cannot spell. He hardly talks. He writes notes.


[script hrt_tobias_t1]
script:
  * Inky Tobias is writing PORT SABLE on a chart, with a very thin brush. He does not breathe until he has done the last E.
  psb_chart_clerk: Sorry. If I breathe it goes into the sea.
  choice
    "That's beautiful."
      * He looks behind him, in case you mean another chart.
      psb_chart_clerk: It's only the name. She draws the hard bits.
      heart tobias 2
    "Is that a serpent, in the corner?"
      * He puts his elbow on it.
      psb_chart_clerk: Where?
      heart tobias 2
    "I won't disturb you."
      psb_chart_clerk: You're not. I've got till the S.


[script hrt_tobias_t2]
script:
  * He is looking at his hands. They are black to the wrist, and there is a thumb print on his nose.
  psb_chart_clerk: It doesn't come off. People ask. I've tried lemon.
  choice
    "It suits you."
      psb_chart_clerk: It's all over the towels.
      * A little later he says "Thank you", but by then you were talking about something else.
      heart tobias 2
    "What about sand?"
      psb_chart_clerk: Then you've got sandy ink.
      heart tobias 1
    "Is that why they call you Inky?"
      psb_chart_clerk: No, there were two Tobiases. The other one's Big.


[script hrt_tobias_t3]
script:
  * He gives you a scrap of chart paper, folded in four, and goes back to his desk very quickly.
  * It says, in letters as fine as any in the city: GOOD MORNIG. I DID NOT KNOW WHAT TO SAY YESTREDAY. IT WAS "THANK YOU, YOU TO."
  choice
    "Good mornig, Tobias."
      * His ears go red.
      psb_chart_clerk: There's an N in it, isn't there. There's another one.
      heart tobias 2
    "Good morning. I got your note."
      psb_chart_clerk: Oh good. It didn't have to go far. I still worried.
      heart tobias 2
    "Fold it up and keep it."
      * You put it in your pocket. He sees that. He writes GULLSWORTH rather crooked, and has to start again.
      heart tobias 3


[script hrt_tobias_t4]
script:
  * Mistress Marrin is out. Tobias looks at the door, and at you, and slides a sheet out from under the others.
  * It is a chart with no coast on it at all. It is full of serpents. There are big ones, thin ones, and one with spectacles.
  psb_chart_clerk: That's a year's worth. She makes me cut them off.
  choice
    "Who's the one with the spectacles?"
      psb_chart_clerk: That's her.
      heart tobias 3
    "Do real ones look like this?"
      psb_chart_clerk: I don't know. I've never been out. The boatmen say they're longer. And they don't smile.
      heart tobias 1
    "She's right, though. Sailors need to know."
      psb_chart_clerk: I know. That's why I make them smile. So they can tell.
      heart tobias 1


[script hrt_tobias_t5]
script:
  * There is another note. He must have put it in your pocket while you were looking at the harbour.
  * It says: DO YOU LIKE HERINGS. I AM ASKING FOR A FREIND.
  choice
    "Which friend?"
      psb_chart_clerk: Me.
      heart tobias 3
    "I like them fried."
      * He writes that down.
      heart tobias 2
    "Not much."
      * He writes that down as well, and underlines it.
      psb_chart_clerk: That's very useful. For my friend.
      heart tobias 1


[script hrt_tobias_1]
script:
  * Tobias is at the door of the chart shop with a board under his arm. He is holding it with the front towards him.
  psb_chart_clerk: They wanted a new sign. For the harbour. I was up all night on it. It's got gold on.
  choice
    "Let me see."
  * He turns it round. It is a wonderful sign, and the gold is real. It says: WELLCOME TO PORT SALBE.
  psb_chart_clerk: Is it all right? You've stopped smiling. No, you've started. What is it?
  choice
    "It's perfect. There's just one letter."
      psb_chart_clerk: ONE letter?
      choice
        "Two letters. And they only have to change places."
          * He looks at the board for a long time. You can see his lips move.
          heart tobias 4
        "It's a very small letter."
          * He looks at the board for a long time. You can see his lips move.
          heart tobias 3
    "It's fine."
      psb_chart_clerk: You did a thing with your mouth. When you said fine.
      * He asks a porter. The porter laughs until he has to sit down. Tobias comes back and stands beside you, and looks at the board.
      psb_chart_clerk: You could have told me. I'd have liked it to be you.
      heart tobias -2
    "Who's Salbe?"
      * He looks at the board. Then he sits down on it.
      psb_chart_clerk: I've put gold on Salbe.
      heart tobias 3
  psb_chart_clerk: I see them, you know. The words. I see them as pictures, and the picture's right. It's only when you go to say it that there's a leg missing.
  choice
    "Do them for me first. I'll say if there's a leg missing."
      * He nods, and he goes on nodding all the way back to his desk.
      heart tobias 4
      set hrt_tobias_legs
    "The sailors knew where they were anyway."
      psb_chart_clerk: Ha.
      * It is the first time you have heard him laugh. It is one laugh, quite loud, and it surprises him too.
      heart tobias 3


[script hrt_tobias_2]
script:
  heart tobias meet
  * Tobias is sitting on the end of a pier with his legs through the rail. He has a board on his knees. When a ship comes in, he writes down her name.
  psb_chart_clerk: I collect them. How they do the letters. That one's a sign painter, look at the R. That one's the captain's wife.
  choice
    "Can I sit?"
      * He moves the ink, and then his coat, and then himself, though there was plenty of room.
      heart tobias 2
    "Which is the best one?"
      psb_chart_clerk: The Patient Margaret. She's got a G you could sleep in.
      heart tobias 2
  * You sit. The two of you do not talk for the length of three ships and a barge. It is quite comfortable.
  * He passes you the board. He has written something on the corner. It says: THIS IS NICE. I DO NOT KNOW WHY I AM WRITTING IT DOWN YOU ARE JUST THERE.
  choice
    "Take the pen, and write YES IT IS."
      * He reads it. He reads it for longer than it takes to read three words.
      heart tobias 4
    "It is nice."
      * He takes the board back and writes under it: SAID "IT IS NICE". And the date.
      heart tobias 4
    "You can say things to me, Tobias. Out loud."
      psb_chart_clerk: I know. I just like to see what it looks like first.
      heart tobias 3
  psb_chart_clerk: I don't get the words wrong on purpose. The boys here think I do. They call out letters when I go by.
  choice
    "What sort of letters?"
      psb_chart_clerk: Q, mostly.
    "Which boys?"
      psb_chart_clerk: It's all right. One of them asked me to do his boat.
  * He did the boy's boat. It is tied up below you. It is called the FEARLES, and the boy is very proud of it.
  heart tobias 1


[script hrt_tobias_3]
script:
  * Tobias has a small curved knife in his hand, and a chart in front of him. He is not doing anything with either of them.
  psb_chart_clerk: She's told me to take one off.
  choice
    "Take what off?"
  psb_chart_clerk: Gannet Skerry. The boats have been out, and it isn't there. So it can't be on the chart. That's reasonable. Somebody'd go looking for shelter.
  psb_chart_clerk: I lettered that. I was seventeen. It was the first one she let me do by myself. I got it right. It's got two Ns.
  choice
    "Then letter it somewhere else."
      psb_chart_clerk: Where?
      choice
        "Keep a chart of your own. For the ones that come off."
          * He puts the knife down. He looks at the drawer where the serpents are.
          psb_chart_clerk: There's room between the serpents.
          heart tobias 6
          set hrt_tobias_drawer
    "Do you remember anybody from there?"
      psb_chart_clerk: No. That's the thing. I must have. We'd have asked somebody how you spell it.
      heart tobias 3
    "She's right. It's dangerous to leave it."
      psb_chart_clerk: I know she's right. I only want to be a minute over it.
      * You wait with him for the minute.
      heart tobias 3
  * He takes the name off. He does it in small scrapes, from the last letter to the first, and blows the dust into his hand. He does not know what to do with it then.
  choice
    "Hold out a handkerchief."
      * He tips it in. You tie a knot in it, and he puts it in his shirt.
      heart tobias 3
    "I'll remember it. Gannet Skerry. Two Ns."
      * He looks up.
      psb_chart_clerk: You will, won't you? You're one of those. She said something about it. Would you say it now and then? If you think of it?
      heart tobias 4


[script hrt_tobias_4]
script:
  * There is a note under your plate, or in your hat, or stuck to your boot. They have been turning up for days. This one was on the back of a gull.
  * It says: PLEASE COME TO THE SHOP I HAVE MADE SOMTHING. BRING THE GULL HE IS MRS WHELKS.
  * Tobias has cleared his whole desk. There is a chart on it. It is of nowhere you know at first.
  * There is a mill on it, and a green with an oak, and a well. There is a cupboard with a cross on it. In small gold letters it says HERE THEY FOUND {wren}.
  psb_chart_clerk: I asked your friends. And a carter. I may have got the duck pond wrong.
  choice
    "The pond's on the other side."
      psb_chart_clerk: I KNEW it. He said left. He was sitting backwards.
      heart tobias 3
    "Tobias, this is the best thing anybody's ever made me."
      * He looks at the ceiling, and then the floor. He is smiling so hard that the thumb print on his nose has folded.
      heart tobias 5
    "You put the cupboard in."
      psb_chart_clerk: It's where the road starts. You have to have where the road starts.
      heart tobias 5
  * It has roads on it, too. They go out from the village to every place you have been. The last one runs down the coast to Port Sable, and stops at a very small shop with a very small man in the window.
  * There is one thing in the corner, under his thumb. You move his thumb. It is a serpent, and it is smiling, and it says VERRY.
  choice
    "Very what?"
      psb_chart_clerk: I ran out of room.
      heart tobias 3
    "I'll keep it for ever."
      psb_chart_clerk: Keep it dry.
      heart tobias 3


[script hrt_tobias_ask]
script:
  * Tobias opens his mouth, and shuts it. He holds up one finger. He finds a pen. He writes, and crosses out, and writes, and turns the paper over and writes there.
  * He gives it to you. On one side it says NO NO I MEEN YES WAIT. On the other it says: YES. He has gone over it three times, and there is nothing wrong with it.
  choice
    "That's spelled right."
      psb_chart_clerk: I practised it. I've been practising it since the herrings.
    "Say it as well?"
      psb_chart_clerk: Yes.
      * It is quite loud. In the next room something falls off Mistress Marrin.
  heart tobias sweet
  heart tobias emote heart


[script hrt_tobias_just]
script:
  * Tobias nods. He gets out a scrap of paper, looks at it, and puts it away again.
  psb_chart_clerk: I can say that one. Friends. I'd like that. It's got an I in it somewhere that I always forget.
  choice
    "After the R."
      psb_chart_clerk: After the R. I'll think of you when I do it.
  heart tobias friends


[script hrt_tobias_d1]
script:
  heart tobias meet
  * Tobias has brought cards, herrings, and a piece of paper that says THINGS TO TALK ABUOT. There are four things on it. The third one is "rope".
  psb_chart_clerk: We don't have to do them in order.
  choice
    "Let's start with rope."
      psb_chart_clerk: Oh no. I only put that in for the shape.
      heart tobias 1
    "Let's play cards."
      psb_chart_clerk: I'm not very good. I look at how they've done the numbers.
  cards hrt_tobias
  * He has eaten none of the herrings. He has been watching to see if you liked them.
  choice
    "They're good."
      * He gets out the list and ticks something. You did not know that was on it.
      heart tobias 2
    "Eat something, Tobias."
      * He eats something. He does it neatly, and lines up the bones on the rail in order of size.
      heart tobias 2
  * It gets dark. All along the harbour they light the lamps, one after the other. He knows them by the noise the shutters make.
  psb_chart_clerk: That one sticks. That one's a new boy. That one... I've drawn all of those. Four hundred and six. I've never sat under them with anybody.
  choice
    "Take his hand."
      * He looks at your two hands. A good deal of ink goes from his to yours.
      psb_chart_clerk: That won't come off, you know.
      heart tobias 3
    "Four hundred and seven. That one's just come on."
      * He turns round to look. He counts from the end. You are right, and he is so happy about it that he forgets what he was sad about.
      heart tobias 3
  time 120


[script hrt_tobias_d2]
script:
  psb_chart_clerk: I've borrowed a boat. I've told her owner we won't go far. I've told him we won't untie it.
  heart tobias meet
  * It is the FEARLES. You sit in it, tied to the pier. It goes a yard one way, and then a yard the other way.
  psb_chart_clerk: I've never been out. I letter all of it, the depths and the rocks and everything. I thought I should at least be a yard out.
  choice
    "We could untie it."
      * He looks at the knot, and at the harbour, and at you.
      psb_chart_clerk: ...Two yards.
      * You untie it. You go two yards. A swell comes round the pier, and you go rather more than two yards.
      heart tobias 3
    "A yard's fine. How is it?"
      psb_chart_clerk: It's all blue. I always leave it white, to save ink.
      heart tobias 2
  * There is something in the water. It is long, and dark, and it goes under the boat without any noise. Then it comes up on the other side, and looks at you.
  * It is a seal.
  psb_chart_clerk: IT SMILED. {wren}! Did you see? It SMILED! I was RIGHT!
  * He has stood up. One does not stand up in the Fearles.
  choice
    "Sit DOWN!"
      * It is too late for that. The water is cold, but it only comes up to your chests.
    "Grab him."
      * You get him by the shirt. You both go in. The water is cold, but it only comes up to your chests.
  * You stand there. His hair is flat, and for the first time since you met him his hands are nearly clean.
  psb_chart_clerk: I had a note. For this bit. It's in my pocket. It'll be all...
  * He takes it out. It is a wet grey lump. He looks at it, and then he says all of it, out loud, without stopping, up to his chest in the harbour. You are the only one who hears it.
  choice
    "Kiss him."
      * It is short, and salty. Up on the pier somebody shouts the letter Q.
    "I heard every word. They were all spelled right."
      * He laughs, one laugh, very loud. Then he kisses you on the cheek and leaves a mark there after all.
  heart tobias emote heart
  time 90


[script hrt_tobias_5]
script:
  * Tobias has a letter. It is not one of his. The spelling is too good.
  psb_chart_clerk: It's from Highcalder. From the Crown's own chart office. They've seen the Sable sheets. They want me to come and do all the lettering for the whole kingdom.
  choice
    "Tobias! That's wonderful!"
      psb_chart_clerk: Is it? It's got a desk in it. It says there's a desk.
      heart tobias 1
    "Do you want to go?"
      psb_chart_clerk: I don't know. I've written it both ways, and they both look right.
      heart tobias 3
  psb_chart_clerk: There's a test. You have to letter a sheet while somebody reads it out to you. In front of people. Forty place names.
  choice
    "Tell them how you do it."
      psb_chart_clerk: How do I do it?
      choice
        "You see it first. Then you draw it. Then somebody looks for legs."
          psb_chart_clerk: That's... You could put that in a letter. That's just work, when you say it like that. It isn't being stupid.
          heart tobias 5
    "I'll write the forty names out for you."
      psb_chart_clerk: No. That's the thing. I'd be sitting there, and it would be you.
      * He is quite firm about it. It is not something you see often.
      heart tobias 2
    "You don't have to go anywhere."
      psb_chart_clerk: No. I know. I think that's why I'd like to.
      heart tobias 2
  * He gets out a clean sheet and writes for a long time. He does not show it to you, and he does not hide it.
  * DEAR SIRS, it says. I SHOULD LIKE TO DO IT BUT FROM HERE. YOU CAN SEND THE SHEETS WITH THE FISH. I CAN NOT SPEL BUT I AM NEVER WRONG WHEN IT IS CHEKED. THERE IS SOMEBODY HERE I LIKE TO SIT NEXT TO.
  choice
    "There's an L missing."
      psb_chart_clerk: Leave it. Then they'll know it's true.
      heart tobias 4
    "Who's the somebody?"
      * He draws an arrow on the back of your hand. It points at you.
      heart tobias 4


[script hrt_tobias_5f]
script:
  * A crate has come to the chart shop, with the Crown's seal on it. Tobias has been standing in front of it since breakfast.
  psb_chart_clerk: They said yes. They're sending the sheets down with the fish cart, so I can do them here. I told them about the spelling. I just wrote it down and told them. You said people would sooner know.
  choice
    "What did they say?"
      psb_chart_clerk: They said they've got a man who can spell, and he can't draw a straight line.
      heart tobias 2
    "Open it!"
      * He opens it with the small curved knife. It is the first time you have seen him use it for something he likes.
      heart tobias 2
  * On the top is a chart of the whole coast, for him to check. In the corner is a serpent. It is a very bad one. It has legs. Under it someone in Highcalder has written: WE DO THEM TOO.
  * He does not say anything. He looks for a scrap of paper, and he writes on it, and he gives it to you.
  * It says: I HAVE NOT HAD A FRIEND BEFORE THAT I COULD HAND THINGS TO. There is nothing wrong with it anywhere. The I is after the R.
  choice
    "You got it right."
      psb_chart_clerk: I thought of you when I did it.
      heart tobias 4
    "Write YOU TO on the back."
      * He laughs, one laugh, and pins it up over the desk. It is still there.
      heart tobias 4
  give gilded_ink


[script hrt_tobias_propose]
script:
  * You have the shade in your bag. Before you can get it out, Tobias takes a good look at your face, and he fetches a pen, and a second pen, and blotting paper.
  psb_chart_clerk: You've got something you want lettered.
  choice
    "Sort of."
  * He takes the shade. He looks at your name on it. He gets out his lens and looks at it closer.
  psb_chart_clerk: You did this yourself. You leaned on the first stroke, and then you were frightened of it. It's a good hand. It's really {wren}'s hand. What goes next to it?
  choice
    "What do you think?"
      * He gets all the way to dipping the pen.
    "Your name."
      psb_chart_clerk: Which part of the... My NAME?
  * The ink runs down the pen, and along his thumb, and onto the only clean cuff he had.
  psb_chart_clerk: I'll have to do it now. If I stop to think I'll put two Bs in it.
  * He bends over. He does not breathe until he has done the S. TOBIAS. It is the best thing he has ever lettered, and there is not a leg missing.
  psb_chart_clerk: I didn't say yes. I should say it. Yes. Can you say it before I do, next time, so I know what it sounds like?
  heart tobias promise
  heart tobias emote heart
  * Mistress Marrin comes out of the back room. She looks at the shade through her spectacles, first one name and then the other.
  psb_cartographer: Hm. No serpents.
  * She holds it up to the window. There is one. It is about as long as an eyelash.


[script hrt_tobias_asks]
script:
  * There is a note on the ground. It says: PICK THIS UP. There is another one ten steps on. It says: AND THIS.
  * They lead round two corners, over a wall, and past a dog. The one by the dog says NICE DOG and has been chewed. The last one is on a paper lampshade.
  * The shade says TOBIAS on one side. On the other side is a very fine pencil line, for somebody to write on. Tobias is standing behind it, holding it up. All you can see of him is hands.
  psb_chart_clerk: I had it all written. And then I thought, no, that's the one thing I should... Do you want to... I'd like it if you...
  * He stops. He puts the shade down so that you can see him.
  psb_chart_clerk: {wren}. Will you marry me? There. It's got no letters in it, when you say it.
  choice
    "Yes."
      * He gives you the pen. He holds the shade flat for you while you write, and he looks at your hand the way he looks at ships.
      heart tobias promise
      heart tobias emote heart
      psb_chart_clerk: You leaned on it. You're not frightened of it any more.
    "I need more time, Tobias."
      psb_chart_clerk: That's all right. I drew the line in pencil. It'll wait.
      heart tobias cool 5
    "No. I can't. I'm sorry."
      * He nods. He picks the notes up again, all the way back, round both corners. He leaves the one with the dog.
      heart tobias cool 10


[script hrt_tobias_wed]
script:
  * Tobias runs and tells Mistress Marrin, and then he runs back, because he has forgotten to put on his other shoe.
  psb_chart_clerk: The chapel's free. I asked a week ago. I asked if it was free every day this month. She said, "Is there something you want to tell me?"
  heart tobias feast
  * It is the Chapel of the Blot, so there is a stain on the floor, and everybody walks round it out of politeness. Somebody has put up a banner. It says HAPY.
  psb_chart_clerk: I did that. I ran out of cloth, so I can't tell if it's a mistake.
  psb_nix_priest: Welcome, everybody. Nix joins two people as he joins two puddles. By accident, and for good. Has anyone got a coin?
  * She throws it. It lands in the font. She seems to think that this is good.
  run hrt_wed_words
  psb_nix_priest: Now. Your names. In your own hands?
  psb_chart_clerk: Yes. That's mine. And it's the one with the lean on it. That's {wren}'s.
  trace kindle
  if won
    fx flash
    * The lamp lights, and there you are on the chapel wall. One name leans on its first stroke. The other one stands next to it like something carved. Between them, as long as your arm, there is a serpent. It is smiling.
  else
    fx flash
    * There is a bang and a cloud of smoke, and the sailors cheer, because in this chapel that is lucky. Then the lamp burns up, and there you are on the wall. Between the names there is a serpent, as long as your arm. It is smiling.
  psb_cartographer: Tobias.
  psb_chart_clerk: It's only small.
  psb_cartographer: ...It's very well drawn.
  heart tobias wed
  * He kisses you. When he steps back there is a black thumb print on each of your cheeks. Nobody tells you until the next day.
  run hrt_wed_song
  * There is a fiddle on the quay, and the whole street dances, with the porters in front.
  heart tobias dance
  psb_chart_clerk: I've drawn the steps. It's all right. I know where my feet go. It's left, and then it's the other left.
  choice
    "Shut your eyes."
      * He shuts them. After that it goes much better.
    "Follow me, then."
      * He follows you. He is looking at your face, so he walks on both your feet, and he says sorry to each of them.
  heart tobias dance
  run hrt_wed_friends
  * He is quiet on the way home. At the door he gives you a note. It is the smallest one yet, and the paper is warm from his hand.
  * It says: HOME. He has done it in gold.
  time 300
  heart tobias home


[script hrt_tobias_m1]
script:
  * There is a note on the table. It says: I AM ANGERY.
  choice
    "Tobias?"
  * He comes in, sees that you have read it, and sits down opposite with his arms crossed. Then he passes you another one. It says: YOU USED MY GOOD KNIFE ON A CHEESE.
  choice
    "It was a very hard cheese."
      * He writes. I AM TRYING NOT TO LAUHG, it says. THAT IS NOT THE SAME AS NOT BEING ANGERY.
      heart tobias 2
    "Write one back: SORRY."
      * He looks at it. He takes the pen and puts a small crown on the O.
      heart tobias 3
    "It's only a knife."
      psb_chart_clerk: It's not. It's from my first week. It's the only one that turns on an S.
      * He says it aloud. So that was the serious part.
      heart tobias 1
  * You clean the knife. You get all the cheese off, right up into the handle. He watches how you do it.
  psb_chart_clerk: I ate some of the cheese. When I found it on there. I was very angry, but I did eat it.


[script hrt_tobias_m2]
script:
  * He has put something in your bag. It is a flat packet, sewn into oilcloth, and it weighs nothing.
  psb_chart_clerk: It's for if you get lost. Don't open it now.
  choice
    "What's in it?"
      psb_chart_clerk: It's a chart. It's only got two places on it.
    "I won't get lost."
      psb_chart_clerk: No. But if you did.
  * You open it anyway, that night, by the lamp. There is a small cross marked YOU. A long way off there is a house, with a man in the window, marked ME. In between he has written: THIS BIT IS ONLY WALKING.
  heart tobias 3


[script hrt_tobias_m3]
script:
  * It is three in the morning. There is a light under the door of the small room.
  * Tobias is at the table. He has the drawer out, and all the names are on the floor round him, on strips of paper. There are a great many of them.
  psb_chart_clerk: There were nine this week. She's stopped telling me to take them off. She just puts the sheets on my desk and goes out.
  choice
    "Come and sleep, Tobias."
      psb_chart_clerk: In a bit. I've got to do Salt Holm. I want to do it while I still know there was a pier.
    "Sit down on the floor and ask him to read them out."
      * He reads them to you. He gets stuck on some, and you say them together, slowly, until they come out right.
      heart tobias 4
    "Can I do one?"
      * He gives you the second-best pen. Yours lean. He puts them in with the others, and does not straighten them.
      heart tobias 4
  * When it gets light, there is a window, and a harbour in it, with everything still there. He counts the lamps to be sure.


[script hrt_tobias_want]
script:
  if !hrt_tobias_want
    psb_chart_clerk: You don't... You wouldn't know anybody who had kraken ink? It's for the names. In the drawer. Ordinary ink goes brown, and I want them to last.
    choice
      "I might know a kraken."
        psb_chart_clerk: Don't... I didn't mean a WHOLE one.
        set hrt_tobias_want
      "Oak ink's good too."
        psb_chart_clerk: It is. It's good for a hundred years. It'll do. I'll do them again in a hundred years.
        set hrt_tobias_want 2
  else
    * You put the bottle on his desk. He opens it. It is so black that the inside of the bottle seems to be missing.
    take kraken_ink
    * He dips the thinnest brush he has, and writes GANNET SKERRY, right in the middle of a clean sheet. You both look at it for a while.
    psb_chart_clerk: Two Ns.
    heart tobias 7
    set hrt_tobias_want 2


[script hrt_tobias_eve]
script:
  if rand < 34
    * You stay in. He draws you while you are doing nothing. When he turns it round there is a sofa, a cat and a very detailed left ear.
    psb_chart_clerk: I got interested.
  elif rand < 50
    * You stay in, and play the spelling game. You say a word, and he draws it, and you both decide if it looks right. RHINOCEROS takes until eleven.
  else
    * You stay in. It rains on the harbour. He tells you which ships are in by the sound of their ropes, and he falls asleep in the middle of the Patient Margaret.
  * The lamp puts both your names on the wall. The serpent moves a little when there is a draught.
  heart tobias sleep
  fx dark
  fx light
  * In the morning there is a note on your plate. It says GOOD MORNING, with both Ns.
  heal


[script hrt_tobias_part]
script:
  * Tobias looks at your face. He gets up, and shuts the door to the shop, and sits down again.
  psb_chart_clerk: You can write it. If that's easier.
  choice
    "I think we should stop, Tobias."
      * He nods slowly.
      psb_chart_clerk: I thought so. You've been finishing my words for me. You used to wait.
      choice
        "I'm sorry."
          psb_chart_clerk: I know. You're not good at hiding it. It's one of the things I... It's all right.
        "I'll always say them. The names."
          psb_chart_clerk: Thank you. That was the bit I was going to ask.
      if heart.tobias.love == 4
        * He takes the shade down himself. He cuts it with the good knife, in one line, so clean that the serpent does not lose a tooth. Your half has the head.
      heart tobias part
      * On your way out you find a note in your pocket. It says: IT WAS NICE. I KNOW WHY I AM WRITTING IT DOWN.
    "No. It's nothing. I'm only tired."
      * He gets you a blanket, and goes back to his desk, and does not turn the page so loudly.

## the street


[bark hrt_tobias_1]
who = psb_chart_clerk
how = talk
when = heart.tobias >= 8 and heart.tobias.love != 5
script:
  Hello. I was going to wave, but I had the pen in that hand.
  Mind the ink. Mind the other ink.
  I did a serpent for the north bar. She found it. I've got another one in the compass.
  How do you spell "necessary"? Never mind. I'll put "needed".

[bark hrt_tobias_2]
who = psb_chart_clerk
how = talk
when = heart.tobias >= 8 and heart.tobias.love != 5 and rain
script:
  I like it when it rains. Nobody asks for charts. They look out and go home.

[bark hrt_tobias_3]
who = psb_chart_clerk
how = talk
when = heart.tobias >= 8 and heart.tobias.love != 5 and hour >= 17
script:
  There's a brig in from the isles. She's got a K you should see.

[bark hrt_tobias_4]
who = psb_chart_clerk
how = talk
when = heart.tobias >= 34 and heart.tobias.love != 5
script:
  I kept you a chair. It's the one with the least ink on.
  Did you get the note? There was a note. It might be in your hood.
  I've been saving up things to say. There were five. I can only find the one about soup.
  Say something with an R in it. I like how you do them.

[bark hrt_tobias_5]
who = psb_chart_clerk
how = talk
when = heart.tobias >= 34 and heart.tobias.love != 5 and hurt
script:
  You're bleeding. It's gone on the bay. No, leave it. I'll make it a reef.

[bark hrt_tobias_6]
who = psb_chart_clerk
how = talk
when = heart.tobias >= 34 and heart.tobias.love != 5 and heart.wanted >= 1
script:
  I lettered a poster of you. They made me. I gave you a nice W.

[bark hrt_tobias_7]
who = psb_chart_clerk
how = talk
when = heart.tobias >= 34 and heart.tobias.love != 5 and heart.dish
script:
  Is that lunch? Whose is it? I'm asking for a friend.

[bark hrt_tobias_8]
who = psb_chart_clerk
how = talk
when = heart.tobias >= 34 and heart.tobias.love != 5 and fish_kinds >= 5
script:
  How do you hold still that long? I hold still for work, but nothing bites me.

[bark hrt_tobias_9]
who = psb_chart_clerk
how = talk
when = heart.tobias.love >= 2 and heart.tobias.love <= 3
script:
  I wrote "Port {wren}" on a chart today. She hasn't seen it yet.
  You look very... I'd need the thin brush for it.
  I told my mother about you. I sent her a drawing. She's written back, "Who's the ear?"
  I had a note for you. I'd rather just look at you a minute, if that's all right.
  There's ink on your cheek. I think that's from before.

[bark hrt_tobias_10]
who = psb_chart_clerk
how = talk
when = heart.tobias.love == 3
script:
  I've drawn the chapel. With us in it. I've made you a bit taller. Sorry. I've made ME taller.

[bark hrt_tobias_11]
who = psb_chart_clerk
how = talk
when = heart.tobias.love == 4
script:
  I made a mistake today and nobody saw. I'm telling you, because you'd have liked it.
  Mrs Whelk's gull brought back a note. It's not for us. It's from a lady in Gullsworth.
  I've put your tea on the south bar. It's only a ring. I'll make it a reef.
  You're back! I've got a note for you. It says "You're back".
  I heard you on the stairs. You do the third one and then you stop, because of the cat.
  I found your glove. I've drawn round it. You can have the glove back.
  I put you on the big chart. It's only a dot. It's a good dot.
  I lettered the jars. That's salt. That one says "sault", but it's flour anyway.
  I dreamed you came home by sea. You were sitting on the serpent. You waved.
  I've washed the towels. They're all grey now, so it doesn't show.
  You hum when you do your boots up. I've been trying to write it down.
  I sold a chart to a man who's going round the horn. I drew you in the corner, for luck.
  Say "February". Go on. See? It's not just me.

[bark hrt_tobias_12]
who = psb_chart_clerk
how = talk
when = heart.tobias.love == 4 and hour < 10
script:
  Good morning. That one's got two Ns. I counted.
  I made toast. It's the shape of Gullsworth.

[bark hrt_tobias_13]
who = psb_chart_clerk
how = talk
when = heart.tobias.love == 4 and hour >= 18
script:
  Come and see. The lamps are just coming on. The one that sticks still sticks.
  There's soup. I did it from a picture.

[bark hrt_tobias_14]
who = psb_chart_clerk
how = talk
when = heart.tobias.love == 4 and night
script:
  I lit the window lamp so you'd see it from the water. You came by road. I'll do that side too.

[bark hrt_tobias_15]
who = psb_chart_clerk
how = talk
when = heart.tobias.love == 4 and rain
script:
  You're dripping on the Merrow. It's all right. They'd like it.
  Give me your coat. I'll hang it over the isles.

[bark hrt_tobias_16]
who = psb_chart_clerk
how = talk
when = heart.tobias.love == 4 and snowing
script:
  Look at it. It's all white, and nobody's scraped anything. It's just snow.

[bark hrt_tobias_17]
who = psb_chart_clerk
how = talk
when = heart.tobias.love == 4 and foggy
script:
  You can't see the end of the pier. I went and checked it was there. I touched it.

[bark hrt_tobias_18]
who = psb_chart_clerk
how = talk
when = heart.tobias.love == 4 and hurt
script:
  Sit down. I'm only shaking because I am. I've got the steadiest hands on the coast.
  Where did it get you? Show me. I'll do small stitches. I'll do them in a nice line.

[bark hrt_tobias_19]
who = psb_chart_clerk
how = talk
when = heart.tobias.love == 4 and heart.sword
script:
  Your sword's got letters on it, near the handle. The K's back to front. I like him already.

[bark hrt_tobias_20]
who = psb_chart_clerk
how = talk
when = heart.tobias.love == 4 and heart.coat
script:
  You've still got the coat with the oil on it. I'd know it anywhere. Please don't wash it.

[bark hrt_tobias_21]
who = psb_chart_clerk
how = talk
when = heart.tobias.love == 4 and heart.light
script:
  You're dressed for running away. I hope you do. Run away, I mean, if there's something big.

[bark hrt_tobias_22]
who = psb_chart_clerk
how = talk
when = heart.tobias.love == 4 and heart.dish
script:
  You cooked? I'll get the plates. No, sit. I want to see it before we eat it.

[bark hrt_tobias_23]
who = psb_chart_clerk
how = talk
when = heart.tobias.love == 4 and heart.burnt
script:
  It's black. I like black. I've eaten worse and that was ink.

[bark hrt_tobias_24]
who = psb_chart_clerk
how = talk
when = heart.tobias.love == 4 and fish_kinds >= 8
script:
  You smell of the harbour. I like it. It's like having the window open.

[bark hrt_tobias_25]
who = psb_chart_clerk
how = talk
when = heart.tobias.love == 4 and heart.wanted >= 1
script:
  I had to do another poster. I put your chin wrong on purpose. Don't tell them.

[bark hrt_tobias_26]
who = psb_chart_clerk
how = talk
when = heart.tobias.love == 4 and rep.marginals >= 10
script:
  There was a mark on our door in chalk. I didn't rub it out. It's a very good mark.

[bark hrt_tobias_27]
who = psb_chart_clerk
how = talk
when = heart.tobias.love == 4 and rep.lamplit >= 10
script:
  Do they let you write on the walls, up there? What do they use? Is it a flat brush?

[bark hrt_tobias_28]
who = psb_chart_clerk
how = talk
when = heart.tobias.love == 4 and rep.lodge >= 10
script:
  I did the Lodge's board for them. BOUNTYS. They didn't say anything. They're nice there.

[bark hrt_tobias_29]
who = psb_chart_clerk
how = talk
when = heart.tobias.love == 4 and party nib
script:
  Nib gave me back my purse. I hadn't missed it. He looked quite hurt.

[bark hrt_tobias_30]
who = psb_chart_clerk
how = talk
when = heart.tobias.love == 4 and party elowen
script:
  I asked your friend about the writing on her arm. She let me look. I didn't breathe.

[bark hrt_tobias_31]
who = psb_chart_clerk
how = talk
when = heart.tobias.love == 4 and aldric_dead
script:
  I had to letter the King's notice. I did it four times. I wanted it to be right, for once.

[bark hrt_tobias_32]
who = psb_chart_clerk
how = talk
when = heart.tobias.love == 4 and plumes_lost and !crown_taken
script:
  Three sheets came back blank today. I'm doing them again from memory. I want you to check.

[bark hrt_tobias_33]
who = psb_chart_clerk
how = talk
when = heart.tobias.love == 4 and crown_taken
script:
  I've put your name on everything. The door. The spoons. Under the table. Let them try.
  You go. I'll stay here and write it all down. That's how we'll do it.

[bark hrt_tobias_34]
who = psb_chart_clerk
how = talk
when = heart.tobias.love == 4 and q.mq09 >= 10
script:
  I've got no chart for where you're going. I've given you a blank one. Fill it in for me.

[bark hrt_tobias_35]
who = psb_chart_clerk
how = near
when = heart.tobias >= 8 and heart.tobias.love != 5 and heart.tobias.love < 2
script:
  Oh! Hello. I nearly waved.
  You've got a note on your back. Sorry. That was me.

[bark hrt_tobias_36]
who = psb_chart_clerk
how = near
when = heart.tobias.love >= 2 and heart.tobias.love <= 3
script:
  You're here. I had a whole page ready.
  Hello. Hello. I've said that.

[bark hrt_tobias_37]
who = psb_chart_clerk
how = near
when = heart.tobias.love == 4
script:
  That's the third stair. I mean, hello.
  There you are. I was just drawing you.

[bark hrt_tobias_38]
who = psb_chart_clerk
how = near
when = heart.tobias.love == 5
script:
  Hello. I'm all right. How are you?
