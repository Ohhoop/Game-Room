-- Game Room (c) 2026 Ohhoop. All rights reserved. See LICENSE.txt.
require"GameRoom/Games/Main/Class"

local j=GameRoom.Main

local a={}
j.Fleet=a

a.SIZE=10
a.LENGTHS={5,4,3,3,2}
a.NAMES={"Carrier","Battleship","Cruiser","Submarine","Destroyer"}

a.UNKNOWN=0
a.MISS=1
a.HIT=2
a.SUNK=3

a.RESULT_MISS=0
a.RESULT_HIT=1
a.RESULT_SUNK=2

local b=10
local e=400

function a.cell(x,y)
return y*b+x+1
end

function a.newSea()
local c={ships={},cells={},shots={}}
for d=1,b*b do
c.cells[d]=0
c.shots[d]=false
end
return c
end

function a.newView()
local c={cells={},sunk={}}
for d=1,b*b do
c.cells[d]=a.UNKNOWN
end
return c
end

function a.shipCells(length,x,y,across)
local c={}
for d=0,length-1 do
if across then
c[#c+1]={x+d,y}
else
c[#c+1]={x,y+d}
end
end
return c
end

function a.fits(sea,length,x,y,across)
for g,f in ipairs(a.shipCells(length,x,y,across))do
local c,d=f[1],f[2]
if c<0 or c>=b or d<0 or d>=b or sea.cells[a.cell(c,d)]~=0 then
return false
end
end
return true
end

function a.place(sea,x,y,across)
local c=#sea.ships+1
local d=a.LENGTHS[c]
sea.ships[c]={length=d,x=x,y=y,across=across,hits=0}
for g,f in ipairs(a.shipCells(d,x,y,across))do
sea.cells[a.cell(f[1],f[2])]=c
end
end

function a.complete(sea)
return#sea.ships==#a.LENGTHS
end

function a.randomSea(random)
for l=1,e do
local c=a.newSea()
local d=true
for m,k in ipairs(a.LENGTHS)do
local f=false
for n=1,e do
local g=random:chance(0.5)
local h=random:int(0,b-1)
local i=random:int(0,b-1)
if a.fits(c,k,h,i,g)then
a.place(c,h,i,g)
f=true
break
end
end
if not f then
d=false
break
end
end
if d then
return c
end
end
error("GameRoom: Fleet Strike could not lay a fleet at random")
end

function a.inside(x,y)
return x>=0 and x<b and y>=0 and y<b
end

function a.canReceive(sea,x,y)
return a.inside(x,y)and not sea.shots[a.cell(x,y)]
end

function a.canMark(view,x,y,result,index,ship)
if not a.inside(x,y)or view.cells[a.cell(x,y)]~=a.UNKNOWN then
return false
end
if result==a.RESULT_MISS or result==a.RESULT_HIT then
return true
end
if result~=a.RESULT_SUNK or a.LENGTHS[index]==nil then
return false
end
local d=false
for g,c in ipairs(a.shipCells(a.LENGTHS[index],ship.x,ship.y,ship.across))do
local f=c[1]==x and c[2]==y
if not a.inside(c[1],c[2])or(not f and view.cells[a.cell(c[1],c[2])]~=a.HIT)then
return false
end
d=d or f
end
return d
end

function a.receive(sea,x,y)
local f=a.cell(x,y)
sea.shots[f]=true
local c=sea.cells[f]
if c==0 then
return a.RESULT_MISS,0,false
end
local d=sea.ships[c]
d.hits=d.hits+1
if d.hits<d.length then
return a.RESULT_HIT,c,false
end
for h,g in ipairs(sea.ships)do
if g.hits<g.length then
return a.RESULT_SUNK,c,false
end
end
return a.RESULT_SUNK,c,true
end

function a.mark(view,x,y,result,ship)
if result==a.RESULT_MISS then
view.cells[a.cell(x,y)]=a.MISS
return
end
view.cells[a.cell(x,y)]=a.HIT
if result==a.RESULT_SUNK then
view.sunk[#view.sunk+1]=ship
for d,c in ipairs(a.shipCells(ship.length,ship.x,ship.y,ship.across))do
view.cells[a.cell(c[1],c[2])]=a.SUNK
end
end
end
