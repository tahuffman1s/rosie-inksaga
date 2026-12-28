# The White Road and the Frozen Sentence: what happens on the way.

[script pal_rub_milestone]
script:
  * A milestone, snow-capped. The face of it is smooth. You sweep your glove across and the numerals come up grey, like breath on glass.
  "The milestone": FARROWDEAN 2. HALLET'S CROSS 5. NORTHMARCH FAIR 9. And below, scratched with a nail: none of these. turn back. A.V.
  if !pal_rubbed_mile
    set pal_rubbed_mile
    xp 700
    * Three places. You have never heard of any of them. Neither has anyone. That is not the same as their not having been.

[script pal_road_ambush]
script:
  if pal_ally_sylvar
    * The second league. A ditch runs beside the Road here, and in the ditch lie six white hounds with no faces, each with a grey-fletched arrow standing in it as neat as a pin in a map.
    * Someone has tied a strip of green cloth to the lamp-post. Sylvar knot. It means: this ground has been walked by friends.
    if party elowen
      elowen: Ithiel's fletching. She always did pull a hair to the left. Six shots, six. She will be unbearable about it for a century.
    xp 1500
  else
    * The second league. A ditch runs beside the Road, and the snow in the ditch is the wrong white: not fallen, but waiting.
    * It stands up. Six outlines, hound-shaped, with nothing inside the outline at all.
    if party elowen
      elowen: There should have been wardens here. This is exactly the ground we would have held. ... I let them forget how. Loose when I loose.
    battle pale_stalker pale_stalker pale_stalker noflee
    battle pale_stalker pale_stalker white_thing noflee
    * The ditch is only a ditch. The lamp-post beyond it has gone out. You light it. It is your trade.
    xp 2500

[npc pal_dog]
name = Old Nothing
sprite = char.dog
face = face.folk.dog.0
script:
  * The third league. A dog as big as a calf is standing in the Road. It is white as the others are, but the white has a grey rim to it, like a coin worn at the edge, and it has, very faintly, a face.
  * It does not growl. It looks at you the way a dog looks at a stranger wearing its master's coat. Behind it the pack lies down in the snow, and waits to be told.
  if has lst_collar
    * The collar in your pack is warm. Brass, rubbed nearly smooth: MERIT.
    choice
      "Merit. Here, boy. Merit."
        * Both ears come up. Not white ears. Grey, and one of them torn, from a fight with a badger eleven years ago that only one man alive ever knew about and that man has forgotten.
        * The dog comes forward a step at a time, as you would walk on a floor you had been told was not there. It puts its nose against the collar. It makes a sound.
        if party mari
          mari: Oh. He was nearly nothing, and he came back for the sound of his name. That is the whole of what I know about the world, in a dog.
        if party nib
          nib: Nib has changed Nib's mind about dogs. Do not tell the dog.
        * You buckle the collar. The pack behind him gets up and goes away north, without a leader, in no hurry. The grey dog turns his face toward Lastlight and sets off at the trot of an animal that is late for supper.
        take lst_collar
        set pal_dog_saved
        set pal_dog_done
        xp 4000
        quest pal_hunt 20
      "It's a monster with a dog's shape. End it."
        run pal_dog_fight
      "(Back away.)"
        * It watches you go. It does not follow. It turns its head, once, toward the south, where the town is.
  else
    choice
      "End it."
        run pal_dog_fight
      "(Back away. Something about it.)"
        * It watches you go. It turns its head, once, toward the south, where the town is, and a small brown dog lies every day at the edge of a white square.

[script pal_dog_fight]
script:
  battle pale_stalker pale_stalker pale_stalker white_thing noflee
  * The big one goes down last. In the moment before it is only snow it has a torn ear, and a brown eye, and a look of considerable surprise.
  set pal_dog_done
  xp 3000
  quest pal_hunt 20

[script pal_rub_cart]
script:
  * A carter's wagon, on its side, half in and half out of the white. The half that is in has no edges. You rub the tail-board that is left.
  "The tail-board": J. HALLET & SON, CARRIERS. Under it, in chalk: & DAUGHTER, THANK YOU VERY MUCH.
  if !pal_rubbed_cart
    set pal_rubbed_cart
    xp 700
    give old_coin

