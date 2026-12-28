# Aldith Brand, smith in Brindleford, twenty-eight. She has a prentice, a forge on a lease and a
# bad wrist, and she does not notice when somebody likes her.


[script hrt_aldith_t1]
script:
  * Aldith is holding a door hinge up to the light. She is frowning at it.
  brf_smith: Who made this? It's off the Speckled Hen. Eleven years it's held, and it's a disgrace.
  choice
    "It's held for eleven years, though."
      brf_smith: By luck! I can't sell people luck.
      heart aldith 1
    "Who did make it?"
      brf_smith: My father. He'd have said the same. He'd have said it was my uncle's.
    "I should go."
      brf_smith: Mind the door on your way. It's fine. I checked.


[script hrt_aldith_t2]
script:
  brf_smith: You. You carry a lantern. Show me the handle.
  * She turns it over, and then she turns you round by the shoulder so that she gets the light.
  brf_smith: Who bent this?
  choice
    "I fell off a ladder."
      brf_smith: And you held on to the lantern? Good. Always hold on to the tool.
      heart aldith 1
    "It came like that."
      brf_smith: Nothing comes like that. Somebody sat on it.
    "Can you mend it?"
      brf_smith: I could. But then it'd hang straight, and you'd walk in circles for a week. You've got used to it.
  brf_smith: What are you called, anyway? I've got you down in the book as "lantern".
  * You tell her. She writes it down, and does not cross out the other one.


[script hrt_aldith_t3]
script:
  * There is a boy's voice from somewhere, singing. Aldith shuts her eyes.
  brf_smith: That's Col. He's learned one verse off the piper, and it's the only verse. Do you know any songs? Any at all? I'll pay.
  choice
    "One about a goose." 
      brf_smith: Does it have a second verse?
      * You sing her the second verse. She listens with her arms crossed, and her foot is tapping.
      brf_smith: That'll do. Teach him that. If he sings about geese I can at least think about dinner.
      heart aldith 2
    "I only know sad ones."
      brf_smith: Then don't. He'll put feeling into it.
    "Let him sing. He's happy."
      brf_smith: He IS happy. That's what's so tiring about it.
      heart aldith 1


[script hrt_aldith_t4]
script:
  brf_smith: Do you know what I got asked today? Can I make a sword "but friendlier". For over a fireplace.
  choice
    "What did you say?"
      brf_smith: I said that's called a poker.
      heart aldith 1
    "Can you?"
      brf_smith: Probably. I'd leave the edge off and put a smile on it. ...Don't tell anybody I said that. They'd buy it.
      heart aldith 1
    "It's money."
      brf_smith: It is. That's why I said come back Thursday.


[script hrt_aldith_t5]
script:
  * She is shaking her right hand. When she sees you looking she picks up a hammer with it.
  brf_smith: What?
  choice
    "Does your hand hurt?"
      brf_smith: It's a hand. I hit things with it.
      * She puts the hammer down again, rather soon.
      set hrt_aldith_saw
      heart aldith 1
    "Nothing."
      brf_smith: Good.
    "You look nice today."
      brf_smith: I look what? I've got soot in my ears.
      * She goes and checks in the water bucket. There is soot in her ears.
      brf_smith: Ha. You had me going.


[script hrt_aldith_1]
script:
  * Aldith is standing in front of a farmer's gate. The gate is leaning on her shop. There is no farmer.
  brf_smith: He says it squeaks. I've hung it four times and it doesn't squeak. Stand on the bottom bar.
  choice
    "Stand on it?"
      brf_smith: You're about as heavy as his wife. It's his wife who says it squeaks.
    "All right."
  * You stand on the gate, and Aldith swings it. She swings it a second time with her ear against the hinge.
  brf_smith: Nothing. Go on, say something she'd say.
  choice
    "This gate squeaks!"
      * She laughs so much that she lets go. The gate takes you slowly round to the horse trough.
      brf_smith: That's him sorted. He's got a gate that's right and a wife who's got ears.
      heart aldith 3
    "What a well-made gate."
      brf_smith: Then you've never met her.
      heart aldith 1
    "It's you that squeaks. It's your boot."
      * She lifts one foot, and puts it down. It squeaks.
      brf_smith: ...FOUR times I hung that.
      heart aldith 4
  brf_smith: I owe you a drink. Or a gate. Which?
  choice
    "A drink."
      brf_smith: Sensible. I'm by the river after five, with my boots off. Bring your own cup. I've only the one.
      set hrt_aldith_river
    "I'd have no use for a gate."
      brf_smith: Everybody has a use for a gate. You stand behind it.
      brf_smith: Come down to the river, then. After five. I sit there when it's too hot to be civil.
      set hrt_aldith_river


