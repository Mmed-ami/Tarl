# Script de diagnostic pour les élèves et classes

Write-Host "========================================" -ForegroundColor Cyan
Write-Host "  DIAGNOSTIC - Élèves et Classes" -ForegroundColor Cyan
Write-Host "========================================" -ForegroundColor Cyan
Write-Host ""

# Configuration PostgreSQL
$env:PGPASSWORD = "tarl_password"
$pgHost = "localhost"
$pgPort = "5432"
$pgUser = "tarl_user"
$pgDatabase = "tarl_users"

Write-Host "[1/4] Test de connexion à la base de données..." -ForegroundColor Yellow
$connectionTest = psql -h $pgHost -p $pgPort -U $pgUser -d $pgDatabase -c "SELECT 1;" 2>&1

if ($LASTEXITCODE -eq 0) {
    Write-Host "✅ Connexion réussie" -ForegroundColor Green
} else {
    Write-Host "❌ Impossible de se connecter" -ForegroundColor Red
    exit 1
}

Write-Host ""
Write-Host "[2/4] Vérification des élèves dans la base de données..." -ForegroundColor Yellow
$studentsQuery = @"
SELECT 
    COUNT(*) as total,
    COUNT(CASE WHEN class_level = 'CE1' THEN 1 END) as ce1,
    COUNT(CASE WHEN class_level = 'CE2' THEN 1 END) as ce2,
    COUNT(CASE WHEN class_level = 'CE3' THEN 1 END) as ce3,
    COUNT(CASE WHEN class_level = 'CE4' THEN 1 END) as ce4,
    COUNT(CASE WHEN class_level = 'CE5' THEN 1 END) as ce5,
    COUNT(CASE WHEN class_level = 'CE6' THEN 1 END) as ce6
FROM students;
"@

$studentsCount = psql -h $pgHost -p $pgPort -U $pgUser -d $pgDatabase -c $studentsQuery

Write-Host $studentsCount
Write-Host ""

Write-Host "[3/4] Affichage d'exemples d'élèves par niveau..." -ForegroundColor Yellow
$sampleQuery = @"
SELECT class_level, COUNT(*) as nombre_eleves
FROM students
GROUP BY class_level
ORDER BY class_level;
"@

$sampleStudents = psql -h $pgHost -p $pgPort -U $pgUser -d $pgDatabase -c $sampleQuery
Write-Host $sampleStudents
Write-Host ""

Write-Host "[4/4] Vérification des élèves détaillés..." -ForegroundColor Yellow
$detailedQuery = @"
SELECT id, first_name, last_name, class_level, 
       CASE WHEN user_id IS NOT NULL THEN 'Oui' ELSE 'Non' END as a_compte
FROM students
LIMIT 10;
"@

$detailedStudents = psql -h $pgHost -p $pgPort -U $pgUser -d $pgDatabase -c $detailedQuery
Write-Host $detailedStudents
Write-Host ""

Write-Host "========================================" -ForegroundColor Cyan
Write-Host "  DIAGNOSTIC COMPLET" -ForegroundColor Cyan
Write-Host "========================================" -ForegroundColor Cyan
Write-Host ""

# Test API
Write-Host "Test de l'API Backend..." -ForegroundColor Yellow
try {
    $apiResponse = Invoke-RestMethod -Uri "http://localhost:8081/api/users/public/all" -Method Get -ErrorAction Stop
    $students = $apiResponse | Where-Object { $_.role -eq 'STUDENT' }
    
    Write-Host "✅ API Backend accessible" -ForegroundColor Green
    Write-Host "   Total utilisateurs: $($apiResponse.Count)" -ForegroundColor White
    Write-Host "   Total élèves: $($students.Count)" -ForegroundColor White
    
    if ($students.Count -gt 0) {
        Write-Host ""
        Write-Host "Premiers élèves trouvés:" -ForegroundColor Cyan
        $students | Select-Object -First 5 | ForEach-Object {
            Write-Host "   - $($_.firstName) $($_.lastName) (Niveau: $($_.classLevel))" -ForegroundColor White
        }
    }
} catch {
    Write-Host "❌ API Backend non accessible" -ForegroundColor Red
    Write-Host "   Erreur: $_" -ForegroundColor Red
    Write-Host ""
    Write-Host "⚠️  Assurez-vous que le backend est démarré:" -ForegroundColor Yellow
    Write-Host "   cd backend && mvn spring-boot:run" -ForegroundColor White
}

Write-Host ""
Write-Host "========================================" -ForegroundColor Cyan
Write-Host "  RECOMMANDATIONS" -ForegroundColor Cyan
Write-Host "========================================" -ForegroundColor Cyan
Write-Host ""

# Recommandations basées sur les résultats
$totalStudents = psql -h $pgHost -p $pgPort -U $pgUser -d $pgDatabase -t -c "SELECT COUNT(*) FROM students;" 2>&1

if ($totalStudents -match "(\d+)") {
    $count = [int]$Matches[1]
    
    if ($count -eq 0) {
        Write-Host "⚠️  Aucun élève dans la base de données" -ForegroundColor Yellow
        Write-Host ""
        Write-Host "Solutions:" -ForegroundColor Cyan
        Write-Host "1. Créer des élèves via l'interface admin:" -ForegroundColor White
        Write-Host "   http://localhost:3001/admin/students" -ForegroundColor Gray
        Write-Host ""
        Write-Host "2. Ou insérer des élèves manuellement en SQL:" -ForegroundColor White
        Write-Host @"
   psql -h localhost -p 5432 -U tarl_user -d tarl_users
   
   -- Insérer un utilisateur
   INSERT INTO users (email, password, role) 
   VALUES ('eleve1@tarl.ma', '$2a$10$...', 'STUDENT');
   
   -- Insérer l'élève
   INSERT INTO students (user_id, first_name, last_name, class_level)
   VALUES (
     (SELECT id FROM users WHERE email = 'eleve1@tarl.ma'),
     'Ahmed', 'Alami', 'CE1'
   );
"@ -ForegroundColor Gray
    } else {
        Write-Host "✅ $count élève(s) trouvé(s) dans la base" -ForegroundColor Green
        Write-Host ""
        Write-Host "Actions à effectuer:" -ForegroundColor Cyan
        Write-Host "1. Ouvrir http://localhost:3001/admin/classes" -ForegroundColor White
        Write-Host "2. Cliquer sur 'Répartir les élèves' (bouton vert)" -ForegroundColor White
        Write-Host "3. Confirmer la répartition" -ForegroundColor White
        Write-Host "4. Les élèves seront automatiquement assignés aux groupes" -ForegroundColor White
    }
}

Write-Host ""
Write-Host "Appuyez sur une touche pour continuer..." -ForegroundColor Gray
$null = $Host.UI.RawUI.ReadKey("NoEcho,IncludeKeyDown")

