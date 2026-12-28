# Kessh, water-finder in Tamar, a Serrak of thirty-one. He says what he has to say and then he
# stops. He leaves things where one will find them.


[script hrt_kessh_t1]
script:
  * Kessh is sitting by the pool with his eyes shut.
  tmr_serrak: You walk loudly. Left boot.
  choice
    "Sorry."
      tmr_serrak: No. It is useful. I knew it was you.
      heart kessh 2
    "What are you doing?"
      tmr_serrak: Listening.
      * You wait for the rest of it. There is no rest.
      heart kessh 1
    "I didn't know you knew me."
      tmr_serrak: You talk to the dog.
      heart kessh 2


[script hrt_kessh_t2]
script:
  * There is a flat warm stone next to Kessh's flat warm stone. He looks at it, and then at you.
  choice
    "Is that for me?"
      tmr_serrak: It is a stone.
      * You sit down on it. He nods.
      heart kessh 3
    "Sit down."
      * He nods. That seems to have been the whole conversation.
      heart kessh 3
    "I can't stay."
      tmr_serrak: It will be here.


[script hrt_kessh_t3]
script:
  tmr_serrak: How many words do you say. In a day.
  choice
    "I've never counted."
      tmr_serrak: Many.
      heart kessh 1
    "How many do you?"
      * He thinks.
      tmr_serrak: That was four. Before you, two.
      heart kessh 2
    "As many as I need."
      tmr_serrak: Then you need many.
      * His throat moves. A little later you understand that he was laughing.
      heart kessh 2


[script hrt_kessh_t4]
script:
  * There is a date on your bag. You did not put it there. A little farther off Kessh is looking at the water.
  choice
    "Did you put this here?"
      tmr_serrak: It fell.
      * There is no tree.
      heart kessh 3
    "Eat it."
      * It is a very good date. Kessh goes on looking at the water, but the end of his tail is going to and fro.
      heart kessh 3
    "Put it on his stone."
      * He looks at it for some time. He eats it. The next day there are two on your bag.
      heart kessh 3


[script hrt_kessh_t5]
script:
  * The boys at the well are doing a walk. It is Kessh's walk, with the elbows. One of them flicks out his tongue.
  choice
    "Oi!"
      * They run. Kessh has not turned his head.
      tmr_serrak: The small one is good. He has seen the left foot.
      heart kessh 2
    "Doesn't it bother you?"
      tmr_serrak: They are eight.
      * After a while he says something else, which is rare.
      tmr_serrak: The clerk does it also. He is forty.
      heart kessh 2
    "Nothing."
      tmr_serrak: You saw. You did not laugh. Good.
      heart kessh 1


[script hrt_kessh_1]
script:
  tmr_serrak: Come. I will show you.
  * He gets up and walks. He goes across the yard, through the palms and out over the gravel, and he does not look to see if you are behind him. Then he stops.
  tmr_serrak: Here.
  choice
    "What's here?"
      tmr_serrak: Take the boots off.
      heart kessh 1
    "Take the boots off."
      * He sees that, and his eyes get a little narrower. It is a good sign, you think.
      heart kessh 3
  * The gravel is hot. In one place, about as big as a plate, it is not.
  tmr_serrak: Water. As deep as nine men. It goes that way.
  choice
    "How did you find it?"
      tmr_serrak: I had a bad day. I walked until my feet were better.
      heart kessh 2
    "Have you told the Warden?"
      tmr_serrak: She did not ask.
      choice
        "You could tell her anyway."
          tmr_serrak: I did. Four years ago. The clerk wrote, "Lizard says water." Then he wrote, "No action."
          heart kessh 3
  * You stand there, one foot each on the cool place. There is not room for more.
  tmr_serrak: At night I am on the boards, over the pool. It is better there. Nobody buys anything.
  choice
    "Is that an invitation?"
      tmr_serrak: It is where I am.
      heart kessh 3
    "I'll come."
      tmr_serrak: Yes.
      heart kessh 3
  set hrt_kessh_boards


