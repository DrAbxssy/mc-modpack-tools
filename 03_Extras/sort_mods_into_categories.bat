@echo off
chcp 65001 >nul
setlocal enabledelayedexpansion

cls
echo ╔════════════════════════════════════════════════════════════════════════════╗
echo ║                   РАСПРЕДЕЛЕНИЕ МОДОВ ПО КАТЕГОРИЯМ                        ║
echo ╚════════════════════════════════════════════════════════════════════════════╝
echo.

set /p "MODS_DIR=Введите путь к папке Mods (где лежат категории): "
set "MODS_DIR=%MODS_DIR:"=%"

if not exist "%MODS_DIR%" (echo [ОШИБКА] Папка не найдена! & pause & exit /b)

:: Временная папка для новых модов
set "NEW_MODS_DIR=%MODS_DIR%\__new_mods"
if not exist "%NEW_MODS_DIR%" mkdir "%NEW_MODS_DIR%"

echo.
echo 📥 Перемести новые .jar файлы в папку: %NEW_MODS_DIR%
echo 📂 Нажми Enter, когда добавишь файлы...
pause >nul

:: Показываем категории
echo.
echo Доступные категории:
set "cat_num=0"
for /d %%D in ("%MODS_DIR%\??_*") do (
    set /a cat_num+=1
    echo   !cat_num!. %%~nxD
    set "cat_!cat_num!=%%~nxD"
)
echo.

:: Выбор категории для распределения
:ask_cat
set /p "CAT_NUM=Введи НОМЕР категории, куда сортируем моды: "
if %CAT_NUM% lss 1 goto :ask_cat
if %CAT_NUM% gtr %cat_num% goto :ask_cat

set "TARGET_CAT=!cat_%CAT_NUM%!"

:: Перемещаем
for %%f in ("%NEW_MODS_DIR%\*.jar") do (
    move "%%f" "%MODS_DIR%\%TARGET_CAT%\" >nul
    echo Перемещён: %%~nxf → %TARGET_CAT%
)

rmdir "%NEW_MODS_DIR%" 2>nul
echo.
echo ✅ Готово! Моды перемещены в категорию %TARGET_CAT%
pause