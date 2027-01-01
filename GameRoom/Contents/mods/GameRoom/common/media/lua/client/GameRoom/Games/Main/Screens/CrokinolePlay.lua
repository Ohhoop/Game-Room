-- Game Room (c) 2026 Ohhoop. All rights reserved. See LICENSE.txt.
require"GameRoom/Games/Main/Class"
require"GameRoom/Games/Main/Music"
require"GameRoom/Games/Main/Link"
require"GameRoom/Games/Main/Rules/Crokinole"
require"GameRoom/Games/Main/AI/CrokinoleAI"
require"GameRoom/Games/Main/Screens/Match"
require"GameRoom/Games/Main/Screens/Pause"
require"GameRoom/Games/Main/Screens/CrokinoleDraw"

local b=GameRoom.Main
local c=b.Music
local h=b.Link
local d=b.Crokinole
local l=b.CrokinoleAI
local m=b.CrokinoleDraw
local e=b.gameText

local a=setmetatable(b.class(),b.Match)
b.CrokinolePlay=a

a.STEP_PLACE="place"
a.STEP_AIM="aim"
a.STEP_POWER="power"

local i=40
local j=70
local k=170
local n=2
local o=14

function a.new(game,config)
local self=setmetatable({},a)
self.game=game
self.config=config
self.seats=config.seats
self.link=config.link
self.state=d.new()
self.flip=config.link~=nil and not config.link:leads()
self.pause=b.Pause.new(game.sequencer)
self.spots={0,0}
self.ticks=0
self.heldTicks=0
self.rolling=false
self.holesBefore=0
self.news=nil
self.newsTicks=0
self.thought=nil
self.wait=i
self.received={}
self.result=nil
self:ready()
return self
end

function a:theme()
return c.THEME_CROKINOLE
end

function a:ready()
self.shot={spot=self.spots[self.state.turn],aim=0,power=0}
self.step=a.STEP_PLACE
self.rising=true
self.thought=nil
self.wait=i
end

function a:humanToMove()
return self.result==nil and not self.rolling and self.newsTicks==0 and self.state.gain==nil
and self.seats[self.state.turn]==b.SEAT_HUMAN
end

function a:flick(shot)
if self.link and self.seats[self.state.turn]==b.SEAT_HUMAN then
self.link:sendFlick(self.state.ply,shot)
end
self.spots[self.state.turn]=shot.spot
self.holesBefore=self.state.holes[self.state.turn]
d.shoot(self.state,shot)
self.rolling=true
self.game.sequencer:effect(c.FLICK)
end

function a:steer(input)
local f=0
if input.held.left or input.pressed.left then
f=-1
elseif input.held.right or input.pressed.right then
f=1
end
if f==0 then
self.heldTicks=0
return 0
end
self.heldTicks=self.heldTicks+1
if input.pressed.left or input.pressed.right then
self.heldTicks=1
return f
end
if self.heldTicks>o then
return f
end
return 0
end

function a:tickPlace(input)
local f=self:steer(input)
if self.state.turn==2 and not self.flip then
f=-f
end
if f~=0 and self.heldTicks%2==1 then
self.shot.spot=SpiffBoy.clamp(self.shot.spot-f,-d.SPOTS,d.SPOTS)
end
if input.pressed.a then
self.step=a.STEP_AIM
self.game.sequencer:effect(c.PICK)
end
end

function a:tickAim(input)
local f=self:steer(input)
if self.state.turn==2 and not self.flip then
f=-f
end
self.shot.aim=SpiffBoy.clamp(self.shot.aim+f,-d.AIMS,d.AIMS)
if input.pressed.b then
self.step=a.STEP_PLACE
self.game.sequencer:effect(c.BACK)
elseif input.pressed.a then
self.step=a.STEP_POWER
self.shot.power=0
self.rising=true
self.game.sequencer:effect(c.PICK)
end
end

