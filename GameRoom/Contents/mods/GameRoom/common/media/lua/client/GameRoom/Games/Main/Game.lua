-- Game Room (c) 2026 Ohhoop. All rights reserved. See LICENSE.txt.
require"GameRoom/Games/Main/Class"
require"GameRoom/Games/Main/Music"
require"GameRoom/Games/Main/Link"
require"GameRoom/Games/Main/Screens/Room"
require"GameRoom/Games/Main/Screens/Play"
require"GameRoom/Games/Main/Screens/FleetPlay"
require"GameRoom/Games/Main/Screens/FleetDuel"
require"GameRoom/Games/Main/Screens/ConquestPlay"
require"GameRoom/Games/Main/Screens/FugitivePlay"
require"GameRoom/Games/Main/Screens/LessonPlay"
require"GameRoom/Games/Main/Screens/ChessView"
require"GameRoom/Games/Main/Screens/DraughtsView"
require"GameRoom/Games/Main/Screens/FourView"

local a=GameRoom.Main

local g={
"table","logo","spines","open_box","pips","arrow_left","arrow_right","arrow_up","arrow_down",
"mini_chess","mini_chess_board","mini_draughts","mini_draughts_board",
"mini_discs","mini_four_board","mini_ships","mini_sea_grid","mini_hit","mini_miss",
"chess_board","chess_pieces",
"draughts_board","draughts_pieces",
"discs","four_board",
"sea_grid","ships","hit","miss",
"cursor_10","cursor_13","cursor_15",
"digits","star","check","ship_5","ship_4","ship_3","ship_2",
"conquest_map","conquest_towns","conquest_outlines","conquest_armies","conquest_marker","conquest_blast","dice","mini_conquest_map","mini_conquest_towns",
"roads_map","mini_roads_map","roads_pawns","roads_open","roads_car","roads_runner",
}

local h={
[a.GAME_FOUR]=a.FourView,
[a.GAME_CHESS]=a.ChessView,
[a.GAME_CHECKERS]=a.DraughtsView,
}

local i=3
local d=12
local c="1"
local j="0"

function GameRoomMainGame:init()
self.art={}
for e,b in ipairs(g)do
self.art[b]=self.context.art(b)
end
self.port=a.Link.new(self.link)
self.lastLevel=i
self.lastGame=a.GAME_FLEET
self.theme=nil
self:openRoom()
end

function GameRoomMainGame:show(view)
self.screenView=view
self.shutter=d
self:playTheme(view:theme())
end

function GameRoomMainGame:playTheme(name)
if self.theme~=name then
self.theme=name
self.sequencer:play(name)
end
end

function GameRoomMainGame:stopTheme()
self.theme=nil
self.sequencer:stop()
end

function GameRoomMainGame:openRoom()
self:show(a.Room.new(self,self.lastGame))
end

function GameRoomMainGame:openMatch(config)
self.lastGame=config.game
if config.game==a.GAME_FLEET then
local b=a.FleetPlay
if config.mode==a.MODE_TWO then
b=a.FleetDuel
end
self:show(b.new(self,config))
return
end
if config.game==a.GAME_CONQUEST then
self:show(a.ConquestPlay.new(self,config))
return
end
if config.game==a.GAME_FUGITIVE then
self:show(a.FugitivePlay.new(self,config))
return
end
self:show(a.Play.new(self,config,h[config.game]))
end

function GameRoomMainGame:openLesson(index)
self.lastGame=a.GAME_CHESS
self:show(a.LessonPlay.new(self,index))
end

function GameRoomMainGame:flagsOf(kind)
local b=self.save.chess
if type(b)~="table"or type(b[kind])~="string"then
return""
end
return b[kind]
end

function GameRoomMainGame:solvedList(kind)
local e=self:flagsOf(kind)
local f={}
for b=1,#e do
f[b]=string.sub(e,b,b)==c
end
return f
end

function GameRoomMainGame:markSolved(kind,index)
local b=self:flagsOf(kind)
if string.sub(b,index,index)==c then
return
end
while#b<index do
b=b..j
end
b=string.sub(b,1,index-1)..c..string.sub(b,index+1)
if type(self.save.chess)~="table"then
self.save.chess={}
end
self.save.chess[kind]=b
self:persist()
end

function GameRoomMainGame:tick(inputs,tick)
if self.shutter>0 then
self.shutter=self.shutter-1
end
self.screenView:tick(inputs[1])
self.port:flush()
end

function GameRoomMainGame:draw(screen)
self.screenView:draw(screen)
if self.shutter>0 then
local b=math.floor(screen.height/2*self.shutter/d)
screen:rect(0,0,screen.width,b,a.ink(1))
screen:rect(0,screen.height-b,screen.width,b,a.ink(1))
end
end
