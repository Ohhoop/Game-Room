-- Game Room (c) 2026 Ohhoop. All rights reserved. See LICENSE.txt.
require"GameRoom/Games/Main/Class"
require"GameRoom/Games/Main/Rules/Fleet"

local j=GameRoom.Main
local a=j.Fleet

local k={}
j.FleetAI=k

local b=a.SIZE
local n=20
local o={{1,0},{-1,0},{0,1},{0,-1}}

local function c(view,x,y)
if x<0 or x>=b or y<0 or y>=b then
return nil
end
return view.cells[a.cell(x,y)]
end

local function p(random,list)
return list[random:int(1,#list)]
end

local function q(view,parity)
local g,d={},{}
for e=0,b-1 do
for f=0,b-1 do
if c(view,f,e)==a.UNKNOWN then
g[#g+1]={f,e}
if(f+e)%2==0 then
d[#d+1]={f,e}
end
end
end
end
if parity and#d>0 then
return d
end
return g
end

local function r(view)
local d={}
for e=0,b-1 do
for f=0,b-1 do
if c(view,f,e)==a.HIT then
d[#d+1]={f,e}
end
end
end
return d
end

local function s(view,hits,lines)
local g,d={},{}
for l,e in ipairs(hits)do
for m,f in ipairs(o)do
local h,i=e[1]+f[1],e[2]+f[2]
if c(view,h,i)==a.UNKNOWN then
g[#g+1]={h,i}
if c(view,e[1]-f[1],e[2]-f[2])==a.HIT then
d[#d+1]={h,i}
end
end
end
end
if lines and#d>0 then
return d
end
return g
end

local function t(view)
local d={}
for e,f in ipairs(a.LENGTHS)do
d[e]=f
end
for h,e in ipairs(view.sunk)do
for f,g in ipairs(d)do
if g==e.length then
table.remove(d,f)
break
end
end
end
return d
end

local function l(view,weighHits)
local d={}
for e=1,b*b do
d[e]=0
end
for y,u in ipairs(t(view))do
for v=0,b-1 do
for w=0,b-1 do
for z,x in ipairs({true,false})do
local g=a.shipCells(u,w,v,x)
local h=true
local f=0
for m,i in ipairs(g)do
local e=c(view,i[1],i[2])
if e==nil or e==a.MISS or e==a.SUNK then
h=false
break
end
if e==a.HIT then
f=f+1
end
end
if h then
local e=1
if weighHits then
e=1+f*n
end
for A,i in ipairs(g)do
local m=a.cell(i[1],i[2])
d[m]=d[m]+e
end
end
end
end
end
end
local h,e=-1,{}
for f=0,b-1 do
for g=0,b-1 do
if c(view,g,f)==a.UNKNOWN then
local i=d[a.cell(g,f)]
if i>h then
h=i
e={{g,f}}
elseif i==h then
e[#e+1]={g,f}
end
end
end
end
return e
end

local function f(view,level)
if level>=4 then
return l(view,false)
end
return q(view,level>=3)
end

function k.choose(view,level,random)
local d
if level>=5 then
d=l(view,true)
else
d={}
if level>=2 then
d=s(view,r(view),level>=3)
end
if#d==0 then
d=f(view,level)
end
end
local e=p(random,d)
return e[1],e[2]
end
