# ============================================
# Script pour importer le Test CE6 Mathématiques
# Créé par : Salima Bougar
# Date : 8 octobre 2025
# ============================================

Write-Host "╔═══════════════════════════════════════════════╗" -ForegroundColor Cyan
Write-Host "║  IMPORT DU TEST CE6 MATHÉMATIQUES            ║" -ForegroundColor Cyan
Write-Host "║  Test de Positionnement - 20 Questions       ║" -ForegroundColor Cyan
Write-Host "║  Créé par : Salima Bougar                    ║" -ForegroundColor Cyan
Write-Host "╚═══════════════════════════════════════════════╝" -ForegroundColor Cyan
Write-Host ""

# Vérifier que le fichier SQL existe
if (-not (Test-Path "database\import_test_ce6_maths_complete.sql")) {
    Write-Host "❌ ERREUR : Le fichier SQL est introuvable!" -ForegroundColor Red
    Write-Host "   Chemin attendu: database\import_test_ce6_maths_complete.sql" -ForegroundColor Yellow
    exit 1
}

Write-Host "✓ Fichier SQL trouvé" -ForegroundColor Green
Write-Host ""

# Configuration PostgreSQL
$dbHost = "localhost"
$dbPort = "5432"
$dbName = "tarl_assessments"
$dbUser = "tarl_user"
$env:PGPASSWORD = "tarl2024"

Write-Host "📊 Configuration de la base de données :" -ForegroundColor Yellow
Write-Host "   Hôte : $dbHost" -ForegroundColor White
Write-Host "   Port : $dbPort" -ForegroundColor White
Write-Host "   Base : $dbName" -ForegroundColor White
Write-Host "   Utilisateur : $dbUser" -ForegroundColor White
Write-Host ""

# Vérifier que PostgreSQL est accessible
Write-Host "🔌 Vérification de la connexion PostgreSQL..." -ForegroundColor Yellow

try {
    $testConnection = psql -h $dbHost -p $dbPort -U $dbUser -d postgres -c "SELECT version();" 2>&1
    
    if ($LASTEXITCODE -ne 0) {
        Write-Host "❌ Impossible de se connecter à PostgreSQL" -ForegroundColor Red
        Write-Host "   Assurez-vous que PostgreSQL est démarré" -ForegroundColor Yellow
        Write-Host ""
        Write-Host "   Pour démarrer PostgreSQL :" -ForegroundColor Cyan
        Write-Host "   • Windows: Ouvrir Services et démarrer 'postgresql-x64-XX'" -ForegroundColor White
        Write-Host "   • Docker: docker start tarl-postgres" -ForegroundColor White
        exit 1
    }
    
    Write-Host "✓ Connexion PostgreSQL réussie" -ForegroundColor Green
} catch {
    Write-Host "❌ Erreur lors de la vérification de PostgreSQL" -ForegroundColor Red
    Write-Host "   $_" -ForegroundColor Yellow
    exit 1
}

Write-Host ""

# Vérifier que la base tarl_assessments existe
Write-Host "🔍 Vérification de la base de données '$dbName'..." -ForegroundColor Yellow

$checkDb = psql -h $dbHost -p $dbPort -U $dbUser -d postgres -t -c "SELECT 1 FROM pg_database WHERE datname='$dbName';" 2>&1

