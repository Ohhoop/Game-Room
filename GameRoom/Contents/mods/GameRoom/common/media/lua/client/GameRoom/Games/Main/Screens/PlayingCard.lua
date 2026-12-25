-- Game Room (c) 2026 Ohhoop. All rights reserved. See LICENSE.txt.
require"GameRoom/Games/Main/Class"
require"GameRoom/Games/Main/Rules/Cards"

local d=GameRoom.Main
local e=d.Cards
local b=d.ink

local a={}
d.PlayingCard=a

a.SMALL={width=18,height=27,rankTop=3,suitTop=17}
a.MINI={width=14,height=19,rankTop=2,suitTop=11}

a.RANK={width=11,height=9}
a.SUIT={width=7,height=6}
local c={size=14,height=19}
local j={[2]=true,[3]=true}
local f=2

function a.shade(suit)
if j[suit]then
return 2
end
return 1
end

function a.card(screen,art,size,card,x,y)
screen:rect(x,y,size.width+1,size.height+1,b(1))
screen:rect(x+1,y+1,size.width-2,size.height-2,b(4))
local g=e.suit(card)
local h=a.shade(g)
local i=x+math.floor(size.width/2)
screen:sheet(art.poker_ranks,(e.rank(card)-e.LOWEST)*a.RANK.width,0,a.RANK.width,a.RANK.height,i-5,y+size.rankTop,1,h)
screen:sheet(art.poker_suits,(g-1)*a.SUIT.width,0,a.SUIT.width,a.SUIT.height,i-3,y+size.suitTop,1,h)
end

function a.back(screen,art,x,y)
screen:rect(x+1,y+1,c.size,c.height,b(1))
screen:layers(art.poker_back,0,c.size,c.height,x,y)
end

function a.mark(screen,size,x,y)
screen:rect(x-1,y-f-1,size.width+2,f,b(4))
screen:rect(x-1,y+size.height+2,size.width+2,f,b(4))
end
