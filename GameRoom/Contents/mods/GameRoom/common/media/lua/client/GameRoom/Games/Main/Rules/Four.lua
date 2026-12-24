-- Game Room (c) 2026 Ohhoop. All rights reserved. See LICENSE.txt.
require"GameRoom/Games/Main/Class"
require"GameRoom/Games/Main/AI/Search"

local l=GameRoom.Main
local m=l.Search.WIN

local a={}
l.Four=a

a.COLUMNS=7
a.ROWS=6

local f=7
local b=6
local t={4,3,5,2,6,1,7}
local n={{1,0},{0,1},{1,1},{1,-1}}
local u=4
local v=4
local w={1,5}
local o={1,-1}
local x={4,20}
local c={}
local k={}
local g=0

for d=0,20 do
c[d]=0
end
c[2],c[3],c[10],c[15]=6,40,-6,-40

for d=1,f*b do
k[d]={}
end

local function p(col,row)
return(col-1)*b+row
end

for e=1,f do
for h=1,b do
for s,d in ipairs(n)do
local i=e+d[1]*3
local j=h+d[2]*3
if i>=1 and i<=f and j>=1 and j<=b then
g=g+1
for q=0,3 do
local r=k[p(e+d[1]*q,h+d[2]*q)]
r[#r+1]=g
end
end
end
end
end

function a.new()
local d={}
local h={}
for e=1,f do
d[e]={}
h[e]=0
for i=1,b do
d[e][i]=0
end
end
local e={}
for i=1,g do
e[i]=0
end
return{cells=d,heights=h,turn=1,count=0,line=nil,sums=e,score=0}
end

local function y(state,col,row)
local q=state.cells
local r=q[col][row]
for s,h in ipairs(n)do
local i={{col,row}}
for z,j in ipairs({1,-1})do
local d,e=col+h[1]*j,row+h[2]*j
while d>=1 and d<=f and e>=1 and e<=b and q[d][e]==r do
i[#i+1]={d,e}
d,e=d+h[1]*j,e+h[2]*j
end
end
if#i>=4 then
return i
end
end
return nil
end

local function h(state,col,row,player,sign)
local i=state.sums
local d=state.score
local z=w[player]*sign
local A=x[player]
local j=false
local q=k[p(col,row)]
for B=1,#q do
local r=q[B]
local s=i[r]
local e=s+z
i[r]=e
d=d+c[e]-c[s]
if e==A then
j=true
end
end
if col==u then
d=d+v*o[player]*sign
end
state.score=d
return j
end

function a.moves(state)
local d={}
if state.line then
return d
end
for i,e in ipairs(t)do
if state.heights[e]<b then
d[#d+1]=e
end
end
return d
end

function a.play(state,col)
local d=state.heights[col]+1
state.heights[col]=d
state.cells[col][d]=state.turn
state.count=state.count+1
local e={col=col,line=state.line}
state.line=nil
if h(state,col,d,state.turn,1)then
state.line=y(state,col,d)
end
state.lastCol=col
state.lastRow=d
state.turn=3-state.turn
return e
end

function a.undo(state,undo)
local d=undo.col
local e=state.heights[d]
state.cells[d][e]=0
state.heights[d]=e-1
state.count=state.count-1
state.line=undo.line
state.turn=3-state.turn
h(state,d,e,state.turn,-1)
end

function a.evaluate(state,ply)
if state.line then
return-m+ply
end
return state.score*o[state.turn]
end

function a.terminal(state,ply)
if state.line then
return-m+ply
end
return 0
end

function a.side(state)
return state.turn
end

function a.result(state,legal)
if state.line then
return{winner=3-state.turn,reason=nil}
end
if#legal==0 then
return{winner=0,reason="Draw"}
end
return nil
end
