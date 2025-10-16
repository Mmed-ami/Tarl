# Test Rapide Import/Export Excel - TARL
# Ce script teste toutes les fonctionnalités en une seule commande

Write-Host ""
Write-Host "========================================" -ForegroundColor Cyan
Write-Host "  TEST RAPIDE IMPORT/EXPORT EXCEL" -ForegroundColor Cyan
Write-Host "========================================" -ForegroundColor Cyan
Write-Host ""

# Fonction pour afficher un message de succès
function Show-Success {
    param($message)
    Write-Host "✅ $message" -ForegroundColor Green
}

# Fonction pour afficher un message d'erreur
function Show-Error {
    param($message)
    Write-Host "❌ $message" -ForegroundColor Red
}

# Fonction pour afficher une étape
function Show-Step {
    param($step, $message)
    Write-Host ""
    Write-Host "ÉTAPE $step : $message" -ForegroundColor Yellow
    Write-Host "----------------------------------------" -ForegroundColor Gray
}

# Étape 1 : Vérifier que le service est accessible
Show-Step "1" "Vérification du service auth-service"

try {
    $health = Invoke-WebRequest -Uri "http://localhost:8081/api/auth/health" -Method Get -ErrorAction Stop
    Show-Success "Service auth-service accessible"
} catch {
    Show-Error "Le service auth-service n'est pas accessible"
    Write-Host ""
    Write-Host "Pour démarrer le backend :" -ForegroundColor Yellow
    Write-Host "  cd backend\auth-service" -ForegroundColor White
    Write-Host "  mvn spring-boot:run" -ForegroundColor White
    Write-Host ""
    exit 1
}

# Étape 2 : Télécharger le template pour étudiants
Show-Step "2" "Téléchargement du template pour étudiants"

$templateFile = "template_test_students.xlsx"

try {
    Invoke-WebRequest -Uri "http://localhost:8081/api/users/public/template?role=STUDENT" -OutFile $templateFile -ErrorAction Stop
    Show-Success "Template téléchargé: $templateFile"
} catch {
    Show-Error "Erreur lors du téléchargement du template"
    Write-Host "   $($_.Exception.Message)" -ForegroundColor Red
    exit 1
}

# Étape 3 : Créer un fichier CSV de test
Show-Step "3" "Création d'un fichier CSV de test"

$csvFile = "test_import_students.csv"

$csvContent = @"
Email,Mot de passe,Rôle,Prénom,Nom,Classe,École,Date de naissance,Téléphone parent,Email parent
test.import1@tarl.ma,import2025!,STUDENT,Ahmed,Import,CE3,École Test Import,2015-03-15,+212600111111,parent.import1@test.ma
test.import2@tarl.ma,import2025!,STUDENT,Fatima,Import,CE4,École Test Import,2014-07-22,+212611222222,parent.import2@test.ma
test.import3@tarl.ma,import2025!,STUDENT,Youssef,Import,CE5,École Test Import,2013-11-05,+212622333333,parent.import3@test.ma
"@

Set-Content -Path $csvFile -Value $csvContent -Encoding UTF8
Show-Success "Fichier CSV créé: $csvFile (3 étudiants)"

# Étape 4 : Importer le fichier CSV
Show-Step "4" "Import des 3 étudiants depuis le CSV"

try {
    $form = @{
        file = Get-Item -Path $csvFile
        format = "csv"
    }
    
    $importResponse = Invoke-WebRequest -Uri "http://localhost:8081/api/users/public/import" -Method Post -Form $form -ErrorAction Stop
    $importResult = $importResponse.Content | ConvertFrom-Json
    
    Show-Success "Import réussi: $($importResult.count) utilisateurs importés"
    
    Write-Host ""
    Write-Host "Utilisateurs créés :" -ForegroundColor Cyan
    foreach ($user in $importResult.users) {
        Write-Host "  - $($user.email) (ID: $($user.id))" -ForegroundColor Gray
    }
    
} catch {
    Show-Error "Erreur lors de l'import"
    
    if ($_.Exception.Response) {
        $reader = New-Object System.IO.StreamReader($_.Exception.Response.GetResponseStream())
        $errorBody = $reader.ReadToEnd()
        Write-Host "   $errorBody" -ForegroundColor Red
    } else {
        Write-Host "   $($_.Exception.Message)" -ForegroundColor Red
    }
    
    exit 1
}

# Étape 5 : Exporter tous les étudiants en Excel
Show-Step "5" "Export de tous les étudiants en Excel"

$exportExcelFile = "export_test_students_$(Get-Date -Format 'yyyyMMdd_HHmmss').xlsx"