[script hrt_kessh_2]
script:
  heart kessh meet
  * The boards go out into the middle of the pool. Kessh is lying flat on them with one ear on the wood. He moves over by the width of one person.
  choice
    "Lie down."
      heart kessh 2
    "What do you hear?"
      tmr_serrak: You. Asking.
  * You lie down with your ear on the wood. At first it is only the pool. Then, a long way below, there is something that goes and goes and does not stop.
  tmr_serrak: It comes from the mountains. It is old. It rained on somebody, and he complained. He is dead now. The rain is here.
  choice
    "That's a lot of words, Kessh."
      * He counts them.
      tmr_serrak: I had some left.
      heart kessh 4
    "Say nothing."
      * It is a long time before either of you moves. You have the print of the boards on your cheek. So has he, only he had it already.
      heart kessh 5
    "How long do you stay out here?"
      tmr_serrak: Until it is cold. Then I cannot move, and I stay longer.
      heart kessh 2
  * It does get cold. The desert lets go of its heat all at once. Kessh is talking slower, and then he is not talking.
  tmr_serrak: You are warm.
  choice
    "Move closer."
      * You move closer, and put half of your coat over him. He makes a noise in his chest like a cat being polite.
      tmr_serrak: That is not the only reason.
      heart kessh 4
    "Give him the coat."
      * He looks at the coat. He holds out one side of it, so that you will come in under it too.
      tmr_serrak: It does not work without you in it.
      heart kessh 4


[script hrt_kessh_3]
script:
  * Kessh has drawn something in the sand with one claw. It is a long thin line, with small marks on both sides of it. He is looking at it, and he does not rub it out when you come.
  tmr_serrak: That is how we write. Each one gets a dune. The wind reads it. Then it writes the next.
  choice
    "What does this one say?"
      tmr_serrak: It is mine.
      choice
        "What does it say?"
          tmr_serrak: It stops.
  tmr_serrak: I left the dunes. I was twenty. I said, there is water under Tamar, and they will need someone who can hear it. Hesht said, "Then go. But the wind will not follow you there." So nobody writes me now.
  tmr_serrak: I go up on the ridge sometimes. I look for my dune. It is there. It has not moved for eleven years.
  choice
    "Let me write it."
      tmr_serrak: With what?
      choice
        "Ink. In my journal. It's what we do."
          * He turns his head all the way round, to look at you with both eyes.
          tmr_serrak: Ink does not blow away.
          choice
            "That's the idea."
              heart kessh 6
              set hrt_kessh_book
        "With my boot. The left one."
          * His throat moves. It goes on moving for a good while.
          heart kessh 5
    "Do you want to go back?"
      tmr_serrak: No. I want to be able to.
      heart kessh 4
    "It says you left. That's true, isn't it?"
      tmr_serrak: It is true. It is short.
      heart kessh 2
  * The wind comes over the wall. He watches it go across the line in the sand. It does not take much of it.


[script hrt_kessh_4]
script:
  * You have been finding things. There was the date, and then a blue pebble, and a shed skin of something, very clean. Today there is a stick in your hood.
  choice
    "Kessh, what's the stick for?"
      tmr_serrak: It is a good stick.
      heart kessh 1
    "Are you leaving me things?"
      tmr_serrak: Yes.
      heart kessh 2
  tmr_washer: That's courting, that is! I've had the washing next to him for three years. They leave you things. He left a stick for nobody but YOU.
  * Kessh has gone a paler green. It begins at the neck.
  tmr_serrak: The woman talks.
  choice
    "Is she right?"
      * He takes such a long time that Mahsa hangs up a whole sheet.
      tmr_serrak: First food. Then a stone from the home water. Then the skin, because it was mine. Then a stick.
      choice
        "What does the stick mean?"
          tmr_serrak: Build something.
          heart kessh 5
        "The skin was YOURS?"
          tmr_serrak: It was the best one. From the spring.
          heart kessh 4
    "It's a very good stick."
      * He breathes out. You had not noticed that he had stopped.
      tmr_serrak: I looked at many.
      heart kessh 5
  tmr_serrak: With us, one gives back a thing. Or one does not. Then it is clear, and nobody has to say it.
  choice
    "Put the lantern's spare wick in his hand."
      * He closes his fingers over it. He sits there, holding it in his fist, and looks straight ahead. He has turned green again, and rather more so.
      heart kessh 4
    "I'd have to look for something as good as the stick."
      tmr_serrak: There is time.
      heart kessh 3


