@echo off
if /I "%1"=="INTRO_WAKEUP" goto INTRO_WAKEUP
if /I "%1"=="CAVE_ENTRANCE" goto CAVE_ENTRANCE
if /I "%1"=="CAVE_EXIT" goto CAVE_EXIT
exit /b

:: =====================================================
:: SCENE 1: NEW GAME INTRO (WAKING UP IN GREENWOOD VALLEY)
:: =====================================================
:INTRO_WAKEUP
if exist "audio\bgm\intro.wav" (
    call system\audio.bat intro.wav
) else (
    call system\audio.bat ""
)
if exist "audio\sfx\opening_narration.wav" (
    call system\sfx.bat opening_narration.wav
) else if exist "audio\sfx\wakeup.wav" (
    call system\sfx.bat wakeup.wav
)

set "T_HEADER=PROLOGUE - GREENWOOD VALLEY"
set "T_LINE1=You woke up in a strange land.... what a rough night!..."
set "T_LINE2=The grass beneath you is cold with morning dew, and distant mountains loom over the valley..."
set "T_LINE3=With little more than your wits and what you carry, your journey begins."
call :PLAY_NARRATION
exit /b

:: =====================================================
:: SCENE 2: ENTERING THE ECHOING CAVERNS (LADDER DESCENT)
:: =====================================================
:CAVE_ENTRANCE
if exist "audio\bgm\cave_intro.wav" (
    call system\audio.bat cave_intro.wav
) else (
    call system\audio.bat ""
)
call system\sfx.bat ladder.wav
call system\ambient.bat water_drop.wav

set "T_HEADER=THE ECHOING CAVERNS"
set "T_LINE1=You went down the Caverns entrance....."
set "T_LINE2=Old wooden ladder rungs creak beneath your boots as damp air rises from the shaft..."
set "T_LINE3=Torchlight fades above you while the stone passage narrows into the depths."
call :PLAY_NARRATION
exit /b

:: =====================================================
:: SCENE 3: EMERGING INTO EASTERN REACH (LADDER ASCENT)
:: =====================================================
:CAVE_EXIT
call system\sfx.bat ladder.wav
call system\ambient.bat ""
set "T_HEADER=THE EASTERN REACH"
set "T_LINE1=Climbing past the shattered Ancient Totem, warm sunlight floods the shaft....."
set "T_LINE2=A vast windswept plain stretches toward the jagged shadow of the Dark Mountains."
set "T_LINE3="
call :PLAY_NARRATION
exit /b

