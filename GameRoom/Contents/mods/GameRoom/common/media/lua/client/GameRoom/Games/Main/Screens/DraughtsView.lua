-- Game Room (c) 2026 Ohhoop. All rights reserved. See LICENSE.txt.
require"GameRoom/Games/Main/Class"
require"GameRoom/Games/Main/Music"
require"GameRoom/Games/Main/Repeat"
require"GameRoom/Games/Main/Rules/Draughts"
require"GameRoom/Games/Main/Screens/Common"

local f=GameRoom.Main
local d=f.Music
local g=f.Draughts
local o=f.Common
local h=f.ink

local b=f.class()
f.DraughtsView=b

local e=g.SIZE
local a={
left=5,
top=10,
cell=10,
piece=9,
mini=7,
dot=2,
shadow=2,
}
local j=7
local w=90
local z=4
local A=20
local p={1,4}
local q={1,2,4}
local B=5
local r=0
local C=1
local l={0,2,3,4,1}
local s={0,2,3,2,0}
local m=4
b.FRAME_MAN=r
b.TURN_FRAMES=l
b.TURN_LIFT=s
b.TURN_FRAME_TICKS=m

function b.new(play)
local self=setmetatable({},b)
self.play=play
self.art=play.game.art
self.flip=play:viewSide()==2
self.col=4
self.row=6
self.path=nil
self.lastMove=nil
self.hop=nil
self.turn=nil
self.mustTicks=0
self.keys=f.Repeat.new()
return self
end

function b:squareAt(row,col)
if self.flip then
return g.square(e-1-row,e-1-col)
end
return g.square(row,col)
end

function b:squarePosition(square)
local c,i=g.coords(square)
if self.flip then
c,i=e-1-c,e-1-i
end
return a.left+i*a.cell,a.top+c*a.cell
end

