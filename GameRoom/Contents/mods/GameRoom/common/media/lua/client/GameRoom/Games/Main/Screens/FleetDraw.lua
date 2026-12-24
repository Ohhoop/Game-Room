-- Game Room (c) 2026 Ohhoop. All rights reserved. See LICENSE.txt.
require"GameRoom/Games/Main/Class"
require"GameRoom/Games/Main/Rules/Fleet"
require"GameRoom/Games/Main/Screens/Common"
require"GameRoom/Games/Main/Screens/Card"

local h=GameRoom.Main
local b=h.Fleet
local k=h.Common
local l=h.Card
local e=h.ink
local D=h.gameText

local d={}
h.FleetDraw=d

d.PHASE_PLACE="place"
d.PHASE_READY="ready"
d.PHASE_BATTLE="battle"
d.TURN_MINE="mine"
d.TURN_THEIRS="theirs"

local f=b.SIZE
local i=l.LAYOUT
local a={left=4,top=9,cell=10,span=101,hitInset=2,missInset=3,shadow=2}
local c={left=i.left+8,top=9,cell=5,mark=2}
local j={left=i.left+6,top=64,step=7,segment=7}
local u={top=8,width=58}
local v=101
local E={1,2,3}
local p=10
local F=3
local m=10
d.AIM_TICKS=m
local q=14
local G=6

local function r(x,y)
return a.left+x*a.cell,a.top+y*a.cell
end

function d.ship(screen,art,ship,left,top)
for n,o in ipairs(b.shipCells(ship.length,ship.x,ship.y,ship.across))do
local g=1
if n==1 then
g=0
elseif n==ship.length then
g=2
end
if not ship.across then
g=g+F
end
local s,t=left+o[1]*a.cell,top+o[2]*a.cell
screen:layers(art.ships,g*p,p,p,s+1,t+1,E)
end
end

local function s(screen,art,ship,shake)
d.ship(screen,art,ship,a.left+shake,a.top)
end

local function w(screen,art,x,y,hit)
local g,n=r(x,y)
if hit then
screen:sprite(art.hit,g+a.hitInset,n+a.hitInset,nil,nil,nil,1)
else
screen:sprite(art.miss,g+a.missInset,n+a.missInset,nil,nil,nil,2)
end
end

local function z(play,x,y)
local g=play.shot
return g and g.x==x and g.y==y and g.ticks<m+q
end

local function H(screen,art,play)
local g=play.shot
if not g or g.ticks>=m+q then
return
end
local A,B=r(g.x,g.y)
local n,o=A+5,B+5
if g.ticks<m then
local t=22-g.ticks
local x=math.floor(t/2)
screen:sprite(art.cursor_10,n-x,o-x,t,t,nil,1)
return
end
local x=(g.ticks-m)/q
if g.result==b.RESULT_MISS then
local t=4+math.floor(x*10)
local y=math.floor(t/2)
screen:sprite(art.miss,n-y,o-y,t,t,nil,2)
elseif math.floor(g.ticks/2)%2==0 then
local t=12-math.floor(x*6)
local y=math.floor(t/2)
screen:sprite(art.hit,n-y,o-y,t,t,nil,1)
end
end

local function t(play,ship)
local g=play.shot
return g and g.ship and play.bannerTicks>0 and g.ship.x==ship.x and g.ship.y==ship.y
and g.ship.across==ship.across and math.floor(play.ticks/G)%2==1
end

local function I(screen,art)
screen:rect(a.left+a.shadow,a.top+a.shadow,a.span+1,a.span+1,e(1))
screen:rect(a.left-1,a.top-1,a.span+2,a.span+2,e(1))
screen:rect(a.left,a.top,a.span,a.span,e(4))
screen:sprite(art.sea_grid,a.left,a.top,nil,nil,nil,2)
end

local function A(screen,art,play)
local g=play.mySea
for o,n in ipairs(g.ships)do
local x=play.phase==d.PHASE_PLACE and o==#g.ships and play.placedTicks>0
if not t(play,n)and not(x and math.floor(play.placedTicks/3)%2==1)then
s(screen,art,n,0)
end
end
for n=0,f-1 do
for o=0,f-1 do
local x=b.cell(o,n)
if g.shots[x]and not z(play,o,n)then
w(screen,art,o,n,g.cells[x]~=0)
end
end
end
end