[script hrt_aldith_2]
script:
  heart aldith meet
  * She is on the river wall with her feet in the water and her boots beside her. One boot has a piece of leather stuffed in it, where it squeaked.
  brf_smith: Sit, then. Not there, that's where the duck goes.
  * A duck comes and sits where the duck goes.
  brf_smith: Do you ever get tired of being the one with the lamp? Everybody shouting "over here" as if there were six of you.
  choice
    "Sometimes. Do you?"
      brf_smith: Get tired of being the smith? No. I get tired of being ASKED for. If they'd only leave the broken things on the step and go.
      heart aldith 2
    "I like that they shout."
      brf_smith: Do you? Hm. You're the sort who likes people. I'd wondered.
      heart aldith 1
    "I like it here better."
      * She looks at the water, and the bridge, and the duck.
      brf_smith: It is a good wall. My great-uncle did the ironwork.
      * You are fairly sure she has missed something.
      heart aldith 2
  if bar_rub_letter_done
    choice
      "I found a letter in the barrows. It said, tell Aldith I was not afraid."
        brf_smith: In the BARROWS? How old?
        * You tell her about the strip of lead, and the other thing that was scratched on it. "I was. Tell her anyway."
        brf_smith: That's not me, then. There's been an Aldith in this family since they put the bridge up. One of them had a chair by the window, and nobody else was let sit in it. We've still got the chair.
        brf_smith: I'll tell her. I'll say it to the chair, I suppose. Somebody should.
        set hrt_aldith_letter
        heart aldith 5
      "I like this wall too."
        brf_smith: It's the ironwork.
  brf_smith: Right. My feet have gone blue. Same time tomorrow, duck.
  * She may have been talking to you.


[script hrt_aldith_3]
script:
  if hrt_aldith_saw
    * She is trying to do up a buckle with her left hand. The right one lies in her lap.
  else
    * Aldith drops a cup. She looks at it on the ground, and then at her right hand.
  brf_smith: Don't tell Col.
  choice
    "Tell him what?"
    "How long has it been like that?"
      brf_smith: Since Candlemas. It goes to sleep, and then it goes to pins, and then I can't feel what I'm holding. It's fine by dinner time. Mostly it's fine.
  brf_smith: If I can't hold the hammer I can't have a prentice. It's in his papers. He'd go to a master in Highcalder who'd have him carry coal for ten years. So it's a SPRAIN, if anybody asks. All right?
  choice
    "All right. It's a sprain."
      brf_smith: Good.
      * She breathes out. Then she hands you the buckle, and holds still while you do it up.
      heart aldith 4
    "You should tell him. He'd help."
      brf_smith: He's twelve! He'd cry on the bellows. ...I'll tell him when he's thirteen.
      heart aldith 3
    "You should see somebody about it."
      brf_smith: I saw Sister Verity. She said rest it. I said for how long, and she said "from now on".
      heart aldith 3
    "I could hold the hammer. You tell me where."
      * She looks at you for some time.
      brf_smith: You hit like somebody knocking at a door.
      brf_smith: ...Mornings. When he's fetching the coal. Nobody needs to know who's hitting.
      set hrt_aldith_hammer
      heart aldith 6
  if party corwin
    corwin: Strap it at night. Flat, with a bit of wood. I had the same, off a shield. It came back.
    brf_smith: How long did it take?
    corwin: A winter.
    brf_smith: A winter I can do. Bring me that mail, ser. I'll clean it left-handed.