:: =====================================================
:: VISUAL-NOVEL TYPEWRITER ENGINE (SKIP ON ANY KEY)
:: =====================================================
:PLAY_NARRATION
cls
echo %ESC%[90m====================================================================================================%ESC%[0m
echo.
echo   %ESC%[96m!T_HEADER!%ESC%[0m
echo.
echo %ESC%[90m====================================================================================================%ESC%[0m
echo.
echo.

powershell -NoProfile -EncodedCommand dwBoAGkAbABlACAAKABbAEMAbwBuAHMAbwBsAGUAXQA6ADoASwBlAHkAQQB2AGEAaQBsAGEAYgBsAGUAKQAgAHsAIABbAHYAbwBpAGQAXQBbAEMAbwBuAHMAbwBsAGUAXQA6ADoAUgBlAGEAZABLAGUAeQAoACQAdAByAHUAZQApACAAfQAKACQAbABpAG4AZQBzACAAPQAgAEAAKAAkAGUAbgB2ADoAVABfAEwASQBOAEUAMQAsACAAJABlAG4AdgA6AFQAXwBMAEkATgBFADIALAAgACQAZQBuAHYAOgBUAF8ATABJAE4ARQAzACkAIAB8ACAAVwBoAGUAcgBlAC0ATwBiAGoAZQBjAHQAIAB7ACAAJABfACAALQBhAG4AZAAgACQAXwAuAEwAZQBuAGcAdABoACAALQBnAHQAIAAwACAAfQAKAGYAbwByAGUAYQBjAGgAIAAoACQAbABpAG4AZQAgAGkAbgAgACQAbABpAG4AZQBzACkAIAB7AAoAIAAgACAAIABXAHIAaQB0AGUALQBIAG8AcwB0ACAALQBOAG8ATgBlAHcAbABpAG4AZQAgACIAIAAgACAAIgAKACAAIAAgACAAJABzAGsAaQBwACAAPQAgACQAZgBhAGwAcwBlAAoAIAAgACAAIABmAG8AcgAgACgAJABpACAAPQAgADAAOwAgACQAaQAgAC0AbAB0ACAAJABsAGkAbgBlAC4ATABlAG4AZwB0AGgAOwAgACQAaQArACsAKQAgAHsACgAgACAAIAAgACAAIAAgACAAaQBmACAAKAAtAG4AbwB0ACAAJABzAGsAaQBwACAALQBhAG4AZAAgAFsAQwBvAG4AcwBvAGwAZQBdADoAOgBLAGUAeQBBAHYAYQBpAGwAYQBiAGwAZQApACAAewAKACAAIAAgACAAIAAgACAAIAAgACAAIAAgAFsAdgBvAGkAZABdAFsAQwBvAG4AcwBvAGwAZQBdADoAOgBSAGUAYQBkAEsAZQB5ACgAJAB0AHIAdQBlACkACgAgACAAIAAgACAAIAAgACAAIAAgACAAIAAkAHMAawBpAHAAIAA9ACAAJAB0AHIAdQBlAAoAIAAgACAAIAAgACAAIAAgAH0ACgAgACAAIAAgACAAIAAgACAAJABjAGgAIAA9ACAAJABsAGkAbgBlAFsAJABpAF0ACgAgACAAIAAgACAAIAAgACAAVwByAGkAdABlAC0ASABvAHMAdAAgAC0ATgBvAE4AZQB3AGwAaQBuAGUAIAAkAGMAaAAgAC0ARgBvAHIAZQBnAHIAbwB1AG4AZABDAG8AbABvAHIAIABXAGgAaQB0AGUACgAgACAAIAAgACAAIAAgACAAaQBmACAAKAAtAG4AbwB0ACAAJABzAGsAaQBwACkAIAB7AAoAIAAgACAAIAAgACAAIAAgACAAIAAgACAAaQBmACAAKAAkAGMAaAAgAC0AZQBxACAAJwAuACcAIAAtAG8AcgAgACQAYwBoACAALQBlAHEAIAAnACEAJwAgAC0AbwByACAAJABjAGgAIAAtAGUAcQAgACcAPwAnACAALQBvAHIAIAAkAGMAaAAgAC0AZQBxACAAJwAsACcAKQAgAHsACgAgACAAIAAgACAAIAAgACAAIAAgACAAIAAgACAAIAAgAFMAdABhAHIAdAAtAFMAbABlAGUAcAAgAC0ATQBpAGwAbABpAHMAZQBjAG8AbgBkAHMAIAAxADUAMAAKACAAIAAgACAAIAAgACAAIAAgACAAIAAgAH0AIABlAGwAcwBlACAAewAKACAAIAAgACAAIAAgACAAIAAgACAAIAAgACAAIAAgACAAUwB0AGEAcgB0AC0AUwBsAGUAZQBwACAALQBNAGkAbABsAGkAcwBlAGMAbwBuAGQAcwAgADMAMAAKACAAIAAgACAAIAAgACAAIAAgACAAIAAgAH0ACgAgACAAIAAgACAAIAAgACAAfQAKACAAIAAgACAAfQAKACAAIAAgACAAVwByAGkAdABlAC0ASABvAHMAdAAgACIAIgAKACAAIAAgACAAVwByAGkAdABlAC0ASABvAHMAdAAgACIAIgAKACAAIAAgACAAaQBmACAAKAAtAG4AbwB0ACAAJABzAGsAaQBwACkAIAB7ACAAUwB0AGEAcgB0AC0AUwBsAGUAZQBwACAALQBNAGkAbABsAGkAcwBlAGMAbwBuAGQAcwAgADIANQAwACAAfQAKAH0ACgBXAHIAaQB0AGUALQBIAG8AcwB0ACAAIgAiAAoAVwByAGkAdABlAC0ASABvAHMAdAAgACIAIAAgACAAWwBQAHIAZQBzAHMAIABhAG4AeQAgAGsAZQB5ACAAdABvACAAYwBvAG4AdABpAG4AdQBlAC4ALgAuAF0AIgAgAC0ARgBvAHIAZQBnAHIAbwB1AG4AZABDAG8AbABvAHIAIABEAGEAcgBrAEcAcgBhAHkACgB3AGgAaQBsAGUAIAAoAFsAQwBvAG4AcwBvAGwAZQBdADoAOgBLAGUAeQBBAHYAYQBpAGwAYQBiAGwAZQApACAAewAgAFsAdgBvAGkAZABdAFsAQwBvAG4AcwBvAGwAZQBdADoAOgBSAGUAYQBkAEsAZQB5ACgAJAB0AHIAdQBlACkAIAB9AAoAWwB2AG8AaQBkAF0AWwBDAG8AbgBzAG8AbABlAF0AOgA6AFIAZQBhAGQASwBlAHkAKAAkAHQAcgB1AGUAKQA=

set "T_LINE1="
set "T_LINE2="
set "T_LINE3="
cls
exit /b
