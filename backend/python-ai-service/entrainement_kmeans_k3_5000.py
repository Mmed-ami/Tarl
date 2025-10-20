#!/usr/bin/env python3
# -*- coding: utf-8 -*-
"""
ÉTAPE 3 : ENTRAÎNEMENT K-MEANS AVEC k=3
========================================

Entraîne le modèle K-Means avec k=3 sur 5000 élèves × 26 features :
1. Entraînement du modèle
2. Calcul des métriques de qualité
3. Analyse des 3 clusters
4. Assignation des élèves aux parcours
5. Sauvegarde du modèle et résultats
"""

import pandas as pd
import numpy as np
import matplotlib
matplotlib.use('Agg')  # Backend non-interactif
import matplotlib.pyplot as plt
import seaborn as sns
from sklearn.cluster import KMeans
from sklearn.metrics import silhouette_score, davies_bouldin_score, calinski_harabasz_score
from sklearn.decomposition import PCA
import joblib
import json
from datetime import datetime
import warnings
warnings.filterwarnings('ignore')

print("=" * 80)
print(" 🎓 ÉTAPE 3 : ENTRAÎNEMENT K-MEANS AVEC k=3")
print("=" * 80)
print()

# ============================================================================
# CONFIGURATION
# ============================================================================

INPUT_FILE = 'data/features_prepared_5000.csv'
K_OPTIMAL = 3
RANDOM_STATE = 42

# ============================================================================
# CHARGEMENT DES DONNÉES
# ============================================================================

def load_data():
    """Charge les features normalisées"""
    print("📂 CHARGEMENT DES DONNÉES")
    print("-" * 30)
    
    df = pd.read_csv(INPUT_FILE)
    
    # Séparer student_id et features
    student_ids = df['student_id'].values
    features = df.drop('student_id', axis=1).values
    feature_names = df.drop('student_id', axis=1).columns.tolist()
    
    print(f"✅ Données chargées : {len(features)} élèves")
    print(f"✅ Features : {len(feature_names)} dimensions")
    print()
    
    return features, feature_names, student_ids

# ============================================================================
# ENTRAÎNEMENT DU MODÈLE
# ============================================================================

def train_kmeans(features, k):
    """Entraîne le modèle K-Means"""
    print("🎓 ENTRAÎNEMENT DU MODÈLE K-MEANS")
    print("-" * 40)
    
    print(f"📊 PARAMÈTRES D'ENTRAÎNEMENT :")
    print(f"   - Nombre de clusters : k={k}")
    print(f"   - Nombre d'élèves : {len(features)}")
    print(f"   - Nombre de features : {features.shape[1]}")
    print(f"   - Initialisation : k-means++")
    print(f"   - Nombre d'essais : 50")
    print(f"   - Max itérations : 500")
    print(f"   - Random state : {RANDOM_STATE}")
    print()
    
    print("⚙️ Entraînement en cours...")
    
    # Créer et entraîner le modèle
    kmeans = KMeans(
        n_clusters=k,
        init='k-means++',
        n_init=50,  # Plus d'essais pour meilleure convergence
        max_iter=500,
        random_state=RANDOM_STATE,
        algorithm='lloyd'
    )
    
    kmeans.fit(features)
    labels = kmeans.labels_
    
    print(f"✅ Modèle entraîné en {kmeans.n_iter_} itérations")
    print(f"✅ Inertie finale : {kmeans.inertia_:.1f}")
    print()
    
    return kmeans, labels

# ============================================================================
# CALCUL DES MÉTRIQUES DE QUALITÉ
# ============================================================================