[script hrt_aldith_4]
script:
  * Col is standing next to Aldith with his arms crossed, just like her. He has a flower behind his ear. She has not seen it.
  brf_prentice: It's from YOU, isn't it? On the anvil. This morning. There was a flower on the anvil.
  brf_smith: I thought it was off somebody's hat.
  brf_prentice: She put it in the fire bucket! In case it was a spark!
  choice
    "It was from me."
      brf_smith: What for? Is it a kind of rust thing? You rub it on?
      * Col puts both hands over his face.
      heart aldith 3
    "It wasn't me."
      brf_prentice: Then who WAS it? ...It wasn't the miller. Was it the miller?
      brf_smith: The miller owes me for a shaft. If it's instead of the shaft I'm sending it back.
      heart aldith 1
    "It's a flower, Aldith. People give them to people."
      brf_smith: I KNOW what a... Which people?
      heart aldith 3
  * She picks a petal out of the bucket and looks at it, and then she looks at you, and then for a long time at the petal.
  brf_smith: Col, go and count the nails.
  brf_prentice: I counted them yester...
  brf_smith: They might have changed.
  * He goes. He walks backwards, so that he can see.
  brf_smith: I'm no good at this. Whatever this is. If somebody wants something from me they have to say it, in words, like an order. How many, how long, by when. Do you follow?
  choice
    "I follow. I'll say it, when I'm ready."
      brf_smith: Good. Fine. I'll be here. I've got a lease.
      heart aldith 3
    "I just thought you'd like a flower."
      brf_smith: I do. It's gone a bit wet. ...I do, though.
      heart aldith 3


[script hrt_aldith_ask]
script:
  * You say it in words, like an order.
  brf_smith: How many?
  choice
    "One. You."
      brf_smith: How long?
    "Just the two of us, Aldith."
      brf_smith: And for how long would that be?
  choice
    "Let's see how it goes."
      brf_smith: I don't do work without a date on it. ...Oh, all right. I'll do this one.
    "As long as you like."
      brf_smith: That's what they said about the church railings.
  * Her ears are red. It could be the forge.
  brf_smith: Yes, then. Is that how it's done? You say it and I say yes? I thought there'd be more to it.
  heart aldith sweet
  heart aldith emote heart
  brf_smith: Come and fetch me after five. I'll wash. I'll wash my FACE, I'm not promising anything about the arms.


[script hrt_aldith_just]
script:
  brf_smith: Friends. Right.
  * She thinks about it. She nods, and hits you on the arm with her good hand.
  brf_smith: Good. I've got customers, and I've got Col. A friend I could do with. You know where the wall is.
  heart aldith friends


[script hrt_aldith_d1]
script:
  heart aldith meet
  * She has washed her face. There is a clear line round it, where she stopped.
  brf_smith: I didn't know what one brings. So I brought dinner, and a chisel.
  choice
    "What's the chisel for?"
      brf_smith: In case.
    "I brought a flower. It's not rust."
      * She puts it behind her ear, like Col. It falls into the river. The duck eats it.
      brf_smith: He's had that. Never mind. I saw it.
      heart aldith 1
  * Dinner is a pie. It is very good on one side. On the other side it is coal.
  brf_smith: I did it at the forge. I had it near the back, where it's "gentle".
  choice
    "It's good. I like the crust."
      brf_smith: That's not crust. Don't be polite, you'll break a tooth. Give the black half to the duck.
      * The duck looks at the black half and moves along the wall.
    "Aldith, you've forged it."
      * She laughs with her head back. People on the bridge turn round.
      brf_smith: It'll hold an edge, that will!
      heart aldith 2
  * You eat the good half between you, and drink out of the one cup. When it gets dark they light the bridge lamp, and she tells you what is wrong with the bracket.
  choice
    "It's the best bracket I ever saw."
      brf_smith: It's a disg... You're not looking at the bracket.
      * She has noticed. She goes red to the line, and then past it.
      heart aldith 2
    "Go on. What about the other bracket?"
      brf_smith: Don't get me STARTED on the other bracket.
      * You get her started. It takes an hour. You hold her bad hand the whole time, because it is cold, and she never says a word about that.
      heart aldith 2
  time 120


[script hrt_aldith_d2]
script:
  heart aldith meet
  brf_smith: I've got us something. It's the fair man. He's packed up, but he owes me for a wheel.
  * On the grass is a tall post with a bell on top, and a mallet. It is the strong-arm from the Spring Fair.
  brf_smith: You first. The trick is not to be clever.
  choice
    "Hit it as hard as I can."
      * It goes up past MILKMAID, past CARTER, and stops just under SMITH.
      brf_smith: That's not bad! That's a good deal better than Sergeant Oxley. Don't tell her. She thinks it's broken.
    "Ask her to show me how."
      * She stands behind you and puts your hands where they should be. She keeps hers there for a while.
      brf_smith: Then you just... Let it fall. It wants to.
      * You both let it fall. It rings.
      heart aldith 2
  brf_smith: My go.
  * She looks at her right hand. Then she takes the mallet in the left, spits, and swings. The bell comes off.
  * It goes over the bridge and into the water on the far side. Somewhere over there a man shouts.
  brf_smith: LEFT HANDED!
  * She throws her arms round you and lifts you off the ground. Then she notices that she is doing it. She does not put you down.
  brf_smith: I'm going to kiss you now. I'm telling you because you like to be told things. No, that's me. I like to be told things.
  choice
    "Go on, then."
      * It is quick, and a bit sideways, and tastes of smoke.
      heart aldith emote heart
    "On the cheek."
      * She kisses you on the cheek, so carefully that it leaves only a small black mark.
      heart aldith emote heart
  brf_smith: Right. Good. Who's going to pay for that bell?
  time 90


