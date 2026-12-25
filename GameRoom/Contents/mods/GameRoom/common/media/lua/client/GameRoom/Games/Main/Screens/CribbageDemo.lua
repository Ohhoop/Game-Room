-- Game Room (c) 2026 Ohhoop. All rights reserved. See LICENSE.txt.
require"GameRoom/Games/Main/Class"
require"GameRoom/Games/Main/Rules/Cribbage"
require"GameRoom/Games/Main/AI/CribbageAI"
require"GameRoom/Games/Main/Screens/PlayingCard"

local e=GameRoom.Main
local a=e.Cribbage
local m=e.CribbageAI
local c=e.PlayingCard
local j=e.ink

local f=e.class()
e.CribbageDemo=f

local n=4
local l=36
local o=130
local b={left=93,top=31,width=85,height=19,first=97,step=2,perRow=40,row=4,side=8,lanes=3}
local h={left=95,top=56,room=80,step=16}
local d={left=95,top=91,step=15,starter=68}

function f.new(game)
local self=setmetatable({},f)
self.art=game.art
self.random=game.random
self.state=a.new()
self.wait=l
self.counted=nil
self.closed=nil
return self
end

function f:deal()
local k=e.Cards.shuffle(self.random)
local g={{},{}}
for i=1,a.DEALT do
g[1][i],g[2][i]=k[i],k[i+a.DEALT]
end
a.deal(self.state,g)
for i=1,2 do
a.give(self.state,i,{g[i][1],g[i][2]})
end
a.turnStarter(self.state,k[a.DEALT*2+1])
end

function f:tick()
self.wait=self.wait-1
if self.wait>0 then
return
end
self.wait=l
self.closed=nil
local g=self.state
if g.phase==a.PHASE_PLAY then
local k,p,i=a.play(g,m.play(g,g.turn,n,self.random))
self.closed=i
elseif g.phase==a.PHASE_COUNT then
self.counted=a.countNext(g)
self.wait=o
elseif g.phase==a.PHASE_DONE then
self.state=a.new()
self.counted=nil
else
self.counted=nil
self:deal()
end
end

function f:drawBoard(screen)
screen:rect(b.left-1,b.top-1,b.width+3,b.height+3,j(1))
screen:layers(self.art.mini_cribbage_board,0,b.width,b.height,b.left,b.top)
for g=1,2 do
for q,i in ipairs({self.state.backs[g],self.state.scores[g]})do
if i>0 then
local p=math.floor((i-1)*b.perRow/a.GOAL)
local k=b.first+p*b.step
screen:rect(k-1,b.top+3+(g-1)*b.side,3,5,j(1))
if g==1 then
screen:rect(k,b.top+4,1,3,j(4))
end
end
end
end
end

function f:draw(screen)
self:drawBoard(screen)
local g=self.state
local i=self.closed and self.closed.cards or g.run
local k=h.step
if#i>1 then
k=math.min(k,math.floor((h.room-c.MINI.width)/(#i-1)))
end
for p,q in ipairs(i)do
c.card(screen,self.art,c.MINI,q,h.left+(p-1)*k,h.top)
end
if self.counted then
for p,q in ipairs(self.counted.cards)do
c.card(screen,self.art,c.MINI,q,d.left+(p-1)*d.step,h.top)
end
end
local p=g.hands[1]or{}
for q,r in ipairs(p)do
c.card(screen,self.art,c.MINI,r,d.left+(q-1)*d.step,d.top)
end
if g.starter then
c.card(screen,self.art,c.MINI,g.starter,d.left+d.starter,d.top)
end
end
