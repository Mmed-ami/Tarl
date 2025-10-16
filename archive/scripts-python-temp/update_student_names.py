#!/usr/bin/env python3
# -*- coding: utf-8 -*-
import json

print("Generation du script SQL de mise a jour des noms...")

# Charger les données avec les vrais noms
with open('students_with_real_names.json', 'r', encoding='utf-8') as f:
    data = json.load(f)

students = data['students']

# Générer le script SQL
with open('update_student_names.sql', 'w', encoding='utf-8') as f:
    f.write("-- Script de mise a jour des noms et prenoms des eleves\n\n")
    
    for i, student in enumerate(students, 1):
        code = student['code']
        last_name = student['last_name'].replace("'", "''")  # Échapper les apostrophes
        first_name = student['first_name'].replace("'", "''")
        
        f.write(f"""-- Eleve {i}: {code}
UPDATE students 
SET first_name = '{first_name}',
    last_name = '{last_name}',
    updated_at = NOW()
WHERE last_name = '{code}';

""")
        
        if i % 100 == 0:
            print(f"Progression: {i}/{len(students)}")
    
    f.write("-- Verification\n")
    f.write("SELECT COUNT(*) as total_updates FROM students WHERE first_name != 'Eleve';\n")

print(f"\nScript SQL genere: update_student_names.sql")
print(f"Total: {len(students)} eleves")
print("\nPour appliquer les changements, executez:")
print("  psql -h localhost -p 5433 -U postgres -d tarl_users -f update_student_names.sql")

