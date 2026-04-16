@echo off
chcp 65001 >nul
setlocal enabledelayedexpansion

cls
echo ╔════════════════════════════════════════════════════════════════════════════╗
echo ║                        ОБНОВЛЕНИЕ ВЕРСИИ ПРОЕКТА                           ║
echo ╚════════════════════════════════════════════════════════════════════════════╝
echo.

set /p "PROJECT_DIR=Введите путь к корню проекта: "
set "PROJECT_DIR=%PROJECT_DIR:"=%"

if not exist "%PROJECT_DIR%" (echo [ОШИБКА] Папка не найдена! & pause & exit /b)

echo.
echo Текущая версия (найдена в version.txt):
if exist "%PROJECT_DIR%\version.txt" (
    type "%PROJECT_DIR%\version.txt" | findstr /i "v[0-9]" 
) else (
    echo (version.txt не найден)
)

echo.
set /p "NEW_VERSION=Введите НОВУЮ версию (например v1.0.0): "

:: Обновляем version.txt
if exist "%PROJECT_DIR%\version.txt" (
    echo %NEW_VERSION% - %DATE% > "%PROJECT_DIR%\version.txt"
    echo ✅ Обновлён: version.txt
) else (
    echo %NEW_VERSION% - %DATE% > "%PROJECT_DIR%\version.txt"
    echo ✅ Создан: version.txt
)

:: Обновляем README.md (если есть)
if exist "%PROJECT_DIR%\README.md" (
    powershell -command "(Get-Content '%PROJECT_DIR%\README.md') -replace 'v\d+\.\d+\.\d+', '%NEW_VERSION%' | Set-Content '%PROJECT_DIR%\README.md'"
    echo ✅ Обновлён: README.md
)

echo.
echo Готово! Новая версия: %NEW_VERSION%
pause