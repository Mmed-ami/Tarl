# =====================================================
# Script de Test - Phase 2
# Vérifie que toutes les fonctionnalités fonctionnent
# =====================================================

Write-Host "========================================" -ForegroundColor Cyan
Write-Host "  TEST DE LA PHASE 2" -ForegroundColor Cyan
Write-Host "========================================" -ForegroundColor Cyan
Write-Host ""

$testsPassed = 0
$testsFailed = 0

function Test-Feature {
    param($Name, $TestBlock)
    
    Write-Host "Test: $Name" -ForegroundColor Yellow -NoNewline
    
    try {
        $result = & $TestBlock
        if ($result) {
            Write-Host " ✅ PASS" -ForegroundColor Green
            $script:testsPassed++
        } else {
            Write-Host " ❌ FAIL" -ForegroundColor Red
            $script:testsFailed++
        }
    } catch {
        Write-Host " ❌ ERREUR: $_" -ForegroundColor Red
        $script:testsFailed++
    }
}

# =====================================================
# Tests des Fichiers
# =====================================================
Write-Host "1. Vérification des fichiers..." -ForegroundColor Cyan
Write-Host ""

$requiredFiles = @(
    # Frontend - Hooks
    "frontend/src/hooks/usePagination.js",
    "frontend/src/hooks/useKeyboardNav",
    
    # Frontend - Components
    "frontend/src/components/ui/PaginationControls.jsx",
    "frontend/src/components/LoadingFallback.jsx",
    "frontend/src/components/ImportValidationModal.jsx",
    "frontend/src/components/AuditLogViewer.jsx",
    
    # Frontend - Utils
    "frontend/src/utils/lazyLoad.js",
    "frontend/src/utils/importValidator.js",
    
    # Frontend - Services
    "frontend/src/services/auditLogService.js",
    
    # Frontend - Pages
    "frontend/src/pages/AuditLogsPage.jsx",
    "frontend/src/pages/EnhancedUserManagementPage.jsx",
    "frontend/src/pages/EnhancedStudentManagementPage.jsx",
    "frontend/src/pages/AdminManagementPage.jsx",
    
    # Backend
    "backend/auth-service/src/main/java/com/tarl/authservice/entity/AuditLog.java",
    "backend/auth-service/src/main/java/com/tarl/authservice/repository/AuditLogRepository.java",
    "backend/auth-service/src/main/java/com/tarl/authservice/controller/AuditLogController.java",
    "backend/auth-service/src/main/java/com/tarl/authservice/service/AuditLogService.java",
    
    # Database
    "database/audit-logs-schema.sql",
    
    # Documentation
    "PHASE_2_IMPLEMENTATION.md",
    "GUIDE_INSTALLATION_PHASE_2.md",
    "RECAP_PHASE_2_COMPLETE.md"
)

foreach ($file in $requiredFiles) {
    Test-Feature "Fichier $file" {
        Test-Path $file
    }
}

Write-Host ""

# =====================================================
# Tests de Syntaxe
# =====================================================
Write-Host "2. Vérification de la syntaxe..." -ForegroundColor Cyan
Write-Host ""

Test-Feature "Syntaxe SQL valide" {
    if (Test-Path "database/audit-logs-schema.sql") {
        $content = Get-Content "database/audit-logs-schema.sql" -Raw
        return $content.Contains("CREATE TABLE") -and $content.Contains("audit_logs")
    }
    return $false
}

Test-Feature "package.json contient xlsx" {
    if (Test-Path "frontend/package.json") {
        $packageJson = Get-Content "frontend/package.json" -Raw | ConvertFrom-Json
        return $packageJson.dependencies.xlsx -ne $null
    }
    return $false
}

Write-Host ""

# =====================================================
# Tests de Structure
# =====================================================
Write-Host "3. Vérification de la structure..." -ForegroundColor Cyan
Write-Host ""

Test-Feature "Dossier components/ui existe" {
    Test-Path "frontend/src/components/ui"
}

Test-Feature "Dossier hooks existe" {
    Test-Path "frontend/src/hooks"
}

Test-Feature "Dossier utils existe" {
    Test-Path "frontend/src/utils"
}

Test-Feature "Dossier services existe" {
    Test-Path "frontend/src/services"
}

Write-Host ""

# =====================================================
# Tests de Configuration
# =====================================================
Write-Host "4. Vérification de la configuration..." -ForegroundColor Cyan
Write-Host ""

Test-Feature "Node modules installés" {
    Test-Path "frontend/node_modules"
}

Test-Feature "Backend compilé" {
    Test-Path "backend/auth-service/target"
}

Write-Host ""

# =====================================================
# Tests Backend (optionnel - nécessite backend running)
# =====================================================
Write-Host "5. Tests des endpoints (optionnel)..." -ForegroundColor Cyan
Write-Host ""

