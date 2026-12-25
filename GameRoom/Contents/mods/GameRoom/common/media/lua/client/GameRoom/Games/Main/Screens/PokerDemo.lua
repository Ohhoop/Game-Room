-- Game Room (c) 2026 Ohhoop. All rights reserved. See LICENSE.txt.
require"GameRoom/Games/Main/Class"
require"GameRoom/Games/Main/Rules/Poker"
require"GameRoom/Games/Main/Screens/PokerDraw"

local c=GameRoom.Main
local o=c.Poker
local k=c.PokerDraw
local e=c.PlayingCard
local g=c.ink

local d=c.class()
c.PokerDemo=d

local a={left=93,top=31,width=84,height=82,border=3}
local l={left=120,step=16,tops={37,88}}
local m={left=96,top=62,step=16}
local h={left=153,tops={43,94}}
local p=34
local v=12
local q=4
local r=9
local w=200

function d.new(game)
local self=setmetatable({},d)
self.art=game.art
self.random=game.random
self:restart()
return self
end

local function s(deck,place)
return{deck[place],deck[place+1]}
end

function d:restart()
local b=c.Cards.shuffle(self.random)
self.ticks=0
self.hands={s(b,1),s(b,3)}
self.board={b[5],b[6],b[7],b[8],b[9]}
local i=-1
for f=1,2 do
local j={self.hands[f][1],self.hands[f][2],b[5],b[6],b[7],b[8],b[9]}
local n=o.value(j)
if n>i then
i=n
self.winner=f
self.held=o.bestCards(j)
end
end
end

function d:tick()
self.ticks=self.ticks+1
if self.ticks>=v*p+w then
self:restart()
end
end

function d:drawCard(screen,card,x,y,marked)
e.card(screen,self.art,e.MINI,card,x,y)
if marked and self.held[card]then
e.mark(screen,e.MINI,x,y)
end
end

function d:draw(screen)
local f=math.floor(self.ticks/p)
local i=a.border*2
screen:rect(a.left-1,a.top-1,a.width+4,a.height+4,g(1))
screen:rect(a.left,a.top,a.width,a.height,g(2))
screen:rect(a.left+a.border-1,a.top+a.border-1,a.width-i+2,a.height-i+2,g(1))
screen:rect(a.left+a.border,a.top+a.border,a.width-i,a.height-i,g(3))
local j=f>=r+1
for b=1,2 do
for n=1,2 do
local t,u=l.left+(n-1)*l.step,l.tops[b]
if f>=r then
self:drawCard(screen,self.hands[b][n],t,u,j and b==self.winner)
elseif f>=(n-1)*2+b-1 then
e.back(screen,self.art,t,u)
end
end
local n=h.tops[b]
if j and b==self.winner then
for t=0,3 do
k.chip(screen,self.art,h.left,n+4-t*3)
end
elseif not j and f>=q then
k.chip(screen,self.art,h.left,n)
k.chip(screen,self.art,h.left,n+3)
end
end
for b,n in ipairs(self.board)do
if f>=q+b-1 then
self:drawCard(screen,n,m.left+(b-1)*m.step,m.top,j)
end
end
end
