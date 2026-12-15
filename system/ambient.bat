@echo off
if not exist audio\state mkdir audio\state
> audio\state\ambient.txt echo(%~1
exit /b
