@echo off
if /I "%1"=="INIT" goto INIT_BAG
if /I "%1"=="ADD" goto ADD_ITEM
if /I "%1"=="REMOVE" goto REMOVE_ITEM
if /I "%1"=="COUNT" goto COUNT_ITEM
if /I "%1"=="HAS" goto HAS_ITEM
if /I "%1"=="USE_SLOT" goto USE_SLOT
if /I "%1"=="GAIN_XP" goto GAIN_XP
if /I "%1"=="SYNC" goto SYNC_COUNTERS
exit /b

:: =====================================================
:: INITIALIZE 10-SLOT BAG & LEVELING STATS
:: =====================================================
:INIT_BAG
set playerLvl=1
set playerXP=0
set nextLvlXP=30
for /L %%I in (1,1,10) do (
    set "bagSlot_%%I="
    set bagQty_%%I=0
)
set potions=0
exit /b

:: =====================================================
:: SYNC LEGACY COUNTERS (POTIONS) FROM BAG SLOTS
:: =====================================================
:SYNC_COUNTERS
set potions=0
for /L %%I in (1,1,10) do (
    if /I "!bagSlot_%%I!"=="Health Potion" set /a potions+=bagQty_%%I
)
exit /b

:: =====================================================
:: ADD ITEM TO BAG (STACKS IF PRESENT, ELSE FIRST EMPTY)
:: Usage: call system\bag.bat ADD "Item Name" qty
:: =====================================================
:ADD_ITEM
set "addName=%~2"
set /a addQty=%3
if !addQty! LEQ 0 set addQty=1
set bagResult=0

:: 1. Check existing stack
for /L %%I in (1,1,10) do (
    if !bagResult! EQU 0 (
        if /I "!bagSlot_%%I!"=="!addName!" (
            set /a bagQty_%%I+=addQty
            set bagResult=1
        )
    )
)

:: 2. Otherwise claim first empty slot
if !bagResult! EQU 0 (
    for /L %%I in (1,1,10) do (
        if !bagResult! EQU 0 (
            if not defined bagSlot_%%I (
                set "bagSlot_%%I=!addName!"
                set bagQty_%%I=!addQty!
                set bagResult=1
            )
        )
    )
)

call :SYNC_COUNTERS
exit /b

:: =====================================================
:: REMOVE ITEM FROM BAG
:: Usage: call system\bag.bat REMOVE "Item Name" qty
:: =====================================================
:REMOVE_ITEM
set "remName=%~2"
set /a remLeft=%3
if !remLeft! LEQ 0 set remLeft=1
set bagResult=0

for /L %%I in (1,1,10) do (
    if !remLeft! GTR 0 (
        if /I "!bagSlot_%%I!"=="!remName!" (
            if !bagQty_%%I! GTR !remLeft! (
                set /a bagQty_%%I-=remLeft
                set remLeft=0
                set bagResult=1
            ) else (
                set /a remLeft-=bagQty_%%I
                set "bagSlot_%%I="
                set bagQty_%%I=0
                set bagResult=1
            )
        )
    )
)

call :SYNC_COUNTERS
exit /b

:: =====================================================
:: COUNT / HAS ITEM HELPERS
:: =====================================================
:COUNT_ITEM
set "chkName=%~2"
set itemCount=0
for /L %%I in (1,1,10) do (
    if /I "!bagSlot_%%I!"=="!chkName!" set /a itemCount+=bagQty_%%I
)
exit /b

:HAS_ITEM
set "chkName=%~2"
set hasItem=0
for /L %%I in (1,1,10) do (
    if /I "!bagSlot_%%I!"=="!chkName!" if !bagQty_%%I! GTR 0 set hasItem=1
)
exit /b

:: =====================================================
:: INSPECT SFX HELPER (inspect.wav WITH FALLBACK)
:: =====================================================
:PLAY_INSPECT_SFX
if exist "audio\sfx\inspect.wav" (
    call system\sfx.bat inspect.wav
    exit /b
)
if exist "audio\sfx\inspect.wav.wav" (
    call system\sfx.bat inspect.wav.wav
    exit /b
)
call system\sfx.bat step.wav
exit /b

