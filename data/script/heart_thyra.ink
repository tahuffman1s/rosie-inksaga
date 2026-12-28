# Advocate Thyra Clause of Gravenhold, seventy-one, which is about thirty for a Dvarrin. She
# argues for money, and for nothing, and to get to sleep. She likes to be beaten at it.


[script hrt_thyra_t1]
script:
  grv_advocate: You. You're not from here. You'll have no opinion. Is a hot pie a meal or a snack?
  choice
    "A meal."
      grv_advocate: On what grounds?
      choice
        "You need a plate."
          grv_advocate: You do not NEED a plate. I've seen it done with a hat. ...But you came straight back at me. Good.
          heart thyra 2
    "A snack."
      grv_advocate: So if I promise a man a meal and give him a pie, I'm in breach. That's what I said! The man's an idiot. Good day.
      heart thyra 1
    "It depends on the pie."
      grv_advocate: HA! That's three days in court, that is. "It depends on the pie."
      heart thyra 2


[script hrt_thyra_t2]
script:
  * There is a slab of stone against Thyra's knee, with small writing on it. She pats it.
  grv_advocate: Two hundred and six clauses. I've cut them all myself. My client sells buttons.
  choice
    "What needs two hundred clauses about buttons?"
      grv_advocate: What happens if one comes OFF? Whose is it, while it's falling?
      heart thyra 2
    "Isn't paper lighter?"
      * She puts her hands over the slab's edges, where ears would be.
      heart thyra 1
    "Who reads all that?"
      grv_advocate: Nobody. That's what I get paid for.
      heart thyra 1


[script hrt_thyra_t3]
script:
  grv_advocate: Say something I can't argue with.
  choice
    "It's Tuesday."
      grv_advocate: By whose calendar?
      heart thyra 1
    "You're wearing a hat."
      grv_advocate: This is a hood. Next.
      heart thyra 1
    "You'd rather lose a good argument than win a bad one."
      * She shuts her mouth. You can hear hammers, a long way off.
      grv_advocate: ...Overruled. But I'm writing it down.
      heart thyra 3


[script hrt_thyra_t4]
script:
  * A small boy runs past, stops, and salutes Thyra. She salutes back.
  grv_advocate: Client. His sister sat on his castle. We settled for two marbles and a public apology. I took a marble.
  choice
    "You took a marble? Off a child?"
      grv_advocate: If I did it for nothing he'd think it was worth nothing. He's got a RECEIPT.
      heart thyra 2
    "What does the sister say?"
      grv_advocate: She's coming on Thursday. She says the castle was on her side of the rug. She's got a case.
      heart thyra 2
    "You're good with them."
      grv_advocate: They say what they mean, and they cry when they lose. I wish they all did.
      heart thyra 1


[script hrt_thyra_t5]
script:
  * Thyra is running her thumb along the tags in her braid, one after the other, without looking. She gets to one near the end, and her thumb stops, and goes over it again.
  choice
    "What does that one say?"
      grv_advocate: That one? That's private.
      * She tucks the braid down inside her collar.
      heart thyra 1
      set hrt_thyra_tag
    "Do you know them all by heart?"
      grv_advocate: A Dvarrin who has to look is a Dvarrin with too many debts.
      heart thyra 1
    "Is it getting late?"
      grv_advocate: Is it? In what sense?


[script hrt_thyra_1]
script:
  grv_advocate: Stand there. Look like a door.
  choice
    "What kind of door?"
      grv_advocate: See? That's just what HE'LL say. Stay like that.
      heart thyra 1
    "Why?"
      grv_advocate: I'm in court tomorrow about a door. A man was hit by it. He says it was opened at him. I say he was closed at it.
  * She walks up and down in front of you with her thumbs in her belt.
  grv_advocate: Now. Door. Did you, or did you not, see my client coming?
  choice
    "I'm a door."
      grv_advocate: Just answer the question.
      heart thyra 2
    "I saw him. He was looking at his boots."
      * She stops walking.
      grv_advocate: He WAS. He had new boots. It's in the statement, page four. He was looking at his new BOOTS!
      heart thyra 4
    "I want an advocate."
      * She laughs so loudly that two people come out of a shop.
      grv_advocate: I'm eighteen gold a day. You can't afford me, you're a door.
      heart thyra 4
  grv_advocate: That's better than I get from my clerk. He agrees with me. Do you know how lonely that is? All day long. "Yes, Advocate."
  choice
    "I don't agree with you."
      grv_advocate: About what?
      choice
        "I'll think of something."
          grv_advocate: Do. I'm at the Sworn Cup from six. Bring it with you.
          set hrt_thyra_cup
          heart thyra 3
    "Yes, Advocate."
      grv_advocate: Oh, you'll go far. Down, I mean. I'll have you thrown down something. The Sworn Cup, from six. You owe me an argument.
      set hrt_thyra_cup
      heart thyra 3