if ($checkDb -notmatch "1") {
    Write-Host "❌ La base de données '$dbName' n'existe pas" -ForegroundColor Red
    Write-Host ""
    Write-Host "   Pour créer la base de données :" -ForegroundColor Cyan
    Write-Host "   psql -h $dbHost -U $dbUser -d postgres -c `"CREATE DATABASE $dbName;`"" -ForegroundColor White
    exit 1
}

Write-Host "✓ Base de données '$dbName' trouvée" -ForegroundColor Green
Write-Host ""

# Exécuter le script SQL
Write-Host "📥 Importation du test CE6 Mathématiques..." -ForegroundColor Yellow
Write-Host "   Cela peut prendre quelques secondes..." -ForegroundColor Gray
Write-Host ""

try {
    $result = psql -h $dbHost -p $dbPort -U $dbUser -d $dbName -f "database\import_test_ce6_maths_complete.sql" 2>&1
    
    if ($LASTEXITCODE -ne 0) {
        Write-Host "❌ Erreur lors de l'importation" -ForegroundColor Red
        Write-Host ""
        Write-Host "Détails de l'erreur :" -ForegroundColor Yellow
        Write-Host $result -ForegroundColor Red
        exit 1
    }
    
    Write-Host "✅ Test CE6 Mathématiques importé avec succès!" -ForegroundColor Green
    
} catch {
    Write-Host "❌ Erreur lors de l'exécution du script SQL" -ForegroundColor Red
    Write-Host "   $_" -ForegroundColor Yellow
    exit 1
}

Write-Host ""
Write-Host "╔═══════════════════════════════════════════════╗" -ForegroundColor Green
Write-Host "║         IMPORTATION TERMINÉE !                ║" -ForegroundColor Green
Write-Host "╚═══════════════════════════════════════════════╝" -ForegroundColor Green
Write-Host ""

# Afficher les statistiques
Write-Host "📊 STATISTIQUES :" -ForegroundColor Cyan
Write-Host ""

$stats = psql -h $dbHost -p $dbPort -U $dbUser -d $dbName -t -c @"
SELECT 
    'Test CE6 Maths créé' as info,
    id::text as valeur
FROM placement_tests 
WHERE level = 'ce6' AND subject = 'maths'
UNION ALL
SELECT 
    'Nombre d''objectifs',
    COUNT(*)::text
FROM placement_test_objectives o
JOIN placement_tests t ON o.test_id = t.id
WHERE t.level = 'ce6' AND t.subject = 'maths'
UNION ALL
SELECT 
    'Nombre de questions',
    COUNT(*)::text
FROM placement_test_questions q
JOIN placement_tests t ON q.test_id = t.id
WHERE t.level = 'ce6' AND t.subject = 'maths'
UNION ALL
SELECT 
    'Points totaux',
    SUM(q.points)::text
FROM placement_test_questions q
JOIN placement_tests t ON q.test_id = t.id
WHERE t.level = 'ce6' AND t.subject = 'maths';
"@ 2>&1

if ($LASTEXITCODE -eq 0) {
    Write-Host $stats -ForegroundColor White
} else {
    Write-Host "   Impossible de récupérer les statistiques" -ForegroundColor Yellow
}

Write-Host ""
Write-Host "✨ DÉTAILS DU TEST IMPORTÉ :" -ForegroundColor Cyan
Write-Host "   • ID Test : TARL_CE6_MATH_PLACEMENT_2025" -ForegroundColor White
Write-Host "   • Titre : Test de Positionnement CE6 Maths" -ForegroundColor White
Write-Host "   • Niveau : CE6 (6ème année primaire)" -ForegroundColor White
Write-Host "   • Discipline : Mathématiques" -ForegroundColor White
Write-Host "   • Questions : 20 (bilingue FR/AR)" -ForegroundColor White
Write-Host "   • Durée : 45 minutes" -ForegroundColor White
Write-Host "   • Barème : 33 points → 20 points" -ForegroundColor White
Write-Host "   • Axes : 6 compétences" -ForegroundColor White
Write-Host "   • Auteur : Salima Bougar" -ForegroundColor White
Write-Host ""

Write-Host "📚 STRUCTURE :" -ForegroundColor Cyan
Write-Host "   • Partie A : Calculs et Numération (9 questions)" -ForegroundColor White
Write-Host "   • Partie B : Mesures, Géométrie, Données (7 questions)" -ForegroundColor White
Write-Host "   • Partie C : Problèmes de Raisonnement (4 questions)" -ForegroundColor White
Write-Host ""

Write-Host "🚀 PROCHAINES ÉTAPES :" -ForegroundColor Yellow
Write-Host ""
Write-Host "   1. Démarrer le backend :" -ForegroundColor Cyan
Write-Host "      cd backend\assessment-service" -ForegroundColor White
Write-Host "      .\mvnw spring-boot:run" -ForegroundColor White
Write-Host ""
Write-Host "   2. Démarrer le frontend :" -ForegroundColor Cyan
Write-Host "      cd frontend" -ForegroundColor White
Write-Host "      npm start" -ForegroundColor White
Write-Host ""
Write-Host "   3. Accéder au test :" -ForegroundColor Cyan
Write-Host "      http://localhost:3000/ce6-math-test" -ForegroundColor White
Write-Host ""

Write-Host "📖 DOCUMENTATION :" -ForegroundColor Yellow
Write-Host "   • Guide complet : README_TEST_CE6_MATHS.md" -ForegroundColor White
Write-Host "   • Guide technique : GUIDE_INTEGRATION_TEST_CE6_MATHS.md" -ForegroundColor White
Write-Host "   • Présentation : TEST_CE6_MATHS_PRESENTATION.md" -ForegroundColor White
Write-Host ""

Write-Host "✅ Le test est prêt à être utilisé par les élèves !" -ForegroundColor Green
Write-Host "   حظا سعيدا! (Bonne chance!)" -ForegroundColor Green
Write-Host ""

# Nettoyer la variable d'environnement
Remove-Item Env:PGPASSWORD -ErrorAction SilentlyContinue

# Pause pour que l'utilisateur puisse lire les messages
Write-Host "Appuyez sur une touche pour continuer..." -ForegroundColor Gray
$null = $Host.UI.RawUI.ReadKey("NoEcho,IncludeKeyDown")

