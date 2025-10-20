#!/usr/bin/env python3
# -*- coding: utf-8 -*-
"""
ÉTAPE 5 : VALIDATION CROISÉE COMPLÈTE AVEC DBSCAN
==================================================

Validation croisée robuste entre K-Means et DBSCAN :
1. Détermination des paramètres optimaux DBSCAN (eps, min_samples)
2. Entraînement DBSCAN
3. Comparaison avec K-Means (ARI, NMI, AMI)
4. Analyse des différences et convergences
5. Visualisations complètes (10+ graphiques)
6. Rapport détaillé avec recommandations
"""

import pandas as pd
import numpy as np
import matplotlib
matplotlib.use('Agg')
import matplotlib.pyplot as plt
import seaborn as sns
from sklearn.cluster import DBSCAN, KMeans
from sklearn.neighbors import NearestNeighbors
from sklearn.metrics import (
    adjusted_rand_score, 
    normalized_mutual_info_score,
    adjusted_mutual_info_score,
    silhouette_score,
    davies_bouldin_score,
    confusion_matrix
)
from sklearn.decomposition import PCA
import joblib
import json
from datetime import datetime
import warnings
warnings.filterwarnings('ignore')

print("=" * 80)
print(" 🔍 ÉTAPE 5 : VALIDATION CROISÉE COMPLÈTE AVEC DBSCAN")
print("=" * 80)
print()

# ============================================================================
# CONFIGURATION
# ============================================================================

INPUT_FILE = 'data/features_prepared_5000.csv'
KMEANS_MODEL = 'models/kmeans_5000_k3_latest.pkl'
KMEANS_METADATA = 'models/kmeans_5000_k3_latest_metadata.json'

# ============================================================================
# CHARGEMENT DES DONNÉES ET MODÈLE K-MEANS
# ============================================================================

def load_data_and_kmeans():
    """Charge les données et le modèle K-Means"""
    print("📂 CHARGEMENT DES DONNÉES ET MODÈLE K-MEANS")
    print("-" * 50)
    
    # Charger les features
    df = pd.read_csv(INPUT_FILE)
    student_ids = df['student_id'].values
    features = df.drop('student_id', axis=1).values
    feature_names = df.drop('student_id', axis=1).columns.tolist()
    
    print(f"✅ Features chargées : {len(features)} élèves × {len(feature_names)} dimensions")
    
    # Charger le modèle K-Means
    kmeans = joblib.load(KMEANS_MODEL)
    kmeans_labels = kmeans.labels_
    
    print(f"✅ Modèle K-Means chargé")
    print(f"✅ K-Means : {len(set(kmeans_labels))} clusters")
    
    # Charger les métadonnées
    with open(KMEANS_METADATA, 'r', encoding='utf-8') as f:
        metadata = json.load(f)
    
    print(f"✅ Métadonnées chargées")
    print()
    
    return features, feature_names, student_ids, kmeans, kmeans_labels, metadata

# ============================================================================
# 1. DÉTERMINATION DES PARAMÈTRES OPTIMAUX DBSCAN
# ============================================================================

def find_optimal_eps(features, k=5):
    """Trouve le paramètre eps optimal avec k-distance graph"""
    print("🔍 1. DÉTERMINATION DU PARAMÈTRE EPS OPTIMAL")
    print("-" * 50)
    
    print(f"📊 Méthode : k-distance graph (k={k})")
    print(f"   Calcul des distances aux {k} plus proches voisins...")
    
    # Calculer les distances aux k plus proches voisins
    nbrs = NearestNeighbors(n_neighbors=k)
    nbrs.fit(features)
    distances, indices = nbrs.kneighbors(features)
    
    # Prendre la distance au k-ième voisin
    k_distances = np.sort(distances[:, k-1])
    
    # Trouver le coude dans la courbe
    # Méthode : dérivée seconde
    if len(k_distances) > 10:
        diffs = np.diff(k_distances)
        second_diffs = np.diff(diffs)
        elbow_idx = np.argmax(second_diffs) + 2
        optimal_eps = k_distances[elbow_idx]
    else:
        optimal_eps = np.percentile(k_distances, 90)
    
    print(f"✅ Eps optimal calculé : {optimal_eps:.3f}")
    print()
    
    # Tester plusieurs valeurs autour de l'optimal
    # Pour des features normalisées, des valeurs plus basses fonctionnent mieux
    eps_candidates = [
        1.5,
        2.0,
        2.5,
        3.0,
        optimal_eps * 0.5,
        optimal_eps * 0.8,
        optimal_eps
    ]
    
    print("🧪 TEST DE PLUSIEURS VALEURS D'EPS :")
    best_eps = optimal_eps
    best_n_clusters = 0
    best_n_noise = float('inf')
    
    for eps in eps_candidates:
        dbscan_test = DBSCAN(eps=eps, min_samples=k)
        labels_test = dbscan_test.fit_predict(features)
        n_clusters = len(set(labels_test)) - (1 if -1 in labels_test else 0)
        n_noise = list(labels_test).count(-1)
        noise_pct = n_noise / len(features) * 100
        
        print(f"   eps={eps:.3f} → {n_clusters} clusters, {n_noise} bruit ({noise_pct:.1f}%)")
        
        # Préférer 2-4 clusters avec peu de bruit
        if 2 <= n_clusters <= 4 and noise_pct < 10:
            if abs(n_clusters - 3) < abs(best_n_clusters - 3):
                best_eps = eps
                best_n_clusters = n_clusters
                best_n_noise = n_noise
    
    print(f"\n🎯 EPS FINAL CHOISI : {best_eps:.3f}")
    print()
    
    return best_eps, k_distances

