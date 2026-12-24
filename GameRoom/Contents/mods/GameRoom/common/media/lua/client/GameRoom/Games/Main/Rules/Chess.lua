-- Game Room (c) 2026 Ohhoop. All rights reserved. See LICENSE.txt.
require"GameRoom/Games/Main/Class"
require"GameRoom/Games/Main/AI/Search"

local r=GameRoom.Main
local E=r.Search.WIN

local c={}
r.Chess=c

c.PAWN=1
c.KNIGHT=2
c.BISHOP=3
c.ROOK=4
c.QUEEN=5
c.KING=6
c.PROMOTIONS={5,4,3,2}
c.VALUES={100,320,330,500,900,0}
c.STANDARD=518

c.FLAG_NORMAL=0
c.FLAG_DOUBLE=1
c.FLAG_PASSANT=2
c.FLAG_CASTLE=3

local j=c.FLAG_NORMAL
local s=c.FLAG_DOUBLE
local l=c.FLAG_PASSANT
local m=c.FLAG_CASTLE

local n=c.VALUES
local F={p=1,n=2,b=3,r=4,q=5,k=6}
local G={{0,1},{0,2},{0,3},{0,4},{1,2},{1,3},{1,4},{2,3},{2,4},{3,4}}
local t={{-2,-1},{-2,1},{-1,-2},{-1,2},{1,-2},{1,2},{2,-1},{2,1}}
local u={{-1,-1},{-1,0},{-1,1},{0,-1},{0,1},{1,-1},{1,0},{1,1}}
local o={{-1,-1},{-1,1},{1,-1},{1,1}}
local p={{-1,0},{1,0},{0,-1},{0,1}}
local v=6
local w=2

function c.square(row,col)
return row*8+col+1
end

function c.coords(square)
local a=square-1
return math.floor(a/8),a%8
end

local function g(piece)
if piece>0 then
return 1
end
if piece<0 then
return-1
end
return 0
end

