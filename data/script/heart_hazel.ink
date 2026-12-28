# Hazel, bowyer in Ilvanwy, two hundred and forty, which is about twenty-eight for a Sylvar.
# She has read what humans do, and does it, and says first that she is about to do it. She does
# not contract her words.


[script hrt_hazel_t1]
script:
  * Hazel has a bow in her lap. She is speaking to it quietly. She stops when she sees you looking.
  ilv_hazel: This one is called Patience. It has none. I have sold it three times, and it has come back three times.
  choice
    "What does it do?"
      ilv_hazel: It shoots before one is ready. The last man said it shot before he had arrived.
      heart hazel 2
    "Can I hold it?"
      * You hold it. The string gives you a sharp slap on the wrist.
      ilv_hazel: Oh, good. It likes you.
      heart hazel 2
    "You talk to them?"
      ilv_hazel: Do you not talk to your lantern?
      heart hazel 1


[script hrt_hazel_t2]
script:
  ilv_hazel: May I ask you something about humans? You shake hands. How long does it go on for?
  choice
    "About that long."
      * You show her. She keeps count.
      ilv_hazel: Three. I have been doing eleven. That explains a great deal.
      heart hazel 2
    "Until somebody lets go."
      ilv_hazel: I have never let go first. I thought it was rude.
      heart hazel 2
    "Depends who it is."
      ilv_hazel: That is no help at all. But thank you.
      heart hazel 1


[script hrt_hazel_t3]
script:
  * There are small wooden tags on everything. One of them is on the kettle. It says KETTLE. It is called Bernard, according to the back.
  choice
    "Who's Bernard?"
      ilv_hazel: He came with the kettle. I mean the name did. I wrote it down so that I would not have to ask him again.
      heart hazel 2
    "Do you name everything?"
      ilv_hazel: Only what I would miss.
      * You look round. There is a tag on the broom, on the door, and on a stool.
      heart hazel 2
    "Shouldn't it be the other way round?"
      ilv_hazel: Which way round?
      * She turns the tag over. Now the kettle is called KETTLE and the tag is called Bernard. She looks pleased.
      heart hazel 2


[script hrt_hazel_t4]
script:
  ilv_hazel: I went to the human market in Mosswater. A man said to me, "Lovely day." I looked at it carefully. It was only an ordinary day.
  choice
    "What did you tell him?"
      ilv_hazel: I told him so. He bought a turnip and left.
      heart hazel 1
    "He was only being friendly."
      ilv_hazel: With the weather?
      heart hazel 1
    "Perhaps he thought you were lovely."
      * She puts down her knife and considers it. It takes her some time.
      ilv_hazel: Then he should have looked at me and not at the sky. I shall go back and tell him.
      heart hazel 2


[script hrt_hazel_t5]
script:
  * Hazel takes a tag out of a drawer, reads it, and puts it back. A little later she takes it out again.
  choice
    "What's on that one?"
      ilv_hazel: A name. It is nothing. It is an old tag.
      * She puts it at the very back, and shuts the drawer with her knee.
      heart hazel 1
    "Is something the matter with it?"
      ilv_hazel: It is quite a good tag. The string is sound. No. I do not know what is the matter with it.
      heart hazel 2
    "I'll let you work."
      ilv_hazel: I am working. This is a part of it.


[script hrt_hazel_1]
script:
  ilv_hazel: You have come at a good time. I am about to ask a tree for a branch. You may stand beside me. Take your hat off.
  choice
    "I'm not wearing a hat."
      ilv_hazel: Then you have done that part already.
  * She lays her hand flat on the bark of an ash, and explains what she wants the wood for. She tells it who has ordered the bow, and that he is a decent man, but heavy on his feet. Then she waits.
  choice
    "What does it say?"
      ilv_hazel: It is an ash. They do not say much. One waits, and if nothing falls on one's head, that is a yes.
      heart hazel 2
    "Wait with her."
      * You wait. It is a long wait. Your nose itches, and you leave it.
      * She looks at you sideways.
      ilv_hazel: Most people have coughed by now.
      heart hazel 4
  * Something falls on your head. It is quite small.
  choice
    "Is that a no?"
      ilv_hazel: That was a beetle. Beetles have no vote.
      heart hazel 2
    "Ow."
      ilv_hazel: It means that it has noticed you. It took two years to notice me.
      heart hazel 2
  * She cuts the branch, ties a strip of green cloth over the place, and says thank you. Then she turns to you.
  ilv_hazel: I am going to say something. I enjoyed that more than when I do it alone. There. Humans say such things at once, I believe.
  choice
    "Some of us do. I enjoyed it too."
      ilv_hazel: Then I go to the moth garden in the evenings, after six. It is where I sit. That was an invitation.
      heart hazel 3
    "What do Sylvar do?"
      ilv_hazel: We mention it, some years later. After six I am in the moth garden. I would sooner not wait some years.
      heart hazel 3
  set hrt_hazel_moths


