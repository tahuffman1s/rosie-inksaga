# The Sable Isles: Corsair's Rest, Merrowdeep, the Teeth, the wreck, the Maw.

[quest isl_q_debt]
name = What Marisol Owes
kind = side
region = Sable Isles
level = 24
stage 10 = Twenty years ago Marisol Vance promised the god Nix what she loved best, and never paid. It was her first ship, the Blot's Daughter, which sank off the Maw. Aunt Sixes says the currents carry wrecks north, into the caves under Merrowdeep. Find something from the Daughter and take it to the Admiral.

[quest isl_q_ring]
name = The Ring
kind = side
region = Sable Isles
level = 21
stage 10 = The fighting ring at Corsair's Rest pays a purse to anyone who wins three bouts in a row. Speak to Madge, the champion, in the ring.
stage 20 = You have won two bouts. The third is against Madge herself. Pinch, the bookmaker at the rail, wants a word first.

[quest isl_q_kraken]
name = Something Under the Maw
kind = bounty
region = Sable Isles
level = 28
stage 10 = South-east of the Wrecker's Teeth is a deep place in the sea called the Maw. The monster that sank the ship Constance lives there. The Maw is marked on your chart now. Sail there when you feel ready.
stage 20 = The Kraken is dead. The dockmaster at Corsair's Rest pays the bounty. Captain Orrery in Port Sable will want to know what colour its eye turned.

[quest isl_q_remedy]
name = The Sovereign Remedy
kind = side
region = Sable Isles
level = 22
stage 10 = Ysolde Marrin, the chart-maker in Port Sable, wants to know where a medicine ship was lost in 1140. You have the north half of the only chart. Her old pilot, Reckon, took the south half to Corsair's Rest.
stage 20 = Reckon burned his half years ago, but he remembers it. The wreck lies on the south-east shore of the island of Corsair's Rest and is marked on your chart. Go aboard.
stage 30 = You know where the Sovereign Remedy lies, and you have her cargo: one cask of medicine, meant for a queen who died fifty-nine years ago. Marrin in Port Sable only wants the position. The cask is yours. Surgeon Hacke at the Rest could use it, and the fence there would pay for it.

# ------------------------------------------------------------------ Corsair's Rest: the street

[npc isl_dockmaster]
name = Dockmaster Brine
sprite = char.pirate
face = face.folk.pirate.1
script:
  if q.isl_q_kraken == 20
    isl_dockmaster: You did WHAT? Show me the eye. Oh, Nix, that's it. That eye looked at me, off the Maw in '91. I was up the mast, and it looked at me like its dinner.
    isl_dockmaster: The bounty has been up for nineteen years and nobody ever claimed it. Two thousand gold. And you drink free in the Long Drop for life. I'll take the notice down myself.
    gold 2000
    xp 1500
    rep flag 10
    quest isl_q_kraken 100
  elif plume_tides
    isl_dockmaster: Every ship that could still float came in here the night of the fire. I berthed thirty of them by the light of the Admiral's flagship burning.
  elif !isl_dock_met
    isl_dockmaster: A new ship, from Port Sable. Name? Yes, that's on Careen's list. You're welcome here. The rules of the Rest are: no press-ganging on the beach, no duels indoors, and don't ask where anything came from.
    isl_dockmaster: If you want to see the Admiral, she's at the Teeth. Go out by the south gate and down the cliff road. They won't let you in until you've been "sung in". The guard at the gate will explain.
    set isl_dock_met
  else
    isl_dockmaster: Your ship's where you left her. In this harbour that's something to be proud of.

[npc isl_angler]
name = A Corsair, Fishing
sprite = char.pirate
face = face.folk.pirate.3
script:
  isl_angler: Shh. I've retired. I was a pirate for eleven years. Now I'm after one mackerel, and I think he's winning.
  if party brakka
    brakka: Fishing's not a sport. It's just WAITING.
    isl_angler: Aye. That's what I like about it. In eleven years nobody let me wait for anything.

[npc isl_bounty_board]
name = The Bounty Post
sprite = char.villager_m
face = face.folk.villager_m.0
script:
  * Notices are nailed to an old mast-stump. A boy is paid to read them out to people who can't read. He does it in one breath.
  if isl_kraken_dead
    "Notice-boy": Wanted: the Excise cutter Vigilant, sunk, fifty gold. Wanted: news of white water, anywhere, ten gold. The big one's gone. There's just the nail left. People come to look at it.
  else
    "Notice-boy": Wanted: the Excise cutter Vigilant, sunk, fifty gold. Wanted: news of white water, anywhere, ten gold. Wanted: the thing in the Maw, DEAD, two thousand gold. That one's been up for nineteen years.
    if !isl_maw_known
      choice
        "Where's the Maw?"
          "Notice-boy": South-east of the Teeth, where the chart's empty. Give me your chart and I'll mark it. There. The dockmaster pays if you bring him the eye. Everyone who's tried is dead.
          set isl_maw_known
          quest isl_q_kraken 10
        "Two thousand's not enough."
          "Notice-boy": That's what everyone says.

