-- Game Room (c) 2026 Ohhoop. All rights reserved. See LICENSE.txt.
require"GameRoom/Games/Main/Class"
require"GameRoom/Games/Main/Music"
require"GameRoom/Games/Main/Link"
require"GameRoom/Games/Main/Rules/Cribbage"
require"GameRoom/Games/Main/AI/CribbageAI"
require"GameRoom/Games/Main/Screens/Common"
require"GameRoom/Games/Main/Screens/CardMatch"
require"GameRoom/Games/Main/Screens/CribbageDraw"

local c=GameRoom.Main
local d=c.Music
local g=c.Link
local a=c.Cribbage
local m=c.CribbageAI
local s=c.CribbageDraw
local n=c.Common
local e=c.gameText

local b=setmetatable(c.class(),c.CardMatch)
c.CribbagePlay=b

b.kinds={[g.DEAL]=true,[g.GIVE]=true,[g.STARTER]=true,[g.LAY]=true,[g.CRIB]=true}

local o=36
local i=24
local p=55
local q=360
local r=30
local t=3

function b.new(game,config)
local self=c.CardMatch.open(b,game,config)
self.state=a.new()
self.pegs={0,0}
self.chosen={}
self.cursor=1
self.wait=i
self.thought=nil
self.news=nil
self.newsTicks=0
self.closed=nil
self.shownCount=nil
self.countTicks=0
return self
end

function b:theme()
return d.THEME_CRIBBAGE
end

function b:isOver()
return self.state.winner~=nil
end

function b:handCards()
if not self.seated or self.state.phase==a.PHASE_IDLE then
return{}
end
return self.state.hands[self.viewer]or{}
end

function b:runCards()
if self.closed then
return self.closed.cards
end
return self.state.run
end

function b:giver()
local h=3-self.state.dealer
for j,f in ipairs({h,3-h})do
if self.seats[f]==c.SEAT_HUMAN and not self.state.given[f]then
return f
end
end
return nil
end

function b:actor()
if self.result or self.newsTicks>0 then
return nil
end
if self.state.phase==a.PHASE_GIVE then
return self:giver()
end
if self.state.phase==a.PHASE_PLAY and self.seats[self.state.turn]==c.SEAT_HUMAN then
return self.state.turn
end
return nil
end

function b:humanToMove()
local f=self:actor()
return f~=nil and self.handover==nil and self.seated and self.viewer==f
end

function b:isUnder(place)
if not self:humanToMove()or self.cursor~=place then
return false
end
return self.state.phase==a.PHASE_GIVE or#a.playable(self.state,self.viewer)>0
end

function b:chosenCount()
local f=0
for j,h in ipairs(self:handCards())do
if self.chosen[h]then
f=f+1
end
end
return f
end

function b:tell(side,parts)
local f,j,k=0,nil,0
for l,h in ipairs(parts)do
f=f+h.points
if h.points>k then
j,k=h.kind,h.points
end
end
if f==0 then
return
end
self.news={side=side,kind=j,sum=f}
self.newsTicks=p
end

local function u(hand)
table.sort(hand,function(one,two)
local f,h=a.order(one),a.order(two)
if f==h then
return one<two
end
return f<h
end)
end

function b:startDeal(hands)
for f=1,2 do
if hands[f]then
u(hands[f])
end
end
a.deal(self.state,hands)
self.seated=self.config.mode~=c.MODE_TWO
self.chosen={}
self.cursor=1
self.closed=nil
self.wait=o
self.game.sequencer:effect(d.CARD)
end

function b:tickDeal()
if not self:deals()then
local f=self:take(g.DEAL)
if f and c.Cards.fresh(f.cards,{})then
self:startDeal({[self.viewer]=f.cards})
end
return
end
self:shuffle()
local f={{},{}}
for h=1,a.DEALT do
for j=1,2 do
f[j][h]=self:nextCard()
end
end
if self.link then
self.link:sendDeal(f[3-self.viewer])
end
self:startDeal(f)
end

