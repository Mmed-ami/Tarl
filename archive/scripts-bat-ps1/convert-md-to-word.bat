@echo off
chcp 65001 >nul
echo ================================================
echo   Convertisseur Markdown vers Word
echo ================================================
echo.

python convert_md_to_word.py %*

pause

