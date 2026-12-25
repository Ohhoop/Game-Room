-- Game Room (c) 2026 Ohhoop. All rights reserved. See LICENSE.txt.
require"GameRoom/Games/Main/Class"
require"GameRoom/Games/Main/Music"
require"GameRoom/Games/Main/Screens/Common"
require"GameRoom/Games/Main/Screens/Card"
require"GameRoom/Games/Main/Screens/HowTo/FleetPages"
require"GameRoom/Games/Main/Screens/HowTo/FourPages"
require"GameRoom/Games/Main/Screens/HowTo/CheckersPages"
require"GameRoom/Games/Main/Screens/HowTo/ConquestPages"
require"GameRoom/Games/Main/Screens/HowTo/FugitivePages"
require"GameRoom/Games/Main/Screens/HowTo/CrokinolePages"
require"GameRoom/Games/Main/Screens/HowTo/PokerPages"
require"GameRoom/Games/Main/Screens/HowTo/CribbagePages"

local a=GameRoom.Main
local g=a.Music
local h=a.Common
local k=a.Card
local e=a.ink
local l=a.gameText

local c=a.class()
a.HowTo=c

local f={
[a.GAME_FLEET]=a.FleetPages,
[a.GAME_FOUR]=a.FourPages,
[a.GAME_CHECKERS]=a.CheckersPages,
[a.GAME_CONQUEST]=a.ConquestPages,
[a.GAME_FUGITIVE]=a.FugitivePages,
[a.GAME_CROKINOLE]=a.CrokinolePages,
[a.GAME_POKER]=a.PokerPages,
[a.GAME_CRIBBAGE]=a.CribbagePages,
}
local b={left=3,top=3,width=174,height=114,textTop=86,textWidth=164,markTop=8,markStep=6,markRight=8,mark=4}

function c.has(selected)
return f[selected]~=nil
end

function c.new(game,selected)
return setmetatable({game=game,selected=selected,page=1,ticks=0},c)
end

function c:turnTo(page)
self.page=page
self.ticks=0
self.game.sequencer:effect(g.MOVE)
end

function c:tick(input)
self.ticks=self.ticks+1
local d=input.pressed
local i=self.page==#f[self.selected]
if d.b or(d.a and i)then
self.game.sequencer:effect(g.BACK)
return true
end
if(d.a or d.right)and not i then
self:turnTo(self.page+1)
elseif d.left and self.page>1 then
self:turnTo(self.page-1)
end
return false
end

local function m(screen,count,page)
local d=b.left+b.width-b.markRight
for i=1,count do
local j=b.markTop+(i-1)*b.markStep
screen:rect(d,j,b.mark,b.mark,e(1))
if i~=page then
screen:rect(d+1,j+1,b.mark-2,b.mark-2,e(4))
end
end
end

function c:draw(screen)
local d=self.game.art
local i=f[self.selected]
local j=i[self.page]
k.table(screen,d)
h.window(screen,b.left,b.top,b.width,b.height)
j.draw(screen,d,self.ticks)
local n=math.floor(screen.width/2)
for o,p in ipairs(screen:wrapText(l(j.text),b.textWidth))do
h.textCentre(screen,p,n,b.textTop+(o-1)*screen:lineHeight(),e(1))
end
m(screen,#i,self.page)
end