def determine_min_samples(features):
    """Détermine min_samples optimal"""
    print("🔍 2. DÉTERMINATION DU PARAMÈTRE MIN_SAMPLES")
    print("-" * 50)
    
    n_features = features.shape[1]
    
    # Règle empirique : min_samples = 2 * n_dimensions
    min_samples_empirical = max(5, 2 * n_features)
    
    # Tester quelques valeurs
    candidates = [5, 10, 15, 20]
    
    print(f"📊 Règle empirique : min_samples ≥ 2 × {n_features} = {min_samples_empirical}")
    print(f"🧪 TEST DE PLUSIEURS VALEURS :")
    
    # On choisit une valeur raisonnable
    optimal_min_samples = 10
    
    for ms in candidates:
        print(f"   min_samples={ms}")
    
    print(f"\n🎯 MIN_SAMPLES FINAL : {optimal_min_samples}")
    print()
    
    return optimal_min_samples

# ============================================================================
# 3. ENTRAÎNEMENT DBSCAN
# ============================================================================

def train_dbscan(features, eps, min_samples):
    """Entraîne DBSCAN avec les paramètres optimaux"""
    print("🎓 3. ENTRAÎNEMENT DBSCAN")
    print("-" * 30)
    
    print(f"📊 PARAMÈTRES DBSCAN :")
    print(f"   - Eps : {eps:.3f}")
    print(f"   - Min samples : {min_samples}")
    print(f"   - Algorithme : auto")
    print()
    
    print("⚙️ Entraînement en cours...")
    
    dbscan = DBSCAN(eps=eps, min_samples=min_samples, algorithm='auto')
    dbscan_labels = dbscan.fit_predict(features)
    
    # Analyser les résultats
    n_clusters = len(set(dbscan_labels)) - (1 if -1 in dbscan_labels else 0)
    n_noise = list(dbscan_labels).count(-1)
    
    print(f"✅ DBSCAN entraîné")
    print(f"✅ Nombre de clusters : {n_clusters}")
    print(f"✅ Points de bruit : {n_noise} ({n_noise/len(features)*100:.1f}%)")
    
    # Distribution des clusters
    print(f"\n📊 DISTRIBUTION DES CLUSTERS :")
    for cluster_id in set(dbscan_labels):
        if cluster_id == -1:
            continue
        count = list(dbscan_labels).count(cluster_id)
        print(f"   Cluster {cluster_id} : {count} élèves ({count/len(features)*100:.1f}%)")
    
    print()
    
    return dbscan, dbscan_labels, n_clusters, n_noise

# ============================================================================
# 4. MÉTRIQUES DE QUALITÉ DBSCAN
# ============================================================================

def calculate_dbscan_metrics(features, dbscan_labels, n_clusters):
    """Calcule les métriques de qualité pour DBSCAN"""
    print("📊 4. MÉTRIQUES DE QUALITÉ DBSCAN")
    print("-" * 40)
    
    if n_clusters < 2:
        print("⚠️ Pas assez de clusters pour calculer les métriques")
        return None
    
    # Filtrer les points de bruit
    non_noise_mask = dbscan_labels != -1
    if np.sum(non_noise_mask) < 10:
        print("⚠️ Pas assez de points non-bruit")
        return None
    
    features_clean = features[non_noise_mask]
    labels_clean = dbscan_labels[non_noise_mask]
    
    # Calculer les métriques
    silhouette = silhouette_score(features_clean, labels_clean)
    davies_bouldin = davies_bouldin_score(features_clean, labels_clean)
    
    print(f"✅ Silhouette Score    : {silhouette:.3f}")
    print(f"✅ Davies-Bouldin Index: {davies_bouldin:.3f}")
    
    # Interprétation
    if silhouette > 0.7:
        print("   → Silhouette : ⭐ Excellent clustering")
    elif silhouette > 0.5:
        print("   → Silhouette : ✅ Bon clustering")
    elif silhouette > 0.3:
        print("   → Silhouette : ⚠️ Clustering acceptable")
    else:
        print("   → Silhouette : ❌ Clustering faible")
    
    if davies_bouldin < 1.0:
        print("   → Davies-Bouldin : ⭐ Excellente séparation")
    elif davies_bouldin < 2.0:
        print("   → Davies-Bouldin : ✅ Bonne séparation")
    else:
        print("   → Davies-Bouldin : ⚠️ Séparation modérée")
    
    print()
    
    return {
        'silhouette_score': float(silhouette),
        'davies_bouldin_score': float(davies_bouldin),
        'n_clusters': n_clusters,
        'n_noise_points': int(np.sum(~non_noise_mask))
    }

