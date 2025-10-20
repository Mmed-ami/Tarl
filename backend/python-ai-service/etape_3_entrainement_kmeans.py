#!/usr/bin/env python3
# -*- coding: utf-8 -*-
"""
ÉTAPE 3 : ENTRAÎNEMENT DU MODÈLE K-MEANS
=========================================

Cette étape entraîne le modèle K-Means avec le k optimal déterminé :
- Entraînement du modèle
- Calcul des métriques de qualité
- Sauvegarde du modèle et du scaler
- Analyse des clusters obtenus
"""

import pandas as pd
import numpy as np
import joblib
import json
from datetime import datetime
from sklearn.cluster import KMeans
from sklearn.preprocessing import StandardScaler
from sklearn.metrics import silhouette_score, davies_bouldin_score, calinski_harabasz_score
import warnings
warnings.filterwarnings('ignore')

print("=" * 80)
print(" 🎓 ÉTAPE 3 : ENTRAÎNEMENT DU MODÈLE K-MEANS")
print("=" * 80)
print()

# ============================================================================
# CONFIGURATION
# ============================================================================

INPUT_FILE = 'data/features_prepared.csv'
MODEL_DIR = 'models/trained_models'
K_OPTIMAL = 3  # On choisit k=3 pour TARL (3 parcours pédagogiques)

# ============================================================================
# FONCTIONS D'ENTRAÎNEMENT
# ============================================================================

def load_data_and_elbow_results():
    """Charge les données et les résultats de l'analyse du coude"""
    print("📂 CHARGEMENT DES DONNÉES")
    print("-" * 30)
    
    # Charger les données préparées
    df = pd.read_csv(INPUT_FILE)
    features = df.drop('student_id', axis=1).values
    feature_names = df.drop('student_id', axis=1).columns.tolist()
    
    print(f"✅ Données chargées : {features.shape[0]} élèves × {features.shape[1]} features")
    
    # Charger les résultats de l'analyse du coude
    try:
        elbow_df = pd.read_csv('data/elbow_analysis_results.csv')
        optimal_k_from_analysis = elbow_df[elbow_df['is_optimal'] == True]['k'].iloc[0]
        print(f"✅ K optimal de l'analyse : {optimal_k_from_analysis}")
    except:
        print("⚠️ Résultats de l'analyse du coude non trouvés")
        optimal_k_from_analysis = 2
    
    print()
    return features, feature_names, optimal_k_from_analysis

def train_kmeans_model(features, k, feature_names):
    """Entraîne le modèle K-Means"""
    print("🎓 ENTRAÎNEMENT DU MODÈLE K-MEANS")
    print("-" * 40)
    
    print(f"📊 Paramètres d'entraînement :")
    print(f"   - Nombre de clusters : k={k}")
    print(f"   - Nombre d'élèves : {features.shape[0]}")
    print(f"   - Nombre de features : {features.shape[1]}")
    print(f"   - Initialisation : k-means++")
    print(f"   - Nombre d'essais : 20")
    print()
    
    # Créer et entraîner le modèle
    kmeans = KMeans(
        n_clusters=k,
        init='k-means++',
        n_init=20,
        max_iter=500,
        random_state=42,
        algorithm='lloyd'
    )
    
    print("⚙️ Entraînement en cours...")
    labels = kmeans.fit_predict(features)
    
    print(f"✅ Modèle entraîné en {kmeans.n_iter_} itérations")
    print(f"✅ Inertie finale : {kmeans.inertia_:.1f}")
    print()
    
    return kmeans, labels

def calculate_quality_metrics(features, labels, kmeans):
    """Calcule les métriques de qualité du clustering"""
    print("📊 CALCUL DES MÉTRIQUES DE QUALITÉ")
    print("-" * 40)
    
    # Métriques principales
    silhouette = silhouette_score(features, labels)
    davies_bouldin = davies_bouldin_score(features, labels)
    calinski_harabasz = calinski_harabasz_score(features, labels)
    inertia = kmeans.inertia_
    
    print(f"✅ Silhouette Score    : {silhouette:.3f}")
    print(f"✅ Davies-Bouldin Index: {davies_bouldin:.3f}")
    print(f"✅ Calinski-Harabasz   : {calinski_harabasz:.1f}")
    print(f"✅ Inertie             : {inertia:.1f}")
    print()
    
    # Interprétation des métriques
    print("📈 INTERPRÉTATION DES MÉTRIQUES :")
    if silhouette > 0.7:
        print("   - Silhouette : Excellent clustering (très cohérent)")
    elif silhouette > 0.5:
        print("   - Silhouette : Bon clustering (cohérent)")
    elif silhouette > 0.3:
        print("   - Silhouette : Clustering acceptable (structure faible)")
    else:
        print("   - Silhouette : Clustering faible (structure très faible)")
    
    if davies_bouldin < 1.0:
        print("   - Davies-Bouldin : Bonne séparation des clusters")
    elif davies_bouldin < 2.0:
        print("   - Davies-Bouldin : Séparation modérée des clusters")
    else:
        print("   - Davies-Bouldin : Faible séparation des clusters")
    
    print()
    
    return {
        'silhouette_score': silhouette,
        'davies_bouldin_score': davies_bouldin,
        'calinski_harabasz_score': calinski_harabasz,
        'inertia': inertia
    }