local function J(screen,art,play)
local o=play.myView
for n,g in ipairs(o.sunk)do
if not t(play,g)then
s(screen,art,g,0)
end
end
for g=0,f-1 do
for n=0,f-1 do
local x=o.cells[b.cell(n,g)]
if x~=b.UNKNOWN and not z(play,n,g)then
w(screen,art,n,g,x~=b.MISS)
end
end
end
end

local function B(screen)
local g=f*c.cell
screen:rect(c.left-1,c.top-1,g+2,g+2,e(1))
screen:rect(c.left,c.top,g,g,e(3))
end

local function o(screen,x,y,shade,size)
local g=c.left+x*c.cell
local n=c.top+y*c.cell
if size then
local C=math.floor((c.cell-1-size)/2)
screen:rect(g+C,n+C,size,size,e(shade))
else
screen:rect(g,n,c.cell-1,c.cell-1,e(shade))
end
end

local function K(screen,sea)
B(screen)
for g=0,f-1 do
for n=0,f-1 do
local x=b.cell(n,g)
if sea.cells[x]~=0 then
o(screen,n,g,2)
if sea.shots[x]then
o(screen,n,g,4,c.mark)
end
end
end
end
end

local function L(screen,view)
B(screen)
for g=0,f-1 do
for n=0,f-1 do
local x=view.cells[b.cell(n,g)]
if x==b.SUNK then
o(screen,n,g,2)
elseif x==b.HIT then
o(screen,n,g,1,c.mark)
end
end
end
end

local function x(screen,art,done,current,ticks)
for g,y in ipairs(b.LENGTHS)do
local C=j.top+(g-1)*j.step
local n=2
if done[g]then
n=3
elseif current==g then
n=1
if not k.blinkOn(ticks)then
n=2
end
elseif current and g>current then
n=3
end
screen:sprite(art["ship_"..y],j.left,C,nil,nil,nil,n)
if done[g]then
screen:rect(j.left-1,C+2,y*j.segment+2,1,e(1))
end
end
end

local function y(view)
local g={}
for N,C in ipairs(view.sunk)do
for n,M in ipairs(b.LENGTHS)do
if not g[n]and M==C.length then
g[n]=true
break
end
end
end
return g
end

local function C(play,screen)
if not k.blinkOn(play.ticks)then
return
end
local n=b.LENGTHS[#play.mySea.ships+1]
local g=0
if play.shakeTicks>0 then
g=(math.floor(play.shakeTicks/2)%2)*2-1
end
s(screen,play.game.art,{length=n,x=play.x,y=play.y,across=play.across},g)
end

local function M(screen)
local g=screen:lineHeight()
local n=i.left+math.floor(i.width/2)
for N,O in ipairs(screen:wrapText(D("PlaceFleet"),u.width))do
k.textCentre(screen,O,n,u.top+(N-1)*g,e(1))
end
end

local function n(screen,text)
l.rule(screen,v-2)
if text then
k.textCentre(screen,text,i.left+math.floor(i.width/2),v,e(1))
end
end

function d.draw(play,screen,status)
local g=play.game.art
l.table(screen,g)
I(screen,g)
l.paper(screen)
if play.phase==d.PHASE_PLACE then
A(screen,g,play)
if not play.paused then
C(play,screen)
end
M(screen)
x(screen,g,{},#play.mySea.ships+1,play.ticks)
n(screen,status)
return
end
if play.focusMine then
A(screen,g,play)
L(screen,play.myView)
else
J(screen,g,play)
K(screen,play.mySea)
end
H(screen,g,play)
l.rule(screen,j.top-4)
x(screen,g,y(play.myView),nil,play.ticks)
n(screen,status)
local N=play.turn==d.TURN_MINE and not play.focusMine and not play.waiting
and play.result==nil and play.bannerTicks==0
if N and k.blinkOn(play.ticks)then
local O,P=r(play.x,play.y)
screen:sprite(g.cursor_10,O,P,nil,nil,nil,1)
end
end