[npc isl_ring_champion]
name = Mauler Madge
sprite = char.pirate
face = face.folk.pirate.7
script:
  if q.isl_q_ring == 100
    if isl_ring_thrown
      isl_ring_champion: You went down in the third like a sack of sand. I've been fighting a long time, and I know when somebody lets me win. Pinch paid you, didn't he? I'd have liked to win that one properly.
    else
      isl_ring_champion: Nine years champion, and you put me through the rail! I've had it mended, but I left the dent in the post. I show it to the young ones.
    end
  if q.isl_q_ring == 20
    isl_ring_champion: The third bout is me and my seconds. Bring your whole party if you like. No eye-gouging, and no hard feelings.
    choice
      "Ready."
        battle press_ganger press_ganger corsair_gunner noflee nolose
        if won
          scene tile 13,26 z
          scene shake
          scene tile 13,26 .
          scene walk isl_ring_champion 14,26
          scene fall isl_ring_champion
          * Madge has gone backwards through the rail and taken a yard of fence with her. The crowd roars.
          isl_ring_champion: Ow. No, leave me, I'm comfortable. The purse is on the post. And take this ring off my finger. You've earned it.
          gold 400
          give ring_might
          xp 900
          rep flag 5
          quest isl_q_ring 100
        else
          * You are lying in the sand. Somebody throws a bucket of sea water over the party.
          isl_ring_champion: Good try. You stayed up for most of it. Come back when you can see straight.
          heal
      "(Fight to lose, as Pinch asked.)" if isl_ring_bribed
        * Madge is trying to give {wren} a fair chance, which makes it hard to lose. In the end {wren} walks into her fist.
        isl_ring_champion: Huh. Well. A win's a win, I suppose.
        set isl_ring_thrown
        gold 600
        xp 300
        rep flag -3
        heal
        quest isl_q_ring 100
      "Not yet."
        isl_ring_champion: Take your time. I'll be here.
    end
  if q.isl_q_ring == 10
    isl_ring_champion: Round one is the beach boys. Round two is the gunners. Then it's me. Tell me when you're ready.
    choice
      "Now."
        if isl_ring_w < 1
          battle press_ganger smuggler noflee nolose
          if won
            set isl_ring_w 1
            xp 300
            isl_ring_champion: That's one. Get your breath back. The next lot are tougher.
        if isl_ring_w == 1
          battle corsair corsair_gunner corsair noflee nolose
          if won
            set isl_ring_w 2
            xp 400
            isl_ring_champion: Two! There's a crowd now. That's Pinch waving at you. Find out what he wants before you wave back.
            quest isl_q_ring 20
        if isl_ring_w < 2
          * You are lying in the sand with a mouthful of it. The crowd laughs.
          isl_ring_champion: You're down. Up you get. The bouts you've already won still count.
          heal
      "Later."
        isl_ring_champion: All right. We're not going anywhere.
    end
  isl_ring_champion: This is the Ring. Win three bouts in a row and you take the purse. That's four hundred gold, and the ring I'm wearing. Nobody's done it in nine years, because they have to beat me. I'm Madge.
  choice
    "Put my name down."
      isl_ring_champion: Done. Talk to me again when you're ready to fight.
      quest isl_q_ring 10
    "Nine years? Don't you get tired of winning?"
      isl_ring_champion: You've been talking to Hester Brannigan. No, I don't. I love it every single time. I'll put your name down.
      quest isl_q_ring 10
    "Not for me."
      isl_ring_champion: Then stand back from the rail. People come through it.

[npc isl_ring_bookie]
name = Pinch
sprite = char.thief
face = face.folk.thief.3
script:
  if q.isl_q_ring == 100
    if isl_ring_thrown
      isl_ring_bookie: A pleasure doing business with you. You fall beautifully.
    else
      isl_ring_bookie: You've cost me a great deal of money. Well fought. Now stay away from my stall.
  elif q.isl_q_ring == 20 and !isl_ring_bribed
    isl_ring_bookie: Can I have a word? Everyone here has bet on you to win the third fight. If you lost it, I'd make a lot of money. I'd be very grateful.
    isl_ring_bookie: The purse is only four hundred. I'll give you six hundred to lose.
    choice
      "Six hundred. Done."
        isl_ring_bookie: Lovely. Go down on the second punch, not the first. The first looks fake.
        set isl_ring_bribed
      "No."
        isl_ring_bookie: No? An honest fighter! I'll have to change my odds.
      "Does Madge know?"
        isl_ring_bookie: No. Madge thinks she's won every bout for nine years fairly. Mostly she has. Please don't tell her about the others.
  elif isl_ring_bribed
    isl_ring_bookie: Second punch, left hand. You'll see it coming. Everyone does.
  else
    isl_ring_bookie: I'm Pinch. I take the bets. Three to one against any stranger, evens on Madge, and forty to one on the rail breaking. It breaks about twice a year.

[npc isl_pilot_kid]
name = Reckon's Girl
sprite = char.child_f
face = face.folk.child_f.4
script:
  if q.isl_q_remedy >= 20
    isl_pilot_kid: Grandda drew your wreck on the table in gravy. He does the whole coast in gravy. I'm not allowed to clear the plates till he's finished.
  else
    isl_pilot_kid: Grandda's the best pilot on the isles, but he's RETIRED. He sits in there with the shutters closed, being cross at a lady in Port Sable. He says she can't draw charts. I think he likes her.

[npc isl_teeth_sentry]
name = Flag Sentry
sprite = char.pirate
face = face.folk.pirate.3
script:
  if isl_sung_in
    isl_teeth_sentry: You've been sung in? Then you can go up to the Teeth. South gate, then the cliff road. There are guards on the way up, and they'll fight you. The Admiral says anyone who gets past them is worth meeting.
  else
    isl_teeth_sentry: The south gate is the way to the Teeth. Watch out for the things in the grass. But Quarrel, at the Gullet, won't let you in until you can sing him a Merrow verse. A real one. He can tell.

[npc isl_parrot]
name = A Crow in a Bandana
sprite = char.crow
face = face.folk.crow.0
script:
  "The Crow": Pieces of... pieces of... pieces.
  * It is a crow. Somebody has tied a blotted rag round its neck and tried to teach it to be a parrot.