[script hrt_hazel_2]
script:
  heart hazel meet
  * The moth garden. The flowers are opening one by one. Hazel is on the ground with her back against the wall and her shoes placed exactly side by side.
  ilv_hazel: They smell of whatever one loved when one was small. What do you have?
  choice
    "Lamp oil."
      ilv_hazel: Lamp oil.
      * She says it again, more slowly.
      ilv_hazel: I have fresh shavings, and my grandmother's hands. She taught me. She smelled of beeswax and temper.
      heart hazel 4
    "Bread. Somebody singing badly."
      ilv_hazel: I should have liked to be there. I have fresh shavings, and my grandmother's hands. She did not sing. She shouted at wood.
      heart hazel 4
    "Nothing. I've got a cold."
      ilv_hazel: Then I will smell it for you. It is fresh shavings, and beeswax, and somebody's hands. That is only mine. I am sorry. It is all I can offer.
      heart hazel 3
  * A large pale moth lands on your knee, walks once round, and stays.
  ilv_hazel: Do not move. She will be there for an hour. They choose somebody.
  choice
    "An hour?"
      ilv_hazel: I have the evening free. I looked in my book. It is free until the autumn.
      heart hazel 2
    "What's she called?"
      ilv_hazel: I had not... What do you think?
      choice
        "Marta."
          * Hazel takes a very small tag out of her pocket, writes on it, and then does not know where to tie it. She puts it on your bootlace.
          heart hazel 3
        "She'd be the one to ask."
          * Hazel asks her. Then she listens with her head on one side.
          ilv_hazel: She would like to think about it.
          heart hazel 3
  * It is much more than an hour. Your leg goes to sleep. Neither of you brings it up.


[script hrt_hazel_3]
script:
  * The drawer is open. The tag is on the bench between you, and Hazel has not touched it.
  ilv_hazel: You remember what other people do not. I have heard that said about you. So I will ask. Please read it.
  * It is in her writing. It says: ROWENNA. YEW, FIFTY POUND. MADE FOR, and then a name, which has gone white.
  ilv_hazel: I name every bow, and I write down whom I made it for. I have the names of all of them, two hundred years of them, on strings. I do not have this one. I have the tag, and I have no bow in my head that goes with it.
  ilv_hazel: Yew at fifty pounds is a winter's work. I would not do that for a customer.
  choice
    "It was somebody you were fond of."
      ilv_hazel: Yes. I think that it must have been. I am sorry. I am trying to be sad about it, and I do not know where to put it.
      heart hazel 4
    "I don't know the name. I would tell you if I did."
      ilv_hazel: I know that you would.
      heart hazel 3
    "Perhaps the bow's still out there."
      * She looks up.
      ilv_hazel: With somebody who does not know why it fits their hand so well. ...Yes. That is possible. Wood is not as easy to rub out as we are.
      heart hazel 5
  if party elowen
    elowen: I have seen a yew bow at the North Watch. It hangs on a nail. Nobody there remembers whose it is, and nobody will take it down. They oil it on rest days.
    ilv_hazel: What is it called?
    elowen: They do not know. I will tell them.
    heart hazel 2
  * She hangs the tag up with the others, on the string where it should have been. She writes a new one, and puts it next to it. It says: ASKED {wren}. DID NOT PRETEND.
  choice
    "Why are you writing that down?"
      ilv_hazel: Because I would miss it.
      heart hazel 3


[script hrt_hazel_4]
script:
  ilv_hazel: Good evening. I am going to flirt with you now. Please tell me if I do it wrong.
  choice
    "All right."
    "You don't usually say so first."
      ilv_hazel: Then how does the other person know when it has begun?
  * She stands up straight, and puts her hands behind her back.
  ilv_hazel: Your eyebrows are the right distance apart.
  choice
    "Thank you?"
      ilv_hazel: It is the most difficult thing on a face. I have seen it go badly wrong.
      heart hazel 2
    "From what?"
      ilv_hazel: From one another. I had it checked.
      choice
        "Checked? By whom?"
          ilv_hazel: By Master Pell. He agreed. He did not know what it was about.
          heart hazel 3
  ilv_hazel: I had a second one. "You are like a well-seasoned stave." It means that you have been left out in all weathers and have not split. I was told that it needs explaining.
  choice
    "I like that one."
      * She lets go of her hands. She had been holding on rather tight.
      ilv_hazel: Do you? I will write it on something.
      heart hazel 4
    "Can I try?"
      ilv_hazel: Please. I would like to see it done.
      choice
        "Your ears move when you're pleased."
          * Her ears move.
          ilv_hazel: Oh. That was... You did not even stand up.
          heart hazel 5
        "You've been left out in all weathers too."
          ilv_hazel: Two hundred and forty years of them.
          * She thinks about it some more, and sits down.
          ilv_hazel: That was very well done. I felt that.
          heart hazel 5
  * She writes something on a tag, and will not show it to you. It is for the date.


