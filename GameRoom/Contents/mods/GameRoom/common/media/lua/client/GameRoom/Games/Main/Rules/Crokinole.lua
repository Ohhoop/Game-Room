-- Game Room (c) 2026 Ohhoop. All rights reserved. See LICENSE.txt.
require"GameRoom/Games/Main/Class"

local v=GameRoom.Main

local a={}
v.Crokinole=a

a.RIM=48
a.START=44
a.MIDDLE=34
a.INNER=20
a.HOLE=5
a.DISC=4
a.PEG=1.5
a.PEGS=8
a.DISCS=8
a.GOAL=100
a.SPOTS=20
a.AIMS=120
a.POWERS=100
a.SPOT_ANGLE=math.pi/90
a.AIM_ANGLE=math.pi/360
a.FRICTION=0.05

local m=0.6
local n=0.044
local w=20
local x=15
local y=10
local z=5
local o=2.2
local p=1.3
local A=2
local B=0.92
local q=0.7
local r=4096
local C=0.01

local function d(value)
return math.floor(value*r+0.5)/r
end

local c={}
for b=1,a.PEGS do
local e=(b-0.5)*math.pi*2/a.PEGS
c[b]={x=d(math.cos(e)*a.INNER),y=d(math.sin(e)*a.INNER)}
end
a.pegs=c

local function s(state,first)
state.discs={}
state.holes={0,0}
state.left={a.DISCS,a.DISCS}
state.first=first
state.turn=first
state.shot=nil
state.gain=nil
end

function a.new()
local b={scores={0,0},round=1,ply=0,winner=nil,events={}}
s(b,1)
return b
end

function a.copy(state)
local e={
scores={state.scores[1],state.scores[2]},
round=state.round,
ply=state.ply,
winner=state.winner,
events={},
discs={},
holes={state.holes[1],state.holes[2]},
left={state.left[1],state.left[2]},
first=state.first,
turn=state.turn,
shot=nil,
gain=nil,
}
for f,b in ipairs(state.discs)do
e.discs[f]={side=b.side,x=b.x,y=b.y,vx=0,vy=0}
end
return e
end

local function t(side,spot)
local b=math.pi/2
if side==2 then
b=-b
end
return b+spot*a.SPOT_ANGLE
end

function a.place(side,spot)
local b=t(side,spot)
return d(math.cos(b)*a.START),d(math.sin(b)*a.START)
end

function a.direction(side,spot,aim)
local b=t(side,spot)+math.pi+aim*a.AIM_ANGLE
return d(math.cos(b)),d(math.sin(b))
end

function a.speed(power)
return m+power*n
end

function a.powerFor(distance)
local b=math.sqrt(2*a.FRICTION*distance)
return SpiffBoy.clamp(math.floor((b-m)/n+0.5),1,a.POWERS)
end

function a.legal(shot)
return math.abs(shot.spot)<=a.SPOTS and math.abs(shot.aim)<=a.AIMS
and shot.power>=1 and shot.power<=a.POWERS
end

function a.hasDisc(state,side)
for e,b in ipairs(state.discs)do
if b.side==side then
return true
end
end
return false
end

