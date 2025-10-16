@echo off
chcp 65001 > nul
echo ========================================================================
echo   GÉNÉRATION DE LA PRÉSENTATION POWERPOINT - SOUTENANCE PFE TARL
echo ========================================================================
echo.

REM Vérifier si Python est installé
python --version > nul 2>&1
if %errorlevel% neq 0 (
    echo ❌ ERREUR : Python n'est pas installé ou n'est pas dans le PATH
    echo.
    echo 📥 Veuillez installer Python depuis : https://www.python.org/downloads/
    echo    Assurez-vous de cocher "Add Python to PATH" pendant l'installation
    pause
    exit /b 1
)

echo ✅ Python détecté
python --version
echo.

REM Vérifier si le module python-pptx est installé
python -c "import pptx" 2>nul
if %errorlevel% neq 0 (
    echo 📦 Installation du module python-pptx en cours...
    echo.
    python -m pip install --upgrade pip
    python -m pip install -r requirements_presentation.txt
    echo.
    if %errorlevel% neq 0 (
        echo ❌ ERREUR : Impossible d'installer python-pptx
        pause
        exit /b 1
    )
    echo ✅ Module python-pptx installé avec succès
    echo.
)

echo 🚀 Lancement de la génération de la présentation...
echo.
python generer_presentation.py

if %errorlevel% equ 0 (
    echo.
    echo ========================================================================
    echo ✅ PRÉSENTATION GÉNÉRÉE AVEC SUCCÈS !
    echo ========================================================================
    echo.
    echo 📂 Le fichier PowerPoint a été créé dans ce répertoire
    echo.
    echo 💡 Vous pouvez maintenant :
    echo    1. Ouvrir le fichier .pptx généré
    echo    2. Ajouter vos captures d'écran et diagrammes
    echo    3. Personnaliser les informations
    echo    4. Pratiquer votre présentation
    echo.
) else (
    echo.
    echo ❌ Une erreur s'est produite lors de la génération
    echo.
)

pause

