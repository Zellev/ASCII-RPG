@echo off
call system\audio.bat shop.wav
:SHOP_LOOP
cls
echo %ESC%[93m################################################################################%ESC%[0m
echo.
echo                             %ESC%[93mVILLAGE MERCHANT%ESC%[0m
echo.
echo %ESC%[93m################################################################################%ESC%[0m
echo.
echo   Your Gold: %ESC%[93m!gold!%ESC%[0m   ^|   Potions in Bag: %ESC%[92m!potions!%ESC%[0m
echo.
echo   --- CONSUMABLES (Stored in Slotted Bag) ---
echo   [1] Health Potion    - %ESC%[93m15 Gold%ESC%[0m  ^(Restores +35 HP^)
echo   [2] Strength Potion  - %ESC%[93m65 Gold%ESC%[0m  ^(Permanent +1 LVL: +10 Max HP, +1 DMG, +1%% Crit^)
echo.
echo   --- WEAPONS ---
echo   [3] LongSword        - %ESC%[93m55 Gold%ESC%[0m  ^(Base DMG: 7^)
echo   [4] GreatSword       - %ESC%[93m120 Gold%ESC%[0m ^(Base DMG: 11^)
echo   [5] ShadowDagger     - %ESC%[93m110 Gold%ESC%[0m ^(Base DMG: 10^)
echo.
echo   [X] Leave Shop
echo.
echo %ESC%[93m################################################################################%ESC%[0m
choice /C 12345X /N /M "Buy [1-5] or [X]: "

if errorlevel 6 (
    call system\audio.bat !currentMap!.wav
    exit /b
)
if errorlevel 5 goto BUY_SHADOW
if errorlevel 4 goto BUY_GREAT
if errorlevel 3 goto BUY_LONG
if errorlevel 2 goto BUY_STR_POTION
if errorlevel 1 goto BUY_HP_POTION
goto SHOP_LOOP

:BUY_HP_POTION
if !gold! LSS 15 goto NO_GOLD
call system\bag.bat ADD "Health Potion" 1
if !bagResult! EQU 0 goto BAG_FULL
set /a gold-=15
call system\sfx.bat coin.wav
echo.
echo Purchased %ESC%[92mHealth Potion%ESC%[0m^!
ping localhost -n 2 >nul
goto SHOP_LOOP

:BUY_STR_POTION
if !gold! LSS 65 goto NO_GOLD
call system\bag.bat ADD "Strength Potion" 1
if !bagResult! EQU 0 goto BAG_FULL
set /a gold-=65
call system\sfx.bat coin.wav
echo.
echo Purchased %ESC%[93mStrength Potion%ESC%[0m^! Open %ESC%[96m[E] Inventory%ESC%[0m to drink it.
ping localhost -n 2 >nul
goto SHOP_LOOP

:BUY_LONG
if "!ownLongSword!"=="1" goto ALREADY_OWNED
if !gold! LSS 55 goto NO_GOLD
set /a gold-=55
set ownLongSword=1
set playerWPN=LongSword
set playerDmg=7
call system\sfx.bat coin.wav
echo.
echo Bought and equipped %ESC%[93mLongSword%ESC%[0m^!
ping localhost -n 2 >nul
goto SHOP_LOOP

:BUY_GREAT
if "!ownGreatSword!"=="1" goto ALREADY_OWNED
if !gold! LSS 120 goto NO_GOLD
set /a gold-=120
set ownGreatSword=1
set playerWPN=GreatSword
set playerDmg=11
call system\sfx.bat coin.wav
echo.
echo Bought and equipped %ESC%[93mGreatSword%ESC%[0m^!
ping localhost -n 2 >nul
goto SHOP_LOOP

:BUY_SHADOW
if "!ownShadowDagger!"=="1" goto ALREADY_OWNED
if !gold! LSS 110 goto NO_GOLD
set /a gold-=110
set ownShadowDagger=1
set playerWPN=ShadowDagger
set playerDmg=10
call system\sfx.bat coin.wav
echo.
echo Bought and equipped %ESC%[93mShadowDagger%ESC%[0m^!
ping localhost -n 2 >nul
goto SHOP_LOOP

:NO_GOLD
call system\sfx.bat bump.wav
echo.
echo %ESC%[91mNot enough Gold!%ESC%[0m
ping localhost -n 2 >nul
goto SHOP_LOOP

:BAG_FULL
call system\sfx.bat bump.wav
echo.
echo %ESC%[91mYour 10-slot bag is full!%ESC%[0m
ping localhost -n 2 >nul
goto SHOP_LOOP

:ALREADY_OWNED
call system\sfx.bat bump.wav
echo.
echo %ESC%[90mYou already own that weapon!%ESC%[0m
ping localhost -n 2 >nul
goto SHOP_LOOP
