-- Game Room (c) 2026 Ohhoop. All rights reserved. See LICENSE.txt.
require"GameRoom/Games/Main/Class"

local e=GameRoom.Main

local a={}
e.Cards=a

a.COUNT=52
a.RANKS=13
a.LOWEST=2
a.ACE=14
a.JACK=11

function a.rank(card)
return(card-1)%a.RANKS+a.LOWEST
end

function a.suit(card)
return math.floor((card-1)/a.RANKS)+1
end

function a.shuffle(random)
local b={}
for c=1,a.COUNT do
b[c]=c
end
for c=a.COUNT,2,-1 do
local d=random:int(1,c)
b[c],b[d]=b[d],b[c]
end
return b
end
