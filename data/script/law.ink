# The law: what people shout, how a guard stops you, and prison. Used by src/game/crime.rs.
# `law_guard` is whichever guard it is; {fine} and {bribe} are sums. In the lists of lines
# the name in quotes says whose line it is: "guard" "child" "elder" "folk" (anyone).
# law_stop_<country or any>_<small mid big>_<n>: how the talk begins. Small is under 150,
# big is from 1000 when somebody is dead (law_killed). law_times: how often they were stopped, with this one.

[npc law_guard]
name = Guard
sprite = char.guard
face = face.folk.guard.2

# ---------------------------------------------------------------- shouts

[script law_shout_theft]
script:
  "folk": Hey! Put that back!
  "folk": That isn't yours!
  "folk": Thief! Somebody! Thief!
  "folk": I can see you, you know.
  "folk": What are you doing in there?
  "folk": Oh no you don't.
  "elder": I'm old, not blind.
  "elder": My sister bought me that!
  "elder": Your mother would be ashamed.
  "child": Mum! They're taking things!
  "child": I'm telling.
  "child": You're not allowed in there. I'm not either.
  "guard": Oi. Hands where I can see them.
  "guard": You. Stay right there.
  "guard": Really? In front of me?

[script law_shout_pocket]
script:
  "folk": That's my purse!
  "folk": Get your hand out of there!
  "folk": Check your pockets, everyone!
  "folk": Pickpocket! That one there!
  "elder": There's nothing in it but a hanky!
  "elder": I felt that!
  "child": They had their hand in there! I saw!
  "guard": Whose pocket was that? Not yours.
  "guard": I've got you. Don't run, I hate it when they run.

[script law_shout_lock]
script:
  "folk": That's not your door.
  "folk": Have you lost your key? No. You haven't.
  "folk": Get away from that lock!
  "elder": We used to leave them open. Look at us now.
  "child": Can you teach me that?
  "guard": Step away from the lock.
  "guard": That's locked for a reason.

[script law_shout_assault]
script:
  "folk": Guards! Guards!
  "folk": Stop it! What did they do to you?
  "folk": Somebody get the watch!
  "folk": Get back! Get inside!
  "elder": Leave them alone!
  "child": Mum!
  "guard": Put it down! Now!
  "guard": Weapons! Over here!

[script law_shout_murder]
script:
  "folk": They're dead! They killed them!
  "folk": Oh no. Oh no, no.
  "folk": Don't come near me!
  "elder": I've known them forty years.
  "child": Why aren't they getting up?
  "guard": Man down! Close the gate!

# ---------------------------------------------------------------- people who are threatened

[script law_threat]
script:
  "folk": Is that out for me?
  "folk": What do you want? I've got nothing.
  "folk": Put that away. Please.
  "folk": We're just standing here. Aren't we?
  "folk": I've got children at home.
  "elder": Go on, then. My knees hurt anyway.
  "elder": I've seen a bigger one than that.
  "guard": Think about it. I'll give you to three.
  "guard": I'm paid by the day. Don't make this my day.
  "guard": You really want to?

[script law_yield]
script:
  "folk": Enough! Enough. You win.
  "folk": Stop. I can't... stop.
  "folk": What was that for?
  "elder": Are you proud of yourself?
  "guard": All right. All right! Give me a moment.
  "guard": That was my good shoulder.

[script law_down]
script:
  "folk": Go away.
  "folk": Not now. I can't get up.
  "folk": Haven't you done enough?
  "elder": I'm waiting for my breath to come back.
  "guard": I'll be up in a minute. You'd better not be here.

[script law_grudge]
script:
  "folk": You. I've still got the bruise.
  "folk": Keep your hands where I can see them this time.
  "folk": I'm only talking to you because I have to.
  "elder": Oh, it's you. Stand further off.
  "guard": I should lock you up for last time. My captain says no.

[script law_after]
script:
  corwin: They weren't even armed. Did you see that? They weren't armed.
  corwin: I'm not carrying your pack today.
  saffi: You could have taken the purse and gone. That's all you had to do.
  saffi: Three things. No. One thing. Why?
  elowen: I could have helped them, if you had let me near.
  elowen: What was their name? Does anyone know?
  brakka: I'll have to write that down, you know. It goes on my tags too.
  brakka: Who tells the family? You do. I'm not doing it.
  nib: Nib did not like that one.
  nib: Nib will walk at the back for a while.
  mari: Did they do something? I didn't see them do anything.
  mari: Can we go? People are looking at us.

