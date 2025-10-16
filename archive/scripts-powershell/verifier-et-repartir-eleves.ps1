# Script de diagnostic et répartition automatique des élèves

Write-Host "════════════════════════════════════════════════" -ForegroundColor Cyan
Write-Host "  DIAGNOSTIC ET RÉPARTITION DES ÉLÈVES" -ForegroundColor Cyan
Write-Host "════════════════════════════════════════════════" -ForegroundColor Cyan
Write-Host ""

# Configuration PostgreSQL
$env:PGHOST = "localhost"
$env:PGPORT = "5432"
$env:PGUSER = "tarl_user"
$env:PGPASSWORD = "tarl_password"
$env:PGDATABASE = "tarl_users"

Write-Host "[ÉTAPE 1/5] Vérification de PostgreSQL..." -ForegroundColor Yellow
$pgTest = psql -h $env:PGHOST -p $env:PGPORT -U $env:PGUSER -d $env:PGDATABASE -c "SELECT 1;" 2>&1

if ($LASTEXITCODE -ne 0) {
    Write-Host "❌ PostgreSQL non accessible" -ForegroundColor Red
    Write-Host ""
    Write-Host "Solutions:" -ForegroundColor Yellow
    Write-Host "1. Vérifiez que PostgreSQL est démarré" -ForegroundColor White
    Write-Host "2. Vérifiez les credentials dans docker-compose.yml" -ForegroundColor White
    exit 1
}
Write-Host "✅ PostgreSQL accessible" -ForegroundColor Green
Write-Host ""

Write-Host "[ÉTAPE 2/5] Comptage des élèves dans la base de données..." -ForegroundColor Yellow
$studentCount = psql -h $env:PGHOST -p $env:PGPORT -U $env:PGUSER -d $env:PGDATABASE -t -c "SELECT COUNT(*) FROM students;" 2>&1

if ($studentCount -match "(\d+)") {
    $count = [int]$Matches[1]
    Write-Host "   Nombre d'élèves: $count" -ForegroundColor Cyan
    
    if ($count -eq 0) {
        Write-Host ""
        Write-Host "⚠️  AUCUN ÉLÈVE TROUVÉ!" -ForegroundColor Red
        Write-Host ""
        Write-Host "Action requise: Créez les élèves d'abord:" -ForegroundColor Yellow
        Write-Host "   cd database" -ForegroundColor White
        Write-Host "   .\create-600-students.ps1" -ForegroundColor White
        Write-Host ""
        exit 0
    }
    
    # Afficher la répartition par niveau
    Write-Host ""
    Write-Host "   Répartition par niveau:" -ForegroundColor Cyan
    $levelStats = psql -h $env:PGHOST -p $env:PGPORT -U $env:PGUSER -d $env:PGDATABASE -t -c "SELECT class_level, COUNT(*) FROM students GROUP BY class_level ORDER BY class_level;"
    Write-Host $levelStats -ForegroundColor White
} else {
    Write-Host "❌ Impossible de compter les élèves" -ForegroundColor Red
    exit 1
}

Write-Host ""
Write-Host "[ÉTAPE 3/5] Vérification de l'API Backend..." -ForegroundColor Yellow

