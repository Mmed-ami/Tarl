#!/usr/bin/env python3
# -*- coding: utf-8 -*-
import psycopg2
import json
import pandas as pd
from datetime import datetime

print("="*80)
print("IMPORTATION DES ÉLÈVES DANS LA BASE DE DONNÉES TARL")
print("="*80)

# Configuration de la base de données
DB_CONFIG = {
    'host': 'localhost',
    'port': 5433,
    'database': 'tarl_users',
    'user': 'postgres',
    'password': 'SecureP@ssw0rd2023'
}

# Charger les données
with open('students_data.json', 'r', encoding='utf-8') as f:
    data = json.load(f)

students = data['students']
classes = data['classes']

print(f"\nDonnées chargées:")
print(f"  - {len(students)} élèves")
print(f"  - {len(classes)} classes")

# Connexion à la base de données
print("\nConnexion à la base de données...")
conn = psycopg2.connect(**DB_CONFIG)
cur = conn.cursor()

# ÉTAPE 1: Supprimer tous les élèves existants
print("\n" + "="*80)
print("ÉTAPE 1: SUPPRESSION DES ÉLÈVES EXISTANTS")
print("="*80)

try:
    # Compter les élèves avant suppression
    cur.execute("SELECT COUNT(*) FROM students")
    count_before = cur.fetchone()[0]
    print(f"Élèves dans la base avant suppression: {count_before}")
    
    # Supprimer les élèves (cascade supprimera aussi les données liées)
    cur.execute("DELETE FROM students")
    
    # Supprimer aussi les utilisateurs élèves
    cur.execute("DELETE FROM users WHERE role = 'STUDENT'")
    
    conn.commit()
    print(f"✅ {count_before} élèves supprimés avec succès")
    
except Exception as e:
    print(f"❌ Erreur lors de la suppression: {e}")
    conn.rollback()

# ÉTAPE 2: Créer ou obtenir l'école
print("\n" + "="*80)
print("ÉTAPE 2: VÉRIFICATION DE L'ÉCOLE")
print("="*80)

school_id = None
try:
    # Chercher l'école Mohamed Hassar
    cur.execute("""
        SELECT id FROM schools 
        WHERE name LIKE '%Mohamed%Hassar%' OR name LIKE '%محمد حصار%'
        LIMIT 1
    """)
    result = cur.fetchone()
    
    if result:
        school_id = result[0]
        print(f"✅ École trouvée (ID: {school_id})")
    else:
        # Créer l'école si elle n'existe pas
        cur.execute("""
            INSERT INTO schools (name, address, city, region, type, created_at, updated_at)
            VALUES (%s, %s, %s, %s, %s, NOW(), NOW())
            RETURNING id
        """, (
            'École Mohamed Hassar',
            'Tabriquet',
            'Salé',
            'Rabat-Salé-Kénitra',
            'PUBLIC'
        ))
        school_id = cur.fetchone()[0]
        conn.commit()
        print(f"✅ École créée (ID: {school_id})")
        
except Exception as e:
    print(f"❌ Erreur: {e}")
    school_id = 1  # Utiliser ID par défaut

# ÉTAPE 3: Créer les classes
print("\n" + "="*80)
print("ÉTAPE 3: CRÉATION DES 25 CLASSES")
print("="*80)

class_mapping = {}  # nom_classe -> class_id

for i, classe in enumerate(classes, 1):
    try:
        # Vérifier si la classe existe déjà
        cur.execute("""
            SELECT id FROM classes 
            WHERE name = %s AND academic_year = %s AND school_id = %s
        """, (classe['nom'], classe['annee'], school_id))
        
        result = cur.fetchone()
        
        if result:
            class_id = result[0]
            print(f"{i:2d}. Classe {classe['nom']:15s} existe déjà (ID: {class_id})")
        else:
            # Créer la nouvelle classe
            cur.execute("""
                INSERT INTO classes (
                    name, level, section, academic_year, school_id, 
                    created_at, updated_at
                )
                VALUES (%s, %s, %s, %s, %s, NOW(), NOW())
                RETURNING id
            """, (
                classe['nom'],
                classe['niveau'],
                classe['section'],
                classe['annee'],
                school_id
            ))
            
            class_id = cur.fetchone()[0]
            conn.commit()
            print(f"{i:2d}. ✅ Classe {classe['nom']:15s} créée (ID: {class_id})")
        
        class_mapping[classe['nom']] = class_id
        
    except Exception as e:
        print(f"{i:2d}. ❌ Erreur classe {classe['nom']}: {e}")
        conn.rollback()

print(f"\n✅ {len(class_mapping)} classes prêtes")

# ÉTAPE 4: Créer les utilisateurs et élèves
print("\n" + "="*80)
print("ÉTAPE 4: CRÉATION DES 826 COMPTES ÉLÈVES")
print("="*80)

success_count = 0
error_count = 0

for i, student in enumerate(students, 1):
    try:
        # Obtenir l'ID de la classe
        class_id = class_mapping.get(student['classe'])
        if not class_id:
            print(f"{i:3d}. ⚠️  Classe {student['classe']} non trouvée pour {student['code']}")
            error_count += 1
            continue
        
        # Créer l'utilisateur
        cur.execute("""
            INSERT INTO users (
                email, password, role, is_active, 
                created_at, updated_at
            )
            VALUES (%s, %s, %s, %s, NOW(), NOW())
            RETURNING id
        """, (
            student['email'],      # D240029062@tarl.ma
            student['password'],   # D240029062 (en clair)
            'STUDENT',
            True
        ))
        
        user_id = cur.fetchone()[0]
        
        # Créer l'élève
        birth_date = student.get('birth_date')
        
        cur.execute("""
            INSERT INTO students (
                user_id, student_code, gender, date_of_birth,
                created_at, updated_at
            )
            VALUES (%s, %s, %s, %s, NOW(), NOW())
            RETURNING id
        """, (
            user_id,
            student['code'],
            student['gender'],
            birth_date if birth_date else None
        ))
        
        student_id = cur.fetchone()[0]
        
        # Associer l'élève à la classe
        cur.execute("""
            INSERT INTO class_students (class_id, student_id, created_at, updated_at)
            VALUES (%s, %s, NOW(), NOW())
        """, (class_id, student_id))
        
        conn.commit()
        success_count += 1
        
        if i % 50 == 0 or i == len(students):
            print(f"Progression: {i}/{len(students)} élèves traités ({success_count} succès, {error_count} erreurs)")
        
    except psycopg2.errors.UniqueViolation as e:
        print(f"{i:3d}. ⚠️  Élève {student['code']} existe déjà")
        conn.rollback()
        error_count += 1
    except Exception as e:
        print(f"{i:3d}. ❌ Erreur {student['code']}: {e}")
        conn.rollback()
        error_count += 1

# Fermer la connexion
cur.close()
conn.close()

print("\n" + "="*80)
print("RÉSUMÉ FINAL")
print("="*80)
print(f"✅ Élèves créés avec succès: {success_count}")
print(f"❌ Erreurs: {error_count}")
print(f"📊 Total traité: {len(students)}")
print(f"🏫 Classes créées: {len(class_mapping)}")
print("\n" + "="*80)
print("IMPORTATION TERMINÉE!")
print("="*80)
print("\nFormat des identifiants:")
print("  📧 Email: CODE@tarl.ma (ex: D240029062@tarl.ma)")
print("  🔑 Mot de passe: CODE (ex: D240029062)")
print("="*80)