# ---------------------------------------------------------------- a guard stops you

[script law_stop_any_small_1]
script:
  law_guard: Stop a minute. No, you. With the face.
  law_guard: There's a fine on you. {fine} gold. I didn't make it up, it's written here.

[script law_stop_any_small_2]
script:
  law_guard: Before you say it wasn't you, I've been on my feet since five.
  law_guard: It's {fine} gold.

[script law_stop_any_small_3]
script:
  law_guard: Ah. I hoped you'd go the other way.
  law_guard: Now I have to do something about it. {fine} gold, please.

[script law_stop_any_mid_1]
script:
  law_guard: That's them. That's the one on the list.
  law_guard: {fine} gold. I've had to write this out three times, and my hand hurts.

[script law_stop_any_mid_2]
script:
  law_guard: Don't run. I'd have to run too, and I've just eaten.
  law_guard: You owe {fine} gold, and I've got a list of what for.

[script law_stop_any_big_1]
script:
  law_guard: Stay there. Don't come any closer.
  law_guard: Somebody's dead. There's {fine} gold on your head, and I knew them.

[script law_stop_any_big_2]
script:
  law_guard: I've been hoping it wouldn't be me who found you.
  law_guard: It's {fine} gold for what you did. Or you come with me. I don't mind which.

[script law_stop_caldermark_small_1]
script:
  law_guard: In the King's name, and so on. You know the rest.
  law_guard: {fine} gold and we can both go home.

[script law_stop_caldermark_small_2]
script:
  law_guard: Morning. Evening. Whatever it is.
  law_guard: Somebody came to the gatehouse about you. Took me an hour to calm them down. {fine} gold.

[script law_stop_caldermark_mid_1]
script:
  law_guard: They've drawn you, you know. It's up by the gate. They got the nose wrong.
  law_guard: {fine} gold to the Crown, or a cell.

[script law_stop_caldermark_big_1]
script:
  law_guard: Hands out. Both of them.
  law_guard: They're burying somebody on Friday because of you. The Crown wants {fine} gold, and I'd rather it was the cell.

[script law_stop_thornwald_small_1]
script:
  law_guard: You were heard. You all think that trees are quiet.
  law_guard: The Wardens ask {fine} gold. I'd pay, it saves a lot of talking.

[script law_stop_thornwald_small_2]
script:
  law_guard: I've been behind you since the bridge.
  law_guard: Do you know why? I'll tell you. {fine} gold.

[script law_stop_thornwald_mid_1]
script:
  law_guard: I'll have this on my arm for four hundred years, the day I stopped you. I hoped for something nicer there.
  law_guard: {fine} gold.

[script law_stop_thornwald_big_1]
script:
  law_guard: We said their name last night, all of us, at the Glade.
  law_guard: It's {fine} gold by the law. Say something, or put your hands out.

[script law_stop_deepholds_small_1]
script:
  law_guard: Halt! Under article nine, or eleven, one of those. Halt anyway!
  law_guard: {fine} gold. You can have a receipt. It's quite heavy.

[script law_stop_deepholds_small_2]
script:
  law_guard: Name? Never mind, I've got it. It's been carved already, and carving isn't cheap.
  law_guard: {fine} gold, and that includes the chisel work.

[script law_stop_deepholds_mid_1]
script:
  law_guard: Do you know how long it takes to read out all of these? I had to sit down.
  law_guard: {fine} gold. Pay it, and I'll strike them off one by one.

[script law_stop_deepholds_big_1]
script:
  law_guard: There's a wall for people like you. We put the name on it, and nobody speaks to it.
  law_guard: {fine} gold blood price. That's the law. I'd have asked for more.

[script law_stop_qasreth_small_1]
script:
  law_guard: One moment, please. You are on a form.
  law_guard: Two copies. {fine} gold here, and you sign there.

[script law_stop_qasreth_small_2]
script:
  law_guard: Come into the shade. I'm not doing this in the sun.
  law_guard: You've broken a law. A little one. {fine} gold.

[script law_stop_qasreth_mid_1]
script:
  law_guard: I have eleven complaints about you, and all of them were read to me aloud.
  law_guard: {fine} gold. I beg you. Pay it, and let me put these down.

[script law_stop_qasreth_big_1]
script:
  law_guard: The Calligarch signed this one herself. Look, the ink's still wet.
  law_guard: {fine} gold for a life. Or you come with me now, and no talking.

