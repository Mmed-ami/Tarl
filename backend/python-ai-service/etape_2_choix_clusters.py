#!/usr/bin/env python3
# -*- coding: utf-8 -*-
"""
ÉTAPE 2 : CHOIX DU NOMBRE DE CLUSTERS (MÉTHODE DU COUDE)
=======================================================

Cette étape détermine le nombre optimal de clusters (k) en utilisant :
- Méthode du coude (Elbow method)
- Indice de silhouette
- Analyse de la variance expliquée
"""

import pandas as pd
import numpy as np
import matplotlib.pyplot as plt
import seaborn as sns
from sklearn.cluster import KMeans
from sklearn.metrics import silhouette_score, davies_bouldin_score, calinski_harabasz_score
import warnings
warnings.filterwarnings('ignore')

print("=" * 80)
print(" 📊 ÉTAPE 2 : CHOIX DU NOMBRE DE CLUSTERS")
print("=" * 80)
print()

# ============================================================================
# CONFIGURATION
# ============================================================================

INPUT_FILE = 'data/features_prepared.csv'
K_RANGE = range(2, 11)  # Test de k=2 à k=10

# ============================================================================
# FONCTIONS D'ANALYSE
# ============================================================================

def load_prepared_data(filename):
    """Charge les données préparées"""
    print("📂 CHARGEMENT DES DONNÉES PRÉPARÉES")
    print("-" * 40)
    
    try:
        df = pd.read_csv(filename)
        print(f"✅ Fichier chargé : {filename}")
        print(f"✅ Dimensions : {df.shape[0]} élèves × {df.shape[1]} colonnes")
        
        # Extraire les features (sans student_id)
        feature_columns = [col for col in df.columns if col != 'student_id']
        features = df[feature_columns].values
        
        print(f"✅ Features extraites : {features.shape[1]} dimensions")
        print()
        
        return features, feature_columns
    except FileNotFoundError:
        print(f"❌ Erreur : Fichier {filename} non trouvé")
        print("💡 Exécutez d'abord etape_1_preparation_donnees.py")
        return None, None

def calculate_elbow_metrics(features, k_range):
    """Calcule les métriques pour la méthode du coude"""
    print("🔍 CALCUL DES MÉTRIQUES (MÉTHODE DU COUDE)")
    print("-" * 45)
    
    inertias = []
    silhouette_scores = []
    davies_bouldin_scores = []
    calinski_harabasz_scores = []
    
    for k in k_range:
        print(f"   Test k={k}...", end=" ")
        
        # Entraîner K-Means
        kmeans = KMeans(n_clusters=k, random_state=42, n_init=10)
        labels = kmeans.fit_predict(features)
        
        # Calculer métriques
        inertia = kmeans.inertia_
        silhouette = silhouette_score(features, labels)
        davies_bouldin = davies_bouldin_score(features, labels)
        calinski_harabasz = calinski_harabasz_score(features, labels)
        
        inertias.append(inertia)
        silhouette_scores.append(silhouette)
        davies_bouldin_scores.append(davies_bouldin)
        calinski_harabasz_scores.append(calinski_harabasz)
        
        print(f"Silhouette={silhouette:.3f}")
    
    print()
    return inertias, silhouette_scores, davies_bouldin_scores, calinski_harabasz_scores

def find_elbow_point(inertias, k_range):
    """Trouve le point de coude dans la courbe d'inertie"""
    print("🎯 DÉTECTION DU POINT DE COUDE")
    print("-" * 30)
    
    # Calculer la dérivée seconde pour trouver le point de coude
    if len(inertias) < 3:
        return k_range[1]  # Retourner k=3 par défaut
    
    # Calculer les différences
    diffs = np.diff(inertias)
    second_diffs = np.diff(diffs)
    
    # Trouver le point où la dérivée seconde est maximale
    elbow_idx = np.argmax(second_diffs) + 2  # +2 car on a pris 2 différences
    elbow_k = k_range[elbow_idx]
    
    print(f"✅ Point de coude détecté : k={elbow_k}")
    print(f"   Inertie à k={elbow_k} : {inertias[elbow_idx]:.1f}")
    print()
    
    return elbow_k

