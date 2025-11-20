@echo off
REM Head
chcp 65001 >nul
title Discord Bot menu
setlocal enabledelayedexpansion

REM Placeholders:
REM A=Acceleration B=Bloatware C=Command P=Powershell D=Directory S=Service
REM Only edit here and not other
set A1=Controller
set A2=Bot Token
set A3=View Mode
set A4=Exit
set B1=%USERNAME%@%COMPUTERNAME%:~$ 
set C1=if not exist data\ui\ui.cfg echo No UI elements have been found!
set C2=type data\ui\ui.cfg >nul
set D1=data\ui\ui-section.cfg
set D2=section.cmd
set P1=powershell -NoLogo -NonInteractive -Command "$file = Get-Content 'tokens\token.log'; $line = $file | Where-Object { $_ -like 'Bot Token:*' }; $b64 = $line.Split(':')[1].Trim(); try { $decoded = [System.Text.Encoding]::UTF8.GetString([System.Convert]::FromBase64String($b64)); Write-Output $decoded } catch { Write-Output 'ERROR: Invalid token. Make sure its correct, not modified and not corrupted.' }"
set S1=echo Starting Service: Discord-Bot-Controller...
set Z1=python source\gui.cmd

































REM Body
:menu
cls
%C2%
%C1%
echo.
echo [1] %A1%
echo [2] %A2%
echo [3] %A3%
echo [4] Clear Temps
echo [5] %A4%
echo.
choice /c 1234 /n /m "%B1%"
if errorlevel 5 exit
if errorlevel 4 goto clear_temps
if errorlevel 3 goto viewmode
if errorlevel 2 goto tokensaved
if errorlevel 1 goto Controller

:Controller
echo %S1%
timeout 3 >nul
%D2%
goto :eof

:clear_temps
cls
%C2%
del /q temp
if not exist temp mkdir temp
timeout 3 >nul
echo.
echo Successfully cleared Temps!
timeout 2 >nul
goto menu

:tokensaved
cls
type %D1%
echo Current Saved Tokens:
echo.
%P1%
echo.
set /p enter="Press [Enter] to return . . . "
goto menu

:viewmode
echo Starting Service: Python...
timeout 2 >nul
echo Starting Service: view-mode.py...
timeout 2 >nul
echo Started Service: Python
timeout 1 >nul
echo Started Service: view-mode.py
timeout 1 >nul
%Z1%