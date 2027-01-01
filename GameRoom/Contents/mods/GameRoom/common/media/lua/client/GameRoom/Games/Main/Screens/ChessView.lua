-- Game Room (c) 2026 Ohhoop. All rights reserved. See LICENSE.txt.
require"GameRoom/Games/Main/Class"
require"GameRoom/Games/Main/Music"
require"GameRoom/Games/Main/Repeat"
require"GameRoom/Games/Main/Rules/Chess"
require"GameRoom/Games/Main/Screens/Common"
require"GameRoom/Games/Main/Screens/Coach"

local h=GameRoom.Main
local e=h.Music
local b=h.Chess
local i=h.Common
local r=h.Coach
local f=h.ink

local c=h.class()
h.ChessView=c

c.SHEET={
[b.PAWN]=5,
[b.KNIGHT]=4,
[b.BISHOP]=3,
[b.ROOK]=2,
[b.QUEEN]=1,
[b.KING]=0,
}

local a={
left=4,
top=8,
cell=13,
piece=12,
mini=9,
dot=3,
shadow=2,
promoTop=46,
promoStep=16,
}
local l=8
local s=12
local t=2
local m={1,4}
local n={1,2,4}
local u={b.QUEEN,b.ROOK,b.BISHOP,b.KNIGHT,b.PAWN}

function c.new(play)
local self=setmetatable({},c)
self.play=play
self.art=play.game.art
self.flip=play:viewSide()==2
self.col=4
self.row=6
self.selected=nil
self.promotions=nil
self.promoIndex=1
self.lastMove=nil
self.slide=nil
self.shake=nil
self.keys=h.Repeat.new()
return self
end

function c:squareAt(row,col)
if self.flip then
return b.square(7-row,7-col)
end
return b.square(row,col)
end

function c:squarePosition(square)
local d,g=b.coords(square)
if self.flip then
d,g=7-d,7-g
end
return a.left+g*a.cell,a.top+d*a.cell
end

