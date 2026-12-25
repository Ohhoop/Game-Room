-- Game Room (c) 2026 Ohhoop. All rights reserved. See LICENSE.txt.
require"GameRoom/Games/Main/Class"
require"GameRoom/Games/Main/Rules/Crokinole"
require"GameRoom/Games/Main/Screens/Common"
require"GameRoom/Games/Main/Screens/CrokinoleDraw"

local i=GameRoom.Main
local e=i.Crokinole
local b=i.CrokinoleDraw
local n=i.Common
local f=i.ink

local a={x=60,middle=90,y=46}
local d={left=118,top=14,width=12,height=62}
local h=60
local o=40
local r=100
local s=190
local j={spot=6,aim=0,power=34}
local k={spot=-4,power=62}
local z=9
local p={{0,"20"},{12,"15"},{27,"10"},{41,"5"}}
local A=60
local g={left=112,width=40,step=17,top=13,height=15}
local c={left=108,width=58,tops={24,50},height=20,step=45,rest=120}
local q={{0,0},{25,0},{25,40},{60,40},{60,55},{100,55}}

local function t(x,y)
local l=e.new()
if x then
l.discs[1]={side=2,x=x,y=y,vx=0,vy=0}
end
return l
end

local function u(state,shot,ticks)
e.shoot(state,shot)
for l=1,ticks do
if not e.step(state)then
break
end
end
return state
end

local function v(screen,spot,aim,x,y)
local l=b.MINI.scale
local w,B=e.place(1,spot)
local C,D=e.direction(1,spot,aim)
for E=1,z do
local m=4+E*5
screen:rect(math.floor(x+(w+C*m)*l),math.floor(y+(B+D*m)*l),1,1,f(1))
end
end

local function y(screen,art,ticks)
local l=ticks%(h+o+s)
b.miniBoard(screen,art,a.x,a.y)
local w=l-h-o
local x=math.min(j.power,math.max(0,math.floor((l-h)*j.power/o)))
if w<0 then
local B,C=e.place(1,j.spot)
local m=b.MINI.scale
v(screen,j.spot,math.max(0,40-l),a.x,a.y)
b.miniDisc(screen,art,1,a.x+B*m,a.y+C*m)
else
b.miniDiscs(screen,art,u(t(),j,math.min(w,r)).discs,a.x,a.y)
end
n.window(screen,d.left,d.top,d.width,d.height)
local m=math.floor((d.height-4)*x/50)
if m>0 then
screen:rect(d.left+2,d.top+d.height-2-m,d.width-4,m,f(1))
end
end

local function B(screen,art,ticks)
local l=math.floor(ticks/A)%#p+1
b.miniBoard(screen,art,a.x,a.y)
b.miniDisc(screen,art,1,a.x+p[l][1]*b.MINI.scale,a.y)
for m,C in ipairs(p)do
local w=g.top+(m-1)*g.step
local x=1
if m==l then
screen:rect(g.left,w,g.width,g.height,f(1))
x=4
end
n.textCentre(screen,C[2],g.left+g.width/2,w,f(x))
end
end

local function C(screen,art,ticks)
local l=ticks%(h+s)
local m={x=6,y=14}
b.miniBoard(screen,art,a.middle,a.y)
local w=b.MINI.scale
local x=t(m.x,m.y)
if l>=h then
u(x,{spot=k.spot,aim=0,power=k.power},math.min(l-h,r))
else
local D,E=e.place(1,k.spot)
v(screen,k.spot,0,a.middle,a.y)
b.miniDisc(screen,art,1,a.middle+D*w,a.y+E*w)
end
b.miniDiscs(screen,art,x.discs,a.middle,a.y)
end

local function D(screen,art,ticks)
local E=ticks%(#q*c.step+c.rest)
local w=q[math.min(#q,math.floor(E/c.step)+1)]
b.miniBoard(screen,art,a.x,a.y)
for l=1,2 do
local m=c.tops[l]
local x=1
if w[l]>=e.GOAL then
screen:rect(c.left,m,c.width,c.height,f(1))
screen:rect(c.left+3,m+4,13,13,f(4))
x=4
end
b.disc(screen,art,l,c.left+9,m+10)
n.textRight(screen,tostring(w[l]),c.left+c.width-6,m+3,f(x))
end
b.miniDisc(screen,art,1,a.x,a.y)
b.miniDisc(screen,art,1,a.x-9,a.y+4)
b.miniDisc(screen,art,2,a.x+14,a.y-14)
end

i.CrokinolePages={
{text="HowCrokinole1",draw=y},
{text="HowCrokinole2",draw=B},
{text="HowCrokinole3",draw=C},
{text="HowCrokinole4",draw=D},
}
