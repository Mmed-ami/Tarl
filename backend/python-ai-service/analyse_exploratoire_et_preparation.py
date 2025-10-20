#!/usr/bin/env python3
# -*- coding: utf-8 -*-
"""
ANALYSE EXPLORATOIRE ET PRÉPARATION DES DONNÉES
===============================================

Script complet pour :
1. Chargement des données (5000 élèves)
2. Nettoyage des données
3. Normalisation des données
4. Visualisation simple

Utilise les nouvelles features du fichier 5000 élèves.
"""

import pandas as pd
import numpy as np
import matplotlib
matplotlib.use('Agg')  # Backend non-interactif
import matplotlib.pyplot as plt
import seaborn as sns
import json
from sklearn.preprocessing import StandardScaler, LabelEncoder
from sklearn.decomposition import PCA
import warnings
warnings.filterwarnings('ignore')

print("=" * 80)
print(" 📊 ANALYSE EXPLORATOIRE ET PRÉPARATION DES DONNÉES")
print("=" * 80)
print()

# ============================================================================
# CONFIGURATION
# ============================================================================

INPUT_FILE = 'data/test_results_ce6_maths_realistic_5000.csv'
OUTPUT_FILE = 'data/features_prepared_5000.csv'

# ============================================================================
# 1. CHARGEMENT DES DONNÉES
# ============================================================================

def load_data():
    """Charge les données depuis le CSV"""
    print("📂 1. CHARGEMENT DES DONNÉES")
    print("-" * 40)
    
    try:
        df = pd.read_csv(INPUT_FILE)
        print(f"✅ Données chargées : {len(df)} élèves")
        print(f"✅ Colonnes : {len(df.columns)}")
        print()
        
        print("📋 COLONNES DISPONIBLES :")
        for i, col in enumerate(df.columns, 1):
            print(f"   {i:2d}. {col}")
        print()
        
        return df
        
    except FileNotFoundError:
        print(f"❌ Erreur : Fichier {INPUT_FILE} non trouvé")
        print("💡 Exécutez d'abord etape_0_collecte_donnees.py")
        return None

# ============================================================================
# 2. NETTOYAGE DES DONNÉES
# ============================================================================

def clean_data(df):
    """Nettoie les données"""
    print("🧹 2. NETTOYAGE DES DONNÉES")
    print("-" * 35)
    
    original_count = len(df)
    
    # Vérifier les valeurs manquantes
    print("🔍 VALEURS MANQUANTES :")
    missing_data = df.isnull().sum()
    if missing_data.sum() == 0:
        print("   ✅ Aucune valeur manquante détectée")
    else:
        print("   ⚠️ Valeurs manquantes détectées :")
        for col, count in missing_data[missing_data > 0].items():
            print(f"      - {col}: {count} ({count/len(df)*100:.1f}%)")
    
    # Vérifier les doublons
    duplicates = df.duplicated().sum()
    if duplicates == 0:
        print("   ✅ Aucun doublon détecté")
    else:
        print(f"   ⚠️ {duplicates} doublons détectés et supprimés")
        df = df.drop_duplicates()
    
    # Détecter les valeurs aberrantes (outliers)
    print("\n🔍 DÉTECTION DES VALEURS ABERRANTES :")
    
    # Outliers sur score_global (méthode IQR)
    Q1 = df['score_global'].quantile(0.25)
    Q3 = df['score_global'].quantile(0.75)
    IQR = Q3 - Q1
    lower_bound = Q1 - 1.5 * IQR
    upper_bound = Q3 + 1.5 * IQR
    
    outliers_score = df[(df['score_global'] < lower_bound) | (df['score_global'] > upper_bound)]
    print(f"   - Score global : {len(outliers_score)} outliers ({len(outliers_score)/len(df)*100:.1f}%)")
    
    # Outliers sur average_time_per_question
    Q1_time = df['average_time_per_question'].quantile(0.25)
    Q3_time = df['average_time_per_question'].quantile(0.75)
    IQR_time = Q3_time - Q1_time
    lower_bound_time = Q1_time - 1.5 * IQR_time
    upper_bound_time = Q3_time + 1.5 * IQR_time
    
    outliers_time = df[(df['average_time_per_question'] < lower_bound_time) | 
                       (df['average_time_per_question'] > upper_bound_time)]
    print(f"   - Temps moyen : {len(outliers_time)} outliers ({len(outliers_time)/len(df)*100:.1f}%)")
    
    # Décision : garder les outliers (peuvent être des cas particuliers intéressants)
    print("   ✅ Outliers conservés (cas particuliers potentiellement intéressants)")
    
    # Nettoyage des valeurs impossibles
    print("\n🔧 CORRECTION DES VALEURS IMPOSSIBLES :")
    
    # Scores dans [0, 100]
    df['score_global'] = df['score_global'].clip(0, 100)
    df['score_facile'] = df['score_facile'].clip(0, 100)
    df['score_moyenne'] = df['score_moyenne'].clip(0, 100)
    df['score_difficile'] = df['score_difficile'].clip(0, 100)
    
    # Temps positifs
    df['average_time_per_question'] = df['average_time_per_question'].clip(1, 300)
    df['total_time_seconds'] = df['total_time_seconds'].clip(30, 7200)  # 30s à 2h
    
    # Erreurs non négatives
    df['total_errors'] = df['total_errors'].clip(0, 30)
    
    print("   ✅ Scores corrigés dans [0, 100]")
    print("   ✅ Temps corrigés dans [1s, 300s] par question")
    print("   ✅ Erreurs corrigées dans [0, 30]")
    
    final_count = len(df)
    print(f"\n📊 RÉSUMÉ NETTOYAGE :")
    print(f"   - Données originales : {original_count}")
    print(f"   - Données finales : {final_count}")
    print(f"   - Pertes : {original_count - final_count} ({((original_count - final_count)/original_count)*100:.1f}%)")
    print()
    
    return df

