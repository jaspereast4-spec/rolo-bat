@echo off
setlocal EnableDelayedExpansion
chcp 65001 >nul

for /L %%i in (1,1,6) do (
    set /A r=!random! %% 36
    set "SECRET=!SECRET!!chars:~!r!,1!"
)



:menu
powershell -NoProfile -ExecutionPolicy Bypass -File "hello.ps1"
COLOR 0F
cls
echo.
echo ██████╗░░█████╗░██╗░░░░░░█████╗░
echo ██╔══██╗██╔══██╗██║░░░░░██╔══██╗
echo ██████╔╝██║░░██║██║░░░░░██║░░██║
echo ██╔══██╗██║░░██║██║░░░░░██║░░██║
echo ██║░░██║╚█████╔╝███████╗╚█████╔╝
echo ╚═╝░░╚═╝░╚════╝░╚══════╝░╚════╝░
echo.

echo Press 1 then Enter to meet ROLO
echo Press Q then Enter to Quit
echo.

set /p input=
IF "%input%"=="1" goto bootrolo
IF "%input%"=="2" goto menu1
IF /I "%input%"=="Q" exit
GOTO menu

:bananasong
cls
powershell -NoProfile -ExecutionPolicy Bypass -File "%~dp0powershellBananaSong.ps1"
pause
goto menu
:bootrolo
cls
color 0A
ECHO LOADING INTERNAL DATA CORE
ping localhost -n 3 >nul
ECHO ACTIVATING MEMORY DELTA SWITCH
ping localhost -n 3 >nul
cls
ECHO PREPARING...
ECHO [#--------------]
ping localhost -n 3 >nul
cls
ECHO PREPARING...
ECHO [###------------]
ping localhost -n 3 >nul
cls
ECHO PREPARING...
ECHO [######---------]
ping localhost -n 3 >nul
cls
ECHO PREPARING...
ECHO [########-------]
ping localhost -n 3 >nul
cls
ECHO PREPARING...
ECHO [##########-----]
ping localhost -n 3 >nul
cls
ECHO PREPARING...
ECHO [#############--]
ping localhost -n 3 >nul
cls
ECHO PREPARING...
ECHO [###############]
ping localhost -n 3 >nul
cls
ECHO ROLO system prepared.
ECHO Activation in 3
ping localhost -n 3 >nul
ECHO Activation in 2
ping localhost -n 3 >nul
ECHO Activation in 1
ping localhost -n 2 >nul

goto meetrolo
:meetrolo
cls
mode con cols=100 lines=40
:: SAFELY PRINT ASCII / UNICODE FROM FILE
color 0A
if not exist "%~dp0meetrolo.txt" (
    echo ERROR: meetrolo.txt not found!
    pause
    goto menu
)

type "%~dp0meetrolo.txt"
ping localhost -n 2 >nul
cls
type "%~dp0meetrolo1.txt"
ping localhost -n 2 >nul
cls
type "%~dp0meetrolo2.txt"
ping localhost -n 2 >nul
cls
type "%~dp0meetrolo3.txt"
ping localhost -n 2 >nul
cls
type "%~dp0rolo1.txt"
ping localhost -n 2 >nul
cls
type "%~dp0rolo2.txt"
ping localhost -n 2 >nul
cls
type "%~dp0rolo3.txt"
ping localhost -n 3 >nul
cls
color 0C
type "%~dp0bang.txt"
ping localhost -n 3 >nul
cls
ping localhost -n 1 >nul
type "%~dp0bang.txt"
ping localhost -n 3 >nul
cls
ping localhost -n 1 >nul
type "%~dp0bang.txt"
ping localhost -n 3 >nul
cls
ping localhost -n 3 >nul
goto error
:error
color 0A
ECHO CRITICAL ERROR
ECHO SYSTEM VIOLENCE DETECTED
ECHO AUTOMATIC SYSTEM SHUTDOWN
for /L %%i in (1,1,60) do (
    echo %random%%random%%random%
    echo CRITICAL ERROR IN SECTOR
    ping localhost -n 1 >nul
)
powershell -command "Add-Type -AssemblyName PresentationFramework; [System.Windows.MessageBox]::Show('YOU','YOU')"
ping localhost -n 3 >nul
powershell -command "Add-Type -AssemblyName PresentationFramework; [System.Windows.MessageBox]::Show('ARE','ARE')"
ping localhost -n 3 >nul
powershell -command "Add-Type -AssemblyName PresentationFramework; [System.Windows.MessageBox]::Show('WEAK','WEAK')"
ping localhost -n 3 >nul
powershell -command "Add-Type -AssemblyName PresentationFramework; [System.Windows.MessageBox]::Show('𝔥u𝔪a𝔫','𝔥u𝔪a𝔫')"
ping localhost -n 3 >nul

GOTO menu1
:menu1
cls
color 0F
set SECRET=%random%

echo ██████╗░░█████╗░██╗░░░░░░█████╗░
echo ██╔══██╗██╔══██╗██║░░░░░██╔══██╗
echo ██████╔╝██║░░██║██║░░░░░██║░░██║
echo ██╔══██╗██║░░██║██║░░░░░██║░░██║
echo ██║░░██║╚█████╔╝███████╗╚█████╔╝
echo ╚═╝░░╚═╝░╚════╝░╚══════╝░╚════╝░
echo.
echo Press 1 then Enter to meet ROLO
echo Press Q then Enter to quit
echo.

rem invisible secret (highlight to see)
powershell -NoProfile -Command ^
"$e=[char]27; Write-Host \"$e[30;40m!SECRET!$e[0m\""

echo.
set /p input=

if "!input!"=="!SECRET!" goto defeatrolo
if "!input!"=="1" goto meetrolo
if /I "!input!"=="Q" exit

goto menu1

:defeatrolo
for /L %%i in (1,1,3) do (
cls
color 0C
type "%~dp0rolodeath1.txt"
timeout /t 1 >nul

cls
color 04
type "%~dp0rolodeath2.txt"
timeout /t 2 >nul
)
powershell -NoProfile -ExecutionPolicy Bypass -File "end.ps1"
timeout /t 3 >nul
powershell -command "Add-Type -AssemblyName PresentationFramework; [System.Windows.MessageBox]::Show('Credits','ROLO')"
timeout /t 3 >nul
powershell -command "Add-Type -AssemblyName PresentationFramework; [System.Windows.MessageBox]::Show('A game by Jasper East (a 𝔥u𝔪a𝔫)',' credits')"
timeout /t 2 >nul
pause

exit





color 07
goto menu
