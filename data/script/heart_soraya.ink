# Soraya, spice-seller in the Night Bazaar of Zahirat, thirty-four. She has a price for
# everything, and it changes with how she likes you. She has not smelled anything for six years,
# and nobody knows.


[script hrt_soraya_t1]
script:
  zah_spicer: You. Hold out your hand.
  * She tips a red powder into it, and looks at you with her head on one side.
  zah_spicer: That's saffron from the seven gardens of Ishfar, picked by moonlight by the daughters of a blind king. Eleven gold.
  choice
    "It's brick dust."
      * She closes your hand over it and pats it.
      zah_spicer: Then I can't cheat you. What a pity. I was looking forward to it.
      heart soraya 3
    "Eleven? Four."
      zah_spicer: FOUR! For the daughters! And him blind! ...Nine.
      heart soraya 2
    "Which daughters?"
      zah_spicer: The two younger ones. The eldest's got a bad back.
      heart soraya 2


[script hrt_soraya_t2]
script:
  * A stout man is walking off with a very small bag, and a very happy face.
  zah_spicer: Do you know what's in that? Pepper. Do you know what I told him it does?
  choice
    "What?"
      zah_spicer: Hair.
      * You both look at the back of his head for a moment.
      zah_spicer: He'll rub it in tonight. And he'll come back tomorrow and say that he can FEEL it working.
      heart soraya 2
    "That's wicked."
      zah_spicer: It's one gold and he's walking like a prince. You try and do that with an honest onion.
      heart soraya 2
    "I don't want to know."
      zah_spicer: Clever. I'll charge you a gold less for that.
      heart soraya 1


[script hrt_soraya_t3]
script:
  zah_spicer: That's six gold. Seven, because you were late.
  choice
    "Late for what?"
      zah_spicer: You were here yesterday at this time. I'd got used to the idea.
      heart soraya 3
    "I haven't bought anything."
      zah_spicer: Then you owe me for looking.
      heart soraya 1
    "Five."
      zah_spicer: Five, and tell me something I don't know.
      * You tell her about the goose. She gives you back one gold.
      heart soraya 3


[script hrt_soraya_t4]
script:
  * There is a queue. Soraya does not look up. She shuts one eye, weighs a bag in her palm, and throws it across four people to the right one.
  choice
    "How do you do that?"
      zah_spicer: Cumin's heavier than you'd think. Cardamom's all air. I could do it with my eyes shut, but then they'd steal the scales.
      heart soraya 2
    "Don't you smell them first?"
      * Something in her face goes shut for a moment, and opens again.
      zah_spicer: Smell's for customers, darling.
      heart soraya 1
      set hrt_soraya_nose
    "Give her a hand with the queue."
      * She sells twice as much. She tells everyone that you are of noble birth, and have been ruined by cinnamon.
      heart soraya 3


[script hrt_soraya_t5]
script:
  zah_spicer: Come here and tell me about that one. The blue jar. What does it remind you of?
  choice
    "Oranges. And something burnt."
      * She writes that down on a scrap of paper, and puts it away quickly.
      zah_spicer: Good. Yes. That's what it should be.
      heart soraya 2
      set hrt_soraya_nose
    "Why? Don't you know?"
      zah_spicer: Of course I know. I want to see if YOU do. That's one gold, for the lesson.
      heart soraya 1
      set hrt_soraya_nose
    "My aunt."
      zah_spicer: What was she like?
      choice
        "I haven't got an aunt."
          * She laughs until she has to hold on to the pole of the tent.
          heart soraya 4


[script hrt_soraya_1]
script:
  zah_spicer: You can add up. I've seen you do it, your lips move. Stand behind the table. If anybody asks, it's nine gold.
  choice
    "What's nine gold?"
      zah_spicer: All of it.
  * She goes. You are alone with sixty jars. A tall man in a yellow turban points at a green one, and wants to know if it's good for the liver.
  choice
    "It's the best thing for a liver since the liver."
      * He buys two.
      heart soraya 3
    "I don't know. I'm only minding the stall."
      * He buys three. He says that he has never been so honestly treated in this market.
      heart soraya 3
    "I shouldn't, if I were you. The last man lost his moustache."
      * He buys the jar. He has got a brother-in-law.
      heart soraya 4
  * She comes back with two cups of something hot. She looks at the green jar, and in the box, and at you.
  zah_spicer: That's twenty-seven gold. That's CHALK.
  choice
    "You said nine."
      zah_spicer: I've been trying to get rid of that chalk since my mother's time. Who ARE you?
      heart soraya 2
    "Is it good for the liver?"
      zah_spicer: It'll do it no harm. There's a lot of liver in this town that would be glad of some chalk.
      heart soraya 2
  zah_spicer: When I've shut I go up to the garden with the bridge. After seven. I like to sit where nobody can buy anything. You may come. It's nine gold.
  choice
    "Four."
      zah_spicer: Six. And bring your own cup.
      heart soraya 2
    "I'll come if it's free."
      zah_spicer: FREE. I've not said that word in this market for ten years. ...Quietly, then. Free.
      heart soraya 3
  set hrt_soraya_garden


