# The Company's Fire: one night before the mountain. Every companion's road ends here, and goes on.

[npc lst_tibb]
name = Quartermaster Tibb
sprite = char.villager_m
face = face.folk.villager_m.4
script:
  if q.mq09 < 90
    lst_tibb: This is where we'll have our fire. It's laid, but not lit. Her Majesty says we light it when the lamplighter comes back from the east with the job done.
    lst_tibb: There's a week's worth of dry birch under that tarpaulin. I have to keep chasing the pickets off it.
    choice
      "Change who walks with me."
        party
      "Patch us up."
        lst_tibb: Sit down. Hold this bandage, and don't look at the cut.
        heal
        save
      "Carry on."
  elif q.mq09 < 100
    if !lst_fire_lit
      set lst_fire_lit
      * Tibb pulls the tarpaulin off the dry birch. You already have a taper in your hand.
      lst_tibb: Go on, then. You're the lamplighter.
      * You cast Kindle. It was the first symbol you ever learned. Osric taught you to draw it with a stick, in the dust of the village green. The birch catches at once.
      fx light
      * Your friends come in out of the dark, one by one, and sit in their usual places. There is a ham, and a pot of stew from the Last Lamp. Nobody makes a speech.
    lst_tibb: Everyone's here. Talk to them. You may not get another quiet night like this.
    choice
      "Bank the fire. We march at first light."
        run lst_fire_end
      "Change who walks with me."
        party
      "Not yet."
        lst_tibb: Take your time. There's plenty of wood.
  else
    lst_tibb: The fire's banked. I'll keep it going until you're back.
    choice
      "Change who walks with me."
        party
      "Patch us up."
        heal
        save
      "Carry on."

[script lst_fire_end]
script:
  * You bank the fire the way Osric taught you. You cover the coals with ash, so it will still be alive in the morning.
  if knows_origin
    * You lie awake with the warm page inside your coat. There is no name at the top of it.
  * Nobody sleeps much. Everybody pretends to, so the others won't worry.
  time 480
  heal
  fx dark
  * First light. Snow is falling. It is ordinary snow, from an ordinary grey sky. The White Thing is dead, and the weather has started to move again.
  if party mari
    mari: It is landing on me. Look! It does not go through. ... It is very cold. I love it.
  * To the south, the army is raising its banners. To the north you can see Mount Colophon, for the first time in nine years.
  quest mq09 100
  xp 6000
  set chapter 10
  set pal_way_open
  title "Chapter Ten" "Colophon"
  * A colophon is the note at the end of a book that says who made it.
  quest mq10 10
  save

# ------------------------------------------------------------------ Corwin