[script hrt_aldith_5]
script:
  * There is a sheet of paper on Aldith's knee. She is holding it a long way off.
  brf_smith: It's the lease. On the forge. It's up at midsummer, and they've put a line in it. "Fit to do the work." They want somebody to sign that I am.
  brf_smith: I can't sign that. It isn't true every day.
  choice
    "It's true most days. Sign it."
      brf_smith: I don't make things that are true most days.
      heart aldith 1
    "Tell them the truth. Who else would they get?"
      brf_smith: Nobody. Ha. They'd have to go to Highcalder for a horseshoe.
      heart aldith 3
    "I'll sign it. I've seen you hit a bell left-handed."
      * She holds out the paper before you have finished.
      brf_smith: Put "left-handed" in. I want that in.
      heart aldith 4
  brf_smith: I told Col.
  choice
    "What did he say?"
  * She rubs her nose with the back of her hand. It makes things worse.
  brf_smith: He said he KNEW. He's known since Candlemas. He's been getting up early to do the heavy bars, and he thought I hadn't noticed that they were done.
  brf_smith: I hadn't noticed. I thought I was having good mornings.
  choice
    "You don't notice much, do you?"
      brf_smith: No. I noticed you, though. It took me a while, but then I had you.
      heart aldith 3
    "He's a good boy."
      brf_smith: He's going to be better than me. Don't tell him till he's nineteen.
      heart aldith 3
  * You sit there until the fire is low. She has her head on your shoulder. It weighs about as much as an anvil.


[script hrt_aldith_5f]
script:
  * Aldith puts a hammer in your hand. It is a small one. The handle is new, and there is a W burnt into it, a little crooked.
  brf_smith: I had some ash left over. It's the wrong length for me.
  * It is exactly the right length for you.
  choice
    "You made me a hammer."
      brf_smith: I made a hammer. It's come out your size. These things happen.
    "Thank you, Aldith."
      brf_smith: Don't thank it, use it.
  brf_smith: I told Col about my wrist. He knew. He's been up at five doing the heavy bars since Candlemas, and I never noticed. I said to him, "Who else knows?" He said, "Just your friend with the lamp."
  brf_smith: He said it like that. Your friend. As if there was only one.
  choice
    "Is there only one?"
      brf_smith: There's the duck.
      heart aldith 4
    "I'm glad you've got him."
      brf_smith: So am I. If you tell him, I'll have that hammer back.
      heart aldith 4
  give iron_ingot 2


[script hrt_aldith_propose]
script:
  * You give her the shade. Your name is on one side of it, as neat as you could manage. The other side is empty.
  * Aldith turns it round. She looks at the seam. She looks at the wire.
  brf_smith: The wire's all right. Who did the wire?
  choice
    "Aldith. Read it."
      brf_smith: It says {wren}. And then there's nothing on the...
    "It isn't about the wire."
      brf_smith: What's it about, then? It's a lamp sh...
  * She stops. You can hear Col not breathing, somewhere behind a door.
  brf_smith: Is this an order?
  choice
    "Yes. One. For as long as it holds."
      heart aldith 2
    "It's a question."
      brf_smith: Oh. I'm worse at those.
  * She wipes her hand on her apron, and then on you. She writes ALDITH next to your name, with the tongue between her teeth. It goes uphill.
  brf_smith: There. No, wait. That's what you wanted, isn't it? I haven't just spoiled your lamp?
  choice
    "That's what I wanted."
      brf_smith: Good. YES, then. I should have said that first.
  heart aldith promise
  heart aldith emote heart
  brf_prentice: SHE SAID YES! SHE SAID YES, SHE'S...
  * Something falls over in there, and goes on falling over for some time.
  brf_smith: Let's do it soon. Before I've time to see what's wrong with the chapel hinges.


