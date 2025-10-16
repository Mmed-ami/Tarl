# Script pour exporter des utilisateurs vers un fichier Excel
# Usage: .\exporter-utilisateurs-excel.ps1 -Role STUDENT -Format excel

param(
    [Parameter(Mandatory=$false)]
    [ValidateSet("STUDENT", "TEACHER", "ADMIN", "ALL")]
    [string]$Role = "ALL",
    
    [Parameter(Mandatory=$false)]
    [ValidateSet("excel", "csv")]
    [string]$Format = "excel"
)

Write-Host "========================================" -ForegroundColor Cyan
Write-Host "  Export Utilisateurs Excel - TARL" -ForegroundColor Cyan
Write-Host "========================================" -ForegroundColor Cyan
Write-Host ""

# Construire l'URL
$baseUrl = "http://localhost:8081/api/users/public/export?format=$Format"
if ($Role -ne "ALL") {
    $baseUrl += "&role=$Role"
}

# Nom du fichier de sortie
$extension = if ($Format -eq "excel") { "xlsx" } else { "csv" }
$roleLabel = if ($Role -eq "ALL") { "tous" } else { $Role.ToLower() }
$outputFile = "export_$($roleLabel)_$(Get-Date -Format 'yyyyMMdd_HHmmss').$extension"

Write-Host "📊 Configuration de l'export:" -ForegroundColor Cyan
Write-Host "   Rôle: $Role" -ForegroundColor White
Write-Host "   Format: $Format" -ForegroundColor White
Write-Host "   Fichier de sortie: $outputFile" -ForegroundColor White
Write-Host ""

# Vérifier que le service est accessible
Write-Host "🔍 Vérification du service..." -ForegroundColor Yellow
try {
    $healthCheck = Invoke-WebRequest -Uri "http://localhost:8081/api/auth/health" -Method Get -ErrorAction SilentlyContinue
    if ($healthCheck.StatusCode -eq 200) {
        Write-Host "✅ Service auth-service accessible" -ForegroundColor Green
    }
} catch {
    Write-Host "❌ ERREUR: Le service auth-service n'est pas accessible" -ForegroundColor Red
    Write-Host "   Démarrez le backend avec: cd backend\auth-service && mvn spring-boot:run" -ForegroundColor Yellow
    exit 1
}

Write-Host ""
Write-Host "📥 Export en cours..." -ForegroundColor Yellow
Write-Host "   URL: $baseUrl" -ForegroundColor Gray

try {
    Invoke-WebRequest -Uri $baseUrl -OutFile $outputFile -ErrorAction Stop
    
    $fileInfo = Get-Item $outputFile
    
    Write-Host ""
    Write-Host "========================================" -ForegroundColor Green
    Write-Host "✅ EXPORT RÉUSSI!" -ForegroundColor Green
    Write-Host "========================================" -ForegroundColor Green
    Write-Host ""
    Write-Host "📄 Fichier créé:" -ForegroundColor Cyan
    Write-Host "   Nom: $($fileInfo.Name)" -ForegroundColor White
    Write-Host "   Chemin: $($fileInfo.FullName)" -ForegroundColor Gray
    Write-Host "   Taille: $($fileInfo.Length) octets" -ForegroundColor Gray
    Write-Host ""
    
    # Ouvrir le fichier
    $openFile = Read-Host "Voulez-vous ouvrir le fichier maintenant? (O/N)"
    if ($openFile -eq "O" -or $openFile -eq "o") {
        Start-Process $outputFile
        Write-Host "✅ Fichier ouvert" -ForegroundColor Green
    }
    
    Write-Host ""
    Write-Host "💡 Vous pouvez maintenant:" -ForegroundColor Yellow
    Write-Host "   - Analyser les données dans Excel" -ForegroundColor White
    Write-Host "   - Modifier les utilisateurs" -ForegroundColor White
    Write-Host "   - Réimporter après modifications" -ForegroundColor White
    
} catch {
    Write-Host ""
    Write-Host "❌ ERREUR lors de l'export:" -ForegroundColor Red
    Write-Host "   $($_.Exception.Message)" -ForegroundColor Red
    Write-Host ""
    exit 1
}

Write-Host ""
Write-Host "========================================" -ForegroundColor Cyan

