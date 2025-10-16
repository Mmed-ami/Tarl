#!/usr/bin/env python3
# -*- coding: utf-8 -*-
import PyPDF2
import re
import json
import pandas as pd

print("="*80)
print("EXTRACTION COMPLÈTE DES ÉLÈVES DU PDF")
print("="*80)

# Lire le PDF
pdf = PyPDF2.PdfReader('ListEleve_20250124 -7-31.pdf')

all_students_data = []
classes_data = []

for page_num in range(len(pdf.pages)):
    page_text = pdf.pages[page_num].extract_text()
    lines = page_text.split('\n')
    
    # Variables pour cette page
    current_class = None
    school_level = None
    
    # Identifier la classe et le niveau
    for line in lines:
        # Chercher le niveau (1APG, 2APG, 3APG, etc.)
        if 'APG' in line or 'ابتدائي' in line or 'أولي' in line:
            if 'APG-' in line or 'PS' in line:
                # Extraire le nom de la classe
                class_match = re.search(r'(PS\d+|[1-6]APG|CE[1-6])-\d+', line)
                if class_match:
                    current_class = class_match.group(0)
                else:
                    # Chercher format alternatif
                    alt_match = re.search(r'(\w+APG-\d+|\w+PS\d+-\d+)', line)
                    if alt_match:
                        current_class = alt_match.group(0)
        
        # Détecter le niveau scolaire
        if 'الأول' in line or '1APG' in line:
            school_level = 'CE1'
        elif 'الثاني' in line or '2APG' in line:
            school_level = 'CE2'
        elif 'الثالث' in line or '3APG' in line:
            school_level = 'CE3'
        elif 'الرابع' in line or '4APG' in line:
            school_level = 'CE4'
        elif 'الخامس' in line or '5APG' in line:
            school_level = 'CE5'
        elif 'السادس' in line or '6APG' in line:
            school_level = 'CE6'
        elif 'أولي' in line or 'PS' in line:
            school_level = 'PRESCOLAIRE'
    
    # Extraire les élèves (chercher les lignes avec code D suivi de chiffres)
    for line in lines:
        # Pattern: numéro + code D + nom + prénom + genre + date
        parts = line.strip().split()
        
        # Chercher le code étudiant
        student_code = None
        for part in parts:
            if re.match(r'D\d{9,}', part):
                student_code = part
                break
        
        if student_code:
            # Essayer d'extraire les autres informations
            try:
                # Le numéro est généralement avant le code
                line_parts = line.strip().split()
                idx = line_parts.index(student_code)
                
                # Extraire les informations disponibles
                num = line_parts[0] if idx > 0 else None
                
                # Le reste après le code contient nom, prénom, genre, date
                remaining = ' '.join(line_parts[idx+1:])
                
                # Déterminer le genre (ذكر = garçon, أنثى = fille)
                gender = 'MALE'
                if 'أنثى' in remaining or 'انثى' in remaining:
                    gender = 'FEMALE'
                
                # Chercher la date de naissance (format: YYYY-MM-DD)
                birth_date = None
                date_match = re.search(r'(\d{4})-(\d{2})-(\d{2})', remaining)
                if date_match:
                    birth_date = date_match.group(0)
                
                student_data = {
                    'numero': num,
                    'code': student_code,
                    'email': f"{student_code}@tarl.ma",
                    'password': student_code,
                    'gender': gender,
                    'birth_date': birth_date,
                    'classe': current_class if current_class else f"CLASSE_PAGE_{page_num+1}",
                    'niveau_scolaire': school_level if school_level else 'CE1',
                    'page': page_num + 1
                }
                
                all_students_data.append(student_data)
                
            except Exception as e:
                print(f"Erreur ligne: {line[:50]}... - {e}")
                continue
    
    # Ajouter la classe si elle n'existe pas déjà
    if current_class and school_level:
        class_exists = any(c['nom'] == current_class for c in classes_data)
        if not class_exists:
            classes_data.append({
                'nom': current_class,
                'niveau': school_level,
                'section': current_class.split('-')[-1] if '-' in current_class else '1',
                'annee': '2024-2025',
                'page': page_num + 1
            })
    
    print(f"Page {page_num + 1}: {len([s for s in all_students_data if s['page'] == page_num + 1])} élèves extraits - Classe: {current_class}")

print("\n" + "="*80)
print(f"RÉSULTATS:")
print("="*80)
print(f"Total élèves extraits: {len(all_students_data)}")
print(f"Total classes extraites: {len(classes_data)}")

# Créer des DataFrames
df_students = pd.DataFrame(all_students_data)
df_classes = pd.DataFrame(classes_data)

# Sauvegarder en CSV
df_students.to_csv('students_extracted.csv', index=False, encoding='utf-8-sig')
df_classes.to_csv('classes_extracted.csv', index=False, encoding='utf-8-sig')

# Sauvegarder en JSON
with open('students_data.json', 'w', encoding='utf-8') as f:
    json.dump({
        'total_students': len(all_students_data),
        'total_classes': len(classes_data),
        'students': all_students_data,
        'classes': classes_data
    }, f, ensure_ascii=False, indent=2)

print(f"\nFichiers créés:")
print(f"  - students_extracted.csv ({len(all_students_data)} lignes)")
print(f"  - classes_extracted.csv ({len(classes_data)} lignes)")
print(f"  - students_data.json")
print("="*80)

# Afficher un aperçu des classes
print("\nCLASSES EXTRAITES:")
print("-"*80)
for i, classe in enumerate(classes_data, 1):
    count = len([s for s in all_students_data if s['classe'] == classe['nom']])
    print(f"{i:2d}. {classe['nom']:15s} | Niveau: {classe['niveau']:12s} | Élèves: {count:3d}")

