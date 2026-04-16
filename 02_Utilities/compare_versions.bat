@echo off
chcp 65001 >nul
setlocal enabledelayedexpansion

cls
echo ╔════════════════════════════════════════════════════════════════════════════╗
echo ║                     СРАВНЕНИЕ ДВУХ ВЕРСИЙ СБОРКИ                           ║
echo ╚════════════════════════════════════════════════════════════════════════════╝
echo.

set /p "OLD_DIR=Введите путь к СТАРОЙ версии (v0.1): "
set /p "NEW_DIR=Введите путь к НОВОЙ версии (v0.2): "

set "OLD_DIR=%OLD_DIR:"=%"
set "NEW_DIR=%NEW_DIR:"=%"

if not exist "%OLD_DIR%" (echo [ОШИБКА] Папка не найдена: %OLD_DIR% & pause & exit /b)
if not exist "%NEW_DIR%" (echo [ОШИБКА] Папка не найдена: %NEW_DIR% & pause & exit /b)

set "OLD_LIST=%TEMP%\old.txt"
set "NEW_LIST=%TEMP%\new.txt"
set "OUTPUT=version_diff_%DATE:~6,4%-%DATE:~3,2%-%DATE:~0,2%.txt"

dir /b "%OLD_DIR%\*.jar" 2>nul > "%OLD_LIST%"
dir /b "%NEW_DIR%\*.jar" 2>nul > "%NEW_LIST%"

(
    echo ╔════════════════════════════════════════════════════════════════════════════╗
    echo ║                     РЕЗУЛЬТАТ СРАВНЕНИЯ ВЕРСИЙ                             ║
    echo ╚════════════════════════════════════════════════════════════════════════════╝
    echo.
    echo 📁 Старая: %OLD_DIR%
    echo 📁 Новая: %NEW_DIR%
    echo.
) > "%OUTPUT%"

:: Добавленные
echo ✅ ДОБАВЛЕННЫЕ: >> "%OUTPUT%"
for /f %%f in ('type "%NEW_LIST%"') do (
    findstr /x /c:"%%f" "%OLD_LIST%" >nul || echo    + %%f >> "%OUTPUT%"
)

:: Удалённые
echo. >> "%OUTPUT%"
echo ❌ УДАЛЁННЫЕ: >> "%OUTPUT%"
for /f %%f in ('type "%OLD_LIST%"') do (
    findstr /x /c:"%%f" "%NEW_LIST%" >nul || echo    - %%f >> "%OUTPUT%"
)

del "%OLD_LIST%" "%NEW_LIST%" 2>nul

echo. >> "%OUTPUT%"
echo ══════════════════════════════════════════════════════════════════════════════ >> "%OUTPUT%"
echo Отчёт: %OUTPUT%

start notepad "%OUTPUT%"
pause