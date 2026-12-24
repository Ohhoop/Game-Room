-- Game Room (c) 2026 Ohhoop. All rights reserved. See LICENSE.txt.
require"GameRoom/Games/Main/Class"
require"GameRoom/Games/Main/Data/Towns"

local g=GameRoom.Main
local h=g.Towns
local s=g.TownRegions

local c={}
g.Conquest=c

c.COUNT=#h

c.STEP_PLACE="place"
c.STEP_ATTACK="attack"
c.STEP_ADVANCE="advance"
c.STEP_MOVE="move"

c.PLACE=1
c.ATTACK=2
c.ADVANCE=3
c.MOVE=4
c.DONE=5

c.ATTACK_DICE=3
c.DEFENCE_DICE=2
c.REGION_BONUS=2

local k={15,17}
local d=c.COUNT/2
local t=2
local u=3
local l=6

function c.towns(state,side)
local a=0
for b=1,c.COUNT do
if state.owner[b]==side then
a=a+1
end
end
return a
end

function c.soldiers(state,side)
local a=0
for b=1,c.COUNT do
if state.owner[b]==side then
a=a+state.soldiers[b]
end
end
return a
end

function c.regions(state,side)
local a={}
for i,b in ipairs(s)do
local e=true
for j,f in ipairs(b.towns)do
if state.owner[f]~=side then
e=false
break
end
end
if e then
a[#a+1]=b
end
end
return a
end

local function i(state,side)
state.turn=side
state.step=c.STEP_PLACE
state.bonus=c.regions(state,side)
state.left=math.max(u,math.floor(c.towns(state,side)/t))
+#state.bonus*c.REGION_BONUS
end

local function m(owner,soldiers)
local a={owner=owner,soldiers=soldiers,advance=nil,winner=nil}
i(a,1)
return a
end

function c.new(random)
local a={}
for b=1,c.COUNT do
a[b]=b
end
for b=c.COUNT,2,-1 do
local e=random:int(1,b)
a[b],a[e]=a[e],a[b]
end
local e,b={},{}
for j,f in ipairs(a)do
e[f]=1
if j>d then
e[f]=2
end
b[f]=1
end
for f=1,2 do
local n=(f-1)*d
for o=1,k[f]-d do
local j=a[n+random:int(1,d)]
b[j]=b[j]+1
end
end
return m(e,b)
end

function c.fromSetup(owner,soldiers)
local b={owner=owner,soldiers=soldiers}
for a=1,c.COUNT do
if soldiers[a]<1 then
return nil
end
end
for a=1,2 do
if c.towns(b,a)~=d or c.soldiers(b,a)~=k[a]then
return nil
end
end
return m(owner,soldiers)
end

function c.near(a,b)
for f,e in ipairs(h[a].near)do
if e==b then
return true
end
end
return false
end

function c.neighbours(state,town,side)
local a={}
for e,b in ipairs(h[town].near)do
if state.owner[b]==side then
a[#a+1]=b
end
end
return a
end

function c.ownTowns(state)
local a={}
for b=1,c.COUNT do
if state.owner[b]==state.turn then
a[#a+1]=b
end
end
return a
end

function c.sources(state,side)
local a={}
for e,b in ipairs(c.ownTowns(state))do
if state.soldiers[b]>1 and#c.neighbours(state,b,side)>0 then
a[#a+1]=b
end
end
return a
end

local function n(state,from,to)
return math.min(c.ATTACK_DICE,state.soldiers[from]-1),math.min(c.DEFENCE_DICE,state.soldiers[to])
end

local function o(random,count)
local b={}
for f=1,count do
local e=random:int(1,l)
local a=f
while a>1 and b[a-1]<e do
b[a]=b[a-1]
a=a-1
end
b[a]=e
end
return b
end

function c.throwDice(state,from,to,random)
local a,b=n(state,from,to)
return o(random,a),o(random,b)
end

local function p(dice,count)
if#dice~=count then
return false
end
for b,a in ipairs(dice)do
if a<1 or a>l or(b>1 and a>dice[b-1])then
return false
end
end
return true
end

local function j(value)
return value>=1 and value<=c.COUNT
end

local function q(state,action,side)
local a,b=action.a,action.b
return j(a)and j(b)and state.owner[a]==state.turn and state.owner[b]==side
and state.soldiers[a]>1 and c.near(a,b)
end

function c.legal(state,action)
local b,a=action.kind,state.step
if state.winner then
return false
end
if b==c.PLACE then
return a==c.STEP_PLACE and j(action.a)and state.owner[action.a]==state.turn
end
if b==c.ATTACK then
if a~=c.STEP_ATTACK or not q(state,action,3-state.turn)then
return false
end
local e,f=n(state,action.a,action.b)
return p(action.attack,e)and p(action.defence,f)
end
if b==c.ADVANCE then
return a==c.STEP_ADVANCE and action.n>=state.advance.least and action.n<=state.advance.most
end
if b==c.MOVE then
return a==c.STEP_MOVE and q(state,action,state.turn)
and action.n>=1 and action.n<state.soldiers[action.a]
end
return b==c.DONE and(a==c.STEP_ATTACK or a==c.STEP_MOVE)
end

local function e(state,from,to,count)
state.soldiers[from]=state.soldiers[from]-count
state.soldiers[to]=state.soldiers[to]+count
end

function c.losses(attack,defence)
local a,b=0,0
for f=1,math.min(#attack,#defence)do
if attack[f]>defence[f]then
b=b+1
else
a=a+1
end
end
return a,b
end

local function v(state,action)
local b,a=action.a,action.b
local w,x=c.losses(action.attack,action.defence)
state.soldiers[b]=state.soldiers[b]-w
state.soldiers[a]=state.soldiers[a]-x
if state.soldiers[a]>0 then
return false
end
state.owner[a]=state.turn
local f,r=#action.attack,state.soldiers[b]-1
if c.towns(state,state.turn)==c.COUNT then
e(state,b,a,f)
state.winner=state.turn
elseif f==r then
e(state,b,a,f)
else
state.advance={from=b,to=a,least=f,most=r}
state.step=c.STEP_ADVANCE
end
return true
end

function c.apply(state,action)
local a=action.kind
if a==c.ATTACK then
return v(state,action)
end
if a==c.PLACE then
state.soldiers[action.a]=state.soldiers[action.a]+1
state.left=state.left-1
if state.left==0 then
state.step=c.STEP_ATTACK
end
elseif a==c.ADVANCE then
e(state,state.advance.from,state.advance.to,action.n)
state.advance=nil
state.step=c.STEP_ATTACK
elseif a==c.MOVE then
e(state,action.a,action.b,action.n)
i(state,3-state.turn)
elseif state.step==c.STEP_ATTACK then
state.step=c.STEP_MOVE
else
i(state,3-state.turn)
end
return false
end
