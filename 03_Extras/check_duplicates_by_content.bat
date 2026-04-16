@echo off
chcp 65001 >nul
setlocal enabledelayedexpansion

cls
echo ╔════════════════════════════════════════════════════════════════════════════╗
echo ║              ПОИСК ДУБЛИКАТОВ ПО СОДЕРЖИМОМУ (MD5)                          ║
echo ╚════════════════════════════════════════════════════════════════════════════╝
echo.

set /p "MODS_DIR=Введите путь к папке Mods: "
set "MODS_DIR=%MODS_DIR:"=%"

if not exist "%MODS_DIR%" (
    echo [ОШИБКА] Папка не найдена!
    pause
    exit /b
)

set "OUTPUT=%MODS_DIR%\duplicates_by_hash_%DATE:~6,4%-%DATE:~3,2%-%DATE:~0,2%.txt"
set "HASH_FILE=%TEMP%\hashes.txt"

(
    echo ╔════════════════════════════════════════════════════════════════════════════╗
    echo ║                    ДУБЛИКАТЫ ПО СОДЕРЖИМОМУ (MD5)                          ║
    echo ╚════════════════════════════════════════════════════════════════════════════╝
    echo.
    echo 📁 Папка: %MODS_DIR%
    echo.
) > "%OUTPUT%"

:: Временный файл: хэш | путь
del "%HASH_FILE%" 2>nul

echo Вычисляю хэши файлов (может занять время)...
echo.

for /r "%MODS_DIR%" %%f in (*.jar) do (
    set "fullpath=%%f"
    set "filename=%%~nxf"
    
    :: Вычисляем MD5 через certutil (встроен в Windows)
    for /f "tokens=2 delims=:" %%h in ('certutil -hashfile "%%f" MD5 ^| findstr /v "hash" ^| findstr /v "CertUtil"') do (
        set "hash=%%h"
        set "hash=!hash: =!"
        
        :: Записываем хэш и путь
        echo !hash! ^| "!fullpath!" >> "%HASH_FILE%"
    )
)

:: Сортируем и ищем дубликаты
echo. >> "%OUTPUT%"
echo Результат поиска: >> "%OUTPUT%"
echo ---------------------------------------- >> "%OUTPUT%"

set "last_hash="
set "first_file="

for /f "tokens=1,* delims=|" %%a in ('sort "%HASH_FILE%"') do (
    set "current_hash=%%a"
    set "current_file=%%b"
    
    if "!current_hash!"=="!last_hash!" (
        :: Дубликат найден
        echo [ДУБЛИКАТ] !current_hash! >> "%OUTPUT%"
        echo    %first_file% >> "%OUTPUT%"
        echo    !current_file! >> "%OUTPUT%"
        echo. >> "%OUTPUT%"
    ) else (
        set "last_hash=!current_hash!"
        set "first_file=!current_file!"
    )
)

del "%HASH_FILE%" 2>nul

echo. >> "%OUTPUT%"
echo ══════════════════════════════════════════════════════════════════════════════ >> "%OUTPUT%"
echo Отчёт: %OUTPUT%

echo.
echo ✅ Готово! Отчёт сохранён: %OUTPUT%
pause