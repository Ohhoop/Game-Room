-- Game Room (c) 2026 Ohhoop. All rights reserved. See LICENSE.txt.
require"GameRoom/Games/Main/Class"
require"GameRoom/Games/Main/Data/Roads"

local g=GameRoom.Main
local e=g.Roads

local c={}
g.Fugitive=c

c.SPOTS=#e
c.CARS=3
c.TURNS=12
c.SEEN_EVERY=3
c.GAS=6
c.START_DISTANCE=3

c.RUNNER=1
c.POLICE=2

local function k(start)
local a,b,d={[start]=0},{start},1
while d<=#b do
local h=b[d]
d=d+1
for i,f in ipairs(e[h].near)do
if a[f]==nil then
a[f]=a[h]+1
b[#b+1]=f
end
end
end
return a
end

local d={}
for a=1,c.SPOTS do
d[a]=k(a)
end

function c.distance(a,b)
return d[a][b]
end

function c.carDistance(state,spot)
local a=c.SPOTS
for f,b in ipairs(state.cars)do
a=math.min(a,d[spot][b])
end
return a
end

local function l(state,spot)
for b,a in ipairs(state.cars)do
if a==spot then
return true
end
end
return false
end

local function b(state,spot)
local a={}
for h,f in ipairs(e[spot].near)do
if not l(state,f)then
a[#a+1]=f
end
end
return a
end

local function f(state)
local a={}
for h=1,c.SPOTS do
if c.carDistance(state,h)>=c.START_DISTANCE then
a[#a+1]=h
end
end
return a
end

function c.fromCars(cars)
if#cars~=c.CARS then
return nil
end
for h,a in ipairs(cars)do
if a<1 or a>c.SPOTS then
return nil
end
for i=1,h-1 do
if cars[i]==a then
return nil
end
end
end
local a={
cars=cars,gas={},runner=nil,turn=1,side=c.RUNNER,car=1,
sprint=true,again=false,seenAt=nil,seenTurn=nil,winner=nil,trail={},
}
for h=1,c.CARS do
a.gas[h]=c.GAS
end
local h=f(a)
if#h==0 then
return nil
end
for j,i in ipairs(h)do
a.trail[i]=true
end
return a
end

function c.new(random)
local a
repeat
a=c.fromCars({random:int(1,c.SPOTS),random:int(1,c.SPOTS),random:int(1,c.SPOTS)})
until a
local h=f(a)
a.runner=h[random:int(1,#h)]
return a
end

function c.runs(state)
return b(state,state.runner)
end

function c.drives(state)
if state.gas[state.car]==0 then
return{}
end
return b(state,state.cars[state.car])
end

local function h(list,spot)
for i,a in ipairs(list)do
if a==spot then
return true
end
end
return false
end

function c.canRun(state,spot,twice)
return state.winner==nil and state.side==c.RUNNER and h(c.runs(state),spot)
and not(twice and(state.again or not state.sprint))
end

function c.canDrive(state,spot)
return state.winner==nil and state.side==c.POLICE and(spot==0 or h(c.drives(state),spot))
end

function c.isSeen(turn)
return turn%c.SEEN_EVERY==0
end

local function a(state)
local i={}
for j=1,c.SPOTS do
if state.trail[j]then
for n,m in ipairs(b(state,j))do
i[m]=true
end
end
end
state.trail=i
end

local function i(state,spot)
state.again=false
if c.isSeen(state.turn)then
state.seenAt,state.seenTurn=spot,state.turn
state.trail={[spot]=true}
end
state.side=c.POLICE
state.car=1
end

function c.run(state,spot,twice)
state.runner=spot
a(state)
if twice then
state.sprint=false
state.again=true
if#c.runs(state)>0 then
return
end
end
i(state,spot)
end

function c.hearRun(state,twice,spot)
a(state)
if twice then
state.sprint=false
a(state)
end
i(state,spot)
end

local function j(state)
for n,m in ipairs(state.gas)do
if m>0 then
return false
end
end
return true
end

local function m(state)
if state.turn==c.TURNS or j(state)then
state.winner=c.RUNNER
return
end
state.turn=state.turn+1
state.side=c.RUNNER
if state.runner and#c.runs(state)==0 then
state.winner=c.POLICE
end
end

function c.drive(state,spot,arrested)
if spot>0 then
state.cars[state.car]=spot
state.gas[state.car]=state.gas[state.car]-1
state.trail[spot]=nil
end
if arrested or(state.runner and state.runner==spot)then
state.winner=c.POLICE
return
end
if state.car<c.CARS then
state.car=state.car+1
return
end
m(state)
end