def calculate_metrics(features, labels, kmeans):
    """Calcule les métriques de qualité du clustering"""
    print("📊 CALCUL DES MÉTRIQUES DE QUALITÉ")
    print("-" * 40)
    
    # Métriques principales
    silhouette = silhouette_score(features, labels)
    davies_bouldin = davies_bouldin_score(features, labels)
    calinski_harabasz = calinski_harabasz_score(features, labels)
    inertia = kmeans.inertia_
    
    print(f"✅ Silhouette Score       : {silhouette:.3f}")
    print(f"✅ Davies-Bouldin Index   : {davies_bouldin:.3f}")
    print(f"✅ Calinski-Harabasz Index: {calinski_harabasz:.1f}")
    print(f"✅ Inertie                : {inertia:.1f}")
    print()
    
    # Interprétation des métriques
    print("📈 INTERPRÉTATION DES MÉTRIQUES :")
    
    if silhouette > 0.7:
        print("   - Silhouette : ⭐ Excellent clustering (très cohérent)")
    elif silhouette > 0.5:
        print("   - Silhouette : ✅ Bon clustering (cohérent)")
    elif silhouette > 0.3:
        print("   - Silhouette : ⚠️ Clustering acceptable (structure faible)")
    else:
        print("   - Silhouette : ❌ Clustering faible (structure très faible)")
    
    if davies_bouldin < 1.0:
        print("   - Davies-Bouldin : ⭐ Excellente séparation des clusters")
    elif davies_bouldin < 2.0:
        print("   - Davies-Bouldin : ✅ Bonne séparation des clusters")
    else:
        print("   - Davies-Bouldin : ⚠️ Séparation modérée des clusters")
    
    print()
    
    metrics = {
        'silhouette_score': float(silhouette),
        'davies_bouldin_score': float(davies_bouldin),
        'calinski_harabasz_score': float(calinski_harabasz),
        'inertia': float(inertia),
        'n_iterations': int(kmeans.n_iter_),
        'k': K_OPTIMAL
    }
    
    return metrics

# ============================================================================
# ANALYSE DES CLUSTERS
# ============================================================================

def analyze_clusters(features, labels, feature_names, kmeans):
    """Analyse détaillée des 3 clusters"""
    print("🔍 ANALYSE DES 3 CLUSTERS")
    print("-" * 30)
    
    cluster_stats = []
    
    for cluster_id in range(K_OPTIMAL):
        cluster_mask = labels == cluster_id
        cluster_features = features[cluster_mask]
        cluster_size = len(cluster_features)
        
        print(f"\n📊 CLUSTER {cluster_id} :")
        print(f"   - Taille : {cluster_size} élèves ({cluster_size/len(features)*100:.1f}%)")
        
        # Centroïde
        centroid = kmeans.cluster_centers_[cluster_id]
        
        # Statistiques des features principales
        feature_stats = {}
        for i, feature_name in enumerate(feature_names):
            mean_val = cluster_features[:, i].mean()
            std_val = cluster_features[:, i].std()
            centroid_val = centroid[i]
            feature_stats[feature_name] = {
                'mean': float(mean_val),
                'std': float(std_val),
                'centroid': float(centroid_val)
            }
        
        # Afficher les features les plus importantes
        if 'score_global' in feature_names:
            idx = feature_names.index('score_global')
            print(f"   - Score global : {cluster_features[:, idx].mean():.2f} ± {cluster_features[:, idx].std():.2f}")
        
        if 'avg_time_per_question' in feature_names:
            idx = feature_names.index('avg_time_per_question')
            print(f"   - Temps moyen : {cluster_features[:, idx].mean():.2f}s ± {cluster_features[:, idx].std():.2f}s")
        
        if 'difficulty_level' in feature_names:
            idx = feature_names.index('difficulty_level')
            print(f"   - Niveau difficulté : {cluster_features[:, idx].mean():.2f} ± {cluster_features[:, idx].std():.2f}")
        
        cluster_stats.append({
            'cluster_id': cluster_id,
            'size': cluster_size,
            'percentage': float(cluster_size/len(features)*100),
            'centroid': centroid.tolist(),
            'feature_stats': feature_stats
        })
    
    print()
    return cluster_stats

