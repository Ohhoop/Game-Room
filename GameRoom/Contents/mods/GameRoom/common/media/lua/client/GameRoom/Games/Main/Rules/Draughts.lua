-- Game Room (c) 2026 Ohhoop. All rights reserved. See LICENSE.txt.
require"GameRoom/Games/Main/Class"
require"GameRoom/Games/Main/AI/Search"

local m=GameRoom.Main
local n=m.Search.WIN

local a={}
m.Draughts=a

a.SIZE=10
a.MAN=1
a.KING=2

local b=10
local o={{-1,-1},{-1,1},{1,-1},{1,1}}
local u=50
local v=100
local w=320

function a.square(row,col)
return row*b+col+1
end

function a.coords(square)
local c=square-1
return math.floor(c/b),c%b
end

function a.playable(row,col)
return(row+col)%2==1
end

local function f(piece)
if piece>0 then
return 1
end
if piece<0 then
return-1
end
return 0
end

function a.new()
local e={}
for c=0,b-1 do
for g=0,b-1 do
local d=0
if a.playable(c,g)then
if c<=3 then
d=-a.MAN
elseif c>=6 then
d=a.MAN
end
end
e[a.square(c,g)]=d
end
end
local c={board=e,turn=1,quiet=0,seen={}}
a.record(c)
return c
end

local function i(row,col)
return row>=0 and row<b and col>=0 and col<b
end

local function x(list,square)
for d,c in ipairs(list)do
if c==square then
return true
end
end
return false
end

local function p(list,value)
local c={}
for d,e in ipairs(list)do
c[d]=e
end
c[#c+1]=value
return c
end

local function q(state,square,isKing,colour,path,captured,results)
local j=state.board
local s,t=a.coords(square)
local l=false
for y,c in ipairs(o)do
local d,e=s+c[1],t+c[2]
if isKing then
while i(d,e)and j[a.square(d,e)]==0 do
d,e=d+c[1],e+c[2]
end
end
if i(d,e)then
local k=a.square(d,e)
if f(j[k])==-colour and not x(captured,k)then
local g,h=d+c[1],e+c[2]
while i(g,h)and j[a.square(g,h)]==0 do
local r=a.square(g,h)
l=true
q(state,r,isKing,colour,p(path,r),p(captured,k),results)
if not isKing then
break
end
g,h=g+c[1],h+c[2]
end
end
end
end
if not l and#captured>0 then
if#captured>results.most then
results.most=#captured
results.list={}
end
if#captured==results.most then
results.list[#results.list+1]={path=path,captured=captured}
end
end
end

local function r(colour,square)
local c=a.coords(square)
if colour==1 then
return c==0
end
return c==b-1
end

local function y(from,sequence)
local c={}
for d,e in ipairs(sequence.captured)do
c[d]=e
end
table.sort(c)
return from..":"..sequence.path[#sequence.path]..":"..table.concat(c,",")
end

local function z(state)
local e=state.board
local g=state.turn
local c={most=0,list={}}
local h={}
for d=1,b*b do
local j=e[d]
if f(j)==g then
local k=#c.list
local l=c.most
e[d]=0
q(state,d,math.abs(j)==a.KING,g,{},{},c)
e[d]=j
if c.most~=l then
h={}
k=0
end
for s=k+1,#c.list do
h[s]=d
end
end
end
local j={}
local l={}
for A,d in ipairs(c.list)do
local k=h[A]
local s=y(k,d)
if not l[s]then
l[s]=true
local t=d.path[#d.path]
local B=math.abs(e[k])==a.MAN
j[#j+1]={
from=k,
to=t,
path=d.path,
captured=d.captured,
crown=B and r(g,t),
}
end
end
return j
end

local function A(state)
local s=state.board
local g=state.turn
local h={}
for j=1,b*b do
local t=s[j]
if f(t)==g then
local k=math.abs(t)==a.KING
local B,C=a.coords(j)
for D,c in ipairs(o)do
if k or c[1]==-g then
local d,e=B+c[1],C+c[2]
while i(d,e)and s[a.square(d,e)]==0 do
local l=a.square(d,e)
h[#h+1]={
from=j,
to=l,
path={l},
captured={},
crown=not k and r(g,l),
}
if not k then
break
end
d,e=d+c[1],e+c[2]
end
end
end
end
end
return h
end

function a.moves(state)
local c=z(state)
if#c>0 then
return c
end
return A(state)
end

function a.play(state,move)
local c=state.board
local d=c[move.from]
local e={}
for h,g in ipairs(move.captured)do
e[h]=c[g]
c[g]=0
end
c[move.from]=0
if move.crown then
c[move.to]=f(d)*a.KING
else
c[move.to]=d
end
local g={move=move,piece=d,removed=e,quiet=state.quiet}
if math.abs(d)==a.KING and#move.captured==0 then
state.quiet=state.quiet+1
else
state.quiet=0
end
state.turn=-state.turn
return g
end

function a.undo(state,undo)
local c=state.board
local d=undo.move
c[d.to]=0
c[d.from]=undo.piece
for e,g in ipairs(d.captured)do
c[g]=undo.removed[e]
end
state.quiet=undo.quiet
state.turn=-state.turn
end

function a.evaluate(state,ply)
local s=state.board
local d=0
local e=0
for j=1,b*b do
local g=s[j]
if g~=0 then
local h=f(g)
local k,t=a.coords(j)
local c=w
if math.abs(g)==a.MAN then
local l=k
if h==1 then
l=b-1-k
end
c=v+l*3
end
c=c+4-math.abs(2*t-9)
d=d+h*c
if h==state.turn then
e=e+1
end
end
end
if e==0 then
return-n+ply
end
return d*state.turn
end

function a.terminal(state,ply)
return-n+ply
end

local function d(state)
local c={}
for e=1,b*b do
c[e]=string.char(state.board[e]+3)
end
c[#c+1]=string.char(state.turn+1)
return table.concat(c)
end

function a.record(state)
local c=d(state)
state.seen[c]=(state.seen[c]or 0)+1
end

function a.side(state)
if state.turn==1 then
return 1
end
return 2
end

function a.result(state,legal)
if#legal==0 then
return{winner=3-a.side(state),reason=nil}
end
if state.quiet>=u or(state.seen[d(state)]or 0)>=3 then
return{winner=0,reason="Draw"}
end
return nil
end
