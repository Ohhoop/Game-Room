-- Game Room (c) 2026 Ohhoop. All rights reserved. See LICENSE.txt.
require"GameRoom/Games/Main/Class"
require"GameRoom/Games/Main/Music"
require"GameRoom/Games/Main/Link"
require"GameRoom/Games/Main/Data/Problems"
require"GameRoom/Games/Main/Data/Lessons"
require"GameRoom/Games/Main/Screens/Common"
require"GameRoom/Games/Main/Screens/Demo"
require"GameRoom/Games/Main/Screens/RoomDraw"
require"GameRoom/Games/Main/Screens/HowTo"

local b=GameRoom.Main
local c=b.Music
local g=b.Link
local h=b.Common
local d=b.RoomDraw
local j=b.HowTo

local a=b.class()
b.Room=a

a.PHASE_STACK=d.PHASE_STACK
a.PHASE_VARIANTS=d.PHASE_VARIANTS
a.PHASE_CLOCK=d.PHASE_CLOCK
a.PHASE_PROBLEMS=d.PHASE_PROBLEMS
a.PHASE_LEARN=d.PHASE_LEARN
a.PHASE_LESSONS=d.PHASE_LESSONS
a.PHASE_MODES=d.PHASE_MODES
a.PHASE_CODES=d.PHASE_CODES
a.PHASE_LEVEL=d.PHASE_LEVEL
a.PHASE_SIDE=d.PHASE_SIDE
a.PHASE_WAITING=d.PHASE_WAITING
a.PHASE_HOWTO="howto"

a.LEARN_LESSONS=1
a.LEARN_PRACTICE=2
a.CODES_YES=1

local o={b.MODE_CONSOLE,b.MODE_TWO,b.MODE_LINK}
local p={b.MODE_CONSOLE,b.MODE_TWO,b.MODE_LINK,d.ENTRY_HOWTO}
local q=2

local r=30
local k=90
local s=12
local i=4
local l=4
local t=0.35
local u={
[a.PHASE_STACK]="tickStack",
[a.PHASE_VARIANTS]="tickVariants",
[a.PHASE_CLOCK]="tickClock",
[a.PHASE_PROBLEMS]="tickProblems",
[a.PHASE_LEARN]="tickLearn",
[a.PHASE_LESSONS]="tickLessons",
[a.PHASE_MODES]="tickModes",
[a.PHASE_CODES]="tickCodes",
[a.PHASE_LEVEL]="tickLevel",
[a.PHASE_SIDE]="tickSide",
[a.PHASE_HOWTO]="tickHowTo",
}

function a.new(game,selected)
local self=setmetatable({},a)
self.game=game
self.selected=selected
self.phase=a.PHASE_STACK
self.first=1
self.list={selection=1,first=1}
self.variant=b.VARIANT_CLASSIC
self.minutes=3
self.problem=1
self.level=game.lastLevel
self.side=1
self.codes=false
self.howTo=nil
self.noticeTicks=0
self.shakeTicks=0
self.openTicks=0
self.ticks=0
self.slides={}
for e=1,b.GAME_COUNT do
self.slides[e]=0
end
self.slides[selected]=l
self:keepInView()
self.demo=b.Demo.new(game,selected)
return self
end

function a:theme()
return c.THEME_ROOM
end

function a:keepInView()
local e=math.max(1,b.GAME_COUNT-i+1)
if self.selected<self.first then
self.first=self.selected
elseif self.selected>self.first+i-1 then
self.first=self.selected-i+1
end
self.first=SpiffBoy.clamp(self.first,1,e)
end

function a:open(phase)
self.phase=phase
self.list={selection=1,first=1}
end

function a:openBox(phase)
self:open(phase)
self.openTicks=0
self.game.sequencer:effect(c.OPEN)
end

function a:refuse()
self.shakeTicks=s
self.game.sequencer:effect(c.REFUSE)
end

function a:modes()
if j.has(self.selected)then
return p
end
return o
end

function a:listSize()
if self.phase==a.PHASE_VARIANTS then
return#b.VARIANT_KEYS
end
if self.phase==a.PHASE_LEARN or self.phase==a.PHASE_CODES then
return 2
end
if self.phase==a.PHASE_LESSONS then
return#b.Lessons
end
return#self:modes()
end

function a:hasSecrets()
return self.selected==b.GAME_FLEET or self.selected==b.GAME_FUGITIVE
end

function a:hasSides()
return self.selected==b.GAME_CHESS or self.selected==b.GAME_CHECKERS or self.selected==b.GAME_FUGITIVE
end

function a:clock()
if self.selected==b.GAME_CHESS and self.variant==b.VARIANT_BLITZ then
return b.BLITZ_MINUTES[self.minutes]*b.TICKS_PER_MINUTE
end
return nil
end

