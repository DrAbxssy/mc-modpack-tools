@echo off
chcp 65001 >nul
setlocal enabledelayedexpansion

cls
echo ╔════════════════════════════════════════════════════════════════════════════╗
echo ║                     ПОИСК КОНФИГОВ БЕЗ МОДОВ (СИРОТ)                        ║
echo ╚════════════════════════════════════════════════════════════════════════════╝
echo.

set /p "CONFIG_DIR=Введите путь к папке config: "
set /p "MODS_DIR=Введите путь к папке Mods: "

set "CONFIG_DIR=%CONFIG_DIR:"=%"
set "MODS_DIR=%MODS_DIR:"=%"

if not exist "%CONFIG_DIR%" (echo [ОШИБКА] config не найден! & pause & exit /b)
if not exist "%MODS_DIR%" (echo [ОШИБКА] Mods не найдена! & pause & exit /b)

set "OUTPUT=orphaned_configs_%DATE:~6,4%-%DATE:~3,2%-%DATE:~0,2%.txt"

(
    echo ╔════════════════════════════════════════════════════════════════════════════╗
    echo ║                        КОНФИГИ БЕЗ СООТВЕТСТВУЮЩИХ МОДОВ                   ║
    echo ╚════════════════════════════════════════════════════════════════════════════╝
    echo.
) > "%OUTPUT%"

for /d %%d in ("%CONFIG_DIR%\*") do (
    set "conf_name=%%~nxd"
    set "found=0"
    
    :: Ищем мод с таким же именем в папках Mods
    for /f "delims=" %%m in ('dir /b /s "%MODS_DIR%\*.jar" 2^>nul ^| findstr /i "!conf_name!"') do set "found=1"
    
    if !found! equ 0 (
        echo ❌ %%d >> "%OUTPUT%"
    )
)

echo. >> "%OUTPUT%"
echo ══════════════════════════════════════════════════════════════════════════════ >> "%OUTPUT%"
echo Отчёт: %OUTPUT%

start notepad "%OUTPUT%"
pause