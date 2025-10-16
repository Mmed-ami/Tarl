#!/usr/bin/env python3
# -*- coding: utf-8 -*-
"""
Script d'analyse de la base de données TARL Assessments
Date: 12 octobre 2025
"""

import psycopg2
from psycopg2.extras import RealDictCursor
from datetime import datetime
import json

# Configuration de la connexion
DB_CONFIG = {
    'host': 'localhost',
    'port': 5432,
    'database': 'tarl_assessments',
    'user': 'postgres',
    'password': 'SecureP@ssw0rd2023'
}

def connect_db():
    """Établir une connexion à la base de données"""
    try:
        conn = psycopg2.connect(**DB_CONFIG)
        return conn
    except Exception as e:
        print(f"❌ Erreur de connexion: {e}")
        return None

def get_table_stats(conn):
    """Obtenir les statistiques de toutes les tables"""
    cursor = conn.cursor(cursor_factory=RealDictCursor)
    
    tables = [
        'placement_tests',
        'placement_test_objectives',
        'placement_test_questions',
        'placement_test_sessions',
        'placement_test_results',
        'student_placement_levels',
        'assessments',
        'assessment_questions',
        'student_responses',
        'test_sessions',
        'test_results',
        'student_levels',
        'h5p_test_results',
        'teacher_h5p_tests',
        'teachers'
    ]
    
    stats = {}
    for table in tables:
        try:
            cursor.execute(f"SELECT COUNT(*) as count FROM {table}")
            result = cursor.fetchone()
            stats[table] = result['count']
        except Exception as e:
            stats[table] = f"Erreur: {e}"
    
    cursor.close()
    return stats

def get_tests_by_subject(conn):
    """Obtenir les tests par matière"""
    cursor = conn.cursor(cursor_factory=RealDictCursor)
    
    query = """
        SELECT 
            subject,
            COUNT(*) as nombre_tests,
            SUM(max_questions) as total_questions
        FROM placement_tests
        WHERE is_active = true
        GROUP BY subject
        ORDER BY subject
    """
    
    cursor.execute(query)
    results = cursor.fetchall()
    cursor.close()
    return results

def get_questions_by_test(conn):
    """Obtenir le nombre de questions par test"""
    cursor = conn.cursor(cursor_factory=RealDictCursor)
    
    query = """
        SELECT 
            pt.id,
            pt.subject,
            pt.level,
            pt.max_questions as configured,
            COUNT(ptq.id) as actual
        FROM placement_tests pt
        LEFT JOIN placement_test_questions ptq ON pt.id = ptq.test_id
        GROUP BY pt.id, pt.subject, pt.level, pt.max_questions
        ORDER BY pt.subject, pt.level
    """
    
    cursor.execute(query)
    results = cursor.fetchall()
    cursor.close()
    return results

def get_session_statistics(conn):
    """Obtenir les statistiques des sessions"""
    cursor = conn.cursor(cursor_factory=RealDictCursor)
    
    query = """
        SELECT 
            subject,
            session_status,
            COUNT(*) as nombre_sessions,
            AVG(tests_completed) as moy_tests,
            AVG(total_time_spent / 60) as moy_temps_minutes
        FROM placement_test_sessions
        GROUP BY subject, session_status
        ORDER BY subject, session_status
    """
    
    cursor.execute(query)
    results = cursor.fetchall()
    cursor.close()
    return results

def get_results_statistics(conn):
    """Obtenir les statistiques des résultats"""
    cursor = conn.cursor(cursor_factory=RealDictCursor)
    
    query = """
        SELECT 
            pt.subject,
            pt.level,
            COUNT(*) as total_tests,
            SUM(CASE WHEN ptr.passed THEN 1 ELSE 0 END) as tests_reussis,
            ROUND(AVG(ptr.score_percentage), 2) as score_moyen,
            ROUND(AVG(ptr.time_spent / 60), 2) as temps_moyen_minutes
        FROM placement_test_results ptr
        JOIN placement_tests pt ON ptr.test_id = pt.id
        GROUP BY pt.subject, pt.level
        ORDER BY pt.subject, pt.level
    """
    
    cursor.execute(query)
    results = cursor.fetchall()
    cursor.close()
    return results

def get_objectives_by_test(conn, test_id):
    """Obtenir les objectifs d'un test spécifique"""
    cursor = conn.cursor(cursor_factory=RealDictCursor)
    
    query = """
        SELECT 
            pto.objective_number,
            pto.title,
            pto.questions_count,
            COUNT(ptq.id) as actual_questions
        FROM placement_test_objectives pto
        LEFT JOIN placement_test_questions ptq ON pto.id = ptq.objective_id
        WHERE pto.test_id = %s
        GROUP BY pto.id, pto.objective_number, pto.title, pto.questions_count
        ORDER BY pto.objective_number
    """
    
    cursor.execute(query, (test_id,))
    results = cursor.fetchall()
    cursor.close()
    return results

def print_separator(title="", length=80, char="="):
    """Afficher un séparateur"""
    if title:
        padding = (length - len(title) - 2) // 2
        print(f"\n{char * padding} {title} {char * padding}")
    else:
        print(f"\n{char * length}")

def print_table(headers, rows, column_widths=None):
    """Afficher un tableau formaté"""
    if not column_widths:
        column_widths = [max(len(str(row.get(h, ''))) for row in rows + [dict(zip(headers, headers))]) + 2 
                        for h in headers]
    
    # En-têtes
    header_line = " | ".join(f"{h:<{w}}" for h, w in zip(headers, column_widths))
    print(f"\n{header_line}")
    print("-" * len(header_line))
    
    # Lignes
    for row in rows:
        values = [str(row.get(h, '')) for h in headers]
        row_line = " | ".join(f"{v:<{w}}" for v, w in zip(values, column_widths))
        print(row_line)

