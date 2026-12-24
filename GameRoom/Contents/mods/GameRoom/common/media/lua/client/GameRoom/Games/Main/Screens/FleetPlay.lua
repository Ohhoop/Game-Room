-- Game Room (c) 2026 Ohhoop. All rights reserved. See LICENSE.txt.
require"GameRoom/Games/Main/Class"
require"GameRoom/Games/Main/Music"
require"GameRoom/Games/Main/Link"
require"GameRoom/Games/Main/Repeat"
require"GameRoom/Games/Main/Rules/Fleet"
require"GameRoom/Games/Main/AI/FleetAI"
require"GameRoom/Games/Main/Screens/Common"
require"GameRoom/Games/Main/Screens/FleetDraw"

local e=GameRoom.Main
local c=e.Music
local g=e.Link
local b=e.Fleet
local u=e.FleetAI
local h=e.FleetDraw
local o=e.Common
local f=e.gameText

local a=e.class()
e.FleetPlay=a

local i=b.SIZE
local m=h.PHASE_PLACE
local n=h.PHASE_READY
local p=h.PHASE_BATTLE
local l=h.TURN_MINE
local j=h.TURN_THEIRS
local v=70
local w=10
local z=16
local q=40
local r=1
local A=2
local B={[0]="Miss",[1]="Hit",[2]="Sunk"}

function a.new(game,config)
local self=setmetatable({},a)
self.game=game
self.config=config
self.link=config.link
self.vsConsole=config.mode==e.MODE_CONSOLE
self.phase=m
self.mySea=b.newSea()
self.myView=b.newView()
self.enemySea=nil
self.enemyView=b.newView()
self.x,self.y=0,0
self.across=true
self.turn=l
self.focusMine=true
self.waiting=false
self.otherReady=false
self.banner=nil
self.bannerTicks=0
self.delay=0
self.result=nil
self.paused=false
self.pauseSelection=r
self.ticks=0
self.shakeTicks=0
self.placedTicks=0
self.hits=0
self.keys=e.Repeat.new()
return self
end

function a:theme()
return c.THEME_FLEET
end

