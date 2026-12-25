-- Game Room (c) 2026 Ohhoop. All rights reserved. See LICENSE.txt.
require"GameRoom/Games/Main/Class"
require"GameRoom/Games/Main/Rules/Poker"
require"GameRoom/Games/Main/Screens/Common"
require"GameRoom/Games/Main/Screens/PokerDraw"

local g=GameRoom.Main
local z=g.PokerDraw
local c=g.PlayingCard
local A=g.Common
local h=g.ink
local B=g.gameText

local a={left=20,top=8,width=140,height=74,border=3}
local f={left=39,top=12,step=21,count=5}
local d={left=71,top=48,step=21}
local n,o=13,12
local t={26,9,4,50,2}
local C={[13]=true,[12]=true,[9]=true,[4]=true,[2]=true}
local k=45
local u=26
local p=120
local q={"Bet","Call","Fold"}
local D=70
local e={left=34,width=56,height=16,top=16,step=20,centre=62}
local i={left=112,bottom=64,step=3,most=14}
local b={lefts={40,66,92,118},bottom=64,each=7,step=30,rest=120}

local function j(screen)
screen:rect(a.left,a.top,a.width,a.height,h(1))
screen:rect(a.left+1,a.top+1,a.width-2,a.height-2,h(2))
screen:rect(a.left+a.border,a.top+a.border,a.width-a.border*2,a.height-a.border*2,h(3))
end

local function l(screen,art,card,x,y,open)
if open then
c.card(screen,art,c.SMALL,card,x,y)
else
c.back(screen,art,x+2,y+4)
end
end

local function E(screen,art,ticks)
local r=ticks%(k*2+p)
j(screen)
for m,s in ipairs({n,o})do
l(screen,art,s,d.left+(m-1)*d.step,46,r>=k*m)
c.back(screen,art,64+(m-1)*16+11,18)
end
end

local function v(screen,art,count,marked)
for m=1,f.count do
local r=f.left+(m-1)*f.step
if m<=count then
l(screen,art,t[m],r,f.top+3,true)
if marked and C[t[m]]then
c.mark(screen,c.SMALL,r,f.top+3)
end
end
end
end

local function F(screen,art,ticks)
local m=ticks%(u*f.count+p)
j(screen)
v(screen,art,math.floor(m/u)+1,false)
for r,s in ipairs({n,o})do
l(screen,art,s,d.left+(r-1)*d.step,d.top,true)
end
end

local function G(screen,art,ticks)
local m=ticks%(k+p)>=k
j(screen)
v(screen,art,f.count,m)
for s,w in ipairs({n,o})do
local r=d.left+(s-1)*d.step
l(screen,art,w,r,d.top,true)
if m then
c.mark(screen,c.SMALL,r,d.top)
end
end
end

local function m(screen,art,x,bottom,count)
for r=1,count do
z.chip(screen,art,x,bottom-(r-1)*i.step)
end
end

local function H(screen,art,ticks)
local r=math.floor(ticks/D)%#q+1
j(screen)
for w,I in ipairs(q)do
local s=e.top+(w-1)*e.step
local x,y=4,1
if w==r then
x,y=1,4
end
screen:rect(e.left,s,e.width,e.height,h(1))
screen:rect(e.left+1,s+1,e.width-2,e.height-2,h(x))
A.textCentre(screen,B(I),e.centre,s+1,h(y))
end
if r<#q then
m(screen,art,i.left,i.bottom,r*4)
else
c.back(screen,art,i.left-8,34)
c.back(screen,art,i.left+8,34)
end
end

local function s(screen,art,ticks)
local w=ticks%(b.step*(#b.lefts+1)+b.rest)
local r=math.min(#b.lefts-1,math.floor(w/b.step))
j(screen)
m(screen,art,b.lefts[1],b.bottom,b.each+r*3)
for x=2+r,#b.lefts do
m(screen,art,b.lefts[x],b.bottom,b.each)
end
end

g.PokerPages={
{text="HowPoker1",draw=E},
{text="HowPoker2",draw=F},
{text="HowPoker3",draw=G},
{text="HowPoker4",draw=H},
{text="HowPoker5",draw=s},
}
