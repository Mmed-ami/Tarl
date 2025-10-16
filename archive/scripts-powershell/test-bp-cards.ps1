# Script de test pour les cartes BP Style
# Inspiré du design de la Banque Populaire

Write-Host ""
Write-Host "=====================================" -ForegroundColor Cyan
Write-Host "   🏦 TEST BP CARDS - DESIGN BP    " -ForegroundColor Green
Write-Host "=====================================" -ForegroundColor Cyan
Write-Host ""

Write-Host "📋 Ce script va :" -ForegroundColor Yellow
Write-Host "   1. Vérifier les composants BP Cards" -ForegroundColor White
Write-Host "   2. Démarrer le backend et frontend" -ForegroundColor White
Write-Host "   3. Ouvrir la page de démonstration" -ForegroundColor White
Write-Host ""

# Vérifier si les fichiers existent
Write-Host "🔍 Vérification des fichiers..." -ForegroundColor Yellow
$files = @(
    "frontend\src\components\ui\BPCard.jsx",
    "frontend\src\pages\redesign\BPCardsShowcase.jsx",
    "DESIGN_BP_CARDS_README.md"
)

$allFilesExist = $true
foreach ($file in $files) {
    if (Test-Path $file) {
        Write-Host "   ✅ $file" -ForegroundColor Green
    } else {
        Write-Host "   ❌ $file - MANQUANT!" -ForegroundColor Red
        $allFilesExist = $false
    }
}

if (-not $allFilesExist) {
    Write-Host ""
    Write-Host "❌ Erreur : Certains fichiers sont manquants!" -ForegroundColor Red
    Write-Host "   Consultez DESIGN_BP_CARDS_README.md pour plus d'informations" -ForegroundColor Yellow
    pause
    exit 1
}

Write-Host ""
Write-Host "✅ Tous les fichiers sont présents!" -ForegroundColor Green
Write-Host ""

# Demander confirmation
Write-Host "❓ Voulez-vous démarrer l'application? (O/N)" -ForegroundColor Yellow
$response = Read-Host
if ($response -ne "O" -and $response -ne "o") {
    Write-Host "❌ Annulé par l'utilisateur" -ForegroundColor Red
    exit 0
}

Write-Host ""
Write-Host "🚀 Démarrage de l'application..." -ForegroundColor Cyan
Write-Host ""

# Fonction pour tuer les processus Node.js
function Stop-NodeProcesses {
    Write-Host "🛑 Arrêt des processus Node.js existants..." -ForegroundColor Yellow
    Get-Process node -ErrorAction SilentlyContinue | Stop-Process -Force -ErrorAction SilentlyContinue
    Start-Sleep -Seconds 2
}

# Arrêter les processus existants
Stop-NodeProcesses

# Vérifier si les dossiers existent
if (-not (Test-Path "backend")) {
    Write-Host "❌ Dossier backend non trouvé!" -ForegroundColor Red
    pause
    exit 1
}

if (-not (Test-Path "frontend")) {
    Write-Host "❌ Dossier frontend non trouvé!" -ForegroundColor Red
    pause
    exit 1
}

# Démarrer le backend
Write-Host "📦 Démarrage du backend..." -ForegroundColor Cyan
$backendJob = Start-Job -ScriptBlock {
    Set-Location $using:PWD
    cd backend
    npm run dev
}

Write-Host "   ✅ Backend démarré (Job ID: $($backendJob.Id))" -ForegroundColor Green
Write-Host "   ⏳ Attente de 5 secondes..." -ForegroundColor Yellow
Start-Sleep -Seconds 5

# Démarrer le frontend
Write-Host ""
Write-Host "🎨 Démarrage du frontend..." -ForegroundColor Cyan
$frontendJob = Start-Job -ScriptBlock {
    Set-Location $using:PWD
    cd frontend
    $env:BROWSER = "none"
    npm start
}

Write-Host "   ✅ Frontend démarré (Job ID: $($frontendJob.Id))" -ForegroundColor Green
Write-Host "   ⏳ Attente de 15 secondes..." -ForegroundColor Yellow
Start-Sleep -Seconds 15

# Afficher les URLs
Write-Host ""
Write-Host "=====================================" -ForegroundColor Green
Write-Host "   ✅ APPLICATION DÉMARRÉE!         " -ForegroundColor Green
Write-Host "=====================================" -ForegroundColor Green
Write-Host ""
Write-Host "📍 URLs disponibles:" -ForegroundColor Yellow
Write-Host "   🏦 BP Cards Showcase:  http://localhost:3000/bp-cards" -ForegroundColor Cyan
Write-Host "   🏠 Accueil:            http://localhost:3000/" -ForegroundColor Cyan
Write-Host "   🎨 Design Showcase:    http://localhost:3000/showcase" -ForegroundColor Cyan
Write-Host "   🌟 Fusion Design:      http://localhost:3000/fusion" -ForegroundColor Cyan
Write-Host ""
Write-Host "🔧 Backend API:          http://localhost:5000" -ForegroundColor Cyan
Write-Host ""

# Ouvrir le navigateur
Write-Host "🌐 Ouverture du navigateur..." -ForegroundColor Yellow
Start-Sleep -Seconds 2
Start-Process "http://localhost:3000/bp-cards"

