-- Game Room (c) 2026 Ohhoop. All rights reserved. See LICENSE.txt.
require"GameRoom/Games/Main/Class"
require"GameRoom/Games/Main/Data/Roads"
require"GameRoom/Games/Main/Rules/Fugitive"

local c=GameRoom.Main
local j=c.Roads
local a=c.Fugitive

local d={}
c.FugitiveAI=d

local q={
{noise=3,trail=false},
{noise=1.8,trail=false},
{noise=1,trail=true},
{noise=0.7,trail=true},
{noise=0.15,trail=true},
}
local r={
{noise=7,sprints=false},
{noise=4,sprints=false},
{noise=2,sprints=true},
{noise=1,sprints=true},
{noise=0,sprints=true},
}
local s=3
local t=0.25
local u=0.15
local v=0.5
local w=20
local x=3

local function y(state,level)
if not level.trail and state.seenAt then
return{state.seenAt}
end
local b={}
for e=1,a.SPOTS do
if state.trail[e]then
b[#b+1]=e
end
end
return b
end

local function k(state,targets,spot)
local b,e,h=0,0,0
for n,f in ipairs(targets)do
local i=a.distance(spot,f)
local g=i
for l,m in ipairs(state.cars)do
if l~=state.car then
g=math.min(g,a.distance(m,f))
end
end
b=b+g
e=e+i
if f==spot then
h=1
end
end
return(b+e*t-h*s)/#targets
end

function d.drive(state,levelIndex,random)
local e=q[levelIndex]
local f=y(state,e)
if#f==0 then
return 0
end
local g,h=0,k(state,f,state.cars[state.car])+random:float()*e.noise
for l,i in ipairs(a.drives(state))do
local b=k(state,f,i)+random:float()*e.noise
if state.gas[state.car]<=a.TURNS-state.turn then
b=b+u
end
if b<h then
g,h=i,b
end
end
return g
end

local function z(state,from)
local b=0
for e=1,a.SPOTS do
if a.distance(from,e)<a.carDistance(state,e)then
b=b+1
end
end
return b
end

local function A(state)
local e,b={},0
for f=1,a.SPOTS do
if state.trail[f]then
for h,g in ipairs(j[f].near)do
if not e[g]then
e[g]=true
b=b+1
end
end
end
end
return math.max(1,b)
end

local function B(state,spot,hidden)
local e=a.carDistance(state,spot)
local b=z(state,spot)*v+e
if e<=1 then
b=b-w/hidden
end
return b
end

local function l(state,list,hidden,random,noise)
local e,b=nil,nil
for h,f in ipairs(list)do
local g=B(state,f,hidden)+random:float()*noise
if b==nil or g>b then
e,b=f,g
end
end
return e,b
end

function d.run(state,levelIndex,random)
local b=r[levelIndex]
local e=A(state)
if a.isSeen(state.turn)then
e=1
end
local m=a.runs(state)
local n,f=l(state,m,e,random,b.noise)
if not b.sprints or not state.sprint or state.again or f>=x then
return n,false
end
local o,g=n,f
for C,p in ipairs(m)do
local h={}
for D,i in ipairs(j[p].near)do
if a.carDistance(state,i)>0 then
h[#h+1]=i
end
end
local D,i=l(state,h,e,random,b.noise)
if i and i>g then
o,g=p,i
end
end
return o,g>f
end
