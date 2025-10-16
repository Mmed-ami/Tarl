#!/usr/bin/env python3
# -*- coding: utf-8 -*-
import PyPDF2
import re
import json
import pandas as pd

print("="*80)
print("EXTRACTION DES VRAIS NOMS ET PRÉNOMS DU PDF")
print("="*80)

# Lire le PDF
pdf = PyPDF2.PdfReader('ListEleve_20250124 -7-31.pdf')

all_students = []

for page_num in range(len(pdf.pages)):
    page_text = pdf.pages[page_num].extract_text()
    lines = page_text.split('\n')
    
    # Variables pour cette page
    current_class = None
    school_level = None
    
    # Identifier la classe et le niveau
    for line in lines:
        if 'APG' in line or 'ابتدائي' in line or 'أولي' in line:
            if 'APG-' in line or 'PS' in line:
                class_match = re.search(r'(PS\d+|[1-6]APG|CE[1-6])-\d+', line)
                if class_match:
                    current_class = class_match.group(0)
        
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
    
    # Extraire les élèves avec leurs noms
    for line in lines:
        # Chercher le code étudiant
        code_match = re.search(r'(D\d{9,})', line)
        
        if code_match:
            student_code = code_match.group(1)
            
            # Extraire les parties de la ligne
            parts = line.strip().split()
            
            try:
                # Trouver l'index du code
                code_idx = parts.index(student_code)
                
                # Le nom de famille est généralement juste après le code
                # Le prénom est après le nom de famille
                last_name = ""
                first_name = ""
                
                if code_idx + 1 < len(parts):
                    last_name = parts[code_idx + 1]
                
                if code_idx + 2 < len(parts):
                    first_name = parts[code_idx + 2]
                    # Parfois le prénom est composé de plusieurs mots
                    if code_idx + 3 < len(parts):
                        # Vérifier si ce n'est pas le genre
                        next_word = parts[code_idx + 3]
                        if next_word not in ['ذكر', 'أنثى', 'MALE', 'FEMALE']:
                            first_name += ' ' + next_word
                
                # Déterminer le genre
                gender = 'MALE'
                if 'أنثى' in line or 'انثى' in line:
                    gender = 'FEMALE'
                
                # Chercher la date de naissance
                birth_date = None
                date_match = re.search(r'(\d{4})-(\d{2})-(\d{2})', line)
                if date_match:
                    birth_date = date_match.group(0)
                
                student_data = {
                    'code': student_code,
                    'last_name': last_name,
                    'first_name': first_name,
                    'email': f"{student_code}@tarl.ma",
                    'password': student_code,
                    'gender': gender,
                    'birth_date': birth_date,
                    'classe': current_class if current_class else f"CLASSE_PAGE_{page_num+1}",
                    'niveau_scolaire': school_level if school_level else 'CE1',
                    'page': page_num + 1
                }
                
                all_students.append(student_data)
                
            except (ValueError, IndexError) as e:
                continue
    
    if (page_num + 1) % 5 == 0:
        print(f"Page {page_num + 1}/{len(pdf.pages)} traitée - {len(all_students)} élèves extraits")

print(f"\n{'='*80}")
print(f"EXTRACTION TERMINÉE")
print(f"{'='*80}")
print(f"Total élèves extraits: {len(all_students)}")

# Sauvegarder
with open('students_with_real_names.json', 'w', encoding='utf-8') as f:
    json.dump({'students': all_students}, f, ensure_ascii=False, indent=2)

# Créer un CSV pour vérification
df = pd.DataFrame(all_students)
df.to_csv('students_with_real_names.csv', index=False, encoding='utf-8-sig')

print(f"\nFichiers créés:")
print(f"  - students_with_real_names.json")
print(f"  - students_with_real_names.csv")

# Afficher quelques exemples
print(f"\n{'='*80}")
print("EXEMPLES D'ÉLÈVES EXTRAITS:")
print(f"{'='*80}")
for i, student in enumerate(all_students[:10], 1):
    print(f"{i}. Code: {student['code']}")
    print(f"   Nom: {student['last_name']} | Prénom: {student['first_name']}")
    print(f"   Classe: {student['classe']} | Genre: {student['gender']}")
    print(f"   Email: {student['email']}")
    print()

