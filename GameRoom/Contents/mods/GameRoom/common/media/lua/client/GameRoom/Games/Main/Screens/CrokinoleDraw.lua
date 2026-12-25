-- Game Room (c) 2026 Ohhoop. All rights reserved. See LICENSE.txt.
require"GameRoom/Games/Main/Class"
require"GameRoom/Games/Main/Rules/Crokinole"
require"GameRoom/Games/Main/Screens/Common"
require"GameRoom/Games/Main/Screens/Card"

local h=GameRoom.Main
local k=h.Crokinole
local i=h.Common
local l=h.Card
local c=h.ink
local r=h.gameText

local b={}
h.CrokinoleDraw=b

b.BOARD={size=115,half=57}
b.MINI={size=81,half=40,scale=0.7}

local d=l.LAYOUT
local m={x=56,y=60}
local f={size=11,half=5,mini=7,miniHalf=3}
local A={gap=7,blink=16}
local p={first=8,step=5,dots=14}
local n={out=9,height=5,width=3}
local a={top=6,step=29,icon=4,label=19,right=5,discsTop=17,disc=5,discStep=5,total=47,height=27}
local e={rule=64,titleTop=66,top=81,height=8,inset=7,statusTop=92,width=58}

function b.disc(screen,art,side,x,y)
screen:layers(art.crokinole_discs,(side-1)*f.size,f.size,f.size,math.floor(x+0.5)-f.half,math.floor(y+0.5)-f.half)
end

function b.miniDisc(screen,art,side,x,y)
screen:layers(art.mini_crokinole_discs,(side-1)*f.mini,f.mini,f.mini,math.floor(x+0.5)-f.miniHalf,math.floor(y+0.5)-f.miniHalf)
end

function b.miniBoard(screen,art,x,y)
local g=b.MINI
screen:layers(art.mini_crokinole_board,0,g.size,g.size,x-g.half,y-g.half)
end

function b.miniDiscs(screen,art,discs,x,y)
local j=b.MINI.scale
for o,g in ipairs(discs)do
b.miniDisc(screen,art,g.side,x+g.x*j,y+g.y*j)
end
end

local function s(play,x,y)
local g=play.flip and-1 or 1
return m.x+x*g,m.y+y*g
end

local function u(play,screen,x,y)
local g,j=k.direction(play.state.turn,play.shot.spot,play.shot.aim)
if play.flip then
g,j=-g,-j
end
for q=0,p.dots-1 do
local o=p.first+q*p.step
screen:rect(math.floor(x+g*o),math.floor(y+j*o),2,2,c(1))
end
end

local function v(play,screen,art)
local g,j=s(play,k.place(play.state.turn,play.shot.spot))
if play.step~=play.STEP_PLACE then
u(play,screen,g,j)
end
b.disc(screen,art,play.state.turn,g,j)
if play.step==play.STEP_PLACE and i.blinkOn(play.ticks)then
local o=math.floor(j+0.5)-math.floor(n.height/2)
screen:sprite(art.arrow_left,math.floor(g+0.5)-n.out-n.width+1,o,nil,nil,nil,1)
screen:sprite(art.arrow_right,math.floor(g+0.5)+n.out,o,nil,nil,nil,1)
end
end

local function w(play,screen,art,side)
local j=play.state
local g=a.top+(side-1)*a.step
b.disc(screen,art,side,d.left+a.icon+f.half,g+8)
i.text(screen,r("PlayerShort",side),d.left+a.label,g,c(1))
i.textRight(screen,tostring(j.scores[side]),d.left+d.width-a.right,g,c(1))
for q=1,j.left[side]do
local o=d.left+a.icon+1+(q-1)*a.discStep
screen:rect(o,g+a.discsTop,a.disc-1,a.disc,c(1))
if side==1 then
screen:rect(o+1,g+a.discsTop+1,a.disc-3,a.disc-2,c(4))
end
end
screen:number(k.total(j,side),d.left+d.width-a.right,g+a.discsTop,art.digits,"right",1,2)
if side==j.turn and not play.result and not j.gain then
local o,q=d.left+2,d.width-4
screen:rect(o,g-1,q,1,c(1))
screen:rect(o,g+a.height-2,q,1,c(1))
screen:rect(o,g-1,1,a.height,c(1))
screen:rect(o+q-1,g-1,1,a.height,c(1))
end
end

local function x(play,screen,centre)
i.textCentre(screen,r("Power"),centre,e.titleTop,c(1))
local g,j=d.left+e.inset,d.width-e.inset*2
screen:rect(g,e.top,j,e.height,c(1))
screen:rect(g+1,e.top+1,j-2,e.height-2,c(4))
local o=math.floor((j-4)*play.shot.power/k.POWERS)
if play.step==play.STEP_POWER and o>0 then
screen:rect(g+2,e.top+2,o,e.height-4,c(1))
end
end

function b.draw(play,screen,lines)
local g=play.game.art
local j=b.BOARD
local q=d.left+math.floor(d.width/2)
l.table(screen,g)
screen:layers(g.crokinole_board,0,j.size,j.size,m.x-j.half,m.y-j.half)
for z,o in ipairs(play.state.discs)do
local t,y=s(play,o.x,o.y)
b.disc(screen,g,o.side,t,y)
end
if play:humanToMove()then
v(play,screen,g)
end
l.paper(screen)
for o=1,2 do
w(play,screen,g,o)
end
l.rule(screen,e.rule)
x(play,screen,q)
local o={}
for z,t in ipairs(lines)do
for B,y in ipairs(screen:wrapText(t,e.width))do
o[#o+1]=y
end
end
local t=e.statusTop-2
if#o==1 then
t=e.statusTop+5
end
for y,z in ipairs(o)do
i.textCentre(screen,z,q,t+(y-1)*12,c(1))
end
end
