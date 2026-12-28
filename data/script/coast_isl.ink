# The Sable Isles: Corsair's Rest, Merrowdeep, the Teeth, the wreck, the Maw.

[quest isl_q_debt]
name = What Marisol Owes
kind = side
region = Sable Isles
level = 24
stage 10 = Twenty years ago Marisol Vance staked "whatever I love best on the day I win" against being made Admiral, and never paid. What she loved best was her first ship, the Blot's Daughter, which sank off the Maw. Aunt Sixes says what the Maw swallows the under-tides carry north, into the caves beneath Merrowdeep. Find something of the Daughter and take it to the Admiral.

[quest isl_q_ring]
name = The Ring
kind = side
region = Sable Isles
level = 21
stage 10 = The fighting ring at Corsair's Rest pays a purse to anyone who wins three bouts running. Speak to Madge, the champion, in the ring.
stage 20 = Two bouts won. The third is against Madge herself. Pinch, the bookmaker at the rail, would like a word first.

[quest isl_q_kraken]
name = Something Under the Maw
kind = bounty
region = Sable Isles
level = 28
stage 10 = South-east of the Wrecker's Teeth lies a deep the corsairs call the Maw, and in it the thing that took the barque Constance. The Maw is marked on your chart now. Sail there, if you are sure.
stage 20 = The Kraken is dead. The dockmaster at Corsair's Rest pays the league's bounty; Captain Orrery in Port Sable will want to hear what colour the eye went.

[quest isl_q_remedy]
name = The Sovereign Remedy
kind = side
region = Sable Isles
level = 22
stage 10 = Ysolde Marrin, the Port Sable chart-maker, wants the position of a physic-ship lost in 1140. You have the north half of the only survey. Her old pilot, Reckon, took the south half to Corsair's Rest.
stage 20 = Reckon burned his half years ago, but he has the bearings by heart: the wreck lies on the south-east shore of the Rest island and is on your chart. Go aboard.
stage 30 = You know where the Sovereign Remedy lies, and you have her cargo: one cask, sealed for a queen fifty-nine years dead. Marrin in Port Sable wants only the position. The cask is yours to dispose of: Surgeon Hacke at the Rest could use it; the fence there would pay.

# ------------------------------------------------------------------ Corsair's Rest: the street

[npc isl_dockmaster]
name = Dockmaster Brine
sprite = char.pirate
face = face.folk.pirate.1
script:
  if q.isl_q_kraken == 20
    isl_dockmaster: You WHAT? The eye. Show me the. Sweet spilled Nix, that's the eye. That's looked at me. Off the Maw in '91, I was in the maintop, it looked at me like a man choosing a pie.
    isl_dockmaster: League bounty, posted nineteen years, never claimed: two thousand, and you drink free in the Long Drop till one of you dies. I'll take the notice down myself. I'll frame the nail.
    gold 2000
    xp 1500
    rep flag 10
    quest isl_q_kraken 100
  elif plume_tides
    isl_dockmaster: Every hull that could swim came in here the night of the fire. I berthed thirty ships by the light of the Admiral's own flagship burning. Never had such good visibility.
  elif !isl_dock_met
    isl_dockmaster: New hull. Sable-rigged. Name? ...That's on Careen's roll. Right. You're berthed, you're welcome, and the rules of the Rest are: no press-ganging on the strand, no duelling indoors, and nobody asks where anything came from.
    isl_dockmaster: The Teeth are out the south gate and down the cliff road, if you're calling on Herself. You'll want to have been sung in. They'll explain at the gate. They enjoy explaining.
    set isl_dock_met
  else
    isl_dockmaster: Your ship's where you left her. That's my whole job and I'm proud of it. You'd be surprised how seldom it's true, in this harbour.

[npc isl_angler]
name = A Corsair, Fishing
sprite = char.pirate
face = face.folk.pirate.3
script:
  isl_angler: Shh. I've retired. I was a terror of the seas for eleven years and now I'm a terror of this one mackerel, who knows me, and despises me.
  if party brakka
    brakka: Fishing's not a sport. It's WAITING.
    isl_angler: Aye. That's what's good about it. Eleven years nobody let me wait for anything.

[npc isl_bounty_board]
name = The Bounty Post
sprite = char.villager_m
face = face.folk.villager_m.0
script:
  * A mast-stump with notices nailed to it, and a boy paid to read them to those who can't. He does it in one breath.
  if isl_kraken_dead
    "Notice-boy": Wanted-the-Excise-cutter-Vigilant-sunk-not-captured-fifty. Wanted-news-of-white-water-any-bearing-ten. The big one's gone. There's just the nail. People come and look at the nail.
  else
    "Notice-boy": Wanted-the-Excise-cutter-Vigilant-sunk-not-captured-fifty. Wanted-news-of-white-water-any-bearing-ten. Wanted-the-thing-in-the-Maw-DEAD-two-thousand-posted-nineteen-years-no-takers.
    if !isl_maw_known
      choice
        "Where's the Maw?"
          "Notice-boy": South-east of the Teeth where the chart's got nothing on it. Give us your chart. There. Dockmaster pays if you bring the eye. Nobody's brought the eye. Nobody's brought themselves.
          set isl_maw_known
          quest isl_q_kraken 10
        "Two thousand's not enough."
          "Notice-boy": That's what everyone says. It's been not enough for nineteen years.