[npc lst_cf_corwin]
name = Ser Corwin
sprite = char.corwin
face = face.corwin
script:
  if lst_cf_corwin_done
    lst_cf_corwin: Get some sleep. That's an order, or it would be if I still gave them.
    end
  * Corwin is mending a strap. He has mended straps at every fire since Brindleford. You have never seen one break.
  lst_cf_corwin: Sit down, lamplighter. Mind the oil.
  lst_cf_corwin: There's something I want to tell you before tomorrow. A commander should be honest with his people before a fight. I'm not a commander now, but I'd still like to do it.
  lst_cf_corwin: Nine years ago I obeyed an order, and a village died. You know that much. But I could have refused. They'd have hanged me for it. For nine years I've wished I had let them.
  lst_cf_corwin: So I sat in the Hen and drank. I told myself I was being punished. Really I was just hiding.
  if isolde_spared
    lst_cf_corwin: And then there's Isolde. I spoke at her funeral, and she was standing there in the church. Nobody could see her. I said she'd been the best of us. She heard that, and she still thought nobody was left who knew her name.
    lst_cf_corwin: I did know it. I'd just stopped saying it. So if you love someone, tell them. Say their name. Don't wait, like I did.
  else
    lst_cf_corwin: And Isolde went into the river at Highcalder with her name still erased. I think about it every night. I searched a mile of the bank next day and didn't find her. She may be alive. I don't dare hope for it.
  choice
    "You don't have to carry that alone."
      lst_cf_corwin: I know. You've been helping me carry it since the day we met. I never said thank you. I should have.
    "You've been a knight this whole time."
      lst_cf_corwin: Ha. With no pay, and not often sober. But thank you, lamplighter.
    "Then stop obeying orders. Decide for yourself."
      lst_cf_corwin: That's what I'm trying to tell you. I'm getting there.
  lst_cf_corwin: I told you once that a knight keeps his promises, even when it gets hard. I'd like to make a promise now. It's my first in nine years.
  * He puts the strap down and stands up. He is fifty-six, and his knees hurt. He stands up straight anyway.
  lst_cf_corwin: Whatever is up there, and whatever you choose to do about it, I'll be on your left with my shield. Nobody ordered me to. I want to.
  if knows_origin
    lst_cf_corwin: And about that page of yours. I don't care who wrote it. I've seen you risk your life for people when nobody was watching. That's all I need to know about you.
  lst_cf_corwin: I'd follow you up that mountain, Wren.
  * He has never called you by your name before. He sits down again quickly and picks up the strap.
  lst_cf_corwin: Don't thank me. Thank the armour. ... No. Thank me, just this once. I think I've earned it.
  set lst_cf_corwin_done
  add lst_cf_count 1

# -------------------------------------------------------------------- Saffi

[npc lst_cf_saffi]
name = Saffi
sprite = char.saffi
face = face.saffi
script:
  if lst_cf_saffi_done
    lst_cf_saffi: I'm not nervous. I'm revising. Go away. No, stay. No, go away, but thank you.
    end
  * Saffi has four books open on her knees, but she is not reading them. She is holding a pen over an empty sheet of paper.
  lst_cf_saffi: Three things. One: I'm writing to my aunt. Two: I've been at it for an hour and all I have is "Dear". Three: I'm not sure about "Dear".
  if pal_ally_qasreth
    lst_cf_saffi: She sent Idris with a letter for me. "To be given if we win." So it says something she's too shy to tell me now. I'd do exactly the same. It's horrible.
  elif library_burned
    lst_cf_saffi: The Library burned because I wasn't fast enough, and now she won't send us one scribe. I was furious with her for a month. But she's protecting the people she has left. I'd do the same.
  else
    lst_cf_saffi: I ran away from a palace, you know. My tutors always agreed with me. So I climbed out of a window and went to the Athenaeum under a false name. I wanted to know if I was really any good.
  lst_cf_saffi: Do you want to know what I found out? I'm quite good. Not the best. Hesper was better than me. Vael is better than me. I'm a good student with a bad temper.
  lst_cf_saffi: That used to be what I was most afraid of. Being only quite good.
  choice
    "You set a whole tomb on fire. 'Quite good' will do."
      lst_cf_saffi: That was a very good spell, wasn't it? ... Thank you. I'm going to remember you said that.
    "You carried the books all the way from Highcalder."
      lst_cf_saffi: Hesper told me to carry them. I thought she was joking. She was getting me out of the city before it fell. She did a terrible thing to us, and on the same day she saved me. I don't know what to think of her.
    "Ordinary people are who we're doing this for."
      lst_cf_saffi: Yes. You're right. And I'm one of them. I think I can live with that.
  lst_cf_saffi: Here's what I think now. Vael found one thing in the world he couldn't bear, so he wants to erase all of it. I understand him. When I make one mistake, I want to tear up the whole page too.
  lst_cf_saffi: But a good scholar leaves the mistake in. She writes a note beside it that says what went wrong. Then the next person can learn from it.
  lst_cf_saffi: (quiet) At home nobody ever told me no. You did, in the first week. You said "Saffi, no, that wall is holding the roof up." I think that's when I decided to stay.
  if knows_origin
    lst_cf_saffi: And about your page. Vael started you, but he never finished. You did all the rest yourself. You are not a failed spell. You're the most original person I've ever met.
  * She looks at the paper. She quickly writes one line under "Dear", dries the ink and folds it.
  lst_cf_saffi: There. "I'm coming home after this, to help put the books back. I'll want my own key." She'll argue about the key. She'll enjoy that.
  set lst_cf_saffi_done
  add lst_cf_count 1