[script hrt_soraya_2]
script:
  heart soraya meet
  * Soraya is sitting on the little bridge. She has taken off eleven bangles, and they are lying next to her in a row. She sounds different without them.
  zah_spicer: Here's a game. Two true and one false. My mother sold carpets. I've been engaged to a duke. I can't stand the taste of cinnamon.
  choice
    "The carpets."
      zah_spicer: Right. She sold spices, the same as me. I hated that stall. I used to put the lids on the wrong jars.
      heart soraya 4
    "The duke."
      zah_spicer: Oh no, that's true. He was eighty. He was very sweet. He'd got me mixed up with somebody.
      heart soraya 2
    "The cinnamon."
      zah_spicer: That's true, too. Don't tell a soul. I'd have to leave the country.
      heart soraya 2
  zah_spicer: Now you.
  choice
    "I was found in a cupboard. I've lit a lamp in every town I've been to. I love turnips."
      zah_spicer: The turnips.
      * You did not even have to look at her. She was laughing before you got to the end.
      zah_spicer: In a CUPBOARD?
      heart soraya 4
    "I'm no good at lying."
      zah_spicer: That was very well done. I nearly believed you. That's one false. Go on, two more.
      heart soraya 3
  * It is nice there. The roses are out, all the way round, dark red, in the lamplight. A couple goes by and stops, with their noses in them.
  choice
    "They smell wonderful tonight."
      zah_spicer: Don't they?
      * She says it at once. She says it a little too quickly, and then she starts putting the bangles on again.
      heart soraya 1
      set hrt_soraya_nose
    "What do they go for? A rose?"
      zah_spicer: You can't sell a rose here. They've got them for nothing, look at it. It's a scandal.
      heart soraya 2


[script hrt_soraya_3]
script:
  * There is smoke coming out of Soraya's stall. She is standing right beside it with her back to it, serving a lady.
  choice
    "Soraya! FIRE!"
    "Throw your water on it."
  * It is a small fire. It was in the cloth under the brazier. You stamp on it. The lady has gone. Soraya is looking at your boot, and the black hole beside it.
  zah_spicer: How long had it been burning?
  choice
    "A good while. I could smell it from the arch."
      * She nods. She sits down on a sack.
    "You didn't smell it."
      * She does not answer straight away. She sits down on a sack.
  zah_spicer: Six years. There was a bad batch from the south. I put my nose in, as you do. It was like a door slamming. It'll come back, they said. Give it a week.
  zah_spicer: I do it by weight. And the colour, and how it runs. And my mother's list. And I ask people. "What does that remind you of?" They think it's PATTER.
  choice
    "You've done it for six years, and nobody's noticed?"
      zah_spicer: I'm very, very good.
      * It is not a boast. She sounds tired.
      heart soraya 5
    "I could be your nose. When I'm in town."
      * She opens her mouth to name a price. She shuts it again.
      zah_spicer: ...What would it cost me?
      choice
        "Nothing."
          zah_spicer: Don't. I don't know what to do with my hands when you say things like that.
          heart soraya 6
        "Nine gold."
          * She hits you with a bag of cloves, and then she holds on to your sleeve for a bit.
          heart soraya 6
    "You should tell people. That's dangerous."
      zah_spicer: A blind woman can sell mirrors. A spicer who can't smell sells SAND. I'd be gone in a month.
      heart soraya 2
  if library_saved
    zah_spicer: On the day of the library I was the last one in the street to know. I saw them running. Everybody else had smelled it for an hour.
  set hrt_soraya_told


[script hrt_soraya_4]
script:
  zah_spicer: Everything you want today costs a hundred gold.
  choice
    "A hundred? For cumin?"
      zah_spicer: A hundred and ten.
    "What have I done?"
      zah_spicer: What haven't you! A hundred and twenty!
  * The tea-seller across the way is leaning on his counter with his chin in his hands. He seems to have been waiting for this.
  "Tea-seller": It was three on Tuesday. It was one on Wednesday. On Thursday she tried to give it to them.
  zah_spicer: Mind your tea!
  choice
    "Why did it go up?"
      zah_spicer: Because I sat down last night to do my accounts. And there's you. There's you all the way down the page. "Pepper, no charge. Dates, no charge. Told me about a goose, minus one." You're RUINING me!
      heart soraya 3
    "I'll pay a hundred."
      * You put it on the counter. She pushes it back. You push it over. She puts a jar on it so that it will stay where it is, and it's on your side.
      zah_spicer: Don't you dare pay me. That's what's so awful.
      heart soraya 4
  zah_spicer: I know what everything's worth. It's the one thing I can DO. I look at a thing and there's a number. I look at you, and it goes round and round like a beetle in a jar.
  choice
    "What if I'm not for sale?"
      zah_spicer: Everyone's...
      * She looks at the scales. She looks at you. The tea-seller has let something boil over.
      heart soraya 5
    "Try nine gold."
      * She laughs, and it catches on something halfway.
      zah_spicer: You said that because you know I'd remember it.
      heart soraya 5
    "I can't work you out either."
      zah_spicer: Good. I'd have to put my prices down.
      heart soraya 4


