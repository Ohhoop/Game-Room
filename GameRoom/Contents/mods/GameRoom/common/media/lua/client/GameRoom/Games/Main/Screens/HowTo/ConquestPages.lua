-- Game Room (c) 2026 Ohhoop. All rights reserved. See LICENSE.txt.
require"GameRoom/Games/Main/Class"
require"GameRoom/Games/Main/Data/Towns"
require"GameRoom/Games/Main/Rules/Conquest"
require"GameRoom/Games/Main/Screens/ConquestDraw"

local b=GameRoom.Main
local g=b.Towns
local m=b.Conquest
local c=b.ConquestDraw
local v=b.ink

local a={left=49,besideDice=28,top=9,width=81,height=73,mapWidth=81,scale=0.8,dice=124,diceTop=30,gap=16}
local h={1,1,1,1,1,1,2,2,2,2,1,2}
local d={2,1,2,1,1,4,2,2,1,3,1,2}
local w={2,3}
local n=6
local o=7
local x={attack={6,4,2},defence={5,3}}
local p={6,6,11,11,1}
local q=40
local r=8
local y=110
local s=45
local t={7,12,8,9,10}
local u=90
local z=8

local function i(screen,art,owner,soldiers,left)
screen:rect(left-1,a.top-1,a.width+2,a.height+2,v(1))
for e=1,4 do
screen:sheet(art.mini_conquest_map,0,(e-1)*a.mapWidth,a.width,a.height,left,a.top,1,e)
end
for e=1,m.COUNT do
if owner[e]==2 then
for j,f in ipairs(w)do
screen:sheet(art.mini_conquest_towns,(e-1)*a.mapWidth,(f-1)*a.mapWidth,a.width,a.height,
left,a.top,1,f)
end
end
end
for e=1,m.COUNT do
local f,j=left+math.floor(g[e].x*a.scale),a.top+math.floor(g[e].y*a.scale)
c.army(screen,art,owner[e],soldiers[e],f,math.min(j,a.top+a.height-7))
end
end

local function e(list)
local f={}
for j,k in ipairs(list)do
f[j]=k
end
return f
end

local function A(screen,art,ticks)
local B=ticks%(#p*q+u)
local j=e(d)
local f=nil
for C,k in ipairs(p)do
local l=B-(C-1)*q
if l>=r then
j[k]=j[k]+1
elseif l>=0 then
f={town=k,lift=(r-l)*2}
end
end
i(screen,art,h,j,a.left)
if f then
local k=g[f.town]
c.army(screen,art,1,1,a.left+math.floor(k.x*a.scale),
a.top+math.floor(k.y*a.scale)-f.lift-6)
end
end

local function l(screen,art,ticks)
local j=ticks%(c.ROLL_TICKS+y)
local f=e(d)
local k=e(h)
if j>=c.ROLL_TICKS+z*4 then
k[o]=1
f[o]=3
f[n]=d[n]-3
end
i(screen,art,k,f,a.besideDice)
c.dice(screen,art,x,j,a.dice,a.diceTop,a.gap)
end

local function j(screen,art,ticks)
local k=ticks%((#t+1)*s+u)
local f=e(h)
for B,C in ipairs(t)do
if k>=B*s then
f[C]=1
end
end
i(screen,art,f,d,a.left)
end

b.ConquestPages={
{text="HowConquest1",draw=A},
{text="HowConquest2",draw=l},
{text="HowConquest3",draw=j},
}