# ============================================================================
# INTERPRÉTATION PÉDAGOGIQUE
# ============================================================================

def interpret_pedagogically(cluster_stats, feature_names):
    """Interprète les clusters dans un contexte pédagogique"""
    print("🎓 INTERPRÉTATION PÉDAGOGIQUE")
    print("-" * 35)
    
    # Trier les clusters par score moyen (si disponible)
    if 'score_global' in feature_names:
        cluster_scores = [
            (i, stats['feature_stats']['score_global']['mean']) 
            for i, stats in enumerate(cluster_stats)
        ]
        cluster_scores.sort(key=lambda x: x[1])
        
        print("📚 PROFILS D'ÉLÈVES DÉTECTÉS :")
        print()
        
        parcours_names = {
            0: "RENFORCEMENT",
            1: "CONSOLIDATION", 
            2: "APPROFONDISSEMENT"
        }
        
        parcours_mapping = {}
        
        for rank, (cluster_id, score_mean) in enumerate(cluster_scores):
            stats = cluster_stats[cluster_id]
            
            if rank == 0:  # Score le plus bas
                parcours = "RENFORCEMENT"
                print(f"🎯 PARCOURS 1 - RENFORCEMENT (Cluster {cluster_id}) :")
                print(f"   - {stats['size']} élèves ({stats['percentage']:.1f}%)")
                print(f"   - Score moyen normalisé : {score_mean:.2f}")
                print(f"   - Profil : Élèves en difficulté, besoin de remise à niveau")
                print(f"   - Actions recommandées :")
                print(f"      • Exercices de base et fondamentaux")
                print(f"      • Temps supplémentaire pour assimilation")
                print(f"      • Suivi individualisé régulier")
                print(f"      • Renforcement des objectifs non maîtrisés")
                
            elif rank == len(cluster_scores) - 1:  # Score le plus haut
                parcours = "APPROFONDISSEMENT"
                print(f"🎯 PARCOURS 3 - APPROFONDISSEMENT (Cluster {cluster_id}) :")
                print(f"   - {stats['size']} élèves ({stats['percentage']:.1f}%)")
                print(f"   - Score moyen normalisé : {score_mean:.2f}")
                print(f"   - Profil : Élèves performants, prêts pour des défis")
                print(f"   - Actions recommandées :")
                print(f"      • Défis et problèmes complexes")
                print(f"      • Projets d'approfondissement")
                print(f"      • Activités d'enrichissement")
                print(f"      • Mentorat de pairs")
                
            else:  # Score moyen
                parcours = "CONSOLIDATION"
                print(f"🎯 PARCOURS 2 - CONSOLIDATION (Cluster {cluster_id}) :")
                print(f"   - {stats['size']} élèves ({stats['percentage']:.1f}%)")
                print(f"   - Score moyen normalisé : {score_mean:.2f}")
                print(f"   - Profil : Élèves de niveau standard")
                print(f"   - Actions recommandées :")
                print(f"      • Consolidation des acquis")
                print(f"      • Exercices progressifs")
                print(f"      • Défis modérés")
                print(f"      • Travail en groupe")
            
            parcours_mapping[cluster_id] = parcours
            print()
    
    else:
        parcours_mapping = {0: "RENFORCEMENT", 1: "CONSOLIDATION", 2: "APPROFONDISSEMENT"}
    
    print("💡 RECOMMANDATIONS GÉNÉRALES :")
    print("   - Adapter le contenu selon le profil de chaque parcours")
    print("   - Proposer des exercices différenciés par niveau")
    print("   - Suivre l'évolution des élèves dans leur parcours")
    print("   - Réévaluer périodiquement l'assignation (tous les 2-3 mois)")
    print("   - Permettre la mobilité entre parcours selon progression")
    print()
    
    return parcours_mapping

# ============================================================================
# VISUALISATIONS
# ============================================================================