[npc isl_marooned]
name = Marooned Bill
sprite = char.elder_m
face = face.folk.elder_m.0
script:
  isl_marooned: I was marooned for nine years, on a rock the size of a cart. They came back for me in the end, but I can't sleep in a bed any more. I sleep on that barrel.
  if has_ship
    isl_marooned: I watched the tide for nine years on that rock. It wipes the sand clean every day, and the sand is still there after. Those white patches out at sea are different. Where they've been, there's nothing left at all.

[npc isl_pedlar]
name = A Pedlar of Relics
sprite = char.merchant
face = face.folk.merchant.2
script:
  isl_pedlar: A real feather of the First Pen! The Plume of Tides, the very one! Three gold. I have a bag of them. The Admiral's is only a copy.
  choice
    "(Buy a 'genuine Plume': 3 gold.)" if gold >= 3
      gold -3
      * It is a gull feather dipped in tar. It is quite a nice gull feather.
      isl_pedlar: A pleasure! Look after it.
      give harpy_plume
    "The real one is always wet with ink. Yours is dry."
      isl_pedlar: I can WET them. That's sixpence extra. Who told you that? That's supposed to be a secret.
    "No."
      isl_pedlar: Suit yourself. You won't find them cheaper.

[npc isl_gate_left]
name = South Gate Watch
sprite = char.pirate
face = face.folk.pirate.1
script:
  isl_gate_left: This is the south road. It goes to the Teeth. There are crabs as big as dogs in the long grass, sirens on the rocks, and drowned sailors walking about. Keep to the path, and if something sings to you, don't answer.

[npc isl_gate_right]
name = South Gate Watch
sprite = char.pirate
face = face.folk.pirate.1
script:
  if q.isl_q_remedy >= 20
    isl_gate_right: The old medicine wreck? Go east along the shore from here, to the shingle below the red cliff. We leave her alone. The ship's purser is still aboard, doing his books. He's dead, but they say he was a polite man.
  else
    isl_gate_right: He does the warning. I do the nodding. We've worked together for eleven years and never had a quarrel.

[npc isl_ship_dog]
name = A Ship's Dog
sprite = char.dog
face = face.folk.dog.3
script:
  * A one-eared dog with a tarred tail is asleep in the middle of the lane. It isn't going to move.

# ------------------------------------------------------------------ the Long Drop

[npc isl_innkeeper]
name = Long Meg
sprite = char.innkeeper
face = face.folk.innkeeper.4
script:
  isl_innkeeper: Welcome to the Long Drop. It's named after the privy, which hangs over the cliff. A room is forty gold a night, and the door locks.
  choice
    "A room."
      inn 40
    "Does anyone play cards?"
      isl_innkeeper: Tarry Bess never misses a game of Blot. She's over there.
      cards tarry
    "What do they say about the Admiral?"
      if plume_tides
        isl_innkeeper: They say she laughed. Her flagship was burning, and she stood in the longboat and laughed. Then she bought everyone on the beach a drink, with money she doesn't have. They'd die for her.
      else
        isl_innkeeper: They say she's the best Admiral we've had, but her luck's gone bad. She's lost four ships this year. The crews stay because she doesn't flog and she shares fairly. But they're worried.
    "Nothing."

[npc isl_inn_gunner]
name = Master Gunner Tobe
sprite = char.pirate
face = face.folk.pirate.1
script:
  if plume_tides
    isl_inn_gunner: I was manning the guns at the Teeth, firing at those fire-ships, when the jester's quill broke. Every gun on the wall went off at once, and none of us had touched a match. I'm having another drink.
  else
    isl_inn_gunner: I have a long gun at the Teeth called Persuasion. I can put a ball through a hatch at a mile. I fired at a patch of the white water once. There was no splash. The ball just vanished.

[npc isl_inn_navigator]
name = Navigator Sills
sprite = char.scholar
face = face.folk.scholar.0
script:
  isl_inn_navigator: I keep the fleet's sailing book: courses, depths and landmarks. I've had to start a second book. It's for the islands that are in the first book but aren't in the sea any more.
  if knows_asterane
    isl_inn_navigator: You look like you know what's happening to them. Don't tell me. I have to go on sailing out there.
  else
    isl_inn_navigator: Gannet Skerry. The Two Brothers. Half of Salt Holm. I can tell you exactly where they were. But I can't remember anyone who lived there, and I must have known some of them.

[npc isl_inn_singer]
name = Poll Marrow
sprite = char.bard
face = face.folk.bard.4
script:
  if isl_debt_paid
    isl_inn_singer: She threw the bell from the stern window. I've made a song of it, eight verses long. In my song she cries. She didn't really, but it's a better song.
  elif party nib
    isl_inn_singer: Nib! Don't you dare. Last time you sang the Forty Houses in here, I couldn't get it out of my head for a month.
    nib: It is not Nib's fault the song is sticky. Well, it is. Nib made it sticky on purpose.
  else
    isl_inn_singer: I sing the old ones. "Black Tam's Dice." "The Blot's Daughter." That was the Admiral's first ship, a little cutter. It sank off the Maw in calm weather, with nobody aboard, on the very day she became Admiral. Aunt Sixes knows why, but she won't tell me.

# ------------------------------------------------------------------ Fenced & Found

