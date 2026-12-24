-- Game Room (c) 2026 Ohhoop. All rights reserved. See LICENSE.txt.
require"GameRoom/Games/Main/Class"
require"GameRoom/Games/Main/Screens/DraughtsView"

local g=GameRoom.Main
local b=g.DraughtsView
local m=g.ink

local a={left=40,top=16,cell=10,width=100,height=60}
local h=1
local n=-1
local v={{0,7},{0,9},{1,8}}
local o={{5,2},{4,3},{3,4},{2,5}}
local p={{5,2},{3,4},{1,6}}
local w={{4,3},{2,5}}
local q={{2,3},{1,4},{0,5}}
local d=50
local r=14
local x=5
local i=60

local function j(screen,art)
screen:rect(a.left-1,a.top-1,a.width+2,a.height+2,m(1))
screen:rect(a.left,a.top,a.width,a.height,m(4))
screen:sheet(art.draughts_board,0,0,a.width,a.height,a.left,a.top,1,3)
end

local function e(screen,art,colour,frame,square,lift)
local c=a.left+square[2]*a.cell+1
local f=a.top+square[1]*a.cell+1
b.frame(screen,art,colour,frame,c,f-lift)
end

local function k(path,now)
local c=math.min(math.floor(now/d)+1,#path)
local s=now-(c-1)*d
local t=d-r
if c==#path or s<t then
return path[c],0,c
end
local l=(s-t)/r
local f,u=path[c],path[c+1]
local y={f[1]+(u[1]-f[1])*l,f[2]+(u[2]-f[2])*l}
return y,math.floor(math.sin(l*math.pi)*x),c
end

local function y(screen,art,ticks)
local c=ticks%((#o-1)*d+i)
j(screen,art)
for l,f in ipairs(v)do
e(screen,art,n,b.FRAME_MAN,f,0)
end
local f,l=k(o,c)
e(screen,art,h,b.FRAME_MAN,f,l)
end

local function z(screen,art,ticks)
local c=ticks%((#p-1)*d+i)
j(screen,art)
local f,l,s=k(p,c)
for t,u in ipairs(w)do
if t>=s then
e(screen,art,n,b.FRAME_MAN,u,0)
end
end
e(screen,art,h,b.FRAME_MAN,f,l)
end

local function A(screen,art,ticks)
local c=(#q-1)*d
local f=b.TURN_FRAMES
local l=ticks%(c+#f*b.TURN_FRAME_TICKS+i)
j(screen,art)
local B,s=k(q,l)
local t=b.FRAME_MAN
if l>=c then
local u=math.min(math.floor((l-c)/b.TURN_FRAME_TICKS)+1,#f)
t=f[u]
s=b.TURN_LIFT[u]
end
e(screen,art,h,t,B,s)
end

g.CheckersPages={
{text="HowCheckers1",draw=y},
{text="HowCheckers2",draw=z},
{text="HowCheckers3",draw=A},
}
