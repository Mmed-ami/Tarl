@echo off
chcp 65001 > nul
echo === Diversification des noms de famille des étudiants ===
echo.

powershell -ExecutionPolicy Bypass -File "executer-diversification.ps1"

echo.
pause

