# The Company's Fire: one night before the mountain. Every companion's road ends here, and goes on.

[npc lst_tibb]
name = Quartermaster Tibb
sprite = char.villager_m
face = face.folk.villager_m.4
script:
  if q.mq09 < 90
    lst_tibb: The Company's Fire. It's laid, not lit. Her Majesty says it's lit when the lamplighter comes back from the east with the job done, and not before.
    lst_tibb: I said that's sentimental. She said yes. So there's a week's dry birch under that tarpaulin and I chase the pickets off it hourly.
    choice
      "Change who walks with me."
        party
      "Patch us up."
        lst_tibb: Sit. Hold this. Don't look at it.
        heal
        save
      "Carry on."
  elif q.mq09 < 100
    if !lst_fire_lit
      set lst_fire_lit
      * Tibb pulls the tarpaulin off a week of dry birch and looks at you, and then at the taper in your hand that you do not remember taking from your coat.
      lst_tibb: Go on, then. It's your trade.
      * Kindle. A caret in the air: the first glyph you ever learned, the one Osric taught you with a stick in the dust of the green. The birch takes at once.
      fx light
      * They come in out of the dark by ones and twos and sit where they have always sat, in an order nobody ever agreed. There is a ham. There is a pot from the Last Lamp. Nobody makes a speech.
    lst_tibb: They're all here that's coming. Talk to them. You'll not get the chance to do it idle again, whichever way tomorrow goes.
    choice
      "Bank the fire. We march at first light."
        run lst_fire_end
      "Change who walks with me."
        party
      "Not yet."
        lst_tibb: No. Take your time. It's the one thing I've got plenty of in stores.
  else
    lst_tibb: Fire's banked. I'll keep it in till you're back. I've kept worse things going on less.
    choice
      "Change who walks with me."
        party
      "Patch us up."
        heal
        save
      "Carry on."

[script lst_fire_end]
script:
  * You bank the fire the way you were taught: ash over the heart of it, so that it sleeps and does not die.
  if knows_origin
    * You lie a while with the warm page inside your coat. No name at the head of it. Tomorrow, one way or another, somebody is going to have to say what it was about.
  * Nobody sleeps much. Everybody pretends to. It is the last courtesy the company has left to pay one another, and they pay it in full.
  time 480
  heal
  fx dark
  * First light. There is real snow falling: soft, ordinary, out of an ordinary grey sky. The thing that held the weather still is dead.
  if party mari
    mari: It is landing on me. Look. It does not go through. ... It is very cold and it is not at all sincere. I love it.
  * South of the palisade the banners are moving. North of it, for the first time in nine years, you can see where the mountain is.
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
    lst_cf_corwin: Get some sleep. That's not advice, it's doctrine. The army that sleeps beats the army that makes speeches.
    end
  * Corwin is mending a strap. He has been mending straps at every fire since Brindleford. You have never once seen one of them break.
  lst_cf_corwin: Sit, lamplighter. Mind the oil.
  lst_cf_corwin: I owe you an accounting. A commander gives one before an action. I'm not a commander, but I've nobody else to give it to, and you've the misfortune to be nearest.
  lst_cf_corwin: Nine years ago I obeyed an order and a village died of it. You know that. What you don't know is the order was lawful, and clear, and I could have refused it and been hanged, and that I have spent nine years wishing I had been.
  lst_cf_corwin: I thought that was penance. Sitting in the Hen, drinking the pay I didn't earn. It wasn't. It was the same sin again. I was still obeying. I'd just changed commanders, to the bottle.
  if isolde_spared
    lst_cf_corwin: And Isolde. I spoke at her funeral. She was standing in the church. I said she'd been the best of us, and she heard it, and nobody in the room could see her, and she went and did the worst thing a knight has ever done because she thought no one was left who'd know her name.
    lst_cf_corwin: I knew it. I'd just stopped saying it. There's your lesson, if you want one from an old drunk: the people you love, say their names out loud. Often. To their faces. It's cheaper than what happens otherwise.
  else
    lst_cf_corwin: And Isolde went into the river at Highcalder with her name still struck. I've looked at that water in my head every night since. She wasn't on the bank the next day. I checked a mile of it. I'm telling you that, and I'm not telling you what I think it means, in case I'm wrong.
  choice
    "You don't have to carry that alone."
      lst_cf_corwin: I know. That's the damnable part. I've known since a lamplighter paid my slate, or broke two heads over it, I forget which. I've been letting you carry half ever since and saying nothing. That was rude.
    "You've been a knight this whole time. You just weren't being paid."
      lst_cf_corwin: Ha. Unpaid, unarmed and largely unsober. They'll put it on the roll of honour. "Hale, C.: present, in a manner of speaking."
    "Then stop obeying. Decide."
      lst_cf_corwin: That's what I've been getting to, if you'd let an old man take the long road.
  lst_cf_corwin: A knight is a man who keeps a promise after it stops being convenient. I told you that once. I'd like to make one. It's the first in nine years, so mind how you hold it.
  * He puts the strap down. He stands. He is fifty-six and it shows in the standing, and then it stops showing.
  lst_cf_corwin: Whatever is at the top of that hill. Whatever it offers you, and it will offer, they always do. Whatever you choose. I'll be the shield on your left. Not because it's the order. There's no order. I looked.
  if knows_origin
    lst_cf_corwin: And that page of yours. I'll say this once and not again. I don't care whose pen it was. I've seen who you are with a bridge to hold and nobody watching. That's the only birth-record a knight asks for.
  lst_cf_corwin: I'd follow you up that mountain, Wren.
  * It is the first time he has ever said your name. He sits down again quite quickly, and picks up the strap.
  lst_cf_corwin: Don't thank me. Thank the armour. ... No. Thank me. Once. I've decided I've earned one.
  set lst_cf_corwin_done
  add lst_cf_count 1