def main():
    """Fonction principale"""
    print("🔍 ANALYSE DE LA BASE DE DONNÉES TARL_ASSESSMENTS")
    print(f"📅 Date: {datetime.now().strftime('%Y-%m-%d %H:%M:%S')}")
    
    # Connexion
    conn = connect_db()
    if not conn:
        return
    
    try:
        # 1. Statistiques générales des tables
        print_separator("STATISTIQUES GÉNÉRALES DES TABLES")
        stats = get_table_stats(conn)
        
        print("\n📊 Nombre d'enregistrements par table:")
        for table, count in sorted(stats.items()):
            emoji = "✅" if isinstance(count, int) and count > 0 else "⚪"
            print(f"  {emoji} {table:<35} : {count:>6}")
        
        # 2. Tests par matière
        print_separator("TESTS PAR MATIÈRE")
        tests_by_subject = get_tests_by_subject(conn)
        if tests_by_subject:
            print_table(
                ['subject', 'nombre_tests', 'total_questions'],
                [dict(r) for r in tests_by_subject]
            )
        else:
            print("⚠️ Aucun test trouvé")
        
        # 3. Questions par test
        print_separator("QUESTIONS PAR TEST")
        questions = get_questions_by_test(conn)
        if questions:
            print("\n📝 Comparaison entre questions configurées et questions réelles:")
            for q in questions:
                status = "✅" if q['actual'] >= q['configured'] else "⚠️"
                print(f"  {status} {q['subject']:10} | {q['level']:15} | "
                      f"Configuré: {q['configured']:3} | Réel: {q['actual']:3}")
        else:
            print("⚠️ Aucune question trouvée")
        
        # 4. Statistiques des sessions
        print_separator("STATISTIQUES DES SESSIONS")
        sessions = get_session_statistics(conn)
        if sessions:
            print_table(
                ['subject', 'session_status', 'nombre_sessions', 'moy_tests', 'moy_temps_minutes'],
                [dict(r) for r in sessions]
            )
        else:
            print("⚠️ Aucune session trouvée")
        
        # 5. Statistiques des résultats
        print_separator("STATISTIQUES DES RÉSULTATS")
        results = get_results_statistics(conn)
        if results:
            print("\n📈 Performance par matière et niveau:")
            for r in results:
                taux_reussite = (r['tests_reussis'] / r['total_tests'] * 100) if r['total_tests'] > 0 else 0
                emoji = "🎯" if taux_reussite >= 70 else "⚠️"
                print(f"  {emoji} {r['subject']:10} | {r['level']:15} | "
                      f"Tests: {r['total_tests']:2} | "
                      f"Réussis: {r['tests_reussis']:2} ({taux_reussite:.1f}%) | "
                      f"Score moyen: {r['score_moyen']:.1f}% | "
                      f"Temps: {r['temps_moyen_minutes']:.1f}min")
        else:
            print("⚠️ Aucun résultat trouvé")
        
        # 6. Détails d'un test exemple (Maths Débutant - ID 2)
        print_separator("EXEMPLE: OBJECTIFS DU TEST MATHS DÉBUTANT")
        objectives = get_objectives_by_test(conn, 2)
        if objectives:
            print("\n🎯 Objectifs pédagogiques:")
            for obj in objectives:
                status = "✅" if obj['actual_questions'] >= obj['questions_count'] else "⚠️"
                print(f"  {status} Objectif {obj['objective_number']}: {obj['title']}")
                print(f"      Questions configurées: {obj['questions_count']} | "
                      f"Questions créées: {obj['actual_questions']}")
        else:
            print("⚠️ Aucun objectif trouvé")
        
        # 7. Résumé et recommandations
        print_separator("RÉSUMÉ ET RECOMMANDATIONS")
        
        total_tests = stats.get('placement_tests', 0)
        total_questions = stats.get('placement_test_questions', 0)
        total_sessions = stats.get('placement_test_sessions', 0)
        total_results = stats.get('placement_test_results', 0)
        
        print(f"\n✨ Résumé global:")
        print(f"  • Tests de placement: {total_tests}")
        print(f"  • Questions créées: {total_questions}")
        print(f"  • Sessions: {total_sessions}")
        print(f"  • Résultats enregistrés: {total_results}")
        
        print(f"\n🎯 Recommandations:")
        
        # Vérifier les tests sans questions
        tests_sans_questions = [q for q in questions if q['actual'] == 0]
        if tests_sans_questions:
            print(f"  ⚠️ {len(tests_sans_questions)} tests n'ont pas de questions:")
            for test in tests_sans_questions:
                print(f"     - {test['subject']} {test['level']}")
        
        # Vérifier les enseignants
        total_teachers = stats.get('teachers', 0)
        if total_teachers == 0:
            print(f"  ⚠️ Aucun enseignant enregistré. Synchroniser avec la base auth.")
        
        # Vérifier les niveaux validés
        total_levels = stats.get('student_placement_levels', 0)
        if total_levels == 0 and total_results > 0:
            print(f"  ⚠️ {total_results} résultats mais aucun niveau validé. "
                  "Compléter les sessions.")
        
        print(f"\n✅ Analyse terminée avec succès!")
        
    except Exception as e:
        print(f"\n❌ Erreur lors de l'analyse: {e}")
        import traceback
        traceback.print_exc()
    
    finally:
        conn.close()
        print("\n🔌 Connexion fermée")

if __name__ == "__main__":
    main()

