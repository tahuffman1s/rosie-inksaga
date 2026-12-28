# The Singing Dunes camp, and the rubbings of Qasreth's deep places.
# Owner: the Qasreth writer. Prefixes tmr_ zah_ slt_ qas_.

[npc qas_hatchling]
name = Ikki, a hatchling
sprite = char.serrak
face = face.folk.serrak.5
move = wander
script:
  if q.mq04 >= 65 and qas_trial_honour
    qas_hatchling: You walked the Track. You took nothing. I walk it in two summers. I will take nothing too. I have been practising.
  elif q.mq04 >= 65
    qas_hatchling: You took a stone. Everyone knows. I am not allowed to say it to you. ...I have said it. I will be in trouble.
  else
    qas_hatchling: You are very pink. Are you sick? Elder says softskins are always that colour.

[npc qas_firekeeper]
name = Rathss, fire-keeper
sprite = char.serrak
face = face.folk.serrak.0
script:
  if library_burned
    qas_firekeeper: Your paper-house burned. At dusk I said its name at this fire, with the names of our own lost. "The Library." I am sorry.
  elif q.mq04 >= 80
    qas_firekeeper: Ssevrik is not here. He is with you. When he comes back he will have many stories. We will have to listen to all of them.
  else
    qas_firekeeper: Sit. The fire is free. At dusk we say the names of those who walked out and did not come back. You may listen. You may add a name.
    choice
      "Osric Vane."
        qas_firekeeper: Osric Vane. (He says it into the fire.) It is said. While we say his name, he is not lost.
      "Tobin Reed. He kept a well."
        qas_firekeeper: Tobin Reed, who kept a well. A good trade. It is said.
      "I'll listen."
        qas_firekeeper: Good. Listening is good too.

[npc qas_trader]
name = Ossk, trader
sprite = char.serrak
face = face.folk.serrak.1
script:
  if q.slt_glass == 10
    if qas_trial_honour
      qas_trader: Sand. For the glass-woman in Saltreach. She came once. She said "how much for the dune". We did not like her.
      qas_trader: You walked the Track and took nothing. So. There is new sand on the windward side. The wind has not written on it yet. Take a sack. Tell her it was given, not sold.
      give slt_sand_clear
      quest slt_glass 20
    elif q.mq04 >= 65
      qas_trader: Sand. For you? No. You took from the cairn. The Elder gave you a guide. I give you nothing. Ask the exile by the thorn-bush. He sells what is not his.
    else
      qas_trader: Sand. No softskin takes sand. Walk the Track. Take nothing. Then ask me. Or ask the exile by the thorn-bush, who sells it by the sack. I will know which you did.
  else
    qas_trader: I trade. Water, medicine, hide, bows. Not sand. Not glass.
  choice
    "Show me what you have."
      shop qas_serrak_shop
    "Nothing."

[npc qas_exile]
name = Shevvat, returned exile
sprite = char.serrak
face = face.folk.serrak.3
script:
  if q.slt_glass == 10
    qas_exile: You want sand. I heard. Nobody speaks to me, so I listen.
    qas_exile: I scrape it from the first dune, at night. Good pale sand. Two hundred gold a sack. The Elder knows. She lets me. She tells the hatchlings not to be like me.
    choice
      "Two hundred. Give me the sack." if gold >= 200
        gold -200
        give slt_sand_torn
        qas_exile: There. It was a page. It told of a season of rain, forty generations back. Now it is a sack of sand. Go away.
        quest slt_glass 20
      "You're selling your own people's history."
        qas_exile: I took one stone when I was twelve. They called me a thief for life. Very well. I am a thief. Buy or do not.
      "No."
        qas_exile: No. Hh. You may be the first softskin to say no. Go, then.
  else
    qas_exile: I may come inside the camp. I may not sit at the fire. So I sit here, three paces from it. I have measured.
    qas_exile: Zhirr still stands on the last dune. We were both sent away for taking. I came back and begged. She did not. She was stronger, I think.

