-- Game Room (c) 2026 Ohhoop. All rights reserved. See LICENSE.txt.
require"GameRoom/Games/Main/Class"
require"GameRoom/Games/Main/Data/Towns"
require"GameRoom/Games/Main/Rules/Conquest"

local d=GameRoom.Main
local m=d.Towns
local n=d.TownRegions
local a=d.Conquest

local i={}
d.ConquestAI=i

local o={
{noise=8,edge=2,region=0,splits=false,moves=false},
{noise=5,edge=2,region=1,splits=false,moves=false},
{noise=3,edge=1,region=2,splits=false,moves=true},
{noise=1,edge=1,region=3,splits=true,moves=true},
{noise=0,edge=1,region=4,splits=true,moves=true},
}

local function f(state,town,side)
local b=0
for e,c in ipairs(a.neighbours(state,town,side))do
b=b+state.soldiers[c]
end
return b
end

local function j(state,town,side)
for h,c in ipairs(n)do
local e,b=false,0
for k,g in ipairs(c.towns)do
if g==town then
e=true
elseif state.owner[g]==side then
b=b+1
end
end
if e then
return b,#c.towns-1
end
end
error("GameRoom: a town of Conquest is in no region")
end

local function k(state,town,level)
local e,c=j(state,town,state.turn)
local b=e/c
if e==c then
b=b+1
end
if j(state,town,3-state.turn)==c then
b=b+1
end
return b*level.region
end

local function g(list,random,noise,score)
local c,b=nil,nil
for l,e in ipairs(list)do
local h=score(e)+random:float()*noise
if b==nil or h>b then
c,b=e,h
end
end
return c,b
end

local function p(state,random,level)
local b=3-state.turn
local c=g(a.ownTowns(state),random,level.noise,function(own)
local c=a.neighbours(state,own,b)
if#c==0 then
return-100
end
local l,e=g(c,random,0,function(target)
return k(state,target,level)-state.soldiers[target]
end)
local h=f(state,own,b)-state.soldiers[own]
return e+math.min(h,state.soldiers[own])/2
end)
return{kind=a.PLACE,a=c}
end

local function q(state,random,level)
local e=3-state.turn
local b={}
for l,c in ipairs(a.sources(state,e))do
for r,h in ipairs(a.neighbours(state,c,e))do
if state.soldiers[c]-state.soldiers[h]>level.edge then
b[#b+1]={c,h}
end
end
end
if#b==0 then
return{kind=a.DONE}
end
local c=g(b,random,level.noise,function(pair)
return state.soldiers[pair[1]]-state.soldiers[pair[2]]+k(state,pair[2],level)
end)
return{kind=a.ATTACK,a=c[1],b=c[2]}
end

local function r(state,level)
local b=state.advance
local c=b.most
local e=3-state.turn
if level.splits then
local h=f(state,b.from,e)
local l=f(state,b.to,e)
if h>0 then
c=math.floor(b.most*l/(l+h))
end
end
return{kind=a.ADVANCE,n=math.max(b.least,math.min(b.most,c))}
end

local function s(state)
local c,b={},{}
for e=1,a.COUNT do
if state.owner[e]~=state.turn then
c[e]=0
b[#b+1]=e
end
end
local e=1
while e<=#b do
local l=b[e]
e=e+1
for t,h in ipairs(m[l].near)do
if c[h]==nil then
c[h]=c[l]+1
b[#b+1]=h
end
end
end
return c
end

local function t(state,level)
if not level.moves then
return{kind=a.DONE}
end
local e=s(state)
local b,h=nil,nil
for u,c in ipairs(a.sources(state,state.turn))do
if e[c]>1 and(b==nil or state.soldiers[c]>state.soldiers[b])then
for v,l in ipairs(a.neighbours(state,c,state.turn))do
if e[l]<e[c]then
b,h=c,l
end
end
end
end
if b==nil then
return{kind=a.DONE}
end
return{kind=a.MOVE,a=b,b=h,n=state.soldiers[b]-1}
end

function i.choose(state,levelIndex,random)
local b=o[levelIndex]
if state.step==a.STEP_PLACE then
return p(state,random,b)
end
if state.step==a.STEP_ATTACK then
return q(state,random,b)
end
if state.step==a.STEP_ADVANCE then
return r(state,b)
end
return t(state,b)
end
