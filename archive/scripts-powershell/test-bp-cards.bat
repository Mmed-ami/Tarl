@echo off
chcp 65001 >nul
title Test BP Cards - Design Banque Populaire

echo.
echo =====================================
echo    🏦 TEST BP CARDS - DESIGN BP    
echo =====================================
echo.

powershell -ExecutionPolicy Bypass -File "%~dp0test-bp-cards.ps1"

pause