[npc isl_shop_fence]
name = Mister Lightly
sprite = char.thief
face = face.folk.thief.2
script:
  if has isl_remedy_cask
    isl_shop_fence: Hold still. Is that a royal medicine cask? Still sealed, with the old queen's mark? I'll give you nine hundred for it. I know a duke who thinks he's dying.
    choice
      "Nine hundred. Sold."
        take isl_remedy_cask
        gold 900
        set isl_cask_sold
        isl_shop_fence: A pleasure. The duke isn't really dying, by the way. It's wind.
      "No. It's for someone who really is ill."
        isl_shop_fence: You'd give it away? On Corsair's Rest? Well, it's your cask.
  isl_shop_fence: This is Fenced and Found. Everything on these shelves was lost by somebody. Don't ask how.
  shop isl_fence

[npc isl_shop_armourer]
name = Bess Halfhand
sprite = char.smith
face = face.folk.smith.6
script:
  isl_shop_armourer: The back room's mine. I sell captured goods: Qasrethi steel, Calder mail, a Dvarrin maul from some fool who tried to board us. I've filed the names off. If any of it was yours, I'll knock a tenth off the price.
  shop isl_armourer

[npc isl_needle_nan]
name = Needle Nan
sprite = char.elder_f
face = face.folk.elder_f.4
script:
  isl_needle_nan: I sew sails and flags, and I do tattoos. I use the same needle for all of it. What do you want?
  if party elowen
    isl_needle_nan: Now that's a lovely tattoo. Don't cover it up, let me see. Who did that arm? Nobody did. It GREW there. Sixty years I've been doing this, and I've never made one as good.
    elowen: It is not a decoration. It shows everything that has happened to me. And it is fading, from the wrist up. If you have a needle that can stop that, I will sit very still.
    isl_needle_nan: No, my lamb. I'm sorry. I can put ink in, but I can't bring that back.
  else
    isl_needle_nan: I made the first Blotted Flag, for Marisol's mother. A black field with a spilled drop. She wouldn't have a name on it. She said names get erased. Clever woman. She still died young.

[npc isl_nan_customer]
name = A Corsair, Regretting It
sprite = char.pirate
face = face.folk.pirate.3
script:
  isl_nan_customer: I asked for "Mother". She's written "Moth". I don't dare tell her. She's still got the needle.

# ------------------------------------------------------------------ the Shrine of the Spilled Drop

[npc isl_aunt_sixes]
name = Aunt Sixes
sprite = char.elder_f
face = face.folk.elder_f.1
script:
  if isl_debt_paid
    isl_aunt_sixes: She's paid. I felt it. I was asleep, and my dice jumped off the shelf and came up two ones. That's the first honest throw I've had from that pair in twenty years.
    isl_aunt_sixes: Nix never wanted the bell itself, dearie. He wanted her to give it up of her own free will. She's been holding on tight since she was nineteen.
  elif q.isl_q_debt >= 10
    isl_aunt_sixes: The Daughter went down off the Maw. The currents carry wrecks from there north, into the caves under Merrowdeep. Ask the Merrow. Ask the old one who throws shells, by the west pools. Then take whatever you find to the Admiral.
  else
    isl_aunt_sixes: Come in, come in. This is the shrine of Nix, the god of luck, and I look after it. Everybody on this island owes him something. Mostly it's small. You borrow luck for a throw, and you pay it back with a stubbed toe.
    choice
      "Admiral Vance told me to ask about her debt." if isl_vance_met
        run isl_sixes_debt
      "They say the Admiral owes Nix. What?"
        run isl_sixes_debt
      "(Throw the shrine dice: 20 gold.)" if gold >= 20
        gold -20
        if rand < 16
          * Double six. Aunt Sixes stares at the dice.
          isl_aunt_sixes: Well, I never. Take your winnings, quick, before he notices.
          gold 200
        elif rand < 40
          * A six and a four. A good throw.
          gold 40
        else
          * A one and a two. You lose.
          isl_aunt_sixes: That's Nix saying hello. He only robs people he likes.
      "Just looking."
        isl_aunt_sixes: Look all you like, dearie. Looking's free.

[script isl_sixes_debt]
script:
  isl_aunt_sixes: Ahh. That debt's been open for twenty years.
  isl_aunt_sixes: Marisol came in here at nineteen, soaked to the skin, off a little cutter with a patched sail. She put her hand on that altar and said: "Make me Admiral inside the year, and you can have whatever I love best on the day I win."
  isl_aunt_sixes: I told her not to bet something when she didn't know what it was. She said, "It'll be a man, and I'll be sick of him by then."
  isl_aunt_sixes: She was Admiral in ten months. That same day her cutter, the Blot's Daughter, went down off the Maw in calm weather with nobody aboard. It was the only thing she'd ever owned. Nix had come to collect.
  isl_aunt_sixes: But it's still not PAID, you see. He took it. She never gave it. So every year he takes a little more of her luck as interest. And she keeps that feather nailed to her bow and pretends not to notice.
  choice
    "How does she pay, if the ship's already sunk?"
      isl_aunt_sixes: Find something from the Daughter, anything she'd know. Put it in her hands and let her give it up herself. Nix wants it given to him. Then the debt is settled.
    "And if she paid, would she let the Plume go?"
      isl_aunt_sixes: She keeps that feather because she's afraid of losing the last of her luck. If she isn't afraid any more, she won't need it.
    "Twenty years of bad luck, for a boat? That's cruel."
      isl_aunt_sixes: He isn't being cruel. To Nix, a bet's a bet. That's the only rule he has.
  if q.isl_q_debt < 10
    quest isl_q_debt 10

[npc isl_shrine_loser]
name = A Man with One Boot
sprite = char.pirate
face = face.folk.pirate.0
script:
  isl_shrine_loser: I bet a boot. The dice felt lucky, and a boot was all I had left. I'm waiting to win it back.
  isl_shrine_loser: It's that one, on the altar. With the candle in it.

