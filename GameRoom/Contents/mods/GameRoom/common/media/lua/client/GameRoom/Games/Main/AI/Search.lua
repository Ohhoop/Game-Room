-- Game Room (c) 2026 Ohhoop. All rights reserved. See LICENSE.txt.
require"GameRoom/Games/Main/Class"

local f=GameRoom.Main

local a=f.class()
f.Search=a

a.WIN=100000
local e=a.WIN*2

local function g(value)
if type(value)~="table"then
return value
end
local b={}
for c,d in pairs(value)do
b[c]=g(d)
end
return b
end

function a.new(rules,state,depth,budget,exact)
local self=setmetatable({},a)
self.rules=rules
self.state=g(state)
self.budget=budget
self.exact=exact
self.scores={}
self.rootMoves=rules.moves(self.state)
self.stack={}
self.done=#self.rootMoves==0
self:push(depth,-e,e,self.rootMoves)
return self
end

function a:push(depth,alpha,beta,moves)
self.stack[#self.stack+1]={
depth=depth,
alpha=alpha,
beta=beta,
moves=moves,
index=1,
best=-e,
undo=nil,
}
end

function a:report(frame,level,value)
if level==1 and(self.exact or value>frame.alpha)then
self.scores[frame.index-1]=value
end
if value>frame.best then
frame.best=value
end
if level==1 and self.exact then
return
end
if value>frame.alpha then
frame.alpha=value
end
end

function a:finish(level)
local b=self.rules
local c=self.stack[level]
local d=c.best
if#c.moves==0 then
d=b.terminal(self.state,level-1)
end
self.stack[level]=nil
if level==1 then
self.done=true
return
end
local h=self.stack[level-1]
b.undo(self.state,h.undo)
self:report(h,level-1,-d)
end

function a:expand(level)
local c=self.rules
local d=self.state
local b=self.stack[level]
local h=b.moves[b.index]
b.index=b.index+1
b.undo=c.play(d,h)
if b.depth<=1 then
local i=c.evaluate(d,level)
c.undo(d,b.undo)
self:report(b,level,-i)
return
end
self:push(b.depth-1,-b.beta,-b.alpha,c.moves(d))
end

function a:step()
local c=0
while c<self.budget and not self.done do
local d=#self.stack
local b=self.stack[d]
if b.index>#b.moves or b.alpha>=b.beta then
self:finish(d)
else
self:expand(d)
c=c+1
end
end
return self.done
end

function a:choose(random,noise)
local d=nil
local c=nil
for h=1,#self.rootMoves do
local i=self.scores[h]
if i then
local b=i*8+random:int(0,7)
if noise>0 then
b=b+random:int(-noise,noise)*8
end
if c==nil or b>c then
d=self.rootMoves[h]
c=b
end
end
end
return d
end