function b:candidates(legal,path)
local i={}
for t,c in ipairs(legal)do
if c.from==path[1]and#c.path>=#path-1 then
local k=true
for n=2,#path do
if c.path[n-1]~=path[n]then
k=false
break
end
end
if k then
i[#i+1]=c
end
end
end
return i
end

local function D(moves,square)
local c=nil
for k,i in ipairs(moves)do
if i.to==square then
if c then
return nil
end
c=i
end
end
return c
end

function b:pick(legal,square)
local c=self.play.game.sequencer
if#self:candidates(legal,{square})>0 then
self.path={square}
c:effect(d.LIFT)
return
end
local i=self.play.state.board[square]
if i*self.play.state.turn>0 and#legal>0 and#legal[1].captured>0 then
self.play:say("MustCapture")
self.mustTicks=w
end
c:effect(d.REFUSE)
end

function b:tickHuman(input,legal)
local n=self.play.game.sequencer
if self.mustTicks>0 then
self.mustTicks=self.mustTicks-1
end
local t,u=self.keys:step(input)
if t~=0 or u~=0 then
self.col=SpiffBoy.clamp(self.col+t,0,e-1)
self.row=SpiffBoy.clamp(self.row+u,0,e-1)
n:effect(d.MOVE)
end
if input.pressed.b and self.path then
self.path=nil
n:effect(d.BACK)
return nil
end
if not input.pressed.a then
return nil
end
local i=self:squareAt(self.row,self.col)
if not self.path then
self:pick(legal,i)
return nil
end
local x=self:candidates(legal,self.path)
local c={}
for k,v in ipairs(self.path)do
c[k]=v
end
c[#c+1]=i
local k=self:candidates(legal,c)
if#k>0 then
self.path=c
if#k==1 and#k[1].path==#c-1 then
self.path=nil
return k[1]
end
n:effect(d.PICK)
return nil
end
local v=D(x,i)
if v then
self.path=nil
return v
end
self.path=nil
self:pick(legal,i)
return nil
end

function b:onMove(move)
self.lastMove=move
self.path=nil
local c={move.from}
for k,i in ipairs(move.path)do
c[#c+1]=i
end
local i=self.play.history
self.hop={
ticks=0,
stops=c,
piece=self.play.state.board[move.to],
captured=move.captured,
removed=i[#i].undo.removed,
crown=move.crown,
}
end

function b:onTakeBack()
self.lastMove=nil
self.path=nil
self.hop=nil
self.turn=nil
end

function b:refuse(move)
self.path=nil
end

function b:busy()
return self.hop~=nil or self.turn~=nil
end

function b:animate()
if self.turn then
self.turn.ticks=self.turn.ticks+1
if self.turn.ticks>=#l*m then
self.turn=nil
end
return
end
local c=self.hop
c.ticks=c.ticks+1
if c.ticks>=(#c.stops-1)*j then
self.hop=nil
if c.crown then
self.turn={ticks=0,square=c.stops[#c.stops],piece=c.piece}
self.play.game.sequencer:effect(d.CROWN)
elseif#c.captured>0 then
self.play.game.sequencer:effect(d.CAPTURE)
else
self.play.game.sequencer:effect(d.PLACE)
end
elseif c.ticks%j==0 then
if#c.captured>0 then
self.play.game.sequencer:effect(d.CAPTURE)
else
self.play.game.sequencer:effect(d.MOVE)
end
end
end

function b:alert()
return nil
end

function b.frame(screen,art,colour,frame,x,y)
local c=frame
local i=p
if colour<0 then
c=c+B
i=q
end
screen:layers(art.draughts_pieces,c*a.piece,a.piece,a.piece,x,y,i)
end

function b:drawFrame(screen,colour,frame,x,y)
b.frame(screen,self.art,colour,frame,x,y)
end

function b:drawPiece(screen,piece,x,y)
local c=r
if math.abs(piece)==g.KING then
c=C
end
local i=1
if piece<0 then
i=-1
end
self:drawFrame(screen,i,c,x,y)
end

function b:drawTurn(screen)
local c=self.turn
local i=math.floor(c.ticks/m)+1
local n,t=self:squarePosition(c.square)
local k=1
if c.piece<0 then
k=-1
end
self:drawFrame(screen,k,l[i],n+1,t+1-s[i])
end

function b:campIcon(screen,side,x,y)
local c=1
if side==2 then
c=-1
end
self:drawPiece(screen,c*g.MAN,x+1,y+1)
end

function b:taken(side)
local i=-1
local k,n=2,q
if side==2 then
i=1
k,n=0,p
end
local c=0
for u,t in ipairs(self.play.state.board)do
if t*i>0 then
c=c+1
end
end
local t=A-c
if t==0 then
return{}
end
return{{sheet="mini_draughts",cell=k,size=a.mini,shades=n,count=t}}
end

function b:hopPosition()
local c=self.hop
local i=math.floor(c.ticks/j)
local k=(c.ticks%j)/j
local n,t=self:squarePosition(c.stops[i+1])
local u,v=self:squarePosition(c.stops[math.min(i+2,#c.stops)])
local x=math.floor(n+(u-n)*k+0.5)
local y=math.floor(t+(v-t)*k+0.5)-math.floor(math.sin(k*math.pi)*z)
return x,y,i
end

function b:drawTargets(screen)
local c=math.floor((a.cell-a.dot)/2)
for u,k in ipairs(self:candidates(self.play.legal,self.path))do
local i=k.path[#self.path]
if i then
local n,t=self:squarePosition(i)
screen:rect(n+c,t+c,a.dot,a.dot,h(4))
end
end
end

function b:drawPieces(screen)
local n=self.play.state.board
local c=self.hop
for i=1,e*e do
local t=(c and i==c.stops[#c.stops])or(self.turn and i==self.turn.square)
if n[i]~=0 and not t then
local u,k=self:squarePosition(i)
if self.path and i==self.path[1]then
k=k-2
end
self:drawPiece(screen,n[i],u+1,k+1)
end
end
if self.turn then
self:drawTurn(screen)
end
if not c then
return
end
local k,t,u=self:hopPosition()
for i,v in ipairs(c.captured)do
if i>u or math.floor(c.ticks/2)%2==0 then
local x,y=self:squarePosition(v)
self:drawPiece(screen,c.removed[i],x+1,y+1)
end
end
local i=c.piece
if c.crown then
i=c.piece/math.abs(c.piece)*g.MAN
end
self:drawPiece(screen,i,k+1,t+1)
end

function b:draw(screen)
local c=a.cell*e
screen:rect(a.left+a.shadow,a.top+a.shadow,c+2,c+2,h(1))
screen:rect(a.left-1,a.top-1,c+2,c+2,h(1))
screen:rect(a.left,a.top,c,c,h(4))
screen:sprite(self.art.draughts_board,a.left,a.top,nil,nil,nil,3)
if self.lastMove and not self.hop then
for t,i in ipairs({self.lastMove.from,self.lastMove.to})do
local k,n=self:squarePosition(i)
screen:rect(k,n,a.cell,a.cell,h(2))
end
end
if self.path then
for t,i in ipairs(self.path)do
local k,n=self:squarePosition(i)
screen:rect(k,n,a.cell,a.cell,h(1))
end
end
if self.mustTicks>0 and o.blinkOn(self.mustTicks)then
local k={}
for u,i in ipairs(self.play.legal)do
if not k[i.from]then
k[i.from]=true
local n,t=self:squarePosition(i.from)
screen:rect(n,t,a.cell,a.cell,h(1))
end
end
end
self:drawPieces(screen)
if self.path then
self:drawTargets(screen)
end
if self.play:humanToMove()and o.blinkOn(self.play.ticks)then
local i=a.left+self.col*a.cell
local k=a.top+self.row*a.cell
screen:sprite(self.art.cursor_10,i,k,nil,nil,nil,1)
end
end