function a:drawStart()
if self.selected==b.GAME_CHESS and self.variant==b.VARIANT_960 then
return self.game.random:int(0,b.STARTS_960-1)
end
return nil
end

function a:start(mode,seats,start)
local e={
game=self.selected,
mode=mode,
seats=seats,
level=self.level,
variant=self.variant,
clock=self:clock(),
start=start,
problem=self.problem,
codes=self.codes,
link=nil,
}
if mode==b.MODE_LINK then
e.link=self.game.port
end
self.game.lastLevel=self.level
self.game:openMatch(e)
end

function a:startConsole()
local e={b.SEAT_HUMAN,b.SEAT_CONSOLE}
if self.side==2 then
e={b.SEAT_CONSOLE,b.SEAT_HUMAN}
end
self:start(b.MODE_CONSOLE,e,self:drawStart())
end

function a:startTwo()
self:start(b.MODE_TWO,{b.SEAT_HUMAN,b.SEAT_HUMAN},self:drawStart())
end

function a:startLinked(start)
local e={b.SEAT_HUMAN,b.SEAT_REMOTE}
if not self.game.port:leads()then
e={b.SEAT_REMOTE,b.SEAT_HUMAN}
end
self:start(b.MODE_LINK,e,start)
end

function a:tickStack(input)
local e=input.pressed
local f=0
if e.up then
f=-1
elseif e.down then
f=1
end
if f~=0 then
self.selected=h.wrap(self.selected,f,b.GAME_COUNT)
self:keepInView()
self.demo:select(self.selected)
self.game.sequencer:effect(c.MOVE)
end
if e.a or e.start then
self.variant=b.VARIANT_CLASSIC
if self.selected==b.GAME_CHESS then
self:openBox(a.PHASE_VARIANTS)
else
self:openBox(a.PHASE_MODES)
end
end
end

function a:tickList(input)
local f=input.pressed
local m=self:listSize()
local e=self.list
if f.up then
e.selection=h.wrap(e.selection,-1,m)
self.game.sequencer:effect(c.MOVE)
elseif f.down then
e.selection=h.wrap(e.selection,1,m)
self.game.sequencer:effect(c.MOVE)
end
local n=d.LIST_VISIBLE
if e.selection<e.first then
e.first=e.selection
elseif e.selection>e.first+n-1 then
e.first=e.selection-n+1
end
return f.a
end

function a:back(phase)
self.phase=phase
self.noticeTicks=0
self.game.sequencer:effect(c.BACK)
end

function a:tickVariants(input)
if input.pressed.b then
self:back(a.PHASE_STACK)
return
end
if not self:tickList(input)then
return
end
self.game.sequencer:effect(c.PICK)
self.variant=self.list.selection
if self.variant==b.VARIANT_BLITZ then
self.phase=a.PHASE_CLOCK
elseif self.variant==b.VARIANT_PROBLEMS then
self.phase=a.PHASE_PROBLEMS
elseif self.variant==b.VARIANT_LEARN then
self:open(a.PHASE_LEARN)
else
self:open(a.PHASE_MODES)
end
end

