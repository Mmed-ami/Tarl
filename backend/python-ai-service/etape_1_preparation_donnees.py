#!/usr/bin/env python3
# -*- coding: utf-8 -*-
"""
ÉTAPE 1 : PRÉPARATION DES DONNÉES
=================================

Cette étape cruciale inclut :
- Chargement des données CSV
- Nettoyage (valeurs manquantes, aberrantes)
- Normalisation/standardisation (important pour K-Means)
- Extraction des features pour clustering
"""

import pandas as pd
import numpy as np
import json
import matplotlib.pyplot as plt
import seaborn as sns
from sklearn.preprocessing import StandardScaler, MinMaxScaler
from sklearn.impute import SimpleImputer
import warnings
warnings.filterwarnings('ignore')

print("=" * 80)
print(" 🧹 ÉTAPE 1 : PRÉPARATION DES DONNÉES")
print("=" * 80)
print()

# ============================================================================
# CONFIGURATION
# ============================================================================

INPUT_FILE = 'data/test_results_ce6_maths_realistic.csv'
OUTPUT_FILE = 'data/features_prepared.csv'

# ============================================================================
# FONCTIONS DE PRÉPARATION
# ============================================================================

def load_data(filename):
    """Charge les données depuis le CSV"""
    print("📂 CHARGEMENT DES DONNÉES")
    print("-" * 30)
    
    try:
        df = pd.read_csv(filename)
        print(f"✅ Fichier chargé : {filename}")
        print(f"✅ Dimensions : {df.shape[0]} lignes × {df.shape[1]} colonnes")
        print()
        return df
    except FileNotFoundError:
        print(f"❌ Erreur : Fichier {filename} non trouvé")
        print("💡 Exécutez d'abord etape_0_collecte_donnees.py")
        return None

def analyze_missing_values(df):
    """Analyse les valeurs manquantes"""
    print("🔍 ANALYSE DES VALEURS MANQUANTES")
    print("-" * 40)
    
    missing = df.isnull().sum()
    missing_percent = (missing / len(df)) * 100
    
    missing_df = pd.DataFrame({
        'Colonne': missing.index,
        'Valeurs manquantes': missing.values,
        'Pourcentage': missing_percent.values
    })
    
    missing_df = missing_df[missing_df['Valeurs manquantes'] > 0].sort_values('Valeurs manquantes', ascending=False)
    
    if len(missing_df) == 0:
        print("✅ Aucune valeur manquante détectée")
    else:
        print("⚠️ Valeurs manquantes détectées :")
        for _, row in missing_df.iterrows():
            print(f"   - {row['Colonne']} : {row['Valeurs manquantes']} ({row['Pourcentage']:.1f}%)")
    
    print()
    return missing_df

def detect_outliers(df, columns):
    """Détecte les valeurs aberrantes avec la méthode IQR"""
    print("🔍 DÉTECTION DES VALEURS ABERRANTES")
    print("-" * 40)
    
    outliers_info = {}
    
    for col in columns:
        if col in df.columns and df[col].dtype in ['int64', 'float64']:
            Q1 = df[col].quantile(0.25)
            Q3 = df[col].quantile(0.75)
            IQR = Q3 - Q1
            lower_bound = Q1 - 1.5 * IQR
            upper_bound = Q3 + 1.5 * IQR
            
            outliers = df[(df[col] < lower_bound) | (df[col] > upper_bound)]
            outliers_info[col] = {
                'count': len(outliers),
                'percentage': (len(outliers) / len(df)) * 100,
                'lower_bound': lower_bound,
                'upper_bound': upper_bound
            }
            
            if len(outliers) > 0:
                print(f"⚠️ {col} : {len(outliers)} valeurs aberrantes ({len(outliers)/len(df)*100:.1f}%)")
                print(f"   Plage normale : [{lower_bound:.1f}, {upper_bound:.1f}]")
    
    if not any(info['count'] > 0 for info in outliers_info.values()):
        print("✅ Aucune valeur aberrante détectée")
    
    print()
    return outliers_info