[script hrt_kessh_ask]
script:
  tmr_serrak: Yes.
  * You wait, but you ought to know better by now.
  choice
    "Just yes?"
      tmr_serrak: It was the right word. I looked for a longer one. They all said the same.
      heart kessh 2
    "Good."
      tmr_serrak: Good.
      * The two of you sit there. It is one of the shortest talks you have ever had, and you feel out of breath.
      heart kessh 2
  heart kessh sweet
  heart kessh emote heart
  tmr_washer: HA! I KNEW it! That's two gold from the ostler!


[script hrt_kessh_just]
script:
  tmr_serrak: Friends.
  * He looks at the water. He nods to it, and then to you.
  tmr_serrak: That is a good dune also. Then the stick is for a fire. We will burn it when it is cold. It will still have been a good stick.
  heart kessh friends


[script hrt_kessh_d1]
script:
  heart kessh meet
  tmr_serrak: I have thought where to take you. All the places are here.
  * He has put things out on the boards. There are dates, a lamp, and a jug, and there are two bowls. One of them is new.
  tmr_serrak: The first cup is for thirst. The second is because it is good. The innkeeper says that. She sells wine. It is truer of water.
  choice
    "Drink the first cup."
      * It is cold, and tastes of iron. You had not known that you were thirsty.
    "Which water is it?"
      tmr_serrak: The one under your foot. That day. I dug. It took nine nights.
      heart kessh 3
  tmr_serrak: Now the second. Slowly.
  * The second cup tastes of something else. You have to shut your eyes for it. It is snow, and pine, and a long time in the dark.
  choice
    "Pine trees?"
      * He sits up. He has never sat up so fast.
      tmr_serrak: You HEAR it. Yes! Pines. Then chalk. Then a town that is not there now. They had goats.
      heart kessh 5
    "It's just water, Kessh."
      tmr_serrak: Yes. That is what I like about it.
      heart kessh 2
    "It tastes old."
      tmr_serrak: It is. It has been on its way since before the wall was built. And then you were here.
      heart kessh 4
  * The moon comes up out of the palms and lies down flat on the pool. He puts his hand on the boards, next to yours. It is not on yours. It is just next to it.
  choice
    "Move my hand."
      * It is dry, and cool, and there is a small claw on every finger. He holds them out of the way.
      heart kessh 3
    "It's a nice evening."
      tmr_serrak: It is four words. I would have said two.
      heart kessh 1
  time 120


[script hrt_kessh_d2]
script:
  heart kessh meet
  tmr_serrak: Tonight you find it. I will walk behind.
  * He ties a cloth over your eyes. His hands are very careful of your ears, as he has none himself.
  tmr_serrak: Do not look for it. Walk until your feet are better.
  choice
    "Go left."
      * It is gravel, and then sand, and then something that says "Oi!" and is the ostler.
      tmr_serrak: That is Yasmin. Go on.
    "Go right."
      * It is gravel, and then a wall. You feel your way along. He does not say anything about the wall.
    "Stand still for a bit."
      * You stand still. There is a dog. There is somebody's supper. Then you find that you have turned round, all by yourself.
      heart kessh 2
  * You walk for a long time. The wind is warm and then it is not. You can feel him behind you, but you can't hear him, because nobody can.
  * And then your feet are better. It is like putting them down in shade.
  choice
    "Here?"
      * He does not answer. He kneels, and there is a sound of digging. He takes your hand and puts it in the hole, up to the elbow. At the bottom your fingers are wet.
      heart kessh 3
  * You pull off the cloth. You are in the middle of nowhere, beside a hole, at night. Kessh is looking at you with both eyes.
  tmr_serrak: I was seven years learning that.
  choice
    "I had a good teacher."
      tmr_serrak: I said nothing.
      choice
        "Exactly."
    "I just walked."
      tmr_serrak: Yes. That is how.
  * He puts his forehead against yours. It is how they do it. It is cool, and it goes on for as long as a kiss, and then he seems to remember who you are, and gives you one of those as well. It is short. It has been thought about.
  heart kessh emote heart
  tmr_serrak: I will mark the place. On the ridge they put the name of who found it.
  time 90


