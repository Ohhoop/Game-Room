-- Game Room (c) 2026 Ohhoop. All rights reserved. See LICENSE.txt.
require"GameRoom/Games/Main/Class"
require"GameRoom/Games/Main/Music"
require"GameRoom/Games/Main/Screens/Common"

local b=GameRoom.Main
local d=b.Music
local e=b.Common
local f=b.gameText

local a=b.class()
b.Pause=a

local g=1
local h=2

function a.new(sequencer)
return setmetatable({sequencer=sequencer,active=false,selection=g},a)
end

function a:open()
self.active=true
self.selection=g
self.sequencer:effect(d.PICK)
end

function a:tick(input)
local c=input.pressed
if c.up or c.down then
self.selection=e.wrap(self.selection,1,2)
self.sequencer:effect(d.MOVE)
end
if c.b or c.start then
self.active=false
self.sequencer:effect(d.BACK)
return false
end
if not c.a then
return false
end
self.active=false
if self.selection==h then
return true
end
self.sequencer:effect(d.PICK)
return false
end

function a:draw(screen)
if self.active then
e.menu(screen,{f("Resume"),f("Resign")},self.selection)
end
end
