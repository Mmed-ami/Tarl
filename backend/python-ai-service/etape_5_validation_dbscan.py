#!/usr/bin/env python3
# -*- coding: utf-8 -*-
"""
ÉTAPE 5 : VALIDATION CROISÉE AVEC DBSCAN
=========================================

Cette étape compare les résultats de K-Means avec DBSCAN :
- Entraînement DBSCAN avec paramètres optimaux
- Comparaison des métriques de qualité
- Calcul de l'Adjusted Rand Index (ARI)
- Analyse de la cohérence des deux approches
"""

import pandas as pd
import numpy as np
import joblib
import json
from datetime import datetime
from sklearn.cluster import DBSCAN, KMeans
from sklearn.metrics import adjusted_rand_score, normalized_mutual_info_score, silhouette_score
from sklearn.neighbors import NearestNeighbors
import matplotlib.pyplot as plt
import warnings
warnings.filterwarnings('ignore')

print("=" * 80)
print(" 🔍 ÉTAPE 5 : VALIDATION CROISÉE AVEC DBSCAN")
print("=" * 80)
print()

# ============================================================================
# CONFIGURATION
# ============================================================================

INPUT_FILE = 'data/features_prepared.csv'
MODEL_FILE = 'models/trained_models/kmeans_ce6_maths_latest.pkl'
METADATA_FILE = 'models/trained_models/kmeans_ce6_maths_latest_metadata.json'

# ============================================================================
# FONCTIONS DE VALIDATION
# ============================================================================

def load_data_and_model():
    """Charge les données et le modèle K-Means entraîné"""
    print("📂 CHARGEMENT DES DONNÉES ET MODÈLE")
    print("-" * 40)
    
    # Charger les données
    df = pd.read_csv(INPUT_FILE)
    features = df.drop('student_id', axis=1).values
    feature_names = df.drop('student_id', axis=1).columns.tolist()
    
    print(f"✅ Données chargées : {features.shape[0]} élèves × {features.shape[1]} features")
    
    # Charger le modèle K-Means
    try:
        kmeans_model = joblib.load(MODEL_FILE)
        print(f"✅ Modèle K-Means chargé : {MODEL_FILE}")
        
        # Charger les métadonnées
        with open(METADATA_FILE, 'r', encoding='utf-8') as f:
            metadata = json.load(f)
        print(f"✅ Métadonnées chargées : {METADATA_FILE}")
        
    except FileNotFoundError:
        print(f"❌ Erreur : Modèle K-Means non trouvé")
        print("💡 Exécutez d'abord etape_3_entrainement_kmeans.py")
        return None, None, None, None
    
    print()
    return features, feature_names, kmeans_model, metadata

def find_optimal_eps(features, min_samples=5):
    """Trouve le paramètre eps optimal pour DBSCAN"""
    print("🔍 RECHERCHE DU PARAMÈTRE EPS OPTIMAL")
    print("-" * 40)
    
    # Utiliser k-distance graph pour trouver eps
    nbrs = NearestNeighbors(n_neighbors=min_samples)
    nbrs.fit(features)
    distances, indices = nbrs.kneighbors(features)
    
    # Trier les distances et prendre la k-ème plus proche
    k_distances = np.sort(distances[:, min_samples-1])
    
    # Trouver le "coude" dans la courbe
    # On cherche le point où la pente change significativement
    if len(k_distances) > 10:
        # Calculer la dérivée seconde
        diffs = np.diff(k_distances)
        second_diffs = np.diff(diffs)
        
        # Trouver le point de coude
        elbow_idx = np.argmax(second_diffs) + 2
        optimal_eps = k_distances[elbow_idx]
    else:
        # Fallback : utiliser le 90ème percentile
        optimal_eps = np.percentile(k_distances, 90)
    
    print(f"✅ Eps optimal calculé : {optimal_eps:.3f}")
    print(f"   (basé sur k-distance graph avec min_samples={min_samples})")
    print()
    
    return optimal_eps