[npc isl_ring_champion]
name = Mauler Madge
sprite = char.pirate
face = face.folk.pirate.7
script:
  if q.isl_q_ring == 100
    if isl_ring_thrown
      isl_ring_champion: You went down in the third like a sack of wet sand. I've been hit by experts and I've been dived for by experts. I know which that was. Pinch paid you, didn't he? Pinch always pays somebody. One day I'd like to just WIN one.
    else
      isl_ring_champion: Nine years champion and you put me through the rail. I've had it mended. I've left the dent in the post. I show it to the young ones.
    end
  if q.isl_q_ring == 20
    isl_ring_champion: Third bout's me. Me and my seconds; ring rules, three a side or as many as you've got. No hard feelings and no eye-gouging, in that order.
    choice
      "Ready."
        battle press_ganger press_ganger corsair_gunner noflee nolose
        if won
          * Madge goes through the rail backwards and takes a yard of fence with her. The Rest makes a noise like a gale.
          isl_ring_champion: ...Ow. No, leave me, I'm comfortable. That's the purse on the post. And that's mine off my own finger; I've no use for it lying down.
          gold 400
          give ring_might
          xp 900
          rep flag 5
          quest isl_q_ring 100
        else
          * Sand, sky, the bookmaker's boots. Somebody throws a bucket of sea over the company, which is the Rest's idea of medicine.
          isl_ring_champion: Close. Not close. But you stood up for most of it. Come again when you can see one of me.
          heal
      "(Fight to lose, as Pinch asked.)" if isl_ring_bribed
        * It is harder than it looks, losing to someone who is trying to let you hit them. {wren} manages it in the end by walking into a fist.
        isl_ring_champion: ...Huh. Well. A win's a win. That's what I'll tell myself.
        set isl_ring_thrown
        gold 600
        xp 300
        rep flag -3
        heal
        quest isl_q_ring 100
      "Not yet."
        isl_ring_champion: Take your time. I'm champion; I get paid by the day.
    end
  if q.isl_q_ring == 10
    isl_ring_champion: Round one, the strand boys. Round two, the gunners' mess. Then me. Say when.
    choice
      "Now."
        if isl_ring_w < 1
          battle press_ganger smuggler noflee nolose
          if won
            set isl_ring_w 1
            xp 300
            isl_ring_champion: That's one. Breathe. Second lot are uglier and it's not their fault.
        if isl_ring_w == 1
          battle corsair corsair_gunner corsair noflee nolose
          if won
            set isl_ring_w 2
            xp 400
            isl_ring_champion: Two! The rail's filling up. That's Pinch waving at you. Don't wave back till you've heard what he wants; it costs.
            quest isl_q_ring 20
        if isl_ring_w < 2
          * Sand in the mouth. The Rest is philosophical about it.
          isl_ring_champion: Down. Up you get. The count starts again from wherever you got to; we're not monsters.
          heal
      "Later."
        isl_ring_champion: The sand'll keep.
    end
  isl_ring_champion: This is the Ring. Three bouts running takes the purse: four hundred, and whatever I'm wearing on my knuckle that week. Nobody's taken it in nine years. I'm Madge. I'm why.
  choice
    "Put my name down."
      isl_ring_champion: It's down. Talk to me again when you want sand in your teeth.
      quest isl_q_ring 10
    "Nine years. Don't you get tired of winning?"
      isl_ring_champion: You've been talking to Hester Brannigan. No. I don't. I love it. Every single time. Some of us are simple and it's a mercy.
      quest isl_q_ring 10
    "Not for me."
      isl_ring_champion: Then mind the rail. People come through it.

[npc isl_ring_bookie]
name = Pinch
sprite = char.thief
face = face.folk.thief.3
script:
  if q.isl_q_ring == 100
    if isl_ring_thrown
      isl_ring_bookie: A pleasure doing business. You fall beautifully. If you ever want to fall professionally, I've contacts.
    else
      isl_ring_bookie: You've cost me a great deal of money and I respect it enormously. Don't come near my stall.
  elif q.isl_q_ring == 20 and !isl_ring_bribed
    isl_ring_bookie: A word. Just a word. The whole Rest has its money on you for the third. Which means if you were to, shall we say, encounter Madge's left hand rather sooner than expected, a man holding the other side of those bets would be in a position to be grateful.
    isl_ring_bookie: Six hundred. The purse is only four. I'm offering you two hundred not to get hit as much.
    choice
      "Six hundred. Done."
        isl_ring_bookie: Lovely. Go down in the second exchange. Not the first; it looks cheap.
        set isl_ring_bribed
      "No."
        isl_ring_bookie: A principle! In a fighting ring! I shall have to adjust my odds for the possibility of honesty. It's never come up.
      "Does Madge know?"
        isl_ring_bookie: Madge thinks she's won every bout for nine years on merit. Mostly she has. I see no reason to trouble her with the arithmetic.
  elif isl_ring_bribed
    isl_ring_bookie: Second exchange. Left hand. You'll see it coming. Everyone sees it coming. That's the tragedy of Madge.
  else
    isl_ring_bookie: Pinch. I hold the bets. Three to one against any stranger, evens on Madge, and forty to one on the rail collapsing, which pays out about twice a year.

[npc isl_pilot_kid]
name = Reckon's Girl
sprite = char.child_f
face = face.folk.child_f.4
script:
  if q.isl_q_remedy >= 20
    isl_pilot_kid: Grandda drew your wreck on the table in gravy. He does the whole coast in gravy. I'm not allowed to clear the plates till he's finished the soundings.
  else
    isl_pilot_kid: Grandda's the best pilot on the isles and he's RETIRED and he sits in there with the shutters closed being cross at a lady in Port Sable. He says she can't draw a lee shore. I think he likes her.

[npc isl_teeth_sentry]
name = Flag Sentry
sprite = char.pirate
face = face.folk.pirate.3
script:
  if isl_sung_in
    isl_teeth_sentry: Sung in? Then the Teeth are yours to climb. South gate, cliff road. Watch the afternoon watch. They're bored, and the Admiral says anybody that gets past them was worth seeing.
  else
    isl_teeth_sentry: South gate's the way to the Teeth. Walk it if you like; it's a nice walk, bar the things in the grass. But Quarrel won't pass you at the Gullet till you've a Merrow verse in your mouth. He's particular. He can tell a pub chorus at forty yards.

[npc isl_parrot]
name = A Crow in a Bandana
sprite = char.crow
face = face.folk.crow.0
script:
  "The Crow": Pieces of... pieces of... pieces.
  * It is a crow. Somebody has tied a blotted rag round its neck and tried to teach it the business. It looks at {wren} with the weary dignity of a bird miscast.

[npc isl_marooned]
name = Marooned Bill
sprite = char.elder_m
face = face.folk.elder_m.0
script:
  isl_marooned: I was marooned. Nine years on a rock the size of a cart. They came back for me in the end and I'd got used to it. I can't sleep in a bed now. I sleep on that barrel. The barrel understands.
  if has_ship
    isl_marooned: I'll tell you what I learned on the rock: the sea writes on the shore every night and rubs it out every morning, and it's never bored and it's never sorry. There's white patches out there now that are something else. The sea rubs out. Those UN-write. A man who's read nine years of tide knows the difference.