[script isl_rub_shrine]
script:
  * The shrine wall is covered in chalked bets. The rubbing shows an old one underneath, cut with a knife in square, angry letters:
  * "M.V. STAKES WHAT SHE LOVES BEST. WITNESSED: SIXES. NIX HAS HEARD."
  * Below it, in the same hand but cut years later: "I DIDN'T KNOW IT WOULD BE HER."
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
    isl_old_reckon: Marrin sent you, didn't she? That's half of my chart you're holding. I had the other half. I burned it in '94 to spite her. I enjoyed that.
    isl_old_reckon: Sit down. I don't need the paper. I made that chart myself. The wreck's on the south-east shore of this island, a mile past the Teeth road, under the red cliff. Give me your chart and I'll mark it, in INK. Tell Marrin I can still draw a coast.
    set isl_wreck_known
    if party corwin
      corwin: You burned the chart, but you still know it by heart. And you're still angry.
      isl_old_reckon: I am, soldier. I was RIGHT.
    quest isl_q_remedy 20
  elif q.isl_q_remedy >= 20
    isl_old_reckon: She's where I said, isn't she? Tell Marrin that. Then tell her the depths on her Gullsworth chart are a fathom out. I wish I could see her face.
  else
    isl_old_reckon: I was a pilot for forty years and a chart surveyor for ten. I used to work for a chart-maker in Port Sable. We fell out over how to draw a coast. That was eleven years ago, and I was right.

[npc isl_surgeon]
name = Surgeon Hacke
sprite = char.scholar
face = face.folk.scholar.0
script:
  if isl_cask_given
    isl_surgeon: The boy's fever broke on the second night. I've given a spoonful to everyone sick on the beach since, and there's still a third of the cask left. It's the best medicine I ever handled.
    isl_surgeon: It doesn't help the grey ones, the thin ones who come back from the white water. I tried. But it's put nine other men back on their feet.
    end
  if has isl_remedy_cask
    isl_surgeon: What's that you have? That's a royal cask. That's SOVEREIGN REMEDY! I've read about it. The boy in that cot has marsh-fever. He'll be dead by Friday, and all I have is rum and a saw.
    choice
      "It's yours. Use it."
        take isl_remedy_cask
        set isl_cask_given
        isl_surgeon: I can't pay what it's worth. Nobody on this island could. Take these from my own kit instead. And if you're ever hurt, anywhere on this coast, send for me. I'll come.
        give phoenix_quill 2
        give panacea 2
        xp 900
        rep flag 6
      "The fence is offering nine hundred for it."
        isl_surgeon: Then Lightly will sell it to some rich man who isn't even ill. I can't match his price. I'm only telling you there's a boy in that cot.
      "Let me think."
        isl_surgeon: Please be quick. He doesn't have long.
  else
    isl_surgeon: I'm Hacke, ship's surgeon to anyone who's bleeding. I sew up what I can and take off what I can't.
    isl_surgeon: If you find any real medicine, bring it to me. All I have left is rum.

[npc isl_patient]
name = A Feverish Lad
sprite = char.child_m
face = face.folk.child_m.1
script:
  if isl_cask_given
    isl_patient: I'm up! I'm allowed to walk to the door and back. It tasted horrible. He says it was meant for a queen. I said I'd like to thank her, and he went quiet.
  else
    isl_patient: It's hot. Is it hot? Tell Mam I held the rope. I held it till they said let go...

# ------------------------------------------------------------------ Merrowdeep

[npc isl_merrow_ullo]
name = Ullo, Shallow-Speaker
sprite = char.merrow
face = face.folk.merrow.0
script:
  if plume_tides
    isl_merrow_ullo: You carried the feather out of the fire, dry-foot. All the Deep sang for you as you left. You have your own note here now. It is a little flat. We like it.
  elif !isl_ullo_met
    isl_merrow_ullo: Welcome to the Deep, dry-foot. We are the Merrow, the sea people. I am Ullo. I learned to talk the way you do, for visitors. The others mostly sing.
    isl_merrow_ullo: There are three rules. Do not write here. Do not hum what you do not understand. And if the singing stops, stand still until it starts again. It means someone has died or been born.
    isl_merrow_ullo: The Tide-Singer keeps the Choir Shell, south and down, where the floor is smooth. The warm pools are east. The Undersong, the old caves, is below, past the far pools. It is dangerous there.
    set isl_ullo_met
  else
    isl_merrow_ullo: You walk more quietly now. That is polite. The Choir Shell is south, the pools are east, and the Undersong is below.

[npc isl_merrow_pearler]
name = A Pearl-Diver
sprite = char.merrow
face = face.folk.merrow.7
script:
  isl_merrow_pearler: I trade with the people above. A pearl for a hook, a hook for a pearl. They always want me to sign my name. I sing it to them, and they say that is no good. My mother took a year to make that name.

[npc isl_merrow_bather]
name = An Elder in the Shallows
sprite = char.merrow
face = face.folk.merrow.3
script:
  isl_merrow_bather: Sit. Put your feet in. You people from above are always in such a hurry.
  if party elowen
    isl_merrow_bather: Tree-daughter, the marks on your arm are going. We lose people too. A voice goes out of the song, and we cannot remember whose it was. So we leave a silence where it was. A silence is still part of the music. Tell your people.
    elowen: A rest is still part of the music. Thank you, grandmother. I will tell them.