# -------------------------------------------------------------------- Saffi

[npc lst_cf_saffi]
name = Saffi
sprite = char.saffi
face = face.saffi
script:
  if lst_cf_saffi_done
    lst_cf_saffi: I'm not nervous. I'm reviewing. They look the same from outside. Go away. No, stay. No. Go away kindly.
    end
  * Saffi has four books open on her knees and is reading none of them. She is holding a pen over a blank sheet and has been for some time.
  lst_cf_saffi: Three things. One: I am writing to my aunt. Two: I have been writing to my aunt for an hour and I have "Dear". Three: I am not sure about "Dear".
  if pal_ally_qasreth
    lst_cf_saffi: She sent Idris with a letter for me. "To be given if we win." Which means it says something she can only bear to have said if she's sure I'll be alive to be angry about it. I know her. I'm the same. It's horrible.
  elif library_burned
    lst_cf_saffi: The Library burned and I wasn't fast enough and she won't send one pen north. I've been furious at her for a month. Tonight I worked out she's doing exactly what I'd do. She's saving the thing she can save. I hate understanding people. It ruins everything.
  else
    lst_cf_saffi: I ran from a palace, you know. I had tutors who agreed with me. I had a seal that made things true. I climbed out of a window to carry buckets at the Athenaeum under a false name, because I wanted to find out if I was actually good or only obeyed.
  lst_cf_saffi: Do you want to know what I found out? I'm quite good. Not the best. Hesper was better. Vael is better; I've seen his line-work and I could weep. I am, on the evidence, a gifted student with a temper.
  lst_cf_saffi: That used to be the thing I was most afraid of. Being a person of whom it could be said: quite good.
  choice
    "I've watched you set a tomb on fire with grammar. 'Quite good' will do."
      lst_cf_saffi: It was a subordinate clause and it was beautiful. ... Thank you. I'm going to remember you said that and pretend I don't.
    "You carried the books. All the way from Highcalder. Nobody asked twice."
      lst_cf_saffi: Hesper said "to carry the books". It was a joke. She was getting me out of the city before it fell. I've only just worked that out. She was terrible and she was kind, in the same hour, and I don't know how to file her.
    "Ordinary people are who we're doing this for."
      lst_cf_saffi: Yes. That's it. That's the proof, I've just been bad at the working.
  lst_cf_saffi: Here's what I think now. Vael looked at a world with one unbearable thing in it and said: the draft is flawed, burn the draft. That's a prodigy's answer. I know, I've given it. One wrong mark and you tear up the page, because you can't stand to see it.
  lst_cf_saffi: An ordinary scholar does something much harder. She leaves the mistake in. She writes a note in the margin: "this is wrong, and here is why, and here is what it cost." And the next reader knows. That's all scholarship is. It's a long line of people declining to tear up the page.
  lst_cf_saffi: (quiet) At home nobody ever told me no. You did. The first week. You said "Saffi, no, that's a load-bearing wall." I think that's when I decided to stay.
  if knows_origin
    lst_cf_saffi: And for the record: a person composed by the finest scrivener of the age, on a fragment of the First Pen, who then wrote themself the rest of the way with no True Name to crib from? That's not a failed draft. That's the only original work any of us has ever met. I checked my sources.
  * She looks at the sheet. She writes one line under "Dear", quickly, before she can correct it, and blots it, and folds it.
  lst_cf_saffi: There. "I'm coming home after, to help re-shelve. I'll want my own key." She can argue with that. She'll enjoy it.
  set lst_cf_saffi_done
  add lst_cf_count 1