Write-Host ""
Write-Host "=====================================" -ForegroundColor Yellow
Write-Host "   📖 GUIDE D'UTILISATION           " -ForegroundColor Yellow
Write-Host "=====================================" -ForegroundColor Yellow
Write-Host ""
Write-Host "Sur la page BP Cards Showcase, vous trouverez:" -ForegroundColor White
Write-Host ""
Write-Host "1. 📊 Cartes de Statistiques" -ForegroundColor Cyan
Write-Host "   - Affichage de KPIs avec tendances" -ForegroundColor Gray
Write-Host "   - Variantes: primary, success, info, warning" -ForegroundColor Gray
Write-Host ""
Write-Host "2. ✨ Cartes de Fonctionnalités" -ForegroundColor Cyan
Write-Host "   - Présentation des fonctionnalités" -ForegroundColor Gray
Write-Host "   - Avec liste de features et bouton d'action" -ForegroundColor Gray
Write-Host ""
Write-Host "3. 🚀 Cartes d'Action" -ForegroundColor Cyan
Write-Host "   - Appels à l'action clairs" -ForegroundColor Gray
Write-Host "   - Boutons intégrés" -ForegroundColor Gray
Write-Host ""
Write-Host "4. 🎨 Cartes Personnalisées" -ForegroundColor Cyan
Write-Host "   - Citations motivantes" -ForegroundColor Gray
Write-Host "   - Listes de tâches" -ForegroundColor Gray
Write-Host "   - Barres de progression" -ForegroundColor Gray
Write-Host ""
Write-Host "5. 📱 Cartes Responsives" -ForegroundColor Cyan
Write-Host "   - Grandes cartes avec plusieurs sections" -ForegroundColor Gray
Write-Host "   - Notifications et analyses" -ForegroundColor Gray
Write-Host ""

Write-Host "=====================================" -ForegroundColor Magenta
Write-Host "   🎨 CARACTÉRISTIQUES DU DESIGN   " -ForegroundColor Magenta
Write-Host "=====================================" -ForegroundColor Magenta
Write-Host ""
Write-Host "✨ Design inspiré de la Banque Populaire:" -ForegroundColor White
Write-Host "   • Palette bleu (#006699) et vert (#00a65a)" -ForegroundColor Gray
Write-Host "   • Bordures subtiles avec effets de survol" -ForegroundColor Gray
Write-Host "   • Ombres douces et transitions fluides" -ForegroundColor Gray
Write-Host "   • Icônes modernes avec animations" -ForegroundColor Gray
Write-Host "   • Typographie claire et professionnelle" -ForegroundColor Gray
Write-Host ""

Write-Host "=====================================" -ForegroundColor Yellow
Write-Host "   💡 ASTUCE                        " -ForegroundColor Yellow
Write-Host "=====================================" -ForegroundColor Yellow
Write-Host ""
Write-Host "Pour utiliser ces cartes dans votre code:" -ForegroundColor White
Write-Host ""
Write-Host "import BPCard from '@/components/ui/BPCard';" -ForegroundColor Cyan
Write-Host "// ou" -ForegroundColor Gray
Write-Host "import { BPCard, BPStatCard } from '@/components/ui';" -ForegroundColor Cyan
Write-Host ""
Write-Host "Consultez DESIGN_BP_CARDS_README.md pour plus d'exemples!" -ForegroundColor Yellow
Write-Host ""

# Afficher les logs
Write-Host "=====================================" -ForegroundColor Cyan
Write-Host "   📝 LOGS EN TEMPS RÉEL           " -ForegroundColor Cyan
Write-Host "=====================================" -ForegroundColor Cyan
Write-Host ""
Write-Host "Les logs des services s'affichent ci-dessous..." -ForegroundColor White
Write-Host "Appuyez sur Ctrl+C pour arrêter les services" -ForegroundColor Yellow
Write-Host ""

# Attendre et afficher les logs
try {
    while ($true) {
        Start-Sleep -Seconds 1
        
        # Afficher les logs du backend
        $backendOutput = Receive-Job -Job $backendJob -ErrorAction SilentlyContinue
        if ($backendOutput) {
            Write-Host "[BACKEND] $backendOutput" -ForegroundColor Blue
        }
        
        # Afficher les logs du frontend
        $frontendOutput = Receive-Job -Job $frontendJob -ErrorAction SilentlyContinue
        if ($frontendOutput) {
            Write-Host "[FRONTEND] $frontendOutput" -ForegroundColor Green
        }
        
        # Vérifier si les jobs sont toujours en cours
        if ($backendJob.State -ne "Running" -and $frontendJob.State -ne "Running") {
            Write-Host ""
            Write-Host "⚠️ Les services se sont arrêtés!" -ForegroundColor Yellow
            break
        }
    }
} catch {
    Write-Host ""
    Write-Host "🛑 Arrêt demandé..." -ForegroundColor Yellow
} finally {
    # Nettoyage
    Write-Host ""
    Write-Host "🧹 Nettoyage..." -ForegroundColor Yellow
    
    Stop-Job -Job $backendJob -ErrorAction SilentlyContinue
    Stop-Job -Job $frontendJob -ErrorAction SilentlyContinue
    Remove-Job -Job $backendJob -Force -ErrorAction SilentlyContinue
    Remove-Job -Job $frontendJob -Force -ErrorAction SilentlyContinue
    
    Stop-NodeProcesses
    
    Write-Host "✅ Nettoyage terminé!" -ForegroundColor Green
    Write-Host ""
    Write-Host "👋 Merci d'avoir testé les BP Cards!" -ForegroundColor Cyan
    Write-Host ""
}

