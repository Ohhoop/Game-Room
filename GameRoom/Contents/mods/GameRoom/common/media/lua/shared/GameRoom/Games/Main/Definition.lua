-- Game Room (c) 2026 Ohhoop. All rights reserved. See LICENSE.txt.
require"GameRoom/Core"
require"SpiffBoy/Framework/Cartridges"

SpiffBoy.Cartridges.register({
api=2,
id="Main",
item="GameRoom.Cartridge_Main",
title="Game Room",
mod=GameRoom.MOD_ID,
game="GameRoomMainGame",
art="media/ui/GameRoom/Games/Main/",
texts="media/lua/shared/GameRoom/Games/Main/Translate/",
loot={weight=2},
})