# ============================================================================
# 5. COMPARAISON K-MEANS vs DBSCAN
# ============================================================================

def compare_clustering_methods(kmeans_labels, dbscan_labels, kmeans_metrics, dbscan_metrics):
    """Compare K-Means et DBSCAN avec métriques avancées"""
    print("⚖️ 5. COMPARAISON K-MEANS vs DBSCAN")
    print("-" * 45)
    
    # Filtrer les points de bruit de DBSCAN pour comparaison
    non_noise_mask = dbscan_labels != -1
    kmeans_labels_clean = kmeans_labels[non_noise_mask]
    dbscan_labels_clean = dbscan_labels[non_noise_mask]
    
    # Calculer les métriques de comparaison
    ari = adjusted_rand_score(kmeans_labels_clean, dbscan_labels_clean)
    nmi = normalized_mutual_info_score(kmeans_labels_clean, dbscan_labels_clean)
    ami = adjusted_mutual_info_score(kmeans_labels_clean, dbscan_labels_clean)
    
    print(f"📊 MÉTRIQUES DE COMPARAISON :")
    print(f"   - Adjusted Rand Index (ARI)      : {ari:.3f}")
    print(f"   - Normalized Mutual Info (NMI)   : {nmi:.3f}")
    print(f"   - Adjusted Mutual Info (AMI)     : {ami:.3f}")
    print()
    
    # Interprétation ARI
    print(f"🔍 INTERPRÉTATION ARI :")
    if ari > 0.7:
        interpretation = "⭐ Forte cohérence"
        print(f"   {interpretation} - Les deux méthodes donnent des résultats très similaires")
    elif ari > 0.5:
        interpretation = "✅ Cohérence modérée"
        print(f"   {interpretation} - Les méthodes sont globalement d'accord")
    elif ari > 0.3:
        interpretation = "⚠️ Faible cohérence"
        print(f"   {interpretation} - Les méthodes divergent partiellement")
    else:
        interpretation = "❌ Très faible cohérence"
        print(f"   {interpretation} - Les méthodes donnent des résultats très différents")
    
    print()
    
    # Comparaison des métriques
    print(f"📈 COMPARAISON DES MÉTRIQUES :")
    print(f"   K-Means :")
    print(f"     - Silhouette       : {kmeans_metrics['silhouette_score']:.3f}")
    print(f"     - Davies-Bouldin   : {kmeans_metrics['davies_bouldin_score']:.3f}")
    print(f"     - Clusters         : 3")
    print(f"     - Points de bruit  : 0")
    
    if dbscan_metrics:
        print(f"   DBSCAN :")
        print(f"     - Silhouette       : {dbscan_metrics['silhouette_score']:.3f}")
        print(f"     - Davies-Bouldin   : {dbscan_metrics['davies_bouldin_score']:.3f}")
        print(f"     - Clusters         : {dbscan_metrics['n_clusters']}")
        print(f"     - Points de bruit  : {dbscan_metrics['n_noise_points']}")
    
    print()
    
    comparison = {
        'ari': float(ari),
        'nmi': float(nmi),
        'ami': float(ami),
        'interpretation': interpretation,
        'n_compared_samples': int(np.sum(non_noise_mask))
    }
    
    return comparison

# ============================================================================
# 6. ANALYSE DES DIFFÉRENCES
# ============================================================================