local function k(legal,from,to)
local d={}
for j,g in ipairs(legal)do
if g.from==from and(to==nil or g.to==to)then
d[#d+1]=g
end
end
return d
end

function c:tickPromotion(input)
local d=self.keys:step(input)
if d~=0 then
self.promoIndex=i.wrap(self.promoIndex,d,#self.promotions)
self.play.game.sequencer:effect(e.MOVE)
end
if input.pressed.b then
self.promotions=nil
self.play.game.sequencer:effect(e.BACK)
return nil
end
if input.pressed.a then
local j=b.PROMOTIONS[self.promoIndex]
for o,g in ipairs(self.promotions)do
if g.promo==j then
self.promotions=nil
self.selected=nil
return g
end
end
end
return nil
end

function c:tickHuman(input,legal)
if self.promotions then
return self:tickPromotion(input)
end
local d=self.play.game.sequencer
local o,p=self.keys:step(input)
if o~=0 or p~=0 then
self.col=SpiffBoy.clamp(self.col+o,0,7)
self.row=SpiffBoy.clamp(self.row+p,0,7)
d:effect(e.MOVE)
end
if input.pressed.b and self.selected then
self.selected=nil
d:effect(e.BACK)
return nil
end
if not input.pressed.a then
return nil
end
local g=self:squareAt(self.row,self.col)
if self.selected then
local j=k(legal,self.selected,g)
if#j==1 then
self.selected=nil
return j[1]
end
if#j>1 then
self.promotions=j
self.promoIndex=1
d:effect(e.PICK)
return nil
end
end
if#k(legal,g,nil)>0 then
self.selected=g
d:effect(e.LIFT)
else
self.shake={square=g,ticks=0}
d:effect(e.REFUSE)
end
return nil
end

function c:onMove(move)
self.lastMove=move
self.selected=nil
local g=self.play.state.board
local d={}
if move.flag==b.FLAG_CASTLE then
d[1]={from=move.from,to=move.kingTo,piece=g[move.kingTo]}
d[2]={from=move.rookFrom,to=move.rookTo,piece=g[move.rookTo]}
else
d[1]={from=move.from,to=move.to,piece=g[move.to]}
end
local j=nil
if move.captured~=0 then
j={square=move.to,piece=move.captured}
if move.flag==b.FLAG_PASSANT then
local o=b.coords(move.from)
local q,p=b.coords(move.to)
j.square=b.square(o,p)
end
end
self.slide={ticks=0,movers=d,taken=j,move=move}
end

function c:onTakeBack()
self.lastMove=nil
self.selected=nil
self.slide=nil
end

function c:refuse(move)
self.selected=nil
self.shake={square=move.from,ticks=0}
end

function c:busy()
return self.slide~=nil or self.shake~=nil
end

function c:landingSound(slide)
if slide.move.promo>0 then
return e.CROWN
end
if self.play.result==nil and b.inCheck(self.play.state)then
return e.CHECK
end
if slide.taken then
return e.CAPTURE
end
return e.PLACE
end

function c:animate()
if self.slide then
self.slide.ticks=self.slide.ticks+1
if self.slide.ticks>=l then
local d=self.slide
self.slide=nil
self.play.game.sequencer:effect(self:landingSound(d))
end
end
if self.shake then
self.shake.ticks=self.shake.ticks+1
if self.shake.ticks>=s then
self.shake=nil
end
end
end

function c:alert()
if self.play.result==nil and b.inCheck(self.play.state)then
return"Check"
end
return nil
end

function c:drawPiece(screen,piece,x,y)
local d=c.SHEET[math.abs(piece)]
local g=m
if piece<0 then
d=d+6
g=n
end
screen:layers(self.art.chess_pieces,d*a.piece,a.piece,a.piece,x,y,g)
end

function c:campIcon(screen,side,x,y)
local d=1
if side==2 then
d=-1
end
self:drawPiece(screen,d*b.KING,x,y)
end

function c:taken(side)
local d={0,0,0,0,0,0}
for o,j in ipairs(self.play.history)do
local g=math.abs(j.undo.move.captured)
if j.side==side and g>0 then
d[g]=d[g]+1
end
end
local o,p=6,n
if side==2 then
o,p=0,m
end
local g={}
for q,j in ipairs(u)do
if d[j]>0 then
g[#g+1]={sheet="mini_chess",cell=c.SHEET[j]+o,size=a.mini,shades=p,count=d[j]}
end
end
return g
end

function c:hiddenSquares()
local d={}
if self.slide then
for j,g in ipairs(self.slide.movers)do
d[g.to]=true
end
end
return d
end

function c:drawMarks(screen)
local g=a.cell
local d=self.play
if self.lastMove and not self.slide then
for q,j in ipairs({self.lastMove.from,self.lastMove.to})do
local o,p=self:squarePosition(j)
screen:rect(o,p+g-1,g,1,f(2))
end
end
if self.selected then
local j,o=self:squarePosition(self.selected)
screen:rect(j,o,g,g,f(2))
end
if b.inCheck(d.state)and i.blinkOn(d.ticks)then
local j=d.state.kings.white
if d.state.turn==-1 then
j=d.state.kings.black
end
local o,p=self:squarePosition(j)
screen:rect(o,p,g,g,f(1))
end
if d.hint and math.floor(d.ticks/10)%2==0 then
for q,j in ipairs({d.hint.from,d.hint.to})do
local o,p=self:squarePosition(j)
screen:rect(o,p,g,g,f(2))
end
end
if d:practising()and d:humanToMove()and math.floor(d.ticks/20)%2==0 then
for q,p in ipairs(r.threatened(d.state,d.state.turn))do
local j,o=self:squarePosition(p)
screen:rect(j,o,3,3,f(1))
screen:rect(j+g-3,o,3,3,f(1))
end
end
end

function c:drawPieces(screen)
local o=self.play.state.board
local v=self:hiddenSquares()
for d=1,64 do
if o[d]~=0 and not v[d]then
local g,j=self:squarePosition(d)
if self.shake and self.shake.square==d then
g=g+((math.floor(self.shake.ticks/2)%2)*2-1)
end
if d==self.selected then
j=j-2
end
self:drawPiece(screen,o[d],g+1,j)
end
end
local d=self.slide
if not d then
return
end
if d.taken and math.floor(d.ticks/t)%2==0 then
local g,j=self:squarePosition(d.taken.square)
self:drawPiece(screen,d.taken.piece,g+1,j)
end
local g=d.ticks/l
for A,j in ipairs(d.movers)do
local p,q=self:squarePosition(j.from)
local w,x=self:squarePosition(j.to)
local y=math.floor(p+(w-p)*g+0.5)
local z=math.floor(q+(x-q)*g+0.5)-math.floor(math.sin(g*math.pi)*3)
self:drawPiece(screen,j.piece,y+1,z)
end
end

function c:drawCursor(screen)
local d=a.cell
if self.selected then
local g=math.floor((d-a.dot)/2)
for q,j in ipairs(k(self.play.legal,self.selected,nil))do
local o,p=self:squarePosition(j.to)
screen:rect(o+g,p+g,a.dot,a.dot,f(1))
end
end
if self.play:humanToMove()and not self.promotions and i.blinkOn(self.play.ticks)then
local g=a.left+self.col*d
local j=a.top+self.row*d
screen:sprite(self.art.cursor_13,g,j,nil,nil,nil,1)
end
end

function c:drawPromotion(screen)
local p=self.play.state.turn
local d=#b.PROMOTIONS*a.promoStep+6
local g=a.left+math.floor((a.cell*8-d)/2)
i.window(screen,g,a.promoTop,d,a.promoStep+4)
for j,q in ipairs(b.PROMOTIONS)do
local o=g+3+(j-1)*a.promoStep
self:drawPiece(screen,p*q,o+2,a.promoTop+4)
if j==self.promoIndex and i.blinkOn(self.play.ticks)then
screen:sprite(self.art.cursor_15,o,a.promoTop+2,nil,nil,nil,1)
end
end
end

function c:draw(screen)
local d=a.cell*8
screen:rect(a.left+a.shadow,a.top+a.shadow,d+2,d+2,f(1))
screen:rect(a.left-1,a.top-1,d+2,d+2,f(1))
screen:rect(a.left,a.top,d,d,f(4))
screen:sprite(self.art.chess_board,a.left,a.top,nil,nil,nil,3)
self:drawMarks(screen)
self:drawPieces(screen)
self:drawCursor(screen)
if self.promotions then
self:drawPromotion(screen)
end
end
