-- Game Room (c) 2026 Ohhoop. All rights reserved. See LICENSE.txt.
require"GameRoom/Games/Main/Class"
require"GameRoom/Games/Main/Music"
require"GameRoom/Games/Main/Link"
require"GameRoom/Games/Main/Data/Roads"
require"GameRoom/Games/Main/Rules/Fugitive"
require"GameRoom/Games/Main/AI/FugitiveAI"
require"GameRoom/Games/Main/Screens/Match"
require"GameRoom/Games/Main/Screens/Pause"
require"GameRoom/Games/Main/Screens/Handover"
require"GameRoom/Games/Main/Screens/MapCursor"
require"GameRoom/Games/Main/Screens/FugitiveDraw"

local b=GameRoom.Main
local i=b.Music
local f=b.Link
local c=b.Fugitive
local k=b.FugitiveAI
local l=b.FugitiveDraw
local o=b.Match
local j=b.Handover
local e=b.gameText

local a=setmetatable(b.class(),o)
b.FugitivePlay=a

local d=c.RUNNER
local h=c.POLICE
local p=l.GLIDE_TICKS
local m=30
local q=100
local r=50

function a.new(game,config)
local self=setmetatable({},a)
self.game=game
self.config=config
self.seats=config.seats
self.link=config.link
self.state=nil
self.cursor=b.MapCursor.new(b.Roads,game.sequencer)
self.pause=b.Pause.new(game.sequencer)
self.ticks=0
self.wait=m
self.twice=false
self.glide=nil
self.banner=nil
self.bannerTicks=0
self.handover=nil
self.passing=false
self.fresh=false
self.code=nil
self.asked=nil
self.received={}
self.result=nil
if not self.link or self.link:leads()then
self:deal(c.new(game.random))
end
if self.link and self.state then
self.link:sendCars(self.state.cars)
end
if config.mode==b.MODE_TWO and config.codes then
self.handover=j.choose(game,d)
elseif config.mode==b.MODE_TWO then
self.handover=j.pass(game,d,nil,nil)
end
return self
end

function a:theme()
return i.THEME_FUGITIVE
end

function a:deal(state)
self.state=state
self:offer()
end

function a:offer()
local g=self.state
self.twice=false
if g.side==h then
self.cursor.cursor=g.cars[g.car]
self.cursor:offer(c.drives(g))
elseif g.runner then
self.cursor.cursor=g.runner
self.cursor:offer(c.runs(g))
end
end

function a:busy()
return self.glide~=nil or self.bannerTicks>0 or self.handover~=nil or self.passing
end

function a:humanToMove()
return self.state~=nil and self.result==nil and self.asked==nil and not self:busy()
and self.seats[self.state.side]==b.SEAT_HUMAN
end

function a:showsRunner()
if self.state.runner==nil then
return false
end
if self.result then
return true
end
if self.config.mode==b.MODE_TWO then
return self.fresh or(self.state.side==d and not self.passing)
end
return self.seats[d]==b.SEAT_HUMAN
end

function a:tell(key,ticks)
self.banner=key
self.bannerTicks=ticks
end

function a:tellSeen()
self:tell("Seen",q)
self.game.sequencer:effect(i.SEEN)
end

function a:checkEnd()
if self.state.winner then
self:finish(self.state.winner)
return true
end
return false
end

function a:afterRun()
if self.state.side==d then
self:offer()
return
end
if self.state.seenTurn==self.state.turn then
self:tellSeen()
end
self.passing=self.config.mode==b.MODE_TWO
self.fresh=self.passing
self:offer()
end

function a:run(spot,twice)
local g=self.state
local n=g.runner
local s=twice or g.again
c.run(g,spot,twice)
if self:showsRunner()or self.config.mode==b.MODE_TWO then
self.glide={car=nil,from=n,to=spot,ticks=0}
end
self.game.sequencer:effect(i.STEP)
if self.link and g.side==h then
self.link:sendRun(g.turn,s,g.seenTurn==g.turn and spot or 0)
end
self:afterRun()
end

function a:afterDrive()
if self:checkEnd()then
return
end
self.passing=self.config.mode==b.MODE_TWO and self.state.side==d
self:offer()
end

function a:drive(spot,arrested)
local g=self.state
local n=g.car
if spot>0 then
self.glide={car=n,from=g.cars[n],to=spot,ticks=0}
self.game.sequencer:effect(i.ENGINE)
end
c.drive(g,spot,arrested)
self:afterDrive()
end

function a:chooseDrive(spot)
if self.link then
self.asked=spot
self.link:sendDrive(self.state.turn,self.state.car,spot)
return
end
self:drive(spot,false)
end

function a:answerDrive(data)
local g=self.state
if data.turn~=g.turn or data.car~=g.car or not c.canDrive(g,data.spot)then
return
end
self:drive(data.spot,false)
local n=0
if g.winner then
n=g.runner
end
self.link:sendVerdict(g.winner==h,n)
end

