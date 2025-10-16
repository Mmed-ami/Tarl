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

with open("create_600_students.sql", "w", encoding="utf-8") as f:
    f.write("BEGIN;\n\n")
    
    for idx, grade in enumerate(grades):
        for i in range(n_per_grade):
            user_id = user_id_start + idx*n_per_grade + i
            gender = random.choice(["Homme","Femme"])
            first_name = random.choice(first_names_m) if gender=="Homme" else random.choice(first_names_f)
            last_name = random.choice(last_names)
            age = 7 + idx
            birth_date = today - timedelta(days=age*365 + random.randint(-240,240))
            birth_str = birth_date.strftime("%Y-%m-%d")
            parent_name = random.choice(["Ahmed","Fatima","Hassan","Samira","Nora","Mohamed","Amina","Khalid"])
            parent_email = f"parent.{first_name.lower()}{user_id}@gmail.com"
            parent_phone = "06" + "".join(str(random.randint(0,9)) for _ in range(8))
            address = random.choice(quartiers) + ", Rabat"
            emergency_contact = "06" + "".join(str(random.randint(0,9)) for _ in range(8))
            medical_info = random.choice(["Aucune","Allergie pollen","Asthme léger","Diabète","Allergie aux arachides"])
            enrollment_date = (today - timedelta(days=random.randint(200, 2000))).strftime("%Y-%m-%d")
            status = "ACTIVE"
            
            f.write(f"INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, "
                    f"parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status) VALUES (\n"
                    f"{user_id}, '{first_name}', '{last_name}', '{birth_str}', '{grade}', 'École TARL',\n"
                    f"'{parent_phone}', '{parent_email}', '{parent_name}', '{address}', '{emergency_contact}', '{medical_info}', '{enrollment_date}', '{status}');\n\n")
    
    f.write("COMMIT;\n")

print("Fichier create_600_students.sql généré avec succès !")

