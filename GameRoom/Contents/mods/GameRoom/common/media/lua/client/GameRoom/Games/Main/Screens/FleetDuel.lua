-- Game Room (c) 2026 Ohhoop. All rights reserved. See LICENSE.txt.
require"GameRoom/Games/Main/Class"
require"GameRoom/Games/Main/Music"
require"GameRoom/Games/Main/Rules/Fleet"
require"GameRoom/Games/Main/Screens/FleetDraw"
require"GameRoom/Games/Main/Screens/FleetPlay"
require"GameRoom/Games/Main/Screens/Handover"

local b=GameRoom.Main
local l=b.Music
local h=b.Fleet
local e=b.FleetDraw
local c=b.FleetPlay
local g=b.Handover
local i=b.gameText

local a=setmetatable(b.class(),c)
b.FleetDuel=a

local j=4

local function k()
return{sea=h.newSea(),view=h.newView(),x=j,y=j,code=nil}
end

function a.new(game,config)
local self=setmetatable(c.new(game,config),a)
self.camps={k(),k()}
self.received=nil
self.handover=nil
self:seat(1)
if config.codes then
self.handover=g.choose(game,1)
end
return self
end

function a:seat(player)
local d=self.camps[player]
self.player=player
self.mySea=d.sea
self.myView=d.view
self.enemySea=self.camps[3-player].sea
end

function a:passConsole()
local d=nil
if self.shot then
d=self.banner
end
self.received=self.shot
self.shot=nil
self.placedTicks=0
self:seat(3-self.player)
self.handover=g.pass(self.game,self.player,self.camps[self.player].code,d)
end

function a:fleetPlaced()
if self.player==1 then
self.x,self.y=0,0
self.across=true
else
self:startBattle()
end
self:passConsole()
end

function a:afterMyShot(result,allSunk,x,y,ship)
local d=self.camps[self.player]
d.x,d.y=x,y
c.afterMyShot(self,result,allSunk,x,y,ship)
end

function a:bannerEnded()
if self.result then
return
end
if self.turn==e.TURN_THEIRS then
self.turn=e.TURN_MINE
self:passConsole()
return
end
self.focusMine=false
end

function a:closeHandover()
local f=self.camps[self.player]
if self.handover.code then
f.code=self.handover.code
end
if self.config.codes and not f.code then
self.handover=g.choose(self.game,self.player)
return
end
self.handover=nil
if self.phase~=e.PHASE_BATTLE then
return
end
self.x,self.y=f.x,f.y
self.focusMine=false
local d=self.received
if d then
self.received=nil
self.focusMine=true
self:showShot(d.result,d.x,d.y,d.ship)
end
end

function a:tickPhase(input)
if not self.handover then
c.tickPhase(self,input)
return
end
if self.handover:tick(input)then
self:closeHandover()
end
end

function a:finish(won)
local d=self.player
if not won then
d=3-self.player
end
self.result={won=won,winner=d}
self.game:stopTheme()
self.game.sequencer:effect(l.WIN)
end

function a:resign()
if self.handover then
self.game:openRoom()
return
end
self:finish(false)
end

function a:statusText()
if self.bannerTicks==0 then
if self.result then
return i("PlayerWins",self.result.winner)
end
if self.phase==e.PHASE_BATTLE then
return i("PlayerTurn",self.player)
end
end
return c.statusText(self)
end

function a:draw(screen)
if not self.handover then
c.draw(self,screen)
return
end
self.handover:draw(screen)
self:drawPause(screen)
end
