-- Game Room (c) 2026 Ohhoop. All rights reserved. See LICENSE.txt.
require"GameRoom/Games/Main/Class"
require"GameRoom/Games/Main/Music"
require"GameRoom/Games/Main/Link"
require"GameRoom/Games/Main/Rules/Conquest"
require"GameRoom/Games/Main/AI/ConquestAI"
require"GameRoom/Games/Main/Screens/Match"
require"GameRoom/Games/Main/Screens/Pause"
require"GameRoom/Games/Main/Screens/ConquestHand"
require"GameRoom/Games/Main/Screens/ConquestDraw"

local b=GameRoom.Main
local f=b.Music
local g=b.Link
local c=b.Conquest
local l=b.ConquestAI
local h=b.ConquestDraw
local d=b.gameText

local a=setmetatable(b.class(),b.Match)
b.ConquestPlay=a

local i=h.ROLL_TICKS
local m=34
local n=60
local o=14
local j=36

function a.new(game,config)
local self=setmetatable({},a)
self.game=game
self.config=config
self.seats=config.seats
self.link=config.link
self.state=nil
self.hand=b.ConquestHand.new(game.sequencer)
self.pause=b.Pause.new(game.sequencer)
self.ply=0
self.ticks=0
self.roll=nil
self.takenTicks=0
self.wait=j
self.received={}
self.result=nil
if not self.link or self.link:leads()then
self.state=c.new(game.random)
self.hand:reset(self.state)
end
if self.link and self.state then
self.link:sendSetup(self.state.owner,self.state.soldiers)
end
return self
end

function a:theme()
return f.THEME_CONQUEST
end

function a:humanToMove()
return self.state~=nil and self.result==nil and self.roll==nil and self.takenTicks==0
and self.seats[self.state.turn]==b.SEAT_HUMAN
end

function a:act(action)
c.apply(self.state,action)
if action.kind==c.DONE then
self.game.sequencer:effect(f.BACK)
else
self.game.sequencer:effect(f.PLACE)
end
self.hand:reset(self.state)
end

function a:resolveRoll()
local e=self.roll.action
local p=c.losses(e.attack,e.defence)
local k=c.apply(self.state,e)
self.hand:afterAttack(self.state,e,k)
if self.state.winner then
self:finish(self.state.winner)
elseif k then
self.takenTicks=n
self.game.sequencer:effect(f.CROWN)
elseif p>0 then
self.game.sequencer:effect(f.WARN)
else
self.game.sequencer:effect(f.CAPTURE)
end
end

function a:commit(action)
if self.link and self.seats[self.state.turn]==b.SEAT_HUMAN then
self.link:sendAction(self.ply,action)
end
self.ply=self.ply+1
if action.kind==c.ATTACK then
self.roll={action=action,ticks=0}
self.game.sequencer:effect(f.DICE)
else
self:act(action)
end
end

function a:choose(action)
if action.kind==c.ATTACK then
action.attack,action.defence=c.throwDice(self.state,action.a,action.b,self.game.random)
end
self:commit(action)
end

function a:readLink()
local e=self.link:receive()
while e do
if e.kind==g.SETUP and self.state==nil then
self.state=c.fromSetup(e.owner,e.soldiers)
if self.state then
self.hand:reset(self.state)
end
elseif e.kind==g.ACTION then
self.received[#self.received+1]=e
elseif e.kind==g.RESIGN and self.result==nil then
self:finish(self.link:seat())
elseif e.kind==g.BYE and self.result==nil then
self.game:openRoom()
return
end
e=self.link:receive()
end
end

function a:tickRemote()
local e=table.remove(self.received,1)
if e and e.ply==self.ply and c.legal(self.state,e.action)then
self:commit(e.action)
end
end

function a:tickConsole()
self.wait=self.wait-1
if self.wait>0 then
return
end
self:choose(l.choose(self.state,self.config.level,self.game.random))
self.wait=j
if self.state.step==c.STEP_PLACE then
self.wait=o
end
end

function a:tickRoll()
self.roll.ticks=self.roll.ticks+1
if self.roll.ticks==i then
self:resolveRoll()
elseif self.roll.ticks>=i+m then
self.roll=nil
end
end

function a:resign()
local e=1
if self.state then
e=self.state.turn
end
self:giveUp(e)
end

function a:tickTurn(input)
local e=self.seats[self.state.turn]
if e==b.SEAT_CONSOLE then
self:tickConsole()
elseif e==b.SEAT_REMOTE then
self:tickRemote()
else
local k=self.hand:tick(input,self.state)
if k then
self:choose(k)
end
end
end

function a:tick(input)
self.ticks=self.ticks+1
if self.link then
if not self.link:connected()then
self.game:openRoom()
return
end
self:readLink()
if self.game.screenView~=self then
return
end
end
if self.pause.active and self.result==nil then
if self.pause:tick(input)then
self:resign()
end
return
end
if self.roll then
self:tickRoll()
return
end
if self.result then
self:tickOver(input)
return
end
if input.pressed.start then
self.pause:open()
return
end
if self.takenTicks>0 then
self.takenTicks=self.takenTicks-1
return
end
if self.state then
self:tickTurn(input)
end
end

function a:promptText()
local e=self.state.step
if self.hand.amount then
return d("HowMany")
end
if e==c.STEP_PLACE then
return d("PlaceLeft",self.state.left)
end
if e==c.STEP_ATTACK then
if self.hand.source then
return d("AttackWho")
end
return d("AttackFrom")
end
if self.hand.source then
return d("MoveTo")
end
return d("MoveFrom")
end

function a:statusText()
if not self.state then
return d("Waiting")
end
if self.result then
return self:resultText()
end
if self.takenTicks>0 or(self.roll and self.state.step==c.STEP_ADVANCE)then
return d("Captured")
end
local e=self.seats[self.state.turn]
if e==b.SEAT_CONSOLE then
return d("Thinking")
end
if e==b.SEAT_REMOTE or self.roll then
return d("PlayerTurn",self.state.turn)
end
return self:promptText()
end

function a:draw(screen)
h.draw(self,screen,self:statusText())
if self.result==nil then
self.pause:draw(screen)
end
end
