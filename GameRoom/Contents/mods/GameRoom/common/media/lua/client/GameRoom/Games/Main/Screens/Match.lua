-- Game Room (c) 2026 Ohhoop. All rights reserved. See LICENSE.txt.
require"GameRoom/Games/Main/Class"
require"GameRoom/Games/Main/Music"
require"GameRoom/Games/Main/Link"

local a=GameRoom.Main
local d=a.Music
local f=a.Link
local e=a.gameText

local b=a.class()
a.Match=b

function b:finish(winner)
self.result={winner=winner}
self.game:stopTheme()
if self.seats[winner]==a.SEAT_HUMAN then
self.game.sequencer:effect(d.WIN)
else
self.game.sequencer:effect(d.LOSE)
end
end

function b:giveUp(side)
local c=side
if self.seats[c]~=a.SEAT_HUMAN then
c=3-c
end
if self.link then
self.link:sendSignal(f.RESIGN)
end
self:finish(3-c)
end

function b:tickOver(input)
if input.pressed.a or input.pressed.start then
if self.link then
self.link:sendSignal(f.BYE)
end
self.game.sequencer:effect(d.PICK)
self.game:openRoom()
end
end

function b:resultText()
if self.config.mode==a.MODE_TWO then
return e("PlayerWins",self.result.winner)
end
if self.seats[self.result.winner]==a.SEAT_HUMAN then
return e("YouWin")
end
return e("YouLose")
end