# ------------------------------------------------------------------- Elowen

[npc lst_cf_elowen]
name = Elowen
sprite = char.elowen
face = face.elowen
script:
  if lst_cf_elowen_done
    lst_cf_elowen: You are still awake. So am I. I am glad of the company.
    end
  * Elowen sits a little way back from the fire, with her bow across her knees. Her left sleeve is rolled up to the shoulder. You have never seen it like that.
  lst_cf_elowen: Sit. No, on this side, please. I need the light on my arm.
  lst_cf_elowen: A Sylvar's whole life is written on her arm. We show it only to a healer, to the one we marry, and to the dead. You are none of those. I want to show you anyway.
  * The writing starts at her shoulder, very small and fine. It covers two hundred years. Below the elbow it gets faint. At the wrist there is only bare skin, and the bare part has grown.
  if jars_smashed
    lst_cf_elowen: It is fading more slowly now. It slowed when my mother woke, and wept, and knew me. We thought grief was killing us. But grief helps us to remember.
  else
    lst_cf_elowen: It fades more slowly when I am near you, but it has not stopped. My mother is still in the Glade, smiling. She does not know my name. I let that happen, and I have not forgiven myself. I seem calm, but I am not.
  lst_cf_elowen: I am not afraid of dying. I am afraid that everyone will forget I was ever here. The wardens would see my bow on the wall and not know whose it was.
  lst_cf_elowen: But you cannot be made to forget. So I want to ask you for something. Please read my arm. Read all of it, now, while it is still there. Then someone will always remember me.
  choice
    "I'd be honoured. Hold still."
      lst_cf_elowen: Thank you. I am good at holding still.
    "All two hundred and ten years? Tonight?"
      lst_cf_elowen: I was a quiet child. The first ninety years are mostly about moss.
    "Show me."
      lst_cf_elowen: Thank you. I hoped you would say yes.
  * You read. It takes a long time. She was born under the fourth heart-oak. She had a sister. She shot her first arrow, and was sorry for what it hit. She studied moss for ninety years. She became a warden.
  * Near the elbow the writing gets smaller and closer together. There is a human village called Mosswater. There is an arrow in the path in front of a lamplighter. So much has happened since then.
  * You read down to the last line at her wrist. Then you tell her the part that has faded. You were there for it, and you remember.
  lst_cf_elowen: ... Yes. That is right. That is what happened.
  lst_cf_elowen: I told you once that I envied your people, because your lives are short and warm. I was only being polite. I thought it was sad.
  lst_cf_elowen: But more has happened to me in one year with you than in the hundred years before. I was wrong. It is not sad at all.
  if knows_origin
    lst_cf_elowen: You have no writing on your arms. I noticed that long ago, and I felt sorry for you. I do not feel sorry now. You decide for yourself who you are. I would like to learn how to do that.
  lst_cf_elowen: Go and speak to the others. I will sit here a while. I feel warm.
  set lst_cf_elowen_done
  add lst_cf_count 1

# ------------------------------------------------------------------- Brakka

