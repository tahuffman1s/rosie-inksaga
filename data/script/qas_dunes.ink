# The Singing Dunes camp, and the rubbings of Qasreth's deep places.
# Owner: the Qasreth writer. Prefixes tmr_ zah_ slt_ qas_.

[npc qas_hatchling]
name = Ikki, a hatchling
sprite = char.serrak
face = face.folk.serrak.5
move = wander
script:
  if q.mq04 >= 65 and qas_trial_honour
    qas_hatchling: You walked the Track. You took nothing. I walk it in two summers. I will take nothing also. I have practised. I do not even take second helpings.
  elif q.mq04 >= 65
    qas_hatchling: You took a stone. Everyone knows. I am not allowed to say it to you. ...I have said it. I will be in trouble. It was worth it.
  else
    qas_hatchling: You are very pink. Are you unwell? Elder says softskins are always that colour. I think you should sit in the sun until you are a better one.

[npc qas_firekeeper]
name = Rathss, fire-keeper
sprite = char.serrak
face = face.folk.serrak.0
script:
  if library_burned
    qas_firekeeper: Your paper-house burned. At this fire I said the name of it, at dusk, with our own lost. "The Library." The hatchlings asked what it was. I said: a dune that softskins built, and tried to stop the wind.
  elif q.mq04 >= 80
    qas_firekeeper: Ssevrik has not come back to the fire. He is with you. He will return with too many words. We will have to listen to all of them.
  else
    qas_firekeeper: Sit. The fire is free. At dusk we say the names of those who walked out and did not walk back. You may listen. You may add a name, if you have one.
    choice
      "Osric Vane."
        qas_firekeeper: Osric Vane. (He says it into the fire, exactly as you said it.) It is said. He is not lost while it is said. That is all we know about being lost.
      "Tobin Reed. He kept a well."
        qas_firekeeper: Tobin Reed, who kept a well. A good trade. It is said.
      "I'll listen."
        qas_firekeeper: Good. That is the harder half.

[npc qas_trader]
name = Ossk, trader
sprite = char.serrak
face = face.folk.serrak.1
script:
  if q.slt_glass == 10
    if qas_trial_honour
      qas_trader: Sand. For the glass-woman at the pans. She came once. She said "how much for the dune". We did not like her.
      qas_trader: You walked the Track with empty hands. So. There is sand on the windward side. New. The wind has not written on it. It is not a page yet. Take a sack. Given. Tell her: given, not sold.
      give slt_sand_clear
      quest slt_glass 20
    elif q.mq04 >= 65
      qas_trader: Sand. For you? No. You took from the cairn. The Elder gave you a guide. She did not give you my good opinion. Ask the exile by the thorn-bush. He sells what is not his. You will suit each other.
    else
      qas_trader: Sand. No softskin takes sand. Walk the Track. Take nothing. Then ask. Or do not, and ask the exile by the thorn-bush, who sells pages by the sack. I will know which you did.
  else
    qas_trader: I trade. Water, medicine, hide, bows. Not sand. Not glass. Do not ask about the glass.
  choice
    "Show me what you'll part with."
      shop qas_serrak_shop
    "Nothing."

[npc qas_exile]
name = Shevvat, returned exile
sprite = char.serrak
face = face.folk.serrak.3
script:
  if q.slt_glass == 10
    qas_exile: You want sand. I hear everything. Nobody speaks to me, so I listen.
    qas_exile: I scrape the lee face of the first dune. At night. Good pale sand. Two hundred gold a sack. The Elder knows. The Elder lets me. It is her way of showing the hatchlings what a thing looks like when it has no shame left.
    choice
      "Two hundred. Give me the sack." if gold >= 200
        gold -200
        give slt_sand_torn
        qas_exile: There. Hold it to your ear. Hear it? That was a season of rain, forty generations back. Now it is a sack. Go away.
        quest slt_glass 20
      "You're selling your own people's history."
        qas_exile: I took one stone at twelve. They made me a thief for life. Very well. I am good at it now. Buy or do not.
      "No."
        qas_exile: No. Hh. You may be the first softskin to say it. Do not expect me to thank you. It was a slow week already.
  else
    qas_exile: I am permitted back inside the camp. I am not permitted at the fire. I sit here. It is three paces from the fire. I have measured.
    qas_exile: Zhirr still stands on the last dune. I broke, and came back, and begged. She did not. I do not know which of us the Track beat.

