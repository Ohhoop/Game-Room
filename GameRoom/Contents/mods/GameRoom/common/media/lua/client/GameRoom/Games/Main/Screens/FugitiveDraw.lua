-- Game Room (c) 2026 Ohhoop. All rights reserved. See LICENSE.txt.
require"GameRoom/Games/Main/Class"
require"GameRoom/Games/Main/Data/Roads"
require"GameRoom/Games/Main/Rules/Fugitive"
require"GameRoom/Games/Main/Screens/Common"
require"GameRoom/Games/Main/Screens/Card"

local h=GameRoom.Main
local s=h.Roads
local n=h.Fugitive
local j=h.Common
local m=h.Card
local d=h.ink
local t=h.gameText

local a={}
h.FugitiveDraw=a

a.GLIDE_TICKS=16
a.CAR=0
a.CAR_CHOSEN=1
a.RUNNER=2
a.RUNNER_SEEN=3
a.LAST_SEEN=4

local i=m.LAYOUT
local b={left=4,top=9,size=101,shadow=2}
local k={size=17,half=8}
local l={size=9,half=4,cursorHalf=7}
local c={titleTop=5,left=4,top=21,stepX=10,stepY=11,columns=6,cell=9}
local e={rule=45,titleTop=46,top=60,step=7,car=7,bars=20,barStep=6,barWidth=4,barHeight=4}
local o={rule=83,one=92,two=85,hintWidth=4}
local z={1,2,4}
local A={1,4}

function a.pawn(screen,art,cell,x,y)
screen:layers(art.roads_pawns,cell*k.size,k.size,k.size,x-k.half,y-k.half,z)
end

local function f(spot)
return b.left+s[spot].x,b.top+s[spot].y
end

local function u(glide)
local g=glide.ticks/a.GLIDE_TICKS
local p,q=f(glide.from)
local r,v=f(glide.to)
return math.floor(p+(r-p)*g+0.5),math.floor(q+(v-q)*g+0.5)
end

local function y(screen,art)
screen:rect(b.left+b.shadow,b.top+b.shadow,b.size,b.size,d(1))
screen:rect(b.left-1,b.top-1,b.size+2,b.size+2,d(1))
screen:layers(art.roads_map,0,b.size,b.size,b.left,b.top)
end

local function B(play,screen,art)
for r,g in ipairs(play.cursor.choices)do
local p,q=f(g)
screen:layers(art.roads_open,0,l.size,l.size,p-l.half,q-l.half,A)
end
if#play.cursor.choices>0 and j.blinkOn(play.ticks)then
local g,p=f(play.cursor.cursor)
screen:sprite(art.cursor_15,g-l.cursorHalf,p-l.cursorHalf,nil,nil,nil,1)
end
end

local function C(play,screen,art)
local g,p=play.state,play.glide
local r=play:showsRunner()
local q=g.seenTurn==g.turn and play.bannerTicks>0
if g.seenAt and not(r and g.runner==g.seenAt)and not q then
local v,w=f(g.seenAt)
a.pawn(screen,art,a.LAST_SEEN,v,w)
end
if r then
local v,w=f(g.runner)
if p and p.car==nil then
v,w=u(p)
end
local x=a.RUNNER
if play.result or q then
x=a.RUNNER_SEEN
end
a.pawn(screen,art,x,v,w)
elseif q and j.blinkOn(play.bannerTicks)then
local v,w=f(g.seenAt)
a.pawn(screen,art,a.RUNNER_SEEN,v,w)
end
end

local function D(play,screen,art)
local g,q=play.state,play.glide
for r,v in ipairs(g.cars)do
local w,p=f(v)
if q and q.car==r then
w,p=u(q)
elseif play:showsRunner()and v==g.runner then
p=p-k.half
end
local x=a.CAR
if g.side==n.POLICE and g.car==r and play:humanToMove()then
x=a.CAR_CHOSEN
end
a.pawn(screen,art,x,w,p)
end
end

local function x(state,screen,art,centre)
j.textCentre(screen,t("Turn",state.turn),centre,c.titleTop,d(1))
for g=1,n.TURNS do
local p=i.left+c.left+(g-1)%c.columns*c.stepX
local q=c.top+math.floor((g-1)/c.columns)*c.stepY
local r,v=4,1
if g<state.turn then
r=3
elseif g==state.turn then
r,v=1,4
end
screen:rect(p,q,c.cell,c.cell,d(1))
screen:rect(p+1,q+1,c.cell-2,c.cell-2,d(r))
if n.isSeen(g)then
screen:sprite(art.roads_runner,p+1,q+1,nil,nil,nil,v)
end
end
end

local function E(state,screen,art,centre)
m.rule(screen,e.rule)
j.textCentre(screen,t("Gas"),centre,e.titleTop,d(1))
for p,q in ipairs(state.gas)do
local g=e.top+(p-1)*e.step
if state.side==n.POLICE and state.car==p then
screen:sprite(art.arrow_right,i.left+3,g,nil,nil,nil,1)
end
screen:sprite(art.roads_car,i.left+e.car,g,nil,nil,nil,1)
for r=1,q do
screen:rect(i.left+e.bars+(r-1)*e.barStep,g+1,e.barWidth,e.barHeight,d(2))
end
end
end

local function F(play,screen,lines,centre)
if#lines==1 then
lines=screen:wrapText(lines[1],i.statusWidth)
end
local g=o.two
if#lines==1 then
g=o.one
end
for p,q in ipairs(lines)do
local r=g+(p-1)*screen:lineHeight()
local v=1
if p==2 and play.twice and play:humanToMove()then
local w=screen:textWidth(q)+o.hintWidth*2
screen:rect(centre-math.floor(w/2),r-j.lift(screen),w,screen:lineHeight()-1,d(1))
v=4
end
j.textCentre(screen,q,centre,r,d(v))
end
end

function a.draw(play,screen,lines)
local g=play.game.art
local p=i.left+math.floor(i.width/2)
m.table(screen,g)
y(screen,g)
m.paper(screen)
if play.state then
if play:humanToMove()then
B(play,screen,g)
end
C(play,screen,g)
D(play,screen,g)
x(play.state,screen,g,p)
E(play.state,screen,g,p)
m.rule(screen,o.rule)
end
F(play,screen,lines,p)
end