[script hrt_thyra_2]
script:
  heart thyra meet
  * The Sworn Cup. Thyra has a table to herself. The next three tables are also empty. She has put a mug at the place opposite her.
  grv_advocate: I've brought a topic. "Whether it is better to be right or to be liked." You choose.
  choice
    "Right."
      grv_advocate: Damn. I wanted that one. Very well. I'm for liked. I've never tried it, so bear with me.
      * She is terrible at it. She cannot find one good word for being liked. After an hour she bangs down her mug.
      grv_advocate: I have NO case! Look at that! You've left me nothing but the hat I came in!
      heart thyra 4
    "Liked."
      grv_advocate: Ha! Easy meat. Being liked gets you invited. Then what? You sit there with a small cake.
      choice
        "Who poured this mug for me, then?"
          * She looks at the mug. She looks at the three empty tables.
          grv_advocate: ...That's a low blow. That's a very low, very good blow.
          heart thyra 5
        "What sort of cake?"
          grv_advocate: Honey. ...No! No, you don't. Stay on the topic.
          heart thyra 3
    "Couldn't you be both?"
      grv_advocate: Both! They always say both! Pick a SIDE!
      heart thyra 1
  * The innkeeper fills your mug and looks at you as one looks at somebody who has patted a bear.
  grv_innkeeper: Nobody's ever sat there past the second mug.
  grv_advocate: He's exaggerating. There was the man who fainted.
  choice
    "Same time tomorrow?"
      grv_advocate: Objection. I was going to say that.
      heart thyra 3
    "You're not as fierce as you think."
      grv_advocate: I am EXACTLY as fierce as I think. I've measured it.
      heart thyra 3


[script hrt_thyra_3]
script:
  * Thyra has taken her hood off. Her braid is lying on her knee, and she is looking at one tag in it. It is quite smooth.
  grv_advocate: You can read. Read me that.
  choice
    "There's nothing on it."
      grv_advocate: No. There isn't, is there? I thought it might be my eyes. I've been telling people it was my eyes.
  grv_advocate: An oath tag. It was on there two hundred days ago. I know, because I polish them on rest days, and I'd have noticed. I swore something to somebody. I don't know what. I don't know who.
  grv_advocate: I stand up in front of the Wall and hold people to their WORD, {wren}. For money. And I've got one of my own, and I may be breaking it now. By sitting here.
  choice
    "Then you can't be blamed for it."
      grv_advocate: That's what I'd tell a client. It's quite true. It's no use at all, is it?
      heart thyra 3
    "What sort of thing would you swear?"
      * She thinks about it. She counts on her fingers, and stops at two.
      grv_advocate: I'd never swear to be nice. I'd never swear to be somewhere by noon. It would have to be something I was sure of.
      choice
        "Then you're probably keeping it."
          * She does not say anything for so long that you look to see if she is ill.
          grv_advocate: That is not evidence. That's... I'd have to have you as a witness.
          heart thyra 6
    "Have it cut again. Say it was 'I will pay for the drinks'."
      * There is a silence. Then she makes a noise like a kettle, and wipes her eyes with the end of the braid.
      grv_advocate: You're a dreadful person. I needed that.
      heart thyra 4
  if party brakka
    brakka: I've got three gone the same way. Don't you dare tell my uncle. I just go round being decent to everybody, in case.
    grv_advocate: To EVERYBODY? How do you stand it?
    brakka: Badly!
  * She puts the braid back over her shoulder. This time she does not hide it.
  set hrt_thyra_tag


[script hrt_thyra_4]
script:
  * You are handed a slab. The boy who has carried it lies down on the floor to rest.
  * It is a summons. It says that you, {wren}, of no fixed address, are to appear before Advocate Clause on a charge of TAKING UP HER TIME.
  choice
    "Guilty."
      grv_advocate: Don't say GUILTY! You haven't heard the evidence!
      heart thyra 2
    "I demand to see the evidence."
      * She rubs her hands together.
      heart thyra 3
  grv_advocate: Exhibit one. On the fourth of the month I lost my place in a contract, because I was thinking of a remark about a door. Exhibit two. I laughed at a funeral. It was the same door.
  grv_advocate: Exhibit three. I had a perfectly good argument with a lift-man, and I went home and thought, "That was nothing." I used to live on lift-men!
  choice
    "What's the penalty?"
      grv_advocate: I haven't got that far. I've only got as far as the crime.
      heart thyra 4
    "It sounds as if you like me."
      grv_advocate: Leading the witness!
      * She has gone the colour of a hot rivet, from the collar up.
      heart thyra 5
    "You're out of order. You were never sworn in."
      grv_advocate: ...I wasn't. The whole thing's void. I'll have to start again from the beginning. It could take weeks.
      * She does not seem to mind at all.
      heart thyra 5
  * The boy on the floor puts up his hand.
  "Slab boy": Does it go back up again? Only I've just got my breath.


