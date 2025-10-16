#!/usr/bin/env python3
# -*- coding: utf-8 -*-
import json
import pandas as pd

print("Export final avec les vrais noms de l'Excel...")

# Charger les données de l'Excel
with open('students_from_excel.json', 'r', encoding='utf-8') as f:
    data = json.load(f)

all_students = data['students']

# Filtrer uniquement les APG
apg_students = [s for s in all_students if 'APG' in s['classe']]

# Créer le DataFrame
records = []
for student in apg_students:
    records.append({
        'Code Etudiant': student['code'],
        'Nom': student['last_name'],
        'Prenom': student['first_name'],
        'Nom Complet': f"{student['first_name']} {student['last_name']}",
        'Email': student['email'],
        'Mot de passe': student['code'],
        'Genre': 'بنت' if student['gender'] == 'FEMALE' else 'ولد',
        'Date de naissance': student.get('birth_date', ''),
        'Classe': student['classe']
    })

df = pd.DataFrame(records)

# Export 1: Fichier complet FINAL
output1 = 'IDENTIFIANTS_COMPLETS_FINAL.xlsx'
df.to_excel(output1, index=False, sheet_name='Tous les élèves')
print(f"Fichier cree: {output1} ({len(df)} eleves)")

# Export 2: Par classe FINAL
for classe in sorted(df['Classe'].unique()):
    df_classe = df[df['Classe'] == classe]
    filename = f'IDENTIFIANTS_FINAL_{classe}.xlsx'
    df_classe.to_excel(filename, index=False, sheet_name=classe)
    print(f"Fichier cree: {filename} ({len(df_classe)} eleves)")

# Export 3: Format impression simple
df_simple = df[['Nom Complet', 'Email', 'Mot de passe', 'Classe']].copy()
output3 = 'CODES_CONNEXION_FINAL.xlsx'
df_simple.to_excel(output3, index=False, sheet_name='Codes')
print(f"Fichier cree: {output3}")

# Export 4: Statistiques par classe
stats = df.groupby('Classe').agg({
    'Code Etudiant': 'count',
    'Genre': lambda x: f"{sum(x == 'ولد')} garcons / {sum(x == 'بنت')} filles"
}).rename(columns={'Code Etudiant': 'Nombre élèves', 'Genre': 'Répartition'})
stats_file = 'STATISTIQUES_FINAL.xlsx'
stats.to_excel(stats_file, sheet_name='Statistiques')
print(f"Fichier cree: {stats_file}")

print(f"\nTotal: {len(df)} eleves avec leurs vrais noms arabes!")
print("Tous les fichiers FINAUX sont prets pour distribution!")

