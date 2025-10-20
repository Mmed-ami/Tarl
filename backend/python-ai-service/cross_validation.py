#!/usr/bin/env python3
# -*- coding: utf-8 -*-
"""
CROSS-VALIDATION - VALIDATION ROBUSTESSE DU MODÈLE
==================================================

Valide la robustesse et la généralisation du modèle :
1. Split train/test (80/20)
2. Entraînement sur train, test sur test
3. Validation croisée k-fold
4. Stabilité des clusters
5. Comparaison modèle complet (26 features) vs optimisé (5 features)
"""

import pandas as pd
import numpy as np
from sklearn.cluster import KMeans
from sklearn.model_selection import train_test_split, KFold
from sklearn.metrics import (
    silhouette_score, 
    davies_bouldin_score, 
    adjusted_rand_score,
    normalized_mutual_info_score
)
import joblib
import json
from datetime import datetime
import warnings
warnings.filterwarnings('ignore')

print("=" * 80)
print(" ✅ CROSS-VALIDATION - VALIDATION ROBUSTESSE")
print("=" * 80)
print()

# ============================================================================
# CONFIGURATION
# ============================================================================

INPUT_FILE = 'data/features_prepared_5000.csv'
K = 3
N_SPLITS = 5  # 5-fold cross-validation

# Top 5 features identifiées
TOP_5_FEATURES = [
    'score_calcul',
    'error_rate_obj8',
    'score_geometrie',
    'error_rate_obj2',
    'score_numeration'
]

# ============================================================================
# CHARGEMENT
# ============================================================================

def load_data():
    """Charge les données"""
    print("📂 CHARGEMENT")
    print("-" * 15)
    
    df = pd.read_csv(INPUT_FILE)
    student_ids = df['student_id'].values
    features_all = df.drop('student_id', axis=1).values
    feature_names = df.drop('student_id', axis=1).columns.tolist()
    
    # Sélectionner top 5 features
    feature_indices = [feature_names.index(f) for f in TOP_5_FEATURES]
    features_top5 = features_all[:, feature_indices]
    
    print(f"✅ {len(features_all)} élèves")
    print(f"✅ Toutes features : {features_all.shape[1]}")
    print(f"✅ Top 5 features : {features_top5.shape[1]}")
    print()
    
    return features_all, features_top5, feature_names, student_ids

# ============================================================================
# 1. TRAIN/TEST SPLIT
# ============================================================================

def train_test_validation(features, feature_label):
    """Valide avec split train/test 80/20"""
    print(f"🔀 1. TRAIN/TEST SPLIT ({feature_label})")
    print("-" * 50)
    
    # Split 80/20
    X_train, X_test = train_test_split(features, test_size=0.2, random_state=42)
    
    print(f"📊 Train: {len(X_train)} élèves (80%)")
    print(f"📊 Test:  {len(X_test)} élèves (20%)")
    print()
    
    # Entraîner sur train
    print("⚙️ Entraînement sur données train...")
    kmeans_train = KMeans(n_clusters=K, init='k-means++', n_init=50, random_state=42)
    labels_train = kmeans_train.fit_predict(X_train)
    
    sil_train = silhouette_score(X_train, labels_train)
    db_train = davies_bouldin_score(X_train, labels_train)
    
    print(f"   Train - Silhouette: {sil_train:.4f}, DB: {db_train:.3f}")
    
    # Prédire sur test
    print("🧪 Prédiction sur données test...")
    labels_test = kmeans_train.predict(X_test)
    
    sil_test = silhouette_score(X_test, labels_test)
    db_test = davies_bouldin_score(X_test, labels_test)
    
    print(f"   Test  - Silhouette: {sil_test:.4f}, DB: {db_test:.3f}")
    
    # Différence train/test
    sil_diff = abs(sil_train - sil_test)
    db_diff = abs(db_train - db_test)
    
    print(f"\n💡 Différence Train/Test:")
    print(f"   Silhouette: {sil_diff:.4f} ({'✅ Stable' if sil_diff < 0.05 else '⚠️ Variance'})")
    print(f"   Davies-Bouldin: {db_diff:.3f} ({'✅ Stable' if db_diff < 0.1 else '⚠️ Variance'})")
    print()
    
    return {
        'sil_train': sil_train,
        'sil_test': sil_test,
        'db_train': db_train,
        'db_test': db_test,
        'sil_diff': sil_diff,
        'db_diff': db_diff,
        'stable': sil_diff < 0.05 and db_diff < 0.1
    }

# ============================================================================
# 2. K-FOLD CROSS-VALIDATION
# ============================================================================