def find_optimal_k(silhouette_scores, davies_bouldin_scores, calinski_harabasz_scores, k_range):
    """Détermine le k optimal basé sur les métriques"""
    print("🎯 DÉTERMINATION DU K OPTIMAL")
    print("-" * 35)
    
    # Silhouette : plus haut = mieux
    best_silhouette_k = k_range[np.argmax(silhouette_scores)]
    best_silhouette_score = max(silhouette_scores)
    
    # Davies-Bouldin : plus bas = mieux
    best_db_k = k_range[np.argmin(davies_bouldin_scores)]
    best_db_score = min(davies_bouldin_scores)
    
    # Calinski-Harabasz : plus haut = mieux
    best_ch_k = k_range[np.argmax(calinski_harabasz_scores)]
    best_ch_score = max(calinski_harabasz_scores)
    
    print(f"📊 RÉSULTATS PAR MÉTRIQUE :")
    print(f"   - Silhouette Score : k={best_silhouette_k} (score={best_silhouette_score:.3f})")
    print(f"   - Davies-Bouldin   : k={best_db_k} (score={best_db_score:.3f})")
    print(f"   - Calinski-Harabasz: k={best_ch_k} (score={best_ch_score:.1f})")
    print()
    
    # Vote majoritaire
    k_votes = [best_silhouette_k, best_db_k, best_ch_k]
    optimal_k = max(set(k_votes), key=k_votes.count)
    
    print(f"🏆 K OPTIMAL RECOMMANDÉ : k={optimal_k}")
    print(f"   (Vote majoritaire des 3 métriques)")
    print()
    
    return optimal_k, {
        'silhouette': (best_silhouette_k, best_silhouette_score),
        'davies_bouldin': (best_db_k, best_db_score),
        'calinski_harabasz': (best_ch_k, best_ch_score)
    }

def visualize_elbow_analysis(k_range, inertias, silhouette_scores, davies_bouldin_scores, calinski_harabasz_scores, optimal_k):
    """Visualise l'analyse du coude"""
    print("📊 VISUALISATION DE L'ANALYSE")
    print("-" * 30)
    
    try:
        fig, axes = plt.subplots(2, 2, figsize=(15, 10))
        fig.suptitle('Analyse du Nombre Optimal de Clusters', fontsize=16)
        
        # 1. Méthode du coude (Inertie)
        axes[0, 0].plot(k_range, inertias, 'bo-', linewidth=2, markersize=8)
        axes[0, 0].axvline(x=optimal_k, color='red', linestyle='--', alpha=0.7, label=f'k optimal={optimal_k}')
        axes[0, 0].set_title('Méthode du Coude (Inertie)')
        axes[0, 0].set_xlabel('Nombre de clusters (k)')
        axes[0, 0].set_ylabel('Inertie')
        axes[0, 0].grid(True, alpha=0.3)
        axes[0, 0].legend()
        
        # 2. Silhouette Score
        axes[0, 1].plot(k_range, silhouette_scores, 'go-', linewidth=2, markersize=8)
        axes[0, 1].axvline(x=optimal_k, color='red', linestyle='--', alpha=0.7, label=f'k optimal={optimal_k}')
        axes[0, 1].set_title('Silhouette Score')
        axes[0, 1].set_xlabel('Nombre de clusters (k)')
        axes[0, 1].set_ylabel('Silhouette Score')
        axes[0, 1].grid(True, alpha=0.3)
        axes[0, 1].legend()
        
        # 3. Davies-Bouldin Index
        axes[1, 0].plot(k_range, davies_bouldin_scores, 'ro-', linewidth=2, markersize=8)
        axes[1, 0].axvline(x=optimal_k, color='red', linestyle='--', alpha=0.7, label=f'k optimal={optimal_k}')
        axes[1, 0].set_title('Davies-Bouldin Index')
        axes[1, 0].set_xlabel('Nombre de clusters (k)')
        axes[1, 0].set_ylabel('Davies-Bouldin Index')
        axes[1, 0].grid(True, alpha=0.3)
        axes[1, 0].legend()
        
        # 4. Calinski-Harabasz Score
        axes[1, 1].plot(k_range, calinski_harabasz_scores, 'mo-', linewidth=2, markersize=8)
        axes[1, 1].axvline(x=optimal_k, color='red', linestyle='--', alpha=0.7, label=f'k optimal={optimal_k}')
        axes[1, 1].set_title('Calinski-Harabasz Score')
        axes[1, 1].set_xlabel('Nombre de clusters (k)')
        axes[1, 1].set_ylabel('Calinski-Harabasz Score')
        axes[1, 1].grid(True, alpha=0.3)
        axes[1, 1].legend()
        
        plt.tight_layout()
        plt.savefig('data/elbow_analysis.png', dpi=300, bbox_inches='tight')
        plt.show()
        
        print("✅ Graphiques sauvegardés : data/elbow_analysis.png")
        
    except Exception as e:
        print(f"⚠️ Visualisation non disponible : {e}")
    
    print()

