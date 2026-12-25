-- Game Room (c) 2026 Ohhoop. All rights reserved. See LICENSE.txt.
require"GameRoom/Games/Main/Class"
require"GameRoom/Games/Main/AI/Search"
require"GameRoom/Games/Main/AI/FleetAI"
require"GameRoom/Games/Main/Rules/Chess"
require"GameRoom/Games/Main/Rules/Draughts"
require"GameRoom/Games/Main/Rules/Four"
require"GameRoom/Games/Main/Rules/Fleet"
require"GameRoom/Games/Main/Screens/ChessView"
require"GameRoom/Games/Main/Screens/ConquestDemo"
require"GameRoom/Games/Main/Screens/FugitiveDemo"
require"GameRoom/Games/Main/Screens/CrokinoleDemo"
require"GameRoom/Games/Main/Screens/PokerDemo"
require"GameRoom/Games/Main/Screens/CribbageDemo"

local a=GameRoom.Main
local x=a.Search
local d=a.Fleet
local y=a.FleetAI
local g=a.Four
local i=a.ink

local c=a.class()
a.Demo=c

local f={left=92,width=86,middle=72}
local m=50
local r=150
local s=24
local z=0.3
local A=3

local B={
[a.GAME_CHESS]={rules=a.Chess,depth=1,noise=40,budget=60,maxPly=120},
[a.GAME_CHECKERS]={rules=a.Draughts,depth=2,noise=30,budget=60,maxPly=120},
[a.GAME_FOUR]={rules=a.Four,depth=3,noise=10,budget=200,maxPly=42},
}

local t={
[a.GAME_CONQUEST]=a.ConquestDemo,
[a.GAME_FUGITIVE]=a.FugitiveDemo,
[a.GAME_CROKINOLE]=a.CrokinoleDemo,
[a.GAME_POKER]=a.PokerDemo,
[a.GAME_CRIBBAGE]=a.CribbageDemo,
}

local b={
chessCell=10,
chessPiece=9,
draughtsCell=8,
draughtsPiece=7,
fourCell=11,
disc=9,
seaCell=8,
seaSpan=81,
ship=8,
hitInset=2,
missInset=3,
}
local C={1,4}
local D={1,2,4}
local E={1,4}
local F={1,2,4}
local G={1,3}
local H={1,2,3}

function c.new(game,selected)
local self=setmetatable({},c)
self.game=game
self.art=game.art
self.random=game.random
self:select(selected)
return self
end

function c:select(selected)
self.selected=selected
self.ticks=0
self.wait=m
self.over=false
self.lastMove=nil
self.fall=nil
self.search=nil
self.scene=nil
if t[selected]then
self.scene=t[selected].new(self.game)
return
end
if selected==a.GAME_FLEET then
self.sea=d.randomSea(self.random)
self.view=d.newView()
self.aim=nil
return
end
self.play=B[selected]
self.state=self.play.rules.new()
self.ply=0
end

function c:tickBoard()
local e=self.play
if self.fall then
self.fall.speed=self.fall.speed+z
self.fall.y=self.fall.y+self.fall.speed
if self.fall.y>=self.fall.target then
self.fall=nil
end
return
end
if not self.search then
self.search=x.new(e.rules,self.state,e.depth,e.budget,true)
end
local j=self.search:step()
self.wait=self.wait-1
if not j or self.wait>0 then
return
end
local h=self.search:choose(self.random,e.noise)
self.search=nil
self.wait=m
e.rules.play(self.state,h)
if e.rules.record then
e.rules.record(self.state)
end
self.ply=self.ply+1
self.lastMove=h
if self.selected==a.GAME_FOUR then
self:startFall()
end
local k=e.rules.result(self.state,e.rules.moves(self.state))
if k or self.ply>=e.maxPly then
self.over=true
self.wait=r
end
end

function c:startFall()
local j,e=self:fourFrame()
local h=e+(g.ROWS-self.state.lastRow)*b.fourCell+1
self.fall={col=self.state.lastCol,row=self.state.lastRow,y=e-b.disc-2,speed=0,target=h}
end

function c:tickFleet()
self.wait=self.wait-1
if self.wait>0 then
return
end
if not self.aim then
local e,h=y.choose(self.view,A,self.random)
self.aim={x=e,y=h}
self.wait=s
return
end
local e,h,j=d.receive(self.sea,self.aim.x,self.aim.y)
d.mark(self.view,self.aim.x,self.aim.y,e,self.sea.ships[h])
self.aim=nil
self.wait=m-s
if j then
self.over=true
self.wait=r
end
end

function c:tick()
self.ticks=self.ticks+1
if self.scene then
self.scene:tick()
return
end
if self.over then
self.wait=self.wait-1
if self.wait<=0 then
self:select(self.selected)
end
return
end
if self.selected==a.GAME_FLEET then
self:tickFleet()
else
self:tickBoard()
end
end

