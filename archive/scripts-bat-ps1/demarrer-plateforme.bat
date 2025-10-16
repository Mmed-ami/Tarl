@echo off
chcp 65001 > nul
title Plateforme TARL - Démarrage
color 0B

echo.
echo ╔════════════════════════════════════════════════════════════╗
echo ║                                                            ║
echo ║          🎓 PLATEFORME TARL - DEMARRAGE 🎓                ║
echo ║                                                            ║
echo ╚════════════════════════════════════════════════════════════╝
echo.

powershell -ExecutionPolicy Bypass -File "%~dp0demarrer-plateforme.ps1"

pause

