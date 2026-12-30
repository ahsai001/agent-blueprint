# ==============================================================================
# install.ps1: Windows Installer for agent-blueprint
# Adds the repo directory to User PATH so `agent-init` can be run from any folder
# ==============================================================================

$RepoDir = Split-Path -Parent $MyInvocation.MyCommand.Path

Write-Host "🔧 Installing agent-blueprint on Windows..." -ForegroundColor Cyan

# Get current User PATH
$UserPath = [Environment]::GetEnvironmentVariable("Path", [EnvironmentVariableTarget]::User)

if ($UserPath -split ";" -contains $RepoDir) {
    Write-Host "✅ Repository directory is already in User PATH:" -ForegroundColor Green
    Write-Host "   $RepoDir" -ForegroundColor White
} else {
    $NewPath = $UserPath.TrimEnd(";") + ";" + $RepoDir
    [Environment]::SetEnvironmentVariable("Path", $NewPath, [EnvironmentVariableTarget]::User)
    Write-Host "✅ Successfully added repository to User PATH:" -ForegroundColor Green
    Write-Host "   $RepoDir" -ForegroundColor White
    Write-Host "ℹ️  Open a new PowerShell / Terminal window for PATH changes to take effect." -ForegroundColor Yellow
}

Write-Host ""
Write-Host "Once a new terminal is opened, you can run the following commands in any project folder:" -ForegroundColor White
Write-Host "  agent-init" -ForegroundColor Green
Write-Host "  agent-init -ProfileName flutter" -ForegroundColor Green
