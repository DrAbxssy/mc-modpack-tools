@echo off
chcp 65001 >nul
setlocal enabledelayedexpansion

cls
echo ╔════════════════════════════════════════════════════════════════════════════╗
echo ║                     ПРОВЕРКА ЗАВИСИМОСТЕЙ МОДОВ                             ║
echo ╚════════════════════════════════════════════════════════════════════════════╝
echo.

set /p "MODS_DIR=Введите путь к папке Mods: "
set "MODS_DIR=%MODS_DIR:"=%"

if not exist "%MODS_DIR%" (
    echo [ОШИБКА] Папка не найдена!
    pause
    exit /b
)

set "OUTPUT=%MODS_DIR%\dependencies_check_%DATE:~6,4%-%DATE:~3,2%-%DATE:~0,2%.txt"

(
    echo ╔════════════════════════════════════════════════════════════════════════════╗
    echo ║                        ПРОВЕРКА ЗАВИСИМОСТЕЙ МОДОВ                          ║
    echo ╚════════════════════════════════════════════════════════════════════════════╝
    echo.
    echo 📁 Папка: %MODS_DIR%
    echo.
    echo ══════════════════════════════════════════════════════════════════════════════
    echo.
) > "%OUTPUT%"

:: Список популярных API/библиотек
set "API_LIST=architectury fabric-api forge-api kotlinforforge mixinbooter cloth-config jei rei"

echo 🔍 Проверяю наличие API и библиотек... >> "%OUTPUT%"
echo. >> "%OUTPUT%"

:: Проверяем каждую библиотеку
for %%a in (%API_LIST%) do (
    set "found=0"
    for /r "%MODS_DIR%" %%f in (*%%a*.jar) do (
        if not "%%f"=="" set "found=1"
    )
    if !found! equ 1 (
        echo ✅ %%a -> присутствует >> "%OUTPUT%"
    ) else (
        echo ❌ %%a -> ОТСУТСТВУЕТ! >> "%OUTPUT%"
    )
)

echo. >> "%OUTPUT%"
echo ══════════════════════════════════════════════════════════════════════════════ >> "%OUTPUT%"
echo. >> "%OUTPUT%"

:: Анализ зависимостей по именам модов
echo 🔍 Анализ потенциальных конфликтов зависимостей... >> "%OUTPUT%"
echo. >> "%OUTPUT%"

:: Ищем моды, которые могут требовать друг друга
for /r "%MODS_DIR%" %%f in (*.jar) do (
    set "filename=%%~nf"
    set "fullpath=%%f"
    
    :: Проверяем на наличие слова "api" в имени (может быть API-мод)
    echo !filename! | findstr /i "api" >nul
    if not errorlevel 1 (
        echo 📦 API-мод: %%~nxf >> "%OUTPUT%"
        echo    Путь: %%f >> "%OUTPUT%"
    )
)

echo. >> "%OUTPUT%"
echo ══════════════════════════════════════════════════════════════════════════════ >> "%OUTPUT%"
echo Отчёт: %OUTPUT%

echo.
echo ✅ Готово! Отчёт сохранён: %OUTPUT%
pause