function a:hearRun(data)
local g=self.state
local n=c.isSeen(g.turn)
local s=data.spot>=1 and data.spot<=c.SPOTS
if data.turn~=g.turn or g.side~=d or n~=s or(data.twice and not g.sprint)then
return
end
c.hearRun(g,data.twice,data.spot)
self:afterRun()
end

function a:hearVerdict(data)
local g=self.asked
if g==nil then
return
end
self.asked=nil
if data.spot>=1 and data.spot<=c.SPOTS then
self.state.runner=data.spot
end
self:drive(g,data.arrested)
end

function a:readLink()
local g=self.link:receive()
while g do
if g.kind==f.CARS and self.state==nil then
local n=c.fromCars(g.cars)
if n then
self:deal(n)
end
elseif g.kind==f.RUN or g.kind==f.DRIVE or g.kind==f.VERDICT then
self.received[#self.received+1]=g
elseif g.kind==f.RESIGN and self.result==nil then
self:finish(self.link:seat())
elseif g.kind==f.BYE and self.result==nil then
self.game:openRoom()
return
end
g=self.link:receive()
end
end

function a:tickRemote()
local g=table.remove(self.received,1)
if not g then
return
end
if g.kind==f.RUN and self.seats[d]==b.SEAT_REMOTE then
self:hearRun(g)
elseif g.kind==f.DRIVE and self.seats[h]==b.SEAT_REMOTE then
self:answerDrive(g)
elseif g.kind==f.VERDICT and self.seats[h]==b.SEAT_HUMAN then
self:hearVerdict(g)
end
end

function a:tickConsole()
self.wait=self.wait-1
if self.wait>0 then
return
end
self.wait=m
local g,n=self.config.level,self.game.random
if self.state.side==d then
self:run(k.run(self.state,g,n))
else
self:drive(k.drive(self.state,g,n),false)
end
end

function a:tickRunner(input)
local g=self.state
self.cursor:steer(input)
if input.pressed.b and g.sprint then
self.twice=not self.twice
self.game.sequencer:effect(i.ROTATE)
end
if input.pressed.a then
self:run(self.cursor.cursor,self.twice)
end
end

function a:tickPolice(input)
local g=self.state
if g.gas[g.car]==0 then
self:tell("NoGas",r)
self:chooseDrive(0)
return
end
self.cursor:steer(input)
if input.pressed.b then
self.game.sequencer:effect(i.BACK)
self:chooseDrive(0)
elseif input.pressed.a and#self.cursor.choices>0 then
self:chooseDrive(self.cursor.cursor)
end
end

function a:tickTurn(input)
local g=self.seats[self.state.side]
if g==b.SEAT_REMOTE or self.asked then
self:tickRemote()
elseif g==b.SEAT_CONSOLE then
self:tickConsole()
elseif self.state.side==d then
self:tickRunner(input)
else
self:tickPolice(input)
end
end

function a:tickShow()
if self.glide then
self.glide.ticks=self.glide.ticks+1
if self.glide.ticks>=p then
self.glide=nil
end
return true
end
if self.bannerTicks>0 then
self.bannerTicks=self.bannerTicks-1
return true
end
return false
end

function a:passConsole()
self.passing=false
self.fresh=false
local g=nil
if self.state.side==d then
g=self.code
end
self.handover=j.pass(self.game,self.state.side,g,nil)
end

function a:tickHandover(input)
if self.handover:tick(input)then
if self.handover.code then
self.code=self.handover.code
end
self.handover=nil
self:consoleTaken()
end
end

function a:consoleTaken()
if self.state.side==h and self.state.seenTurn==self.state.turn then
self:tellSeen()
end
end

function a:resign()
if self.handover or self.state==nil then
if self.link then
self.link:sendSignal(f.BYE)
end
self.game:openRoom()
return
end
self:giveUp(self.state.side)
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
if self:tickShow()then
return
end
if self.result then
self:tickOver(input)
return
end
if self.passing then
self:passConsole()
return
end
if input.pressed.start then
self.pause:open()
elseif self.handover then
self:tickHandover(input)
elseif self.state then
self:tickTurn(input)
end
end

function a:statusLines()
if self.result then
if self.state and self.state.winner==d then
return{e("Escaped"),self:resultText()}
elseif self.state and self.state.winner==h then
return{e("Caught"),self:resultText()}
end
return{self:resultText()}
end
if self.state==nil then
return{e("Waiting")}
end
if self.bannerTicks>0 then
return{e(self.banner)}
end
local g=self.seats[self.state.side]
if g==b.SEAT_CONSOLE then
return{e("Thinking")}
end
if g==b.SEAT_REMOTE then
return{e("PlayerTurn",self.state.side)}
end
if self.state.side==h then
return{e("MoveCar",self.state.car),e("StayHere")}
end
if self.state.sprint then
return{e("GoWhere"),e("RunTwice")}
end
return{e("GoWhere")}
end

function a:draw(screen)
if self.handover then
self.handover:draw(screen)
else
l.draw(self,screen,self:statusLines())
end
if self.result==nil then
self.pause:draw(screen)
end
end
