#!/usr/bin/env python3
# -*- coding: utf-8 -*-
"""
ÉTAPE 0 : COLLECTE ET EXTRACTION DES DONNÉES
============================================

Ce script simule l'extraction des données depuis la base de données PostgreSQL
et génère un jeu de données réaliste pour l'entraînement K-Means.

Basé sur la structure réelle de la table test_results de TARL.
"""

import pandas as pd
import numpy as np
import json
import os
from datetime import datetime, timedelta
import random

print("=" * 80)
print(" 🎯 ÉTAPE 0 : COLLECTE ET EXTRACTION DES DONNÉES")
print("=" * 80)
print()

# ============================================================================
# CONFIGURATION
# ============================================================================

# Paramètres de génération
N_STUDENTS = 5000  # Nombre d'élèves à générer
SUBJECT = "maths"
LEVEL = "CE6"
TEST_ID = 301

# Objectifs CE6 Maths (basés sur banque_questions/ce6_maths.json)
OBJECTIFS = [
    {"numero": 1, "code": "CE6-MATH-OBJ-01", "titre": "Numération et grands nombres", "domaine": "Numération"},
    {"numero": 2, "code": "CE6-MATH-OBJ-02", "titre": "Addition et soustraction", "domaine": "Calcul"},
    {"numero": 3, "code": "CE6-MATH-OBJ-03", "titre": "Multiplication", "domaine": "Calcul"},
    {"numero": 4, "code": "CE6-MATH-OBJ-04", "titre": "Division", "domaine": "Calcul"},
    {"numero": 5, "code": "CE6-MATH-OBJ-05", "titre": "Fractions", "domaine": "Numération"},
    {"numero": 6, "code": "CE6-MATH-OBJ-06", "titre": "Nombres décimaux", "domaine": "Numération"},
    {"numero": 7, "code": "CE6-MATH-OBJ-07", "titre": "Mesures et conversions", "domaine": "Mesures"},
    {"numero": 8, "code": "CE6-MATH-OBJ-08", "titre": "Géométrie", "domaine": "Géométrie"},
    {"numero": 9, "code": "CE6-MATH-OBJ-09", "titre": "Périmètre et aire", "domaine": "Mesures"},
    {"numero": 10, "code": "CE6-MATH-OBJ-10", "titre": "Résolution de problèmes", "domaine": "Problèmes"}
]

# Types d'erreurs
ERROR_TYPES = ["calcul", "comprehension", "methode"]

# ============================================================================
# FONCTIONS DE GÉNÉRATION
# ============================================================================

