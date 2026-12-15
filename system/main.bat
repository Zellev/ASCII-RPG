@echo off
title ASCII_RPG_GAME
setlocal EnableDelayedExpansion
chcp 65001 >nul
mode con: cols=100 lines=55
color 0A

:: Lock working directory to the GAME root folder (one level above system\)
cd /d "%~dp0.."

:: Generate ESC character for ANSI colors (Windows 10/11)
for /F %%a in ('echo prompt $E ^| cmd') do set "ESC=%%a"

:: Kill any lingering audio daemons from previous runs & start a single fresh daemon
taskkill /F /IM wscript.exe >nul 2>nul
if exist audio\state\stop_audio.flag del /Q audio\state\stop_audio.flag >nul 2>nul
call system\audio.bat title.wav
call system\ambient.bat ""
call system\sfx.bat ""
start "" /min wscript audio\music.vbs

:: Remove legacy savegame.bat if present
if exist data\savegame.bat del /Q data\savegame.bat >nul 2>nul

:TITLE_LOOP
:: Load Base Data
call data\playerStats.bat
call data\weapons.bat
call data\enemies.bat
set playSeconds=0
set activeSaveSlot=0

:: Title Screen (1=New Game, 2=Continue, 3=Load Save, 4=Quit Game)
call system\render.bat TITLE_SCREEN
if errorlevel 4 goto TITLE_QUIT
if errorlevel 3 (
    call system\savemanager.bat LOAD_MENU
    if !saveLoaded! EQU 1 (
        cls
        goto GAME
    )
    goto TITLE_LOOP
)
if errorlevel 2 (
    call system\savemanager.bat CONTINUE
    if !saveLoaded! EQU 1 (
        cls
        goto GAME
    )
    goto TITLE_LOOP
)

:: New Game Setup + Prologue Narration
call :SELECT_CLASS
call system\transitions.bat INTRO_WAKEUP
call system\savemanager.bat START_TIMER
set currentMap=overworld
call maps\overworld.bat
call system\render.bat BUILD_COLOR_MAP
call system\audio.bat overworld.wav
call system\ambient.bat ""
cls

