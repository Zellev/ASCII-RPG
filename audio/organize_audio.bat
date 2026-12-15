@echo off
cd /d "%~dp0"
if not exist bgm mkdir bgm
if not exist ambient mkdir ambient
if not exist sfx mkdir sfx
if not exist state mkdir state

echo Sorting existing .wav files into bgm\, ambient\, and sfx\...

for %%F in (title.wav class_select.wav overworld.wav overworld2.wav cave.wav dark_mountains.wav shop.wav house.wav tavern.wav battle.wav) do (
    if exist "%%F" move /Y "%%F" "bgm\" >nul && echo   Moved %%F -^> audio\bgm\
)

for %%F in (water_drop.wav) do (
    if exist "%%F" move /Y "%%F" "ambient\" >nul && echo   Moved %%F -^> audio\ambient\
)

for %%F in (step.wav step_cave.wav bump.wav hit.wav hurt.wav heal.wav coin.wav portal.wav fart.wav defeat.wav escape_fail.wav) do (
    if exist "%%F" move /Y "%%F" "sfx\" >nul && echo   Moved %%F -^> audio\sfx\
)

for %%F in (now_playing.txt ambient.txt sfx.txt *.wav.txt) do (
    if exist "%%F" del /Q "%%F" >nul 2>nul
)

echo.
echo Done! Audio folder is sorted.
pause
