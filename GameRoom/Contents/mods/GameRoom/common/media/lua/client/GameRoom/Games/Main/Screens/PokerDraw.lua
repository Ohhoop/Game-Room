-- Game Room (c) 2026 Ohhoop. All rights reserved. See LICENSE.txt.
require"GameRoom/Games/Main/Class"
require"GameRoom/Games/Main/Rules/Poker"
require"GameRoom/Games/Main/Screens/Common"
require"GameRoom/Games/Main/Screens/PlayingCard"

local i=GameRoom.Main
local l=i.Poker
local g=i.Common
local p=i.Cards
local d=i.PlayingCard
local q=d.RANK
local r=d.SUIT
local b=i.ink
local v=i.gameText

local k={}
i.PokerDraw=k

local s={width=14,height=12}
local e={width=25,height=36,rankLeft=2,rankTop=4,suitLeft=15,suitTop=5,bigLeft=6,bigTop=19,left=4,top=81,step=27}
local w={width=9,height=6}
local z=9
local f={top=2,width=54,height=31,nameTop=1,stackTop=16,cardLeft=25,cardTop=13,cardStep=14,lefts={{63},{33,93},{5,63,121}}}
local m={top=35,dealerLeft=3,chipLeft=16,digits=11}
local t={chipLeft=38,top=73,dealerLeft=6}
local j={left=38,top=43,step=21,count=5}
local n={chipLeft=68,chipTop=75,textLeft=80,textTop=71}
local a={left=60,top=85,width=118,height=33,first=86,rule=101,second=102,pad=5,buttonHeight=14}
local c={left=66,top=106,width=106,height=7,knob=5,knobTop=103,knobHeight=13}

function k.chip(screen,art,x,y)
screen:layers(art.poker_chip,0,w.width,w.height,x,y)
end

local function C(screen,art,card,x,y)
screen:rect(x,y,e.width+1,e.height+1,b(1))
screen:rect(x+1,y+1,e.width-2,e.height-2,b(4))
local h=p.suit(card)
local o=d.shade(h)
screen:sheet(art.poker_ranks,(p.rank(card)-p.LOWEST)*q.width,0,q.width,q.height,x+e.rankLeft,y+e.rankTop,1,o)
screen:sheet(art.poker_suits,(h-1)*r.width,0,r.width,r.height,x+e.suitLeft,y+e.suitTop,1,o)
screen:sheet(art.poker_suits_big,(h-1)*s.width,0,s.width,s.height,x+e.bigLeft,y+e.bigTop,1,o)
end

local function D(play,screen,art,held)
for o=1,j.count do
local h=j.left+(o-1)*j.step
local u=play.state.board[o]
if u and o<=play.shown then
d.card(screen,art,d.SMALL,u,h,j.top)
if held[u]then
d.mark(screen,d.SMALL,h,j.top)
end
else
screen:rect(h,j.top,d.SMALL.width,d.SMALL.height,b(2))
screen:rect(h+1,j.top+1,d.SMALL.width-2,d.SMALL.height-2,b(3))
end
end
end

local function u(play,screen,art,seat,dealerX,chipX,y)
local h=play.state
if h.dealer==seat then
screen:layers(art.poker_dealer,0,z,z,dealerX,y-1)
end
if h.bets[seat]>0 then
k.chip(screen,art,chipX,y)
screen:number(h.bets[seat],chipX+m.digits,y,art.digits,"left",1,1)
end
end

local function E(play,screen,art,seat,x)
local h=play.state
local y,o=2,4
if h.turn==seat and h.phase==l.PHASE_BET then
y,o=4,1
elseif h.folded[seat]then
o=3
end
screen:rect(x,f.top,f.width,f.height,b(1))
screen:rect(x+1,f.top+1,f.width-2,f.height-2,b(y))
if not h.folded[seat]and h.phase~=l.PHASE_IDLE then
local F=play:showsCards(seat)
for A=1,2 do
local B=x+f.cardLeft+(A-1)*f.cardStep
if F then
d.card(screen,art,d.MINI,h.cards[seat][A],B,f.cardTop)
else
d.back(screen,art,B,f.cardTop)
end
end
end
g.text(screen,play:labelOf(seat),x+4,f.nameTop,b(o))
g.text(screen,tostring(h.stacks[seat]),x+4,f.stackTop,b(o))
u(play,screen,art,seat,x+m.dealerLeft,x+m.chipLeft,m.top)
end

local function A(play,screen,art)
local o=play.state
local h=play.viewer
if o.phase==l.PHASE_IDLE or o.cards[h]==nil then
return
end
u(play,screen,art,h,t.dealerLeft,t.chipLeft,t.top)
if o.folded[h]then
return
end
for x=1,2 do
local y=e.left+(x-1)*e.step
if play:showsCards(h)then
C(screen,art,o.cards[h][x],y,e.top)
else
d.back(screen,art,y+5,e.top+9)
end
end
end

local function B(play,screen)
local F=a.width-4
local h=math.floor(F/#play.choices)
for o,G in ipairs(play.choices)do
local x=a.left+2+(o-1)*h
local y=1
if o==play.selection then
screen:rect(x,a.second+1,h,a.buttonHeight-1,b(1))
y=4
end
g.textCentre(screen,v(G.key),x+math.floor(h/2),a.second,b(y))
end
end

local function F(play,screen)
local h=play.amount
local x=play.choices[play.selection].key
if h.value==h.most then
x="AllIn"
end
g.text(screen,v(x),a.left+a.pad,a.first,b(1))
g.textRight(screen,tostring(h.value),a.left+a.width-a.pad,a.first,b(1))
local y=1
if h.most>h.least then
y=(h.value-h.least)/(h.most-h.least)
end
local o=math.floor((c.width-c.knob)*y)
screen:rect(c.left,c.top,c.width,c.height,b(1))
screen:rect(c.left+1,c.top+1,c.width-2,c.height-2,b(4))
screen:rect(c.left+1,c.top+1,o+1,c.height-2,b(2))
screen:rect(c.left+o,c.knobTop,c.knob,c.knobHeight,b(1))
screen:rect(c.left+o+1,c.knobTop+1,c.knob-2,c.knobHeight-2,b(4))
end

local function y(play,screen)
g.window(screen,a.left,a.top,a.width,a.height)
local o=a.left+math.floor(a.width/2)
local h=play:newsLines()
if h then
for G,H in ipairs(h)do
local x=a.first+1+(G-1)*14
if#h==1 then
x=a.first+8
end
g.textCentre(screen,H,o,x,b(1))
end
return
end
if play.amount then
F(play,screen)
return
end
g.text(screen,tostring(play.state.stacks[play.viewer]),a.left+a.pad,a.first,b(1))
local x=play:holdingText()
if x then
g.textRight(screen,x,a.left+a.width-a.pad,a.first,b(1))
end
screen:rect(a.left+3,a.rule,a.width-6,1,b(3))
if play:humanToMove()then
B(play,screen)
else
g.textCentre(screen,play:statusText(),o,a.second,b(1))
end
end

function k.draw(play,screen)
local h=play.game.art
local o=play.state
screen:layers(h.poker_table,0,screen.width,screen.height,0,0)
local G=f.lefts[o.players-1]
for x=1,o.players-1 do
E(play,screen,h,(play.viewer-1+x)%o.players+1,G[x])
end
D(play,screen,h,play.held)
local x=l.pot(o)
if x>0 then
k.chip(screen,h,n.chipLeft,n.chipTop)
g.text(screen,tostring(x),n.textLeft,n.textTop,b(1))
end
A(play,screen,h)
y(play,screen)
end
