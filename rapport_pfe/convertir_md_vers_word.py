#!/usr/bin/env python3
# -*- coding: utf-8 -*-
"""
Script de Conversion Markdown → Word (.docx)
Rapport de Projet de Fin d'Études - Plateforme TARL
"""

import os
import re
from pathlib import Path

try:
    from docx import Document
    from docx.shared import Pt, Inches, RGBColor
    from docx.enum.text import WD_ALIGN_PARAGRAPH
    from docx.enum.style import WD_STYLE_TYPE
except ImportError:
    print("❌ Erreur : La bibliothèque python-docx n'est pas installée.")
    print("")
    print("📥 Pour installer :")
    print("   pip install python-docx")
    print("")
    print("Puis relancez ce script.")
    input("\nAppuyez sur Entrée pour quitter...")
    exit(1)

def creer_styles_document(doc):
    """Configure les styles du document Word."""
    styles = doc.styles
    
    # Style Titre 1
    if 'Titre 1 Custom' not in [s.name for s in styles]:
        titre1 = styles.add_style('Titre 1 Custom', WD_STYLE_TYPE.PARAGRAPH)
        titre1.font.size = Pt(18)
        titre1.font.bold = True
        titre1.font.color.rgb = RGBColor(0, 51, 102)  # Bleu foncé

def convertir_markdown_vers_word(fichier_md, fichier_docx):
    """
    Convertit un fichier Markdown en Word.
    
    Args:
        fichier_md: Chemin du fichier .md source
        fichier_docx: Chemin du fichier .docx destination
    """
    print(f"   Conversion de {os.path.basename(fichier_md)}...", end=" ")
    
    try:
        # Lire le fichier Markdown
        with open(fichier_md, 'r', encoding='utf-8') as f:
            contenu = f.read()
        
        # Créer un document Word
        doc = Document()
        
        # Configurer les styles
        creer_styles_document(doc)
        
        # Parser le Markdown ligne par ligne
        lignes = contenu.split('\n')
        
        for ligne in lignes:
            ligne = ligne.rstrip()
            
            # Titre de niveau 1 (# Titre)
            if ligne.startswith('# ') and not ligne.startswith('##'):
                texte = ligne[2:].strip()
                p = doc.add_heading(texte, level=1)
                
            # Titre de niveau 2 (## Titre)
            elif ligne.startswith('## ') and not ligne.startswith('###'):
                texte = ligne[3:].strip()
                doc.add_heading(texte, level=2)
                
            # Titre de niveau 3 (### Titre)
            elif ligne.startswith('### ') and not ligne.startswith('####'):
                texte = ligne[4:].strip()
                doc.add_heading(texte, level=3)
                
            # Titre de niveau 4 (#### Titre)
            elif ligne.startswith('#### '):
                texte = ligne[5:].strip()
                doc.add_heading(texte, level=4)
                
            # Ligne horizontale (---)
            elif ligne.strip() == '---':
                doc.add_paragraph()  # Saut de ligne
                
            # Puce (-)
            elif ligne.startswith('- '):
                texte = ligne[2:].strip()
                # Nettoyer le Markdown basique
                texte = re.sub(r'\*\*(.*?)\*\*', r'\1', texte)  # **gras**
                texte = re.sub(r'\*(.*?)\*', r'\1', texte)      # *italique*
                doc.add_paragraph(texte, style='List Bullet')
                
            # Liste numérotée
            elif re.match(r'^\d+\. ', ligne):
                texte = re.sub(r'^\d+\. ', '', ligne).strip()
                texte = re.sub(r'\*\*(.*?)\*\*', r'\1', texte)
                doc.add_paragraph(texte, style='List Number')
                
            # Ligne vide
            elif ligne.strip() == '':
                # Pas d'action (les paragraphes Word gèrent l'espacement)
                pass
                
            # Bloc de code (```)
            elif ligne.strip().startswith('```'):
                # Ignorer les marqueurs de code (géré séparément)
                pass
                
            # Texte normal
            else:
                if ligne.strip():
                    # Nettoyer le Markdown basique
                    texte = ligne
                    texte = re.sub(r'\*\*(.*?)\*\*', r'\1', texte)  # **gras**
                    texte = re.sub(r'\*(.*?)\*', r'\1', texte)      # *italique*
                    texte = re.sub(r'`(.*?)`', r'\1', texte)        # `code`
                    
                    p = doc.add_paragraph(texte)
        
        # Sauvegarder le document Word
        doc.save(fichier_docx)
        
        print("✅", end="")
        return True
        
    except Exception as e:
        print(f"❌ Erreur : {str(e)}")
        return False