[script hrt_aldith_asks]
script:
  * Aldith has something behind her back. It is not a small thing. You can see it on both sides of her.
  brf_smith: I've been waiting for you to say something. Then Col said maybe you're waiting for ME to say something. Then I thought, we could be sixty.
  * She puts it down in front of you with a clang. It is a lampshade. It is made of iron.
  brf_smith: I know it's meant to be paper. Paper burns.
  * There are holes punched in it, hundreds of them, very small and even. They spell ALDITH. Next to that is a smooth place, and she is holding out a punch and a mallet.
  choice
    "Yes."
      * You do your name in holes. It takes a while. She holds the punch straight for you and says nothing about how you hit.
      heart aldith promise
      heart aldith emote heart
      brf_smith: Good. That's good. It'll throw it right across the street, that will. They'll be able to read us from the bridge.
    "I'm not ready, Aldith."
      brf_smith: Oh.
      * She picks the shade up again. She holds it against her front like a tray.
      brf_smith: No, that's all right. You've told me, in words. It's iron. It'll keep.
      heart aldith cool 5
    "No. I'm sorry."
      brf_smith: Right. Right you are.
      * She looks at the holes for a bit.
      brf_smith: It'd do for a colander.
      heart aldith cool 20


[script hrt_aldith_wed]
script:
  brf_smith: Now? Today? I've got a shoe to... No. No, the horse can wait.
  * Word gets round Brindleford in about the time it takes to say it. By noon there are people in the chapel, and by one there are people on top of other people.
  heart aldith feast
  brf_verity: Quiet, please. Would whoever brought the horse take the horse out.
  * Aldith is wearing a green dress. She has put her apron on over it. She sees you look, and takes it off, and does not know where to put it. Col takes it.
  brf_smith: I looked at the hinges.
  choice
    "And?"
      brf_smith: They're beautiful. I could cry. Whoever did them is dead three hundred years, and I'd like to shake his hand.
  run hrt_wed_words
  brf_verity: Aldith Brand. {wren}. You've written your names, both of you, yourselves? Nobody helped?
  brf_smith: Col told me how to spell it. No, he didn't. I'm nervous. I wrote it.
  * Sister Verity holds out the lamp with the shade on it.
  trace kindle
  if won
    fx flash
    * It lights, and there you both are on the chapel wall, as tall as the door. {wren}. ALDITH, going uphill.
  else
    fx flash
    * There is a bang. When people have finished ducking, the lamp is lit and the shade has a brown edge. The names are both there, on the wall, as tall as the door.
    brf_smith: That's my kind of lamp.
  brf_verity: Then whoever passes can read it. That's all there is to it, really. You may...
  heart aldith wed
  * Aldith has already kissed you. Someone cheers. It is Col, with an apron on his head.
  run hrt_wed_song
  * There is dancing in the street afterwards. Aldith dances the way she works. She goes at it, and things ring.
  heart aldith dance
  brf_smith: Am I leading?
  choice
    "Yes."
      brf_smith: Do you mind?
      * You do not mind.
    "I thought I was."
      brf_smith: We'll break something, then.
  heart aldith dance
  run hrt_wed_friends
  * Late in the evening you find her by the chapel door. She is swinging it to and fro with one finger. It does not make a sound.
  brf_smith: Come on. Let's go home. I've got to be up at five, and I want to see what that lamp does on MY wall.
  time 300
  heart aldith home


[script hrt_aldith_m1]
script:
  brf_smith: We're having words, you and me. About the tongs.
  choice
    "What about the tongs?"
  brf_smith: They go on the LEFT. They've gone on the left since my grandfather. This morning they were on the right.
  choice
    "I tidied up."
      brf_smith: I know you did! I couldn't find a thing! It was horrible!
    "Was it Col?"
      brf_smith: Col knows where the tongs go. Col would die first.
    "The right's nearer the fire."
      * She opens her mouth. She looks at the fire, and at the hook on the right.
      brf_smith: ...That's four steps. That's four steps I've been walking for twelve years.
      * She is quiet for the rest of the day. The tongs stay on the right.
      heart aldith 3
      end
  * You shout at each other about tongs for a while. It is quite a good argument. Halfway through you both forget who was for the left.
  brf_smith: Are you hungry? I'm hungry.
  heart aldith 1


[script hrt_aldith_m2]
script:
  brf_smith: Come here. Give me your boot.
  * She turns it over, takes six nails out of her mouth, and knocks them into the heel, one, two, three.
  brf_smith: You walk on the outside of your foot. I hear you coming up the street. There's a click, then a sort of a drag.
  choice
    "You listen for me?"
      brf_smith: I don't listen. I've got ears.
      * She gives you back the boot. She does not let go of it at once.
      brf_smith: It's quiet when you're off. Col sings, and it's still quiet.
      heart aldith 2
    "Now you won't hear me."
      brf_smith: I'll hear you. I've put them in so they'll ring.
      heart aldith 2


