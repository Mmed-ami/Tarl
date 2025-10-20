#!/usr/bin/env python3
# -*- coding: utf-8 -*-
"""
FEATURE SELECTION - IDENTIFICATION DES MEILLEURES FEATURES
===========================================================

Identifie les features les plus importantes pour le clustering :
1. Variance des features par cluster
2. Analyse de l'importance relative
3. Test de performance avec sous-ensembles de features
4. Recommandations pour optimisation

Objectif : Identifier les 10-15 features les plus discriminantes sur 26
"""

import pandas as pd
import numpy as np
import matplotlib
matplotlib.use('Agg')
import matplotlib.pyplot as plt
import seaborn as sns
from sklearn.cluster import KMeans
from sklearn.metrics import silhouette_score, davies_bouldin_score
from sklearn.preprocessing import StandardScaler
import joblib
import json
from datetime import datetime
import warnings
warnings.filterwarnings('ignore')

print("=" * 80)
print(" 🎯 FEATURE SELECTION - IDENTIFICATION DES MEILLEURES FEATURES")
print("=" * 80)
print()

# ============================================================================
# CONFIGURATION
# ============================================================================

INPUT_FILE = 'data/features_prepared_5000.csv'
KMEANS_MODEL = 'models/kmeans_5000_k3_latest.pkl'
K = 3

# ============================================================================
# CHARGEMENT
# ============================================================================

def load_data_and_model():
    """Charge les données et le modèle"""
    print("📂 CHARGEMENT")
    print("-" * 15)
    
    df = pd.read_csv(INPUT_FILE)
    features = df.drop('student_id', axis=1).values
    feature_names = df.drop('student_id', axis=1).columns.tolist()
    
    kmeans = joblib.load(KMEANS_MODEL)
    labels = kmeans.labels_
    
    print(f"✅ {len(features)} élèves × {len(feature_names)} features")
    print(f"✅ Modèle K-Means chargé (k={K})")
    print()
    
    return features, feature_names, kmeans, labels

# ============================================================================
# 1. VARIANCE DES FEATURES PAR CLUSTER
# ============================================================================

def analyze_feature_variance(features, feature_names, labels):
    """Analyse la variance des features entre clusters"""
    print("📊 1. VARIANCE DES FEATURES PAR CLUSTER")
    print("-" * 45)
    
    feature_importance = []
    
    for i, feature_name in enumerate(feature_names):
        feature_values = features[:, i]
        
        # Variance totale
        total_var = np.var(feature_values)
        
        # Variance inter-cluster (between-cluster variance)
        cluster_means = []
        cluster_sizes = []
        for cluster_id in range(K):
            mask = labels == cluster_id
            cluster_means.append(np.mean(feature_values[mask]))
            cluster_sizes.append(np.sum(mask))
        
        global_mean = np.mean(feature_values)
        between_var = np.sum([
            size * (mean - global_mean)**2 
            for size, mean in zip(cluster_sizes, cluster_means)
        ]) / len(feature_values)
        
        # Variance intra-cluster (within-cluster variance)
        within_var = 0
        for cluster_id in range(K):
            mask = labels == cluster_id
            cluster_var = np.var(feature_values[mask])
            within_var += np.sum(mask) * cluster_var
        within_var /= len(feature_values)
        
        # Ratio variance inter/intra (plus élevé = plus discriminant)
        if within_var > 0:
            variance_ratio = between_var / within_var
        else:
            variance_ratio = 0
        
        feature_importance.append({
            'feature': feature_name,
            'total_variance': total_var,
            'between_variance': between_var,
            'within_variance': within_var,
            'variance_ratio': variance_ratio,
            'importance_score': variance_ratio  # Score d'importance
        })
    
    # Trier par importance
    df_importance = pd.DataFrame(feature_importance)
    df_importance = df_importance.sort_values('importance_score', ascending=False)
    
    print("🏆 TOP 15 FEATURES LES PLUS DISCRIMINANTES :")
    print()
    print(df_importance.head(15)[['feature', 'variance_ratio', 'between_variance', 'within_variance']].to_string(index=False))
    print()
    
    print("❌ 5 FEATURES LES MOINS DISCRIMINANTES :")
    print()
    print(df_importance.tail(5)[['feature', 'variance_ratio', 'between_variance', 'within_variance']].to_string(index=False))
    print()
    
    return df_importance

# ============================================================================
# 2. TEST DE PERFORMANCE AVEC SOUS-ENSEMBLES
# ============================================================================

