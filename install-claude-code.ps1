# Install Node.js and Claude Code - Run as Administrator (Right-click -> Run with PowerShell)
# התקנת Node.js ו-Claude Code - להריץ כמנהל

$ErrorActionPreference = "Stop"

Write-Host "Installing Node.js LTS via Chocolatey..." -ForegroundColor Cyan
& "C:\ProgramData\chocolatey\bin\choco.exe" install nodejs-lts -y
if ($LASTEXITCODE -ne 0) { exit $LASTEXITCODE }

# Refresh PATH for this session
$env:Path = [System.Environment]::GetEnvironmentVariable("Path","Machine") + ";" + [System.Environment]::GetEnvironmentVariable("Path","User")

Write-Host "`nInstalling Claude Code globally..." -ForegroundColor Cyan
npm install -g @anthropic-ai/claude-code
if ($LASTEXITCODE -ne 0) { exit $LASTEXITCODE }

Write-Host "`nDone. Close and reopen Cursor to use 'claude' command." -ForegroundColor Green