def analyze_clusters(features, labels, feature_names, k):
    """Analyse les clusters obtenus"""
    print("🔍 ANALYSE DES CLUSTERS")
    print("-" * 25)
    
    # Statistiques par cluster
    cluster_stats = []
    
    for cluster_id in range(k):
        cluster_mask = labels == cluster_id
        cluster_features = features[cluster_mask]
        cluster_size = len(cluster_features)
        
        print(f"📊 CLUSTER {cluster_id + 1} :")
        print(f"   - Taille : {cluster_size} élèves ({cluster_size/len(features)*100:.1f}%)")
        
        # Statistiques des features principales
        if 'score_global' in feature_names:
            score_idx = feature_names.index('score_global')
            score_mean = cluster_features[:, score_idx].mean()
            score_std = cluster_features[:, score_idx].std()
            print(f"   - Score moyen : {score_mean:.1f} ± {score_std:.1f}")
        
        if 'avg_time_per_question' in feature_names:
            time_idx = feature_names.index('avg_time_per_question')
            time_mean = cluster_features[:, time_idx].mean()
            time_std = cluster_features[:, time_idx].std()
            print(f"   - Temps moyen : {time_mean:.1f}s ± {time_std:.1f}s")
        
        print()
        
        cluster_stats.append({
            'cluster_id': cluster_id,
            'size': cluster_size,
            'percentage': cluster_size/len(features)*100,
            'features_mean': cluster_features.mean(axis=0),
            'features_std': cluster_features.std(axis=0)
        })
    
    return cluster_stats

def interpret_clusters_pedagogically(cluster_stats, feature_names):
    """Interprète les clusters dans un contexte pédagogique"""
    print("🎓 INTERPRÉTATION PÉDAGOGIQUE")
    print("-" * 35)
    
    # Trier les clusters par score moyen (si disponible)
    if 'score_global' in feature_names:
        score_idx = feature_names.index('score_global')
        cluster_scores = [(i, stats['features_mean'][score_idx]) for i, stats in enumerate(cluster_stats)]
        cluster_scores.sort(key=lambda x: x[1])
        
        print("📚 PROFILS D'ÉLÈVES DÉTECTÉS :")
        print()
        
        for rank, (cluster_id, score_mean) in enumerate(cluster_scores):
            stats = cluster_stats[cluster_id]
            
            if rank == 0:  # Score le plus bas
                print(f"🎯 PARCOURS 1 - RENFORCEMENT (Cluster {cluster_id + 1}) :")
                print(f"   - {stats['size']} élèves ({stats['percentage']:.1f}%)")
                print(f"   - Score moyen : {score_mean:.1f}%")
                print(f"   - Profil : Élèves en difficulté, besoin de renforcement")
                print(f"   - Actions : Remise à niveau, exercices de base, temps supplémentaire")
                
            elif rank == len(cluster_scores) - 1:  # Score le plus haut
                print(f"🎯 PARCOURS 3 - APPROFONDISSEMENT (Cluster {cluster_id + 1}) :")
                print(f"   - {stats['size']} élèves ({stats['percentage']:.1f}%)")
                print(f"   - Score moyen : {score_mean:.1f}%")
                print(f"   - Profil : Élèves performants, prêts pour des défis")
                print(f"   - Actions : Défis avancés, projets, approfondissement")
                
            else:  # Score moyen
                print(f"🎯 PARCOURS 2 - CONSOLIDATION (Cluster {cluster_id + 1}) :")
                print(f"   - {stats['size']} élèves ({stats['percentage']:.1f}%)")
                print(f"   - Score moyen : {score_mean:.1f}%")
                print(f"   - Profil : Élèves de niveau standard")
                print(f"   - Actions : Consolidation, exercices progressifs")
            
            print()
    
    print("💡 RECOMMANDATIONS PÉDAGOGIQUES :")
    print("   - Adapter le contenu selon le profil de chaque parcours")
    print("   - Proposer des exercices différenciés")
    print("   - Suivre l'évolution des élèves dans leur parcours")
    print("   - Réévaluer périodiquement l'assignation aux parcours")
    print()