[npc isl_merrow_child]
name = A Merrow Child
sprite = char.merrow
face = face.folk.merrow.3
move = wander
script:
  isl_merrow_child: You have no gills! How do you sing under the water? You DON'T? But then who hears you when you are sad down there?
  if party nib
    nib: Nib has no gills either, small fish. Nib sings on top of the water, and it goes down by itself. Listen: "Oh there's forty little houses..."
    isl_merrow_child: That is a good one! I will hum it to the cave. Then the cave will always remember it.
    * Nib stops. He looks at the child, and then up at the humming cave.
    nib: The cave will remember it? Always? ...Nib needs a moment. Big folk, look somewhere else, please.

[npc isl_merrow_shells]
name = The Shell-Seller
sprite = char.merrow
face = face.folk.merrow.3
script:
  isl_merrow_shells: I will take your coins. I do not know why you love them. They make no sound under water. But the traders from above want them, so I take them.
  shop isl_merrow_shells

[npc isl_merrow_warmer]
name = Keeper of the Warm Pool
sprite = char.merrow
face = face.folk.merrow.2
script:
  isl_merrow_warmer: You are tired, dry-foot. Lie in the warm pool and you will feel well again. It costs thirty of your coins. I am saving for a hook.
  choice
    "Rest in the warm pool."
      inn 30
    "Not now."

[npc isl_merrow_philosopher]
name = One Who Floats and Thinks
sprite = char.merrow
face = face.folk.merrow.2
script:
  isl_merrow_philosopher: Your people say the world is a page that the gods wrote on. We say the page floats on the sea. When the page wears thin, our water shows through.
  if knows_asterane
    isl_merrow_philosopher: You have learned there was an older world before this one. Yes. We heard it drown. Our songs from that time have a verse that is only weeping. We still sing it, once a year.
  else
    isl_merrow_philosopher: The white water is not our water. Ours is black and full. The white is empty. Something is rubbing out your world so hard that nothing is left there. We swim round it. If we sing near it, we hear no echo.

[npc isl_choir_alto]
name = Choir-Voice Issa
sprite = char.merrow
face = face.folk.merrow.5
script:
  if has isl_merrow_verse or isl_sung_in
    isl_choir_alto: We have our low voice back. For a year I sang with nothing under me. I had forgotten how good this feels.
  else
    isl_choir_alto: I am the fourth voice. I sing the note just above the low one. For a year now there has been no low one. It is very tiring.

[npc isl_choir_bass]
name = Choir-Voice Bram
sprite = char.merrow
face = face.folk.merrow.3
script:
  if has isl_merrow_verse or isl_sung_in
    isl_choir_bass: It is back! I have had to talk for a year, and I hate talking. Now I am only going to do THIS.
    * He hums. {wren} can feel it in the floor.
  else
    * The big Merrow opens his mouth, but only a whisper comes out.
    isl_choir_bass: She took my voice while I stood here. She was my sister in the choir. I felt it go. I want to hate her for it, but I can't.

[npc isl_merrow_nurse]
name = Nurse of the Pools
sprite = char.merrow
face = face.folk.merrow.6
script:
  if q.psb_q_cylinder == 10 and has psb_wax_cylinder
    isl_merrow_nurse: What is that? A shell made by hands, for CATCHING a song? Ah. It belongs to the dry woman with the needle. She has sat off our islet in a boat for eleven summers, holding that thing up. We always stop singing. We do not sing into a trap.
    choice
      "She only wants to hear it. Once would be enough."
        isl_merrow_nurse: Anyone may hear. It is the WRITING we do not allow. A song that is written down stops changing. Then it is dead.
      "She's spent eleven years on this. She must love your songs."
        isl_merrow_nurse: Eleven summers. That is long, for one of you. Hm.
      "Then sing her one you can spare."
        isl_merrow_nurse: We have none to spare. But there are small ones, for the newly hatched. Those are meant to be given away.
    isl_merrow_nurse: I will sing the hatchling lullaby into your shell. It is the first song any of us hears. But you must promise that nobody will write it down, not in ink and not in marks. She may listen until she knows it, and then the wax must be left to wear smooth. Do you promise?
    choice
      "It will not be written. I promise."
        isl_merrow_nurse: Then hold it near the water.
      "I'll tell her your rule. She'll have to decide for herself."
        isl_merrow_nurse: That is honest. Very well. Tell her what I said. Hold it near the water.
    * She sings. It is a very small song, four notes going round and round. The needle shakes and cuts its grooves into the wax.
    take psb_wax_cylinder
    give psb_full_cylinder
    quest psb_q_cylinder 20
  else
    isl_merrow_nurse: Speak softly here. These are the hatching pools. Each of the small ones is learning its own note. When one of us dies, the others slowly learn to sing without that note.
    isl_merrow_nurse: Lately some notes are gone at once, before the body is even cold, and we cannot say who it was. That is not how people die. Something is erasing them.

[npc isl_merrow_dicer]
name = Old Thessaly, Who Throws Shells
sprite = char.merrow
face = face.folk.merrow.7
script:
  isl_merrow_dicer: Do you want to see? Three cowrie shells. Mouth up, or mouth down. We do not bet on it. We ask the water a question, and this is how it answers. My grandmother's grandmother played it on this rock.
  isl_merrow_dicer: Then a man came with three dice. He said it was the same game, but with a prize. She put down the grey feather, because it was nearest. He threw three sixes, laughed, and took it away. She waited two days. She thought it was still his turn.
  choice
    "Do your people want the feather back?"
      isl_merrow_dicer: No. You people never believe that. He cheated, but she played, and she lost. We keep our word.
    "A wreck called the Blot's Daughter. Has the tide brought her here?" if q.isl_q_debt >= 10
      isl_merrow_dicer: The little one with the patched sail. Yes. She came in under the reef nineteen winters ago. A spring tide pushed her up into the roof of the third deep, upside down. Her bell is still hanging in her. It rings when the big tides come in.
    "Throw the shells for me."
      * She throws three cowries on the wet rock. Two land mouth up. The third spins for a long time, then falls into a crack and is gone.
      isl_merrow_dicer: Ha! The water says: yes, yes, and "I cannot read this one." It has never said that before. Who ARE you, dry-foot?