# ------------------------------------------------------------------- Elowen

[npc lst_cf_elowen]
name = Elowen
sprite = char.elowen
face = face.elowen
script:
  if lst_cf_elowen_done
    lst_cf_elowen: You are still awake. So am I. Among my people that would be the beginning of a forty-year friendship. I am content that it is the middle of a short one.
    end
  * Elowen sits a little back from the fire, as she always does, with her bow unstrung across her knees. Her left sleeve is rolled to the shoulder. You have never seen it rolled.
  lst_cf_elowen: Sit. No, on this side. I want the light on it.
  lst_cf_elowen: Among the Sylvar this is not done. One's arm is one's whole life, written small. One shows it to a healer, to the one one marries, and to the dead. I have thought carefully about which of those you are, and I find you are none of them, and I am going to show you regardless.
  * The script runs from her shoulder down: fine as vine-tendril, two centuries of it. Below the elbow it thins. At the wrist there is bare skin, and the bare skin has climbed.
  if jars_smashed
    lst_cf_elowen: It has slowed. Since my mother woke and wept and knew me, it has slowed. Grief holds ink. I did not know that. We thought it was the grief that was killing us.
  else
    lst_cf_elowen: It has slowed, near you. Not stopped. My mother still smiles in the Glade and does not know my name, and I let her keep that, and I have not forgiven either of us. I am telling you so that you know I am not serene. I have only ever been quiet.
  lst_cf_elowen: I am not afraid of dying. I said that to you once. I am afraid of never having been. Of the knife going up this arm to the heart, and the wardens saying: Ashbough? There was no Ashbough. That bow has always hung there.
  lst_cf_elowen: You cannot be made to forget. So I am going to ask you for the only thing I have ever asked anyone. Read it. All of it. Now, while it is here. Then, whatever happens on the mountain, there will be one place in the world where I was.
  choice
    "I'd be honoured. Hold still."
      lst_cf_elowen: I have been holding still for two hundred years. It is moving that I find difficult.
    "All two hundred and ten years? Tonight?"
      lst_cf_elowen: I was, by our measure, an uneventful child. The first ninety years are largely moss.
    "Show me."
      lst_cf_elowen: Yes. Like that. I knew you would not make it ceremonious.
  * You read. It takes a long time. A birth under the fourth heart-oak. A sister. A first arrow, and what it hit, and that she was sorry. Ninety years of moss. A warden's oath.
  * Near the elbow the hand changes: tighter, quicker. A human hamlet called Mosswater. An arrow in the path in front of a lamplighter. The lines after that are crowded, as if a great deal had happened in very little skin.
  * You read to the wrist. You read the last line that is there. Then you say what the bare skin would have said, because you were present for it, and you remember.
  lst_cf_elowen: ... Yes. That is correct. That is what happened.
  lst_cf_elowen: Your people burn so quickly. I said I envied the warmth. I was being polite. I did not envy it. I thought it a waste.
  lst_cf_elowen: I have had more written on this arm in one year with you than in the hundred before. I was wrong. It is not a waste. It is simply that you have to read faster.
  if knows_origin
    lst_cf_elowen: You have no script. Nothing on either arm; I looked, long ago, and thought it sad. I no longer think so. Mine was written for me by a life I mostly waited through. You have had to do every line yourself. I should like to learn how, if there is time after.
  lst_cf_elowen: Go and speak to the others. I am going to sit here and be read. It is a new sensation. I find it resembles being warm.
  set lst_cf_elowen_done
  add lst_cf_count 1

