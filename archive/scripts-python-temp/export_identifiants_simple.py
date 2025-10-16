#!/usr/bin/env python3
# -*- coding: utf-8 -*-
import pandas as pd
import json

print("Export des identifiants en cours...")

# Charger les données depuis le JSON qu'on a déjà créé
with open('students_data.json', 'r', encoding='utf-8') as f:
    data = json.load(f)

students = data['students']

# Créer le DataFrame
records = []
for student in students:
    records.append({
        'Code Etudiant': student['code'],
        'Email': student['email'],
        'Mot de passe': student['code'],
        'Genre': 'Garcon' if student['gender'] == 'MALE' else 'Fille',
        'Date de naissance': student.get('birth_date', ''),
        'Classe': student['classe'],
        'Niveau': student['niveau_scolaire']
    })

df = pd.DataFrame(records)

# Export 1: Fichier complet
output1 = 'IDENTIFIANTS_TOUS_ELEVES.xlsx'
df.to_excel(output1, index=False)
print(f"Fichier cree: {output1} ({len(df)} eleves)")

# Export 2: Par classe
classes = df['Classe'].unique()
for classe in sorted(classes):
    df_classe = df[df['Classe'] == classe]
    filename = f'IDENTIFIANTS_{classe}.xlsx'
    df_classe.to_excel(filename, index=False)
    print(f"Fichier cree: {filename} ({len(df_classe)} eleves)")

# Export 3: Format simple pour impression
df_simple = df[['Code Etudiant', 'Email', 'Mot de passe', 'Classe']].copy()
output3 = 'CODES_CONNEXION_SIMPLE.xlsx'
df_simple.to_excel(output3, index=False)
print(f"Fichier cree: {output3}")

# Export 4: Statistiques par classe
stats = df.groupby(['Niveau', 'Classe']).size().reset_index(name='Nb Eleves')
output4 = 'STATISTIQUES_PAR_CLASSE.xlsx'
stats.to_excel(output4, index=False)
print(f"Fichier cree: {output4}")

print(f"\nTotal: {len(df)} eleves exportes")
print("Exports termines!")