def generate_realistic_scores(n_students):
    """
    Génère des scores réalistes basés sur 3 profils d'élèves :
    - Profil 1 (30%) : Difficultés multiples
    - Profil 2 (50%) : Niveau standard  
    - Profil 3 (20%) : Bon niveau
    """
    np.random.seed(42)  # Pour reproductibilité
    
    data = []
    
    for i in range(n_students):
        student_id = 200 + i
        session_id = 1000 + i
        
        # Déterminer le profil de l'élève
        if i < n_students * 0.3:  # 30% - Difficultés multiples
            profile = "difficultes"
        elif i < n_students * 0.8:  # 50% - Niveau standard
            profile = "standard"
        else:  # 20% - Bon niveau
            profile = "bon"
        
        # Générer scores selon le profil
        if profile == "difficultes":
            # Scores faibles avec variations
            score_global = np.random.normal(45, 8)
            scores_obj = [np.random.normal(50, 10) for _ in range(10)]
            scores_obj[1] = np.random.normal(30, 8)  # Addition/soustraction difficile
            scores_obj[3] = np.random.normal(35, 8)  # Division difficile
            scores_obj[7] = np.random.normal(30, 8)  # Géométrie difficile
            time_per_question = np.random.normal(75, 15)
            total_errors = np.random.randint(12, 20)
            
        elif profile == "standard":
            # Scores moyens
            score_global = np.random.normal(72, 8)
            scores_obj = [np.random.normal(75, 8) for _ in range(10)]
            time_per_question = np.random.normal(60, 10)
            total_errors = np.random.randint(6, 12)
            
        else:  # bon
            # Scores élevés
            score_global = np.random.normal(88, 6)
            scores_obj = [np.random.normal(90, 5) for _ in range(10)]
            time_per_question = np.random.normal(50, 8)
            total_errors = np.random.randint(1, 5)
        
        # S'assurer que les scores sont dans [0, 100]
        score_global = max(0, min(100, score_global))
        scores_obj = [max(0, min(100, score)) for score in scores_obj]
        
        # Calculer scores par difficulté
        score_facile = min(100, score_global + np.random.normal(15, 5))
        score_moyenne = score_global + np.random.normal(0, 5)
        score_difficile = max(0, score_global - np.random.normal(15, 5))
        
        # Calculer nombre de bonnes réponses
        total_questions = 30
        correct_answers = int((score_global / 100) * total_questions)
        
        # Générer erreurs par objectif
        errors_by_obj = []
        for j, score in enumerate(scores_obj):
            # 3 questions par objectif en moyenne
            questions_obj = 3
            errors_obj = int((100 - score) / 100 * questions_obj)
            errors_by_obj.append(errors_obj)
        
        # Générer types d'erreurs
        error_types = {}
        for error_type in ERROR_TYPES:
            if error_type == "calcul":
                error_types[error_type] = int(total_errors * 0.6)
            elif error_type == "comprehension":
                error_types[error_type] = int(total_errors * 0.25)
            else:  # methode
                error_types[error_type] = int(total_errors * 0.15)
        
        # Déterminer type d'erreur dominant
        dominant_error_type = max(error_types, key=error_types.get)

        # Part des types d'erreurs (proportions)
        total_err_types = max(1, sum(error_types.values()))
        error_type_shares = {k: round(v / total_err_types, 4) for k, v in error_types.items()}
        
        # Recommandation de niveau
        if score_global < 50:
            recommended_level = "CE4"
        elif score_global < 70:
            recommended_level = "CE5"
        else:
            recommended_level = "CE6"
        
        # Temps total
        total_time_seconds = int(time_per_question * total_questions)

        # Vitesse globale (questions par seconde)
        vitesse_globale = round(total_questions / max(1, total_time_seconds), 4)
        
        # Date de test (répartie sur septembre 2024)
        test_date = datetime(2024, 9, 15) + timedelta(days=i % 15, hours=i % 8, minutes=i % 60)
        
        # Estimer questions non répondues et ratio
        questions_non_repondues = min(3, max(0, int(total_errors * 0.2)))
        non_repondues_ratio = round(questions_non_repondues / total_questions, 4)

        # Scores moyens par domaine (depuis scores_obj)
        # Numération: obj1, obj5, obj6 | Calcul: obj2, obj3, obj4 | Mesures: obj7, obj9 | Géométrie: obj8 | Problèmes: obj10
        score_numeration = round(np.mean([scores_obj[0], scores_obj[4], scores_obj[5]]), 1)
        score_calcul = round(np.mean([scores_obj[1], scores_obj[2], scores_obj[3]]), 1)
        score_mesures = round(np.mean([scores_obj[6], scores_obj[8]]), 1)
        score_geometrie = round(scores_obj[7], 1)
        score_problemes = round(scores_obj[9], 1)

        # Créer l'enregistrement
        record = {
            'id': i + 1,
            'session_id': session_id,
            'student_id': student_id,
            'test_id': TEST_ID,
            'subject': SUBJECT,
            'level': LEVEL,
            'score_global': round(score_global, 1),
            'total_questions': total_questions,
            'correct_answers': correct_answers,
            'score_facile': round(score_facile, 1),
            'score_moyenne': round(score_moyenne, 1),
            'score_difficile': round(score_difficile, 1),
            'scores_by_objective': json.dumps({f"obj{j+1}": round(score, 1) for j, score in enumerate(scores_obj)}),
            'errors_by_objective': json.dumps({f"obj{j+1}": errors for j, errors in enumerate(errors_by_obj)}),
            'error_types': json.dumps(error_types),
            'error_type_shares': json.dumps(error_type_shares),
            'total_errors': total_errors,
            'total_time_seconds': total_time_seconds,
            'vitesse_globale': vitesse_globale,
            'average_time_per_question': round(time_per_question, 1),
            'test_date': test_date.strftime('%Y-%m-%d %H:%M:%S'),
            'completed': True,
            'dominant_error_type': dominant_error_type,
            'recommended_level': recommended_level,
            'questions_non_repondues': questions_non_repondues,
            'non_repondues_ratio': non_repondues_ratio,
            'score_numeration': score_numeration,
            'score_calcul': score_calcul,
            'score_mesures': score_mesures,
            'score_geometrie': score_geometrie,
            'score_problemes': score_problemes,
            'score_easy': round(score_facile, 1),
            'score_medium': round(score_moyenne, 1),
            'score_hard': round(score_difficile, 1)
        }
        
        data.append(record)
    
    return data

