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
sql_file = 'update_complete_info_v2.sql'

with open(sql_file, 'w', encoding='utf-8') as f:
    f.write("-- ================================================================\n")
    f.write("-- MISE A JOUR COMPLETE DES INFORMATIONS ETUDIANTS\n")
    f.write(f"-- Date : {datetime.now().strftime('%Y-%m-%d %H:%M:%S')}\n")
    f.write(f"-- Total etudiants : {len(students)}\n")
    f.write("-- ================================================================\n\n")
    
    f.write("BEGIN;\n\n")
    
    updated_count = 0
    stats = {
        'with_birth_date': 0,
        'with_gender': 0,
        'with_school': 0,
        'apg_students': 0  # Compteur pour les étudiants APG
    }
    
    for student in students:
        code = student.get('code', '').strip()
        
        # Ne traiter que les codes APG (ceux qui commencent par D et sont dans notre base)
        email = student.get('email', '').strip()
        
        if not email or '@tarl.ma' not in email:
            continue
        
        # Extraire le code depuis l'email si nécessaire
        if not code:
            code = email.split('@')[0]
        
        # Vérifier si c'est un étudiant APG (commence par D1 ou D2)
        if code.startswith('D1') or code.startswith('D2'):
            stats['apg_students'] += 1
            
            # Préparer les champs à mettre à jour dans la table students
            student_updates = []
            
            # Date de naissance (field: birth_date)
            birth_date = student.get('birth_date', '').strip()
            if birth_date and birth_date not in ['', 'nan', 'None', 'NaT']:
                try:
                    # Essayer de parser la date
                    if isinstance(birth_date, str):
                        # Essayer plusieurs formats
                        for fmt in ['%Y-%m-%d', '%d/%m/%Y', '%m/%d/%Y']:
                            try:
                                dt = datetime.strptime(birth_date, fmt)
                                birth_date_formatted = dt.strftime('%Y-%m-%d')
                                student_updates.append(f"date_of_birth = '{birth_date_formatted}'")
                                stats['with_birth_date'] += 1
                                break
                            except:
                                continue
                except Exception as e:
                    pass
            
            # École (mettre "École APG" pour tous)
            student_updates.append("school = 'Ecole APG'")
            stats['with_school'] += 1
            
            # Mettre à jour la table students si on a des changements
            if student_updates:
                f.write(f"-- Mise a jour student pour {email}\n")
                f.write(f"UPDATE students s\n")
                f.write(f"SET {', '.join(student_updates)}\n")
                f.write(f"FROM users u\n")
                f.write(f"WHERE s.user_id = u.id AND u.email = '{email}';\n\n")
                updated_count += 1
            
            # Mettre à jour le genre dans la table users
            gender = student.get('gender', '').strip().upper()
            if gender in ['MALE', 'FEMALE']:
                f.write(f"-- Mise a jour genre pour {email}\n")
                f.write(f"UPDATE users\n")
                f.write(f"SET gender = '{gender}'\n")
                f.write(f"WHERE email = '{email}';\n\n")
                stats['with_gender'] += 1
    
    f.write("COMMIT;\n\n")
    
    # Statistiques finales
    f.write("-- ================================================================\n")
    f.write("-- STATISTIQUES\n")
    f.write("-- ================================================================\n")
    f.write(f"-- Etudiants APG : {stats['apg_students']}\n")
    f.write(f"-- Etudiants traites : {updated_count}\n")
    f.write(f"-- Avec date de naissance : {stats['with_birth_date']}\n")
    f.write(f"-- Avec genre : {stats['with_gender']}\n")
    f.write(f"-- Avec etablissement : {stats['with_school']}\n")

print(f"\nFichier SQL genere : {sql_file}")
print(f"\nStatistiques :")
print(f"  - Etudiants APG identifies : {stats['apg_students']}")
print(f"  - Etudiants a mettre a jour : {updated_count}")
print(f"  - Avec date de naissance : {stats['with_birth_date']}")
print(f"  - Avec genre : {stats['with_gender']}")
print(f"  - Avec etablissement : {stats['with_school']}")