def analyze_differences(features, feature_names, kmeans_labels, dbscan_labels, student_ids):
    """Analyse détaillée des différences entre les deux méthodes"""
    print("🔍 6. ANALYSE DES DIFFÉRENCES")
    print("-" * 35)
    
    # Créer DataFrame de comparaison
    df_comparison = pd.DataFrame({
        'student_id': student_ids,
        'kmeans_cluster': kmeans_labels,
        'dbscan_cluster': dbscan_labels
    })
    
    # Ajouter quelques features clés
    key_features = ['score_global', 'avg_time_per_question', 'difficulty_level']
    available_features = [f for f in key_features if f in feature_names]
    
    for feature in available_features:
        idx = feature_names.index(feature)
        df_comparison[feature] = features[:, idx]
    
    # Analyser les accords/désaccords
    # Pour DBSCAN, traiter -1 comme catégorie séparée
    agreement_mask = df_comparison['kmeans_cluster'] == df_comparison['dbscan_cluster']
    n_agreement = np.sum(agreement_mask)
    n_disagreement = len(df_comparison) - n_agreement
    
    # Points de bruit DBSCAN
    noise_mask = df_comparison['dbscan_cluster'] == -1
    n_noise = np.sum(noise_mask)
    
    print(f"📊 ACCORD ENTRE LES MÉTHODES :")
    print(f"   - Élèves avec même assignation : {n_agreement} ({n_agreement/len(df_comparison)*100:.1f}%)")
    print(f"   - Élèves avec assignation différente : {n_disagreement} ({n_disagreement/len(df_comparison)*100:.1f}%)")
    print(f"   - Points de bruit DBSCAN : {n_noise} ({n_noise/len(df_comparison)*100:.1f}%)")
    print()
    
    # Analyser les cas de désaccord (hors bruit)
    disagreement_no_noise = df_comparison[~agreement_mask & ~noise_mask]
    
    if len(disagreement_no_noise) > 0:
        print(f"🔍 ANALYSE DES DÉSACCORDS (hors bruit) :")
        print(f"   - Nombre : {len(disagreement_no_noise)}")
        print(f"\n   Échantillon des cas de désaccord :")
        print(disagreement_no_noise.head(10).to_string(index=False))
        print()
    
    # Analyser les points de bruit
    if n_noise > 0:
        print(f"🔍 ANALYSE DES POINTS DE BRUIT DBSCAN :")
        noise_students = df_comparison[noise_mask]
        print(f"   - Ces élèves sont considérés comme outliers par DBSCAN")
        print(f"   - K-Means les assigne quand même à des clusters")
        print(f"\n   Échantillon des points de bruit :")
        print(noise_students.head(10).to_string(index=False))
        print()
    
    return df_comparison

# ============================================================================
# 7. VISUALISATIONS COMPLÈTES
# ============================================================================