def extract_features(df):
    """Extrait les features pour le clustering"""
    print("🎯 EXTRACTION DES FEATURES")
    print("-" * 30)
    
    features = []
    feature_names = []
    
    # 1. Score global
    features.append(df['score_global'].values)
    feature_names.append('score_global')
    
    # 2. Scores par objectif (10 objectifs)
    for i in range(1, 11):
        obj_col = f'scores_by_objective'
        if obj_col in df.columns:
            # Parser le JSON pour extraire obj1, obj2, etc.
            obj_scores = []
            for _, row in df.iterrows():
                try:
                    scores_dict = json.loads(row[obj_col])
                    obj_scores.append(scores_dict.get(f'obj{i}', 0))
                except:
                    obj_scores.append(0)
            features.append(np.array(obj_scores))
            feature_names.append(f'error_rate_obj{i}')
    
    # 3. Temps moyen par question
    features.append(df['average_time_per_question'].values)
    feature_names.append('avg_time_per_question')
    
    # 4. Niveau de difficulté (basé sur score global)
    difficulty_levels = []
    for score in df['score_global']:
        if score < 50:
            difficulty_levels.append(1)  # Facile
        elif score < 70:
            difficulty_levels.append(2)  # Moyen
        else:
            difficulty_levels.append(3)  # Difficile
    features.append(np.array(difficulty_levels))
    feature_names.append('difficulty_level')
    
    # 5. Questions non répondues (simulé basé sur total_errors)
    questions_non_repondues = []
    for _, row in df.iterrows():
        # Simuler 0-3 questions non répondues
        non_repondues = min(3, max(0, int(row['total_errors'] * 0.2)))
        questions_non_repondues.append(non_repondues)
    features.append(np.array(questions_non_repondues))
    feature_names.append('questions_non_repondues')
    
    # 6. Taux d'abandon (simulé)
    taux_abandon = []
    for _, row in df.iterrows():
        # Simuler 0-20% d'abandon basé sur le score
        abandon = max(0, min(20, (100 - row['score_global']) * 0.3))
        taux_abandon.append(abandon)
    features.append(np.array(taux_abandon))
    feature_names.append('taux_abandon')
    
    # 7. Consistance des réponses (variance des scores par objectif)
    consistance = []
    for _, row in df.iterrows():
        try:
            scores_dict = json.loads(row['scores_by_objective'])
            obj_scores = [scores_dict.get(f'obj{i}', 0) for i in range(1, 11)]
            variance = np.var(obj_scores)
            consistance.append(variance)
        except:
            consistance.append(0)
    features.append(np.array(consistance))
    feature_names.append('consistance_reponses')
    
    # 8. Type d'erreur dominant (encodé)
    error_type_encoded = []
    for _, row in df.iterrows():
        error_type = row['dominant_error_type']
        if error_type == 'calcul':
            error_type_encoded.append(0)
        elif error_type == 'comprehension':
            error_type_encoded.append(1)
        else:  # methode
            error_type_encoded.append(2)
    features.append(np.array(error_type_encoded))
    feature_names.append('error_type')
    
    # Créer la matrice de features
    feature_matrix = np.column_stack(features)
    
    print(f"✅ {len(feature_names)} features extraites :")
    for i, name in enumerate(feature_names):
        print(f"   {i+1:2d}. {name}")
    
    print(f"✅ Matrice de features : {feature_matrix.shape[0]} élèves × {feature_matrix.shape[1]} features")
    print()
    
    return feature_matrix, feature_names

def clean_data(feature_matrix, feature_names):
    """Nettoie les données (valeurs manquantes, aberrantes)"""
    print("🧹 NETTOYAGE DES DONNÉES")
    print("-" * 25)
    
    # Vérifier les valeurs manquantes
    missing_count = np.isnan(feature_matrix).sum()
    if missing_count > 0:
        print(f"⚠️ {missing_count} valeurs manquantes détectées")
        
        # Imputation avec la médiane
        imputer = SimpleImputer(strategy='median')
        feature_matrix_clean = imputer.fit_transform(feature_matrix)
        print("✅ Imputation avec la médiane effectuée")
    else:
        print("✅ Aucune valeur manquante")
        feature_matrix_clean = feature_matrix.copy()
    
    # Vérifier les valeurs infinies
    inf_count = np.isinf(feature_matrix_clean).sum()
    if inf_count > 0:
        print(f"⚠️ {inf_count} valeurs infinies détectées")
        # Remplacer par la médiane
        for i in range(feature_matrix_clean.shape[1]):
            col = feature_matrix_clean[:, i]
            if np.isinf(col).any():
                median_val = np.median(col[~np.isinf(col)])
                col[np.isinf(col)] = median_val
        print("✅ Valeurs infinies remplacées par la médiane")
    
    print()
    return feature_matrix_clean

def normalize_data(feature_matrix, method='standard'):
    """Normalise les données (StandardScaler ou MinMaxScaler)"""
    print("📏 NORMALISATION DES DONNÉES")
    print("-" * 30)
    
    if method == 'standard':
        scaler = StandardScaler()
        print("✅ Méthode : StandardScaler (moyenne=0, écart-type=1)")
    else:
        scaler = MinMaxScaler()
        print("✅ Méthode : MinMaxScaler (min=0, max=1)")
    
    feature_matrix_normalized = scaler.fit_transform(feature_matrix)
    
    print(f"✅ Données normalisées : {feature_matrix_normalized.shape}")
    print(f"   - Moyenne : {np.mean(feature_matrix_normalized):.3f}")
    print(f"   - Écart-type : {np.std(feature_matrix_normalized):.3f}")
    print(f"   - Min : {np.min(feature_matrix_normalized):.3f}")
    print(f"   - Max : {np.max(feature_matrix_normalized):.3f}")
    print()
    
    return feature_matrix_normalized, scaler

