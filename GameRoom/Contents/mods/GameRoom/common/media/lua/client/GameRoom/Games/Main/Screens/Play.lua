-- Game Room (c) 2026 Ohhoop. All rights reserved. See LICENSE.txt.
require"GameRoom/Games/Main/Class"
require"GameRoom/Games/Main/Music"
require"GameRoom/Games/Main/Link"
require"GameRoom/Games/Main/AI/Search"
require"GameRoom/Games/Main/Rules/Chess"
require"GameRoom/Games/Main/Rules/Draughts"
require"GameRoom/Games/Main/Rules/Four"
require"GameRoom/Games/Main/Data/Problems"
require"GameRoom/Games/Main/Screens/Common"
require"GameRoom/Games/Main/Screens/Card"
require"GameRoom/Games/Main/Screens/Coach"

local a=GameRoom.Main
local c=a.Music
local f=a.Link
local i=a.Search
local g=a.Chess
local h=a.Common
local j=a.Card
local s=a.Coach
local d=a.gameText

local b=a.class()
a.Play=b

local t={
[a.GAME_FOUR]=a.Four,
[a.GAME_CHESS]=a.Chess,
[a.GAME_CHECKERS]=a.Draughts,
}

local u={
[a.GAME_CHESS]={depths={1,1,2,2,3},noise={160,50,20,0,0},budget=28},
[a.GAME_CHECKERS]={depths={1,2,3,4,5},noise={140,40,0,0,0},budget=60},
[a.GAME_FOUR]={depths={1,2,4,6,8},noise={30,10,0,0,0},budget=200},
}

local v={
[a.GAME_FOUR]=c.THEME_FOUR,
[a.GAME_CHESS]=c.THEME_CHESS,
[a.GAME_CHECKERS]=c.THEME_CHECKERS,
}

local n=30
local w=10*60
local z=120
local A=120
local o=60
local p="Resume"
local k="Resign"
local q="Hint"
local r="TakeBack"

local function B(config,rules)
if config.game~=a.GAME_CHESS then
return rules.new()
end
if config.variant==a.VARIANT_PROBLEMS then
local e=a.Problems[config.problem]
return g.fromRows(e.rows,{turn=1})
end
return g.new(config.start)
end

function b.new(game,config,viewClass)
local self=setmetatable({},b)
self.game=game
self.config=config
self.rules=t[config.game]
self.state=B(config,self.rules)
self.legal=self.rules.moves(self.state)
self.seats=config.seats
self.link=config.link
self.ply=0
self.ticks=0
self.result=nil
self.paused=false
self.pauseSelection=1
self.message=nil
self.messageTicks=0
self.search=nil
self.history={}
self.card=j.new()
if config.clock then
self.clocks={config.clock,config.clock}
end
if config.variant==a.VARIANT_PROBLEMS then
self.mateLeft=a.Problems[config.problem].mate
end
self.view=viewClass.new(self)
return self
end

function b:theme()
if self.config.variant==a.VARIANT_PROBLEMS or self:practising()then
return c.THEME_CHESS_CALM
end
return v[self.config.game]
end

function b:viewSide()
if self.seats[1]==a.SEAT_HUMAN and self.seats[2]==a.SEAT_HUMAN then
return 1
end
if self.seats[2]==a.SEAT_HUMAN then
return 2
end
return 1
end

function b:side()
return self.rules.side(self.state)
end

function b:humanToMove()
return self.result==nil and self.checking==nil and self.seats[self:side()]==a.SEAT_HUMAN
end

function b:practising()
return self.config.variant==a.VARIANT_PRACTICE
end

function b:say(key)
self.message=key
self.messageTicks=A
end

local function C(list,move)
for e,l in ipairs(list)do
if l==move then
return e
end
end
error("GameRoom: a move outside the legal moves was played")
end

