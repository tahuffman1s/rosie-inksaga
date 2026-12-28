# What the party talks about on the way (`where = road`: the Talk button) and in the evening
# at an inn or a camp (`where = inn`). A talk is heard once. Everyone who speaks in it has to
# be in the party; `when =` says from when on it makes sense. Short, and in plain words
# (docs/VOICE.md). They are tried in the order of their ids.

[chat a01_corwin_armour]
where = road
when = corwin_joined
script:
  corwin: You keep looking at my armour, lamplighter.
  choice
    "Does it still fit?"
      corwin: It fits. It just takes longer to put on.
    "It's very rusty."
      corwin: So am I. We match.
    "You should clean it."
      corwin: I did clean it. This is clean.

[chat a02_corwin_lamps]
where = inn
when = corwin_joined
script:
  corwin: You lit every lamp in this room. You know we have to pay for the oil?
  choice
    "Sorry. Habit."
      corwin: Leave them. I slept in the dark for nine years. This is nicer.
    "I like to see who comes in."
      corwin: Good. That's a soldier's answer. Who taught you that?
      * You think of Osric. He always sat facing the door.

[chat a03_saffi_corwin_grammar]
where = road
when = saffi_joined
script:
  saffi: Ser Corwin, in the last fight you shouted "Behind me, all of you lot."
  corwin: And?
  saffi: "All of you" or "you lot". Not both.
  corwin: Did you get behind me?
  saffi: ...Yes.
  corwin: Then it worked.

[chat a04_saffi_lists]
where = road
when = saffi_joined
script:
  saffi: I've made a list of everything that could kill us today.
  choice
    "How long is it?"
      saffi: Two pages. I wrote small.
    "Please don't read it to me."
      saffi: Fine. But look out for number seven.
    "Am I on it?"
      saffi: Only under "lamp oil".

[chat a05_saffi_home]
where = inn
when = saffi_joined and !saffi_revealed
script:
  saffi: Did you have your own room, in Hollowmere?
  choice
    "Half a room. The other half was oil cans."
      saffi: That sounds nice. I mean it. My room was so big that it echoed.
    "Why do you ask?"
      saffi: No reason. I'm collecting facts. Good night.
  * She turns over quickly and pretends to sleep.

[chat a06_corwin_saffi_sleep]
where = inn
when = saffi_joined
script:
  saffi: You snore, Ser Corwin.
  corwin: I don't.
  saffi: I timed it. Eleven snores a minute.
  corwin: You should have been asleep.
  saffi: I WANTED to be asleep.

[chat a07_corwin_greywatch]
where = inn
when = q.mq01 >= 80
script:
  corwin: I knew some of those men at Greywatch. Not their names. I couldn't remember one of their names.
  choice
    "That wasn't your fault. It was the Fading."
      corwin: Maybe. But I used to be proud of knowing every name.
    "Tell me what you do remember."
      corwin: One of them kept a hen on the wall. Against the rules. He gave me an egg every Sunday, so that I wouldn't see it.
      corwin: Huh. I'd forgotten that until now.

[chat a08_knife]
where = road
when = q.mq01 >= 50
script:
  saffi: Can I see your knife again? The Stylus?
  * You hold it out. She leans in close, but she does not touch it.
  saffi: It has no maker's mark. Every blade has a maker's mark.
  choice
    "Osric said to keep it dry."
      saffi: He said that? This might be the most important object in the kingdom, and he said keep it dry?
    "Maybe the maker was shy."
      saffi: That is not a theory. But I'll write it down.

[chat b01_rain]
where = road
when = rain and corwin_joined
script:
  corwin: Rain.
  choice
    "You don't like it?"
      corwin: You try wearing forty pounds of iron in it.
    "It's only water."
      corwin: So is the sea.

