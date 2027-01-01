-- Game Room (c) 2026 Ohhoop. All rights reserved. See LICENSE.txt.
require"GameRoom/Games/Main/Class"
require"GameRoom/Games/Main/Screens/FourView"

local c=GameRoom.Main
local i=c.FourView
local j=c.ink

local a={left=37,top=22,cell=15,inset=2,columns=7,rows=4,hover=7,base=3}
local k={{4,1,1},{3,1,2},{4,2,1},{5,1,2}}
local b={{2,1,1},{3,1,1},{4,1,1},{5,1,1}}
local q={{2,2,2},{3,2,2},{4,2,2}}
local r={{2,1,1},{3,2,1},{4,2,1},{3,1,2},{4,1,2},{5,1,2}}
local s={6,1,1}
local l=60
local t=24
local u=0.2
local v=8
local m=50
local n=170

local function o(col,row)
return a.left+(col-1)*a.cell+a.inset,a.top+(a.rows-row)*a.cell+a.inset
end

local function d(screen,art,disc)
local e,f=o(disc[1],disc[2])
i.disc(screen,art,disc[3],e,f)
end

local function e(screen,art,disc,age)
local g,h=o(disc[1],disc[2])
local f=math.max(0,age-t)
local p=math.min(h,a.hover+math.floor(u*f*f))
i.disc(screen,art,disc[3],g,p)
end

local function f(screen)
screen:rect(a.left,a.top,a.columns*a.cell,a.rows*a.cell,j(4))
end

local function g(screen,art)
local h,p=a.columns*a.cell,a.rows*a.cell
screen:sheet(art.four_board,0,0,h,p,a.left,a.top,1,2)
screen:rect(a.left-3,a.top+p,h+6,a.base,j(1))
end

local function p(screen,art,ticks)
local w=ticks%((#k+1)*l)
f(screen)
for x,y in ipairs(k)do
local h=w-(x-1)*l
if h>=0 then
e(screen,art,y,h)
end
end
g(screen,art)
end

local function w(screen,art,ticks)
local h=ticks%n
f(screen)
for y,x in ipairs(q)do
d(screen,art,x)
end
local x=h>=m
if not x or math.floor((h-m)/v)%2==0 then
for y=1,#b-1 do
d(screen,art,b[y])
end
e(screen,art,b[#b],h)
end
g(screen,art)
end

local function h(screen,art,ticks)
f(screen)
for y,x in ipairs(r)do
d(screen,art,x)
end
e(screen,art,s,ticks%n)
g(screen,art)
end

c.FourPages={
{text="HowFour1",draw=p},
{text="HowFour2",draw=w},
{text="HowFour3",draw=h},
}