[npc qas_dunescholar]
name = Doctor Mahyar of the Athenaeum
sprite = char.scholar
face = face.folk.scholar.0
script:
  if party saffi
    qas_dunescholar: Is that... Mistress al-Zahir? From my second-year class? You set my sleeve on fire!
    saffi: Doctor Mahyar. You said my spell for holding fire was "decorative". I was proving you wrong.
    qas_dunescholar: You did. I've admitted it since. In print.
  if q.mq04 >= 65
    qas_dunescholar: You WALKED it? Four years I've sat at this camp with a notebook, and they've never let me past the gate. What did it say? No, don't tell me. That would be cheating. ...Tell me a little.
  else
    qas_dunescholar: The Serrak have the oldest history in Aumeren, and they read it in the sand. The wind rewrites it every night, and they don't mind. It took me four years to learn that, and nobody at the Athenaeum will believe me.
    qas_dunescholar: We keep everything in books. If every book in Zahirat went blank, we'd have nothing. If the wind blew all these dunes flat, the Serrak would still know it by heart.

[npc qas_tentkeeper]
name = Hahn, tent-keeper
sprite = char.serrak
face = face.folk.serrak.2
script:
  qas_tentkeeper: Guest tent. The beds are sand. Softskins complain. Then they sleep eleven hours. Eight gold.
  choice
    "We'll sleep here."
      inn 8
    "Not now."

# ---------------------------------------------------------------- What the Wind Reads

[npc qas_izzra]
name = Izzra the sand-reader
sprite = char.serrak
face = face.folk.serrak.2
script:
  if q.qas_wind == 0
    qas_izzra: Softskin feet. More than one. And one of you is heavy. Come in. I am blind, not deaf.
    qas_izzra: I read the dunes for sixty summers. I read every face on the Track but one, on the second dune, the north side. I was saving it for last. Then my eyes went white.
    qas_izzra: The young ones will not read it to me. They say it is mine to read. They are being respectful. I could bite them.
    choice
      "If I'm let onto the Track, I'll read it for you."
        qas_izzra: You do not read Serrak. No matter. Put your hands on the sand and rub, as you do with your walls. The words will come up in your own tongue. Bring me what it says. All of it.
        quest qas_wind 10
      "You saved the last one for sixty years?"
        qas_izzra: I am patient. Too patient. Will you read it?
        quest qas_wind 10
      "Maybe I shouldn't read it either."
        qas_izzra: My people would say so. You are not one of us, so I can ask you. Rub it, and bring me the words.
  elif q.qas_wind == 10
    if q.mq04 < 60
      qas_izzra: The gate is shut to you until the Elder opens it. Speak to her. Come back when you have walked.
    else
      qas_izzra: The second dune. The north side. Rub it, and bring me what it says.
  elif q.qas_wind == 20
    qas_izzra: You have read it. I hear it in your step. Tell me.
    * You tell her. One night the lights went out over the northern cities, one tower at a time. Five walked on the sky. There was a sixth, and his hand was empty.
    qas_izzra: (She says nothing for a long time.)
    qas_izzra: So. That is what it says. I thought it would be a flood, or a wedding. It is the oldest thing we have. We watched a whole people be erased. We were so afraid that we wrote it where only the old were allowed to read it.
    choice
      "Who were the five? Who was the sixth?"
        qas_izzra: They were gods. You pray to five of them. The dune does not say why the sixth did not help the others. It only says his hand was empty. Remember that.
      "I'm sorry it wasn't a wedding."
        qas_izzra: (She clicks her tongue twice. It is a laugh.) So am I. But now I know the whole Track. Every face. Nobody else living can say it. I shall boast at the fire.
      "It's happening again."
        qas_izzra: Yes. I thought so. Then go and stop it. If you do, we will write that on a dune too.
    qas_izzra: Take this. There is one knot for each thing I have read and never told. I will tie no more. It is yours.
    give qas_wind_token
    xp 450
    quest qas_wind 100
  else
    qas_izzra: I know every face on the Track now. Sit. I will tell you the third dune, north side. It is a recipe. It is not a good one.

[script qas_rub_dune2]
script:
  * The north side of the second dune, a long clean slope marked by the wind. You lay both hands on it and rub, as on a wall. The sand settles into lines you can read.
  * "WE STOOD ON THE HIGH DUNE AND LOOKED NORTH. THE CITIES OF THE TALL ONES WERE LIT AS ALWAYS. THEN THE LIGHTS WENT OUT, ONE TOWER AT A TIME. THERE WAS NO WIND AND NO SOUND."
  * "FIVE WALKED ON THE SKY ABOVE THEM. THEY CARRIED ONE KNIFE BETWEEN THEM. A SIXTH STOOD APART. HIS HAND WAS EMPTY. HE WAS WEEPING."
  * "IN THE MORNING WE COULD NOT REMEMBER THE NAME OF THE TALL ONES. WE WRITE THIS SO THAT WE REMEMBER THAT WE FORGOT."
  if q.qas_wind == 10
    quest qas_wind 20
  if !qas_dune2_seen
    set qas_dune2_seen
    xp 200
    if party saffi
      saffi: I have never read that anywhere. Not even in the books Hesper keeps locked away. Five gods, with a knife? ...Don't say anything. I'm thinking, and I don't like it.
    if party elowen
      elowen: The Sylvar have a song with a verse that no one sings. I think this is the verse.

