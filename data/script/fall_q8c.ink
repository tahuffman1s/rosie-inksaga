# Quire 8: Asterane-Beneath, the ghost-text capital, and the Hall of Drafts.

[shop ast_halcyon_shop]
name = Mistress Halcyon's
items = staff_7 robe_7 light_7 knife_7 ring_wit ring_will dusk_ward dawn_ward blank_ward clear_lens wakeful_pin

[shop ast_pear_shop]
name = Remembered Fruit
items = well_water strong_tea lozenge burn_balm eyewash travel_bread

[script ast_city_enter]
script:
  if !ast_arrived
    set ast_arrived
    * Asterane-Beneath. It stands where Highcalder stands on our side. You see pale towers and long straight streets. The river runs uphill.
    * The people here were erased two thousand years ago. You can see right through them. They bow as you pass.
    if mari_joined
      vrs_mari: This is my city. It is not as solid as it was. One can see through the Treasury now. The Treasurer would have hated that.
      vrs_mari: They will be polite to you. They do not know how to be anything else. We used our magic to take away our anger and our grief, a little at a time. We thought it was sensible.
    if party corwin
      corwin: Nobody's looking at my sword. In every town I've ever been to, somebody looks at the sword. I don't like it.
    if party saffi
      saffi: There's Late Asteranean writing over every door, and I can read ALL of it. I'm going to need more paper. I'm going to need a cart.
    if party brakka
      brakka: Look at that ceiling! There's no mortar in it. They built it with magic. It's very good work. I hate it.

# ---------------------------------------------------------------- the avenues

[npc ast_herald]
name = Herald of the North Gate
sprite = char.ghost
face = face.folk.ghost.0
script:
  ast_herald: Welcome to Asterane, city of the unfading. Here is the news of the day.
  ast_herald: The Empress has visited the fountains. The Third Legion has come home from the Giant Marches with honour. There may be rain on Thursday.
  ast_herald: ... Forgive me. I know the news is two thousand years old. It is all I have.
  if mari_joined
    ast_herald: Serenity! You are walking with the living. Shall I announce it? I would so like to announce something new.
    vrs_mari: You may announce it, Herald.
    ast_herald: HEAR, ASTERANE: THE PRINCESS-SCRIBE HAS COMPANY! ... Thank you. I enjoyed that very much.

[npc ast_lampwright]
name = Lampwright Sorrel
sprite = char.ghost
face = face.folk.ghost.0
script:
  ast_lampwright: You carry a lamplighter's knife. So we do the same work! Our lamps are different. They burn dark, and I light them by taking the light away.
  ast_lampwright: In his first week here, your man from Lamptown came down the south road and asked to borrow a ladder. Nobody had asked me for anything in nineteen hundred years. I gave him four.

[npc ast_vespers]
name = Lord and Lady Vesper
sprite = char.ghost
face = face.folk.ghost.5
script:
  ast_vespers: My lady wife believes that the fountain was moved three paces east, in the reign of the fourth Empress.
  "Lady Vesper": It was moved, my lord. I was there. You were also there. You were looking at a bird.
  ast_vespers: We were talking about it on the afternoon the city was erased. We have not finished yet.
  "Lady Vesper": We never raise our voices. Our people took away their anger long ago. It makes our quarrels very long.
  choice
    "Why don't you measure it?"
      ast_vespers: ... Measure it?
      "Lady Vesper": Count the steps from one side to the other, my lord.
      ast_vespers: But if we settled it, what would we talk about? No, no. Please do not measure it.
    "You sound like a happy couple."
      "Lady Vesper": We are. Do not tell him.

[npc ast_mapmaker]
name = Mapmaker Ilex
sprite = char.ghost
face = face.folk.ghost.2
script:
  ast_mapmaker: I am making a map of your world from below. I find my way by the wells. That one is your capital. It went dark three nights ago, so I have had to colour it grey.
  ast_mapmaker: It is difficult work. From here your coasts are the wrong way round, and your rivers run backward. And there is a hole in the north. I do not know what to write there.
  if party saffi
    saffi: You're using the wells to measure from! But you've got Zahirat too far west. The Great Library's well is the one by the palace kitchens, not the one in the Night Bazaar.
    ast_mapmaker: ... Is it? Is it really? In two thousand years, nobody has ever corrected me. Thank you, madam! Would you look at the coastline too?

