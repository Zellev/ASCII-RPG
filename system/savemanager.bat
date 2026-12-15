@echo off
if not exist data\saves mkdir data\saves

if /I "%1"=="START_TIMER" goto START_TIMER
if /I "%1"=="CONTINUE" goto CONTINUE_LATEST
if /I "%1"=="LOAD_MENU" goto LOAD_MENU
if /I "%1"=="SAVE_MENU" goto SAVE_MENU
if /I "%1"=="AUTOSAVE" goto AUTOSAVE
if /I "%1"=="GET_LATEST_PREVIEW" goto GET_LATEST_PREVIEW
exit /b

:: =====================================================
:: PLAYTIME TIMER
:: =====================================================
:START_TIMER
call :NOW_SECONDS sessionStartSec
if not defined playSeconds set playSeconds=0
exit /b

:UPDATE_PLAYTIME
call :NOW_SECONDS nowSec
set /a deltaSec=nowSec - sessionStartSec
if !deltaSec! LSS 0 set /a deltaSec+=86400
set /a playSeconds+=deltaSec
set sessionStartSec=!nowSec!
call :FORMAT_TIME !playSeconds! playTimeFormatted
exit /b

:NOW_SECONDS
set "t=%TIME: =0%"
set /a "h=1%t:~0,2%-100"
set /a "m=1%t:~3,2%-100"
set /a "s=1%t:~6,2%-100"
set /a "%1=h*3600 + m*60 + s"
exit /b

:FORMAT_TIME
set /a totalS=%1
set /a fh=totalS / 3600
set /a remS=totalS %% 3600
set /a fm=remS / 60
set /a fs=remS %% 60
if !fh! LSS 10 set fh=0!fh!
if !fm! LSS 10 set fm=0!fm!
if !fs! LSS 10 set fs=0!fs!
set "%2=!fh!:!fm!:!fs!"
exit /b

:: =====================================================
:: READ SLOT METADATA
:: =====================================================
:READ_SLOT_META
set rSlot=%1
set "metaClass=Unknown"
set "metaLvl=1"
set "metaMapCode=overworld"
set "metaLocale=Greenwood Valley"
set "metaHP=?"
set "metaMaxHP=?"
set "metaGold=0"
set "metaSteps=0"
set "metaSaved=Unknown"
set "metaTime=00:00:00"
for /f "usebackq tokens=1,* delims==" %%A in ("data\saves\slot%rSlot%.bat") do (
    if /I "%%A"=="set playerClass" set "metaClass=%%B"
    if /I "%%A"=="set playerLvl" set "metaLvl=%%B"
    if /I "%%A"=="set currentMap" set "metaMapCode=%%B"
    if /I "%%A"=="set hp" set "metaHP=%%B"
    if /I "%%A"=="set maxhp" set "metaMaxHP=%%B"
    if /I "%%A"=="set gold" set "metaGold=%%B"
    if /I "%%A"=="set steps" set "metaSteps=%%B"
    if /I "%%A"=="set saveTimestamp" set "metaSaved=%%B"
    if /I "%%A"=="set playTimeFormatted" set "metaTime=%%B"
)
if /I "!metaMapCode!"=="overworld" set "metaLocale=Greenwood Valley"
if /I "!metaMapCode!"=="cave" set "metaLocale=Echoing Caverns"
if /I "!metaMapCode!"=="overworld2" set "metaLocale=Eastern Reach"
if /I "!metaMapCode!"=="dark_mountains" set "metaLocale=Dark Mountains"
exit /b

:: =====================================================
:: LATEST SAVE PREVIEW FOR TITLE SCREEN
:: =====================================================
:GET_LATEST_PREVIEW
set "latestPreview=No Save Data"
if exist data\saves\latest.bat (
    call data\saves\latest.bat
    if exist "data\saves\slot!latestSlot!.bat" (
        call :READ_SLOT_META !latestSlot!
        set "latestPreview=Slot !latestSlot!: !metaClass! Lv.!metaLvl! - !metaLocale! (!metaTime!)"
    )
)
exit /b

