# Quire 8: the Archive of Unsent Letters, the Deep Margin, the Binding.

[script vrs_rub_archive]
script:
  * The shelves here have labels carved in many languages. One has been rubbed almost flat. You take a rubbing:
  * "LETTERS TO THE DEAD: this way. LETTERS FROM THE DEAD: we are sorry, there are none. People ask very often."
  if !vrs_rub_arch_done
    set vrs_rub_arch_done
    add vrs_rubbings 1
    xp 350
    if party corwin
      corwin: I wrote one to Isolde, the year after the funeral, and burned it. I suppose it's here somewhere. I'd rather not find it.

[script vrs_archive_boss]
script:
  if !vrs_archive_cleared
    * The last room of the Archive. The shelves are stuffed with letters up to the ceiling, and all of them are moving. A tall creature with wings of paper stands in front of the last cabinet. It has many hands, and it is sorting letters.
    "The Dead-letter Clerk": NOT KNOWN AT THIS ADDRESS. RETURN TO SENDER. SENDER NOT KNOWN. KEEP. KEEP. KEEP.
    if mari_joined
      vrs_mari: That cabinet holds the imperial post. My letter is in it. Clerk! I am the sender. I have come to collect it.
      "The Dead-letter Clerk": SENDER IS DEAD. LETTER CANNOT BE DELIVERED. COLLECTION IS AGAINST THE RULES.
      vrs_mari: I am not dead. I was only erased. And I do not care about the rules. Stand aside!
    battle marginal_angel unsent_letter unsent_letter unsent_letter noflee
    set vrs_archive_cleared
    xp 1000
    * The creature folds its wings, and the letters stop moving. In the imperial cabinet you find a small square of grey paper, sealed with the mark of an open book.
    give vrs_maris_letter
    if mari_joined
      vrs_mari: That is my writing. I was fourteen. I always made my capitals too tall.
      vrs_mari: I will not open it here. The word must be read aloud at the gate it was made for. And I am a little afraid to read what I wrote to her.
    if q.mq08 == 60
      quest mq08 70
    elif q.mq08 < 60
      * It is Mari's own letter. When you ask her what it is for, she looks at the seal and does not answer.

[npc vrs_seal]
name = The Sealed Scribe
sprite = char.ghost
face = face.folk.ghost.6
script:
  * A figure made of pale writing stands in the gate with its hands folded. Its face is a smooth oval of wax. It will not let you pass.
  if has vrs_maris_letter and mari_joined and !ast_truth_known
    vrs_mari: That is my seal, and that is my letter. But I will not read it yet. First you must see the Hall of Drafts, under my mother's palace in Asterane. You have to know who is behind this door before I open it.
  elif has vrs_maris_letter and mari_joined
    vrs_mari: That is my seal. I made it to look like me.
    * Mari breaks the wax on the grey letter and reads it through once in silence. Her hands shake.
    vrs_mari: "Mother. I have hidden it where they will not look. Do not send anyone after me. If I do not come back, know that I was not afraid, or not very. The secret word is the first word you ever said to me."
    vrs_mari: ... Oh. Of course. I should have known.
    vrs_mari: Welcome.
    fx flash
    * The Sealed Scribe unfolds its hands and fades away. The gate is open, and it is dark inside.
    * From far below comes a slow sound, like a ring of keys turning.
    set vrs_seal_open
    if q.mq08 < 80
      quest mq08 80
    xp 600
    if party nib
      nib: "Welcome." On a prison door! Nib would never have guessed it. Nib would have tried "open", and "please", and then a brick.
  elif has vrs_maris_letter
    * The letter in your pack moves toward the seal. But only Mari can read out the word. She must be walking with you.
  else
    * The Scribe will only open the gate for the right word. A notice beside the gate says the word was written once, in a letter that was never sent.

# ---------------------------------------------------------------- the Deep Margin

[script vrs_rub_margin_a]
script:
  * This wall is not stone. It is the edge of the world, and there is writing all over it. It is the same small, neat writing as the notes in the Hall of Drafts. Oblivar wrote this.
  * "Day 1. They have gone. The people they erased are arriving. They do not understand what has happened. I have explained. It did not help."
  * "Day 11,000. They are still arriving."
  if !vrs_rub_ma_done
    set vrs_rub_ma_done
    add vrs_rubbings 1
    xp 400

[script vrs_rub_margin_b]
script:
  * Lower down the writing is larger and messier.
  * "Day 700,000. A man up there has begun to listen to me. He has lost a child. He asks me how to make a world where that does not happen. I told him: write nothing. He does not understand."
  * Below that, very small: "I wish he had asked me something else."
  if !vrs_rub_mb_done
    set vrs_rub_mb_done
    add vrs_rubbings 1
    xp 400
    if mari_joined
      vrs_mari: He counted every day. I sat at his gate for two thousand years, and I never once went down to say good morning. I told myself I was guarding him. I think I was afraid of him.