[script law_stop_coast_small_1]
script:
  law_guard: Oh, come on. It's fish day.
  law_guard: All right. {fine} gold to the harbour, and I go and eat.

[script law_stop_coast_small_2]
script:
  law_guard: We're not strict here. You have to work quite hard to get a fine. Well done.
  law_guard: {fine} gold.

[script law_stop_coast_mid_1]
script:
  law_guard: The Harbourmoot talked about you for two hours. They never talk about anything for two hours.
  law_guard: {fine} gold. They voted.

[script law_stop_coast_big_1]
script:
  law_guard: I had to go round and tell the family. They asked me if I wanted to sit down.
  law_guard: {fine} gold. And don't smile at me.

[script law_stop_isles_small_1]
script:
  law_guard: You got SEEN? On this island? With all of us at it?
  law_guard: That's the fine. {fine} gold for being bad at it.

[script law_stop_isles_small_2]
script:
  law_guard: There's one rule here. Not from each other. It's painted on the wall in the tavern.
  law_guard: I know, it's behind the barrels now. {fine} gold.

[script law_stop_isles_mid_1]
script:
  law_guard: Half the Rest wants a word with you. I said I'd go first, because I'm polite.
  law_guard: {fine} gold in the pot, and I'll tell them you cried.

[script law_stop_isles_big_1]
script:
  law_guard: That was one of ours. We drank with them on Tuesday.
  law_guard: {fine} gold to the widow. Or there's a hole with bars on it.

[script law_stop_gloamfen_small_1]
script:
  law_guard: Glub, glub, what has it got in its pockets? No, don't show me. Too much paper.
  law_guard: It pays {fine} gold, and this one goes back to sitting down.

[script law_stop_gloamfen_small_2]
script:
  law_guard: This one was asleep. Now this one is awake, and it is your fault.
  law_guard: {fine} gold.

[script law_stop_gloamfen_mid_1]
script:
  law_guard: Everybody laughed about the first one. The second was quite funny. This is a lot of them now.
  law_guard: {fine} gold, says the Mayor. He wasn't laughing.

[script law_stop_gloamfen_big_1]
script:
  law_guard: I am not joking today.
  law_guard: Somebody is dead, and I want {fine} gold for the children. Or the cell. I mean it.

[script law_stop_pale_small_1]
script:
  law_guard: There are a few hundred people left up here, and you steal from them.
  law_guard: {fine} gold. It goes on firewood.

[script law_stop_pale_small_2]
script:
  law_guard: My fingers are too cold to write this down. So let's be quick.
  law_guard: {fine} gold.

[script law_stop_pale_mid_1]
script:
  law_guard: The captain read it out at supper. All of it. The soup went cold.
  law_guard: {fine} gold, and I'd eat somewhere else tonight.

[script law_stop_pale_big_1]
script:
  law_guard: We lose people every week, and now we lose them to you too.
  law_guard: {fine} gold. I'm so tired. Just do what I say.

[script law_stop_verso_small_1]
script:
  law_guard: I haven't stopped anybody in years. I had to look up how it goes.
  law_guard: Stop. That's the first bit. Then you give me {fine} gold.

[script law_stop_verso_small_2]
script:
  law_guard: Not even we get robbed much. What is there to take?
  law_guard: Somebody minded, though. {fine} gold.

[script law_stop_verso_mid_1]
script:
  law_guard: They've lost everything once already. And then you come through.
  law_guard: {fine} gold, please.

[script law_stop_verso_big_1]
script:
  law_guard: I didn't know people could die over here. Now I know.
  law_guard: {fine} gold. I don't know what else to ask for.

[script law_ask]
script:
  if law_times == 2
    law_guard: And it's you again, isn't it?
  elif law_times == 5
    law_guard: I should get you your own page.
  elif law_times >= 8 and rand < 30
    law_guard: How's the family? Never mind. Let's get on.
  choice
    "Here. {fine} gold." if law_can_pay
      run law_paid
    "All right. Lock me up."
      run law_go
    "I never touched anything." if law_can_talk
      law talk
      run law_talked
    "There's {bribe} in this purse. You found it." if law_can_bribe
      law bribe
      run law_bribed
    "Get out of my way."
      run law_fight

[script law_ask_again]
script:
  choice
    "Fine. {fine} gold." if law_can_pay
      run law_paid
    "Lock me up, then."
      run law_go
    "Get out of my way."
      run law_fight

