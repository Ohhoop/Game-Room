-- Game Room (c) 2026 Ohhoop. All rights reserved. See LICENSE.txt.
require"GameRoom/Games/Main/Class"
require"GameRoom/Games/Main/Rules/Cards"

local m=GameRoom.Main
local b=m.Cards

local a={}
m.Cribbage=a

a.GOAL=121
a.DEALT=6
a.GIVEN=2
a.HELD=4
a.LIMIT=31
a.FIFTEEN=15
a.GO=0

a.PHASE_IDLE="idle"
a.PHASE_GIVE="give"
a.PHASE_STARTER="starter"
a.PHASE_PLAY="play"
a.PHASE_COUNT="count"
a.PHASE_DONE="done"

a.KINDS={"Fifteens","Runs","PairPoints","FlushPoints","Jack"}
a.KIND_LAST="Last"
a.KIND_LIMIT="Limit"
a.KIND_JACK="Jack"

local q=10
local r=2
local n=2
local s=2
local t=2
local o=3
local h=3

function a.order(card)
local c=b.rank(card)
if c==b.ACE then
return 1
end
return c
end

function a.worth(card)
return math.min(a.order(card),q)
end

function a.new()
return{
scores={0,0},
backs={0,0},
dealer=2,
deal=0,
ply=0,
phase=a.PHASE_IDLE,
hands={},
left={0,0},
laid={{},{}},
crib={},
given={false,false},
starter=nil,
run={},
count=0,
passed={false,false},
last=nil,
turn=nil,
step=0,
winner=nil,
}
end

local function f(state,side,points)
if points==0 or state.winner then
return
end
state.backs[side]=state.scores[side]
state.scores[side]=math.min(a.GOAL,state.scores[side]+points)
if state.scores[side]==a.GOAL then
state.winner=side
state.phase=a.PHASE_DONE
end
end

function a.deal(state,hands)
state.deal=state.deal+1
state.dealer=3-state.dealer
state.hands=hands
state.left={a.HELD,a.HELD}
state.laid={{},{}}
state.crib={}
state.given={false,false}
state.starter=nil
state.run={}
state.count=0
state.passed={false,false}
state.last=nil
state.turn=nil
state.step=0
state.phase=a.PHASE_GIVE
end

local function d(list,card)
for c,e in ipairs(list)do
if e==card then
return c
end
end
return nil
end

function a.canGive(state,side,cards)
if state.phase~=a.PHASE_GIVE or state.given[side]then
return false
end
local c=state.hands[side]
if c==nil then
return true
end
return cards[1]~=cards[2]and d(c,cards[1])~=nil and d(c,cards[2])~=nil
end

