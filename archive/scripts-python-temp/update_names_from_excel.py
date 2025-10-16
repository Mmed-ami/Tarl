#!/usr/bin/env python3
# -*- coding: utf-8 -*-
import json

print("Generation du script SQL avec les vrais noms d'Excel...")

# Charger les données de l'Excel
with open('students_from_excel.json', 'r', encoding='utf-8') as f:
    data = json.load(f)

all_students = data['students']

# Filtrer uniquement les classes APG (CE1-CE6)
apg_students = [s for s in all_students if 'APG' in s['classe']]

print(f"Total eleves dans Excel: {len(all_students)}")
print(f"Eleves APG (CE1-CE6): {len(apg_students)}")

# Générer le script SQL
with open('update_names_from_excel.sql', 'w', encoding='utf-8') as f:
    f.write("-- Mise a jour des noms depuis Excel\n\n")
    
    for i, student in enumerate(apg_students, 1):
        code = student['code']
        email = student['email']
        last_name = student['last_name'].replace("'", "''")
        first_name = student['first_name'].replace("'", "''")
        
        f.write(f"""-- Eleve {i}: {code}
UPDATE students s
SET first_name = '{first_name}',
    last_name = '{last_name}',
    updated_at = NOW()
FROM users u
WHERE s.user_id = u.id 
  AND u.email = '{email}';

""")
        
        if i % 100 == 0:
            print(f"Progression: {i}/{len(apg_students)}")
    
    f.write("\n-- Verification\n")
    f.write("""
SELECT 
    COUNT(*) as total,
    COUNT(CASE WHEN first_name = 'Eleve' THEN 1 END) as still_eleve,
    COUNT(CASE WHEN first_name != 'Eleve' THEN 1 END) as updated
FROM students;
""")

print(f"\nScript genere: update_names_from_excel.sql")
print(f"Total: {len(apg_students)} eleves APG")

