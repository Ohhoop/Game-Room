-- Game Room (c) 2026 Ohhoop. All rights reserved. See LICENSE.txt.
require"GameRoom/Games/Main/Class"
require"GameRoom/Games/Main/Screens/Common"
require"GameRoom/Games/Main/Data/Problems"
require"GameRoom/Games/Main/Data/Lessons"
require"GameRoom/Games/Main/Screens/FugitiveDraw"
require"GameRoom/Games/Main/Rules/Poker"

local c=GameRoom.Main
local h=c.Common
local d=c.gameText
local g=c.ink

local b={}
c.RoomDraw=b

b.LIST_VISIBLE=4
b.PROBLEM_COLUMNS=4
b.PHASE_STACK="stack"
b.PHASE_VARIANTS="variants"
b.PHASE_CLOCK="clock"
b.PHASE_PROBLEMS="problems"
b.PHASE_LEARN="learn"
b.PHASE_LESSONS="lessons"
b.PHASE_MODES="modes"
b.PHASE_CODES="codes"
b.PHASE_LEVEL="level"
b.PHASE_SIDE="side"
b.PHASE_PLAYERS="players"
b.PHASE_WAITING="waiting"
b.ENTRY_HOWTO="howto"

local e={
cell=18,
top=4,
gap=1,
space=6,
letters={1,2,3,4,0,5,6,7,3},
widths={14,14,16,14,14,14,14},
wave={0,-1,-2,-1,0,1,2,1},
waveTicks=6,
}
local f={
left=2,
top=26,
step=22,
width=86,
height=22,
slide=4,
labelLeft=18,
labelWidth=63,
labelTop=4,
visible=4,
arrowLeft=4,
arrowUpTop=22,
arrowDownTop=116,
arrowBlink=20,
}
local a={
left=1,
top=26,
width=92,
height=88,
inner=90,
titleTop=5,
linesTop=22,
lineStep=14,
markerLeft=6,
underline=13,
textTop=28,
pipsTop=50,
pipStep=11,
pipCell=10,
pipHeight=12,
arrowTop=53,
kingsTop=50,
kingGap=32,
openTicks=8,
openFrom=96,
waitPawnTop=62,
bobTicks=8,
scrollRight=10,
gridLeft=8,
gridTop=23,
gridStep=19,
gridRow=15,
clockTop=44,
}
local x=c.Poker.LEAST_PLAYERS.."-"..c.Poker.MOST_PLAYERS
local s=0
local t=1
local u=2
local y={
[c.MODE_CONSOLE]="VsConsole",
[c.MODE_TWO]="TwoPlayers",
[c.MODE_LINK]="LinkCable",
[b.ENTRY_HOWTO]="HowToPlay",
}