function a:placingLength()
return b.LENGTHS[#self.mySea.ships+1]
end

function a:clampPlacement()
local d=self:placingLength()
local k,s=i-1,i-1
if self.across then
k=i-d
else
s=i-d
end
self.x=SpiffBoy.clamp(self.x,0,k)
self.y=SpiffBoy.clamp(self.y,0,s)
end

function a:soundResult(result)
local d=c.MISS
if result==b.RESULT_SUNK then
d=c.SUNK
elseif result==b.RESULT_HIT then
self.hits=self.hits%#c.HITS+1
d=c.HITS[self.hits]
end
self.game.sequencer:effect(d)
end

function a:showShot(result,x,y,ship)
self.shot={x=x,y=y,result=result,ticks=0,ship=nil}
if result==b.RESULT_SUNK then
self.shot.ship=ship
end
self.banner=B[result]
self.bannerTicks=v
self.game.sequencer:effect(c.FIRE)
end

function a:finish(won)
self.result={won=won}
self.game:stopTheme()
if won then
self.game.sequencer:effect(c.WIN)
else
self.game.sequencer:effect(c.LOSE)
end
end

function a:startBattle()
self.phase=p
self.turn=l
if self.link and not self.link:leads()then
self.turn=j
end
self.focusMine=self.turn==j
self.delay=q
self.x,self.y=4,4
end

function a:tickPlace(input)
local d=self.game.sequencer
if self.shakeTicks>0 then
self.shakeTicks=self.shakeTicks-1
end
if self.placedTicks>0 then
self.placedTicks=self.placedTicks-1
end
local k,s=self.keys:step(input)
if k~=0 or s~=0 then
self.x,self.y=self.x+k,self.y+s
self:clampPlacement()
d:effect(c.MOVE)
end
if input.pressed.b then
self.across=not self.across
self:clampPlacement()
d:effect(c.ROTATE)
end
if not input.pressed.a then
return
end
if not b.fits(self.mySea,self:placingLength(),self.x,self.y,self.across)then
self.shakeTicks=w
d:effect(c.REFUSE)
return
end
b.place(self.mySea,self.x,self.y,self.across)
self.placedTicks=z
d:effect(c.PLACE)
if not b.complete(self.mySea)then
self:clampPlacement()
return
end
self:fleetPlaced()
end

function a:fleetPlaced()
if self.vsConsole then
self.enemySea=b.randomSea(self.game.random)
self:startBattle()
return
end
self.link:sendSignal(g.READY)
self.phase=n
end

function a:fire()
local d,k=self.x,self.y
if self.myView.cells[b.cell(d,k)]~=b.UNKNOWN then
self.game.sequencer:effect(c.REFUSE)
return
end
if self.link then
self.link:sendFire(d,k)
self.waiting=true
return
end
local s,t,x=b.receive(self.enemySea,d,k)
b.mark(self.myView,d,k,s,self.enemySea.ships[t])
self:afterMyShot(s,x,d,k,self.enemySea.ships[t])
end

function a:afterMyShot(result,allSunk,x,y,ship)
self.focusMine=false
self:showShot(result,x,y,ship)
if allSunk then
self:finish(true)
return
end
self.turn=j
self.delay=q
end

function a:takeShot(x,y)
local d,s,t=b.receive(self.mySea,x,y)
local k=self.mySea.ships[s]
if self.link then
self.link:sendAnswer(x,y,d,s,k,t)
else
b.mark(self.enemyView,x,y,d,k)
end
self.focusMine=true
self:showShot(d,x,y,k)
if t then
self:finish(false)
return
end
self.turn=l
end

function a:tickConsole()
self.delay=self.delay-1
if self.delay>0 then
return
end
local d,k=u.choose(self.enemyView,self.config.level,self.game.random)
self:takeShot(d,k)
end

function a:tickBattle(input)
if self.turn==j then
if self.vsConsole then
self:tickConsole()
end
return
end
if self.waiting then
return
end
local d,k=self.keys:step(input)
if d~=0 or k~=0 then
self.x=SpiffBoy.clamp(self.x+d,0,i-1)
self.y=SpiffBoy.clamp(self.y+k,0,i-1)
self.game.sequencer:effect(c.MOVE)
end
if input.pressed.a then
self:fire()
end
end

function a:readLink()
local s=self.link
local d=s:receive()
while d do
if d.kind==g.READY then
self.otherReady=true
elseif d.kind==g.FIRE and self.result==nil and self.phase==p and self.turn==j then
self:takeShot(d.x,d.y)
elseif d.kind==g.ANSWER and self.waiting and self.result==nil then
self.waiting=false
local k=d.ship
k.length=b.LENGTHS[d.index]
b.mark(self.myView,d.x,d.y,d.result,k)
self:afterMyShot(d.result,d.allSunk,d.x,d.y,k)
elseif d.kind==g.RESIGN and self.result==nil then
self:finish(true)
elseif d.kind==g.BYE and self.result==nil then
self.game:openRoom()
return
end
d=s:receive()
end
end

function a:resign()
if self.link then
self.link:sendSignal(g.RESIGN)
end
self:finish(false)
end

function a:tickPause(input)
local d=input.pressed
if d.up or d.down then
self.pauseSelection=o.wrap(self.pauseSelection,1,2)
self.game.sequencer:effect(c.MOVE)
end
if d.b or d.start then
self.paused=false
self.game.sequencer:effect(c.BACK)
elseif d.a then
self.paused=false
if self.pauseSelection==A then
self:resign()
else
self.game.sequencer:effect(c.PICK)
end
end
end

function a:bannerEnded()
self.focusMine=self.turn==j
end

function a:tickPhase(input)
if self.phase==m then
self:tickPlace(input)
elseif self.phase==n then
if self.otherReady then
self:startBattle()
end
else
self:tickBattle(input)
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
if self.shot then
self.shot.ticks=self.shot.ticks+1
if self.shot.ticks==h.AIM_TICKS then
self:soundResult(self.shot.result)
end
end
if self.bannerTicks>0 then
self.bannerTicks=self.bannerTicks-1
if self.bannerTicks==0 then
self:bannerEnded()
end
return
end
if self.result then
if input.pressed.a or input.pressed.start then
if self.link then
self.link:sendSignal(g.BYE)
end
self.game.sequencer:effect(c.PICK)
self.game:openRoom()
end
return
end
if self.paused then
self:tickPause(input)
return
end
if input.pressed.start then
self.paused=true
self.pauseSelection=r
self.game.sequencer:effect(c.PICK)
return
end
self:tickPhase(input)
end

function a:statusText()
if self.bannerTicks>0 then
if self.shot.ticks<h.AIM_TICKS then
return nil
end
return f(self.banner)
end
if self.result then
if self.result.won then
return f("YouWin")
end
return f("YouLose")
end
if self.phase==m then
return f(b.NAMES[#self.mySea.ships+1])
end
if self.phase==n then
return f("PlayerTurn",3-self.link:seat())
end
if self.turn==l then
return f("YourTurn")
end
if self.vsConsole then
return f("Thinking")
end
return f("PlayerTurn",3-self.link:seat())
end

function a:drawPause(screen)
if self.paused then
o.menu(screen,{f("Resume"),f("Resign")},self.pauseSelection)
end
end

function a:draw(screen)
h.draw(self,screen,self:statusText())
self:drawPause(screen)
end