[script pal_road_toll]
script:
  * The fourth league. Across the Road stands a gate with nothing either side of it: two white posts and a white bar, and in front of the bar a knight in white plate with a blank mask, and two Hierophants behind.
  "White paladin": The Road is closed. By order of the Lord Redactor. What is beyond it is being put in order and may not be disturbed.
  if lst_passphrase
    choice
      "Stet nihil."
        * Let nothing stand. The words taste of chalk. The paladin's mask tilts. It had not occurred to him, or to anyone who drilled him, that the phrase could be said by somebody who did not mean it.
        "White paladin": ... Pass, brother. Sister. Pass.
        * They lift the bar. You walk through. You are forty yards on before one of the Hierophants says, slowly, "That one had a lamp."
        if party nib
          nib: Nib has talked past many doors. Nib has never done it with the other fellow's own prayer. That was BEAUTIFUL. Walk faster.
        xp 3500
        end
      "I'd rather not say it. Stand aside."
        "White paladin": Then you are in error, and I am the correction.
  else
    "White paladin": You carry a light. Put it out and you may kneel here until you are eased. Keep it and you are in error, and I am the correction.
    if party corwin
      corwin: White plate. Caldermark cut under the paint; look at the pauldron. That was one of ours. He'll fight like one of ours. Don't expect him to be stupid.
  battle redactor_paladin redactor_hierophant redactor_hierophant noflee
  * The white bar lies in two pieces. Under the paladin's mask is a man of about forty with a garrison haircut and no expression. On the inside of the mask someone has scratched, small: HOLT. SO I KNOW.
  xp 3500

# -------------------------------------------------------- the Frozen Sentence

[script pal_fs_gate]
script:
  set pal_fs_entered
  * The glacier comes down between two shoulders of rock like a great page slid half out of a shelf. It is blue inside. And the blue is full of shapes: strokes, loops, the ghosts of letters a furlong high.
  if pal_ally_dvarrin
    * Where the ice-wall should be there is a doorway: square, braced with four timbers, the cut faces dressed as smooth as a hall. On the lintel is a maker's mark and under it, chiselled: MIND YOUR HEAD. T. EMBERJAW.
    * Beside the door lie two long shapes under tarpaulin, with steam still coming off them. The Dvarrin did not only cut the door. They met what lived in it.
    if party brakka
      brakka: Braced, pinned AND signed. And he's used a king-post! On ICE! Oh, I'm going to have to say something nice to Thurn. I'll hate that.
    xp 2000
  else
    * There is no door. There is a wall of ice, and a crack in it the width of a person, and in the crack two long stone-scaled heads with frost in their nostrils, waiting with the patience of things that have never needed to hurry.
    if party brakka
      brakka: This wants a shaped charge and a week. We've got me and an afternoon. FINE. Stand back from the overhang!
    battle frost_wyrm frost_wyrm frozen_word noflee
    * The wyrms' fall brings down the face of the crack. When the ice-dust settles there is a way in. It is not a door. It is a wound, and it creaks.
    xp 3000
  * Inside, it is very quiet, and the cold has grammar.

[script pal_rub_capital]
script:
  * A curve of dark in the ice-wall, taller than a house. You rub the frost off as high as you can reach. It is the foot of a letter.
  "The ice": A capital. The first letter of the first word. Whoever began this sentence began it properly, at the top of the page, intending to finish.
  if !pal_rubbed_cap
    set pal_rubbed_cap
    xp 700

[script pal_fs_clause]
script:
  * The second cavern. The ice here is clear, and the words in it are whole enough to read. They are not in any alphabet you know, and you can read them regardless, the way you can read a face.
  "The ice": IT WAS NOT THAT WE
  "The ice": IF THERE HAD BEEN ANOTHER
  "The ice": WE ONLY WANTED IT TO BE
  * Every clause stops. Not broken off: stopped, as a person stops who has heard what they are about to say.
  if party saffi
    saffi: It's all subordinate. Every one. "It was not that", "if there had been", "we only". There's no main verb. It's a mile of someone clearing their throat.
  if party mari
    mari: I know this hand. Hands. I saw them once, signing an order, from a tower. They wrote much faster then.
  if party elowen
    elowen: It is an apology by someone who cannot bear to arrive at it. I have written several. They did not freeze. I simply did not send them.

[script pal_rub_comma]
script:
  * A small hooked mark at knee height in the ice, with a drift of frost over it. You clear it with your sleeve.
  "The ice": A comma. After it, nothing for forty feet. The longest pause you have ever seen written down.
  if !pal_rubbed_comma
    set pal_rubbed_comma
    xp 700
    give frost_flask

