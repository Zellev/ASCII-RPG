@echo off
if /I "%1"=="ENCOUNTER" goto SETUP_ENCOUNTER
if /I "%1"=="BOSS" goto SETUP_BOSS
exit /b

:: =====================================================
:: ENEMY HELPER SETTERS (READS STATS FROM data\enemies.bat)
:: Usage: call :SET_E1 <key> "<Name>" "<Sprite>" <HP> <ATK> <GoldMin> <GoldMax> <XP>
:: =====================================================
:SET_E1
set "e1Key=%~1"
set "e1Name=%~2"
set "e1Sprite=%~3"
set /a e1HP=%4 + 0
set /a e1MaxHP=%4 + 0
set /a e1Atk=%5 + 0
set /a goldSpan=(%7 + 0) - (%6 + 0) + 1
if !goldSpan! LSS 1 set goldSpan=1
set /a e1Gold=(%6 + 0) + (%RANDOM% %% !goldSpan!)
set /a e1XP=%8 + 0
exit /b

:SET_E2
set "e2Key=%~1"
set "e2Name=%~2"
set "e2Sprite=%~3"
set /a e2HP=%4 + 0
set /a e2MaxHP=%4 + 0
set /a e2Atk=%5 + 0
set /a goldSpan=(%7 + 0) - (%6 + 0) + 1
if !goldSpan! LSS 1 set goldSpan=1
set /a e2Gold=(%6 + 0) + (%RANDOM% %% !goldSpan!)
set /a e2XP=%8 + 0
exit /b

:: =====================================================
:: ENEMY 3-PART SFX HELPER (enemies\<key>_intro / _atk / _die)
:: =====================================================
:PLAY_ENEMY_SFX
set "sfxKey=%~1"
set "sfxAction=%~2"
if not defined sfxKey goto FALLBACK_SFX
set "relSfx=enemies\!sfxKey!_!sfxAction!.wav"
if exist "audio\sfx\!relSfx!" (
    call system\sfx.bat !relSfx!
    exit /b
)
if exist "audio\sfx\!relSfx!.wav" (
    call system\sfx.bat !relSfx!.wav
    exit /b
)

:FALLBACK_SFX
if /I "%~2"=="atk" call system\sfx.bat hurt.wav
if /I "%~2"=="die" call system\sfx.bat hit.wav
exit /b

:: =====================================================
:: ENCOUNTER SETUP (1 OR 2 ENEMIES BY ZONE)
:: =====================================================
:SETUP_ENCOUNTER
call data\enemies.bat
call system\audio.bat battle.wav
set isBoss=0
set skillCD=0
set "log1="
set "log2="
set "log3="
set "e2Key=" & set "e2Name=" & set "e2Sprite=" & set e2HP=0 & set e2MaxHP=0 & set e2Atk=0 & set e2Gold=0 & set e2XP=0

set /a numEnemies=(%RANDOM% %% 2) + 1

if /I "!currentMap!"=="overworld" goto SPAWN_OVERWORLD
if /I "!currentMap!"=="cave" goto SPAWN_CAVE
goto SPAWN_HIGHLAND

:SPAWN_OVERWORLD
set /a roll=%RANDOM% %% 4
if !roll!==0 call :SET_E1 "slime" "!slimeName!" "!slimeSprite!" !slimeHP! !slimeATK! !slimeGoldMin! !slimeGoldMax! !slimeXP!
if !roll!==1 call :SET_E1 "goblin" "!goblinName!" "!goblinSprite!" !goblinHP! !goblinATK! !goblinGoldMin! !goblinGoldMax! !goblinXP!
if !roll!==2 call :SET_E1 "wolf" "!wolfName!" "!wolfSprite!" !wolfHP! !wolfATK! !wolfGoldMin! !wolfGoldMax! !wolfXP!
if !roll!==3 call :SET_E1 "boar" "!boarName!" "!boarSprite!" !boarHP! !boarATK! !boarGoldMin! !boarGoldMax! !boarXP!

