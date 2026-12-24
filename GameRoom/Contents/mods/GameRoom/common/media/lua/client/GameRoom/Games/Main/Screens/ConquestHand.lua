-- Game Room (c) 2026 Ohhoop. All rights reserved. See LICENSE.txt.
require"GameRoom/Games/Main/Class"
require"GameRoom/Games/Main/Music"
require"GameRoom/Games/Main/Screens/MapCursor"
require"GameRoom/Games/Main/Data/Towns"
require"GameRoom/Games/Main/Rules/Conquest"

local c=GameRoom.Main
local e=c.Music
local f=c.MapCursor
local a=c.Conquest

local b=setmetatable(c.class(),f)
c.ConquestHand=b

function b.new(sequencer)
local self=setmetatable(f.new(c.Towns,sequencer),b)
self.source=nil
self.target=nil
self.amount=nil
return self
end

function b:ask(least,most)
self.choices={}
self.amount={least=least,most=most,value=most}
end

function b:refresh(state)
self.amount=nil
if state.step==a.STEP_PLACE then
self:offer(a.ownTowns(state))
return
end
if state.step==a.STEP_ADVANCE then
self:ask(state.advance.least,state.advance.most)
return
end
local d=state.turn
if state.step==a.STEP_ATTACK then
d=3-state.turn
end
if self.target then
self:ask(1,state.soldiers[self.source]-1)
elseif self.source then
self:offer(a.neighbours(state,self.source,d))
else
self:offer(a.sources(state,d))
end
end

function b:reset(state)
self.source=nil
self.target=nil
self:refresh(state)
end

function b:afterAttack(state,action,taken)
if not taken and state.soldiers[action.a]>1 then
self:refresh(state)
return
end
if taken then
self.cursor=action.b
end
self:reset(state)
end

function b:tickAmount(input)
local d=self.amount
local h,i=self.keys:step(input)
local g=SpiffBoy.clamp(d.value+h-i,d.least,d.most)
if g~=d.value then
d.value=g
self.sequencer:effect(e.MOVE)
end
if input.pressed.a then
return d.value
end
return nil
end

function b:back(state)
if state.step==a.STEP_PLACE or state.step==a.STEP_ADVANCE then
return nil
end
self.sequencer:effect(e.BACK)
if self.target then
self.target=nil
elseif self.source then
self.cursor=self.source
self.source=nil
else
return{kind=a.DONE}
end
self:refresh(state)
return nil
end

function b:pick(state)
local d=self.cursor
if state.step==a.STEP_PLACE then
return{kind=a.PLACE,a=d}
end
if not self.source then
self.source=d
elseif state.step==a.STEP_ATTACK then
return{kind=a.ATTACK,a=self.source,b=d}
else
self.target=d
end
self.sequencer:effect(e.LIFT)
self:refresh(state)
return nil
end

function b:tick(input,state)
if input.pressed.b then
return self:back(state)
end
if self.amount then
local d=self:tickAmount(input)
if not d then
return nil
end
if state.step==a.STEP_ADVANCE then
return{kind=a.ADVANCE,n=d}
end
return{kind=a.MOVE,a=self.source,b=self.target,n=d}
end
if#self.choices==0 then
return{kind=a.DONE}
end
self:steer(input)
if input.pressed.a then
return self:pick(state)
end
return nil
end
