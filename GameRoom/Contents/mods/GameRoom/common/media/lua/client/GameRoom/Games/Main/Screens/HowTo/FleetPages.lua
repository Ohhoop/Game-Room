-- Game Room (c) 2026 Ohhoop. All rights reserved. See LICENSE.txt.
require"GameRoom/Games/Main/Class"
require"GameRoom/Games/Main/Screens/FleetDraw"

local d=GameRoom.Main
local l=d.FleetDraw
local m=d.ink

local a={left=39,top=14,cell=10,width=101,height=61}
local n={
{length=5,x=1,y=0,across=true},
{length=4,x=8,y=1,across=false},
{length=3,x=1,y=2,across=true},
{length=3,x=5,y=2,across=false},
{length=2,x=1,y=4,across=true},
}
local o={{x=2,y=1,hit=false},{x=6,y=3,hit=true},{x=4,y=4,hit=false}}
local v={length=3,x=1,y=1,across=true}
local b={length=4,x=4,y=3,across=true}
local p=30
local w=6
local q=70
local e=24
local r=40
local z=6
local s=60
local f=90

local function g(screen,art)
screen:rect(a.left-1,a.top-1,a.width+2,a.height+2,m(1))
screen:rect(a.left,a.top,a.width,a.height,m(4))
screen:sheet(art.sea_grid,0,0,a.width,a.height,a.left,a.top,1,2)
end

local function h(screen,art,x,y,hit)
local c,i=a.left+x*a.cell,a.top+y*a.cell
if hit then
screen:sprite(art.hit,c+2,i+2,nil,nil,nil,1)
else
screen:sprite(art.miss,c+3,i+3,nil,nil,nil,2)
end
end

local function t(screen,art,x,y,ticks)
local c=12+math.floor((e-ticks)/2)
local i=math.floor(c/2)
screen:sprite(art.cursor_10,a.left+x*a.cell+5-i,a.top+y*a.cell+5-i,c,c,nil,1)
end

local function x(screen,art,ticks)
local i=ticks%(#n*p+f)
g(screen,art)
for j,k in ipairs(n)do
local c=i-(j-1)*p
if c>=0 then
local u=math.max(0,w-c)
l.ship(screen,art,k,a.left,a.top-u)
end
end
end

local function y(screen,art,ticks)
local j=ticks%(#o*q+f)
g(screen,art)
for k,c in ipairs(o)do
local i=j-(k-1)*q
if i>=e then
h(screen,art,c.x,c.y,c.hit)
elseif i>=0 then
t(screen,art,c.x,c.y,i)
end
end
end

local function u(screen,art,ship)
l.ship(screen,art,ship,a.left,a.top)
for c=0,ship.length-1 do
h(screen,art,ship.x+c,ship.y,true)
end
end

local function A(screen,art,ticks)
local c=b.length*r
local i=ticks%(c+s+f)
g(screen,art)
u(screen,art,v)
if i>=c then
local j=i-c
if j>=s or math.floor(j/z)%2==0 then
u(screen,art,b)
end
return
end
for j=0,b.length-1 do
local k=i-j*r
if k>=e then
h(screen,art,b.x+j,b.y,true)
elseif k>=0 then
t(screen,art,b.x+j,b.y,k)
end
end
end

d.FleetPages={
{text="HowFleet1",draw=x},
{text="HowFleet2",draw=y},
{text="HowFleet3",draw=A},
}
