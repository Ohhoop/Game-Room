-- Game Room (c) 2026 Ohhoop. All rights reserved. See LICENSE.txt.
require"GameRoom/Games/Main/Class"
require"GameRoom/Games/Main/Data/Roads"
require"GameRoom/Games/Main/Rules/Fugitive"
require"GameRoom/Games/Main/AI/FugitiveAI"
require"GameRoom/Games/Main/Screens/FugitiveDraw"

local b=GameRoom.Main
local j=b.Roads
local e=b.Fugitive
local k=b.FugitiveAI
local f=b.FugitiveDraw
local p=b.ink

local d=b.class()
b.FugitiveDemo=d

local a={left=95,top=32,size=81,scale=0.8}
local l=4
local m=24
local q=120
local r=8

function d.new(game)
local self=setmetatable({},d)
self.art=game.art
self.random=game.random
self:restart()
return self
end

function d:restart()
self.state=e.new(self.random)
self.wait=m
end

function d:tick()
self.wait=self.wait-1
if self.wait>0 then
return
end
local c=self.state
if c.winner then
self:restart()
return
end
if c.side==e.RUNNER then
e.run(c,k.run(c,l,self.random))
else
e.drive(c,k.drive(c,l,self.random),false)
end
self.wait=m
if c.winner then
self.wait=q
end
end

local function n(spot)
return a.left+math.floor(j[spot].x*a.scale+0.5),a.top+math.floor(j[spot].y*a.scale+0.5)
end

function d:draw(screen)
local g,h=self.state,self.art
screen:rect(a.left-1,a.top-1,a.size+4,a.size+4,p(1))
screen:layers(h.mini_roads_map,0,a.size,a.size,a.left,a.top)
local i,c=n(g.runner)
f.pawn(screen,h,f.RUNNER,i,c)
for s,o in ipairs(g.cars)do
i,c=n(o)
if o==g.runner then
c=c-r
end
f.pawn(screen,h,f.CAR,i,c)
end
end