def main():
    """Fonction principale de conversion."""
    print()
    print("╔════════════════════════════════════════════════════════╗")
    print("║  CONVERSION MARKDOWN → WORD                            ║")
    print("║  Rapport de Projet de Fin d'Études - Plateforme TARL   ║")
    print("╚════════════════════════════════════════════════════════╝")
    print()
    
    # Dossier de sortie
    dossier_sortie = Path("rapport_word")
    dossier_sortie.mkdir(exist_ok=True)
    print(f"📁 Dossier de sortie : {dossier_sortie}/")
    print()
    
    # Liste des fichiers à convertir
    fichiers = [
        ("00_PAGES_PRELIMINAIRES.md", "00_Pages_Preliminaires.docx"),
        ("00_INTRODUCTION_GENERALE.md", "01_Introduction_Generale.docx"),
        ("01_CHAPITRE_1_CONTEXTE_ET_PROBLEMATIQUE.md", "02_Chapitre_1_Contexte.docx"),
        ("02_CHAPITRE_2_ETAT_DE_LART.md", "03_Chapitre_2_Etat_de_lArt.docx"),
        ("03_CHAPITRE_3_PARTIE_1_ANALYSE_BESOINS.md", "04_Chapitre_3_Partie_1_Analyse.docx"),
        ("03_CHAPITRE_3_PARTIE_2_UML.md", "05_Chapitre_3_Partie_2_UML.docx"),
        ("03_CHAPITRE_3_PARTIE_3_CONCEPTION_TECHNIQUE.md", "06_Chapitre_3_Partie_3_Conception.docx"),
        ("04_CHAPITRE_4_REALISATION.md", "07_Chapitre_4_Partie_1_Realisation.docx"),
        ("04_CHAPITRE_4_PARTIE_2_TESTS_DEPLOIEMENT.md", "08_Chapitre_4_Partie_2_Tests.docx"),
        ("05_CONCLUSION_GENERALE.md", "09_Conclusion_Generale.docx"),
        ("06_ANNEXES.md", "10_Annexes.docx")
    ]
    
    total = len(fichiers)
    succes = 0
    erreurs = 0
    
    print(f"📚 Conversion de {total} fichiers...")
    print()
    
    # Convertir chaque fichier
    for i, (source, destination) in enumerate(fichiers, 1):
        print(f"[{i}/{total}]", end=" ")
        
        # Vérifier que le fichier source existe
        if not Path(source).exists():
            print(f"   {source} - ❌ Fichier non trouvé")
            erreurs += 1
            continue
        
        # Convertir
        chemin_sortie = dossier_sortie / destination
        if convertir_markdown_vers_word(source, str(chemin_sortie)):
            succes += 1
        else:
            erreurs += 1
        
        print()
    
    print()
    print("━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━")
    print()
    print("📊 RÉSUMÉ :")
    print(f"   ✅ Fichiers convertis : {succes}/{total}")
    
    if erreurs > 0:
        print(f"   ❌ Erreurs : {erreurs}")
    else:
        print(f"   ❌ Erreurs : 0 🎉")
    
    print(f"   📂 Dossier : {dossier_sortie}/")
    print()
    
    if succes == total:
        print("🎉 Conversion terminée avec succès !")
        print()
        print(f"👉 Ouvrez le dossier '{dossier_sortie}' pour voir vos fichiers Word.")
    else:
        print("⚠️  Conversion terminée avec des erreurs.")
    
    print()
    input("Appuyez sur Entrée pour quitter...")

if __name__ == "__main__":
    main()