[npc ast_doctor]
name = Doctor Quillane
sprite = char.ghost
face = face.folk.ghost.1
script:
  ast_doctor: I am a physician. I have not had a patient since we ended all illness. I practise on the statues.
  ast_doctor: But you have bruises! And a cough! Is that one LIMPING? Oh, how wonderful. Sit down, all of you.
  heal
  ast_doctor: There. I had forgotten how good it feels to help somebody.

[npc ast_astronomer]
name = Astronomer Peregrine
sprite = char.ghost
face = face.folk.ghost.3
script:
  ast_astronomer: You call those lights stars, and you wish on them. So did we. From this side you can see what they are. They are wells. Every one is a thin place, where the two sides of the world almost touch.
  ast_astronomer: There is a dark patch in the north. It grows a little each month, and the wells there are going out one by one.
  ast_astronomer: I have named it the Colophon. That is the last page of a book, where it says who made it.

[npc ast_twins]
name = The Lantern Twins
sprite = char.ghost
face = face.folk.ghost.2
move = wander
script:
  "First twin": We are nine. We have been nine for two thousand years. We know every game.
  "Second twin": We have played every game eleven thousand times. We always know who wins.
  "First twin": Do you know a game we do not know?
  choice
    "One of you is the Plume of Tides, and one is the Plume of Stone. Stone has to stand still."
      "Second twin": ... That is new. That is NEW! Who wins?
      "First twin": We don't know. We don't KNOW who wins! Quickly, stand still!
      scene leave ast_twins
    "I'm not very good at games."
      "First twin": Neither are we, any more.

[npc ast_pear_seller]
name = Fruiterer Amaranth
sprite = char.ghost
face = face.folk.ghost.5
script:
  ast_pear_seller: Pears! I must be honest with you. They are only the memory of pears. But they will fill you up.
  shop ast_pear_shop

[npc ast_auberon]
name = Preceptor Auberon
sprite = char.ghost
face = face.folk.ghost.2
script:
  if mari_joined
    ast_auberon: Serenity. You have not come to a lesson in one thousand nine hundred and ninety-eight years. I have marked you absent every morning.
    vrs_mari: I am sorry, Preceptor. I was guarding the gate of the Deep Margin.
    ast_auberon: That is no excuse. ... Who is this with you? I look, and I cannot read a name.
    vrs_mari: No. Nobody can. Is it not wonderful?
    ast_auberon: It is very odd. ... Go carefully, Serenity. I have marked you present today. Please come back safely.
  else
    ast_auberon: I was the Princess-Scribe's teacher. She has not come to a lesson in a very long time. I mark her absent every morning.
    ast_auberon: She was the best pupil I ever had, and the only one who argued. She once asked me why we had used magic to get rid of death. I had no answer, so I gave her extra homework.

[npc ast_gardener]
name = Gardener Linnet
sprite = char.ghost
face = face.folk.ghost.6
script:
  ast_gardener: This is the Empress's walled garden. Sentinel Nine guards the gate and asks for the word of the day. It learned that word on the morning the city was erased, and it still wants the same one.
  ast_gardener: I have not been inside for two thousand years. The Laureate wrote the daily words, and she may remember that one. Her house is in the north-east. Please do not break the Sentinel. It means no harm.

[quest ast_golem_q]
name = The Courteous Sentinel
kind = side
region = The Verso
level = 33
stage 10 = Sentinel Nine guards the Empress's walled garden in Asterane and wants a word of the day that is two thousand years old. The Laureate wrote the daily words, and her house is in the north-east of the city. Or you could simply break the Sentinel.

[npc ast_sentinel]
name = Sentinel Nine
sprite = char.knight
face = face.folk.knight.3
script:
  if ast_golem_spoken
    ast_sentinel: I AM STANDING OVER HERE. ONE CAN SEE THE POOL.
    end
  ast_sentinel: HALT. THIS IS THE GARDEN OF HER SERENITY THE EMPRESS. STATE THE WORD OF THE DAY.
  if q.ast_golem_q == 0
    quest ast_golem_q 10
  choice
    "'Presently.'" if ast_knows_word
      ast_sentinel: ... THAT IS THE WORD. I HAVE WAITED SEVEN HUNDRED AND THIRTY THOUSAND DAYS FOR SOMEONE TO SAY IT.
      ast_sentinel: PASS, FRIEND. I SHALL GO AND STAND OVER THERE NOW. I HAVE NEVER STOOD OVER THERE.
      scene walk ast_sentinel 41,22
      set ast_golem_done
      set ast_golem_spoken
      quest ast_golem_q 100
      xp 700
    "I don't know it."
      ast_sentinel: THEN YOU MAY NOT PASS. I AM SORRY. I AM TRULY SORRY.
    "Stand aside, or we'll take you apart."
      ast_sentinel: I UNDERSTAND. BUT I MUST DEFEND THE GATE. PLEASE DO NOT TAKE IT PERSONALLY.
      battle asteranean_golem asteranean_golem
      if won
        scene fall ast_sentinel
        * Sentinel Nine lies in the gateway. The garden is open. On the other side of the wall, the gardener has stopped working.
        set ast_golem_done
        quest ast_golem_q 100
        xp 500

