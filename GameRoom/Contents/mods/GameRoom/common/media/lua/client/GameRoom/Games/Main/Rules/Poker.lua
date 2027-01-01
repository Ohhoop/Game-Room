-- Game Room (c) 2026 Ohhoop. All rights reserved. See LICENSE.txt.
require"GameRoom/Games/Main/Class"
require"GameRoom/Games/Main/Rules/Cards"

local r=GameRoom.Main
local i=r.Cards

local f={}
r.Poker=f

f.BOARD=5
f.LEAST_PLAYERS=2
f.MOST_PLAYERS=4
f.CHIPS=200
f.UNIT=5

f.FOLD=1
f.CALL=2
f.RAISE=3

f.PHASE_IDLE="idle"
f.PHASE_BET="bet"
f.PHASE_STREET="street"
f.PHASE_SHOW="show"
f.PHASE_DONE="done"

f.HAND_KEYS={
"HighCard","Pair","TwoPairs","ThreeKind","Straight","Flush","FullHouse","FourKind","StraightFlush","RoyalFlush",
}

local k=14
local y=1
local p=2
local z=4
local h=15
local A,B,C,D,E,F,G,H,s,I=1,2,3,4,5,6,7,8,9,10
local t=h*h*h*h*h
local u={5,10,15,25,40,60,100,150,200}
local J=5
local K=3

local function v(present)
local a=0
for b=k,p,-1 do
if present[b]then
a=a+1
if a==5 then
return b+4
end
else
a=0
end
end
if a==4 and present[k]then
return y+4
end
return nil
end

local function g(class,a,b,c,d,e)
return class*t+((((a or 0)*h+(b or 0))*h+(c or 0))*h+(d or 0))*h+(e or 0)
end