def test_feature_subsets(features, feature_names, df_importance):
    """Teste la performance avec différents sous-ensembles de features"""
    print("🧪 2. TEST DE PERFORMANCE AVEC SOUS-ENSEMBLES")
    print("-" * 50)
    
    results = []
    
    # Test avec différents nombres de top features
    for n_features in [5, 10, 15, 20, 26]:
        print(f"   Test avec {n_features:2d} features...", end=" ")
        
        # Sélectionner les top features
        top_features = df_importance.head(n_features)['feature'].tolist()
        feature_indices = [feature_names.index(f) for f in top_features]
        features_subset = features[:, feature_indices]
        
        # Entraîner K-Means
        kmeans = KMeans(n_clusters=K, init='k-means++', n_init=50, random_state=42)
        labels = kmeans.fit_predict(features_subset)
        
        # Calculer métriques
        silhouette = silhouette_score(features_subset, labels)
        davies_bouldin = davies_bouldin_score(features_subset, labels)
        
        print(f"Silhouette={silhouette:.4f}, DB={davies_bouldin:.3f}")
        
        results.append({
            'n_features': n_features,
            'silhouette': silhouette,
            'davies_bouldin': davies_bouldin,
            'features': top_features
        })
    
    print()
    
    # Identifier le meilleur sous-ensemble
    df_results = pd.DataFrame(results)
    best_idx = df_results['silhouette'].idxmax()
    best_result = df_results.iloc[best_idx]
    
    print("🎯 MEILLEUR SOUS-ENSEMBLE :")
    print(f"   - Nombre de features : {best_result['n_features']}")
    print(f"   - Silhouette Score   : {best_result['silhouette']:.4f}")
    print(f"   - Davies-Bouldin     : {best_result['davies_bouldin']:.3f}")
    print()
    
    improvement = (best_result['silhouette'] - results[-1]['silhouette']) / results[-1]['silhouette'] * 100
    print(f"💡 AMÉLIORATION vs 26 features : {improvement:+.2f}%")
    print()
    
    return df_results, best_result

# ============================================================================
# 3. VISUALISATION
# ============================================================================

def create_visualizations(df_importance, df_results):
    """Crée des visualisations de l'importance des features"""
    print("📊 3. CRÉATION DES VISUALISATIONS")
    print("-" * 40)
    
    fig, axes = plt.subplots(2, 2, figsize=(16, 12))
    
    # 1. Top 15 features par importance
    ax1 = axes[0, 0]
    top15 = df_importance.head(15)
    ax1.barh(range(len(top15)), top15['variance_ratio'], color='skyblue')
    ax1.set_yticks(range(len(top15)))
    ax1.set_yticklabels(top15['feature'])
    ax1.set_xlabel('Variance Ratio (Inter/Intra)')
    ax1.set_title('Top 15 Features les Plus Discriminantes', fontweight='bold')
    ax1.invert_yaxis()
    ax1.grid(True, alpha=0.3, axis='x')
    
    # 2. Performance vs nombre de features
    ax2 = axes[0, 1]
    ax2.plot(df_results['n_features'], df_results['silhouette'], 'o-', 
            linewidth=2, markersize=8, color='green', label='Silhouette')
    ax2.set_xlabel('Nombre de Features')
    ax2.set_ylabel('Silhouette Score')
    ax2.set_title('Performance vs Nombre de Features', fontweight='bold')
    ax2.grid(True, alpha=0.3)
    ax2.legend()
    
    # Marquer le meilleur
    best_idx = df_results['silhouette'].idxmax()
    ax2.axvline(x=df_results.iloc[best_idx]['n_features'], 
               color='red', linestyle='--', label='Optimal')
    
    # 3. Davies-Bouldin vs nombre de features
    ax3 = axes[1, 0]
    ax3.plot(df_results['n_features'], df_results['davies_bouldin'], 'o-',
            linewidth=2, markersize=8, color='red', label='Davies-Bouldin')
    ax3.set_xlabel('Nombre de Features')
    ax3.set_ylabel('Davies-Bouldin Index')
    ax3.set_title('Davies-Bouldin vs Nombre de Features\n(Plus bas = meilleur)', 
                 fontweight='bold')
    ax3.grid(True, alpha=0.3)
    ax3.legend()
    
    # 4. Heatmap variance par feature
    ax4 = axes[1, 1]
    ax4.axis('off')
    
    summary_text = f"""
    RÉSUMÉ FEATURE SELECTION
    
    📊 Features analysées: {len(df_importance)}
    
    🏆 Top 5 Features:
    {chr(10).join([f"   {i+1}. {row['feature']}" for i, (_, row) in enumerate(df_importance.head(5).iterrows())])}
    
    🎯 Configuration optimale:
    • {df_results.iloc[best_idx]['n_features']} features
    • Silhouette: {df_results.iloc[best_idx]['silhouette']:.4f}
    • DB: {df_results.iloc[best_idx]['davies_bouldin']:.3f}
    
    💡 Recommandation:
    {"Utiliser les " + str(int(df_results.iloc[best_idx]['n_features'])) + " meilleures features" 
     if df_results.iloc[best_idx]['n_features'] < 26 
     else "Garder toutes les features"}
    """
    
    ax4.text(0.1, 0.9, summary_text, transform=ax4.transAxes, fontsize=11,
            verticalalignment='top', fontfamily='monospace',
            bbox=dict(boxstyle='round', facecolor='lightgreen', alpha=0.8))
    
    plt.suptitle('ANALYSE FEATURE SELECTION', fontsize=16, fontweight='bold')
    plt.tight_layout(rect=[0, 0, 1, 0.97])
    
    # Sauvegarder
    output_path = 'data/feature_selection_analysis.png'
    plt.savefig(output_path, dpi=300, bbox_inches='tight')
    print(f"✅ Visualisations sauvegardées : {output_path}")
    plt.close()
    
    print()