function a:tickClock(input)
local e=input.pressed
if e.left or e.right then
local f=1
if e.left then
f=-1
end
self.minutes=SpiffBoy.clamp(self.minutes+f,1,#b.BLITZ_MINUTES)
self.game.sequencer:effect(c.MOVE)
end
if e.b then
self:back(a.PHASE_VARIANTS)
elseif e.a then
self.game.sequencer:effect(c.PICK)
self:open(a.PHASE_MODES)
end
end

function a:tickProblems(input)
local e=input.pressed
local m=#b.Problems
local f=0
if e.left then
f=-1
elseif e.right then
f=1
elseif e.up then
f=-d.PROBLEM_COLUMNS
elseif e.down then
f=d.PROBLEM_COLUMNS
end
if f~=0 then
self.problem=SpiffBoy.clamp(self.problem+f,1,m)
self.game.sequencer:effect(c.MOVE)
end
if e.b then
self:back(a.PHASE_VARIANTS)
elseif e.a then
self.game.sequencer:effect(c.PICK)
self:start(b.MODE_CONSOLE,{b.SEAT_HUMAN,b.SEAT_CONSOLE},nil)
end
end

function a:tickLearn(input)
if input.pressed.b then
self:back(a.PHASE_VARIANTS)
return
end
if not self:tickList(input)then
return
end
self.game.sequencer:effect(c.PICK)
if self.list.selection==a.LEARN_LESSONS then
self:open(a.PHASE_LESSONS)
else
self.variant=b.VARIANT_PRACTICE
self.phase=a.PHASE_LEVEL
end
end

function a:tickLessons(input)
if input.pressed.b then
self:open(a.PHASE_LEARN)
self.game.sequencer:effect(c.BACK)
return
end
if self:tickList(input)then
self.game.sequencer:effect(c.PICK)
self.game:openLesson(self.list.selection)
end
end

function a:tickModes(input)
if input.pressed.b then
if self.selected==b.GAME_CHESS then
self:back(a.PHASE_VARIANTS)
else
self:back(a.PHASE_STACK)
end
return
end
if not self:tickList(input)then
return
end
local e=self:modes()[self.list.selection]
if e==b.MODE_CONSOLE then
self.phase=a.PHASE_LEVEL
self.game.sequencer:effect(c.PICK)
elseif e==b.MODE_TWO then
self.game.sequencer:effect(c.PICK)
if self:hasSecrets()then
self:open(a.PHASE_CODES)
else
self:startTwo()
end
elseif e==d.ENTRY_HOWTO then
self.game.sequencer:effect(c.PICK)
self.howTo=j.new(self.game,self.selected)
self.phase=a.PHASE_HOWTO
elseif self.game.port:connected()then
self.phase=a.PHASE_WAITING
self.ticks=0
self.game.sequencer:effect(c.PICK)
else
self.noticeTicks=k
self:refuse()
end
end

function a:tickHowTo(input)
if self.howTo:tick(input)then
self.howTo=nil
self.phase=a.PHASE_MODES
end
end

function a:tickCodes(input)
if input.pressed.b then
self:open(a.PHASE_MODES)
self.list.selection=q
self.game.sequencer:effect(c.BACK)
return
end
if not self:tickList(input)then
return
end
self.game.sequencer:effect(c.PICK)
self.codes=self.list.selection==a.CODES_YES
self:startTwo()
end

function a:tickLevel(input)
local e=input.pressed
if e.left or e.right then
local f=1
if e.left then
f=-1
end
self.level=SpiffBoy.clamp(self.level+f,1,b.LEVELS)
self.game.sequencer:effect(c.MOVE)
end
if e.b then
if self.variant==b.VARIANT_PRACTICE then
self.variant=b.VARIANT_LEARN
self:open(a.PHASE_LEARN)
self.list.selection=a.LEARN_PRACTICE
self.game.sequencer:effect(c.BACK)
else
self:back(a.PHASE_MODES)
end
elseif e.a then
self.game.sequencer:effect(c.PICK)
if self:hasSides()then
self.phase=a.PHASE_SIDE
else
self:startConsole()
end
end
end

function a:tickSide(input)
local e=input.pressed
if e.left or e.right then
self.side=3-self.side
self.game.sequencer:effect(c.MOVE)
end
if e.b then
self:back(a.PHASE_LEVEL)
elseif e.a then
self.game.sequencer:effect(c.PICK)
self:startConsole()
end
end

function a:tickWaiting(input)
local e=self.game.port
if not e:connected()then
self.phase=a.PHASE_MODES
self.noticeTicks=k
return
end
if input.pressed.b then
e:sendSignal(g.BYE)
self:back(a.PHASE_MODES)
return
end
if self.ticks%r==1 then
e:sendHello(self.selected,self.variant,self.minutes)
end
local f=e:receive()
while f do
local m=f.game==self.selected and f.variant==self.variant
if f.kind==g.HELLO and m and f.minutes==self.minutes and e:leads()then
local n=self:cableStart()
e:sendStart(self.selected,self.variant,n)
self:startLinked(self:drawnOrNil(n))
return
end
if f.kind==g.START and m and not e:leads()then
self:startLinked(self:drawnOrNil(f.start))
return
end
f=e:receive()
end
end

function a:cableStart()
if self.selected==b.GAME_CHESS and self.variant==b.VARIANT_960 then
return self:drawStart()
end
return 0
end

function a:drawnOrNil(start)
if self.selected==b.GAME_CHESS and self.variant==b.VARIANT_960 then
return start
end
return nil
end

function a:drain()
local e=self.game.port
local f=e:receive()
while f do
f=e:receive()
end
end

function a:tickSlides()
for e=1,b.GAME_COUNT do
local f=0
if e==self.selected then
f=l
end
self.slides[e]=self.slides[e]+(f-self.slides[e])*t
end
end

function a:tick(input)
self.ticks=self.ticks+1
self.openTicks=self.openTicks+1
if self.shakeTicks>0 then
self.shakeTicks=self.shakeTicks-1
end
self:tickSlides()
self.demo:tick()
if self.noticeTicks>0 then
self.noticeTicks=self.noticeTicks-1
end
if self.phase==a.PHASE_WAITING then
self:tickWaiting(input)
return
end
self:drain()
self[u[self.phase]](self,input)
end

function a:draw(screen)
if self.howTo then
self.howTo:draw(screen)
return
end
d.draw(self,screen)
end
