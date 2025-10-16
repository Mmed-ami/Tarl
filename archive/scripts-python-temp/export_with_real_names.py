#!/usr/bin/env python3
# -*- coding: utf-8 -*-
import json
import pandas as pd

print("Export des identifiants avec vrais noms...")

# Charger les données
with open('students_with_real_names.json', 'r', encoding='utf-8') as f:
    data = json.load(f)

students = data['students']

# Créer le DataFrame
records = []
for student in students:
    records.append({
        'Code Etudiant': student['code'],
        'Nom': student['last_name'],
        'Prenom': student['first_name'],
        'Email': student['email'],
        'Mot de passe': student['code'],
        'Genre': 'Garcon' if student['gender'] == 'MALE' else 'Fille',
        'Date de naissance': student.get('birth_date', ''),
        'Classe': student['classe'],
        'Niveau': student['niveau_scolaire']
    })

df = pd.DataFrame(records)

# Export 1: Fichier complet avec vrais noms
output1 = 'IDENTIFIANTS_VRAIS_NOMS.xlsx'
df.to_excel(output1, index=False)
print(f"Fichier cree: {output1} ({len(df)} eleves)")

# Export 2: Par classe avec vrais noms
for classe in sorted(df['Classe'].unique()):
    df_classe = df[df['Classe'] == classe]
    filename = f'IDENTIFIANTS_VRAIS_NOMS_{classe}.xlsx'
    df_classe.to_excel(filename, index=False)
    print(f"Fichier cree: {filename} ({len(df_classe)} eleves)")

# Export 3: Format simple pour impression
df_simple = df[['Code Etudiant', 'Nom', 'Prenom', 'Email', 'Mot de passe', 'Classe']].copy()
output3 = 'CODES_CONNEXION_AVEC_NOMS.xlsx'
df_simple.to_excel(output3, index=False)
print(f"Fichier cree: {output3}")

print(f"\nTotal: {len(df)} eleves exportes avec leurs vrais noms!")

