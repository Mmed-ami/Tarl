#!/usr/bin/env python3
# -*- coding: utf-8 -*-
import json

print("Génération du script SQL d'importation (version 2)...")

# Charger les données
with open('students_data.json', 'r', encoding='utf-8') as f:
    data = json.load(f)

students = data['students']
classes = data['classes']

# Générer le script SQL
with open('import_students_v2.sql', 'w', encoding='utf-8') as f:
    f.write("-- Script d'importation des élèves TARL (Version 2)\n")
    f.write("-- Généré automatiquement\n\n")
    
    f.write("-- ÉTAPE 1: Suppression des élèves existants\n")
    f.write("DELETE FROM class_students;\n")
    f.write("DELETE FROM students;\n")
    f.write("DELETE FROM users WHERE role = 'STUDENT';\n\n")
    
    f.write("-- ÉTAPE 2: Vérification/Création de l'école\n")
    f.write("INSERT INTO schools (name, address, city, region, type, created_at, updated_at)\n")
    f.write("VALUES ('École Mohamed Hassar', 'Tabriquet', 'Salé', 'Rabat-Salé-Kénitra', 'PUBLIC', NOW(), NOW())\n")
    f.write("ON CONFLICT DO NOTHING;\n\n")
    
    f.write("-- ÉTAPE 3: Création des 25 classes\n")
    
    for classe in classes:
        class_name = classe['nom'].replace("'", "''")
        section = classe['section']
        level = classe['niveau']
        year = classe['annee']
        
        f.write(f"""
INSERT INTO classes (name, level, section, academic_year, school_id, created_at, updated_at)
SELECT '{class_name}', '{level}', '{section}', '{year}', s.id, NOW(), NOW()
FROM schools s
WHERE s.name = 'École Mohamed Hassar'
ON CONFLICT (name, academic_year, school_id) DO NOTHING;
""")
    
    f.write("\n-- ÉTAPE 4: Création des utilisateurs et élèves\n\n")
    
    for i, student in enumerate(students, 1):
        email = student['email']
        password = student['code']  # Mot de passe = code étudiant
        code = student['code']
        
        # Utiliser le code comme nom de famille et "Élève" comme prénom
        last_name = code
        first_name = f"Eleve"
        
        birth_date = student.get('birth_date', 'NULL')
        class_name = student['classe'].replace("'", "''")
        class_level = student['niveau_scolaire']
        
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
    INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, created_at, updated_at)
    SELECT id, '{first_name}', '{last_name}', {birth_date}, '{class_level}', NOW(), NOW()
    FROM new_user
    RETURNING id, user_id
)
INSERT INTO class_students (class_id, student_id, created_at, updated_at)
SELECT c.id, ns.id, NOW(), NOW()
FROM new_student ns, classes c
WHERE c.name = '{class_name}' AND c.academic_year = '2024-2025';
""")
        
        if i % 100 == 0:
            print(f"Progression: {i}/{len(students)} élèves traités")
    
    f.write("\n-- FIN DU SCRIPT\n")

print(f"\nScript SQL généré: import_students_v2.sql")
print(f"   - {len(classes)} classes")
print(f"   - {len(students)} élèves")
print("\nFormat des comptes:")
print("   Email: CODE@tarl.ma")
print("   Mot de passe: CODE")
print("   Nom: Eleve CODE")