try {
    $apiResponse = Invoke-RestMethod -Uri "http://localhost:8081/api/users/public/all" -Method Get -TimeoutSec 5 -ErrorAction Stop
    Write-Host "✅ API Backend accessible" -ForegroundColor Green
    Write-Host "   Total utilisateurs API: $($apiResponse.Count)" -ForegroundColor Cyan
    
    $studentsFromAPI = $apiResponse | Where-Object { $_.role -eq 'STUDENT' }
    Write-Host "   Élèves via API: $($studentsFromAPI.Count)" -ForegroundColor Cyan
    
    if ($studentsFromAPI.Count -eq 0) {
        Write-Host ""
        Write-Host "⚠️  L'API ne retourne AUCUN élève!" -ForegroundColor Red
        Write-Host ""
        Write-Host "Problème: Les élèves sont dans la BD mais l'API ne les trouve pas" -ForegroundColor Yellow
        Write-Host ""
        Write-Host "Solutions possibles:" -ForegroundColor Yellow
        Write-Host "1. Vérifiez que les élèves ont role='STUDENT'" -ForegroundColor White
        Write-Host "2. Vérifiez la jointure users <-> students" -ForegroundColor White
        Write-Host "3. Redémarrez le backend Spring Boot" -ForegroundColor White
        Write-Host ""
    }
    
} catch {
    Write-Host "❌ API Backend NON accessible" -ForegroundColor Red
    Write-Host "   URL testée: http://localhost:8081/api/users/public/all" -ForegroundColor Gray
    Write-Host "   Erreur: $_" -ForegroundColor Red
    Write-Host ""
    Write-Host "⚠️  PROBLÈME CRITIQUE: Le backend ne répond pas!" -ForegroundColor Red
    Write-Host ""
    Write-Host "Solutions:" -ForegroundColor Yellow
    Write-Host "1. Démarrez le backend:" -ForegroundColor White
    Write-Host "   cd backend" -ForegroundColor Gray
    Write-Host "   mvn spring-boot:run" -ForegroundColor Gray
    Write-Host ""
    Write-Host "2. Ou avec Docker:" -ForegroundColor White
    Write-Host "   docker-compose up backend" -ForegroundColor Gray
    Write-Host ""
    exit 1
}

Write-Host ""
Write-Host "[ÉTAPE 4/5] Vérification du Frontend..." -ForegroundColor Yellow

try {
    $frontendTest = Invoke-WebRequest -Uri "http://localhost:3001" -Method Get -TimeoutSec 5 -ErrorAction Stop
    Write-Host "✅ Frontend accessible" -ForegroundColor Green
} catch {
    Write-Host "⚠️  Frontend non accessible sur http://localhost:3001" -ForegroundColor Yellow
    Write-Host "   Démarrez le frontend avec: npm start" -ForegroundColor White
}

Write-Host ""
Write-Host "[ÉTAPE 5/5] Vérification des classes..." -ForegroundColor Yellow

$classesCount = psql -h $env:PGHOST -p $env:PGPORT -U $env:PGUSER -d $env:PGDATABASE -t -c "SELECT COUNT(*) FROM classes;" 2>&1

if ($classesCount -match "(\d+)") {
    $classCount = [int]$Matches[1]
    Write-Host "   Classes trouvées: $classCount" -ForegroundColor Cyan
    
    if ($classCount -eq 0) {
        Write-Host ""
        Write-Host "⚠️  AUCUNE CLASSE TROUVÉE!" -ForegroundColor Red
        Write-Host ""
        Write-Host "Action requise: Initialisez les classes:" -ForegroundColor Yellow
        Write-Host "   cd database" -ForegroundColor White
        Write-Host "   .\init-classes.ps1" -ForegroundColor White
        Write-Host ""
    }
}

Write-Host ""
Write-Host "════════════════════════════════════════════════" -ForegroundColor Cyan
Write-Host "  DIAGNOSTIC COMPLET" -ForegroundColor Cyan
Write-Host "════════════════════════════════════════════════" -ForegroundColor Cyan
Write-Host ""

# Résumé
Write-Host "📊 RÉSUMÉ:" -ForegroundColor White
Write-Host ""
Write-Host "   Base de données:" -ForegroundColor Cyan
Write-Host "   ├─ Élèves: $count" -ForegroundColor White
Write-Host "   └─ Classes: $classCount" -ForegroundColor White
Write-Host ""

if ($studentsFromAPI) {
    Write-Host "   API Backend:" -ForegroundColor Cyan
    Write-Host "   └─ Élèves retournés: $($studentsFromAPI.Count)" -ForegroundColor White
    Write-Host ""
}

Write-Host "════════════════════════════════════════════════" -ForegroundColor Cyan
Write-Host "  SOLUTION: ACTIONS À EFFECTUER" -ForegroundColor Cyan
Write-Host "════════════════════════════════════════════════" -ForegroundColor Cyan
Write-Host ""

