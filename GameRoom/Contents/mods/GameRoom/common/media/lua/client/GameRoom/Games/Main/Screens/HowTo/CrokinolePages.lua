-- Game Room (c) 2026 Ohhoop. All rights reserved. See LICENSE.txt.
require"GameRoom/Games/Main/Class"
require"GameRoom/Games/Main/Rules/Crokinole"
require"GameRoom/Games/Main/Screens/Common"
require"GameRoom/Games/Main/Screens/CrokinoleDraw"

local k=GameRoom.Main
local d=k.Crokinole
local b=k.CrokinoleDraw
local l=k.Common
local f=k.ink

local a={x=60,middle=90,y=46}
local e={left=118,top=14,width=12,height=62}
local g={from=-12,slide=40,ticks=56}
local m={out=6,height=5,width=3}
local h=60
local n=40
local u=100
local r=190
local j={spot=6,aim=0,power=34}
local o={spot=-4,power=62}
local D=9
local s={{0,"20"},{12,"15"},{27,"10"},{41,"5"}}
local E=60
local i={left=112,width=40,step=17,top=13,height=15}
local c={left=108,width=58,tops={24,50},height=20,step=45,rest=120}
local t={{0,0},{25,0},{25,40},{60,40},{60,55},{100,55}}

local function v(x,y)
local p=d.new()
if x then
p.discs[1]={side=2,x=x,y=y,vx=0,vy=0}
end
return p
end

local function w(state,shot,ticks)
d.shoot(state,shot)
for p=1,ticks do
if not d.step(state)then
break
end
end
return state
end

local function z(screen,spot,aim,x,y)
local p=b.MINI.scale
local A,B=d.place(1,spot)
local C,F=d.direction(1,spot,aim)
for G=1,D do
local q=4+G*5
screen:rect(math.floor(x+(A+C*q)*p),math.floor(y+(B+F*q)*p),1,1,f(1))
end
end

local function x(screen,power)
l.window(screen,e.left,e.top,e.width,e.height)
local p=math.floor((e.height-4)*power/50)
if p>0 then
screen:rect(e.left+2,e.top+e.height-2-p,e.width-4,p,f(1))
end
end

local function F(screen,art,ticks)
local p=ticks%(h+n+r)
b.miniBoard(screen,art,a.x,a.y)
local q=p-h-n
local A=math.min(j.power,math.max(0,math.floor((p-h)*j.power/n)))
if q<0 then
local B,C=d.place(1,j.spot)
local y=b.MINI.scale
z(screen,j.spot,math.max(0,40-p),a.x,a.y)
b.miniDisc(screen,art,1,a.x+B*y,a.y+C*y)
else
b.miniDiscs(screen,art,w(v(),j,math.min(q,u)).discs,a.x,a.y)
end
x(screen,A)
end

local function G(screen,art,ticks)
local q=ticks%(g.ticks+h+n+r)
if q>=g.ticks then
F(screen,art,q-g.ticks)
return
end
local p=b.MINI.scale
local H=g.from+(j.spot-g.from)*math.min(q,g.slide)/g.slide
local y,A=d.place(1,H)
local B,C=math.floor(a.x+y*p+0.5),math.floor(a.y+A*p+0.5)-math.floor(m.height/2)
b.miniBoard(screen,art,a.x,a.y)
b.miniDisc(screen,art,1,a.x+y*p,a.y+A*p)
if l.blinkOn(ticks)then
screen:sprite(art.arrow_left,B-m.out-m.width+1,C,nil,nil,nil,1)
screen:sprite(art.arrow_right,B+m.out,C,nil,nil,nil,1)
end
x(screen,0)
end

local function B(screen,art,ticks)
local p=math.floor(ticks/E)%#s+1
b.miniBoard(screen,art,a.x,a.y)
b.miniDisc(screen,art,1,a.x+s[p][1]*b.MINI.scale,a.y)
for q,C in ipairs(s)do
local y=i.top+(q-1)*i.step
local A=1
if q==p then
screen:rect(i.left,y,i.width,i.height,f(1))
A=4
end
l.textCentre(screen,C[2],i.left+i.width/2,y,f(A))
end
end

local function C(screen,art,ticks)
local p=ticks%(h+r)
local q={x=6,y=14}
b.miniBoard(screen,art,a.middle,a.y)
local y=b.MINI.scale
local A=v(q.x,q.y)
if p>=h then
w(A,{spot=o.spot,aim=0,power=o.power},math.min(p-h,u))
else
local H,I=d.place(1,o.spot)
z(screen,o.spot,0,a.middle,a.y)
b.miniDisc(screen,art,1,a.middle+H*y,a.y+I*y)
end
b.miniDiscs(screen,art,A.discs,a.middle,a.y)
end

local function H(screen,art,ticks)
local I=ticks%(#t*c.step+c.rest)
local y=t[math.min(#t,math.floor(I/c.step)+1)]
b.miniBoard(screen,art,a.x,a.y)
for p=1,2 do
local q=c.tops[p]
local A=1
if y[p]>=d.GOAL then
screen:rect(c.left,q,c.width,c.height,f(1))
screen:rect(c.left+3,q+4,13,13,f(4))
A=4
end
b.disc(screen,art,p,c.left+9,q+10)
l.textRight(screen,tostring(y[p]),c.left+c.width-6,q+3,f(A))
end
b.miniDisc(screen,art,1,a.x,a.y)
b.miniDisc(screen,art,1,a.x-9,a.y+4)
b.miniDisc(screen,art,2,a.x+14,a.y-14)
end

k.CrokinolePages={
{text="HowCrokinole1",draw=G},
{text="HowCrokinole2",draw=B},
{text="HowCrokinole3",draw=C},
{text="HowCrokinole4",draw=H},
}