[npc isl_merrow_guard]
name = Warden of the Far Pools
sprite = char.merrow
face = face.folk.merrow.3
script:
  if isl_siren_dead
    isl_merrow_guard: It is quiet below now. I knew her. We hatched in the same spring. I sing her note sometimes, so that she is not forgotten.
  else
    isl_merrow_guard: Below is the Undersong, the old caves. We do not go there now. There is a siren there who was one of us. She does not sing any more. She TAKES voices. If you go, stop your ears with wax, or sing a tune of your own and do not stop.

[script isl_rub_pool]
script:
  * The Merrow do not write. But above the highest pool, one spot on this wall has been touched so many times, by so many wet hands, that the stone is worn into a hollow.
  * The rubbing shows a mark inside the hollow: a single curved line. It is a tide-glyph, a magic sign, about nine hundred years old. So a Merrow did write once. Then the others covered it with their hands.
  if party saffi
    saffi: That is a glyph of the Rime school. It is the very FIRST one! Every frost spell in the Athenaeum comes from that curve. The Merrow had it before anyone, and they chose not to use it. I don't understand that. I want to.
  if !isl_rub_pool_done
    xp 400
    give seed_ink 1
    set isl_rub_pool_done

[npc isl_castaway]
name = Brother Anselm, Once
sprite = char.monk
face = face.folk.monk.2
script:
  isl_castaway: I came to write down their songs, forty years ago. The Athenaeum sent me. I had six notebooks and a crate of pens.
  isl_castaway: I listened for a year before I wrote a line. Then another year. One morning I picked up the pen and did not want it any more. I have not written a word since. I have forgotten how to read, too.
  choice
    "Do you regret it?"
      isl_castaway: No. I burned the notebooks to keep warm, the third winter. They were still empty. I sing with the Merrow now, a little flat. When I die, they will leave a rest in the song for me.
    "The Athenaeum thinks you drowned."
      isl_castaway: Good. Tell them nothing. If you tell them, they will send someone else with notebooks.
    "People are being erased up there. Does that happen here?"
      isl_castaway: It does, but LESS. A name on paper can be wiped out in a moment. Here, forty voices are singing each name all the time, and that is harder to erase. It still happens, but slowly. And the Merrow notice that someone is missing.

[npc isl_merrow_coralsmith]
name = The Coral-Smith
sprite = char.merrow
face = face.folk.merrow.2
script:
  isl_merrow_coralsmith: I grow rods and rings out of coral. I do not hammer it. I sing to a branch for a season, and it grows into shape.
  shop isl_coralsmith

# ------------------------------------------------------------------ Lantern Rock and the Undersong: rubbings

[script isl_rub_lantern_log]
script:
  * The keeper's log lies open on the watch-room desk, swollen with damp. The last entry is a month old. A page has been torn out after it. The rubbing shows what was written on the missing page:
  * "Spring tide. She is on the gallery. She asked me my name and I told her. I asked her hers. She said she did not know it. She said nobody does, and that is why she came up."
  if !isl_rub_log_done
    xp 250
    set isl_rub_log_done

[script isl_rub_undersong]
script:
  * The cave wall is covered in ridges. The rubbing shows a pattern in them: long, short, long, long. It is a tide-song. The Merrow have sung it at this spot for nine hundred years, and it has worn into the rock.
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
    isl_yard_powder: I carried forty powder charges up to the guns on the night of the fire and didn't drop one! The Admiral said I'd make a gunner.
  else
    isl_yard_powder: You're going UP? Past all the guards? Can I have your boots if you don't come back? I asked the last four, but none of theirs fit.

[npc isl_yard_cook]
name = The Teeth's Cook
sprite = char.villager_m
face = face.folk.villager_m.2
script:
  isl_yard_cook: I make soup for two hundred, in a pot that used to be a church bell. Bosun Hale says it's always cold by the time it gets up the stairs. I tell him I didn't build the stairs.

[npc isl_yard_lookout]
name = Lookout
sprite = char.pirate
face = face.folk.pirate.1
script:
  if plume_tides
    isl_yard_lookout: I saw him come. A white crack opened in the air above the ships, and a man stepped out of it on to nothing. Then the fire started. I shouted, but not soon enough. I couldn't believe what I was seeing.
  else
    isl_yard_lookout: You can see four white patches from the top of the Teeth now. At midsummer there was only one. I mark them in chalk on the wall. The Admiral comes up most evenings to look at the marks. She never says anything.

[npc isl_court_mate]
name = First Mate Okonjo
sprite = char.pirate
face = face.folk.pirate.3
script:
  if isl_vance_done
    isl_court_mate: We lost the Debt and eleven other ships, but we didn't lose one sailor. She had every boat on the island out, pulling people from the water. That's why we follow her. It was never the feather.
  else
    isl_court_mate: I'm the First Mate. I keep order in this court. You're here to play the Admiral's game? Good. She's been bored, and that makes more work for me.

[npc isl_court_nix_dicer]
name = A Courtier with Dice
sprite = char.thief
face = face.folk.thief.1
script:
  if isl_debt_paid
    isl_court_nix_dicer: The dice have gone honest, all over the Teeth, since she threw that bell. I've lost eleven times in a row. It's horrible.
  else
    isl_court_nix_dicer: Don't play dice with her. She won't cheat, but she always loses. She smiles about it, and you go away feeling bad for taking her money.

