@echo off
chcp 65001 >nul
setlocal enabledelayedexpansion

cls
echo ╔════════════════════════════════════════════════════════════════════════════╗
echo ║                     ПОИСК КОНФЛИКТОВ (ДУБЛИКАТЫ ИМЁН)                       ║
echo ╚════════════════════════════════════════════════════════════════════════════╝
echo.

set /p "MODS_DIR=Введите путь к папке Mods (или перетащите): "
set "MODS_DIR=%MODS_DIR:"=%"

if not exist "%MODS_DIR%" (echo [ОШИБКА] Папка не найдена! & pause & exit /b)

set "OUTPUT=conflicts_%DATE:~6,4%-%DATE:~3,2%-%DATE:~0,2%.txt"

(
    echo ╔════════════════════════════════════════════════════════════════════════════╗
    echo ║                           КОНФЛИКТЫ В СБОРКЕ                                ║
    echo ╚════════════════════════════════════════════════════════════════════════════╝
    echo.
    echo 📁 Папка: %MODS_DIR%
    echo.
) > "%OUTPUT%"

:: Временный файл со всеми jar
set "ALL_JARS=%TEMP%\all_jars.txt"
dir /b /s "%MODS_DIR%\*.jar" > "%ALL_JARS%" 2>nul

:: Ищем дубликаты по имени
for /f "delims=" %%f in ('type "%ALL_JARS%"') do (
    set "name=%%~nxf"
    for /f "delims=" %%g in ('findstr /i /c:"!name!" "%ALL_JARS%" ^| find /c /v ""') do set "count=%%g"
    if !count! gtr 1 (
        echo [ДУБЛИКАТ] !name! >> "%OUTPUT%"
        echo    Найден в: >> "%OUTPUT%"
        for /f "delims=" %%h in ('findstr /i /c:"!name!" "%ALL_JARS%"') do echo      %%h >> "%OUTPUT%"
        echo. >> "%OUTPUT%"
    )
)

del "%ALL_JARS%" 2>nul

echo ══════════════════════════════════════════════════════════════════════════════ >> "%OUTPUT%"
echo Отчёт: %OUTPUT%

start notepad "%OUTPUT%"
pause