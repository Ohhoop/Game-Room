-- Game Room (c) 2026 Ohhoop. All rights reserved. See LICENSE.txt.
require"GameRoom/Games/Main/Class"

local d=GameRoom.Main
local c=d.ink
local i=d.LAYOUT

local a={}
d.Common=a

a.BLINK_TICKS=16
a.ALTERNATE_TICKS=90
a.MENU_PADDING=8

local n=14

function a.lift(screen)
return screen:lineHeight()-n
end

function a.text(screen,text,x,y,r,g,b)
screen:text(text,x,y-a.lift(screen),r,g,b)
end

function a.textCentre(screen,text,x,y,r,g,b)
screen:textCentre(text,x,y-a.lift(screen),r,g,b)
end

function a.textRight(screen,text,x,y,r,g,b)
screen:textRight(text,x,y-a.lift(screen),r,g,b)
end

function a.window(screen,x,y,w,h)
screen:rect(x,y,w,h,c(1))
screen:rect(x+1,y+1,w-2,h-2,c(4))
end

function a.menu(screen,labels,selection)
local e=screen:lineHeight()
local b=0
for g,f in ipairs(labels)do
b=math.max(b,screen:textWidth(f))
end
b=math.min(b+a.MENU_PADDING*2,screen.width-4)
local g=#labels*e+6
local h=math.floor((screen.width-b)/2)
local j=math.floor((i.statusTop-g)/2)
a.window(screen,h,j,b,g)
local k=math.floor(screen.width/2)
for l,m in ipairs(labels)do
local f=j+3+(l-1)*e
if l==selection then
screen:rect(h+2,f,b-4,e,c(1))
screen:textCentre(m,k,f,c(4))
else
screen:textCentre(m,k,f,c(1))
end
end
end

function a.notice(screen,text)
local b=screen:lineHeight()
local e=math.min(screen:textWidth(text)+a.MENU_PADDING*2,screen.width-4)
local g=math.floor((screen.width-e)/2)
local f=math.floor((i.statusTop-b-6)/2)
a.window(screen,g,f,e,b+6)
screen:textCentre(text,math.floor(screen.width/2),f+3,c(1))
end

function a.blinkOn(ticks)
return math.floor(ticks/a.BLINK_TICKS)%4~=3
end

function a.wrap(index,step,size)
return(index-1+step+size)%size+1
end