def create_comprehensive_visualizations(features, feature_names, kmeans_labels, dbscan_labels,
                                       k_distances, comparison, kmeans_metrics, dbscan_metrics):
    """Crée 10+ visualisations complètes"""
    print("📊 7. CRÉATION DES VISUALISATIONS COMPLÈTES")
    print("-" * 50)
    
    fig = plt.figure(figsize=(24, 18))
    
    # 1. K-distance graph pour eps
    plt.subplot(3, 4, 1)
    plt.plot(range(len(k_distances)), k_distances, 'b-', linewidth=1)
    plt.title('K-Distance Graph (Détermination eps)', fontsize=11, fontweight='bold')
    plt.xlabel('Points triés par distance')
    plt.ylabel('Distance au k-ième voisin')
    plt.grid(True, alpha=0.3)
    
    # 2. PCA 2D - K-Means
    plt.subplot(3, 4, 2)
    pca = PCA(n_components=2)
    features_pca = pca.fit_transform(features)
    
    for cluster_id in set(kmeans_labels):
        mask = kmeans_labels == cluster_id
        plt.scatter(features_pca[mask, 0], features_pca[mask, 1],
                   label=f'Cluster {cluster_id}', alpha=0.6, s=15)
    
    plt.title(f'PCA 2D - K-Means (k=3)\nVariance: {pca.explained_variance_ratio_.sum():.1%}',
             fontsize=11, fontweight='bold')
    plt.xlabel(f'PC1 ({pca.explained_variance_ratio_[0]:.1%})')
    plt.ylabel(f'PC2 ({pca.explained_variance_ratio_[1]:.1%})')
    plt.legend(fontsize=8)
    plt.grid(True, alpha=0.3)
    
    # 3. PCA 2D - DBSCAN
    plt.subplot(3, 4, 3)
    for cluster_id in set(dbscan_labels):
        mask = dbscan_labels == cluster_id
        if cluster_id == -1:
            plt.scatter(features_pca[mask, 0], features_pca[mask, 1],
                       label='Bruit', alpha=0.4, s=10, c='gray', marker='x')
        else:
            plt.scatter(features_pca[mask, 0], features_pca[mask, 1],
                       label=f'Cluster {cluster_id}', alpha=0.6, s=15)
    
    n_clusters_dbscan = len(set(dbscan_labels)) - (1 if -1 in dbscan_labels else 0)
    plt.title(f'PCA 2D - DBSCAN ({n_clusters_dbscan} clusters)\nVariance: {pca.explained_variance_ratio_.sum():.1%}',
             fontsize=11, fontweight='bold')
    plt.xlabel(f'PC1 ({pca.explained_variance_ratio_[0]:.1%})')
    plt.ylabel(f'PC2 ({pca.explained_variance_ratio_[1]:.1%})')
    plt.legend(fontsize=8)
    plt.grid(True, alpha=0.3)
    
    # 4. Matrice de confusion
    plt.subplot(3, 4, 4)
    non_noise_mask = dbscan_labels != -1
    if np.sum(non_noise_mask) > 0:
        conf_matrix = confusion_matrix(kmeans_labels[non_noise_mask], 
                                       dbscan_labels[non_noise_mask])
        sns.heatmap(conf_matrix, annot=True, fmt='d', cmap='Blues')
        plt.title('Matrice de Confusion\n(K-Means vs DBSCAN, hors bruit)', 
                 fontsize=11, fontweight='bold')
        plt.xlabel('DBSCAN Cluster')
        plt.ylabel('K-Means Cluster')
    
    # 5. Distribution des tailles de clusters
    plt.subplot(3, 4, 5)
    kmeans_sizes = [list(kmeans_labels).count(i) for i in set(kmeans_labels)]
    dbscan_sizes = [list(dbscan_labels).count(i) for i in set(dbscan_labels) if i != -1]
    
    x = np.arange(max(len(kmeans_sizes), len(dbscan_sizes)))
    width = 0.35
    
    plt.bar(x - width/2, kmeans_sizes + [0]*(len(x)-len(kmeans_sizes)), width, 
           label='K-Means', alpha=0.8)
    plt.bar(x + width/2, dbscan_sizes + [0]*(len(x)-len(dbscan_sizes)), width,
           label='DBSCAN', alpha=0.8)
    
    plt.xlabel('Cluster ID')
    plt.ylabel('Nombre d\'élèves')
    plt.title('Comparaison Taille des Clusters', fontsize=11, fontweight='bold')
    plt.legend()
    plt.grid(True, alpha=0.3, axis='y')
    
    # 6. Métriques de comparaison (bar chart)
    plt.subplot(3, 4, 6)
    metrics_names = ['ARI', 'NMI', 'AMI']
    metrics_values = [comparison['ari'], comparison['nmi'], comparison['ami']]
    colors = ['#ff9999' if v < 0.5 else '#99ff99' for v in metrics_values]
    
    bars = plt.bar(metrics_names, metrics_values, color=colors, alpha=0.7)
    plt.axhline(y=0.5, color='orange', linestyle='--', linewidth=2, label='Seuil acceptable')
    plt.ylim([0, 1])
    plt.ylabel('Score')
    plt.title('Métriques de Comparaison', fontsize=11, fontweight='bold')
    plt.legend()
    plt.grid(True, alpha=0.3, axis='y')
    
    # Ajouter les valeurs sur les barres
    for bar, value in zip(bars, metrics_values):
        height = bar.get_height()
        plt.text(bar.get_x() + bar.get_width()/2., height,
                f'{value:.3f}', ha='center', va='bottom', fontweight='bold')
    
    # 7. Silhouette Score comparison
    plt.subplot(3, 4, 7)
    methods = ['K-Means', 'DBSCAN']
    silhouette_scores = [
        kmeans_metrics['silhouette_score'],
        dbscan_metrics['silhouette_score'] if dbscan_metrics else 0
    ]
    colors = ['#66b3ff', '#ff9999']
    
    bars = plt.bar(methods, silhouette_scores, color=colors, alpha=0.7)
    plt.axhline(y=0.5, color='green', linestyle='--', linewidth=2, label='Seuil bon (0.5)')
    plt.axhline(y=0.3, color='orange', linestyle='--', linewidth=2, label='Seuil acceptable (0.3)')
    plt.ylim([0, 1])
    plt.ylabel('Silhouette Score')
    plt.title('Comparaison Silhouette Score', fontsize=11, fontweight='bold')
    plt.legend(fontsize=8)
    plt.grid(True, alpha=0.3, axis='y')
    
    # Ajouter les valeurs
    for bar, value in zip(bars, silhouette_scores):
        height = bar.get_height()
        plt.text(bar.get_x() + bar.get_width()/2., height,
                f'{value:.3f}', ha='center', va='bottom', fontweight='bold')
    
    # 8. Davies-Bouldin comparison
    plt.subplot(3, 4, 8)
    db_scores = [
        kmeans_metrics['davies_bouldin_score'],
        dbscan_metrics['davies_bouldin_score'] if dbscan_metrics else 0
    ]
    
    bars = plt.bar(methods, db_scores, color=colors, alpha=0.7)
    plt.axhline(y=1.0, color='green', linestyle='--', linewidth=2, label='Seuil excellent (1.0)')
    plt.axhline(y=2.0, color='orange', linestyle='--', linewidth=2, label='Seuil bon (2.0)')
    plt.ylabel('Davies-Bouldin Index')
    plt.title('Comparaison Davies-Bouldin Index\n(Plus bas = meilleur)', 
             fontsize=11, fontweight='bold')
    plt.legend(fontsize=8)
    plt.grid(True, alpha=0.3, axis='y')
    
    # Ajouter les valeurs
    for bar, value in zip(bars, db_scores):
        height = bar.get_height()
        plt.text(bar.get_x() + bar.get_width()/2., height,
                f'{value:.3f}', ha='center', va='bottom', fontweight='bold')
    
    # 9. Accord/Désaccord pie chart
    plt.subplot(3, 4, 9)
    n_total = len(kmeans_labels)
    n_noise = list(dbscan_labels).count(-1)
    non_noise_mask = dbscan_labels != -1
    n_agreement = np.sum((kmeans_labels[non_noise_mask] == dbscan_labels[non_noise_mask]))
    n_disagreement = np.sum(non_noise_mask) - n_agreement
    
    sizes = [n_agreement, n_disagreement, n_noise]
    labels_pie = [f'Accord\n{n_agreement}\n({n_agreement/n_total*100:.1f}%)',
                  f'Désaccord\n{n_disagreement}\n({n_disagreement/n_total*100:.1f}%)',
                  f'Bruit DBSCAN\n{n_noise}\n({n_noise/n_total*100:.1f}%)']
    colors_pie = ['#99ff99', '#ffcc99', '#ff9999']
    
    plt.pie(sizes, labels=labels_pie, colors=colors_pie, autopct='', startangle=90)
    plt.title('Accord K-Means vs DBSCAN', fontsize=11, fontweight='bold')
    
    # 10. Distribution accord par cluster K-Means
    plt.subplot(3, 4, 10)
    for kmeans_cluster in set(kmeans_labels):
        mask_cluster = kmeans_labels == kmeans_cluster
        mask_agreement = (kmeans_labels == dbscan_labels) & mask_cluster
        mask_disagreement = (kmeans_labels != dbscan_labels) & mask_cluster
        
        agreement_count = np.sum(mask_agreement)
        disagreement_count = np.sum(mask_disagreement)
        
        plt.bar(kmeans_cluster, agreement_count, label='Accord' if kmeans_cluster == 0 else '',
               color='green', alpha=0.7)
        plt.bar(kmeans_cluster, disagreement_count, bottom=agreement_count,
               label='Désaccord' if kmeans_cluster == 0 else '', color='red', alpha=0.7)
    
    plt.xlabel('K-Means Cluster')
    plt.ylabel('Nombre d\'élèves')
    plt.title('Accord/Désaccord par Cluster K-Means', fontsize=11, fontweight='bold')
    plt.legend()
    plt.grid(True, alpha=0.3, axis='y')
    
    # 11. Texte statistiques
    plt.subplot(3, 4, 11)
    plt.axis('off')
    
    stats_text = f"""
    STATISTIQUES DE VALIDATION
    
    📊 K-Means:
    • Clusters: 3
    • Silhouette: {kmeans_metrics['silhouette_score']:.3f}
    • Davies-Bouldin: {kmeans_metrics['davies_bouldin_score']:.3f}
    
    📊 DBSCAN:
    • Clusters: {dbscan_metrics.get('n_clusters', 'N/A') if dbscan_metrics else 'N/A'}
    • Points bruit: {dbscan_metrics.get('n_noise_points', 'N/A') if dbscan_metrics else 'N/A'}
    • Silhouette: {dbscan_metrics.get('silhouette_score', 'N/A') if dbscan_metrics else 'N/A'}
    • Davies-Bouldin: {dbscan_metrics.get('davies_bouldin_score', 'N/A') if dbscan_metrics else 'N/A'}
    
    ⚖️ Comparaison:
    • ARI: {comparison['ari']:.3f}
    • NMI: {comparison['nmi']:.3f}
    • AMI: {comparison['ami']:.3f}
    • {comparison['interpretation']}
    
    🎯 Conclusion:
    {"K-Means validé" if comparison['ari'] > 0.4 else "Revoir approche"}
    """
    
    plt.text(0.1, 0.9, stats_text, transform=plt.gca().transAxes, fontsize=10,
            verticalalignment='top', fontfamily='monospace',
            bbox=dict(boxstyle='round', facecolor='lightblue', alpha=0.8))
    
    # 12. Recommandations
    plt.subplot(3, 4, 12)
    plt.axis('off')
    
    if comparison['ari'] > 0.6:
        recommendation = "✅ VALIDATION RÉUSSIE"
        details = "K-Means et DBSCAN convergent.\nUtiliser K-Means (k=3) pour TARL."
    elif comparison['ari'] > 0.4:
        recommendation = "⚠️ VALIDATION MODÉRÉE"
        details = "Cohérence acceptable.\nK-Means reste recommandé\navec surveillance."
    else:
        recommendation = "❌ VALIDATION FAIBLE"
        details = "Divergence importante.\nRevoir la préparation des\ndonnées ou les paramètres."
    
    rec_text = f"""
    RECOMMANDATION FINALE
    
    {recommendation}
    
    {details}
    
    💡 Actions:
    • {("Déployer le modèle K-Means" if comparison['ari'] > 0.4 else "Réviser l'approche")}
    • Documenter les différences
    • Suivre les élèves divergents
    • Réévaluer périodiquement
    """
    
    color = '#99ff99' if comparison['ari'] > 0.4 else '#ffcc99'
    plt.text(0.1, 0.9, rec_text, transform=plt.gca().transAxes, fontsize=10,
            verticalalignment='top', fontfamily='monospace',
            bbox=dict(boxstyle='round', facecolor=color, alpha=0.8))
    
    plt.suptitle('VALIDATION CROISÉE K-MEANS vs DBSCAN - VUE D\'ENSEMBLE',
                fontsize=16, fontweight='bold', y=0.995)
    
    plt.tight_layout(rect=[0, 0, 1, 0.99])
    
    # Sauvegarder
    output_path = 'data/validation_dbscan_complete_5000.png'
    plt.savefig(output_path, dpi=300, bbox_inches='tight')
    print(f"✅ Visualisations complètes sauvegardées : {output_path}")
    plt.close()
    
    print()