[script law_paid]
script:
  if law_hot
    law_guard: And the things that aren't yours. On the wall there. All of them.
  law pay
  if rand < 34
    law_guard: Thank you. You wouldn't believe how rarely that happens.
  elif rand < 50
    law_guard: ...eight, nine, and that's all of it. Mind how you go.
  else
    law_guard: Right. I never want to see you again. In a nice way.

[script law_go]
script:
  if law_sum >= 1000
    law_guard: Walk in front of me. Slowly.
  elif rand < 50
    law_guard: Oh. Good. It's this way. Watch the step, it's loose.
  else
    law_guard: Really? Most people make me ask twice. Come on, then.
  law prison

[script law_talked]
script:
  if law_ok
    if rand < 34
      law_guard: ...They did say the thief was taller. Go on. Go.
    elif rand < 50
      law_guard: You know what? It's nearly the end of my shift. I didn't see you.
    else
      law_guard: The one who told me is always wrong about everything. Off you go.
  else
    if rand < 34
      law_guard: That's what the last one said. And he was still holding the ham.
    elif rand < 50
      law_guard: Three people saw you. One of them is my aunt.
    else
      law_guard: No. Nice try. Again.
    run law_ask_again

[script law_bribed]
script:
  if law_ok
    if rand < 50
      law_guard: So I did. I'd better look after it. You'd better be somewhere else.
    else
      law_guard: Look at that. My roof needs mending, too. Good day to you.
  else
    if rand < 50
      law_guard: Pick that up. My mother lives in this town.
    else
      law_guard: No. I took one once, and I couldn't sleep.
    run law_ask_again

[script law_fight]
script:
  if rand < 34
    law_guard: And it was such a quiet day. TO ME!
  elif rand < 50
    law_guard: I've got a bad back, you know. All right. Come here.
  else
    law_guard: Don't. Oh, you're doing it.
  law resist

# ---------------------------------------------------------------- prison

[npc law_warder]
name = Warder Gudgeon
sprite = char.guard
face = face.folk.guard.0
move = asleep
script:
  if law_open
    * He snores.
  else
    * Warder Gudgeon is asleep at the table, with his cheek on the visitors' book.

[npc law_cellmate]
name = Old Harl
sprite = char.elder_m
face = face.folk.elder_m.3
script:
  if law_open
    if rand < 50
      law_cellmate: Me? No. It's dumplings tomorrow.
    else
      law_cellmate: Pull it to behind you. There's a draught.
  elif !law_harl_met
    set law_harl_met
    law_cellmate: That one's yours. This one's mine. I've had it since the spring, the straw knows me.
    law_cellmate: Did they take your bag? They do that. It goes in the chest across the way. They never look in your boots, though. Eleven times I've been in, and never once in the boots.
    choice
      "What would I keep in my boots?"
        law_cellmate: Feet. And I had a bent wire once, for the door. It's a very old door.
      "Eleven times?"
        law_cellmate: Twelve. I forgot Zahirat. They had a fountain.
    law_cellmate: Gudgeon there sleeps like a log. If you walk like a cow he wakes up. I walk on the outside of my feet, like this. See? Nothing.
    set taught_sneak
  elif rand < 25
    law_cellmate: What are you in for? No, let me guess. ...Goose.
  elif rand < 33
    law_cellmate: Gudgeon talks in his sleep. He's got a sister called Pru, and she's not speaking to him.
  elif rand < 50
    law_cellmate: They're all the same, these places. Somebody must have sold them the one drawing.
  else
    law_cellmate: Go on, lie down. It goes quicker with your eyes shut.

[script law_in]
script:
  scene rise law_warder
  if law_carried
    * Somebody drops you on straw.
    law_warder: That one's heavy. Who's got the book? Name... name... I'll put "ditto".
  else
    law_warder: Bag, please. Thank you. You get it back when you go. Mind your head, everybody hits their head.
  if party saffi and rand < 50
    saffi: I know this lock. It's older than I am.
  elif party brakka and rand < 50
    brakka: That is terrible masonry. I'm not staying in here without saying so.
  elif party corwin and rand < 50
    corwin: I used to have the keys to one of these.
  elif party nib and rand < 50
    nib: Nib has slept in worse. Nib has PAID for worse.

