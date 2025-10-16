@echo off
chcp 65001 >nul
title Créer des Exemples de Graphiques

cls
echo ═══════════════════════════════════════════════════════════════════
echo    📊 CRÉATION DE GRAPHIQUES D'EXEMPLE POUR RAPPORT PFE
echo ═══════════════════════════════════════════════════════════════════
echo.
echo Ce script va créer 5 graphiques d'exemple professionnels :
echo.
echo   1. Graphique en barres
echo   2. Graphique en courbes (évolution)
echo   3. Camembert (répartition)
echo   4. Graphique comparatif (plusieurs séries)
echo   5. Graphique horizontal (compétences)
echo.
echo ═══════════════════════════════════════════════════════════════════
echo.

python exemple_graphique_simple.py

echo.
echo ═══════════════════════════════════════════════════════════════════
echo.
pause



