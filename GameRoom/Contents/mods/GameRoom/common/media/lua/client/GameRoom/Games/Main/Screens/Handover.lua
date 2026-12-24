-- Game Room (c) 2026 Ohhoop. All rights reserved. See LICENSE.txt.
require"GameRoom/Games/Main/Class"
require"GameRoom/Games/Main/Music"
require"GameRoom/Games/Main/Screens/Common"
require"GameRoom/Games/Main/Screens/Card"

local d=GameRoom.Main
local h=d.Music
local i=d.Common
local w=d.Card
local f=d.ink
local e=d.gameText

local a=d.class()
d.Handover=a

local l="hold"
local n="enter"
local o="choose"
local m="repeat"

local x={"up","down","left","right","a","b"}
local j=3
local q=45
local y=12
local z=90
local A=3
local r=180

local b={left=16,top=20,width=148,height=80,titleTop=6,newsTop=21,promptTop=38}
local c={top=58,size=13,step=18,star=3}
local g={top=60,width=80,height=8}

local function s(game,player,step)
return setmetatable({
game=game,
player=player,
step=step,
entry={},
expected=nil,
code=nil,
news=nil,
error=nil,
errorTicks=0,
shakeTicks=0,
lockTicks=0,
failures=0,
holding=false,
holdTicks=0,
},a)
end

function a.pass(game,player,code,news)
local k=l
if code then
k=n
end
local self=s(game,player,k)
self.expected=code
self.news=news
return self
end

function a.choose(game,player)
return s(game,player,o)
end

local function t(first,second)
for k=1,j do
if first[k]~=second[k]then
return false
end
end
return true
end

function a:refuse(key)
self.error=key
self.errorTicks=z
self.shakeTicks=y
self.game.sequencer:effect(h.REFUSE)
end

function a:tickHold(input)
if input.pressed.a then
self.holding=true
end
if not input.held.a then
self.holding=false
end
if not self.holding then
self.holdTicks=0
return false
end
self.holdTicks=self.holdTicks+1
if self.holdTicks<q then
return false
end
self.game.sequencer:effect(h.PICK)
return true
end

function a:readKeys(input)
for p,k in ipairs(x)do
if input.pressed[k]and#self.entry<j then
self.entry[#self.entry+1]=k
self.error=nil
self.errorTicks=0
self.game.sequencer:effect(h.MOVE)
end
end
return#self.entry==j
end

function a:checkCode(entry)
if t(entry,self.expected)then
self.game.sequencer:effect(h.PICK)
return true
end
self:refuse("WrongCode")
self.failures=self.failures+1
if self.failures==A then
self.failures=0
self.lockTicks=r
self.errorTicks=r
end
return false
end

function a:confirmCode(entry)
if t(entry,self.expected)then
self.code=entry
self.game.sequencer:effect(h.PICK)
return true
end
self.step=o
self.expected=nil
self:refuse("CodeMismatch")
return false
end

function a:tick(input)
if self.shakeTicks>0 then
self.shakeTicks=self.shakeTicks-1
end
if self.errorTicks>0 then
self.errorTicks=self.errorTicks-1
if self.errorTicks==0 then
self.error=nil
end
end
if self.lockTicks>0 then
self.lockTicks=self.lockTicks-1
return false
end
if self.step==l then
return self:tickHold(input)
end
if not self:readKeys(input)then
return false
end
local k=self.entry
self.entry={}
if self.step==n then
return self:checkCode(k)
end
if self.step==m then
return self:confirmCode(k)
end
self.step=m
self.expected=k
return false
end

function a:titleText()
if self.step==o or self.step==m then
return e("ChooseCode",self.player)
end
return e("PassTo",self.player)
end

function a:promptText()
if self.error then
return e(self.error)
end
if self.step==l then
return e("HoldA")
end
if self.step==n then
return e("EnterCode",self.player)
end
if self.step==m then
return e("RepeatCode")
end
return nil
end

local function B(screen,centre,ticks)
local k=centre-math.floor(g.width/2)
local p=b.top+g.top
i.window(screen,k,p,g.width,g.height)
local u=math.floor((g.width-4)*ticks/q)
if u>0 then
screen:rect(k+2,p+2,u,g.height-4,f(1))
end
end

local function C(screen,art,centre,count,locked)
local u=1
if locked then
u=3
end
local D=(j-1)*c.step+c.size
local E=centre-math.floor(D/2)
local k=b.top+c.top
for v=1,j do
local p=E+(v-1)*c.step
screen:rect(p,k,c.size,c.size,f(u))
screen:rect(p+1,k+1,c.size-2,c.size-2,f(4))
if v<=count then
screen:sprite(art.star,p+c.star,k+c.star,nil,nil,nil,1)
end
end
end

function a:draw(screen)
local p=self.game.art
local k=math.floor(screen.width/2)
w.table(screen,p)
i.window(screen,b.left,b.top,b.width,b.height)
i.textCentre(screen,self:titleText(),k,b.top+b.titleTop,f(1))
if self.news then
i.textCentre(screen,e(self.news),k,b.top+b.newsTop,f(2))
end
local u=self:promptText()
if u then
i.textCentre(screen,u,k,b.top+b.promptTop,f(1))
end
if self.step==l then
B(screen,k,self.holdTicks)
return
end
local v=0
if self.shakeTicks>0 then
v=((math.floor(self.shakeTicks/2)%2)*2-1)*2
end
C(screen,p,k+v,#self.entry,self.lockTicks>0)
end