[script hrt_hazel_ask]
script:
  ilv_hazel: Yes.
  choice
    "You don't want to think about it?"
      ilv_hazel: I have thought about it. I began in the moth garden. I was hoping that you would ask, because with us it is the custom that one plants a tree first, and you would have been forty.
  * She holds out her hand. You take it. She counts, under her breath. At three she stops counting, and does not let go.
  ilv_hazel: Is this still a handshake?
  choice
    "No."
      ilv_hazel: Good. I had wondered.
      heart hazel 2
    "Do you want it to be?"
      ilv_hazel: No, thank you.
      heart hazel 2
  heart hazel sweet
  heart hazel emote heart


[script hrt_hazel_just]
script:
  ilv_hazel: As friends.
  * She thinks. One can always see when Hazel is thinking. She holds quite still, so as not to spill it.
  ilv_hazel: With us there are eleven words for it. I will use the ninth. It is for somebody with whom one can wait for a tree. I have only used it once before.
  ilv_hazel: I am glad that you said it clearly. Nobody ever does. One finds out years later, from a cousin.
  heart hazel friends


[script hrt_hazel_d1]
script:
  heart hazel meet
  ilv_hazel: I have read about this. There is supposed to be food, and an activity. I have brought acorn-bread, and Patience.
  * She has hung a gourd on a branch at the far side of the garden. She gives you the bow.
  ilv_hazel: Think of nothing. Then it cannot get there before you.
  choice
    "Think of nothing."
      * Patience goes off. The arrow goes into the gourd, straight through it, and into the lamp behind.
      ilv_hazel: That is extraordinary! What did you think of?
      choice
        "Nothing."
          ilv_hazel: I have never managed that in my life.
          heart hazel 2
        "You."
          * Her ears go flat, and then come up again, one after the other.
          heart hazel 3
    "Tell the bow what you want."
      * You explain it to the bow. It has a gourd in front of it. It is quite a nice gourd. There is no hurry.
      * Patience waits. It waits until you let go. The arrow goes into the middle of the gourd.
      ilv_hazel: You ASKED it. I have shouted at that bow since the spring.
      heart hazel 4
  * You eat the acorn-bread. It is like eating a chair, but she has put honey on it.
  ilv_hazel: This is where I am to say something about myself, and then you are, and so on in turn. I will begin. I do not like acorn-bread.
  choice
    "Neither do I."
      * You look at each other. You both put it down.
      ilv_hazel: Then why does everybody make it?
      heart hazel 3
    "I'm afraid of geese."
      ilv_hazel: So one should be.
      heart hazel 2
  * The moths come out. A big one goes by, looks at your knee, and settles on hers instead. She does not move for an hour, and nor do you.
  time 90


[script hrt_hazel_d2]
script:
  heart hazel meet
  ilv_hazel: Tonight I have planned nothing. I was told that it is better. It has been very hard work.
  * You walk about the garden. She tells you which moth is which. It is warm, and somewhere on the great bridge Lir is singing the one about the river.
  ilv_hazel: You are looking at my sleeve.
  choice
    "I wasn't."
      ilv_hazel: You were not? I was hoping that you were.
    "I know what it means to ask. I wasn't going to."
      ilv_hazel: I know. That is why I can say it.
  * She undoes the button at her wrist. She folds the cuff back, once, and then once more. It is no farther than one would to wash a cup. She holds it out to you in the light of the lamp.
  * There is fine green writing round her wrist. It is very small. The newest line is at the end, and it is still bright. It says: SAT BY THE WALL. WAS NOT ALONE.
  choice
    "Read it out, slowly."
      * She listens to you with her eyes shut.
      ilv_hazel: It sounds different when you say it. It sounds as if it had happened.
      heart hazel 3
    "When did that come?"
      ilv_hazel: That first night, with the moth. I saw it in the morning. I had to sit down on Bernard.
      heart hazel 3
    "Say nothing, and hold her hand."
      * She counts to three. She has stopped saying it aloud.
      heart hazel 3
  * She does up the button again.
  ilv_hazel: I am going to kiss you. It will be short, because I do not know how long is usual.
  * It is short. She tells you that she would like to look into it further.
  heart hazel emote heart
  time 60