[npc lst_cf_brakka]
name = Brakka
sprite = char.brakka
face = face.brakka
script:
  if lst_cf_brakka_done
    lst_cf_brakka: I'm not crying, it's a spark. I'm a SMITH. We get sparks. Go to bed!
    end
  * Brakka has her maul, Counter-argument, across her knees. She is cutting something into the side of its head with a small chisel.
  lst_cf_brakka: DON'T bump me! This hammer is three hundred years old. If I slip, my grandmother will come back from the dead and shout at us both.
  if pal_ally_dvarrin
    lst_cf_brakka: Uncle Dorrin came. Did you see? He marched the Hammers up a glacier to stand next to me. He'll never admit why. But I know why.
  else
    lst_cf_brakka: Gravenhold's gates are shut. All they sent was a slab that says "We are still here." I laughed at my uncle for that once. I said, who's going to read it? ... But today I saw someone in the hall stop and touch it. So people do read it.
  lst_cf_brakka: All my life I thought I could fix anything with the right tool and enough shouting. Walls, laws, uncles. I took a MOUNTAIN to court once, lamplighter!
  lst_cf_brakka: Then we went to the Verso and met all those people who'd been erased. They were so polite. And I had no tool that could help them. That's never happened to me before, not in a hundred and four years.
  choice
    "You hit plenty. I was there."
      lst_cf_brakka: HA! I did, didn't I? That warden with the keys! But that was only knocking things down. I mean fixing them.
    "So you've given up shouting?"
      lst_cf_brakka: Me? NEVER. I just shout about different things now.
    "What changed your mind?"
      lst_cf_brakka: You did, you daft lamp. Let me finish. I practised this.
  lst_cf_brakka: Ink runs, stone stays. That's what we Dvarrin say. But carving a name in stone isn't enough. Somebody has to come back and read it.
  lst_cf_brakka: And that's what you do. You go back for people. You remember them, and you say their names. That helps them more than any hammer.
  * She blows the dust away and turns the maul to the firelight. There are Dvarrin runes on it, cut deep. You can't read Dvarrin, but you know what these say.
  lst_cf_brakka: That's your name. There's no True Name for me to copy, so I had to guess the spelling. It took four tries. The first three came out as "trouble".
  if knows_origin
    lst_cf_brakka: The gods never wrote your name in the Margin. Fine. The Margin's only ink. This hammer has outlasted nine owners and a wyrm, and now you're CARVED on it. Let Vael try to erase that!
  lst_cf_brakka: I swore on my beard-tags that I'd see this through. My grandmother would have come too. She'd have loved you.
  lst_cf_brakka: Now go AWAY. I've got a spark in my eye.
  set lst_cf_brakka_done
  add lst_cf_count 1

# ---------------------------------------------------------------------- Nib

