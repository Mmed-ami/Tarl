# =====================================================
# MENU INTERACTIF - ÉLÈVES CE6
# =====================================================

$DB_HOST = "localhost"
$DB_PORT = "5433"
$DB_NAME = "tarl_users"
$DB_USER = "postgres"
$DB_PASSWORD = "SecureP@ssw0rd2023"

function Show-Menu {
    Clear-Host
    Write-Host "========================================" -ForegroundColor Cyan
    Write-Host "   MENU GESTION ÉLÈVES CE6" -ForegroundColor Cyan
    Write-Host "========================================" -ForegroundColor Cyan
    Write-Host ""
    Write-Host "1. Afficher tous les élèves CE6" -ForegroundColor White
    Write-Host "2. Afficher le résumé (total et statistiques)" -ForegroundColor White
    Write-Host "3. Afficher les élèves par classe" -ForegroundColor White
    Write-Host "4. Vérifier la répartition des groupes" -ForegroundColor White
    Write-Host "5. Afficher le rapport complet (Markdown)" -ForegroundColor White
    Write-Host "6. Compter les élèves par classe" -ForegroundColor White
    Write-Host "7. Quitter" -ForegroundColor Yellow
    Write-Host ""
    Write-Host "========================================" -ForegroundColor Cyan
    Write-Host ""
}

function Execute-SQL {
    param($SqlFile)
    
    $env:PGPASSWORD = $DB_PASSWORD
    & psql -h $DB_HOST -p $DB_PORT -U $DB_USER -d $DB_NAME -f $SqlFile
    Remove-Item Env:\PGPASSWORD -ErrorAction SilentlyContinue
}

function Execute-Query {
    param($Query)
    
    $env:PGPASSWORD = $DB_PASSWORD
    & psql -h $DB_HOST -p $DB_PORT -U $DB_USER -d $DB_NAME -c $Query
    Remove-Item Env:\PGPASSWORD -ErrorAction SilentlyContinue
}

do {
    Show-Menu
    $choice = Read-Host "Choisissez une option (1-7)"
    
    Write-Host ""
    
    switch ($choice) {
        "1" {
            Write-Host "📋 Affichage de tous les élèves CE6..." -ForegroundColor Yellow
            Write-Host ""
            Execute-SQL "afficher-eleves-ce6.sql"
        }
        "2" {
            Write-Host "📊 Affichage du résumé..." -ForegroundColor Yellow
            Write-Host ""
            Execute-SQL "total-eleves-ce6.sql"
        }
        "3" {
            Write-Host "📚 Affichage des élèves par classe..." -ForegroundColor Yellow
            Write-Host ""
            Execute-SQL "afficher-eleves-par-classe.sql"
        }
        "4" {
            Write-Host "🔍 Vérification de la répartition..." -ForegroundColor Yellow
            Write-Host ""
            Execute-SQL "verifier-groupes-ce6.sql"
        }
        "5" {
            Write-Host "📄 Ouverture du rapport complet..." -ForegroundColor Yellow
            Write-Host ""
            if (Test-Path "RAPPORT_REPARTITION_CE6.md") {
                Start-Process "RAPPORT_REPARTITION_CE6.md"
                Write-Host "✅ Rapport ouvert dans votre éditeur par défaut" -ForegroundColor Green
            } else {
                Write-Host "❌ Fichier RAPPORT_REPARTITION_CE6.md introuvable" -ForegroundColor Red
            }
        }
        "6" {
            Write-Host "🔢 Comptage des élèves par classe..." -ForegroundColor Yellow
            Write-Host ""
            $query = @"
SELECT 
    assigned_class AS "Classe",
    COUNT(*) AS "Nombre d'élèves"
FROM students
WHERE class_level = 'CE6' AND assigned_class IS NOT NULL
GROUP BY assigned_class
ORDER BY assigned_class;
"@
            Execute-Query $query
        }
        "7" {
            Write-Host "👋 Au revoir !" -ForegroundColor Green
            break
        }
        default {
            Write-Host "❌ Option invalide. Veuillez choisir entre 1 et 7." -ForegroundColor Red
        }
    }
    
    if ($choice -ne "7") {
        Write-Host ""
        Write-Host "Appuyez sur une touche pour continuer..." -ForegroundColor Gray
        $null = $Host.UI.RawUI.ReadKey("NoEcho,IncludeKeyDown")
    }
    
} while ($choice -ne "7")

