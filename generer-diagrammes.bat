@echo off
chcp 65001 >nul
title Générateur de Diagrammes pour Rapport PFE

cls
echo ╔══════════════════════════════════════════════════════════════════╗
echo ║     📊 GÉNÉRATEUR DE DIAGRAMMES POUR RAPPORTS PFE               ║
echo ╔══════════════════════════════════════════════════════════════════╗
echo.

python creer_diagrammes_rapport.py

pause



