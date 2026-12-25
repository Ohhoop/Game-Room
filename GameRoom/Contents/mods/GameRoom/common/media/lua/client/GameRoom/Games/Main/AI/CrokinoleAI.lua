-- Game Room (c) 2026 Ohhoop. All rights reserved. See LICENSE.txt.
require"GameRoom/Games/Main/Class"
require"GameRoom/Games/Main/Rules/Crokinole"

local e=GameRoom.Main
local a=e.Crokinole

local b=e.class()
e.CrokinoleAI=b

local j={3,5,8,12,18}
local k={10,7,5,3,2}
local l={18,13,9,6,4}
local m=10
local n=400
local d=5
local o=6
local p=90

local function q(angle)
while angle>math.pi do
angle=angle-math.pi*2
end
while angle<-math.pi do
angle=angle+math.pi*2
end
return angle
end

local function g(side,spot,x,y,beyond)
local h,i=a.place(side,spot)
local r,s=-h,-i
local c,f=x-h,y-i
local t=q(math.atan2(f,c)-math.atan2(s,r))
local u=math.floor(t/a.AIM_ANGLE+0.5)
return{
spot=spot,
aim=SpiffBoy.clamp(u,-a.AIMS,a.AIMS),
power=a.powerFor(math.sqrt(c*c+f*f)+beyond),
}
end

local function r(state,random)
local f=state.turn
local c={}
for i,h in ipairs(state.discs)do
if h.side~=f then
c[#c+1]=h
end
end
local h=random:int(-a.SPOTS,a.SPOTS)
if#c==0 then
return g(f,h,0,0,random:range(-1,6))
end
local i=c[random:int(1,#c)]
return g(f,h,i.x+random:range(-d,d),i.y+random:range(-d,d),
random:range(o,p))
end

function b.new(state,level,random)
return setmetatable({
state=state,
level=level,
random=random,
tries=0,
trial=nil,
shot=nil,
ticks=0,
best=nil,
bestValue=nil,
},b)
end

function b:judge()
local c=self.state.turn
a.settle(self.trial)
local f=a.total(self.trial,c)-a.total(self.trial,3-c)
if self.bestValue==nil or f>self.bestValue then
self.best,self.bestValue=self.shot,f
end
self.trial=nil
self.tries=self.tries+1
end

function b:step()
for c=1,m do
if self.tries>=j[self.level]then
return true
end
if not self.trial then
self.shot=r(self.state,self.random)
self.trial=a.copy(self.state)
self.ticks=0
a.shoot(self.trial,self.shot)
end
self.ticks=self.ticks+1
if not a.step(self.trial)or self.ticks>n then
self:judge()
end
end
return false
end

function b:choose()
local c,f=k[self.level],l[self.level]
return{
spot=self.best.spot,
aim=SpiffBoy.clamp(self.best.aim+self.random:int(-c,c),-a.AIMS,a.AIMS),
power=SpiffBoy.clamp(self.best.power+self.random:int(-f,f),1,a.POWERS),
}
end
