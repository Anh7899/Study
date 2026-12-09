@echo off
cd /d "%~dp0"
where php >nul 2>nul
if errorlevel 1 (
  if exist "C:\xampp\php\php.exe" (
    start "" "http://127.0.0.1:8000/"
    "C:\xampp\php\php.exe" -S 127.0.0.1:8000
  ) else (
    echo PHP not found. Install PHP 8+ or XAMPP first.
    pause
  )
) else (
  start "" "http://127.0.0.1:8000/"
  php -S 127.0.0.1:8000
)