def train_dbscan_model(features, eps, min_samples=5):
    """Entraîne le modèle DBSCAN"""
    print("🎓 ENTRAÎNEMENT DU MODÈLE DBSCAN")
    print("-" * 35)
    
    print(f"📊 Paramètres DBSCAN :")
    print(f"   - Eps : {eps:.3f}")
    print(f"   - Min samples : {min_samples}")
    print(f"   - Algorithme : auto")
    print()
    
    # Créer et entraîner DBSCAN
    dbscan = DBSCAN(eps=eps, min_samples=min_samples, algorithm='auto')
    labels = dbscan.fit_predict(features)
    
    # Analyser les résultats
    n_clusters = len(set(labels)) - (1 if -1 in labels else 0)
    n_noise = list(labels).count(-1)
    
    print(f"✅ Modèle DBSCAN entraîné")
    print(f"✅ Nombre de clusters : {n_clusters}")
    print(f"✅ Points de bruit : {n_noise} ({n_noise/len(features)*100:.1f}%)")
    print()
    
    return dbscan, labels, n_clusters, n_noise

def calculate_dbscan_metrics(features, labels, n_clusters):
    """Calcule les métriques de qualité pour DBSCAN"""
    print("📊 CALCUL DES MÉTRIQUES DBSCAN")
    print("-" * 35)
    
    if n_clusters < 2:
        print("⚠️ Pas assez de clusters pour calculer les métriques")
        return None
    
    # Filtrer les points de bruit pour le calcul des métriques
    non_noise_mask = labels != -1
    if np.sum(non_noise_mask) < 10:
        print("⚠️ Pas assez de points non-bruit pour calculer les métriques")
        return None
    
    features_clean = features[non_noise_mask]
    labels_clean = labels[non_noise_mask]
    
    # Calculer les métriques
    silhouette = silhouette_score(features_clean, labels_clean)
    
    print(f"✅ Silhouette Score : {silhouette:.3f}")
    
    # Interprétation
    if silhouette > 0.7:
        print("   → Excellent clustering (très cohérent)")
    elif silhouette > 0.5:
        print("   → Bon clustering (cohérent)")
    elif silhouette > 0.3:
        print("   → Clustering acceptable (structure faible)")
    else:
        print("   → Clustering faible (structure très faible)")
    
    print()
    
    return {
        'silhouette_score': silhouette,
        'n_clusters': n_clusters,
        'n_noise_points': np.sum(labels == -1)
    }

def compare_clustering_methods(features, kmeans_labels, dbscan_labels, kmeans_metrics, dbscan_metrics):
    """Compare K-Means et DBSCAN"""
    print("⚖️ COMPARAISON K-MEANS vs DBSCAN")
    print("-" * 40)
    
    # Calculer ARI et NMI
    ari = adjusted_rand_score(kmeans_labels, dbscan_labels)
    nmi = normalized_mutual_info_score(kmeans_labels, dbscan_labels)
    
    print(f"📊 MÉTRIQUES DE COMPARAISON :")
    print(f"   - Adjusted Rand Index (ARI) : {ari:.3f}")
    print(f"   - Normalized Mutual Info (NMI) : {nmi:.3f}")
    print()
    
    # Interprétation ARI
    print(f"🔍 INTERPRÉTATION ARI :")
    if ari > 0.7:
        print("   → Forte cohérence - Les deux méthodes donnent des résultats très similaires")
        interpretation = "Forte cohérence"
    elif ari > 0.5:
        print("   → Cohérence modérée - Les méthodes sont globalement d'accord")
        interpretation = "Cohérence modérée"
    elif ari > 0.3:
        print("   → Faible cohérence - Les méthodes divergent partiellement")
        interpretation = "Faible cohérence"
    else:
        print("   → Très faible cohérence - Les méthodes donnent des résultats très différents")
        interpretation = "Très faible cohérence"
    
    print()
    
    # Comparaison des métriques
    print(f"📈 COMPARAISON DES MÉTRIQUES :")
    print(f"   K-Means :")
    print(f"     - Silhouette : {kmeans_metrics['silhouette_score']:.3f}")
    print(f"     - Clusters : {len(set(kmeans_labels))}")
    print(f"   DBSCAN :")
    if dbscan_metrics:
        print(f"     - Silhouette : {dbscan_metrics['silhouette_score']:.3f}")
        print(f"     - Clusters : {dbscan_metrics['n_clusters']}")
        print(f"     - Points bruit : {dbscan_metrics['n_noise_points']}")
    else:
        print(f"     - Métriques non calculables")
    
    print()
    
    return {
        'ari': ari,
        'nmi': nmi,
        'interpretation': interpretation
    }