[script qas_rub_dune1]
script:
  * A low, sheltered slope on the first dune, where hatchlings practise. You rub it. The lines are large and wobbly, like a child's writing.
  * "THE FIRST LESSON. YOU CANNOT KEEP A TRACK. YOU MAKE IT, AND THE WIND TAKES IT, AND YOU MAKE IT AGAIN. SO KEEP WALKING."
  if !qas_dune1_seen
    set qas_dune1_seen
    xp 120

[script qas_rub_stele]
script:
  * A fallen stone, half under the sand, a little way from the door. You rub it. The writing is very old Qasrethi, cut by a mason.
  * "I BUILT HIS TOMB, AND I SAY THIS BECAUSE HE WILL NOT. HE WAS A GOOD MAN AND HE NEVER ANSWERED HIS LETTERS. WE CARRIED FORTY CARTLOADS OF THEM DOWN WITH HIM. HE STILL MEANT TO READ THEM."
  if !qas_stele_seen
    set qas_stele_seen
    xp 120

[script qas_rub_stacks1]
script:
  * The end of a bookcase, bare wood now. You rub the place where the label was. The old words come up, and a reader's pencil note below them.
  * "STACK SEVEN. LAW, CUSTOMARY. Do not shelve the Caldermark treaties beside the Qasrethi ones. They quarrel."
  * Under that, in a child's huge letters: "SAFIYA WAS HERE AND READ ALL OF THIS BAY. IT WAS BORING. AGE 6."
  if !qas_stacks1_seen
    set qas_stacks1_seen
    xp 80
    if party saffi
      saffi: I did not read all of that bay. I only read the titles. ...It's the only writing left on this whole wall.

[script qas_rub_cistern]
script:
  * A very thick stone pillar between the stacks. You rub it. The builders' writing is eleven hundred years old, and there is a small drawing of a tank, a pipe and a wheel.
  * "ABOVE THIS PILLAR IS THE FOUNDER'S CISTERN. FORTY THOUSAND GALLONS OF WATER IN CASE OF FIRE. ONE WHEEL OPENS IT ALL. KEEP THE WHEEL IN GOOD REPAIR. BOOKS BURN."
  * Under it, in fresh chalk: "WHEEL CRACKED. NEW ONE REQUESTED. SEE M."
  set qas_knows_cistern
  if !qas_cistern_seen
    set qas_cistern_seen
    xp 120
    if party brakka
      brakka: Forty thousand gallons on one valve? And the wheel is CRACKED? That's shocking work. Who's M? We should find M and help get that fixed.

[script qas_rub_tomb1]
script:
  * The wall of the first chamber, plastered smooth. You rub, and a painting shows through. A man sits at a desk. A line of people goes out of his door, across the wall and round the corner.
  * "THE FIRST CALLIGARCH RECEIVES THE PETITIONS OF HIS PEOPLE." In the picture he is signing them, but he is not reading them. The first man in line has waited so long that he has a very long beard.
  if !qas_tomb1_seen
    set qas_tomb1_seen
    xp 150

[script qas_rub_tomb2]
script:
  * A hollow in the wall where a lamp once stood, black with old smoke. You rub the soot. Small, hurried handwriting comes through.
  * "I joined nine quarrelling wells into one Dominion with a pen, and they call me great. I signed four hundred papers a day and read perhaps ten. One of the others was about a widow. I do not know what I did to her."
  * "First the lamp. Then the eye. Then the hand. Light the lamp, read, and only then sign. I had it cut on my statues so that my heirs would do better than I did. I put the Plume behind all the letters I never read."
  if !qas_tomb2_seen
    set qas_tomb2_seen
    xp 200
    if party saffi
      saffi: He knew what he had done wrong. He wrote it down, and then he hid it down here where nobody would see. ...That is just like my family. I hid for two years too, so I can't be angry with him.