def save_to_csv(data, filename):
    """Sauvegarde les données en CSV"""
    df = pd.DataFrame(data)
    df.to_csv(filename, index=False, encoding='utf-8')
    return df

def analyze_data(df):
    """Analyse les données générées"""
    print("📊 ANALYSE DES DONNÉES GÉNÉRÉES")
    print("-" * 50)
    
    print(f"✅ Nombre d'élèves : {len(df)}")
    print(f"✅ Matière : {df['subject'].iloc[0]}")
    print(f"✅ Niveau : {df['level'].iloc[0]}")
    print()
    
    print("📈 STATISTIQUES GLOBALES :")
    print(f"   - Score moyen : {df['score_global'].mean():.1f}%")
    print(f"   - Score médian : {df['score_global'].median():.1f}%")
    print(f"   - Écart-type : {df['score_global'].std():.1f}")
    print(f"   - Min : {df['score_global'].min():.1f}%")
    print(f"   - Max : {df['score_global'].max():.1f}%")
    print()
    
    print("⏱️ TEMPS DE PASSATION :")
    print(f"   - Temps moyen par question : {df['average_time_per_question'].mean():.1f}s")
    print(f"   - Temps total moyen : {df['total_time_seconds'].mean()/60:.1f} min")
    print()
    
    print("🎯 RÉPARTITION PAR NIVEAU RECOMMANDÉ :")
    level_counts = df['recommended_level'].value_counts()
    for level, count in level_counts.items():
        percentage = (count / len(df)) * 100
        print(f"   - {level} : {count} élèves ({percentage:.1f}%)")
    print()
    
    print("🔍 TYPES D'ERREURS DOMINANTS :")
    error_counts = df['dominant_error_type'].value_counts()
    for error_type, count in error_counts.items():
        percentage = (count / len(df)) * 100
        print(f"   - {error_type} : {count} élèves ({percentage:.1f}%)")
    print()

# ============================================================================
# EXÉCUTION PRINCIPALE
# ============================================================================

def main():
    print("🔍 SIMULATION EXTRACTION BASE DE DONNÉES")
    print("-" * 50)
    print(f"📋 Requête SQL simulée :")
    print(f"   SELECT * FROM test_results")
    print(f"   WHERE subject = '{SUBJECT}' AND level = '{LEVEL}'")
    print(f"   AND test_date >= '2024-09-01'")
    print(f"   AND completed = true")
    print(f"   ORDER BY test_date;")
    print()
    
    print("⚙️ GÉNÉRATION DES DONNÉES...")
    print(f"   - {N_STUDENTS} élèves CE6 maths")
    print(f"   - 10 objectifs pédagogiques")
    print(f"   - Profils réalistes (difficultés/standard/bon)")
    print()
    
    # Générer les données
    data = generate_realistic_scores(N_STUDENTS)
    
    # Créer le dossier data s'il n'existe pas
    os.makedirs('data', exist_ok=True)
    
    # Sauvegarder en CSV (nouveau fichier pour éviter les verrous)
    filename = 'data/test_results_ce6_maths_realistic_5000.csv'
    df = save_to_csv(data, filename)
    
    print(f"✅ DONNÉES SAUVEGARDÉES : {filename}")
    print()
    
    # Analyser les données
    analyze_data(df)
    
    print("🎯 ÉTAPE 0 TERMINÉE !")
    print("=" * 80)
    print()
    print("📋 PROCHAINES ÉTAPES :")
    print("   1. Préparation des données (nettoyage, normalisation)")
    print("   2. Choix du nombre de clusters (méthode du coude)")
    print("   3. Entraînement du modèle K-Means")
    print("   4. Sauvegarde du modèle")
    print("   5. Validation croisée avec DBSCAN")
    print()
    
    return df

if __name__ == "__main__":
    df = main()