# ============================================================================
# EXTRACTION ET CRÉATION DES FEATURES
# ============================================================================

def extract_features(df):
    """Extrait et crée toutes les features pour le clustering"""
    print("🔧 EXTRACTION DES FEATURES")
    print("-" * 30)
    
    features_data = []
    
    for idx, row in df.iterrows():
        student_id = row['student_id']
        
        # 1. Features de base
        score_global = row['score_global']
        avg_time_per_question = row['average_time_per_question']
        
        # 2. Extraire les scores par objectif (JSON)
        try:
            scores_obj = json.loads(row['scores_by_objective'])
            error_rates_obj = []
            for i in range(1, 11):
                obj_key = f'obj{i}'
                if obj_key in scores_obj:
                    score = scores_obj[obj_key]
                    error_rate = 100 - score  # Taux d'erreur
                    error_rates_obj.append(error_rate)
                else:
                    error_rates_obj.append(0)
        except:
            error_rates_obj = [0] * 10
        
        # 3. Niveau de difficulté encodé
        if score_global < 50:
            difficulty_level = 1  # Faible
        elif score_global < 70:
            difficulty_level = 2  # Moyen
        else:
            difficulty_level = 3  # Bon
        
        # 4. Questions non répondues et ratio
        questions_non_repondues = row.get('questions_non_repondues', 0)
        non_repondues_ratio = row.get('non_repondues_ratio', 0)
        
        # 5. Taux d'abandon (simulé basé sur le score)
        taux_abandon = max(0, min(20, 20 - (score_global / 5)))
        
        # 6. Consistance des réponses (variance des scores d'objectifs)
        if len(error_rates_obj) > 0:
            consistance_reponses = np.var(error_rates_obj)
        else:
            consistance_reponses = 0
        
        # 7. Type d'erreur dominant encodé
        dominant_error_type = row.get('dominant_error_type', 'calcul')
        if dominant_error_type == 'calcul':
            error_type_encoded = 0
        elif dominant_error_type == 'comprehension':
            error_type_encoded = 1
        else:  # methode
            error_type_encoded = 2
        
        # 8. Nouvelles features ajoutées
        vitesse_globale = row.get('vitesse_globale', 0)
        
        # 9. Scores par domaine
        score_numeration = row.get('score_numeration', score_global)
        score_calcul = row.get('score_calcul', score_global)
        score_mesures = row.get('score_mesures', score_global)
        score_geometrie = row.get('score_geometrie', score_global)
        score_problemes = row.get('score_problemes', score_global)
        
        # 10. Parts des types d'erreurs
        try:
            error_type_shares = json.loads(row.get('error_type_shares', '{}'))
            part_calcul = error_type_shares.get('calcul', 0.6)
            part_comprehension = error_type_shares.get('comprehension', 0.25)
            part_methode = error_type_shares.get('methode', 0.15)
        except:
            part_calcul = 0.6
            part_comprehension = 0.25
            part_methode = 0.15
        
        # Créer le vecteur de features (25 dimensions)
        features = [
            score_global,                    # 1. Score global
            *error_rates_obj,               # 2-11. Taux erreur par objectif (10)
            avg_time_per_question,          # 12. Temps moyen par question
            difficulty_level,               # 13. Niveau de difficulté
            questions_non_repondues,        # 14. Questions non répondues
            taux_abandon,                   # 15. Taux d'abandon
            consistance_reponses,           # 16. Consistance des réponses
            error_type_encoded,             # 17. Type d'erreur dominant
            vitesse_globale,                # 18. Vitesse globale
            score_numeration,               # 19. Score numération
            score_calcul,                   # 20. Score calcul
            score_mesures,                  # 21. Score mesures
            score_geometrie,                # 22. Score géométrie
            score_problemes,                # 23. Score problèmes
            part_calcul,                    # 24. Part erreurs calcul
            part_comprehension,             # 25. Part erreurs compréhension
            part_methode                    # 26. Part erreurs méthode
        ]
        
        features_data.append([student_id] + features)
    
    # Créer le DataFrame des features
    feature_names = [
        'student_id',
        'score_global',
        'error_rate_obj1', 'error_rate_obj2', 'error_rate_obj3', 'error_rate_obj4', 'error_rate_obj5',
        'error_rate_obj6', 'error_rate_obj7', 'error_rate_obj8', 'error_rate_obj9', 'error_rate_obj10',
        'avg_time_per_question',
        'difficulty_level',
        'questions_non_repondues',
        'taux_abandon',
        'consistance_reponses',
        'error_type',
        'vitesse_globale',
        'score_numeration',
        'score_calcul',
        'score_mesures',
        'score_geometrie',
        'score_problemes',
        'part_calcul',
        'part_comprehension',
        'part_methode'
    ]
    
    df_features = pd.DataFrame(features_data, columns=feature_names)
    
    print(f"✅ Features extraites : {len(df_features)} élèves × {len(feature_names)-1} features")
    print(f"✅ Dimensions : {len(df_features)} × {len(df_features.columns)}")
    print()
    
    return df_features

