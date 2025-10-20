#!/usr/bin/env python3
# -*- coding: utf-8 -*-
"""
OPTIMISATION DES HYPERPARAMÈTRES K-MEANS
=========================================

Optimise les hyperparamètres de K-Means pour améliorer les performances :
- n_init : nombre d'initialisations
- max_iter : nombre maximum d'itérations
- algorithm : algorithme utilisé
- tol : tolérance de convergence

Objectif : Améliorer le Silhouette Score de 0.444 à 0.50+
"""

import pandas as pd
import numpy as np
from sklearn.cluster import KMeans
from sklearn.metrics import silhouette_score, davies_bouldin_score, calinski_harabasz_score
from itertools import product
import joblib
import json
from datetime import datetime
import warnings
warnings.filterwarnings('ignore')

print("=" * 80)
print(" ⚙️ OPTIMISATION DES HYPERPARAMÈTRES K-MEANS")
print("=" * 80)
print()

# ============================================================================
# CONFIGURATION
# ============================================================================

INPUT_FILE = 'data/features_prepared_5000.csv'
K = 3  # Fixé pour TARL

# Grille d'hyperparamètres à tester
PARAM_GRID = {
    'n_init': [10, 50, 100, 200],
    'max_iter': [300, 500, 1000],
    'tol': [1e-4, 1e-5, 1e-6],
    'algorithm': ['lloyd', 'elkan']
}

# ============================================================================
# CHARGEMENT DES DONNÉES
# ============================================================================

def load_data():
    """Charge les features normalisées"""
    print("📂 CHARGEMENT DES DONNÉES")
    print("-" * 30)
    
    df = pd.read_csv(INPUT_FILE)
    features = df.drop('student_id', axis=1).values
    feature_names = df.drop('student_id', axis=1).columns.tolist()
    
    print(f"✅ Données chargées : {len(features)} élèves × {len(feature_names)} features")
    print()
    
    return features, feature_names

# ============================================================================
# GRID SEARCH MANUEL
# ============================================================================

def optimize_kmeans(features):
    """Optimise les hyperparamètres K-Means via grid search"""
    print("🔍 GRID SEARCH - OPTIMISATION DES HYPERPARAMÈTRES")
    print("-" * 55)
    
    # Calculer nombre total de combinaisons
    n_combinations = np.prod([len(v) for v in PARAM_GRID.values()])
    print(f"📊 Nombre de combinaisons à tester : {n_combinations}")
    print()
    
    print("⚙️ Démarrage de l'optimisation...")
    print()
    
    best_score = -1
    best_params = None
    best_model = None
    best_labels = None
    
    results = []
    
    # Tester toutes les combinaisons
    for i, (n_init, max_iter, tol, algorithm) in enumerate(
        product(PARAM_GRID['n_init'], 
                PARAM_GRID['max_iter'], 
                PARAM_GRID['tol'], 
                PARAM_GRID['algorithm']), 1
    ):
        print(f"[{i:3d}/{n_combinations}] Test: n_init={n_init:3d}, max_iter={max_iter:4d}, tol={tol:.0e}, algo={algorithm:6s}", end=" ")
        
        try:
            # Entraîner K-Means
            kmeans = KMeans(
                n_clusters=K,
                init='k-means++',
                n_init=n_init,
                max_iter=max_iter,
                tol=tol,
                random_state=42,
                algorithm=algorithm
            )
            
            labels = kmeans.fit_predict(features)
            
            # Calculer métriques
            silhouette = silhouette_score(features, labels)
            davies_bouldin = davies_bouldin_score(features, labels)
            calinski_harabasz = calinski_harabasz_score(features, labels)
            inertia = kmeans.inertia_
            n_iter = kmeans.n_iter_
            
            print(f"→ Sil={silhouette:.4f}, DB={davies_bouldin:.3f}, CH={calinski_harabasz:.1f}, iter={n_iter}")
            
            # Sauvegarder résultat
            results.append({
                'n_init': n_init,
                'max_iter': max_iter,
                'tol': tol,
                'algorithm': algorithm,
                'silhouette': silhouette,
                'davies_bouldin': davies_bouldin,
                'calinski_harabasz': calinski_harabasz,
                'inertia': inertia,
                'n_iterations': n_iter
            })
            
            # Mettre à jour le meilleur
            if silhouette > best_score:
                best_score = silhouette
                best_params = {
                    'n_init': n_init,
                    'max_iter': max_iter,
                    'tol': tol,
                    'algorithm': algorithm
                }
                best_model = kmeans
                best_labels = labels
                print(f"        🎯 NOUVEAU MEILLEUR ! Silhouette = {best_score:.4f}")
        
        except Exception as e:
            print(f"→ ❌ Erreur: {e}")
            continue
    
    print()
    print("=" * 80)
    print(" 🎯 RÉSULTATS DE L'OPTIMISATION")
    print("=" * 80)
    print()
    
    return best_model, best_labels, best_params, best_score, results