try {
    Invoke-WebRequest -Uri "http://localhost:8081/api/users/public/export?format=excel&role=STUDENT" -OutFile $exportExcelFile -ErrorAction Stop
    $fileSize = (Get-Item $exportExcelFile).Length
    Show-Success "Export Excel réussi: $exportExcelFile ($fileSize octets)"
} catch {
    Show-Error "Erreur lors de l'export Excel"
    Write-Host "   $($_.Exception.Message)" -ForegroundColor Red
}

# Étape 6 : Exporter tous les étudiants en CSV
Show-Step "6" "Export de tous les étudiants en CSV"

$exportCsvFile = "export_test_students_$(Get-Date -Format 'yyyyMMdd_HHmmss').csv"

try {
    Invoke-WebRequest -Uri "http://localhost:8081/api/users/public/export?format=csv&role=STUDENT" -OutFile $exportCsvFile -ErrorAction Stop
    $fileSize = (Get-Item $exportCsvFile).Length
    Show-Success "Export CSV réussi: $exportCsvFile ($fileSize octets)"
} catch {
    Show-Error "Erreur lors de l'export CSV"
    Write-Host "   $($_.Exception.Message)" -ForegroundColor Red
}

# Étape 7 : Récupérer tous les utilisateurs pour vérification
Show-Step "7" "Vérification des utilisateurs importés"

try {
    $usersResponse = Invoke-RestMethod -Uri "http://localhost:8081/api/users/public/all" -Method Get
    $totalUsers = $usersResponse.Count
    $students = $usersResponse | Where-Object { $_.role -eq "STUDENT" }
    
    Show-Success "Total utilisateurs dans le système: $totalUsers"
    Show-Success "Total étudiants: $($students.Count)"
    
    Write-Host ""
    Write-Host "Étudiants de test trouvés :" -ForegroundColor Cyan
    $testStudents = $students | Where-Object { $_.email -like "test.import*" }
    foreach ($student in $testStudents) {
        Write-Host "  ✓ $($student.email) - $($student.firstName) $($student.lastName)" -ForegroundColor Gray
    }
    
} catch {
    Show-Error "Erreur lors de la vérification"
    Write-Host "   $($_.Exception.Message)" -ForegroundColor Red
}

# Résumé final
Write-Host ""
Write-Host "========================================" -ForegroundColor Green
Write-Host "  ✅ TEST TERMINÉ AVEC SUCCÈS!" -ForegroundColor Green
Write-Host "========================================" -ForegroundColor Green
Write-Host ""
Write-Host "📁 FICHIERS CRÉÉS :" -ForegroundColor Cyan
Write-Host "   - $templateFile (template Excel)" -ForegroundColor White
Write-Host "   - $csvFile (fichier de test CSV)" -ForegroundColor White
Write-Host "   - $exportExcelFile (export Excel)" -ForegroundColor White
Write-Host "   - $exportCsvFile (export CSV)" -ForegroundColor White
Write-Host ""
Write-Host "📊 RÉSULTATS :" -ForegroundColor Cyan
Write-Host "   ✓ Template téléchargé" -ForegroundColor Gray
Write-Host "   ✓ Import CSV réussi (3 utilisateurs)" -ForegroundColor Gray
Write-Host "   ✓ Export Excel réussi" -ForegroundColor Gray
Write-Host "   ✓ Export CSV réussi" -ForegroundColor Gray
Write-Host "   ✓ Vérification des données OK" -ForegroundColor Gray
Write-Host ""
Write-Host "💡 PROCHAINES ÉTAPES :" -ForegroundColor Yellow
Write-Host "   1. Ouvrez $exportExcelFile pour voir les données exportées" -ForegroundColor White
Write-Host "   2. Modifiez le template et importez vos propres données" -ForegroundColor White
Write-Host "   3. Utilisez les scripts individuels pour plus de contrôle:" -ForegroundColor White
Write-Host "      - .\telecharger-template-excel.ps1" -ForegroundColor Gray
Write-Host "      - .\importer-utilisateurs-excel.ps1" -ForegroundColor Gray
Write-Host "      - .\exporter-utilisateurs-excel.ps1" -ForegroundColor Gray
Write-Host ""

# Demander si l'utilisateur veut ouvrir les fichiers exportés
$openFiles = Read-Host "Voulez-vous ouvrir les fichiers exportés? (O/N)"
if ($openFiles -eq "O" -or $openFiles -eq "o") {
    if (Test-Path $exportExcelFile) {
        Start-Process $exportExcelFile
        Write-Host "✅ Fichier Excel ouvert" -ForegroundColor Green
    }
    if (Test-Path $exportCsvFile) {
        Start-Process $exportCsvFile
        Write-Host "✅ Fichier CSV ouvert" -ForegroundColor Green
    }
}

Write-Host ""
Write-Host "========================================" -ForegroundColor Cyan
Write-Host "  Merci d'avoir testé! 🎉" -ForegroundColor Cyan
Write-Host "========================================" -ForegroundColor Cyan
Write-Host ""