[npc isl_court_gunner]
name = Captain of the Guns
sprite = char.pirate
face = face.folk.pirate.1
script:
  if isl_r1 and !isl_vance_done
    isl_court_gunner: You knocked her down! I've served her for nineteen years and I've only seen that twice. The other time it was her mother.
  else
    isl_court_gunner: When she's fighting, she talks. That means she's enjoying it. If she ever goes quiet, get behind something.

[npc isl_court_cabin_boy]
name = Dobbin
sprite = char.child_m
face = face.folk.child_m.3
script:
  if isl_vance_done
    isl_court_cabin_boy: I rolled the keg out for the last time. She says we're retiring it. It was only ever sand inside. It's going to be a table now.
  elif isl_r1 and isl_r2
    isl_court_cabin_boy: I'm not supposed to say anything about the keg, so I won't. But I'm the one who has to carry it, and I'm nine, and I'm not worried.
  else
    isl_court_cabin_boy: I roll out the carpet, I roll out the keg, and I fetch the hat. She's a good captain. She says please. Nobody on my last ship ever said please, and they weren't even pirates.

[script isl_rub_teeth_figurehead]
script:
  * A ship's figurehead has been built into the wall here: a crowned woman, her paint long gone. The rubbing shows her name: PATIENCE. Under it are many small notches. The corsairs cut one for each shipmate they lose.
  * The older notches all have names beside them. The newest have none. Under those, someone has cut: "WE KNOW THERE WERE MORE."
  if !isl_rub_fig_done
    xp 300
    set isl_rub_fig_done

# ------------------------------------------------------------------ the wreck of the Sovereign Remedy

[script isl_rub_wreck_log]
script:
  * The ship's log is almost pulp. The rubbing shows one page: "Seventh week. The Queen's physician writes that Her Majesty grows weaker. We carry the only cask. There is a storm coming, but the Master will not slow down. Purser Venn has roped himself to the cask and will not come on deck."
  if !isl_rub_wlog_done
    xp 250
    set isl_rub_wlog_done

[npc isl_wreck_purser]
name = Purser Venn
sprite = char.ghost
face = face.folk.ghost.3
script:
  * This is the strong-room of the Sovereign Remedy. The floor slopes, and the water is ankle-deep. A cask is roped to a ring in the wall. A ghost in a purser's coat is roped to the cask. His hand moves as if he is writing in a book, but there is no book.
  "Purser Venn": One cask, sovereign remedy, sealed with the Queen's mark. Present and correct. One cask. Present and... who's there? Is it the boat? Have we landed?
  "Purser Venn": I must put it into the physician's own hand. Queen Maud is dying. Every hour counts.
  choice
    "Queen Maud died fifty-nine years ago. You can put it down."
      "Purser Venn": Fifty-nine? No. There was a storm coming, but we still had time. I roped myself to the cask to keep it safe.
      "Purser Venn": Then I'm late. I've never been late with a delivery in my life. Fifty-nine years. Oh dear.
      choice
        "There's a boy with fever on the island. You can still save him."
          "Purser Venn": A patient? A living patient? Then sign here. No, there's no book. Then say it: "Received, one cask, in good order."
          * {wren} says it. The purser checks the seal one last time, then unties the rope.
          "Purser Venn": Delivered. Thank you. I can go off watch now.
          set isl_purser_done
          set isl_purser_peace
          give isl_remedy_cask
          xp 1000
          run isl_remedy_found
        "It's salvage now. I'm taking it."
          "Purser Venn": Salvage? These are the Queen's stores, under seal, in MY care! You'll take them over my dead... Well. You'll have to fight me for them!
          run isl_purser_fight
    "Hand over the cask."
      "Purser Venn": To a stranger, with no papers? Never! Stand back! Ship's company! Repel boarders!
      run isl_purser_fight
    "(Leave him to his count.)"
      "Purser Venn": One cask. Present and correct. One cask...

[script isl_purser_fight]
script:
  * The drowned crew rises out of the water.
  battle wreck_ghoul wreck_ghoul drowned_sailor siren noflee
  * The rope is still knotted round the cask. The purser is gone.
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
  * This is the Maw. The waves stop here. The water is black and very deep, and the ship lies still on it.
  if party nib
    nib: Nib said this was a bad idea. Nib wants everyone to remember that Nib said so.
  if party corwin
    corwin: There's nothing here. I don't like it.
  choice
    "(Heave to, and wait.)"
      scene wait 6
      scene prop icon.eye 8,2 1.6
      * Far down, a pale circle as big as a mill-wheel has opened. It turns and looks up. It is an eye.
      scene strike icon.eye
      scene prop icon.eye 8,3 3
      scene shake
      * It has seen the ship. It is coming up to look.
      if party brakka
        brakka: THAT is from the first world. It's older than the law. I can't take it to court, so I'm going to have to hit it. Oh, GOOD.
      battle kraken
      scene strike icon.eye
      if won
        * The Kraken's arms slide off the rail, one at a time. The eye turns grey, and then it closes. The Kraken is dead.
        set isl_kraken_dead
        give isl_kraken_eye
        xp 5000
        if party saffi
          saffi: It went grey. Somebody in Port Sable wanted to know. May I be the one to tell him? I noted the exact shade.
        if q.isl_q_kraken < 20
          quest isl_q_kraken 20
      else
        warp @world isl_maw
        * The Maw falls behind.
    "(Come about. Not today.)"
      scene prop icon.eye 8,2 1.6
      scene wait 6
      scene strike icon.eye
      * Far down, something pale has opened and closed once.
      warp @world isl_maw