[script ast_rub_garden]
script:
  * One stone near the pool has writing on it in a different hand, quick and young. You take a rubbing.
  * "Mother says I am not to argue with the gods. I asked which ones. She said all six. I said, but the sixth agrees with me. She sent me to bed. M."
  if !ast_rub_garden_done
    set ast_rub_garden_done
    add vrs_rubbings 1
    xp 300
    if mari_joined
      vrs_mari: I was eleven. I had been reading what the sixth god, the Editor, wrote about the first world. His notes were strict, but they were fair. I liked him.

# ---------------------------------------------------------------- Lantern Row and the census

[quest ast_census_q]
name = The Census of Asterane
kind = side
region = The Verso
level = 32
stage 10 = Registrar Thessaly is two thousand years behind with counting the people of Asterane. Count three households on Lantern Row, in the south-west of the city: House Ammery (the house with the door), the Widow Corisande, and House Tolliver.
stage 20 = The count is done: four at Ammery, one at Corisande's, and House Tolliver is empty. Report to the Registrar.

[npc ast_registrar]
name = Registrar Thessaly
sprite = char.ghost
face = face.folk.ghost.5
script:
  if q.ast_census_q == 0
    ast_registrar: This is the Office of the Census. We count everyone in the city. The count for the year we were erased is a little late, because my counters were erased too.
    ast_registrar: You are solid. You can knock on a door and people will hear you. Would you count Lantern Row for me? There are three households. I will put you in the census too, if you like.
    ast_registrar: What is your name? ... How strange. The pen will not write it. I shall put: "One person, no name, well-behaved."
    choice
      "I'll count your three households."
        quest ast_census_q 10
        ast_registrar: Ammery, Corisande and Tolliver. I need to know how many people live in each house. Do not let them tell you their life stories.
      "Another time."
        ast_registrar: There is no hurry.
  elif q.ast_census_q == 10 and ast_c1 and ast_c2 and ast_c3
    quest ast_census_q 20
    run ast_census_end
  elif q.ast_census_q == 20
    run ast_census_end
  elif q.ast_census_q == 10
    ast_registrar: Ammery, Corisande and Tolliver. They are in the south-west, on Lantern Row. Count the people in each house.
  else
    ast_registrar: The count is finished at last. I have started on the following year. Nothing happened in it, so it will not take long.

[script ast_census_end]
script:
  ast_registrar: Ammery, four, one of whom is resting. Corisande, one, and a drawing of a cat. And Tolliver?
  ast_registrar: Empty? "Gone up", the neighbour says. So they have slipped through to your side of the world, to your capital. The people there will take them for ghosts. I do not know how to write that down.
  choice
    "Put them down as away. They're only on the other side."
      ast_registrar: "Away." Yes. Then they may come home some day. I shall keep a line for them.
      set ast_tolliver_abroad
    "Put them down as lost. A count should be honest."
      ast_registrar: "Lost." ... We have never written that word in a census before. We thought nobody could be lost here.
      ast_registrar: But it is true. ... How is it spelled?
      set ast_tolliver_lost
  quest ast_census_q 100
  gold 600
  give seed_luck
  xp 800
  ast_registrar: Here is your fee. The fourth Empress fixed the price, so I am afraid it is a little out of date.

[npc ast_under_clerk]
name = Under-clerk Fennimore
sprite = char.ghost
face = face.folk.ghost.0
script:
  ast_under_clerk: I file the census papers when they come in. None have come in for two thousand years. It is a quiet job.

[npc ast_ammery_f]
name = Master Ammery
sprite = char.ghost
face = face.folk.ghost.2
script:
  if q.ast_census_q == 10 and !ast_c1
    ast_ammery_f: The census! At last! There are four of us. Myself, my wife, our daughter Clemency, and my wife's mother, who is resting.
    ast_ammery_f: She lay down on the afternoon we were erased, and she has not got up since. We do not disturb her. But please count her. She would hate to be left out.
    set ast_c1
  else
    ast_ammery_f: Four people, and one is resting. Nothing ever changes here.