:: =====================================================
:: MAIN GAME LOOP
:: =====================================================
:GAME
if !hp! LEQ 0 goto DEAD
echo(%ESC%[H%ESC%[?25l
call system\render.bat DRAW_WORLD
call system\render.bat HUD

choice /C WSADEIVMQ /N /M "ACTION: "

:: 1=W, 2=S, 3=A, 4=D, 5=E, 6=I, 7=V, 8=M (Title), 9=Q (Quit)
if errorlevel 9 goto ENDGAME
if errorlevel 8 goto RETURN_TO_TITLE
if errorlevel 7 (
    call system\sfx.bat bump.wav
    echo.
    echo %ESC%[95mYou can only save your progress at a Tavern [Ŧ]!%ESC%[0m
    ping localhost -n 2 >nul
    cls
    goto GAME
)
if errorlevel 6 (
    call system\inventory.bat STATS
    cls
    goto GAME
)
if errorlevel 5 (
    call system\inventory.bat MENU
    cls
    goto GAME
)
if errorlevel 4 (
    call :MOVE RIGHT
    goto GAME
)
if errorlevel 3 (
    call :MOVE LEFT
    goto GAME
)
if errorlevel 2 (
    call :MOVE DOWN
    goto GAME
)
if errorlevel 1 (
    call :MOVE UP
    goto GAME
)
goto GAME

:RETURN_TO_TITLE
echo.
choice /C YN /N /M "Return to Title Screen? Unsaved progress will be lost [Y/N]: "
if errorlevel 2 (
    cls
    goto GAME
)
call system\ambient.bat ""
call system\sfx.bat ""
call system\audio.bat title.wav
cls
goto TITLE_LOOP

:: =====================================================
:: CLASS SELECTION
:: =====================================================
:SELECT_CLASS
call system\audio.bat class_select.wav
cls
echo ################################################################################
echo.
echo                           CHOOSE YOUR CLASS
echo.
echo ################################################################################
echo.
echo   [1] WARRIOR  - High HP and sturdy offense. He starts with Short Sword.
echo       Sprite: (҂◡_◡) ᕤ   ^| MAX HP: 120 ^| Bonus DMG: +2 ^| Crit: 15%% ^| Gold: 20
echo.
echo   [2] ROGUE    - Nimble and deadly with Short Dagger. High critical strike chance.
echo       Sprite: (⌐■_■)刀   ^| MAX HP: 95  ^| Bonus DMG: +1 ^| Crit: 35%% ^| Gold: 35
echo.
echo   [3] MAGE     - Frail body, Her arcane strikes deal heavy burst damage.
echo       Sprite: (∩｀-´)⊃━☆ ^| MAX HP: 80  ^| Bonus DMG: +4 ^| Crit: 25%% ^| Gold: 30
echo.
echo   [4] PEASANT  - A starving farmer, empty-handed, broke, and zero gear.
echo       Sprite: (´；ω；`)   ^| MAX HP: 30  ^| Bonus DMG: +0 ^| Crit: 1%% ^| Gold: 0
echo.
echo ################################################################################
choice /C 1234 /N /M "Select Class [1-4]: "

if errorlevel 4 (
    set playerClass=Peasant
    set playerSprite=(´；ω；`^)
    set maxhp=30
    set hp=20
    set bonusDmg=0
    set critRate=1
    set gold=0
    set playerWPN=Fists
    set playerDmg=2
    set ownShortSword=0
    call system\bag.bat REMOVE "Health Potion" 99
    exit /b
)
if errorlevel 3 (
    set playerClass=Mage
    set playerSprite=(∩｀-´^)⊃━☆
    set maxhp=80
    set hp=80
    set bonusDmg=4
    set critRate=25
    set gold=30
    set playerWPN=WoodenStaff
    set playerDmg=4
    set ownWoodenStaff=1
    set ownShortSword=0
    exit /b
)
if errorlevel 2 (
    set playerClass=Rogue
    set playerSprite=(⌐■_■^)刀
    set maxhp=95
    set hp=95
    set bonusDmg=1
    set critRate=35
    set gold=35
    set playerWPN=ShortDagger
    set playerDmg=4
    set ownShortDagger=1
    set ownShortSword=0
    exit /b
)
if errorlevel 1 (
    set playerClass=Warrior
    set playerSprite=(҂◡_◡^) ᕤ
    set maxhp=120
    set hp=120
    set bonusDmg=2
    set critRate=15
    set gold=20
    exit /b
)
exit /b

:: =====================================================
:: MOVEMENT & COLLISION (WITH FOOTSTEP / RARE FART / BUMP SFX)
:: =====================================================
:MOVE
set direction=%1
set newX=!playerX!
set newY=!playerY!

if /I "%direction%"=="UP" set /a newY-=1
if /I "%direction%"=="DOWN" set /a newY+=1
if /I "%direction%"=="LEFT" set /a newX-=1
if /I "%direction%"=="RIGHT" set /a newX+=1

set row=!map[%newY%]!
set tile=!row:~%newX%,1!

if "!tile!"=="#" goto BLOCKED
if "!tile!"=="T" goto BLOCKED
if "!tile!"=="~" goto BLOCKED
if "!tile!"=="^" goto BLOCKED
if "!tile!"=="≈" goto BLOCKED

set playerX=!newX!
set playerY=!newY!
set /a steps+=1

:: Play zone-appropriate footstep SFX (1-in-120 rare chance for a surprise fart, except Mage!)
if not "!tile!"=="C" if not "!tile!"=="O" if not "!tile!"=="P" (
    set /a fartRoll=!random! %% 120
    if /I "!playerClass!"=="Mage" set fartRoll=1
    if !fartRoll! EQU 0 (
        call system\sfx.bat fart.wav
        echo.
        echo Your !playerClass! farted.
        ping localhost -n 2 >nul
        cls
    ) else if /I "!currentMap!"=="cave" (
        call system\sfx.bat step_cave.wav
    ) else if /I "!currentMap!"=="dark_mountains" (
        call system\sfx.bat step_cave.wav
    ) else (
        call system\sfx.bat step.wav
    )
)

if "!tile!"=="," (call system\events.bat BUSH & cls)
if "!tile!"=="H" (call system\events.bat HOUSE H & cls)
if "!tile!"=="Ȟ" (call system\events.bat HOUSE Ȟ & cls)
if "!tile!"=="Ḥ" (call system\events.bat HOUSE Ḥ & cls)
if "!tile!"=="Ⱨ" (call system\events.bat HOUSE Ⱨ & cls)
if "!tile!"=="Ħ" (call system\events.bat HOUSE Ħ & cls)
if "!tile!"=="S" (call system\shop.bat & cls)
if "!tile!"=="Ŧ" (call system\tavern.bat & cls)
if "!tile!"=="C" (call system\events.bat CAVE_PORTAL & cls)
if "!tile!"=="O" (call system\events.bat OVERWORLD2_PORTAL & cls)
if "!tile!"=="P" (call system\events.bat PORTAL & cls)
if "!tile!"=="B" (call system\combat.bat BOSS & cls)
if "!tile!"==";" (call system\combat.bat ENCOUNTER & cls)

exit /b

:BLOCKED
call system\sfx.bat bump.wav
echo.
echo You cannot walk there!
ping localhost -n 2 >nul
cls
exit /b

:: =====================================================
:: ENDINGS
:: =====================================================
:DEAD
call system\audio.bat ""
call system\ambient.bat ""
call system\sfx.bat defeat.wav
cls
echo %ESC%[91m
echo ################################################################################
echo.
echo                             YOU HAVE DIED
echo.
echo ################################################################################%ESC%[0m
echo.
echo   Class: !playerClass!   ^|   Final Gold: !gold!   ^|   Steps Walked: !steps!
echo.
echo   [1] Return to Title Screen   ^|   [2] Quit Game
echo.
choice /C 12 /N /M "Choose [1-2]: "
if errorlevel 2 goto ENDGAME
call system\audio.bat title.wav
cls
goto TITLE_LOOP

:TITLE_QUIT
call system\audio.bat ""
call system\ambient.bat ""
call system\sfx.bat ""
if not exist audio\state mkdir audio\state
> audio\state\stop_audio.flag echo(STOP
cls
taskkill /F /IM wscript.exe >nul 2>nul
exit

:ENDGAME
call system\audio.bat ""
call system\ambient.bat ""
call system\sfx.bat ""
if not exist audio\state mkdir audio\state
> audio\state\stop_audio.flag echo(STOP
cls
taskkill /F /IM wscript.exe >nul 2>nul
echo.
echo ################################################################################
echo.
echo                         THANK YOU FOR PLAYING
echo.
echo ################################################################################
echo.
echo   Class: !playerClass!   ^|   LVL: !playerLvl!   ^|   HP: !hp!/!maxhp!   ^|   GOLD: !gold!   ^|   STEPS: !steps!
echo.
pause
exit
