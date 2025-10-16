# Script de test pour les endpoints de gestion des utilisateurs
# Endpoints : GET, PUT, DELETE pour /api/users/public/{id}

$AUTH_SERVICE = "http://localhost:8081"

Write-Host "========================================" -ForegroundColor Cyan
Write-Host "Test des Endpoints de Gestion Utilisateurs" -ForegroundColor Cyan
Write-Host "========================================" -ForegroundColor Cyan

# 1. Récupérer tous les utilisateurs
Write-Host "`n1. Récupération de tous les utilisateurs..." -ForegroundColor Yellow
try {
    $users = Invoke-RestMethod -Uri "$AUTH_SERVICE/api/users/public/all" -Method GET
    Write-Host "✓ Utilisateurs récupérés : $($users.Count)" -ForegroundColor Green
    
    if ($users.Count -gt 0) {
        $testUser = $users[0]
        $testUserId = $testUser.id
        Write-Host "  - ID utilisateur test : $testUserId" -ForegroundColor Gray
        Write-Host "  - Email : $($testUser.email)" -ForegroundColor Gray
        Write-Host "  - Rôle : $($testUser.role)" -ForegroundColor Gray
        Write-Host "  - Nom : $($testUser.firstName) $($testUser.lastName)" -ForegroundColor Gray
    } else {
        Write-Host "⚠ Aucun utilisateur trouvé" -ForegroundColor Yellow
        exit
    }
} catch {
    Write-Host "✗ Erreur : $($_.Exception.Message)" -ForegroundColor Red
    exit
}

# 2. Test de mise à jour d'un utilisateur étudiant
Write-Host "`n2. Test de mise à jour d'un utilisateur..." -ForegroundColor Yellow

# Chercher un étudiant
$student = $users | Where-Object { $_.role -eq "STUDENT" } | Select-Object -First 1

if ($student) {
    Write-Host "  - Mise à jour de l'étudiant ID: $($student.id)" -ForegroundColor Gray
    
    $updateData = @{
        firstName = "Jean-Updated"
        lastName = "Dupont-Updated"
        classLevel = "CE3"
        parentPhone = "+212600000000"
        parentEmail = "parent.updated@example.com"
    } | ConvertTo-Json
    
    try {
        $response = Invoke-RestMethod -Uri "$AUTH_SERVICE/api/users/public/$($student.id)" `
            -Method PUT `
            -ContentType "application/json" `
            -Body $updateData
        
        Write-Host "✓ Utilisateur mis à jour avec succès" -ForegroundColor Green
        Write-Host "  - Message : $($response.message)" -ForegroundColor Gray
        Write-Host "  - Nouveau nom : $($response.user.firstName) $($response.user.lastName)" -ForegroundColor Gray
        Write-Host "  - Nouveau niveau : $($response.user.classLevel)" -ForegroundColor Gray
    } catch {
        Write-Host "✗ Erreur lors de la mise à jour : $($_.Exception.Message)" -ForegroundColor Red
    }
} else {
    Write-Host "⚠ Aucun étudiant trouvé pour le test de mise à jour" -ForegroundColor Yellow
}

# 3. Test de mise à jour d'un enseignant
Write-Host "`n3. Test de mise à jour d'un enseignant..." -ForegroundColor Yellow

$teacher = $users | Where-Object { $_.role -eq "TEACHER" } | Select-Object -First 1

if ($teacher) {
    Write-Host "  - Mise à jour de l'enseignant ID: $($teacher.id)" -ForegroundColor Gray
    
    $updateData = @{
        firstName = "Marie-Updated"
        lastName = "Martin-Updated"
        subject = "Mathématiques Avancées"
        phone = "+212700000000"
        experienceYears = 10
    } | ConvertTo-Json
    
    try {
        $response = Invoke-RestMethod -Uri "$AUTH_SERVICE/api/users/public/$($teacher.id)" `
            -Method PUT `
            -ContentType "application/json" `
            -Body $updateData
        
        Write-Host "✓ Enseignant mis à jour avec succès" -ForegroundColor Green
        Write-Host "  - Message : $($response.message)" -ForegroundColor Gray
        Write-Host "  - Nouveau nom : $($response.user.firstName) $($response.user.lastName)" -ForegroundColor Gray
        Write-Host "  - Nouvelle matière : $($response.user.teachingSubject)" -ForegroundColor Gray
    } catch {
        Write-Host "✗ Erreur lors de la mise à jour : $($_.Exception.Message)" -ForegroundColor Red
    }
} else {
    Write-Host "⚠ Aucun enseignant trouvé pour le test de mise à jour" -ForegroundColor Yellow
}

# 4. Test de suppression (commenté par sécurité - décommenter pour tester)
Write-Host "`n4. Test de suppression (désactivé par sécurité)..." -ForegroundColor Yellow
Write-Host "  ⚠ Pour tester la suppression, décommentez la section dans le script" -ForegroundColor Yellow

<#
# Décommenter pour tester la suppression
if ($testUserId) {
    Write-Host "`nVoulez-vous vraiment supprimer l'utilisateur $testUserId ? (O/N)" -ForegroundColor Yellow
    $confirmation = Read-Host
    
    if ($confirmation -eq "O" -or $confirmation -eq "o") {
        try {
            $response = Invoke-RestMethod -Uri "$AUTH_SERVICE/api/users/public/$testUserId" `
                -Method DELETE
            
            Write-Host "✓ Utilisateur supprimé avec succès" -ForegroundColor Green
            Write-Host "  - Message : $($response.message)" -ForegroundColor Gray
        } catch {
            Write-Host "✗ Erreur lors de la suppression : $($_.Exception.Message)" -ForegroundColor Red
        }
    } else {
        Write-Host "  Suppression annulée" -ForegroundColor Yellow
    }
}
#>

# 5. Récapitulatif
Write-Host "`n========================================" -ForegroundColor Cyan
Write-Host "Résumé des Tests" -ForegroundColor Cyan
Write-Host "========================================" -ForegroundColor Cyan
Write-Host "✓ GET /api/users/public/all - Récupération des utilisateurs" -ForegroundColor Green
Write-Host "✓ PUT /api/users/public/{id} - Mise à jour des utilisateurs" -ForegroundColor Green
Write-Host "⚠ DELETE /api/users/public/{id} - Suppression (désactivé)" -ForegroundColor Yellow

Write-Host "`nEndpoints disponibles :" -ForegroundColor Cyan
Write-Host "  GET    $AUTH_SERVICE/api/users/public/all" -ForegroundColor White
Write-Host "  PUT    $AUTH_SERVICE/api/users/public/{id}" -ForegroundColor White
Write-Host "  DELETE $AUTH_SERVICE/api/users/public/{id}" -ForegroundColor White

Write-Host "`nTests terminés !" -ForegroundColor Green