[chat b02_rain_saffi]
where = road
when = rain and saffi_joined
script:
  saffi: In Zahirat it rains four days a year. Everyone goes out in the street and stands in it.
  choice
    "Do you want to stand in it now?"
      saffi: ...Just for a minute. Hold my book.
    "We have to keep moving."
      saffi: I know. I can walk and enjoy it.

[chat b03_snow]
where = road
when = snowing and brakka_joined
script:
  brakka: Snow! HA! It's like the sky is throwing gravel, but soft.
  choice
    "Haven't you seen snow before?"
      brakka: I've lived a hundred years inside a mountain. I've seen it on a painting.
    "You're about to throw some at me."
      brakka: I would never. Turn around.

[chat b04_fog]
where = road
when = foggy
script:
  corwin: Stay close. In fog like this I once led thirty men in a circle for a whole day.
  choice
    "What happened?"
      corwin: We found our own footprints and nearly attacked them.
    "I have a lamp."
      corwin: Then walk in front. If you fall down a hole, shout.

[chat b05_night]
where = road
when = night and outdoors and saffi_joined
script:
  * It is late. The windows are lit, and the road is dark.
  saffi: Who lights the lamps in Hollowmere now?
  choice
    "I don't know."
      saffi: Then we should finish this and go back. Somebody should know.
    "Edda said she would try."
      saffi: Good. I didn't like to think of it dark.

[chat b06_fishing]
where = road
when = outdoors and saffi_joined and !taught_fishing
script:
  * There are rings on the water. Something is eating flies out there.
  choice
    "We could catch that."
      * You cut a long branch, tie a line to it and hold it over the water. Something takes the bread and leaves the hook.
    "Leave it be."
      * You leave it be for about a minute. Then you cut a long branch and tie a line to it.
  set taught_fishing

[chat b07_brakka_fishing]
where = road
when = brakka_joined
script:
  brakka: You're looking at that water again.
  choice
    "I might fish."
      brakka: So you want to stand still, for an hour, for a thing we could buy.
    "It's peaceful."
      brakka: It's WET.

[chat c01_elowen_steps]
where = road
when = elowen_joined
script:
  elowen: You walk quietly, {wren}. For a human.
  choice
    "Thank you."
      elowen: You are welcome. Ser Corwin does not walk quietly.
      if party corwin
        corwin: I heard that.
        elowen: I know. You were meant to.
    "I grew up lighting lamps before dawn. I didn't want to wake people."
      elowen: That is a kind reason. Most quiet people are only hunting.

[chat c02_elowen_hand]
where = inn
when = elowen_joined
script:
  * Elowen holds her arm close to the candle. The writing on her skin stops above the wrist.
  elowen: It has not moved since last week. I check it each night.
  choice
    "Does it hurt?"
      elowen: No. I would prefer it if it did. Then I would notice when it moves.
    "I'll check it with you."
      elowen: ...I would like that. Yes. Tomorrow, then, at the same time.

[chat c03_elowen_saffi]
where = road
when = elowen_joined and saffi_joined
script:
  saffi: Elowen, how old are you exactly?
  elowen: Two hundred and ten.
  saffi: So when the Athenaeum was built, you were...
  elowen: A child. I remember the noise. We complained about it for forty years.
  saffi: That's in our history book! "Unknown persons complained."
  elowen: I was a known person. I signed my name.

[chat c04_mother]
where = inn
when = q.mq02 >= 100
script:
  elowen: I had a letter from my mother.
  choice
    "How is she?"
      if jars_smashed
        elowen: Sad, some days. She remembers all of it now. She writes that it is better to be sad and to know why.
      else
        elowen: She writes that the weather is nice. She wrote that last time as well.
    "You don't have to tell us."
      elowen: I know. That is why I can.

[chat c05_brakka_law]
where = road
when = brakka_joined
script:
  brakka: I'm writing a complaint about that last monster.
  choice
    "Who will you send it to?"
      brakka: Its mother.
    "It's dead, Brakka."
      brakka: That's no excuse for bad manners.

