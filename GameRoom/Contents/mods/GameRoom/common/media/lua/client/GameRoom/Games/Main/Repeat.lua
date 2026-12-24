-- Game Room (c) 2026 Ohhoop. All rights reserved. See LICENSE.txt.
require"GameRoom/Games/Main/Class"

local g=GameRoom.Main

local b=g.class()
g.Repeat=b

local h=14
local i=5
local j={"left","right","up","down"}
local k={left=-1,right=1,up=0,down=0}
local l={left=0,right=0,up=-1,down=1}

function b.new()
return setmetatable({ticks={left=0,right=0,up=0,down=0}},b)
end

function b:step(input)
local c,d=0,0
for m,a in ipairs(j)do
local e=false
if input.pressed[a]then
self.ticks[a]=0
e=true
elseif input.held[a]then
local f=self.ticks[a]+1
self.ticks[a]=f
e=f>=h and(f-h)%i==0
else
self.ticks[a]=0
end
if e then
c=c+k[a]
d=d+l[a]
end
end
return c,d
end
