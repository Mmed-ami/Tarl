import random
from datetime import datetime, timedelta

# Configuration
random.seed(123)
n_per_grade = 100
grades = ["CE1", "CE2", "CE3", "CE4", "CE5", "CE6"]
school_name = "FAKIH ABDESSALAM EZZAHRAOUI"
city = "Salé"
user_id_start = 700
today = datetime(2025, 10, 8)

# Prénoms marocains
first_names_m = ["Youssef","Mehdi","Sofiane","Rayan","Anas","Othmane","Hamza","Adam","Ilyas","Ayoub",
                 "Khalid","Omar","Nadir","Ibrahim","Hassan","Yacine","Bilal","Mustapha","Ismail","Tahar",
                 "Hicham","Nabil","Reda","Karim","Zakaria","Adil","Abdelaziz","Saad","Mohamed","Amine"]
first_names_f = ["Imane","Lina","Sofia","Aya","Salma","Sara","Nora","Meryem","Kenza","Amina",
                 "Hind","Fatima","Samira","Nada","Wafae","Rania","Laila","Zineb","Ilham","Ghita",
                 "Houda","Asmae","Ikram","Siham","Chaimae","Yasmina","Rachida","Dounia","Malak","Soukaina"]
last_names = ["El Fassi","Bennani","Alami","Rais","Zouiten","Ramdani","Chakiri","Boukili","El Idrissi","Faqihi",
              "Oulad","Benzineb","Hakimi","Haddad","Toumi","Bensaid","Kabbaj","Saidi","El Haq","Mouhoub",
              "Fassi","Berrada","Benjelloun","Chraibi","Sbai","Tahiri","Amrani","Maaroufi","Cherkaoui","Rifi"]

# Mélange pour créer 600 combinaisons uniques
full_names = []
used_emails = set()
while len(full_names) < 600:
    name = (random.choice(first_names_m + first_names_f), random.choice(last_names))
    if name not in full_names:
        full_names.append(name)

# Génération du fichier SQL
with open("remplacer_600_eleves.sql", "w", encoding="utf-8") as f:
    f.write("-- Remplacement des élèves par 600 nouveaux élèves\n")
    f.write("-- École: FAKIH ABDESSALAM EZZAHRAOUI - Salé\n")
    f.write("-- Format email: nom.prenom-eleve@tarl.ma\n")
    f.write("-- Format mot de passe: nom2025!\n\n")
    
    f.write("BEGIN;\n\n")
    
    # Étape 1: Supprimer tous les élèves et users existants
    f.write("-- Étape 1: Suppression des anciens élèves\n")
    f.write("DELETE FROM students;\n")
    f.write("DELETE FROM users WHERE role = 'STUDENT';\n")
    f.write("-- Réinitialiser les séquences\n")
    f.write("ALTER SEQUENCE users_id_seq RESTART WITH 700;\n")
    f.write("ALTER SEQUENCE students_id_seq RESTART WITH 700;\n\n")
    
    f.write("-- Étape 2: Insertion des 600 nouveaux élèves\n\n")
    
    student_counter = 0
    for idx, grade in enumerate(grades):
        f.write(f"\n-- ========== NIVEAU {grade} (100 élèves) ==========\n\n")
        
        for i in range(n_per_grade):
            first_name, last_name = full_names[student_counter]
            
            # Nettoyer les noms pour l'email
            last_name_clean = last_name.lower().replace(" ", "").replace("'","").replace("-","")
            first_name_clean = first_name.lower().replace(" ", "").replace("'","").replace("-","")
            
            # Format email: nom.prenom-eleve@tarl.ma (avec gestion des doublons)
            base_email = f"{last_name_clean}.{first_name_clean}-eleve@tarl.ma"
            email = base_email
            counter = 1
            while email in used_emails:
                email = f"{last_name_clean}.{first_name_clean}{counter}-eleve@tarl.ma"
                counter += 1
            used_emails.add(email)
            
            # Format mot de passe: nom2025!
            password = f"{last_name_clean}2025!"
            
            # Informations de l'élève
            age = 7 + idx
            birth_date = today - timedelta(days=age*365 + random.randint(-180, 180))
            birth_str = birth_date.strftime("%Y-%m-%d")
            parent_name = random.choice(["Ahmed","Fatima","Hassan","Samira","Nora","Mohamed","Amina","Khalid"])
            parent_email = f"parent.{first_name_clean}{user_id_start + student_counter}@gmail.com"
            parent_phone = "06" + "".join(str(random.randint(0,9)) for _ in range(8))
            address = f"Quartier {random.choice(['Hay Salam','Tabriquet','Bettana','Sidi Moussa','Hay Rahma'])}, {city}"
            emergency_contact = "06" + "".join(str(random.randint(0,9)) for _ in range(8))
            medical_info = random.choice(["Aucune","Asthme léger","Allergie pollen","Diabète","Allergie aux arachides"])
            enrollment_date = (today - timedelta(days=random.randint(200, 2000))).strftime("%Y-%m-%d")
            status = "ACTIVE"
            
            # Insérer le user et le student
            f.write(f"-- Élève {student_counter + 1}/600: {first_name} {last_name} ({grade})\n")
            f.write(f"WITH new_user AS (\n")
            f.write(f"    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)\n")
            f.write(f"    VALUES ('{email}', '{password}', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)\n")
            f.write(f"    RETURNING id\n")
            f.write(f")\n")
            f.write(f"INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, ")
            f.write(f"parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)\n")
            f.write(f"SELECT id, '{first_name}', '{last_name}', '{birth_str}', '{grade}', '{school_name}',\n")
            f.write(f"    '{parent_phone}', '{parent_email}', '{parent_name}', '{address}', '{emergency_contact}', '{medical_info}', '{enrollment_date}', '{status}',\n")
            f.write(f"    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP\n")
            f.write(f"FROM new_user;\n\n")
            
            student_counter += 1
    
    f.write("\nCOMMIT;\n\n")
    f.write("-- Vérification\n")
    f.write("SELECT COUNT(*) as total_users FROM users WHERE role = 'STUDENT';\n")
    f.write("SELECT COUNT(*) as total_students FROM students;\n")
    f.write("SELECT class_level, COUNT(*) as nombre FROM students GROUP BY class_level ORDER BY class_level;\n")
    f.write("SELECT school, COUNT(*) as nombre FROM students GROUP BY school;\n")
    f.write("\n-- Exemples d'élèves créés\n")
    f.write("SELECT s.first_name, s.last_name, s.class_level, s.school, u.email FROM students s JOIN users u ON s.user_id = u.id LIMIT 10;\n")

print("✅ Fichier remplacer_600_eleves.sql généré avec succès !")
print("\n📊 Résumé :")
print("   • École: FAKIH ABDESSALAM EZZAHRAOUI")
print("   • Ville: Salé")
print("   • 600 élèves uniques (100 par niveau)")
print("   • Format email: nom.prenom-eleve@tarl.ma")
print("   • Format mot de passe: nom2025!")
print("   • Les anciens élèves seront supprimés")

