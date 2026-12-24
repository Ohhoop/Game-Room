-- Game Room (c) 2026 Ohhoop. All rights reserved. See LICENSE.txt.
require"GameRoom/Games/Main/Class"
require"GameRoom/Games/Main/Data/Towns"
require"GameRoom/Games/Main/Rules/Conquest"
require"GameRoom/Games/Main/Screens/Common"
require"GameRoom/Games/Main/Screens/Card"

local k=GameRoom.Main
local n=k.Towns
local m=k.Conquest
local g=k.Common
local o=k.Card
local c=k.ink
local t=k.gameText

local b={}
k.ConquestDraw=b

b.ROLL_TICKS=28

local h=o.LAYOUT
local a={left=4,top=9,size=101,shadow=2,plateHeight=13,platePad=3}
local f={size=13,half=6,digitTop=2,hop=2}
local q={width=9,height=6,half=4,top=13}
local e={size=12,step=14,left=13,attackTop=46,defenceTop=61,faces=6,spinTicks=4}
local j={top=6,step=17,height=16,icon=1,label=17,right=6}
local i={rule=42,top=46,step=14,hintTop=53,amountTop=52,arrow=14}
local u={rule=77,top=80,width=58}
local d={size=11,half=5,frames=3,frameTicks=3,every=9}
local w={{-10,-8},{10,8},{10,-8},{-10,8}}
local r={1,4}
local B={2,3}
local C={1,4}

function b.army(screen,art,side,count,x,y)
screen:layers(art.conquest_armies,(side-1)*f.size,f.size,f.size,x-f.half,y-f.half,r)
local l=1
if side==2 then
l=4
end
screen:number(count,x+1,y-f.digitTop,art.digits,"centre",1,l)
end

function b.map(screen,art,owner,left,top)
screen:rect(left+a.shadow,top+a.shadow,a.size,a.size,c(1))
screen:rect(left-1,top-1,a.size+2,a.size+2,c(1))
screen:layers(art.conquest_map,0,a.size,a.size,left,top)
for l=1,m.COUNT do
if owner[l]==2 then
screen:layers(art.conquest_towns,(l-1)*a.size,a.size,a.size,left,top,B)
end
end
end

function b.outline(screen,art,town,left,top)
screen:sheet(art.conquest_outlines,(town-1)*a.size,0,a.size,a.size,left,top,1,1)
end

function b.die(screen,art,value,dark,x,y)
local l=value-1
if dark then
l=l+e.faces
end
screen:layers(art.dice,l*e.size,e.size,e.size,x,y,C)
end

function b.dice(screen,art,action,ticks,left,top,gap)
for p,z in ipairs({action.attack,action.defence})do
for l,s in ipairs(z)do
local v=s
local x=0
if ticks<b.ROLL_TICKS then
local y=math.floor(ticks/e.spinTicks)
v=(s+y*(l+p)+l)%e.faces+1
x=(y+l)%2
end
b.die(screen,art,v,p==2,left+(l-1)*e.step,top+(p-1)*gap-x)
end
end
end

local function D(play,screen,art)
local l=play.hand
if play.roll then
b.outline(screen,art,play.roll.action.a,a.left,a.top)
b.outline(screen,art,play.roll.action.b,a.left,a.top)
return
end
if not play:humanToMove()then
return
end
if play.state.advance then
b.outline(screen,art,play.state.advance.from,a.left,a.top)
b.outline(screen,art,play.state.advance.to,a.left,a.top)
return
end
if l.source then
b.outline(screen,art,l.source,a.left,a.top)
end
if l.source~=l.cursor then
b.outline(screen,art,l.cursor,a.left,a.top)
end
end

local function E(play)
local l={}
if play:humanToMove()then
for s,p in ipairs(play.hand.choices)do
l[p]=true
end
end
return l
end

local function F(screen,art,x,y)
screen:layers(art.conquest_marker,0,q.width,q.height,x-q.half,y-q.top,r)
end

local function G(play,screen,art)
local s=play.state
local x=E(play)
local y=not g.blinkOn(play.ticks)
for l=1,m.COUNT do
if s.soldiers[l]>0 then
local v,p=a.left+n[l].x,a.top+n[l].y
if x[l]then
if y then
p=p-f.hop
end
F(screen,art,v,p)
end
b.army(screen,art,s.owner[l],s.soldiers[l],v,p)
end
end
end