# ============================================================================
# ANALYSE DES RÉSULTATS
# ============================================================================

def analyze_optimization_results(results, best_params, best_score):
    """Analyse les résultats de l'optimisation"""
    print("📊 ANALYSE DES RÉSULTATS")
    print("-" * 30)
    
    df_results = pd.DataFrame(results)
    
    # Top 10 configurations
    print("🏆 TOP 10 CONFIGURATIONS :")
    print()
    top10 = df_results.nlargest(10, 'silhouette')[
        ['n_init', 'max_iter', 'tol', 'algorithm', 'silhouette', 'davies_bouldin']
    ]
    print(top10.to_string(index=False))
    print()
    
    # Statistiques par paramètre
    print("📈 IMPACT DES PARAMÈTRES :")
    print()
    
    for param in ['n_init', 'max_iter', 'tol', 'algorithm']:
        print(f"   {param.upper()} :")
        grouped = df_results.groupby(param)['silhouette'].agg(['mean', 'std', 'max'])
        for idx, row in grouped.iterrows():
            marker = "⭐" if idx == best_params[param] else "  "
            print(f"      {marker} {idx:>10} : mean={row['mean']:.4f}, std={row['std']:.4f}, max={row['max']:.4f}")
        print()
    
    # Amélioration par rapport au modèle initial
    initial_silhouette = 0.444  # Score initial
    improvement = (best_score - initial_silhouette) / initial_silhouette * 100
    
    print(f"💡 AMÉLIORATION GLOBALE :")
    print(f"   - Score initial    : {initial_silhouette:.4f}")
    print(f"   - Score optimisé   : {best_score:.4f}")
    print(f"   - Amélioration     : {improvement:+.2f}%")
    print()
    
    return df_results

# ============================================================================
# COMPARAISON AVEC MODÈLE INITIAL
# ============================================================================

def compare_with_initial(features, best_model, best_labels, best_params, best_score):
    """Compare le modèle optimisé avec le modèle initial"""
    print("⚖️ COMPARAISON AVEC MODÈLE INITIAL")
    print("-" * 40)
    
    # Charger le modèle initial
    try:
        initial_model = joblib.load('models/kmeans_5000_k3_latest.pkl')
        initial_labels = initial_model.labels_
        
        # Métriques initiales
        initial_silhouette = silhouette_score(features, initial_labels)
        initial_db = davies_bouldin_score(features, initial_labels)
        initial_ch = calinski_harabasz_score(features, initial_labels)
        
        # Métriques optimisées
        optimized_silhouette = best_score
        optimized_db = davies_bouldin_score(features, best_labels)
        optimized_ch = calinski_harabasz_score(features, best_labels)
        
        print("📊 COMPARAISON DES MÉTRIQUES :")
        print()
        print(f"   Métrique             | Initial  | Optimisé | Δ")
        print(f"   " + "-" * 55)
        print(f"   Silhouette Score     | {initial_silhouette:.4f}   | {optimized_silhouette:.4f}   | {optimized_silhouette-initial_silhouette:+.4f}")
        print(f"   Davies-Bouldin       | {initial_db:.3f}    | {optimized_db:.3f}    | {optimized_db-initial_db:+.3f}")
        print(f"   Calinski-Harabasz    | {initial_ch:7.1f} | {optimized_ch:7.1f} | {optimized_ch-initial_ch:+7.1f}")
        print()
        
        # Accord entre les deux modèles
        from sklearn.metrics import adjusted_rand_score
        ari = adjusted_rand_score(initial_labels, best_labels)
        print(f"🔍 ACCORD ENTRE MODÈLES (ARI) : {ari:.3f}")
        if ari > 0.9:
            print("   → Très forte cohérence - clusters quasi identiques")
        elif ari > 0.7:
            print("   → Forte cohérence - clusters similaires")
        else:
            print("   → Cohérence modérée - quelques différences")
        print()
        
    except FileNotFoundError:
        print("⚠️ Modèle initial non trouvé pour comparaison")
        print()

