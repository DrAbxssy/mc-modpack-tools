@echo off
chcp 65001 >nul
setlocal enabledelayedexpansion

cls
echo ╔════════════════════════════════════════════════════════════════════════════╗
echo ║                   БЫСТРЫЙ ЗАПУСК MINECRAFT (TLAUNCHER)                      ║
echo ╚════════════════════════════════════════════════════════════════════════════╝
echo.

:: Путь к TLauncher (если не стандартный — поменяй)
set "TLAUNCHER_DIR=C:\Users\%USERNAME%\AppData\Roaming\.tlauncher"
set "JAVA_PATH=C:\Program Files\Java\jre1.8.0_301\bin\java.exe"
set "MEMORY=6G"

:: Проверяем
if not exist "%TLAUNCHER_DIR%" (
    echo [ОШИБКА] TLauncher не найден по пути: %TLAUNCHER_DIR%
    echo.
    set /p "TLAUNCHER_DIR=Введите путь к папке .tlauncher вручную: "
)

:: Показываем доступные версии
echo.
echo Доступные версии в TLauncher:
echo ----------------------------------------
dir /b /ad "%TLAUNCHER_DIR%\versions\" 2>nul
echo ----------------------------------------
echo.

set /p "FORGE_VERSION=Введите точное название версии (например forge-1.20.1-47.2.0): "

:: Путь к jar файлу версии
set "VERSION_JAR=%TLAUNCHER_DIR%\versions\%FORGE_VERSION%\%FORGE_VERSION%.jar"

if not exist "%VERSION_JAR%" (
    echo [ОШИБКА] Версия не найдена: %VERSION_JAR%
    pause
    exit /b
)

:: Запускаем
echo.
echo Запуск с параметрами:
echo   Память: %MEMORY%
echo   Версия: %FORGE_VERSION%
echo.

%JAVA_PATH% -Xmx%MEMORY% -Xms%MEMORY% -jar "%VERSION_JAR%"

pause