[npc ast_ammery_m]
name = Mistress Ammery
sprite = char.ghost
face = face.folk.ghost.7
script:
  ast_ammery_m: Will you have some tea? It is only the memory of tea, I am afraid. Clemency, a cup for our guest. One of the good ones.
  ast_ammery_m: Please excuse the house. Every day here is the same Tuesday. I do try to change the flowers.

[npc ast_ammery_d]
name = Clemency Ammery
sprite = char.ghost
face = face.folk.ghost.7
script:
  ast_ammery_d: Are you really from the other side? Is it true you get OLDER there? On purpose?
  choice
    "Not on purpose. It just happens."
      ast_ammery_d: It just HAPPENS? I have been sixteen for two thousand years. I would give anything to be seventeen.
    "It's not that exciting."
      ast_ammery_d: You only say that because you can do it.

[npc ast_ammery_g]
name = The grandmother, resting
sprite = char.ghost
face = face.folk.ghost.5
script:
  * A pale old lady lies on the day-bed with her eyes closed. She is the first person you have seen in Asterane who looks tired.
  "Grandmother Ammery": I am not asleep. I am waiting for the day to be over. It has been a very long day. Tell them I am resting.

[npc ast_corisande]
name = The Widow Corisande
sprite = char.ghost
face = face.folk.ghost.6
script:
  if q.ast_census_q == 10 and !ast_c2
    ast_corisande: One person. Myself. And a cat, though it is only a drawing of a cat. My husband drew it, a week before he chose to die.
    ast_corisande: Oh yes. A few people did, even here. He thought a life should have an end. The others said he was ill. I am the only widow in Asterane. Write down "one".
    set ast_c2
  else
    ast_corisande: The neighbours feel sorry for me. They need not. I loved my husband, and I remember him well.

[npc ast_neighbour]
name = Goodman Lark
sprite = char.ghost
face = face.folk.ghost.0
script:
  if q.ast_census_q == 10 and !ast_c3
    ast_neighbour: Tolliver? They have gone up, all five. One night there was a noise like a page turning, and the house was empty.
    ast_neighbour: It happens where the world is thin. A house slips through to your side, and your people think it is haunted. Their door is still here. I knock on it now and then, to be friendly.
    set ast_c3
  else
    ast_neighbour: I keep the Tollivers' step swept, in case they come home.

# ---------------------------------------------------------------- interiors

[npc ast_hospitaller]
name = Hospitaller Benedick
sprite = char.ghost
face = face.folk.ghost.1
script:
  ast_hospitaller: Welcome to the Hospitable Interval. You are our first guests in two thousand years. We have aired the beds every day.
  choice
    "A room, please."
      inn 80
    "I'd like to change who walks with me."
      party
    "What do you charge the dead?"
      ast_hospitaller: We are not dead. We were erased. It is quite different.
    "Nothing."

[npc ast_guest_a]
name = Senator Oriel
sprite = char.ghost
face = face.folk.ghost.2
script:
  ast_guest_a: I voted for the Crown. We wanted to make something that would let our people write their own lives, so that no god could ever change them. Ninety of us voted yes, and four voted no.
  ast_guest_a: The four asked, "What if the gods are angry?" We said the gods would understand. ... They did not.

[npc ast_guest_b]
name = A traveller, Faded
sprite = char.faded
face = face.folk.faded.2
script:
  * This man is not from Asterane. He is grey and solid. He is one of the Faded, who are only half erased. He has a cup of tea and has not touched it.
  "Faded traveller": They're kind here. They keep bringing me tea. I can't taste it, but I don't like to tell them.

[npc ast_halcyon]
name = Mistress Halcyon
sprite = char.ghost
face = face.folk.ghost.6
script:
  ast_halcyon: Robes, staves and gifts. Everything here is two thousand years old, and it is still in fashion.
  if mari_joined
    ast_halcyon: Serenity! You have grown so thin. I can see the wall through you.
  shop ast_halcyon_shop

[npc ast_poet_npc]
name = The Laureate, Cassivere
sprite = char.ghost
face = face.folk.ghost.0
script:
  ast_poet_npc: I wrote the words of the day. Every morning I gave the gates of Asterane a new password, and I never used the same one twice. I was proud of that.
  if q.ast_golem_q == 10 and !ast_knows_word
    ast_poet_npc: The word for the day the city was erased? I remember it well. I sat up all night over it. I wanted a word for a city that would never end.
    ast_poet_npc: I chose "Presently". It means "soon, but not yet". We thought we had all the time in the world.
    ast_poet_npc: The gods struck at noon. I have wished ever since that I had picked another word. Give it to the Sentinel. It is still waiting to hear it.
    set ast_knows_word
  else
    ast_poet_npc: I have written nothing since then. I do not know how, any more.

