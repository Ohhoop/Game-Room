-- Game Room (c) 2026 Ohhoop. All rights reserved. See LICENSE.txt.
require"GameRoom/Games/Main/Class"

local j=GameRoom.Main

local a=j.class()
j.Link=a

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
a.FLICK="K"
a.HAND="G"
a.BET="W"
a.STREET="Y"
a.SHOW="Z"
a.DEAL="E"
a.GIVE="I"
a.STARTER="J"
a.LAY="L"
a.CRIB="Q"

local o={H=4,S=5,M=5,R=1,B=1,D=1,F=3,A=9,P=13,C=13,U=4,N=4,O=4,V=3,K=6,G=3,W=6,Y=5,Z=4,E=7,I=3,J=2,L=4,Q=5}
local k=12
local h=128
local l=9
local f=3
local m=2
local g=128
local p=3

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
local b,c,i,n=0,0,0,0
if ship then
b,c=ship.x,ship.y
if ship.across then
i=1
end
end
if allSunk then
n=1
end
self:queue(a.ANSWER..string.char(x,y,result,index,b,c,i,n))
end

function a:sendSetup(owner,soldiers)
local c={}
for b=1,k do
c[b]=string.char(soldiers[b]+(owner[b]-1)*h)
end
self:queue(a.SETUP..table.concat(c))
end

function a:sendAction(ply,action)
local b={}
for c=1,f do
b[c]=string.char(action.attack and action.attack[c]or 0)
end
for c=1,m do
b[f+c]=string.char(action.defence and action.defence[c]or 0)
end
self:queue(a.ACTION..d(ply)..string.char(action.kind,action.a or 0,action.b or 0)
..d(action.n or 0)..table.concat(b))
end

function a:sendCars(cars)
self:queue(a.CARS..string.char(cars[1],cars[2],cars[3]))
end

local function n(value)
if value then
return 1
end
return 0
end

function a:sendRun(turn,twice,spot)
self:queue(a.RUN..string.char(turn,n(twice),spot))
end

function a:sendDrive(turn,car,spot)
self:queue(a.DRIVE..string.char(turn,car,spot))
end

function a:sendVerdict(arrested,spot)
self:queue(a.VERDICT..string.char(n(arrested),spot))
end

function a:sendFlick(ply,shot)
self:queue(a.FLICK..d(ply)..string.char(shot.spot+g,shot.aim+g,shot.power))
end

function a:sendHand(cards)
self:queue(a.HAND..string.char(cards[1],cards[2]))
end

function a:sendBet(ply,action)
self:queue(a.BET..d(ply)..string.char(action.kind)..d(action.n or 0))
end

function a:sendStreet(cards)
self:queue(a.STREET..string.char(#cards,cards[1],cards[2]or 0,cards[3]or 0))
end

function a:sendShow(seat,cards)
self:queue(a.SHOW..string.char(seat,cards[1],cards[2]))
end

function a:sendDeal(cards)
self:queue(a.DEAL..string.char(cards[1],cards[2],cards[3],cards[4],cards[5],cards[6]))
end

function a:sendGive(cards)
self:queue(a.GIVE..string.char(cards[1],cards[2]))
end

function a:sendStarter(card)
self:queue(a.STARTER..string.char(card))
end

function a:sendLay(ply,card)
self:queue(a.LAY..d(ply)..string.char(card))
end

function a:sendCrib(cards)
self:queue(a.CRIB..string.char(cards[1],cards[2],cards[3],cards[4]))
end

local function q(message,data)
if data.kind==a.LAY then
data.ply,data.card=e(message,2),string.byte(message,4)
elseif data.kind==a.STARTER then
data.card=string.byte(message,2)
else
data.cards={string.byte(message,2,#message)}
end
end

local function r(message,data)
if data.kind==a.HAND then
data.cards={string.byte(message,2,3)}
elseif data.kind==a.SHOW then
data.seat=string.byte(message,2)
data.cards={string.byte(message,3,4)}
elseif data.kind==a.STREET then
data.cards={}
for b=1,math.min(string.byte(message,2),p)do
data.cards[b]=string.byte(message,b+2)
end
else
data.ply=e(message,2)
data.action={kind=string.byte(message,4),n=e(message,5)}
end
end

local function s(message,data)
local b,c,i=string.byte(message,2,4)
if data.kind==a.CARS then
data.cars={b,c,i}
elseif data.kind==a.RUN then
data.turn,data.twice,data.spot=b,c==1,i
elseif data.kind==a.DRIVE then
data.turn,data.car,data.spot=b,c,i
else
data.arrested,data.spot=b==1,c
end
end

local function i(message,position,count)
local b={}
for t=0,count-1 do
local c=string.byte(message,position+t)
if c>0 then
b[#b+1]=c
end
end
return b
end

local function t(message,data)
data.owner,data.soldiers={},{}
for b=1,k do
local c=string.byte(message,b+1)
data.owner[b]=math.floor(c/h)+1
data.soldiers[b]=c%h
end
end

local function u(message,data)
data.ply=e(message,2)
data.action={
kind=string.byte(message,4),
a=string.byte(message,5),
b=string.byte(message,6),
n=e(message,7),
attack=i(message,l,f),
defence=i(message,l+f,m),
}
end

local function v(message)
local c=string.sub(message,1,1)
if o[c]~=#message then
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
t(message,b)
elseif c==a.ACTION then
u(message,b)
elseif c==a.CARS or c==a.RUN or c==a.DRIVE or c==a.VERDICT then
s(message,b)
elseif c==a.FLICK then
b.ply=e(message,2)
b.shot={
spot=string.byte(message,4)-g,
aim=string.byte(message,5)-g,
power=string.byte(message,6),
}
elseif c==a.HAND or c==a.BET or c==a.STREET or c==a.SHOW then
r(message,b)
elseif c==a.DEAL or c==a.GIVE or c==a.STARTER or c==a.LAY or c==a.CRIB then
q(message,b)
end
return b
end

function a:receive()
local b=self.port:receive()
while b do
local c=v(b)
if c then
return c
end
b=self.port:receive()
end
return nil
end