[script hrt_hazel_5]
script:
  ilv_hazel: Something has happened. I would like you to sit down. I have already sat down, twice.
  * There is a bow on the bench. It is yew, and very dark, and the grip is worn to the shape of a hand.
  ilv_hazel: It came down from the North Watch. A young warden brought it, because he had heard that I was asking. He said, "It is a shame to keep it on a nail."
  ilv_hazel: It is Rowenna. I knew it by the nock. I do a small thing there with the knife, and nobody else does. I strung it. {wren}, it is the best thing that I have ever made.
  choice
    "Do you remember who it was for?"
      ilv_hazel: No.
      * She puts her hand on the grip. It fits. It is only a little too big.
      ilv_hazel: But they stood like this. They pulled to the left. They were taller than I am, and they were kind to the string. I know all of that. It is in the wood.
      heart hazel 3
    "What will you do with it?"
      ilv_hazel: I thought that I would hang it up. Then I thought, she would hate that. Rowenna. She has been on a nail for long enough.
      heart hazel 3
  * She holds it out to you.
  ilv_hazel: I cannot draw it. It wants somebody with longer arms, who pulls to the left. I have watched you with Patience. You pull to the left.
  choice
    "I'll look after her."
      ilv_hazel: I know. I would not have asked anyone whom I did not...
      * She stops. It is the first time you have heard her leave a sentence unfinished.
      heart hazel 5
    "Are you sure? She's yours."
      ilv_hazel: I am a bowyer. They are never mine. That is the sad part of it, and also the good part.
      heart hazel 5
  give hrt_rowenna
  * That evening there is another line on her wrist. She tells you so at once. She does not tell you what it says until you ask.
  * It says: GAVE ROWENNA AWAY. WAS GLAD.


[script hrt_hazel_5f]
script:
  ilv_hazel: You are to sit there. I have made something, and I am going to explain it, and then you may laugh.
  * It is a small three-legged stool. There is a tag on it.
  ilv_hazel: It is for the moth garden. You always sit on the ground, and then your leg goes to sleep, and you are too polite to mention it. You have been too polite six times.
  choice
    "You noticed that?"
      ilv_hazel: Of course. I was being too polite to mention that I had noticed.
      heart hazel 4
    "What's it called?"
      ilv_hazel: Read it.
      heart hazel 4
  * The tag says: THE NINTH WORD.
  ilv_hazel: They sent me Rowenna, from the North Watch. The bow. I still do not know whom I made her for. But I know how they stood, and that they were kind to the string. I told you about it first. I noticed that also. I did not stop to think whom to tell.
  ilv_hazel: She pulls to the left. So do you. Take her with you. She has been on a nail for long enough.
  choice
    "I'll bring her back to visit."
      ilv_hazel: Bring yourself. She can come as well.
      heart hazel 4
    "Thank you, Hazel."
      ilv_hazel: You may laugh now, if you like. I allowed time for it.
      heart hazel 4
  give hrt_rowenna


[script hrt_hazel_propose]
script:
  * You give Hazel the shade. She takes it in both hands and reads your name. She reads the space next to it too, for just as long.
  ilv_hazel: This is a human custom. I have seen them from the road, in Mosswater. One can read them on the wall. I used to walk past more slowly.
  choice
    "Do you know what it's for?"
      ilv_hazel: Yes. I am enjoying it for a moment before I say anything.
  * She enjoys it for a moment. It is a Sylvar moment. Someone comes into the shop, looks at the two of you, and goes out again.
  choice
    "Hazel?"
      ilv_hazel: I live for a very long time. You ought to consider that. I have considered it. I went up to the top of the ninth oak and considered it there.
      choice
        "And?"
          ilv_hazel: And I came down again. One does not leave a flower alone because it is not a tree.
          heart hazel 3
    "Say nothing. Wait."
      * Nothing falls on your head.
      ilv_hazel: That was a yes. I thought that you would know.
      heart hazel 3
  * She writes her name with the smallest brush she has. It takes up very little room. HAZEL. Next to it she draws a leaf, and then she looks at it, and turns it into a moth.
  ilv_hazel: And I shall need a tag. For you. I did not put one on you before. It would have been forward.
  heart hazel promise
  heart hazel emote heart
  * It is on a green string. It says {wren}, and on the back it says: WOULD MISS.