[script hrt_aldith_m3]
script:
  * There is a stranger's sword on the bench, in pieces. Aldith has laid the pieces out in order and is standing over them.
  brf_smith: That's Highcalder work. Good work. It came in with a carter. He didn't say whose it was. He said the man didn't need it back.
  choice
    "That won't be me."
      brf_smith: No. It won't. I'm going to see to it that it won't.
    "Why are you looking at it?"
      brf_smith: I'm looking for why it broke.
  * She picks up the piece next to the hilt and shows you a dark line in it, as thin as a hair.
  brf_smith: There. He couldn't have seen that. Whoever made it could have. Bring me what you fight with. Now, please. I don't care if you're in a hurry.
  * She goes over every inch of it with her thumb. It takes until the fire is nearly out. She does not find anything. She goes over it again.
  heart aldith 2


[script hrt_aldith_want]
script:
  if !hrt_aldith_want
    brf_smith: You get about. If you see a troll's moss, the grey stuff that grows on them, would you bring me some? It's for my hand. Sister Verity says it's nonsense, but she said it as if she'd tried it.
    choice
      "I'll keep an eye out."
        brf_smith: Don't go and pick a FIGHT for it. If one's lying about.
        set hrt_aldith_want
      "I don't pick moss off trolls."
        brf_smith: No. Fair enough. I wouldn't either.
        set hrt_aldith_want 2
  else
    * You give Aldith the moss. She smells it, and is sorry.
    take troll_moss
    brf_smith: That's foul. That's got to be good for something.
    * She ties it round her wrist with a strip of leather. Everybody moves a little further away from her.
    brf_smith: It's warm. Look at that, it's WARM. ...Did you have to hit one?
    choice
      "It was lying about."
        brf_smith: You're a bad liar. Thank you.
      "He'll grow more."
        brf_smith: Ha! He will, won't he.
    heart aldith 6
    set hrt_aldith_want 2


[script hrt_aldith_eve]
script:
  if rand < 34
    * You stay in. Aldith cooks, and then Aldith opens the windows, and then you both have bread and cheese.
    brf_smith: It said "a moderate fire". I don't know what that IS.
  elif rand < 50
    * You stay in. Col is sent to his mother's, with a cake. You play draughts with washers and nuts. Aldith cheats, and is so bad at it that you have to help her.
  else
    * You stay in. She takes the door off and hangs it again, because of a draught. Then you sit against it, side by side, and there is no draught.
  * The lamp puts both your names on the wall. One of them goes uphill.
  heart aldith sleep
  fx dark
  fx light
  * In the morning she is up before you. There is a hammer going next door, slowly, on the left.
  heal


[script hrt_aldith_part]
script:
  brf_smith: Say that again. I want to be sure I've got it.
  choice
    "I think we should stop, Aldith."
      * She nods. She goes on nodding for a while.
      brf_smith: I did wonder. I thought it might be the pie.
      choice
        "It wasn't the pie."
          brf_smith: No.
        "It was nobody's fault."
          brf_smith: Things do crack. You look for why, and there isn't a why. It's just where it was thin.
      if heart.aldith.love == 4
        * She takes the shade off the lamp, and finds the snips, and cuts it down the middle. She is careful about the names. She gives you the half with hers on it.
        brf_smith: That's how it's done, isn't it? You keep me and I keep you. Only not on the same wall.
      heart aldith part
      brf_smith: You can still use the fire. If it's lit. I'd rather you did.
    "Nothing. I'm tired. Forget it."
      brf_smith: Then go to bed! You had me frightened to death.

## the street


[bark hrt_aldith_1]
who = brf_smith
how = talk
when = heart.aldith >= 8 and heart.aldith.love != 5
script:
  You again! Good. Hold this.
  Mind that, it's hot. That too. It's all hot, to be honest.
  If you're after Col, he's gone for nails. If you're not, he's still gone for nails.
  Is that rust? On your buckle. No, let me look.

[bark hrt_aldith_2]
who = brf_smith
how = talk
when = heart.aldith >= 8 and heart.aldith.love != 5 and rain
script:
  Rain's good for me. Everything in the county will want a new hinge by Friday.

