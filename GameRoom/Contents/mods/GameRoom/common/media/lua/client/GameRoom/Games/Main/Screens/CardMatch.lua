-- Game Room (c) 2026 Ohhoop. All rights reserved. See LICENSE.txt.
require"GameRoom/Games/Main/Class"
require"GameRoom/Games/Main/Link"
require"GameRoom/Games/Main/Rules/Cards"
require"GameRoom/Games/Main/Screens/Match"
require"GameRoom/Games/Main/Screens/Pause"
require"GameRoom/Games/Main/Screens/Handover"

local b=GameRoom.Main
local d=b.Link
local e=b.Handover

local a=setmetatable(b.class(),b.Match)
b.CardMatch=a

function a.open(class,game,config)
local self=setmetatable({},class)
self.game=game
self.config=config
self.seats=config.seats
self.link=config.link
self.pause=b.Pause.new(game.sequencer)
self.viewer=1
self.seated=config.mode~=b.MODE_TWO
self.deck=nil
self.next=1
self.ticks=0
self.handover=nil
self.codes={}
self.received={}
self.result=nil
if self.link then
self.viewer=self.link:seat()
end
return self
end

function a:deals()
return self.link==nil or self.link:leads()
end

function a:take(kind)
local c=self.received[1]
if c and c.kind==kind then
return table.remove(self.received,1)
end
return nil
end

function a:nextCard()
local c=self.deck[self.next]
self.next=self.next+1
return c
end

function a:shuffle()
self.deck=b.Cards.shuffle(self.game.random)
self.next=1
end

function a:passConsole(seat,news)
self.viewer=seat
self.seated=false
if self.config.codes and not self.codes[seat]then
self.handover=e.choose(self.game,seat)
else
self.handover=e.pass(self.game,seat,self.codes[seat],news)
end
end

function a:tickHandover(input)
if self.handover:tick(input)then
if self.handover.code then
self.codes[self.viewer]=self.handover.code
end
self.handover=nil
self.seated=true
end
end

function a:readLink()
local c=self.link:receive()
while c do
if self.kinds[c.kind]then
self.received[#self.received+1]=c
elseif c.kind==d.RESIGN and self.result==nil then
self:finish(self.viewer)
elseif c.kind==d.BYE and self.result==nil and not self:isOver()then
self.game:openRoom()
return
end
c=self.link:receive()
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
if self.result then
self:tickOver(input)
return
end
if input.pressed.start then
self.pause:open()
return
end
if self.handover then
self:tickHandover(input)
return
end
self:advance(input)
end

function a:draw(screen)
if self.handover then
self.handover:draw(screen)
else
self:drawTable(screen)
end
if self.result==nil then
self.pause:draw(screen)
end
end