[script hrt_soraya_ask]
script:
  zah_spicer: What are you offering?
  choice
    "Me."
      zah_spicer: And what's wrong with it? There's always something. Let me see. Turn round.
    "My company, of an evening."
      zah_spicer: Is it fresh?
  * You wait. She walks all the way round you. When she gets to the front again she has run out of things to say. You have never seen that before.
  zah_spicer: I can't beat you down. I've been standing here trying. I can't find one thing I'd want off the price.
  choice
    "So it's a yes?"
      zah_spicer: It's a yes. It's a yes at the FULL price, and if you ever tell the tea-seller, I'll put chalk in you.
      heart soraya 2
    "Take it or leave it."
      zah_spicer: Oh, you've learned that from ME. I'll take it. Don't wrap it.
      heart soraya 3
  heart soraya sweet
  heart soraya emote heart
  * The tea-seller claps. She throws a nutmeg at him.


[script hrt_soraya_just]
script:
  zah_spicer: Friends. Hm.
  * She weighs it in her hand. She really does that. You could swear that the hand goes down.
  zah_spicer: That's heavier than it looks. People ask me for the other thing all the time. The moustache man did, both before and after. Nobody's asked me for that in years.
  zah_spicer: Done. No haggling. You'll still pay for your pepper.
  heart soraya friends


[script hrt_soraya_d1]
script:
  heart soraya meet
  * Soraya has two bags with her, and a small oil stove. She has put on all her bangles, and then thought better of it. They are in the bag.
  zah_spicer: I'm cooking for you. I haven't cooked for anyone for six years. I do it by numbers now. If it's awful, you're to say so. If you lie to me, I'll know.
  choice
    "How will you know?"
      zah_spicer: Because I'm better at it.
    "I'll tell you when it's burning."
      zah_spicer: That's the kindest thing anybody's said to me all year.
      heart soraya 2
  * She cooks fast, with both hands. A pinch, a count, a pinch. She talks all the time, about a camel. You watch the pan.
  choice
    "It's just right. NOW."
      * She has it off the fire before you have finished the word. The two of you look into the pan. It is gold all over.
      heart soraya 3
    "Wait. What happened to the camel?"
      * She tells you what happened to the camel. It is a very long story, with a bishop in it. After a while you both notice that you can't see each other for smoke.
      zah_spicer: ...It was supposed to be YOU who noticed!
      heart soraya 3
  * You eat it all the same.
  zah_spicer: Now tell me. Properly. What's it like?
  choice
    "It starts out sweet, and then it bites you. Then it says sorry."
      * She shuts her eyes. She chews very slowly.
      zah_spicer: Yes. There it is. I'd forgotten that it said sorry.
      heart soraya 5
    "It's warm. It's like the sun on a wall."
      * She shuts her eyes. She chews very slowly.
      zah_spicer: Which wall?
      * You tell her which wall. It takes a while. There is a cat on it.
      heart soraya 5
  time 90


[script hrt_soraya_d2]
script:
  heart soraya meet
  zah_spicer: Tonight you're buying. I'm the customer. I've always wanted to be the customer. Sell me something.
  choice
    "This is a pebble from the shoe of a saint."
      zah_spicer: Which shoe?
      choice
        "The left."
          zah_spicer: It'd be more for the left. Three gold.
          heart soraya 2
    "Moonlight. By the yard."
      zah_spicer: Is it this year's?
      heart soraya 2
    "I've got nothing to sell."
      zah_spicer: You've got an honest face. That's worth a fortune! Use it!
      heart soraya 1
  * She beats you down until you are laughing too much to go on. You owe her two gold, a pebble, and your hat.
  zah_spicer: You're hopeless. You let me see that you wanted to sell. You have to look as if you'd be just as happy without.
  choice
    "I wouldn't, though."
      * She does not have an answer to that either. It is getting to be a habit.
      heart soraya 3
    "Show me how you do it."
      * She puts on the face. It is a wonderful face. It says that there are a hundred of you in the back of the shop. It holds for about as long as it takes you to smile at her.
      heart soraya 3
  * She takes a rose from the bush and holds it under your nose.
  zah_spicer: Tell me.
  choice
    "It smells like somebody just left the room, and you wish they'd come back."
      * She does not make a joke. She puts the rose down on the rail.
      heart soraya 3
    "It smells like a rose, Soraya."
      * She laughs so that a duck gets up.
      zah_spicer: Nobody ever TELLS me that! They all go on about velvet!
      heart soraya 3
  zah_spicer: I'm going to kiss you now, and I'm not charging for it. I just want that on record.
  * It is short, and it starts out sweet, and she says something at the end of it, but it isn't sorry.
  heart soraya emote heart
  time 90