def create_visualizations(features, labels, cluster_stats, feature_names, kmeans):
    """Crée des visualisations complètes"""
    print("📊 CRÉATION DES VISUALISATIONS")
    print("-" * 35)
    
    fig = plt.figure(figsize=(20, 12))
    
    # 1. PCA 2D des clusters
    plt.subplot(2, 3, 1)
    pca = PCA(n_components=2)
    features_pca = pca.fit_transform(features)
    
    for cluster_id in range(K_OPTIMAL):
        mask = labels == cluster_id
        plt.scatter(features_pca[mask, 0], features_pca[mask, 1], 
                   label=f'Cluster {cluster_id}', alpha=0.6, s=20)
    
    # Centroïdes
    centers_pca = pca.transform(kmeans.cluster_centers_)
    plt.scatter(centers_pca[:, 0], centers_pca[:, 1], 
               c='red', marker='X', s=300, edgecolors='black', linewidths=2,
               label='Centroïdes')
    
    plt.title(f'PCA 2D - 3 Clusters\n(Variance expliquée: {pca.explained_variance_ratio_.sum():.1%})', 
              fontsize=12, fontweight='bold')
    plt.xlabel(f'PC1 ({pca.explained_variance_ratio_[0]:.1%})')
    plt.ylabel(f'PC2 ({pca.explained_variance_ratio_[1]:.1%})')
    plt.legend()
    plt.grid(True, alpha=0.3)
    
    # 2. Distribution de la taille des clusters
    plt.subplot(2, 3, 2)
    sizes = [stats['size'] for stats in cluster_stats]
    colors = ['#ff9999', '#66b3ff', '#99ff99']
    plt.pie(sizes, labels=[f'Cluster {i}\n({sizes[i]} élèves)' for i in range(K_OPTIMAL)],
           autopct='%1.1f%%', startangle=90, colors=colors)
    plt.title('Répartition des Élèves par Cluster', fontsize=12, fontweight='bold')
    
    # 3. Comparaison des features moyennes (échantillon)
    plt.subplot(2, 3, 3)
    sample_features = ['score_global', 'avg_time_per_question', 'difficulty_level']
    available_features = [f for f in sample_features if f in feature_names]
    
    if available_features:
        x = np.arange(len(available_features))
        width = 0.25
        
        for cluster_id in range(K_OPTIMAL):
            values = [cluster_stats[cluster_id]['feature_stats'][f]['mean'] 
                     for f in available_features]
            plt.bar(x + cluster_id * width, values, width, 
                   label=f'Cluster {cluster_id}', alpha=0.8)
        
        plt.xlabel('Features')
        plt.ylabel('Valeur moyenne (normalisée)')
        plt.title('Comparaison des Features Moyennes', fontsize=12, fontweight='bold')
        plt.xticks(x + width, available_features, rotation=45, ha='right')
        plt.legend()
        plt.grid(True, alpha=0.3, axis='y')
    
    # 4. Silhouette par cluster
    plt.subplot(2, 3, 4)
    from sklearn.metrics import silhouette_samples
    silhouette_vals = silhouette_samples(features, labels)
    
    y_lower = 10
    for cluster_id in range(K_OPTIMAL):
        cluster_silhouette_vals = silhouette_vals[labels == cluster_id]
        cluster_silhouette_vals.sort()
        
        size_cluster = cluster_silhouette_vals.shape[0]
        y_upper = y_lower + size_cluster
        
        plt.fill_betweenx(np.arange(y_lower, y_upper), 0, cluster_silhouette_vals,
                         alpha=0.7, label=f'Cluster {cluster_id}')
        y_lower = y_upper + 10
    
    plt.xlabel('Silhouette Score')
    plt.ylabel('Cluster')
    plt.title('Silhouette Plot par Cluster', fontsize=12, fontweight='bold')
    plt.axvline(x=silhouette_score(features, labels), color='red', linestyle='--',
               label='Score moyen')
    plt.legend()
    plt.grid(True, alpha=0.3)
    
    # 5. Heatmap des centroïdes (échantillon de features)
    plt.subplot(2, 3, 5)
    sample_size = min(10, len(feature_names))
    sample_feature_indices = np.linspace(0, len(feature_names)-1, sample_size, dtype=int)
    
    centroids_sample = kmeans.cluster_centers_[:, sample_feature_indices]
    
    sns.heatmap(centroids_sample, annot=True, fmt='.2f', cmap='RdYlGn',
               xticklabels=[feature_names[i] for i in sample_feature_indices],
               yticklabels=[f'Cluster {i}' for i in range(K_OPTIMAL)],
               cbar_kws={'label': 'Valeur normalisée'})
    plt.title('Heatmap des Centroïdes (10 Features)', fontsize=12, fontweight='bold')
    plt.xticks(rotation=45, ha='right')
    
    # 6. Statistiques textuelles
    plt.subplot(2, 3, 6)
    plt.axis('off')
    
    metrics = calculate_metrics(features, labels, kmeans)
    
    stats_text = f"""
    STATISTIQUES FINALES
    
    📊 Modèle K-Means (k=3):
    • Silhouette: {metrics['silhouette_score']:.3f}
    • Davies-Bouldin: {metrics['davies_bouldin_score']:.3f}
    • Calinski-Harabasz: {metrics['calinski_harabasz_score']:.1f}
    • Inertie: {metrics['inertia']:.1f}
    • Itérations: {metrics['n_iterations']}
    
    📚 Clusters:
    • Cluster 0: {cluster_stats[0]['size']} élèves ({cluster_stats[0]['percentage']:.1f}%)
    • Cluster 1: {cluster_stats[1]['size']} élèves ({cluster_stats[1]['percentage']:.1f}%)
    • Cluster 2: {cluster_stats[2]['size']} élèves ({cluster_stats[2]['percentage']:.1f}%)
    
    🎯 Qualité:
    • Séparation: {"Excellente" if metrics['davies_bouldin_score'] < 1.0 else "Bonne"}
    • Cohésion: {"Bonne" if metrics['silhouette_score'] > 0.4 else "Acceptable"}
    """
    
    plt.text(0.1, 0.9, stats_text, transform=plt.gca().transAxes, fontsize=11,
            verticalalignment='top', fontfamily='monospace',
            bbox=dict(boxstyle='round', facecolor='lightgray', alpha=0.8))
    
    plt.tight_layout()
    
    # Sauvegarder
    output_path = 'data/kmeans_training_results_5000_k3.png'
    plt.savefig(output_path, dpi=300, bbox_inches='tight')
    print(f"✅ Visualisations sauvegardées : {output_path}")
    plt.close()
    
    print()

