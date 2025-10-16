#!/usr/bin/env python3
"""
Script pour générer les élèves restants en évitant les conflits
"""

def generate_sql():
    """Génère le SQL pour ajouter les élèves restants"""
    
    sql_content = []
    sql_content.append("BEGIN;")
    
    # Commencer à l'ID 187 (182 déjà ajoutés + 4 admins/teachers = 186 max)
    current_id = 187
    students_needed = 818
    
    # Générer par batches de 100
    batch_size = 100
    for batch_num in range((students_needed + batch_size - 1) // batch_size):
        batch_start = batch_num * batch_size
        batch_end = min(batch_start + batch_size, students_needed)
        
        # Insérer les utilisateurs
        users_sql = "INSERT INTO users (id, email, password, role, is_active, created_at, updated_at) VALUES "
        users_values = []
        
        # Insérer les étudiants
        students_sql = "INSERT INTO students (id, user_id, first_name, last_name, class_level, school, date_of_birth, created_at, updated_at) VALUES "
        students_values = []
        
        for i in range(batch_start, batch_end):
            student_num = current_id - 187 + 101  # Commencer à 101 pour éviter les conflits
            email = f"student{student_num:03d}.eleve@tarl.ma"
            password = f"student{student_num:03d}2025!"
            
            # Répartition alternée entre CE1 et CE2
            class_level = "CE1" if (current_id - 187) % 2 == 0 else "CE2"
            
            users_values.append(f"({current_id}, '{email}', '{password}', 'STUDENT', true, NOW(), NOW())")
            students_values.append(f"({current_id}, {current_id}, 'Student', '{student_num:03d}', '{class_level}', 'École TARL', '2015-01-01', NOW(), NOW())")
            
            current_id += 1
        
        # Ajouter les insertions au SQL
        sql_content.append(users_sql + ", ".join(users_values) + ";")
        sql_content.append(students_sql + ", ".join(students_values) + ";")
        sql_content.append("")  # Ligne vide pour séparer les batches
    
    sql_content.append("COMMIT;")
    
    return "\n".join(sql_content)

def main():
    print("🔄 Génération du script SQL final pour les 818 élèves restants...")
    
    sql_content = generate_sql()
    
    # Écrire le fichier SQL
    with open("add_final_818_students.sql", "w", encoding="utf-8") as f:
        f.write(sql_content)
    
    print("✅ Script SQL généré: add_final_818_students.sql")
    print("📊 Total final: 1000 élèves (500 CE1 + 500 CE2)")
    print("📝 Format: student101-918.eleve@tarl.ma / student101-9182025!")
    print("🎯 Élèves à ajouter: 818 supplémentaires")

if __name__ == "__main__":
    main()
