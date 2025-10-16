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
user_id_start = 1001

with open("create_600_students_complete.sql", "w", encoding="utf-8") as f:
    f.write("-- Création de 600 élèves complets avec leurs comptes utilisateurs\n")
    f.write("-- Format mot de passe : nom2025! (exemple: bennani2025!)\n\n")
    f.write("BEGIN;\n\n")
    
    for idx, grade in enumerate(grades):
        f.write(f"\n-- ======================================\n")
        f.write(f"-- NIVEAU {grade} (100 élèves)\n")
        f.write(f"-- ======================================\n\n")
        
        for i in range(n_per_grade):
            user_id = user_id_start + idx*n_per_grade + i
            gender = random.choice(["Homme","Femme"])
            first_name = random.choice(first_names_m) if gender=="Homme" else random.choice(first_names_f)
            last_name = random.choice(last_names)
            
            # Générer email et mot de passe
            # Format email: prenom.nom@tarl.ma (sans espaces, en minuscules)
            last_name_clean = last_name.lower().replace(" ", "").replace("'","")
            first_name_clean = first_name.lower().replace(" ", "").replace("'","")
            email = f"{first_name_clean}.{last_name_clean}{user_id}@tarl.ma"
            
            # Format mot de passe : nom2025! (selon la mémoire)
            password = f"{last_name_clean}2025!"
            
            # Informations de l'élève
            age = 7 + idx
            birth_date = today - timedelta(days=age*365 + random.randint(-240,240))
            birth_str = birth_date.strftime("%Y-%m-%d")
            parent_name = random.choice(["Ahmed","Fatima","Hassan","Samira","Nora","Mohamed","Amina","Khalid"])
            parent_email = f"parent.{first_name_clean}{user_id}@gmail.com"
            parent_phone = "06" + "".join(str(random.randint(0,9)) for _ in range(8))
            address = random.choice(quartiers) + ", Rabat"
            emergency_contact = "06" + "".join(str(random.randint(0,9)) for _ in range(8))
            medical_info = random.choice(["Aucune","Allergie pollen","Asthme léger","Diabète","Allergie aux arachides"])
            enrollment_date = (today - timedelta(days=random.randint(200, 2000))).strftime("%Y-%m-%d")
            status = "ACTIVE"
            
            # 1. Insérer le compte utilisateur
            f.write(f"-- Élève {idx*n_per_grade + i + 1}/600 : {first_name} {last_name}\n")
            f.write(f"INSERT INTO users (id, email, password, role, is_active, failed_login_attempts, created_at, updated_at) VALUES (\n")
            f.write(f"    {user_id}, '{email}', '{password}', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);\n\n")
            
            # 2. Insérer les informations de l'élève
            f.write(f"INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, ")
            f.write(f"parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at) VALUES (\n")
            f.write(f"    {user_id}, '{first_name}', '{last_name}', '{birth_str}', '{grade}', 'École TARL',\n")
            f.write(f"    '{parent_phone}', '{parent_email}', '{parent_name}', '{address}', '{emergency_contact}', '{medical_info}', '{enrollment_date}', '{status}',\n")
            f.write(f"    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);\n\n")
    
    f.write("\nCOMMIT;\n")
    f.write("\n-- Vérification\n")
    f.write("SELECT COUNT(*) as total_users FROM users WHERE role = 'STUDENT';\n")
    f.write("SELECT COUNT(*) as total_students FROM students;\n")
    f.write("SELECT class_level, COUNT(*) as count FROM students GROUP BY class_level ORDER BY class_level;\n")

print("✅ Fichier create_600_students_complete.sql généré avec succès !")
print("\n📊 Résumé :")
print("   - 600 comptes utilisateurs (users)")
print("   - 600 profils élèves (students)")
print("   - Format email : prenom.nom[id]@tarl.ma")
print("   - Format mot de passe : nom2025!")
print("   - User IDs : de 1001 à 1600")
print("   - 100 élèves par niveau (CE1 à CE6)")