[script hrt_hazel_asks]
script:
  * There is a very young tree in a pot in front of you. It has two leaves. Hazel is standing on the other side of it.
  ilv_hazel: This is the custom. One plants it, and when it is tall enough to give shade to two, one asks. It takes forty years.
  ilv_hazel: I planted it on the day after the moth. I have been measuring it. It has grown by the width of a thumb. {wren}, I do not think that I can wait for this tree.
  choice
    "What do you want to ask?"
      * She bends down behind the pot, and comes up with a paper shade. It says HAZEL. There is a space.
      ilv_hazel: I asked in Mosswater how it is done. The woman said, "You just ask, love." So I am just asking.
  choice
    "Yes."
      * Her ears go up as far as they go. She gives you the brush, and she holds the pot out of the way, very carefully, so that the tree can see.
      heart hazel promise
      heart hazel emote heart
      ilv_hazel: It will be good shade, in the end. We can say that it was a little late.
    "Can I think about it?"
      ilv_hazel: Naturally. I will tell it to go on growing.
      heart hazel cool 5
    "No, Hazel. I'm sorry."
      * She nods, and holds quite still for a while.
      ilv_hazel: Thank you for telling me now. I will plant it out. It is a good tree. It did nothing wrong.
      heart hazel cool 20


[script hrt_hazel_wed]
script:
  ilv_hazel: Today? Yes. I will shut the shop. I will write a tag for the door.
  * The tag says: CLOSED. HAPPY.
  heart hazel feast
  * They have hung lanterns over the well in the lower square. The Sylvar stand in a ring and say nothing at all. The humans who have come up from Mosswater whisper, and are given seats at the front, because they will not live as long.
  ilv_ysane: We have the custom that the oldest one present says whether it will hold. I am not the oldest. The oldest is asleep. I say that it will.
  run hrt_wed_words
  ilv_ysane: They have written their names, as humans do. I am told that one of them has drawn a moth.
  ilv_hazel: It was a leaf.
  trace kindle
  if won
    fx flash
    * The lamp lights. All the leaves round the square have writing on them, {wren} and HAZEL, over and over. When the wind blows, the names go up into the dark and come down again.
  else
    fx flash
    * There is a bang, and four hundred moths go up out of the trees. When they have settled again, on everybody, the lamp is lit. All the leaves round the square have writing on them, {wren} and HAZEL, over and over.
  ilv_hazel: I am going to cry now. It is not because anything is wrong. I thought that I should say so first.
  heart hazel wed
  * She kisses you. She has looked into it further. The Sylvar go on saying nothing, but a good deal louder.
  run hrt_wed_song
  * Sylvar dances are slow. This one takes three quarters of an hour, and in it everybody goes round the well once.
  heart hazel dance
  ilv_hazel: This is the quick part.
  choice
    "I can hardly keep up."
      ilv_hazel: You are doing very well. You have only trodden on Master Pell.
    "What comes next?"
      ilv_hazel: The slow part.
  heart hazel dance
  run hrt_wed_friends
  * When it is late she takes you by the wrist and turns back your cuff. She has the smallest brush with her. She writes on your arm in green ink, where hers is.
  ilv_hazel: It will wash off. I know that. I will do it again.
  * It says: WAS NOT ALONE.
  time 300
  heart hazel home


[script hrt_hazel_m1]
script:
  ilv_hazel: I am cross with you. I want you to know, because I do not think that it shows.
  choice
    "It doesn't. What did I do?"
      ilv_hazel: You threw away a stick.
  * You try to think of a stick.
  ilv_hazel: It was beside the door. It was not doing any harm. It had a TAG on.
  choice
    "What did the tag say?"
      ilv_hazel: "Ask again in spring."
      heart hazel 1
    "It was a stick, Hazel."
      ilv_hazel: Everything that I have ever made was a stick!
      heart hazel 1
    "I didn't throw it away. It's under the bench. The cat had it."
      * She goes and looks. There is a silence, and then her voice comes from under the bench.
      ilv_hazel: I beg your pardon. I beg the cat's pardon. I am not cross any more. I was for nearly a day. Was it bad for you?
      heart hazel 3
  * She makes tea. She makes it very loudly, for a Sylvar. That is the end of it.


