@echo off
chcp 65001 >nul
setlocal enabledelayedexpansion

cls
echo ╔════════════════════════════════════════════════════════════════════════════╗
echo ║              СОЗДАНИЕ НОВОГО ПРОЕКТА (TLAUNCHER)                            ║
echo ╚════════════════════════════════════════════════════════════════════════════╝
echo.

set /p "PROJECT_NAME=Введите название проекта (без пробелов): "

:: Путь к папке TLauncher
set "TLAUNCHER_DIR=C:\Users\%USERNAME%\AppData\Roaming\.tlauncher"

if not exist "%TLAUNCHER_DIR%" (
    echo [ОШИБКА] TLauncher не найден
    pause
    exit /b
)

:: Создаём папку проекта в versions (чтобы TLauncher её видел)
set "PROJECT_PATH=%TLAUNCHER_DIR%\versions\%PROJECT_NAME%"

if exist "%PROJECT_PATH%" (
    echo [ОШИБКА] Проект с таким именем уже существует!
    pause
    exit /b
)

mkdir "%PROJECT_PATH%" 2>nul
mkdir "%PROJECT_PATH%\Mods" 2>nul
mkdir "%PROJECT_PATH%\config" 2>nul
mkdir "%PROJECT_PATH%\scripts" 2>nul

:: Создаём папки категорий в Mods
cd /d "%PROJECT_PATH%\Mods"
mkdir 00_core 01_optimization 02_progression 03_utility 04_mobs 05_worldgen 06_dimensions 07_visual 08_ui 09_sound 10_system

:: Создаём папки категорий в Config - Обязательно с папок потом убрать в корневую папку config
cd /d "%PROJECT_PATH%\Config"
mkdir 00_core 01_optimization 02_progression 03_utility 04_mobs 05_worldgen 06_dimensions 07_visual 08_ui 09_sound 10_system

:: Создаём version.txt
echo v0.1.0 - MVP - %DATE% > "%PROJECT_PATH%\version.txt"

:: Создаём json-файл версии (чтобы TLauncher видел её как отдельную версию)
:: (это упрощённая версия, можно скопировать из существующей forge-версии)

echo.
echo ✅ Проект создан: %PROJECT_PATH%
echo.
echo 📌 Важно: Чтобы TLauncher видел эту версию, нужно:
echo   1. Скопировать файлы версии из существующей Forge-сборки
echo   2. Или установить Forge через TLauncher и переименовать папку
echo.
pause