def analyze_cluster_differences(features, kmeans_labels, dbscan_labels, feature_names):
    """Analyse les différences entre les clusters"""
    print("🔍 ANALYSE DES DIFFÉRENCES")
    print("-" * 30)
    
    # Créer un DataFrame de comparaison
    df_comparison = pd.DataFrame({
        'student_id': range(1, len(features) + 1),
        'kmeans_cluster': kmeans_labels,
        'dbscan_cluster': dbscan_labels
    })
    
    # Ajouter les features principales
    if 'score_global' in feature_names:
        score_idx = feature_names.index('score_global')
        df_comparison['score_global'] = features[:, score_idx]
    
    if 'avg_time_per_question' in feature_names:
        time_idx = feature_names.index('avg_time_per_question')
        df_comparison['avg_time_per_question'] = features[:, time_idx]
    
    # Analyser les accords et désaccords
    agreement = df_comparison['kmeans_cluster'] == df_comparison['dbscan_cluster']
    n_agreement = np.sum(agreement)
    n_disagreement = len(df_comparison) - n_agreement
    
    print(f"📊 ACCORD ENTRE LES MÉTHODES :")
    print(f"   - Élèves avec même assignation : {n_agreement} ({n_agreement/len(df_comparison)*100:.1f}%)")
    print(f"   - Élèves avec assignation différente : {n_disagreement} ({n_disagreement/len(df_comparison)*100:.1f}%)")
    print()
    
    # Analyser les cas de désaccord
    if n_disagreement > 0:
        disagreement_cases = df_comparison[~agreement]
        print(f"🔍 CAS DE DÉSACCORD (échantillon) :")
        print(disagreement_cases.head(10).to_string(index=False))
        print()
    
    return df_comparison

def generate_recommendations(comparison_results, kmeans_metrics, dbscan_metrics):
    """Génère des recommandations basées sur la comparaison"""
    print("💡 RECOMMANDATIONS")
    print("-" * 20)
    
    ari = comparison_results['ari']
    interpretation = comparison_results['interpretation']
    
    print(f"🎯 RECOMMANDATION PRINCIPALE :")
    
    if ari > 0.7:
        print("   ✅ Les deux méthodes sont très cohérentes")
        print("   ✅ Utiliser K-Means (plus simple et interprétable)")
        print("   ✅ DBSCAN confirme la validité de K-Means")
        recommendation = "Utiliser K-Means (cohérence forte avec DBSCAN)"
        
    elif ari > 0.5:
        print("   ⚠️ Cohérence modérée entre les méthodes")
        print("   ✅ K-Means reste recommandé pour TARL")
        print("   💡 DBSCAN peut révéler des cas particuliers")
        recommendation = "Utiliser K-Means avec validation DBSCAN pour cas particuliers"
        
    elif ari > 0.3:
        print("   ⚠️ Faible cohérence - méthodes divergentes")
        print("   🔍 Analyser les différences en détail")
        print("   💡 Considérer une approche hybride")
        recommendation = "Approche hybride recommandée - analyser les différences"
        
    else:
        print("   ❌ Très faible cohérence")
        print("   🔍 Revoir les paramètres ou la préparation des données")
        print("   💡 Considérer d'autres méthodes de clustering")
        recommendation = "Revoir l'approche - cohérence insuffisante"
    
    print()
    print(f"📋 RECOMMANDATIONS SPÉCIFIQUES POUR TARL :")
    print(f"   1. Utiliser K-Means comme méthode principale")
    print(f"   2. DBSCAN comme validation croisée")
    print(f"   3. ARI = {ari:.3f} → {interpretation}")
    print(f"   4. Surveiller les élèves avec assignations divergentes")
    print()
    
    return recommendation

