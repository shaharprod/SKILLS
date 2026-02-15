@echo off
:: Request admin and run install script - double-click this file
:: בקשת הרשאות מנהל והרצת ההתקנה - להריץ בלחיצה כפולה

net session >nul 2>&1 || (
    powershell -Command "Start-Process powershell -ArgumentList '-ExecutionPolicy Bypass -File \"%~dp0install-claude-code.ps1\"' -Verb RunAs"
    exit /b
)

powershell -ExecutionPolicy Bypass -File "%~dp0install-claude-code.ps1"
pause