[npc vrs_oblivar]
name = Oblivar
sprite = char.oblivar
face = face.oblivar
script:
  if crown_taken
    vrs_oblivar: You came back. Nobody ever comes back. ... Vael has the Crown, then. He will write his new world at the top of the last mountain. When he does, he will tear a hole in this one, and I shall be pulled up through it.
    vrs_oblivar: I do not want that. Remember it, little blank. I did not want to.
  else
    vrs_oblivar: Go on. The Crown is behind the gaoler, at the head of the hall. It has been there all this time, just out of my reach. The five did that on purpose.

[script vrs_oblivar_scene]
script:
  if met_oblivar
    end
  * The Binding. It is a long hall with no roof, only darkness above. Something huge lies under the floor, all along the left side. You can see one hand. Each finger is as thick as a column.
  * You can hear crying. It comes from everywhere above you: from Lamptown, from Asterane, from the fen and the Archive. All of it can be heard in this room.
  * Then a voice speaks. It is not loud. It sounds very tired.
  vrs_oblivar: Someone new. And I cannot read you. You are blank. They have sent me a blank page at last, and I have no pen.
  vrs_oblivar: Marginalia. You have grown thin. You sat at my door for two thousand years, and you never knocked.
  if mari_joined
    vrs_mari: I was afraid you would ask if I had done the right thing.
    vrs_oblivar: I was afraid you would ask me the same. So neither of us said anything, for two thousand years. I am sorry. I would have liked the company.
  choice
    "You said no to the other gods once. I wanted to meet you."
      vrs_oblivar: That was a long time ago. I hope I am still the same. I am not sure.
    "You're the voice Vael hears."
      vrs_oblivar: I am a voice. He listened, and I did not ask him to. Nobody has asked me anything in two thousand years. They only listen, and then they do what they had already planned.
    "You don't look like a god."
      vrs_oblivar: No. I never made anything, as the others did. I only told them what was wrong with it. That was my work.
  vrs_oblivar: I watched every world from beginning to end. I am the only one who ever did. Do you know what they all have in common, little blank?
  vrs_oblivar: The crying.
  vrs_oblivar: The giants cried, and did not know why. The people of Asterane took away their tears, and were sad without them. Your world cries every hour. I have had to listen to it for two thousand years.
  if has vrs_letter_child
    * Something rustles in your pack. It is the child's letter from the Archive, addressed in round capitals: TO THE ONE WHO SAID NO.
    choice
      "Somebody wrote you a letter. It was never sent. May I read it?"
        vrs_oblivar: ... To me? Nobody writes to me.
        * You read it aloud. It is four lines long. "To the one who said No. Thank you. I hope it is not too dark where they put you. I am leaving this on the step in case there is a post. From Perpetua, aged seven, of Lantern Row."
        * For a long time he says nothing.
        vrs_oblivar: Aged seven. Her capitals are uneven. The R is backward.
        vrs_oblivar: Let it stand.
        take vrs_letter_child
        set vrs_oblivar_thanked
        xp 1500
      "(Keep it to yourself. He's suffered enough.)"
        * You leave the letter in your pack. After a while it stops rustling.
  vrs_oblivar: Vael will take the Crown and write a kind world. And it will cry too. They always do.
  vrs_oblivar: And I will be so tired.
  choice
    "Then help me stop him."
      vrs_oblivar: How? I am chained. I can only say what is wrong with things. I told Vael what was wrong with the world, and he took it as an order. That is my fault.
    "An empty world wouldn't cry because nobody would be in it. That isn't kind."
      vrs_oblivar: ... Yes. I knew that once. I had forgotten it. Thank you for telling me, though I did not like to hear it. Tell me again some time.
    "I'm sorry they did this to you."
      vrs_oblivar: Do not pity me. When they erased the first world, I told them to do it. I only said no to the second time. I am not innocent.
  if party elowen
    elowen: I am being forgotten, Editor. It has reached my elbow. When it is finished, shall I come to you?
    vrs_oblivar: You will go to the lamplighter's town, Leafwrit, and they will give you soup. I shall only hear you from here. But I shall listen for you.
  if party corwin
    corwin: You refused an order. I obeyed one. I've spent nine years wishing I'd done what you did. And this is what you got for it.
    vrs_oblivar: Yes. And I would refuse again. I have had a long time to think about it, and I was right.
  if party saffi
    saffi: We still use your mark. Every mage does, every day. "Let it stand." It's in every protective spell in the world, and nobody knows it's yours.
    vrs_oblivar: Then I have been helping people all this time. I did not know that. Thank you.
  if party nib
    nib: Nib has a question for the big sad floor. The motley one made a bet about Nib's village. Something laughed and took the bet. Was that you?
    vrs_oblivar: No, small one. That was Nix. I only heard your forty houses arrive. They were singing. For two thousand years I had heard only crying, and then there was a song. I was sorry when it stopped.
  vrs_oblivar: The Crown is at the head of the hall, where the child left it. The other five left a gaoler here to guard me. It is called the Warden of the Margin, and it has a key for every name I might call. It will not let you pass.
  vrs_oblivar: Go on, blank page. I cannot read what you will do. It is a very long time since I did not know how something would end.
  vrs_oblivar: I had forgotten that I liked it.
  set met_oblivar
  if q.mq08 < 90
    quest mq08 90
  xp 1500

