@echo off
echo ========================================
echo  Olympo QR - Instalacion de Proyecto Test
echo ========================================
echo.

cd C:\Users\ALIENWARE\Desktop

echo [1/8] Creando proyecto Laravel...
call composer create-project laravel/laravel olympo-qr-test --prefer-dist

cd olympo-qr-test

echo.
echo [2/8] Instalando Filament...
call composer require filament/filament:"^3.0"

echo.
echo [3/8] Instalando Filament Panel...
call php artisan filament:install --panels

echo.
echo [4/8] Configurando SQLite...
echo DB_CONNECTION=sqlite > .env.temp
type .env | findstr /v "DB_CONNECTION DB_HOST DB_PORT DB_DATABASE DB_USERNAME DB_PASSWORD" >> .env.temp
move /y .env.temp .env

echo.
echo [5/8] Creando base de datos...
type nul > database\database.sqlite
call php artisan migrate --force

echo.
echo [6/8] Agregando repositorio local de Olympo QR...
powershell -Command "(Get-Content composer.json) -replace '\"require\": \{', '\"repositories\": [{\"type\": \"path\", \"url\": \"../olympo-qr\"}],\n    \"require\": {' | Set-Content composer.json"

echo.
echo [7/8] Instalando Olympo QR...
call composer require olympo/qr

echo.
echo [8/8] Creando usuario admin...
echo.
call php artisan make:filament-user

echo.
echo ========================================
echo  Instalacion Completada!
echo ========================================
echo.
echo Para iniciar el servidor:
echo   cd olympo-qr-test
echo   php artisan serve
echo.
echo Visita: http://localhost:8000/admin
echo.
pause