[script hrt_kessh_5]
script:
  * There is a Serrak on the wall whom you do not know. She is very old, and wrapped up to the eyes. Kessh is standing in front of her like a boy who has broken something.
  "Old Serrak": This is the one?
  tmr_serrak: Yes.
  * She walks round you. She looks at your left boot. She has a small bag with her, and she empties it out on the ground. It is red sand.
  "Old Serrak": I read the ridges. I am the last one on that side. There is a dune that did not move for eleven years. I passed it every day. It annoyed me.
  "Old Serrak": In this moon it moved.
  choice
    "What did it say?"
      "Old Serrak": It is not my business to say it. It is his.
  * Kessh has gone down on his knees in front of the sand. He holds his hand over it, and does not touch it.
  tmr_serrak: "He found water. He was heard." There is a mark next to it. I do not know that mark.
  "Old Serrak": No more do I. It is no letter. It looks as if somebody had put down a foot. The left one.
  choice
    "That's... How would the wind know that?"
      "Old Serrak": The wind goes everywhere. What did you think it did all day?
      heart kessh 3
    "Take his hand."
      * He holds on so hard that he forgets about his claws. You do not mention it.
      heart kessh 4
  * When she has gone he puts the sand back in the bag, grain by grain. It takes until morning. You hold the lamp.
  tmr_serrak: I said that nobody writes me. I was wrong. I am not wrong often. It was about water I was not wrong.
  if hrt_kessh_book
    choice
      "I've got you in here, too. In ink."
        * You show him the page. He cannot read it. He puts one claw on his name, and goes along it from one end to the other, and back.
        heart kessh 4
      "Two of us, then. Me and the wind."
        tmr_serrak: You are louder.
        heart kessh 4
  else
    choice
      "I'd have written you down if the wind hadn't."
        tmr_serrak: I know. I thought it, on the ridge. Then it moved.
        heart kessh 4
      "You can go back now."
        tmr_serrak: Yes. So now I do not need to.
        heart kessh 4


[script hrt_kessh_5f]
script:
  * There is a line of flat stones along the pool now. There used to be two. Mahsa is sitting on one of them, with her feet in the water, telling Kessh about her sister. He is listening. It is not clear that he has a choice.
  tmr_serrak: They come in the evening. The ostler. The boy who does the walk. I do not know why. I say nothing.
  choice
    "That's why."
      heart kessh 3
    "Do you mind it?"
      tmr_serrak: I thought that I would. The boy asked how the left foot goes. I showed him.
      heart kessh 3
  tmr_serrak: You sat down first. On the stone. Then they saw that one can.
  * He gives you a small bag. There is red sand in it.
  tmr_serrak: The old one brought this, who reads the ridges. My dune has moved. It says, "He was heard." Next to it is a mark like a boot. I want you to have some of that. You will lose it. It is sand. That does not matter.
  choice
    "I won't lose it."
      tmr_serrak: You lose your hat.
      heart kessh 4
    "What did the clerk say?"
      tmr_serrak: He has crossed out "No action".
      heart kessh 4
  give sand_glass
  * You sit down on your stone. It is still the warmest one.


[script hrt_kessh_propose]
script:
  * You put the shade on the boards in front of him. Kessh looks at it from the left, and from the right.
  tmr_serrak: You give back a thing.
  choice
    "Yes. It took me a while to find one."
      tmr_serrak: It is as good as the stick.
      * You can see that he means it.
      heart kessh 2
    "Do you know what it is?"
      tmr_serrak: No. It is light. It is made to stand near a fire. There is a word on it, and beside the word nobody.
      heart kessh 2
  choice
    "You write your name there. Then we light it, and everyone can read us."
      tmr_serrak: Everyone?
      choice
        "Anyone who walks by."
          * He looks up at the ridge. It is quite dark there. The wind is blowing.
          tmr_serrak: Not only the wind, then.
  tmr_serrak: I do not write.
  * You give him the pen all the same. He puts it down. He dips one claw in the ink and draws a line with small marks on both sides. It is long, and it goes right round the shade and comes back to your name from behind. It does not stop.
  tmr_serrak: That is my dune. I have made it go on.
  choice
    "Is that a yes?"
      tmr_serrak: It is a long yes. I had many words left.
  heart kessh promise
  heart kessh emote heart


