# Script pour importer des utilisateurs depuis un fichier Excel
# Usage: .\importer-utilisateurs-excel.ps1 -FilePath "chemin\vers\fichier.xlsx"

param(
    [Parameter(Mandatory=$true)]
    [string]$FilePath,
    
    [Parameter(Mandatory=$false)]
    [ValidateSet("excel", "csv")]
    [string]$Format = "excel"
)

Write-Host "========================================" -ForegroundColor Cyan
Write-Host "  Import Utilisateurs Excel - TARL" -ForegroundColor Cyan
Write-Host "========================================" -ForegroundColor Cyan
Write-Host ""

# Vérifier que le fichier existe
if (-not (Test-Path $FilePath)) {
    Write-Host "❌ ERREUR: Le fichier '$FilePath' n'existe pas" -ForegroundColor Red
    Write-Host ""
    Write-Host "💡 Pour télécharger un template, utilisez:" -ForegroundColor Yellow
    Write-Host "   .\telecharger-template-excel.ps1 -Role STUDENT" -ForegroundColor White
    exit 1
}

$fileInfo = Get-Item $FilePath
Write-Host "📄 Fichier à importer:" -ForegroundColor Cyan
Write-Host "   Nom: $($fileInfo.Name)" -ForegroundColor White
Write-Host "   Chemin: $($fileInfo.FullName)" -ForegroundColor Gray
Write-Host "   Taille: $($fileInfo.Length) octets" -ForegroundColor Gray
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
Write-Host "⚠️  ATTENTION: L'import va créer de nouveaux utilisateurs dans la base de données" -ForegroundColor Yellow
$confirmation = Read-Host "Voulez-vous continuer? (O/N)"

if ($confirmation -ne "O" -and $confirmation -ne "o") {
    Write-Host "❌ Import annulé" -ForegroundColor Red
    exit 0
}

Write-Host ""
Write-Host "📤 Import en cours..." -ForegroundColor Yellow

try {
    # Préparer la requête multipart/form-data
    $uri = "http://localhost:8081/api/users/public/import"
    
    $form = @{
        file = Get-Item -Path $FilePath
        format = $Format
    }
    
    Write-Host "   Envoi du fichier au serveur..." -ForegroundColor Gray
    
    $response = Invoke-WebRequest -Uri $uri -Method Post -Form $form -ErrorAction Stop
    
    # Parser la réponse JSON
    $result = $response.Content | ConvertFrom-Json
    
    Write-Host ""
    Write-Host "========================================" -ForegroundColor Green
    Write-Host "✅ IMPORT RÉUSSI!" -ForegroundColor Green
    Write-Host "========================================" -ForegroundColor Green
    Write-Host ""
    Write-Host "📊 RÉSULTATS:" -ForegroundColor Cyan
    Write-Host "   Message: $($result.message)" -ForegroundColor White
    Write-Host "   Nombre d'utilisateurs importés: $($result.count)" -ForegroundColor Green
    Write-Host ""
    
    if ($result.count -gt 0) {
        Write-Host "👥 UTILISATEURS CRÉÉS:" -ForegroundColor Cyan
        foreach ($user in $result.users) {
            Write-Host "   ✓ $($user.email) ($($user.role))" -ForegroundColor Gray
        }
        Write-Host ""
    }
    
    Write-Host "📝 PROCHAINES ÉTAPES:" -ForegroundColor Yellow
    Write-Host "   1. Vérifiez les utilisateurs importés dans l'interface web" -ForegroundColor White
    Write-Host "   2. Ou utilisez: .\afficher-users.ps1" -ForegroundColor White
    Write-Host ""
    
} catch {
    Write-Host ""
    Write-Host "❌ ERREUR lors de l'import:" -ForegroundColor Red
    
    if ($_.Exception.Response) {
        $reader = New-Object System.IO.StreamReader($_.Exception.Response.GetResponseStream())
        $errorBody = $reader.ReadToEnd()
        
        try {
            $errorJson = $errorBody | ConvertFrom-Json
            Write-Host "   $($errorJson.error)" -ForegroundColor Red
        } catch {
            Write-Host "   $errorBody" -ForegroundColor Red
        }
    } else {
        Write-Host "   $($_.Exception.Message)" -ForegroundColor Red
    }
    
    Write-Host ""
    Write-Host "💡 CONSEILS:" -ForegroundColor Yellow
    Write-Host "   - Vérifiez que le fichier est bien formaté" -ForegroundColor White
    Write-Host "   - Assurez-vous que les emails sont uniques" -ForegroundColor White
    Write-Host "   - Vérifiez les classes (CE1 à CE6 uniquement)" -ForegroundColor White
    Write-Host "   - Format de date: YYYY-MM-DD (ex: 2015-03-15)" -ForegroundColor White
    Write-Host ""
    exit 1
}

Write-Host "========================================" -ForegroundColor Cyan