[npc ast_varro]
name = Strategos Varro
sprite = char.ghost
face = face.folk.ghost.3
script:
  if q.ast_apology_q == 0
    ast_varro: I am Varro, Strategos of the Third Legion. I was standing here when the city was erased, so I stay here. A soldier holds his post.
    ast_varro: In the last council I said we should give up the Crown and beg the gods for mercy. The Princess-Scribe was twenty. She said the gods were afraid of us and would show no mercy. I called her a child in front of everyone. That night she took the Crown and was gone.
    ast_varro: She was right. I wrote to tell her I was sorry, but I was afraid to send it. The letter will be in the Archive to the west, with all the others that were never sent. I cannot go. The letters there attack the people who wrote them. Will you bring it to me?
    quest ast_apology_q 10
  elif q.ast_apology_q == 10 and has vrs_letter_varro
    ast_varro: That is my writing. You found it. ... I have fought giants, and I was less afraid of them than of this letter.
    choice
      "Give it to her yourself. She's standing right here." if party mari
        ast_varro: Serenity. I ... I must ask you to ...
        mari: Strategos Varro. You called me a child in front of ninety senators.
        ast_varro: I did, Serenity. I am ashamed of it.
        mari: I was twenty, and I did not sleep for a week afterwards. Give me the letter. ... You have underlined "wrong" three times. Thank you, Strategos. I shall keep it.
        set ast_varro_forgiven
      "I'll see that she gets it."
        ast_varro: Thank you. Tell her that the Third Legion held its post. And tell her that I was wrong.
      "Keep it. Tell her yourself, when you can."
        ast_varro: ... Yes. You are right. I wrote it down because I was afraid to say it. I shall practise until I can.
        set ast_varro_keeps
    take vrs_letter_varro
    quest ast_apology_q 100
    give dusk_ward
    give seed_guard
    xp 800
  elif q.ast_apology_q == 10
    ast_varro: My letter is in the Archive of Unsent Letters, far to the west. The writing is very neat. Be careful. It will probably bite.
  else
    ast_varro: I still hold my post. I have sat down twice.

[quest ast_apology_q]
name = The Strategos's Apology
kind = side
region = The Verso
level = 33
stage 10 = Two thousand years ago Strategos Varro of Asterane wrote to tell the Princess-Scribe he was sorry, and never sent the letter. It is in the Archive of Unsent Letters, west of Lamptown. Bring it to him.

# ---------------------------------------------------------------- the palace and the Hall of Drafts

[npc ast_chamberlain]
name = Chamberlain Ammeline
sprite = char.ghost
face = face.folk.ghost.7
script:
  if !mari_joined
    ast_chamberlain: The stairs to the Hall of Drafts are closed until the Princess-Scribe comes back. Those are her orders. She has been gone for some time.
    ast_chamberlain: I am sorry, but I must stand exactly here. I have stood here since the city was erased.
  else
    ast_chamberlain: Serenity! The stairs are open. Look, I have stepped aside! I have not moved in two thousand years. My knees hurt.
    ast_chamberlain: Be careful. The Hall is not as you left it. Creatures have come up from below, things the gods began to make and never finished. They are not friendly.

[npc ast_throne_page]
name = Page of the Empty Chair
sprite = char.ghost
face = face.folk.ghost.1
script:
  ast_throne_page: I look after the Empress's chair. She was erased with her hand on her daughter's shoulder. She never arrived here. Some people did not. But the chair did, so I look after it.

[npc ast_archivist]
name = Keeper of Drafts
sprite = char.ghost
face = face.folk.ghost.0
script:
  ast_archivist: There are three great pages in the hall below. The first shows the first world. The second shows ours. The third was blank when we hung it, and has filled itself in since. That one is your world. We have been reading about you.
  ast_archivist: In your world, people die. The gods wrote it that way because they were afraid of us. I wish they had talked to us first.

[script ast_rub_drafts]
script:
  * There is writing on a pillar in the Hall of Drafts. The Asteraneans carved something here, and later someone scratched over it, very hard. You take a rubbing of the newer writing.
  * It is a list: "DRAFT 1: crude. DRAFT 2: vain. DRAFT 3: afraid. NEXT:" There is nothing after that. The stone there has been rubbed smooth, as if by a thumb.
  if !ast_rub_drafts_done
    set ast_rub_drafts_done
    add vrs_rubbings 1
    xp 350