# ------------------------------------------------------------------- Brakka

[npc lst_cf_brakka]
name = Brakka
sprite = char.brakka
face = face.brakka
script:
  if lst_cf_brakka_done
    lst_cf_brakka: I'm not crying, it's a spark. Sparks get in. I'm a SMITH. Go to bed!
    end
  * Brakka has Counter-argument across her knees, head up, and a graver in her fist, and she is cutting something into the cheek of the maul with her tongue between her teeth.
  lst_cf_brakka: DON'T jog me. This is a quarter-inch chisel and that's a three-hundred-year-old hammer and if I slip, my grandmother rises from the slag and it's your fault.
  if pal_ally_dvarrin
    lst_cf_brakka: Uncle Dorrin came. Did you see? He hauled a ton of dissent up a glacier to stand next to me. That's the most loving thing a Flintlaw has ever done. He'll deny it under oath. I've a mind to put him under oath.
  else
    lst_cf_brakka: Gravenhold's shut. "We are still here," on a slab. I laughed at him for that once. Carve it on the inside of the door, I said, and who reads it? ... I've thought about that slab every night since. Someone touched it going out of the hall today. I saw. So that's who reads it.
  lst_cf_brakka: Here's a thing. I've believed all my life that everything can be fixed with the right tool and enough shouting. Walls, laws, uncles. I sued a MOUNTAIN, lamplighter. I had standing!
  lst_cf_brakka: And then we went under the page, and I saw a whole country of people who'd been unmade, sitting about being polite. And I thought: there's no tool for that. There's no clause. You can't file against an eraser. First time in a hundred and four years I'd nothing to hit.
  choice
    "You hit plenty. I was there."
      lst_cf_brakka: HA! I did, didn't I? That warden with the keys. THAT was a rebuttal. But it's not the same. That was knocking things down. I mean fixing.
    "So you've given up shouting?"
      lst_cf_brakka: I've what? Wash your mouth. I've changed what I shout about, that's all.
    "What changed your mind?"
      lst_cf_brakka: You did, you daft lamp. Let me finish, I'm getting there. I had this all worked out.
  lst_cf_brakka: Ink runs, stone stays. That's the creed. But it's only half. The other half nobody says, because it's embarrassing: stone only stays if somebody keeps coming back to read it. A wall of law nobody reads is a wall.
  lst_cf_brakka: So it's not the carving. It's the coming back. That's the tool. It was never the hammer. It's the sort of person who'll walk a long way to stand in front of what you wrote and say "aye, that happened".
  * She blows the dust out of the cut and turns the maul so the firelight lies across it. Dvarrin runes, deep and square. You cannot read Dvarrin runes. You can read these.
  lst_cf_brakka: That's you. Don't ask how I spelled it; there's no True Name to copy from, so I had to do it by ear, from what you're like. Took me four tries. First three came out "trouble".
  if knows_origin
    lst_cf_brakka: Nobody wrote you a name in the Margin. Fine. The Margin's ink. This is a hammer that's outlasted nine owners and a wyrm. You're CARVED now. Let that grey clerk try to strike a thing off my maul. I'd like to watch him try. I'd sell tickets.
  lst_cf_brakka: I swore on my beard-tags I'd see this through. Do you know what my grandmother would do to me? ... She'd have come too. That's what she'd do. She'd have been insufferable about it.
  lst_cf_brakka: Now go AWAY, I've got a spark in my eye.
  set lst_cf_brakka_done
  add lst_cf_count 1