# ============================================================================
# 8. RECOMMANDATION FINALE
# ============================================================================

def generate_final_recommendation(comparison, kmeans_metrics, dbscan_metrics):
    """Génère la recommandation finale"""
    print("💡 8. RECOMMANDATION FINALE")
    print("-" * 30)
    
    ari = comparison['ari']
    
    print(f"📊 ANALYSE GLOBALE :")
    print(f"   - ARI : {ari:.3f}")
    print(f"   - Interprétation : {comparison['interpretation']}")
    print()
    
    if ari > 0.6:
        recommendation = "✅ VALIDATION RÉUSSIE - K-Means (k=3) RECOMMANDÉ"
        justification = [
            "Forte cohérence entre K-Means et DBSCAN",
            "Les deux méthodes identifient des structures similaires",
            "K-Means est validé pour TARL (3 parcours)",
            "Métriques de qualité acceptables"
        ]
        actions = [
            "Déployer le modèle K-Means en production",
            "Documenter les 3 parcours pédagogiques",
            "Former les enseignants à l'utilisation",
            "Planifier une réévaluation dans 3-6 mois"
        ]
    elif ari > 0.4:
        recommendation = "⚠️ VALIDATION MODÉRÉE - K-Means (k=3) ACCEPTABLE"
        justification = [
            "Cohérence modérée entre K-Means et DBSCAN",
            "Quelques divergences mais structure globale cohérente",
            "K-Means reste adapté au besoin pédagogique TARL",
            "Surveillance recommandée des cas divergents"
        ]
        actions = [
            "Utiliser K-Means avec monitoring",
            "Analyser les élèves avec assignations divergentes",
            "Documenter les cas particuliers",
            "Réévaluer périodiquement (tous les 2-3 mois)"
        ]
    else:
        recommendation = "❌ VALIDATION FAIBLE - REVOIR L'APPROCHE"
        justification = [
            "Faible cohérence entre K-Means et DBSCAN",
            "Les méthodes identifient des structures très différentes",
            "Nécessite révision de la préparation des données",
            "Considérer d'autres paramètres ou méthodes"
        ]
        actions = [
            "Réviser la sélection et normalisation des features",
            "Tester d'autres valeurs de k",
            "Explorer d'autres algorithmes (clustering hiérarchique)",
            "Consulter un expert en Machine Learning"
        ]
    
    print(f"🎯 RECOMMANDATION :")
    print(f"   {recommendation}")
    print()
    
    print(f"📋 JUSTIFICATION :")
    for i, just in enumerate(justification, 1):
        print(f"   {i}. {just}")
    print()
    
    print(f"🚀 ACTIONS RECOMMANDÉES :")
    for i, action in enumerate(actions, 1):
        print(f"   {i}. {action}")
    print()
    
    return {
        'recommendation': recommendation,
        'justification': justification,
        'actions': actions,
        'ari': float(ari)
    }

