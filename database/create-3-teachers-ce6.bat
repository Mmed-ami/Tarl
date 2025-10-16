@echo off
REM =====================================================
REM CRÉATION DES 3 ENSEIGNANTS POUR CE6
REM =====================================================

cd /d "%~dp0"
PowerShell.exe -ExecutionPolicy Bypass -File "%~dp0create-3-teachers-ce6.ps1"
pause
