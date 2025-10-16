# =====================================================
# Script d'Installation Automatique - Phase 2
# Plateforme TARL - Gestion des Utilisateurs
# =====================================================

Write-Host "========================================" -ForegroundColor Cyan
Write-Host "  INSTALLATION PHASE 2 - PLATEFORME TARL" -ForegroundColor Cyan
Write-Host "========================================" -ForegroundColor Cyan
Write-Host ""

# Fonction pour afficher les messages
function Write-Step {
    param($Message)
    Write-Host "[ETAPE] $Message" -ForegroundColor Yellow
}

function Write-Success {
    param($Message)
    Write-Host "[OK] $Message" -ForegroundColor Green
}

function Write-Error {
    param($Message)
    Write-Host "[ERREUR] $Message" -ForegroundColor Red
}

function Write-Info {
    param($Message)
    Write-Host "[INFO] $Message" -ForegroundColor Blue
}

# =====================================================
# ETAPE 1 : Vérification des prérequis
# =====================================================
Write-Step "Vérification des prérequis..."

# Vérifier Node.js
try {
    $nodeVersion = node --version
    Write-Success "Node.js détecté : $nodeVersion"
} catch {
    Write-Error "Node.js n'est pas installé. Veuillez l'installer d'abord."
    exit 1
}

# Vérifier npm
try {
    $npmVersion = npm --version
    Write-Success "npm détecté : $npmVersion"
} catch {
    Write-Error "npm n'est pas installé."
    exit 1
}

# Vérifier PostgreSQL
try {
    $pgVersion = psql --version
    Write-Success "PostgreSQL détecté : $pgVersion"
} catch {
    Write-Info "PostgreSQL CLI non détecté (peut être normal si vous utilisez Docker)"
}

Write-Host ""

# =====================================================
# ETAPE 2 : Installation des dépendances Frontend
# =====================================================
Write-Step "Installation des dépendances frontend..."

cd frontend

# Vérifier si xlsx est déjà installé
$xlsxInstalled = npm list xlsx 2>$null
if ($LASTEXITCODE -eq 0) {
    Write-Success "xlsx est déjà installé"
} else {
    Write-Info "Installation de xlsx..."
    npm install xlsx
    if ($LASTEXITCODE -eq 0) {
        Write-Success "xlsx installé avec succès"
    } else {
        Write-Error "Erreur lors de l'installation de xlsx"
        exit 1
    }
}

cd ..
Write-Host ""

# =====================================================
# ETAPE 3 : Configuration de la Base de Données
# =====================================================
Write-Step "Configuration de la base de données..."

Write-Info "Voulez-vous créer la table audit_logs ? (O/N)"
$response = Read-Host

if ($response -eq "O" -or $response -eq "o" -or $response -eq "Y" -or $response -eq "y") {
    Write-Info "Informations de connexion PostgreSQL :"
    
    $dbHost = Read-Host "Hôte (défaut: localhost)"
    if ([string]::IsNullOrWhiteSpace($dbHost)) { $dbHost = "localhost" }
    
    $dbPort = Read-Host "Port (défaut: 5432)"
    if ([string]::IsNullOrWhiteSpace($dbPort)) { $dbPort = "5432" }
    
    $dbName = Read-Host "Base de données (défaut: tarl_users)"
    if ([string]::IsNullOrWhiteSpace($dbName)) { $dbName = "tarl_users" }
    
    $dbUser = Read-Host "Utilisateur (défaut: postgres)"
    if ([string]::IsNullOrWhiteSpace($dbUser)) { $dbUser = "postgres" }

    Write-Info "Exécution du script SQL..."
    $env:PGPASSWORD = Read-Host "Mot de passe PostgreSQL" -AsSecureString | ConvertFrom-SecureString
    
    try {
        psql -h $dbHost -p $dbPort -U $dbUser -d $dbName -f "database/audit-logs-schema.sql"
        Write-Success "Table audit_logs créée avec succès"
    } catch {
        Write-Error "Erreur lors de la création de la table : $_"
        Write-Info "Vous pouvez exécuter manuellement : psql -U postgres -d tarl_users -f database/audit-logs-schema.sql"
    }
} else {
    Write-Info "Étape de base de données ignorée"
}

Write-Host ""

# =====================================================
# ETAPE 4 : Compilation du Backend (Optionnel)
# =====================================================
Write-Step "Compilation du backend..."

Write-Info "Voulez-vous recompiler le backend ? (O/N)"
$response = Read-Host