[script law_in_caldermark]
script:
  if law_days == 1
    law_warder: One day, by order of the Crown. There's soup at noon. It was soup yesterday, too.
  else
    law_warder: {days} days, by order of the Crown. There's soup at noon. You'll get to know it.

[script law_in_thornwald]
script:
  if law_days == 1
    law_warder: One day, the Wardens say. The roots grow in through that wall. Don't pull them, they've complained.
  else
    law_warder: {days} days, the Wardens say. The roots grow in through that wall. Don't pull them, they've complained.

[script law_in_deepholds]
script:
  if law_days == 1
    law_warder: One day. You can appeal. The form is a stone about so big, and you need two people to lift it.
  else
    law_warder: {days} days. You can appeal. The form is a stone about so big, and you need two people to lift it.

[script law_in_qasreth]
script:
  if law_days == 1
    law_warder: One day. Sign here for the cell. And here for the blanket. There is no blanket, but you have to sign for it.
  else
    law_warder: {days} days. Sign here for the cell. And here for the blanket. There is no blanket, but you have to sign for it.

[script law_in_coast]
script:
  if law_days == 1
    law_warder: One day. If your feet get wet at high tide, bang on the bars.
  else
    law_warder: {days} days. If your feet get wet at high tide, bang on the bars.

[script law_in_isles]
script:
  if law_days == 1
    law_warder: One day. I was a prisoner here myself, and then the old warder left, and I had the bunk nearest the door.
  else
    law_warder: {days} days. I was a prisoner here myself, and then the old warder left, and I had the bunk nearest the door.

[script law_in_gloamfen]
script:
  if law_days == 1
    law_warder: One day. That's eel in the bucket. It isn't for you. It lives there.
  else
    law_warder: {days} days. That's eel in the bucket. It isn't for you. It lives there.

[script law_in_pale]
script:
  if law_days == 1
    law_warder: One day. It's the warmest room in the town, so don't tell anyone.
  else
    law_warder: {days} days. It's the warmest room in the town, so don't tell anyone.

[script law_in_verso]
script:
  if law_days == 1
    law_warder: One day. I think. Tell me if it feels longer. I can't always tell, on this side.
  else
    law_warder: {days} days. I think. Tell me if it feels longer. I can't always tell, on this side.

# He has said his piece and put his cheek back on the book.
[script law_in_rest]
script:
  scene sleep law_warder

[script law_in_again]
script:
  scene rise law_warder
  law_warder: Back in. And I'm adding a day, because I'd only just dropped off.
  if rand < 50
    law_cellmate: You were nearly at the table! I was cheering. Quietly.

[script law_bed]
script:
  choice
    "Lie down and wait it out."
      law serve
    "Not yet."
      end

[script law_door]
script:
  choice
    "Take the wire out of your boot."
      if not has lockpick
        give lockpick 2
      law door
    "Leave it."
      end

[script law_door_open]
script:
  law unlock
  * It gives. The door swings out a hand's breadth.
  if rand < 50
    law_cellmate: Ha! In the boots!

[script law_evidence]
script:
  * There is a label on your bag. "Ditto." Everything is still in it.

[script law_evidence_none]
script:
  * Only a hat, and it isn't yours.

[script law_wakes]
script:
  scene rise law_warder
  if rand < 34
    law_warder: Mm? Pru? ...You're not Pru.
  elif rand < 50
    law_warder: Whuh. Who's... that door was shut.
  else
    law_warder: I wasn't asleep.
  choice
    "You're dreaming, Gudgeon."
      law hush
      if law_ok
        law_warder: Oh. Good. I was worried for a... mm...
        scene sleep law_warder
      else
        law_warder: I never dream in colour. Back you go, come on.
        run law_caught
    "I'm going back in."
      law back
    "Sorry about this."
      law resist

[script law_caught]
script:
  choice
    "I'm going."
      law back
    "Sorry about this."
      law resist

[script law_way_out]
script:
  if law_bag
    * Your bag is still across the hall, in the chest.
  choice
    "Out."
      law out
    "Not yet."
      end

[script law_free]
script:
  if law_days == 1
    * They give you your bag and a heel of bread.
  elif rand < 50
    * You know every stone of that ceiling now. They give you your bag at the door.
  else
    law_warder: Out you go. Sign here. No, that's where you signed last time.

[script law_escaped]
script:
  if rand < 50
    * Behind you somebody shouts a name. It sounds like "Pru".
  else
    * A bell starts to ring a few streets away.

