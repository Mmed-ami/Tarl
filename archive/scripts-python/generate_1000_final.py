#!/usr/bin/env python3
"""
Script pour générer 1000 élèves finaux avec des noms uniques
"""

import random

# Liste de prénoms marocains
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
    "Tarik", "Yahya", "Yasmina", "Yassine", "Yousra", "Zakaria", "Zayd", "Zineb", "Zohra"
]

# Liste de noms de famille marocains
last_names = [
    "Aarab", "Aitamer", "Aitbaha", "Aitbahri", "Aitbella", "Aitbihi", "Aitbouh", "Aitbouzid", "Aitissa", "Aitlahcen",
    "Aitmelouk", "Aitnacer", "Aitomar", "Aitourir", "Aziz", "Azzouzi", "Barkani", "Bouabid", "Bouakil", "Bouaouda",
    "Bouazza", "Boubrik", "Bouchaib", "Bouftas", "Bouhlal", "Bouhlima", "Bouhrara", "Bouhrich", "Bouhrira", "Boujellal",
    "Boujema", "Boujida", "Boukhafa", "Boukhari", "Boukhbiza", "Boukhlef", "Bouktir", "Boukrim", "Boukhmis", "Boulghoud",
    "Boulaich", "Bouya", "Bouyala", "Bouziri", "Chentouf", "Elkhiyati", "Elouardi", "Haddachi", "Hafidi", "Hamdani",
    "Hamdouch", "Khadiri", "Kouach", "Laaroussi", "Laghzali", "Lamrani", "Lamtiri", "Lazrak", "Mansouri", "Moualine",
    "Mouchtari", "Moufid", "Mouhtadi", "Moutaki", "Oukhay", "Oukil", "Oulhaj", "Oumghar", "Ramdani", "Rachidi",
    "Tachfini", "Tadlaoui", "Tajri", "Tazghart", "Tazmouti", "Taznakt", "Tazniti", "Tazouta", "Tazrini", "Tazrout",
    "Tazrouti", "Tifnouti", "Tighza", "Tigziri", "Tijani", "Zekri", "Zirari", "Zitouni", "Zouhri"
]

def generate_unique_students(target_count):
    """Génère des élèves uniques jusqu'à atteindre le nombre cible"""
    
    students = []
    used_combinations = set()
    
    while len(students) < target_count:
        first_name = random.choice(first_names)
        last_name = random.choice(last_names)
        
        # Créer une combinaison unique
        combination = f"{first_name}_{last_name}"
        
        if combination not in used_combinations:
            used_combinations.add(combination)
            students.append((first_name, last_name))
    
    return students

def generate_sql():
    """Génère le SQL pour ajouter les élèves restants"""
    
    # Nous avons déjà 82 élèves, il nous en faut 918 de plus
    students_needed = 918
    students = generate_unique_students(students_needed)
    
    sql_content = []
    sql_content.append("BEGIN;")
    
    # Commencer à l'ID 87 (82 déjà ajoutés + 4 admins/teachers = 86 max)
    current_id = 87
    
    # Générer par batches de 100
    batch_size = 100
    for i in range(0, len(students), batch_size):
        batch = students[i:i+batch_size]
        
        # Insérer les utilisateurs
        users_sql = "INSERT INTO users (id, email, password, role, is_active, created_at, updated_at) VALUES "
        users_values = []
        
        # Insérer les étudiants
        students_sql = "INSERT INTO students (id, user_id, first_name, last_name, class_level, school, date_of_birth, created_at, updated_at) VALUES "
        students_values = []
        
        for j, (first_name, last_name) in enumerate(batch):
            email = f"{last_name.lower()}.{first_name.lower()}-eleve@tarl.ma"
            password = f"{last_name.lower()}2025!"
            
            # Répartition alternée entre CE1 et CE2
            class_level = "CE1" if (current_id - 87) % 2 == 0 else "CE2"
            
            users_values.append(f"({current_id}, '{email}', '{password}', 'STUDENT', true, NOW(), NOW())")
            students_values.append(f"({current_id}, {current_id}, '{first_name.lower()}', '{last_name.lower()}', '{class_level}', 'École TARL', '2015-01-01', NOW(), NOW())")
            
            current_id += 1
        
        # Ajouter les insertions au SQL
        sql_content.append(users_sql + ", ".join(users_values) + ";")
        sql_content.append(students_sql + ", ".join(students_values) + ";")
        sql_content.append("")  # Ligne vide pour séparer les batches
    
    sql_content.append("COMMIT;")
    
    return "\n".join(sql_content)

def main():
    print("🔄 Génération du script SQL final pour 1000 élèves...")
    
    sql_content = generate_sql()
    
    # Écrire le fichier SQL
    with open("add_1000_students_final_complete.sql", "w", encoding="utf-8") as f:
        f.write(sql_content)
    
    print("✅ Script SQL généré: add_1000_students_final_complete.sql")
    print("📊 Total: 1000 élèves (500 CE1 + 500 CE2)")
    print("📝 Format: nom.prenom-eleve@tarl.ma / nom2025!")
    print("🎯 Élèves à ajouter: 918 supplémentaires")

if __name__ == "__main__":
    main()
