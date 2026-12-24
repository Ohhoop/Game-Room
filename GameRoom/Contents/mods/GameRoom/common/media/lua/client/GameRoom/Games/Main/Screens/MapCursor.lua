-- Game Room (c) 2026 Ohhoop. All rights reserved. See LICENSE.txt.
require"GameRoom/Games/Main/Class"
require"GameRoom/Games/Main/Music"
require"GameRoom/Games/Main/Repeat"

local b=GameRoom.Main
local k=b.Music

local a=b.class()
b.MapCursor=a

local l=2

function a.new(places,sequencer)
return setmetatable({
places=places,
sequencer=sequencer,
keys=b.Repeat.new(),
cursor=1,
choices={},
},a)
end

function a:offers(place)
for d,c in ipairs(self.choices)do
if c==place then
return true
end
end
return false
end

function a:offer(choices)
self.choices=choices
if#choices==0 or self:offers(self.cursor)then
return
end
local e=self.places[self.cursor]
local f,c=nil,nil
for j,d in ipairs(choices)do
local g,h=self.places[d].x-e.x,self.places[d].y-e.y
local i=g*g+h*h
if c==nil or i<c then
f,c=d,i
end
end
self.cursor=f
end

function a:move(dx,dy)
local f=self.places[self.cursor]
local c,d=nil,nil
for m,e in ipairs(self.choices)do
local g,h=self.places[e].x-f.x,self.places[e].y-f.y
local i=g*dx+h*dy
if i>0 then
local j=i+l*math.abs(g*dy+h*dx)
if d==nil or j<d then
c,d=e,j
end
end
end
if c then
self.cursor=c
self.sequencer:effect(k.MOVE)
end
end

function a:steer(input)
local c,d=self.keys:step(input)
if c~=0 then
self:move(c,0)
elseif d~=0 then
self:move(0,d)
end
end
