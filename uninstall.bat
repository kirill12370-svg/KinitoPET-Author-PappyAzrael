@echo off
chcp 65001 >nul
title KinitoPET - Русификатор (удаление)
setlocal EnableDelayedExpansion

set "GAME=C:\Program Files (x86)\Steam\steamapps\common\KinitoPET\KinitoPET"

rem --- запрос прав администратора, если их нет ---
net session >nul 2>&1
if %errorlevel% neq 0 (
    powershell -NoProfile -Command "Start-Process -FilePath '%~f0' -Verb RunAs"
    exit /b
)

if not exist "%GAME%\KinitoPET.exe" (
    set /p "GAME=Введите папку с игрой (где лежит KinitoPET.exe): "
)

if not exist "%GAME%\KinitoPET.pck.bak" (
    echo Резервная копия не найдена.
    echo Восстановить оригинал можно в Steam: Свойства игры - Проверить целостность файлов.
    pause
    exit /b 1
)

copy /Y "%GAME%\KinitoPET.pck.bak" "%GAME%\KinitoPET.pck" >nul
if errorlevel 1 (
    echo [ОШИБКА] Не удалось восстановить KinitoPET.pck. Запустите скрипт от имени администратора.
    pause
    exit /b 1
)
del "%GAME%\KinitoPET.pck.bak"

for %%F in ("readme.html" "run.vbs" "extra\msg1.vbs" "extra\msg2.vbs" "extra\article.png" "extra\v2.file" "extra\lense\lense.exe" "extra\v1.file") do (
    set "REL=%%~F"
    set "DST=%GAME%\!REL!"
    if exist "!DST!.ru_bak" (
        copy /Y "!DST!.ru_bak" "!DST!" >nul
        del "!DST!.ru_bak"
        echo   восстановлено: !REL!
    ) else (
        if exist "!DST!" (
            if "!REL!"=="extra\v2.file" del "!DST!" >nul
            echo   пропущено - нет резервной копии: !REL!
        )
    )
)

echo Удаление завершено. Оригинальные файлы KinitoPET восстановлены.
pause
