#!/usr/bin/env python3
"""
Script pour créer 1000 élèves avec des noms marocains uniques et réalistes
"""

import random

# Prénoms marocains (100 prénoms)
first_names = [
    "Adam", "Adil", "Ahmed", "Aicha", "Alaa", "Ali", "Amal", "Amina", "Amine", "Anas",
    "Asmae", "Aya", "Ayoub", "Bilal", "Chaimae", "Chakib", "Dounia", "Driss", "Elhassnae", "Elmehdi",
    "Fares", "Fatima", "Fatine", "Fouad", "Ghita", "Hajar", "Hamid", "Hamza", "Hanane", "Hasnae",
    "Hassan", "Hatim", "Hiba", "Hicham", "Hind", "Houda", "Idriss", "Ikram", "Imad", "Imane",
    "Ines", "Ismail", "Jalal", "Jamal", "Jihane", "Karim", "Khadija", "Khalid", "Khaoula", "Laila",
    "Lamiae", "Latifa", "Lina", "Loubna", "Mahdi", "Malak", "Marouane", "Marwa", "Mehdi", "Meriem",
    "Mohamed", "Mounir", "Mustapha", "Nabil", "Nadia", "Naima", "Najat", "Nassim", "Nisrine", "Noha",
    "Omar", "Othmane", "Racha", "Rachid", "Rania", "Rayan", "Reda", "Rim", "Saad", "Safae",
    "Said", "Salma", "Samir", "Samira", "Sara", "Siham", "Souad", "Soufiane", "Soukaina", "Taha",
    "Tarik", "Yahya", "Yasmina", "Yassine", "Yousra", "Youssef", "Zakaria", "Zayd", "Zineb", "Zohra"
]

# Noms de famille marocains (100 noms)
last_names = [
    "Aarab", "Alami", "Amrani", "Aziz", "Azzouzi", "Badri", "Bakri", "Balafrej", "Barkani", "Basri",
    "Benali", "Benameur", "Bencheikh", "Bennis", "Benjelloun", "Bennani", "Berrada", "Bouabid", "Bouazza", "Bouchaib",
    "Boufous", "Bouhali", "Bouhlal", "Boujemaa", "Boukhari", "Boukhris", "Boulahya", "Boutayeb", "Bouzid", "Chafik",
    "Chaoui", "Choukri", "Daoudi", "Driouech", "Eladnani", "Elazhari", "Elghanmi", "Elguennouni", "Elhajjaji", "Elkhaldi",
    "Elkhattabi", "Elmansouri", "Elmoumni", "Elouardi", "Elqorchi", "Fadili", "Fahmi", "Fakhri", "Fassi", "Filali",
    "Ghali", "Ghazali", "Guessous", "Habib", "Haddad", "Haddaoui", "Hafidi", "Hamdani", "Hamdaoui", "Hamidi",
    "Idrissi", "Jaafari", "Jaidi", "Jalal", "Jamali", "Kadiri", "Kettani", "Khadiri", "Khalil", "Lahlou",
    "Lamrani", "Lazrak", "Mahjoub", "Majid", "Makoudi", "Mansouri", "Marouani", "Mernissi", "Meziane", "Mokhtari",
    "Mouhib", "Moussaoui", "Naciri", "Naji", "Ouazzani", "Ouhabi", "Qadiri", "Rachidi", "Rahali", "Rahmani",
    "Rais", "Salhi", "Slaoui", "Tazi", "Tounsi", "Yazidi", "Zahiri", "Zakaria", "Zerhouni", "Ziani"
]

def generate_unique_students(count=1000):
    """Génère des combinaisons uniques de prénoms et noms"""
    students = []
    used_combinations = set()
    
    # Créer toutes les combinaisons possibles
    all_combinations = []
    for first in first_names:
        for last in last_names:
            all_combinations.append((first, last))
    
    # Mélanger aléatoirement
    random.shuffle(all_combinations)
    
    # Prendre les 1000 premières combinaisons uniques
    for first, last in all_combinations[:count]:
        students.append((first, last))
    
    return students

def generate_sql():
    """Génère le SQL pour créer 1000 élèves"""
    students = generate_unique_students(1000)
    
    sql_content = []
    sql_content.append("BEGIN;")
    
    # Générer par batches de 100
    batch_size = 100
    current_id = 5  # Commencer à l'ID 5
    
    for i in range(0, len(students), batch_size):
        batch = students[i:i+batch_size]
        
        # Insérer les utilisateurs
        users_sql = "INSERT INTO users (id, email, password, role, is_active, created_at, updated_at) VALUES "
        users_values = []
        
        # Insérer les étudiants
        students_sql = "INSERT INTO students (id, user_id, first_name, last_name, class_level, school, date_of_birth, created_at, updated_at) VALUES "
        students_values = []
        
        for first_name, last_name in batch:
            email = f"{last_name.lower()}.{first_name.lower()}-eleve@tarl.ma"
            password = f"{last_name.lower()}2025!"
            
            # Répartition cyclique de CE1 à CE6
            class_level = f"CE{((current_id - 5) % 6) + 1}"
            
            users_values.append(f"({current_id}, '{email}', '{password}', 'STUDENT', true, NOW(), NOW())")
            students_values.append(f"({current_id}, {current_id}, '{first_name}', '{last_name}', '{class_level}', 'École TARL', '2015-01-01', NOW(), NOW())")
            
            current_id += 1
        
        # Ajouter les insertions au SQL
        sql_content.append(users_sql + ", ".join(users_values) + ";")
        sql_content.append(students_sql + ", ".join(students_values) + ";")
        sql_content.append("")
    
    sql_content.append("COMMIT;")
    
    return "\n".join(sql_content)

def main():
    print("🔄 Génération de 1000 élèves avec des noms marocains uniques...")
    
    sql_content = generate_sql()
    
    # Écrire le fichier SQL
    with open("create_1000_unique_moroccan_students.sql", "w", encoding="utf-8") as f:
        f.write(sql_content)
    
    print("✅ Script SQL généré: create_1000_unique_moroccan_students.sql")
    print("📊 Total: 1000 élèves uniques")
    print("📚 Répartition: CE1 à CE6 (environ 167 élèves par niveau)")
    print("📝 Format: nom.prenom-eleve@tarl.ma / nom2025!")
    print("✨ Tous les noms sont des noms marocains réalistes et uniques")

if __name__ == "__main__":
    main()
