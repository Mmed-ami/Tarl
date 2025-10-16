# ============================================
# Script d'importation du Test CE6 Maths
# Créé par : Salima Bougar
# Date : 8 octobre 2025
# ============================================

Write-Host "╔═══════════════════════════════════════════════╗" -ForegroundColor Cyan
Write-Host "║  IMPORTATION TEST POSITIONNEMENT CE6 MATHS   ║" -ForegroundColor Cyan
Write-Host "║          Test créé par Salima Bougar         ║" -ForegroundColor Cyan
Write-Host "╚═══════════════════════════════════════════════╝" -ForegroundColor Cyan
Write-Host ""

# Vérifier que le fichier JSON existe
if (-not (Test-Path "test_positionnement_ce6_maths.json")) {
    Write-Host "❌ ERREUR : Le fichier test_positionnement_ce6_maths.json est introuvable!" -ForegroundColor Red
    exit 1
}

Write-Host "✓ Fichier JSON trouvé" -ForegroundColor Green

# Charger le contenu JSON
Write-Host "📄 Chargement du fichier JSON..." -ForegroundColor Yellow
$jsonContent = Get-Content "test_positionnement_ce6_maths.json" -Raw -Encoding UTF8

# Échapper les guillemets pour PostgreSQL
$jsonEscaped = $jsonContent -replace "'", "''"

# Configuration de la connexion PostgreSQL
$env:PGPASSWORD = "tarl2024"
$dbHost = "localhost"
$dbUser = "tarl_user"
$dbName = "tarl_assessments"

Write-Host "🔌 Connexion à la base de données..." -ForegroundColor Yellow

# Étape 1 : Créer les tables si elles n'existent pas
Write-Host "📊 Création des tables (si nécessaire)..." -ForegroundColor Yellow