function b:give(side,cards)
a.give(self.state,side,cards)
self.game.sequencer:effect(d.CARD)
self.wait=i
end

function b:giveChosen()
local f={}
for j,h in ipairs(self:handCards())do
if self.chosen[h]then
f[#f+1]=h
end
end
if self.link and self:deals()then
self.link:sendGive({0,0})
elseif self.link then
self.link:sendGive(f)
end
self.chosen={}
self.cursor=1
self:give(self.viewer,f)
end

function b:tickChoose(input)
local f=input.pressed
local h=self:handCards()
local k=self:chosenCount()
if f.left or f.right then
self.cursor=n.wrap(math.min(self.cursor,#h),f.left and-1 or 1,#h)
self.game.sequencer:effect(d.MOVE)
elseif f.b and k>0 then
self.chosen={}
self.cursor=1
self.game.sequencer:effect(d.BACK)
elseif f.a and self.cursor>#h then
self:giveChosen()
elseif f.a then
local j=h[self.cursor]
if self.chosen[j]then
self.chosen[j]=nil
elseif k<a.GIVEN then
self.chosen[j]=true
end
if self:chosenCount()==a.GIVEN then
self.cursor=#h+1
end
self.game.sequencer:effect(d.LIFT)
end
end

function b:tickOtherGive()
local f=1
if self.state.given[1]or self.seats[1]==c.SEAT_HUMAN then
f=2
end
if self.state.given[f]or self.seats[f]==c.SEAT_HUMAN then
return
end
if self.seats[f]==c.SEAT_REMOTE then
local h=self:take(g.GIVE)
if h and a.canGive(self.state,f,h.cards)then
self:give(f,h.cards)
end
return
end
if not self.thought then
self.thought=m.new(self.state,f,self.config.level,self.game.random)
end
if self.thought:step()then
self:give(f,self.thought:choose())
self.thought=nil
end
end

function b:tickStarter()
local f=nil
if self:deals()then
f=self:nextCard()
if self.link then
self.link:sendStarter(f)
end
else
local h=self:take(g.STARTER)
if h and a.canStart(self.state,h.card)then
f=h.card
end
end
if not f then
return
end
self.game.sequencer:effect(d.CARD)
if a.turnStarter(self.state,f)then
self:tell(self.state.dealer,{{kind=a.KIND_JACK,points=2}})
end
self:afterPlay()
end

function b:afterPlay()
self.wait=o
self.cursor=1
local f=self.state.turn
if f and self.seats[f]==c.SEAT_HUMAN then
local h=a.playable(self.state,f)
for j,k in ipairs(self.state.hands[f])do
if k==h[1]then
self.cursor=j
end
end
end
end

function b:lay(card)
if self.link and self.seats[self.state.turn]==c.SEAT_HUMAN then
self.link:sendLay(self.state.ply,card)
end
if card==a.GO then
self.game.sequencer:effect(d.KNOCK)
else
self.game.sequencer:effect(d.CARD)
end
local h,j,f=a.play(self.state,card)
self.closed=f
if f then
self.newsTicks=p
end
self:tell(h,j)
self:afterPlay()
end

function b:tickCards(input)
local j=input.pressed
local k=self:handCards()
local l={}
for h,f in ipairs(a.playable(self.state,self.viewer))do
l[f]=true
end
local h=0
if j.left then
h=-1
elseif j.right then
h=1
end
if h~=0 then
local f=self.cursor
repeat
f=n.wrap(f,h,#k)
until l[k[f]]or f==self.cursor
self.cursor=f
self.game.sequencer:effect(d.MOVE)
end
if j.a then
local f=k[self.cursor]
self:lay(l[f]and f or a.GO)
end
end

function b:tickPlay(input)
local h=self.state.turn
local j=self.seats[h]
if j==c.SEAT_REMOTE then
local f=self:take(g.LAY)
if f and f.ply==self.state.ply and a.legal(self.state,f.card)then
self:lay(f.card)
end
elseif j==c.SEAT_CONSOLE then
self.wait=self.wait-1
if self.wait<=0 then
self:lay(m.play(self.state,h,self.config.level,self.game.random))
end
else
self:tickCards(input)
end
end

function b:knowsCrib()
if self.link==nil then
return true
end
if self:deals()then
self.link:sendCrib(self.state.crib)
return true
end
local f=self:take(g.CRIB)
if f and a.canBeCrib(self.state,f.cards)then
self.state.crib=f.cards
return true
end
return false
end

function b:tickCount(input)
self.countTicks=self.countTicks+1
if self.shownCount and(self.countTicks<r or(self.countTicks<q and not input.pressed.a))then
return
end
if a.cribNext(self.state)and not self:knowsCrib()then
return
end
self.countTicks=0
self.shownCount=a.countNext(self.state)
if self.shownCount then
self.game.sequencer:effect(d.PLACE)
else
self.wait=i
end
end

function b:tickPegs()
local h=false
for f=1,2 do
if self.pegs[f]<self.state.scores[f]then
h=true
if self.ticks%t==0 then
self.pegs[f]=self.pegs[f]+1
self.game.sequencer:effect(d.PEG)
end
end
end
return h
end

function b:tickOverBoard(input)
self.countTicks=self.countTicks+1
if self.countTicks>r and(input.pressed.a or self.countTicks>q or not self.shownCount)then
self:finish(self.state.winner)
end
end

function b:advance(input)
local j=self:tickPegs()
if self.newsTicks>0 then
self.newsTicks=self.newsTicks-1
if self.newsTicks==0 then
self.news=nil
self.closed=nil
end
return
end
local f=self.state.phase
if f==a.PHASE_DONE then
if not j then
self:tickOverBoard(input)
end
return
end
local h=self:actor()
if h and(not self.seated or self.viewer~=h)then
self:passConsole(h,nil)
return
end
if f==a.PHASE_GIVE then
self:tickOtherGive()
if h and self.state.phase==a.PHASE_GIVE then
self:tickChoose(input)
end
elseif f==a.PHASE_PLAY then
self:tickPlay(input)
elseif f==a.PHASE_COUNT then
self:tickCount(input)
else
self.wait=self.wait-1
if self.wait>0 then
return
end
if f==a.PHASE_IDLE then
self:tickDeal()
else
self:tickStarter()
end
end
end

function b:resign()
self:giveUp(self.viewer)
end

function b:panelLines()
local f=self.state
if self.result then
return{self:resultText(),f.scores[1].." - "..f.scores[2]}
end
local h={}
if f.phase==a.PHASE_GIVE then
if f.given[self.viewer]and self.seated then
return{e("PlayerTurn",3-self.viewer)}
end
if f.dealer==self.viewer then
return{e("YourCrib")}
end
return{e("TheirCrib",f.dealer)}
end
if f.phase==a.PHASE_PLAY or self.newsTicks>0 then
h={e("Count"),tostring(self.closed and self.closed.count or f.count)}
end
if self.news then
if self.news.kind~=a.KIND_LIMIT then
h[#h+1]=e(self.news.kind)
end
h[#h+1]=e("PlayerShort",self.news.side).." +"..self.news.sum
elseif self.newsTicks==0 and f.phase==a.PHASE_PLAY and not self:humanToMove()then
if self.seats[f.turn]==c.SEAT_CONSOLE then
h[#h+1]=e("Thinking")
else
h[#h+1]=e("PlayerTurn",f.turn)
end
end
return h
end

function b:buttonText()
if not self:humanToMove()then
return nil
end
if self.state.phase==a.PHASE_GIVE then
return e("Give"),self.cursor>#self:handCards()
end
if#a.playable(self.state,self.viewer)==0 then
return e("Go"),true
end
return e("Play"),true
end

function b:drawTable(screen)
s.draw(self,screen)
end
