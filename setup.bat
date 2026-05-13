@echo off
setlocal

echo ================================
echo  JellyBoutique - Project Setup
echo ================================

:: Detect mysql path
set MYSQL_BIN=mysql
where mysql >nul 2>&1
if %errorlevel% neq 0 (
    :: Try Laragon
    for /d %%i in ("C:\laragon\bin\mysql\*") do set MYSQL_BIN=%%i\bin\mysql.exe
    :: Try XAMPP
    if not exist "%MYSQL_BIN%" set MYSQL_BIN=C:\xampp\mysql\bin\mysql.exe
    if not exist "%MYSQL_BIN%" (
        echo [ERROR] Khong tim thay mysql. Hay mo terminal cua Laragon hoac them MySQL vao PATH.
        pause
        exit /b 1
    )
)

:: .env
if not exist .env (
    copy .env.example .env
    echo [OK] Tao file .env
) else (
    echo [SKIP] .env da ton tai
)

:: Composer
echo [STEP] Cai PHP dependencies...
composer install --no-interaction
if %errorlevel% neq 0 (
    echo [ERROR] composer install that bai
    pause
    exit /b 1
)

:: App key
php artisan key:generate --ansi

:: Database
echo [STEP] Import database...
"%MYSQL_BIN%" -u root -e "CREATE DATABASE IF NOT EXISTS ruou;"
"%MYSQL_BIN%" -u root ruou < ruou.sql
if %errorlevel% neq 0 (
    echo [ERROR] Import SQL that bai
    pause
    exit /b 1
)
echo [OK] Database da duoc import

:: Storage link
php artisan storage:link 2>nul
echo [OK] Storage link da tao

:: NPM
echo [STEP] Cai Node dependencies...
npm install --silent
echo [STEP] Build assets...
npm run dev

echo.
echo ================================
echo  Hoan tat! Chay: php artisan serve
echo  Truy cap: http://localhost:8000
echo  Admin: admin@gmail.com / 1111
echo ================================
pause
