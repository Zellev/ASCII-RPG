@echo off
if /I "%1"=="TITLE_SCREEN" goto TITLE_SCREEN
if /I "%1"=="BUILD_COLOR_MAP" goto BUILD_COLOR_MAP
if /I "%1"=="DRAW_WORLD" goto DRAW_WORLD
if /I "%1"=="HUD" goto HUD
exit /b

:: =====================================================
:: TITLE SCREEN (FULL ANSI STYLING)
:: =====================================================
:TITLE_SCREEN
call system\savemanager.bat GET_LATEST_PREVIEW
set "padLine=  !latestPreview!                                                                        "
set "padLine=!padLine:~0,72!"
cls
echo %ESC%[93m####################################################################################################%ESC%[0m
echo.
echo %ESC%[93m                                               @@@@@@%ESC%[0m
echo %ESC%[93m                                             @@%%=::+@@@%ESC%[0m
echo %ESC%[93m                                             @%%**%%%%*#@@%ESC%[0m
echo %ESC%[93m                                              @@%%**%%@@%ESC%[0m
echo %ESC%[93m                                      @##@     @@%%%%@@%ESC%[0m
echo %ESC%[93m                                    @@+.:%%@@   @@#%%@@%ESC%[0m
echo %ESC%[93m                                    @@%%-*@@   @@@%%@@@@%ESC%[0m
echo %ESC%[93m                               @##@   @@@@@@%%%%%%*--++#%%%%%%@@@     @@@%ESC%[0m
echo %ESC%[96m                             @@-..:@@   @@*+*####=##%%%%%%#*#@@  @@%%:@@%ESC%[0m
echo %ESC%[96m                               @+*@@    @@%%%%@@@--*%%++@@@%%%%@@ @#=..:+@%ESC%[0m
echo %ESC%[96m              @@@@@@@@   @@@@@  @@@@@@@@@ @@@@@:.:=:=@@@@@@@@@@@%%=@ @@@@@@@@@@  @@@@@@@@%ESC%[0m
echo %ESC%[96m            @@#+####+%%@@@+*#+%%@@@@*+###**@@#+#@:.:=:=@#+#@@**+#@@@@@++######+*@@%%+####+*@@%ESC%[0m
echo %ESC%[96m         @@%%***@#::@%%*+**@@@@@@@*%%@@@@@@@@@@@@@%%%%%%=-=@@@@@@@@@@@@#@@@@@@@@@@@*++#@@@@@@#+*#@@%ESC%[0m
echo %ESC%[96m       @%%#*#%%@#:...-@%%%%@@:.....@@=....-%%+..#%%:.-%%%%=-=@@%%@+......=@@*.......+@@@@@:....-%%@%%#+*@%ESC%[0m
echo %ESC%[96m     @@#*%%%%@@%%=.:@..*@@=..+@@#@@...*%%*.%%*..@@:.-@#+=*@%%%%@#..+@#:..*@:..*@#:..-@+..:@@#-:*@@%%+@@@%ESC%[0m
echo %ESC%[96m    @#+@@@@@@+.:@@..=@@+..:%%%%@@@..#@%%@@@*..@@:.-@@@@@@@@@#..+@@-..*@:..*@%%-..-%%...%%@@@@@@@@@%%%%*#@@%ESC%[0m
echo %ESC%[96m   @%%+@@@@@%%=.:%%@@*::%%@@%%--:.:@@::#%%%%%%%%@*::@@::=@%%.....:@#:::..-+%%@@-::....-#@%%:::@%%......@%%%%%%@++%%@%ESC%[0m
echo %ESC%[96m   @@#+%%@%%%%+::=+++=:::%%@%%@@@:::@::#%%%%@%%@*::@@::-@%%******@#::+%%-:-#@@-::+@@@@@@%%:::@@@@::-@@%%##+*@@%ESC%[0m
echo %ESC%[96m    @@@#+@*::=@@@@@=::++:=*-::=@-::**-:#*::@@::-@%%%%%%%%%%%%%%@#::+@%%=::+@-::+@@%%%%%%@@=:::%%%%%%::-@%%%%+%%@@@%ESC%[0m
echo %ESC%[96m     @@*@=...:%%%%%%@*....+%%====%%@%%@*===+%%%%+++**+++*@%%%%%%%%%%@*====+@@+==%%====*@%%%%%%%%%%@%%+....:+*@%%%%+@%ESC%[0m
echo %ESC%[96m     @#%%%%%%%%%%%%%%@%%%%@@@@@@@@%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%@%%%%@%%#%%%%@%%%%%%@%%%%%%%%%%%%%%%%@@@@@@@@%%%%%%%%%%%%%%@@%%%%%%%%%%@@%%#+%%@%ESC%[0m
echo %ESC%[96m      @@**###*%%%%@#*#@+==================+%%#:...-=%%%%=:...:%%@*==================#@*+#@%%%%###**@@%ESC%[0m
echo %ESC%[96m       @@@@@@@  @@*@@ @@%%%%%%%%%%%%%%%%%%%%%%%%%%+*%%#::****--==:-****::%%@**%%%%%%%%%%%%%%%%%%%%%%%%%%%%@ @@*@@  @@@@@%ESC%[0m
echo %ESC%[93m                   @@#@@            @@%%%%***@@@@******@@@@***@%%@@             @%%@@%ESC%[0m
echo %ESC%[93m                    @#@              @@@@@@@  @@@@@@@@@ @@@@@@@              @*@@%ESC%[0m
echo %ESC%[93m                                               @=-*#@%ESC%[0m
echo %ESC%[93m                                               @@+#@@%ESC%[0m
echo %ESC%[93m                                                @@@@%ESC%[0m
echo.
echo %ESC%[93m####################################################################################################%ESC%[0m
echo Legends:
echo.
echo  [%ESC%[97;44m@%ESC%[0m]You [%ESC%[95mŦ%ESC%[0m]Tavern [%ESC%[93mS%ESC%[0m]Shop [%ESC%[96mH%ESC%[0m]House [%ESC%[92m,%ESC%[0m]Bush [%ESC%[31m;%ESC%[0m]Tall Bush [%ESC%[95mC/O/P%ESC%[0m]Portal [%ESC%[91mB%ESC%[0m]Boss [%ESC%[90m#%ESC%[32mT%ESC%[94m~%ESC%[33m^%ESC%[0m]Block%ESC%[K
echo.
echo.
echo %ESC%[93m####################################################################################################%ESC%[0m
echo.
echo             %ESC%[90m+--------------------------------------------------------------------------+%ESC%[0m
echo             %ESC%[90m^|%ESC%[0m  %ESC%[92m[1] New Game%ESC%[0m                                                            %ESC%[90m^|%ESC%[0m
echo             %ESC%[90m^|%ESC%[0m  %ESC%[93m[2] Continue%ESC%[0m  %ESC%[97m!padLine:~0,54!%ESC%[0m  %ESC%[90m^|%ESC%[0m
echo             %ESC%[90m^|%ESC%[0m  %ESC%[96m[3] Load Save%ESC%[0m                                                           %ESC%[90m^|%ESC%[0m
echo             %ESC%[90m^|%ESC%[0m  %ESC%[91m[4] Quit Game%ESC%[0m                                                           %ESC%[90m^|%ESC%[0m
echo             %ESC%[90m+--------------------------------------------------------------------------+%ESC%[0m
echo.
echo             %ESC%[90mControls: [W/A/S/D] Move  [E] Inventory  [I] Stats/Quests  [M] Title  [Q] Quit%ESC%[0m
echo %ESC%[93m####################################################################################################%ESC%[0m
choice /C 1234 /N /M "Select Option [1-4]: "
exit /b !errorlevel!

:: =====================================================
:: DETECT MAP BOUNDS & PRE-BUILD COLORED MAP ROWS
:: =====================================================
:BUILD_COLOR_MAP
set mapStartY=0
if not defined map[0] set mapStartY=1

set mapEndY=!mapStartY!
for /L %%Y in (!mapStartY!,1,60) do (
    if defined map[%%Y] set mapEndY=%%Y
)

for %%I in (!mapStartY!) do set "sampleRow=!map[%%I]!"
set mapMaxX=0
for /L %%X in (0,1,120) do (
    if not "!sampleRow:~%%X,1!"=="" set mapMaxX=%%X
)

for /L %%Y in (!mapStartY!,1,!mapEndY!) do (
    set "raw=!map[%%Y]!"
    set "colored="
    for /L %%X in (0,1,!mapMaxX!) do (
        set "ch=!raw:~%%X,1!"
        if "!ch!"=="#" (
            set "colored=!colored!%ESC%[90m#%ESC%[0m"
        ) else if "!ch!"=="T" (
            set "colored=!colored!%ESC%[32mT%ESC%[0m"
        ) else if "!ch!"=="," (
            set "colored=!colored!%ESC%[92m,%ESC%[0m"
        ) else if "!ch!"=="~" (
            set "colored=!colored!%ESC%[94m~%ESC%[0m"
        ) else if "!ch!"=="≈" (
            set "colored=!colored!%ESC%[94m≈%ESC%[0m"
        ) else if "!ch!"=="^" (
            set "colored=!colored!%ESC%[33m^%ESC%[0m"
        ) else if "!ch!"=="S" (
            set "colored=!colored!%ESC%[93mS%ESC%[0m"
        ) else if "!ch!"=="Ŧ" (
            set "colored=!colored!%ESC%[95mŦ%ESC%[0m"
        ) else if "!ch!"=="H" (
            set "colored=!colored!%ESC%[96mH%ESC%[0m"
        ) else if "!ch!"=="Ȟ" (
            set "colored=!colored!%ESC%[96mȞ%ESC%[0m"
        ) else if "!ch!"=="Ḥ" (
            set "colored=!colored!%ESC%[96mḤ%ESC%[0m"
        ) else if "!ch!"=="Ⱨ" (
            set "colored=!colored!%ESC%[96mⱧ%ESC%[0m"
        ) else if "!ch!"=="Ħ" (
            set "colored=!colored!%ESC%[96mĦ%ESC%[0m"
        ) else if "!ch!"=="C" (
            set "colored=!colored!%ESC%[95mC%ESC%[0m"
        ) else if "!ch!"=="O" (
            set "colored=!colored!%ESC%[95mO%ESC%[0m"
        ) else if "!ch!"=="P" (
            set "colored=!colored!%ESC%[95mP%ESC%[0m"
        ) else if "!ch!"=="B" (
            set "colored=!colored!%ESC%[91mB%ESC%[0m"
        ) else if "!ch!"==";" (
            set "colored=!colored!%ESC%[31m;%ESC%[0m"
        ) else (
            set "colored=!colored!%ESC%[37m!ch!%ESC%[0m"
        )
    )
    set "cmap[%%Y]=!colored!%ESC%[K"
)
exit /b

:: =====================================================
:: DRAW MAP WITH PLAYER SPRITE '@' OVERLAY
:: =====================================================
:DRAW_WORLD
echo %ESC%[93m=== !mapTitle! ===%ESC%[0m%ESC%[K
for /L %%Y in (!mapStartY!,1,!mapEndY!) do (
    if %%Y EQU !playerY! (
        set "raw=!map[%%Y]!"
        set "leftPart="
        for /L %%X in (0,1,!mapMaxX!) do (
            set "ch=!raw:~%%X,1!"
            if %%X EQU !playerX! (
                set "leftPart=!leftPart!%ESC%[97;44m@%ESC%[0m"
            ) else (
                if "!ch!"=="#" (
                    set "leftPart=!leftPart!%ESC%[90m#%ESC%[0m"
                ) else if "!ch!"=="T" (
                    set "leftPart=!leftPart!%ESC%[32mT%ESC%[0m"
                ) else if "!ch!"=="," (
                    set "leftPart=!leftPart!%ESC%[92m,%ESC%[0m"
                ) else if "!ch!"=="~" (
                    set "leftPart=!leftPart!%ESC%[94m~%ESC%[0m"
                ) else if "!ch!"=="≈" (
                    set "leftPart=!leftPart!%ESC%[94m≈%ESC%[0m"
                ) else if "!ch!"=="^" (
                    set "leftPart=!leftPart!%ESC%[33m^%ESC%[0m"
                ) else if "!ch!"=="S" (
                    set "leftPart=!leftPart!%ESC%[93mS%ESC%[0m"
                ) else if "!ch!"=="Ŧ" (
                    set "leftPart=!leftPart!%ESC%[95mŦ%ESC%[0m"
                ) else if "!ch!"=="H" (
                    set "leftPart=!leftPart!%ESC%[96mH%ESC%[0m"
                ) else if "!ch!"=="Ȟ" (
                    set "leftPart=!leftPart!%ESC%[96mȞ%ESC%[0m"
                ) else if "!ch!"=="Ḥ" (
                    set "leftPart=!leftPart!%ESC%[96mḤ%ESC%[0m"
                ) else if "!ch!"=="Ⱨ" (
                    set "leftPart=!leftPart!%ESC%[96mⱧ%ESC%[0m"
                ) else if "!ch!"=="Ħ" (
                    set "leftPart=!leftPart!%ESC%[96mĦ%ESC%[0m"
                ) else if "!ch!"=="C" (
                    set "leftPart=!leftPart!%ESC%[95mC%ESC%[0m"
                ) else if "!ch!"=="O" (
                    set "leftPart=!leftPart!%ESC%[95mO%ESC%[0m"
                ) else if "!ch!"=="P" (
                    set "leftPart=!leftPart!%ESC%[95mP%ESC%[0m"
                ) else if "!ch!"=="B" (
                    set "leftPart=!leftPart!%ESC%[91mB%ESC%[0m"
                ) else if "!ch!"==";" (
                    set "leftPart=!leftPart!%ESC%[31m;%ESC%[0m"
                ) else (
                    set "leftPart=!leftPart!%ESC%[37m!ch!%ESC%[0m"
                )
            )
        )
        echo(!leftPart!%ESC%[K
    ) else (
        echo(!cmap[%%Y]!
    )
)
exit /b

:: =====================================================
:: HEADS-UP DISPLAY (HUD) - SHOWS LVL + POTIONS FROM BAG
:: =====================================================
:HUD
set /a totalAtk=playerDmg + bonusDmg
echo ================================================================================%ESC%[K
echo  !playerSprite! [!playerClass! %ESC%[95mLv.!playerLvl!%ESC%[0m]  %ESC%[92mHP: !hp!/!maxhp!%ESC%[0m  ATK: !totalAtk! ^(!playerWPN!^)  %ESC%[93mGOLD: !gold!%ESC%[0m  %ESC%[92mPOTIONS: !potions!%ESC%[0m  STEPS: !steps!%ESC%[K
echo  [W/A/S/D] Move   [E] Inventory   [I] Stats/Quests   %ESC%[95m[Ŧ] Tavern%ESC%[0m   %ESC%[96m[M] Title%ESC%[0m   [Q] Quit%ESC%[K
echo ================================================================================%ESC%[K
exit /b
