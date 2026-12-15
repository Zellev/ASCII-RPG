@echo off
mkdir "Trimmed" 2>nul

for %%f in (*.wav) do (
    ffmpeg -i "%%f" -t 3 -c copy "Trimmed\%%f"
)

echo Done!
pause