@echo off
chcp 65001 >nul
echo ═══════════════════════════════════════════════════════════════
echo   NETTOYAGE COMPLET DU PROJET
echo ═══════════════════════════════════════════════════════════════
echo.

REM Archiver TOUS les fichiers SQL sauf essentiels
echo 📦 Archivage TOUS les scripts SQL...
for %%f in (*.sql) do (
    if not "%%f"=="DATABASE_SCHEMA.sql" (
        if not "%%f"=="create-admin-user.sql" (
            move /Y "%%f" "archive\scripts-sql\" >nul 2>&1
        )
    )
)

REM Archiver TOUS les scripts .bat sauf démarrage
echo 💻 Archivage scripts BAT...
for %%f in (*.bat) do (
    if not "%%f"=="demarrer-plateforme.bat" (
        if not "%%f"=="start.bat" (
            if not "%%f"=="nettoyer.bat" (
                if not "%%f"=="nettoyer-complet.bat" (
                    move /Y "%%f" "archive\scripts-powershell\" >nul 2>&1
                )
            )
        )
    )
)

REM Archiver TOUS les scripts .ps1 sauf démarrage
echo 💻 Archivage scripts PowerShell...
for %%f in (*.ps1) do (
    if not "%%f"=="demarrer-plateforme.ps1" (
        if not "%%f"=="start-backend.ps1" (
            if not "%%f"=="start-plateforme-tarl.ps1" (
                if not "%%f"=="start-plateforme-tarl-fixed.ps1" (
                    move /Y "%%f" "archive\scripts-powershell\" >nul 2>&1
                )
            )
        )
    )
)

REM Archiver TOUS les .js et .json racine
echo 📦 Archivage JS/JSON...
for %%f in (*.js *.json) do (
    if not "%%f"=="package.json" (
        if not "%%f"=="package-lock.json" (
            move /Y "%%f" "archive\scripts-powershell\" >nul 2>&1
        )
    )
)

REM Archiver TOUS les .py sauf algorithmes_ia.py
echo 🐍 Archivage Python...
for %%f in (*.py) do (
    if not "%%f"=="algorithmes_ia.py" (
        move /Y "%%f" "archive\scripts-python\" >nul 2>&1
    )
)

REM Archiver TOUS les .sh
echo 📦 Archivage scripts shell...
for %%f in (*.sh) do (
    move /Y "%%f" "archive\scripts-powershell\" >nul 2>&1
)

REM Archiver TOUS les .txt
echo 📄 Archivage fichiers TXT...
for %%f in (*.txt) do (
    move /Y "%%f" "archive\documentation-ancienne\" >nul 2>&1
)

REM Archiver PRESQUE TOUS les .md sauf essentiels
echo 📄 Archivage documentation MD...
for %%f in (*.md) do (
    if not "%%f"=="README.md" (
        if not "%%f"=="CAHIER_DES_CHARGES_COMPLET.md" (
            if not "%%f"=="API_SPECIFICATIONS.md" (
                if not "%%f"=="PFE_MASTER_DOCUMENT.md" (
                    if not "%%f"=="PLAN_DE_TESTS.md" (
                        if not "%%f"=="INDEX_ANALYSE_COMPLETE_PROJET.md" (
                            if not "%%f"=="ANALYSE_COMPLETE_PROJET_PARTIE_1.md" (
                                if not "%%f"=="ANALYSE_COMPLETE_PROJET_PARTIE_2.md" (
                                    if not "%%f"=="ANALYSE_COMPLETE_PROJET_PARTIE_3.md" (
                                        if not "%%f"=="RESUME_VISUEL_ANALYSE_COMPLETE.md" (
                                            if not "%%f"=="DEMARRAGE_RAPIDE.md" (
                                                if not "%%f"=="DEMARRAGE_ULTRA_RAPIDE.md" (
                                                    if not "%%f"=="START_HERE_COMPLET.md" (
                                                        if not "%%f"=="NETTOYAGE_EFFECTUE.md" (
                                                            move /Y "%%f" "archive\documentation-ancienne\" >nul 2>&1
                                                        )
                                                    )
                                                )
                                            )
                                        )
                                    )
                                )
                            )
                        )
                    )
                )
            )
        )
    )
)

echo.
echo ═══════════════════════════════════════════════════════════════
echo   ✅ NETTOYAGE COMPLET TERMINÉ!
echo ═══════════════════════════════════════════════════════════════
echo.
echo ✅ FICHIERS GARDÉS À LA RACINE:
echo   • README.md
echo   • CAHIER_DES_CHARGES_COMPLET.md
echo   • API_SPECIFICATIONS.md
echo   • PFE_MASTER_DOCUMENT.md
echo   • INDEX_ANALYSE_COMPLETE_PROJET.md
echo   • ANALYSE_COMPLETE_PROJET_PARTIE_*.md (3 fichiers)
echo   • DEMARRAGE_RAPIDE.md
echo   • docker-compose.yml
echo   • package.json
echo   • DATABASE_SCHEMA.sql
echo   • algorithmes_ia.py
echo   • demarrer-plateforme.ps1/bat
echo   • start.bat
echo.
echo 📁 Tout le reste dans: .\archive\
echo.
pause