def save_comparison_results(comparison_results, kmeans_metrics, dbscan_metrics, df_comparison, recommendation):
    """Sauvegarde les résultats de la comparaison"""
    print("💾 SAUVEGARDE DES RÉSULTATS")
    print("-" * 30)
    
    # Créer le rapport de comparaison
    report = {
        'comparison_info': {
            'timestamp': datetime.now().isoformat(),
            'methods_compared': ['K-Means', 'DBSCAN'],
            'n_samples': len(df_comparison)
        },
        'metrics_comparison': {
            'kmeans': {k: float(v) if isinstance(v, (np.integer, np.floating)) else v for k, v in kmeans_metrics.items()},
            'dbscan': {k: float(v) if isinstance(v, (np.integer, np.floating)) else v for k, v in (dbscan_metrics or {}).items()},
            'ari': float(comparison_results['ari']),
            'nmi': float(comparison_results['nmi']),
            'interpretation': comparison_results['interpretation']
        },
        'recommendation': recommendation
    }
    
    # Sauvegarder le rapport
    report_path = 'data/clustering_comparison_report.json'
    with open(report_path, 'w', encoding='utf-8') as f:
        json.dump(report, f, indent=2, ensure_ascii=False)
    
    print(f"✅ Rapport sauvegardé : {report_path}")
    
    # Sauvegarder la comparaison détaillée
    comparison_path = 'data/clustering_comparison_detailed.csv'
    df_comparison.to_csv(comparison_path, index=False)
    
    print(f"✅ Comparaison détaillée : {comparison_path}")
    print()

# ============================================================================
# EXÉCUTION PRINCIPALE
# ============================================================================

def main():
    # 1. Charger les données et le modèle K-Means
    features, feature_names, kmeans_model, metadata = load_data_and_model()
    if features is None:
        return
    
    # 2. Obtenir les labels K-Means
    kmeans_labels = kmeans_model.labels_
    kmeans_metrics = metadata['metrics']
    
    print(f"📊 MODÈLE K-MEANS :")
    print(f"   - Clusters : {len(set(kmeans_labels))}")
    print(f"   - Silhouette : {kmeans_metrics['silhouette_score']:.3f}")
    print()
    
    # 3. Trouver les paramètres optimaux pour DBSCAN
    optimal_eps = find_optimal_eps(features, min_samples=5)
    
    # 4. Entraîner DBSCAN
    dbscan_model, dbscan_labels, n_clusters, n_noise = train_dbscan_model(features, optimal_eps)
    
    # 5. Calculer les métriques DBSCAN
    dbscan_metrics = calculate_dbscan_metrics(features, dbscan_labels, n_clusters)
    
    # 6. Comparer les deux méthodes
    comparison_results = compare_clustering_methods(features, kmeans_labels, dbscan_labels, kmeans_metrics, dbscan_metrics)
    
    # 7. Analyser les différences
    df_comparison = analyze_cluster_differences(features, kmeans_labels, dbscan_labels, feature_names)
    
    # 8. Générer des recommandations
    recommendation = generate_recommendations(comparison_results, kmeans_metrics, dbscan_metrics)
    
    # 9. Sauvegarder les résultats
    save_comparison_results(comparison_results, kmeans_metrics, dbscan_metrics, df_comparison, recommendation)
    
    print("🎯 ÉTAPE 5 TERMINÉE !")
    print("=" * 80)
    print()
    print("📋 RÉSUMÉ :")
    print(f"   ✅ Validation croisée K-Means vs DBSCAN effectuée")
    print(f"   ✅ ARI : {comparison_results['ari']:.3f}")
    print(f"   ✅ NMI : {comparison_results['nmi']:.3f}")
    print(f"   ✅ Interprétation : {comparison_results['interpretation']}")
    print(f"   ✅ Recommandation : {recommendation}")
    print()
    print("📋 PROCHAINES ÉTAPES :")
    print("   6. Interprétation et intégration dans TARL")
    print("   7. Déploiement du modèle en production")
    print()
    
    return comparison_results, recommendation

if __name__ == "__main__":
    comparison_results, recommendation = main()