def kfold_cross_validation(features, feature_label):
    """Validation croisée k-fold"""
    print(f"🔄 2. {N_SPLITS}-FOLD CROSS-VALIDATION ({feature_label})")
    print("-" * 55)
    
    kfold = KFold(n_splits=N_SPLITS, shuffle=True, random_state=42)
    
    fold_results = []
    
    for fold, (train_idx, test_idx) in enumerate(kfold.split(features), 1):
        X_train, X_test = features[train_idx], features[test_idx]
        
        # Entraîner
        kmeans = KMeans(n_clusters=K, init='k-means++', n_init=50, random_state=42)
        labels_train = kmeans.fit_predict(X_train)
        labels_test = kmeans.predict(X_test)
        
        # Métriques
        sil_train = silhouette_score(X_train, labels_train)
        sil_test = silhouette_score(X_test, labels_test)
        db_train = davies_bouldin_score(X_train, labels_train)
        db_test = davies_bouldin_score(X_test, labels_test)
        
        fold_results.append({
            'fold': fold,
            'sil_train': sil_train,
            'sil_test': sil_test,
            'db_train': db_train,
            'db_test': db_test
        })
        
        print(f"   Fold {fold}: Sil_train={sil_train:.4f}, Sil_test={sil_test:.4f}, "
              f"DB_train={db_train:.3f}, DB_test={db_test:.3f}")
    
    # Statistiques
    df_results = pd.DataFrame(fold_results)
    
    print(f"\n📊 STATISTIQUES SUR {N_SPLITS} FOLDS:")
    print(f"   Silhouette Train: {df_results['sil_train'].mean():.4f} ± {df_results['sil_train'].std():.4f}")
    print(f"   Silhouette Test:  {df_results['sil_test'].mean():.4f} ± {df_results['sil_test'].std():.4f}")
    print(f"   Davies-Bouldin Train: {df_results['db_train'].mean():.3f} ± {df_results['db_train'].std():.3f}")
    print(f"   Davies-Bouldin Test:  {df_results['db_test'].mean():.3f} ± {df_results['db_test'].std():.3f}")
    
    # Stabilité
    sil_stability = df_results['sil_test'].std()
    stable = sil_stability < 0.03
    
    print(f"\n💡 Stabilité: {'✅ Excellent' if stable else '⚠️ Modéré'} (std={sil_stability:.4f})")
    print()
    
    return {
        'mean_sil_train': df_results['sil_train'].mean(),
        'mean_sil_test': df_results['sil_test'].mean(),
        'std_sil_test': df_results['sil_test'].std(),
        'mean_db_train': df_results['db_train'].mean(),
        'mean_db_test': df_results['db_test'].mean(),
        'stable': stable,
        'fold_results': fold_results
    }

# ============================================================================
# 3. STABILITÉ DES CLUSTERS
# ============================================================================

def cluster_stability_test(features, feature_label):
    """Test de stabilité avec différents random states"""
    print(f"🔬 3. TEST DE STABILITÉ DES CLUSTERS ({feature_label})")
    print("-" * 55)
    
    n_runs = 10
    all_labels = []
    all_silhouettes = []
    
    for run in range(n_runs):
        kmeans = KMeans(n_clusters=K, init='k-means++', n_init=50, random_state=run)
        labels = kmeans.fit_predict(features)
        silhouette = silhouette_score(features, labels)
        
        all_labels.append(labels)
        all_silhouettes.append(silhouette)
    
    # ARI entre runs
    ari_scores = []
    for i in range(n_runs):
        for j in range(i+1, n_runs):
            ari = adjusted_rand_score(all_labels[i], all_labels[j])
            ari_scores.append(ari)
    
    mean_ari = np.mean(ari_scores)
    mean_sil = np.mean(all_silhouettes)
    std_sil = np.std(all_silhouettes)
    
    print(f"📊 {n_runs} runs avec différents random_state:")
    print(f"   Silhouette moyen: {mean_sil:.4f} ± {std_sil:.4f}")
    print(f"   ARI moyen entre runs: {mean_ari:.4f}")
    print()
    
    if mean_ari > 0.95:
        stability = "⭐ Très stable"
    elif mean_ari > 0.85:
        stability = "✅ Stable"
    else:
        stability = "⚠️ Variance modérée"
    
    print(f"💡 Stabilité: {stability}")
    print()
    
    return {
        'mean_silhouette': mean_sil,
        'std_silhouette': std_sil,
        'mean_ari': mean_ari,
        'stability': stability,
        'stable': mean_ari > 0.85
    }

# ============================================================================
# 4. COMPARAISON 26 FEATURES VS 5 FEATURES
# ============================================================================

