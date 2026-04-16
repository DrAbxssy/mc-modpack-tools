@echo off
chcp 65001 >nul
setlocal enabledelayedexpansion

cls
echo ╔════════════════════════════════════════════════════════════════════════════╗
echo ║                    СОЗДАНИЕ MANIFEST.JSON (CURSEFORGE)                      ║
echo ╚════════════════════════════════════════════════════════════════════════════╝
echo.

set /p "MODPACK_ROOT=Введите путь к корню проекта: "
set "MODPACK_ROOT=%MODPACK_ROOT:"=%"

if not exist "%MODPACK_ROOT%" (
    echo [ОШИБКА] Папка не найдена!
    pause
    exit /b
)

set /p "MODPACK_NAME=Название модпака: "
set /p "MODPACK_VERSION=Версия (например 1.0.0): "
set /p "MINECRAFT_VERSION=Версия Minecraft (например 1.20.1): "
set /p "FORGE_VERSION=Версия Forge (например 47.2.0): "

set "MANIFEST=%MODPACK_ROOT%\manifest.json"
set "MODS_DIR=%MODPACK_ROOT%\Mods"

(
    echo {
    echo   "minecraft": {
    echo     "version": "%MINECRAFT_VERSION%",
    echo     "modLoaders": [
    echo       {
    echo         "id": "forge-%FORGE_VERSION%",
    echo         "primary": true
    echo       }
    echo     ]
    echo   },
    echo   "manifestType": "minecraftModpack",
    echo   "manifestVersion": 1,
    echo   "name": "%MODPACK_NAME%",
    echo   "version": "%MODPACK_VERSION%",
    echo   "author": "D_AngxL",
    echo   "files": [
) > "%MANIFEST%"

:: Собираем список файлов
set "first=1"
for /r "%MODS_DIR%" %%f in (*.jar) do (
    set "filename=%%~nxf"
    if !first! equ 1 (
        echo     { "projectID": 0, "fileID": 0, "required": true } >> "%MANIFEST%"
        set "first=0"
    ) else (
        echo     ,{ "projectID": 0, "fileID": 0, "required": true } >> "%MANIFEST%"
    )
)

(
    echo   ],
    echo   "overrides": "overrides"
    echo }
) >> "%MANIFEST%"

echo.
echo ✅ Манифест создан: %MANIFEST%
echo.
echo ⚠️ ВНИМАНИЕ: Для реальной загрузки на CurseForge нужно заменить:
echo    - projectID и fileID на реальные ID модов
echo    - Либо использовать экспорт через CurseForge App
echo.
echo 📌 Рекомендация: Лучше экспортировать модпак через CurseForge Launcher
echo    (кнопка "Export Profile") — это автоматически заполнит все ID.
pause