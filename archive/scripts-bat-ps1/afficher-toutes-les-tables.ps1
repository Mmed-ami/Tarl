# Script pour afficher toutes les tables de chaque base de données TARL
# Auteur: Plateforme TARL
# Description: Affiche les tables de toutes les bases de données

$ErrorActionPreference = "Continue"

# Configuration
$pgHost = "localhost"
$pgPort = "5433"
$pgUser = "postgres"
$env:PGPASSWORD = "SecureP@ssw0rd2023"

# Liste des bases de données
$databases = @(
    "tarl_users",
    "tarl_assessments",
    "tarl_content",
    "tarl_ai",
    "tarl_analytics"
)

Write-Host "========================================" -ForegroundColor Cyan
Write-Host "   TABLES DES BASES DE DONNEES TARL" -ForegroundColor Cyan
Write-Host "========================================" -ForegroundColor Cyan
Write-Host ""

foreach ($db in $databases) {
    Write-Host "📊 BASE DE DONNEES: $db" -ForegroundColor Yellow
    Write-Host "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━" -ForegroundColor Yellow
    
    # Requête pour lister les tables
    $query = "SELECT schemaname, tablename, tableowner FROM pg_tables WHERE schemaname = 'public' ORDER BY tablename;"
    
    try {
        $result = & psql -h $pgHost -p $pgPort -U $pgUser -d $db -t -A -F "," -c $query 2>&1
        
        if ($LASTEXITCODE -eq 0) {
            if ($result) {
                $tables = $result | Where-Object { $_ -and $_.Trim() -ne "" }
                
                if ($tables.Count -gt 0) {
                    Write-Host "Tables trouvées: $($tables.Count)" -ForegroundColor Green
                    Write-Host ""
                    
                    $tableNumber = 1
                    foreach ($table in $tables) {
                        $parts = $table.Split(',')
                        if ($parts.Count -ge 2) {
                            $tableName = $parts[1]
                            Write-Host "  $tableNumber. $tableName" -ForegroundColor White
                            
                            # Compter les lignes dans la table
                            $countQuery = "SELECT COUNT(*) FROM $tableName;"
                            $count = & psql -h $pgHost -p $pgPort -U $pgUser -d $db -t -A -c $countQuery 2>$null
                            if ($count -match '^\d+$') {
                                Write-Host "     → $count lignes" -ForegroundColor Gray
                            }
                            $tableNumber++
                        }
                    }
                } else {
                    Write-Host "  Aucune table trouvée" -ForegroundColor Red
                }
            } else {
                Write-Host "  Aucune table trouvée" -ForegroundColor Red
            }
        } else {
            Write-Host "  ⚠ Erreur de connexion à la base $db" -ForegroundColor Red
            Write-Host "  $result" -ForegroundColor Red
        }
    }
    catch {
        Write-Host "  ❌ Erreur: $_" -ForegroundColor Red
    }
    
    Write-Host ""
}

Write-Host "========================================" -ForegroundColor Cyan
Write-Host "Exploration terminée!" -ForegroundColor Green
Write-Host "========================================" -ForegroundColor Cyan

# Nettoyer la variable d'environnement
$env:PGPASSWORD = $null