[npc isl_pedlar]
name = A Pedlar of Relics
sprite = char.merchant
face = face.folk.merchant.2
script:
  isl_pedlar: Genuine feather of the First Pen! Plume of Tides, the very one! Three gold. I've a bag of them. The Admiral's is a copy, I had it from a man.
  choice
    "(Buy a 'genuine Plume': 3 gold.)" if gold >= 3
      gold -3
      * It is a gull feather dipped in tar. It is, however, a very nice gull feather.
      isl_pedlar: Pleasure. Don't write anything important with it. Or do; I'm not your mother.
      give harpy_plume
    "The real one is never quite dry. Yours is."
      isl_pedlar: ...I can WET them. Sixpence extra. Who told you that? That's inside knowledge, that is.
    "No."
      isl_pedlar: Suit yourself. When the world ends you'll wish you'd had a feather.

[npc isl_gate_left]
name = South Gate Watch
sprite = char.pirate
face = face.folk.pirate.1
script:
  isl_gate_left: South road. Teeth at the end of it. There's corsairs' leavings in the long grass between: crabs big as dogs, sirens on the rocks, and the odd shipmate who drowned and won't accept it. Keep to the path and don't answer anything that sings.

[npc isl_gate_right]
name = South Gate Watch
sprite = char.pirate
face = face.folk.pirate.1
script:
  if q.isl_q_remedy >= 20
    isl_gate_right: The old physic-wreck? East along the shore from here, on the shingle below the red cliff. We leave her be. There's a purser aboard still doing his books, and he was a civil man, by all accounts, when he'd a pulse.
  else
    isl_gate_right: He does the warning. I do the nodding. We've worked together eleven years and that's how we've kept it friendly.

[npc isl_ship_dog]
name = A Ship's Dog
sprite = char.dog
face = face.folk.dog.3
script:
  * A one-eared dog with a tarred tail is asleep in the exact middle of the lane, as one who has outlived three captains and expects to outlive this conversation.

# ------------------------------------------------------------------ the Long Drop

[npc isl_innkeeper]
name = Long Meg
sprite = char.innkeeper
face = face.folk.innkeeper.4
script:
  isl_innkeeper: The Long Drop. Named for the privy, before you ask; it's over the cliff. Forty a night, and that's with a door that locks, which on this island is a luxury item.
  choice
    "A room."
      inn 40
    "What do they say about the Admiral?"
      if plume_tides
        isl_innkeeper: That she laughed. Her flagship went down burning and she stood in the longboat and laughed, and then she bought the whole strand a drink with money she's not got. They'd die for her. I'd give her a week's credit, which from me is more.
      else
        isl_innkeeper: That she's the best we've had and that something's eating her luck. Four ships this year. She doesn't flog and she doesn't cheat the shares, and that's why they stay. But a pirate without luck is just a sailor with enemies.
    "Nothing."

[npc isl_inn_gunner]
name = Master Gunner Tobe
sprite = char.pirate
face = face.folk.pirate.1
script:
  if plume_tides
    isl_inn_gunner: I was laying the Teeth's sea-battery on those fire-ships when the jester's quill broke. I felt it. Every gun on the rampart went off at once and none of us had touched a match. I'm a practical man. I'm having another drink.
  else
    isl_inn_gunner: I've a long nine on the Teeth called Persuasion and I can put a ball through a hatch at a mile. You know what I can't hit? The white water. Fired on a patch of it once. No splash. The ball just wasn't, any more.

[npc isl_inn_navigator]
name = Navigator Sills
sprite = char.scholar
face = face.folk.scholar.0
script:
  isl_inn_navigator: I keep the league's rutter. Courses, soundings, landmarks. I've started a second book. It's for places that were in the first book and aren't in the sea.
  if knows_asterane
    isl_inn_navigator: You've the look of someone who's seen the answer and didn't care for it. Don't tell me. I navigate better not knowing what's under the chart.
  else
    isl_inn_navigator: Gannet Skerry. The Two Brothers. Half of Salt Holm. I can give you their bearings to a point. I can't give you the faces of anyone who lived there. I must have known some. A navigator knows everyone.

[npc isl_inn_singer]
name = Poll Marrow
sprite = char.bard
face = face.folk.bard.4
script:
  if isl_debt_paid
    isl_inn_singer: She threw the bell from the stern window. I've made it eight verses. In mine she cries. She didn't cry. But a song's allowed to know better.
  elif party nib
    isl_inn_singer: Nib! Don't you dare. Last time you sang the Forty Houses in here I had it in my head for a month and lost three bookings.
    nib: It is not Nib's fault the song is sticky. Nib made it sticky on purpose. That is different from fault.
  else
    isl_inn_singer: I do the old ones. "Black Tam's Dice." "The Blot's Daughter." That last was the Admiral's first command; a little cutter. Sank in a flat calm off the Maw, the very day she got her flag, with not a soul aboard. Explain THAT. Aunt Sixes can. She won't, to me.

# ------------------------------------------------------------------ Fenced & Found

[npc isl_shop_fence]
name = Mister Lightly
sprite = char.thief
face = face.folk.thief.2
script:
  if has isl_remedy_cask
    isl_shop_fence: Hold still. Is that a Crown physic-cask? Sealed? With the old queen's cipher? I'll give you nine hundred for it and I'll have sold it by supper to a duke who thinks he's dying.
    choice
      "Nine hundred. Sold."
        take isl_remedy_cask
        gold 900
        set isl_cask_sold
        isl_shop_fence: A pleasure. He isn't dying, by the way. It's wind. But he'll feel wonderful.
      "No. It's for someone who is."
        isl_shop_fence: A sentimentalist. On Corsair's Rest. Well, it takes all sorts, and here we've mostly got the one sort, so you're a novelty.
  isl_shop_fence: Fenced and Found. Everything on these shelves was lost by somebody. We simply found it first, and in some cases slightly before they'd lost it.
  shop isl_fence

[npc isl_shop_armourer]
name = Bess Halfhand
sprite = char.smith
face = face.folk.smith.6
script:
  isl_shop_armourer: Back room's mine. Prize-goods: Qasrethi steel, Calder mail, a Dvarrin maul some fool tried to board us with. I've filed the names off. If you see your own crest, I'll knock a tenth off for the embarrassment.
  shop isl_armourer