# ============================================================================
# 3. NORMALISATION DES DONNÉES
# ============================================================================

def normalize_data(df_features):
    """Normalise les features"""
    print("⚖️ 3. NORMALISATION DES DONNÉES")
    print("-" * 35)
    
    # Séparer les features numériques (sans student_id)
    feature_columns = df_features.columns[1:]  # Exclure student_id
    features_array = df_features[feature_columns].values
    
    print(f"📊 FEATURES À NORMALISER : {len(feature_columns)}")
    for i, col in enumerate(feature_columns, 1):
        print(f"   {i:2d}. {col}")
    print()
    
    # Appliquer StandardScaler
    scaler = StandardScaler()
    features_normalized = scaler.fit_transform(features_array)
    
    # Créer le DataFrame normalisé
    df_normalized = df_features.copy()
    df_normalized[feature_columns] = features_normalized
    
    # Statistiques avant/après normalisation
    print("📈 STATISTIQUES DE NORMALISATION :")
    print("   AVANT (original) :")
    print(f"      Moyenne : {features_array.mean():.3f}")
    print(f"      Écart-type : {features_array.std():.3f}")
    print(f"      Min : {features_array.min():.3f}")
    print(f"      Max : {features_array.max():.3f}")
    print()
    
    print("   APRÈS (normalisé) :")
    print(f"      Moyenne : {features_normalized.mean():.3f}")
    print(f"      Écart-type : {features_normalized.std():.3f}")
    print(f"      Min : {features_normalized.min():.3f}")
    print(f"      Max : {features_normalized.max():.3f}")
    print()
    
    return df_normalized, scaler

# ============================================================================
# 4. VISUALISATION SIMPLE
# ============================================================================

