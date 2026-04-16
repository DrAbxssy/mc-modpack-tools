@echo off
chcp 65001 >nul
setlocal enabledelayedexpansion

cls
echo ╔════════════════════════════════════════════════════════════════════════════╗
echo ║                     АВТОМАТИЧЕСКИЙ БЭКАП (РОБОКОПИР)                        ║
echo ╚════════════════════════════════════════════════════════════════════════════╝
echo.

set /p "PROJECT_DIR=Введите путь к папке проекта (например, Mods или MAIN): "
set "PROJECT_DIR=%PROJECT_DIR:"=%"

if not exist "%PROJECT_DIR%" (
    echo [ОШИБКА] Папка не найдена!
    pause
    exit /b
)

set "BACKUP_DIR=C:\Backups\AutoBackups\%~nxPROJECT_DIR%"
set "MONITOR_INTERVAL=60"

echo.
echo ══════════════════════════════════════════════════════════════════════════════
echo   📁 Отслеживается: %PROJECT_DIR%
echo   💾 Бэкап в: %BACKUP_DIR%
echo   ⏱️  Интервал проверки: %MONITOR_INTERVAL% секунд
echo   🔄 Статус: ЗАПУЩЕН (мониторинг активен)
echo   ❌ Для выхода закрой окно или нажми Ctrl+C
echo ══════════════════════════════════════════════════════════════════════════════
echo.

:: Первый бэкап при запуске
echo [%TIME%] Создаю первый бэкап...
xcopy "%PROJECT_DIR%" "%BACKUP_DIR%\Backup_%DATE:~6,4%-%DATE:~3,2%-%DATE:~0,2%_%TIME:~0,2%-%TIME:~3,2%-%TIME:~6,2%\" /E /I /Y >nul

:: Запускаем robocopy в режиме мониторинга
:: /MON:1 = делать бэкап при каждом изменении (1 и более изменений)
robocopy "%PROJECT_DIR%" "%BACKUP_DIR%\Latest" /E /COPY:DAT /MON:1 /R:0 /W:0 /NP /NDL /NJH /NJS

:: Эта строка выполнится, только когда robocopy завершится (обычно при остановке)
echo.
echo [%TIME%] Мониторинг остановлен.
pause