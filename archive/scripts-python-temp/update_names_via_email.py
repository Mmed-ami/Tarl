#!/usr/bin/env python3
# -*- coding: utf-8 -*-
import json

print("Generation du script SQL (version 2)...")

# Charger les données
with open('students_with_real_names.json', 'r', encoding='utf-8') as f:
    data = json.load(f)

students = data['students']

# Générer le script SQL
with open('update_names_v2.sql', 'w', encoding='utf-8') as f:
    f.write("-- Mise a jour des noms via email\n\n")
    
    for i, student in enumerate(students, 1):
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
            print(f"Progression: {i}/{len(students)}")
    
    f.write("\n-- Verification\n")
    f.write("""
SELECT 
    COUNT(*) as total,
    COUNT(CASE WHEN first_name = 'Eleve' THEN 1 END) as still_eleve,
    COUNT(CASE WHEN first_name != 'Eleve' THEN 1 END) as updated
FROM students;
""")

print(f"\nScript genere: update_names_v2.sql")
print(f"Total: {len(students)} eleves")