[npc isl_needle_nan]
name = Needle Nan
sprite = char.elder_f
face = face.folk.elder_f.4
script:
  isl_needle_nan: Sails, flags and skin. I'll sew a main course or ink an anchor on your arm, and I use the same needle, so decide which you want before you sit.
  if party elowen
    isl_needle_nan: Now that's work. Don't cover it up, girl, let me see. Whoever did that arm... nobody did it. It GREW. Oh, that's not fair. Sixty years I've been at it and a tree does it better.
    elowen: It is not a decoration. It is everything that has happened to me. And it is going out, from the wrist. If you have a needle that can stop that, I would sit very still.
    isl_needle_nan: ...No, my lamb. I can put ink in. I can't put it back.
  else
    isl_needle_nan: I painted the Blotted Flag. The first one, for Marisol's mother. A black field with a spilled drop; she said, "No device, Nan. A device is a name, and a name can be struck." Clever woman. Didn't save her.

[npc isl_nan_customer]
name = A Corsair, Regretting It
sprite = char.pirate
face = face.folk.pirate.3
script:
  isl_nan_customer: I asked for "Mother". She's done "Moth". I daren't say. She's got the needle.

# ------------------------------------------------------------------ the Shrine of the Spilled Drop

[npc isl_aunt_sixes]
name = Aunt Sixes
sprite = char.elder_f
face = face.folk.elder_f.1
script:
  if isl_debt_paid
    isl_aunt_sixes: Paid. I felt it land. I was asleep and my dice jumped off the shelf and came up a one and a one; first honest ones I've seen from that pair in twenty years.
    isl_aunt_sixes: Nix doesn't want the THING, dearie. Nix never wants the thing. Nix wants you to open your hand. She's been a fist since she was nineteen. Now she's an Admiral with nothing up her sleeve. I'd follow that woman anywhere. I'd want paying, but I'd follow.
  elif q.isl_q_debt >= 10
    isl_aunt_sixes: The Daughter went down off the Maw. What the Maw swallows, the under-tides carry north; the Merrow find our dead ships in their cellars. Ask them. Ask the old one who throws shells, by the west pools. Then take whatever you find to her, and stand well back.
  else
    isl_aunt_sixes: Come in, come in, mind the dice, they bite. I keep the shrine and I keep the accounts. Everybody on this island owes Nix. Mostly it's small. Luck borrowed for a throw, paid back in a stubbed toe.
    choice
      "Admiral Vance told me to ask about her debt." if isl_vance_met
        run isl_sixes_debt
      "They say the Admiral owes Nix. What?"
        run isl_sixes_debt
      "(Throw the shrine dice: 20 gold.)" if gold >= 20
        gold -20
        if rand < 16
          * Double six. Aunt Sixes looks at the dice as if they had spoken out of turn.
          isl_aunt_sixes: Well, I never. Take it, quick, before he notices.
          gold 200
        elif rand < 40
          * A six and a four. A respectable throw.
          gold 40
        else
          * A one and a two. The dice seem pleased with themselves.
          isl_aunt_sixes: That's Nix saying hello. He only robs people he likes.
      "Just looking."
        isl_aunt_sixes: Nobody just looks, in a shrine of chance. But I'll not charge you for the lie.

[script isl_sixes_debt]
script:
  isl_aunt_sixes: Ahh. Twenty years I've had that page open.
  isl_aunt_sixes: She came in here at nineteen, Marisol, soaked, off a twelve-ton cutter with a patched main, and she put her hand flat on that altar and said: "Make me Admiral inside the year, and you can have whatever I love best on the day I win."
  isl_aunt_sixes: I told her. I said, don't stake what you can't see. She said, "It'll be a man, and I'll be sick of him by then."
  isl_aunt_sixes: She had her flag in ten months. And that same day her cutter, the Blot's Daughter, the only thing she'd ever owned, went down off the Maw in a flat calm with nobody aboard. Nix, collecting.
  isl_aunt_sixes: Only it's not PAID, see. He took it. She never gave it. A debt's not settled till the debtor hands it over. So he's been taking a little more luck every year since, as interest, and she's been nailing that feather to her bow and pretending not to count.
  choice
    "How does she pay, if the ship's already sunk?"
      isl_aunt_sixes: Something of the Daughter. Anything she'd know. Put it in her hands and let her give it up herself. That's all a god wants: to be given the thing, and not have to steal it.
    "And if she paid, she'd let the Plume go?"
      isl_aunt_sixes: She holds that feather because she's frightened of what's left of her luck. Take the fright away and it's only a feather. Marisol's never kept a thing she didn't need. Except the one.
    "Twenty years of a god's spite, for a boat."
      isl_aunt_sixes: Not spite. Nix doesn't do spite; that's the other five. Nix does "a bet's a bet". It's the only law he's got and he's very attached to it.
  if q.isl_q_debt < 10
    quest isl_q_debt 10

[npc isl_shrine_loser]
name = A Man with One Boot
sprite = char.pirate
face = face.folk.pirate.0
script:
  isl_shrine_loser: I bet a boot. I don't know why I bet a boot. The dice were warm and I'd nothing else on me but a boot. I'm waiting to see if my luck turns so I can win it back.
  isl_shrine_loser: It's that one, on the altar. With the candle in it.

[script isl_rub_shrine]
script:
  * The shrine wall is a mess of chalked wagers. The rubbing lifts one from far beneath, cut with a knife-point, the letters square and furious and young:
  * "M.V. STAKES WHAT SHE LOVES BEST. WITNESSED: SIXES. NIX HAS HEARD."
  * And below it, fainter, in the same hand, years later by the look of the cut: "I DIDN'T KNOW IT WOULD BE HER."
  if !isl_rub_shrine_done
    xp 300
    set isl_rub_shrine_done

# ------------------------------------------------------------------ houses on the Rest

