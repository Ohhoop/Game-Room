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
require"GameRoom/Games/Main/Screens/CrokinolePlay"
require"GameRoom/Games/Main/Screens/PokerPlay"
require"GameRoom/Games/Main/Screens/CribbagePlay"
require"GameRoom/Games/Main/Screens/LessonPlay"
require"GameRoom/Games/Main/Screens/ChessView"
require"GameRoom/Games/Main/Screens/DraughtsView"
require"GameRoom/Games/Main/Screens/FourView"

local a=GameRoom.Main

local h={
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
"crokinole_board","crokinole_discs","mini_crokinole_board","mini_crokinole_discs",
"poker_table","poker_ranks","poker_suits","poker_suits_big","poker_back","poker_chip","poker_dealer",
"cribbage_table","cribbage_deck","mini_cribbage_board",
}

local i={
[a.GAME_FOUR]=a.FourView,
[a.GAME_CHESS]=a.ChessView,
[a.GAME_CHECKERS]=a.DraughtsView,
}

local d={
[a.GAME_CONQUEST]=a.ConquestPlay,
[a.GAME_FUGITIVE]=a.FugitivePlay,
[a.GAME_CROKINOLE]=a.CrokinolePlay,
[a.GAME_POKER]=a.PokerPlay,
[a.GAME_CRIBBAGE]=a.CribbagePlay,
}

local j=3
local e=12
local c="1"
local k="0"

function GameRoomMainGame:init()
self.art={}
for f,b in ipairs(h)do
self.art[b]=self.context.art(b)
end
self.port=a.Link.new(self.link)
self.lastLevel=j
self.lastGame=a.GAME_FLEET
self.theme=nil
self:openRoom()
end

function GameRoomMainGame:show(view)
self.screenView=view
self.shutter=e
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
if d[config.game]then
self:show(d[config.game].new(self,config))
return
end
self:show(a.Play.new(self,config,i[config.game]))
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
local f=self:flagsOf(kind)
local g={}
for b=1,#f do
g[b]=string.sub(f,b,b)==c
end
return g
end

function GameRoomMainGame:markSolved(kind,index)
local b=self:flagsOf(kind)
if string.sub(b,index,index)==c then
return
end
while#b<index do
b=b..k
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
local b=math.floor(screen.height/2*self.shutter/e)
screen:rect(0,0,screen.width,b,a.ink(1))
screen:rect(0,screen.height-b,screen.width,b,a.ink(1))
end
end