function a.shoot(state,shot)
local b=state.turn
local g,h=a.place(b,shot.spot)
local i,j=a.direction(b,shot.spot,shot.aim)
local e=a.speed(shot.power)
local f={side=b,x=g,y=h,vx=i*e,vy=j*e}
state.shot={disc=f,must=a.hasDisc(state,3-b),hit=false,fell=false}
state.discs[#state.discs+1]=f
state.left[b]=state.left[b]-1
state.ply=state.ply+1
end

local function D(state,disc)
local b=a.DISC+a.PEG
for e=1,#c do
local f,g=disc.x-c[e].x,disc.y-c[e].y
local h=f*f+g*g
if h<b*b and h>0 then
local l=math.sqrt(h)
local i,j=f/l,g/l
disc.x,disc.y=c[e].x+i*b,c[e].y+j*b
local k=disc.vx*i+disc.vy*j
if k<0 then
disc.vx=disc.vx-i*k*(1+q)
disc.vy=disc.vy-j*k*(1+q)
state.events.peg=true
end
end
end
end

local function E(state,one,two)
local h=a.DISC*2
local i,j=two.x-one.x,two.y-one.y
local k=i*i+j*j
if k>=h*h or k==0 then
return
end
local l=math.sqrt(k)
local b,e=i/l,j/l
local f=(h-l)/2
one.x,one.y=one.x-b*f,one.y-e*f
two.x,two.y=two.x+b*f,two.y+e*f
local u=(one.vx-two.vx)*b+(one.vy-two.vy)*e
if u<=0 then
return
end
local g=u*(1+B)/2
one.vx,one.vy=one.vx-b*g,one.vy-e*g
two.vx,two.vy=two.vx+b*g,two.vy+e*g
state.events.clack=true
if one.side~=two.side then
state.shot.hit=true
end
end

local function j(state,disc)
local b=disc.x*disc.x+disc.y*disc.y
if b>a.RIM*a.RIM then
disc.gone=true
state.events.out=true
return
end
if b<o*o and disc.vx*disc.vx+disc.vy*disc.vy<p*p then
disc.gone=true
state.events.hole=true
state.holes[disc.side]=state.holes[disc.side]+1
if state.shot.disc==disc then
state.shot.fell=true
end
end
end

local function h(discs)
for b=#discs,1,-1 do
if discs[b].gone then
table.remove(discs,b)
end
end
end

local function g(disc)
return disc.vx~=0 or disc.vy~=0
end

local function k(state,part)
local b=state.discs
for f=1,#b do
local e=b[f]
e.x,e.y=e.x+e.vx*part,e.y+e.vy*part
end
for e=1,#b do
local f=b[e]
for i=e+1,#b do
if g(f)or g(b[i])then
E(state,f,b[i])
end
end
end
for e=1,#b do
if g(b[e])then
D(state,b[e])
j(state,b[e])
end
end
h(b)
end

local function l(disc)
local b=math.sqrt(disc.vx*disc.vx+disc.vy*disc.vy)
if b<=a.FRICTION then
disc.vx,disc.vy=0,0
return
end
local e=(b-a.FRICTION)/b
disc.vx,disc.vy=disc.vx*e,disc.vy*e
end

function a.step(state)
local b=state.events
b.clack,b.peg,b.out,b.hole=false,false,false,false
local e=0
for i,f in ipairs(state.discs)do
e=math.max(e,f.vx*f.vx+f.vy*f.vy)
end
if e==0 then
return false
end
local f=math.ceil(math.sqrt(e)/A)
for i=1,f do
k(state,1/f)
end
for u,i in ipairs(state.discs)do
l(i)
end
return true
end

function a.points(disc)
local b=math.sqrt(disc.x*disc.x+disc.y*disc.y)+a.DISC
if b<=a.INNER then
return x
end
if b<=a.MIDDLE then
return y
end
return z
end

function a.total(state,side)
local b=state.holes[side]*w
for f,e in ipairs(state.discs)do
if e.side==side then
b=b+a.points(e)
end
end
return b
end

local function u(state)
local e,f=a.total(state,1),a.total(state,2)
local b=1
if f>e then
b=2
end
state.gain={side=b,points=math.abs(e-f)}
state.scores[b]=state.scores[b]+state.gain.points
if state.scores[b]>=a.GOAL then
state.winner=b
end
end

function a.settle(state)
local b=state.shot
local f=b.must and not b.hit
if f then
b.disc.gone=true
if b.fell then
state.holes[b.disc.side]=state.holes[b.disc.side]-1
end
end
local i=a.RIM-a.DISC+C
for F,e in ipairs(state.discs)do
if e.x*e.x+e.y*e.y>i*i then
e.gone=true
end
end
h(state.discs)
state.shot=nil
state.turn=3-state.turn
if state.left[1]==0 and state.left[2]==0 then
u(state)
end
return f
end

function a.nextRound(state)
state.round=state.round+1
s(state,3-state.first)
end