[script hrt_thyra_ask]
script:
  grv_advocate: State your terms.
  choice
    "You and me, going out together."
      grv_advocate: "Out" is vague. Out of what? "Together" is good. "Together" would stand up.
    "Do you ever just say yes?"
      grv_advocate: I've done it twice. I've regretted one of them. It was a carpet.
  * She takes out a small chisel and a flat stone, and cuts as she talks.
  grv_advocate: One. The parties shall go out. Two. They shall argue, and mean it, and nobody shall go home in a sulk. Three. Either may end it, out loud, to the other's face.
  choice
    "Four. The parties shall hold hands."
      * The chisel slips.
      grv_advocate: That's... I'd want that in the FIRST clause.
      heart thyra 3
    "Agreed."
      grv_advocate: You haven't read the small writing! ...It says I like your ears. It isn't binding.
      heart thyra 2
  heart thyra sweet
  heart thyra emote heart
  * You both sign. It is a very small stone. She carries it in her top pocket after that, and it bangs against things.


[script hrt_thyra_just]
script:
  grv_advocate: As friends. Without prejudice?
  choice
    "Without prejudice."
  * She spits in her hand and holds it out. You shake.
  grv_advocate: Good. I had half a contract drawn up for the other thing, and do you know, I hadn't one clause I was sure of. This one I can carve. "Friends." It's short. It'll stand.
  grv_advocate: You're still not allowed to agree with me.
  heart thyra friends


[script hrt_thyra_d1]
script:
  heart thyra meet
  grv_advocate: Get your coat. We're not staying in here. I'm going to show you something that nobody has ever won an argument with.
  * She takes you down to the long hall. It is the hour when Lamp-Warden Ketil goes round. He has a pole, and there are two hundred lamps in here alone, and he does them in order.
  * He gets to the last one, sees the two of you, and holds the pole out to you instead.
  grv_lampkeeper: You are from the trade. My shoulder is bad tonight. ...There is nothing wrong with my shoulder.
  trace kindle
  if traced >= 75
    fx flash
    * It lights with no noise at all. All down the hall there are two hundred lights, and then yours.
  elif won
    fx flash
    * It lights, and leans, and steadies. All down the hall there are two hundred lights, and then yours.
  else
    fx flash
    * There is a bang. Ketil lights it with a match, and says that it happens. All down the hall there are two hundred lights, and then yours.
  * Thyra has not said a word for as long as it took. You look round to see if she is still there.
  grv_advocate: Every night. I've been coming since I was so high. I've tried to find something wrong with it.
  choice
    "And have you?"
      grv_advocate: They go out again in the morning. But that's a cheap point.
      heart thyra 3
    "You've been quiet for a whole minute."
      grv_advocate: I was listening to you not talking. You do it very well.
      heart thyra 3
    "Clause one."
      * She looks at you, and then down at your hand. She takes it in both of hers.
      heart thyra 4
  grv_lampkeeper: I will go and see to that shoulder.
  time 60


[script hrt_thyra_d2]
script:
  heart thyra meet
  grv_advocate: Tonight we do it properly. The whole Cup's come. "Resolved, that Advocate Clause is always right." I'm speaking against.
  choice
    "Against yourself?"
      grv_advocate: I couldn't get anyone else! They're all afraid of what I'd say!
  * She has stood you on a barrel to speak for the motion. Forty Dvarrin put down their mugs and look at you.
  choice
    "She once told me a pie was a meal. She was right."
      * There is a growl from the back. Half of the room is for the pie. It takes the innkeeper some time to get order.
      heart thyra 2
    "She lost sleep over a promise she can't even read. That's someone I'd believe."
      * Nobody growls. An old woman in the corner nods. Thyra has her speech in her hand, and she looks at it, and turns it over, and there is nothing on the other side.
      heart thyra 4
    "She is always right. I've heard her say so."
      * They beat on the tables. Thyra beats on hers the hardest.
      heart thyra 2
  grv_advocate: My friends! I meant to stand here and tell you that I've been wrong. I have a list. There's the carpet. There's the matter of the bridge.
  grv_advocate: But the other side has got up on a barrel in front of forty strangers and said I'm right. And I find I haven't an answer. I've NEVER not had an answer.
  grv_innkeeper: So who's won?
  * She climbs up on your barrel. There is not room on it for two.
  choice
    "Call it a draw."
      grv_advocate: I don't DO draws.
      * She kisses you, once, firmly. Forty mugs come down on the tables.
    "Your witness."
      * She kisses you on the cheek. She has to hold on to your ears to stay on the barrel. Forty mugs come down on the tables.
  heart thyra emote heart
  time 90


