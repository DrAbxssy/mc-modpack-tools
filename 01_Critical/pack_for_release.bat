@echo off
setlocal enabledelayedexpansion

set "PROJECT_DIR=C:\Users\%USERNAME%\Desktop\AAA-PROJECT\_Example\MAIN"
set "RELEASE_DIR=C:\Releases"
set "VERSION=1.0.0"

:: Очистка мусора
cd /d "%PROJECT_DIR%"
rmdir /s /q logs 2>nul
rmdir /s /q crash-reports 2>nul
rmdir /s /q cache 2>nul
del /q *.log 2>nul

:: Создаём архив
if not exist "%RELEASE_DIR%" mkdir "%RELEASE_DIR%"
powershell -command "Compress-Archive -Path '%PROJECT_DIR%\*' -DestinationPath '%RELEASE_DIR%\Modpack_v%VERSION%.zip' -Force"

echo Релиз упакован: %RELEASE_DIR%\Modpack_v%VERSION%.zip
pause