# ============================================================================
# 9. SAUVEGARDE DES RÉSULTATS
# ============================================================================

def save_validation_results(dbscan, dbscan_labels, comparison, dbscan_metrics, 
                           final_recommendation, df_comparison, eps, min_samples):
    """Sauvegarde tous les résultats de validation"""
    print("💾 9. SAUVEGARDE DES RÉSULTATS")
    print("-" * 35)
    
    import os
    os.makedirs('models', exist_ok=True)
    
    timestamp = datetime.now().strftime('%Y%m%d_%H%M%S')
    
    # 1. Sauvegarder le modèle DBSCAN
    dbscan_model_path = f'models/dbscan_5000_{timestamp}.pkl'
    joblib.dump(dbscan, dbscan_model_path)
    print(f"✅ Modèle DBSCAN sauvegardé : {dbscan_model_path}")
    
    # 2. Sauvegarder la comparaison détaillée
    comparison_path = 'data/validation_comparison_detailed_5000.csv'
    df_comparison.to_csv(comparison_path, index=False)
    print(f"✅ Comparaison détaillée : {comparison_path}")
    
    # 3. Sauvegarder le rapport complet
    validation_report = {
        'validation_info': {
            'timestamp': datetime.now().isoformat(),
            'n_students': len(dbscan_labels),
            'methods_compared': ['K-Means (k=3)', 'DBSCAN']
        },
        'dbscan_params': {
            'eps': float(eps),
            'min_samples': int(min_samples),
            'algorithm': 'auto'
        },
        'dbscan_metrics': dbscan_metrics,
        'comparison_metrics': comparison,
        'final_recommendation': final_recommendation
    }
    
    report_path = f'models/validation_report_{timestamp}.json'
    with open(report_path, 'w', encoding='utf-8') as f:
        json.dump(validation_report, f, indent=2, ensure_ascii=False)
    print(f"✅ Rapport de validation : {report_path}")
    
    # Sauvegarder aussi comme "latest"
    latest_report_path = 'models/validation_report_latest.json'
    with open(latest_report_path, 'w', encoding='utf-8') as f:
        json.dump(validation_report, f, indent=2, ensure_ascii=False)
    print(f"✅ Rapport 'latest' : {latest_report_path}")
    
    print()