# ============================================================================
# SAUVEGARDE DES RÉSULTATS
# ============================================================================

def save_results(kmeans, labels, student_ids, features, feature_names, 
                cluster_stats, metrics, parcours_mapping):
    """Sauvegarde le modèle et les résultats"""
    print("💾 SAUVEGARDE DU MODÈLE ET RÉSULTATS")
    print("-" * 40)
    
    import os
    os.makedirs('models', exist_ok=True)
    
    timestamp = datetime.now().strftime('%Y%m%d_%H%M%S')
    
    # 1. Sauvegarder le modèle K-Means
    model_path = f'models/kmeans_5000_k3_{timestamp}.pkl'
    joblib.dump(kmeans, model_path)
    print(f"✅ Modèle sauvegardé : {model_path}")
    
    # Sauvegarder aussi comme "latest"
    latest_model_path = 'models/kmeans_5000_k3_latest.pkl'
    joblib.dump(kmeans, latest_model_path)
    print(f"✅ Modèle 'latest' sauvegardé : {latest_model_path}")
    
    # 2. Sauvegarder les assignations élèves
    results_df = pd.DataFrame({
        'student_id': student_ids,
        'cluster': labels,
        'parcours': [parcours_mapping.get(label, f"Cluster {label}") for label in labels]
    })
    
    # Ajouter les features originales
    features_df = pd.DataFrame(features, columns=feature_names)
    results_df = pd.concat([results_df, features_df], axis=1)
    
    results_path = 'data/clustering_assignments_5000_k3.csv'
    results_df.to_csv(results_path, index=False)
    print(f"✅ Assignations sauvegardées : {results_path}")
    
    # 3. Sauvegarder les métadonnées complètes
    metadata = {
        'model_info': {
            'algorithm': 'KMeans',
            'k': K_OPTIMAL,
            'n_students': len(student_ids),
            'n_features': len(feature_names),
            'trained_at': datetime.now().isoformat(),
            'random_state': RANDOM_STATE
        },
        'training_params': {
            'init': 'k-means++',
            'n_init': 50,
            'max_iter': 500,
            'algorithm': 'lloyd'
        },
        'metrics': metrics,
        'cluster_stats': cluster_stats,
        'parcours_mapping': parcours_mapping,
        'feature_names': feature_names
    }
    
    metadata_path = f'models/kmeans_5000_k3_{timestamp}_metadata.json'
    with open(metadata_path, 'w', encoding='utf-8') as f:
        json.dump(metadata, f, indent=2, ensure_ascii=False)
    print(f"✅ Métadonnées sauvegardées : {metadata_path}")
    
    # Sauvegarder aussi comme "latest"
    latest_metadata_path = 'models/kmeans_5000_k3_latest_metadata.json'
    with open(latest_metadata_path, 'w', encoding='utf-8') as f:
        json.dump(metadata, f, indent=2, ensure_ascii=False)
    print(f"✅ Métadonnées 'latest' sauvegardées : {latest_metadata_path}")
    
    print()
    
    return results_df