[script pal_fs_camp]
script:
  * The fourth cavern. Against the wall there is a monk's camp: a brazier, a folded habit, a book of lists with a ribbon in it, and nobody.
  * The brazier is laid, not lit. You light it. There is a note under the kindling.
  "The note": For whoever comes after the Abbot's blank sheet has been through. I went on to look at the eye. I should not have. If you are reading this, I looked too long. Rest here. Say your names. Do not count past ten. Brother Pause.
  heal
  save
  * The warmth comes up slowly. You say everyone's name, once, aloud. It is navigation.
  if party corwin
    corwin: Good man, Pause. Laid a fire for strangers on his way to die. I'd have had him in the second company.

[script pal_white_thing]
script:
  * The heart of the ice. The cavern opens until your lamp cannot find the roof, and the sentence in the walls stops altogether, in the middle of a word.
  * Where the next word should be there is a white that is not ice. It has no edge. It fills the far end of the cavern as weather fills a valley. And in the middle of it, lidless, round, the size of a mill-wheel: an eye.
  if pal_ally_flag
    * From high on the right, through a rift in the roof, comes a sound you have not heard since the coast: the flat double cough of a whaling-gun. Then another. Three long irons stand quivering in three white shapes that had been unfolding from the floor.
    "A voice from the ridge": That's for the little ones, loves! The big one's yours! Mind the eye, it's got opinions!
    if party nib
      nib: Jory! Jory can SHOOT! Nib takes back the hat. Nib does not take back the four crowns.
  else
    * The floor in front of it unfolds. Three white shapes, outline and teeth, between you and the eye. Its brood, or its hands.
    battle white_thing white_thing white_thing noflee
    * They go back into the floor. The eye has not blinked. It has no lid to blink with.
  * The eye turns on you. It does not hurry. And everyone with you goes still, because it is showing each of them the same thing: the world, exactly as it is, with one person carefully lifted out.
  if party corwin
    corwin: Greywatch. The village is standing. Nobody gave the order, because there's nobody there to... I'm not in it. There's never been a Hale. They're all alive. God. They're all alive.
  if party saffi
    saffi: The Athenaeum porter's lodge. Someone else is carrying the buckets. She's better at it. Nobody's ever asked "where's Saffi" because nobody's ever... stop it. Stop it, I'm RIGHT HERE.
  if party elowen
    elowen: A bow on a peg in the wardens' hall. It has always hung there. No one remembers whose. That is all. It is not even sad. That is what is unbearable.
  if party brakka
    brakka: A blank tag. On my own uncle's beard. Where the niece's name goes. He's scratching at it like an itch. You THING. You put that back!
  if party nib
    nib: Reeds. Just reeds. No houses, no bell, and no frog either. Nobody to make the song. So it never... Nib does not like this picture. Nib would like a different picture.
  if party mari
    mari: The tower. My mother, with the Crown in her hands, and no daughter to give it to. So she writes the line herself. So they endure. Perfect. For ever. ... I see. That is what my not being would have bought.
  if party isolde
    isolde: I've seen this page. I chose it. Show me something I haven't done to myself.
  * Then it shows you yours. You look.
  * There is nothing to see. The world without you is not in the eye. The eye has gone to the Margin for your name, to lift it out, and found a space the shape of a person, and it is turning the space over and over like a coin with one side.
  * For the first time in twelve winters, the White Thing has been asked a question it cannot answer. It does not like it.
  choice
    "(Say everyone's names. Aloud. All of them.)"
      * You say them. Each head comes up at its own name as if a hand had been laid on it.
    "Lost for words? You're in the right cave."
      * Somebody behind you laughs: one short shocked bark. It is the right sound. The stillness breaks like ice.
    "Eyes on me. Not on it. NOW."
      * They are a company. They turn as one. Whatever the eye was showing them, it is showing it to the backs of their heads.
  battle the_white_thing noflee
  fx flash
  * The eye closes. It had no lid. It closes anyway, from the edges in, like a hole in a page being darned.
  * The white goes out of the cavern the way a held breath goes out of a room. Behind where it was there is more ice, ordinary and blue, and in it, small and clear, the rest of the word the sentence had stopped in the middle of.
  * You cannot read it. Not yet. But it is there, and that is new.
  if party mari
    mari: It was her. Not the child; the place where the child was cut out. Twelve years it has lain here with its eye open. I hope it can rest. I do not think it knew it was hungry. I think it only knew something was missing.
  * Far above, through the rift, something falls on your face. It is cold, and wet, and it melts. A snowflake. An ordinary one, out of an ordinary sky.
  xp 12000
  give sovereign_remedy
  quest mq09 90