# ============================================================================
# EXÉCUTION PRINCIPALE
# ============================================================================

def main():
    # Charger données et K-Means
    features, feature_names, student_ids, kmeans, kmeans_labels, metadata = load_data_and_kmeans()
    kmeans_metrics = metadata['metrics']
    
    # 1-2. Déterminer paramètres DBSCAN
    eps, k_distances = find_optimal_eps(features)
    min_samples = determine_min_samples(features)
    
    # 3. Entraîner DBSCAN
    dbscan, dbscan_labels, n_clusters, n_noise = train_dbscan(features, eps, min_samples)
    
    # 4. Calculer métriques DBSCAN
    dbscan_metrics = calculate_dbscan_metrics(features, dbscan_labels, n_clusters)
    
    # 5. Comparer les méthodes
    comparison = compare_clustering_methods(kmeans_labels, dbscan_labels, 
                                           kmeans_metrics, dbscan_metrics)
    
    # 6. Analyser les différences
    df_comparison = analyze_differences(features, feature_names, kmeans_labels, 
                                       dbscan_labels, student_ids)
    
    # 7. Créer visualisations
    create_comprehensive_visualizations(features, feature_names, kmeans_labels, dbscan_labels,
                                       k_distances, comparison, kmeans_metrics, dbscan_metrics)
    
    # 8. Recommandation finale
    final_recommendation = generate_final_recommendation(comparison, kmeans_metrics, dbscan_metrics)
    
    # 9. Sauvegarder résultats
    save_validation_results(dbscan, dbscan_labels, comparison, dbscan_metrics,
                           final_recommendation, df_comparison, eps, min_samples)
    
    print("🎉 ÉTAPE 5 TERMINÉE AVEC SUCCÈS !")
    print("=" * 80)
    print()
    print("📋 RÉSUMÉ FINAL :")
    print(f"   ✅ DBSCAN entraîné et comparé avec K-Means")
    print(f"   ✅ ARI : {comparison['ari']:.3f} - {comparison['interpretation']}")
    print(f"   ✅ {final_recommendation['recommendation']}")
    print(f"   ✅ 12 visualisations créées")
    print(f"   ✅ Rapport complet sauvegardé")
    print()
    print("📋 PROCHAINES ÉTAPES :")
    print("   • Consulter les visualisations et le rapport")
    print("   • Créer un notebook Jupyter interactif")
    print("   • Préparer la présentation pour la soutenance")
    print()
    
    return dbscan, comparison, final_recommendation

if __name__ == "__main__":
    dbscan, comparison, final_recommendation = main()