[script hrt_soraya_5]
script:
  * The stall has a new sign. Soraya is up on a box, straightening it. You read it from below.
  * It says: SORAYA. SPICES. I CANNOT SMELL A THING. ASK ME HOW.
  choice
    "You told them!"
      zah_spicer: I told them. I stood up here this morning and I shouted it. I thought, I'll say it once, as loud as I can, and then I'll pack.
      heart soraya 2
    "Are you all right?"
      zah_spicer: I've no idea. I've been up since four. I shouted it out at the top of my voice, and then I got down to pack the jars.
      heart soraya 2
  zah_spicer: And there was a man there. The one with the liver. He said, "So how do you DO it?" And I threw him a pound of cumin with my eyes shut. And they clapped. They want to see it again. There's a QUEUE.
  * There is. It goes back past the tea-seller, round the corner and out of the arch. Some of them have brought blindfolds.
  zah_spicer: I've been so frightened of it for six years. I thought it was the one thing wrong with the goods.
  choice
    "What made you do it?"
      zah_spicer: You did. You said, "That's burning," and you didn't make it into anything. You just said it. And I thought, that's all there is to it, then.
      heart soraya 5
    "I'd have bought from you anyway."
      zah_spicer: You'd have bought CHALK from me.
      * She gets down from the box. She holds on to you while she does it, and then she goes on holding.
      heart soraya 5
  * She still wants to know what everything smells of. She asks you now with the whole queue listening. In the bazaar they say that it is better than the poet.


[script hrt_soraya_5f]
script:
  * There is a jar on Soraya's top shelf that was not there before. It has your name on it. It is empty.
  zah_spicer: That's yours. I put a gold in it every time you were my nose. It got full. So I spent it.
  choice
    "On what?"
      zah_spicer: Look up.
      heart soraya 2
    "You were going to PAY me?"
      zah_spicer: I'd have told you! At some point! Look up.
      heart soraya 2
  * There is a new sign. It says: SORAYA. SPICES. I CANNOT SMELL A THING. ASK ME HOW.
  zah_spicer: I shouted it out from this box, at the whole street. I thought they'd leave. They want me to throw cumin at them with my eyes shut. There's a queue round the corner, and the tea-seller's stopped speaking to me, he's so jealous.
  zah_spicer: You knew for weeks. You could have sold that. I'd have sold it. I lay awake wondering what you'd ask for, and you never asked for anything.
  choice
    "You're my friend."
      * She takes hold of your ear and gives it a sharp pull. She has tears in her eyes.
      zah_spicer: You see? THAT'S what's wrong with you. No head for business.
      heart soraya 5
    "I was waiting for the price to go up."
      * There is a moment's silence. Then she laughs so loudly that the queue starts clapping.
      heart soraya 5
  give frost_flask 2


[script hrt_soraya_propose]
script:
  * Soraya looks at the shade. You can see the number going round behind her eyes.
  zah_spicer: Paper. That's nothing. The ink's good, call it one gold. A bit of wire. I'd ask twelve for it, and take...
  * She has read it.
  choice
    "It's not finished. There's room for one more."
      heart soraya 2
    "And what'll you give me?"
      zah_spicer: Don't. Don't do my voice. I can't think.
      heart soraya 2
  zah_spicer: How long's it for? There's a date, there's always a... It's for good. You're standing there with that face, and you mean for GOOD.
  choice
    "For good."
      * She puts both hands flat on the counter.
      zah_spicer: And no returns.
      choice
        "No returns."
        "You can keep the receipt."
          * She laughs, and there it goes, the laugh turns over in the middle. She wipes her eyes with a bag of paprika. It is a mistake.
          heart soraya 2
  * It is some time before she can see to write. SORAYA. It is a trader's hand, large and quick, made to be read from across a street. The tail of the Y goes right round your name and ties it up.
  zah_spicer: There. SOLD. And don't you dare ask me what I'd have gone up to.
  choice
    "What would you have gone up to?"
      zah_spicer: Everything. The stall. The scales. You had me at the bottom of my purse, and you never even LOOKED.
    "I wouldn't dream of it."
      zah_spicer: Liar.
  heart soraya promise
  heart soraya emote heart


