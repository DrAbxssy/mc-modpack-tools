@echo off
chcp 65001 >nul
setlocal enabledelayedexpansion

:: Проверяем, перетащили ли папку
if "%~1"=="" (
    cls
    echo ================================================
    echo    УДАЛЕНИЕ ДУБЛИКАТОВ МОДОВ В ПАПКЕ
    echo ================================================
    echo.
    echo Перетащи папку на этот файл и нажми Enter
    echo.
    pause
    exit
)

set "WORK_DIR=%~1"
set "WORK_DIR=%WORK_DIR:"=%"

:: Убираем слеш в конце если есть
if "%WORK_DIR:~-1%"=="\" set "WORK_DIR=%WORK_DIR:~0,-1%"

cls
echo ================================================
echo    ОБРАБОТКА: %WORK_DIR%
echo ================================================
echo.

:: Проверяем, существует ли папка
if not exist "%WORK_DIR%" (
    echo [ОШИБКА] Папка не найдена!
    pause
    exit
)

:: Создаём лог
set "LOG=%WORK_DIR%\deleted_duplicates.txt"
echo Удалённые дубликаты > "%LOG%"
echo =================== >> "%LOG%"
echo. >> "%LOG%"

set "DELETED=0"

:: Проходим по всем jar файлам в папке и подпапках
for /r "%WORK_DIR%" %%F in (*.jar) do (
    set "filename=%%~nxF"
    set "fullpath=%%F"
    
    :: Ищем все файлы с таким же именем во всей целевой папке
    set "first=1"
    for /f "delims=" %%A in ('dir /s /b "%WORK_DIR%\!filename!" 2^>nul') do (
        if !first!==1 (
            :: Первый найденный — пропускаем (оставляем)
            set "first=0"
        ) else (
            :: Это дубликат — удаляем
            echo [УДАЛЁН] %%A >> "%LOG%"
            echo [УДАЛЁН] %%A
            del /f /q "%%A" 2>nul
            if not errorlevel 1 (
                set /a DELETED+=1
            )
        )
    )
)

echo.
echo ================================================
echo    ГОТОВО!
echo    Удалено дубликатов: %DELETED%
echo    Лог: %LOG%
echo ================================================
echo.
pause