[script hrt_kessh_asks]
script:
  * There is a stick on your bag. You know that stick.
  * There is another one beside it, and another. They go off between the palms, laid end to end. You follow them. It is a long way. At the end of it is a hut.
  * It has four walls and a roof of palm leaves. It leans a bit. There are two flat stones in front of the door. Kessh is standing next to it, and has gone very pale.
  tmr_serrak: Build something. I said it. So I built it.
  choice
    "You built a HOUSE?"
      tmr_serrak: It is small. There is water under it. I walked until my feet were better.
    "Go in."
      * Inside there is a shelf, and on the shelf there is a lamp. It has a paper shade on it, with a long line of small marks, and then a space.
  tmr_serrak: Mahsa told me about the paper. She told me for two days. I have done my side. Now I say nothing, and you say it.
  choice
    "Yes."
      * He sits down on the wrong stone. He has to get up and sit on the other one.
      heart kessh promise
      heart kessh emote heart
      tmr_serrak: Good. It rained in the night. It came in. I will do that part again.
    "Kessh, I'm not ready."
      tmr_serrak: The house is not either.
      heart kessh cool 5
    "No. I'm sorry."
      * He nods. He looks at the roof.
      tmr_serrak: It will keep the goats dry. They will not know what it was.
      heart kessh cool 20


[script hrt_kessh_wed]
script:
  tmr_serrak: Now. Yes. The Warden must be told. She will want a form.
  * The Warden does want a form. She has filled it in already. Under "Purpose" it says: ABOUT TIME.
  heart kessh feast
  * All of Tamar is round the pool. On the ridge, where the sun is going down, there are eleven Serrak in a row, wrapped to the eyes. They do not come any nearer. But they have come.
  tmr_priest: The Dominion has a text for this. It is long. The groom has asked me for the short one. It is, "Do you?" and "Do you?"
  tmr_serrak: Yes.
  choice
    "Yes."
      tmr_priest: That was it. I have never been so quick. Somebody say something, I beg you, or we shall be done before the lamb.
  run hrt_wed_words
  trace kindle
  if won
    fx flash
    * The lamp lights, on the end of the boards. Your name lies on the water in letters as long as a boat. His goes all the way round the pool, and comes back to it from the other side.
  else
    fx flash
    * There is a bang, and all the frogs stop. Then the lamp burns. Your name lies on the water in letters as long as a boat. His goes all the way round the pool, and comes back to it from the other side.
  * One of the eleven on the ridge lifts an arm. Then they all do.
  tmr_serrak: That is Hesht. The third. ...He has bad knees. He walked.
  heart kessh wed
  * He puts his forehead against yours. Then he kisses you, in front of forty mules and the Customs. The boy who does the walk cheers the loudest.
  run hrt_wed_song
  * There are drums. Serrak do not dance. Kessh has told everybody so.
  heart kessh dance
  tmr_serrak: I am not dancing. I am walking near you. It goes round.
  choice
    "You're very good at walking near me."
      tmr_serrak: I have practised. All year.
    "Your tail's dancing."
      * He looks at it. It is.
      tmr_serrak: That is its business.
  heart kessh dance
  run hrt_wed_friends
  * Late at night there is only the lamp left, and the two of you lying on the boards. Far below, something goes and goes and does not stop.
  tmr_serrak: It sounds different. ...No. It is the same. I am listening from closer.
  time 300
  heart kessh home


[script hrt_kessh_m1]
script:
  * Kessh has not said a word since yesterday. That is usual. But he is doing it AT you.
  choice
    "What's the matter?"
      tmr_serrak: Nothing.
      * He never says "nothing". If there is nothing, he says nothing.
      choice
        "What have I done?"
          tmr_serrak: You washed the stone.
    "I can be quiet too, you know."
      * You are quiet too. You both sit there being quiet at each other until the dog leaves.
      tmr_serrak: ...You washed the stone.
  choice
    "It was dirty!"
      tmr_serrak: It was eleven years to get it like that. It was the shape of me.
      choice
        "I'll sit on it till it's right again."
          * He looks at you, and then at the stone.
          tmr_serrak: It will be the wrong shape. ...It will be the shape of two. Hm.
          heart kessh 4
        "It's a STONE, Kessh."
          tmr_serrak: Yes. It WAS.
          heart kessh 1
    "I'm sorry. I thought you'd like it."
      tmr_serrak: I know. That is why I could not shout.
      * You try to think of Kessh shouting. So does he. It does him good.
      heart kessh 3


