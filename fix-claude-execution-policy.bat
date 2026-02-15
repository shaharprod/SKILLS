@echo off
:: Set PowerShell execution policy so 'claude' works. Run once (double-click), approve UAC.
:: הגדרת מדיניות הרצה כדי ש-claude יעבוד. להריץ פעם אחת, לאשר UAC.

net session >nul 2>&1 || (
    powershell -Command "Start-Process powershell -ArgumentList '-NoProfile -ExecutionPolicy Bypass -Command \"Set-ExecutionPolicy -ExecutionPolicy RemoteSigned -Scope LocalMachine -Force\"' -Verb RunAs"
    exit /b
)

powershell -NoProfile -ExecutionPolicy Bypass -Command "Set-ExecutionPolicy -ExecutionPolicy RemoteSigned -Scope LocalMachine -Force"
echo Done. You can now use: claude
pause
