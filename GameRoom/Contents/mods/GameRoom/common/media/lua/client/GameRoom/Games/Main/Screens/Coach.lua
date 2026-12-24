-- Game Room (c) 2026 Ohhoop. All rights reserved. See LICENSE.txt.
require"GameRoom/Games/Main/Class"
require"GameRoom/Games/Main/Rules/Chess"

local e=GameRoom.Main
local a=e.Chess

local b={}
e.Coach=b

local function g(state,square,by)
local f,h=a.coords(square)
local c=f+by
if c<0 or c>7 then
return false
end
for j,i in ipairs({-1,1})do
local d=h+i
if d>=0 and d<=7 and state.board[a.square(c,d)]==by*a.PAWN then
return true
end
end
return false
end

local function h(state,square,colour)
local d=state.board[square]
local c=math.abs(d)
if c==a.KING or not a.attacked(state,square,-colour)then
return false
end
if not a.attacked(state,square,colour)then
return true
end
return c~=a.PAWN and g(state,square,-colour)
end

function b.threatened(state,colour)
local c={}
for d=1,64 do
local f=state.board[d]
if f~=0 and(f>0)==(colour>0)and h(state,d,colour)then
c[#c+1]=d
end
end
return c
end

function b.losesPiece(state,colour)
return#b.threatened(state,colour)>0
end
