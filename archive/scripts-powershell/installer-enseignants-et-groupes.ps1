# =====================================================
# Installation Complète : 18 Enseignants + 72 Groupes TARL
# Plateforme TARL
# =====================================================

Write-Host ""
Write-Host "╔════════════════════════════════════════════════════════════╗" -ForegroundColor Cyan
Write-Host "║  Installation : 18 Enseignants + Groupes TARL             ║" -ForegroundColor Cyan
Write-Host "╚════════════════════════════════════════════════════════════╝" -ForegroundColor Cyan
Write-Host ""

# Configuration PostgreSQL
$DB_NAME = "tarl_assessments"
$DB_USER = "postgres"
$DB_HOST = "localhost"
$DB_PORT = "5432"

Write-Host "📋 Configuration :" -ForegroundColor Yellow
Write-Host "   • Base de données : $DB_NAME"
Write-Host "   • Utilisateur : $DB_USER"
Write-Host "   • Hôte : ${DB_HOST}:${DB_PORT}"
Write-Host ""

# Demander confirmation
Write-Host "⚠️  ATTENTION : Ce script va :" -ForegroundColor Yellow
Write-Host "   1. Créer les tables pour les groupes TARL"
Write-Host "   2. Supprimer tous les enseignants existants"
Write-Host "   3. Créer les 18 vrais enseignants"
Write-Host "   4. Créer automatiquement 72 groupes TARL (4 par enseignant)"
Write-Host ""

$confirmation = Read-Host "Voulez-vous continuer ? (O/N)"
if ($confirmation -ne 'O' -and $confirmation -ne 'o') {
    Write-Host "❌ Installation annulée." -ForegroundColor Red
    exit
}

Write-Host ""
Write-Host "🚀 Démarrage de l'installation..." -ForegroundColor Green
Write-Host ""

# =====================================================
# ÉTAPE 1 : Créer le schéma des groupes TARL
# =====================================================

Write-Host "📊 ÉTAPE 1/2 : Création du schéma des groupes TARL..." -ForegroundColor Cyan

try {
    $env:PGPASSWORD = Read-Host "Entrez le mot de passe PostgreSQL" -AsSecureString | ConvertFrom-SecureString -AsPlainText
    
    # Exécuter le schéma
    psql -U $DB_USER -d $DB_NAME -h $DB_HOST -p $DB_PORT -f "database/tarl-groups-schema.sql"
    
    if ($LASTEXITCODE -eq 0) {
        Write-Host "   ✅ Schéma TARL Groups créé avec succès !" -ForegroundColor Green
    } else {
        throw "Erreur lors de la création du schéma"
    }
} catch {
    Write-Host "   ❌ Erreur : $_" -ForegroundColor Red
    exit 1
}

Write-Host ""

# =====================================================
# ÉTAPE 2 : Créer les 18 enseignants + 72 groupes
# =====================================================

Write-Host "👥 ÉTAPE 2/2 : Création des enseignants et groupes..." -ForegroundColor Cyan

try {
    # Exécuter le script de création
    psql -U $DB_USER -d $DB_NAME -h $DB_HOST -p $DB_PORT -f "create-18-teachers-WITH-GROUPS.sql"
    
    if ($LASTEXITCODE -eq 0) {
        Write-Host "   ✅ Enseignants et groupes créés avec succès !" -ForegroundColor Green
    } else {
        throw "Erreur lors de la création des enseignants"
    }
} catch {
    Write-Host "   ❌ Erreur : $_" -ForegroundColor Red
    exit 1
}

Write-Host ""

# =====================================================
# VÉRIFICATION
# =====================================================

Write-Host "🔍 Vérification de l'installation..." -ForegroundColor Cyan
Write-Host ""

# Compter les enseignants
$teacherCount = psql -U $DB_USER -d $DB_NAME -h $DB_HOST -p $DB_PORT -t -c "SELECT COUNT(*) FROM teachers;" 2>$null
$teacherCount = $teacherCount.Trim()

# Compter les groupes
$groupCount = psql -U $DB_USER -d $DB_NAME -h $DB_HOST -p $DB_PORT -t -c "SELECT COUNT(*) FROM tarl_groups;" 2>$null
$groupCount = $groupCount.Trim()

Write-Host "📊 RÉSULTATS :"
Write-Host "   • Enseignants créés : $teacherCount / 18" -ForegroundColor $(if ($teacherCount -eq 18) { "Green" } else { "Red" })
Write-Host "   • Groupes TARL créés : $groupCount / 72" -ForegroundColor $(if ($groupCount -eq 72) { "Green" } else { "Red" })
Write-Host ""

if ($teacherCount -eq 18 -and $groupCount -eq 72) {
    Write-Host "╔════════════════════════════════════════════════════════════╗" -ForegroundColor Green
    Write-Host "║            ✅ INSTALLATION RÉUSSIE !                      ║" -ForegroundColor Green
    Write-Host "╚════════════════════════════════════════════════════════════╝" -ForegroundColor Green
    Write-Host ""
    Write-Host "🎉 Système prêt à l'emploi :" -ForegroundColor Green
    Write-Host "   • 18 enseignants créés (vrais noms)"
    Write-Host "   • 72 groupes TARL créés (4 par enseignant)"
    Write-Host "   • Chaque enseignant a ses groupes :"
    Write-Host "     - Débutant"
    Write-Host "     - Intermédiaire"
    Write-Host "     - Avancé"
    Write-Host "     - Excellent"
    Write-Host ""
    Write-Host "📋 Exemples de connexion :" -ForegroundColor Cyan
    Write-Host "   • Salima Bougar (CE1 Maths) :"
    Write-Host "     Username: teacher_CE1_MATH"
    Write-Host "     Password: math_ce1"
    Write-Host ""
    Write-Host "   • Jalila Dib (CE1 Français) :"
    Write-Host "     Username: teacher_CE1_FR"
    Write-Host "     Password: francais_ce1"
    Write-Host ""
    Write-Host "📚 Voir la liste complète : LISTE_18_ENSEIGNANTS_REELS.md"
    Write-Host ""
} else {
    Write-Host "⚠️  L'installation est incomplète." -ForegroundColor Yellow
    Write-Host "   Vérifiez les erreurs ci-dessus."
    Write-Host ""
}

# Nettoyer
Remove-Item Env:\PGPASSWORD -ErrorAction SilentlyContinue

Write-Host "✅ Script terminé !" -ForegroundColor Green
Write-Host ""

