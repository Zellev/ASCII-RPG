@echo off
if /I "%1"=="BUSH" goto BUSH_EVENT
if /I "%1"=="HOUSE" goto HOUSE_EVENT "%2"
if /I "%1"=="CAVE_PORTAL" goto CAVE_PORTAL
if /I "%1"=="OVERWORLD2_PORTAL" goto OVERWORLD2_PORTAL
if /I "%1"=="PORTAL" goto PORTAL_EVENT
exit /b

:: =====================================================
:: BUSH EVENT
:: =====================================================
:BUSH_EVENT
set /a rand=%RANDOM% %% 5

if !rand!==0 (
    set /a randGold=%RANDOM% %% 8 + 1
    call system\sfx.bat coin.wav
    echo.
    echo You searched the bushes and found %ESC%[93m!randGold! gold%ESC%[0m^!
    set /a gold+=!randGold!
)
if !rand!==1 (
    call system\sfx.bat hurt.wav
    echo.
    echo A wild bug bites you for %ESC%[91m2 damage%ESC%[0m.
    set /a hp-=2
)
if !rand!==2 (
    echo.
    echo The bushes rustle in the wind...
)
if !rand!==3 (
    call system\sfx.bat heal.wav
    echo.
    echo You found a berry and restored %ESC%[92m3 HP%ESC%[0m.
    set /a hp+=3
    if !hp! GTR !maxhp! set hp=!maxhp!
)
if !rand!==4 (
    set /a bushFart=!random! %% 12
    if /I "!playerClass!"=="Mage" set bushFart=1
    if !bushFart! EQU 0 (
        call system\sfx.bat fart.wav
        echo.
        echo Nothing here... except your !playerClass! farted.
    ) else (
        echo.
        echo Nothing here.
    )
)
ping localhost -n 2 >nul
exit /b

:: =====================================================
:: CAVE ENTRANCE / LADDER (GREENWOOD VALLEY <-> ECHOING CAVERNS)
:: =====================================================
:CAVE_PORTAL
if /I "!currentMap!"=="overworld" (
    call system\transitions.bat CAVE_ENTRANCE
    set currentMap=cave
    call maps\cave.bat
    call system\render.bat BUILD_COLOR_MAP
    call system\audio.bat cave.wav
    call system\ambient.bat water_drop.wav
    set playerX=1
    set playerY=2
    cls
    exit /b
)

if /I "!currentMap!"=="cave" (
    cls
    call system\sfx.bat ladder.wav
    echo You climb the wooden ladder back up into GREENWOOD VALLEY...
    ping localhost -n 2 >nul
    set currentMap=overworld
    call maps\overworld.bat
    call system\render.bat BUILD_COLOR_MAP
    call system\audio.bat overworld.wav
    call system\ambient.bat ""
    set playerX=73
    set playerY=3
    cls
    exit /b
)
exit /b

:: =====================================================
:: OVERWORLD 2 LADDER (ECHOING CAVERNS <-> EASTERN REACH)
:: =====================================================
:OVERWORLD2_PORTAL
cls
call system\sfx.bat ladder.wav
if /I "!currentMap!"=="cave" (
    echo You climb the cavern shaft as sunlight floods into the EASTERN REACH...
    ping localhost -n 2 >nul
    set currentMap=overworld2
    call maps\overworld2.bat
    call system\render.bat BUILD_COLOR_MAP
    call system\audio.bat overworld2.wav
    call system\ambient.bat ""
    set playerX=4
    set playerY=5
    cls
    exit /b
)

if /I "!currentMap!"=="overworld2" (
    echo You climb down the creaking ladder into the ECHOING CAVERNS...
    ping localhost -n 2 >nul
    set currentMap=cave
    call maps\cave.bat
    call system\render.bat BUILD_COLOR_MAP
    call system\audio.bat cave.wav
    call system\ambient.bat water_drop.wav
    set playerX=76
    set playerY=29
    cls
    exit /b
)
exit /b

:: =====================================================
:: ENDGAME BOSS PORTAL (EASTERN REACH <-> DARK MOUNTAINS)
:: =====================================================
:PORTAL_EVENT
cls
if /I "!currentMap!"=="overworld2" (
    if !hasMountainPass! EQU 0 (
        call system\sfx.bat bump.wav
        echo ###############################################################
        echo.
        echo   A heavy iron gate seals the path to the Dark Mountains.
        echo   Someone in the Eastern Reach must hold the Mountain Key...
        echo.
        echo ###############################################################
        ping localhost -n 3 >nul
        exit /b
    )
    call system\sfx.bat portal.wav
    echo You unlock the gate and ascend into THE DARK MOUNTAINS...
    ping localhost -n 2 >nul
    set currentMap=dark_mountains
    call maps\dark_mountains.bat
    call system\render.bat BUILD_COLOR_MAP
    call system\audio.bat dark_mountains.wav
    call system\ambient.bat ""
    set playerX=5
    set playerY=28
    cls
    exit /b
)

if /I "!currentMap!"=="dark_mountains" (
    call system\sfx.bat portal.wav
    echo You descend the mountain trail back to the EASTERN REACH...
    ping localhost -n 2 >nul
    set currentMap=overworld2
    call maps\overworld2.bat
    call system\render.bat BUILD_COLOR_MAP
    call system\audio.bat overworld2.wav
    call system\ambient.bat ""
    set playerX=71
    set playerY=25
    cls
    exit /b
)
exit /b

:: =====================================================
:: HOUSE EVENT & DIALOGUES
:: =====================================================
:HOUSE_EVENT
call system\audio.bat house.wav
set houseTile=%~2
cls
echo ###############################################################
echo.
echo                     ENTERED A HOUSE
echo.
echo ###############################################################
echo.
if "!houseTile!"=="H" call :VILL_DIALOGUE_1
if "!houseTile!"=="Ȟ" call :VILL_DIALOGUE_2
if "!houseTile!"=="Ḥ" call :VILL_DIALOGUE_3
if "!houseTile!"=="Ⱨ" call :VILL_DIALOGUE_4
if "!houseTile!"=="Ħ" call :VILL_DIALOGUE_5
echo.
echo ###############################################################
echo.
echo [X] Leave House
choice /C X /N /M " "
call system\audio.bat !currentMap!.wav
exit /b

:VILL_DIALOGUE_1
echo Wary-Villager: Welcome traveler^!
echo.
echo Wary-Villager: This land was once ruled by the ASCII King.
echo Wary-Villager: Now a dark Usurper sits on the throne in the Dark Mountains.
echo.
if !kingDefeated! EQU 1 (
    echo Wary-Villager: You defeated the Usurper^?! Peace returns to the valley^!
) else (
    echo Wary-Villager: The mountain pass is sealed. Travel through the Echoing Caverns
    echo Wary-Villager: to the Northeast [C] to reach the Eastern Reach first^!
)
echo.
echo  (...)Oo.
echo        L(° O °L)
exit /b

:VILL_DIALOGUE_2
echo Loli-Villager: Oi mister^!
echo.
echo Loli-Villager: What do you think youre doing entering someones house like that^!
echo Loli-Villager: youre looking for something?
echo Loli-Villager: hufth..its...not..like i care or anything dummy^!
echo.
echo  (...)Oo.
echo        ᕙ(⇀‸↼‶)ᕗ
exit /b

:VILL_DIALOGUE_3
call system\sfx.bat heal.wav
echo Mommy-Villager: Hey traveler^!
echo.
echo Mommy-Villager: Come, taste my freshly baked pie^!
echo Mommy-Villager: (You feel refreshed! %ESC%[92mHP fully restored!%ESC%[0m)
set hp=!maxhp!
echo.
echo  (...)Oo.
echo        (✿◠‿◠)
echo        (  Y  )
exit /b

:VILL_DIALOGUE_4
echo Strong-Villager: Traveler, Boy^!
echo.
echo Strong-Villager: I heard a rumor that they had elected a new king in the kingdom^!
echo Strong-Villager: i Say, impossible^!
echo Strong-Villager: that place is as desolate as a desert after his majesty parting^!
echo Strong-Villager: and a side note..ehem^!, (whispers) please stop starin at my wife.
echo.
echo  (...)Oo.
echo        (ง •̀_•́)ง
exit /b

:VILL_DIALOGUE_5
echo Creep-Villager: Traveler, my man^!
echo.
echo Creep-Villager: Looking for a good time?
echo Creep-Villager: Try to visit the tavern at night...
echo Creep-Villager: i heard the bartender gives her specialty then, muehehehe^!
echo.
echo  (...)Oo.
echo       ԅ(≖‿≖ԅ)
exit /b
