#!/usr/bin/env python3
# -*- coding: utf-8 -*-
import PyPDF2
import sys

# Ouvrir le fichier PDF
pdf_path = 'ListEleve_20250124 -7-31.pdf'

print(f"Lecture du fichier: {pdf_path}")
print("=" * 60)

try:
    with open(pdf_path, 'rb') as file:
        pdf_reader = PyPDF2.PdfReader(file)
        
        print(f"Nombre de pages: {len(pdf_reader.pages)}")
        print("=" * 60)
        
        # Lire les 3 premières pages
        for page_num in range(min(3, len(pdf_reader.pages))):
            print(f"\n--- PAGE {page_num + 1} ---\n")
            page = pdf_reader.pages[page_num]
            text = page.extract_text()
            print(text[:2000])  # Afficher les 2000 premiers caractères
            print("\n...")
            
        # Sauvegarder tout le contenu dans un fichier texte
        output_file = 'liste_eleves_pdf_extract.txt'
        with open(output_file, 'w', encoding='utf-8') as out:
            for page_num in range(len(pdf_reader.pages)):
                page = pdf_reader.pages[page_num]
                text = page.extract_text()
                out.write(f"\n{'='*60}\n")
                out.write(f"PAGE {page_num + 1}\n")
                out.write(f"{'='*60}\n")
                out.write(text)
                out.write("\n\n")
        
        print(f"\n\nContenu complet sauvegardé dans: {output_file}")
        
except Exception as e:
    print(f"Erreur: {e}")
    import traceback
    traceback.print_exc()

