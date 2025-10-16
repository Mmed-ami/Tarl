import random
from datetime import datetime, timedelta

random.seed(123)

n_per_grade = 100  # 600 élèves / 6 niveaux CE1-CE6
grades = ["CE1", "CE2", "CE3", "CE4", "CE5", "CE6"]
first_names_m = ["Youssef","Mehdi","Sofiane","Rayan","Anas","Othmane","Hamza","Adam","Ilyas","Ayoub",
                 "Khalid","Omar","Nadir","Ibrahim","Hassan","Yacine","Bilal","Mustapha","Ismail","Tahar"]
first_names_f = ["Imane","Lina","Sofia","Aya","Salma","Sara","Nora","Meryem","Kenza","Amina",
                 "Hind","Fatima","Samira","Nada","Wafae","Rania","Laila","Zineb","Ilham","Ghita"]
last_names = ["El Fassi","Bennani","Alami","Rais","Zouiten","Ramdani","Chakiri","Boukili","El Idrissi","Faqihi",
              "Oulad","Benzineb","Hakimi","Haddad","Toumi","Bensaid","Kabbaj","Saidi","El Haq","Mouhoub"]
quartiers = ["Ain Sbaâ", "Agdal", "Hay Riad", "Souissi", "Bourgogne", "Yacoub Al Mansour", "Taddart", "Hay Nahda", "Tamesna", "Mhamid"]

today = datetime(2025,10,7)
student_counter = 1
used_emails = set()

with open("create_600_students_final.sql", "w", encoding="utf-8") as f:
    f.write("-- Création de 600 élèves complets avec leurs comptes utilisateurs\n")
    f.write("-- Format email : nom.prenom-eleve@tarl.ma\n")
    f.write("-- Format mot de passe : nom2025!\n\n")
    f.write("BEGIN;\n\n")
    
    for idx, grade in enumerate(grades):
        f.write(f"\n-- ======================================\n")
        f.write(f"-- NIVEAU {grade} (100 élèves)\n")
        f.write(f"-- ======================================\n\n")
        
        for i in range(n_per_grade):
            gender = random.choice(["Homme","Femme"])
            first_name = random.choice(first_names_m) if gender=="Homme" else random.choice(first_names_f)
            last_name = random.choice(last_names)
            
            # Nettoyer le nom et prénom pour l'email
            last_name_clean = last_name.lower().replace(" ", "").replace("'","").replace("-","")
            first_name_clean = first_name.lower().replace(" ", "").replace("'","").replace("-","")
            
            # Format email : nom.prenom-eleve@tarl.ma
            base_email = f"{last_name_clean}.{first_name_clean}-eleve@tarl.ma"
            email = base_email
            
            # Si l'email existe déjà, ajouter un numéro
            counter = 1
            while email in used_emails:
                email = f"{last_name_clean}.{first_name_clean}{counter}-eleve@tarl.ma"
                counter += 1
            used_emails.add(email)
            
            # Format mot de passe : nom2025!
            password = f"{last_name_clean}2025!"
            
            # Informations de l'élève
            age = 7 + idx
            birth_date = today - timedelta(days=age*365 + random.randint(-240,240))
            birth_str = birth_date.strftime("%Y-%m-%d")
            parent_name = random.choice(["Ahmed","Fatima","Hassan","Samira","Nora","Mohamed","Amina","Khalid"])
            parent_email = f"parent.{first_name_clean}{student_counter:04d}@gmail.com"
            parent_phone = "06" + "".join(str(random.randint(0,9)) for _ in range(8))
            address = random.choice(quartiers) + ", Rabat"
            emergency_contact = "06" + "".join(str(random.randint(0,9)) for _ in range(8))
            medical_info = random.choice(["Aucune","Allergie pollen","Asthme léger","Diabète","Allergie aux arachides"])
            enrollment_date = (today - timedelta(days=random.randint(200, 2000))).strftime("%Y-%m-%d")
            status = "ACTIVE"
            
            # Insérer avec une sous-requête pour lier user_id automatiquement
            f.write(f"-- Élève {student_counter}/600 : {first_name} {last_name}\n")
            f.write(f"WITH new_user AS (\n")
            f.write(f"    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)\n")
            f.write(f"    VALUES ('{email}', '{password}', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)\n")
            f.write(f"    RETURNING id\n")
            f.write(f")\n")
            f.write(f"INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, ")
            f.write(f"parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)\n")
            f.write(f"SELECT id, '{first_name}', '{last_name}', '{birth_str}', '{grade}', 'École TARL',\n")
            f.write(f"    '{parent_phone}', '{parent_email}', '{parent_name}', '{address}', '{emergency_contact}', '{medical_info}', '{enrollment_date}', '{status}',\n")
            f.write(f"    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP\n")
            f.write(f"FROM new_user;\n\n")
            
            student_counter += 1
    
    f.write("\nCOMMIT;\n\n")
    f.write("-- Vérification\n")
    f.write("SELECT COUNT(*) as total_users FROM users WHERE role = 'STUDENT';\n")
    f.write("SELECT COUNT(*) as total_students FROM students;\n")
    f.write("SELECT class_level, COUNT(*) as count FROM students GROUP BY class_level ORDER BY class_level;\n")
    f.write("SELECT MAX(id) as dernier_user_id FROM users;\n")
    f.write("SELECT MAX(id) as dernier_student_id FROM students;\n")
    f.write("\n-- Exemples d'emails générés\n")
    f.write("SELECT email FROM users WHERE role = 'STUDENT' LIMIT 10;\n")

print("✅ Fichier create_600_students_final.sql généré avec succès !")
print("\n📊 Format des données :")
print("   - Format email : nom.prenom-eleve@tarl.ma")
print("   - Exemple : alami.ilyas-eleve@tarl.ma")
print("   - Format mot de passe : nom2025!")
print("   - Exemple : alami2025!")
print("   - 600 élèves (100 par niveau CE1-CE6)")
print("   - Les IDs sont générés automatiquement par PostgreSQL")