[script vrs_warden_scene]
script:
  if vrs_warden_dead or !met_oblivar
    end
  * A robed shape fills the hall from wall to wall. There is no face under its hood. A huge iron ring of keys hangs at its belt. Each key is a quill with a name cut into it.
  * It turns the ring slowly, looking for your name. It reaches the end and starts again. Your name is not there.
  if mari_joined
    vrs_mari: It cannot find you. It has a key for every name ever written, but it has none for you. I think it is confused.
  if party brakka
    brakka: A prisoner with no trial, and five judges who've run off! I've got my maul here, and I object!
  battle margin_warden noflee
  set vrs_warden_dead
  * The Warden falls to its knees. The ring breaks, and ten thousand quills roll across the floor.
  * Far above, in Lamptown, the sound of keys stops. The people there have heard it ever since they came. Six hundred of them look up.
  xp 3000

[script vrs_crown_scene]
script:
  if crown_taken or !vrs_warden_dead
    end
  * You reach the head of the hall. A plain grey circlet lies on a plain stone. There is no dust on it.
  vrs_mari: There it is. I put it down when I was fourteen, and I could never go near it again. It reads everyone who comes close. If it finds your name, it is only a crown, and you are only a king.
  vrs_mari: It was made to rewrite the world. But it will not work for anyone whose name can be read. We did not know that when we made it. I found out on the stairs.
  * She lifts the Crown in both hands and holds it out to you. You take it. It weighs almost nothing.
  give vrs_crown
  vrs_mari: I give this to the one I cannot read. Do not put it on. Not here, and not yet. Just keep it away from Vael. Put it in your pack, with the bread.
  choice
    "You don't have to guard this alone any more."
      vrs_mari: No. I do not. I feel very light. It is strange, after so long.
    "You guarded it for two thousand years, and I get it for free?"
      vrs_mari: You will have to guard it now. I do not envy you.
    "What happens to you now?"
      vrs_mari: I do not know. Is that not wonderful? Ask me again in an hour.
  vrs_mari: Sit down, all of you. I know a spell that is good for tired people. My nurse used to say it over me at bedtime.
  heal
  * Then, from the dark at the far end of the hall, somebody claps slowly.
  "Mister Dele": Oh, well DONE! You beat the gaoler, you broke the seal, and now the little blank has the Crown. I didn't have to do a thing! You did all the work for me.
  * Mister Dele walks up the hall in his black and white motley, twirling a quill as long as a scythe. He steps over the fallen keys.
  "Mister Dele": I'll take that, thank you. And then I'll erase the frog. And then, to be tidy, the rest of you.
  if party nib
    nib: Motley man. Nib has something of yours.
    "Mister Dele": The little thief! Still running? I've quite forgotten what you took. Was it a button? A bell?
    nib: A button. Off your coat. The day you stood on our bell-frame. Nib took it to prove that you were there. So that everyone would know it was YOU who did it.
    "Mister Dele": ... How very sentimental. Dele.
    * He draws a line through Nib. It stops in the air and shivers. Nib is still there.
    nib: You cannot erase Nib. Nib is in a song now. Forty houses sing it every evening on this side of the world, very loudly. You would have to erase the song too. And it is very, very silly. Nobody can forget it.
    "Mister Dele": Stet? ... No. No, no, no! That's not how it GOES!
  else
    "Mister Dele": No frog today? Pity. I had something special for him. Oh well. Stet, stet, stet ... no. Dele.
  if party corwin
    corwin: Behind me, lamplighter. I owe him this, for the gate at Highcalder.
  battle dele_3 noflee
  * The great quill breaks in two. Mister Dele stares at the pieces.
  "Mister Dele": Oh. It's my turn. Do you know ... I never once wondered ... what it was like ...
  * He draws a line in the air, out of habit. But there is nobody in front of him except himself. His motley turns white and disappears. His grinning mask falls to the floor.
  set dele_dead
  if party nib
    * Nib walks over to the mask. He takes a small bone button out of his vest and looks at it for a while. Then he puts it down beside the mask.
    nib: There. Nib has given it back. Nib is not a thief.
    nib: ... That was for the forty houses. And for Mother.
    xp 1000
  xp 2500
  fx shake
  * Then the darkness above the Binding tears open.
  * It is a long, ragged tear in the world. Cold white daylight shines through it, from the snow of the far north. A man stands on the other side, looking down. The five Plumes are glowing in his left hand.
  fal_vael: Thank you, Mister Dele. That will be all. You were always better at making a noise than at anything else.
  fal_vael: And thank you, Serenity. I could never have found the Crown by myself. I can read every hiding-place in the world, but you made yourself forget this one. I needed someone to carry it out to where I could see it.
  * He writes one line in the air with a Plume. The Palimpsest Crown is gone from your pack, and it is in his hands. He looks at you and frowns, as he did in the vault. He seems to know your face.
  take vrs_crown
  set crown_taken
  fal_vael: I cannot wear it. I know that. It can read my name. But at the Last Page, with the five Plumes to help, I will not need to wear it. I only need to have it with me.
  choice
    "Vael. There's a town down here. Everyone you erased is in it. You should look."
      fal_vael: ... I know about the Verso. I have never looked. If she were not there, I could not go on. And if she were, I could not go on either. So I do not look. I am a coward about that.
      * Under the floor, Oblivar moves, as if he wants to speak. He says nothing.
    "You're not writing a kind world. You're writing an empty one."
      fal_vael: I have heard that said before, by someone wiser than you. I have made up my mind.
    "I'm coming to take that back."
      fal_vael: I know. I shall leave the way open for a moment. I find I want you to be there. I do not know why.
  * He turns and walks away into the snow. The tear in the world stays open behind him, but it is slowly closing.
  vrs_mari: He has left it open. That is our way out. It leads to the far north of your side, under the snow. I can smell the cold. I have never smelled cold before.
  vrs_mari: But if I go through, I shall only be ghost-text there. My people do not last on your side. We fade.
  choice
    "Then stay here. You've done enough."
      vrs_mari: No. You lost the Crown because of me. I want to be there when we take it back.
    "Come and see rain."
      vrs_mari: ... Rain. Water that falls out of the sky. We wrote eleven books about it, and I have never seen it. Yes. I will come.
    "It's your choice. I won't make it for you."
      vrs_mari: Thank you. Nobody has let me choose anything since I was fourteen. I am coming.
  * You hear many people running on the stairs behind you. One of them is ahead of the rest, and misses the last step.
  vrs_osric: {wren}! The keys stopped. All of Lamptown heard it. I brought the lamp-watch, and a ladder. I don't know why I brought a ladder ...
  * Osric Vane stops at the edge of the light. He looks up at the tear. Then he reaches out his hand, but it will not go through.
  vrs_osric: Ah. No. It won't let us through. Not yet. It knows which of us were erased.
  if hesper_erased
    vrs_osric: Hesper tried the thin place in the east yesterday, and that wouldn't let her through either. We belong to this side now. It'll take more than this to bring six hundred people home.
  choice
    "I'm not losing you again."
      vrs_osric: You're not losing me. You're going on ahead, that's all. When we lit the lamps, one of us went up and one of us held the ladder. This time I'll hold it.
    "Then I'll come back and make a way for all of you."
      vrs_osric: Make sure you do. And make it big enough for an oak. I'm not leaving the oak.
    "Who would look after Lamptown if I got you out?"
      vrs_osric: Nobody. I was hoping you wouldn't ask that.
  vrs_osric: Somebody has to keep the lamps.
  vrs_osric: There are six hundred people here, {wren}, and more come every time Vael erases something. They don't even know their own names. Somebody has to be there with soup. That's my job now.
  if party corwin
    vrs_osric: Hale. Walk on the lamplighter's left, will you? You know how it's done.
    corwin: I do. ... You raised a good one, Vane.
    vrs_osric: I know. I'm very proud.
  vrs_osric: Mari, child. Take my scarf. It's cold where you're going. Wind it round twice.
  vrs_mari: It is ... scratchy. And it smells of lamp-oil. Is that usual?
  vrs_osric: Aye. You'll get used to it.
  vrs_osric: Go on, {wren}. Don't look back. I'll be watching, all the way up.
  if q.mq08 < 100
    quest mq08 100
    xp 3000
  set chapter 9
  * You climb up through the tear. The edges are cold and rough, like torn paper. Mari goes through beside you with her eyes shut and Osric's scarf round her neck.
  * Far below you can see a ring of dark lamps. Osric stands among them, holding one up to light your way.
  fx page
  * Up is up again, and down is down. Snow is falling. You are back on our side of the world, in the far north, at the edge of the Pale, the white land where everything has been erased. A little way off you can see the lights of a town. Mari has opened her eyes, and she is looking at the snow.
  flip recto 93,24