function c:fourFrame()
local e=g.COLUMNS*b.fourCell
local h=g.ROWS*b.fourCell
local j=f.left+math.floor((f.width-e)/2)
local k=f.middle-math.floor(h/2)+6
return j,k,e,h
end

local function n(size)
return f.left+math.floor((f.width-size)/2),f.middle-math.floor(size/2)
end

local function j(screen,left,top,width,height)
screen:rect(left-1,top-1,width+4,height+4,i(1))
screen:rect(left,top,width,height,i(4))
end

function c:drawChess(screen)
local q=a.Chess
local e=b.chessCell
local l=e*8
local h,k=n(l)
j(screen,h,k,l,l)
screen:sprite(self.art.mini_chess_board,h,k,nil,nil,nil,3)
if self.lastMove then
for v,o in ipairs({self.lastMove.from,self.lastMove.to})do
local p,u=q.coords(o)
screen:rect(h+u*e,k+p*e+e-1,e,1,i(2))
end
end
local w=self.state.board
for u=1,64 do
local o=w[u]
if o~=0 then
local I,J=q.coords(u)
local p=a.ChessView.SHEET[math.abs(o)]
local v=C
if o<0 then
p=p+6
v=D
end
screen:layers(self.art.mini_chess,p*b.chessPiece,b.chessPiece,b.chessPiece,
h+J*e+1,k+I*e,v)
end
end
end

function c:drawCheckers(screen)
local e=a.Draughts
local h=b.draughtsCell
local k=h*e.SIZE
local l,o=n(k)
j(screen,l,o,k,k)
screen:sprite(self.art.mini_draughts_board,l,o,nil,nil,nil,3)
local w=self.state.board
for u=1,e.SIZE*e.SIZE do
local p=w[u]
if p~=0 then
local I,J=e.coords(u)
local q=math.abs(p)-1
local v=E
if p<0 then
q=q+2
v=F
end
screen:layers(self.art.mini_draughts,q*b.draughtsPiece,b.draughtsPiece,b.draughtsPiece,
l+J*h+1,o+I*h+1,v)
end
end
end

function c:drawFour(screen)
local e,h,p,q=self:fourFrame()
local u=b.fourCell
j(screen,e,h,p,q)
local v=self.state
local k=self.fall
for l=1,g.COLUMNS do
for o=1,v.heights[l]do
local I=e+(l-1)*u+1
local w=h+(g.ROWS-o)*u+1
if k and k.col==l and k.row==o then
w=math.floor(k.y)
end
screen:layers(self.art.mini_discs,(v.cells[l][o]-1)*b.disc,b.disc,b.disc,I,w,G)
end
end
screen:sprite(self.art.mini_four_board,e,h,nil,nil,nil,2)
screen:rect(e-3,h+q,p+6,2,i(1))
end

function c:drawShip(screen,ship,left,top)
for h,k in ipairs(d.shipCells(ship.length,ship.x,ship.y,ship.across))do
local e=1
if h==1 then
e=0
elseif h==ship.length then
e=2
end
if not ship.across then
e=e+3
end
screen:layers(self.art.mini_ships,e*b.ship,b.ship,b.ship,
left+k[1]*b.seaCell+1,top+k[2]*b.seaCell+1,H)
end
end

function c:drawFleet(screen)
local k=b.seaSpan
local e,h=n(k)
j(screen,e,h,k,k)
screen:sprite(self.art.mini_sea_grid,e,h,nil,nil,nil,2)
for o,l in ipairs(self.view.sunk)do
self:drawShip(screen,l,e,h)
end
for l=0,d.SIZE-1 do
for o=0,d.SIZE-1 do
local p=self.view.cells[d.cell(o,l)]
local q=e+o*b.seaCell
local u=h+l*b.seaCell
if p==d.MISS then
screen:sprite(self.art.mini_miss,q+b.missInset,u+b.missInset,nil,nil,nil,2)
elseif p~=d.UNKNOWN then
screen:sprite(self.art.mini_hit,q+b.hitInset,u+b.hitInset,nil,nil,nil,1)
end
end
end
if self.aim and math.floor(self.ticks/6)%2==0 then
local l=b.seaCell+1
screen:sprite(self.art.cursor_10,e+self.aim.x*b.seaCell,h+self.aim.y*b.seaCell,l,l,nil,1)
end
end

function c:draw(screen)
if self.scene then
self.scene:draw(screen)
elseif self.selected==a.GAME_FLEET then
self:drawFleet(screen)
elseif self.selected==a.GAME_FOUR then
self:drawFour(screen)
elseif self.selected==a.GAME_CHESS then
self:drawChess(screen)
else
self:drawCheckers(screen)
end
end