# ---------------------------------------------------------------------- Nib

[npc lst_cf_nib]
name = Nib
sprite = char.nib
face = face.nib
script:
  if lst_cf_nib_done
    lst_cf_nib: Twenty-nine: "a house, a house, a lily-house, and somebody in it singing." See? {wren} has it. Nib can retire. Nib will not retire. But Nib COULD.
    end
  * Nib is sitting closer to the fire than a Murkin should, turning his hands in front of it. He has a little heap of things beside him: a button, a bent spoon, someone's garter-buckle. He is not looking at them.
  lst_cf_nib: Nib has redistributed sparkles from every person in this camp tonight. Nib was not even trying. Nib's fingers are nervous. Tell the Dvarrin the buckle was found. On the ground. By a different frog.
  if dele_dead
    lst_cf_nib: The motley man is dead. Nib watched. Nib thought it would feel like winning at dice. It felt like when a noise stops that you had stopped hearing. Then it was very quiet, and Nib's village was still not there.
  lst_cf_nib: Big folk think Nib jokes because Nib is not sad. Big folk walk like they are angry at the ground, and think like it too.
  lst_cf_nib: Forty lily-houses and a bell. Nobody else in the whole written world has them. Only Nib. If Nib trips tomorrow, on a mountain, which is a stupid place for a frog, they go out. Pff. All forty. And the bell.
  lst_cf_nib: That is a lot of houses for one small thief to be carrying up a hill.
  choice
    "Then teach me the song. All of it."
      lst_cf_nib: ...
      lst_cf_nib: {wren} cannot forget. Nib had not thought of that. Nib has been carrying forty houses next to a person who is a strongbox with legs, and did not think of it. Nib is supposed to be CLEVER.
    "You could put them down for one night."
      lst_cf_nib: Put down where? Nib has looked. There is no shelf. Unless. Hm. Unless a shelf has been walking about with Nib for a year, lighting lamps.
    "You won't trip."
      lst_cf_nib: Nib is the Greatest Jumper of the Lower Lilies. Nib has never tripped. But Nib has been pushed. Listen. Nib has an idea and it is not a stealing one.
  lst_cf_nib: It is a very silly song. That is on purpose. Sad songs, people stop singing. Silly ones get into a head and will not leave. It has forty verses and they are nearly the same verse, so if you lose one, the others tell you what it was.
  * He teaches it to you. It takes an hour. It IS very silly. Each verse is a house: who lived in it, and one thing about them, and a rhyme that is in every case terrible.
  * Verse nineteen is the bell. Verse thirty-one is a house with a door painted the wrong green, where a small frog lived with a large frog who sang.
  * He does not slow down for thirty-one. He goes straight through it, very fast, and on to thirty-two, and his voice is perfectly steady, and his hands are not.
  lst_cf_nib: There. Now there are two. Now if Nib trips, it is only Nib that goes out, and that is no great loss to the world of sparkles.
  choice
    "It'd be a great loss to me."
      lst_cf_nib: ... {wren} should not say such things to a professional. Nib will have to give back the knife. Nib took the knife again. It still looks at Nib. Here.
    "Verse thirty-one. She sang?"
      lst_cf_nib: Nib is almost sure. Nib has said so once already, to people, in the proper way, and it cost a great deal, and Nib will not say it twice. But yes. She sang. It is in the song now. It is in two heads. It is SAFE.
  if knows_origin
    lst_cf_nib: They say {wren} was left in a cupboard, with the lamp-oil. Nib thinks that is the best place anyone was ever left. Warm. Smells nice. Nobody looks in it. If Nib had been left anywhere, Nib would have wanted it to be a cupboard.
  lst_cf_nib: Go and talk to the tall sad ones. Nib is going to sit and listen to somebody else knowing the words. It is a new noise. Nib likes it.
  set lst_cf_nib_done
  add lst_cf_count 1

