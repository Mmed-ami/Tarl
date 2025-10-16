# Script pour mettre à jour l'utilisateur admin
$body = @{
    firstName = "Administrateur"
    lastName = "TARL"
} | ConvertTo-Json

try {
    # Trouver l'utilisateur admin
    $response = Invoke-RestMethod -Uri "http://localhost:8081/api/users/public/all" -Method GET
    $adminUser = $response | Where-Object { $_.email -like "*admin*" -or $_.role -eq "ADMIN" } | Select-Object -First 1
    
    if ($adminUser) {
        Write-Host "Utilisateur admin trouvé: $($adminUser.email)"
        Write-Host "ID: $($adminUser.id)"
        
        # Mettre à jour l'utilisateur
        $updateResponse = Invoke-RestMethod -Uri "http://localhost:8081/api/users/$($adminUser.id)" -Method PUT -Body $body -ContentType "application/json"
        Write-Host "Utilisateur mis à jour avec succès"
    } else {
        Write-Host "Aucun utilisateur admin trouvé"
    }
} catch {
    Write-Host "Erreur: $($_.Exception.Message)"
}