# ---------------------------------------------------------------- those who keep the peace

[npc law_watch_caldermark_1]
name = Watchman Tibb
sprite = char.guard
face = face.folk.guard.1
move = wander
script:
  if night
    law_watch_caldermark_1: Ten times round the square. Then ten times the other way, or I get dizzy.
  elif rain
    law_watch_caldermark_1: It gets in at the neck and comes out at the boots.
  elif rand < 34
    law_watch_caldermark_1: Somebody's been moving the geese. Every morning they're somewhere else.
  elif rand < 50
    law_watch_caldermark_1: If you see a man selling a horse, it's the baker's horse.
  else
    law_watch_caldermark_1: Can't talk. Well, I can. Nothing's happening.

[npc law_watch_caldermark_2]
name = Watchman Orr
sprite = char.guard
face = face.folk.guard.5
script:
  if night
    law_watch_caldermark_2: Halt. Oh, it's you lot. In you go, then.
  elif rand < 34
    law_watch_caldermark_2: I count the carts. Nobody asked me to. Forty-one.
  elif rand < 50
    law_watch_caldermark_2: Welcome. Don't start anything before six, that's when I'm off.
  else
    law_watch_caldermark_2: Tibb owes me two gold. If you meet him, look at him hard.

[npc law_watch_thornwald_1]
name = Warden Hazel
sprite = char.sylvar_warden
face = face.folk.sylvar_warden.2
move = wander
script:
  if night
    law_watch_thornwald_1: Walk where the moths are. The other light is not a path.
  elif rand < 50
    law_watch_thornwald_1: You're loud. I don't mean your voice. It's the buckles.
  else
    law_watch_thornwald_1: I've stood here eleven years. I'm hoping for a bench.

[npc law_watch_thornwald_2]
name = Warden Rowe
sprite = char.sylvar_warden
face = face.folk.sylvar_warden.5
script:
  if rain
    law_watch_thornwald_2: This isn't rain. You should have seen it when my mother was young.
  elif rand < 50
    law_watch_thornwald_2: Which way did you come? No, the path. It wasn't there this morning.
  else
    law_watch_thornwald_2: Please don't carve anything. I know you weren't going to. Please don't, though.

[npc law_watch_deepholds_1]
name = Bolli Doorpost
sprite = char.dvarrin_guard
face = face.folk.dvarrin_guard.3
move = wander
script:
  if rand < 34
    law_watch_deepholds_1: I'm told I shout. DO I SHOUT?
  elif rand < 50
    law_watch_deepholds_1: Somebody left a bucket on the stairs. I've opened a case.
  else
    law_watch_deepholds_1: No running, no whistling, no leaning. You can stand, if you stand straight.

[npc law_watch_deepholds_2]
name = Signy Doorpost
sprite = char.dvarrin_guard
face = face.folk.dvarrin_guard.7
script:
  if night
    law_watch_deepholds_2: Bolli has the day and I have the night, and we eat breakfast together. It works very well.
  elif rand < 50
    law_watch_deepholds_2: If my husband shouted at you, he means it kindly.
  else
    law_watch_deepholds_2: Wipe your feet. This floor is older than your king.

[npc law_watch_qasreth_1]
name = Spearman Dariush
sprite = char.qasrethi_guard
face = face.folk.qasrethi_guard.2
move = wander
script:
  if night
    law_watch_qasreth_1: This is the good half. All day I wait for this half.
  elif rand < 50
    law_watch_qasreth_1: You need a permit for that. I don't know which one. There'll be one.
  else
    law_watch_qasreth_1: I move with the shade. By noon I'll be over there.

[npc law_watch_qasreth_2]
name = Spearman Kaveh
sprite = char.qasrethi_guard
face = face.folk.qasrethi_guard.6
script:
  if rand < 34
    law_watch_qasreth_2: Reason for your visit? You can say tea. Everyone says tea.
  elif rand < 50
    law_watch_qasreth_2: Dariush writes poems about his sandals. He'll read you one if you stand still.
  else
    law_watch_qasreth_2: Move along, please. There's a camel behind you, and he won't ask.

[npc law_watch_coast_1]
name = Constable Mudge
sprite = char.guard
face = face.folk.guard.3
move = wander
script:
  if night
    law_watch_coast_1: If you hear someone singing, it's my brother-in-law. Leave him where he is.
  elif foggy
    law_watch_coast_1: I arrested a post this morning.
  elif rand < 50
    law_watch_coast_1: The gulls take more than the thieves do, and I can't fine a gull.
  else
    law_watch_coast_1: Whose boat is that? Is it yours? It's sinking.

