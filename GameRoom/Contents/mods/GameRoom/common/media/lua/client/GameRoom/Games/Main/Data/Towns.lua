-- Game Room (c) 2026 Ohhoop. All rights reserved. See LICENSE.txt.
require"GameRoom/Games/Main/Class"

local a=GameRoom.Main

a.TownRegions={
{name="West",towns={1,2,3,4}},
{name="South",towns={5,6,11,12}},
{name="North",towns={7,8,9,10}},
}

a.Towns={
{name="Riverside",x=32,y=27,near={2,3,6,8}},
{name="Brandenburg",x=8,y=28,near={1,3}},
{name="Ekron",x=17,y=47,near={1,2,4,6}},
{name="Irvington",x=10,y=69,near={3,5,6}},
{name="Echo Creek",x=17,y=91,near={4,6,11}},
{name="Fallas Lake",x=40,y=59,near={1,3,4,5,7,8,11}},
{name="Muldraugh",x=64,y=53,near={6,8,9,11,12}},
{name="West Point",x=59,y=26,near={1,6,7,9,10}},
{name="Valley Station",x=86,y=36,near={7,8,10,12}},
{name="Louisville",x=92,y=15,near={8,9}},
{name="Rosewood",x=53,y=78,near={5,6,7,12}},
{name="March Ridge",x=85,y=74,near={7,9,11}},
}