[script hrt_soraya_asks]
script:
  zah_spicer: I've got something in the back. I don't show it to everybody. It's the only one there is.
  * It is under three cloths, and she takes them off one by one. You know that voice. She is using it on you, and her hands are shaking.
  zah_spicer: Note the workmanship. Note the wire. It was made by the daughters of a blind... I made it. I made it on Tuesday, and I've glued my thumb.
  * It is a paper shade. SORAYA is written on it, large enough for a shop. There is a space beside it, and in the space, in very small pencil, there is a price. It has been rubbed out, and written again, and rubbed out.
  choice
    "What are you asking for it?"
      zah_spicer: You.
      * She does not name a second price. She just stands there. It is the worst piece of business you have ever seen her do.
  choice
    "Done."
      * She holds out her hand to shake on it, as they do here, and then she doesn't shake it. She just hangs on.
      heart soraya promise
      heart soraya emote heart
      zah_spicer: You're supposed to say HALF first!
    "I'd like to sleep on it."
      zah_spicer: That's what they all say, and then they go to the stall next door. ...No. You won't. Sleep on it.
      heart soraya cool 5
    "I can't, Soraya."
      * She puts the cloths back on. One, two, three.
      zah_spicer: It's a nice piece, though? You'd say it's a nice piece.
      heart soraya cool 20


[script hrt_soraya_wed]
script:
  zah_spicer: TODAY? Do you know what flowers cost today? It's a feast day! ...I'll have the ones from yesterday. We'll say they're symbolic.
  heart soraya feast
  * The House of the Open Eye is full to the door. The whole Bazaar has come, and shut up shop for it, which happens once in thirty years. A man is going up and down the rows selling cushions. She makes him stop. She takes a third.
  zah_priest: Children, please. This is a temple. How much are the cushions?
  * Soraya is in red and gold, and sounds like a cart of bells. She takes your arm and talks without moving her lips.
  zah_spicer: The one on the left's my cousin. Don't buy anything from him. The one behind him is my other cousin. Don't buy it back.
  run hrt_wed_words
  zah_priest: The Eye asks for a true word from each of you. Only one. It doesn't have to be long.
  zah_spicer: A TRUE one?
  * There is a stir on the benches. Several people seem to be placing bets.
  zah_spicer: I'd have come for nothing.
  * The priest has to wait until the noise has died down.
  trace kindle
  if won
    fx flash
    * The lamp lights. There you both are, right across the great white wall, {wren}, and SORAYA, with a tail that goes round the two of you and ties a bow.
  else
    fx flash
    * There is a bang and a cloud of coloured smoke. Everybody claps. They think it was one of hers. When it has cleared the lamp is lit, and there you both are, right across the great white wall.
  heart soraya wed
  * She kisses you. A voice at the back says, "Pay up, Farouk."
  run hrt_wed_song
  * They dance in the square until the lamps go out, and then they light them again.
  heart soraya dance
  zah_spicer: You're paying attention to your feet. Don't. Look at me as if you'd got forty others at home.
  choice
    "I can't do that face."
      zah_spicer: No. You can't, can you? Keep that one, then. That one's mine.
    "I've got a pebble from a saint's shoe."
      * She laughs so much that she loses three bangles, and two cousins dive for them.
  heart soraya dance
  run hrt_wed_friends
  * At the end she sits on the temple steps with her shoes off and does the accounts, on the back of a fan.
  zah_spicer: Lamb, forty. Flowers, two. One lampshade. One person with a lantern, no charge.
  * She draws a line under it, and does not add it up.
  time 300
  heart soraya home


[script hrt_soraya_m1]
script:
  zah_spicer: Did you BUY this?
  choice
    "It's a melon."
      zah_spicer: I can see it's a melon. What did you give for it?
      choice
        "What he asked."
          * Her hand goes to her heart. She has to sit down.
        "Three gold."
          * Her hand goes to her heart. She has to sit down.
  zah_spicer: What he ASKED. They'll know. They'll all know. "That's Soraya's, that one, they pay what you ASK." I'll never be able to hold up my head in fruit.
  choice
    "It's a good melon!"
      zah_spicer: It's an INSULT of a melon!
      heart soraya 1
    "I'll take it back and get two gold off him."
      * She looks up. Her eyes begin to shine.
      zah_spicer: Would you? With the face? Can I come and watch?
      * You get two gold off him. You also get a lemon. She has to hold on to a post.
      heart soraya 4
    "I like paying people. They smile."
      * She begins to say something, and stops.
      zah_spicer: ...That's not a price, that's a tip. You're a TIPPER. I've married a tipper.
      heart soraya 2
  * She eats most of the melon. She complains about it right down to the rind.


