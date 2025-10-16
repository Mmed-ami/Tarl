import json
from datetime import datetime

# Lire les donnees des etudiants depuis Excel
with open('students_from_excel.json', 'r', encoding='utf-8') as f:
    data = json.load(f)
    all_students = data.get('students', [])

print(f"Chargement de {len(all_students)} etudiants depuis Excel...")

# Creer un dictionnaire indexe par email pour recherche rapide
students_dict = {}
for student in all_students:
    email = student.get('email', '').strip()
    if email:
        students_dict[email] = student

print(f"Dictionnaire cree avec {len(students_dict)} etudiants")

# Creer le fichier SQL
sql_file = 'update_all_students.sql'

with open(sql_file, 'w', encoding='utf-8') as f:
    f.write("-- ================================================================\n")
    f.write("-- MISE A JOUR TOUS LES ETUDIANTS AVEC DONNEES DISPONIBLES\n")
    f.write(f"-- Date : {datetime.now().strftime('%Y-%m-%d %H:%M:%S')}\n")
    f.write("-- ================================================================\n\n")
    
    updated_count = 0
    stats = {
        'with_birth_date': 0,
        'with_gender': 0,
        'with_school': 0
    }
    
    # Traiter TOUS les etudiants qui commencent par D
    for email, student in students_dict.items():
        code = student.get('code', '').strip()
        
        # Verifier si c'est un code etudiant (commence par D)
        if not code or not code.startswith('D'):
            continue
        
        # Preparer les mises a jour pour la table students
        student_updates = []
        
        # Date de naissance
        birth_date = student.get('birth_date', '').strip()
        if birth_date and birth_date not in ['', 'nan', 'None', 'NaT']:
            try:
                # Parser la date
                for fmt in ['%Y-%m-%d', '%d/%m/%Y', '%m/%d/%Y']:
                    try:
                        dt = datetime.strptime(birth_date, fmt)
                        birth_date_formatted = dt.strftime('%Y-%m-%d')
                        student_updates.append(f"date_of_birth = '{birth_date_formatted}'")
                        stats['with_birth_date'] += 1
                        break
                    except:
                        continue
            except:
                pass
        
        # Ecole
        student_updates.append("school = 'Ecole APG'")
        stats['with_school'] += 1
        
        # Mettre a jour students
        if student_updates:
            f.write(f"-- Mise a jour student pour {email}\n")
            f.write(f"UPDATE students s\n")
            f.write(f"SET {', '.join(student_updates)}\n")
            f.write(f"FROM users u\n")
            f.write(f"WHERE s.user_id = u.id AND u.email = '{email}';\n\n")
            updated_count += 1
        
        # Mettre a jour le genre dans users
        gender = student.get('gender', '').strip().upper()
        if gender in ['MALE', 'FEMALE']:
            f.write(f"-- Mise a jour genre pour {email}\n")
            f.write(f"UPDATE users\n")
            f.write(f"SET gender = '{gender}'\n")
            f.write(f"WHERE email = '{email}';\n\n")
            stats['with_gender'] += 1
    
    # Statistiques finales
    f.write("\n-- ================================================================\n")
    f.write("-- STATISTIQUES\n")
    f.write("-- ================================================================\n")
    f.write(f"-- Etudiants traites : {updated_count}\n")
    f.write(f"-- Avec date de naissance : {stats['with_birth_date']}\n")
    f.write(f"-- Avec genre : {stats['with_gender']}\n")
    f.write(f"-- Avec etablissement : {stats['with_school']}\n")

print(f"\nFichier SQL genere : {sql_file}")
print(f"\nStatistiques :")
print(f"  - Etudiants identifies : {updated_count}")
print(f"  - Avec date de naissance : {stats['with_birth_date']}")
print(f"  - Avec genre : {stats['with_gender']}")
print(f"  - Avec etablissement : {stats['with_school']}")