[script hrt_thyra_5]
script:
  * Thyra has not argued with you all day. You said that the Wall was grey, and she said, "Yes."
  choice
    "What's wrong?"
      grv_advocate: Nothing's wrong.
      choice
        "Now I know something's wrong."
  * She takes her braid in both hands and holds out the smooth tag.
  grv_advocate: A woman came to my door. She's from the lower seams. She's got the other half. It matches, look, there's a nick. HERS still has the writing on it.
  grv_advocate: She brought it to me wrapped in a sock. She's had it for forty years. She'd no idea mine was gone. She wanted to know how I was getting on with it.
  choice
    "What does it say?"
      grv_advocate: Guess. Go on. You were so clever about it.
      choice
        "To keep your word."
          grv_advocate: Close. That would have been embarrassing.
        "To look after somebody."
          grv_advocate: Closer.
  grv_advocate: "I will take the cases nobody pays for." I was thirty-one! I'd known her for a day! They'd turned her out of a house, and I had got her back in, and she gave me a bun.
  grv_advocate: Do you know how many of those I've had on my books? The buttons pay. The boy with the castle pays, he pays in marbles. I'd always wondered why I never have any MONEY.
  choice
    "So you were keeping it."
      grv_advocate: Every week. For forty years. I thought I was bad at sums.
      * She laughs, and then it isn't quite laughing. You hold on to her. She is about as wide as she is high, and it takes both arms.
      heart thyra 5
    "I told you so."
      grv_advocate: You did. You're going to be unbearable. Say it again.
      heart thyra 5
  * She has the words cut again that night. The tagsmith wants to know what the little mark on the back is supposed to be. Thyra says it is a door.


[script hrt_thyra_5f]
script:
  * Thyra puts a tag on the table. It is new, and so bright that it throws a spot on the ceiling.
  grv_advocate: Read it.
  * It says WITNESS. On the back there is a small mark. It could be a door.
  grv_advocate: I found out what the blank one was. A woman from the lower seams had the other half in a sock. "I will take the cases nobody pays for." I'd been keeping it for forty years, and I thought I was bad at sums.
  choice
    "I said you were probably keeping it."
      grv_advocate: You did. That's what the tag's for. When I swore it there was nobody there but her and me, and look what came of that. An oath should have a third. Somebody who can say, "Yes, that's what she's like."
      heart thyra 4
    "What do I do with this? I haven't got a beard."
      grv_advocate: Neither have I! Put it on your lantern.
      heart thyra 4
  * You put it on the lantern. It clinks when you walk.
  grv_advocate: If I ever go wrong, you're to come and tell me. In front of people. With exhibits.
  choice
    "I'd enjoy that."
      grv_advocate: I know you would. So would I. That's the point of you.
      heart thyra 3
  give iron_tongue


[script hrt_thyra_propose]
script:
  * You give Thyra the shade. She holds it by one edge, as one holds a wet thing.
  grv_advocate: It's paper.
  choice
    "It's traditional."
      grv_advocate: It's paper, with INK on it. It's as if you'd come to me with a promise written on a pancake.
  * But she has read it. You see her read it a second time. She sits down.
  grv_advocate: This is an offer. This is a formal offer, with a space for the other party. Is there a time limit?
  choice
    "No."
      grv_advocate: Then I could take thirty years over it.
      choice
        "You could."
          grv_advocate: I'd be mad to. Give me the pen.
    "There's one. Till I've counted to ten."
      grv_advocate: That's duress! ...What number are you on?
      heart thyra 2
  * She has never held a pen. She holds it like the chisel, and goes through the paper twice. It says THYRA. You can see daylight through the Y.
  grv_advocate: Now you listen. I'll light your pancake with you. But I'm having it done in copper as well, with a punch. If you make holes, nobody can rub them out. That's a CONDITION.
  choice
    "Agreed."
      grv_advocate: And you're to argue with me. Till death. I want that one in twice.
    "I'll need to consult my advocate."
      grv_advocate: She says SIGN.
  heart thyra promise
  heart thyra emote heart