[npc isl_old_reckon]
name = Old Reckon
sprite = char.elder_m
face = face.folk.elder_m.0
script:
  if q.isl_q_remedy == 10
    isl_old_reckon: Marrin sent you. Don't deny it; you're holding half a chart like a man holding half a sandwich. I've the other half. Had. I burned it in '94 to spite her. Best fire I ever sat by.
    isl_old_reckon: Sit down. I don't need paper. I laid that survey myself. South-east shore of this island, a mile past the Teeth road, under the red cliff, bows-on to the shingle with her back broke. Give me your chart. I'll put her in. In INK. Tell Marrin I can still draw a lee shore.
    set isl_wreck_known
    if party corwin
      corwin: You burned the chart and kept the grudge. And the bearings.
      isl_old_reckon: A man's got to keep something, soldier. You'd know.
    quest isl_q_remedy 20
  elif q.isl_q_remedy >= 20
    isl_old_reckon: She's where I said. They're always where I said. Tell Marrin that. Then tell her the soundings on her Gullsworth sheet are a fathom shy, and watch her face. I'd give a year's pension to watch her face.
  else
    isl_old_reckon: I was a pilot forty years and a surveyor ten, and now I'm an old man with shut shutters. I piloted for a chart-maker in Sable once. We disagreed about a lee shore. It's been eleven years. I was right.

[npc isl_surgeon]
name = Surgeon Hacke
sprite = char.scholar
face = face.folk.scholar.0
script:
  if isl_cask_given
    isl_surgeon: The fever broke on the second night. I've given a spoonful to every sick bunk on the strand since and there's a third of the cask left. Fifty-nine years in a wreck and it's the finest physic I ever handled. They made things properly, for queens.
    isl_surgeon: It doesn't touch the grey ones. The thin ones, that come back from the white water. I tried. He just looked at the spoon. But it's brought nine men off their backs, and I count what I can count.
    end
  if has isl_remedy_cask
    isl_surgeon: What's that you've... that's a Crown cask. That's SOVEREIGN REMEDY. I've read of it. I've a lad in that cot with marsh-fever who'll be dead by Friday on what I've got, which is rum and a saw.
    choice
      "It's yours. Use it."
        take isl_remedy_cask
        set isl_cask_given
        isl_surgeon: I can't pay what it's worth. Nobody on this island could. Take my own kit-charm; it's kept my hands steady through eleven boardings. And if you're ever cut, anywhere on this coast, send for Hacke. I'll come. I'll row.
        give phoenix_quill 2
        give panacea 2
        xp 900
        rep flag 6
      "The fence is offering nine hundred."
        isl_surgeon: Then Lightly'll sell it to some duke with wind. I can't match it. I'll not beg, either. I'm only telling you there's a boy in that cot.
      "Let me think."
        isl_surgeon: Think quickly. Friday's Friday.
  else
    isl_surgeon: Hacke. Ship's surgeon to whoever's bleeding. I take off what can't be saved and I sew up what can, and I've got good at telling which while they're still arguing.
    isl_surgeon: If you've a real physic about you, I'd buy it. I'm down to rum and good intentions.

[npc isl_patient]
name = A Feverish Lad
sprite = char.child_m
face = face.folk.child_m.1
script:
  if isl_cask_given
    isl_patient: I'm up. I'm allowed to the door and back. It tasted like a church. He says a queen was meant to have it. I said I'd say thank you to her and he went quiet.
  else
    isl_patient: ...'s hot. Is it hot? Tell Mam I held the line. I held it till they said let go...

# ------------------------------------------------------------------ Merrowdeep

[npc isl_merrow_ullo]
name = Ullo, Shallow-Speaker
sprite = char.merrow
face = face.folk.merrow.0
script:
  if plume_tides
    isl_merrow_ullo: The dry-foot who carried the feather out of the fire. The whole Deep hummed your going. You have a note here now, do you know? A guest-note. It is a little flat. We like it.
  elif !isl_ullo_met
    isl_merrow_ullo: Be welcome to the Deep, walker-on-the-top. I am Ullo. I am the one who talks flat for visitors; the others will sing at you, and you will think it is weather.
    isl_merrow_ullo: Three courtesies. Do not write here: no ink, no scratch, no knots that mean. Do not hum what you do not understand. And if the chord stops, stand still until it starts again; someone has died or been born, and either way it is not about you.
    isl_merrow_ullo: The Tide-Singer keeps the Choir Shell, south and down, where the floor is smooth. The warm pools are east. The Undersong is below, past the far pools, and I do not recommend it.
    set isl_ullo_met
  else
    isl_merrow_ullo: You walk more quietly than you did. The cave notices. Choir Shell south, pools east, Undersong below. I say it flat so you will remember; if I sang it you would only feel it.

[npc isl_merrow_pearler]
name = A Pearl-Diver
sprite = char.merrow
face = face.folk.merrow.7
script:
  isl_merrow_pearler: I trade with the top. A pearl for a hook, a hook for a pearl. They always want it written. "Sign here." I sing them my name and they say that is not a signature. It is the only one I have. It took my mother a year to compose.

[npc isl_merrow_bather]
name = An Elder in the Shallows
sprite = char.merrow
face = face.folk.merrow.3
script:
  isl_merrow_bather: Sit. Put your feet in. You top-folk hurry so. You are like the foam: very busy, very white, gone.
  if party elowen
    isl_merrow_bather: Not this one. This one is slow water. Tree-daughter, you carry your song on your arm, and it is leaving. Ours leave too, now. A voice will go out of the chord and we cannot say whose. We keep the SPACE. We sing a rest where they were. Tell your people. A rest is still music.
    elowen: A rest is still music. Thank you, grandmother. I will carry that further than you know.

[npc isl_merrow_child]
name = A Merrow Child
sprite = char.merrow
face = face.folk.merrow.3
move = wander
script:
  isl_merrow_child: You have no gills! How do you sing under? ...You DON'T? But then when you are sad at the bottom of the water, who hears?
  if party nib
    nib: Nib has no gills either, small fish. Nib sings ON the water and it goes down by itself. Listen: "Oh there's forty little houses..."
    isl_merrow_child: That is a good one! That is a keeping-song! I will hum it to the wall and the wall will have it.
    * Nib stops. He looks at the child, and at the cave, humming its chord around them.
    nib: The wall will have it? For always? ...Nib has just understood where he is. Nib needs a moment. Big folk, look somewhere else.

[npc isl_merrow_shells]
name = The Shell-Seller
sprite = char.merrow
face = face.folk.merrow.3
script:
  isl_merrow_shells: I will take your round metal. I do not know why you love it; it has no voice. Tap it. See? Dead. But the top-traders want it, so I want it, so here we are.
  shop isl_merrow_shells