function a:tickPower(input)
if input.pressed.b then
self.step=a.STEP_AIM
self.game.sequencer:effect(c.BACK)
return
end
if input.pressed.a and self.shot.power>0 then
self:flick(self.shot)
return
end
local f=n
if not self.rising then
f=-f
end
self.shot.power=SpiffBoy.clamp(self.shot.power+f,0,d.POWERS)
if self.shot.power==0 or self.shot.power==d.POWERS then
self.rising=not self.rising
end
end

function a:tickConsole()
if not self.thought then
self.thought=l.new(self.state,self.config.level,self.game.random)
end
self.wait=self.wait-1
if self.thought:step()and self.wait<=0 then
self:flick(self.thought:choose())
end
end

function a:tickRemote()
local f=table.remove(self.received,1)
if f and f.ply==self.state.ply and d.legal(f.shot)then
self:flick(f.shot)
end
end

function a:tell(key,ticks)
self.news=key
self.newsTicks=ticks
end

function a:playEvents()
local f,g=self.state.events,self.game.sequencer
if f.hole then
g:effect(c.STAR)
elseif f.clack then
g:effect(c.CLACK)
elseif f.peg then
g:effect(c.PEG)
elseif f.out then
g:effect(c.GUTTER)
end
end

function a:tickRoll()
if d.step(self.state)then
self:playEvents()
return
end
self.rolling=false
local f=self.state.turn
if d.settle(self.state)then
self:tell("NoHit",j)
self.game.sequencer:effect(c.REFUSE)
elseif self.state.holes[f]>self.holesBefore then
self:tell("InHole",j)
end
if self.state.gain then
self.newsTicks=self.newsTicks+k
self.game.sequencer:effect(c.CROWN)
return
end
self:ready()
end

function a:closeRound()
if self.state.winner then
self:finish(self.state.winner)
return
end
d.nextRound(self.state)
self:ready()
end

function a:tickTurn(input)
local f=self.seats[self.state.turn]
if f==b.SEAT_CONSOLE then
self:tickConsole()
elseif f==b.SEAT_REMOTE then
self:tickRemote()
elseif self.step==a.STEP_PLACE then
self:tickPlace(input)
elseif self.step==a.STEP_AIM then
self:tickAim(input)
else
self:tickPower(input)
end
end

function a:readLink()
local f=self.link:receive()
while f do
if f.kind==h.FLICK then
self.received[#self.received+1]=f
elseif f.kind==h.RESIGN and self.result==nil then
self:finish(self.link:seat())
elseif f.kind==h.BYE and self.result==nil and self.state.winner==nil then
self.game:openRoom()
return
end
f=self.link:receive()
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
self:giveUp(self.state.turn)
end
return
end
if self.result then
self:tickOver(input)
return
end
if self.rolling then
self:tickRoll()
return
end
if input.pressed.start then
self.pause:open()
return
end
if self.newsTicks>0 then
self.newsTicks=self.newsTicks-1
elseif self.state.gain then
self:closeRound()
else
self:tickTurn(input)
end
end

function a:gainText()
local f=self.state.gain
if f.points==0 then
return e("Draw")
end
return e("PlayerShort",f.side).." +"..f.points
end

function a:statusLines()
if self.result then
return{self:resultText()}
end
local f=self.state
if f.gain and self.newsTicks<=k then
return{e("Round",f.round),self:gainText()}
end
if self.newsTicks>0 then
return{e(self.news)}
end
if self.rolling or(self:humanToMove()and self.step==a.STEP_POWER)then
return{}
end
local g=self.seats[f.turn]
if g==b.SEAT_CONSOLE then
return{e("Thinking")}
end
if g==b.SEAT_REMOTE then
return{e("PlayerTurn",f.turn)}
end
if self.step==a.STEP_PLACE then
return{e("PlaceDisc")}
end
return{e("Aim")}
end

function a:draw(screen)
m.draw(self,screen,self:statusLines())
if self.result==nil then
self.pause:draw(screen)
end
end
