#!/usr/bin/env python3
# -*- coding: utf-8 -*-
import pandas as pd
import json

excel_file = r"C:\Users\Toshiba\Desktop\ListEleve_20250124 .xlsx"

print("Extraction des noms depuis Excel...")

# Lire avec openpyxl pour voir les feuilles
import openpyxl
wb = openpyxl.load_workbook(excel_file)

all_students = []
errors = 0

for sheet_name in wb.sheetnames:
    # Ignorer les feuilles préscolaire si nécessaire
    # On garde tout pour l'instant
    
    try:
        # Lire la feuille avec pandas
        df = pd.read_excel(excel_file, sheet_name=sheet_name, header=9)
        
        # Les colonnes devraient être: ر.ت, الرمز, النسب, الإسم, النوع, تاريخ الإزدياد, مكان الازدياد
        # En position: 0=numero, 1=code, 2=nom, 3=prenom, 4=genre, 5=date_naissance, 6=lieu
        
        for idx, row in df.iterrows():
            # Vérifier si la ligne contient un code étudiant
            if pd.notna(row.iloc[1]) and str(row.iloc[1]).startswith('D'):
                code = str(row.iloc[1]).strip()
                last_name = str(row.iloc[2]).strip() if pd.notna(row.iloc[2]) else ""
                first_name = str(row.iloc[3]).strip() if pd.notna(row.iloc[3]) else ""
                
                # Genre
                gender_text = str(row.iloc[4]).strip() if pd.notna(row.iloc[4]) else ""
                gender = 'FEMALE' if 'أنثى' in gender_text or 'انثى' in gender_text else 'MALE'
                
                # Date de naissance
                birth_date = None
                if pd.notna(row.iloc[5]):
                    try:
                        birth_date = pd.to_datetime(row.iloc[5]).strftime('%Y-%m-%d')
                    except:
                        birth_date = str(row.iloc[5])
                
                student_data = {
                    'code': code,
                    'last_name': last_name,
                    'first_name': first_name,
                    'email': f"{code}@tarl.ma",
                    'password': code,
                    'gender': gender,
                    'birth_date': birth_date,
                    'classe': sheet_name
                }
                
                all_students.append(student_data)
        
        print(f"Feuille {sheet_name}: {len([s for s in all_students if s['classe'] == sheet_name])} eleves")
        
    except Exception as e:
        print(f"Erreur feuille {sheet_name}: {e}")
        errors += 1

print(f"\nTotal eleves extraits: {len(all_students)}")
print(f"Erreurs: {errors}")

# Sauvegarder
with open('students_from_excel.json', 'w', encoding='utf-8') as f:
    json.dump({'students': all_students}, f, ensure_ascii=False, indent=2)

# Créer un CSV
df_all = pd.DataFrame(all_students)
df_all.to_csv('students_from_excel.csv', index=False, encoding='utf-8-sig')

print("\nFichiers crees:")
print("  - students_from_excel.json")
print("  - students_from_excel.csv")

# Afficher quelques exemples
print(f"\nExemples (premiers 5 eleves):")
for i, student in enumerate(all_students[:5], 1):
    print(f"\n{i}. Code: {student['code']}")
    print(f"   Nom: {student['last_name']}")
    print(f"   Prenom: {student['first_name']}")
    print(f"   Classe: {student['classe']}")