:: =====================================================
:: CONTINUE FROM LATEST SAVE
:: =====================================================
:CONTINUE_LATEST
set saveLoaded=0
if not exist data\saves\latest.bat (
    call system\sfx.bat bump.wav
    echo.
    echo No save data found^!
    ping localhost -n 2 >nul
    exit /b
)
call data\saves\latest.bat
if not exist "data\saves\slot!latestSlot!.bat" (
    call system\sfx.bat bump.wav
    echo.
    echo Latest save file is missing^!
    ping localhost -n 2 >nul
    exit /b
)
call :LOAD_SLOT !latestSlot!
exit /b

:LOAD_SLOT
set targetSlot=%1
set activeSaveSlot=!targetSlot!
call system\bag.bat INIT
set legacyPotions=0
call "data\saves\slot!targetSlot!.bat"
if not defined playerLvl set playerLvl=1
if not defined playerXP set playerXP=0
if not defined nextLvlXP set nextLvlXP=30
:: Migrate legacy saves that stored potions as a bare variable or bracketed bagSlot[1..10]
set hasBagData=0
for /L %%I in (1,1,10) do (
    if defined bagSlot[%%I] (
        set "bagSlot_%%I=!bagSlot[%%I]!"
        set bagQty_%%I=!bagQty[%%I]!
        set "bagSlot[%%I]="
        set bagQty[%%I]=0
    )
    if defined bagSlot_%%I set hasBagData=1
)
if !hasBagData! EQU 0 if !potions! GTR 0 call system\bag.bat ADD "Health Potion" !potions!
call system\bag.bat SYNC

if not defined playSeconds set playSeconds=0
call :START_TIMER
call maps\!currentMap!.bat
call system\render.bat BUILD_COLOR_MAP
call system\audio.bat !currentMap!.wav
if /I "!currentMap!"=="cave" (
    call system\ambient.bat water_drop.wav
) else (
    call system\ambient.bat ""
)
call system\sfx.bat coin.wav
set saveLoaded=1
exit /b

