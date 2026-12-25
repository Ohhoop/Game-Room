-- Game Room (c) 2026 Ohhoop. All rights reserved. See LICENSE.txt.
require"GameRoom/Games/Main/Class"
require"GameRoom/Games/Main/Rules/Cribbage"

local e=GameRoom.Main
local l=e.Cards
local a=e.Cribbage

local c=e.class()
e.CribbageAI=c

local m={5,3,1.8,0.8,0}
local n={0.5,0.32,0.18,0.06,0}
local o=16
local p=1
local q=0.7
local r={[5]=1.2,[21]=1.2,[10]=0.4}
local s=0.3
local t=4
local u=0.35

local function v(one,two)
local d,f=a.order(one),a.order(two)
local b=0
if d==f then
b=b+2
elseif math.abs(d-f)<=2 then
b=b+q
end
if a.worth(one)+a.worth(two)==a.FIFTEEN then
b=b+2
end
for h,g in ipairs({d,f})do
if g==5 then
b=b+p
end
end
return b
end

function c.new(state,side,level,random)
local b=state.hands[side]
local g={}
local d={}
for h,i in ipairs(b)do
g[i]=true
for j=h+1,#b do
local f={}
for k,w in ipairs(b)do
if k~=h and k~=j then
f[#f+1]=w
end
end
d[#d+1]={given={i,b[j]},kept=f,sum=0,seen=0}
end
end
local f={}
for h=1,l.COUNT do
if not g[h]then
f[#f+1]=h
end
end
return setmetatable({
deals=state.dealer==side,
level=level,
random=random,
ideas=d,
starters=f,
idea=1,
starter=1,
},c)
end

function c:step()
for f=1,o do
local b=self.ideas[self.idea]
if not b then
return true
end
local g,d=a.countHand(b.kept,self.starters[self.starter],false)
b.sum=b.sum+d
self.starter=self.starter+1
if self.starter>#self.starters then
self.starter=1
self.idea=self.idea+1
end
end
return self.ideas[self.idea]==nil
end

function c:choose()
local g=m[self.level]
local h,d=nil,nil
for j,b in ipairs(self.ideas)do
local f=v(b.given[1],b.given[2])
if not self.deals then
f=-f
end
local i=b.sum/#self.starters+f+self.random:range(-g,g)
if d==nil or i>d then
h,d=b.given,i
end
end
return h
end

function c.play(state,side,level,random)
local f=a.playable(state,side)
if#f==0 then
return a.GO
end
if random:chance(n[level])then
return f[random:int(1,#f)]
end
local h,g=nil,nil
for k,d in ipairs(f)do
local w,j=a.playPoints(state.run,state.count,d)
local i=state.count+a.worth(d)
local b=j-(r[i]or 0)+random:range(0,0.1)
if a.worth(d)<=t and#state.run>0 then
b=b-u
end
if i+a.worth(d)<=a.LIMIT and#state.run>0 then
b=b-s
end
if g==nil or b>g then
h,g=d,b
end
end
return h
end
