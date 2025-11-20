@echo off
REM Head
title Discord Bot Controller
chcp 65001 >nul
if not exist tokens mkdir tokens

REM PlaceHolders
set data=data
set B1=%USERNAME%@%COMPUTERNAME%:~$ 








































REM Body


:menu
cls
REM First id and message
cls
type data\ui\ui.cfg
if not exist data\ui\ui.cfg echo No UI elements have been found!
echo.
echo Bot Token: (None)
echo Channel ID: (None)
echo String: (None)
echo.
echo [1] Set Bot Token
echo [2] Set Message ID
echo [3] String
echo [4] Send API
echo [5] Options
echo [6] Go Back
echo.
choice /c 123456 /n /m "%B1%"
if errorlevel 6 goto Back
if errorlevel 5 goto options
if errorlevel 4 goto api
if errorlevel 3 goto String
if errorlevel 2 goto id
if errorlevel 1 goto token

:id_set
cls
REM First id and message
cls
type data\ui\ui.cfg
if not exist data\ui\ui.cfg echo No UI elements have been found!
echo.
echo Bot Token: XXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXX
echo Channel ID: %id%
echo String: %message%
echo.
echo [1] Set Bot Token
echo [2] Set Message ID
echo [3] String
echo [4] Send API
echo [5] Go Back
echo.
choice /c 12345 /n /m "%B1%"
if errorlevel 5 goto Back
if errorlevel 4 goto api
if errorlevel 3 goto String
if errorlevel 2 goto id
if errorlevel 1 goto token

:id
cls
type data\ui\ui.cfg
if not exist data\ui\ui.cfg echo No UI elements have been found!
set /p id="Channel ID: "
if "%id%"=="exit" goto menu
if "%id%"=="help" goto help_menu
goto id_set

:token
cls
echo ╔════════════════════════════════════════════════╗
echo ║                Discord Bot Token               ║
echo ╚════════════════════════════════════════════════╝
echo.
set /p token="Token: "
if "%token%"=="exit" goto menu
if "%token%"=="help" goto help_menu
goto id_set


:String
cls
type data\ui\ui.cfg
if not exist data\ui\ui.cfg echo No UI elements have been found!
set /p message="String: "
if "%message%"=="exit" goto menu
if "%message%"=="help" goto help_menu
goto id_set

:Back
cls
type data\ui\ui.cfg
if not exist data\ui\ui.cfg echo No UI elements have been found!
echo Stopping Service: Discord-Bot-Controller...
timeout 3 >nul
"Discord Bot Controller.bat"

:api
cls
type data\ui\ui.cfg
if not exist data\ui\ui.cfg echo No UI elements have been found!
curl -s -X POST "https://discord.com/api/v10/channels/%ID%/messages" -H "Authorization: Bot %TOKEN%" -H "Content-Type: application/json" -d "{\"content\":\"%message%\"}" >nul
if not exist temp mkdir temp
(echo ZFc1MVltVjFPVGxpT1dJNWRXSmxaamwxWW1NNWFIYzVaR0ozWW1ObFltSTVaemxsZDNKaU9XVnlaMkp5T1haaWNuVTVZZz09 & echo dW51YmV1OTliOWI5dWJlZjl1YmM5aHc5ZGJ3YmNlYmI5Zzlld3JiOWVyZ2JyOXZicnU5Yg==) > temp/class.tmp
timeout 2 >nul
echo Message has been send to Discord API.
echo String: %message%
pause
if exist data\no-interupt.cfg goto menu
if not exist data\no-interupt.cfg goto tokensave

:tokensave
cls
type data\ui\elements.cfg
if not exist data\ui\elements.cfg echo No UI elements have been found!
echo.
echo Do you want to save the Bot Token?
echo.
echo [1] Saved Bot token
echo [2] Later
echo [3] Don't show again
echo.
choice /c 123 /n /m "%USERNAME%@%COMPUTERNAME%:~$ "
if errorlevel 3 goto never
if errorlevel 2 goto menu
if errorlevel 1 goto accept

:accept
cls
echo ╔══════════════════════════════════════════════════════╗
echo ║                Discord Bot Token Saver               ║
echo ╚══════════════════════════════════════════════════════╝
echo.

if not exist "tokens" mkdir "tokens"

for /f "delims=" %%A in ('powershell -NoProfile -Command "[Convert]::ToBase64String([Text.Encoding]::UTF8.GetBytes('%TOKEN%'))"') do set "TOKEN_B64=%%A"

(echo # Discord Bot Token Saver & echo Last updated: [%DATE%] & echo Bot Token: %TOKEN_B64%) > tokens/token.log

echo Bot Token has been saved in "tokens/token.log"
pause
goto menu

:never
if not exist %data% mkdir %data%
(echo # Discord No interuption & echo Time: [%TIME%] & echo Key: ZWZ0N2d5dWRzamtsaW9zaGR1ZXdqZ3Z1ZGhhZGprcmV3dWlvbGtvaWp5NnQzMjc4NDk2b3l0cmtqZWhkc3h5ZGdicmVoZHN5Z2VmaHI0anJkZ2FzZXdnYmhkY2FlcmppYXNxZXdqZHNnYWJudmR1eWZ3ZTd1Z2V3a2piY2hhZnM3Y2dpdWprZXdiaGN2c3V2bmVvdWd2ZXVpYmd1aWQ=) > data\no-interupt.cfg
goto menu

:options
cls
echo ╔═══════════════════════════════════════════════════════╗
echo ║                Discord Bot Script Options             ║
echo ╚═══════════════════════════════════════════════════════╝
echo.
echo [A] [ ] Advanced Mode
set /p options="%USERNAME%@%COMPUTERNAME%:/tmp/options.kml/~$"
if %options%=="A" goto options_advance

:options_advance
cls
echo ╔═══════════════════════════════════════════════════════╗
echo ║                Discord Bot Script Options             ║
echo ╚═══════════════════════════════════════════════════════╝
echo.
echo Restart required to apply the options, Press [R] to Restart!
echo [A] [X] Advanced Mode
set /p options="%USERNAME%@%COMPUTERNAME%:/tmp/options.kml/~$"
if %options%=="A" goto options_advance
if %options%=="R" goto options_restart

:options_restart
cls
start section_advanced.cmd
exit /b