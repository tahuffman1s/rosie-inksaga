# Quire 8: the Archive of Unsent Letters, the Deep Margin, the Binding.

[script vrs_rub_archive]
script:
  * The shelves here are cut with labels, in every script there has ever been. One has been rubbed nearly flat by passing hands. A rubbing brings it back:
  * "LETTERS TO THE DEAD: this way. LETTERS FROM THE DEAD: we regret that this section does not exist. Enquiries are very frequent."
  if !vrs_rub_arch_done
    set vrs_rub_arch_done
    add vrs_rubbings 1
    xp 350
    if party corwin
      corwin: I wrote one to Isolde, the year after the funeral. Burned it. I suppose that counts as posted, down here. I'd as soon not find it.

[script vrs_archive_boss]
script:
  if !vrs_archive_cleared
    * The innermost stack. Pigeonholes to the ceiling, every one stuffed with paper, and all of it stirring. Before the last cabinet stands a tall thing with many wings, each wing a page, sorting letters with hands it has too many of.
    "The Dead-letter Clerk": NOT KNOWN AT THIS ADDRESS. RETURN TO SENDER. SENDER NOT KNOWN. RETAIN. RETAIN. RETAIN.
    if mari_joined
      vrs_mari: That cabinet is the imperial post. Mine is in it. Clerk! I am the sender. I have come to collect.
      "The Dead-letter Clerk": SENDER IS DECEASED. LETTER IS UNDELIVERABLE. COLLECTION IS IRREGULAR.
      vrs_mari: I am not deceased. I am remaindered. And I am being irregular on purpose. It is a new accomplishment; pray stand aside and admire it.
    battle marginal_angel unsent_letter unsent_letter unsent_letter noflee
    set vrs_archive_cleared
    xp 1000
    * The wings fold. The letters settle. In the imperial cabinet, among ten thousand others, one small square of grey paper is sealed with an open book.
    give vrs_maris_letter
    if mari_joined
      vrs_mari: That is my hand. I was fourteen. I made my capitals too tall; my tutor despaired.
      vrs_mari: I will not open it here. A seal-word should be read once, aloud, at the door it was made for. And I confess I should like a little longer of not knowing what I said to her.
    if q.mq08 == 60
      quest mq08 70
    elif q.mq08 < 60
      * (The letter is Mari's own. What it opens, she has not yet told you.)

[npc vrs_seal]
name = The Sealed Scribe
sprite = char.ghost
face = face.folk.ghost.6
script:
  * A figure of pale writing stands in the gate, its hands folded, its face the smooth oval of a wax seal. It is not a person. It is a sentence somebody wrote in the shape of one, and the sentence is: NO.
  if has vrs_maris_letter and mari_joined and !ast_truth_known
    vrs_mari: That is my seal, and that is my letter, and I will not read the one to the other yet. You have not seen the Hall of Drafts, under my mother's palace in Asterane. I will not open this door for anyone who does not know who is behind it.
  elif has vrs_maris_letter and mari_joined
    vrs_mari: That is my seal. I made it in my own likeness. I was a very solemn child.
    * Mari breaks the wax on the grey letter. She reads it through once, to herself, and for a moment the lamplight does not go through her at all.
    vrs_mari: "Mother. I have taken it where they will not look. Do not send after me. If I do not come back, know that I was not afraid, or not very. The word is the one you said to me first of all, before I had a name for you to say."
    vrs_mari: ... Oh. Of course it is. I had it in my mouth the whole time and did not know it was the one.
    vrs_mari: Welcome.
    fx flash
    * The Sealed Scribe unfolds its hands. The oval of wax softens into something that is very nearly a smile, and then it is only writing, and then it is only the dark of an open door.
    * From below comes a slow sound, a long way down: a ring of keys, turning over.
    set vrs_seal_open
    if q.mq08 < 80
      quest mq08 80
    xp 600
    if party nib
      nib: "Welcome." On a prison door. Nib would not have guessed it in a thousand years. Nib would have tried "open" and "please" and a brick.
  elif has vrs_maris_letter
    * The letter in your pack stirs toward the seal, like a compass. But it wants its author's voice. Mari must be walking with you.
  else
    * Whatever word opens it, the Scribe will take no other. A notice beside the gate says the word was written once, in a letter, and never sent.

# ---------------------------------------------------------------- the Deep Margin

[script vrs_rub_margin_a]
script:
  * The cave wall is not stone. It is the edge of the page, seen from inside, and it is written on in a hand that presses through: the same small exact hand as the notes in the Hall of Drafts. He has had nothing else to write on.
  * "Day 1. They have gone. The scraped are arriving. They do not understand what has happened. I have explained. It did not help."
  * "Day 11,000. They are still arriving."
  if !vrs_rub_ma_done
    set vrs_rub_ma_done
    add vrs_rubbings 1
    xp 400

[script vrs_rub_margin_b]
script:
  * Lower down the writing is larger, and less exact, and goes over itself.
  * "Day 700,000. A man has begun to listen from above. He has lost a child. He asks me how to make a world where that does not happen. I told him: write nothing. He thinks it is a riddle."
  * And below that, very small, as if ashamed: "I should like to have been asked a different question."
  if !vrs_rub_mb_done
    set vrs_rub_mb_done
    add vrs_rubbings 1
    xp 400
    if mari_joined
      vrs_mari: He kept count. Every day. I sat at his gate two thousand years and never once went down to say good morning. I told myself I was guarding him. I think I was afraid he would ask me whether it had been worth it.

[npc vrs_oblivar]
name = Oblivar
sprite = char.oblivar
face = face.oblivar
script:
  if crown_taken
    vrs_oblivar: You came back down. Nobody comes back down. ... He has it, then. He is climbing. He will write his kind world at the top of the last mountain, and I shall rise through the hole he makes, because there will be nothing left to hold me under.
    vrs_oblivar: I do not want to. Put that in your margin, little blank, where no one else can strike it. The Editor did not want to.
  else
    vrs_oblivar: Go up. It is behind the gaoler. It has been behind the gaoler all this while, eight paces from my hand. They had a sense of humour once, the five.

[script vrs_oblivar_scene]
script:
  if met_oblivar
    end
  * The Binding. A long hall with no roof, only the dark going up. Something lies along the whole left side of it, under the floor, the way a watermark lies in paper. You cannot see all of it at once. You can see a hand. Each finger is a column.
  * There is a sound here that you have been hearing for some floors without knowing it. It is weeping. Not here. Everywhere above: six hundred in Lamptown, a city of ghosts, a fen, an archive. It all drains down to this room.
  * When the voice comes it is not loud. It is exact. It sounds like a very tired man reading aloud from somebody else's letter.
  vrs_oblivar: A reader. With nothing written on it. They sent me a blank page at last; and I have no pen.
  vrs_oblivar: Marginalia. You have grown thin. You sat at my door for two thousand years. I counted. You never knocked.
  if mari_joined
    vrs_mari: I was afraid you would ask whether I had done right.
    vrs_oblivar: I was afraid you would ask me the same. So. We have each wasted an age on good manners. It is very like your people. It is, I find, a little like me.
  choice
    "You said no, once. I came to see who that was."
      vrs_oblivar: That one is still here. He is under a great deal. You would have to dig.
    "You're the voice in Vael's ear."
      vrs_oblivar: I am a voice. He put his ear to the floor. I did not ask him to. Nobody has asked me anything in two thousand years; they only listen, and then do as they meant to.
    "You don't look like a god."
      vrs_oblivar: No. I look like a correction. That is all I ever was. A mark in a margin that says: this could be better.
  vrs_oblivar: I read every draft. I am the only one who ever did. Do you know what every one of them has in common, little blank?
  vrs_oblivar: The crying.
  vrs_oblivar: The giants cried, and did not know why. Asterane cut out its tears and cried inside, like a house with the shutters closed. Your world weeps in the open, every hour; it comes down through my ceiling like rain. I have been lying under a leak for two thousand years.
  if has vrs_letter_child
    * In your pack, a small folded paper has begun to rustle. The child's letter, from the Archive. Addressed in round careful capitals: TO THE ONE WHO SAID NO.
    choice
      "Somebody wrote to you. It was never sent. May I read it?"
        vrs_oblivar: ... To me. Nobody writes to me. They write about me. In the past tense.
        * You read it aloud. It is four lines long. "To the one who said No. Thank you. I hope it is not too dark where they put you. I am leaving this on the step in case there is a post. From Perpetua, aged seven, of Lantern Row."
        * The weeping that fills the hall does not stop. But for the length of a breath there is another sound under it, very low, that has no name, because nobody has heard it before. It may be the Editor finding nothing to correct.
        vrs_oblivar: Aged seven. Her capitals are uneven. The R is backward.
        vrs_oblivar: Let it stand.
        take vrs_letter_child
        set vrs_oblivar_thanked
        xp 1500
      "(Keep it. He's had enough of other people's words.)"
        * You leave the letter where it is. It goes quiet, after a while.
  vrs_oblivar: He will take the Crown and write a kind world. And it will cry too. They always do; it is in the grain of the paper.
  vrs_oblivar: And I will be so tired.
  choice
    "Then help me stop him."
      vrs_oblivar: With what hand? I am bound. I can only say what is wrong with a thing. I told him what was wrong with the world, and he heard it as an order. That is the whole of my crime, and it is quite large enough.
    "A clean page doesn't cry because nobody's on it. That isn't mercy. It's just quiet."
      vrs_oblivar: ... Yes. I knew that, once. I wrote it in a margin. "Cruel without knowing it" was my note on the giants, and a blank is crueller, for it does not even have the giants. You are quoting me to myself. It is unkind of you. Do it again some time.
    "I'm sorry they did this to you."
      vrs_oblivar: Don't. Pity is the one thing I can still correct. I argued for the first knife. I only objected to the second. That is not innocence. That is merely a sense of proportion.
  if party elowen
    elowen: I am being forgotten, Editor. It has reached my elbow. When it is finished, shall I come to you?
    vrs_oblivar: You will come to the lamplighter's town, Leafwrit, and be given soup. I shall only hear you. I shall hear you very clearly. You have a low voice and you do not waste it.
  if party corwin
    corwin: You refused an order. I obeyed one. I've spent nine years wishing I'd been you. Now I see what it paid, I'm not so sure.
    vrs_oblivar: It paid this. I would refuse again. Not out of courage; I have simply had time to check my working, and I was correct.
  if party saffi
    saffi: We draw your mark. Every scrivener, every day. "Let it stand." You're in every ward in the world and nobody knows it's you.
    vrs_oblivar: Then I have been saying no for two thousand years with other people's hands. That is ... I did not know that. Thank you. It is rare to be given a fact.
  if party nib
    nib: Nib has a question for the big sad floor. The motley one made a wager, on Nib's village, and something laughed and took the bet. Was that you?
    vrs_oblivar: No, small one. I do not laugh. That was Nix; it would bet on a funeral. I only heard your forty houses arrive. They sang as they came through. It was the first thing in an age that was not weeping. I was sorry when they stopped.
  vrs_oblivar: The Crown is at the head of the hall, where the child left it. The five set a gaoler over me before they went: the Warden of the Margin, with a key for every name I might call out to. It will not let you pass. It was made not to wonder why.
  vrs_oblivar: Go up, blank page. I cannot read what you will do. Do you know how long it is since I did not know how a thing would end?
  vrs_oblivar: It is almost like not being tired.
  set met_oblivar
  if q.mq08 < 90
    quest mq08 90
  xp 1500

[script vrs_warden_scene]
script:
  if vrs_warden_dead or !met_oblivar
    end
  * A robed shape fills the hall from wall to wall. It has no face under the hood, only the shadow of one. At its belt hangs an iron ring the size of a cartwheel, and every key on the ring is a quill, and every quill has a name cut in the shaft.
  * It turns the ring over, slowly, looking for yours. The quills click past. It reaches the end, and begins again. It has never had to begin again.
  if mari_joined
    vrs_mari: It cannot find you. It has a key for every name ever written, and you are not on the ring. I believe it is confused. I did not know it could be.
  if party brakka
    brakka: A gaoler with no charge sheet, holding a prisoner with no trial, on behalf of five judges who've run off. Counter-argument has been WAITING for this case.
  battle margin_warden noflee
  set vrs_warden_dead
  * The Warden kneels, as a building kneels. The ring falls, and bursts, and ten thousand quills go skittering across the floor of the Binding, each one humming its own name.
  * Far above, in a town of mismatched roofs, a sound like distant keys, which everyone there has heard all their second lives, stops. Six hundred people look up.
  xp 3000

[script vrs_crown_scene]
script:
  if crown_taken or !vrs_warden_dead
    end
  * The head of the hall. A plain stone, and on it a plain grey circlet, the colour of a page that has been written and washed and written again. There is no dust on it. Dust is a kind of record, and nothing has been able to read this well enough to settle.
  vrs_mari: There. I put it down when I was fourteen, and I have not been able to cross the last eight paces since. I could feel it reading me. It reads everyone. It finds the name, and then it is only a crown, and whoever wears it is only a king.
  vrs_mari: It will not sit on anyone who can be read. It was made to rewrite the world, and a hand with a name already written will only write its own name larger. We did not understand that when we forged it. I understood it on the stair.
  * She lifts the Crown, with both hands, as if it weighed a great deal, and holds it out. It weighs nothing. It is like being handed the idea of a hat.
  give vrs_crown
  vrs_mari: I give this to the one I cannot read. Do not put it on. Not here; not yet; perhaps not ever. Only carry it where he cannot follow, which is to say: in your pack, among the bread.
  choice
    "You don't have to carry this alone any more."
      vrs_mari: No. I find I do not. It is a curious lightness. I shall need a little time to learn how to stand up straight without it.
    "Two thousand years of guard duty, and I get it for free."
      vrs_mari: You get it for nineteen years of being nobody in a village, which the lamplighter tells me was hard work. I consider the account even.
    "What happens to you now?"
      vrs_mari: I do not know. Is that not extraordinary? Ask me again in an hour. I should like to practise not knowing.
  vrs_mari: Sit. All of you. I have one line of the Dusk hand that is good for the weary; my nurse wrote it over me when I would not sleep.
  heal
  * And from the dark at the foot of the hall, where you came in, there is a slow, delighted clapping.
  "Mister Dele": Oh, well DONE. Insert applause. A gaoler deleted, a seal broken, a princess transposed, and the little blank holding the very thing. I couldn't have set it better myself. I didn't have to! You did all the carrying.
  * He comes up the middle of the Binding between the pillars, in black and white, twirling a quill as long as a scythe. He steps over the fallen keys like a man avoiding puddles.
  "Mister Dele": I shall take that. And then, I think, the frog. And then, for the look of the thing, the rest of the paragraph.
  if party nib
    nib: Motley man. Nib has something of yours.
    "Mister Dele": The little redistributor! Still running? I'd quite forgotten what it was you took. A button, was it? A bell?
    nib: A button. Off your coat. The day you stood on our bell-frame. Nib took it so there would be one thing in the world that proved you had been there. So that it was not nobody who did it. So that it was YOU.
    "Mister Dele": ... How tediously sentimental. Dele.
    * The line he draws goes through Nib. And stops. And hangs in the air, shivering, like a pen that has met a knot in the paper.
    nib: You cannot strike Nib. Nib is a song now. Forty houses sing Nib every evening on the back of the page, with thunder. You'd have to rub out the tune. And the tune is very, very silly. It sticks.
    "Mister Dele": Stet? ... No. No, no. I don't DO stet.
  else
    "Mister Dele": The frog's not with you? Pity. I had a thing prepared. Well: stet, stet, stet ... no. Dele.
  if party corwin
    corwin: Behind me, lamplighter. He's been owed this since a gate in Highcalder.
  battle dele_3 noflee
  * The great quill snaps across. Mister Dele looks at the two halves with real interest, like a man reading his own name on a list.
  "Mister Dele": Oh. A correction. To me. Do you know ... I never once wondered ... what it was like from this end ...
  * He draws a line through the air, out of habit. There is nothing in front of it but himself. The motley goes white, then the white goes, and the mask falls and rings on the floor with nothing behind it. It is still grinning. It has no other expression to use.
  set dele_dead
  if party nib
    * Nib walks over to the mask. He takes a small bone button out of his vest, looks at it for a while, and sets it down on the floor beside the grin.
    nib: There. Returned. Nib is not a thief.
    nib: ... Forty houses. One bell. One mother, with a pot. All paid.
    xp 1000
  xp 2500
  fx shake
  * And then the dark above the Binding tears.
  * Not a door; he has no need of doors. A rent in the page, a long ragged slit with daylight in it: cold white daylight, snow-light, from somewhere far to the north of the world. A man stands on the other side, looking down, with five colours burning steadily in his left hand.
  fal_vael: Thank you, Mister Dele. That will be all. You were always more use as a diversion than as a clerk.
  fal_vael: And thank you, Serenity. I could never have found it. I can read every hiding-place in the world; I could not read a place that a child hid from herself. I needed someone to carry it out to where I could see.
  * He does not reach for it. He writes. One line, with a Plume, on the air: and the Palimpsest Crown is not in your hands. It is in his. He looks at it the way he looked at you in the vault: a faint frown, as at a face half remembered.
  take vrs_crown
  set crown_taken
  fal_vael: It will not sit on me. I know. It reads me, and finds a father, and declines. But at the Last Page, with the five to hold it down, it will not need to sit. It need only be near.
  choice
    "Vael. There's a town down here. Everyone you erased. You should look."
      fal_vael: ... I know there is a Verso. I have never looked. If I looked, and she were not there, I could not go on. And if she were, I could not go on either. So I do not look. It is the one cowardice I permit myself.
      * In the hall below him, something vast shifts under the floor, as though it would speak. It does not. Perhaps it has learned what comes of answering him.
    "You're not writing a kind world. You're writing a quiet one."
      fal_vael: I have heard the difference argued. By a voice wiser than yours, and more tired. I have decided that quiet will do.
    "I'm coming for that."
      fal_vael: I know. I shall leave the rent open a moment. It is a long walk otherwise, and I find I should prefer you to be there. I do not know why. There is a gap where the reason ought to be.
  * He turns and walks away into the white. The rent in the page hangs open behind him, already beginning to knit at the corners.
  vrs_mari: He has left it open. That is the road. It comes out in your north, under the snow; I can smell the cold. I have never smelled cold.
  vrs_mari: If I go through, I shall be ghost-text on the living side. We do not last there. We fade. I have read the accounts.
  choice
    "Then stay. You've done enough."
      vrs_mari: I have done one thing, two thousand years ago, and then sat down. No. I gave you a crown and he took it out of your hands on my account. I should like to be present when it is taken back.
    "Come and see rain."
      vrs_mari: ... Rain. Water that falls on purpose. We wrote eleven treatises. Yes. I think I should fade a great deal sooner from never having seen it.
    "It's your choice. I won't make it for you."
      vrs_mari: Thank you. It is the first one I have been offered since I was fourteen. I shall use it at once, before anyone changes their mind.
  * There are running feet on the stair behind you: a great many, and one pair ahead of the rest, missing the last step.
  vrs_osric: {wren}! The keys stopped. All Lamptown heard it. I brought the lamp-watch, and a ladder, I don't know why I brought a ladder ...
  * Osric Vane stops at the edge of the light from the rent. He looks up at it. Then he puts out his hand, and the light goes round his fingers, and his fingers do not go through.
  vrs_osric: Ah. No. Not for us. Not yet. It knows who was struck out and who wasn't; it's a very exact sort of hole.
  if hesper_erased
    vrs_osric: Hesper tried the east thin place yesterday and it turned her back like a polite doorman. We're written on this side now. It'll take more than a slit to bring six hundred people home.
  choice
    "I'm not leaving you down here twice."
      vrs_osric: You're not leaving me. You're going on ahead. There's a difference, and I taught it to you with a ladder: one goes up, one holds the foot.
    "Then I'll come back with a wider road."
      vrs_osric: See that you do. Make it wide enough for an oak. I'm not leaving the oak.
    "Who keeps Lamptown if I get you out?"
      vrs_osric: There's the question I was hoping you wouldn't think of. Nobody. So.
  vrs_osric: Somebody has to keep the lamps.
  vrs_osric: Six hundred people, {wren}, and more every time that man lifts his hand, and every one of them comes through not knowing their own name. Somebody has to be standing there with soup. It turns out that's what I'm for. I'd wondered.
  if party corwin
    vrs_osric: Hale. Walk on the lamplighter's left. I gather you know the drill.
    corwin: I know it. ... You've a good child, Vane.
    vrs_osric: I know. I'd say I raised one, but I think I mostly held the ladder.
  vrs_osric: Mari, child. Take my scarf. It's cold where you're going, and you've never had to know what that means. Wind it twice.
  vrs_mari: It is ... scratchy. And it smells of lamp-oil. Is that usual?
  vrs_osric: That's what warm smells like. You'll get used to it.
  vrs_osric: Go on, {wren}. Don't look back. I shall be looking at you, and one of us has to see where you're putting your feet.
  if q.mq08 < 100
    quest mq08 100
    xp 3000
  set chapter 9
  * You climb. The edges of the rent are cold, and rough, like torn paper. Mari goes through beside you with her eyes shut and Osric's scarf wound twice.
  * Behind and below, growing small: a ring of dark lamps, and one man among them with his hand up, not waving. Holding it steady, the way you hold a light for somebody on a stair.
  fx page
  * (You have come through the page. Turn the reader the right way up.)
  * Snow. Real snow, falling on purpose. The far north of the world, at the edge of the Pale; and a little way off, the last lit windows before the white. Mari has opened her eyes. She is looking at the snow as one looks at a letter in a hand one knows.
  flip recto 93,24
