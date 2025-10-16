#!/usr/bin/env python3
# -*- coding: utf-8 -*-
import json

print("Génération du script SQL d'importation (VERSION FINALE)...")

# Charger les données
with open('students_data.json', 'r', encoding='utf-8') as f:
    data = json.load(f)

students = data['students']
classes = data['classes']

# Générer le script SQL
with open('import_students_final.sql', 'w', encoding='utf-8') as f:
    f.write("-- Script d'importation des élèves TARL (VERSION FINALE)\n\n")
    
    f.write("-- ÉTAPE 1: Suppression des élèves existants\n")
    f.write("DELETE FROM class_students;\n")
    f.write("DELETE FROM students;\n")
    f.write("DELETE FROM users WHERE role = 'STUDENT';\n\n")
    
    f.write("-- ÉTAPE 2: Création des 25 classes\n\n")
    
    for classe in classes:
        # Ex: 1APG-1 -> class_name=1APG-1, level=CE1, group_number=1
        class_name = classe['nom'].replace("'", "''")
        level = classe['niveau']  # CE1, CE2, etc.
        group_num = classe['section']  # 1, 2, 3, etc.
        
        f.write(f"""INSERT INTO classes (class_name, level, group_number, academic_year, school, max_students, status, created_at, updated_at)
VALUES ('{class_name}', '{level}', {group_num}, '2024-2025', 'École Mohamed Hassar', 40, 'ACTIVE', NOW(), NOW())
ON CONFLICT (level, group_number, academic_year) DO NOTHING;
""")
    
    f.write("\n-- ÉTAPE 3: Création des utilisateurs et élèves\n\n")
    
    for i, student in enumerate(students, 1):
        email = student['email']  # D240029062@tarl.ma
        password = student['code']  # D240029062
        code = student['code']
        
        # Utiliser le code comme nom
        last_name = code
        first_name = "Eleve"
        
        birth_date = student.get('birth_date', 'NULL')
        class_name = student['classe'].replace("'", "''")
        class_level = student['niveau_scolaire']  # CE1, CE2, etc.
        
        if birth_date != 'NULL':
            birth_date = f"'{birth_date}'"
        
        f.write(f"""
-- Élève {i}: {code}
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, created_at, updated_at)
    VALUES ('{email}', '{password}', 'STUDENT', true, NOW(), NOW())
    RETURNING id
),
new_student AS (
    INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, status, created_at, updated_at)
    SELECT id, '{first_name}', '{last_name}', {birth_date}, '{class_level}', 'École Mohamed Hassar', 'ACTIVE', NOW(), NOW()
    FROM new_user
    RETURNING id
)
INSERT INTO class_students (class_id, student_id, created_at, updated_at)
SELECT c.id, ns.id, NOW(), NOW()
FROM new_student ns, classes c
WHERE c.class_name = '{class_name}' AND c.academic_year = '2024-2025';
""")
        
        if i % 100 == 0:
            print(f"Progression: {i}/{len(students)} élèves")
    
    f.write("\n-- FIN DU SCRIPT\n")

print(f"\nScript SQL final généré: import_students_final.sql")
print(f"   - {len(classes)} classes")
print(f"   - {len(students)} élèves")