# --------------------------------------------------------------------- Mari

[npc lst_cf_mari]
name = Mari
sprite = char.mari
face = face.mari
script:
  if lst_cf_mari_done
    lst_cf_mari: I am quite well. I am only a little see-through. It is restful; one feels so much less obliged to have an expression.
    end
  * Mari is holding a piece of bread in both hands. She is not eating it. The firelight goes through her fingers and lights the crust from behind, like a lamp through vellum.
  lst_cf_mari: They have given me bread. It has a hard part outside and a soft part inside, and I am told this is on purpose. We wrote about bread. Eleven treatises. None of them mentioned that it is warm.
  * She is fainter than she was at the gate. Not much. You have been checking every hour, and she has noticed you checking, and neither of you has said so.
  lst_cf_mari: I should like to tell you something, and I should like you not to be kind about it at once. Wait a little. Be kind afterwards.
  lst_cf_mari: I was fourteen. The knife was coming down over Asterane from the edges inward. One could watch it from the scriptorium tower, like weather. And my mother the Empress put the Crown in my hands and said: the Plumes are in the vault. You know the line to write. Write us safe.
  lst_cf_mari: I could have. I had the hand for it. One line: "Asterane endures." And the knife would have slid off us for ever. No age, no grief, no death. We would be there still. Perfect. Like flies in resin.
  lst_cf_mari: I hid it instead. I ran down to the Deep Margin and I hid the last hope of my people where no one who could be read would ever find it, and I went back up and held my mother's hand while we were erased.
  lst_cf_mari: I told the others it was to keep it from the gods. That is what you were told. It is not altogether true. I hid it from US. Because I had looked at the line I was to write, and I had thought: this is the same knife. It only cuts in the other direction.
  lst_cf_mari: Two thousand years on the back of the page. Every one of them, somebody has wept, and I have thought: you did that. You could have written them safe and you were fourteen and you had a scruple.
  choice
    "You were right. I've seen what the Crown does to a man who's sure."
      lst_cf_mari: I asked you to wait a little before you were kind.
      lst_cf_mari: ... That was a little. Thank you. I shall take it.
    "A scruple at fourteen. With the world ending. I'd have just dropped it."
      lst_cf_mari: Ha! No. You would have lit it, I think, to see by. It is your whole approach to things.
    "Would you do it again?"
      lst_cf_mari: That is the right question, and I have had two thousand years to prepare, and the answer is: yes. And I should cry the whole time. Both. Few can say both.
  lst_cf_mari: Do not pity us. We were very foolish and very happy. But I will tell you what we never were. We were never surprised. We had edited that out. I did not know what I was missing until a dog ran at me in the street and I did not know what it would do.
  lst_cf_mari: I have waited two thousand years for someone I could not read. I thought I was waiting for a hero. I was not. I was waiting to not know how a story ends. You have given me a whole year of not knowing. It is the finest thing I have ever owned.
  * She holds her hand up to the fire again and looks at the light coming through it, with interest, as she looks at everything.
  lst_cf_mari: I am fading. You know. The Recto was not written for me, and it is correcting the error, gently. I do not mind it as I thought I would. But I should have liked to see rain. We wrote about rain. I am told it is like snow that has made up its mind.
  if knows_origin
    lst_cf_mari: And you. Made with a scrap of the Pen, by a grieving man, and no name would take. Do you know what we would have called you in Asterane? Not a failure. We had a word for a line that was written without a draft, straight on to the page, and stood. We called it a *fair hand*. It was the highest praise we had.
  lst_cf_mari: Tomorrow the Crown will fit you. It will fit no one else. When it does, you will have the line in front of you that I had. I am not going to tell you what to write. I only wanted you to know that somebody else stood there once, and was frightened, and chose, and is not sorry.
  * She eats the bread. All of it. She is very serious about the crust.
  set lst_cf_mari_done
  add lst_cf_count 1