local function d(counts,needed,one,two)
local a={}
for b=k,p,-1 do
if counts[b]and b~=one and b~=two then
a[#a+1]=b
if#a==needed then
break
end
end
end
return a
end

local function L(cards,suit)
local b={}
for a=1,#cards do
if i.suit(cards[a])==suit then
b[i.rank(cards[a])]=1
end
end
local c=v(b)
if c==k then
return g(I)
end
if c then
return g(s,c)
end
local a=d(b,5)
return g(F,a[1],a[2],a[3],a[4],a[5])
end

function f.value(cards)
local a,q={},{0,0,0,0}
for b=1,#cards do
local c,e=i.rank(cards[b]),i.suit(cards[b])
a[c]=(a[c]or 0)+1
q[e]=q[e]+1
end
local e=nil
for b=1,z do
if q[b]>=5 then
e=L(cards,b)
end
end
if e and e>=g(s)then
return e
end
local l,c,o,b,m=nil,nil,nil,nil,nil
for j=k,p,-1 do
local n=a[j]
if n==4 then
l=l or j
elseif n==3 and not c then
c=j
elseif n==3 then
o=o or j
elseif n==2 and not b then
b=j
elseif n==2 then
m=m or j
end
end
if l then
return g(H,l,d(a,1,l)[1])
end
if c and(o or b)then
return g(G,c,math.max(o or 0,b or 0))
end
if e then
return e
end
local n=v(a)
if n then
return g(E,n)
end
if c then
local j=d(a,2,c)
return g(D,c,j[1],j[2])
end
if m then
return g(C,b,m,d(a,1,b,m)[1])
end
if b then
local j=d(a,3,b)
return g(B,b,j[1],j[2],j[3])
end
local j=d(a,5)
return g(A,j[1],j[2],j[3],j[4],j[5])
end

function f.class(value)
return math.floor(value/t)
end

function f.holding(cards,board)
local a={cards[1],cards[2]}
for c,b in ipairs(board)do
a[#a+1]=b
end
return f.class(f.value(a))
end

function f.bestCards(cards)
local e=f.value(cards)
for b=1,#cards-1 do
for j=b+1,#cards do
local a={}
for c,l in ipairs(cards)do
if c~=b and c~=j then
a[#a+1]=l
end
end
if f.value(a)==e then
local c={}
for m,l in ipairs(a)do
c[l]=true
end
return c
end
end
end
return{}
end

function f.new(players)
local a={
players=players,
stacks={},
dealer=players,
hand=0,
ply=0,
current=0,
raise=0,
turn=nil,
wins=nil,
values=nil,
phase=f.PHASE_IDLE,
cards={},
board={},
bets={},
paid={},
folded={},
acted={},
winner=nil,
}
for b=1,players do
a.stacks[b]=f.CHIPS
a.bets[b]=0
a.paid[b]=0
a.folded[b]=false
end
return a
end

local function b(state,seat,accepts)
for c=1,state.players do
local a=(seat-1+c)%state.players+1
if accepts(a)then
return a
end
end
return nil
end

local function c(state,accepts)
local a=0
for e=1,state.players do
if accepts(e)then
a=a+1
end
end
return a
end

function f.inHand(state,seat)
return not state.folded[seat]
end

function f.smallBlind(state)
local a=math.floor((state.hand-1)/J)+1
return u[math.min(a,#u)]
end

local function l(state,seat,amount)
local a=math.min(amount,state.stacks[seat])
state.stacks[seat]=state.stacks[seat]-a
state.bets[seat]=state.bets[seat]+a
state.paid[seat]=state.paid[seat]+a
end

function f.pot(state)
local a=0
for e=1,state.players do
a=a+state.paid[e]
end
return a
end

function f.toCall(state,seat)
return math.min(state.current-state.bets[seat],state.stacks[seat])
end

function f.raiseRange(state,seat)
local a=state.bets[seat]+state.stacks[seat]
if a<=state.current then
return nil
end
local e=c(state,function(other)return other~=seat and not state.folded[other]and state.stacks[other]>0 end)
if e==0 then
return nil
end
return math.min(state.current+state.raise,a),a
end

local function n(state,from)
if c(state,function(seat)return not state.folded[seat]end)==1 then
state.turn=nil
state.phase=f.PHASE_DONE
return
end
local e=c(state,function(seat)return not state.folded[seat]and state.stacks[seat]>0 end)
local a=b(state,from,function(seat)
local a=state.bets[seat]<state.current
return not state.folded[seat]and state.stacks[seat]>0 and(a or(not state.acted[seat]and e>1))
end)
state.turn=a
if a then
state.phase=f.PHASE_BET
return
end
state.phase=f.PHASE_STREET
if#state.board==f.BOARD then
state.phase=f.PHASE_SHOW
end
end

function f.deal(state,cards)
local function a(seat)
return state.stacks[seat]>0
end
state.hand=state.hand+1
state.dealer=b(state,state.dealer,a)
state.cards=cards
state.board={}
state.wins,state.values=nil,nil
for e=1,state.players do
state.bets[e]=0
state.paid[e]=0
state.folded[e]=not a(e)
state.acted[e]=false
end
local j=b(state,state.dealer,a)
if c(state,a)==2 then
j=state.dealer
end
local m=b(state,j,a)
local e=f.smallBlind(state)
l(state,j,e)
l(state,m,e*2)
state.current=e*2
state.raise=e*2
n(state,m)
end

function f.legal(state,action)
if state.phase~=f.PHASE_BET then
return false
end
if action.kind~=f.RAISE then
return action.kind==f.FOLD or action.kind==f.CALL
end
local a,e=f.raiseRange(state,state.turn)
return a~=nil and action.n>=a and action.n<=e and(action.n%f.UNIT==0 or action.n==e)
end

function f.act(state,action)
local a=state.turn
state.ply=state.ply+1
if action.kind==f.FOLD then
state.folded[a]=true
elseif action.kind==f.CALL then
l(state,a,f.toCall(state,a))
else
l(state,a,action.n-state.bets[a])
state.raise=math.max(state.raise,action.n-state.current)
state.current=action.n
for e=1,state.players do
state.acted[e]=false
end
end
state.acted[a]=true
n(state,a)
end

function f.streetSize(state)
if#state.board==0 then
return K
end
return 1
end

local function o(state)
local a={}
for j,e in ipairs(state.board)do
a[e]=true
end
for m,e in pairs(state.cards)do
for q,j in ipairs(e)do
a[j]=true
end
end
return a
end

function f.canLay(state,cards)
return#cards==f.streetSize(state)and i.fresh(cards,o(state))
end

function f.canShow(state,seat,cards)
local a=state.cards[seat]
if a then
return cards[1]==a[1]and cards[2]==a[2]
end
return i.fresh(cards,o(state))
end

function f.street(state,cards)
for e,a in ipairs(cards)do
state.board[#state.board+1]=a
end
for a=1,state.players do
state.bets[a]=0
state.acted[a]=false
end
state.current=0
state.raise=f.smallBlind(state)*2
n(state,state.dealer)
end

local function q(state)
local e,a,j=0,0,nil
for w=1,state.players do
local m=state.paid[w]
if m>e then
e,a,j=m,e,w
elseif m>a then
a=m
end
end
if j and e>a then
state.paid[j]=a
state.stacks[j]=state.stacks[j]+e-a
end
end

local function w(left,level)
local a=0
for m,e in ipairs(left)do
local j=math.min(e,level)
left[m]=e-j
a=a+j
end
return a
end

local function M(state,amount,winning,count,wins)
local m=math.floor(amount/f.UNIT)
local x=math.floor(m/count)
local e=m-x*count
local a=state.dealer
for N=1,count do
a=b(state,a,function(other)return winning[other]end)
local j=x
if e>0 then
j=j+1
e=e-1
end
wins[a]=(wins[a]or 0)+j*f.UNIT
end
end

local function N(state,left,values)
local j,m,e=-1,{},0
for a=1,state.players do
if left[a]>0 and not state.folded[a]then
if values[a]>j then
j,m,e=values[a],{},0
end
if values[a]==j then
m[a]=true
e=e+1
end
end
end
return m,e
end

local function m(state,left)
local a=nil
for e=1,state.players do
if left[e]>0 and not state.folded[e]and(a==nil or left[e]<a)then
a=left[e]
end
end
return a
end

local function O(state,values)
local j,a={},{}
for e=1,state.players do
a[e]=state.paid[e]
end
local e=m(state,a)
local x=0
while e do
local P,Q=N(state,a,values)
local R=w(a,e)
e=m(state,a)
if e==nil then
x=w(a,f.CHIPS*f.MOST_PLAYERS)
end
M(state,R+x,P,Q,j)
end
return j
end

local function x(state,wins)
state.wins=wins
local e,j=0,nil
for a=1,state.players do
state.stacks[a]=state.stacks[a]+(wins[a]or 0)
state.bets[a]=0
if state.stacks[a]>0 then
e=e+1
j=a
end
end
if e==1 then
state.winner=j
end
end

function f.payLast(state)
q(state)
local a=b(state,state.dealer,function(seat)return not state.folded[seat]end)
x(state,{[a]=f.pot(state)})
end

function f.show(state)
q(state)
local e={}
for a=1,state.players do
if not state.folded[a]then
local j={state.cards[a][1],state.cards[a][2]}
for Q,P in ipairs(state.board)do
j[#j+1]=P
end
e[a]=f.value(j)
end
end
state.values=e
state.phase=f.PHASE_DONE
x(state,O(state,e))
end

function f.topWinner(state)
local a=nil
for e=1,state.players do
local j=state.wins[e]or 0
if j>0 and(a==nil or j>state.wins[a])then
a=e
end
end
local e=c(state,function(seat)
return state.values~=nil and(state.wins[seat]or 0)>0 and state.values[seat]==state.values[a]
end)
return a,e>1
end