[script hrt_soraya_m2]
script:
  * She is tying up a small bag. She has shut one eye, and she is weighing it in her palm. She puts in one more pinch.
  zah_spicer: That's for your pot, on the road. It makes anything taste of something. Even what that knight cooks.
  choice
    "What's in it?"
      zah_spicer: Pepper, and honey, and five more. And something I'm not telling you.
      choice
        "Is it chalk?"
          * She is so offended that she puts in a second bag.
          heart soraya 3
    "What do I owe you?"
      zah_spicer: A story. A new one. And come back to tell it, I don't do postal.
      heart soraya 3
  give pepper 2
  give honey


[script hrt_soraya_m3]
script:
  * The Bazaar is shut. You have never heard it so quiet. Soraya is standing in the middle of the empty street with a lamp.
  zah_spicer: They've gone to their mothers', half of them. The other half are sitting on their boxes with the shutters down. There's nobody on this street but me. I had a very good offer for the stall.
  choice
    "Did you take it?"
      zah_spicer: I asked him what he'd do with it. He said, "Wait and see what's left." So I threw a nutmeg at him.
      heart soraya 3
    "Come home, Soraya."
      zah_spicer: In a minute.
      heart soraya 1
  zah_spicer: What does it smell like? Out here? Now?
  choice
    "Cold stone. A bit of cumin. It's all still there."
      * She lets out her breath.
      heart soraya 4
    "Like somebody just left the room."
      zah_spicer: And you wish they'd come back.
      * She takes your arm.
      heart soraya 4
  zah_spicer: I'm going to open tomorrow. All day. I'll shout till they come out. You go and see to the end of the world, and I'll see to the pepper.


[script hrt_soraya_want]
script:
  if !hrt_soraya_want
    zah_spicer: You go to horrible places. If there's a scorpion that's got no more use for its tail, I'd like one. No! I'd like two. There's an old doctor who swears by them. He pays what I ask. I've been saving him.
    choice
      "Two tails. I'll see."
        zah_spicer: Hold them at the other end!
        set hrt_soraya_want
      "Can't you tell him it's a tail?"
        zah_spicer: I DID. He's a doctor. He counted the joints.
        set hrt_soraya_want 2
  else
    * You give Soraya the tails. She holds them up, one in each hand, and clicks them together like castanets.
    take scorpion_tail 2
    zah_spicer: Beautiful! He'll cry! That's sixty gold. That's thirty for you.
    choice
      "Keep it."
        * She puts the money in your pocket. You put it back in her box. This goes on for quite a while. In the end the tea-seller has it.
      "Forty."
        * She gasps. She puts her hand on your cheek.
        zah_spicer: I'm so PROUD of you.
        gold 40
    heart soraya 6
    set hrt_soraya_want 2


[script hrt_soraya_eve]
script:
  if rand < 34
    * You stay in. She cooks and you are the nose. It gets done to the second. You are both unbearable about it.
  elif rand < 50
    * You stay in and play a game of selling each other the furniture. By ten o'clock you own the carpet, the kettle, and half of a cousin.
  else
    * You stay in. She takes off the bangles, one after the other, and lays them in a row on the sill. She tells you a story. You are nearly sure that this one is true.
  * The lamp puts both your names on the wall, tied with a bow.
  heart soraya sleep
  fx dark
  fx light
  * In the morning it smells of coffee. You tell her so, before you open your eyes.
  heal


[script hrt_soraya_part]
script:
  zah_spicer: You didn't haggle. Just now, over the bread. You just paid.
  choice
    "I think we're done, Soraya."
      * She takes off a bangle and puts it on again.
      zah_spicer: Is that your last price?
      choice
        "Yes."
          zah_spicer: Then I won't insult you with an offer.
        "I'm sorry."
          zah_spicer: Don't. I got a very good bargain. I knew it at the time. That's rare, that is.
      if heart.soraya.love == 4
        * She fetches the shade. She cuts through the bow first, and then the rest is easy. She wraps your half in good paper. She does not charge for the paper.
      heart soraya part
      zah_spicer: You'll pay four for pepper, like everybody else. ...Three.
    "I was only tired. Six. No, five."
      zah_spicer: FIVE! For that loaf! It's got a hole in it!
      * She has got you by the sleeve, and she does not let go of it all day.

## the street


[bark hrt_soraya_1]
who = zah_spicer
how = talk
when = heart.soraya >= 8 and heart.soraya.love != 5
script:
  There's my favourite customer. I say that to everybody. I've stopped saying it to the others.
  Three gold. You haven't asked yet, but it's three gold.
  I've got something new. It cures sadness and rust.
  You look like someone who's paid too much for a hat.

[bark hrt_soraya_2]
who = zah_spicer
how = talk
when = heart.soraya >= 8 and heart.soraya.love != 5 and rain
script:
  Rain! In the DESERT! Quick, how much is an umbrella? What? I've got eleven!