# ============================================================================
# 4. SAUVEGARDE
# ============================================================================

def save_feature_selection_results(df_importance, df_results, best_result):
    """Sauvegarde les résultats"""
    print("💾 4. SAUVEGARDE DES RÉSULTATS")
    print("-" * 35)
    
    # Sauvegarder importance des features
    importance_path = 'data/feature_importance_ranking.csv'
    df_importance.to_csv(importance_path, index=False)
    print(f"✅ Classement features : {importance_path}")
    
    # Sauvegarder résultats tests
    results_path = 'data/feature_selection_performance.csv'
    df_results.to_csv(results_path, index=False)
    print(f"✅ Résultats tests : {results_path}")
    
    # Sauvegarder recommandation
    recommendation = {
        'analysis_date': datetime.now().isoformat(),
        'n_features_analyzed': len(df_importance),
        'optimal_n_features': int(best_result['n_features']),
        'optimal_silhouette': float(best_result['silhouette']),
        'optimal_davies_bouldin': float(best_result['davies_bouldin']),
        'top_features': df_importance.head(int(best_result['n_features']))['feature'].tolist(),
        'recommendation': (
            f"Utiliser les {int(best_result['n_features'])} meilleures features"
            if best_result['n_features'] < 26
            else "Garder toutes les 26 features (optimal actuel)"
        )
    }
    
    recommendation_path = 'data/feature_selection_recommendation.json'
    with open(recommendation_path, 'w', encoding='utf-8') as f:
        json.dump(recommendation, f, indent=2, ensure_ascii=False)
    print(f"✅ Recommandation : {recommendation_path}")
    
    print()

# ============================================================================
# EXÉCUTION
# ============================================================================

def main():
    # Charger
    features, feature_names, kmeans, labels = load_data_and_model()
    
    # 1. Analyser variance
    df_importance = analyze_feature_variance(features, feature_names, labels)
    
    # 2. Tester sous-ensembles
    df_results, best_result = test_feature_subsets(features, feature_names, df_importance)
    
    # 3. Visualiser
    create_visualizations(df_importance, df_results)
    
    # 4. Sauvegarder
    save_feature_selection_results(df_importance, df_results, best_result)
    
    print("🎉 FEATURE SELECTION TERMINÉE !")
    print("=" * 80)
    print()
    print("📋 RÉSUMÉ :")
    print(f"   ✅ {len(df_importance)} features analysées")
    print(f"   ✅ Configuration optimale : {int(best_result['n_features'])} features")
    print(f"   ✅ Silhouette optimal : {best_result['silhouette']:.4f}")
    print(f"   ✅ Top 5 features identifiées")
    print()
    print("📋 PROCHAINES ÉTAPES :")
    print("   • Cross-validation")
    print("   • API de prédiction")
    print("   • Tests unitaires")
    print()
    
    return df_importance, best_result

if __name__ == "__main__":
    df_importance, best_result = main()
