@echo off
chcp 65001 >nul
setlocal enabledelayedexpansion

cls
echo ╔════════════════════════════════════════════════════════════════════════════╗
echo ║                   БЭКАП ПРОЕКТА (TLAUNCHER)                                 ║
echo ╚════════════════════════════════════════════════════════════════════════════╝
echo.

set /p "PROJECT_NAME=Введите название проекта: "

set "TLAUNCHER_DIR=C:\Users\%USERNAME%\AppData\Roaming\.tlauncher"
set "PROJECT_DIR=%TLAUNCHER_DIR%\versions\%PROJECT_NAME%"
set "BACKUP_DIR=C:\Backups\MCPacks_TLauncher"
set "TIMESTAMP=%DATE:~6,4%-%DATE:~3,2%-%DATE:~0,2%_%TIME:~0,2%-%TIME:~3,2%-%TIME:~6,2%"
set "TIMESTAMP=%TIMESTAMP: =0%"
set "BACKUP_PATH=%BACKUP_DIR%\%PROJECT_NAME%_%TIMESTAMP%"

if not exist "%PROJECT_DIR%" (
    echo [ОШИБКА] Проект не найден: %PROJECT_DIR%
    pause
    exit /b
)

if not exist "%BACKUP_DIR%" mkdir "%BACKUP_DIR%"

:: Копируем
xcopy "%PROJECT_DIR%" "%BACKUP_PATH%\" /E /I /Y

:: Оставляем только 5 последних бэкапов этого проекта
for /f "skip=5 delims=" %%a in ('dir /b /ad /o-d "%BACKUP_DIR%\%PROJECT_NAME%_*" 2^>nul') do rmdir /s /q "%BACKUP_DIR%\%%a"

echo.
echo ✅ Бэкап создан: %BACKUP_PATH%
pause