# ------------------------------------------------------------------- Isolde

[npc lst_cf_isolde]
name = Dame Isolde
sprite = char.isolde
face = face.isolde
script:
  if lst_cf_isolde_done
    lst_cf_isolde: Kerr. Isolde. Say it tomorrow, if I fall. Not before. I'm not finished with it.
    end
  * Dame Isolde stands at the edge of the light, where a sentry would. She has not sat at a fire in nine years. She does not seem to know where one puts one's hands.
  lst_cf_isolde: I won't sit.
  * She sits.
  lst_cf_isolde: You spared me on the bridge. Hale asked. You could have refused him. I've wondered why you didn't.
  choice
    "He said your name like it was still yours."
      lst_cf_isolde: He did. Old fool. Nine years. He never once said "the Strikethrough". Not even with my sword at him.
    "I was tired. You looked tired. It seemed enough fighting."
      lst_cf_isolde: Honest. Good. I've had nine years of people with reasons.
    "Because I'd remember you either way. I'd rather remember you alive."
      lst_cf_isolde: Yes. You would. I had not reckoned on you. Nobody did.
  lst_cf_isolde: I struck my name so that no one could use it against the people I loved. It worked. They do not know me. My mother died thinking she was childless. I stood at the back.
  lst_cf_isolde: Vael showed me how. He was gentle. He said: it is only a line through a word. He was right. That is all it is. One line.
  lst_cf_isolde: Then my sword could cut names. I told myself I was sparing people. A man with no name can't be grieved. A village with no name can't be mourned. Clean. No one left behind to hurt.
  lst_cf_isolde: I believed that until Greywatch. I saw Hale on the stair. And I knew his name, and he knew mine, and it hurt. Like a limb waking. And I thought: this. I cut this out of nine hundred people. I told them it was mercy.
  if party corwin or corwin_joined
    lst_cf_isolde: He hasn't forgiven me. I asked him not to. He said he'd see about it after the mountain. That's the kindest thing anyone has said to me in my second life.
  lst_cf_isolde: I can't put the names back. The sword only goes one way. I've tried. I've stood over a blank in the snow and tried to cut it backwards.
  lst_cf_isolde: But I know them. All nine hundred. I struck them; they went through my hand. The monks have a list in ash. I have one in here. Tonight I gave it to the Sister. She wrote for four hours. She didn't look up.
  lst_cf_isolde: That's what I am now. Not a knight. An index.
  choice
    "An index is how you find things again."
      lst_cf_isolde: ... Yes. I suppose it is.
    "You're a knight. Corwin says it's about promises, after they stop being convenient."
      lst_cf_isolde: He would. He stole that from our old drill-serjeant. It was truer when the serjeant said it. Don't tell him.
    "Then tomorrow you get the first one back. Yours."
      lst_cf_isolde: Mine's still struck. Look at the crest. I haven't the right to mend it.
  if knows_origin
    lst_cf_isolde: You have no name to strike. I envied you that on the bridge. I thought: there is someone nobody can use. I was wrong. Everyone has used you. You let them. You came out more yourself. I don't understand it. I'd like to.
  lst_cf_isolde: One request. You can't forget. So. Kerr. Isolde Kerr. Knight-Captain, Caldermark, second of that name. If I fall tomorrow, there'll be one place it's written without a line through it.
  * She stands. She salutes: the old salute, fist to the struck-through crest. Then, after a moment, she sits down again of her own accord, a little nearer the fire.
  set lst_cf_isolde_done
  add lst_cf_count 1