if !numEnemies! LSS 2 goto START_BATTLE
set /a roll2=%RANDOM% %% 4
if !roll2!==0 call :SET_E2 "slime" "!slimeName!" "!slimeSprite!" !slimeHP! !slimeATK! !slimeGoldMin! !slimeGoldMax! !slimeXP!
if !roll2!==1 call :SET_E2 "goblin" "!goblinName!" "!goblinSprite!" !goblinHP! !goblinATK! !goblinGoldMin! !goblinGoldMax! !goblinXP!
if !roll2!==2 call :SET_E2 "wolf" "!wolfName!" "!wolfSprite!" !wolfHP! !wolfATK! !wolfGoldMin! !wolfGoldMax! !wolfXP!
if !roll2!==3 call :SET_E2 "boar" "!boarName!" "!boarSprite!" !boarHP! !boarATK! !boarGoldMin! !boarGoldMax! !boarXP!
goto START_BATTLE

:SPAWN_CAVE
set /a roll=%RANDOM% %% 4
if !roll!==0 call :SET_E1 "bat" "!batName!" "!batSprite!" !batHP! !batATK! !batGoldMin! !batGoldMax! !batXP!
if !roll!==1 call :SET_E1 "crawler" "!crawlerName!" "!crawlerSprite!" !crawlerHP! !crawlerATK! !crawlerGoldMin! !crawlerGoldMax! !crawlerXP!
if !roll!==2 call :SET_E1 "spider" "!spiderName!" "!spiderSprite!" !spiderHP! !spiderATK! !spiderGoldMin! !spiderGoldMax! !spiderXP!
if !roll!==3 call :SET_E1 "fungus" "!fungusName!" "!fungusSprite!" !fungusHP! !fungusATK! !fungusGoldMin! !fungusGoldMax! !fungusXP!

if !numEnemies! LSS 2 goto START_BATTLE
set /a roll2=%RANDOM% %% 4
if !roll2!==0 call :SET_E2 "bat" "!batName!" "!batSprite!" !batHP! !batATK! !batGoldMin! !batGoldMax! !batXP!
if !roll2!==1 call :SET_E2 "crawler" "!crawlerName!" "!crawlerSprite!" !crawlerHP! !crawlerATK! !crawlerGoldMin! !crawlerGoldMax! !crawlerXP!
if !roll2!==2 call :SET_E2 "spider" "!spiderName!" "!spiderSprite!" !spiderHP! !spiderATK! !spiderGoldMin! !spiderGoldMax! !spiderXP!
if !roll2!==3 call :SET_E2 "fungus" "!fungusName!" "!fungusSprite!" !fungusHP! !fungusATK! !fungusGoldMin! !fungusGoldMax! !fungusXP!
goto START_BATTLE

:SPAWN_HIGHLAND
set /a roll=%RANDOM% %% 3
if !roll!==0 call :SET_E1 "golem" "!golemName!" "!golemSprite!" !golemHP! !golemATK! !golemGoldMin! !golemGoldMax! !golemXP!
if !roll!==1 call :SET_E1 "wraith" "!wraithName!" "!wraithSprite!" !wraithHP! !wraithATK! !wraithGoldMin! !wraithGoldMax! !wraithXP!
if !roll!==2 call :SET_E1 "marauder" "!marauderName!" "!marauderSprite!" !marauderHP! !marauderATK! !marauderGoldMin! !marauderGoldMax! !marauderXP!

if !numEnemies! LSS 2 goto START_BATTLE
set /a roll2=%RANDOM% %% 3
if !roll2!==0 call :SET_E2 "golem" "!golemName!" "!golemSprite!" !golemHP! !golemATK! !golemGoldMin! !golemGoldMax! !golemXP!
if !roll2!==1 call :SET_E2 "wraith" "!wraithName!" "!wraithSprite!" !wraithHP! !wraithATK! !wraithGoldMin! !wraithGoldMax! !wraithXP!
if !roll2!==2 call :SET_E2 "marauder" "!marauderName!" "!marauderSprite!" !marauderHP! !marauderATK! !marauderGoldMin! !marauderGoldMax! !marauderXP!
goto START_BATTLE

:START_BATTLE
call :PLAY_ENEMY_SFX "!e1Key!" "intro"
set "log1=A wild !e1Name! appears."
if !numEnemies! EQU 2 set "log2=!e2Name! joins the fray."
cls
goto BATTLE_LOOP