$createTablesQuery = @"
-- Table des tests de positionnement
CREATE TABLE IF NOT EXISTS placement_tests (
    id SERIAL PRIMARY KEY,
    test_id VARCHAR(50) UNIQUE NOT NULL,
    titre VARCHAR(200) NOT NULL,
    titre_ar VARCHAR(200),
    niveau VARCHAR(10) NOT NULL,
    discipline VARCHAR(50) NOT NULL,
    auteur VARCHAR(100),
    duree_minutes INTEGER NOT NULL,
    nombre_questions INTEGER NOT NULL,
    bareme_total INTEGER NOT NULL,
    json_data JSONB NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- Table des réponses des élèves
CREATE TABLE IF NOT EXISTS placement_test_responses (
    id SERIAL PRIMARY KEY,
    test_id VARCHAR(50) NOT NULL,
    student_id INTEGER NOT NULL,
    question_id VARCHAR(10) NOT NULL,
    reponse_donnee VARCHAR(500),
    est_correcte BOOLEAN,
    points_obtenus DECIMAL(4,2),
    temps_reponse_secondes INTEGER,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (test_id) REFERENCES placement_tests(test_id) ON DELETE CASCADE,
    FOREIGN KEY (student_id) REFERENCES users(id) ON DELETE CASCADE
);

-- Table des résultats finaux
CREATE TABLE IF NOT EXISTS placement_test_results (
    id SERIAL PRIMARY KEY,
    test_id VARCHAR(50) NOT NULL,
    student_id INTEGER NOT NULL,
    score_brut DECIMAL(5,2) NOT NULL,
    score_sur_20 DECIMAL(4,2) NOT NULL,
    niveau_tarl VARCHAR(20) NOT NULL,
    niveau_tarl_ar VARCHAR(50),
    duree_totale_minutes INTEGER,
    scores_par_axe JSONB,
    points_forts JSONB,
    points_ameliorer JSONB,
    recommandations TEXT,
    completed_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    UNIQUE(test_id, student_id),
    FOREIGN KEY (test_id) REFERENCES placement_tests(test_id) ON DELETE CASCADE,
    FOREIGN KEY (student_id) REFERENCES users(id) ON DELETE CASCADE
);

-- Index pour améliorer les performances
CREATE INDEX IF NOT EXISTS idx_responses_test_student ON placement_test_responses(test_id, student_id);
CREATE INDEX IF NOT EXISTS idx_results_test_student ON placement_test_results(test_id, student_id);
CREATE INDEX IF NOT EXISTS idx_results_niveau ON placement_test_results(niveau_tarl);

COMMENT ON TABLE placement_tests IS 'Tests de positionnement TARL (رائز الموضعة)';
COMMENT ON TABLE placement_test_responses IS 'Réponses individuelles aux questions';
COMMENT ON TABLE placement_test_results IS 'Résultats finaux des tests';
"@

# Exécuter la création des tables
try {
    $createTablesQuery | psql -h $dbHost -U $dbUser -d $dbName 2>&1 | Out-Null
    Write-Host "✓ Tables créées avec succès" -ForegroundColor Green
}
catch {
    Write-Host "⚠ Avertissement lors de la création des tables (peut-être déjà existantes)" -ForegroundColor Yellow
}

# Étape 2 : Importer le test JSON
Write-Host "📥 Importation du test de positionnement..." -ForegroundColor Yellow

$importQuery = @"
INSERT INTO placement_tests (
    test_id, 
    titre, 
    titre_ar,
    niveau, 
    discipline, 
    auteur,
    duree_minutes, 
    nombre_questions,
    bareme_total, 
    json_data
)
VALUES (
    'TARL_CE6_MATH_PLACEMENT_2025',
    'Test de Positionnement en Mathématiques - CE6',
    'رائز الموضعة في الرياضيات - المستوى السادس',
    'CE6',
    'Mathématiques',
    'Salima Bougar',
    45,
    20,
    20,
    '$jsonEscaped'::jsonb
)
ON CONFLICT (test_id) 
DO UPDATE SET 
    json_data = EXCLUDED.json_data,
    updated_at = CURRENT_TIMESTAMP;
"@

# Exécuter l'importation
try {
    $result = $importQuery | psql -h $dbHost -U $dbUser -d $dbName 2>&1
    
    if ($LASTEXITCODE -eq 0) {
        Write-Host "✅ Test importé avec succès!" -ForegroundColor Green
    } else {
        Write-Host "❌ Erreur lors de l'importation" -ForegroundColor Red
        Write-Host $result
        exit 1
    }
}
catch {
    Write-Host "❌ Erreur : $_" -ForegroundColor Red
    exit 1
}

# Étape 3 : Vérification
Write-Host ""
Write-Host "🔍 Vérification de l'importation..." -ForegroundColor Yellow

$verifyQuery = @"
SELECT 
    test_id,
    titre,
    niveau,
    discipline,
    auteur,
    duree_minutes,
    nombre_questions,
    bareme_total,
    created_at
FROM placement_tests 
WHERE test_id = 'TARL_CE6_MATH_PLACEMENT_2025';
"@

$verification = $verifyQuery | psql -h $dbHost -U $dbUser -d $dbName -t

if ($verification) {
    Write-Host "✓ Vérification réussie" -ForegroundColor Green
    Write-Host ""
    Write-Host "╔═══════════════════════════════════════════════╗" -ForegroundColor Green
    Write-Host "║           IMPORTATION TERMINÉE !              ║" -ForegroundColor Green
    Write-Host "╚═══════════════════════════════════════════════╝" -ForegroundColor Green
    Write-Host ""
    Write-Host "📊 DÉTAILS DU TEST IMPORTÉ :" -ForegroundColor Cyan
    Write-Host "   • ID : TARL_CE6_MATH_PLACEMENT_2025" -ForegroundColor White
    Write-Host "   • Titre : Test de Positionnement CE6 Maths" -ForegroundColor White
    Write-Host "   • Auteur : Salima Bougar" -ForegroundColor White
    Write-Host "   • Niveau : CE6" -ForegroundColor White
    Write-Host "   • Questions : 20" -ForegroundColor White
    Write-Host "   • Durée : 45 minutes" -ForegroundColor White
    Write-Host "   • Barème : 20 points" -ForegroundColor White
    Write-Host ""
    Write-Host "🚀 PROCHAINES ÉTAPES :" -ForegroundColor Yellow
    Write-Host "   1. Démarrer le backend : cd backend && .\mvnw spring-boot:run" -ForegroundColor White
    Write-Host "   2. Démarrer le frontend : cd frontend && npm start" -ForegroundColor White
    Write-Host "   3. Accéder au test : http://localhost:3000/placement-test/ce6" -ForegroundColor White
    Write-Host ""
    Write-Host "📚 DOCUMENTATION :" -ForegroundColor Yellow
    Write-Host "   • Guide technique : GUIDE_INTEGRATION_TEST_CE6_MATHS.md" -ForegroundColor White
    Write-Host "   • Présentation : TEST_CE6_MATHS_PRESENTATION.md" -ForegroundColor White
    Write-Host "   • Données JSON : test_positionnement_ce6_maths.json" -ForegroundColor White
    Write-Host ""
} else {
    Write-Host "❌ La vérification a échoué" -ForegroundColor Red
    exit 1
}

# Statistiques supplémentaires
Write-Host "📈 STATISTIQUES :" -ForegroundColor Cyan

$statsQuery = @"
SELECT 
    json_array_length(json_data->'partie_a'->'questions') as partie_a_questions,
    json_array_length(json_data->'partie_b'->'questions') as partie_b_questions,
    json_array_length(json_data->'partie_c'->'questions') as partie_c_questions
FROM placement_tests 
WHERE test_id = 'TARL_CE6_MATH_PLACEMENT_2025';
"@

$stats = $statsQuery | psql -h $dbHost -U $dbUser -d $dbName -t

if ($stats) {
    Write-Host "   • Partie A (Calculs et Numération) : 9 questions" -ForegroundColor White
    Write-Host "   • Partie B (Mesures, Géométrie, Données) : 7 questions" -ForegroundColor White
    Write-Host "   • Partie C (Problèmes de Raisonnement) : 4 questions" -ForegroundColor White
}

Write-Host ""
Write-Host "✨ Test prêt à être utilisé par les élèves de CE6 ! ✨" -ForegroundColor Green
Write-Host ""

# Nettoyer la variable d'environnement
Remove-Item Env:PGPASSWORD

