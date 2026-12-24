-- Game Room (c) 2026 Ohhoop. All rights reserved. See LICENSE.txt.
require"GameRoom/Games/Main/Class"
require"GameRoom/Games/Main/Music"
require"GameRoom/Games/Main/Rules/Chess"
require"GameRoom/Games/Main/Data/Lessons"
require"GameRoom/Games/Main/Screens/Common"
require"GameRoom/Games/Main/Screens/Card"
require"GameRoom/Games/Main/Screens/ChessView"

local c=GameRoom.Main
local f=c.Music
local b=c.Chess
local p=c.Common
local i=c.Card
local j=c.gameText
local l=c.ink

local a=c.class()
c.LessonPlay=a

local g={starInset=3,tipTicks=180,burstTicks=12,burstGrow=10}
local k="stars"

function a.new(game,index)
local self=setmetatable({},a)
self.game=game
self.index=index
self.lesson=c.Lessons[index]
local d=0
if self.lesson.passant then
d=b.square(self.lesson.passant[1],self.lesson.passant[2])
end
self.state=b.fromRows(self.lesson.rows,{turn=1,castling=self.lesson.castling,passant=d})
self.stars={}
for h,e in ipairs(self.lesson.stars or{})do
self.stars[b.square(e[1],e[2])]=true
end
self.ticks=0
self.result=nil
self.history={}
self.legal=self:moves()
self.view=c.ChessView.new(self)
return self
end

function a:moves()
if self.lesson.kind~=k then
return b.moves(self.state)
end
local d={}
for e=1,64 do
if self.state.board[e]>0 then
for m,h in ipairs(b.pieceMoves(self.state,e))do
d[#d+1]=h
end
end
end
return d
end

function a:theme()
return f.THEME_CHESS_CALM
end

function a:viewSide()
return 1
end

function a:humanToMove()
return self.result==nil
end

function a:practising()
return false
end

function a:starsLeft()
local d=0
for e=1,64 do
if self.stars[e]then
d=d+1
end
end
return d
end

function a:reachesGoal(move)
local d=self.lesson.kind
if d=="capture"then
return move.to==b.square(self.lesson.target[1],self.lesson.target[2])
end
if d=="castle"then
return move.flag==b.FLAG_CASTLE
end
if d=="passant"then
return move.flag==b.FLAG_PASSANT
end
if d=="promote"then
return move.promo>0
end
local h=b.play(self.state,move)
local e=b.inCheck(self.state)
local m=e and#b.moves(self.state)==0
b.undo(self.state,h)
if d=="check"then
return e
end
return m
end

function a:learnt()
self.result={winner=1}
self.game:markSolved("lessons",self.index)
self.game.sequencer:effect(f.WIN)
end

function a:tryMove(move)
if self.lesson.kind==k then
self.state.turn=1
local d=b.play(self.state,move)
self.state.turn=1
self.history[#self.history+1]={undo=d,side=1}
self.view:onMove(move)
self.legal=self:moves()
if self.stars[move.to]then
self.stars[move.to]=nil
self.burst={square=move.to,ticks=0}
self.game.sequencer:effect(f.STAR)
end
if self:starsLeft()==0 then
self:learnt()
end
return
end
if not self:reachesGoal(move)then
self.view:refuse(move)
self.game.sequencer:effect(f.REFUSE)
return
end
local d=b.play(self.state,move)
self.history[#self.history+1]={undo=d,side=1}
self.view:onMove(move)
self:learnt()
end

function a:tick(input)
self.ticks=self.ticks+1
if self.burst then
self.burst.ticks=self.burst.ticks+1
if self.burst.ticks>=g.burstTicks then
self.burst=nil
end
end
if self.view:busy()then
self.view:animate()
return
end
if self.result then
if input.pressed.a or input.pressed.start then
self.game.sequencer:effect(f.PICK)
self.game:openRoom()
end
return
end
if input.pressed.start then
self.game.sequencer:effect(f.BACK)
self.game:openRoom()
return
end
local d=self.view:tickHuman(input,self.legal)
if d then
self:tryMove(d)
end
end

function a:drawStars(screen)
for d=1,64 do
if self.stars[d]then
local e,h=self.view:squarePosition(d)
screen:sprite(self.game.art.star,e+g.starInset,h+g.starInset,nil,nil,nil,1)
end
end
local d=self.burst
if d and math.floor(d.ticks/2)%2==0 then
local m,n=self.view:squarePosition(d.square)
local e=7+math.floor(d.ticks/g.burstTicks*g.burstGrow)
local h=math.floor(e/2)
screen:sprite(self.game.art.star,m+6-h,n+6-h,e,e,nil,1)
end
end

function a:drawCard(screen)
i.paper(screen)
local d=i.LAYOUT
local h=d.left+math.floor(d.width/2)
local m=screen:lineHeight()
local e=d.top+3
for o,n in ipairs(screen:wrapText(j(self.lesson.title),d.statusWidth))do
screen:textCentre(n,h,e,l(1))
e=e+m
end
i.rule(screen,e+1)
e=e+4
local n=j(self.lesson.tip)
if self.lesson.kind==k and math.floor(self.ticks/g.tipTicks)%2==1 then
n=j("GoalStars")
end
for q,o in ipairs(screen:wrapText(n,d.statusWidth))do
screen:textCentre(o,h,e,l(2))
e=e+m
end
if self.result then
if p.blinkOn(self.ticks)then
screen:textCentre(j("YouWin"),h,d.top+d.height-m-3,l(1))
end
elseif self.lesson.kind==k then
local o=d.top+d.height-12
screen:sprite(self.game.art.star,h-10,o,nil,nil,nil,1)
screen:number(self:starsLeft(),h+2,o+1,self.game.art.digits,"left",1,1)
end
end

function a:draw(screen)
i.table(screen,self.game.art)
self.view:draw(screen)
self:drawStars(screen)
self:drawCard(screen)
end