[chat c06_brakka_corwin]
where = inn
when = brakka_joined and corwin_joined
script:
  brakka: That sword of yours, Ser Knight. It has a crack in it as long as my thumb.
  corwin: It's had that crack for ten years.
  brakka: Give it here. I'll have it mended by breakfast.
  corwin: It was cracked at Greywatch. I'd rather keep it.
  * Brakka looks at the sword for a while, and gives it back.
  brakka: Then I'll just make the crack stronger.

[chat c07_brakka_stairs]
where = road
when = brakka_joined and elowen_joined
script:
  elowen: Brakka, you are humming.
  brakka: It's a digging song. There are ninety verses.
  elowen: What is it about?
  brakka: A hole.
  elowen: And the other eighty-nine verses?
  brakka: It gets deeper.

[chat c08_three_plumes]
where = inn
when = plume_leaf and plume_stone and plume_dawn and !plumes_lost
script:
  * You put the Plumes side by side on the blanket. They are only feathers. They are also a little warm.
  choice
    "They look so ordinary."
      * Nobody answers. After a while you wrap them up again, one by one.
    "I'll take the first watch tonight."
      * You sit with the Plumes in your lap and your back to the wall until the sky gets light.

[chat c09_saffi_aunt]
where = inn
when = saffi_revealed
script:
  saffi: I should have told you all who I was. Right at the start.
  choice
    "You had your reasons."
      saffi: I had one reason. I wanted to be good at something without being somebody's niece.
      saffi: And I am. So that worked, at least.
    "Do we have to call you Highness?"
      saffi: If you ever do, I will set fire to your hat.
    "Yes. You should have."
      saffi: ...Yes. I'm sorry. I won't do it again.

[chat d01_nib_third]
where = road
when = nib_joined
script:
  nib: Nib has counted everyone's pockets.
  choice
    "Nib. Give it back."
      nib: Nib only counted! Mostly.
      * Your comb is back in your pocket. You had not noticed it was gone.
    "How many are there?"
      nib: Forty-one. The knight has nine and there is nothing in any of them.

[chat d02_nib_song]
where = inn
when = nib_joined
script:
  nib: Nib made a song about today. "The road was long, the soup was thin, the lamp-person let the beetle in."
  choice
    "I didn't know it was in there."
      nib: That is the second verse.
    "Sing it again."
      * He sings it four more times. By the end, everybody knows it.

[chat d03_nib_brakka]
where = road
when = nib_joined and brakka_joined
script:
  brakka: Where's my small hammer?
  nib: Which small hammer?
  brakka: The one that was here before you sat down.
  nib: Maybe it went for a walk.
  brakka: Nib.
  nib: It is back now. It had a lovely walk.

[chat d04_nib_mother]
where = inn
when = q.mq05 >= 100
script:
  * Nib is awake. He is saying something quietly, over and over. It is a list of names.
  choice
    "Who are they?"
      nib: Lily-houses. Every house had a name. Nib says them so that somebody has said them.
      nib: You can go to sleep. Nib is only at number twelve.
    "Teach me some."
      nib: ...Wet Doorstep. Aunt's Mistake. The One With The Good Roof.
      * You learn twelve before you fall asleep.

[chat d05_corwin_sea]
where = road
when = has_ship and corwin_joined
script:
  corwin: I don't like boats.
  choice
    "Can you swim?"
      corwin: In this? I can sink. I'm very good at sinking.
    "We'll keep you away from the edge."
      corwin: On a boat, lamplighter, it's all edge.

[chat d06_saffi_nib]
where = inn
when = nib_joined and saffi_joined
script:
  saffi: "I am hungry." Say it, Nib. "I".
  nib: Nib is hungry.
  saffi: It's one letter! It's the shortest word there is!
  nib: Then nobody will notice that it is missing.

