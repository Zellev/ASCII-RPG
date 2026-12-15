@echo off
if not exist audio\state mkdir audio\state
> audio\state\sfx.txt echo(%~1
exit /b
