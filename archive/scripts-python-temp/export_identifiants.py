#!/usr/bin/env python3
# -*- coding: utf-8 -*-
import pandas as pd
import subprocess
import json

print("="*80)
print("EXPORT DES IDENTIFIANTS ÉLÈVES EN EXCEL")
print("="*80)

# Connexion à la base de données via psql
db_config = {
    'host': 'localhost',
    'port': '5433',
    'user': 'postgres',
    'password': 'SecureP@ssw0rd2023',
    'database': 'tarl_users'
}

# Query pour récupérer tous les élèves avec leurs classes
query = """
SELECT 
    s.id as student_id,
    s.last_name as code_etudiant,
    u.email,
    s.last_name as mot_de_passe,
    s.first_name || ' ' || s.last_name as nom_complet,
    s.date_of_birth as date_naissance,
    s.class_level as niveau,
    c.class_name as classe,
    c.group_number as groupe
FROM students s
JOIN users u ON s.user_id = u.id
LEFT JOIN class_students cs ON s.id = cs.student_id
LEFT JOIN classes c ON cs.class_id = c.id
WHERE u.role = 'STUDENT'
ORDER BY c.level, c.group_number, s.id;
"""

# Exécuter la requête
import os
os.environ['PGPASSWORD'] = db_config['password']

cmd = f"psql -h {db_config['host']} -p {db_config['port']} -U {db_config['user']} -d {db_config['database']} -t -A -F'|' -c \"{query}\""

result = subprocess.run(cmd, shell=True, capture_output=True, text=True, encoding='utf-8')

# Parser les résultats
lines = result.stdout.strip().split('\n')
data = []

for line in lines:
    if line.strip():
        parts = line.split('|')
        if len(parts) >= 9:
            data.append({
                'ID': parts[0],
                'Code Étudiant': parts[1],
                'Email': parts[2],
                'Mot de passe': parts[3],
                'Nom complet': parts[4],
                'Date de naissance': parts[5] if parts[5] else '',
                'Niveau': parts[6],
                'Classe': parts[7] if parts[7] else '',
                'Groupe': parts[8] if parts[8] else ''
            })

df = pd.DataFrame(data)

# Export 1: Fichier complet avec tous les élèves
output_file1 = 'IDENTIFIANTS_TOUS_ELEVES.xlsx'
df.to_excel(output_file1, index=False, sheet_name='Tous les élèves')
print(f"\n✅ Fichier créé: {output_file1}")
print(f"   - {len(df)} élèves")

# Export 2: Un fichier par classe
for classe in df['Classe'].unique():
    if classe and classe != '':
        df_classe = df[df['Classe'] == classe]
        filename = f'IDENTIFIANTS_{classe}.xlsx'
        df_classe.to_excel(filename, index=False, sheet_name=classe)
        print(f"\n✅ Fichier créé: {filename}")
        print(f"   - {len(df_classe)} élèves")

# Export 3: Statistiques
stats = df.groupby('Classe').size().reset_index(name='Nombre élèves')
stats_file = 'STATISTIQUES_CLASSES.xlsx'
stats.to_excel(stats_file, index=False, sheet_name='Statistiques')
print(f"\n✅ Fichier créé: {stats_file}")

# Export 4: Fichier récapitulatif pour impression
df_print = df[['Code Étudiant', 'Email', 'Mot de passe', 'Classe']].copy()
df_print.columns = ['Code', 'Email de connexion', 'Mot de passe', 'Classe']
print_file = 'CODES_CONNEXION_IMPRESSION.xlsx'
df_print.to_excel(print_file, index=False, sheet_name='Codes de connexion')
print(f"\n✅ Fichier créé: {print_file}")

print("\n" + "="*80)
print("EXPORT TERMINÉ!")
print("="*80)
print(f"\nFichiers générés:")
print(f"  1. {output_file1} - Liste complète")
print(f"  2. IDENTIFIANTS_[CLASSE].xlsx - 25 fichiers (un par classe)")
print(f"  3. {stats_file} - Statistiques")
print(f"  4. {print_file} - Format impression")
print("="*80)