:: =====================================================
:: LOAD SAVE MENU
:: =====================================================
:LOAD_MENU
set saveLoaded=0
:LOAD_MENU_LOOP
cls
echo %ESC%[93m################################################################################%ESC%[0m
echo.
echo                                %ESC%[96mLOAD SAVE%ESC%[0m
echo.
echo %ESC%[93m################################################################################%ESC%[0m
echo.
set hasAnySave=0
for /L %%S in (1,1,5) do (
    if exist "data\saves\slot%%S.bat" (
        set hasAnySave=1
        call :READ_SLOT_META %%S
        echo  %ESC%[92m[%%S]%ESC%[0m %ESC%[97m!metaClass! Lv.!metaLvl!%ESC%[0m  ^|  Locale: %ESC%[96m!metaLocale!%ESC%[0m  ^|  Saved: %ESC%[90m!metaSaved!%ESC%[0m
        echo      %ESC%[92mHP: !metaHP!/!metaMaxHP!%ESC%[0m   %ESC%[93mGold: !metaGold!%ESC%[0m   Steps: !metaSteps!   Playtime: %ESC%[95m!metaTime!%ESC%[0m
        echo  %ESC%[90m------------------------------------------------------------------------------%ESC%[0m
    ) else (
        echo  %ESC%[90m[%%S] --- EMPTY SLOT ---%ESC%[0m
        echo  %ESC%[90m------------------------------------------------------------------------------%ESC%[0m
    )
)
echo.
if !hasAnySave! EQU 0 (
    echo  No saves available yet.
    echo.
    echo  [B] Back to Title
    choice /C B /N /M "Choose: "
    exit /b
)
echo  [1-5] Load Slot   ^|   [D] Delete a Save   ^|   [B] Back to Title
echo.
choice /C 12345DB /N /M "Choose: "

if errorlevel 7 exit /b
if errorlevel 6 goto DELETE_SAVE_MENU
if errorlevel 5 (set pickSlot=5 & goto TRY_LOAD_SLOT)
if errorlevel 4 (set pickSlot=4 & goto TRY_LOAD_SLOT)
if errorlevel 3 (set pickSlot=3 & goto TRY_LOAD_SLOT)
if errorlevel 2 (set pickSlot=2 & goto TRY_LOAD_SLOT)
if errorlevel 1 (set pickSlot=1 & goto TRY_LOAD_SLOT)
goto LOAD_MENU_LOOP

:TRY_LOAD_SLOT
if not exist "data\saves\slot!pickSlot!.bat" (
    call system\sfx.bat bump.wav
    echo.
    echo Slot !pickSlot! is empty^!
    ping localhost -n 2 >nul
    goto LOAD_MENU_LOOP
)
call :LOAD_SLOT !pickSlot!
exit /b

:DELETE_SAVE_MENU
echo.
choice /C 12345B /N /M "Select Slot [1-5] to DELETE (or [B] Cancel): "
if errorlevel 6 goto LOAD_MENU_LOOP
if errorlevel 5 if not errorlevel 6 set delSlot=5
if errorlevel 4 if not errorlevel 5 set delSlot=4
if errorlevel 3 if not errorlevel 4 set delSlot=3
if errorlevel 2 if not errorlevel 3 set delSlot=2
if errorlevel 1 if not errorlevel 2 set delSlot=1

if exist "data\saves\slot!delSlot!.bat" (
    del /Q "data\saves\slot!delSlot!.bat" >nul 2>nul
    if "!activeSaveSlot!"=="!delSlot!" set activeSaveSlot=0
    call system\sfx.bat bump.wav
    echo.
    echo %ESC%[91mDeleted Slot !delSlot!.%ESC%[0m
    set newestSlot=0
    for /L %%S in (1,1,5) do (
        if exist "data\saves\slot%%S.bat" set newestSlot=%%S
    )
    if !newestSlot! GTR 0 (
        > data\saves\latest.bat echo set latestSlot=!newestSlot!
    ) else (
        if exist data\saves\latest.bat del /Q data\saves\latest.bat >nul 2>nul
    )
    ping localhost -n 2 >nul
) else (
    call system\sfx.bat bump.wav
    echo.
    echo Slot !delSlot! is already empty^!
    ping localhost -n 2 >nul
)
goto LOAD_MENU_LOOP

:: =====================================================
:: AUTOSAVE (TRIGGERED WHEN SLEEPING AT THE INN)
:: =====================================================
:AUTOSAVE
set writeSlot=0
if defined activeSaveSlot if !activeSaveSlot! GTR 0 set writeSlot=!activeSaveSlot!
if !writeSlot! EQU 0 (
    for /L %%S in (1,1,5) do (
        if !writeSlot! EQU 0 if not exist "data\saves\slot%%S.bat" set writeSlot=%%S
    )
)
if !writeSlot! EQU 0 set writeSlot=1
goto WRITE_SAVE

:: =====================================================
:: TAVERN SAVE MENU
:: =====================================================
:SAVE_MENU
cls
echo %ESC%[93m################################################################################%ESC%[0m
echo.
echo                          %ESC%[96mTAVERN GUESTBOOK (SAVE GAME)%ESC%[0m
echo.
echo %ESC%[93m################################################################################%ESC%[0m
echo.
set nextEmpty=0
for /L %%S in (1,1,5) do (
    if exist "data\saves\slot%%S.bat" (
        call :READ_SLOT_META %%S
        echo  %ESC%[92m[%%S]%ESC%[0m %ESC%[97m!metaClass! Lv.!metaLvl!%ESC%[0m  ^|  Locale: %ESC%[96m!metaLocale!%ESC%[0m  ^|  Saved: %ESC%[90m!metaSaved!%ESC%[0m
        echo      %ESC%[92mHP: !metaHP!/!metaMaxHP!%ESC%[0m   %ESC%[93mGold: !metaGold!%ESC%[0m   Steps: !metaSteps!   Playtime: %ESC%[95m!metaTime!%ESC%[0m
        echo  %ESC%[90m------------------------------------------------------------------------------%ESC%[0m
    ) else (
        if !nextEmpty! EQU 0 set nextEmpty=%%S
        echo  %ESC%[90m[%%S] --- EMPTY SLOT ---%ESC%[0m
        echo  %ESC%[90m------------------------------------------------------------------------------%ESC%[0m
    )
)
echo.
if !nextEmpty! GTR 0 (
    echo  [N] New Save ^(Saves to Slot !nextEmpty!^)   ^|   [1-5] Overwrite Slot   ^|   [B] Cancel
    choice /C N12345B /N /M "Choose: "
    if errorlevel 7 exit /b
    if errorlevel 6 set writeSlot=5
    if errorlevel 5 if not errorlevel 6 set writeSlot=4
    if errorlevel 4 if not errorlevel 5 set writeSlot=3
    if errorlevel 3 if not errorlevel 4 set writeSlot=2
    if errorlevel 2 if not errorlevel 3 set writeSlot=1
    if errorlevel 1 if not errorlevel 2 set writeSlot=!nextEmpty!
    goto WRITE_SAVE
) else (
    echo  All 5 slots full. Choose [1-5] to overwrite or [B] Cancel:
    choice /C 12345B /N /M "Choose: "
    if errorlevel 6 exit /b
    if errorlevel 5 set writeSlot=5
    if errorlevel 4 if not errorlevel 5 set writeSlot=4
    if errorlevel 3 if not errorlevel 4 set writeSlot=3
    if errorlevel 2 if not errorlevel 3 set writeSlot=2
    if errorlevel 1 if not errorlevel 2 set writeSlot=1
    goto WRITE_SAVE
)

:WRITE_SAVE
set activeSaveSlot=!writeSlot!
call :UPDATE_PLAYTIME
set "cleanTime=%TIME: =0%"
set "saveTimestamp=%DATE% !cleanTime:~0,5!"

(
    echo :: ASCII-RPG SAVE FILE - SLOT !writeSlot!
    echo set saveTimestamp=!saveTimestamp!
    echo set playSeconds=!playSeconds!
    echo set playTimeFormatted=!playTimeFormatted!
    echo set currentMap=!currentMap!
    echo set playerClass=!playerClass!
    echo set playerSprite=!playerSprite!
    echo set playerLvl=!playerLvl!
    echo set playerXP=!playerXP!
    echo set nextLvlXP=!nextLvlXP!
    echo set playerX=!playerX!
    echo set playerY=!playerY!
    echo set hp=!hp!
    echo set maxhp=!maxhp!
    echo set bonusDmg=!bonusDmg!
    echo set critRate=!critRate!
    echo set gold=!gold!
    echo set potions=!potions!
    echo set steps=!steps!
    echo set playerWPN=!playerWPN!
    echo set playerDmg=!playerDmg!
    echo set ownWoodenStaff=!ownWoodenStaff!
    echo set ownShortDagger=!ownShortDagger!
    echo set ownShortSword=!ownShortSword!
    echo set ownLongSword=!ownLongSword!
    echo set ownGreatSword=!ownGreatSword!
    echo set ownShadowDagger=!ownShadowDagger!
    echo set ownRuneBlade=!ownRuneBlade!
    echo set ownAsciiSlayer=!ownAsciiSlayer!
    echo set hasMountainPass=!hasMountainPass!
    echo set kingDefeated=!kingDefeated!
    for /L %%I in (1,1,10) do (
        echo set "bagSlot_%%I=!bagSlot_%%I!"
        echo set bagQty_%%I=!bagQty_%%I!
    )
) > "data\saves\slot!writeSlot!.bat"

> data\saves\latest.bat echo set latestSlot=!writeSlot!

call system\sfx.bat coin.wav
echo.
echo %ESC%[92mProgress recorded in Slot !writeSlot! (!saveTimestamp! ^| Playtime: !playTimeFormatted!)%ESC%[0m
ping localhost -n 2 >nul
exit /b