:: =====================================================
:: BOSS SETUP
:: =====================================================
:SETUP_BOSS
call data\enemies.bat
call system\audio.bat battle.wav
set isBoss=1
set skillCD=0
set numEnemies=1
call :SET_E1 "boss" "!bossName!" "!bossSprite!" !bossHP! !bossATK! !bossGoldMin! !bossGoldMax! !bossXP!
set "e2Key=" & set "e2Name=" & set "e2Sprite=" & set e2HP=0 & set e2MaxHP=0 & set e2Atk=0 & e2Gold=0 & set e2XP=0
call :PLAY_ENEMY_SFX "boss" "intro"
set "log1=%ESC%[91m!bossName! blocks the throne.%ESC%[0m"
set "log2="
set "log3="
cls
goto BATTLE_LOOP

:: =====================================================
:: SEAMLESS IN-PLACE BATTLE PLATE RENDERER (NO CLS FLICKER)
:: =====================================================
:DRAW_PLATE
echo(%ESC%[H%ESC%[?25l
echo %ESC%[93m###############################################################%ESC%[0m%ESC%[K
echo %ESC%[K
echo                    %ESC%[91mBATTLE SCENE%ESC%[0m%ESC%[K
echo %ESC%[K
echo %ESC%[93m###############################################################%ESC%[0m%ESC%[K
echo %ESC%[K

set "s1=%ESC%[90m!e1Name! [SLAIN]%ESC%[0m"
if !e1HP! GTR 0 set "s1=%ESC%[91m!e1Name!%ESC%[0m HP: %ESC%[92m!e1HP!%ESC%[0m"

if !numEnemies! EQU 2 goto DRAW_TWO_STATUS
echo                  !s1!%ESC%[K
goto AFTER_STATUS

:DRAW_TWO_STATUS
set "s2=%ESC%[90m!e2Name! [SLAIN]%ESC%[0m"
if !e2HP! GTR 0 set "s2=%ESC%[91m!e2Name!%ESC%[0m HP: %ESC%[92m!e2HP!%ESC%[0m"
echo  !s1!       ^|      !s2!%ESC%[K

:AFTER_STATUS
echo ---------------------------------------------------------------%ESC%[K
echo %ESC%[K

set "sp1=%ESC%[90m( x⌒x )%ESC%[0m"
if !e1HP! GTR 0 set "sp1=%ESC%[91m!e1Sprite!%ESC%[0m"

if !numEnemies! EQU 2 goto DRAW_TWO_SPRITES
echo                    !sp1!%ESC%[K
goto AFTER_SPRITES

:DRAW_TWO_SPRITES
set "sp2=%ESC%[90m( x⌒x )%ESC%[0m"
if !e2HP! GTR 0 set "sp2=%ESC%[91m!e2Sprite!%ESC%[0m"
echo      !sp1!                 !sp2!%ESC%[K

:AFTER_SPRITES
echo %ESC%[K
echo                 %ESC%[96m!playerSprite!%ESC%[0m  %ESC%[95m[Lv.!playerLvl!]%ESC%[0m%ESC%[K
echo %ESC%[K
echo ---------------------------------------------------------------%ESC%[K

echo %ESC%[92mHP: !hp!/!maxhp!%ESC%[0m   ^|   %ESC%[92mPOTIONS: !potions!%ESC%[0m   ^|   %ESC%[93mGOLD: !gold!%ESC%[0m%ESC%[K
echo ===============================================================%ESC%[K

echo [1] Attack%ESC%[K
if !skillCD! EQU 0 echo [2] Class Skill %ESC%[92m(READY)%ESC%[0m%ESC%[K
if !skillCD! GTR 0 echo [2] Class Skill %ESC%[90m(CD: !skillCD! turns)%ESC%[0m%ESC%[K
echo [3] Heal %ESC%[92m(+35 HP)%ESC%[0m%ESC%[K
echo [4] Run%ESC%[K
echo %ESC%[K
exit /b

:: =====================================================
:: PUSH MESSAGE TO BOTTOM LOG & REDRAW ONLY LOG AREA
:: =====================================================
:PUSH_LOG
set "log1=!log2!"
set "log2=!log3!"
set "log3=!msg!"
call :DRAW_LOG_AREA
exit /b

:DRAW_LOG_AREA
echo(%ESC%[22;1H%ESC%[J
if defined log1 echo !log1!
if defined log2 echo !log2!
if defined log3 echo !log3!
exit /b

:: =====================================================
:: MAIN BATTLE LOOP
:: =====================================================
:BATTLE_LOOP
if !hp! LEQ 0 goto BATTLE_DEFEAT
if !e1HP! LEQ 0 if !e2HP! LEQ 0 goto BATTLE_VICTORY

call :DRAW_PLATE
call :DRAW_LOG_AREA
echo.
choice /C 1234 /N /M "Choose: "

if errorlevel 4 goto TRY_RUN
if errorlevel 3 goto USE_POTION
if errorlevel 2 goto USE_SKILL
if errorlevel 1 goto PLAYER_ATTACK
goto BATTLE_LOOP

:: =====================================================
:: TARGET SELECTION (WHEN 2 ENEMIES ARE ALIVE)
:: =====================================================
:PICK_TARGET
set targetEnemy=1
if !numEnemies! EQU 1 exit /b
if !e1HP! LEQ 0 (
    set targetEnemy=2
    exit /b
)
if !e2HP! LEQ 0 (
    set targetEnemy=1
    exit /b
)

echo(%ESC%[22;1H%ESC%[J
echo Attack which target?
echo  [1] %ESC%[91m!e1Name!%ESC%[0m - HP: %ESC%[92m!e1HP!%ESC%[0m
echo  [2] %ESC%[91m!e2Name!%ESC%[0m - HP: %ESC%[92m!e2HP!%ESC%[0m
choice /C 12 /N /M "Target [1-2]: "
if errorlevel 2 (
    set targetEnemy=2
    exit /b
)
set targetEnemy=1
exit /b

:: =====================================================
:: [1] BASIC ATTACK
:: =====================================================
:PLAYER_ATTACK
call :PICK_TARGET
set /a missRoll=%RANDOM% %% 100
if !missRoll! LSS 20 (
    call system\sfx.bat escape_fail.wav
    if !targetEnemy! EQU 2 (
        set "msg=%ESC%[90mYou swung at !e2Name!, but missed.%ESC%[0m"
    ) else (
        set "msg=%ESC%[90mYou swung at !e1Name!, but missed.%ESC%[0m"
    )
    call :PUSH_LOG
    goto AFTER_PLAYER_ATTACK
)

set /a dmg=playerDmg + bonusDmg + (%RANDOM% %% 3)
set /a critRoll=%RANDOM% %% 100
set isCrit=0
if !critRoll! LSS !critRate! set /a dmg*=2
if !critRoll! LSS !critRate! set isCrit=1

call system\sfx.bat hit.wav
if !targetEnemy! EQU 2 goto ATK_E2

set /a e1HP-=dmg
if !e1HP! LEQ 0 (
    set e1HP=0
    call :PLAY_ENEMY_SFX "!e1Key!" "die"
)
if !isCrit! EQU 1 set "msg=%ESC%[93mCRITICAL HIT%ESC%[0m You strike %ESC%[91m!e1Name!%ESC%[0m for %ESC%[93m!dmg! damage%ESC%[0m."
if !isCrit! EQU 0 set "msg=You attack %ESC%[91m!e1Name!%ESC%[0m for %ESC%[97m!dmg! damage%ESC%[0m."
call :PUSH_LOG
goto AFTER_PLAYER_ATTACK

:ATK_E2
set /a e2HP-=dmg
if !e2HP! LEQ 0 (
    set e2HP=0
    call :PLAY_ENEMY_SFX "!e2Key!" "die"
)
if !isCrit! EQU 1 set "msg=%ESC%[93mCRITICAL HIT%ESC%[0m You strike %ESC%[91m!e2Name!%ESC%[0m for %ESC%[93m!dmg! damage%ESC%[0m."
if !isCrit! EQU 0 set "msg=You attack %ESC%[91m!e2Name!%ESC%[0m for %ESC%[97m!dmg! damage%ESC%[0m."
call :PUSH_LOG

:AFTER_PLAYER_ATTACK
call :DRAW_PLATE
call :DRAW_LOG_AREA
ping localhost -n 2 >nul
goto ENEMY_TURN

:: =====================================================
:: [2] CLASS SKILL
:: =====================================================
:USE_SKILL
if !skillCD! LEQ 0 goto DO_SKILL
call system\sfx.bat bump.wav
set "msg=%ESC%[90mClass Skill is still on cooldown (!skillCD! turns left).%ESC%[0m"
call :PUSH_LOG
ping localhost -n 2 >nul
goto BATTLE_LOOP

:DO_SKILL
set skillCD=3
call system\sfx.bat hit.wav

if /I "!playerClass!"=="Warrior" goto SKILL_WARRIOR
if /I "!playerClass!"=="Rogue" goto SKILL_ROGUE
if /I "!playerClass!"=="Mage" goto SKILL_MAGE
goto SKILL_PEASANT

:SKILL_WARRIOR
call :PICK_TARGET
set /a dmg=(playerDmg + bonusDmg) * 2
if !targetEnemy! EQU 2 goto WARRIOR_E2
set /a e1HP-=dmg
if !e1HP! LEQ 0 (
    set e1HP=0
    call :PLAY_ENEMY_SFX "!e1Key!" "die"
)
set "msg=%ESC%[93mHEAVY CLEAVE%ESC%[0m You smash %ESC%[91m!e1Name!%ESC%[0m for %ESC%[93m!dmg! damage%ESC%[0m."
call :PUSH_LOG
goto AFTER_SKILL

:WARRIOR_E2
set /a e2HP-=dmg
if !e2HP! LEQ 0 (
    set e2HP=0
    call :PLAY_ENEMY_SFX "!e2Key!" "die"
)
set "msg=%ESC%[93mHEAVY CLEAVE%ESC%[0m You smash %ESC%[91m!e2Name!%ESC%[0m for %ESC%[93m!dmg! damage%ESC%[0m."
call :PUSH_LOG
goto AFTER_SKILL

:SKILL_ROGUE
call :PICK_TARGET
set /a dmg=(playerDmg + bonusDmg) * 2 + 3
if !targetEnemy! EQU 2 goto ROGUE_E2
set /a e1HP-=dmg
if !e1HP! LEQ 0 (
    set e1HP=0
    call :PLAY_ENEMY_SFX "!e1Key!" "die"
)
set "msg=%ESC%[95mBACKSTAB%ESC%[0m You pierce %ESC%[91m!e1Name!%ESC%[0m for %ESC%[93m!dmg! damage%ESC%[0m."
call :PUSH_LOG
goto AFTER_SKILL

:ROGUE_E2
set /a e2HP-=dmg
if !e2HP! LEQ 0 (
    set e2HP=0
    call :PLAY_ENEMY_SFX "!e2Key!" "die"
)
set "msg=%ESC%[95mBACKSTAB%ESC%[0m You pierce %ESC%[91m!e2Name!%ESC%[0m for %ESC%[93m!dmg! damage%ESC%[0m."
call :PUSH_LOG
goto AFTER_SKILL

:SKILL_MAGE
set /a dmg=playerDmg + bonusDmg + 6
if !e1HP! GTR 0 (
    set /a e1HP-=dmg
    if !e1HP! LEQ 0 (
        set e1HP=0
        call :PLAY_ENEMY_SFX "!e1Key!" "die"
    )
)
if !numEnemies! EQU 2 if !e2HP! GTR 0 (
    set /a e2HP-=dmg
    if !e2HP! LEQ 0 (
        set e2HP=0
        call :PLAY_ENEMY_SFX "!e2Key!" "die"
    )
)
set "msg=%ESC%[96mARCANE NOVA%ESC%[0m Blazing magic hits all enemies for %ESC%[93m!dmg! damage%ESC%[0m."
call :PUSH_LOG
goto AFTER_SKILL

:SKILL_PEASANT
call :PICK_TARGET
set /a dmg=playerDmg + (%RANDOM% %% 4) + 1
if !targetEnemy! EQU 2 goto PEASANT_E2
set /a e1HP-=dmg
if !e1HP! LEQ 0 (
    set e1HP=0
    call :PLAY_ENEMY_SFX "!e1Key!" "die"
)
set "msg=%ESC%[33mDESPERATE SCRAP%ESC%[0m You flail wildly at %ESC%[91m!e1Name!%ESC%[0m for %ESC%[97m!dmg! damage%ESC%[0m."
call :PUSH_LOG
goto AFTER_SKILL

:PEASANT_E2
set /a e2HP-=dmg
if !e2HP! LEQ 0 (
    set e2HP=0
    call :PLAY_ENEMY_SFX "!e2Key!" "die"
)
set "msg=%ESC%[33mDESPERATE SCRAP%ESC%[0m You flail wildly at %ESC%[91m!e2Name!%ESC%[0m for %ESC%[97m!dmg! damage%ESC%[0m."
call :PUSH_LOG

:AFTER_SKILL
call :DRAW_PLATE
call :DRAW_LOG_AREA
ping localhost -n 2 >nul
goto ENEMY_TURN

:: =====================================================
:: [3] USE HEALTH POTION FROM SLOTTED BAG
:: =====================================================
:USE_POTION
if !potions! GTR 0 goto CHECK_FULL_HP
call system\sfx.bat bump.wav
set "msg=%ESC%[91mYou have no Health Potions in your bag%ESC%[0m"
call :PUSH_LOG
ping localhost -n 2 >nul
goto BATTLE_LOOP

:CHECK_FULL_HP
if !hp! LSS !maxhp! goto DRINK_POTION
call system\sfx.bat bump.wav
set "msg=Your %ESC%[92mHP%ESC%[0m is already full."
call :PUSH_LOG
ping localhost -n 2 >nul
goto BATTLE_LOOP

:DRINK_POTION
call system\bag.bat REMOVE "Health Potion" 1
set /a hp+=35
if !hp! GTR !maxhp! set hp=!maxhp!
call system\sfx.bat heal.wav
set "msg=You used a %ESC%[92mHealth Potion%ESC%[0m and restored %ESC%[92m35 HP%ESC%[0m."
call :PUSH_LOG

call :DRAW_PLATE
call :DRAW_LOG_AREA
ping localhost -n 2 >nul
goto ENEMY_TURN

:: =====================================================
:: [4] RUN
:: =====================================================
:TRY_RUN
if !isBoss! EQU 0 goto ROLL_RUN
call system\sfx.bat bump.wav
set "msg=%ESC%[91mYou cannot flee from a boss battle%ESC%[0m"
call :PUSH_LOG
ping localhost -n 2 >nul
goto BATTLE_LOOP

:ROLL_RUN
set /a runRoll=%RANDOM% %% 100
if !runRoll! GEQ 55 goto RUN_FAILED
call system\sfx.bat step.wav
set "msg=%ESC%[96mYou escaped safely from battle%ESC%[0m"
call :PUSH_LOG
ping localhost -n 2 >nul
call system\audio.bat !currentMap!.wav
exit /b

:RUN_FAILED
call system\sfx.bat escape_fail.wav
set "msg=%ESC%[91mCouldn't get away%ESC%[0m"
call :PUSH_LOG
ping localhost -n 2 >nul
goto ENEMY_TURN

:: =====================================================
:: ENEMY TURN (PLAYS enemies\<key>_atk.wav)
:: =====================================================
:ENEMY_TURN
if !skillCD! GTR 0 set /a skillCD-=1
if !e1HP! LEQ 0 if !e2HP! LEQ 0 goto BATTLE_VICTORY

if !e1HP! LEQ 0 goto CHECK_E2_TURN
set /a eMissRoll=%RANDOM% %% 100
if !eMissRoll! LSS 20 (
    call system\sfx.bat step.wav
    set "msg=%ESC%[96m!e1Name!%ESC%[0m lunges at you, but misses."
    call :PUSH_LOG
    call :DRAW_PLATE
    call :DRAW_LOG_AREA
    ping localhost -n 2 >nul
    goto CHECK_E2_TURN
)
set /a eDmg=e1Atk + (%RANDOM% %% 3) - 1
if !eDmg! LSS 1 set eDmg=1
set /a hp-=eDmg
if !hp! LSS 0 set hp=0
call :PLAY_ENEMY_SFX "!e1Key!" "atk"
set "msg=%ESC%[91m!e1Name!%ESC%[0m attacks for %ESC%[91m!eDmg! damage%ESC%[0m."
call :PUSH_LOG
call :DRAW_PLATE
call :DRAW_LOG_AREA
ping localhost -n 2 >nul

if !hp! LEQ 0 goto BATTLE_DEFEAT

:CHECK_E2_TURN
if !numEnemies! LSS 2 goto BATTLE_LOOP
if !e2HP! LEQ 0 goto BATTLE_LOOP
set /a eMissRoll2=%RANDOM% %% 100
if !eMissRoll2! LSS 20 (
    call system\sfx.bat step.wav
    set "msg=%ESC%[96m!e2Name!%ESC%[0m lunges at you, but misses."
    call :PUSH_LOG
    call :DRAW_PLATE
    call :DRAW_LOG_AREA
    ping localhost -n 2 >nul
    goto BATTLE_LOOP
)
set /a eDmg2=e2Atk + (%RANDOM% %% 3) - 1
if !eDmg2! LSS 1 set eDmg2=1
set /a hp-=eDmg2
if !hp! LSS 0 set hp=0
call :PLAY_ENEMY_SFX "!e2Key!" "atk"
set "msg=%ESC%[91m!e2Name!%ESC%[0m attacks for %ESC%[91m!eDmg2! damage%ESC%[0m."
call :PUSH_LOG
call :DRAW_PLATE
call :DRAW_LOG_AREA
ping localhost -n 2 >nul

goto BATTLE_LOOP

:: =====================================================
:: VICTORY / DEFEAT (WITH XP LEVELING & POTION DROPS)
:: =====================================================
:BATTLE_VICTORY
call :DRAW_PLATE
if not defined playerLvl set playerLvl=1
if not defined playerXP set playerXP=0
if not defined nextLvlXP set nextLvlXP=30

set /a totalGold=(e1Gold + 0) + (e2Gold + 0)
set /a totalXP=(e1XP + 0) + (e2XP + 0)
set /a gold+=totalGold
set /a playerXP+=totalXP

set leveledUp=0
:VICTORY_XP_LOOP
if !playerXP! GEQ !nextLvlXP! (
    set /a playerXP-=nextLvlXP
    set /a playerLvl+=1
    set /a nextLvlXP+=20
    set /a maxhp+=10
    set hp=!maxhp!
    set /a bonusDmg+=1
    if !critRate! LSS 75 set /a critRate+=1
    set leveledUp=1
    goto VICTORY_XP_LOOP
)

set gotDrop=0
set /a dropRoll=%RANDOM% %% 100
if !isBoss! EQU 1 set dropRoll=0
if !dropRoll! LSS 12 (
    call system\bag.bat ADD "Strength Potion" 1
    if !bagResult! EQU 1 set gotDrop=1
)

if !isBoss! EQU 1 set kingDefeated=1

call :DRAW_PLATE
echo(%ESC%[22;1H%ESC%[J
echo %ESC%[92m=== VICTORY ===%ESC%[0m
echo Looted %ESC%[93m+!totalGold! Gold%ESC%[0m and %ESC%[96m+!totalXP! XP%ESC%[0m ^(XP: !playerXP!/!nextLvlXP!^).
if !leveledUp! EQU 1 (
    call system\sfx.bat heal.wav
    echo %ESC%[95mLEVEL UP - Reached LVL !playerLvl!%ESC%[0m ^(+10 Max HP, Full Heal, +1 DMG^)
) else (
    call system\sfx.bat coin.wav
)
if !gotDrop! EQU 1 (
    echo %ESC%[93mRARE DROP - Found a Strength Potion in the loot.%ESC%[0m
)
if !isBoss! EQU 1 (
    echo %ESC%[93mThe Dark Usurper has fallen. Peace returns to the realm.%ESC%[0m
)
ping localhost -n 4 >nul
call system\audio.bat !currentMap!.wav
exit /b

:BATTLE_DEFEAT
call :DRAW_PLATE
set "msg=%ESC%[91mYou were struck down in battle...%ESC%[0m"
call :PUSH_LOG
ping localhost -n 2 >nul
exit /b
