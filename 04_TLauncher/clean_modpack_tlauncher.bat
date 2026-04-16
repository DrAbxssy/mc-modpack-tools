@echo off
chcp 65001 >nul
setlocal enabledelayedexpansion

cls
echo ╔════════════════════════════════════════════════════════════════════════════╗
echo ║                 ПОЛНАЯ ОЧИСТКА МОДПАКА (TLAUNCHER)                          ║
echo ╚════════════════════════════════════════════════════════════════════════════╝
echo.

set /p "PROJECT_NAME=Введите название проекта (папка в versions): "

set "TLAUNCHER_DIR=C:\Users\%USERNAME%\AppData\Roaming\.tlauncher"
set "PROJECT_DIR=%TLAUNCHER_DIR%\versions\%PROJECT_NAME%"

if not exist "%PROJECT_DIR%" (
    echo [ОШИБКА] Проект не найден: %PROJECT_DIR%
    pause
    exit /b
)

cd /d "%PROJECT_DIR%"

echo Удаляю логи и кэш...
rmdir /s /q logs 2>nul
rmdir /s /q crash-reports 2>nul
rmdir /s /q cache 2>nul
del /q *.log 2>nul

echo Удаляю системные файлы Windows...
del /q /s Thumbs.db 2>nul
del /q /s desktop.ini 2>nul

echo Удаляю пустые папки...
for /f "delims=" %%d in ('dir /ad /s /b ^| sort /r') do rmdir "%%d" 2>nul

echo.
echo ✅ Очистка завершена!
echo 📁 Проект: %PROJECT_DIR%
pause