def create_visualizations(df_original, df_normalized):
    """Crée des visualisations simples"""
    print("📊 4. VISUALISATION SIMPLE")
    print("-" * 30)
    
    # Configuration matplotlib
    plt.style.use('default')
    fig = plt.figure(figsize=(20, 15))
    
    # 1. Distribution des scores globaux
    plt.subplot(3, 4, 1)
    plt.hist(df_original['score_global'], bins=30, alpha=0.7, color='skyblue', edgecolor='black')
    plt.title('Distribution des Scores Globaux', fontsize=12, fontweight='bold')
    plt.xlabel('Score (%)')
    plt.ylabel('Fréquence')
    plt.grid(True, alpha=0.3)
    
    # 2. Distribution des temps moyens
    plt.subplot(3, 4, 2)
    plt.hist(df_original['average_time_per_question'], bins=30, alpha=0.7, color='lightgreen', edgecolor='black')
    plt.title('Distribution des Temps Moyens', fontsize=12, fontweight='bold')
    plt.xlabel('Temps (secondes)')
    plt.ylabel('Fréquence')
    plt.grid(True, alpha=0.3)
    
    # 3. Répartition par niveau recommandé
    plt.subplot(3, 4, 3)
    level_counts = df_original['recommended_level'].value_counts()
    plt.pie(level_counts.values, labels=level_counts.index, autopct='%1.1f%%', startangle=90)
    plt.title('Répartition par Niveau Recommandé', fontsize=12, fontweight='bold')
    
    # 4. Types d'erreurs dominants
    plt.subplot(3, 4, 4)
    error_counts = df_original['dominant_error_type'].value_counts()
    plt.bar(error_counts.index, error_counts.values, color=['orange', 'red', 'purple'])
    plt.title('Types d\'Erreurs Dominants', fontsize=12, fontweight='bold')
    plt.xlabel('Type d\'erreur')
    plt.ylabel('Nombre d\'élèves')
    plt.xticks(rotation=45)
    
    # 5. Corrélation Score vs Temps
    plt.subplot(3, 4, 5)
    plt.scatter(df_original['score_global'], df_original['average_time_per_question'], 
                alpha=0.5, color='blue', s=10)
    plt.title('Score vs Temps Moyen', fontsize=12, fontweight='bold')
    plt.xlabel('Score (%)')
    plt.ylabel('Temps (secondes)')
    plt.grid(True, alpha=0.3)
    
    # 6. Scores par difficulté
    plt.subplot(3, 4, 6)
    difficulties = ['Facile', 'Moyenne', 'Difficile']
    scores_by_difficulty = [df_original['score_facile'].mean(), 
                           df_original['score_moyenne'].mean(), 
                           df_original['score_difficile'].mean()]
    plt.bar(difficulties, scores_by_difficulty, color=['green', 'orange', 'red'])
    plt.title('Scores par Niveau de Difficulté', fontsize=12, fontweight='bold')
    plt.xlabel('Niveau')
    plt.ylabel('Score moyen (%)')
    
    # 7. Distribution des erreurs totales
    plt.subplot(3, 4, 7)
    plt.hist(df_original['total_errors'], bins=20, alpha=0.7, color='salmon', edgecolor='black')
    plt.title('Distribution des Erreurs Totales', fontsize=12, fontweight='bold')
    plt.xlabel('Nombre d\'erreurs')
    plt.ylabel('Fréquence')
    plt.grid(True, alpha=0.3)
    
    # 8. Matrice de corrélation (échantillon de features)
    plt.subplot(3, 4, 8)
    corr_features = ['score_global', 'average_time_per_question', 'total_errors', 
                     'score_facile', 'score_moyenne', 'score_difficile']
    corr_matrix = df_original[corr_features].corr()
    sns.heatmap(corr_matrix, annot=True, cmap='coolwarm', center=0, fmt='.2f')
    plt.title('Matrice de Corrélation', fontsize=12, fontweight='bold')
    
    # 9. Distribution normalisée (échantillon)
    plt.subplot(3, 4, 9)
    plt.hist(df_normalized['score_global'], bins=30, alpha=0.7, color='lightcoral', edgecolor='black')
    plt.title('Score Global Normalisé', fontsize=12, fontweight='bold')
    plt.xlabel('Score normalisé')
    plt.ylabel('Fréquence')
    plt.grid(True, alpha=0.3)
    
    # 10. PCA 2D des features normalisées
    plt.subplot(3, 4, 10)
    feature_columns = df_normalized.columns[1:]  # Exclure student_id
    pca = PCA(n_components=2)
    pca_result = pca.fit_transform(df_normalized[feature_columns])
    plt.scatter(pca_result[:, 0], pca_result[:, 1], alpha=0.5, s=5, color='purple')
    plt.title(f'PCA 2D (Variance: {pca.explained_variance_ratio_.sum():.1%})', fontsize=12, fontweight='bold')
    plt.xlabel(f'PC1 ({pca.explained_variance_ratio_[0]:.1%})')
    plt.ylabel(f'PC2 ({pca.explained_variance_ratio_[1]:.1%})')
    plt.grid(True, alpha=0.3)
    
    # 11. Boxplot des scores par objectif (échantillon)
    plt.subplot(3, 4, 11)
    obj_scores = []
    obj_labels = []
    for i in range(1, 6):  # 5 premiers objectifs
        obj_scores.append(df_normalized[f'error_rate_obj{i}'])
        obj_labels.append(f'Obj{i}')
    
    plt.boxplot(obj_scores, labels=obj_labels)
    plt.title('Erreurs par Objectif (normalisé)', fontsize=12, fontweight='bold')
    plt.xlabel('Objectif')
    plt.ylabel('Taux d\'erreur normalisé')
    plt.xticks(rotation=45)
    
    # 12. Statistiques résumées
    plt.subplot(3, 4, 12)
    plt.axis('off')
    stats_text = f"""
    STATISTIQUES RÉSUMÉES
    
    📊 Données:
    • {len(df_original)} élèves
    • {len(df_normalized.columns)-1} features
    
    📈 Scores:
    • Moyen: {df_original['score_global'].mean():.1f}%
    • Écart-type: {df_original['score_global'].std():.1f}
    • Min: {df_original['score_global'].min():.1f}%
    • Max: {df_original['score_global'].max():.1f}%
    
    ⏱️ Temps:
    • Moyen: {df_original['average_time_per_question'].mean():.1f}s
    • Écart-type: {df_original['average_time_per_question'].std():.1f}s
    
    🎯 PCA:
    • Variance expliquée: {pca.explained_variance_ratio_.sum():.1%}
    """
    plt.text(0.1, 0.9, stats_text, transform=plt.gca().transAxes, fontsize=10,
             verticalalignment='top', fontfamily='monospace',
             bbox=dict(boxstyle='round', facecolor='lightgray', alpha=0.8))
    
    plt.tight_layout()
    
    # Sauvegarder la visualisation
    output_path = 'data/analyse_exploratoire_visualisation.png'
    plt.savefig(output_path, dpi=300, bbox_inches='tight')
    print(f"✅ Visualisation sauvegardée : {output_path}")
    
    # Ne pas afficher la figure (backend non-interactif)
    plt.close()
    
    return pca