[script hrt_thyra_asks]
script:
  grv_advocate: I have a matter to bring. I'll be brief.
  * She is not brief. She begins with the history of the lampshade. There are three precedents. Somewhere in the second one she stops to drink some water.
  grv_advocate: ...from which it FOLLOWS that where one party has laughed at a funeral, and gone on laughing, for a period of not less than... Are you listening?
  choice
    "Are you asking me to marry you?"
      grv_advocate: I'm GETTING there! I had another half an hour!
  * She takes a cloth off the thing on the table. It is a shade, in beaten copper. THYRA is punched out of one side, in small holes. The other side is smooth. The light is already coming through her name.
  choice
    "Yes."
      grv_advocate: You can't say yes! I haven't put the question! I've got a CLOSE! It's got a bit about stars in it, I paid a bard!
      choice
        "Go on, then. Close."
          * She opens her mouth. For the second time in her life there is nothing in it.
      * She gives you the punch. You put your name in, hole by hole, and she corrects your angle.
      heart thyra promise
      heart thyra emote heart
    "I'd like to think about it."
      grv_advocate: Adjourned, then. That's quite proper. Copper doesn't mind.
      heart thyra cool 5
    "No, Thyra."
      * She puts the cloth back. She does it very neatly.
      grv_advocate: Are there grounds? ...No. No, there needn't be. It was a good case. I'd have taken it for nothing.
      heart thyra cool 20


[script hrt_thyra_wed]
script:
  grv_advocate: Today. In front of the Wall. I've had it booked since the spring, under another name, for a case about a goat.
  heart thyra feast
  * Half of Gravenhold is there. A good many of them have come because they thought it was about the goat.
  * There is a clerk from the Moot. He is reading out the Law of Joinings, all of it. Thyra's lips are moving. She knows it, and she is checking.
  grv_advocate: He's left out a "hereby".
  choice
    "Let it go."
      grv_advocate: ...For you. Just this once. HEREBY. Sorry. It got out.
    "Object."
      grv_advocate: OBJECTION!
      * The clerk goes back and puts in the "hereby". He seems used to it.
  run hrt_wed_words
  "Clerk of Joinings": Did both parties put in their names with their own hands?
  grv_advocate: We did. The paper one was {wren}'s idea. The copper one's mine. It goes on top.
  trace kindle
  if won
    fx flash
    * The lamp lights. On the Wall of Law, across two statutes and a rule about drains, in dots of light as big as plates, it says {wren} and THYRA.
  else
    fx flash
    * There is a bang, which rolls away down the hall and comes back. When it has gone the lamp is lit. On the Wall of Law, across two statutes and a rule about drains, in dots of light as big as plates, it says {wren} and THYRA.
  grv_advocate: There. It's on the WALL. That's binding. Let somebody try and appeal that.
  heart thyra wed
  * She takes hold of your collar and kisses you, and the goat people stamp their feet.
  run hrt_wed_song
  * Dvarrin dance in boots. The floor has been there for nine hundred years, and one can see why it had to be that thick.
  heart thyra dance
  grv_advocate: It's your left. No, YOUR left. I put it to you that that was your right.
  choice
    "I deny it."
      grv_advocate: Then whose foot is this?
    "I rest my case."
      * You rest it on her shoulder, which is at about the right height. She stops arguing for eight whole bars.
  heart thyra dance
  run hrt_wed_friends
  * You walk home by the long hall. Ketil has gone round already. There are two hundred and one lamps lit, and he has left the pole against the wall, in case.
  grv_advocate: I had an answer ready. For when he said, "Does anybody object?" I had a whole speech. Nobody DID.
  choice
    "You can say it to me."
      grv_advocate: I'm going to. Mind the step.
  time 300
  heart thyra home


[script hrt_thyra_m1]
script:
  grv_advocate: Point of order. The window.
  choice
    "What about the window?"
      grv_advocate: It was open. I closed it. It was open again. I've been reading the signs, and I think there's somebody in this marriage who likes it OPEN.
  choice
    "There's no air in here!"
      grv_advocate: There's a whole mountain of air in here! It's nine hundred years old! It's perfectly GOOD!
      heart thyra 1
    "It's your turn to be wrong."
      * She takes out the small stone from her top pocket and looks down the list with one finger.
      grv_advocate: ...It is. It's Wednesday. Well, I'm not going to waste it. It should be open, and I was a fool.
      heart thyra 3
    "I'll shut it."
      grv_advocate: Don't just SHUT it! Where are you going? I've got notes!
      heart thyra 1
  * You go at it for an hour and a half. In the end it is open by the width of a hand. She has the hand measured. It is yours.


[script hrt_thyra_m2]
script:
  * Your bag weighs more than it did. There is a slab in it, about as big as a loaf.
  grv_advocate: That's so you've got something to read on the road.
  choice
    "It's stone, Thyra."
      grv_advocate: It's a LETTER. It's a short one. I've left out the greeting.
  * It says: THE PARTY OF THE FIRST PART MISSES THE PARTY OF THE SECOND PART. THE HOUSE IS QUIET. I WON AN ARGUMENT WITH THE KETTLE.
  choice
    "I'll take it with me."
      grv_advocate: You needn't. It's heavy.
      * She has already done up the strap.
      heart thyra 3
    "How did you beat the kettle?"
      grv_advocate: It boiled over. They always do, if you let them talk.
      heart thyra 3