[script hrt_hazel_m2]
script:
  * There are tags on your things. You find them one after the other, on the road. The one on your spoon says LEFT-HANDED. DO NOT SCOLD. The one on your boot says STEP HIGHER ON THE NINTH STAIR.
  ilv_hazel: I had some string over.
  choice
    "What does the one on the hat say?"
      ilv_hazel: It says, "Come home in this."
      heart hazel 3
    "You named my socks."
      ilv_hazel: They are very different from one another. I was surprised that nobody had done it.
      heart hazel 3


[script hrt_hazel_m3]
script:
  * It is dark. Hazel is sitting up. She has turned back her sleeve, and she is reading her own arm by the light of the lamp, moving her lips.
  ilv_hazel: It is all there. I was only looking.
  choice
    "What are you afraid of?"
      ilv_hazel: That one morning I will read "married {wren}", and think, "How nice for her."
  * You sit down beside her. The moth and the two names are on the wall. The lamp wants trimming.
  choice
    "Then I'll tell you again. From the beginning."
      ilv_hazel: All of it?
      choice
        "The kettle. The beetle. All of it."
          * She puts her head on your shoulder.
          ilv_hazel: Begin with the beetle.
          heart hazel 5
    "You didn't know Rowenna, and your hands did."
      * She looks at her hands. She puts one of them on yours, and shuts her eyes.
      ilv_hazel: Yes. They would know you. That is a good point. I will write that on something.
      heart hazel 5


[script hrt_hazel_want]
script:
  if !hrt_hazel_want
    ilv_hazel: I need a feather for a fletching. A heron's, if you should meet one. Ours have gone from the lower pools. It is for a child's first bow. It ought to be a good one.
    choice
      "I'll look out for one."
        ilv_hazel: One that it has finished with. Please do not argue with the heron.
        set hrt_hazel_want
      "Would a crow's do?"
        ilv_hazel: It would do. It would shoot very well, and be sarcastic. Yes. She may like that.
        set hrt_hazel_want 2
  else
    * You give Hazel the feather. She holds it up, and blows on the edge of it, and watches how it closes again.
    take heron_feather
    ilv_hazel: That is perfect. She will miss everything with it for a year, and it will be the bow's fault, and then one day she will not miss.
    choice
      "What's the bow called?"
        ilv_hazel: I leave that to her. It is generally "Bow".
      "Did you have one?"
        ilv_hazel: I did. It was called Bow.
    heart hazel 6
    set hrt_hazel_want 2


[script hrt_hazel_eve]
script:
  if rand < 34
    * You stay in. She carves, and you mend a sleeve, and nobody says anything for three hours. She tells you afterwards that it was one of the best conversations she has had this century.
  elif rand < 50
    * You stay in. She has found out about jokes, and has learned one. It is about a horse. She explains the horse first.
  else
    * You stay in. She smokes chestnuts on the shovel, and tags the good ones. You eat Gerald, Maude, and Little Maude.
  * The lamp puts both your names on the wall, and the moth. A real one sits down next to it.
  heart hazel sleep
  fx dark
  fx light
  * In the morning there is tea. Bernard has made it.
  heal


[script hrt_hazel_part]
script:
  * Hazel puts down her knife and folds her hands in her lap.
  ilv_hazel: You have your walking-away face on. I have seen it before, but it was always for other people.
  choice
    "I think it's over, Hazel."
      * She holds quite still.
      ilv_hazel: Yes. I see. I had thought that we should have longer. One always does, and I ought to know better than most.
      choice
        "I'm sorry."
          ilv_hazel: It is on my arm. I am not sorry. It was a good line to have.
        "Will you be all right?"
          ilv_hazel: In thirty years, I expect. It is not very long.
      if heart.hazel.love == 4
        * She takes down the shade. She will not cut it. She folds it along the middle, wets the fold, and pulls it gently apart. She gives you the half with the moth.
      heart hazel part
      ilv_hazel: Rowenna is yours. Do not hang her on a nail.
    "No. I was only thinking."
      ilv_hazel: Then please do it with another face.

## the street


[bark hrt_hazel_1]
who = ilv_hazel
how = talk
when = heart.hazel >= 8 and heart.hazel.love != 5
script:
  Good day. That was a greeting. I do not know yet if it is a good one.
  You may touch the ones on the left. The ones on the right bite.
  I have been awake since dawn, thinking about glue.
  Bernard is hot, if you would like tea.

[bark hrt_hazel_2]
who = ilv_hazel
how = talk
when = heart.hazel >= 8 and heart.hazel.love != 5 and rain
script:
  The wood swells when it rains. They all hum a little. Can you hear it?

[bark hrt_hazel_3]
who = ilv_hazel
how = talk
when = heart.hazel >= 8 and heart.hazel.love != 5 and hour >= 18
script:
  They are just opening. Sit down slowly.

