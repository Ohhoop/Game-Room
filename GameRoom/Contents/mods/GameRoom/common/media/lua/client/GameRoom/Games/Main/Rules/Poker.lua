-- Game Room (c) 2026 Ohhoop. All rights reserved. See LICENSE.txt.
require"GameRoom/Games/Main/Class"
require"GameRoom/Games/Main/Rules/Cards"

local r=GameRoom.Main
local n=r.Cards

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

local j=14
local x=1
local p=2
local y=4
local h=15
local z,A,B,C,D,E,F,G,s,H=1,2,3,4,5,6,7,8,9,10
local t=h*h*h*h*h
local u={5,10,15,25,40,60,100,150,200}
local I=5
local J=3

local function v(present)
local a=0
for b=j,p,-1 do
if present[b]then
a=a+1
if a==5 then
return b+4
end
else
a=0
end
end
if a==4 and present[j]then
return x+4
end
return nil
end

local function g(class,a,b,c,d,e)
return class*t+((((a or 0)*h+(b or 0))*h+(c or 0))*h+(d or 0))*h+(e or 0)
end

local function d(counts,needed,one,two)
local a={}
for b=j,p,-1 do
if counts[b]and b~=one and b~=two then
a[#a+1]=b
if#a==needed then
break
end
end
end
return a
end

local function K(cards,suit)
local b={}
for a=1,#cards do
if n.suit(cards[a])==suit then
b[n.rank(cards[a])]=1
end
end
local c=v(b)
if c==j then
return g(H)
end
if c then
return g(s,c)
end
local a=d(b,5)
return g(E,a[1],a[2],a[3],a[4],a[5])
end

function f.value(cards)
local a,q={},{0,0,0,0}
for b=1,#cards do
local c,e=n.rank(cards[b]),n.suit(cards[b])
a[c]=(a[c]or 0)+1
q[e]=q[e]+1
end
local e=nil
for b=1,y do
if q[b]>=5 then
e=K(cards,b)
end
end
if e and e>=g(s)then
return e
end
local k,c,o,b,l=nil,nil,nil,nil,nil
for i=j,p,-1 do
local m=a[i]
if m==4 then
k=k or i
elseif m==3 and not c then
c=i
elseif m==3 then
o=o or i
elseif m==2 and not b then
b=i
elseif m==2 then
l=l or i
end
end
if k then
return g(G,k,d(a,1,k)[1])
end
if c and(o or b)then
return g(F,c,math.max(o or 0,b or 0))
end
if e then
return e
end
local m=v(a)
if m then
return g(D,m)
end
if c then
local i=d(a,2,c)
return g(C,c,i[1],i[2])
end
if l then
return g(B,b,l,d(a,1,b,l)[1])
end
if b then
local i=d(a,3,b)
return g(A,b,i[1],i[2],i[3])
end
local i=d(a,5)
return g(z,i[1],i[2],i[3],i[4],i[5])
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
for i=b+1,#cards do
local a={}
for c,k in ipairs(cards)do
if c~=b and c~=i then
a[#a+1]=k
end
end
if f.value(a)==e then
local c={}
for l,k in ipairs(a)do
c[k]=true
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
local a=math.floor((state.hand-1)/I)+1
return u[math.min(a,#u)]
end

local function k(state,seat,amount)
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

local function m(state,from)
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
local i=b(state,state.dealer,a)
if c(state,a)==2 then
i=state.dealer
end
local l=b(state,i,a)
local e=f.smallBlind(state)
k(state,i,e)
k(state,l,e*2)
state.current=e*2
state.raise=e*2
m(state,l)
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
k(state,a,f.toCall(state,a))
else
k(state,a,action.n-state.bets[a])
state.raise=math.max(state.raise,action.n-state.current)
state.current=action.n
for e=1,state.players do
state.acted[e]=false
end
end
state.acted[a]=true
m(state,a)
end

function f.streetSize(state)
if#state.board==0 then
return J
end
return 1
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
m(state,state.dealer)
end

local function o(state)
local e,a,i=0,0,nil
for q=1,state.players do
local l=state.paid[q]
if l>e then
e,a,i=l,e,q
elseif l>a then
a=l
end
end
if i and e>a then
state.paid[i]=a
state.stacks[i]=state.stacks[i]+e-a
end
end

local function q(left,level)
local a=0
for l,e in ipairs(left)do
local i=math.min(e,level)
left[l]=e-i
a=a+i
end
return a
end

local function L(state,amount,winning,count,wins)
local l=math.floor(amount/f.UNIT)
local w=math.floor(l/count)
local e=l-w*count
local a=state.dealer
for M=1,count do
a=b(state,a,function(other)return winning[other]end)
local i=w
if e>0 then
i=i+1
e=e-1
end
wins[a]=(wins[a]or 0)+i*f.UNIT
end
end

local function M(state,left,values)
local i,l,e=-1,{},0
for a=1,state.players do
if left[a]>0 and not state.folded[a]then
if values[a]>i then
i,l,e=values[a],{},0
end
if values[a]==i then
l[a]=true
e=e+1
end
end
end
return l,e
end

local function l(state,left)
local a=nil
for e=1,state.players do
if left[e]>0 and not state.folded[e]and(a==nil or left[e]<a)then
a=left[e]
end
end
return a
end

local function N(state,values)
local i,a={},{}
for e=1,state.players do
a[e]=state.paid[e]
end
local e=l(state,a)
local w=0
while e do
local O,P=M(state,a,values)
local Q=q(a,e)
e=l(state,a)
if e==nil then
w=q(a,f.CHIPS*f.MOST_PLAYERS)
end
L(state,Q+w,O,P,i)
end
return i
end

local function w(state,wins)
state.wins=wins
local e,i=0,nil
for a=1,state.players do
state.stacks[a]=state.stacks[a]+(wins[a]or 0)
state.bets[a]=0
if state.stacks[a]>0 then
e=e+1
i=a
end
end
if e==1 then
state.winner=i
end
end

function f.payLast(state)
o(state)
local a=b(state,state.dealer,function(seat)return not state.folded[seat]end)
w(state,{[a]=f.pot(state)})
end

function f.show(state)
o(state)
local e={}
for a=1,state.players do
if not state.folded[a]then
local i={state.cards[a][1],state.cards[a][2]}
for P,O in ipairs(state.board)do
i[#i+1]=O
end
e[a]=f.value(i)
end
end
state.values=e
state.phase=f.PHASE_DONE
w(state,N(state,e))
end

function f.topWinner(state)
local a=nil
for e=1,state.players do
local i=state.wins[e]or 0
if i>0 and(a==nil or i>state.wins[a])then
a=e
end
end
local e=c(state,function(seat)
return state.values~=nil and(state.wins[seat]or 0)>0 and state.values[seat]==state.values[a]
end)
return a,e>1
end
