@echo off
if not exist audio\state mkdir audio\state
> audio\state\now_playing.txt echo(%~1
exit /b