[bark hrt_hazel_4]
who = ilv_hazel
how = talk
when = heart.hazel >= 34 and heart.hazel.love != 5
script:
  I had hoped that it was you. I had hoped it at noon, too, but that was a customer.
  I put your name on the good cup. It is only so that nobody else takes it.
  I practised a joke for you. Tell me when you are ready. It has a horse in it.
  You walk like someone who is counting stairs. I should know it anywhere.

[bark hrt_hazel_5]
who = ilv_hazel
how = talk
when = heart.hazel >= 34 and heart.hazel.love != 5 and hurt
script:
  You are hurt. Sit. I have moss, and I have thread. I sew leather, mostly. It will be neat.

[bark hrt_hazel_6]
who = ilv_hazel
how = talk
when = heart.hazel >= 34 and heart.hazel.love != 5 and heart.wanted >= 1
script:
  A guard asked whether I had seen you. I said yes, often, and with pleasure. Was that wrong?

[bark hrt_hazel_7]
who = ilv_hazel
how = talk
when = heart.hazel >= 34 and heart.hazel.love != 5 and heart.dish
script:
  That smells of a kitchen with somebody in it.

[bark hrt_hazel_8]
who = ilv_hazel
how = talk
when = heart.hazel >= 34 and heart.hazel.love != 5 and fish_kinds >= 5
script:
  You wait beside water until something happens. You would have made a good Sylvar.

[bark hrt_hazel_9]
who = ilv_hazel
how = talk
when = heart.hazel >= 34 and heart.hazel.love != 5 and party elowen
script:
  Ashbough! Your friend has the right eyebrows. I said so before you did.

[bark hrt_hazel_10]
who = ilv_hazel
how = talk
when = heart.hazel.love >= 2 and heart.hazel.love <= 3
script:
  I am pleased to see you. It is quite a strong feeling. It is about here.
  I have been to Master Pell again. He says that your ears are good also.
  I counted how long you were gone. I will not tell you. It is a silly number.
  I was going to be mysterious today. I have forgotten how it starts.
  There is a new line this morning. It is about you. It is only small.

[bark hrt_hazel_11]
who = ilv_hazel
how = talk
when = heart.hazel.love == 3
script:
  I have told the ash. Nothing fell on me.

[bark hrt_hazel_12]
who = ilv_hazel
how = talk
when = heart.hazel.love == 4
script:
  I have made a small bow for the cat. She has not asked for it.
  The kettle and I were speaking of you. He agreed with me on every point.
  I learned a new human word. It is "cosy". I have been waiting for you, to use it.
  You are home. I heard the third plank. Then I heard my own ears.
  I made too much supper. I made it for two. I am still so pleased about that.
  I have hung your coat beside mine. They look as if they were talking.
  I sold Patience! ...It has come back. He says that it shot his hat.
  I told a customer about you. He had only come for string. He knows a great deal now.
  You have a grey hair. I have named it. Do not pull him out.
  I should like to hold your hand. For more than three.
  I moved the bench a little, so that I can see the bridge that you come home by.
  I looked up "darling" in a human book. It did not say when one may begin. So. Darling.
  I walked past our own window tonight, only to read it.

[bark hrt_hazel_13]
who = ilv_hazel
how = talk
when = heart.hazel.love == 4 and hour < 10
script:
  Good morning. You talked in your sleep. You were very polite to a goose.
  It is early. The bread is not acorn. I have given that up.

[bark hrt_hazel_14]
who = ilv_hazel
how = talk
when = heart.hazel.love == 4 and hour >= 18
script:
  Sit with me. Tell me the day in the order in which it happened.
  The lamp is trimmed. I did it the way that you showed me. I only burned the one finger.

[bark hrt_hazel_15]
who = ilv_hazel
how = talk
when = heart.hazel.love == 4 and night
script:
  I was awake. I cannot sleep until I have heard the third plank.

[bark hrt_hazel_16]
who = ilv_hazel
how = talk
when = heart.hazel.love == 4 and rain
script:
  You are wet to the ears. Yours do not even move. It must be so hard to tell.
  It is raining on nine oaks at once. I wanted you to hear it before you took off your boots.

[bark hrt_hazel_17]
who = ilv_hazel
how = talk
when = heart.hazel.love == 4 and snowing
script:
  It snowed on the bridge. There were only your footprints on it. I walked beside them.

[bark hrt_hazel_18]
who = ilv_hazel
how = talk
when = heart.hazel.love == 4 and foggy
script:
  I hung a lantern at every turn, so that you would only have to follow them. There are thirty.

