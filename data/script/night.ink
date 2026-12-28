# What people say when it is late (src/game/night.rs). As in law.ink, the name in quotes says
# whose line it is: a group or a sprite, "folk" for anyone.
# night_woken: they were asleep, and the party stands in their room. night_again: a second time.
# night_shop: a shopkeeper who dozed off at the counter, and sells all the same.
# night_up: people who are still in the street, because they wait for somebody.

[script night_woken]
script:
  "folk": Who's there? What time is it?
  "folk": Mmf. I was having the bread dream.
  "folk": Is something on fire? No? Then why are you here?
  "folk": How did you get in? Did I leave it open again?
  "folk": Not so loud. You'll wake the whole house.
  "folk": Go away. Oh. It's you.
  "folk": I only just got warm.
  "folk": Hold on. I can't find my slippers.
  "folk": Take your boots off, at least.
  "folk": If this is about the rent, I'm asleep.
  "child": Are you a ghost?
  "child": I'm not asleep. I was only practising.
  "child": Is it morning? It isn't morning. You tricked me.
  "child": Shh. If Mam wakes up we're both in trouble.
  "child": Can I have some water?
  "elder": Eh? Is that you, Harold? You're not Harold.
  "elder": It took me two hours to drop off. Two hours.
  "elder": Mind the pot. By your foot. The other foot.
  "elder": I wasn't asleep. At my age you just lie there.
  "noble": Who let you in? No, tell me in the morning. I'll be angry then.
  "noble": Turn round while I find my dressing gown.
  "noble": This had better be a fire or a wedding.
  "learned": Page ninety. I was on page ninety. What?
  "learned": I wasn't sleeping. I was resting the book on my face.
  "holy": Is it bells already? I didn't hear any bells.
  "holy": Bless you. Go to bed.
  "bard": My voice doesn't work before noon. Listen to it.
  "sailor": All hands? No? Then no.
  "sailor": It's too still in here. I'd finally got used to it.
  "rogue": I've got a knife under here somewhere. Give me a moment.
  "rogue": You're good. I didn't hear the door.
  "smith": I've been hitting iron since five. Be quick.
  "dvarrin": Next shift isn't till the horn. That wasn't the horn.
  "dvarrin": In my grandfather's hall you'd owe me a barrel for this.
  "murkin": Blub. What? Yes. Awake. Nearly.
  "murkin": You let the dry in. Shut the door.
  "sylvar": You walk like a cow in a dry wood. I heard you from the street.
  "sylvar": The moon isn't even over the big tree yet.
  "qasrethi": Wake a guest and you owe him tea. Wake a host and it's two.
  "qasrethi": By day it's too hot to sleep. By night it's you.
  "merrow": Come back when the tide does.

[script night_again]
script:
  "folk": Still here?
  "folk": Mm. Tomorrow. Tell me tomorrow.
  "folk": No.
  "folk": I had almost got it back. The dream.
  "folk": Close the door from the other side, would you?
  "folk": *snore*
  "child": Five more minutes.
  "child": I'm telling Mam.
  "elder": Harold, I said no.
  "elder": Zzz. What? Zzz.
  "noble": I know your face now.
  "learned": Look it up.
  "holy": The bell's at five. Come back at five.
  "murkin": Blub.
  "sailor": Throw them overboard.

[script night_shop]
script:
  "folk": We're shut. Is that money? We're open.
  "folk": Hm? Oh. A customer. At this hour.
  "folk": I only closed my eyes to add something up.
  "folk": Be quick. And don't wake my mother upstairs.
  "folk": Couldn't it wait until six? No. It never can.
  "folk": There was a sign on that door. I must have dreamed the sign.
  "elder": Speak up. No, speak down, people are asleep.
  "smith": The fire's out. What's on the wall you can have.
  "smith": You broke it, didn't you? They always break it at night.
  "dvarrin": Night price is the day price and a grumble. Hrm. There.
  "murkin": Shop is asleep. But one eye is open. What do you want?
  "qasrethi": Sit. No, don't sit. If you sit I must make tea.
  "sylvar": You could have knocked. I'd still have been asleep.
  "learned": Put the lamp down first. Not near the paper.
  "rogue": Best time for it. Nobody asks where it's from.
  "holy": You frightened me. I thought you were the prior.

[script night_up]
script:
  "folk": I couldn't sleep, so I came out here. Now I can't sleep standing up.
  "folk": Oh, good. Somebody else who's awake.
  "folk": I said I'd wait, so I'm waiting. My feet are cold.
  "folk": Keep your voice down. That's my neighbour's window.
  "folk": One more minute and I'd have gone in.
  "folk": There you are. I've been round this street six times.
  "child": Mam thinks I'm in bed. There's a pillow in my bed.
  "elder": You don't need much sleep at my age. You need a chair.
  "noble": I don't usually stand about in the street. People will think I'm lost.
  "learned": I meant to go to bed at nine. Then I had a thought.
  "holy": I should be at prayers. I'm late for them as well.
  "bard": I've played to that cat for an hour. He's still not sure.
  "sailor": I've got the middle watch in my bones. Up at midnight, every night.
  "rogue": You didn't see me. All right, you did.
  "dvarrin": No sleep before the work's done. That's a saying. I don't like it.
  "murkin": Good and damp tonight. Shame to waste it.
  "sylvar": It's quieter now. You can hear the owls argue.
  "qasrethi": This is when it's cool enough to think.

# ---------------------------------------------------------------- the street after ten

[bark late_folk]
who = folk rogue sailor
when = hour >= 22 or hour < 5
script:
  One more, he said. That was four ago.
  Which one's my door? They've all got doors.
  She'll have locked it. She said she'd lock it.
  Shh. No, you shh.
  It was a short way home this morning.
  I'm not drunk. The street's crooked.

[bark late_guard]
who = guard
when = hour >= 22 or hour < 5
script:
  Ten o'clock and all's... mostly well.
  That window was dark a minute ago. No. It's still dark.
  Somebody's snoring. I can hear it from here.
  Six more hours. Five and a bit.

[bark late_angler]
who = brf_angler isl_angler
when = hour >= 22 or hour < 5
script:
  They bite better when nobody's looking.
  That one was as long as my arm. You'd have seen it by day.
