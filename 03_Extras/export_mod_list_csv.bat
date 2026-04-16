@echo off
chcp 65001 >nul
setlocal enabledelayedexpansion

cls
echo ╔════════════════════════════════════════════════════════════════════════════╗
echo ║                     ЭКСПОРТ СПИСКА МОДОВ В CSV                             ║
echo ╚════════════════════════════════════════════════════════════════════════════╝
echo.

set /p "MODS_DIR=Введите путь к папке Mods: "
set "MODS_DIR=%MODS_DIR:"=%"

if not exist "%MODS_DIR%" (
    echo [ОШИБКА] Папка не найдена!
    pause
    exit /b
)

set "OUTPUT=%MODS_DIR%\mods_list_%DATE:~6,4%-%DATE:~3,2%-%DATE:~0,2%.csv"

:: Заголовки CSV
echo "Категория","Имя файла","Версия (если есть)" > "%OUTPUT%"

:: Проходим по всем папкам категорий
for /d %%d in ("%MODS_DIR%\??_*") do (
    set "category=%%~nxd"
    
    for %%f in ("%%d\*.jar") do (
        set "filename=%%~nxf"
        
        :: Пытаемся вытащить версию из имени (цифры с точками)
        set "version="
        for /f "tokens=2 delims=-_" %%v in ("!filename!") do (
            echo %%v | findstr /r "[0-9]*\.[0-9]*" >nul
            if not errorlevel 1 set "version=%%v"
        )
        
        echo "!category!","!filename!","!version!" >> "%OUTPUT%"
    )
)

echo.
echo ✅ CSV создан: %OUTPUT%
echo 📊 Его можно открыть в Excel или Google Sheets
pause