if ($count -gt 0 -and $classCount -gt 0) {
    Write-Host "✅ Vous avez des élèves et des classes!" -ForegroundColor Green
    Write-Host ""
    Write-Host "🎯 PROCHAINES ÉTAPES:" -ForegroundColor Yellow
    Write-Host ""
    Write-Host "1️⃣  Ouvrez votre navigateur:" -ForegroundColor White
    Write-Host "   http://localhost:3001/admin/classes" -ForegroundColor Cyan
    Write-Host ""
    Write-Host "2️⃣  Ouvrez la Console du navigateur (F12)" -ForegroundColor White
    Write-Host ""
    Write-Host "3️⃣  Cliquez sur le bouton vert:" -ForegroundColor White
    Write-Host "   🔄 Répartir les élèves" -ForegroundColor Green
    Write-Host ""
    Write-Host "4️⃣  Confirmez l'action" -ForegroundColor White
    Write-Host ""
    Write-Host "5️⃣  Vérifiez dans la console que vous voyez:" -ForegroundColor White
    Write-Host "   ✅ $count élèves chargés depuis la base de données" -ForegroundColor Gray
    Write-Host "   🎯 Début de la répartition des élèves..." -ForegroundColor Gray
    Write-Host ""
    Write-Host "6️⃣  Cliquez sur 'Élèves' sur une classe pour voir les élèves assignés" -ForegroundColor White
    Write-Host ""
    Write-Host "════════════════════════════════════════════════" -ForegroundColor Cyan
    Write-Host ""
    Write-Host "💡 ASTUCE: Si les élèves n'apparaissent toujours pas:" -ForegroundColor Yellow
    Write-Host ""
    Write-Host "   1. Actualisez la page (Ctrl+F5)" -ForegroundColor White
    Write-Host "   2. Vérifiez la console pour les erreurs" -ForegroundColor White
    Write-Host "   3. Assurez-vous que les élèves ont bien un classLevel" -ForegroundColor White
    Write-Host ""
    
    # Vérifier les classLevel
    Write-Host "Vérification des classLevel des élèves..." -ForegroundColor Yellow
    $noClassLevel = psql -h $env:PGHOST -p $env:PGPORT -U $env:PGUSER -d $env:PGDATABASE -t -c "SELECT COUNT(*) FROM students WHERE class_level IS NULL OR class_level NOT IN ('CE1','CE2','CE3','CE4','CE5','CE6');" 2>&1
    
    if ($noClassLevel -match "(\d+)") {
        $noLevelCount = [int]$Matches[1]
        if ($noLevelCount -gt 0) {
            Write-Host ""
            Write-Host "⚠️  ATTENTION: $noLevelCount élèves sans classLevel valide!" -ForegroundColor Red
            Write-Host ""
            Write-Host "Ceci explique pourquoi ils n'apparaissent pas!" -ForegroundColor Yellow
            Write-Host ""
            Write-Host "Pour corriger, exécutez ce SQL:" -ForegroundColor Yellow
            Write-Host @"
psql -U tarl_user -d tarl_users

UPDATE students 
SET class_level = (
    CASE (id % 6)
        WHEN 0 THEN 'CE1'
        WHEN 1 THEN 'CE2'
        WHEN 2 THEN 'CE3'
        WHEN 3 THEN 'CE4'
        WHEN 4 THEN 'CE5'
        ELSE 'CE6'
    END
)
WHERE class_level IS NULL 
   OR class_level NOT IN ('CE1','CE2','CE3','CE4','CE5','CE6');
"@ -ForegroundColor Gray
            Write-Host ""
        } else {
            Write-Host "✅ Tous les élèves ont un classLevel valide" -ForegroundColor Green
        }
    }
    
} elseif ($count -eq 0) {
    Write-Host "❌ Aucun élève dans la base de données" -ForegroundColor Red
    Write-Host ""
    Write-Host "Créez les 600 élèves:" -ForegroundColor Yellow
    Write-Host "   cd database" -ForegroundColor White
    Write-Host "   .\create-600-students.ps1" -ForegroundColor White
    Write-Host ""
} elseif ($classCount -eq 0) {
    Write-Host "❌ Aucune classe dans la base de données" -ForegroundColor Red
    Write-Host ""
    Write-Host "Initialisez les 24 classes:" -ForegroundColor Yellow
    Write-Host "   cd database" -ForegroundColor White
    Write-Host "   .\init-classes.ps1" -ForegroundColor White
    Write-Host ""
}

Write-Host "════════════════════════════════════════════════" -ForegroundColor Cyan
Write-Host ""
Write-Host "Appuyez sur une touche pour continuer..." -ForegroundColor Gray
$null = $Host.UI.RawUI.ReadKey("NoEcho,IncludeKeyDown")