[script hrt_thyra_m3]
script:
  * Thyra is asleep at the table, on a heap of slabs. When you move the lamp she wakes up, and starts in the middle of a sentence.
  grv_advocate: ...and furthermore the... What time is it?
  choice
    "Late. What is all this?"
  grv_advocate: Wills. Everybody's. They've started coming to me, all of them, one after the other. Hammers, porters, the pie man. They want it cut deep. "Deeper than that, Advocate." I've done sixty this week.
  grv_advocate: I tell them it's just good order. I've got a face I do for it.
  choice
    "Have you done yours?"
      * She pulls out one from the bottom. It has two lines on it. The first one says ALL OF IT TO {wren}. The second one says AND THE ARGUMENT ABOUT THE WINDOW, WHICH I HAD WON.
      heart thyra 4
    "Do the face."
      * She does the face. It is calm, and kind, and quite certain. It lasts for about as long as a breath.
      heart thyra 4
  * You carry the slabs to the wall for her, in order. She lets you put one in the wrong place, and says nothing. You see her see it.


[script hrt_thyra_want]
script:
  if !hrt_thyra_want
    grv_advocate: I want a rune chip. Two. I'm in court about a wall that came down, and the mason says the rune in it was sound. I want to put two bits on the table and drop a hammer on them.
    choice
      "I'll find you some."
        grv_advocate: Good. I'd buy them, but then he'd know. He knows everybody who sells them.
        set hrt_thyra_want
      "Can't you argue it?"
        grv_advocate: I COULD. But they do love a hammer.
        set hrt_thyra_want 2
  else
    * You put two chips on her table. She puts one on the other, and looks under the table for the hammer.
    take rune_chip 2
    * She does it right there. One chip goes to powder. The other one jumps up and breaks a jug, ten feet away.
    grv_advocate: THAT is a sound rune. THAT one was made on a Friday. Oh, I'm going to have a lovely morning.
    choice
      "Do you want me to come and watch?"
        grv_advocate: I want you in the front row. I want you to gasp.
      "Who pays for the jug?"
        grv_advocate: The mason. I'll put it in.
    heart thyra 6
    set hrt_thyra_want 2


[script hrt_thyra_eve]
script:
  if rand < 34
    * You stay in. The topic is "Whether there is such a thing as too much cheese". You are for. By ten o'clock you have proved it.
  elif rand < 50
    * You stay in. She reads you her favourite judgment. It is about two brothers and a ladder. She does both brothers. When the ladder is divided, she has to stop and blow her nose.
  else
    * You stay in. Neither of you can think of anything to argue about. It is a bit worrying. Then she says that it's a nice evening, and you say that it's a nice night, and that is that seen to.
  * On the wall both your names are lit, in small dots. She has counted them. There are more in hers.
  heart thyra sleep
  fx dark
  fx light
  * In the morning the window is open by the width of a hand.
  heal


[script hrt_thyra_part]
script:
  * Thyra folds her hands. She has a client's face, and an advocate's face, and this is not either of them.
  grv_advocate: Clause three. Out loud, and to my face. Go on.
  choice
    "It's over, Thyra."
      grv_advocate: Grounds?
      choice
        "None. I just can't do it any more."
          grv_advocate: No contest, then. ...I had a speech for this as well. I find I don't want to give it.
        "We argue all the time."
          grv_advocate: We argued. You stopped. That's how I knew. You said "Yes, dear" on Monday.
      if heart.thyra.love == 4
        * She gets the snips. Copper is hard to cut, and she does it herself, and will not be helped. She gives you your half and files down the sharp edge first.
      heart thyra part
      grv_advocate: I'll not have a word said against you in this hold. I'll sue them.
    "I withdraw it. I was angry."
      grv_advocate: ...Struck from the record.
      * She sits there a bit longer with her hands folded.
      grv_advocate: Don't do that again. I'd only the one speech.

## the street


[bark hrt_thyra_1]
who = grv_advocate
how = talk
when = heart.thyra >= 8 and heart.thyra.love != 5
script:
  There you are. I've been right since this morning, and nobody to tell.
  Say something. Anything. I'll be against it.
  Good day. I say "good". We'll see.
  I've got ten minutes. That's two arguments, or one with a cake.

[bark hrt_thyra_2]
who = grv_advocate
how = talk
when = heart.thyra >= 8 and heart.thyra.love != 5 and hour < 12
script:
  Not before noon. I'm not awake. I only agree with people before noon.

