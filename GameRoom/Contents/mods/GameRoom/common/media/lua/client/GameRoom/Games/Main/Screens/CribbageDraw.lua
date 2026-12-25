-- Game Room (c) 2026 Ohhoop. All rights reserved. See LICENSE.txt.
require"GameRoom/Games/Main/Class"
require"GameRoom/Games/Main/Rules/Cribbage"
require"GameRoom/Games/Main/Screens/Common"
require"GameRoom/Games/Main/Screens/PlayingCard"

local k=GameRoom.Main
local l=k.Cribbage
local f=k.Common
local c=k.PlayingCard
local b=k.ink
local o=k.gameText

local i={}
k.CribbageDraw=i

local d={first=26,top=7,side=15,row=4,step=3,group=2,perRow=40,rows=3}
local m={width=3,height=5,lift=3}
local q={left=8,top=4,right=174,digitsTop=5}
local n={left=5,top=41,starter=2}
local j={left=32,top=43,room=59,step=19,large=4,smallStep=15,smallTop=47}
local p={left=32,top=73,step=8,width=7,height=9}
local g={centre=104,titleTop=40,left=95,top=56,step=4,width=11,height=15,ownerTop=71}
local e={left=5,top=89,step=19,lift=5,arrow=7,starterGap=5}
local a={left=119,top=39,width=58,height=78,pad=5,line=14,first=41,last=101,text=56,rule=97,points=13}

function i.hole(side,points)
local r=math.min(d.rows-1,math.floor((points-1)/d.perRow))
local h=points-1-r*d.perRow
if r==1 then
h=d.perRow-1-h
end
local s=d.first+h*d.step+math.floor(h/5)*d.group
return s,d.top+(side-1)*d.side+r*d.row
end

function i.peg(screen,side,points,dx,dy)
if points==0 then
return
end
local h,r=i.hole(side,points)
h,r=h+dx,r+dy
screen:rect(h-1,r-m.lift,m.width,m.height,b(1))
if side==1 then
screen:rect(h,r-m.lift+1,m.width-2,m.height-2,b(4))
end
end

local function v(play,screen,art)
for h=1,2 do
local r=q.top+(h-1)*d.side
f.text(screen,o("PlayerShort",h),q.left,r-1,b(1))
screen:number(play.pegs[h],q.right,q.digitsTop+(h-1)*d.side,art.digits,"right",1,1)
i.peg(screen,h,play.state.backs[h],0,0)
i.peg(screen,h,play.pegs[h],0,0)
end
end

local function w(play,screen,art)
screen:layers(art.cribbage_deck,0,c.SMALL.width,c.SMALL.height,n.left,n.top)
if play.state.starter then
c.card(screen,art,c.SMALL,play.state.starter,n.left+n.starter,n.top+n.starter)
end
end

local function t(screen,x,y,width,height)
screen:rect(x,y,width,height,b(1))
screen:rect(x+1,y+1,width-2,height-2,b(4))
screen:rect(x+2,y+2,width-4,height-4,b(2))
end

local function x(play,screen)
local r=play.state
if r.deal==0 then
return
end
f.textCentre(screen,o("Crib"),g.centre,g.titleTop,b(4))
f.textCentre(screen,o("PlayerShort",r.dealer),g.centre,g.ownerTop,b(4))
local h=0
for s=1,2 do
if r.given[s]then
h=h+l.GIVEN
end
end
if play.shownCount and play.shownCount.crib then
h=0
end
for s=1,h do
t(screen,g.left+(s-1)*g.step,g.top,g.width,g.height)
end
end

local function y(play,screen,art)
local h=play:runCards()
local s,r,u=c.SMALL,j.step,j.top
if#h>=j.large then
s,r,u=c.MINI,j.smallStep,j.smallTop
end
if#h>1 then
r=math.min(r,math.floor((j.room-s.width)/(#h-1)))
end
for z,A in ipairs(h)do
c.card(screen,art,s,A,j.left+(z-1)*r,u)
end
end

local function z(play,screen)
local h=play.state
local r=3-play.viewer
if h.phase~=l.PHASE_GIVE and h.phase~=l.PHASE_PLAY and h.phase~=l.PHASE_STARTER then
return
end
local s=h.left[r]
if not h.given[r]then
s=l.DEALT
end
for u=1,s do
t(screen,p.left+(u-1)*p.step,p.top,p.width,p.height)
end
end

local function A(play,screen,art)
for h,r in ipairs(play.shownCount.cards)do
c.card(screen,art,c.SMALL,r,e.left+(h-1)*e.step,e.top)
end
c.card(screen,art,c.SMALL,play.state.starter,e.left+#play.shownCount.cards*e.step+e.starterGap,e.top)
end

local function B(play,screen,art)
if play.shownCount then
A(play,screen,art)
return
end
for r,s in ipairs(play:handCards())do
local u,h=e.left+(r-1)*e.step,e.top
if play.chosen[s]or play:isUnder(r)then
h=h-e.lift
end
c.card(screen,art,c.SMALL,s,u,h)
if play:isUnder(r)and f.blinkOn(play.ticks)then
screen:sprite(art.arrow_down,u+e.arrow,h-4,nil,nil,nil,4)
end
end
end

local function C(play,screen,centre)
local h=play.shownCount
local r=0
for s,D in ipairs(l.KINDS)do
if h.points[s]>0 then
local u=a.first+r*a.points
f.text(screen,o(D),a.left+a.pad,u,b(1))
f.textRight(screen,tostring(h.points[s]),a.left+a.width-a.pad,u,b(1))
r=r+1
end
end
screen:rect(a.left+4,a.rule,a.width-8,1,b(3))
f.textCentre(screen,o("PlayerShort",h.side).." +"..h.sum,centre,a.last,b(1))
end

local function u(screen,text,chosen,centre)
local h=1
if chosen then
screen:rect(a.left+3,a.last,a.width-6,a.line-1,b(1))
h=4
end
f.textCentre(screen,text,centre,a.last-1,b(h))
end

local function D(play,screen)
f.window(screen,a.left,a.top,a.width,a.height)
local h=a.left+math.floor(a.width/2)
if play.shownCount and not play.result then
C(play,screen,h)
return
end
local r=0
for F,s in ipairs(play:panelLines())do
for G,E in ipairs(screen:wrapText(s,a.text))do
f.textCentre(screen,E,h,a.first+r*a.line,b(1))
r=r+1
end
end
local s,E=play:buttonText()
if s then
u(screen,s,E,h)
end
end

function i.draw(play,screen)
local h=play.game.art
screen:layers(h.cribbage_table,0,screen.width,screen.height,0,0)
v(play,screen,h)
w(play,screen,h)
x(play,screen)
z(play,screen)
y(play,screen,h)
B(play,screen,h)
D(play,screen)
end
