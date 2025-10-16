import json
from datetime import datetime

# Lire les données des étudiants
with open('students_from_excel.json', 'r', encoding='utf-8') as f:
    data = json.load(f)
    students = data.get('students', [])

print(f"Chargement de {len(students)} etudiants...")

# Verifier les champs disponibles
if students:
    print(f"\nChamps disponibles : {list(students[0].keys())}")

# Créer le fichier SQL pour la mise à jour
sql_file = 'update_complete_info.sql'

with open(sql_file, 'w', encoding='utf-8') as f:
    f.write("-- ================================================================\n")
    f.write("-- MISE À JOUR COMPLÈTE DES INFORMATIONS ÉTUDIANTS\n")
    f.write(f"-- Date : {datetime.now().strftime('%Y-%m-%d %H:%M:%S')}\n")
    f.write(f"-- Total étudiants : {len(students)}\n")
    f.write("-- ================================================================\n\n")
    
    f.write("BEGIN;\n\n")
    
    updated_count = 0
    stats = {
        'with_birth_date': 0,
        'with_birth_place': 0,
        'with_gender': 0,
        'with_school': 0
    }
    
    for student in students:
        code = student.get('code', '').strip()
        
        # Ne traiter que les codes APG (ceux qui sont dans notre base)
        if not code or not code.startswith('D'):
            continue
        
        email = f"{code}@tarl.ma"
        
        # Préparer les champs à mettre à jour
        updates = []
        
        # Date de naissance
        birth_date = student.get('date_naissance')
        if birth_date and birth_date not in ['', 'nan', 'None']:
            try:
                # Convertir différents formats de date
                if isinstance(birth_date, str):
                    # Essayer plusieurs formats
                    for fmt in ['%Y-%m-%d', '%d/%m/%Y', '%m/%d/%Y']:
                        try:
                            dt = datetime.strptime(birth_date, fmt)
                            birth_date_formatted = dt.strftime('%Y-%m-%d')
                            updates.append(f"date_of_birth = '{birth_date_formatted}'")
                            stats['with_birth_date'] += 1
                            break
                        except:
                            continue
            except Exception as e:
                pass
        
        # Lieu de naissance
        birth_place = student.get('lieu_naissance', '').strip()
        if birth_place and birth_place not in ['', 'nan', 'None']:
            # Utiliser address pour stocker le lieu de naissance
            birth_place_escaped = birth_place.replace("'", "''")
            updates.append(f"address = '{birth_place_escaped}'")
            stats['with_birth_place'] += 1
        
        # Sexe (déjà dans users, mais on peut le stocker dans parent_name temporairement)
        gender = student.get('sexe', '').strip().upper()
        if gender in ['M', 'MALE', 'MASCULIN']:
            gender = 'MALE'
        elif gender in ['F', 'FEMALE', 'FEMININ', 'FÉMININ']:
            gender = 'FEMALE'
        else:
            gender = None
        
        if gender:
            stats['with_gender'] += 1
        
        # École
        school = student.get('etablissement', 'École APG').strip()
        if school and school not in ['', 'nan', 'None']:
            school_escaped = school.replace("'", "''")
            updates.append(f"school = '{school_escaped}'")
            stats['with_school'] += 1
        
        # Si on a des mises à jour à faire
        if updates:
            f.write(f"-- Mise à jour pour {email}\n")
            f.write(f"UPDATE students s\n")
            f.write(f"SET {', '.join(updates)}\n")
            f.write(f"FROM users u\n")
            f.write(f"WHERE s.user_id = u.id AND u.email = '{email}';\n\n")
            updated_count += 1
        
        # Mise à jour du genre dans la table users
        if gender:
            f.write(f"-- Mise à jour du genre pour {email}\n")
            f.write(f"UPDATE users\n")
            f.write(f"SET gender = '{gender}'\n")
            f.write(f"WHERE email = '{email}';\n\n")
    
    f.write("COMMIT;\n\n")
    
    # Statistiques finales
    f.write("-- ================================================================\n")
    f.write("-- STATISTIQUES\n")
    f.write("-- ================================================================\n")
    f.write(f"-- Étudiants traités : {updated_count}\n")
    f.write(f"-- Avec date de naissance : {stats['with_birth_date']}\n")
    f.write(f"-- Avec lieu de naissance : {stats['with_birth_place']}\n")
    f.write(f"-- Avec genre : {stats['with_gender']}\n")
    f.write(f"-- Avec établissement : {stats['with_school']}\n")

print(f"\nFichier SQL genere : {sql_file}")
print(f"\nStatistiques :")
print(f"  - Etudiants a mettre a jour : {updated_count}")
print(f"  - Avec date de naissance : {stats['with_birth_date']}")
print(f"  - Avec lieu de naissance : {stats['with_birth_place']}")
print(f"  - Avec genre : {stats['with_gender']}")
print(f"  - Avec etablissement : {stats['with_school']}")

