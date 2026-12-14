@echo off
cd /d "%~dp0"

set "LIVRARIA_DB_HOST=127.0.0.1"
set "LIVRARIA_DB_PORT=3306"
set "LIVRARIA_DB_NAME=bookstore"
set "LIVRARIA_DB_USER=root"
set "LIVRARIA_DB_PASSWORD="

echo Iniciando a Livraria...
echo Acesse http://localhost:8000
echo.

"C:\xampp\php\php.exe" -S localhost:8000

pause