[npc isl_merrow_warmer]
name = Keeper of the Warm Pool
sprite = char.merrow
face = face.folk.merrow.2
script:
  isl_merrow_warmer: You are tired in the bones, dry-foot. The warm pool mends that. Lie in it until the chord has gone round once. It asks thirty of your dead metal; the pool does not care, but I am saving for a hook.
  choice
    "Rest in the warm pool."
      inn 30
    "Not now."

[npc isl_merrow_philosopher]
name = One Who Floats and Thinks
sprite = char.merrow
face = face.folk.merrow.2
script:
  isl_merrow_philosopher: The top-folk say the world is a page. Perhaps. But a page lies ON something. A desk. A hand. We say: the sea is what the page floats on. When your page is scraped thin, it is our water that shows through.
  if knows_asterane
    isl_merrow_philosopher: You have learned there was an older writing. Yes. We heard it go under. Our songs from that time have a verse that is only weeping. We do not know whose. We sing it at the turn of the year, to be polite.
  else
    isl_merrow_philosopher: The white water is not our water. Ours is black and full. That is thin and empty. Something is scraping your page so hard it has gone through to nothing at all. We swim round it. We do not sing near it. The notes do not come back.

[npc isl_choir_alto]
name = Choir-Voice Issa
sprite = char.merrow
face = face.folk.merrow.5
script:
  if has isl_merrow_verse or isl_sung_in
    isl_choir_alto: We have our floor again. I had forgotten how it felt to sing with something under me. A year I have been treading water in my own song.
  else
    isl_choir_alto: I am the fourth voice. I hold the note above the low one. For a year I have held it over nothing. Do you know how tiring that is? It is like sitting on a chair someone has taken.

[npc isl_choir_bass]
name = Choir-Voice Bram
sprite = char.merrow
face = face.folk.merrow.3
script:
  if has isl_merrow_verse or isl_sung_in
    isl_choir_bass: It is back. I am not going to talk. I have talked flat for a year to anyone who would listen and it was like eating sand. I am only going to do THIS.
    * He hums. {wren}'s back teeth feel it first.
  else
    * The big Merrow opens his mouth. What comes out is a whisper with nothing under it.
    isl_choir_bass: She took it out of me as I stood here. My sister-in-song. I felt it go, like a tide going out through the chest. I do not hate her. I want to. There is nothing low enough left in me to hate with.

[npc isl_merrow_nurse]
name = Nurse of the Pools
sprite = char.merrow
face = face.folk.merrow.6
script:
  if q.psb_q_cylinder == 10 and has psb_wax_cylinder
    isl_merrow_nurse: What is that? A shell made by hands? For CATCHING a song? ...Ah. The dry-woman with the needle. She has sat off our islet in a boat for eleven summers, holding that thing up like a beggar's cup. We stop singing. We are not cruel. But one does not sing into a trap.
    choice
      "She only wants to hear it. Once would do."
        isl_merrow_nurse: To hear is nothing. Anyone may hear. It is the WRITING. A song that is written holds still. It stops growing. We have seen your books; they are full of things that used to be alive.
      "She's given eleven years to it. That's a kind of love."
        isl_merrow_nurse: Eleven summers. That is long, for you. That is nearly a child's whole singing-in. ...Hm.
      "Then sing her one you can spare."
        isl_merrow_nurse: There are none to spare. But there are small ones. Songs for the newly hatched, that are meant to be given away.
    isl_merrow_nurse: I will sing the hatchling lullaby into your hand-shell. It is the first song any of us hears and the first we forget. On this promise: it is not to be written. Not in ink, not in marks. Let her listen until she knows it, and then let the wax wear smooth. Say it back to me.
    choice
      "It will not be written. I promise."
        isl_merrow_nurse: Then hold it near the water.
      "I'll carry your condition to her. The choice will be hers."
        isl_merrow_nurse: That is an honest net with a hole in it. Very well. Tell her the hole is there. Hold it near the water.
    * She sings. It is very small: four notes going round, like something turning over in its sleep. The needle shivers. For a moment the grooves it cuts look almost like handwriting, and then they are only grooves.
    take psb_wax_cylinder
    give psb_full_cylinder
    quest psb_q_cylinder 20
  else
    isl_merrow_nurse: Softly, here. These are the hatching pools. Each of the small ones is learning its note. It takes a year to find it and a life to sing it, and then the chord closes over, slowly.
    isl_merrow_nurse: Lately the chord closes over too FAST. Before the body is cold. And then we cannot say who. That is not the tide. The tide always leaves a line.

[npc isl_merrow_dicer]
name = Old Thessaly, Who Throws Shells
sprite = char.merrow
face = face.folk.merrow.7
script:
  isl_merrow_dicer: You want to see? Three cowries. Mouth up, mouth down. It is not a wager. It is a way of asking the water what it thinks. My grandmother's grandmother played it on this rock.
  isl_merrow_dicer: Then a dry man came with three bones that had dots. He said: "Same game. But we PUT something on it." She put the grey feather, because it was the nearest thing. She thought it was a new way of asking. He threw six, six, six, and laughed, and took it up the tide. She waited two days for him to throw again. She thought it was still his turn.
  choice
    "Do your people want it back?"
      isl_merrow_dicer: No. That is what you top-folk never believe. We lost. It was a cheat, and we lost, and losing is real even when the game is false. To take it back would be to say her throw did not count. It counted. She threw.
    "A wreck called the Blot's Daughter. Has the tide brought her here?" if q.isl_q_debt >= 10
      isl_merrow_dicer: The little one with the patched wing. Yes. She came in under the reef nineteen winters past and the old spring-tide lodged her in the roof of the third deep, belly up. There is a metal voice still hanging in her. It rings when the big tides breathe. We have always thought it was hers. That she was calling for someone.
    "Throw the shells for me."
      * Three cowries, thrown on wet rock. Two land mouth up. The third spins for a long time, and falls into a crack, and is gone.
      isl_merrow_dicer: Ha. The water says: yes, yes, and "I cannot read this one." It has never said that before. Who ARE you, dry-foot?

