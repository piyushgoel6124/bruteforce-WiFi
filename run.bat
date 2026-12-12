
@echo off
:: Request administrator privileges
net session >nul 2>&1
if %errorlevel% neq 0 (
    echo Requesting administrator privileges...
    powershell -Command "Start-Process '%~f0' -Verb RunAs"
    exit /b
)

:: Run PowerShell commands
powershell.exe -NoProfile -ExecutionPolicy Bypass -Command ^
    "Set-ExecutionPolicy -ExecutionPolicy Bypass -Scope Process -Force; Get-NetAdapter | Where-Object {$_.MediaType -eq 'Native 802.11'}; powershell -ExecutionPolicy Bypass -File .\bruteforce-WiFi.ps1'"

pause