[bark hrt_aldith_3]
who = brf_smith
how = talk
when = heart.aldith >= 8 and heart.aldith.love != 5 and hour >= 17
script:
  I'm done for the day. If it's a horseshoe, it's tomorrow.

[bark hrt_aldith_4]
who = brf_smith
how = talk
when = heart.aldith >= 34 and heart.aldith.love != 5
script:
  Oh good, it's you. I'd got my customer face on.
  There's a stool. It's got one short leg. Lean to the left and it's fine.
  I was going to say something to you. It was about a hinge. It'll come back.
  Col says you're my favourite. I said I don't have favourites. He said "after me".

[bark hrt_aldith_5]
who = brf_smith
how = talk
when = heart.aldith >= 34 and heart.aldith.love != 5 and hurt
script:
  You're bleeding on my floor. Sit. SIT. Where's that rag?

[bark hrt_aldith_6]
who = brf_smith
how = talk
when = heart.aldith >= 34 and heart.aldith.love != 5 and heart.wanted >= 1
script:
  The sergeant's been asking about you. I said I only know you by your lantern.

[bark hrt_aldith_7]
who = brf_smith
how = talk
when = heart.aldith >= 34 and heart.aldith.love != 5 and heart.dish
script:
  Is that food? Did you cook that? On purpose?

[bark hrt_aldith_8]
who = brf_smith
how = talk
when = heart.aldith >= 34 and heart.aldith.love != 5 and fish_kinds >= 5
script:
  You sat by a river all day and hit nothing? And you LIKED it?

[bark hrt_aldith_9]
who = brf_smith
how = talk
when = heart.aldith.love >= 2 and heart.aldith.love <= 3
script:
  I told the anvil about you. I talk to the anvil. That isn't news.
  You look... Hm. I'll get it. Good. You look good. That's the word.
  I washed. See? Both arms.
  I dropped a hot shoe today, because I was thinking about you. You owe me a boot.
  Can you stay a bit? I've nothing to show you. Just stay a bit.

[bark hrt_aldith_10]
who = brf_smith
how = talk
when = heart.aldith.love == 3
script:
  I keep walking past that shade. It's a good shade. I'm not touching it.

[bark hrt_aldith_11]
who = brf_smith
how = talk
when = heart.aldith.love == 4
script:
  There you are. I heard the nails.
  I made you a hook. For your coat. It's next to my hook.
  Mind the step. I've fixed the step. Mind it anyway.
  I told a customer "we" today. We're closed, I said. It felt odd. I did it again.
  You left half a turnip in your pocket. I washed it. The coat, I mean. And the turnip.
  I've sharpened everything you left here. I also sharpened a spoon. I got carried away.
  Your chair's cold when you're off. I put a warm brick on it. It's not as good.
  Somebody asked what you do. I said lamps. He laughed. I've put his order at the bottom.
  I found your other sock. It was in the coal. Don't ask me, I only live here.
  I was thinking of you, and then I'd made a hundred nails.
  Col wants to know if you can fight a bear. I said, "Ask them." He says he daren't.
  I tried to sing. It was the goose one. The duck left.
  Sit on the anvil a minute. It's warm. No, the OTHER end.

[bark hrt_aldith_12]
who = brf_smith
how = talk
when = heart.aldith.love == 4 and hour < 10
script:
  Up already? There's porridge. The top's all right.
  Morning. I've been up since five. It's a lovely time, nobody wants anything.

[bark hrt_aldith_13]
who = brf_smith
how = talk
when = heart.aldith.love == 4 and hour >= 18
script:
  Sit down. No, properly. Boots off. I'll do the fire, you do nothing.
  The lamp's lit. I read us off the wall while I ate. It's still spelled right.

[bark hrt_aldith_14]
who = brf_smith
how = talk
when = heart.aldith.love == 4 and night
script:
  You're late. I'm not cross. I've straightened every nail in the shop, but I'm not cross.

[bark hrt_aldith_15]
who = brf_smith
how = talk
when = heart.aldith.love == 4 and rain
script:
  You're wet through. Stand by the forge. Turn round now and then, like a chicken.
  Listen to that on the roof. I did that roof. Not a drip.

[bark hrt_aldith_16]
who = brf_smith
how = talk
when = heart.aldith.love == 4 and snowing
script:
  Snow! Col's made a smith out of it. He gave it my nose. It's a disgrace.

[bark hrt_aldith_17]
who = brf_smith
how = talk
when = heart.aldith.love == 4 and foggy
script:
  I left the forge door open so you'd see the glow. You can't see your own feet out there.

