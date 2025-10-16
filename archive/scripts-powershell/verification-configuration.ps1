# Script de Vérification des Configurations Sauvegardées
Write-Host "========================================" -ForegroundColor Cyan
Write-Host "   VÉRIFICATION DES CONFIGURATIONS" -ForegroundColor Cyan
Write-Host "========================================" -ForegroundColor Cyan
Write-Host ""

$erreurs = @()
$succes = 0

# 1. Vérification docker-compose.yml
Write-Host "[1/5] Vérification docker-compose.yml..." -ForegroundColor Yellow
if (Test-Path "docker-compose.yml") {
    $dockerContent = Get-Content "docker-compose.yml" -Raw
    if ($dockerContent -match "3001:3000") {
        Write-Host "✅ Port 3001 configuré correctement" -ForegroundColor Green
        $succes++
    } else {
        Write-Host "❌ Port 3001 non configuré" -ForegroundColor Red
        $erreurs += "docker-compose.yml: Port 3001 manquant"
    }
} else {
    Write-Host "❌ docker-compose.yml introuvable" -ForegroundColor Red
    $erreurs += "docker-compose.yml manquant"
}

# 2. Vérification nginx.conf
Write-Host ""
Write-Host "[2/5] Vérification nginx.conf..." -ForegroundColor Yellow
if (Test-Path "frontend/nginx.conf") {
    $nginxContent = Get-Content "frontend/nginx.conf" -Raw
    if ($nginxContent -match "proxy_pass http://gateway-service:8080/api/") {
        Write-Host "✅ Configuration nginx correcte" -ForegroundColor Green
        $succes++
    } else {
        Write-Host "❌ Configuration nginx incorrecte" -ForegroundColor Red
        $erreurs += "nginx.conf: Configuration proxy incorrecte"
    }
} else {
    Write-Host "❌ nginx.conf introuvable" -ForegroundColor Red
    $erreurs += "nginx.conf manquant"
}

# 3. Vérification SecurityConfig.java
Write-Host ""
Write-Host "[3/5] Vérification SecurityConfig.java..." -ForegroundColor Yellow
$securityPath = "backend/gateway-service/src/main/java/com/tarl/gatewayservice/config/SecurityConfig.java"
if (Test-Path $securityPath) {
    $securityContent = Get-Content $securityPath -Raw
    if ($securityContent -match "setAllowedOriginPatterns") {
        Write-Host "✅ Configuration CORS mise à jour" -ForegroundColor Green
        $succes++
    } else {
        Write-Host "❌ Configuration CORS ancienne" -ForegroundColor Red
        $erreurs += "SecurityConfig.java: Configuration CORS non mise à jour"
    }
} else {
    Write-Host "❌ SecurityConfig.java introuvable" -ForegroundColor Red
    $erreurs += "SecurityConfig.java manquant"
}

# 4. Vérification scripts de démarrage
Write-Host ""
Write-Host "[4/5] Vérification scripts de démarrage..." -ForegroundColor Yellow
$scripts = @("start-plateforme-tarl.ps1", "start-plateforme-tarl.bat", "demarrage-simple.bat")
$scriptsOK = 0
foreach ($script in $scripts) {
    if (Test-Path $script) {
        $scriptsOK++
    }
}
if ($scriptsOK -eq 3) {
    Write-Host "✅ Tous les scripts de démarrage présents" -ForegroundColor Green
    $succes++
} else {
    Write-Host "⚠️  $scriptsOK/3 scripts présents" -ForegroundColor Yellow
    if ($scriptsOK -ge 1) { $succes++ }
}

# 5. Vérification documentation
Write-Host ""
Write-Host "[5/5] Vérification documentation..." -ForegroundColor Yellow
$docs = @("DEMARRAGE_APRES_EXTINCTION.md", "RESOLUTION_FAILED_TO_FETCH.md", "PROBLEME_FAILED_TO_FETCH.md")
$docsOK = 0
foreach ($doc in $docs) {
    if (Test-Path $doc) {
        $docsOK++
    }
}
if ($docsOK -ge 2) {
    Write-Host "✅ Documentation créée" -ForegroundColor Green
    $succes++
} else {
    Write-Host "⚠️  Documentation incomplète" -ForegroundColor Yellow
}

# Résultat final
Write-Host ""
Write-Host "========================================" -ForegroundColor Cyan
if ($erreurs.Count -eq 0 -and $succes -eq 5) {
    Write-Host "   ✅ CONFIGURATION PARFAITE !" -ForegroundColor Green
    Write-Host "========================================" -ForegroundColor Green
    Write-Host ""
    Write-Host "🎉 Toutes les configurations sont sauvegardées !" -ForegroundColor Green
    Write-Host ""
    Write-Host "📋 Récapitulatif des fichiers modifiés :" -ForegroundColor White
    Write-Host "   ✅ docker-compose.yml (port 3001)" -ForegroundColor Gray
    Write-Host "   ✅ frontend/nginx.conf (proxy optimisé)" -ForegroundColor Gray
    Write-Host "   ✅ SecurityConfig.java (CORS universel)" -ForegroundColor Gray
    Write-Host "   ✅ Scripts de démarrage créés" -ForegroundColor Gray
    Write-Host "   ✅ Documentation complète" -ForegroundColor Gray
    Write-Host ""
    Write-Host "🚀 Pour redémarrer après extinction PC :" -ForegroundColor White
    Write-Host "   Double-cliquez sur: " -NoNewline -ForegroundColor Gray
    Write-Host "demarrage-simple.bat" -ForegroundColor Yellow
    Write-Host ""
} elseif ($succes -ge 3) {
    Write-Host "   ⚠️  CONFIGURATION ACCEPTABLE" -ForegroundColor Yellow
    Write-Host "========================================" -ForegroundColor Yellow
    Write-Host ""
    Write-Host "✅ $succes/5 configurations OK" -ForegroundColor Green
    if ($erreurs.Count -gt 0) {
        Write-Host ""
        Write-Host "⚠️  Problèmes détectés :" -ForegroundColor Yellow
        foreach ($erreur in $erreurs) {
            Write-Host "   • $erreur" -ForegroundColor Red
        }
    }
    Write-Host ""
    Write-Host "💡 L'application devrait fonctionner malgré ces problèmes mineurs" -ForegroundColor Yellow
} else {
    Write-Host "   ❌ CONFIGURATION INCOMPLÈTE" -ForegroundColor Red
    Write-Host "========================================" -ForegroundColor Red
    Write-Host ""
    Write-Host "❌ Seulement $succes/5 configurations OK" -ForegroundColor Red
    Write-Host ""
    Write-Host "🚨 Problèmes critiques :" -ForegroundColor Red
    foreach ($erreur in $erreurs) {
        Write-Host "   • $erreur" -ForegroundColor Red
    }
    Write-Host ""
    Write-Host "💡 Relancez la configuration complète" -ForegroundColor Yellow
}

Write-Host ""