[bark hrt_soraya_3]
who = zah_spicer
how = talk
when = heart.soraya >= 8 and heart.soraya.love != 5 and hour >= 19
script:
  I'm shut. No, stay, I'm shut to THEM.

[bark hrt_soraya_4]
who = zah_spicer
how = talk
when = heart.soraya >= 34 and heart.soraya.love != 5
script:
  Blue jar. Quick, before he comes back. What's it remind you of?
  I told the moustache man you're royalty. He bowed. Just nod at him.
  Sit on the cardamom. Not on the pepper. You'll thank me.
  I had a bad day, and then I saw your hat.

[bark hrt_soraya_5]
who = zah_spicer
how = talk
when = heart.soraya >= 34 and heart.soraya.love != 5 and hurt
script:
  You're bleeding on the saffron! It's an improvement. Sit. Give me that arm.

[bark hrt_soraya_6]
who = zah_spicer
how = talk
when = heart.soraya >= 34 and heart.soraya.love != 5 and heart.wanted >= 1
script:
  Two guards, asking for you. I sold them something for their feet. They'll be busy.

[bark hrt_soraya_7]
who = zah_spicer
how = talk
when = heart.soraya >= 34 and heart.soraya.love != 5 and heart.dish
script:
  What's that? Who made it? Tell me what it smells like. Slowly.

[bark hrt_soraya_8]
who = zah_spicer
how = talk
when = heart.soraya >= 34 and heart.soraya.love != 5 and fish_kinds >= 5
script:
  You sit there all day and then you've got a fish? I'd have sold the river by noon.

[bark hrt_soraya_9]
who = zah_spicer
how = talk
when = heart.soraya >= 34 and heart.soraya.love != 5 and party saffi
script:
  Saffi! You owe my mother for a camel. You were six. You ate its hat.

[bark hrt_soraya_10]
who = zah_spicer
how = talk
when = heart.soraya.love >= 2 and heart.soraya.love <= 3
script:
  It's half price for lovers. I've just put the price up, so it comes to the same.
  I shouted your name instead of "cumin". Sold nine bags of it.
  The tea-seller asked if you're real. I said, "I couldn't make THAT up."
  Come here. Closer. I'm only checking the goods.
  I keep looking down the street. It's very bad for trade.

[bark hrt_soraya_11]
who = zah_spicer
how = talk
when = heart.soraya.love == 3
script:
  I've told my cousins. They're asking what I paid. I said, "Everything." They were shocked.

[bark hrt_soraya_12]
who = zah_spicer
how = talk
when = heart.soraya.love == 4
script:
  I've told everyone you're away on business. They asked what sort. I said, "The large sort."
  I sold a man his own umbrella. I waited till you were home to laugh.
  I left your cup where it was. It's bad for the table, and I left it.
  Sit. You've got a face like a Monday. I'll take two gold off everything till it goes.
  You're back! I'd got a price on you. I was going to pay anything he asked.
  I bought you a hat. I beat him down till he cried. Then I felt sorry, and bought two.
  I told a lady the truth today. All of it. She bought twice as much. I'm quite shaken.
  Tell me what's in the air. ...Bread? I knew it. I'm nearly always right when I ask you.
  They call me "the one with the lantern's". I've never been somebody's before. It suits me.
  I've moved your boots. They were next to the ginger. Somebody nearly bought them.
  I counted the takings, and then I counted the days. You were nine. The takings were better.
  I dreamed that I could smell. It was your coat. It was AWFUL. I was so happy.
  I left you the end of the melon. I got it for one gold and a button.
  You can have anything in the shop. No, not that. That's chalk.

[bark hrt_soraya_13]
who = zah_spicer
how = talk
when = heart.soraya.love == 4 and hour < 10
script:
  There's coffee. Tell me about it.
  Don't talk to me before I've made a sale. ...Buy this spoon. Good. Good morning, darling!

[bark hrt_soraya_14]
who = zah_spicer
how = talk
when = heart.soraya.love == 4 and hour >= 18
script:
  Shutters down. Bangles off. Now. What did you do, and what did it cost?
  I've got a lamb stew on. You're the nose. Quick, go and stand by it.

[bark hrt_soraya_15]
who = zah_spicer
how = talk
when = heart.soraya.love == 4 and night
script:
  I wasn't sitting up. I was doing the accounts, by the window, in my good dress.

[bark hrt_soraya_16]
who = zah_spicer
how = talk
when = heart.soraya.love == 4 and rain
script:
  Come in! You're a puddle! I could sell you by the cup out here.

[bark hrt_soraya_17]
who = zah_spicer
how = talk
when = heart.soraya.love == 4 and snowing
script:
  So THAT'S snow. How do you keep it? ...You don't? Then why doesn't everyone buy it?