# ============================================================================
# SAUVEGARDE DU MODÈLE OPTIMISÉ
# ============================================================================

def save_optimized_model(best_model, best_labels, best_params, best_score, df_results):
    """Sauvegarde le modèle optimisé"""
    print("💾 SAUVEGARDE DU MODÈLE OPTIMISÉ")
    print("-" * 35)
    
    import os
    os.makedirs('models', exist_ok=True)
    
    timestamp = datetime.now().strftime('%Y%m%d_%H%M%S')
    
    # Sauvegarder le modèle
    model_path = f'models/kmeans_optimized_5000_k3_{timestamp}.pkl'
    joblib.dump(best_model, model_path)
    print(f"✅ Modèle optimisé sauvegardé : {model_path}")
    
    # Sauvegarder comme "latest_optimized"
    latest_path = 'models/kmeans_optimized_5000_k3_latest.pkl'
    joblib.dump(best_model, latest_path)
    print(f"✅ Modèle 'latest_optimized' : {latest_path}")
    
    # Sauvegarder les métadonnées
    metadata = {
        'optimization_info': {
            'timestamp': datetime.now().isoformat(),
            'method': 'Grid Search',
            'n_combinations_tested': len(df_results)
        },
        'best_params': best_params,
        'best_metrics': {
            'silhouette_score': float(best_score),
            'n_iterations': int(best_model.n_iter_)
        },
        'optimization_results': df_results.to_dict('records')
    }
    
    metadata_path = f'models/kmeans_optimized_5000_k3_{timestamp}_metadata.json'
    with open(metadata_path, 'w', encoding='utf-8') as f:
        json.dump(metadata, f, indent=2, ensure_ascii=False)
    print(f"✅ Métadonnées sauvegardées : {metadata_path}")
    
    # Sauvegarder les résultats d'optimisation
    results_path = 'data/hyperparameter_optimization_results.csv'
    df_results.to_csv(results_path, index=False)
    print(f"✅ Résultats d'optimisation : {results_path}")
    
    print()

# ============================================================================
# EXÉCUTION PRINCIPALE
# ============================================================================

def main():
    # Charger les données
    features, feature_names = load_data()
    
    # Optimiser K-Means
    best_model, best_labels, best_params, best_score, results = optimize_kmeans(features)
    
    # Analyser les résultats
    df_results = analyze_optimization_results(results, best_params, best_score)
    
    # Comparer avec modèle initial
    compare_with_initial(features, best_model, best_labels, best_params, best_score)
    
    # Sauvegarder
    save_optimized_model(best_model, best_labels, best_params, best_score, df_results)
    
    print("🎉 OPTIMISATION TERMINÉE !")
    print("=" * 80)
    print()
    print("📋 RÉSUMÉ :")
    print(f"   ✅ Meilleurs hyperparamètres trouvés")
    print(f"   ✅ Silhouette Score : {best_score:.4f}")
    print(f"   ✅ Paramètres optimaux :")
    for param, value in best_params.items():
        print(f"      - {param}: {value}")
    print()
    print("📋 PROCHAINES ÉTAPES :")
    print("   • Feature selection")
    print("   • Cross-validation")
    print("   • API de prédiction")
    print()
    
    return best_model, best_params, best_score

if __name__ == "__main__":
    best_model, best_params, best_score = main()