[script ast_drafts_scene]
script:
  scene lift draft1
  scene lift draft2
  scene lift draft3
  scene put draft1 8,5
  scene put draft2 10,5
  scene put draft3 12,5
  if ast_truth_known
    end
  scene hero 10,7
  scene here vrs_mari 9,7
  scene face hero 10,5
  scene face vrs_mari 9,5
  * This is the lowest hall. Three great pages hang here, and a pale light shines through them.
  * The first page shows a world of giants and walking mountains. One heavy line has been drawn through it. In the margin there is a small, neat note in different handwriting.
  vrs_mari: That is the first world. The note is by Oblivar, the sixth god, whom we call the Editor. Read it. His writing never fades on this side.
  * "Cruel without knowing it. The strong eat the weak and none of them can say why. I advise: begin again." It is signed with a small empty circle.
  vrs_mari: The gods made each world, and he told them what was wrong with it. He said the first world should be erased. He was right.
  * The second page shows Asterane, with its towers and its people who never grew old. Five lines have been drawn through it, in five different hands. They look hurried and rough.
  * In the margin is the same small, neat writing: "No fault found. Let it stand."
  if party saffi
    saffi: "Let it stand." That's a Stet! That's the symbol we all learn in second year. It's his mark. We've been copying the sixth god's writing all this time!
  vrs_mari: We had learned to read our own True Names, and to change them. Then nobody grew old, and nobody was sad. The other five gods saw that we would never need them, and they were afraid.
  vrs_mari: They asked him to judge us, as he always did. He wrote: no fault found. They erased us anyway. He refused to help. So they chained him under the world, here with the people they had erased, where he could never tell anyone.
  * She rubs at an old ink stain on her sleeve while she says it.
  vrs_mari: The vision you saw showed only half the story. The gods erased Asterane. But one god said no.
  if party elowen
    elowen: And he has been here for two thousand years, listening to the people who were erased.
    vrs_mari: He hears every one of them, and he cannot stop. I do not think he was ever wicked. But he has heard so much grief, and he can do nothing about it. Now he believes an empty world would be kinder.
  if party corwin
    corwin: He was given a bad order, and he said no, and they chained him up for it. And now he's the one whispering to Vael. Hm.
  if party brakka
    brakka: He signed it, "No fault found," and they did it anyway? Without a hearing? That's not a judgement, that's a CRIME!
  if party nib
    nib: Nix was one of the five. Nib prays to Nix. Nib is going to have a word with Nix. A rude one.
  choice
    "So the voice Vael hears ..."
      vrs_mari: Is Oblivar. He is a prisoner, talking to himself. Vael hears him and thinks it is advice. Oblivar tells him the world is full of pain, and that a blank page would not cry. He never tells Vael to stop.
    "And the Crown?"
      vrs_mari: I am coming to that. It is my fault that it is hard to reach.
    "Where is he?"
      vrs_mari: Far below us, in the Deep Margin. That is where I hid the Crown.
  vrs_mari: Our Senate made the Crown so that we could rewrite ourselves, and the gods could not erase us. It was finished three days too late. On the last night my mother the Empress put it in my hands, and I ran.
  vrs_mari: I took it down the stair that has no top, to the one place the five gods would never look. I left it beside Oblivar, the god they had chained. Then I sealed the gate with a secret word.
  vrs_mari: After that I used our magic to make myself forget the word. That way nobody could ever make me tell.
  if party saffi
    saffi: You erased your own memory? On purpose? That's the most reckless thing I've ever heard. I'd have done exactly the same.
  vrs_mari: But first I wrote the word down, in a letter to my mother. I never sent it. By morning she was gone. And every letter that is written and never sent goes to one place.
  vrs_mari: The Archive of Unsent Letters. It is a long way west of Lamptown, under the country you call the Tamsin Vale. My letter is there, and I shall know it when I see it. I do not want to read it. But we have to fetch it.
  set ast_truth_known
  if has vrs_maris_letter
    vrs_mari: ... You have it already! You went to the Archive before I even told you. Good. Then we can go straight to the gate of the Deep Margin, far to the south.
    quest mq08 70
  else
    quest mq08 60
  xp 1200
  * The third page hangs beside the others. It shows your own world. Near the top edge the writing has begun to turn white. As you watch, another line disappears.
