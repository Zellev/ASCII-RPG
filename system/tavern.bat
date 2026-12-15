@echo off
:: Taverns only operate in overworld-style regions (Overworld, Eastern Reach, Jungle, Desert)
set "isOverworldRegion=0"
if /I "!currentMap!"=="overworld" set "isOverworldRegion=1"
if /I "!currentMap!"=="overworld2" set "isOverworldRegion=1"
if /I "!currentMap!"=="jungle" set "isOverworldRegion=1"
if /I "!currentMap!"=="desert" set "isOverworldRegion=1"

if !isOverworldRegion! EQU 0 (
    call system\sfx.bat bump.wav
    echo.
    echo No tavern operates in this harsh region.
    ping localhost -n 2 >nul
    exit /b
)

call system\audio.bat tavern.wav
set /a tavDia=%RANDOM% %% 3

:TAVERN_LOOP
:: Calculate dynamic 1/8 and 1/4 Max HP healing (guaranteed > 3 HP berry and < 35 HP potion)
set /a drinkHeal=maxhp / 8
if !drinkHeal! LSS 4 set drinkHeal=4

set /a foodHeal=maxhp / 4
if !foodHeal! LSS 7 set foodHeal=7
if !foodHeal! GEQ 35 set foodHeal=30

cls
echo %ESC%[95m###############################################################%ESC%[0m
echo.
echo                    %ESC%[93mTHE RUSTY TANKARD TAVERN%ESC%[0m
echo.
echo %ESC%[95m###############################################################%ESC%[0m
echo.

:: Check if player is her type (Warrior or Rogue) vs unamused (Mage or Peasant)
set "isHerType=0"
if /I "!playerClass!"=="Warrior" set "isHerType=1"
if /I "!playerClass!"=="Rogue" set "isHerType=1"

if !isHerType! EQU 1 (
    if !tavDia!==0 (
        echo %ESC%[95mBarkeep Scarlet:%ESC%[0m Well, well... look what the wind blew in.
        echo %ESC%[95mBarkeep Scarlet:%ESC%[0m A strong !playerClass! like you always gets my best pour~
    )
    if !tavDia!==1 (
        echo %ESC%[95mBarkeep Scarlet:%ESC%[0m Mmm, I love a !playerClass! who knows how to handle a blade.
        echo %ESC%[95mBarkeep Scarlet:%ESC%[0m Pull up a stool, handsome. First round's poured with extra love~
    )
    if !tavDia!==2 (
        echo %ESC%[95mBarkeep Scarlet:%ESC%[0m Back in one piece? You're making my heart race, !playerClass!~
        echo %ESC%[95mBarkeep Scarlet:%ESC%[0m Stay the night if you're tired... I'll fluff the pillows myself.
    )
    echo.
    echo               %ESC%[95m.oO( %ESC%[91m♥%ESC%[95m ^)%ESC%[0m
    echo        %ESC%[95m( ˘ ³˘^)%ESC%[91m♥%ESC%[93m ~☆%ESC%[0m
    echo       %ESC%[95m/(  Y  ^)\%ESC%[0m
) else (
    if /I "!playerClass!"=="Mage" (
        if !tavDia!==0 (
            echo %ESC%[95mBarkeep Scarlet:%ESC%[0m *sigh* Another dusty bookworm waving a stick around...
            echo %ESC%[95mBarkeep Scarlet:%ESC%[0m Don't set my counter on fire with your "arcane" nonsense.
        )
        if !tavDia!==1 (
            echo %ESC%[95mBarkeep Scarlet:%ESC%[0m Look, sweetheart, your robe clashes with my decor.
            echo %ESC%[95mBarkeep Scarlet:%ESC%[0m Pay up front if you want a drink. No magic tricks.
        )
        if !tavDia!==2 (
            echo %ESC%[95mBarkeep Scarlet:%ESC%[0m Ugh, a Mage. Do you ever lift anything heavier than a scroll?
            echo %ESC%[95mBarkeep Scarlet:%ESC%[0m Order quick, you're blocking the view of the real fighters.
        )
    ) else (
        if !tavDia!==0 (
            echo %ESC%[95mBarkeep Scarlet:%ESC%[0m Ew... did you just track mud onto my clean floorboards?!
            echo %ESC%[95mBarkeep Scarlet:%ESC%[0m You smell like turnips and desperation. Coins on the table first.
        )
        if !tavDia!==1 (
            echo %ESC%[95mBarkeep Scarlet:%ESC%[0m A starving Peasant? Great. Just what my tavern needed.
            echo %ESC%[95mBarkeep Scarlet:%ESC%[0m No begging, no tabs, and don't touch the silverware.
        )
        if !tavDia!==2 (
            echo %ESC%[95mBarkeep Scarlet:%ESC%[0m *rolls eyes* Oh joy, royalty has arrived... in rags.
            echo %ESC%[95mBarkeep Scarlet:%ESC%[0m If you can't afford a bed, the alley out back is free.
        )
    )
    echo.
    echo               %ESC%[90m.oO( ... ^)%ESC%[0m
    echo        %ESC%[95m( ¬_¬ ^)%ESC%[0m
    echo       %ESC%[95m/(  Y  ^)\%ESC%[0m
)

echo.
echo %ESC%[95m###############################################################%ESC%[0m
echo  %ESC%[92mHP: !hp!/!maxhp!%ESC%[0m   ^|   %ESC%[93mYOUR GOLD: !gold!%ESC%[0m   ^|   %ESC%[92mPOTIONS: !potions!%ESC%[0m
echo ===============================================================
echo  [1] Order a Drink      -  %ESC%[93m4 Gold%ESC%[0m  (%ESC%[92mRestores +!drinkHeal! HP%ESC%[0m)
echo  [2] Order a Hot Meal   -  %ESC%[93m7 Gold%ESC%[0m  (%ESC%[92mRestores +!foodHeal! HP%ESC%[0m)
echo  [3] Sleep at the Inn   - %ESC%[93m20 Gold%ESC%[0m  (%ESC%[92mFull HP%ESC%[0m + %ESC%[96mAutosave%ESC%[0m)
echo  [4] %ESC%[96mRecord Journey (Save Game)%ESC%[0m
echo  [5] Leave Tavern
echo ===============================================================

choice /C 12345 /N /M "Choose: "

if errorlevel 5 (
    call system\audio.bat !currentMap!.wav
    exit /b
)
if errorlevel 4 (
    call system\savemanager.bat SAVE_MENU
    goto TAVERN_LOOP
)
if errorlevel 3 (
    call :INN_SLEEP
    goto TAVERN_LOOP
)
if errorlevel 2 (
    call :ORDER_FOOD
    goto TAVERN_LOOP
)
if errorlevel 1 (
    call :ORDER_DRINK
    goto TAVERN_LOOP
)
goto TAVERN_LOOP

:ORDER_DRINK
if !gold! LSS 4 (
    call system\sfx.bat bump.wav
    echo.
    echo %ESC%[95mBarkeep Scarlet:%ESC%[0m "No %ESC%[93mgold%ESC%[0m, no ale. Simple as that."
    ping localhost -n 2 >nul
    exit /b
)
if !hp! GEQ !maxhp! (
    call system\sfx.bat bump.wav
    echo.
    echo You're already at full %ESC%[92mHP%ESC%[0m!
    ping localhost -n 2 >nul
    exit /b
)
set /a gold-=4
set /a hp+=drinkHeal
if !hp! GTR !maxhp! set hp=!maxhp!
call system\sfx.bat heal.wav
echo.
echo You down a frothy mug of tavern ale and restore %ESC%[92m+!drinkHeal! HP%ESC%[0m!
ping localhost -n 2 >nul
exit /b

:ORDER_FOOD
if !gold! LSS 7 (
    call system\sfx.bat bump.wav
    echo.
    echo %ESC%[95mBarkeep Scarlet:%ESC%[0m "Kitchen doesn't cook for free. Come back with %ESC%[93m7 gold%ESC%[0m."
    ping localhost -n 2 >nul
    exit /b
)
if !hp! GEQ !maxhp! (
    call system\sfx.bat bump.wav
    echo.
    echo You're already stuffed and at full %ESC%[92mHP%ESC%[0m!
    ping localhost -n 2 >nul
    exit /b
)
set /a gold-=7
set /a hp+=foodHeal
if !hp! GTR !maxhp! set hp=!maxhp!
call system\sfx.bat heal.wav
echo.
echo You devour a steaming bowl of roast stew and restore %ESC%[92m+!foodHeal! HP%ESC%[0m!
ping localhost -n 2 >nul
exit /b

:INN_SLEEP
if !gold! LSS 20 (
    call system\sfx.bat bump.wav
    echo.
    echo %ESC%[95mBarkeep Scarlet:%ESC%[0m "A warm bed upstairs costs %ESC%[93m20 gold%ESC%[0m. No exceptions."
    ping localhost -n 2 >nul
    exit /b
)
set /a gold-=20
set hp=!maxhp!
call system\sfx.bat heal.wav
cls
echo.
echo %ESC%[93mYou rent a room upstairs and sleep peacefully until morning...%ESC%[0m
echo %ESC%[92mHP fully restored (!hp!/!maxhp!)!%ESC%[0m
ping localhost -n 2 >nul
call system\savemanager.bat AUTOSAVE
exit /b