function c.backRank(index)
local a={}
local b=index
a[(b%4)*2+1]=c.BISHOP
b=math.floor(b/4)
a[(b%4)*2]=c.BISHOP
b=math.floor(b/4)
local f=b%6
b=math.floor(b/6)
local d={}
for e=0,7 do
if not a[e]then
d[#d+1]=e
end
end
a[d[f+1]]=c.QUEEN
table.remove(d,f+1)
local h=G[b+1]
a[d[h[1]+1]]=c.KNIGHT
a[d[h[2]+1]]=c.KNIGHT
local e={}
for k,i in ipairs(d)do
if not a[i]then
e[#e+1]=i
end
end
a[e[1]]=c.ROOK
a[e[2]]=c.KING
a[e[3]]=c.ROOK
return a
end

local function x()
local a={}
for b=1,64 do
a[b]=0
end
return{
board=a,
turn=1,
homes={white=0,black=0},
rooks={whiteKing=0,whiteQueen=0,blackKing=0,blackQueen=0},
passant=0,
quiet=0,
kings={white=0,black=0},
seen={},
free=false,
}
end

local function y(state)
for a=1,64 do
local b=state.board[a]
if b==c.KING then
state.kings.white=a
elseif b==-c.KING then
state.kings.black=a
end
end
end

local function z(state)
for h,a in ipairs({{colour=1,row=7,key="white"},{colour=-1,row=0,key="black"}})do
local e=state.kings[a.key]
state.homes[a.key]=e
local i,f=c.coords(e)
for b=0,7 do
local d=c.square(a.row,b)
if state.board[d]==a.colour*c.ROOK then
if b>f then
state.rooks[a.key.."King"]=d
elseif b<f and state.rooks[a.key.."Queen"]==0 then
state.rooks[a.key.."Queen"]=d
end
end
end
end
end

function c.new(index)
local a=x()
local d=c.backRank(index or c.STANDARD)
for b=0,7 do
a.board[c.square(0,b)]=-d[b]
a.board[c.square(1,b)]=-c.PAWN
a.board[c.square(6,b)]=c.PAWN
a.board[c.square(7,b)]=d[b]
end
a.free=index~=nil and index~=c.STANDARD
y(a)
z(a)
c.record(a)
return a
end

function c.fromRows(rows,options)
local a=x()
for d=0,7 do
local h=rows[d+1]
for b=0,7 do
local e=string.sub(h,b+1,b+1)
local f=F[string.lower(e)]
if f then
if e==string.lower(e)then
a.board[c.square(d,b)]=-f
else
a.board[c.square(d,b)]=f
end
end
end
end
a.turn=options.turn or 1
a.passant=options.passant or 0
y(a)
if options.castling then
z(a)
end
c.record(a)
return a
end

local function A(state,colour)
if colour==1 then
return state.kings.white
end
return state.kings.black
end

function c.attacked(state,square,by)
local d=state.board
local e,f=c.coords(square)
local i=e+by
for h,b in ipairs({-1,1})do
local a=f+b
if i>=0 and i<=7 and a>=0 and a<=7 and d[c.square(i,a)]==by*c.PAWN then
return true
end
end
for k,h in ipairs(t)do
local a,b=e+h[1],f+h[2]
if a>=0 and a<=7 and b>=0 and b<=7 and d[c.square(a,b)]==by*c.KNIGHT then
return true
end
end
for k,h in ipairs(u)do
local a,b=e+h[1],f+h[2]
if a>=0 and a<=7 and b>=0 and b<=7 and d[c.square(a,b)]==by*c.KING then
return true
end
end
for B,q in ipairs({{steps=o,kind=c.BISHOP},{steps=p,kind=c.ROOK}})do
for C,h in ipairs(q.steps)do
local a,b=e+h[1],f+h[2]
while a>=0 and a<=7 and b>=0 and b<=7 do
local k=d[c.square(a,b)]
if k~=0 then
if k==by*q.kind or k==by*c.QUEEN then
return true
end
break
end
a,b=a+h[1],b+h[2]
end
end
end
return false
end

function c.inCheck(state)
local a=A(state,state.turn)
return a~=0 and c.attacked(state,a,-state.turn)
end

local function i(list,board,from,to,flag)
local d=board[from]
local a=board[to]
local b=c.coords(to)
if math.abs(d)==c.PAWN and(b==0 or b==7)then
for f,e in ipairs(c.PROMOTIONS)do
list[#list+1]={from=from,to=to,captured=a,promo=e,flag=flag}
end
return
end
list[#list+1]={from=from,to=to,captured=a,promo=0,flag=flag}
end

local function k(list,board,from,row,col,colour,steps)
for h,d in ipairs(steps)do
local a,b=row+d[1],col+d[2]
while a>=0 and a<=7 and b>=0 and b<=7 do
local e=c.square(a,b)
local f=g(board[e])
if f==colour then
break
end
i(list,board,from,e,j)
if f~=0 then
break
end
a,b=a+d[1],b+d[2]
end
end
end

local function B(list,board,from,row,col,colour,steps)
for f,d in ipairs(steps)do
local a,b=row+d[1],col+d[2]
if a>=0 and a<=7 and b>=0 and b<=7 then
local e=c.square(a,b)
if g(board[e])~=colour then
i(list,board,from,e,j)
end
end
end
end

local function H(list,state,from,row,col,colour)
local a=state.board
local e=-colour
local b=row+e
if b<0 or b>7 then
return
end
local h=c.square(b,col)
if a[h]==0 then
i(list,a,from,h,j)
local d=6
if colour==-1 then
d=1
end
if row==d and a[c.square(b+e,col)]==0 then
i(list,a,from,c.square(b+e,col),s)
end
end
for C,q in ipairs({-1,1})do
local f=col+q
if f>=0 and f<=7 then
local d=c.square(b,f)
if g(a[d])==-colour then
i(list,a,from,d,j)
elseif d==state.passant then
list[#list+1]={from=from,to=d,captured=-colour*c.PAWN,promo=0,flag=l}
end
end
end
end

local function I(board,squares,home,rook)
local a,b=squares[1],squares[1]
for e,d in ipairs(squares)do
a=math.min(a,d)
b=math.max(b,d)
end
for d=a,b do
if d~=home and d~=rook and board[d]~=0 then
return false
end
end
return true
end

local function J(state,home,target,colour)
local b=1
if target<home then
b=-1
end
local a=home
while a~=target do
a=a+b
if c.attacked(state,a,-colour)then
return false
end
end
return true
end

local function K(list,state,colour)
local e=state.board
local f,h="white",7
if colour==-1 then
f,h="black",0
end
local a=state.homes[f]
if a==0 or e[a]~=colour*c.KING or c.attacked(state,a,-colour)then
return
end
for L,q in ipairs({{right="King",kingCol=v,rookCol=v-1},
{right="Queen",kingCol=w,rookCol=w+1}})do
local b=state.rooks[f..q.right]
if b~=0 and e[b]==colour*c.ROOK then
local d=c.square(h,q.kingCol)
local C=c.square(h,q.rookCol)
if I(e,{a,b,d,C},a,b)and J(state,a,d,colour)then
local D=d
if state.free then
D=b
end
list[#list+1]={
from=a,to=D,captured=0,promo=0,flag=m,
rookFrom=b,rookTo=C,kingTo=d,
}
end
end
end
end

function c.pieceMoves(state,from)
local a={}
local d=state.board
local q=d[from]
local b=g(q)
local h=math.abs(q)
local e,f=c.coords(from)
if h==c.PAWN then
H(a,state,from,e,f,b)
elseif h==c.KNIGHT then
B(a,d,from,e,f,b,t)
elseif h==c.BISHOP then
k(a,d,from,e,f,b,o)
elseif h==c.ROOK then
k(a,d,from,e,f,b,p)
elseif h==c.QUEEN then
k(a,d,from,e,f,b,o)
k(a,d,from,e,f,b,p)
elseif h==c.KING then
B(a,d,from,e,f,b,u)
K(a,state,b)
end
return a
end

local function h(state,square)
local a=state.rooks
if square==state.homes.white then
a.whiteKing=0
a.whiteQueen=0
elseif square==state.homes.black then
a.blackKing=0
a.blackQueen=0
end
for d,b in ipairs({"whiteKing","whiteQueen","blackKing","blackQueen"})do
if a[b]==square then
a[b]=0
end
end
end

local function q(state,colour,square)
if colour==1 then
state.kings.white=square
else
state.kings.black=square
end
end

function c.play(state,move)
local a=state.board
local d=state.rooks
local f={
move=move,
passant=state.passant,
quiet=state.quiet,
rooks={whiteKing=d.whiteKing,whiteQueen=d.whiteQueen,blackKing=d.blackKing,blackQueen=d.blackQueen},
kingWhite=state.kings.white,
kingBlack=state.kings.black,
}
local e=a[move.from]
local b=state.turn
if move.flag==m then
a[move.from]=0
a[move.rookFrom]=0
a[move.kingTo]=b*c.KING
a[move.rookTo]=b*c.ROOK
q(state,b,move.kingTo)
else
a[move.from]=0
if move.flag==l then
local C=c.coords(move.from)
local L,D=c.coords(move.to)
a[c.square(C,D)]=0
end
if move.promo>0 then
a[move.to]=b*move.promo
else
a[move.to]=e
end
if math.abs(e)==c.KING then
q(state,b,move.to)
end
end
h(state,move.from)
h(state,move.to)
state.passant=0
if move.flag==s then
state.passant=math.floor((move.from+move.to)/2)
end
if math.abs(e)==c.PAWN or move.captured~=0 then
state.quiet=0
else
state.quiet=state.quiet+1
end
state.turn=-b
return f
end

function c.undo(state,undo)
local b=state.board
local a=undo.move
local d=-state.turn
if a.flag==m then
b[a.kingTo]=0
b[a.rookTo]=0
b[a.from]=d*c.KING
b[a.rookFrom]=d*c.ROOK
else
local e=b[a.to]
if a.promo>0 then
e=d*c.PAWN
end
b[a.from]=e
b[a.to]=a.captured
if a.flag==l then
b[a.to]=0
local f=c.coords(a.from)
local D,C=c.coords(a.to)
b[c.square(f,C)]=a.captured
end
end
local e=state.rooks
e.whiteKing=undo.rooks.whiteKing
e.whiteQueen=undo.rooks.whiteQueen
e.blackKing=undo.rooks.blackKing
e.blackQueen=undo.rooks.blackQueen
state.kings.white=undo.kingWhite
state.kings.black=undo.kingBlack
state.passant=undo.passant
state.quiet=undo.quiet
state.turn=d
end

function c.moves(state)
local d={}
local e={}
local f=state.turn
for b=1,64 do
if g(state.board[b])==f then
for M,a in ipairs(c.pieceMoves(state,b))do
local D=c.play(state,a)
local C=A(state,f)
local L=C==0 or not c.attacked(state,C,-f)
c.undo(state,D)
if L then
if a.captured~=0 or a.promo>0 then
d[#d+1]=a
else
e[#e+1]=a
end
end
end
end
end
table.sort(d,function(a,b)
local C=n[math.abs(a.captured)]or 0
local D=n[math.abs(b.captured)]or 0
if C~=D then
return C>D
end
if a.from~=b.from then
return a.from<b.from
end
if a.to~=b.to then
return a.to<b.to
end
return a.promo>b.promo
end)
for b,a in ipairs(e)do
d[#d+1]=a
end
return d
end

local function C(kind,row,col,colour)
local a=row
if colour==1 then
a=7-row
end
local b=math.abs(2*row-7)+math.abs(2*col-7)
if kind==c.PAWN then
return a*6-math.abs(2*col-7)
end
if kind==c.KNIGHT or kind==c.BISHOP then
return 14-b*2
end
if kind==c.KING then
if a==0 then
return 10
end
return-a*6
end
return 0
end

function c.evaluate(state,ply)
local D=state.board
local a=0
for d=1,64 do
local b=D[d]
if b~=0 then
local e=math.abs(b)
local f=g(b)
local L,M=c.coords(d)
a=a+f*(n[e]+C(e,L,M,f))
end
end
return a*state.turn
end

function c.terminal(state,ply)
if c.inCheck(state)then
return-E+ply
end
return 0
end

local function e(state)
local b={}
for a=1,64 do
b[a]=string.char(state.board[a]+7)
end
local a=state.rooks
b[65]=string.char(state.turn+1,a.whiteKing,a.whiteQueen,a.blackKing,a.blackQueen,state.passant)
return table.concat(b)
end

function c.record(state)
local a=e(state)
state.seen[a]=(state.seen[a]or 0)+1
end

function c.forget(state)
local a=e(state)
state.seen[a]=(state.seen[a]or 1)-1
end

local function D(board)
local b=0
for d=1,64 do
local a=math.abs(board[d])
if a==c.PAWN or a==c.ROOK or a==c.QUEEN then
return false
end
if a==c.BISHOP or a==c.KNIGHT then
b=b+1
end
end
return b<=1
end

function c.side(state)
if state.turn==1 then
return 1
end
return 2
end

function c.result(state,legal)
if#legal==0 then
if c.inCheck(state)then
return{winner=3-c.side(state),reason="Checkmate"}
end
return{winner=0,reason="Stalemate"}
end
if state.quiet>=100 or D(state.board)or(state.seen[e(state)]or 0)>=3 then
return{winner=0,reason="Draw"}
end
return nil
end

function c.losses(state)
local f={8,2,2,2,1,1}
local b,d={},{}
for a=1,6 do
b[a]=f[a]
d[a]=f[a]
end
for L=1,64 do
local a=state.board[L]
if a>0 then
b[a]=b[a]-1
elseif a<0 then
d[-a]=d[-a]-1
end
end
return b,d
end