def save_prepared_data(feature_matrix, feature_names, filename):
    """Sauvegarde les données préparées"""
    print("💾 SAUVEGARDE DES DONNÉES PRÉPARÉES")
    print("-" * 40)
    
    # Créer DataFrame
    df_prepared = pd.DataFrame(feature_matrix, columns=feature_names)
    
    # Ajouter ID des élèves
    df_prepared.insert(0, 'student_id', range(1, len(df_prepared) + 1))
    
    # Sauvegarder
    df_prepared.to_csv(filename, index=False)
    
    print(f"✅ Données sauvegardées : {filename}")
    print(f"✅ Dimensions : {df_prepared.shape[0]} élèves × {df_prepared.shape[1]} colonnes")
    print()
    
    return df_prepared

def visualize_data(df_prepared):
    """Visualise les données préparées"""
    print("📊 VISUALISATION DES DONNÉES")
    print("-" * 30)
    
    # Créer les graphiques
    fig, axes = plt.subplots(2, 2, figsize=(15, 10))
    fig.suptitle('Analyse des Données Préparées', fontsize=16)
    
    # 1. Distribution du score global
    axes[0, 0].hist(df_prepared['score_global'], bins=20, alpha=0.7, color='skyblue')
    axes[0, 0].set_title('Distribution du Score Global')
    axes[0, 0].set_xlabel('Score (%)')
    axes[0, 0].set_ylabel('Fréquence')
    
    # 2. Temps par question
    axes[0, 1].hist(df_prepared['avg_time_per_question'], bins=20, alpha=0.7, color='lightgreen')
    axes[0, 1].set_title('Distribution du Temps par Question')
    axes[0, 1].set_xlabel('Temps (secondes)')
    axes[0, 1].set_ylabel('Fréquence')
    
    # 3. Corrélation score vs temps
    axes[1, 0].scatter(df_prepared['score_global'], df_prepared['avg_time_per_question'], alpha=0.6)
    axes[1, 0].set_title('Score Global vs Temps par Question')
    axes[1, 0].set_xlabel('Score Global (%)')
    axes[1, 0].set_ylabel('Temps par Question (s)')
    
    # 4. Distribution des objectifs
    obj_cols = [col for col in df_prepared.columns if col.startswith('error_rate_obj')]
    obj_means = [df_prepared[col].mean() for col in obj_cols]
    axes[1, 1].bar(range(1, 11), obj_means, alpha=0.7, color='orange')
    axes[1, 1].set_title('Scores Moyens par Objectif')
    axes[1, 1].set_xlabel('Objectif')
    axes[1, 1].set_ylabel('Score Moyen (%)')
    
    plt.tight_layout()
    plt.savefig('data/visualization_prepared_data.png', dpi=300, bbox_inches='tight')
    plt.show()
    
    print("✅ Graphiques sauvegardés : data/visualization_prepared_data.png")
    print()

# ============================================================================
# EXÉCUTION PRINCIPALE
# ============================================================================

def main():
    # 1. Charger les données
    df = load_data(INPUT_FILE)
    if df is None:
        return
    
    # 2. Analyser les valeurs manquantes
    missing_df = analyze_missing_values(df)
    
    # 3. Détecter les valeurs aberrantes
    numeric_columns = df.select_dtypes(include=[np.number]).columns
    outliers_info = detect_outliers(df, numeric_columns)
    
    # 4. Extraire les features
    feature_matrix, feature_names = extract_features(df)
    
    # 5. Nettoyer les données
    feature_matrix_clean = clean_data(feature_matrix, feature_names)
    
    # 6. Normaliser les données
    feature_matrix_normalized, scaler = normalize_data(feature_matrix_clean, method='standard')
    
    # 7. Sauvegarder les données préparées
    df_prepared = save_prepared_data(feature_matrix_normalized, feature_names, OUTPUT_FILE)
    
    # 8. Visualiser les données
    try:
        visualize_data(df_prepared)
    except Exception as e:
        print(f"⚠️ Visualisation non disponible : {e}")
    
    print("🎯 ÉTAPE 1 TERMINÉE !")
    print("=" * 80)
    print()
    print("📋 RÉSUMÉ :")
    print(f"   ✅ Données chargées : {len(df)} élèves")
    print(f"   ✅ Features extraites : {len(feature_names)}")
    print(f"   ✅ Données nettoyées et normalisées")
    print(f"   ✅ Fichier de sortie : {OUTPUT_FILE}")
    print()
    print("📋 PROCHAINES ÉTAPES :")
    print("   2. Choix du nombre de clusters (méthode du coude)")
    print("   3. Entraînement du modèle K-Means")
    print("   4. Sauvegarde du modèle")
    print("   5. Validation croisée avec DBSCAN")
    print()
    
    return df_prepared, feature_matrix_normalized, feature_names, scaler

if __name__ == "__main__":
    df_prepared, features, feature_names, scaler = main()
