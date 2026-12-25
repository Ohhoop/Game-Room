-- Game Room (c) 2026 Ohhoop. All rights reserved. See LICENSE.txt.
require"GameRoom/Core"
require"SpiffBoy/Core/Tunes"

GameRoom.Main=GameRoom.Main or{}

local a={}
GameRoom.Main.Music=a

a.THEME_ROOM="room"
a.THEME_CHESS="chess"
a.THEME_CHESS_CALM="chess_calm"
a.THEME_CHECKERS="checkers"
a.THEME_FOUR="four"
a.THEME_FLEET="fleet"
a.THEME_CONQUEST="conquest"
a.THEME_FUGITIVE="fugitive"
a.THEME_CROKINOLE="crokinole"
a.THEME_POKER="poker"
a.THEME_CRIBBAGE="cribbage"

a.MOVE="move"
a.PICK="pick"
a.PLACE="place"
a.CROWN="crown"
a.CAPTURE="capture"
a.CHECK="check"
a.STAR="star"
a.FIRE="fire"
a.ROTATE="rotate"
a.WARN="warn"
a.DRAW="draw"
a.TICK="tick"
a.OPEN="open"
a.LIFT="lift"
a.REFUSE="refuse"
a.BACK="back"
a.MISS="miss"
a.HITS={"hit_1","hit_2","hit_3"}
a.SUNK="sunk"
a.WIN="win"
a.LOSE="lose"
a.DICE="dice"
a.SEEN="seen"
a.STEP="step"
a.ENGINE="engine"
a.FLICK="flick"
a.CLACK="clack"
a.PEG="peg"
a.GUTTER="gutter"
a.CARD="card"
a.KNOCK="knock"
a.CHIPS="chips"

