#!/usr/bin/env python3
# -*- coding: utf-8 -*-
import PyPDF2
import re
import json

# Lire le PDF
pdf = PyPDF2.PdfReader('ListEleve_20250124 -7-31.pdf')

print("="*70)
print("ANALYSE COMPLÈTE DU PDF - LISTES D'ÉLÈVES")
print("="*70)

all_students = []
classes_info = []

# Pattern pour détecter les lignes d'élèves (commence par un numéro)
student_pattern = re.compile(r'^(\d+)\s+(D\d+)\s+(.+)$', re.MULTILINE)

for page_num in range(len(pdf.pages)):
    page_text = pdf.pages[page_num].extract_text()
    
    # Chercher les informations de classe
    if 'اﻟﻘﺴﻢ' in page_text or 'القسم' in page_text:
        lines = page_text.split('\n')
        for line in lines:
            if 'APG' in line or 'PS' in line or 'CE' in line:
                classes_info.append({
                    'page': page_num + 1,
                    'classe': line.strip()
                })
    
    # Compter les lignes qui commencent par un code D suivi de chiffres
    student_codes = re.findall(r'D\d{9,}', page_text)
    
    if student_codes:
        print(f"\nPage {page_num + 1}: {len(student_codes)} élèves détectés")
        all_students.extend(student_codes)

print("\n" + "="*70)
print(f"RÉSUMÉ GLOBAL")
print("="*70)
print(f"Nombre total de pages: {len(pdf.pages)}")
print(f"Nombre total d'élèves: {len(all_students)}")
print(f"Nombre de classes détectées: {len(classes_info)}")

# Afficher les classes trouvées
if classes_info:
    print(f"\n{'-'*70}")
    print("CLASSES DÉTECTÉES:")
    print(f"{'-'*70}")
    for i, info in enumerate(classes_info, 1):
        print(f"{i}. Page {info['page']}: {info['classe']}")

# Sauvegarder les codes étudiants
with open('student_codes.json', 'w', encoding='utf-8') as f:
    json.dump({
        'total_students': len(all_students),
        'total_pages': len(pdf.pages),
        'student_codes': all_students,
        'classes': classes_info
    }, f, ensure_ascii=False, indent=2)

print(f"\n{'='*70}")
print("Codes étudiants sauvegardés dans: student_codes.json")
print("="*70)