[script hrt_kessh_m2]
script:
  * There is a full waterskin in your bag, and a date on top of it. The waterskin has a knot in the strap, and another, and another.
  tmr_serrak: One for each day. You undo them. When there are none, you are here.
  choice
    "What if I'm late?"
      tmr_serrak: Then you tie them again, and I will not know. But I will know.
      heart kessh 3
    "There are eleven."
      tmr_serrak: I can count to eleven. After that I walk after you.
      heart kessh 3
  give dates 2


[script hrt_kessh_m3]
script:
  * He is not on the boards. You find him on the ridge, standing, with the wind in his face.
  tmr_serrak: It has stopped.
  choice
    "What has?"
  tmr_serrak: North. The wind comes from there, and it says what there is. Rock. Snow. Somebody's fire. For some days now there is a place in it where it says nothing. It gets wider.
  * You stand next to him. To you it is only wind.
  choice
    "That's where we're going."
      tmr_serrak: I know. You have had your boots by the door since the new moon.
      heart kessh 3
    "Are you frightened?"
      tmr_serrak: Yes.
      * It is one word. He looked for a longer one.
      heart kessh 4
  tmr_serrak: Take the red sand. The bag. Where it says nothing, throw some up. Then I shall hear where you are.
  give sand_glass


[script hrt_kessh_want]
script:
  if !hrt_kessh_want
    tmr_serrak: The clerk has written that I may dig. It needs a glass scale, of the serpents. One looks through it, and the ground is clear for a hand's depth. I had one. A mule stood on it.
    choice
      "I'll bring you one."
        tmr_serrak: The serpent will want to keep it.
        set hrt_kessh_want
      "That sounds like a lot of serpent for one scale."
        tmr_serrak: It is. Then I will dig with my hands. They know how.
        set hrt_kessh_want 2
  else
    * He holds the scale up to one eye. The eye behind it is as big as a plum.
    take glass_scale
    tmr_serrak: Good. I can see your foot. It is standing on a coin.
    * It is. It is quite an old one.
    give old_coin
    choice
      "Can you see any water?"
        tmr_serrak: I do not need the glass for that. It is for the pipes. People put pipes everywhere, and forget.
      "Can I look?"
        * He holds it to your eye for you. There is a beetle down there, going about its day.
    heart kessh 6
    set hrt_kessh_want 2


[script hrt_kessh_eve]
script:
  if rand < 34
    * You stay in, on the two flat stones. He says four things in the whole evening. All four of them are about you.
  elif rand < 50
    * You stay in. You cook, and he eats it all, and looks into the pot, and says "Good" to the pot.
  else
    * You stay in. It gets cold. He moves closer, a little at a time. In the end he is under your coat, and only his nose is out.
  * The lamp puts your names on the wall. His goes all the way round the room.
  heart kessh sleep
  fx dark
  fx light
  * In the morning there is a date on your boots.
  heal


[script hrt_kessh_part]
script:
  tmr_serrak: Your foot is different. Today.
  choice
    "I'm leaving, Kessh. I mean, leaving us."
      * He looks at the water for so long that you think he has not heard. But he always hears.
      tmr_serrak: Yes. I heard it coming. I did not know what it was.
      choice
        "I'm sorry."
          tmr_serrak: The water moves. Nobody has done wrong. One gets up and walks after it, or one stays.
        "Say something."
          tmr_serrak: I am. It is only slow.
      if heart.kessh.love == 4
        * He takes the shade off the lamp. He follows his own line with one claw, all the way round, to the place where it comes to your name. He tears it there. He gives you all the rest.
      heart kessh part
      tmr_serrak: The stone is yours. Nobody else will fit.
    "It's a stone in my boot."
      * He holds out his hand for the boot. He shakes it. A pebble comes out.
      tmr_serrak: ...Good.
      * He says it twice.

## the street


[bark hrt_kessh_1]
who = tmr_serrak
how = talk
when = heart.kessh >= 8 and heart.kessh.love != 5
script:
  You came by the south side. The dog told me.
  Sit.
  The water is higher. By a finger.
  Good. You.
  There is a new frog. He is loud. He will learn.

[bark hrt_kessh_2]
who = tmr_serrak
how = talk
when = heart.kessh >= 8 and heart.kessh.love != 5 and rain
script:
  Rain. Here. Listen to it. Everyone has gone in. They are mad.