[bark hrt_aldith_18]
who = brf_smith
how = talk
when = heart.aldith.love == 4 and hurt
script:
  Who did that? No, sit. You can tell me while I'm sewing. What did he LOOK like?
  That's deep. That's what the mail's FOR. I'll put another row on. Hold still.

[bark hrt_aldith_19]
who = brf_smith
how = talk
when = heart.aldith.love == 4 and heart.sword
script:
  Show me the edge on that sword. Who did this, a cow? Give it here.

[bark hrt_aldith_20]
who = brf_smith
how = talk
when = heart.aldith.love == 4 and heart.coat
script:
  You're still going out in that old coat? There's a hole in it you could post a cat through.

[bark hrt_aldith_21]
who = brf_smith
how = talk
when = heart.aldith.love == 4 and heart.light
script:
  Leather. Well, it's better than nothing. I've had a look at nothing, and it's thin.

[bark hrt_aldith_22]
who = brf_smith
how = talk
when = heart.aldith.love == 4 and heart.dish
script:
  You cooked! It smells of food! How do you get it to stop before it's black?

[bark hrt_aldith_23]
who = brf_smith
how = talk
when = heart.aldith.love == 4 and heart.burnt
script:
  You burned it too! Oh, I do love you. Give it here. That's not even bad.

[bark hrt_aldith_24]
who = brf_smith
how = talk
when = heart.aldith.love == 4 and fish_kinds >= 8
script:
  There's a fish in the quench bucket. It's alive. I've named it. You can't have it now.

[bark hrt_aldith_25]
who = brf_smith
how = talk
when = heart.aldith.love == 4 and heart.wanted >= 1
script:
  There's a paper with your face on it by the bridge. The nose is wrong. What did you DO?

[bark hrt_aldith_26]
who = brf_smith
how = talk
when = heart.aldith.love == 4 and rep.marginals >= 10
script:
  I know a set of picks when I see one. I won't ask. The third one's bent. Give it here.

[bark hrt_aldith_27]
who = brf_smith
how = talk
when = heart.aldith.love == 4 and rep.lodge >= 10
script:
  Bram's lot were in from the Lodge. They say you're good. I said I know. I shod you.

[bark hrt_aldith_28]
who = brf_smith
how = talk
when = heart.aldith.love == 4 and party corwin
script:
  Ser Corwin's mail is worse. He keeps it like that to upset me. I'm sure of it.

[bark hrt_aldith_29]
who = brf_smith
how = talk
when = heart.aldith.love == 4 and party brakka
script:
  Your Dvarrin friend moved my anvil a foot to the left. By herself. It's BETTER there.

[bark hrt_aldith_30]
who = brf_smith
how = talk
when = heart.aldith.love == 4 and aldric_dead
script:
  They rang the bell for the King. I didn't know him. I put the fire out anyway, for an hour.
  I'm making pikes. Nobody's asked me. I just thought we'd better have some.

[bark hrt_aldith_31]
who = brf_smith
how = talk
when = heart.aldith.love == 4 and plumes_lost and !crown_taken
script:
  You've got that look. Eat something first. The end of the world can wait for a pie.

[bark hrt_aldith_32]
who = brf_smith
how = talk
when = heart.aldith.love == 4 and crown_taken
script:
  If you're going up there, you're going in good steel. I'm not having you go in what you've got.
  Come back. That's the order. One, by when you like, but I want it back.

[bark hrt_aldith_33]
who = brf_smith
how = talk
when = heart.aldith.love == 4 and q.mq09 >= 10
script:
  Is it true there's nothing past the snow? What do you stand on? No. Don't tell me. Wear the boots.

[bark hrt_aldith_34]
who = brf_smith
how = near
when = heart.aldith >= 8 and heart.aldith.love != 5 and heart.aldith.love < 2
script:
  Lantern! Over here!
  Hey! How's that handle?

[bark hrt_aldith_35]
who = brf_smith
how = near
when = heart.aldith.love >= 2 and heart.aldith.love <= 3
script:
  {wren}! I've washed!
  Oh. You're here. I've got soot on me. Have I got soot on me?

[bark hrt_aldith_36]
who = brf_smith
how = near
when = heart.aldith.love == 4
script:
  That's the click. I knew that was the click!
  There's my {wren}. Mind the coal.

[bark hrt_aldith_37]
who = brf_smith
how = near
when = heart.aldith.love == 5
script:
  Oh. Hello. The fire's lit, if you need it.
