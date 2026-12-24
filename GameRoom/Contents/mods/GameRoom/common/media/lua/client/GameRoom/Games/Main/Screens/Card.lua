-- Game Room (c) 2026 Ohhoop. All rights reserved. See LICENSE.txt.
require"GameRoom/Games/Main/Class"
require"GameRoom/Games/Main/Screens/Common"

local e=GameRoom.Main
local i=e.Common
local b=e.ink

local c={}
e.Card=c

c.LAYOUT={
left=112,
top=4,
width=66,
height=112,
upperTop=6,
lowerTop=80,
campHeight=34,
statusTop=42,
statusBottom=78,
statusWidth=60,
infoLeft=22,
campLeft=6,
iconTop=1,
lossesTop=13,
lossStep=19,
lossesPerRow=3,
lossRow=9,
pipStep=5,
thinkTicks=10,
frameSpeed=0.25,
}
local a=c.LAYOUT

function c.table(screen,art)
screen:layers(art.table,0,screen.width,screen.height,0,0)
end

function c.paper(screen)
screen:rect(a.left+2,a.top+2,a.width,a.height,b(1))
screen:rect(a.left,a.top,a.width,a.height,b(1))
screen:rect(a.left+1,a.top+1,a.width-2,a.height-2,b(4))
end

function c.rule(screen,y)
screen:rect(a.left+4,y,a.width-8,1,b(3))
end

local function k(screen,x,y,level)
for d=1,e.LEVELS do
local f=x+(d-1)*a.pipStep
screen:rect(f,y,3,3,b(1))
if d>level then
screen:rect(f+1,y+1,1,1,b(4))
end
end
end

local function l(screen,x,y,ticks,now)
local d=math.max(0,math.ceil(ticks/60))
if d<=10 and math.floor(now/15)%2==1 then
return
end
local f=d%60
local g=""
if f<10 then
g="0"
end
local h=math.floor(d/60)..":"..g..f
i.text(screen,h,x,y,b(1))
end

local function m(screen,art,x,y,entries)
for j,d in ipairs(entries)do
local f=j-1
local g=x+(f%a.lossesPerRow)*a.lossStep
local h=y+math.floor(f/a.lossesPerRow)*a.lossRow
screen:layers(art[d.sheet],d.cell*d.size,d.size,d.size,g,h,d.shades)
screen:number(d.count,g+d.size+1,h+d.size-5,art.digits,"left",1,1)
end
end

local function j(screen,art,spec,top,now)
local f=a.left+a.campLeft
local g=0
if spec.thinking then
g=math.floor(now/a.thinkTicks)%2
end
spec.icon(screen,f,top+a.iconTop-g)
local d=a.left+a.infoLeft
if spec.clock then
l(screen,d,top+1,spec.clock,now)
elseif spec.label then
i.text(screen,spec.label,d,top+1,b(1))
elseif spec.level then
k(screen,d,top+7,spec.level)
end
if spec.losses then
m(screen,art,f,top+a.lossesTop,spec.losses)
end
end

local function n(screen,text)
if not text then
return
end
local d=screen:lineHeight()
local f=screen:wrapText(text,a.statusWidth)
local g=#f*d
local h=math.floor((a.statusTop+a.statusBottom-g)/2)
local o=a.left+math.floor(a.width/2)
for p,q in ipairs(f)do
screen:textCentre(q,o,h+(p-1)*d,b(1))
end
end

function c.new()
return{frameY=a.lowerTop}
end

function c.tick(state,turn)
local d=a.lowerTop
if turn=="upper"then
d=a.upperTop
end
state.frameY=state.frameY+(d-state.frameY)*a.frameSpeed
if math.abs(d-state.frameY)<0.5 then
state.frameY=d
end
end

function c.draw(screen,art,state,spec,now)
c.paper(screen)
j(screen,art,spec.upper,a.upperTop,now)
j(screen,art,spec.lower,a.lowerTop,now)
c.rule(screen,a.statusTop-2)
c.rule(screen,a.statusBottom)
n(screen,spec.status)
if spec.turn then
local d=math.floor(state.frameY+0.5)-2
local f=a.left+2
local g=a.width-4
local h=a.campHeight+2
screen:rect(f,d,g,2,b(1))
screen:rect(f,d+h-2,g,2,b(1))
screen:rect(f,d,2,h,b(1))
screen:rect(f+g-2,d,2,h,b(1))
end
end