[bark hrt_kessh_3]
who = tmr_serrak
how = talk
when = heart.kessh >= 8 and heart.kessh.love != 5 and hour >= 19
script:
  It is quiet now. That is good, and you may stay.

[bark hrt_kessh_4]
who = tmr_serrak
how = talk
when = heart.kessh >= 34 and heart.kessh.love != 5
script:
  I left something on your bag. No. Later. Look later.
  The left boot. Yes. I thought so.
  You were gone nine days. It is not important how I know.
  The clerk said good morning to me. I said it also. We were both surprised.

[bark hrt_kessh_5]
who = tmr_serrak
how = talk
when = heart.kessh >= 34 and heart.kessh.love != 5 and hurt
script:
  You smell of blood. Sit down. Drink. Now the other one.

[bark hrt_kessh_6]
who = tmr_serrak
how = talk
when = heart.kessh >= 34 and heart.kessh.love != 5 and heart.wanted >= 1
script:
  Guards came. They asked if I had heard you. I said, "Always."

[bark hrt_kessh_7]
who = tmr_serrak
how = talk
when = heart.kessh >= 34 and heart.kessh.love != 5 and heart.dish
script:
  That was cooked by somebody who was thinking of something else. It is good.

[bark hrt_kessh_8]
who = tmr_serrak
how = talk
when = heart.kessh >= 34 and heart.kessh.love != 5 and fish_kinds >= 5
script:
  You ask the water for one thing at a time. That is correct.

[bark hrt_kessh_9]
who = tmr_serrak
how = talk
when = heart.kessh.love >= 2 and heart.kessh.love <= 3
script:
  I said your name to the well. It said it back. It has a good voice.
  You are warm. I say it only to say something.
  I have found a better stick.
  Mahsa asks when. I said, when what. She threw a sock.
  I thought of you. Twice. It was one long time and then another.

[bark hrt_kessh_10]
who = tmr_serrak
how = talk
when = heart.kessh.love == 3
script:
  I have told the Warden. She has a form for being pleased. She filled it in.

[bark hrt_kessh_11]
who = tmr_serrak
how = talk
when = heart.kessh.love == 4
script:
  The boy did my walk for me today. I did his. He was surprised.
  There is a second hook by the door. I put nothing on it. It is for when you come.
  I told the clerk a joke. He wrote it down. He wrote "joke".
  You are home. I knew at the second palm.
  I kept the stone warm. I sat on yours, and then on mine, and then on yours.
  I have learned a joke. It is short. "The clerk." That is all of it.
  Somebody came and asked for "the husband who hears water". I said that this was me.
  There is a knot left in the strap. You are early. Good.
  I put a pebble in the jar for each day. When you came, I threw one back in the pool.
  The dog sleeps on your coat. I told him to. We were both cold.
  I said nine words today, and none of them to you. So I have saved up.
  It is better when you are loud.
  I love you. That is three. I was going to save them for the evening.

[bark hrt_kessh_12]
who = tmr_serrak
how = talk
when = heart.kessh.love == 4 and hour < 10
script:
  Sun first. Then talk.
  You sing when you put on your boots. Go on. I am not awake.

[bark hrt_kessh_13]
who = tmr_serrak
how = talk
when = heart.kessh.love == 4 and hour >= 18
script:
  The boards are still warm. Come.
  I have made the fire too large. You like it too large.

[bark hrt_kessh_14]
who = tmr_serrak
how = talk
when = heart.kessh.love == 4 and night
script:
  Come under the coat. It is not only for the warmth. I say that each time.

[bark hrt_kessh_15]
who = tmr_serrak
how = talk
when = heart.kessh.love == 4 and rain
script:
  It is raining! Take that off. Your hat. Take off your hat and stand here with me.
  All the jars are out. Yours is the one with the dent.

[bark hrt_kessh_16]
who = tmr_serrak
how = talk
when = heart.kessh.love == 4 and snowing
script:
  This is water that is asleep. I like it. I cannot feel my feet.

[bark hrt_kessh_17]
who = tmr_serrak
how = talk
when = heart.kessh.love == 4 and foggy
script:
  The water has got up to look for you. I told it that you would come.