[npc qas_dunescholar]
name = Doctor Mahyar of the Athenaeum
sprite = char.scholar
face = face.folk.scholar.0
script:
  if party saffi
    qas_dunescholar: Is that... Mistress al-Zahir? From the second-year Combustion seminar? You set my sleeve on fire!
    saffi: Doctor Mahyar. You said my containment glyph was "decorative". I was demonstrating a point.
    qas_dunescholar: You were. I've conceded it since. In print.
  if q.mq04 >= 65
    qas_dunescholar: You WALKED it? They let you walk it? Four years I've sat at this camp with a notebook. They let me watch the fire. They've never let me past the gate. What did it say? No. No, don't tell me. That would be cheating. ...Tell me a little.
  else
    qas_dunescholar: Four years' study and here is my whole finding: the Serrak keep the oldest continuous record in Aumeren, and it is rewritten by the wind every night, and they don't mind. I can't publish that. The Athenaeum would say I'd had too much sun.
    qas_dunescholar: But think of it. We store. They practise. If every book in Zahirat went blank tomorrow we would be savages by the weekend. If every dune blew flat, they'd simply go on telling it.

[npc qas_tentkeeper]
name = Hahn, tent-keeper
sprite = char.serrak
face = face.folk.serrak.2
script:
  qas_tentkeeper: Guest tent. The beds are sand. Softskins complain. Then they sleep eleven hours. Eight gold. The water is extra, because it is water.
  choice
    "We'll sleep."
      inn 8
    "Not now."

# ---------------------------------------------------------------- What the Wind Reads

[npc qas_izzra]
name = Izzra the sand-reader
sprite = char.serrak
face = face.folk.serrak.2
script:
  if q.qas_wind == 0
    qas_izzra: Softskin feet. Four of you, or fewer; one is heavy and tries not to be. Come in. I am blind; I am not deaf.
    qas_izzra: I read the dunes sixty summers. Every face on the Track but one. The second dune, the north slip. I was saving it. One saves the last page of a good book. Then my eyes went white, like your books.
    qas_izzra: The young ones will not read it to me. They say it is mine to read. They are being respectful. I could bite them.
    choice
      "If I'm let onto the Track, I'll read it for you."
        qas_izzra: You do not read Serrak. No matter. Put your hands on the face and rub, as you do with your walls. The dune will come up in your own tongue. It is polite, that way. Bring me what it says. All of it.
        quest qas_wind 10
      "You saved the last page for sixty years?"
        qas_izzra: I am patient. It is the only thing I was ever vain about. Will you read it?
        quest qas_wind 10
      "It isn't mine to read either."
        qas_izzra: No. It is not. That is why I can ask you and not them. Think about it.
  elif q.qas_wind == 10
    if q.mq04 < 60
      qas_izzra: The gate is shut to you until the Elder opens it. She will, or she will not. I have known her eighty summers and cannot tell you which. Come back when you have walked.
    else
      qas_izzra: The second dune. The north slip-face. Rub, and bring me what comes up.
  elif q.qas_wind == 20
    qas_izzra: You have it. I hear it in how you stand. Softskins who have read something lean forward. Say it.
    * You say it, as near as you can: the night the stars went out over the north cities, one tower at a time; the five who walked on the sky; the sixth, whose hand was empty.
    qas_izzra: (a very long silence)
    qas_izzra: So. That is what was on the last page. Sixty summers I thought it would be a flood, or a marriage. It is the oldest thing we have. Older than the camp. We watched a people be unwritten, and we were so afraid that we wrote it on the one dune nobody was let read until they were old.
    choice
      "Who were the five? Who was the sixth?"
        qas_izzra: You know who walks on the sky. You pray to five of them. The dune does not say why the sixth did not cut. It only says: his hand was empty. I would think on an empty hand, if I were you. It is not always a weak one.
      "I'm sorry it wasn't a marriage."
        qas_izzra: (The dry click, twice.) So am I. But I have read the whole Track now. Every face. Nobody else living can say it. I shall be unbearable at the fire.
      "It's happening again."
        qas_izzra: Yes. I had worked that out. I am blind, not stupid. Then let it be on a dune that it happened twice, and that the second time somebody walked north to argue.
    qas_izzra: Take this. One knot for each thing I have read and not repeated. I tie no more. You carry the last.
    give qas_wind_token
    xp 450
    quest qas_wind 100
  else
    qas_izzra: Every face on the Track. Sixty summers and one softskin. Sit. I will tell you the third dune, north side. It is a recipe. It is not a good one.

[script qas_rub_dune2]
script:
  * The north slip of the second dune: a long clean face, ribbed by wind. You lay both hands on it and rub, as on a wall, and the sand runs under your palms and settles into lines you can read.
  * "WE STOOD ON THE HIGH DUNE AND LOOKED NORTH. THE CITIES OF THE TALL ONES WERE LIT AS ALWAYS. THEN THE LIGHTS WENT OUT, ONE TOWER AT A TIME, AND THERE WAS NO WIND AND NO SOUND."
  * "FIVE WALKED ON THE SKY ABOVE THEM. THEY CARRIED ONE KNIFE BETWEEN THEM. A SIXTH STOOD APART. HIS HAND WAS EMPTY. HE WAS WEEPING, OR IT WAS RAINING ON HIM ONLY."
  * "IN THE MORNING WE COULD NOT REMEMBER THE NAME OF THE TALL ONES. WE WRITE THIS SO THAT WE REMEMBER THAT WE FORGOT."
  if q.qas_wind == 10
    quest qas_wind 20
  if !qas_dune2_seen
    set qas_dune2_seen
    xp 200
    if party saffi
      saffi: That's not in the canon. That's not in the apocrypha. That's not even in the things Hesper keeps in the locked case and pretends she doesn't have. ...Don't say anything. I'm thinking, and I don't like where it's going.
    if party elowen
      elowen: The Sylvar have a song with a verse no one sings. I think this is the verse.

