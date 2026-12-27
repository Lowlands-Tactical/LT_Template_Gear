@echo off
rem Rebuilds the weapon and camo lists in params*.hpp and SwitchGear*.sqf from the weapon and camo files, see update_weapon_params.ps1
powershell -NoProfile -ExecutionPolicy Bypass -File "%~dp0update_weapon_params.ps1"
pause
