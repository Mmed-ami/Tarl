@echo off
chcp 65001 >nul
cls

powershell -ExecutionPolicy Bypass -File "%~dp0afficher-resume-prevention-doublons.ps1"