[chat d07_moon]
where = road
when = night and fullmoon and outdoors
script:
  * The moon is full. You can see your own shadow on the road.
  choice
    "Osric used to turn the lamps down on nights like this."
      * To save oil, he said. But he always stood outside for a while and looked up.
    "At least we can see where we're going."
      * You walk a little faster.

[chat e01_after_calder]
where = inn
when = q.mq07 >= 100
script:
  corwin: I keep thinking about Hesper Lune.
  choice
    "She betrayed us."
      corwin: She did. And then she stood in a gate alone so that we could run. I don't know how to add that up.
      corwin: I don't think I have to.
    "She saved us."
      corwin: At the end. It's never too late for that. I've had to believe it myself.

[chat e02_mari_dog]
where = road
when = mari_joined
script:
  mari: I saw another dog this morning. It looked at me, and its whole back half moved.
  choice
    "That means it was happy."
      mari: To see me? But we had not been introduced.
    "Did you pet it?"
      mari: Is that allowed?
      mari: I shall do so at the very next dog.

[chat e03_mari_bread]
where = inn
when = mari_joined
script:
  mari: This is bread. It is warm. It was made today, by a person who is asleep upstairs.
  choice
    "Do you like it?"
      mari: I have read about it for two thousand years. The books did not say that it makes a noise when you break it.
    "Have mine too."
      mari: You are generous. I shall not forget it. I do not forget things.

[chat e04_mari_saffi]
where = road
when = mari_joined and saffi_joined
script:
  saffi: So in Asterane you had books that nobody here has ever read.
  mari: Nine hundred thousand.
  * Saffi stops walking. She has to sit down for a moment.
  mari: Is she ill?
  choice
    "She's just thinking about the books."
      mari: Ah. Then I shall sit down also.
    "Tell her they were bad books."
      mari: They were very good books.
      * Saffi lies down.

[chat e05_mari_nib]
where = inn
when = mari_joined and nib_joined
script:
  mari: Your village was on our side for many years. I used to walk past it. There was a bell.
  nib: ...You heard the bell?
  mari: Every evening. It was a little out of tune.
  nib: Yes. Yes! It WAS out of tune! Nib said so in the song and nobody believed it!

[chat e06_osric]
where = inn
when = q.mq08 >= 30 and corwin_joined
script:
  corwin: So that was your Osric.
  choice
    "What did you think of him?"
      corwin: He asked me if I'd eaten. In the middle of the end of the world. I liked him.
    "He looked thinner."
      corwin: He was asking the others the same thing about you.

[chat f01_last_road]
where = road
when = q.mq09 >= 10
script:
  * The road goes on ahead of you. Further off it is only white.
  corwin: When this is over, I'm going to mend that fence in Brindleford. I left it half done.
  choice
    "I'll hold the posts."
      corwin: You will. And you'll complain about it. I look forward to that, {wren}.
      * He used your name. He does not seem to have noticed.
    "Build a gate instead."
      corwin: Hm. A gate. That's not bad.

[chat f02_before]
where = inn
when = q.mq09 >= 60
script:
  * Nobody can sleep. One by one everyone comes back to the fire.
  choice
    "Is anyone afraid?"
      * Every hand goes up. Then somebody laughs, and it is easier.
    "Tell me a story. Any story."
      * They all start at once. It takes a long time, and it is a good night.

[chat f03_elowen_warm]
where = inn
when = q.mq09 >= 10 and elowen_joined
script:
  elowen: I once told you that your people burn quickly, and that I envied the warmth.
  choice
    "I remember."
      elowen: I do not envy it now. I have been standing next to it.
    "You were bleeding on a root at the time."
      elowen: YOU were bleeding on the root. It was a very old root.

[chat g01_plus]
where = road
when = q.mq01 >= 40 and corwin_joined
script:
  corwin: I've got a question, lamplighter. When we fight, you always seem to know what I'll do next.
  choice
    "You always do the same thing."
      corwin: It always works.
    "I watch your feet."
      corwin: Good. Watch everyone's feet. The face lies.