if ($response -eq "O" -or $response -eq "o" -or $response -eq "Y" -or $response -eq "y") {
    Write-Info "Compilation de auth-service..."
    
    cd backend/auth-service
    
    try {
        mvn clean install -DskipTests
        Write-Success "Backend compilé avec succès"
    } catch {
        Write-Error "Erreur lors de la compilation. Vérifiez que Maven est installé."
        Write-Info "Vous pouvez compiler manuellement : cd backend/auth-service && mvn clean install"
    }
    
    cd ../..
} else {
    Write-Info "Compilation du backend ignorée"
}

Write-Host ""

# =====================================================
# ETAPE 5 : Vérification de l'Installation
# =====================================================
Write-Step "Vérification de l'installation..."

$allGood = $true

# Vérifier les fichiers frontend
$frontendFiles = @(
    "frontend/src/hooks/usePagination.js",
    "frontend/src/hooks/useKeyboardNav",
    "frontend/src/components/ui/PaginationControls.jsx",
    "frontend/src/components/LoadingFallback.jsx",
    "frontend/src/components/ImportValidationModal.jsx",
    "frontend/src/components/AuditLogViewer.jsx",
    "frontend/src/services/auditLogService.js",
    "frontend/src/utils/lazyLoad.js",
    "frontend/src/utils/importValidator.js"
)

foreach ($file in $frontendFiles) {
    if (Test-Path $file) {
        Write-Success "✓ $file"
    } else {
        Write-Error "✗ $file MANQUANT"
        $allGood = $false
    }
}

# Vérifier les fichiers backend
$backendFiles = @(
    "backend/auth-service/src/main/java/com/tarl/authservice/entity/AuditLog.java",
    "backend/auth-service/src/main/java/com/tarl/authservice/repository/AuditLogRepository.java",
    "backend/auth-service/src/main/java/com/tarl/authservice/controller/AuditLogController.java",
    "backend/auth-service/src/main/java/com/tarl/authservice/service/AuditLogService.java"
)

foreach ($file in $backendFiles) {
    if (Test-Path $file) {
        Write-Success "✓ $file"
    } else {
        Write-Error "✗ $file MANQUANT"
        $allGood = $false
    }
}

# Vérifier le schéma SQL
if (Test-Path "database/audit-logs-schema.sql") {
    Write-Success "✓ database/audit-logs-schema.sql"
} else {
    Write-Error "✗ database/audit-logs-schema.sql MANQUANT"
    $allGood = $false
}

Write-Host ""

# =====================================================
# ETAPE 6 : Résumé
# =====================================================
Write-Host "========================================" -ForegroundColor Cyan
Write-Host "  RÉSUMÉ DE L'INSTALLATION" -ForegroundColor Cyan
Write-Host "========================================" -ForegroundColor Cyan
Write-Host ""

if ($allGood) {
    Write-Success "✅ INSTALLATION COMPLÈTE AVEC SUCCÈS !"
    Write-Host ""
    Write-Host "Prochaines étapes :" -ForegroundColor Yellow
    Write-Host "1. Redémarrer le backend : docker-compose restart auth-service" -ForegroundColor White
    Write-Host "2. Lancer le frontend : cd frontend && npm run dev" -ForegroundColor White
    Write-Host "3. Tester les fonctionnalités :" -ForegroundColor White
    Write-Host "   - Pagination : http://localhost:5173/enhanced-student-management" -ForegroundColor White
    Write-Host "   - Audit Logs : http://localhost:5173/audit-logs" -ForegroundColor White
    Write-Host "   - Import/Export avec validation" -ForegroundColor White
    Write-Host ""
    Write-Host "📚 Documentation :" -ForegroundColor Yellow
    Write-Host "   - PHASE_2_IMPLEMENTATION.md" -ForegroundColor White
    Write-Host "   - GUIDE_INSTALLATION_PHASE_2.md" -ForegroundColor White
    Write-Host "   - EXEMPLES_UTILISATION_PHASE_2.md" -ForegroundColor White
} else {
    Write-Error "❌ INSTALLATION INCOMPLÈTE"
    Write-Host ""
    Write-Host "Certains fichiers sont manquants. Veuillez vérifier les erreurs ci-dessus." -ForegroundColor Red
}

Write-Host ""
Write-Host "========================================" -ForegroundColor Cyan
Write-Host ""

# Pause pour voir les résultats
Read-Host "Appuyez sur Entrée pour terminer"

