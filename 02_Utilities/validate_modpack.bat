@echo off
chcp 65001 >nul
setlocal enabledelayedexpansion

cls
echo ╔════════════════════════════════════════════════════════════════════════════╗
echo ║                       ПРОВЕРКА ЦЕЛОСТНОСТИ МОДПАКА                          ║
echo ╚════════════════════════════════════════════════════════════════════════════╝
echo.

set /p "MODPACK_ROOT=Введите путь к корню проекта (где Mods, config, version.txt): "
set "MODPACK_ROOT=%MODPACK_ROOT:"=%"

if not exist "%MODPACK_ROOT%" (
    echo [ОШИБКА] Папка не найдена!
    pause
    exit /b
)

set "OUTPUT=%MODPACK_ROOT%\validation_%DATE:~6,4%-%DATE:~3,2%-%DATE:~0,2%.txt"
set "ERRORS=0"
set "WARNINGS=0"

(
    echo ╔════════════════════════════════════════════════════════════════════════════╗
    echo ║                        ПРОВЕРКА ЦЕЛОСТНОСТИ МОДПАКА                         ║
    echo ╚════════════════════════════════════════════════════════════════════════════╝
    echo.
    echo 📁 Корень: %MODPACK_ROOT%
    echo.
    echo ══════════════════════════════════════════════════════════════════════════════
    echo.
) > "%OUTPUT%"

:: Проверка version.txt
echo 📄 Проверка version.txt... >> "%OUTPUT%"
if exist "%MODPACK_ROOT%\version.txt" (
    echo ✅ version.txt найден >> "%OUTPUT%"
) else (
    echo ❌ version.txt ОТСУТСТВУЕТ! >> "%OUTPUT%"
    set /a ERRORS+=1
)
echo. >> "%OUTPUT%"

:: Проверка папки Mods
echo 📁 Проверка папки Mods... >> "%OUTPUT%"
if exist "%MODPACK_ROOT%\Mods" (
    echo ✅ Mods найден >> "%OUTPUT%"
    
    :: Проверка на пустые категории
    echo    Проверка категорий на пустоту... >> "%OUTPUT%"
    for /d %%d in ("%MODPACK_ROOT%\Mods\??_*") do (
        set "empty=1"
        for %%f in ("%%d\*.jar") do set "empty=0"
        if !empty! equ 1 (
            echo    ⚠️ Пустая категория: %%~nxd >> "%OUTPUT%"
            set /a WARNINGS+=1
        )
    )
) else (
    echo ❌ Папка Mods ОТСУТСТВУЕТ! >> "%OUTPUT%"
    set /a ERRORS+=1
)
echo. >> "%OUTPUT%"

:: Проверка папки config
echo 📁 Проверка папки config... >> "%OUTPUT%"
if exist "%MODPACK_ROOT%\config" (
    echo ✅ config найден >> "%OUTPUT%"
) else (
    echo ⚠️ config не найден (не критично) >> "%OUTPUT%"
    set /a WARNINGS+=1
)
echo. >> "%OUTPUT%"

:: Проверка наличия jar файлов
echo 📦 Проверка наличия модов... >> "%OUTPUT%"
set "jar_count=0"
for /r "%MODPACK_ROOT%\Mods" %%f in (*.jar) do set /a jar_count+=1

if %jar_count% gtr 0 (
    echo ✅ Найдено модов: %jar_count% >> "%OUTPUT%"
) else (
    echo ❌ Моды не найдены! >> "%OUTPUT%"
    set /a ERRORS+=1
)
echo. >> "%OUTPUT%"

:: Итог
echo ══════════════════════════════════════════════════════════════════════════════ >> "%OUTPUT%"
echo 📊 РЕЗУЛЬТАТ: >> "%OUTPUT%"
echo    Ошибки: %ERRORS% >> "%OUTPUT%"
echo    Предупреждения: %WARNINGS% >> "%OUTPUT%"
echo. >> "%OUTPUT%"

if %ERRORS% equ 0 (
    echo ✅ Модпак валиден! >> "%OUTPUT%"
) else (
    echo ❌ Модпак содержит ошибки, требуется исправление! >> "%OUTPUT%"
)

echo. >> "%OUTPUT%"
echo Отчёт: %OUTPUT%

echo.
echo ✅ Готово! Отчёт сохранён: %OUTPUT%
if %ERRORS% gtr 0 echo ⚠️ Обнаружены ошибки! Исправь их перед релизом.
pause