def save_analysis_results(k_range, inertias, silhouette_scores, davies_bouldin_scores, calinski_harabasz_scores, optimal_k, best_metrics):
    """Sauvegarde les résultats de l'analyse"""
    print("💾 SAUVEGARDE DES RÉSULTATS")
    print("-" * 30)
    
    # Créer DataFrame avec les résultats
    results_df = pd.DataFrame({
        'k': k_range,
        'inertia': inertias,
        'silhouette_score': silhouette_scores,
        'davies_bouldin_score': davies_bouldin_scores,
        'calinski_harabasz_score': calinski_harabasz_scores
    })
    
    # Ajouter une colonne pour marquer le k optimal
    results_df['is_optimal'] = results_df['k'] == optimal_k
    
    # Sauvegarder
    results_df.to_csv('data/elbow_analysis_results.csv', index=False)
    
    print(f"✅ Résultats sauvegardés : data/elbow_analysis_results.csv")
    print(f"✅ K optimal : {optimal_k}")
    print()
    
    return results_df

def interpret_results(optimal_k, best_metrics):
    """Interprète les résultats pour le contexte pédagogique"""
    print("🎓 INTERPRÉTATION PÉDAGOGIQUE")
    print("-" * 35)
    
    print(f"📚 CONTEXTE TARL :")
    print(f"   - K optimal déterminé : {optimal_k}")
    print(f"   - Correspond à {optimal_k} parcours pédagogiques")
    print()
    
    if optimal_k == 3:
        print("✅ PARCOURS RECOMMANDÉS (k=3) :")
        print("   - Parcours 1 : Renforcement (élèves en difficulté)")
        print("   - Parcours 2 : Consolidation (niveau standard)")
        print("   - Parcours 3 : Approfondissement (bon niveau)")
    elif optimal_k == 4:
        print("✅ PARCOURS RECOMMANDÉS (k=4) :")
        print("   - Parcours 1 : Remise à niveau (grandes difficultés)")
        print("   - Parcours 2 : Renforcement (difficultés modérées)")
        print("   - Parcours 3 : Consolidation (niveau standard)")
        print("   - Parcours 4 : Approfondissement (bon niveau)")
    else:
        print(f"✅ PARCOURS RECOMMANDÉS (k={optimal_k}) :")
        print(f"   - {optimal_k} parcours adaptés aux profils détectés")
    
    print()
    print("📊 QUALITÉ DU CLUSTERING :")
    silhouette_k, silhouette_score = best_metrics['silhouette']
    print(f"   - Silhouette Score : {silhouette_score:.3f}")
    if silhouette_score > 0.7:
        print("     → Excellent clustering (très cohérent)")
    elif silhouette_score > 0.5:
        print("     → Bon clustering (cohérent)")
    elif silhouette_score > 0.3:
        print("     → Clustering acceptable (structure faible)")
    else:
        print("     → Clustering faible (structure très faible)")
    
    print()

# ============================================================================
# EXÉCUTION PRINCIPALE
# ============================================================================

def main():
    # 1. Charger les données préparées
    features, feature_names = load_prepared_data(INPUT_FILE)
    if features is None:
        return
    
    # 2. Calculer les métriques pour différents k
    inertias, silhouette_scores, davies_bouldin_scores, calinski_harabasz_scores = calculate_elbow_metrics(features, K_RANGE)
    
    # 3. Trouver le point de coude
    elbow_k = find_elbow_point(inertias, K_RANGE)
    
    # 4. Déterminer le k optimal
    optimal_k, best_metrics = find_optimal_k(silhouette_scores, davies_bouldin_scores, calinski_harabasz_scores, K_RANGE)
    
    # 5. Visualiser l'analyse
    visualize_elbow_analysis(K_RANGE, inertias, silhouette_scores, davies_bouldin_scores, calinski_harabasz_scores, optimal_k)
    
    # 6. Sauvegarder les résultats
    results_df = save_analysis_results(K_RANGE, inertias, silhouette_scores, davies_bouldin_scores, calinski_harabasz_scores, optimal_k, best_metrics)
    
    # 7. Interpréter les résultats
    interpret_results(optimal_k, best_metrics)
    
    print("🎯 ÉTAPE 2 TERMINÉE !")
    print("=" * 80)
    print()
    print("📋 RÉSUMÉ :")
    print(f"   ✅ K optimal déterminé : {optimal_k}")
    print(f"   ✅ Méthode du coude appliquée")
    print(f"   ✅ 3 métriques de qualité évaluées")
    print(f"   ✅ Résultats sauvegardés")
    print()
    print("📋 PROCHAINES ÉTAPES :")
    print("   3. Entraînement du modèle K-Means (k=" + str(optimal_k) + ")")
    print("   4. Sauvegarde du modèle")
    print("   5. Validation croisée avec DBSCAN")
    print()
    
    return optimal_k, features, feature_names

if __name__ == "__main__":
    optimal_k, features, feature_names = main()
