# mod-worgoblin-high-elf
## F-163_flight-dismount

### Features
- Dismounting a flying mount in mid-air keeps your momentum, the way an airborne ground mount does. A stock client
  slows you to on-foot speed first, so you drop almost straight down
- Climbing or diving carries over too: climb at 45° and dismount, and you arc up and come back down like at the end of
  a jump. Space and X (ascend and descend) count as climbing and diving
- The fall plays the fall animation instead of the swim animation the stock client leaves playing
- Taking off again during that fall (an instant mount, or a druid's flight form) flies at the pitch you dismounted at,
  instead of level
- Client patch only: no server change, nothing goes through build-dbc.sh, and it works on any server

### How it works
When you dismount, the server lowers your flight speed and then takes away flying, in that order. The client
remembers your speed when the flight speed drops while you're flying. When flying is taken away within a second of
that, it works out your flying velocity at the remembered speed and starts the fall with it: the horizontal part as
the fall's forward speed, the vertical part as its starting climb or drop, which gravity then slows or adds to. A fall
never goes past the client's normal falling speed of 60 yards a second, which is far faster than any flying mount.

The full flight speed is kept, so a fast flying mount carries you farther than a ground mount would.

### Client patch
`patches/client/flight-dismount.patch` applies to the original wowdecomp (moostigre's);
[wowdecomp-256-bit](https://github.com/Medviten/wowdecomp-256-bit) already includes it. It changes
`WoW/Source/Object/Movement.cpp` only.
