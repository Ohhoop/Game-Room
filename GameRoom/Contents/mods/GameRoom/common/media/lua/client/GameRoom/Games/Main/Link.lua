-- Game Room (c) 2026 Ohhoop. All rights reserved. See LICENSE.txt.
require"GameRoom/Games/Main/Class"

local i=GameRoom.Main

local a=i.class()
i.Link=a

a.HELLO="H"
a.START="S"
a.MOVE="M"
a.RESIGN="R"
a.BYE="B"
a.READY="D"
a.FIRE="F"
a.ANSWER="A"
a.SETUP="P"
a.ACTION="C"
a.CARS="U"
a.RUN="N"
a.DRIVE="O"
a.VERDICT="V"

local n={H=4,S=5,M=5,R=1,B=1,D=1,F=3,A=9,P=13,C=13,U=4,N=4,O=4,V=3}
local j=12
local g=128
local k=9
local f=3
local l=2

function a.new(port)
return setmetatable({port=port,outbox={}},a)
end

function a:connected()
return self.port:isConnected()
end

function a:seat()
return self.port:seat()
end

function a:leads()
return self.port:seat()==1
end

function a:queue(message)
self.outbox[#self.outbox+1]=message
end

function a:flush()
while#self.outbox>0 do
if not self.port:send(self.outbox[1])then
return
end
table.remove(self.outbox,1)
end
end

local function d(value)
return string.char(math.floor(value/256)%256,value%256)
end

local function e(message,position)
return string.byte(message,position)*256+string.byte(message,position+1)
end

function a:sendHello(game,variant,minutes)
self:queue(a.HELLO..string.char(game,variant,minutes))
end

function a:sendStart(game,variant,start)
self:queue(a.START..string.char(game,variant)..d(start))
end

function a:sendMove(ply,index)
self:queue(a.MOVE..d(ply)..d(index))
end

function a:sendSignal(kind)
self:queue(kind)
end

function a:sendFire(x,y)
self:queue(a.FIRE..string.char(x,y))
end

function a:sendAnswer(x,y,result,index,ship,allSunk)
local b,c,h,m=0,0,0,0
if ship then
b,c=ship.x,ship.y
if ship.across then
h=1
end
end
if allSunk then
m=1
end
self:queue(a.ANSWER..string.char(x,y,result,index,b,c,h,m))
end

function a:sendSetup(owner,soldiers)
local c={}
for b=1,j do
c[b]=string.char(soldiers[b]+(owner[b]-1)*g)
end
self:queue(a.SETUP..table.concat(c))
end

function a:sendAction(ply,action)
local b={}
for c=1,f do
b[c]=string.char(action.attack and action.attack[c]or 0)
end
for c=1,l do
b[f+c]=string.char(action.defence and action.defence[c]or 0)
end
self:queue(a.ACTION..d(ply)..string.char(action.kind,action.a or 0,action.b or 0)
..d(action.n or 0)..table.concat(b))
end

function a:sendCars(cars)
self:queue(a.CARS..string.char(cars[1],cars[2],cars[3]))
end

local function m(value)
if value then
return 1
end
return 0
end

function a:sendRun(turn,twice,spot)
self:queue(a.RUN..string.char(turn,m(twice),spot))
end

function a:sendDrive(turn,car,spot)
self:queue(a.DRIVE..string.char(turn,car,spot))
end

function a:sendVerdict(arrested,spot)
self:queue(a.VERDICT..string.char(m(arrested),spot))
end

local function o(message,data)
local b,c,h=string.byte(message,2,4)
if data.kind==a.CARS then
data.cars={b,c,h}
elseif data.kind==a.RUN then
data.turn,data.twice,data.spot=b,c==1,h
elseif data.kind==a.DRIVE then
data.turn,data.car,data.spot=b,c,h
else
data.arrested,data.spot=b==1,c
end
end

local function h(message,position,count)
local b={}
for p=0,count-1 do
local c=string.byte(message,position+p)
if c>0 then
b[#b+1]=c
end
end
return b
end

local function p(message,data)
data.owner,data.soldiers={},{}
for b=1,j do
local c=string.byte(message,b+1)
data.owner[b]=math.floor(c/g)+1
data.soldiers[b]=c%g
end
end

local function q(message,data)
data.ply=e(message,2)
data.action={
kind=string.byte(message,4),
a=string.byte(message,5),
b=string.byte(message,6),
n=e(message,7),
attack=h(message,k,f),
defence=h(message,k+f,l),
}
end

local function r(message)
local c=string.sub(message,1,1)
if n[c]~=#message then
return nil
end
local b={kind=c}
if c==a.HELLO then
b.game=string.byte(message,2)
b.variant=string.byte(message,3)
b.minutes=string.byte(message,4)
elseif c==a.START then
b.game=string.byte(message,2)
b.variant=string.byte(message,3)
b.start=e(message,4)
elseif c==a.MOVE then
b.ply=e(message,2)
b.index=e(message,4)
elseif c==a.FIRE then
b.x=string.byte(message,2)
b.y=string.byte(message,3)
elseif c==a.ANSWER then
b.x=string.byte(message,2)
b.y=string.byte(message,3)
b.result=string.byte(message,4)
b.index=string.byte(message,5)
b.ship={x=string.byte(message,6),y=string.byte(message,7),across=string.byte(message,8)==1}
b.allSunk=string.byte(message,9)==1
elseif c==a.SETUP then
p(message,b)
elseif c==a.ACTION then
q(message,b)
elseif c==a.CARS or c==a.RUN or c==a.DRIVE or c==a.VERDICT then
o(message,b)
end
return b
end

function a:receive()
local b=self.port:receive()
while b do
local c=r(b)
if c then
return c
end
b=self.port:receive()
end
return nil
end
