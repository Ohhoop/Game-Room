-- Game Room (c) 2026 Ohhoop. All rights reserved. See LICENSE.txt.
require"GameRoom/Games/Main/Class"
require"GameRoom/Games/Main/Music"
require"GameRoom/Games/Main/Repeat"
require"GameRoom/Games/Main/Rules/Four"
require"GameRoom/Games/Main/Screens/Common"

local d=GameRoom.Main
local k=d.Music
local e=d.Four
local p=d.Common
local f=d.ink

local b=d.class()
d.FourView=b

local a={
left=4,
top=22,
cell=15,
disc=12,
inset=2,
hoverY=7,
shadow=3,
baseHeight=3,
feet=4,
}
local q={1,3}
local r=1
local s=0.4
local n=8
local t=4
local u=0.35
local v=10

function b.new(play)
local self=setmetatable({},b)
self.play=play
self.art=play.game.art
self.col=4
self.hoverX=a.left+(self.col-1)*a.cell+a.inset
self.fall=nil
self.shakeTicks=0
self.keys=d.Repeat.new()
return self
end

local function l(col,row)
local c=a.left+(col-1)*a.cell+a.inset
local g=a.top+(e.ROWS-row)*a.cell+a.inset
return c,g
end

function b:tickHuman(input,legal)
local c=self.play.game.sequencer
local g=self.keys:step(input)
if g~=0 then
self.col=SpiffBoy.clamp(self.col+g,1,e.COLUMNS)
c:effect(k.MOVE)
end
local i=l(self.col,1)
self.hoverX=self.hoverX+(i-self.hoverX)*u
if self.shakeTicks>0 then
self.shakeTicks=self.shakeTicks-1
end
if not input.pressed.a then
return nil
end
for j,h in ipairs(legal)do
if h==self.col then
return h
end
end
self.shakeTicks=v
c:effect(k.REFUSE)
return nil
end

function b:onMove(col)
local c=self.play.state
local h,g=l(c.lastCol,c.lastRow)
self.fall={
col=c.lastCol,
row=c.lastRow,
y=a.hoverY,
speed=r,
target=g,
bounce=nil,
}
end

function b:onTakeBack()
self.fall=nil
end

function b:refuse(move)
end

function b:busy()
return self.fall~=nil
end

function b:animate()
local c=self.fall
if c.bounce then
c.bounce=c.bounce+1
if c.bounce>=n then
self.fall=nil
end
return
end
c.speed=c.speed+s
c.y=c.y+c.speed
if c.y>=c.target then
c.y=c.target
c.bounce=0
self.play.game.sequencer:effect(k.PLACE)
end
end

function b:alert()
return nil
end

function b.disc(screen,art,player,x,y)
screen:layers(art.discs,(player-1)*a.disc,a.disc,a.disc,x,y,q)
end

function b:drawDisc(screen,player,x,y)
b.disc(screen,self.art,player,x,y)
end

function b:campIcon(screen,side,x,y)
self:drawDisc(screen,side,x,y)
end

function b:taken(side)
return{}
end

local function w(line,col,row)
if not line then
return false
end
for g,c in ipairs(line)do
if c[1]==col and c[2]==row then
return true
end
end
return false
end

local function x(fall)
if not fall.bounce then
return math.floor(fall.y)
end
local c=fall.bounce/n
return fall.target-math.floor(math.sin(c*math.pi)*t)
end

function b:drawHeld(screen)
local c=0
if self.shakeTicks>0 then
c=((math.floor(self.shakeTicks/2)%2)*2-1)*2
end
self:drawDisc(screen,self.play.state.turn,math.floor(self.hoverX+0.5)+c,a.hoverY)
end

function b:draw(screen)
local m=self.play.state
local c=self.fall
local i=e.COLUMNS*a.cell
local g=e.ROWS*a.cell
screen:rect(a.left+a.shadow,a.top+a.shadow,i,g,f(1))
screen:rect(a.left,a.top,i,g,f(4))
local y=self.play.result and not p.blinkOn(self.play.ticks)
for h=1,e.COLUMNS do
for j=1,m.heights[h]do
local z,o=l(h,j)
if c and c.col==h and c.row==j then
o=x(c)
end
if not(y and w(m.line,h,j))then
self:drawDisc(screen,m.cells[h][j],z,o)
end
end
end
screen:sprite(self.art.four_board,a.left,a.top,nil,nil,nil,2)
screen:rect(a.left-3,a.top+g,i+6,a.baseHeight,f(1))
screen:rect(a.left-3,a.top+g+a.baseHeight,a.feet,a.feet,f(1))
screen:rect(a.left+i-1,a.top+g+a.baseHeight,a.feet,a.feet,f(1))
if not c and self.play:humanToMove()then
self:drawHeld(screen)
end
end