SpiffBoy.Tunes.register("Main",{
[a.THEME_ROOM]={
loop=true,
pulse1="t104 @2 v9 y1 q7 l8 o4 a4 >c f r4 e f | g2 r2 | <a4 >c f r4 g a | b-2. r4"
.." | a4 g f e4 d4 | c2 r2 | d4 e f g4 a g | f2 r2",
pulse2={echo="pulse1",delay=8,drop=5},
wave="t104 @5 v2 l4 o2 f a >c <a | c e g e | f a >c <a | b- >d f d<"
.." | f a >c <a | c e g e | g b- c e | f c f r",
noise="t104 l8 [r4 v4 y1 n34 r r4 v5 y2 n{58 70} r]8",
},
[a.THEME_CHESS_CALM]={
loop=true,
pulse1="t108 @1 v9 y2 q5"
.." o4 b-8 >d8 f8 d8 g4 f4 | o5 e-8 d8 c8 <b-8 >c4 r4 | o4 a8 >c8 f8 c8 e-4 d4 | o5 c8 <b-8 a8 g8 f4 r4 |"
.." o4 b-8 >d8 f8 d8 g4 b-4 | o5 a8 g8 f8 e-8 d4 r4 | o5 e-8 g8 f8 e-8 d8 f8 e-8 d8 | o5 c4 <f4 b-4 r4 |"
.." o5 d4 r8 d8 e-8 d8 c4 | o5 c4 r8 c8 d8 c8 <b-4 | o4 g8 b-8 >d8 g8 f8 d8 <b-8 g8 | o4 a8 >c8 e-8 g8 f4 r4 |"
.." o5 d4 r8 d8 e-8 f8 g4 | o5 f4 r8 e-8 d8 c8 <b-4 | o4 g8 >c8 e-8 d8 c8 <b-8 a8 g8 | o4 f4 a4 >c4 r4",
pulse2="t108 @2 v5 y3 q4"
.." o4 r8 {d f b-}8 r4 r8 {d f b-}8 r4 | o4 r8 {e- g >c<}8 r4 r8 {e- g >c<}8 r4 | o4 r8 {c f a}8 r4 r8 {c f a}8 r4 | o4 r8 {c f a}8 r4 r8 {c f a}8 r4 |"
.." o4 r8 {d f b-}8 r4 r8 {d f b-}8 r4 | o4 r8 {c f a}8 r4 r8 {c f a}8 r4 | o4 r8 {e- g b-}8 r4 r8 {e- g b-}8 r4 | o4 r8 {d f b-}8 r4 r8 {d f b-}8 r4 |"
.." o4 r8 {d g b-}8 r4 r8 {d g b-}8 r4 | o4 r8 {c f a}8 r4 r8 {c f a}8 r4 | o4 r8 {d g b-}8 r4 r8 {d g b-}8 r4 | o4 r8 {c f a}8 r4 r8 {c f a}8 r4 |"
.." o4 r8 {d g b-}8 r4 r8 {d g b-}8 r4 | o4 r8 {d f b-}8 r4 r8 {d f b-}8 r4 | o4 r8 {e- g >c<}8 r4 r8 {e- g >c<}8 r4 | o4 r8 {c f a}8 r4 r8 {c f a}8 r4",
wave="t108 @11 v2 q3"
.." o3 b-4 r4 f4 r4 | o3 c4 r4 g4 r4 | o3 f4 r4 c4 r4 | o3 f4 r4 c4 r4 |"
.." o3 b-4 r4 f4 r4 | o3 f4 r4 c4 r4 | o3 e-4 r4 b-4 r4 | o3 f4 r4 b-4 r4 |"
.." o3 g4 r4 d4 r4 | o3 f4 r4 c4 r4 | o3 g4 r4 d4 r4 | o3 f4 r4 c4 r4 |"
.." o3 g4 r4 d4 r4 | o3 b-4 r4 f4 r4 | o3 c4 r4 g4 r4 | o3 f4 r4 c4 r4",
noise="t108 l4"
.." r1 | r1 | r1 | r1 |"
.." r1 | r1 | r1 | r1 |"
.." r4 v3 y1 n{32} r4 n{32} | r4 v3 y1 n{32} r4 n{32} | r4 v3 y1 n{32} r4 n{32} | r4 v3 y1 n{32} r4 n{32} |"
.." r4 v3 y1 n{32} r4 n{32} | r4 v3 y1 n{32} r4 n{32} | r4 v3 y1 n{32} r4 n{32} | r4 v3 y1 n{32} r4 n{32}",
},
[a.THEME_CHESS]={
loop=true,
pulse1="t144 @2 v9 y2 q5"
.." o5 d4 f+8 e8 d8 c+8 | o4 b4 >d8 c+8 <b8 a8 | o4 g4 b8 a8 g8 f+8 | o4 e4 a4 r4 |"
.." o5 d4 f+8 e8 d8 c+8 | o4 b4 >e8 d8 c+8 <b8 | o4 a8 b8 >c+8 d8 e8 c+8 | o5 d4 <a4 r4 |"
.." o5 f+8 g8 a4 f+4 | o5 e8 f+8 g4 e4 | o5 d8 e8 f+4 d4 | o5 c+8 d8 e4 <a4 |"
.." o4 b8 >c+8 d4 <b4 | o4 a8 b8 >c+4 <a4 | o4 g8 a8 b8 >c+8 d8 e8 | o5 c+4 <a4 r4 |"
.." o5 d8 r8 f+8 r8 a8 r8 | o5 g8 f+8 e8 d8 c+8 <b8 | o4 a8 r8 >d8 r8 f+8 r8 | o5 e8 d8 c+8 <b8 a8 g8 |"
.." o4 f+8 g8 a8 b8 >c+8 d8 | o5 e4 c+4 <a4 | o5 d4 f+4 e8 c+8 | o5 d4 r2",
pulse2="t144 @1 v5 y3 q3"
.." o4 r4 {d f+ a}4 {d f+ a}4 | o4 r4 {d f+ b}4 {d f+ b}4 | o4 r4 {d g b}4 {d g b}4 | o4 r4 {c+ e a}4 {c+ e a}4 |"
.." o4 r4 {d f+ a}4 {d f+ a}4 | o4 r4 {e g b}4 {e g b}4 | o4 r4 {c+ e a}4 {c+ e a}4 | o4 r4 {d f+ a}4 r4 |"
.." o4 r4 {d f+ a}4 {d f+ a}4 | o4 r4 {c+ e a}4 {c+ e a}4 | o4 r4 {d f+ b}4 {d f+ b}4 | o4 r4 {c+ e a}4 {c+ e a}4 |"
.." o4 r4 {d g b}4 {d g b}4 | o4 r4 {c+ f+ a}4 {c+ f+ a}4 | o4 r4 {d g b}4 {d g b}4 | o4 r4 {c+ e a}4 r4 |"
.." o4 r4 {d f+ a}4 {d f+ a}4 | o4 r4 {d g b}4 {d g b}4 | o4 r4 {d f+ a}4 {d f+ a}4 | o4 r4 {c+ e a}4 {c+ e a}4 |"
.." o4 r4 {d f+ a}4 {d f+ a}4 | o4 r4 {c+ e a}4 {c+ e a}4 | o4 r4 {c+ e a}4 {c+ e a}4 | o4 r4 {d f+ a}4 r4",
wave="t144 @11 v2 q3"
.." o3 d4 r2 | o3 b4 r2 | o3 g4 r2 | o3 a4 r2 |"
.." o3 d4 r2 | o3 e4 r2 | o3 a4 r2 | o3 d4 r2 |"
.." o3 d4 r2 | o3 a4 r2 | o3 b4 r2 | o3 a4 r2 |"
.." o3 g4 r2 | o3 f+4 r2 | o3 g4 r2 | o3 a4 r2 |"
.." o3 d4 r2 | o3 g4 r2 | o3 d4 r2 | o3 a4 r2 |"
.." o3 d4 r2 | o3 a4 r2 | o3 a4 r2 | o3 d4 r2",
noise="t144 l4"
.." r2. | r2. | r2. | r2. |"
.." r2. | r2. | r2. | r2. |"
.." r4 v3 y1 n{32} n{32} | r4 v3 y1 n{32} n{32} | r4 v3 y1 n{32} n{32} | r4 v3 y1 n{32} n{32} |"
.." r4 v3 y1 n{32} n{32} | r4 v3 y1 n{32} n{32} | r4 v3 y1 n{32} n{32} | r4 v3 y1 n{32} n{32} |"
.." r2. | r2. | r2. | r2. |"
.." r2. | r2. | r2. | r2.",
},
[a.THEME_CHECKERS]={
loop=true,
pulse1="t132 @2 v9 y2 q6 l8 o5 d g b a g e | d4. r4. | c e g f+ e d | e4. r4."
.." | d g b >d <b g | a g f+ e4. | d e f+ a g f+ | g4. r4.",
pulse2="t132 @1 v5 y3 q4 l8 o4 r b r r b r | r b r r b r | r e r r e r | r g r r g r"
.." | r b r r b r | r a r r a r | r a r r a r | r b r r b r",
wave="t132 @0 v2 l4. o2 g d | g r | c g | e r | g d | d a | d f+ | g r",
noise="t132 l8 [v5 y1 n{50 98} r r v3 y1 n36 r r]8",
},
[a.THEME_FOUR]={
loop=true,
pulse1="t144 @3 v9 y2 q4 l8 o5 c c e g r g e r | f f a >c r4 <a r | g g f e d e f d | e4 c4 r2"
.." | c c e g r g e r | f f a >c r4 <a r | g f e d c d e d | c4 r4 c4 r4",
pulse2="t144 @2 v5 y2 q3 l8 o4 r4 e r r4 e r | r4 f r r4 f r | r4 d r r4 d r | r4 e r r4 e r"
.." | r4 e r r4 e r | r4 f r r4 f r | r4 d r r4 d r | r4 e r r4 e r",
wave="t144 @5 v2 l4 o2 c g c g | f >c< f >c< | g d g d | c g c r"
.." | c g c g | f >c< f >c< | g d g d | c g c r",
noise="t144 l8 [v7 y1 n{44 116} r v3 y1 n38 r v6 y2 n{62 78} r v3 y1 n38 r]8",
},
[a.THEME_FLEET]={
loop=true,
pulse1="t186 @2 v11 y1 q6"
.." r1. | r1. | L o4 e4. b4. a8 g8 f+8 e4. | o4 g4. f+4 e8 d+4. r4. |"
.." o4 e4. b4. >d8 c8 <b8 a4. | o4 b4. b8 a8 g8 f+4. r4. | o4 g4. >d4. c8 <b8 a8 g4. | o4 a4. >e4. d8 c8 <b8 a4. |"
.." o4 b4 b8 b8 a8 g8 f+4 f+8 g8 a8 f+8 | o4 e4. e8 e8 e8 e4. r4. | o5 e4. d4 c8 <b4. g4. | o4 a4. b4 >c8 <b4. r4. |"
.." o5 e4. d4 c8 <b4. >d4. | o5 c4. <b4 a8 f+4. b4. | o5 e4. e8 d8 c8 d4. d8 c8 <b8 | o5 c4. c8 <b8 a8 b4. b8 a8 g8 |"
.." o4 a8 a8 a8 g8 g8 g8 f+8 f+8 f+8 f+8 g8 a8 | o4 b4. b8 b8 b8 b4. r4. | o3 e8 e8 e8 g8 e8 e8 b-8 e8 e8 a8 g8 f+8 | o3 e8 e8 e8 g8 e8 e8 b8 e8 e8 b-8 a8 g8 |"
.." o3 g8 g8 g8 b-8 g8 g8 >d8 <g8 g8 >c+8 c8 <b-8 | o3 f+8 f+8 f+8 a8 f+8 f+8 >c8 <f+8 f+8 b8 a8 f+8 | o4 e8 e8 e8 g8 e8 e8 b-8 e8 e8 a8 g8 f+8 | o4 e8 e8 e8 g8 e8 e8 b8 e8 e8 b-8 a8 g8 |"
.." o4 g8 g8 g8 b-8 g8 g8 >d8 <g8 g8 >c+8 c8 <b-8 | o4 b8 b8 b8 r4. b8 b8 b8 r4.",
pulse2="t186 @1 v6 y2 q4"
.." r1. | r1. | L o4 r8 {e g b}8 {e g b}8 r8 {e g b}8 {e g b}8 r8 {e g b}8 {e g b}8 r8 {e g b}8 {e g b}8 | o4 r8 {e g b}8 {e g b}8 r8 {e g b}8 {e g b}8 r8 {d+ f+ b}8 {d+ f+ b}8 r8 {d+ f+ b}8 {d+ f+ b}8 |"
.." o4 r8 {e g b}8 {e g b}8 r8 {e g b}8 {e g b}8 r8 {e a >c<}8 {e a >c<}8 r8 {e a >c<}8 {e a >c<}8 | o4 r8 {d+ f+ b}8 {d+ f+ b}8 r8 {d+ f+ b}8 {d+ f+ b}8 r8 {d+ f+ b}8 {d+ f+ b}8 r8 {d+ f+ b}8 {d+ f+ b}8 | o4 r8 {d g b}8 {d g b}8 r8 {d g b}8 {d g b}8 r8 {d g b}8 {d g b}8 r8 {d g b}8 {d g b}8 | o4 r8 {e a >c<}8 {e a >c<}8 r8 {e a >c<}8 {e a >c<}8 r8 {e a >c<}8 {e a >c<}8 r8 {e a >c<}8 {e a >c<}8 |"
.." o4 r8 {d+ f+ b}8 {d+ f+ b}8 r8 {d+ f+ b}8 {d+ f+ b}8 r8 {d+ f+ b}8 {d+ f+ b}8 r8 {d+ f+ b}8 {d+ f+ b}8 | o4 r8 {e g b}8 {e g b}8 r8 {e g b}8 {e g b}8 r8 {e g b}8 {e g b}8 r8 {e g b}8 {e g b}8 | o4 r8 {e g >c<}8 {e g >c<}8 r8 {e g >c<}8 {e g >c<}8 r8 {d g b}8 {d g b}8 r8 {d g b}8 {d g b}8 | o4 r8 {e a >c<}8 {e a >c<}8 r8 {e a >c<}8 {e a >c<}8 r8 {e g b}8 {e g b}8 r8 {e g b}8 {e g b}8 |"
.." o4 r8 {e g >c<}8 {e g >c<}8 r8 {e g >c<}8 {e g >c<}8 r8 {d g b}8 {d g b}8 r8 {d g b}8 {d g b}8 | o4 r8 {e a >c<}8 {e a >c<}8 r8 {e a >c<}8 {e a >c<}8 r8 {d+ f+ b}8 {d+ f+ b}8 r8 {d+ f+ b}8 {d+ f+ b}8 | o4 r8 {e g >c<}8 {e g >c<}8 r8 {e g >c<}8 {e g >c<}8 r8 {d f+ a}8 {d f+ a}8 r8 {d f+ a}8 {d f+ a}8 | o4 r8 {e a >c<}8 {e a >c<}8 r8 {e a >c<}8 {e a >c<}8 r8 {e g b}8 {e g b}8 r8 {e g b}8 {e g b}8 |"
.." o4 r8 {e a >c<}8 {e a >c<}8 r8 {e g b}8 {e g b}8 r8 {d+ f+ b}8 {d+ f+ b}8 r8 {d+ f+ b}8 {d+ f+ b}8 | o4 r8 {d+ f+ b}8 {d+ f+ b}8 r8 {d+ f+ b}8 {d+ f+ b}8 r8 {d+ f+ b}8 {d+ f+ b}8 r8 {d+ f+ b}8 {d+ f+ b}8 | r2. o5 b8 r8 b8 r4. | r2. o5 b8 r8 b8 r4. |"
.." r2. o5 a+8 r8 a+8 r4. | r2. o5 a8 r8 a8 r4. | o4 b4. r4. o5 b8 r8 b8 r4. | o4 b4. r4. o5 b8 r8 b8 r4. |"
.." o4 b-4. r4. o5 d8 r8 d8 r4. | o4 f+8 f+8 f+8 r4. f+8 f+8 f+8 r4.",
wave="t186 @12 v2 q5"
.." o2 e8 r8 e8 e8 r8 e8 e8 r8 e8 e8 r8 e8 | o2 e8 r8 e8 e8 r8 e8 e8 r8 e8 e8 r8 e8 | L o2 e8 r8 e8 e8 r8 e8 e8 r8 e8 e8 r8 e8 | o2 e8 r8 e8 e8 r8 e8 b8 r8 b8 b8 r8 b8 |"
.." o2 e8 r8 e8 e8 r8 e8 a8 r8 a8 a8 r8 a8 | o2 b8 r8 b8 b8 r8 b8 b8 r8 b8 b8 r8 b8 | o2 g8 r8 g8 g8 r8 g8 g8 r8 g8 g8 r8 g8 | o2 a8 r8 a8 a8 r8 a8 a8 r8 a8 a8 r8 a8 |"
.." o2 b8 r8 b8 b8 r8 b8 b8 r8 b8 b8 r8 b8 | o2 e8 r8 e8 e8 e8 e8 e8 r8 r8 r4. | o2 c8 r8 c8 c8 r8 c8 g8 r8 g8 g8 r8 g8 | o2 a8 r8 a8 a8 r8 a8 e8 r8 e8 e8 r8 e8 |"
.." o2 c8 r8 c8 c8 r8 c8 g8 r8 g8 g8 r8 g8 | o2 a8 r8 a8 a8 r8 a8 b8 r8 b8 b8 r8 b8 | o2 c8 r8 c8 c8 r8 c8 d8 r8 d8 d8 r8 d8 | o2 a8 r8 a8 a8 r8 a8 e8 r8 e8 e8 r8 e8 |"
.." o2 a8 r8 a8 a8 r8 a8 b8 r8 b8 b8 r8 b8 | o2 b8 r8 b8 b8 b8 b8 b8 r8 r8 r4. | o2 e8 r8 e8 e8 r8 e8 e8 r8 e8 e8 r8 e8 | o2 e8 r8 e8 e8 r8 e8 e8 r8 e8 e8 r8 e8 |"
.." o2 g8 r8 g8 g8 r8 g8 g8 r8 g8 g8 r8 g8 | o2 f+8 r8 f+8 f+8 r8 f+8 f+8 r8 f+8 f+8 r8 f+8 | o2 e8 r8 e8 e8 r8 e8 e8 r8 e8 e8 r8 e8 | o2 e8 r8 e8 e8 r8 e8 e8 r8 e8 e8 r8 e8 |"
.." o2 g8 r8 g8 g8 r8 g8 g8 r8 g8 g8 r8 g8 | o2 b8 b8 b8 r4. b8 b8 b8 r4.",
noise="t186 l8"
.." v12 y1 n{52 84 115} r r v12 y1 n{52 84 115} r r v12 y1 n{52 84 115} r r v12 y1 n{52 84 115} v11 y2 n{64 82 84} v11 y2 n{64 82 84} | v11 y2 n{64 82 84} v5 y1 n{82} v5 y1 n{82} v11 y2 n{64 82 84} v5 y1 n{82} v5 y1 n{82} v11 y2 n{64 82 84} v11 y2 n{64 82 84} v11 y2 n{64 82 84} v11 y2 n{64 82 84} r r | L v12 y1 n{52 84 115} r v5 y1 n{82} v11 y2 n{64 82 84} r v5 y1 n{82} v12 y1 n{52 84 115} r v12 y1 n{52 84 115} v11 y2 n{64 82 84} r v5 y1 n{82} | v12 y1 n{52 84 115} r v5 y1 n{82} v11 y2 n{64 82 84} r v5 y1 n{82} v12 y1 n{52 84 115} r v12 y1 n{52 84 115} v11 y2 n{64 82 84} r v5 y1 n{82} |"
.." v12 y1 n{52 84 115} r v5 y1 n{82} v11 y2 n{64 82 84} r v5 y1 n{82} v12 y1 n{52 84 115} r v12 y1 n{52 84 115} v11 y2 n{64 82 84} r v5 y1 n{82} | v12 y1 n{52 84 115} r v5 y1 n{82} v11 y2 n{64 82 84} r v5 y1 n{82} v12 y1 n{52 84 115} r v12 y1 n{52 84 115} v11 y2 n{64 82 84} r v5 y1 n{82} | v12 y1 n{52 84 115} r v5 y1 n{82} v11 y2 n{64 82 84} r v5 y1 n{82} v12 y1 n{52 84 115} r v12 y1 n{52 84 115} v11 y2 n{64 82 84} r v5 y1 n{82} | v12 y1 n{52 84 115} r v5 y1 n{82} v11 y2 n{64 82 84} r v5 y1 n{82} v12 y1 n{52 84 115} r v12 y1 n{52 84 115} v11 y2 n{64 82 84} r v5 y1 n{82} |"
.." v12 y1 n{52 84 115} r v5 y1 n{82} v11 y2 n{64 82 84} r v5 y1 n{82} v12 y1 n{52 84 115} r v12 y1 n{52 84 115} v11 y2 n{64 82 84} r v5 y1 n{82} | v11 y2 n{64 82 84} v5 y1 n{82} v5 y1 n{82} v11 y2 n{64 82 84} v5 y1 n{82} v5 y1 n{82} v11 y2 n{64 82 84} v11 y2 n{64 82 84} v11 y2 n{64 82 84} v11 y2 n{64 82 84} r r | v12 y1 n{52 84 115} r v5 y1 n{82} v11 y2 n{64 82 84} r v5 y1 n{82} v12 y1 n{52 84 115} r v12 y1 n{52 84 115} v11 y2 n{64 82 84} r v5 y1 n{82} | v12 y1 n{52 84 115} r v5 y1 n{82} v11 y2 n{64 82 84} r v5 y1 n{82} v12 y1 n{52 84 115} r v12 y1 n{52 84 115} v11 y2 n{64 82 84} r v5 y1 n{82} |"
.." v12 y1 n{52 84 115} r v5 y1 n{82} v11 y2 n{64 82 84} r v5 y1 n{82} v12 y1 n{52 84 115} r v12 y1 n{52 84 115} v11 y2 n{64 82 84} r v5 y1 n{82} | v12 y1 n{52 84 115} r v5 y1 n{82} v11 y2 n{64 82 84} r v5 y1 n{82} v12 y1 n{52 84 115} r v12 y1 n{52 84 115} v11 y2 n{64 82 84} r v5 y1 n{82} | v12 y1 n{52 84 115} r v5 y1 n{82} v11 y2 n{64 82 84} r v5 y1 n{82} v12 y1 n{52 84 115} r v12 y1 n{52 84 115} v11 y2 n{64 82 84} r v5 y1 n{82} | v12 y1 n{52 84 115} r v5 y1 n{82} v11 y2 n{64 82 84} r v5 y1 n{82} v12 y1 n{52 84 115} r v12 y1 n{52 84 115} v11 y2 n{64 82 84} r v5 y1 n{82} |"
.." v12 y1 n{52 84 115} r v5 y1 n{82} v11 y2 n{64 82 84} r v5 y1 n{82} v12 y1 n{52 84 115} r v12 y1 n{52 84 115} v11 y2 n{64 82 84} r v5 y1 n{82} | v11 y2 n{64 82 84} v5 y1 n{82} v5 y1 n{82} v11 y2 n{64 82 84} v5 y1 n{82} v5 y1 n{82} v11 y2 n{64 82 84} v11 y2 n{64 82 84} v11 y2 n{64 82 84} v11 y2 n{64 82 84} r r | v12 y1 n{52 84 115} r v12 y1 n{52 84 115} v11 y2 n{64 82 84} r v12 y1 n{52 84 115} v12 y1 n{52 84 115} r v12 y1 n{52 84 115} v11 y2 n{64 82 84} v11 y2 n{64 82 84} v11 y2 n{64 82 84} | v12 y1 n{52 84 115} r v12 y1 n{52 84 115} v11 y2 n{64 82 84} r v12 y1 n{52 84 115} v12 y1 n{52 84 115} r v12 y1 n{52 84 115} v11 y2 n{64 82 84} v11 y2 n{64 82 84} v11 y2 n{64 82 84} |"
.." v12 y1 n{52 84 115} r v12 y1 n{52 84 115} v11 y2 n{64 82 84} r v12 y1 n{52 84 115} v12 y1 n{52 84 115} r v12 y1 n{52 84 115} v11 y2 n{64 82 84} v11 y2 n{64 82 84} v11 y2 n{64 82 84} | v12 y1 n{52 84 115} r v12 y1 n{52 84 115} v11 y2 n{64 82 84} r v12 y1 n{52 84 115} v12 y1 n{52 84 115} r v12 y1 n{52 84 115} v11 y2 n{64 82 84} v11 y2 n{64 82 84} v11 y2 n{64 82 84} | v12 y1 n{52 84 115} r v12 y1 n{52 84 115} v11 y2 n{64 82 84} r v12 y1 n{52 84 115} v12 y1 n{52 84 115} r v12 y1 n{52 84 115} v11 y2 n{64 82 84} v11 y2 n{64 82 84} v11 y2 n{64 82 84} | v12 y1 n{52 84 115} r v12 y1 n{52 84 115} v11 y2 n{64 82 84} r v12 y1 n{52 84 115} v12 y1 n{52 84 115} r v12 y1 n{52 84 115} v11 y2 n{64 82 84} v11 y2 n{64 82 84} v11 y2 n{64 82 84} |"
.." v12 y1 n{52 84 115} r v12 y1 n{52 84 115} v11 y2 n{64 82 84} r v12 y1 n{52 84 115} v12 y1 n{52 84 115} r v12 y1 n{52 84 115} v11 y2 n{64 82 84} v11 y2 n{64 82 84} v11 y2 n{64 82 84} | v11 y2 n{64 82 84} v11 y2 n{64 82 84} v11 y2 n{64 82 84} r r r v11 y2 n{64 82 84} v11 y2 n{64 82 84} v11 y2 n{64 82 84} r r r",
},
[a.THEME_CONQUEST]={
loop=true,
pulse1="t116 @2 v11 y1 q6"
.." r1 | r1 | L o4 d8. d16 d4 a4 f4 | o4 c+8. e16 a4 g4 e4 |"
.." o4 f8. f16 f4 >c4 <a4 | o4 b-8. a16 g8 f8 e4 r4 | o4 d8. d16 d4 a4 >d4 | o5 c8. <b-16 a4 g4 f4 |"
.." o4 g8. a16 b-4 e4 a4 | o4 d4 d8 d8 d4 r4 | o5 f4. e8 d4 c4 | o5 d4 <b-4 a4 f4 |"
.." o5 e4. d8 c4 <b-4 | o4 a8. a16 a4 >c4 <a4 | o5 f4. e8 d4 f4 | o5 g8. f16 e4 d4 c+4 |"
.." o5 d8. <a16 a8 a8 b-8. g16 g8 g8 | o4 a4 a8 a8 a4 r4 | o3 d8 d16 d16 d8 f8 d8 d16 d16 a8 g+8 | o3 d8 d16 d16 d8 f8 g8 f8 e8 c+8 |"
.." o3 d8 d16 d16 d8 f8 d8 d16 d16 a8 g+8 | o3 a8 a16 a16 a8 g8 f8 e8 d8 c+8 | o4 d8 d16 d16 d8 f8 d8 d16 d16 a8 g+8 | o4 g8 g16 g16 g8 b-8 g8 g16 g16 >d8 c8 |"
.." o4 a8 a16 a16 a8 >c+8 <a8 a16 a16 >e8 c+8 | o4 a8 a8 a16 a16 a16 a16 a4 r4",
pulse2="t116 @1 v7 y2 q4"
.." r1 | r1 | L o4 r8 {d f a}8 r8 {d f a}8 r8 {d f a}8 r8 {d f a}8 | o4 r8 {c+ e a}8 r8 {c+ e a}8 r8 {c+ e a}8 r8 {c+ e a}8 |"
.." o4 r8 {c f a}8 r8 {c f a}8 r8 {c f a}8 r8 {c f a}8 | o4 r8 {d g b-}8 r8 {d g b-}8 r8 {c+ e a}8 r8 {c+ e a}8 | o4 r8 {d f a}8 r8 {d f a}8 r8 {d f a}8 r8 {d f a}8 | o4 r8 {c f a}8 r8 {c f a}8 r8 {c f a}8 r8 {c f a}8 |"
.." o4 r8 {d g b-}8 r8 {d g b-}8 r8 {c+ e a}8 r8 {c+ e a}8 | o4 r8 {d f a}8 r8 {d f a}8 r8 {d f a}8 r8 {d f a}8 | o4 r8 {d f a}8 r8 {d f a}8 r8 {d f a}8 r8 {d f a}8 | o4 r8 {d f b-}8 r8 {d f b-}8 r8 {d f b-}8 r8 {d f b-}8 |"
.." o4 r8 {e g >c<}8 r8 {e g >c<}8 r8 {e g >c<}8 r8 {e g >c<}8 | o4 r8 {c f a}8 r8 {c f a}8 r8 {c f a}8 r8 {c f a}8 | o4 r8 {d f b-}8 r8 {d f b-}8 r8 {d f b-}8 r8 {d f b-}8 | o4 r8 {c+ e a}8 r8 {c+ e a}8 r8 {c+ e a}8 r8 {c+ e a}8 |"
.." o4 r8 {d f a}8 r8 {d f a}8 r8 {d g b-}8 r8 {d g b-}8 | o4 r8 {c+ e a}8 r8 {c+ e a}8 r8 {c+ e a}8 r8 {c+ e a}8 | r2 o4 a8. a16 a4 | r2 o4 b-8. b-16 a4 |"
.." r2 o5 d8. d16 d4 | r2 o5 c+8. c+16 c+4 | o4 a8. a16 a4 r2 | o4 b-8. b-16 b-4 r2 |"
.." o5 c+8. c+16 c+4 r2 | o5 e8 e8 e16 e16 e16 e16 e4 r4",
wave="t116 @12 v2 q5"
.." o2 d8 r8 d8 r8 d8 d8 d8 r8 | o2 d8 r8 d8 r8 d8 d8 d8 r8 | L o2 d8 r8 a8 r8 d8 r8 a8 r8 | o2 a8 r8 e8 r8 a8 r8 e8 r8 |"
.." o2 f8 r8 c8 r8 f8 r8 c8 r8 | o2 g8 r8 g8 r8 a8 r8 a8 r8 | o2 d8 r8 a8 r8 d8 r8 a8 r8 | o2 f8 r8 c8 r8 f8 r8 c8 r8 |"
.." o2 g8 r8 g8 r8 a8 r8 a8 r8 | o2 d8 r8 d8 d8 d8 r8 r4 | o2 d8 r8 a8 r8 d8 r8 a8 r8 | o2 b-8 r8 f8 r8 b-8 r8 f8 r8 |"
.." o2 c8 r8 g8 r8 c8 r8 g8 r8 | o2 f8 r8 c8 r8 f8 r8 c8 r8 | o2 b-8 r8 f8 r8 b-8 r8 f8 r8 | o2 a8 r8 e8 r8 a8 r8 e8 r8 |"
.." o2 d8 r8 d8 r8 g8 r8 g8 r8 | o2 a8 r8 a8 a8 a8 r8 r4 | o2 d8 d8 r8 d8 d8 d8 r8 d8 | o2 d8 d8 r8 d8 d8 d8 r8 d8 |"
.." o2 d8 d8 r8 d8 d8 d8 r8 d8 | o2 a8 a8 r8 a8 a8 a8 r8 a8 | o2 d8 d8 r8 d8 d8 d8 r8 d8 | o2 g8 g8 r8 g8 g8 g8 r8 g8 |"
.." o2 a8 a8 r8 a8 a8 a8 r8 a8 | o2 a8 a8 a8 a8 a8 r8 r4",
noise="t116 l16"
.." v10 y2 n{64 66 82} r v5 y1 n{66 82} v5 y1 n{66 82} v10 y2 n{64 66 82} r v5 y1 n{66 82} v5 y1 n{66 82} v10 y2 n{64 66 82} r v5 y1 n{66 82} v5 y1 n{66 82} v10 y2 n{64 66 82} v10 y2 n{64 66 82} v10 y2 n{64 66 82} v10 y2 n{64 66 82} | v10 y2 n{64 66 82} v5 y1 n{66 82} v5 y1 n{66 82} v10 y2 n{64 66 82} v5 y1 n{66 82} v5 y1 n{66 82} v10 y2 n{64 66 82} v5 y1 n{66 82} v10 y2 n{64 66 82} v10 y2 n{64 66 82} v10 y2 n{64 66 82} v10 y2 n{64 66 82} v10 y2 n{64 66 82} r r r | L v12 y1 n{50 82 115} r v5 y1 n{66 82} v5 y1 n{66 82} v10 y2 n{64 66 82} r v5 y1 n{66 82} v5 y1 n{66 82} v12 y1 n{50 82 115} r v5 y1 n{66 82} v5 y1 n{66 82} v10 y2 n{64 66 82} v5 y1 n{66 82} v5 y1 n{66 82} v5 y1 n{66 82} | v12 y1 n{50 82 115} r v5 y1 n{66 82} v5 y1 n{66 82} v10 y2 n{64 66 82} r v5 y1 n{66 82} v5 y1 n{66 82} v12 y1 n{50 82 115} r v5 y1 n{66 82} v5 y1 n{66 82} v10 y2 n{64 66 82} v5 y1 n{66 82} v5 y1 n{66 82} v5 y1 n{66 82} |"
.." v12 y1 n{50 82 115} r v5 y1 n{66 82} v5 y1 n{66 82} v10 y2 n{64 66 82} r v5 y1 n{66 82} v5 y1 n{66 82} v12 y1 n{50 82 115} r v5 y1 n{66 82} v5 y1 n{66 82} v10 y2 n{64 66 82} v5 y1 n{66 82} v5 y1 n{66 82} v5 y1 n{66 82} | v12 y1 n{50 82 115} r v5 y1 n{66 82} v5 y1 n{66 82} v10 y2 n{64 66 82} r v5 y1 n{66 82} v5 y1 n{66 82} v12 y1 n{50 82 115} r v5 y1 n{66 82} v5 y1 n{66 82} v10 y2 n{64 66 82} v5 y1 n{66 82} v5 y1 n{66 82} v5 y1 n{66 82} | v12 y1 n{50 82 115} r v5 y1 n{66 82} v5 y1 n{66 82} v10 y2 n{64 66 82} r v5 y1 n{66 82} v5 y1 n{66 82} v12 y1 n{50 82 115} r v5 y1 n{66 82} v5 y1 n{66 82} v10 y2 n{64 66 82} v5 y1 n{66 82} v5 y1 n{66 82} v5 y1 n{66 82} | v12 y1 n{50 82 115} r v5 y1 n{66 82} v5 y1 n{66 82} v10 y2 n{64 66 82} r v5 y1 n{66 82} v5 y1 n{66 82} v12 y1 n{50 82 115} r v5 y1 n{66 82} v5 y1 n{66 82} v10 y2 n{64 66 82} v5 y1 n{66 82} v5 y1 n{66 82} v5 y1 n{66 82} |"
.." v12 y1 n{50 82 115} r v5 y1 n{66 82} v5 y1 n{66 82} v10 y2 n{64 66 82} r v5 y1 n{66 82} v5 y1 n{66 82} v12 y1 n{50 82 115} r v5 y1 n{66 82} v5 y1 n{66 82} v10 y2 n{64 66 82} v5 y1 n{66 82} v5 y1 n{66 82} v5 y1 n{66 82} | v10 y2 n{64 66 82} v5 y1 n{66 82} v5 y1 n{66 82} v10 y2 n{64 66 82} v5 y1 n{66 82} v5 y1 n{66 82} v10 y2 n{64 66 82} v5 y1 n{66 82} v10 y2 n{64 66 82} v10 y2 n{64 66 82} v10 y2 n{64 66 82} v10 y2 n{64 66 82} v10 y2 n{64 66 82} r r r | v12 y1 n{50 82 115} r v5 y1 n{66 82} v5 y1 n{66 82} v10 y2 n{64 66 82} r v5 y1 n{66 82} v5 y1 n{66 82} v12 y1 n{50 82 115} r v5 y1 n{66 82} v5 y1 n{66 82} v10 y2 n{64 66 82} v5 y1 n{66 82} v5 y1 n{66 82} v5 y1 n{66 82} | v12 y1 n{50 82 115} r v5 y1 n{66 82} v5 y1 n{66 82} v10 y2 n{64 66 82} r v5 y1 n{66 82} v5 y1 n{66 82} v12 y1 n{50 82 115} r v5 y1 n{66 82} v5 y1 n{66 82} v10 y2 n{64 66 82} v5 y1 n{66 82} v5 y1 n{66 82} v5 y1 n{66 82} |"
.." v12 y1 n{50 82 115} r v5 y1 n{66 82} v5 y1 n{66 82} v10 y2 n{64 66 82} r v5 y1 n{66 82} v5 y1 n{66 82} v12 y1 n{50 82 115} r v5 y1 n{66 82} v5 y1 n{66 82} v10 y2 n{64 66 82} v5 y1 n{66 82} v5 y1 n{66 82} v5 y1 n{66 82} | v12 y1 n{50 82 115} r v5 y1 n{66 82} v5 y1 n{66 82} v10 y2 n{64 66 82} r v5 y1 n{66 82} v5 y1 n{66 82} v12 y1 n{50 82 115} r v5 y1 n{66 82} v5 y1 n{66 82} v10 y2 n{64 66 82} v5 y1 n{66 82} v5 y1 n{66 82} v5 y1 n{66 82} | v12 y1 n{50 82 115} r v5 y1 n{66 82} v5 y1 n{66 82} v10 y2 n{64 66 82} r v5 y1 n{66 82} v5 y1 n{66 82} v12 y1 n{50 82 115} r v5 y1 n{66 82} v5 y1 n{66 82} v10 y2 n{64 66 82} v5 y1 n{66 82} v5 y1 n{66 82} v5 y1 n{66 82} | v12 y1 n{50 82 115} r v5 y1 n{66 82} v5 y1 n{66 82} v10 y2 n{64 66 82} r v5 y1 n{66 82} v5 y1 n{66 82} v12 y1 n{50 82 115} r v5 y1 n{66 82} v5 y1 n{66 82} v10 y2 n{64 66 82} v5 y1 n{66 82} v5 y1 n{66 82} v5 y1 n{66 82} |"
.." v12 y1 n{50 82 115} r v5 y1 n{66 82} v5 y1 n{66 82} v10 y2 n{64 66 82} r v5 y1 n{66 82} v5 y1 n{66 82} v12 y1 n{50 82 115} r v5 y1 n{66 82} v5 y1 n{66 82} v10 y2 n{64 66 82} v5 y1 n{66 82} v5 y1 n{66 82} v5 y1 n{66 82} | v10 y2 n{64 66 82} v5 y1 n{66 82} v5 y1 n{66 82} v10 y2 n{64 66 82} v5 y1 n{66 82} v5 y1 n{66 82} v10 y2 n{64 66 82} v5 y1 n{66 82} v10 y2 n{64 66 82} v10 y2 n{64 66 82} v10 y2 n{64 66 82} v10 y2 n{64 66 82} v10 y2 n{64 66 82} r r r | v12 y1 n{50 82 115} r v5 y1 n{66 82} v10 y2 n{64 66 82} v12 y1 n{50 82 115} r v12 y1 n{50 82 115} v5 y1 n{66 82} v12 y1 n{50 82 115} r v5 y1 n{66 82} v10 y2 n{64 66 82} v12 y1 n{50 82 115} r v10 y2 n{64 66 82} v10 y2 n{64 66 82} | v12 y1 n{50 82 115} r v5 y1 n{66 82} v10 y2 n{64 66 82} v12 y1 n{50 82 115} r v12 y1 n{50 82 115} v5 y1 n{66 82} v12 y1 n{50 82 115} r v5 y1 n{66 82} v10 y2 n{64 66 82} v12 y1 n{50 82 115} r v10 y2 n{64 66 82} v10 y2 n{64 66 82} |"
.." v12 y1 n{50 82 115} r v5 y1 n{66 82} v10 y2 n{64 66 82} v12 y1 n{50 82 115} r v12 y1 n{50 82 115} v5 y1 n{66 82} v12 y1 n{50 82 115} r v5 y1 n{66 82} v10 y2 n{64 66 82} v12 y1 n{50 82 115} r v10 y2 n{64 66 82} v10 y2 n{64 66 82} | v12 y1 n{50 82 115} r v5 y1 n{66 82} v10 y2 n{64 66 82} v12 y1 n{50 82 115} r v12 y1 n{50 82 115} v5 y1 n{66 82} v12 y1 n{50 82 115} r v5 y1 n{66 82} v10 y2 n{64 66 82} v12 y1 n{50 82 115} r v10 y2 n{64 66 82} v10 y2 n{64 66 82} | v12 y1 n{50 82 115} r v5 y1 n{66 82} v10 y2 n{64 66 82} v12 y1 n{50 82 115} r v12 y1 n{50 82 115} v5 y1 n{66 82} v12 y1 n{50 82 115} r v5 y1 n{66 82} v10 y2 n{64 66 82} v12 y1 n{50 82 115} r v10 y2 n{64 66 82} v10 y2 n{64 66 82} | v12 y1 n{50 82 115} r v5 y1 n{66 82} v10 y2 n{64 66 82} v12 y1 n{50 82 115} r v12 y1 n{50 82 115} v5 y1 n{66 82} v12 y1 n{50 82 115} r v5 y1 n{66 82} v10 y2 n{64 66 82} v12 y1 n{50 82 115} r v10 y2 n{64 66 82} v10 y2 n{64 66 82} |"
.." v12 y1 n{50 82 115} r v5 y1 n{66 82} v10 y2 n{64 66 82} v12 y1 n{50 82 115} r v12 y1 n{50 82 115} v5 y1 n{66 82} v12 y1 n{50 82 115} r v5 y1 n{66 82} v10 y2 n{64 66 82} v12 y1 n{50 82 115} r v10 y2 n{64 66 82} v10 y2 n{64 66 82} | v10 y2 n{64 66 82} r v10 y2 n{64 66 82} r v10 y2 n{64 66 82} v10 y2 n{64 66 82} v10 y2 n{64 66 82} v10 y2 n{64 66 82} v10 y2 n{64 66 82} r r r v12 y1 n{50 82 115} r r r",
},
[a.THEME_FUGITIVE]={
loop=true,
pulse1="t132 @2 v9 y1 q6 l8 o4 a r4 >c r <b a r | e r4 a r g+ a r | d r4 f r e d r | f r4 a r g+ f r"
.." | e r4 g+ r a b r | >d r4 <b r g+ e r | a r4 >c r <b a r | >e4 c4< a4 r4",
pulse2="t132 @0 v6 y2 q3 l8 o4 [r4 {c e a} r]4 | [r4 {d f a} r]4 | [r4 {d e g+} r]4 | [r4 {c e a} r]2 r4 {c e a} r r2",
wave="t132 @5 v2 l4 o2 a >c e c< | a >c d+ c< | d f a f | d f g+ f"
.." | e g+ b g+ | e g+ >d< b | a >c e c< | a e a r",
noise="t132 l8 [v4 y1 n34 r v6 y2 n{58 70} r v4 y1 n34 n34 v6 y2 n{58 70} r]8",
},
[a.THEME_CROKINOLE]={
loop=true,
pulse1="t196 @2 v9 y2 q6"
.." o4 a8 o5 d8 f+8 d8 a8 f+8 d8 f+8 | o5 g8 f+8 e8 d8 c+8 e8 o4 a8 o5 c+8 | o4 b8 o5 d8 g8 d8 b8 g8 d8 g8 | o5 f+8 a8 e8 f+8 d4 o4 a4 |"
.." o4 a8 o5 d8 f+8 d8 a8 f+8 d8 f+8 | o5 g8 f+8 e8 d8 c+8 e8 o4 a8 o5 c+8 | o4 b8 o5 c+8 d8 e8 f+8 g8 a8 f+8 | o5 e8 g8 c+8 e8 d4 d4 |"
.." o4 a8 o5 d8 f+8 d8 a8 f+8 d8 f+8 | o5 g8 f+8 e8 d8 c+8 e8 o4 a8 o5 c+8 | o4 b8 o5 d8 g8 d8 b8 g8 d8 g8 | o5 f+8 a8 e8 f+8 d4 o4 a4 |"
.." o4 a8 o5 d8 f+8 d8 a8 f+8 d8 f+8 | o5 g8 f+8 e8 d8 c+8 e8 o4 a8 o5 c+8 | o4 b8 o5 c+8 d8 e8 f+8 g8 a8 f+8 | o5 e8 g8 c+8 e8 d4 d4 |"
.." o5 f+8 a8 a8 g8 f+8 d8 d8 e8 | o5 f+8 g8 a8 f+8 b4 a4 | o5 g8 b8 b8 a8 g8 e8 e8 f+8 | o5 g8 f+8 e8 d8 c+4 o4 a4 |"
.." o5 f+8 a8 a8 g8 f+8 d8 d8 e8 | o5 d8 e8 f+8 a8 g8 f+8 e8 d8 | o5 c+8 o4 a8 b8 o5 c+8 d8 e8 f+8 g8 | o5 a8 f+8 e8 c+8 d4 r4 |"
.." o5 f+8 a8 a8 g8 f+8 d8 d8 e8 | o5 f+8 g8 a8 f+8 b4 a4 | o5 g8 b8 b8 a8 g8 e8 e8 f+8 | o5 g8 f+8 e8 d8 c+4 o4 a4 |"
.." o5 f+8 a8 a8 g8 f+8 d8 d8 e8 | o5 d8 e8 f+8 a8 g8 f+8 e8 d8 | o5 c+8 o4 a8 b8 o5 c+8 d8 e8 f+8 g8 | o5 a8 f+8 e8 c+8 d4 r4",
pulse2="t196 @1 v5 y3 q3"
.." o4 r8 {d f+ a}8 r8 {d f+ a}8 r8 {d f+ a}8 r8 {d f+ a}8 | o4 r8 {c+ e a}8 r8 {c+ e a}8 r8 {c+ e a}8 r8 {c+ e a}8 | o4 r8 {d g b}8 r8 {d g b}8 r8 {d g b}8 r8 {d g b}8 | o4 r8 {d f+ a}8 r8 {d f+ a}8 r8 {d f+ a}8 r8 {d f+ a}8 |"
.." o4 r8 {d f+ a}8 r8 {d f+ a}8 r8 {d f+ a}8 r8 {d f+ a}8 | o4 r8 {c+ e a}8 r8 {c+ e a}8 r8 {c+ e a}8 r8 {c+ e a}8 | o4 r8 {d g b}8 r8 {d g b}8 r8 {d g b}8 r8 {d g b}8 | o4 r8 {c+ e a}8 r8 {c+ e a}8 r8 {c+ e a}8 r8 {c+ e a}8 |"
.." o4 r8 {d f+ a}8 r8 {d f+ a}8 r8 {d f+ a}8 r8 {d f+ a}8 | o4 r8 {c+ e a}8 r8 {c+ e a}8 r8 {c+ e a}8 r8 {c+ e a}8 | o4 r8 {d g b}8 r8 {d g b}8 r8 {d g b}8 r8 {d g b}8 | o4 r8 {d f+ a}8 r8 {d f+ a}8 r8 {d f+ a}8 r8 {d f+ a}8 |"
.." o4 r8 {d f+ a}8 r8 {d f+ a}8 r8 {d f+ a}8 r8 {d f+ a}8 | o4 r8 {c+ e a}8 r8 {c+ e a}8 r8 {c+ e a}8 r8 {c+ e a}8 | o4 r8 {d g b}8 r8 {d g b}8 r8 {d g b}8 r8 {d g b}8 | o4 r8 {c+ e a}8 r8 {c+ e a}8 r8 {c+ e a}8 r8 {c+ e a}8 |"
.." o4 r8 {d f+ a}8 r8 {d f+ a}8 r8 {d f+ a}8 r8 {d f+ a}8 | o4 r8 {d g b}8 r8 {d g b}8 r8 {d g b}8 r8 {d g b}8 | o4 r8 {e g b}8 r8 {e g b}8 r8 {e g b}8 r8 {e g b}8 | o4 r8 {c+ e a}8 r8 {c+ e a}8 r8 {c+ e a}8 r8 {c+ e a}8 |"
.." o4 r8 {d f+ a}8 r8 {d f+ a}8 r8 {d f+ a}8 r8 {d f+ a}8 | o4 r8 {d g b}8 r8 {d g b}8 r8 {d g b}8 r8 {d g b}8 | o4 r8 {c+ e a}8 r8 {c+ e a}8 r8 {c+ e a}8 r8 {c+ e a}8 | o4 r8 {d f+ a}8 r8 {d f+ a}8 r8 {d f+ a}8 r8 {d f+ a}8 |"
.." o4 r8 {d f+ a}8 r8 {d f+ a}8 r8 {d f+ a}8 r8 {d f+ a}8 | o4 r8 {d g b}8 r8 {d g b}8 r8 {d g b}8 r8 {d g b}8 | o4 r8 {e g b}8 r8 {e g b}8 r8 {e g b}8 r8 {e g b}8 | o4 r8 {c+ e a}8 r8 {c+ e a}8 r8 {c+ e a}8 r8 {c+ e a}8 |"
.." o4 r8 {d f+ a}8 r8 {d f+ a}8 r8 {d f+ a}8 r8 {d f+ a}8 | o4 r8 {d g b}8 r8 {d g b}8 r8 {d g b}8 r8 {d g b}8 | o4 r8 {c+ e a}8 r8 {c+ e a}8 r8 {c+ e a}8 r8 {c+ e a}8 | o4 r8 {d f+ a}8 r8 {d f+ a}8 r8 {d f+ a}8 r8 {d f+ a}8",
wave="t196 @11 v2 q4"
.." o3 d8 r8 r4 a8 r8 r4 | o3 a8 r8 r4 e8 r8 r4 | o3 g8 r8 r4 d8 r8 r4 | o3 d8 r8 r4 a8 r8 r4 |"
.." o3 d8 r8 r4 a8 r8 r4 | o3 a8 r8 r4 e8 r8 r4 | o3 g8 r8 r4 d8 r8 r4 | o3 a8 r8 r4 e8 r8 r4 |"
.." o3 d8 r8 r4 a8 r8 r4 | o3 a8 r8 r4 e8 r8 r4 | o3 g8 r8 r4 d8 r8 r4 | o3 d8 r8 r4 a8 r8 r4 |"
.." o3 d8 r8 r4 a8 r8 r4 | o3 a8 r8 r4 e8 r8 r4 | o3 g8 r8 r4 d8 r8 r4 | o3 a8 r8 r4 e8 r8 r4 |"
.." o3 d8 r8 r4 a8 r8 r4 | o3 g8 r8 r4 d8 r8 r4 | o3 e8 r8 r4 b8 r8 r4 | o3 a8 r8 r4 e8 r8 r4 |"
.." o3 d8 r8 r4 a8 r8 r4 | o3 g8 r8 r4 d8 r8 r4 | o3 a8 r8 r4 e8 r8 r4 | o3 d8 r8 r4 a8 r8 r4 |"
.." o3 d8 r8 r4 a8 r8 r4 | o3 g8 r8 r4 d8 r8 r4 | o3 e8 r8 r4 b8 r8 r4 | o3 a8 r8 r4 e8 r8 r4 |"
.." o3 d8 r8 r4 a8 r8 r4 | o3 g8 r8 r4 d8 r8 r4 | o3 a8 r8 r4 e8 r8 r4 | o3 d8 r8 r4 a8 r8 r4",
noise="t196 l8"
.." v5 y1 n34 r v3 y1 n28 n28 v5 y1 n34 r v3 y1 n28 n28 | v5 y1 n34 r v3 y1 n28 n28 v5 y1 n34 r v3 y1 n28 n28 |"
.." v5 y1 n34 r v3 y1 n28 n28 v5 y1 n34 r v3 y1 n28 n28 | v5 y1 n34 r v3 y1 n28 n28 v5 y1 n34 r v3 y1 n28 n28 |"
.." v5 y1 n34 r v3 y1 n28 n28 v5 y1 n34 r v3 y1 n28 n28 | v5 y1 n34 r v3 y1 n28 n28 v5 y1 n34 r v3 y1 n28 n28 |"
.." v5 y1 n34 r v3 y1 n28 n28 v5 y1 n34 r v3 y1 n28 n28 | v5 y1 n34 r v3 y1 n28 n28 v5 y1 n34 r v3 y1 n28 n28 |"
.." v7 y1 n{30 44} r v4 y1 n34 n34 v6 y2 n{58 70} r v4 y1 n34 n34 | v7 y1 n{30 44} r v4 y1 n34 n34 v6 y2 n{58 70} r v4 y1 n34 n34 |"
.." v7 y1 n{30 44} r v4 y1 n34 n34 v6 y2 n{58 70} r v4 y1 n34 n34 | v7 y1 n{30 44} r v4 y1 n34 n34 v6 y2 n{58 70} r v4 y1 n34 n34 |"
.." v7 y1 n{30 44} r v4 y1 n34 n34 v6 y2 n{58 70} r v4 y1 n34 n34 | v7 y1 n{30 44} r v4 y1 n34 n34 v6 y2 n{58 70} r v4 y1 n34 n34 |"
.." v7 y1 n{30 44} r v4 y1 n34 n34 v6 y2 n{58 70} r v4 y1 n34 n34 | v7 y1 n{30 44} r v4 y1 n34 n34 v6 y2 n{58 70} r v4 y1 n34 n34 |"
.." v7 y1 n{30 44} r v4 y1 n34 n34 v6 y2 n{58 70} r v4 y1 n34 n34 | v7 y1 n{30 44} r v4 y1 n34 n34 v6 y2 n{58 70} r v4 y1 n34 n34 |"
.." v7 y1 n{30 44} r v4 y1 n34 n34 v6 y2 n{58 70} r v4 y1 n34 n34 | v7 y1 n{30 44} r v4 y1 n34 n34 v6 y2 n{58 70} r v4 y1 n34 n34 |"
.." v7 y1 n{30 44} r v4 y1 n34 n34 v6 y2 n{58 70} r v4 y1 n34 n34 | v7 y1 n{30 44} r v4 y1 n34 n34 v6 y2 n{58 70} r v4 y1 n34 n34 |"
.." v7 y1 n{30 44} r v4 y1 n34 n34 v6 y2 n{58 70} r v4 y1 n34 n34 | v7 y1 n{30 44} r v4 y1 n34 n34 v6 y2 n{58 70} r v4 y1 n34 n34 |"
.." v7 y1 n{30 44} r v4 y1 n34 n34 v6 y2 n{58 70} r v4 y1 n34 n34 | v7 y1 n{30 44} r v4 y1 n34 n34 v6 y2 n{58 70} r v4 y1 n34 n34 |"
.." v7 y1 n{30 44} r v4 y1 n34 n34 v6 y2 n{58 70} r v4 y1 n34 n34 | v7 y1 n{30 44} r v4 y1 n34 n34 v6 y2 n{58 70} r v4 y1 n34 n34 |"
.." v7 y1 n{30 44} r v4 y1 n34 n34 v6 y2 n{58 70} r v4 y1 n34 n34 | v7 y1 n{30 44} r v4 y1 n34 n34 v6 y2 n{58 70} r v4 y1 n34 n34 |"
.." v7 y1 n{30 44} r v4 y1 n34 n34 v6 y2 n{58 70} r v4 y1 n34 n34 | v7 y1 n{30 44} r v4 y1 n34 n34 v6 y2 n{58 70} r v4 y1 n34 n34",
},
[a.THEME_POKER]={
loop=true,
pulse1="t150 @2 v9 y2 q6"
.." r4. o4 g4 b-8 o5 c4. r4. | o5 e-4 c8 o4 b-4 g8 f4 g8 r4. | r4. o4 g4 b-8 o5 c4 e-8 f4. | o5 g-8 f8 e-8 c4. r2. |"
.." r4. o4 a-4 o5 c8 e-4. d4 c8 | o5 e-4 c8 o4 a-4. r2. | r4. o4 g4 b-8 o5 c4. e-4 c8 | o4 b-4 g8 f4 e-8 c4. r4. |"
.." o5 e-4. c4 o4 a-8 o5 g-4. e-4. | o5 d4. o4 b4 g8 o5 f4 d8 o4 b4. | o5 c4 o4 g8 e-4 g8 o5 c4. r4. | r4. o4 g4. b4. o5 d4. |"
.." o5 c8 r8 c8 e-4. r2. | o5 c8 r8 c8 o4 b-4. r2. | o5 c8 r8 c8 e-4 f8 g4. r4. | o5 e-4 c8 o4 b-4. r2. |"
.." o5 f8 r8 f8 a-4. r2. | o5 f8 r8 f8 e-4. r2. | o5 c8 r8 c8 e-4 c8 o4 b-4. g4. | o4 b-4 o5 c8 r4. r2. |"
.." o5 e-4. c4 o4 a-8 o5 g-4. e-4. | o5 d4. o4 b4 g8 o5 f4 d8 o4 b4. | o5 c8 r8 e-8 o4 g4. o5 c4. r4. | r4. o4 g4. b4. o5 d4.",
pulse2="t150 @1 v5 y3 q4"
.." o4 r4 {e- g b-}8 r4. r4 {e- g b-}8 r4. | o4 r4 {e- g b-}8 r4. r4 {e- g b-}8 r4. | o4 r4 {e- g b-}8 r4. r4 {e- g b-}8 r4. | o4 r4 {e- g b-}8 r4. r4 {e- g b-}8 r4. |"
.." o4 r4 {e- a- >c<}8 r4. r4 {e- a- >c<}8 r4. | o4 r4 {e- a- >c<}8 r4. r4 {e- a- >c<}8 r4. | o4 r4 {e- g b-}8 r4. r4 {e- g b-}8 r4. | o4 r4 {e- g b-}8 r4. r4 {e- g b-}8 r4. |"
.." o4 r4 {e- g- >c<}8 r4. r4 {e- g- >c<}8 r4. | o4 r4 {d f b}8 r4. r4 {d f b}8 r4. | o4 r4 {e- g b-}8 r4. r4 {e- g b-}8 r4. | o4 r4 {d f b}8 r4. r4 {d f b}8 r4. |"
.." o4 r4 {e- g b-}8 r4. r4 {e- g b-}8 r4. | o4 r4 {e- g b-}8 r4. r4 {e- g b-}8 r4. | o4 r4 {e- g b-}8 r4. r4 {e- g b-}8 r4. | o4 r4 {e- g b-}8 r4. r4 {e- g b-}8 r4. |"
.." o4 r4 {e- a- >c<}8 r4. r4 {e- a- >c<}8 r4. | o4 r4 {e- a- >c<}8 r4. r4 {e- a- >c<}8 r4. | o4 r4 {e- g b-}8 r4. r4 {e- g b-}8 r4. | o4 r4 {e- g b-}8 r4. r4 {e- g b-}8 r4. |"
.." o4 r4 {e- g- >c<}8 r4. r4 {e- g- >c<}8 r4. | o4 r4 {d f b}8 r4. r4 {d f b}8 r4. | o4 r4 {e- g b-}8 r4. r4 {e- g b-}8 r4. | o4 r4 {d f b}8 r4. r4 {d f b}8 r4.",
wave="t150 @11 v2 q5"
.." o3 c8 r4 e-8 r4 g8 r4 a8 r4 | o3 b-8 r4 a8 r4 g8 r4 e-8 r4 | o3 c8 r4 e-8 r4 g8 r4 a8 r4 | o3 b-8 r4 a8 r4 g8 r4 e-8 r4 |"
.." o3 f8 r4 a-8 r4 g8 r4 f8 r4 | o3 f8 r4 e-8 r4 d8 r4 c8 r4 | o3 c8 r4 e-8 r4 g8 r4 a8 r4 | o3 b-8 r4 a8 r4 g8 r4 e-8 r4 |"
.." o3 a-8 r4 g-8 r4 e-8 r4 c8 r4 | o3 g8 r4 f8 r4 d8 r4 g8 r4 | o3 c8 r4 e-8 r4 g8 r4 a8 r4 | o3 g8 r4 f8 r4 d8 r4 g8 r4 |"
.." o3 c8 r4 e-8 r4 g8 r4 a8 r4 | o3 b-8 r4 a8 r4 g8 r4 e-8 r4 | o3 c8 r4 e-8 r4 g8 r4 a8 r4 | o3 b-8 r4 a8 r4 g8 r4 e-8 r4 |"
.." o3 f8 r4 a-8 r4 g8 r4 f8 r4 | o3 f8 r4 e-8 r4 d8 r4 c8 r4 | o3 c8 r4 e-8 r4 g8 r4 a8 r4 | o3 b-8 r4 a8 r4 g8 r4 e-8 r4 |"
.." o3 a-8 r4 g-8 r4 e-8 r4 c8 r4 | o3 g8 r4 f8 r4 d8 r4 g8 r4 | o3 c8 r4 e-8 r4 g8 r4 a8 r4 | o3 g8 r4 f8 r4 d8 r4 g8 r4",
noise="t150 l8"
.." v5 y1 n{50 98} r r v4 y2 n{58 70} r v3 y1 n36 v4 y1 n36 r r v4 y2 n{58 70} r v3 y1 n36 | v5 y1 n{50 98} r r v4 y2 n{58 70} r v3 y1 n36 v4 y1 n36 r r v4 y2 n{58 70} r v3 y1 n36 |"
.." v5 y1 n{50 98} r r v4 y2 n{58 70} r v3 y1 n36 v4 y1 n36 r r v4 y2 n{58 70} r v3 y1 n36 | v5 y1 n{50 98} r r v4 y2 n{58 70} r v3 y1 n36 v4 y1 n36 r r v4 y2 n{58 70} r v3 y1 n36 |"
.." v5 y1 n{50 98} r r v4 y2 n{58 70} r v3 y1 n36 v4 y1 n36 r r v4 y2 n{58 70} r v3 y1 n36 | v5 y1 n{50 98} r r v4 y2 n{58 70} r v3 y1 n36 v4 y1 n36 r r v4 y2 n{58 70} r v3 y1 n36 |"
.." v5 y1 n{50 98} r r v4 y2 n{58 70} r v3 y1 n36 v4 y1 n36 r r v4 y2 n{58 70} r v3 y1 n36 | v5 y1 n{50 98} r r v4 y2 n{58 70} r v3 y1 n36 v4 y1 n36 r r v4 y2 n{58 70} r v3 y1 n36 |"
.." v5 y1 n{50 98} r r v4 y2 n{58 70} r v3 y1 n36 v4 y1 n36 r r v4 y2 n{58 70} r v3 y1 n36 | v5 y1 n{50 98} r r v4 y2 n{58 70} r v3 y1 n36 v4 y1 n36 r r v4 y2 n{58 70} r v3 y1 n36 |"
.." v5 y1 n{50 98} r r v4 y2 n{58 70} r v3 y1 n36 v4 y1 n36 r r v4 y2 n{58 70} r v3 y1 n36 | v5 y1 n{50 98} r r v4 y2 n{58 70} r v3 y1 n36 v4 y1 n36 r r v4 y2 n{58 70} r v3 y1 n36 |"
.." v5 y1 n{50 98} r r v4 y2 n{58 70} r v3 y1 n36 v4 y1 n36 r r v4 y2 n{58 70} r v3 y1 n36 | v5 y1 n{50 98} r r v4 y2 n{58 70} r v3 y1 n36 v4 y1 n36 r r v4 y2 n{58 70} r v3 y1 n36 |"
.." v5 y1 n{50 98} r r v4 y2 n{58 70} r v3 y1 n36 v4 y1 n36 r r v4 y2 n{58 70} r v3 y1 n36 | v5 y1 n{50 98} r r v4 y2 n{58 70} r v3 y1 n36 v4 y1 n36 r r v4 y2 n{58 70} r v3 y1 n36 |"
.." v5 y1 n{50 98} r r v4 y2 n{58 70} r v3 y1 n36 v4 y1 n36 r r v4 y2 n{58 70} r v3 y1 n36 | v5 y1 n{50 98} r r v4 y2 n{58 70} r v3 y1 n36 v4 y1 n36 r r v4 y2 n{58 70} r v3 y1 n36 |"
.." v5 y1 n{50 98} r r v4 y2 n{58 70} r v3 y1 n36 v4 y1 n36 r r v4 y2 n{58 70} r v3 y1 n36 | v5 y1 n{50 98} r r v4 y2 n{58 70} r v3 y1 n36 v4 y1 n36 r r v4 y2 n{58 70} r v3 y1 n36 |"
.." v5 y1 n{50 98} r r v4 y2 n{58 70} r v3 y1 n36 v4 y1 n36 r r v4 y2 n{58 70} r v3 y1 n36 | v5 y1 n{50 98} r r v4 y2 n{58 70} r v3 y1 n36 v4 y1 n36 r r v4 y2 n{58 70} r v3 y1 n36 |"
.." v5 y1 n{50 98} r r v4 y2 n{58 70} r v3 y1 n36 v4 y1 n36 r r v4 y2 n{58 70} r v3 y1 n36 | v5 y1 n{50 98} r r v4 y2 n{58 70} r v3 y1 n36 v4 y1 n36 r r v4 y2 n{58 70} r v3 y1 n36",
},
[a.THEME_CRIBBAGE]={
loop=true,
pulse1="t184 @2 v9 y2 q5"
.." o5 e8 c4 e8 c4 o4 g4 | o4 a8 o5 c4 e8 d2 | o5 d8 o4 b4 o5 d8 o4 b4 g4 | o4 a8 b4 o5 d8 c2 |"
.." o5 e8 c4 e8 g4 e4 | o5 f8 a4 f8 e2 | o5 d8 e4 f8 d4 o4 b4 | o5 c4 e4 c4 r4 |"
.." o5 e8 c4 e8 c4 o4 g4 | o4 a8 o5 c4 e8 d2 | o5 d8 o4 b4 o5 d8 o4 b4 g4 | o4 a8 b4 o5 d8 c2 |"
.." o5 e8 c4 e8 g4 e4 | o5 f8 a4 f8 e2 | o5 d8 e4 f8 d4 o4 b4 | o5 c4 e4 c4 r4 |"
.." o5 a4 g+8 a8 e4 c4 | o5 d4 e8 f8 a2 | o5 g4 f+8 g8 d4 o4 b4 | o5 c4 d8 e8 g2 |"
.." o5 a4 g+8 a8 e4 c4 | o5 f4 e8 d8 o4 a2 | o4 b8 o5 d4 g8 f4 d4 | o5 c4 o4 g4 o5 c4 r4 |"
.." o5 a4 g+8 a8 e4 c4 | o5 d4 e8 f8 a2 | o5 g4 f+8 g8 d4 o4 b4 | o5 c4 d8 e8 g2 |"
.." o5 a4 g+8 a8 e4 c4 | o5 f4 e8 d8 o4 a2 | o4 b8 o5 d4 g8 f4 d4 | o5 c4 o4 g4 o5 c4 r4",
pulse2="t184 @1 v5 y3 q3"
.." o4 r4 {e g >c<}8 r8 r4 {e g >c<}8 r8 | o4 r4 {f a >c<}8 r8 r4 {f a >c<}8 r8 | o4 r4 {d g b}8 r8 r4 {d g b}8 r8 | o4 r4 {e g >c<}8 r8 r4 {e g >c<}8 r8 |"
.." o4 r4 {e g >c<}8 r8 r4 {e g >c<}8 r8 | o4 r4 {f a >c<}8 r8 r4 {f a >c<}8 r8 | o4 r4 {d g b}8 r8 r4 {d g b}8 r8 | o4 r4 {e g >c<}8 r8 r4 {e g >c<}8 r8 |"
.." o4 r4 {e g >c<}8 r8 r4 {e g >c<}8 r8 | o4 r4 {f a >c<}8 r8 r4 {f a >c<}8 r8 | o4 r4 {d g b}8 r8 r4 {d g b}8 r8 | o4 r4 {e g >c<}8 r8 r4 {e g >c<}8 r8 |"
.." o4 r4 {e g >c<}8 r8 r4 {e g >c<}8 r8 | o4 r4 {f a >c<}8 r8 r4 {f a >c<}8 r8 | o4 r4 {d g b}8 r8 r4 {d g b}8 r8 | o4 r4 {e g >c<}8 r8 r4 {e g >c<}8 r8 |"
.." o4 r4 {e a >c<}8 r8 r4 {e a >c<}8 r8 | o4 r4 {d f a}8 r8 r4 {d f a}8 r8 | o4 r4 {d g b}8 r8 r4 {d g b}8 r8 | o4 r4 {e g >c<}8 r8 r4 {e g >c<}8 r8 |"
.." o4 r4 {e a >c<}8 r8 r4 {e a >c<}8 r8 | o4 r4 {d f a}8 r8 r4 {d f a}8 r8 | o4 r4 {d g b}8 r8 r4 {d g b}8 r8 | o4 r4 {e g >c<}8 r8 r4 {e g >c<}8 r8 |"
.." o4 r4 {e a >c<}8 r8 r4 {e a >c<}8 r8 | o4 r4 {d f a}8 r8 r4 {d f a}8 r8 | o4 r4 {d g b}8 r8 r4 {d g b}8 r8 | o4 r4 {e g >c<}8 r8 r4 {e g >c<}8 r8 |"
.." o4 r4 {e a >c<}8 r8 r4 {e a >c<}8 r8 | o4 r4 {d f a}8 r8 r4 {d f a}8 r8 | o4 r4 {d g b}8 r8 r4 {d g b}8 r8 | o4 r4 {e g >c<}8 r8 r4 {e g >c<}8 r8",
wave="t184 @11 v2 q4"
.." o3 c8 r4. g8 r4. | o3 f8 r4. c8 r4. | o3 g8 r4. d8 r4. | o3 c8 r4. g8 r4. |"
.." o3 c8 r4. g8 r4. | o3 f8 r4. c8 r4. | o3 g8 r4. d8 r4. | o3 c8 r4. g8 r4. |"
.." o3 c8 r4. g8 r4. | o3 f8 r4. c8 r4. | o3 g8 r4. d8 r4. | o3 c8 r4. g8 r4. |"
.." o3 c8 r4. g8 r4. | o3 f8 r4. c8 r4. | o3 g8 r4. d8 r4. | o3 c8 r4. g8 r4. |"
.." o3 a8 r4. e8 r4. | o3 d8 r4. a8 r4. | o3 g8 r4. d8 r4. | o3 c8 r4. g8 r4. |"
.." o3 a8 r4. e8 r4. | o3 d8 r4. a8 r4. | o3 g8 r4. d8 r4. | o3 c8 r4. g8 r4. |"
.." o3 a8 r4. e8 r4. | o3 d8 r4. a8 r4. | o3 g8 r4. d8 r4. | o3 c8 r4. g8 r4. |"
.." o3 a8 r4. e8 r4. | o3 d8 r4. a8 r4. | o3 g8 r4. d8 r4. | o3 c8 r4. g8 r4.",
noise="t184 l8"
.." r4 v4 y1 n36 r r4 v4 y1 n36 r | r4 v4 y1 n36 r r4 v4 y1 n36 r |"
.." r4 v4 y1 n36 r r4 v4 y1 n36 r | r4 v4 y1 n36 r r4 v4 y1 n36 r |"
.." r4 v4 y1 n36 r r4 v4 y1 n36 r | r4 v4 y1 n36 r r4 v4 y1 n36 r |"
.." r4 v4 y1 n36 r r4 v4 y1 n36 r | r4 v4 y1 n36 r r4 v4 y1 n36 r |"
.." v6 y1 n{30 44} r v5 y2 n{58 70} n36 v6 y1 n{30 44} r v5 y2 n{58 70} r | v6 y1 n{30 44} r v5 y2 n{58 70} n36 v6 y1 n{30 44} r v5 y2 n{58 70} r |"
.." v6 y1 n{30 44} r v5 y2 n{58 70} n36 v6 y1 n{30 44} r v5 y2 n{58 70} r | v6 y1 n{30 44} r v5 y2 n{58 70} n36 v6 y1 n{30 44} r v5 y2 n{58 70} r |"
.." v6 y1 n{30 44} r v5 y2 n{58 70} n36 v6 y1 n{30 44} r v5 y2 n{58 70} r | v6 y1 n{30 44} r v5 y2 n{58 70} n36 v6 y1 n{30 44} r v5 y2 n{58 70} r |"
.." v6 y1 n{30 44} r v5 y2 n{58 70} n36 v6 y1 n{30 44} r v5 y2 n{58 70} r | v6 y1 n{30 44} r v5 y2 n{58 70} n36 v6 y1 n{30 44} r v5 y2 n{58 70} r |"
.." v6 y1 n{30 44} r v5 y2 n{58 70} n36 v6 y1 n{30 44} r v5 y2 n{58 70} r | v6 y1 n{30 44} r v5 y2 n{58 70} n36 v6 y1 n{30 44} r v5 y2 n{58 70} r |"
.." v6 y1 n{30 44} r v5 y2 n{58 70} n36 v6 y1 n{30 44} r v5 y2 n{58 70} r | v6 y1 n{30 44} r v5 y2 n{58 70} n36 v6 y1 n{30 44} r v5 y2 n{58 70} r |"
.." v6 y1 n{30 44} r v5 y2 n{58 70} n36 v6 y1 n{30 44} r v5 y2 n{58 70} r | v6 y1 n{30 44} r v5 y2 n{58 70} n36 v6 y1 n{30 44} r v5 y2 n{58 70} r |"
.." v6 y1 n{30 44} r v5 y2 n{58 70} n36 v6 y1 n{30 44} r v5 y2 n{58 70} r | v6 y1 n{30 44} r v5 y2 n{58 70} n36 v6 y1 n{30 44} r v5 y2 n{58 70} r |"
.." v6 y1 n{30 44} r v5 y2 n{58 70} n36 v6 y1 n{30 44} r v5 y2 n{58 70} r | v6 y1 n{30 44} r v5 y2 n{58 70} n36 v6 y1 n{30 44} r v5 y2 n{58 70} r |"
.." v6 y1 n{30 44} r v5 y2 n{58 70} n36 v6 y1 n{30 44} r v5 y2 n{58 70} r | v6 y1 n{30 44} r v5 y2 n{58 70} n36 v6 y1 n{30 44} r v5 y2 n{58 70} r |"
.." v6 y1 n{30 44} r v5 y2 n{58 70} n36 v6 y1 n{30 44} r v5 y2 n{58 70} r | v6 y1 n{30 44} r v5 y2 n{58 70} n36 v6 y1 n{30 44} r v5 y2 n{58 70} r |"
.." v6 y1 n{30 44} r v5 y2 n{58 70} n36 v6 y1 n{30 44} r v5 y2 n{58 70} r | v6 y1 n{30 44} r v5 y2 n{58 70} n36 v6 y1 n{30 44} r v5 y2 n{58 70} r",
},
[a.FLICK]={noise="t240 l32 v11 y1 n{24 40} n20",pulse1="t240 @1 v8 y1 l32 o4 c"},
[a.CLACK]={noise="t240 l32 v11 y1 n{34 60} n28"},
[a.PEG]={noise="t240 l32 v8 y1 n44",pulse1="t240 @1 v6 y1 l32 o5 e"},
[a.GUTTER]={noise="t200 l32 v8 y1 n24 n20 r n18 r n16"},
[a.CARD]={noise="t240 l32 v7 y1 n72 n40"},
[a.KNOCK]={noise="t200 l16 v10 y1 n20 r n20"},
[a.CHIPS]={noise="t240 l32 v7 y1 n88 r n94 n84",pulse2="t240 @1 v6 y1 l32 o6 e r g r e"},
[a.SEEN]={pulse2="t160 @1 v12 y1 l16 o5 a r a r >d8"},
[a.STEP]={noise="t240 l32 v6 y1 n28 r n24"},
[a.ENGINE]={noise="t200 l16 v7 y3 n{90 84 78 72}"},
[a.DICE]={noise="t200 l32 v7 y1 n34 r n30 r n36 r n32 r r n30 r r n34"},
[a.MOVE]={pulse2="t240 @2 v6 y1 l32 o5 a"},
[a.PICK]={pulse2="t220 @2 v10 y1 l32 o5 e a"},
[a.PLACE]={pulse2="t200 @1 v11 y2 l32 o4 g >c"},
[a.CROWN]={pulse2="t200 @2 v11 y1 l32 o5 c e g >c8"},
[a.CAPTURE]={pulse2="t200 @3 v11 y1 l32 o5 g c <g",noise="t200 l16 v9 y2 n{48 32}"},
[a.CHECK]={pulse2="t180 @1 v12 y0 q6 l16 o5 b b"},
[a.STAR]={pulse2="t240 @2 v10 y1 l32 o6 c g >c"},
[a.FIRE]={pulse1="t160 @2 v10 y1 s2,-3 l4 o6 c"},
[a.ROTATE]={pulse2="t240 @1 v8 y1 l32 o5 e g"},
[a.WARN]={pulse2="t160 @3 v11 y1 l16 o4 c r c"},
[a.DRAW]={pulse2="t140 @2 v10 y2 l8 o4 e e e4"},
[a.TICK]={noise="t240 l32 v7 y1 n32"},
[a.OPEN]={pulse2="t200 @2 v9 y1 l32 o4 c e g",noise="t200 l32 v5 y1 n{20 24}"},
[a.LIFT]={pulse2="t240 @2 v7 y1 l32 o5 c e"},
[a.REFUSE]={pulse2="t200 @3 v9 y1 l16 o3 c <b"},
[a.BACK]={pulse2="t220 @1 v9 y1 l32 o5 c <g"},
[a.MISS]={noise="t160 l2 v12 y4 n{17 18 19 34 35}",pulse1="t160 @1 v8 y2 s2,5 l16 o4 c"},
[a.HITS[1]]={noise="t120 l1 v15 y6 n{16 48 64 96 113 130 147}",pulse1="t120 @2 v14 y3 s1,-7 l4 o3 c"},
[a.HITS[2]]={
noise="t100 l2 v15 y4 n{32 64 113 132 149}",
pulse1="t100 @3 v15 y2 s1,-6 l8 o2 g",
wave="t100 @28 v3 l4 o1 c",
},
[a.HITS[3]]={
noise="t120 l2 v13 y5 n{64 96 115 132}",
wave="t120 @12 v3 l8 o1 c",
pulse2="t120 @1 v9 y1 l32 o4 c <g <c",
},
[a.SUNK]={
noise="t90 l1 v15 y7 n{16 48 96 130 147 163}",
pulse1="t90 @3 v15 y3 s1,-7 l4 o2 e",
wave="t90 @5 v3 p20 l4 o2 g c <g",
},
[a.WIN]={pulse2="t160 @2 v11 y2 l16 o5 c e g >c8"},
[a.LOSE]={pulse2="t140 @1 v10 y2 l8 o4 g e c4"},
})