[script qas_rub_dune1]
script:
  * A low face on the first dune, sheltered, where hatchlings practise. You rub. The lines are large and wobbling: a child's hand, if the wind can have one.
  * "THE FIRST LESSON. A TRACK IS NOT KEPT. YOU MAKE IT, AND THE WIND TAKES IT, AND YOU MAKE IT AGAIN. THE ONE WHO SAYS 'I WALKED HERE ONCE' HAS NOTHING. THE ONE WHO IS WALKING HAS THE WHOLE DUNE."
  if !qas_dune1_seen
    set qas_dune1_seen
    xp 120

[script qas_rub_stele]
script:
  * A fallen stele, half under the sand, a little apart from the door. You rub its upper face. The inscription is Qasrethi, very early, cut by a mason and not a scribe.
  * "I, WHO BUILT HIS TOMB, SAY THIS, SINCE HE WILL NOT: HE WAS A GOOD MAN AND HE NEVER ANSWERED HIS LETTERS. WE CARRIED FORTY CARTLOADS OF THEM DOWN. HE WANTED THEM NEAR. I THINK HE MEANT TO GET TO THEM."
  if !qas_stele_seen
    set qas_stele_seen
    xp 120

[script qas_rub_stacks1]
script:
  * The end-board of a bay, bare wood now. You rub where the shelf-label was pasted, and the ghost of it comes up, and under that, older, a reader's pencil.
  * "STACK SEVEN. LAW, CUSTOMARY. Do not shelve the Caldermark treaties beside the Qasrethi ones. They quarrel."
  * And under that, in a child's enormous letters: "SAFIYA WAS HERE AND READ ALL OF THIS BAY. IT WAS BORING. AGE 6."
  if !qas_stacks1_seen
    set qas_stacks1_seen
    xp 80
    if party saffi
      saffi: I did not read all of that bay. I read the spines. At six that felt like the same thing. ...It's the only writing left on this whole wall. That's a horrible thing to be proud of.

[script qas_rub_cistern]
script:
  * A stone pier between the stacks, too thick for what it carries. You rub its face. Builder's script, eleven hundred years old, and a small cut diagram: a tank, a pipe, a wheel.
  * "ABOVE THIS PIER, THE FOUNDER'S CISTERN. FORTY THOUSAND GALLONS AGAINST THE DAY OF FIRE. ONE WHEEL OPENS ALL. KEEP THE WHEEL SOUND. A LIBRARY IS A PYRE THAT HAS NOT YET MET ITS SPARK."
  * Under it, in chalk, recent and exasperated: "WHEEL CRACKED. REQUISITIONED. SEE M."
  set qas_knows_cistern
  if !qas_cistern_seen
    set qas_cistern_seen
    xp 120
    if party brakka
      brakka: Forty thousand gallons on a single valve? No redundancy? And the one wheel CRACKED? I'd have the builder's tags for that. And the maintenance clerk's. Who's M? I want a word with M. A supportive word.

[script qas_rub_tomb1]
script:
  * The wall of the first chamber, plastered smooth. You rub, and the plaster gives up what was painted under it: a man at a desk, drawn small, and a queue of people going out of the door, across the wall, round the corner.
  * "THE FIRST CALLIGARCH RECEIVES THE PETITIONS OF HIS PEOPLE." The painter has shown him signing. He has not shown him reading. The first man in the queue has been waiting so long that the painter gave him a beard, and later a longer one.
  if !qas_tomb1_seen
    set qas_tomb1_seen
    xp 150

[script qas_rub_tomb2]
script:
  * A niche where a lamp once stood, its back wall dark with old smoke. You rub the soot, and a private hand comes through: cramped, hurried, the hand of someone writing late.
  * "I unified nine quarrelling wells into one Dominion with a pen. They call me great. I signed four hundred things a day and read perhaps ten. Somewhere in the three hundred and ninety is a widow, and I do not know what I did to her."
  * "First the lamp. Then the eye. Then the hand. I had it cut on my statues so that my heirs would do what I did not. I have no hope they will. I have put the Plume where they must pass every unread word to reach it. That is my whole will."
  if !qas_tomb2_seen
    set qas_tomb2_seen
    xp 200
    if party saffi
      saffi: He knew. He knew exactly what he was, and he wrote it down, and then he hid it under soot in a hole. ...That's the most Zahiri thing I've ever seen. I'd be angrier if I hadn't spent two years doing precisely the same thing in a different country.