[bark hrt_thyra_3]
who = grv_advocate
how = talk
when = heart.thyra >= 8 and heart.thyra.love != 5 and hour >= 18
script:
  Sit. The mug's yours. The innkeeper's stopped asking.

[bark hrt_thyra_4]
who = grv_advocate
how = talk
when = heart.thyra >= 34 and heart.thyra.love != 5
script:
  Oh good. I was about to have to argue with a porter.
  You were wrong yesterday. I worked out why at four in the morning. I was so pleased.
  My clerk says I've been cheerful. I've asked him to put it in writing.
  I saved you the best one. "Is a stair a room?" I've been biting my tongue all day.

[bark hrt_thyra_5]
who = grv_advocate
how = talk
when = heart.thyra >= 34 and heart.thyra.love != 5 and hurt
script:
  Who hit you? I want a name, a time and a witness. Sit down. Then I want a bandage.

[bark hrt_thyra_6]
who = grv_advocate
how = talk
when = heart.thyra >= 34 and heart.thyra.love != 5 and heart.wanted >= 1
script:
  You've got a fine outstanding. DON'T pay it. Never pay the first figure. Let me at them.

[bark hrt_thyra_7]
who = grv_advocate
how = talk
when = heart.thyra >= 34 and heart.thyra.love != 5 and heart.dish
script:
  Is that a meal or a snack? Put it on the table. The court will examine it.

[bark hrt_thyra_8]
who = grv_advocate
how = talk
when = heart.thyra >= 34 and heart.thyra.love != 5 and fish_kinds >= 5
script:
  You sit there and wait for a fish to make a mistake? I do that. I do it to masons.

[bark hrt_thyra_9]
who = grv_advocate
how = talk
when = heart.thyra >= 34 and heart.thyra.love != 5 and party brakka
script:
  Ironvow! Stay out of this. I've only just got this one trained.

[bark hrt_thyra_10]
who = grv_advocate
how = talk
when = heart.thyra.love >= 2 and heart.thyra.love <= 3
script:
  I put it to you that you look very well today. Cross-examine me.
  I had a dream that I agreed with you. I woke up shouting.
  I've read our contract again. I wouldn't change a word. I've NEVER said that.
  Clause one. No, give me the other hand. That one's mine too.
  I told the court I'd another engagement. They asked, "With whom?" I said, "With the defence."

[bark hrt_thyra_11]
who = grv_advocate
how = talk
when = heart.thyra.love == 3
script:
  I'm a betrothed party. I've started putting it in letters. "Yours, a betrothed party."

[bark hrt_thyra_12]
who = grv_advocate
how = talk
when = heart.thyra.love == 4
script:
  I caught myself being fair to the baker. It's you. You're a bad influence.
  I've got a new clerk. He says "No, Advocate." I had him taught.
  I kept your chair. A man asked if it was taken. I asked him to define "taken".
  Your mug's got a chip in it. It wasn't me. I'd like that on record. It was me.
  You're late. I've already had your half of the argument. You lost, but it was close.
  I told the baker I'm married. He said congratulations. I said, "On what grounds?"
  Your boots are in the doorway. I fell over them. I'm bringing it before you as a judge.
  I won today. I looked round to see if you'd seen. I'd forgotten you were off up a hill.
  I've had a tag cut for you. It says "The other party." It goes next to my mother's.
  I said something nice about you behind your back. I'll deny it.
  You left the window open. A hand's width. I went and stood in the draught a bit.
  My clerk disagreed with me today! On his own! He was shaking like a leaf. I gave him a rise.
  I love you. I'll take questions now.
  You've moved my chisels. They're better there. I'm furious.

[bark hrt_thyra_13]
who = grv_advocate
how = talk
when = heart.thyra.love == 4 and hour < 10
script:
  Yes. No. I don't mind. Ask me after noon.
  Good morning. No further comment.

[bark hrt_thyra_14]
who = grv_advocate
how = talk
when = heart.thyra.love == 4 and hour >= 18
script:
  Shoes off, sit down. What's the topic? Mine's soup.
  I kept your supper warm. I sat on it. It's in a box! I sat on the BOX.

[bark hrt_thyra_15]
who = grv_advocate
how = talk
when = heart.thyra.love == 4 and night
script:
  I wasn't asleep. I was lying there preparing my remarks. Come here.

[bark hrt_thyra_16]
who = grv_advocate
how = talk
when = heart.thyra.love == 4 and rain
script:
  Is it raining up there? I forget there's an up there. Hang that over the furnace.

[bark hrt_thyra_17]
who = grv_advocate
how = talk
when = heart.thyra.love == 4 and snowing
script:
  You've got snow on your hat. Real snow! Don't shake it off. Let me see it a minute.

