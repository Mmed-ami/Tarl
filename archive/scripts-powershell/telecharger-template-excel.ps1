# Script pour télécharger un template Excel pour l'import d'utilisateurs
# Usage: .\telecharger-template-excel.ps1 -Role STUDENT

param(
    [Parameter(Mandatory=$false)]
    [ValidateSet("STUDENT", "TEACHER", "ADMIN")]
    [string]$Role = "STUDENT"
)

Write-Host "========================================" -ForegroundColor Cyan
Write-Host "  Téléchargement Template Excel - TARL" -ForegroundColor Cyan
Write-Host "========================================" -ForegroundColor Cyan
Write-Host ""

$apiUrl = "http://localhost:8081/api/users/public/template?role=$Role"
$outputFile = "template_import_$($Role.ToLower())_$(Get-Date -Format 'yyyyMMdd_HHmmss').xlsx"

Write-Host "📥 Téléchargement du template pour le rôle: $Role" -ForegroundColor Yellow
Write-Host "   URL: $apiUrl" -ForegroundColor Gray
Write-Host ""

try {
    # Vérifier que le service est accessible
    Write-Host "🔍 Vérification du service..." -ForegroundColor Yellow
    $healthCheck = Invoke-WebRequest -Uri "http://localhost:8081/api/auth/health" -Method Get -ErrorAction SilentlyContinue
    
    if ($healthCheck.StatusCode -eq 200) {
        Write-Host "✅ Service accessible" -ForegroundColor Green
    }
} catch {
    Write-Host "❌ ERREUR: Le service auth-service n'est pas accessible sur le port 8081" -ForegroundColor Red
    Write-Host "   Assurez-vous que le backend est démarré." -ForegroundColor Yellow
    Write-Host ""
    Write-Host "Pour démarrer le backend, exécutez:" -ForegroundColor Cyan
    Write-Host "   cd backend\auth-service" -ForegroundColor White
    Write-Host "   mvn spring-boot:run" -ForegroundColor White
    exit 1
}

Write-Host ""
Write-Host "📥 Téléchargement en cours..." -ForegroundColor Yellow

try {
    Invoke-WebRequest -Uri $apiUrl -OutFile $outputFile -ErrorAction Stop
    
    Write-Host ""
    Write-Host "========================================" -ForegroundColor Green
    Write-Host "✅ TÉLÉCHARGEMENT RÉUSSI!" -ForegroundColor Green
    Write-Host "========================================" -ForegroundColor Green
    Write-Host ""
    Write-Host "📄 Fichier créé: $outputFile" -ForegroundColor Cyan
    Write-Host "   Taille: $((Get-Item $outputFile).Length) octets" -ForegroundColor Gray
    Write-Host ""
    Write-Host "📝 PROCHAINES ÉTAPES:" -ForegroundColor Yellow
    Write-Host "   1. Ouvrez le fichier $outputFile dans Excel" -ForegroundColor White
    Write-Host "   2. Remplissez les lignes avec vos utilisateurs" -ForegroundColor White
    Write-Host "   3. Sauvegardez le fichier" -ForegroundColor White
    Write-Host "   4. Importez-le avec: .\importer-utilisateurs-excel.ps1 -FilePath $outputFile" -ForegroundColor White
    Write-Host ""
    
    # Ouvrir le fichier automatiquement
    $openFile = Read-Host "Voulez-vous ouvrir le fichier maintenant? (O/N)"
    if ($openFile -eq "O" -or $openFile -eq "o") {
        Start-Process $outputFile
        Write-Host "✅ Fichier ouvert dans Excel" -ForegroundColor Green
    }
    
} catch {
    Write-Host ""
    Write-Host "❌ ERREUR lors du téléchargement:" -ForegroundColor Red
    Write-Host "   $($_.Exception.Message)" -ForegroundColor Red
    Write-Host ""
    exit 1
}

Write-Host ""
Write-Host "========================================" -ForegroundColor Cyan