def compare_all_vs_top5(results_all, results_top5):
    """Compare les résultats entre toutes features et top 5"""
    print("⚖️ 4. COMPARAISON 26 FEATURES VS 5 FEATURES")
    print("-" * 50)
    
    print("📊 TRAIN/TEST SPLIT:")
    print(f"   26 features - Sil Test: {results_all['traintest']['sil_test']:.4f}, Stable: {'✅' if results_all['traintest']['stable'] else '⚠️'}")
    print(f"    5 features - Sil Test: {results_top5['traintest']['sil_test']:.4f}, Stable: {'✅' if results_top5['traintest']['stable'] else '⚠️'}")
    improvement_tt = (results_top5['traintest']['sil_test'] - results_all['traintest']['sil_test']) / results_all['traintest']['sil_test'] * 100
    print(f"   Amélioration: {improvement_tt:+.2f}%")
    print()
    
    print("📊 K-FOLD CROSS-VALIDATION:")
    print(f"   26 features - Sil Test: {results_all['kfold']['mean_sil_test']:.4f}, Stable: {'✅' if results_all['kfold']['stable'] else '⚠️'}")
    print(f"    5 features - Sil Test: {results_top5['kfold']['mean_sil_test']:.4f}, Stable: {'✅' if results_top5['kfold']['stable'] else '⚠️'}")
    improvement_kf = (results_top5['kfold']['mean_sil_test'] - results_all['kfold']['mean_sil_test']) / results_all['kfold']['mean_sil_test'] * 100
    print(f"   Amélioration: {improvement_kf:+.2f}%")
    print()
    
    print("📊 STABILITÉ:")
    print(f"   26 features - ARI: {results_all['stability']['mean_ari']:.4f}, {results_all['stability']['stability']}")
    print(f"    5 features - ARI: {results_top5['stability']['mean_ari']:.4f}, {results_top5['stability']['stability']}")
    print()
    
    # Recommandation
    print("🎯 RECOMMANDATION FINALE:")
    if improvement_tt > 20 and improvement_kf > 20:
        recommendation = "✅ UTILISER LES 5 FEATURES - Amélioration majeure et validée"
    elif improvement_tt > 10:
        recommendation = "✅ UTILISER LES 5 FEATURES - Amélioration significative"
    else:
        recommendation = "⚠️ Garder les 26 features - Amélioration faible"
    
    print(f"   {recommendation}")
    print()
    
    return {
        'improvement_traintest': improvement_tt,
        'improvement_kfold': improvement_kf,
        'recommendation': recommendation,
        'use_top5': improvement_tt > 10
    }

# ============================================================================
# SAUVEGARDE
# ============================================================================

def save_cv_results(results_all, results_top5, comparison):
    """Sauvegarde les résultats de cross-validation"""
    print("💾 SAUVEGARDE DES RÉSULTATS")
    print("-" * 30)
    
    # Convertir bool en int pour JSON
    def convert_for_json(obj):
        if isinstance(obj, dict):
            return {k: convert_for_json(v) for k, v in obj.items()}
        elif isinstance(obj, list):
            return [convert_for_json(item) for item in obj]
        elif isinstance(obj, (np.bool_, bool)):
            return int(obj)
        elif isinstance(obj, (np.integer, np.floating)):
            return float(obj)
        return obj
    
    cv_report = convert_for_json({
        'validation_date': datetime.now().isoformat(),
        'method': f'{N_SPLITS}-fold cross-validation + train/test split + stability test',
        'results_26_features': results_all,
        'results_5_features': results_top5,
        'comparison': comparison,
        'final_recommendation': comparison['recommendation']
    })
    
    report_path = 'data/cross_validation_report.json'
    with open(report_path, 'w', encoding='utf-8') as f:
        json.dump(cv_report, f, indent=2, ensure_ascii=False)
    
    print(f"✅ Rapport sauvegardé : {report_path}")
    print()

# ============================================================================
# EXÉCUTION
# ============================================================================

def main():
    # Charger
    features_all, features_top5, feature_names, student_ids = load_data()
    
    # Valider avec 26 features
    print("=" * 80)
    print(" 📊 VALIDATION AVEC 26 FEATURES")
    print("=" * 80)
    print()
    
    results_all = {
        'traintest': train_test_validation(features_all, "26 features"),
        'kfold': kfold_cross_validation(features_all, "26 features"),
        'stability': cluster_stability_test(features_all, "26 features")
    }
    
    # Valider avec 5 features
    print("=" * 80)
    print(" 🎯 VALIDATION AVEC 5 FEATURES (OPTIMISÉ)")
    print("=" * 80)
    print()
    
    results_top5 = {
        'traintest': train_test_validation(features_top5, "5 features"),
        'kfold': kfold_cross_validation(features_top5, "5 features"),
        'stability': cluster_stability_test(features_top5, "5 features")
    }
    
    # Comparer
    print("=" * 80)
    comparison = compare_all_vs_top5(results_all, results_top5)
    print("=" * 80)
    print()
    
    # Sauvegarder
    save_cv_results(results_all, results_top5, comparison)
    
    print("🎉 CROSS-VALIDATION TERMINÉE !")
    print("=" * 80)
    print()
    print("📋 RÉSUMÉ :")
    print(f"   ✅ Train/Test split validé")
    print(f"   ✅ {N_SPLITS}-fold cross-validation effectuée")
    print(f"   ✅ Stabilité testée (10 runs)")
    print(f"   ✅ {comparison['recommendation']}")
    print()
    print("📋 PROCHAINES ÉTAPES :")
    print("   • API de prédiction")
    print("   • Tests unitaires")
    print("   • Documentation")
    print()
    
    return results_all, results_top5, comparison

if __name__ == "__main__":
    results_all, results_top5, comparison = main()
