@echo off
chcp 65001 >nul
setlocal enabledelayedexpansion

cls
echo ╔════════════════════════════════════════════════════════════════════════════╗
echo ║                         ГЕНЕРАЦИЯ README.md                                 ║
echo ╚════════════════════════════════════════════════════════════════════════════╝
echo.

set /p "PROJECT_NAME=Название проекта: "
set /p "MODS_DIR=Путь к папке Mods (для списка модов): "

set "MODS_DIR=%MODS_DIR:"=%"
set "README=%MODS_DIR%\..\README.md"

(
    echo # %PROJECT_NAME%
    echo.
    echo **Дата генерации:** %DATE% %TIME%
    echo.
    echo ## 🎮 Описание
    echo [Добавь описание проекта здесь]
    echo.
    echo ## 📦 Список модов
    echo.
) > "%README%"

:: Добавляем список модов по категориям
for /d %%d in ("%MODS_DIR%\??_*") do (
    echo ### %%~nxd >> "%README%"
    echo. >> "%README%"
    echo ``` >> "%README%"
    for %%f in ("%%d\*.jar") do echo %%~nxf >> "%README%"
    echo ``` >> "%README%"
    echo. >> "%README%"
)

echo. >> "%README%"
echo ## 📥 Установка >> "%README%"
echo [Инструкция по установке] >> "%README%"

echo ✅ README.md создан: %README%
start notepad "%README%"
pause