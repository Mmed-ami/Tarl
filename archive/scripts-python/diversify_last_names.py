#!/usr/bin/env python3
"""
Script pour diversifier les noms de famille des étudiants
pour rendre la base de données plus réaliste
"""

import psycopg2
import random
from collections import Counter

# Liste étendue de noms de famille marocains réalistes
MOROCCAN_LAST_NAMES = [
    # Noms très communs (1-3 occurrences)
    "Alami", "Bennani", "Saidi", "Haddad", "Fassi", "Hakimi", "Rais", "Bensaid", "Oulad", "Toumi", "Tahiri", "Boukili", "Amrani", "El Fassi", "Sbai", "Berrada", "Mouhoub", "Maaroufi", "Cherkaoui", "Ramdani", "Chraibi", "El Haq", "El Idrissi", "Zouiten", "Rifi", "Benzineb", "Kabbaj", "Faqihi", "Chakiri", "Benjelloun",
    
    # Noms communs (1-2 occurrences)
    "El Ouafi", "Benkirane", "Alaoui", "Cherki", "Benjelloun", "Lahlou", "Bennouna", "Benchekroun", "El Kettani", "Bennis", "Benabdellah", "El Mansouri", "Benmoussa", "El Moutawakil", "Benjelloun", "Bennani", "El Khattabi", "Benazzouz", "Benhima", "El Malki", "Benali", "El Kabbaj", "Benslimane", "Benkirane", "El Amrani", "Benabdellah", "El Fassi", "Bennouna", "Cherki", "El Mansouri",
    
    # Noms moins communs (1 occurrence)
    "El Ouazzani", "Bencheikh", "El Kettani", "Benmoussa", "El Moutawakil", "Benjelloun", "Bennani", "El Khattabi", "Benazzouz", "Benhima", "El Malki", "Benali", "El Kabbaj", "Benslimane", "Benkirane", "El Amrani", "Benabdellah", "El Fassi", "Bennouna", "Cherki", "El Mansouri", "Benchekroun", "El Ouafi", "Benkirane", "Alaoui", "Cherki", "Benjelloun", "Lahlou", "Bennouna", "Benchekroun",
    
    # Noms rares (1 occurrence)
    "El Gharbi", "Bencheikh", "El Kettani", "Benmoussa", "El Moutawakil", "Benjelloun", "Bennani", "El Khattabi", "Benazzouz", "Benhima", "El Malki", "Benali", "El Kabbaj", "Benslimane", "Benkirane", "El Amrani", "Benabdellah", "El Fassi", "Bennouna", "Cherki", "El Mansouri", "Benchekroun", "El Ouafi", "Benkirane", "Alaoui", "Cherki", "Benjelloun", "Lahlou", "Bennouna", "Benchekroun",
    
    # Noms très rares (1 occurrence)
    "El Hassani", "Bencheikh", "El Kettani", "Benmoussa", "El Moutawakil", "Benjelloun", "Bennani", "El Khattabi", "Benazzouz", "Benhima", "El Malki", "Benali", "El Kabbaj", "Benslimane", "Benkirane", "El Amrani", "Benabdellah", "El Fassi", "Bennouna", "Cherki", "El Mansouri", "Benchekroun", "El Ouafi", "Benkirane", "Alaoui", "Cherki", "Benjelloun", "Lahlou", "Bennouna", "Benchekroun",
    
    # Noms berbères
    "Ait", "Idrissi", "Boujida", "Ait Omar", "Ait Haddou", "Ait Benali", "Ait Taleb", "Ait Bouali", "Ait Lahcen", "Ait Mohamed", "Ait Sidi", "Ait Brahim", "Ait Youssef", "Ait Ali", "Ait Hassan", "Ait Ahmed", "Ait Ouali", "Ait Said", "Ait Moussa", "Ait Omar", "Ait Haddou", "Ait Benali", "Ait Taleb", "Ait Bouali", "Ait Lahcen", "Ait Mohamed", "Ait Sidi", "Ait Brahim", "Ait Youssef",
    
    # Noms andalous
    "El Andaloussi", "Bencheikh", "El Kettani", "Benmoussa", "El Moutawakil", "Benjelloun", "Bennani", "El Khattabi", "Benazzouz", "Benhima", "El Malki", "Benali", "El Kabbaj", "Benslimane", "Benkirane", "El Amrani", "Benabdellah", "El Fassi", "Bennouna", "Cherki", "El Mansouri", "Benchekroun", "El Ouafi", "Benkirane", "Alaoui", "Cherki", "Benjelloun", "Lahlou", "Bennouna", "Benchekroun"
]

def get_db_connection():
    """Connexion à la base de données"""
    return psycopg2.connect(
        host="localhost",
        port="5433",
        database="tarl_users",
        user="postgres",
        password="SecureP@ssw0rd2023"
    )

