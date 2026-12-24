-- Game Room (c) 2026 Ohhoop. All rights reserved. See LICENSE.txt.
require"GameRoom/Games/Main/Class"
require"GameRoom/Games/Main/Data/Roads"
require"GameRoom/Games/Main/Screens/FugitiveDraw"

local n=GameRoom.Main
local v=n.Roads
local a=n.FugitiveDraw
local i=n.ink

local b={left=49,top=9,size=81,cut=8,height=73,scale=0.8}
local e={left=134,top=20,width=14,height=6,step=9,count=6}
local f={left=134,top=24,size=9,step=12}
local g={3,18,6,19,7,24,12}
local j={5,21,11,23,7}
local w={12,24,7}
local c=40
local o=60
local k=3
local p=80
local y=8
local z=8

local function r(spot)
return b.left+math.floor(v[spot].x*b.scale+0.5),b.top-b.cut+math.floor(v[spot].y*b.scale+0.5)
end

local function l(screen,art)
screen:rect(b.left-1,b.top-1,b.size+2,b.height+2,i(1))
for d=1,4 do
screen:sheet(art.mini_roads_map,0,(d-1)*b.size+b.cut,b.size,b.height,b.left,b.top,1,d)
end
end

local function d(screen,art,cell,spot,lift)
local h,m=r(spot)
a.pawn(screen,art,cell,h,m-lift)
end

local function s(screen,art,cell,path,now)
local h=math.min(math.floor(now/c)+1,#path)
local m,q=r(path[h])
if h<#path then
local t=math.max(0,(now%c-c/2)/(c/2))
local u,x=r(path[h+1])
m,q=math.floor(m+(u-m)*t+0.5),math.floor(q+(x-q)*t+0.5)
end
a.pawn(screen,art,cell,m,q)
return h-1
end

local function A(screen,art,ticks)
local h=ticks%(o*2+p)
l(screen,art)
d(screen,art,a.CAR,1,0)
d(screen,art,a.CAR,12,0)
if h<o or(h<o*2 and math.floor(h/y)%2==0)then
d(screen,art,a.RUNNER,6,0)
elseif h>=o*2 then
d(screen,art,a.LAST_SEEN,6,0)
end
end

local function B(screen,art,ticks)
local C=ticks%(#g*c)
local h=math.floor(C/c)
l(screen,art)
for m=1,#g-1 do
local q=f.top+(m-1)%k*f.step
local t=f.left+math.floor((m-1)/k)*f.step
local u,x=4,1
if m==h then
u,x=1,4
elseif m<h then
u=3
end
screen:rect(t,q,f.size,f.size,i(1))
screen:rect(t+1,q+1,f.size-2,f.size-2,i(u))
if m%k==0 then
screen:sprite(art.roads_runner,t+1,q+1,nil,nil,nil,x)
end
end
local m=math.floor(h/k)*k
if h>0 and h==m then
d(screen,art,a.RUNNER_SEEN,g[h+1],0)
elseif m>0 then
d(screen,art,a.LAST_SEEN,g[m+1],0)
end
end

local function q(screen,art,ticks)
local m=ticks%(#j*c+p)
local h=j[#j]
l(screen,art)
if m>=(#j-1)*c then
d(screen,art,a.RUNNER_SEEN,h,0)
d(screen,art,a.CAR,h,z)
return
end
d(screen,art,a.RUNNER,h,0)
s(screen,art,a.CAR,j,m)
end

local function t(screen,art,ticks)
local u=ticks%(#g*c+p)
l(screen,art)
local x=s(screen,art,a.CAR,g,u)
for h=1,e.count do
local m=e.top+(h-1)*e.step
screen:rect(e.left,m,e.width,e.height,i(1))
if h<=x then
screen:rect(e.left+1,m+1,e.width-2,e.height-2,i(4))
end
end
end

local function h(screen,art,ticks)
local m=ticks%(#w*c+p)
l(screen,art)
d(screen,art,a.CAR,25,0)
s(screen,art,a.RUNNER,w,m)
end

n.FugitivePages={
{text="HowFugitive1",draw=A},
{text="HowFugitive2",draw=B},
{text="HowFugitive3",draw=q},
{text="HowFugitive4",draw=t},
{text="HowFugitive5",draw=h},
}
