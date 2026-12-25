-- Game Room (c) 2026 Ohhoop. All rights reserved. See LICENSE.txt.
require"GameRoom/Games/Main/Class"
require"GameRoom/Games/Main/Rules/Crokinole"
require"GameRoom/Games/Main/AI/CrokinoleAI"
require"GameRoom/Games/Main/Screens/CrokinoleDraw"

local a=GameRoom.Main
local b=a.Crokinole
local g=a.CrokinoleAI
local f=a.CrokinoleDraw

local c=a.class()
a.CrokinoleDemo=c

local d={x=135,y=72}
local h=4
local e=40
local i=150

function c.new(game)
local self=setmetatable({},c)
self.art=game.art
self.random=game.random
self.state=b.new()
self.wait=e
self.rolling=false
self.thought=nil
return self
end

function c:tick()
if self.rolling then
self.rolling=b.step(self.state)
if not self.rolling then
b.settle(self.state)
self.wait=self.state.gain and i or e
end
return
end
self.wait=self.wait-1
if self.state.gain then
if self.wait<=0 then
b.nextRound(self.state)
self.wait=e
end
return
end
if not self.thought then
self.thought=g.new(self.state,h,self.random)
end
if self.thought:step()and self.wait<=0 then
b.shoot(self.state,self.thought:choose())
self.thought=nil
self.rolling=true
end
end

function c:draw(screen)
f.miniBoard(screen,self.art,d.x,d.y)
f.miniDiscs(screen,self.art,self.state.discs,d.x,d.y)
end
