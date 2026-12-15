@echo off
if /I "%1"=="MENU" goto INV_MENU
if /I "%1"=="STATS" goto STATS_MENU
exit /b

:: =====================================================
:: [E] SLOTTED INVENTORY & EQUIPMENT MENU
:: =====================================================
:INV_MENU
cls
set /a totalAtk=playerDmg + bonusDmg
set "classUpper=!playerClass!"
if /I "!playerClass!"=="Warrior" set "classUpper=WARRIOR"
if /I "!playerClass!"=="Rogue" set "classUpper=ROGUE"
if /I "!playerClass!"=="Mage" set "classUpper=MAGE"
if /I "!playerClass!"=="Peasant" set "classUpper=PEASANT"

echo %ESC%[93m################################################################################%ESC%[0m
echo.
echo                        %ESC%[96m!classUpper!'S PACK ^& GEAR%ESC%[0m
echo.
echo %ESC%[93m################################################################################%ESC%[0m
echo.
echo   Equipped Weapon : %ESC%[93m!playerWPN!%ESC%[0m ^(Base DMG: !playerDmg! ^| Total ATK: !totalAtk!^)
echo   Status          : %ESC%[92mHP !hp!/!maxhp!%ESC%[0m  ^|  %ESC%[93mGold: !gold!%ESC%[0m  ^|  %ESC%[95mLVL !playerLvl!%ESC%[0m
echo.
echo   %ESC%[90m--- 10-SLOT BAG (Press [1-9] or [0] for Slot 10 to Use / Inspect) ---%ESC%[0m
echo.

for /L %%I in (1,1,9) do (
    if defined bagSlot_%%I (
        echo    %ESC%[92m[%%I]%ESC%[0m %ESC%[97m!bagSlot_%%I!%ESC%[0m  %ESC%[93mx!bagQty_%%I!%ESC%[0m
    ) else (
        echo    %ESC%[90m[%%I] --- EMPTY SLOT ---%ESC%[0m
    )
)
if defined bagSlot_10 (
    echo    %ESC%[92m[0]%ESC%[0m %ESC%[97m!bagSlot_10!%ESC%[0m  %ESC%[93mx!bagQty_10!%ESC%[0m
) else (
    echo    %ESC%[90m[0] --- EMPTY SLOT ---%ESC%[0m
)

echo.
echo %ESC%[93m################################################################################%ESC%[0m
echo   [1-9,0] Use/Inspect Slot   ^|   [W] Switch Weapon   ^|   [B] Back to Map
echo.
choice /C 1234567890WB /N /M "Choose: "

if errorlevel 12 exit /b
if errorlevel 11 goto WEAPON_MENU
if errorlevel 10 (call system\bag.bat USE_SLOT 10 & goto INV_MENU)
if errorlevel 9 (call system\bag.bat USE_SLOT 9 & goto INV_MENU)
if errorlevel 8 (call system\bag.bat USE_SLOT 8 & goto INV_MENU)
if errorlevel 7 (call system\bag.bat USE_SLOT 7 & goto INV_MENU)
if errorlevel 6 (call system\bag.bat USE_SLOT 6 & goto INV_MENU)
if errorlevel 5 (call system\bag.bat USE_SLOT 5 & goto INV_MENU)
if errorlevel 4 (call system\bag.bat USE_SLOT 4 & goto INV_MENU)
if errorlevel 3 (call system\bag.bat USE_SLOT 3 & goto INV_MENU)
if errorlevel 2 (call system\bag.bat USE_SLOT 2 & goto INV_MENU)
if errorlevel 1 (call system\bag.bat USE_SLOT 1 & goto INV_MENU)
goto INV_MENU

:: =====================================================
:: WEAPON SWITCHER
:: =====================================================
:WEAPON_MENU
cls
echo %ESC%[93m################################################################################%ESC%[0m
echo.
echo                           %ESC%[96mEQUIP WEAPON%ESC%[0m
echo.
echo %ESC%[93m################################################################################%ESC%[0m
echo.
echo   Currently Equipped: %ESC%[93m!playerWPN!%ESC%[0m
echo.
echo   [1] Fists         ^(Base DMG: 2^)  - Always available
if "!ownWoodenStaff!"=="1"  echo   [2] WoodenStaff   ^(Base DMG: 4^)  - Owned
if "!ownShortDagger!"=="1"  echo   [3] ShortDagger   ^(Base DMG: 4^)  - Owned
if "!ownShortSword!"=="1"   echo   [4] ShortSword    ^(Base DMG: 4^)  - Owned
if "!ownLongSword!"=="1"    echo   [5] LongSword     ^(Base DMG: 7^)  - Owned
if "!ownGreatSword!"=="1"   echo   [6] GreatSword    ^(Base DMG: 11^) - Owned
if "!ownShadowDagger!"=="1" echo   [7] ShadowDagger  ^(Base DMG: 10^) - Owned
if "!ownRuneBlade!"=="1"    echo   [8] RuneBlade     ^(Base DMG: 15^) - Owned
if "!ownAsciiSlayer!"=="1"  echo   [9] AsciiSlayer   ^(Base DMG: 22^) - Owned
echo.
echo   [B] Back to Pack
echo.
choice /C 123456789B /N /M "Equip [1-9] or [B]: "

if errorlevel 10 goto INV_MENU
if errorlevel 9 if "!ownAsciiSlayer!"=="1"  (set playerWPN=AsciiSlayer & set playerDmg=22 & call system\sfx.bat coin.wav & goto INV_MENU)
if errorlevel 8 if "!ownRuneBlade!"=="1"    (set playerWPN=RuneBlade & set playerDmg=15 & call system\sfx.bat coin.wav & goto INV_MENU)
if errorlevel 7 if "!ownShadowDagger!"=="1" (set playerWPN=ShadowDagger & set playerDmg=10 & call system\sfx.bat coin.wav & goto INV_MENU)
if errorlevel 6 if "!ownGreatSword!"=="1"   (set playerWPN=GreatSword & set playerDmg=11 & call system\sfx.bat coin.wav & goto INV_MENU)
if errorlevel 5 if "!ownLongSword!"=="1"    (set playerWPN=LongSword & set playerDmg=7 & call system\sfx.bat coin.wav & goto INV_MENU)
if errorlevel 4 if "!ownShortSword!"=="1"   (set playerWPN=ShortSword & set playerDmg=4 & call system\sfx.bat coin.wav & goto INV_MENU)
if errorlevel 3 if "!ownShortDagger!"=="1"  (set playerWPN=ShortDagger & set playerDmg=4 & call system\sfx.bat coin.wav & goto INV_MENU)
if errorlevel 2 if "!ownWoodenStaff!"=="1"  (set playerWPN=WoodenStaff & set playerDmg=4 & call system\sfx.bat coin.wav & goto INV_MENU)
if errorlevel 1 (set playerWPN=Fists & set playerDmg=2 & call system\sfx.bat coin.wav & goto INV_MENU)

call system\sfx.bat bump.wav
echo.
echo You do not own that weapon^!
ping localhost -n 2 >nul
goto WEAPON_MENU

:: =====================================================
:: [I] CHARACTER STATS & QUEST PROGRESS
:: =====================================================
:STATS_MENU
cls
set /a totalAtk=playerDmg + bonusDmg
echo %ESC%[93m################################################################################%ESC%[0m
echo.
echo                        %ESC%[96mCHARACTER STATS ^& QUESTS%ESC%[0m
echo.
echo %ESC%[93m################################################################################%ESC%[0m
echo.
echo   Class      : %ESC%[97m!playerClass!%ESC%[0m  !playerSprite!
echo   Level      : %ESC%[95mLVL !playerLvl!%ESC%[0m  ^(XP: !playerXP! / !nextLvlXP!^)
echo   Health     : %ESC%[92m!hp! / !maxhp!%ESC%[0m
echo   Attack     : %ESC%[93m!totalAtk!%ESC%[0m  ^(!playerWPN! !playerDmg! + Bonus !bonusDmg!^)
echo   Crit Rate  : %ESC%[96m!critRate!%%%ESC%[0m
echo   Gold       : %ESC%[93m!gold!%ESC%[0m
echo   Steps      : !steps!
echo.
echo   %ESC%[90m--- QUEST LOG ---%ESC%[0m
if !kingDefeated! EQU 1 (
    echo   [MAIN QUEST] %ESC%[92mCOMPLETED!%ESC%[0m The Dark Usurper has been overthrown^!
) else (
    echo   [MAIN QUEST] Defeat the Dark Usurper in the Dark Mountains.
)
if !hasMountainPass! EQU 1 (
    echo   [MOUNTAIN GATE] %ESC%[92mUNLOCKED%ESC%[0m - Mountain Pass Key acquired.
) else (
    echo   [MOUNTAIN GATE] %ESC%[90mLOCKED%ESC%[0m - Find a way through the Echoing Caverns to the Eastern Reach.
)
echo.
echo %ESC%[93m################################################################################%ESC%[0m
echo   [B] Back to Map
choice /C B /N /M " "
exit /b
