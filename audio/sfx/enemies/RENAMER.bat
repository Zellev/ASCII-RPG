@echo off
setlocal enabledelayedexpansion

for %%f in (*-compressed.wav) do (
    set "filename=%%f"
    ren "%%f" "!filename:-compressed=!"
)

echo Done!
pause