[npc isl_merrow_guard]
name = Warden of the Far Pools
sprite = char.merrow
face = face.folk.merrow.3
script:
  if isl_siren_dead
    isl_merrow_guard: It is quiet below. I can hear the drip again. I had her note, once; we hatched the same spring. I am singing it into the rest where she was. Somebody should.
  else
    isl_merrow_guard: Below is the Undersong. The old caves, where the tides talk to themselves. We do not go down now. A thing is there that was one of us, and it does not sing; it TAKES song. If you go, stop your ears with wax, or with a tune of your own, held hard.

[script isl_rub_pool]
script:
  * There is no writing in Merrowdeep. But this wall, above the highest pool, has been touched: thousands of hands, over centuries, each leaving the print of wet fingers in the same place, until the stone is dished like a bowl.
  * The rubbing brings up the dish, and inside it, impossibly, a mark: one stroke, a single curved line. A tide-glyph, older than the Merrow's refusal to write. Somebody here, once, made a letter. Then everybody else put a hand over it, gently, for nine hundred years.
  if party saffi
    saffi: It is a glyph of the Rime school. The first one. The ROOT one; every frost-sign in the Athenaeum descends from that curve. They had it before anyone. And they chose not to. I do not understand that at all. I think I am going to have to.
  if !isl_rub_pool_done
    xp 400
    give seed_ink 1
    set isl_rub_pool_done

[npc isl_castaway]
name = Brother Anselm, Once
sprite = char.monk
face = face.folk.monk.2
script:
  isl_castaway: I came to transcribe them. Forty years ago. An Athenaeum mission: "On the Oral Literature of the Merrow, with Notation." I had six notebooks and a crate of pens.
  isl_castaway: I listened for a year before I wrote a line. Then another year. One morning I picked up the pen and could not think what it was for. I have not written a word since. I cannot read now, either. Letters look like dead insects.
  choice
    "Do you regret it?"
      isl_castaway: I regret the notebooks. I burned them for warmth the third winter, and they burned badly; there was nothing in them. No. I am a note in the chord. A poor flat human one. When I die they will sing a rest for me. No scholar ever got a better citation.
    "The Athenaeum thinks you drowned."
      isl_castaway: Then the Athenaeum is right in its fashion. Tell them nothing. If you tell them, they will send someone with notebooks.
    "People are being erased up top. Written out. Does that reach here?"
      isl_castaway: It does. And here is a thing I can tell you that no book can: it reaches here LESS. A name in ink is one stroke of a knife from gone. A name that forty voices are holding, this minute, in the air... the knife has nowhere to rest. It goes, in the end. But it goes slower. They notice the hole.

[npc isl_merrow_coralsmith]
name = The Coral-Smith
sprite = char.merrow
face = face.folk.merrow.2
script:
  isl_merrow_coralsmith: I grow rods and rings. You do not hammer coral; you persuade it. I sing at a branch for a season and it comes the shape I want, or the shape it wants, and we call that the same.
  shop isl_coralsmith

# ------------------------------------------------------------------ Lantern Rock and the Undersong: rubbings

[script isl_rub_lantern_log]
script:
  * The keeper's log lies open on the watch-room desk, swollen with damp. The last written entry is a month old. The rubbing raises what was pressed into the page beneath by a hard pencil on the sheet above, since torn out:
  * "Spring tide. She is on the gallery. She asked me my name and I told her. She asked me hers. I said I did not know it. She said: no. Nobody does. That is why she came up."
  if !isl_rub_log_done
    xp 250
    set isl_rub_log_done

[script isl_rub_undersong]
script:
  * The cave wall here is ridged like the roof of a mouth. The rubbing shows the ridges are regular: long, short, long, long. A tide-song, worn into rock by nine hundred years of the same notes sung at the same spot.
  * The Merrow do not write. The stone took dictation anyway.
  if !isl_rub_under_done
    xp 350
    give seed_will 1
    set isl_rub_under_done

# ------------------------------------------------------------------ the Teeth: yard, court, rubbings

[npc isl_yard_powder]
name = Powder-Monkey
sprite = char.child_m
face = face.folk.child_m.3
script:
  if plume_tides
    isl_yard_powder: I ran forty charges up to the sea-battery the night of the fire and didn't drop one. The Admiral said I'd make a gunner. Then she said, "or a good cautionary tale." I'm going with gunner.
  else
    isl_yard_powder: You're going UP? Through the afternoon watch? Can I have your boots if you don't come down? Only I've asked the last four and none of them fit.

[npc isl_yard_cook]
name = The Teeth's Cook
sprite = char.villager_m
face = face.folk.villager_m.2
script:
  isl_yard_cook: Soup for two hundred, in a copper that was a church bell. It gives the broth a tone. Bosun Hale says it's always cold by the time it's up the stairs. I say the stairs are long and the Admiral built them, take it up with her.

[npc isl_yard_lookout]
name = Lookout
sprite = char.pirate
face = face.folk.pirate.1
script:
  if plume_tides
    isl_yard_lookout: I saw him come. That's the thing. I saw a white seam open in the air over the roads, like someone slitting a sail, and a man step out of it on to nothing, and then the fire. I shouted. I'd have shouted sooner if I'd believed it.
  else
    isl_yard_lookout: From the top of the Teeth you can see four white patches now. There was one, at midsummer. I chalk them on the parapet. The Admiral comes up most evenings and looks at the chalk and doesn't say anything, and goes down.

[npc isl_court_mate]
name = First Mate Okonjo
sprite = char.pirate
face = face.folk.pirate.3
script:
  if isl_vance_done
    isl_court_mate: We lost the Debt and eleven hulls beside. We lost not one hand. She had every boat on the island out pulling men from the water before the masts fell. That's what an Admiral is. The feather was only what people looked at.
  else
    isl_court_mate: First Mate. I keep the court from becoming a brawl and the brawl from becoming a mutiny. You're here to play her game. Good. She's been restless. A restless Admiral finds things for a First Mate to do.

[npc isl_court_nix_dicer]
name = A Courtier with Dice
sprite = char.thief
face = face.folk.thief.1
script:
  if isl_debt_paid
    isl_court_nix_dicer: The dice have gone honest. All over the Teeth, since she threw that bell. I've lost eleven straight. It's horrible. I think it might be fair.
  else
    isl_court_nix_dicer: Don't play her at dice. She'll not cheat you; she's superstitious about it. She just loses, slowly, to everyone, and smiles, and you go away feeling you've robbed a church.

