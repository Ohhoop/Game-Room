-- Game Room (c) 2026 Ohhoop. All rights reserved. See LICENSE.txt.
require"GameRoom/Games/Main/Class"
require"GameRoom/Games/Main/Rules/Cribbage"
require"GameRoom/Games/Main/Screens/Common"
require"GameRoom/Games/Main/Screens/PlayingCard"
require"GameRoom/Games/Main/Screens/CribbageDraw"

local e=GameRoom.Main
local h=e.Cribbage
local k=e.PlayingCard
local l=e.Common
local c=e.ink
local r=e.gameText

local a={left=12,top=8,width=152,height=74,border=3}
local m={left=26,top=46,step=19,lift=5}
local B={30,5,10,43,12,27}
local C={[5]=1,[6]=2}
local s=40
local i={centre=88,titleTop=10,left=72,top=25,step=9}
local n={48,30,5,46}
local v=45
local g={left=30,top=26,step=21,count=136}
local d={top=24,width=28,height=18}
local w={
{"Fifteens",{30,10}},
{"PairPoints",{30,43}},
{"Runs",{16,30,5}},
}
local j={left=26,step=21,top=32,centre=126,textTop=38}
local D=80
local b={left=30,top=20,step=32,width=44,height=20,cards=86,cardsTop=32,cardStep=16}
local E=100
local f={left=3,width=174,height=33,top=44,first=26}
local z=2
local t=100

local function o(screen)
screen:rect(a.left,a.top,a.width,a.height,c(1))
screen:rect(a.left+1,a.top+1,a.width-2,a.height-2,c(2))
screen:rect(a.left+a.border,a.top+a.border,a.width-a.border*2,a.height-a.border*2,c(3))
end

local function u(screen,art,card,x,y)
k.card(screen,art,k.SMALL,card,x,y)
end

local function F(screen,art,ticks)
local x=ticks%(s*4+t)
o(screen)
l.textCentre(screen,r("Crib"),i.centre,i.titleTop,c(1))
for y,A in ipairs(B)do
local q=m.top
local p=C[y]
if not p or x<s*3 then
if p and x>=s*p then
q=q-m.lift
end
u(screen,art,A,m.left+(y-1)*m.step+3,q)
else
k.back(screen,art,i.left+(p-1)*i.step+4,i.top)
end
end
end

local function G(screen,art,ticks)
local y=ticks%(v*#n+t)
local A=math.min(#n,math.floor(y/v)+1)
local p=0
o(screen)
for q=1,A do
p=p+h.worth(n[q])
u(screen,art,n[q],g.left+(q-1)*g.step,g.top+4)
end
local q,x=4,1
if p==h.LIMIT then
q,x=1,4
end
screen:rect(g.count-d.width/2,d.top+10,d.width,d.height,c(1))
screen:rect(g.count-d.width/2+1,d.top+11,d.width-2,d.height-2,c(q))
l.textCentre(screen,tostring(p),g.count,d.top+12,c(x))
end

local function H(screen,art,ticks)
local p=w[math.floor(ticks/D)%#w+1]
o(screen)
for q,x in ipairs(p[2])do
u(screen,art,x,j.left+(q-1)*j.step,j.top)
end
l.textCentre(screen,r(p[1]),j.centre,j.textTop,c(1))
end

local function I(screen,art,ticks)
local x=math.floor(ticks/E)%2+1
o(screen)
for p=1,2 do
local q=b.top+(p-1)*b.step
local y,A=4,1
if p==x then
y,A=1,4
end
screen:rect(b.left,q,b.width,b.height,c(1))
screen:rect(b.left+1,q+1,b.width-2,b.height-2,c(y))
l.textCentre(screen,r("PlayerShort",p),b.left+b.width/2,q+3,c(A))
if p==x then
for J=0,h.HELD-1 do
k.back(screen,art,b.cards+J*b.cardStep,q)
end
end
end
end

local function q(screen,art,ticks)
local x=ticks%(h.GOAL*z+t)
local y=math.min(h.GOAL,math.floor(x/z)+1)
for p=1,4 do
screen:sheet(art.cribbage_table,f.left,(p-1)*screen.height+2,f.width,f.height,f.left,f.top,1,p)
end
e.CribbageDraw.peg(screen,1,y,0,f.top-2)
e.CribbageDraw.peg(screen,2,96,0,f.top-2)
end

e.CribbagePages={
{text="HowCribbage1",draw=F},
{text="HowCribbage2",draw=G},
{text="HowCribbage3",draw=H},
{text="HowCribbage4",draw=I},
{text="HowCribbage5",draw=q},
}