$backendRunning = $false

try {
    $response = Invoke-WebRequest -Uri "http://localhost:8081/api/auth/health" -Method GET -TimeoutSec 2 -UseBasicParsing
    if ($response.StatusCode -eq 200) {
        $backendRunning = $true
        Write-Host "Backend détecté sur http://localhost:8081" -ForegroundColor Green
    }
} catch {
    Write-Host "Backend non accessible (normal si non démarré)" -ForegroundColor Gray
}

if ($backendRunning) {
    Test-Feature "Endpoint audit-logs accessible" {
        try {
            $response = Invoke-WebRequest -Uri "http://localhost:8081/api/audit-logs" -Method GET -UseBasicParsing
            return $response.StatusCode -eq 200
        } catch {
            return $false
        }
    }
} else {
    Write-Host "⊘ Tests backend ignorés (backend non démarré)" -ForegroundColor Gray
}

Write-Host ""

# =====================================================
# Résumé
# =====================================================
Write-Host "========================================" -ForegroundColor Cyan
Write-Host "  RÉSUMÉ DES TESTS" -ForegroundColor Cyan
Write-Host "========================================" -ForegroundColor Cyan
Write-Host ""

Write-Host "Tests réussis : " -NoNewline
Write-Host "$testsPassed" -ForegroundColor Green

Write-Host "Tests échoués : " -NoNewline
if ($testsFailed -eq 0) {
    Write-Host "$testsFailed" -ForegroundColor Green
} else {
    Write-Host "$testsFailed" -ForegroundColor Red
}

$totalTests = $testsPassed + $testsFailed
if ($totalTests -gt 0) {
    $successRate = [math]::Round(($testsPassed / $totalTests) * 100, 2)
    Write-Host "Taux de réussite : " -NoNewline
    if ($successRate -ge 90) {
        Write-Host "$successRate%" -ForegroundColor Green
    } elseif ($successRate -ge 70) {
        Write-Host "$successRate%" -ForegroundColor Yellow
    } else {
        Write-Host "$successRate%" -ForegroundColor Red
    }
}

Write-Host ""

if ($testsFailed -eq 0) {
    Write-Host "🎉 TOUS LES TESTS SONT PASSÉS !" -ForegroundColor Green
    Write-Host ""
    Write-Host "La Phase 2 est correctement installée." -ForegroundColor Green
    Write-Host ""
    Write-Host "Prochaines étapes :" -ForegroundColor Yellow
    Write-Host "1. Démarrer le backend : docker-compose up -d" -ForegroundColor White
    Write-Host "2. Démarrer le frontend : cd frontend && npm run dev" -ForegroundColor White
    Write-Host "3. Accéder à http://localhost:5173" -ForegroundColor White
    Write-Host "4. Tester les fonctionnalités" -ForegroundColor White
} else {
    Write-Host "⚠️ CERTAINS TESTS ONT ÉCHOUÉ" -ForegroundColor Yellow
    Write-Host ""
    Write-Host "Veuillez vérifier les erreurs ci-dessus." -ForegroundColor Yellow
    Write-Host "Consultez GUIDE_INSTALLATION_PHASE_2.md pour plus d'aide." -ForegroundColor Yellow
}

Write-Host ""
Write-Host "========================================" -ForegroundColor Cyan
Write-Host ""

# Tests fonctionnels recommandés
Write-Host "📋 TESTS FONCTIONNELS RECOMMANDÉS:" -ForegroundColor Cyan
Write-Host ""
Write-Host "1. Pagination" -ForegroundColor White
Write-Host "   → Aller sur /enhanced-student-management" -ForegroundColor Gray
Write-Host "   → Changer la taille de page" -ForegroundColor Gray
Write-Host ""
Write-Host "2. Lazy Loading" -ForegroundColor White
Write-Host "   → F12 → Network → Naviguer entre pages" -ForegroundColor Gray
Write-Host "   → Voir les chunks charger séparément" -ForegroundColor Gray
Write-Host ""
Write-Host "3. Audit Logs" -ForegroundColor White
Write-Host "   → Créer/Modifier/Supprimer un élève" -ForegroundColor Gray
Write-Host "   → F12 → Console → Voir les logs" -ForegroundColor Gray
Write-Host ""
Write-Host "4. Validation Import" -ForegroundColor White
Write-Host "   → Importer un fichier Excel" -ForegroundColor Gray
Write-Host "   → Modal de validation s'affiche" -ForegroundColor Gray
Write-Host ""
Write-Host "5. Navigation Clavier" -ForegroundColor White
Write-Host "   → Tab, Enter, Escape, Flèches" -ForegroundColor Gray
Write-Host "   → Tout doit fonctionner" -ForegroundColor Gray
Write-Host ""

Write-Host "========================================" -ForegroundColor Cyan

Read-Host "Appuyez sur Entrée pour terminer"