[npc isl_court_gunner]
name = Captain of the Guns
sprite = char.pirate
face = face.folk.pirate.1
script:
  if isl_r1 and !isl_vance_done
    isl_court_gunner: You put her on the carpet. I've served her nineteen years and seen that twice, and the other time was her mother.
  else
    isl_court_gunner: When she fights she talks. That's how you know she's enjoying it. If she ever goes quiet, get behind something.

[npc isl_court_cabin_boy]
name = Dobbin
sprite = char.child_m
face = face.folk.child_m.3
script:
  if isl_vance_done
    isl_court_cabin_boy: I rolled the keg for the last time. She says we're retiring it. It's going to be a table. It's the bravest sand in the world.
  elif isl_r1 and isl_r2
    isl_court_cabin_boy: I'm not supposed to say anything about the keg. So I won't. I'll only say I'm the one who has to carry it, and I'm nine, and I'm not worried.
  else
    isl_court_cabin_boy: I roll the carpet, I roll the keg, I fetch the hat. She's a good captain. She says please. Nobody on the Diligence ever said please, and they were the honest ones.

[script isl_rub_teeth_figurehead]
script:
  * A figurehead has been built into the wall here: a crowned woman, paint long gone. The rubbing lifts the name from her scroll: PATIENCE. And beneath it, scratched by generations of corsairs, a custom: each has cut one small notch for a shipmate lost.
  * The newest notches have no names beside them. The older ones all do. Someone has cut, under the nameless ones: "WE KNOW THERE WERE MORE."
  if !isl_rub_fig_done
    xp 300
    set isl_rub_fig_done

# ------------------------------------------------------------------ the wreck of the Sovereign Remedy

[script isl_rub_wreck_log]
script:
  * The ship's log, a brick of pulp. The rubbing takes one page: "Seventh week. The Queen's physician writes that Her Majesty weakens. We carry the only cask. Master says crowd on sail. The glass is falling. Purser Venn has roped himself to the cask and will not come on deck."
  if !isl_rub_wlog_done
    xp 250
    set isl_rub_wlog_done

[npc isl_wreck_purser]
name = Purser Venn
sprite = char.ghost
face = face.folk.ghost.3
script:
  if isl_purser_done
    * The strong-room is empty. A loop of rope lies on the deck, still knotted, round nothing.
    end
  * The strong-room of the Sovereign Remedy, canted over, ankle-deep. A cask stands lashed to a ring-bolt, and lashed to the cask, by the waist, sits what is left of a man in a purser's coat, writing in a ledger that is no longer there.
  "Purser Venn": One cask, sovereign remedy, sealed, the Queen's cipher. Present and correct. One cask. Present and... who's there? Is it the boat? Are we landed?
  "Purser Venn": I must deliver it into the physician's own hand. Queen Maud is dying. Every hour counts. I've counted them. I've a great many.
  choice
    "Queen Maud died fifty-nine years ago. You can put it down."
      "Purser Venn": Fifty-nine... no. No, the glass was falling but we'd time. I roped myself on so we'd have time.
      "Purser Venn": ...Then I'm late. I've never been late with a delivery in my life. Fifty-nine years. Oh, that'll be on my record.
      choice
        "There's a boy with fever on the island. It can still be on time for someone."
          "Purser Venn": A patient. A living patient. Then sign here. No, there's no book. Then say it: "Received, one cask, in good order."
          * {wren} says it. The purser checks the seal one last time, with a thumb that is mostly not there, and unknots the rope.
          "Purser Venn": Delivered. Entered. Thank you. I can go off watch.
          set isl_purser_done
          set isl_purser_peace
          give isl_remedy_cask
          xp 1000
          run isl_remedy_found
        "It's salvage now. I'm taking it."
          "Purser Venn": Salvage! Of Crown stores, under seal, in MY charge? You'll take it over my... yes. Quite. Over that.
          run isl_purser_fight
    "Hand over the cask."
      "Purser Venn": To an unsigned stranger? Never. Stand off! Ship's company! Repel boarders!
      run isl_purser_fight
    "(Leave him to his count.)"
      "Purser Venn": One cask. Present and correct. One cask...

[script isl_purser_fight]
script:
  * The ship's company answers. They have been waiting a long time to be asked.
  battle wreck_ghoul wreck_ghoul drowned_sailor siren noflee
  * The rope is still knotted round the cask. There is nobody in it.
  set isl_purser_done
  give isl_remedy_cask
  xp 900
  run isl_remedy_found

[script isl_remedy_found]
script:
  if q.isl_q_remedy < 30
    quest isl_q_remedy 30

# ------------------------------------------------------------------ the Maw

[script isl_kraken_scene]
script:
  * The Maw. The swell stops here, as at a wall. The water is black and has no bottom, and the ship sits on it like a leaf on a well.
  if party nib
    nib: Nib would like it written down that Nib said no. Nib knows it will not be written down. Nib is saying it anyway, for the feeling.
  if party corwin
    corwin: There's nothing here. ...I don't like how much nothing.
  choice
    "(Heave to, and wait.)"
      * A long time passes, or none. Then, far down, a pale disc the size of a mill-wheel opens, and turns, and looks up.
      * It is curious. That is the terrible part. It comes up slowly, the way one walks over to see what the cat has brought in.
      if party brakka
        brakka: THAT is a First Writing thing. That's older than law. I can't sue it. I'm going to have to hit it. Oh, GOOD.
      battle kraken
      if won
        * The eye goes out last: not dark, but grey, like a lamp turned down by someone leaving a room. The arms slide off the rail one at a time. The Maw is only deep water after all.
        set isl_kraken_dead
        give isl_kraken_eye
        xp 5000
        if party saffi
          saffi: For the record: it went grey. Somebody in Port Sable wanted to know. I should like to be the one to tell him; I have the exact shade.
        if q.isl_q_kraken < 20
          quest isl_q_kraken 20
      else
        * The ship comes about by herself, as ships will that have more sense than their captains, and the Maw falls astern.
    "(Come about. Not today.)"
      * The ship answers the helm gladly. Behind you, far down, something pale opens and closes, once.