[bark hrt_hazel_19]
who = ilv_hazel
how = talk
when = heart.hazel.love == 4 and hurt
script:
  Hold still. I have done this on a stag. You are complaining more than he did.
  I am quite calm. My ears are not. Please ignore them.

[bark hrt_hazel_20]
who = ilv_hazel
how = talk
when = heart.hazel.love == 4 and heart.sword
script:
  You carry a sword now. It has no name. I am trying not to say anything about it.

[bark hrt_hazel_21]
who = ilv_hazel
how = talk
when = heart.hazel.love == 4 and heart.coat
script:
  I have mended the elbow of your coat. I used green thread, so that it can be found again.

[bark hrt_hazel_22]
who = ilv_hazel
how = talk
when = heart.hazel.love == 4 and heart.light
script:
  I cut that strap for you. Turn. It sits as it should. So do you.

[bark hrt_hazel_23]
who = ilv_hazel
how = talk
when = heart.hazel.love == 4 and heart.dish
script:
  You have cooked. May I put a tag on it before we eat it? It will not take long.

[bark hrt_hazel_24]
who = ilv_hazel
how = talk
when = heart.hazel.love == 4 and heart.burnt
script:
  It is charcoal. I can draw with it. Thank you.

[bark hrt_hazel_25]
who = ilv_hazel
how = talk
when = heart.hazel.love == 4 and fish_kinds >= 8
script:
  Another fish. I said a few words to him. He had very little to say for himself.

[bark hrt_hazel_26]
who = ilv_hazel
how = talk
when = heart.hazel.love == 4 and heart.wanted >= 1
script:
  There is a price on you. I think that it is much too low. I have written to them.

[bark hrt_hazel_27]
who = ilv_hazel
how = talk
when = heart.hazel.love == 4 and rep.marginals >= 10
script:
  Your friends came in by the window. I have put a tag on it. It says DOOR IS ALSO POSSIBLE.

[bark hrt_hazel_28]
who = ilv_hazel
how = talk
when = heart.hazel.love == 4 and rep.wardens >= 10
script:
  The wardens nod to me in the street now. It is because of you. I nod back, eleven times.

[bark hrt_hazel_29]
who = ilv_hazel
how = talk
when = heart.hazel.love == 4 and rep.lodge >= 10
script:
  Somebody at the Lodge called you a legend. I told him that you cannot fold a blanket.

[bark hrt_hazel_30]
who = ilv_hazel
how = talk
when = heart.hazel.love == 4 and party brakka
script:
  Your Dvarrin friend asked where I got the idea of the tags. I said that it was old. It is not.

[bark hrt_hazel_31]
who = ilv_hazel
how = talk
when = heart.hazel.love == 4 and party corwin
script:
  Ser Corwin mended our fence. We did not have a fence. We have a mended one now.

[bark hrt_hazel_32]
who = ilv_hazel
how = talk
when = heart.hazel.love == 4 and aldric_dead
script:
  Your king has died. I met his grandfather. He was a small boy, and he fell in the well.

[bark hrt_hazel_33]
who = ilv_hazel
how = talk
when = heart.hazel.love == 4 and plumes_lost and !crown_taken
script:
  You did not sleep. Nor did I. We might at least have not slept in the same room.

[bark hrt_hazel_34]
who = ilv_hazel
how = talk
when = heart.hazel.love == 4 and crown_taken
script:
  I have written it all along my arm, from the beginning. If it goes, it will take a while.
  Go, and come back. I am saying it plainly, so that there can be no mistake.

[bark hrt_hazel_35]
who = ilv_hazel
how = talk
when = heart.hazel.love == 4 and q.mq09 >= 10
script:
  There are no trees where you are going. Take this twig. It has agreed to it.

[bark hrt_hazel_36]
who = ilv_hazel
how = near
when = heart.hazel >= 8 and heart.hazel.love != 5 and heart.hazel.love < 2
script:
  Good day! Three shakes. I remembered.
  Bernard! Look who it is.

[bark hrt_hazel_37]
who = ilv_hazel
how = near
when = heart.hazel.love >= 2 and heart.hazel.love <= 3
script:
  I am waving. Is this waving?
  There you are. It is a lovely day. I looked.

[bark hrt_hazel_38]
who = ilv_hazel
how = near
when = heart.hazel.love == 4
script:
  That is the third plank. Good.
  Oh. My ears have seen you.

[bark hrt_hazel_39]
who = ilv_hazel
how = near
when = heart.hazel.love == 5
script:
  Good day. I hope that you are well. I mean it.
