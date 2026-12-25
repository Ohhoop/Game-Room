-- Game Room (c) 2026 Ohhoop. All rights reserved. See LICENSE.txt.
require"GameRoom/Games/Main/Class"
require"GameRoom/Games/Main/Rules/Poker"

local f=GameRoom.Main
local a=f.Poker

local b=f.class()
f.PokerAI=b

b.CAREFUL={margin=0.05,press=1.45,bluff=0.03}
b.BLUFFER={margin=0.0,press=1.3,bluff=0.2}
b.BOLD={margin=-0.02,press=1.15,bluff=0.08}
b.STYLES={b.CAREFUL,b.BLUFFER,b.BOLD}

local j={20,30,50,80,120}
local n={0.3,0.2,0.12,0.06,0.02}
local o={0,0.05,0.1,0.2,0.3}
local p={0.55,0.38,0.22,0.09,0}
local q=0.6
local r=3
local s=0.15
local t=0.85
local u=0.25
local v=0.4
local w=1

function b.new(state,level,style,random)
local c=state.turn
local g={[state.cards[c][1]]=true,[state.cards[c][2]]=true}
for e,d in ipairs(state.board)do
g[d]=true
end
local d={}
for e=1,f.Cards.COUNT do
if not g[e]then
d[#d+1]=e
end
end
local e=0
for h=1,state.players do
if h~=c and a.inHand(state,h)then
e=e+1
end
end
return setmetatable({
state=state,
seat=c,
level=level,
style=style,
random=random,
unseen=d,
rivals=e,
samples=0,
won=0,
},b)
end

function b:draw(place)
local c=self.unseen
local d=self.random:int(place,#c)
c[place],c[d]=c[d],c[place]
return c[place]
end

function b:sample()
local d=0
local c={}
for e=1,a.BOARD do
c[e]=self.state.board[e]
if not c[e]then
d=d+1
c[e]=self:draw(d)
end
end
local h=self.state.cards[self.seat]
local e={c[1],c[2],c[3],c[4],c[5],h[1],h[2]}
local i=a.value(e)
local g=1
for l=1,self.rivals do
e[6],e[7]=self:draw(d+1),self:draw(d+2)
d=d+2
local k=a.value(e)
if k>i then
return
end
if k==i then
g=g+1
end
end
self.won=self.won+1/g
end

function b:step()
for c=1,r do
if self.samples>=j[self.level]then
return true
end
self:sample()
self.samples=self.samples+1
end
return self.samples>=j[self.level]
end

function b:raise(pot)
local c=self.state
local d,e=a.raiseRange(c,self.seat)
if not d then
return{kind=a.CALL}
end
local g=c.current+pot*self.random:range(v,w)
local h=math.floor(g/a.UNIT)*a.UNIT
return{kind=a.RAISE,n=SpiffBoy.clamp(h,d,e)}
end

function b:blunder(price,pot)
if price==0 then
return self:raise(pot)
end
if self.random:chance(q)then
return{kind=a.FOLD}
end
return{kind=a.CALL}
end

function b:choose()
local k,c,d=self.state,self.style,self.random
local e=a.pot(k)
local g=a.toCall(k,self.seat)
if d:chance(p[self.level])then
return self:blunder(g,e)
end
local h=g/(e+g)
local l=1/(self.rivals+1)
local m=n[self.level]
local i=self.won/self.samples+d:range(-m,m)-h*o[self.level]
if g==0 then
if i>l*c.press or d:chance(c.bluff)then
return self:raise(e)
end
return{kind=a.CALL}
end
if i>math.max(h+s,l*c.press)and d:chance(t)then
return self:raise(e)
end
if i>h+c.margin then
return{kind=a.CALL}
end
if d:chance(c.bluff*u)then
return self:raise(e)
end
return{kind=a.FOLD}
end