# ============================================================================
# SAUVEGARDE DES DONNÉES PRÉPARÉES
# ============================================================================

def save_prepared_data(df_normalized, scaler):
    """Sauvegarde les données préparées"""
    print("💾 SAUVEGARDE DES DONNÉES PRÉPARÉES")
    print("-" * 40)
    
    # Sauvegarder les features normalisées
    df_normalized.to_csv(OUTPUT_FILE, index=False)
    print(f"✅ Features préparées : {OUTPUT_FILE}")
    
    # Sauvegarder le scaler
    import joblib
    scaler_path = 'data/scaler_5000.pkl'
    joblib.dump(scaler, scaler_path)
    print(f"✅ Scaler sauvegardé : {scaler_path}")
    
    # Créer un résumé
    summary = {
        'n_students': len(df_normalized),
        'n_features': len(df_normalized.columns) - 1,
        'feature_names': df_normalized.columns[1:].tolist(),
        'normalization_method': 'StandardScaler',
        'data_prepared_at': pd.Timestamp.now().isoformat()
    }
    
    import json
    summary_path = 'data/data_preparation_summary.json'
    with open(summary_path, 'w', encoding='utf-8') as f:
        json.dump(summary, f, indent=2, ensure_ascii=False)
    print(f"✅ Résumé sauvegardé : {summary_path}")
    
    print()

# ============================================================================
# EXÉCUTION PRINCIPALE
# ============================================================================

def main():
    # 1. Chargement des données
    df_original = load_data()
    if df_original is None:
        return
    
    # 2. Nettoyage des données
    df_cleaned = clean_data(df_original)
    
    # Extraction des features
    df_features = extract_features(df_cleaned)
    
    # 3. Normalisation des données
    df_normalized, scaler = normalize_data(df_features)
    
    # 4. Visualisation simple
    pca = create_visualizations(df_original, df_normalized)
    
    # Sauvegarde des données préparées
    save_prepared_data(df_normalized, scaler)
    
    print("🎯 ANALYSE EXPLORATOIRE ET PRÉPARATION TERMINÉES !")
    print("=" * 80)
    print()
    print("📋 RÉSUMÉ :")
    print(f"   ✅ {len(df_original)} élèves analysés")
    print(f"   ✅ {len(df_normalized.columns)-1} features extraites et normalisées")
    print(f"   ✅ Données préparées sauvegardées : {OUTPUT_FILE}")
    print(f"   ✅ Scaler sauvegardé pour réutilisation")
    print(f"   ✅ Visualisations créées et sauvegardées")
    print()
    print("📋 PROCHAINES ÉTAPES :")
    print("   • Choix du nombre de clusters (méthode du coude)")
    print("   • Entraînement du modèle K-Means")
    print("   • Validation croisée avec DBSCAN")
    print()
    
    return df_normalized, scaler

if __name__ == "__main__":
    df_normalized, scaler = main()