function a.give(state,side,cards)
local c=state.hands[side]
if c then
for g,e in ipairs(cards)do
table.remove(c,d(c,e))
state.crib[#state.crib+1]=e
end
end
state.given[side]=true
if state.given[3-side]then
state.phase=a.PHASE_STARTER
end
end

function a.canStart(state,card)
local c={}
for i,e in pairs(state.hands)do
for j,g in ipairs(e)do
c[g]=true
end
end
for g,e in ipairs(state.crib)do
c[e]=true
end
return state.phase==a.PHASE_STARTER and b.fresh({card},c)
end

function a.turnStarter(state,card)
state.starter=card
state.turn=3-state.dealer
state.phase=a.PHASE_PLAY
if b.rank(card)==b.JACK then
f(state,state.dealer,t)
return true
end
return false
end

function a.playable(state,side)
local c={}
for g,e in ipairs(state.hands[side])do
if state.count+a.worth(e)<=a.LIMIT then
c[#c+1]=e
end
end
return c
end

local function u(state,card)
return card==state.starter or d(state.laid[1],card)~=nil or d(state.laid[2],card)~=nil
end

function a.legal(state,card)
if state.phase~=a.PHASE_PLAY or card<0 or card>b.COUNT then
return false
end
local c=state.hands[state.turn]
if card==a.GO then
return c==nil or#a.playable(state,state.turn)==0
end
if state.count+a.worth(card)>a.LIMIT or u(state,card)then
return false
end
return c==nil or d(c,card)~=nil
end

local function v(run)
local e,c=b.rank(run[#run]),1
while run[#run-c]and b.rank(run[#run-c])==e do
c=c+1
end
return c*(c-1)
end

local function w(run)
local k=0
for e=o,#run do
local g,i,l,j=b.RANKS,1,{},false
for p=#run-e+1,#run do
local c=a.order(run[p])
j=j or l[c]==true
l[c]=true
g,i=math.min(g,c),math.max(i,c)
end
if not j and i-g==e-1 then
k=e
end
end
return k
end

function a.playPoints(run,count,card)
local c={}
for e,g in ipairs(run)do
c[e]=g
end
c[#c+1]=card
local j=count+a.worth(card)
local g,i={},0
local function e(kind,points)
if points>0 then
g[#g+1]={kind=kind,points=points}
i=i+points
end
end
e("Runs",w(c))
e("PairPoints",v(c))
if j==a.FIFTEEN then
e("Fifteens",n)
elseif j==a.LIMIT then
e(a.KIND_LIMIT,s)
end
return g,i
end

local function x(state,parts)
local c=state.last
if state.count<a.LIMIT then
parts[#parts+1]={kind=a.KIND_LAST,points=1}
f(state,c,1)
end
state.count=0
state.run={}
state.passed={false,false}
if state.winner then
return
end
state.turn=3-c
if state.left[state.turn]==0 then
state.turn=c
end
if state.left[1]+state.left[2]==0 then
state.turn=nil
state.phase=a.PHASE_COUNT
end
end

local function i(state,side)
return state.passed[side]or state.left[side]==0
end

function a.play(state,card)
local c=state.turn
local g=3-c
local e={}
state.ply=state.ply+1
if card==a.GO then
state.passed[c]=true
else
local j
e,j=a.playPoints(state.run,state.count,card)
if state.hands[c]then
table.remove(state.hands[c],d(state.hands[c],card))
end
state.run[#state.run+1]=card
state.count=state.count+a.worth(card)
state.laid[c][#state.laid[c]+1]=card
state.left[c]=state.left[c]-1
state.last=c
f(state,c,j)
if state.winner then
return c,e,nil
end
end
local j=state.last
if state.count==a.LIMIT or(i(state,c)and i(state,g))then
local k,l=state.run,state.count
x(state,e)
return j,e,{cards=k,count=l}
end
if not i(state,g)then
state.turn=g
end
return j,e,nil
end

local function j(cards,place,sum)
if sum==a.FIFTEEN then
return 1
end
if sum>a.FIFTEEN or place>#cards then
return 0
end
return j(cards,place+1,sum+a.worth(cards[place]))+j(cards,place+1,sum)
end

local function y(counts)
local c,e,g=0,1,0
for l=1,b.RANKS+1 do
local k=counts[l]or 0
if k>0 then
c=c+1
e=e*k
else
if c>=o then
g=c*e
end
c,e=0,1
end
end
return g
end

local function z(hand,starter,crib)
local c=b.suit(hand[1])
for e=2,#hand do
if b.suit(hand[e])~=c then
return 0
end
end
if b.suit(starter)==c then
return#hand+1
end
if crib then
return 0
end
return#hand
end

function a.countHand(hand,starter,crib)
local e={hand[1],hand[2],hand[3],hand[4],starter}
local g={}
local k,p=0,0
for c=1,#e do
local l=a.order(e[c])
k=k+(g[l]or 0)
g[l]=(g[l]or 0)+1
if c<=#hand and b.rank(e[c])==b.JACK and b.suit(e[c])==b.suit(starter)then
p=1
end
end
local c={
j(e,1,0)*n,y(g),k*r,z(hand,starter,crib),p,
}
return c,c[1]+c[2]+c[3]+c[4]+c[5]
end

function a.canBeCrib(state,cards)
local c={[state.starter]=true}
for e=1,2 do
for k,g in ipairs(state.laid[e])do
c[g]=true
end
end
if not b.fresh(cards,c)then
return false
end
for g,e in ipairs(state.crib)do
if d(cards,e)==nil then
return false
end
end
return true
end

function a.countNext(state)
if state.step==h then
state.phase=a.PHASE_IDLE
return nil
end
state.step=state.step+1
local c=state.dealer
if state.step==1 then
c=3-state.dealer
end
local e=state.step==h
local g=state.laid[c]
if e then
g=state.crib
end
local l,k=a.countHand(g,state.starter,e)
f(state,c,k)
return{side=c,cards=g,crib=e,points=l,sum=k}
end

function a.cribNext(state)
return state.step==h-1
end