local function z(screen,art,age,x,y)
local l=math.floor(age/d.frameTicks)
if age>=0 and l<d.frames then
screen:layers(art.conquest_blast,l*d.size,d.size,d.size,x-d.half,y-d.half,r)
end
end

local function H(play,screen,art)
if not play.roll then
return
end
local l,p=play.roll.action,play.roll.ticks
local I,J=m.losses(l.attack,l.defence)
for s,v in ipairs({l.a,l.b})do
local x,y=a.left+n[v].x,a.top+n[v].y
if p<b.ROLL_TICKS then
local K=math.floor(p/d.every)
local A=w[(K+s)%#w+1]
local L=SpiffBoy.clamp(x+A[1],a.left+d.half,a.left+a.size-d.half-1)
local M=SpiffBoy.clamp(y+A[2],a.top+d.half,a.top+a.size-d.half-1)
z(screen,art,p%d.every,L,M)
elseif(s==1 and I>0)or(s==2 and J>0)then
z(screen,art,p-b.ROLL_TICKS,x,y)
end
end
end

local function x(play)
if play.roll then
return play.roll.action.b
end
if play.state.advance then
return play.state.advance.to
end
if play:humanToMove()then
return play.hand.cursor
end
return nil
end

local function y(screen,town)
local l=n[town].name
local p=screen:textWidth(l)+a.platePad*2
local s,v=a.left+a.size-p,a.top+a.size-a.plateHeight
g.window(screen,s,v,p,a.plateHeight)
g.text(screen,l,s+a.platePad,v-1,c(1))
end

local function A(play,screen,art)
for p=1,2 do
local l=j.top+(p-1)*j.step
screen:layers(art.conquest_armies,(p-1)*f.size,f.size,f.size,h.left+4,l+j.icon,r)
g.text(screen,t("PlayerShort",p),h.left+j.label+4,l,c(1))
g.textRight(screen,tostring(m.soldiers(play.state,p)),h.left+h.width-j.right,l,c(1))
if p==play.state.turn and not play.result then
local s,v=h.left+2,h.width-4
screen:rect(s,l-1,v,1,c(1))
screen:rect(s,l+j.height-1,v,1,c(1))
screen:rect(s,l-1,1,j.height,c(1))
screen:rect(s+v-1,l-1,1,j.height,c(1))
end
end
end

local function v(screen,art,amount,centre)
g.textCentre(screen,tostring(amount.value),centre,i.amountTop,c(1))
if amount.value>amount.least then
screen:sprite(art.arrow_left,centre-i.arrow-3,i.amountTop+5,nil,nil,nil,1)
end
if amount.value<amount.most then
screen:sprite(art.arrow_right,centre+i.arrow,i.amountTop+5,nil,nil,nil,1)
end
end

local function I(play,screen,art,centre)
if play.roll then
b.dice(screen,art,play.roll.action,play.roll.ticks,h.left+e.left,e.attackTop,e.defenceTop-e.attackTop)
return
end
if play.result then
return
end
if play.state.step==m.STEP_PLACE then
for l,p in ipairs(play.state.bonus)do
local s=t(p.name).." +"..m.REGION_BONUS
g.textCentre(screen,s,centre,i.top+(l-1)*i.step,c(2))
end
return
end
if not play:humanToMove()then
return
end
if play.hand.amount then
v(screen,art,play.hand.amount,centre)
elseif not play.hand.source then
g.textCentre(screen,t("PressDone"),centre,i.hintTop,c(2))
end
end

function b.draw(play,screen,status)
local l=play.game.art
local p=h.left+math.floor(h.width/2)
o.table(screen,l)
o.paper(screen)
if play.state then
b.map(screen,l,play.state.owner,a.left,a.top)
D(play,screen,l)
G(play,screen,l)
H(play,screen,l)
local s=x(play)
if s then
y(screen,s)
end
A(play,screen,l)
o.rule(screen,i.rule)
I(play,screen,l,p)
o.rule(screen,u.rule)
end
for s,J in ipairs(screen:wrapText(status,u.width))do
g.textCentre(screen,J,p,u.top+(s-1)*screen:lineHeight(),c(1))
end
end