# ============================================================================
# EXÉCUTION PRINCIPALE
# ============================================================================

def main():
    # 1. Charger les données
    features, feature_names, student_ids = load_data()
    
    # 2. Entraîner K-Means
    kmeans, labels = train_kmeans(features, K_OPTIMAL)
    
    # 3. Calculer les métriques
    metrics = calculate_metrics(features, labels, kmeans)
    
    # 4. Analyser les clusters
    cluster_stats = analyze_clusters(features, labels, feature_names, kmeans)
    
    # 5. Interprétation pédagogique
    parcours_mapping = interpret_pedagogically(cluster_stats, feature_names)
    
    # 6. Créer les visualisations
    create_visualizations(features, labels, cluster_stats, feature_names, kmeans)
    
    # 7. Sauvegarder les résultats
    results_df = save_results(kmeans, labels, student_ids, features, feature_names,
                              cluster_stats, metrics, parcours_mapping)
    
    print("🎉 ÉTAPE 3 TERMINÉE AVEC SUCCÈS !")
    print("=" * 80)
    print()
    print("📋 RÉSUMÉ :")
    print(f"   ✅ Modèle K-Means entraîné avec k={K_OPTIMAL}")
    print(f"   ✅ {len(student_ids)} élèves assignés à 3 parcours")
    print(f"   ✅ Silhouette Score : {metrics['silhouette_score']:.3f}")
    print(f"   ✅ Davies-Bouldin : {metrics['davies_bouldin_score']:.3f}")
    print(f"   ✅ Modèle et résultats sauvegardés")
    print()
    print("📋 PROCHAINES ÉTAPES :")
    print("   • Étape 4 : Analyse approfondie des clusters")
    print("   • Étape 5 : Validation croisée avec DBSCAN")
    print("   • Étape 6 : Interprétation finale et recommandations")
    print()
    
    return kmeans, labels, results_df, metrics

if __name__ == "__main__":
    kmeans, labels, results_df, metrics = main()