[bark hrt_soraya_18]
who = zah_spicer
how = talk
when = heart.soraya.love == 4 and foggy
script:
  I hung all my bangles on the door. Did you hear them? I couldn't see a thing either.

[bark hrt_soraya_19]
who = zah_spicer
how = talk
when = heart.soraya.love == 4 and hurt
script:
  That's going to need clove oil. It'll sting. I'll tell you a lie while I do it. Ready?
  Who did it? What's he worth? I'll have him sold for parts.

[bark hrt_soraya_20]
who = zah_spicer
how = talk
when = heart.soraya.love == 4 and heart.sword
script:
  What did you give for that sword? ...No. Don't tell me. I want to sleep tonight.

[bark hrt_soraya_21]
who = zah_spicer
how = talk
when = heart.soraya.love == 4 and heart.coat
script:
  That coat! I've had three offers for it. All from museums. Come here, there's a thread.

[bark hrt_soraya_22]
who = zah_spicer
how = talk
when = heart.soraya.love == 4 and heart.light
script:
  That's nice work, that leather. Turn round. I'd ask eighty for it. I'd keep what's in it.

[bark hrt_soraya_23]
who = zah_spicer
how = talk
when = heart.soraya.love == 4 and heart.dish
script:
  You cooked? You COOKED? Sit there. Tell me what's in it, and don't leave out the salt.

[bark hrt_soraya_24]
who = zah_spicer
how = talk
when = heart.soraya.love == 4 and heart.burnt
script:
  You burned it, and I can't smell it. You see? We were MADE for each other.

[bark hrt_soraya_25]
who = zah_spicer
how = talk
when = heart.soraya.love == 4 and fish_kinds >= 8
script:
  A fish! For me! You shouldn't have. No, I mean it. I've got silk in here.

[bark hrt_soraya_26]
who = zah_spicer
how = talk
when = heart.soraya.love == 4 and heart.wanted >= 1
script:
  Your price has gone up! Have you seen? By the gate! I'm not selling yet. It's still rising.

[bark hrt_soraya_27]
who = zah_spicer
how = talk
when = heart.soraya.love == 4 and rep.marginals >= 10
script:
  I had a visit from some friends of yours. We did a bit of business. I got my purse back.

[bark hrt_soraya_28]
who = zah_spicer
how = talk
when = heart.soraya.love == 4 and rep.calligarchy >= 10
script:
  The PALACE wants cinnamon! From me! I quoted them the price for palaces. They thanked me!

[bark hrt_soraya_29]
who = zah_spicer
how = talk
when = heart.soraya.love == 4 and rep.lodge >= 10
script:
  You go into a hole with a monster, for two hundred gold? Next time, bring me along. To talk.

[bark hrt_soraya_30]
who = zah_spicer
how = talk
when = heart.soraya.love == 4 and party brakka
script:
  Your Dvarrin friend can't be cheated. She bites everything. I offered her a job.

[bark hrt_soraya_31]
who = zah_spicer
how = talk
when = heart.soraya.love == 4 and party corwin
script:
  I tried to sell the old knight a tonic. He bought it. He said it was for you. I gave it back.

[bark hrt_soraya_32]
who = zah_spicer
how = talk
when = heart.soraya.love == 4 and aldric_dead
script:
  They say he was a kind man, your king. What did it get him? ...No. I know. It's not that.

[bark hrt_soraya_33]
who = zah_spicer
how = talk
when = heart.soraya.love == 4 and plumes_lost and !crown_taken
script:
  You did a bad deal. So has everybody. You wash your face, and you put up the shutters.

[bark hrt_soraya_34]
who = zah_spicer
how = talk
when = heart.soraya.love == 4 and crown_taken
script:
  What does he WANT, this man? A world with no sorrow in it? I've SOLD that. It's chalk.
  You're not to haggle up there. If it's you or the world, you come HOME. I'll find another world.

[bark hrt_soraya_35]
who = zah_spicer
how = talk
when = heart.soraya.love == 4 and q.mq09 >= 10
script:
  Eat something hot, every day. And wear the silly socks. I didn't pay for them to look nice.

[bark hrt_soraya_36]
who = zah_spicer
how = near
when = heart.soraya >= 8 and heart.soraya.love != 5 and heart.soraya.love < 2
script:
  You with the lamp! I've got just the thing!
  Three gold! Whatever it is!

[bark hrt_soraya_37]
who = zah_spicer
how = near
when = heart.soraya.love >= 2 and heart.soraya.love <= 3
script:
  Oh, look what the camel brought in.
  I'm CLOSED! Not you.

[bark hrt_soraya_38]
who = zah_spicer
how = near
when = heart.soraya.love == 4
script:
  There! Mine! Paid for!
  What's in the air, darling?

[bark hrt_soraya_39]
who = zah_spicer
how = near
when = heart.soraya.love == 5
script:
  Pepper's three. How have you been?