def save_model_and_metadata(kmeans, labels, metrics, cluster_stats, feature_names, k):
    """Sauvegarde le modèle et les métadonnées"""
    print("💾 SAUVEGARDE DU MODÈLE")
    print("-" * 25)
    
    # Créer le dossier s'il n'existe pas
    import os
    os.makedirs(MODEL_DIR, exist_ok=True)
    
    # Timestamp pour versioning
    timestamp = datetime.now().strftime('%Y%m%d_%H%M%S')
    
    # Sauvegarder le modèle
    model_path = f"{MODEL_DIR}/kmeans_ce6_maths_{timestamp}.pkl"
    joblib.dump(kmeans, model_path)
    print(f"✅ Modèle sauvegardé : {model_path}")
    
    # Sauvegarder les métadonnées
    metadata = {
        'model_info': {
            'algorithm': 'KMeans',
            'n_clusters': k,
            'n_features': len(feature_names),
            'n_samples': len(labels),
            'trained_at': datetime.now().isoformat(),
            'feature_names': feature_names
        },
        'training_params': {
            'init': 'k-means++',
            'n_init': 20,
            'max_iter': 500,
            'random_state': 42,
            'algorithm': 'lloyd'
        },
        'metrics': metrics,
        'cluster_stats': [
            {
                'cluster_id': stats['cluster_id'],
                'size': stats['size'],
                'percentage': stats['percentage'],
                'features_mean': stats['features_mean'].tolist(),
                'features_std': stats['features_std'].tolist()
            }
            for stats in cluster_stats
        ],
        'labels': labels.tolist()
    }
    
    metadata_path = f"{MODEL_DIR}/kmeans_ce6_maths_{timestamp}_metadata.json"
    with open(metadata_path, 'w', encoding='utf-8') as f:
        json.dump(metadata, f, indent=2, ensure_ascii=False)
    print(f"✅ Métadonnées sauvegardées : {metadata_path}")
    
    # Sauvegarder aussi comme "latest"
    latest_model_path = f"{MODEL_DIR}/kmeans_ce6_maths_latest.pkl"
    latest_metadata_path = f"{MODEL_DIR}/kmeans_ce6_maths_latest_metadata.json"
    
    joblib.dump(kmeans, latest_model_path)
    with open(latest_metadata_path, 'w', encoding='utf-8') as f:
        json.dump(metadata, f, indent=2, ensure_ascii=False)
    
    print(f"✅ Modèle 'latest' sauvegardé : {latest_model_path}")
    print()
    
    return model_path, metadata_path

def save_clustering_results(features, labels, feature_names):
    """Sauvegarde les résultats du clustering"""
    print("💾 SAUVEGARDE DES RÉSULTATS")
    print("-" * 30)
    
    # Créer DataFrame avec les résultats
    df_results = pd.DataFrame(features, columns=feature_names)
    df_results['cluster'] = labels
    df_results['student_id'] = range(1, len(df_results) + 1)
    
    # Réorganiser les colonnes
    cols = ['student_id', 'cluster'] + feature_names
    df_results = df_results[cols]
    
    # Sauvegarder
    results_path = 'data/clustering_results.csv'
    df_results.to_csv(results_path, index=False)
    
    print(f"✅ Résultats sauvegardés : {results_path}")
    print(f"✅ {len(df_results)} élèves avec assignation aux clusters")
    print()
    
    return df_results

# ============================================================================
# EXÉCUTION PRINCIPALE
# ============================================================================

def main():
    # 1. Charger les données
    features, feature_names, optimal_k_from_analysis = load_data_and_elbow_results()
    
    # 2. Choisir le k final (priorité à k=3 pour TARL)
    k_final = K_OPTIMAL  # k=3 pour 3 parcours pédagogiques
    print(f"🎯 K CHOISI POUR L'ENTRAÎNEMENT : {k_final}")
    print(f"   (K optimal de l'analyse : {optimal_k_from_analysis})")
    print(f"   (K choisi pour TARL : {k_final} parcours pédagogiques)")
    print()
    
    # 3. Entraîner le modèle
    kmeans, labels = train_kmeans_model(features, k_final, feature_names)
    
    # 4. Calculer les métriques de qualité
    metrics = calculate_quality_metrics(features, labels, kmeans)
    
    # 5. Analyser les clusters
    cluster_stats = analyze_clusters(features, labels, feature_names, k_final)
    
    # 6. Interpréter pédagogiquement
    interpret_clusters_pedagogically(cluster_stats, feature_names)
    
    # 7. Sauvegarder le modèle
    model_path, metadata_path = save_model_and_metadata(kmeans, labels, metrics, cluster_stats, feature_names, k_final)
    
    # 8. Sauvegarder les résultats
    df_results = save_clustering_results(features, labels, feature_names)
    
    print("🎯 ÉTAPE 3 TERMINÉE !")
    print("=" * 80)
    print()
    print("📋 RÉSUMÉ :")
    print(f"   ✅ Modèle K-Means entraîné avec k={k_final}")
    print(f"   ✅ Silhouette Score : {metrics['silhouette_score']:.3f}")
    print(f"   ✅ {k_final} parcours pédagogiques identifiés")
    print(f"   ✅ Modèle sauvegardé : {model_path}")
    print()
    print("📋 PROCHAINES ÉTAPES :")
    print("   4. Sauvegarde du modèle (✅ Terminé)")
    print("   5. Validation croisée avec DBSCAN")
    print("   6. Interprétation et intégration")
    print()
    
    return kmeans, labels, metrics, cluster_stats

if __name__ == "__main__":
    kmeans, labels, metrics, cluster_stats = main()
