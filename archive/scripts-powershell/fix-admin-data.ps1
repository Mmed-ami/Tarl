# Script pour exécuter le SQL et corriger les données admin
$sqlContent = Get-Content "fix-admin-data.sql" -Raw

try {
    # Utiliser l'API pour exécuter le SQL (si disponible) ou utiliser une autre méthode
    Write-Host "Contenu SQL à exécuter:"
    Write-Host $sqlContent
    
    # Alternative: utiliser l'API REST si disponible
    # $body = @{
    #     sql = $sqlContent
    # } | ConvertTo-Json
    
    # $response = Invoke-RestMethod -Uri "http://localhost:8081/api/admin/execute-sql" -Method POST -Body $body -ContentType "application/json"
    
    Write-Host "SQL prêt à être exécuté. Veuillez l'exécuter manuellement dans votre base de données."
} catch {
    Write-Host "Erreur: $($_.Exception.Message)"
}