[bark hrt_thyra_18]
who = grv_advocate
how = talk
when = heart.thyra.love == 4 and foggy
script:
  How do you walk about in that? You can't see who you're talking to. I'd go mad.

[bark hrt_thyra_19]
who = grv_advocate
how = talk
when = heart.thyra.love == 4 and hurt
script:
  That's a blade cut. That's a CASE. Hold still. After the bandage I want his name.
  You said you'd be careful. I have it carved. Sit.

[bark hrt_thyra_20]
who = grv_advocate
how = talk
when = heart.thyra.love == 4 and heart.sword
script:
  You've got a sword! I've only got clauses. Do they give in when you wave it?

[bark hrt_thyra_21]
who = grv_advocate
how = talk
when = heart.thyra.love == 4 and heart.coat
script:
  That coat's older than most of my cases. It's got more holes, too. Come here, I'll pin it.

[bark hrt_thyra_22]
who = grv_advocate
how = talk
when = heart.thyra.love == 4 and heart.light
script:
  Leather. It's skin on skin. What do you do if it rains? ...I see. You get wet.

[bark hrt_thyra_23]
who = grv_advocate
how = talk
when = heart.thyra.love == 4 and heart.dish
script:
  You cooked! I'm calling the neighbours as witnesses.

[bark hrt_thyra_24]
who = grv_advocate
how = talk
when = heart.thyra.love == 4 and heart.burnt
script:
  It isn't burnt. It's been reduced to its essentials. Pass it here.

[bark hrt_thyra_25]
who = grv_advocate
how = talk
when = heart.thyra.love == 4 and fish_kinds >= 8
script:
  There's a fish in my in-tray. I've put it down as pending.

[bark hrt_thyra_26]
who = grv_advocate
how = talk
when = heart.thyra.love == 4 and heart.wanted >= 1
script:
  I've had your fine down again. The clerk hides when he sees me. I bring him a bun now.

[bark hrt_thyra_27]
who = grv_advocate
how = talk
when = heart.thyra.love == 4 and rep.marginals >= 10
script:
  I'm an advocate. You keep strange company. I'm going to stand here and hear nothing.

[bark hrt_thyra_28]
who = grv_advocate
how = talk
when = heart.thyra.love == 4 and rep.lodge >= 10
script:
  The Lodge want me to look at their contracts. Do you know they do them on PAPER?

[bark hrt_thyra_29]
who = grv_advocate
how = talk
when = heart.thyra.love == 4 and rep.graven >= 10
script:
  They speak well of you at the Anvils. I cross-examined one. He stuck to his story.

[bark hrt_thyra_30]
who = grv_advocate
how = talk
when = heart.thyra.love == 4 and party brakka
script:
  Ironvow wants to sue a mountain. I've told her we'd need to serve papers on it. She's gone out.

[bark hrt_thyra_31]
who = grv_advocate
how = talk
when = heart.thyra.love == 4 and party corwin
script:
  Your knight's a dreadful liar. I asked him if you'd been in danger. He looked at his BOOTS.

[bark hrt_thyra_32]
who = grv_advocate
how = talk
when = heart.thyra.love == 4 and aldric_dead
script:
  So the King's dead. He once wrote to me. About a drain. It was a very civil letter.

[bark hrt_thyra_33]
who = grv_advocate
how = talk
when = heart.thyra.love == 4 and plumes_lost and !crown_taken
script:
  You did what you could. That's my finding. I heard all the evidence, and I heard it at night.

[bark hrt_thyra_34]
who = grv_advocate
how = talk
when = heart.thyra.love == 4 and crown_taken
script:
  I've found nothing in the law against what you're about to do. I've looked. I was hoping.
  You're to come back. It's carved. You signed it. I'll come and GET you.

[bark hrt_thyra_35]
who = grv_advocate
how = talk
when = heart.thyra.love == 4 and q.mq09 >= 10
script:
  Snow, and past that nothing. I want you to argue with it. Don't give it an inch.

[bark hrt_thyra_36]
who = grv_advocate
how = near
when = heart.thyra >= 8 and heart.thyra.love != 5 and heart.thyra.love < 2
script:
  You! Hot or cold? Quick! Don't think!
  Ah, the door. Good day, door.

[bark hrt_thyra_37]
who = grv_advocate
how = near
when = heart.thyra.love >= 2 and heart.thyra.love <= 3
script:
  Objection! You're too far away.
  There's the other party.

[bark hrt_thyra_38]
who = grv_advocate
how = near
when = heart.thyra.love == 4
script:
  You're four minutes late. I missed you for three of them.
  The defence is HERE. Everybody else can go home.

[bark hrt_thyra_39]
who = grv_advocate
how = near
when = heart.thyra.love == 5
script:
  Good day. I've nothing to add.