local function z(room,screen)
local i=0
for k,j in ipairs(e.letters)do
if j==0 then
i=i+e.space
else
i=i+e.widths[j]
end
end
i=i+e.gap*(#e.letters-1)
local j=math.floor((screen.width-i)/2)
local l=math.floor(room.ticks/e.waveTicks)
for m,k in ipairs(e.letters)do
if k==0 then
j=j+e.space+e.gap
else
local n=e.wave[(m+l)%#e.wave+1]
screen:layers(room.game.art.logo,(k-1)*e.cell,e.cell,e.cell,j,e.top+n)
j=j+e.widths[k]+e.gap
end
end
end

local function A(room,screen)
local j=room.game.art
local l=math.min(c.GAME_COUNT,room.first+f.visible-1)
for i=room.first,l do
local p=i==room.selected
local m=f.left+math.floor(room.slides[i]+0.5)
local k=(i-1)*2
local n=1
if p then
k=k+1
n=4
end
local o=f.top+(i-room.first)*f.step
screen:layers(j.spines,k*f.width,f.width,f.height,m,o)
local q=m+f.labelLeft+math.floor(f.labelWidth/2)
h.textCentre(screen,d(c.GAME_TITLES[i]),q,o+f.labelTop,g(n))
end
if math.floor(room.ticks/f.arrowBlink)%2==0 then
if room.first>1 then
screen:sprite(j.arrow_up,f.arrowLeft,f.arrowUpTop,nil,nil,nil,4)
end
if l<c.GAME_COUNT then
screen:sprite(j.arrow_down,f.arrowLeft,f.arrowDownTop,nil,nil,nil,4)
end
end
end

local function B(room)
if room.shakeTicks>0 then
return((math.floor(room.shakeTicks/2)%2)*2-1)*2
end
return 0
end

local function C(room,screen)
local i=room.openTicks/a.openTicks
local j=a.left-math.floor(a.openFrom*(1-i)*(1-i))
screen:layers(room.game.art.open_box,0,a.width,a.height,j,a.top)
end

local function l(room,screen,title)
local i=a.left+B(room)
screen:layers(room.game.art.open_box,0,a.width,a.height,i,a.top)
local j=i+math.floor(a.inner/2)
h.textCentre(screen,title,j,a.top+a.titleTop,g(1))
return j
end

local function p(room)
if room.phase==b.PHASE_MODES and room.noticeTicks>0 then
return d("NoCable")
end
if room.phase==b.PHASE_CODES then
return d("SecretCodes")
end
if room.selected==c.GAME_CHESS and room.phase~=b.PHASE_VARIANTS then
if room.variant==c.VARIANT_PRACTICE then
return d(c.VARIANT_KEYS[c.VARIANT_LEARN])
end
return d(c.VARIANT_KEYS[room.variant])
end
return d(c.GAME_TITLES[room.selected])
end

local function j(room,screen,centre,labels,done)
local m=room.game.art
local i=room.list
local v=math.min(#labels,i.first+b.LIST_VISIBLE-1)
for n=i.first,v do
local k=a.top+a.linesTop+(n-i.first)*a.lineStep
local o=labels[n]
local q=screen:textWidth(o)
local r=centre-math.floor(q/2)
if n==i.selection then
h.textCentre(screen,o,centre,k,g(1))
screen:rect(r,k+a.underline,q,1,g(1))
local w=r-a.pipCell
if w>=centre-math.floor(a.inner/2)+a.markerLeft then
local D=math.floor(room.ticks/a.bobTicks)%2
screen:layers(m.pips,u*a.pipCell,a.pipCell,a.pipHeight,w,k-D)
end
else
h.textCentre(screen,o,centre,k,g(2))
end
if done and done[n]then
screen:sprite(m.check,r+q+2,k+4,nil,nil,nil,1)
end
end
local k=centre+math.floor(a.inner/2)-a.scrollRight
if i.first>1 then
screen:sprite(m.arrow_up,k,a.top+a.linesTop-4,nil,nil,nil,2)
end
if v<#labels then
screen:sprite(m.arrow_down,k,a.top+a.height-10,nil,nil,nil,2)
end
end

local function k(room,screen,centre)
local i=room.game.art
local m=math.floor(room.ticks/a.bobTicks)%2
local n=math.floor(a.inner/2)
screen:sprite(i.arrow_left,centre-n+8-m,a.top+a.arrowTop,nil,nil,nil,1)
screen:sprite(i.arrow_right,centre+n-11+m,a.top+a.arrowTop,nil,nil,nil,1)
end

local function r(room,screen)
local m=l(room,screen,p(room))
local i={}
for n,o in ipairs(c.VARIANT_KEYS)do
i[n]=d(o)
end
j(room,screen,m,i,nil)
end

local function v(room,screen)
local i=l(room,screen,p(room))
local m=c.BLITZ_MINUTES[room.minutes]..":00"
h.textCentre(screen,m,i,a.top+a.clockTop,g(1))
k(room,screen,i)
end

local function w(room,screen)
local q=c.Problems[room.problem]
local D=l(room,screen,d("MateIn",q.mate))
local E=D-math.floor(a.inner/2)
local F=room.game.art
local G=room.game:solvedList("problems")
for i=1,#c.Problems do
local H=(i-1)%b.PROBLEM_COLUMNS
local I=math.floor((i-1)/b.PROBLEM_COLUMNS)
local m=E+a.gridLeft+H*a.gridStep
local n=a.top+a.gridTop+I*a.gridRow
local o=1
if i==room.problem then
screen:rect(m-1,n,a.gridStep-2,a.gridRow-1,g(1))
o=4
end
h.text(screen,tostring(i),m,n,g(o))
if G[i]then
screen:sprite(F.check,m+a.gridStep-10,n+4,nil,nil,nil,o)
end
end
end

local function D(room,screen,centre)
j(room,screen,centre,{d("Lessons"),d("Practice")},nil)
end

local function E(room,screen,centre)
local i={}
for m,n in ipairs(c.Lessons)do
i[m]=d(n.title)
end
j(room,screen,centre,i,room.game:solvedList("lessons"))
end

local function F(room,screen,centre)
local i={}
for m,n in ipairs(room:modes())do
i[m]=d(y[n])
if n==c.MODE_TWO and room:hasPlayers()then
i[m]=d("PlayerCount",x)
end
end
j(room,screen,centre,i,nil)
end

local function G(room,screen,centre)
j(room,screen,centre,{d("Yes"),d("No")},nil)
end

local function H(room,screen,centre)
h.textCentre(screen,d("Level",room.level),centre,a.top+a.textTop,g(1))
local o=room.game.art.pips
local q=centre-math.floor((c.LEVELS*a.pipStep)/2)
for i=1,c.LEVELS do
local m=t
if i<=room.level then
m=s
end
local n=0
if i==room.level then
n=math.floor(room.ticks/a.bobTicks)%2
end
screen:layers(o,m*a.pipCell,a.pipCell,a.pipHeight,q+(i-1)*a.pipStep,a.top+a.pipsTop-n)
end
k(room,screen,centre)
end

local function I(room)
if room.selected==c.GAME_FUGITIVE then
if room.side==2 then
return d("Police")
end
return d("Fugitive")
end
if room.side==2 then
return d("PlayAs",d("Black"))
end
return d("PlayAs",d("White"))
end

local function J(room,screen,centre)
h.textCentre(screen,I(room),centre,a.top+a.textTop,g(1))
local m=room.game.art
local n=a.top+a.kingsTop
for i=1,2 do
local o=centre-a.kingGap/2-6+(i-1)*a.kingGap
if room.selected==c.GAME_CHESS then
local q={1,4}
if i==2 then
q={1,2,4}
end
screen:layers(m.chess_pieces,(i-1)*6*12,12,12,o,n,q)
elseif room.selected==c.GAME_FUGITIVE then
local q=c.FugitiveDraw.RUNNER
if i==2 then
q=c.FugitiveDraw.CAR
end
c.FugitiveDraw.pawn(screen,m,q,o+6,n+6)
else
local q={1,4}
if i==2 then
q={1,2,4}
end
screen:layers(m.draughts_pieces,((i-1)*5+1)*9,9,9,o+2,n+2,q)
end
if i==room.side then
screen:sprite(m.cursor_15,o-2,n-2,nil,nil,nil,1)
end
end
k(room,screen,centre)
end

local function o(room,screen,centre)
h.textCentre(screen,d("PlayerCount",room.players),centre,a.top+a.textTop,g(1))
local i=c.Poker.MOST_PLAYERS
local q=centre-math.floor(i*a.pipStep/2)
for m=1,i do
local n=t
if m<=room.players then
n=s
end
screen:layers(room.game.art.pips,n*a.pipCell,a.pipCell,a.pipHeight,q+(m-1)*a.pipStep,a.top+a.pipsTop)
end
k(room,screen,centre)
end

local function m(room,screen,centre)
local i=screen:wrapText(d("Waiting"),a.inner-12)
for n,q in ipairs(i)do
h.textCentre(screen,q,centre,a.top+a.textTop+(n-1)*screen:lineHeight(),g(1))
end
local n=math.floor(math.abs(math.sin(room.ticks/6))*6)
screen:layers(room.game.art.pips,u*a.pipCell,a.pipCell,a.pipHeight,
centre-math.floor(a.pipCell/2),a.top+a.waitPawnTop-n)
end

local n={
[b.PHASE_LEARN]=D,
[b.PHASE_LESSONS]=E,
[b.PHASE_MODES]=F,
[b.PHASE_CODES]=G,
[b.PHASE_LEVEL]=H,
[b.PHASE_SIDE]=J,
[b.PHASE_PLAYERS]=o,
[b.PHASE_WAITING]=m,
}

function b.draw(room,screen)
screen:layers(room.game.art.table,0,screen.width,screen.height,0,0)
z(room,screen)
room.demo:draw(screen)
local i=room.phase
if i==b.PHASE_STACK then
A(room,screen)
elseif room.openTicks<a.openTicks then
C(room,screen)
elseif i==b.PHASE_VARIANTS then
r(room,screen)
elseif i==b.PHASE_CLOCK then
v(room,screen)
elseif i==b.PHASE_PROBLEMS then
w(room,screen)
else
local q=l(room,screen,p(room))
n[i](room,screen,q)
end
end