[npc lst_cf_nib]
name = Nib
sprite = char.nib
face = face.nib
script:
  if lst_cf_nib_done
    lst_cf_nib: Verse twenty-nine: "a house, a house, a lily-house, and somebody in it singing." See? {wren} knows it. Now Nib is not the only one.
    end
  * Nib is sitting very close to the fire, warming his hands. Beside him are a button, a bent spoon and somebody's buckle. He is not even looking at them.
  lst_cf_nib: Nib has taken something from every person in this camp tonight. Nib was not even trying. Nib is nervous. Tell the Dvarrin that her buckle was found on the ground. By a different frog.
  if dele_dead
    lst_cf_nib: Mister Dele is dead. Nib watched. Nib thought it would feel good, like winning at dice. But Nib's village was still gone.
  lst_cf_nib: Big folk think Nib is never sad, because Nib makes jokes.
  lst_cf_nib: Forty lily-houses and a bell. Nobody else in the world remembers them. Only Nib. And tomorrow Nib must climb a mountain. If Nib falls, the houses are gone too. All forty. And the bell.
  lst_cf_nib: That is a lot for one small thief to carry.
  choice
    "Then teach me the song. All of it."
      lst_cf_nib: ...
      lst_cf_nib: {wren} cannot be made to forget! Nib never thought of that. A whole year together, and Nib never thought of it. And Nib is supposed to be CLEVER.
    "You could put them down for one night."
      lst_cf_nib: Put them down where? Nobody else can keep them. Unless... hm. {wren} cannot be made to forget. {wren} could keep them!
    "You won't trip."
      lst_cf_nib: Nib is the Greatest Jumper of the Lower Lilies. Nib does not trip. But somebody might push Nib. Listen. Nib has an idea, and it is not about stealing.
  lst_cf_nib: Nib will teach you the song. It is a very silly song. That is on purpose. Silly songs are easy to remember. It has forty verses, and they are all nearly the same.
  * He teaches it to you. It takes an hour. It IS very silly. Each verse is about one house and who lived there. The rhymes are terrible.
  * Verse nineteen is about the bell. Verse thirty-one is about a house with a door painted the wrong green. A small frog lived there with a large frog who sang.
  * He sings verse thirty-one very fast and goes straight on to thirty-two. His voice is steady. His hands are shaking.
  lst_cf_nib: There. Now two people know it. If Nib falls tomorrow, the houses will be safe. It will only be Nib that is lost.
  choice
    "I don't want to lose you either."
      lst_cf_nib: ... Now Nib feels bad. Nib took your knife again. Here. Have it back.
    "Verse thirty-one. She sang?"
      lst_cf_nib: Nib is almost sure. Nib does not like to talk about it. But yes. She sang. It is in the song, and now you know the song too. So she is SAFE.
  if knows_origin
    lst_cf_nib: They say {wren} was left in a cupboard with the lamp-oil. Nib thinks that is a very good place to be left. It is warm. It smells nice. Nib would have liked a cupboard.
  lst_cf_nib: Go and talk to the others. Nib will sit here and be happy that somebody else knows the words.
  set lst_cf_nib_done
  add lst_cf_count 1

# --------------------------------------------------------------------- Mari

[npc lst_cf_mari]
name = Mari
sprite = char.mari
face = face.mari
script:
  if lst_cf_mari_done
    lst_cf_mari: I am quite well. I am only a little easier to see through.
    end
  * Mari is holding a piece of bread in both hands. She is not eating it. You can see the firelight through her fingers.
  lst_cf_mari: They have given me bread. It is hard outside and soft inside, and I am told this is on purpose. In Asterane we wrote eleven books about bread. None of them said that it is warm.
  * She is fainter than she was at the gate. You have been checking every hour. She has noticed, but neither of you has said anything.
  lst_cf_mari: I should like to tell you something. Please do not be kind to me until I have finished.
  lst_cf_mari: I was fourteen. The gods were erasing Asterane, from the edges inward. I could see it from my tower. My mother, the Empress, put the Crown in my hands. She said: the Plumes are in the vault. Write us safe.
  lst_cf_mari: I could have done it. I only had to write one line: "Asterane endures." Then nothing could ever have harmed us. We would never have grown old, or been sad, or died. We would never have changed at all.
  lst_cf_mari: But I hid the Crown instead. I ran down to the Deep Margin and hid it where nobody would find it. Then I went back up and held my mother's hand while we were erased.
  lst_cf_mari: I told everyone I hid it from the gods. That is not quite true. I hid it from US. If I had written that line, we would have stopped living. It would have been the same as being erased.
  lst_cf_mari: I have been on the other side for two thousand years. People weep there every day. And every day I think: I could have saved them, and I did not.
  choice
    "You were right. I've seen what the Crown did to Vael."
      lst_cf_mari: I asked you to wait before you were kind.
      lst_cf_mari: ... But thank you. I needed to hear it.
    "You were fourteen, and the world was ending. I'd have just dropped it."
      lst_cf_mari: Ha! No, you would not. You would have used it as a lamp, I think.
    "Would you do it again?"
      lst_cf_mari: Yes. I have thought about it for two thousand years, and the answer is yes. And I would cry the whole time.
  lst_cf_mari: Do not pity us. We were foolish and we were happy. But nothing ever surprised us. We had made sure of that. Then this year a dog ran at me in the street, and I did not know what it would do. It was wonderful!
  lst_cf_mari: I waited two thousand years for someone I could not read. That was you. For a whole year I have not known what will happen next. It is the best year I have ever had.
  * She holds her hand up to the fire and looks at the light coming through it.
  lst_cf_mari: I am fading. You know that. I do not belong on this side of the page. I do not mind as much as I thought I would. But I should have liked to see rain. We wrote about rain.
  if knows_origin
    lst_cf_mari: Vael thinks you were a failure, because no name would take. In Asterane we would not have said so. When a scribe wrote a line with no draft, and it was good, we called it a *fair hand*. It was our highest praise. That is what you are.
  lst_cf_mari: Tomorrow the Crown will fit you, and only you. Then you must choose, as I did. I will not tell you what to write. I only want you to know that I was frightened too. I chose, and I am not sorry.
  * She eats the bread, all of it, even the hard part.
  set lst_cf_mari_done
  add lst_cf_count 1