[bark hrt_kessh_18]
who = tmr_serrak
how = talk
when = heart.kessh.love == 4 and hurt
script:
  That is not deep. That one is. Do not talk. I will talk. ...I have finished.
  I heard you come. The step was wrong. I ran. I do not run.

[bark hrt_kessh_19]
who = tmr_serrak
how = talk
when = heart.kessh.love == 4 and heart.sword
script:
  The sword knocks on your leg. Two steps, and a knock. It is a good sound.

[bark hrt_kessh_20]
who = tmr_serrak
how = talk
when = heart.kessh.love == 4 and heart.coat
script:
  That coat smells of oil and smoke. I put it over my head when you are out.

[bark hrt_kessh_21]
who = tmr_serrak
how = talk
when = heart.kessh.love == 4 and heart.light
script:
  That is a good skin. You should shed it in the spring.

[bark hrt_kessh_22]
who = tmr_serrak
how = talk
when = heart.kessh.love == 4 and heart.dish
script:
  You have made food. I will sit here until you have noticed that I am sitting here.

[bark hrt_kessh_23]
who = tmr_serrak
how = talk
when = heart.kessh.love == 4 and heart.burnt
script:
  It is black, and it is hot. I like hot. Give it to me.

[bark hrt_kessh_24]
who = tmr_serrak
how = talk
when = heart.kessh.love == 4 and fish_kinds >= 8
script:
  You have a fish. Did it say anything? ...They never do. I ask in case.

[bark hrt_kessh_25]
who = tmr_serrak
how = talk
when = heart.kessh.love == 4 and heart.wanted >= 1
script:
  They have put a paper on the wall with your face. The ears are too large. I looked for long.

[bark hrt_kessh_26]
who = tmr_serrak
how = talk
when = heart.kessh.love == 4 and rep.marginals >= 10
script:
  Three people came over the wall in the night. They think that they are quiet.

[bark hrt_kessh_27]
who = tmr_serrak
how = talk
when = heart.kessh.love == 4 and rep.calligarchy >= 10
script:
  A letter came with the Calligarch's seal. It is for you. The clerk stood up when he gave it.

[bark hrt_kessh_28]
who = tmr_serrak
how = talk
when = heart.kessh.love == 4 and rep.lodge >= 10
script:
  The Lodge asks if I would find water for them. I said, ask my {wren}. They were confused.

[bark hrt_kessh_29]
who = tmr_serrak
how = talk
when = heart.kessh.love == 4 and party saffi
script:
  Your friend talked for an hour. I counted. I had to start again twice. I like her.

[bark hrt_kessh_30]
who = tmr_serrak
how = talk
when = heart.kessh.love == 4 and party brakka
script:
  The Dvarrin does not walk. She lands. The frogs have moved house.

[bark hrt_kessh_31]
who = tmr_serrak
how = talk
when = heart.kessh.love == 4 and aldric_dead
script:
  The wind was full of bells three days ago. Then it was not. I am sorry about your king.

[bark hrt_kessh_32]
who = tmr_serrak
how = talk
when = heart.kessh.love == 4 and plumes_lost and !crown_taken
script:
  You are quiet. That is my part. Give it back.

[bark hrt_kessh_33]
who = tmr_serrak
how = talk
when = heart.kessh.love == 4 and crown_taken
script:
  If it goes white, stand still. Stamp the left boot. I will come.
  I am not good at waiting. I look good at it. That is all.

[bark hrt_kessh_34]
who = tmr_serrak
how = talk
when = heart.kessh.love == 4 and q.mq09 >= 10
script:
  It is all water, up there. It is only stiff. It knows the way down. Follow it home.

[bark hrt_kessh_35]
who = tmr_serrak
how = near
when = heart.kessh >= 8 and heart.kessh.love != 5 and heart.kessh.love < 2
script:
  Boot.
  You. Good.

[bark hrt_kessh_36]
who = tmr_serrak
how = near
when = heart.kessh.love >= 2 and heart.kessh.love <= 3
script:
  I knew at the gate.
  Sit. It is warm. I made it warm.

[bark hrt_kessh_37]
who = tmr_serrak
how = near
when = heart.kessh.love == 4
script:
  Home.
  There. That is the step.

[bark hrt_kessh_38]
who = tmr_serrak
how = near
when = heart.kessh.love == 5
script:
  The stone is free.
