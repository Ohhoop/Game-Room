-- Game Room (c) 2026 Ohhoop. All rights reserved. See LICENSE.txt.
require"GameRoom/Games/Main/Class"
require"GameRoom/Games/Main/Data/Towns"
require"GameRoom/Games/Main/Rules/Conquest"
require"GameRoom/Games/Main/AI/ConquestAI"

local b=GameRoom.Main
local j=b.Towns
local c=b.Conquest
local r=b.ConquestAI
local k=b.ink

local d=b.class()
b.ConquestDemo=d

local a={left=95,top=32,size=81,scale=0.8}
local s=3
local l=16
local t=150
local u={2,3}
local f={half=3,height=7,digit=4}

function d.new(game)
local self=setmetatable({},d)
self.art=game.art
self.random=game.random
self:restart()
return self
end

function d:restart()
self.state=c.new(self.random)
self.wait=l
end

function d:tick()
self.wait=self.wait-1
if self.wait>0 then
return
end
if self.state.winner then
self:restart()
return
end
local e=r.choose(self.state,s,self.random)
if e.kind==c.ATTACK then
e.attack,e.defence=c.throwDice(self.state,e.a,e.b,self.random)
end
c.apply(self.state,e)
self.wait=l
if self.state.winner then
self.wait=t
end
end

function d:draw(screen)
local g,h=self.state,self.art
screen:rect(a.left-1,a.top-1,a.size+4,a.size+4,k(1))
screen:layers(h.mini_conquest_map,0,a.size,a.size,a.left,a.top)
for e=1,c.COUNT do
if g.owner[e]==2 then
screen:layers(h.mini_conquest_towns,(e-1)*a.size,a.size,a.size,a.left,a.top,u)
end
end
for e=1,c.COUNT do
local m=a.left+math.floor(j[e].x*a.scale+0.5)
local n=a.top+math.floor(j[e].y*a.scale+0.5)
local i=g.soldiers[e]
local o,p=1,4
if g.owner[e]==2 then
o,p=4,1
end
if i>0 then
local q=#tostring(i)*f.digit+1
screen:rect(m-math.floor(q/2),n-f.half,q,f.height,k(p))
screen:number(i,m+1,n-f.half+1,h.digits,"centre",1,o)
end
end
end