# ------------------------------------------------------------------- Isolde

[npc lst_cf_isolde]
name = Dame Isolde
sprite = char.isolde
face = face.isolde
script:
  if lst_cf_isolde_done
    lst_cf_isolde: Kerr. Isolde. If I fall tomorrow, say it. Not before.
    end
  * Dame Isolde stands at the edge of the light, like a guard. She has not sat at a fire with anyone for nine years.
  lst_cf_isolde: I won't sit.
  * She sits.
  lst_cf_isolde: You spared me on the bridge. Hale asked you to. You could have said no. Why didn't you?
  choice
    "He said your name like it was still yours."
      lst_cf_isolde: He did. Old fool. Nine years, and he never once called me "the Strikethrough". Not even when I had my sword at him.
    "I was tired. You looked tired too."
      lst_cf_isolde: Honest. Good. I like that.
    "I'd remember you either way. I'd rather remember you alive."
      lst_cf_isolde: Yes. You would remember. I didn't know there was anyone like you.
  lst_cf_isolde: I erased my own name, so nobody could use it to hurt the people I loved. It worked. They don't know me. My mother died thinking she never had a child. I stood at the back.
  lst_cf_isolde: Vael showed me how. He was gentle about it. He said it was only a line through a word.
  lst_cf_isolde: After that, my sword could cut names. I told myself I was being kind. If nobody remembers a man, nobody has to grieve for him.
  lst_cf_isolde: I believed that until Greywatch. Then I saw Hale on the stair. I knew his name and he knew mine, and it hurt. I had taken that away from nine hundred people. I had told them it was mercy.
  if party corwin or corwin_joined
    lst_cf_isolde: He hasn't forgiven me. I told him not to. He said he'd think about it after the mountain. Nobody has been that kind to me in nine years.
  lst_cf_isolde: I can't put the names back. The sword only cuts. I've tried.
  lst_cf_isolde: But I remember them. All nine hundred. Tonight I told them to the Sister, and she wrote them down. It took four hours.
  lst_cf_isolde: That's all I'm good for now. I'm not a knight. I'm a list.
  choice
    "A list is how you find people again."
      lst_cf_isolde: ... Yes. I suppose it is.
    "You're a knight. Corwin says a knight keeps promises, even when it's hard."
      lst_cf_isolde: He got that from our old drill-serjeant. Don't tell him I told you.
    "Then tomorrow you get the first one back. Yours."
      lst_cf_isolde: Mine's still erased. Look at my crest. I have no right to mend it.
  if knows_origin
    lst_cf_isolde: You have no True Name. On the bridge I envied you for it. I thought nobody could ever hurt you. I was wrong. You've been hurt many times, and you still help people. I'd like to learn that.
  lst_cf_isolde: One request. You can't forget. So remember this. Isolde Kerr. Knight-Captain of Caldermark. If I fall tomorrow, somebody will still know my name.
  * She stands and salutes you, with her fist on the crossed-out crest. Then she sits down again, a little nearer the fire.
  set lst_cf_isolde_done
  add lst_cf_count 1