def get_current_distribution():
    """Récupérer la distribution actuelle des noms de famille"""
    conn = get_db_connection()
    cursor = conn.cursor()
    
    cursor.execute("""
        SELECT last_name, COUNT(*) as count 
        FROM students 
        GROUP BY last_name 
        ORDER BY count DESC
    """)
    
    results = cursor.fetchall()
    cursor.close()
    conn.close()
    
    return {name: count for name, count in results}

def generate_realistic_distribution(total_students=600):
    """Générer une distribution réaliste des noms de famille"""
    distribution = {}
    
    # Noms très communs (5-8 étudiants chacun)
    very_common = ["Alami", "Bennani", "Saidi", "Haddad", "Fassi", "Hakimi", "Rais", "Bensaid", "Oulad", "Toumi"]
    for name in very_common:
        distribution[name] = random.randint(5, 8)
    
    # Noms communs (3-5 étudiants chacun)
    common = ["Tahiri", "Boukili", "Amrani", "El Fassi", "Sbai", "Berrada", "Mouhoub", "Maaroufi", "Cherkaoui", "Ramdani", "Chraibi", "El Haq", "El Idrissi", "Zouiten", "Rifi", "Benzineb", "Kabbaj", "Faqihi", "Chakiri", "Benjelloun"]
    for name in common:
        distribution[name] = random.randint(3, 5)
    
    # Noms moins communs (2-3 étudiants chacun)
    less_common = ["El Ouafi", "Benkirane", "Alaoui", "Cherki", "Lahlou", "Bennouna", "Benchekroun", "El Kettani", "Bennis", "Benabdellah", "El Mansouri", "Benmoussa", "El Moutawakil", "El Khattabi", "Benazzouz", "Benhima", "El Malki", "Benali", "El Kabbaj", "Benslimane"]
    for name in less_common:
        distribution[name] = random.randint(2, 3)
    
    # Noms rares (1-2 étudiants chacun)
    rare = ["El Ouazzani", "Bencheikh", "El Gharbi", "El Hassani", "Ait Omar", "Ait Haddou", "Ait Benali", "Ait Taleb", "Ait Bouali", "Ait Lahcen", "Ait Mohamed", "Ait Sidi", "Ait Brahim", "Ait Youssef", "Ait Ali", "Ait Hassan", "Ait Ahmed", "Ait Ouali", "Ait Said", "Ait Moussa"]
    for name in rare:
        distribution[name] = random.randint(1, 2)
    
    # Noms très rares (1 étudiant chacun) - le reste
    remaining_names = [name for name in MOROCCAN_LAST_NAMES if name not in distribution]
    used_count = sum(distribution.values())
    remaining_students = total_students - used_count
    
    # Distribuer le reste entre les noms très rares
    for name in remaining_names[:remaining_students]:
        distribution[name] = 1
    
    return distribution

def update_last_names():
    """Mettre à jour les noms de famille pour une distribution plus réaliste"""
    conn = get_db_connection()
    cursor = conn.cursor()
    
    # Récupérer tous les étudiants
    cursor.execute("SELECT id FROM students ORDER BY id")
    student_ids = [row[0] for row in cursor.fetchall()]
    
    # Générer une nouvelle distribution
    new_distribution = generate_realistic_distribution(len(student_ids))
    
    # Créer une liste de noms avec le bon nombre d'occurrences
    names_list = []
    for name, count in new_distribution.items():
        names_list.extend([name] * count)
    
    # Mélanger pour une répartition aléatoire
    random.shuffle(names_list)
    
    # Mettre à jour les noms de famille
    updates = []
    for student_id, new_last_name in zip(student_ids, names_list):
        updates.append((new_last_name, student_id))
    
    # Exécuter les mises à jour
    cursor.executemany("""
        UPDATE students 
        SET last_name = %s 
        WHERE id = %s
    """, updates)
    
    conn.commit()
    
    print(f"✅ Mis à jour {len(updates)} noms de famille")
    
    # Afficher la nouvelle distribution
    cursor.execute("""
        SELECT last_name, COUNT(*) as count 
        FROM students 
        GROUP BY last_name 
        ORDER BY count DESC 
        LIMIT 20
    """)
    
    print("\n📊 Nouvelle distribution (top 20):")
    for name, count in cursor.fetchall():
        print(f"  {name}: {count}")
    
    cursor.close()
    conn.close()

def main():
    print("🔄 Diversification des noms de famille pour une base de données plus réaliste...")
    
    # Afficher la distribution actuelle
    print("\n📊 Distribution actuelle:")
    current_dist = get_current_distribution()
    for name, count in list(current_dist.items())[:10]:
        print(f"  {name}: {count}")
    
    # Mettre à jour
    update_last_names()
    
    print("\n✅ Diversification terminée !")

if __name__ == "__main__":
    main()
