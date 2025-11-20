@echo off
REM Head
title Discord Bot Controller
chcp 65001 >nul
color a
if not exist tokens mkdir tokens

REM PlaceHolders
set data=data
set B1=%USERNAME%@%COMPUTERNAME%:~$ 








































REM Body


:menu
if not exist data/menu.cfg goto menu_done
REM First id and message
type data\ui\ui.cfg
echo.
set /p menu="%B1%"
if "%menu%"=="setid" goto setid >nul
if "%menu%"=="token" goto settoken
if "%menu%"=="setdata" goto setdata
if "%menu%"=="api" goto api
if "%menu%"=="clear" cls && goto menu_done
if "%menu%"=="options" goto options
if "%menu%"=="exit" exit
if "%menu%"=="sudo" echo sudo: command is disabled
goto menu_done


:menu_done
REM First id and message
if exist data\menu.cfg del /Q data\menu.cfg
set /p menu="%B1%"
if "%menu%"=="setid" goto setid >nul
if "%menu%"=="token" goto settoken
if "%menu%"=="setdata" goto setdata
if "%menu%"=="api" goto api
if "%menu%"=="clear" cls && goto menu_done
if "%menu%"=="options" goto options
if "%menu%"=="exit" exit
if "%menu%"=="sudo" goto sudo
if "%menu%"=="help" goto help
echo %menu%: command not found
goto menu

:sudo
echo sudo: command is disabled
goto menu_done

:setid
echo SETID Configuration
timeout 3 >nul
echo Type the Channel ID you want to be sended!
echo.
set /p idset="SETID> "
timeout 3 >nul
echo Successfully configured SETID!
timeout 2 >nul
goto menu_done

:settoken
echo Enter the bot token to be configured
echo.
set /p token="TOKEN> "
timeout 3 >nul
echo Successfully configured BOTTOKEN!
goto menu_done

:setdata
echo Enter the data to be configured
set /p data="DATA> "
timeout 3 >nul
echo Successfully configured SETDATA!
goto menu_done

:api
echo API Configuration
echo Version 1.1.0
timeout 3 >nul
set /p api="API> "
if "%api%"=="config-submit-data" goto submit

:help
echo ================[ Help Menu ] ================
echo         "setid" = Enters SETID Config
echo      "token" = Configure Discord Bot Token
echo       "setdata" = Enters SETDATA Config
echo      "api" = Set the configured API Options
echo ==============================================
echo                 [Page 1 of 2]
choice /c 12 /n /m "> "
if errorlevel 2 goto help2
if errorlevel 1 goto help

:help2
echo ================[ Help Menu ] ================
echo         "options" Enter Option Menu 
echo    "exit" = Exits the script or current menu
echo.
echo.
echo ==============================================       
echo                 [Page 2 of 2]
goto menu_done

:submit
curl -s -X POST "https://discord.com/api/v10/channels/%IDSET%/messages" -H "Authorization: Bot %TOKEN%" -H "Content-Type: application/json" -d "{\"content\":\"%DATA%\"}" >nul
echo API Configuration has been submitted!
goto menu_done

:options
cls
echo ╔═══════════════════════════════════════════════════════╗
echo ║                Discord Bot Script Options             ║
echo ╚═══════════════════════════════════════════════════════╝
echo.
echo [A] [X] Advanced Mode
set /p options="%USERNAME%@%COMPUTERNAME%:/tmp/options.kml$ "
if "%options%"=="A" goto options_advance
if "%options%"=="go-back" cls && goto menu_done

:options_advance
cls
echo ╔═══════════════════════════════════════════════════════╗
echo ║                Discord Bot Script Options             ║
echo ╚═══════════════════════════════════════════════════════╝
echo.
echo Restart required to apply the options, Press [R] to Restart!
echo [A] [ ] Advanced Mode
set /p options="%USERNAME%@%COMPUTERNAME%:/tmp/options.kml$ "
if %options%=="A" goto options_advance
if %options%=="R" goto options_restart

:options_restart
cls
start section.cmd
exit /b