:: =====================================================
:: USE OR INSPECT ITEM IN SLOT [1..10]
:: =====================================================
:USE_SLOT
set uSlot=%2
set "uName=!bagSlot_%uSlot%!"
set uQty=!bagQty_%uSlot%!
if not defined uName (
    call system\sfx.bat bump.wav
    echo.
    echo %ESC%[90mThat bag slot is empty.%ESC%[0m
    ping localhost -n 2 >nul
    exit /b
)

if /I "!uName!"=="Health Potion" goto USE_HEALTH_POTION
if /I "!uName!"=="Strength Potion" goto USE_STRENGTH_POTION
if /I "!uName!"=="Mana Potion" goto INSPECT_MANA_POTION
if /I "!uName!"=="Ruby Key" goto INSPECT_RUBY_KEY
if /I "!uName!"=="Gold Key" goto INSPECT_GOLD_KEY
if /I "!uName!"=="Silver Key" goto INSPECT_SILVER_KEY
if /I "!uName!"=="Silver Ingot" goto INSPECT_SILVER_INGOT

call :PLAY_INSPECT_SFX
echo.
echo %ESC%[96m[!uName! x!uQty!]%ESC%[0m - A useful item stored in your pack.
ping localhost -n 2 >nul
exit /b

:USE_HEALTH_POTION
if !hp! GEQ !maxhp! (
    call system\sfx.bat bump.wav
    echo.
    echo Your %ESC%[92mHP%ESC%[0m is already full^!
    ping localhost -n 2 >nul
    exit /b
)
set /a hp+=35
if !hp! GTR !maxhp! set hp=!maxhp!
call :REMOVE_ITEM "Health Potion" 1
call system\sfx.bat heal.wav
echo.
echo You drank a %ESC%[92mHealth Potion%ESC%[0m and restored %ESC%[92m35 HP%ESC%[0m^! ^(!hp!/!maxhp!^)
ping localhost -n 2 >nul
exit /b

:USE_STRENGTH_POTION
call :REMOVE_ITEM "Strength Potion" 1
set /a playerLvl+=1
set /a maxhp+=10
set /a hp+=10
if !hp! GTR !maxhp! set hp=!maxhp!
set /a bonusDmg+=1
if !critRate! LSS 75 set /a critRate+=1
call system\sfx.bat heal.wav
echo.
echo %ESC%[93m*** STRENGTH SURGE! LEVEL UP -> LVL !playerLvl! ***%ESC%[0m
echo %ESC%[92mMax HP +10 ^(!maxhp!^)%ESC%[0m  ^|  %ESC%[93mBonus DMG +1 ^(+!bonusDmg!^)%ESC%[0m  ^|  %ESC%[96mCrit +1%% ^(!critRate!%%^)%ESC%[0m
ping localhost -n 3 >nul
exit /b

:INSPECT_MANA_POTION
call :PLAY_INSPECT_SFX
echo.
echo %ESC%[94m[Mana Potion]%ESC%[0m Shimmering blue draught. ^(Arcane casting arrives in a future Mage update!^)
ping localhost -n 3 >nul
exit /b

:INSPECT_RUBY_KEY
call :PLAY_INSPECT_SFX
echo.
echo %ESC%[91m[Ruby Key]%ESC%[0m Won from the Mischievous Mole. Opens one of the 3 Ancient Totem locks.
ping localhost -n 3 >nul
exit /b

:INSPECT_GOLD_KEY
call :PLAY_INSPECT_SFX
echo.
echo %ESC%[93m[Gold Key]%ESC%[0m Taken from the Goblin King. Opens one of the 3 Ancient Totem locks.
ping localhost -n 3 >nul
exit /b

:INSPECT_SILVER_KEY
call :PLAY_INSPECT_SFX
echo.
echo %ESC%[97m[Silver Key]%ESC%[0m Forged by the Dwarven Smithy. Opens one of the 3 Ancient Totem locks.
ping localhost -n 3 >nul
exit /b

:INSPECT_SILVER_INGOT
call :PLAY_INSPECT_SFX
echo.
echo %ESC%[97m[Silver Ingot]%ESC%[0m Pure gleaming silver reclaimed from the caverns. A skilled smith could forge this...
ping localhost -n 3 >nul
exit /b

:: =====================================================
:: GAIN XP & AUTO LEVEL UP
:: Usage: call system\bag.bat GAIN_XP amount
:: =====================================================
:GAIN_XP
set /a gainAmt=%2 + 0
if not defined playerLvl set playerLvl=1
if not defined playerXP set playerXP=0
if not defined nextLvlXP set nextLvlXP=30
set leveledUp=0
set /a playerXP+=gainAmt

:XP_CHECK_LOOP
if !playerXP! LSS !nextLvlXP! exit /b
set /a playerXP-=nextLvlXP
set /a playerLvl+=1
set /a nextLvlXP+=20
set /a maxhp+=10
set hp=!maxhp!
set /a bonusDmg+=1
if !critRate! LSS 75 set /a critRate+=1
set leveledUp=1
goto XP_CHECK_LOOP
