@echo off
chcp 65001 >nul
title KinitoPET - Русификатор (установка)
setlocal EnableDelayedExpansion

set "HERE=%~dp0"
set "SRC=%HERE%KinitoPET.pck"
set "EXTRASRC=%HERE%extra_ru"
set "GAME=C:\Program Files (x86)\Steam\steamapps\common\KinitoPET\KinitoPET"

rem --- запрос прав администратора, если их нет ---
net session >nul 2>&1
if %errorlevel% neq 0 (
    echo Запрос прав администратора...
    powershell -NoProfile -Command "Start-Process -FilePath '%~f0' -Verb RunAs"
    exit /b
)

if not exist "%SRC%" (
    echo [ОШИБКА] Рядом со скриптом не найден файл KinitoPET.pck
    pause
    exit /b 1
)

if not exist "%GAME%\KinitoPET.exe" (
    echo Не удалось найти игру по стандартному пути Steam.
    set /p "GAME=Введите папку с игрой (где лежит KinitoPET.exe): "
)

if not exist "%GAME%\KinitoPET.exe" (
    echo [ОШИБКА] В указанной папке нет KinitoPET.exe
    pause
    exit /b 1
)

if not exist "%GAME%\KinitoPET.pck.bak" (
    echo Резервная копия оригинального KinitoPET.pck...
    copy /Y "%GAME%\KinitoPET.pck" "%GAME%\KinitoPET.pck.bak" >nul
    if errorlevel 1 (
        echo [ОШИБКА] Не удалось создать резервную копию.
        pause
        exit /b 1
    )
)

echo Установка русификатора...
copy /Y "%SRC%" "%GAME%\KinitoPET.pck" >nul
if errorlevel 1 (
    echo [ОШИБКА] Не удалось скопировать KinitoPET.pck. Запустите скрипт от имени администратора.
    pause
    exit /b 1
)

if not exist "%EXTRASRC%" (
    echo [ПРЕДУПРЕЖДЕНИЕ] Папка extra_ru не найдена — дополнительные файлы не установлены.
    goto done
)

for %%F in ("readme.html" "run.vbs" "extra\msg1.vbs" "extra\msg2.vbs" "extra\article.png" "extra\v2.file" "extra\lense\lense.exe" "extra\v1.file") do (
    set "REL=%%~F"
    set "DST=%GAME%\!REL!"
    set "SRCF=%EXTRASRC%\!REL!"
    if exist "!SRCF!" (
        if exist "!DST!" (
            if not exist "!DST!.ru_bak" copy /Y "!DST!" "!DST!.ru_bak" >nul
        )
        for %%D in ("!DST!") do if not exist "%%~dpD" mkdir "%%~dpD" >nul
        copy /Y "!SRCF!" "!DST!" >nul
        if errorlevel 1 (
            echo [ОШИБКА] Не удалось скопировать !REL!
        ) else (
            echo   обновлено: !REL!
        )
    ) else (
        echo [ПРЕДУПРЕЖДЕНИЕ] В патче отсутствует !REL!
    )
)
:done
echo Установка завершена. Русификатор установлен. Запустите KinitoPET из Steam.
pause
