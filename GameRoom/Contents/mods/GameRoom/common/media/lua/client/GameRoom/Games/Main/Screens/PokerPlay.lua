-- Game Room (c) 2026 Ohhoop. All rights reserved. See LICENSE.txt.
require"GameRoom/Games/Main/Class"
require"GameRoom/Games/Main/Music"
require"GameRoom/Games/Main/Link"
require"GameRoom/Games/Main/Repeat"
require"GameRoom/Games/Main/Rules/Poker"
require"GameRoom/Games/Main/AI/PokerAI"
require"GameRoom/Games/Main/Screens/Common"
require"GameRoom/Games/Main/Screens/CardMatch"
require"GameRoom/Games/Main/Screens/PokerDraw"

local c=GameRoom.Main
local d=c.Music
local e=c.Link
local a=c.Poker
local j=c.PokerAI
local n=c.PokerDraw
local o=c.Common
local f=c.gameText

local b=setmetatable(c.class(),c.CardMatch)
c.PokerPlay=b

b.kinds={[e.HAND]=true,[e.BET]=true,[e.STREET]=true,[e.SHOW]=true}

local p={"Earl","Rita","Hank"}
local q=40
local k=24
local r=12
local s=70
local t=300
local u=30

function b.new(game,config)
local self=c.CardMatch.open(b,game,config)
self.state=a.new(#config.seats)
self.repeats=c.Repeat.new()
self.shown=0
self.cardTicks=0
self.wait=k
self.doneTicks=0
self.thought=nil
self.choices={}
self.selection=1
self.amount=nil
self.said={}
self.lastWord=nil
self.lastSeat=nil
self.held={}
self.shownSeat=nil
return self
end

function b:theme()
return d.THEME_POKER
end

function b:nameOf(seat)
if self.seats[seat]~=c.SEAT_CONSOLE then
return f("PlayerShort",seat)
end
return p[self:consoleIndex(seat)]
end

function b:consoleIndex(seat)
local g=0
for h=1,seat do
if self.seats[h]==c.SEAT_CONSOLE then
g=g+1
end
end
return g
end

function b:labelOf(seat)
local g=self.said[seat]
if g and self.ticks-g.at<s then
return f(g.key)
end
return self:nameOf(seat)
end

function b:busy()
return self.handover~=nil or self.shown<#self.state.board
end

function b:humanToMove()
return self.state.phase==a.PHASE_BET and self.result==nil and not self:busy()
and self.seats[self.state.turn]==c.SEAT_HUMAN and self.seated and self.viewer==self.state.turn
end

function b:showsCards(seat)
local g=self.state
if g.cards[seat]==nil then
return false
end
if g.values then
return true
end
if seat~=self.viewer or not self.seated then
return false
end
return self.config.mode~=c.MODE_TWO or g.phase~=a.PHASE_DONE
end

function b:offer()
local g=self.state
local h=g.turn
local l=a.toCall(g,h)
local i,m="Call","Raise"
if l==0 then
i="PokerCheck"
elseif l==g.stacks[h]then
i="AllIn"
end
if g.current==0 then
m="Bet"
end
self.choices={{key="Fold",kind=a.FOLD},{key=i,kind=a.CALL}}
if a.raiseRange(g,h)then
self.choices[3]={key=m,kind=a.RAISE}
end
self.selection=2
self.amount=nil
end

function b:afterChange()
self.thought=nil
self.wait=q
if self.state.phase~=a.PHASE_BET then
self.wait=k
return
end
if self.seats[self.state.turn]==c.SEAT_HUMAN then
self:offer()
end
end

function b:wordFor(action)
local g=self.state
if action.kind==a.FOLD then
return"Fold"
end
local h=g.stacks[g.turn]
if action.kind==a.CALL then
local i=a.toCall(g,g.turn)
if i==0 then
return"PokerCheck"
end
return i==h and"AllIn"or"Call"
end
if action.n-g.bets[g.turn]==h then
return"AllIn"
end
return g.current==0 and"Bet"or"Raise"
end

function b:say(seat,word)
self.said[seat]={key=word,at=self.ticks}
if word=="Fold"then
self.game.sequencer:effect(d.CARD)
elseif word=="PokerCheck"then
self.game.sequencer:effect(d.KNOCK)
else
self.game.sequencer:effect(d.CHIPS)
end
end

function b:commit(action)
local h=self.state
local g=h.turn
if self.link and self.seats[g]~=c.SEAT_REMOTE and(self:deals()or self.seats[g]==c.SEAT_HUMAN)then
self.link:sendBet(h.ply,action)
end
local i=self:wordFor(action)
self.lastWord=i
self.lastSeat=g
self:say(g,i)
a.act(h,action)
self:afterChange()
end

function b:startHand(cards)
a.deal(self.state,cards)
self.said={}
self.lastWord=nil
self.lastSeat=nil
self.held={}
self.shown=0
self.doneTicks=0
self.seated=self.config.mode~=c.MODE_TWO
self.game.sequencer:effect(d.CARD)
self:afterChange()
end

function b:tickDeal()
if not self:deals()then
local g=self:take(e.HAND)
if g and c.Cards.fresh(g.cards,{})then
self:startHand({[self.viewer]=g.cards})
end
return
end
self:shuffle()
local g={}
for h=1,self.state.players do
if self.state.stacks[h]>0 then
g[h]={self:nextCard(),self:nextCard()}
end
end
if self.link then
self.link:sendHand(g[3-self.viewer]or{self:nextCard(),self:nextCard()})
end
self:startHand(g)
end

function b:tickStreet()
local g=nil
if self:deals()then
g={}
for h=1,a.streetSize(self.state)do
g[h]=self:nextCard()
end
if self.link then
self.link:sendStreet(g)
end
else
local h=self:take(e.STREET)
if h and a.canLay(self.state,h.cards)then
g=h.cards
end
end
if g then
self.cardTicks=0
a.street(self.state,g)
self:afterChange()
end
end

function b:tickReveal()
local g=self.state
for h=1,g.players do
if a.inHand(g,h)then
if self.link and self:deals()then
self.link:sendShow(h,g.cards[h])
elseif self.link and not self:hearShow(h)then
return
end
end
end
a.show(g)
self:afterPay()
end

function b:hearShow(seat)
if self.shownSeat and self.shownSeat>=seat then
return true
end
local g=self:take(e.SHOW)
if g==nil or g.seat~=seat or not a.canShow(self.state,seat,g.cards)then
return false
end
self.state.cards[seat]=g.cards
self.shownSeat=seat
return true
end

function b:afterPay()
local g=self.state
local h=a.topWinner(g)
self.shownSeat=nil
self.doneTicks=0
self.held={}
if g.values then
local i={g.cards[h][1],g.cards[h][2]}
for m,l in ipairs(g.board)do
i[#i+1]=l
end
self.held=a.bestCards(i)
end
if self.config.mode~=c.MODE_TWO and h~=self.viewer then
self.game.sequencer:effect(d.CHIPS)
else
self.game.sequencer:effect(d.CROWN)
end
end

function b:consoleWinner()
local g=nil
for h,i in ipairs(self.seats)do
local l=self.state.stacks[h]
if i~=c.SEAT_CONSOLE and l>0 then
return nil
end
if i==c.SEAT_CONSOLE and(g==nil or l>self.state.stacks[g])then
g=h
end
end
return g
end

function b:isOver()
return self.state.phase==a.PHASE_DONE and self.state.wins~=nil and(self.state.winner or self:consoleWinner())~=nil
end

function b:tickDone(input)
if self.state.wins==nil then
a.payLast(self.state)
self:afterPay()
return
end
self.doneTicks=self.doneTicks+1
if self.doneTicks<u or(self.doneTicks<t and not input.pressed.a)then
return
end
local g=self.state.winner or self:consoleWinner()
if g then
self:finish(g)
return
end
self.state.phase=a.PHASE_IDLE
end

function b:tickChoice(input)
local g=input.pressed
if g.left or g.right then
self.selection=o.wrap(self.selection,g.left and-1 or 1,#self.choices)
self.game.sequencer:effect(d.MOVE)
end
if not g.a then
return
end
local h=self.choices[self.selection]
if h.kind==a.RAISE then
local i,l=a.raiseRange(self.state,self.state.turn)
self.amount={least=i,most=l,value=i}
self.game.sequencer:effect(d.PICK)
return
end
self:commit({kind=h.kind})
end

function b:tickAmount(input)
local g=self.amount
local l,m=self.repeats:step(input)
local h=l*a.UNIT-m*a.smallBlind(self.state)*2
if h~=0 then
local i=SpiffBoy.clamp(g.value+h,g.least,g.most)
if i~=g.value then
g.value=i
self.game.sequencer:effect(d.MOVE)
end
end
if input.pressed.b then
self.amount=nil
self.game.sequencer:effect(d.BACK)
elseif input.pressed.a then
self:commit({kind=a.RAISE,n=g.value})
end
end

function b:tickConsole()
local g=self.state
if not self.thought then
self.thought=j.new(g,self.config.level,j.STYLES[self:consoleIndex(g.turn)],self.game.random)
end
self.wait=self.wait-1
if self.thought:step()and self.wait<=0 then
self:commit(self.thought:choose())
end
end

function b:tickRemote()
local g=self:take(e.BET)
if g and g.ply==self.state.ply and a.legal(self.state,g.action)then
self:commit(g.action)
end
end

function b:tickBet(input)
local h=self.state.turn
local g=self.seats[h]
if g==c.SEAT_REMOTE or(g==c.SEAT_CONSOLE and not self:deals())then
self:tickRemote()
elseif g==c.SEAT_CONSOLE then
self:tickConsole()
elseif not self.seated or self.viewer~=h then
self.wait=self.wait-1
if self.wait<=0 or self.lastWord==nil then
self:passConsole(self.state.turn,nil)
end
elseif self.amount then
self:tickAmount(input)
else
self:tickChoice(input)
end
end

function b:tickHandover(input)
c.CardMatch.tickHandover(self,input)
if self.handover==nil and self.lastSeat then
self:say(self.lastSeat,self.lastWord)
end
end

function b:heir(loser)
if self.link then
return 3-loser
end
local g=nil
for h=1,self.state.players do
if h~=loser and(g==nil or self.state.stacks[h]>self.state.stacks[g])then
g=h
end
end
return g
end

function b:resign()
if self.link then
self.link:sendSignal(e.RESIGN)
end
self:finish(self:heir(self.viewer))
end

function b:tickCards()
if self.shown>=#self.state.board then
return false
end
self.cardTicks=self.cardTicks+1
if self.cardTicks>=r then
self.cardTicks=0
self.shown=self.shown+1
self.game.sequencer:effect(d.CARD)
end
return true
end

function b:tickHand(input)
local g=self.state.phase
if g==a.PHASE_IDLE then
self:tickDeal()
elseif g==a.PHASE_BET then
self:tickBet(input)
elseif g==a.PHASE_DONE then
self:tickDone(input)
else
self.wait=self.wait-1
if self.wait>0 then
return
end
if g==a.PHASE_STREET then
self:tickStreet()
else
self:tickReveal()
end
end
end

function b:advance(input)
if not self:tickCards()then
self:tickHand(input)
end
end

function b:holdingText()
local g=self.state
if g.phase==a.PHASE_IDLE or g.folded[self.viewer]or not self:showsCards(self.viewer)or self:busy()then
return nil
end
return f(a.HAND_KEYS[a.holding(g.cards[self.viewer],g.board)])
end

function b:newsLines()
if self.result then
return{self:resultText()}
end
local g=self.state
if g.phase~=a.PHASE_DONE or g.wins==nil then
return nil
end
local h,l=a.topWinner(g)
local i=f("WinsPot",self:nameOf(h),g.wins[h])
if l then
i=f("SplitPot")
end
if g.values then
return{f(a.HAND_KEYS[a.class(g.values[h])]),i}
end
return{i}
end

function b:statusText()
local g=self.state
if g.stacks[self.viewer]==0 and g.folded[self.viewer]then
return f("Out")
end
if g.phase==a.PHASE_BET and g.turn~=self.viewer then
if self.seats[g.turn]==c.SEAT_CONSOLE then
return f("Thinking")
end
return f("PlayerTurn",g.turn)
end
return""
end

function b:drawTable(screen)
n.draw(self,screen)
end