[npc law_watch_coast_2]
name = Constable Tarrant
sprite = char.guard
face = face.folk.guard.6
script:
  if rand < 34
    law_watch_coast_2: No nets on the road. No fish on the road. No Mudge asleep on the road.
  elif rand < 50
    law_watch_coast_2: I came here for the sea air. It's mostly herring.
  else
    law_watch_coast_2: You're not from here. That's all right, nor am I. Nineteen years.

[npc law_watch_isles_1]
name = Big Annot
sprite = char.pirate
face = face.folk.pirate.6
move = wander
script:
  if rand < 34
    law_watch_isles_1: I keep the peace. There isn't much, so I keep it in here.
  elif rand < 50
    law_watch_isles_1: No knives before supper. After supper I'm off.
  else
    law_watch_isles_1: They voted for me. I was in the other room.

[npc law_watch_isles_2]
name = Pinch
sprite = char.pirate
face = face.folk.pirate.2
script:
  if night
    law_watch_isles_2: Password? ...I don't know it either. Go on.
  elif rand < 50
    law_watch_isles_2: You break it, you buy it. You steal it, you buy it as well.
  else
    law_watch_isles_2: I'm watching the harbour. If it moves, I'm to tell someone.

[npc law_watch_merrow_1]
name = Sentry Lull
sprite = char.merrow
face = face.folk.merrow.3
move = wander
script:
  if rand < 50
    law_watch_merrow_1: You walk so heavily. We can feel it in the pools.
  else
    law_watch_merrow_1: No boots in the water. It tastes of boots for days.

[npc law_watch_merrow_2]
name = Sentry Ebb
sprite = char.merrow
face = face.folk.merrow.5
script:
  if rand < 50
    law_watch_merrow_2: I had a song about air-breathers. I've been asked not to sing it.
  else
    law_watch_merrow_2: You are dripping. No, it's a compliment.

[npc law_watch_gloamfen_1]
name = Constable Plop
sprite = char.murkin_a
face = face.folk.murkin_a.2
move = wander
script:
  if night
    law_watch_gloamfen_1: Plop hears a splash. Plop asks who it is. It is always a frog.
  elif rand < 50
    law_watch_gloamfen_1: Plop has a whistle. Plop is not allowed to use the whistle.
  else
    law_watch_gloamfen_1: Is that mud on your boots? Good, good. Then you are staying.

[npc law_watch_gloamfen_2]
name = Constable Gurnip
sprite = char.murkin_b
face = face.folk.murkin_b.4
script:
  if rand < 50
    law_watch_gloamfen_2: Gurnip arrested his cousin yesterday. It was a very nice evening. There was cake.
  else
    law_watch_gloamfen_2: Say a joke to get past. No? Everyone goes past anyway.

[npc law_watch_pale_1]
name = Picket Hewe
sprite = char.guard
face = face.folk.guard.4
move = wander
script:
  if night
    law_watch_pale_1: We call out every quarter hour. If somebody doesn't call back, we go and look.
  elif rand < 50
    law_watch_pale_1: Stamp your feet. Go on. It helps for a bit.
  else
    law_watch_pale_1: I counted us this morning, and I got the same number as yesterday. So that's good.

[npc law_watch_pale_2]
name = Picket Sarre
sprite = char.guard
face = face.folk.guard.7
script:
  if snowing
    law_watch_pale_2: At least this kind melts.
  elif rand < 50
    law_watch_pale_2: Is there news from the south? Anything. What do apples cost?
  else
    law_watch_pale_2: Stay inside the fence, please. Please.

[npc law_watch_verso_1]
name = A Watchman
sprite = char.guard
face = face.folk.guard.1
move = wander
script:
  if rand < 50
    law_watch_verso_1: I was on watch when our street went. I didn't know where else to go, so I'm on watch.
  else
    law_watch_verso_1: Do you still have mornings over there? What time do they start?

[npc law_watch_verso_2]
name = A Watchwoman
sprite = char.guard
face = face.folk.guard.6
script:
  if rand < 50
    law_watch_verso_2: You throw a shadow! It moves when you do. Can I look at it for a bit?
  else
    law_watch_verso_2: Nothing to report. I write it down every day, and the next day the page is empty.