function b:commit(move)
local e=self:side()
if self.link and self.seats[e]==a.SEAT_HUMAN then
self.link:sendMove(self.ply,C(self.legal,move))
end
local l=self.rules.play(self.state,move)
if self.rules.record then
self.rules.record(self.state)
end
self.history[#self.history+1]={undo=l,side=e}
self.ply=self.ply+1
self.search=nil
self.hint=nil
self.legal=self.rules.moves(self.state)
self.result=self.rules.result(self.state,self.legal)
self.view:onMove(move)
if self.result then
self:finish()
elseif self:practising()and self.seats[e]==a.SEAT_HUMAN and s.losesPiece(self.state,self.state.turn*-1)then
self:say("LosesPiece")
self.game.sequencer:effect(c.WARN)
end
end

function b:finish()
local e=self.result.winner
self.resultTicks=0
self.game:stopTheme()
if e==0 then
self.game.sequencer:effect(c.DRAW)
elseif self.seats[e]==a.SEAT_HUMAN then
self.game.sequencer:effect(c.WIN)
if self.config.variant==a.VARIANT_PROBLEMS then
self.game:markSolved("problems",self.config.problem)
end
else
self.game.sequencer:effect(c.LOSE)
end
end

function b:resign()
local e=self:side()
if self.seats[e]~=a.SEAT_HUMAN then
e=3-e
end
if self.link then
self.link:sendSignal(f.RESIGN)
end
self.result={winner=3-e,reason=nil}
self:finish()
end

function b:takeBack()
local e
repeat
e=self.history[#self.history]
g.forget(self.state)
self.rules.undo(self.state,e.undo)
self.history[#self.history]=nil
self.ply=self.ply-1
until#self.history==0 or self.seats[e.side]==a.SEAT_HUMAN
self.search=nil
self.thinkTicks=nil
self.hint=nil
self.legal=self.rules.moves(self.state)
self.view:onTakeBack()
self.game.sequencer:effect(c.BACK)
end

function b:tryProblemMove(move)
local e=self.rules.play(self.state,move)
local l=#g.moves(self.state)==0
if l or self.mateLeft==1 then
local m=l and g.inCheck(self.state)
self.rules.undo(self.state,e)
if m then
self:commit(move)
else
self:refuse(move)
end
return
end
local m=2*(self.mateLeft-1)+1
self.checking={move=move,undo=e,depth=m,search=i.new(g,self.state,m,o,false)}
end

function b:refuse(move)
self.view:refuse(move)
self.game.sequencer:effect(c.REFUSE)
end

function b:tickChecking()
local e=self.checking
if not e.search:step()then
return
end
local l=-i.WIN*2
for x=1,#e.search.rootMoves do
local m=e.search.scores[x]
if m and m>l then
l=m
end
end
local m=e.search:choose(self.game.random,0)
self.rules.undo(self.state,e.undo)
self.checking=nil
if l<=-i.WIN+e.depth then
self:commit(e.move)
self.mateLeft=self.mateLeft-1
self.reply=m
else
self:refuse(e.move)
end
end

function b:readLink()
local l=self.link
local e=l:receive()
while e do
if e.kind==f.MOVE then
local m=self.legal[e.index]
if self.result==nil and e.ply==self.ply and self.seats[self:side()]==a.SEAT_REMOTE and m then
self:commit(m)
end
elseif e.kind==f.RESIGN and self.result==nil then
self.result={winner=self:viewSide(),reason=nil}
self:finish()
elseif e.kind==f.BYE and self.result==nil then
self.game:openRoom()
return
end
e=l:receive()
end
end

function b:think()
if self.thinkTicks==nil then
self.thinkTicks=0
end
self.thinkTicks=self.thinkTicks+1
if self.reply then
if self.thinkTicks>=n then
local l=self.reply
self.reply=nil
self.thinkTicks=nil
for m,e in ipairs(self.legal)do
if e.from==l.from and e.to==l.to and e.promo==l.promo then
self:commit(e)
return
end
end
end
return
end
local l=self.config.level
local e=u[self.config.game]
if not self.search then
self.search=i.new(self.rules,self.state,e.depths[l],e.budget,e.noise[l]>0)
end
if self.search:step()and self.thinkTicks>=n then
self.thinkTicks=nil
self:commit(self.search:choose(self.game.random,e.noise[l]))
end
end

function b:pauseEntries()
if self:practising()then
return{p,q,r,k}
end
return{p,k}
end

function b:tickPause(input)
local e=input.pressed
local l=self:pauseEntries()
if e.up then
self.pauseSelection=h.wrap(self.pauseSelection,-1,#l)
self.game.sequencer:effect(c.MOVE)
elseif e.down then
self.pauseSelection=h.wrap(self.pauseSelection,1,#l)
self.game.sequencer:effect(c.MOVE)
end
if e.b or e.start then
self.paused=false
self.game.sequencer:effect(c.BACK)
return
end
if not e.a then
return
end
self.paused=false
local m=l[self.pauseSelection]
if m==k then
self:resign()
elseif m==q then
self.hintSearch=i.new(self.rules,self.state,2,o,false)
self.game.sequencer:effect(c.PICK)
elseif m==r then
if#self.history>0 then
self:takeBack()
else
self.game.sequencer:effect(c.REFUSE)
end
else
self.game.sequencer:effect(c.PICK)
end
end

function b:tickOver(input)
local e=input.pressed
if e.a or e.start then
if self.link then
self.link:sendSignal(f.BYE)
end
self.game.sequencer:effect(c.PICK)
self.game:openRoom()
end
end

function b:tickClock()
if not self.clocks or self.result or self.paused then
return
end
local e=self:side()
self.clocks[e]=self.clocks[e]-1
local l=self.clocks[e]
if l>0 and l<=w and l%60==0 and self.seats[e]==a.SEAT_HUMAN then
self.game.sequencer:effect(c.TICK)
end
if self.clocks[e]<=0 and self.seats[e]~=a.SEAT_REMOTE then
self.clocks[e]=0
if self.link then
self.link:sendSignal(f.RESIGN)
end
self.result={winner=3-e,reason=nil}
self:finish()
end
end

function b:tickHint()
if self.hintSearch and self.hintSearch:step()then
self.hint=self.hintSearch:choose(self.game.random,0)
self.hintSearch=nil
end
end

function b:turnCamp()
if self.result then
return nil
end
if self:side()==self:viewSide()then
return"lower"
end
return"upper"
end

function b:tick(input)
self.ticks=self.ticks+1
if self.messageTicks>0 then
self.messageTicks=self.messageTicks-1
end
if self.resultTicks then
self.resultTicks=self.resultTicks+1
end
j.tick(self.card,self:turnCamp()or"lower")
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
self:tickClock()
self:tickHint()
if self.checking then
self:tickChecking()
return
end
if self.view:busy()then
self.view:animate()
return
end
if self.result then
self:tickOver(input)
return
end
if self.paused then
self:tickPause(input)
return
end
if input.pressed.start then
self.paused=true
self.pauseSelection=1
self.game.sequencer:effect(c.PICK)
return
end
local l=self.seats[self:side()]
if l==a.SEAT_HUMAN then
local e=self.view:tickHuman(input,self.legal)
if e and self.mateLeft then
self:tryProblemMove(e)
elseif e then
self:commit(e)
end
elseif l==a.SEAT_CONSOLE then
self:think()
end
end

function b:outcomeText()
local e=self.result.winner
if e==0 then
return d("Draw")
end
if self.config.mode==a.MODE_TWO then
return d("PlayerWins",e)
end
if self.seats[e]==a.SEAT_HUMAN then
return d("YouWin")
end
return d("YouLose")
end

function b:turnText()
local e=self:side()
if self.view:alert()and math.floor(self.ticks/h.ALTERNATE_TICKS)%2==0 then
return d(self.view:alert())
end
if self.mateLeft and self.seats[e]==a.SEAT_HUMAN then
return d("MateIn",self.mateLeft)
end
if self.config.mode==a.MODE_TWO then
return d("PlayerTurn",e)
end
local l=self.seats[e]
if l==a.SEAT_HUMAN then
return d("YourTurn")
end
if l==a.SEAT_CONSOLE then
return d("Thinking")
end
return d("PlayerTurn",e)
end

function b:statusText()
if self.messageTicks>0 then
return d(self.message)
end
if self.result then
local e=self.result.reason
if e and e~="Draw"and math.floor(self.ticks/h.ALTERNATE_TICKS)%2==0 then
return d(e)
end
return self:outcomeText()
end
return self:turnText()
end

function b:shownStatus()
if self.resultTicks and self.resultTicks<z and not h.blinkOn(self.resultTicks*2)then
return nil
end
return self:statusText()
end

function b:campSpec(side)
local e={
icon=function(screen,x,y)
self.view:campIcon(screen,side,x,y)
end,
losses=nil,
}
if not self.mateLeft then
e.losses=self.view:taken(side)
end
if self.clocks then
e.clock=self.clocks[side]
elseif self.config.mode==a.MODE_TWO or self.config.mode==a.MODE_LINK then
e.label=d("PlayerShort",side)
elseif self.seats[side]==a.SEAT_CONSOLE and not self.mateLeft then
e.level=self.config.level
end
e.thinking=self.result==nil and self.seats[side]==a.SEAT_CONSOLE and self:side()==side
return e
end

function b:draw(screen)
j.table(screen,self.game.art)
self.view:draw(screen)
local e=self:viewSide()
j.draw(screen,self.game.art,self.card,{
upper=self:campSpec(3-e),
lower=self:campSpec(e),
status=self:shownStatus(),
turn=self:turnCamp(),
},self.ticks)
if self.paused then
local l={}
for m,x in ipairs(self:pauseEntries())do
l[m]=d(x)
end
h.menu(screen,l,self.pauseSelection)
end
end
