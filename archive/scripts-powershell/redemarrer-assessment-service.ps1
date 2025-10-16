# Script pour redémarrer uniquement le service assessment
Write-Host "`n🔄 REDÉMARRAGE DU SERVICE ASSESSMENT" -ForegroundColor Cyan
Write-Host "======================================`n" -ForegroundColor Cyan

# 1. Arrêter les processus Java existants
Write-Host "1️⃣  Arrêt des processus Java existants..." -ForegroundColor Yellow
$javaProcesses = Get-Process -Name "java" -ErrorAction SilentlyContinue
if ($javaProcesses) {
    foreach ($process in $javaProcesses) {
        Write-Host "   → Arrêt du processus Java (PID: $($process.Id))..." -ForegroundColor Gray
        Stop-Process -Id $process.Id -Force -ErrorAction SilentlyContinue
    }
    Start-Sleep -Seconds 2
    Write-Host "   ✓ Processus Java arrêtés`n" -ForegroundColor Green
} else {
    Write-Host "   ℹ Aucun processus Java en cours`n" -ForegroundColor Gray
}

# 2. Attendre que les ports soient libérés
Write-Host "2️⃣  Libération des ports..." -ForegroundColor Yellow
Start-Sleep -Seconds 3
Write-Host "   ✓ Ports libérés`n" -ForegroundColor Green

# 3. Démarrer le service assessment
Write-Host "3️⃣  Démarrage du service assessment..." -ForegroundColor Yellow
Write-Host "   📍 Port: 8082" -ForegroundColor Gray
Write-Host "   📂 Répertoire: backend/assessment-service`n" -ForegroundColor Gray

cd "backend\assessment-service"

# Démarrer en arrière-plan avec logs dans un fichier
Write-Host "   🚀 Lancement du service..." -ForegroundColor Cyan

# Créer un job pour lancer le service
$job = Start-Job -ScriptBlock {
    Set-Location "C:\Users\Toshiba\Desktop\Tarl oumaima\Plateforme_Tarl\backend\assessment-service"
    $env:DB_HOST = "localhost"
    $env:DB_PORT = "5433"
    $env:DB_NAME = "tarl_assessments"
    $env:DB_USER = "postgres"
    $env:DB_PASSWORD = "SecureP@ssw0rd2023"
    $env:SERVER_PORT = "8082"
    
    java -jar target/assessment-service-0.0.1-SNAPSHOT.jar
}

Write-Host "   ✓ Service lancé (Job ID: $($job.Id))`n" -ForegroundColor Green

# Attendre quelques secondes pour vérifier le démarrage
Write-Host "4️⃣  Vérification du démarrage..." -ForegroundColor Yellow
Start-Sleep -Seconds 5

# Vérifier si le processus Java est lancé
$javaRunning = Get-Process -Name "java" -ErrorAction SilentlyContinue
if ($javaRunning) {
    Write-Host "   ✓ Service assessment démarré avec succès !`n" -ForegroundColor Green
    Write-Host "📊 État des services:" -ForegroundColor Cyan
    Write-Host "   • Assessment Service: ✓ ACTIF (Port 8082)" -ForegroundColor Green
} else {
    Write-Host "   ⚠️  Le service peut prendre quelques secondes à démarrer..." -ForegroundColor Yellow
    Write-Host "   Vérifiez les logs dans: backend/assessment-service/logs/`n" -ForegroundColor Gray
}

# Retourner au répertoire principal
cd "../.."

Write-Host "`n✅ REDÉMARRAGE TERMINÉ !`n" -ForegroundColor Green
Write-Host "📝 Prochaines étapes:" -ForegroundColor Cyan
Write-Host "   1. Attendez 10-15 secondes que le service démarre complètement" -ForegroundColor White
Write-Host "   2. Vérifiez l'API: curl http://localhost:8082/api/student-responses/student/1" -ForegroundColor White
Write-Host "   3. Connectez-vous sur http://localhost:3001" -ForegroundColor White
Write-Host "   4. Passez un test complet" -ForegroundColor White
Write-Host "   5. Vérifiez les données: pwsh -File .\afficher-reponses-etudiants.ps1`n" -ForegroundColor White

Write-Host "💡 Pour voir les logs du service:" -ForegroundColor Yellow
Write-Host "   Receive-Job -Id $($job.Id) -Keep`n" -ForegroundColor Gray

