# Script pour créer un raccourci sur le bureau
$desktopPath = [Environment]::GetFolderPath("Desktop")
$projectPath = Get-Location
$scriptPath = Join-Path $projectPath "demarrage-simple.bat"

# Créer l'objet raccourci
$WshShell = New-Object -comObject WScript.Shell
$shortcut = $WshShell.CreateShortcut("$desktopPath\🚀 Démarrer TARL.lnk")
$shortcut.TargetPath = $scriptPath
$shortcut.WorkingDirectory = $projectPath
$shortcut.Description = "Démarrer la Plateforme TARL"
$shortcut.IconLocation = "shell32.dll,25"  # Icône de démarrage
$shortcut.Save()

Write-Host "✅ Raccourci créé sur le bureau !" -ForegroundColor Green
Write-Host ""
Write-Host "🎯 Maintenant vous pouvez :" -ForegroundColor White
Write-Host "   • Double-cliquer sur '🚀 Démarrer TARL' sur votre bureau" -ForegroundColor Gray
Write-Host "   • L'application se lancera automatiquement" -ForegroundColor Gray
Write-Host ""
