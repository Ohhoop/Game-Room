-- Game Room (c) 2026 Ohhoop. All rights reserved. See LICENSE.txt.
require"GameRoom/Core"
require"SpiffBoy/Framework/Cartridges"
require"SpiffBoy/Framework/GameTexts"
require"SpiffBoy/Core/GameBase"

GameRoom.Main=GameRoom.Main or{}

local a=GameRoom.Main

GameRoomMainGame=SpiffBoyGameBase:derive("GameRoomMainGame")

a.gameText=SpiffBoy.GameTexts.of("Main")

local c=SpiffBoy.Cartridges.SHADES

function a.ink(index)
local b=c[index]
return b.r,b.g,b.b
end

function a.class()
local b={}
b.__index=b
return b
end

a.GAME_FLEET=1
a.GAME_FOUR=2
a.GAME_CHESS=3
a.GAME_CHECKERS=4
a.GAME_CONQUEST=5
a.GAME_FUGITIVE=6
a.GAME_CROKINOLE=7
a.GAME_POKER=8
a.GAME_CRIBBAGE=9
a.GAME_TITLES={"FleetStrike","LineUpFour","Chess","Checkers","Conquest","Fugitive","Crokinole","Poker","Cribbage"}
a.GAME_COUNT=#a.GAME_TITLES

a.SEAT_HUMAN="human"
a.SEAT_CONSOLE="console"
a.SEAT_REMOTE="remote"

a.MODE_CONSOLE="console"
a.MODE_TWO="two"
a.MODE_LINK="link"

a.LEVELS=5

a.VARIANT_CLASSIC=1
a.VARIANT_BLITZ=2
a.VARIANT_PROBLEMS=3
a.VARIANT_960=4
a.VARIANT_LEARN=5
a.VARIANT_PRACTICE=6
a.VARIANT_LESSON=7
a.VARIANT_KEYS={"Classic","Blitz","Problems","Chess960","Learn"}
a.BLITZ_MINUTES={1,3,5,10}
a.TICKS_PER_MINUTE=3600
a.STARTS_960=960

a.LAYOUT={
statusTop=106,
statusHeight=14,
panelLeft=108,
panelWidth=72,
}
