#!/usr/bin/env python3
# -*- coding: utf-8 -*-
"""
CHOIX DU NOMBRE OPTIMAL DE CLUSTERS (k)
========================================

Utilise 4 méthodes pour déterminer k optimal :
1. Elbow Method (Méthode du coude)
2. Silhouette Score
3. Davies-Bouldin Index
4. Calinski-Harabasz Index

Teste k de 2 à 10 et recommande le meilleur k.
"""

import pandas as pd
import numpy as np
import matplotlib
matplotlib.use('Agg')  # Backend non-interactif
import matplotlib.pyplot as plt
from sklearn.cluster import KMeans
from sklearn.metrics import silhouette_score, davies_bouldin_score, calinski_harabasz_score
import warnings
warnings.filterwarnings('ignore')

print("=" * 80)
print(" 🔍 CHOIX DU NOMBRE OPTIMAL DE CLUSTERS (k)")
print("=" * 80)
print()

# ============================================================================
# CONFIGURATION
# ============================================================================

INPUT_FILE = 'data/features_prepared_5000.csv'
K_RANGE = range(2, 11)  # Tester k de 2 à 10
RANDOM_STATE = 42

# ============================================================================
# CHARGEMENT DES DONNÉES
# ============================================================================

def load_data():
    """Charge les features normalisées"""
    print("📂 CHARGEMENT DES DONNÉES")
    print("-" * 30)
    
    try:
        df = pd.read_csv(INPUT_FILE)
        
        # Séparer features (sans student_id)
        features = df.drop('student_id', axis=1).values
        feature_names = df.drop('student_id', axis=1).columns.tolist()
        
        print(f"✅ Données chargées : {features.shape[0]} élèves")
        print(f"✅ Features : {features.shape[1]} dimensions")
        print()
        
        return features, feature_names
        
    except FileNotFoundError:
        print(f"❌ Erreur : Fichier {INPUT_FILE} non trouvé")
        print("💡 Exécutez d'abord analyse_exploratoire_et_preparation.py")
        return None, None

# ============================================================================
# 1. ELBOW METHOD (MÉTHODE DU COUDE)
# ============================================================================

def elbow_method(features, k_range):
    """Calcule l'inertie pour différentes valeurs de k"""
    print("📉 1. ELBOW METHOD (MÉTHODE DU COUDE)")
    print("-" * 45)
    
    inertias = []
    
    for k in k_range:
        print(f"   Calcul pour k={k}...", end=" ")
        kmeans = KMeans(n_clusters=k, init='k-means++', n_init=10, 
                       max_iter=300, random_state=RANDOM_STATE)
        kmeans.fit(features)
        inertias.append(kmeans.inertia_)
        print(f"Inertie = {kmeans.inertia_:.1f}")
    
    print()
    print("📊 RÉSULTATS ELBOW METHOD :")
    for k, inertia in zip(k_range, inertias):
        print(f"   k={k:2d} → Inertie = {inertia:10.1f}")
    
    # Trouver le coude (point de changement maximal)
    # Calculer la dérivée seconde
    if len(inertias) >= 3:
        diffs = np.diff(inertias)
        second_diffs = np.diff(diffs)
        elbow_idx = np.argmax(np.abs(second_diffs)) + 2
        elbow_k = list(k_range)[elbow_idx]
        print(f"\n   🎯 COUDE DÉTECTÉ : k = {elbow_k}")
    else:
        elbow_k = 3
        print(f"\n   🎯 COUDE ESTIMÉ : k = {elbow_k}")
    
    print()
    
    return inertias, elbow_k

# ============================================================================
# 2. SILHOUETTE SCORE
# ============================================================================

def silhouette_analysis(features, k_range):
    """Calcule le Silhouette Score pour différentes valeurs de k"""
    print("🎯 2. SILHOUETTE SCORE")
    print("-" * 25)
    
    silhouette_scores = []
    
    for k in k_range:
        print(f"   Calcul pour k={k}...", end=" ")
        kmeans = KMeans(n_clusters=k, init='k-means++', n_init=10, 
                       max_iter=300, random_state=RANDOM_STATE)
        labels = kmeans.fit_predict(features)
        score = silhouette_score(features, labels)
        silhouette_scores.append(score)
        print(f"Silhouette = {score:.3f}")
    
    print()
    print("📊 RÉSULTATS SILHOUETTE :")
    for k, score in zip(k_range, silhouette_scores):
        interpretation = ""
        if score > 0.7:
            interpretation = "⭐ Excellent"
        elif score > 0.5:
            interpretation = "✅ Bon"
        elif score > 0.3:
            interpretation = "⚠️ Acceptable"
        else:
            interpretation = "❌ Faible"
        print(f"   k={k:2d} → Silhouette = {score:.3f} {interpretation}")
    
    # Trouver le k avec le meilleur Silhouette
    best_idx = np.argmax(silhouette_scores)
    best_k = list(k_range)[best_idx]
    best_score = silhouette_scores[best_idx]
    
    print(f"\n   🎯 MEILLEUR k : {best_k} (Silhouette = {best_score:.3f})")
    print()
    
    return silhouette_scores, best_k

# ============================================================================
# 3. DAVIES-BOULDIN INDEX
# ============================================================================

def davies_bouldin_analysis(features, k_range):
    """Calcule le Davies-Bouldin Index pour différentes valeurs de k"""
    print("🔍 3. DAVIES-BOULDIN INDEX")
    print("-" * 30)
    
    db_scores = []
    
    for k in k_range:
        print(f"   Calcul pour k={k}...", end=" ")
        kmeans = KMeans(n_clusters=k, init='k-means++', n_init=10, 
                       max_iter=300, random_state=RANDOM_STATE)
        labels = kmeans.fit_predict(features)
        score = davies_bouldin_score(features, labels)
        db_scores.append(score)
        print(f"DB = {score:.3f}")
    
    print()
    print("📊 RÉSULTATS DAVIES-BOULDIN :")
    for k, score in zip(k_range, db_scores):
        interpretation = ""
        if score < 1.0:
            interpretation = "⭐ Excellente séparation"
        elif score < 2.0:
            interpretation = "✅ Bonne séparation"
        else:
            interpretation = "⚠️ Séparation modérée"
        print(f"   k={k:2d} → DB = {score:.3f} {interpretation}")
    
    # Trouver le k avec le meilleur DB (le plus bas)
    best_idx = np.argmin(db_scores)
    best_k = list(k_range)[best_idx]
    best_score = db_scores[best_idx]
    
    print(f"\n   🎯 MEILLEUR k : {best_k} (DB = {best_score:.3f})")
    print()
    
    return db_scores, best_k

# ============================================================================
# 4. CALINSKI-HARABASZ INDEX
# ============================================================================

def calinski_harabasz_analysis(features, k_range):
    """Calcule le Calinski-Harabasz Index pour différentes valeurs de k"""
    print("📈 4. CALINSKI-HARABASZ INDEX")
    print("-" * 35)
    
    ch_scores = []
    
    for k in k_range:
        print(f"   Calcul pour k={k}...", end=" ")
        kmeans = KMeans(n_clusters=k, init='k-means++', n_init=10, 
                       max_iter=300, random_state=RANDOM_STATE)
        labels = kmeans.fit_predict(features)
        score = calinski_harabasz_score(features, labels)
        ch_scores.append(score)
        print(f"CH = {score:.1f}")
    
    print()
    print("📊 RÉSULTATS CALINSKI-HARABASZ :")
    for k, score in zip(k_range, ch_scores):
        print(f"   k={k:2d} → CH = {score:8.1f}")
    
    # Trouver le k avec le meilleur CH (le plus haut)
    best_idx = np.argmax(ch_scores)
    best_k = list(k_range)[best_idx]
    best_score = ch_scores[best_idx]
    
    print(f"\n   🎯 MEILLEUR k : {best_k} (CH = {best_score:.1f})")
    print()
    
    return ch_scores, best_k

# ============================================================================
# VISUALISATION DES RÉSULTATS
# ============================================================================

def visualize_results(k_range, inertias, silhouette_scores, db_scores, ch_scores,
                     elbow_k, silhouette_k, db_k, ch_k):
    """Crée des visualisations pour les 4 méthodes"""
    print("📊 CRÉATION DES VISUALISATIONS")
    print("-" * 35)
    
    fig, axes = plt.subplots(2, 2, figsize=(16, 12))
    k_list = list(k_range)
    
    # 1. Elbow Method
    ax1 = axes[0, 0]
    ax1.plot(k_list, inertias, 'bo-', linewidth=2, markersize=8)
    ax1.axvline(x=elbow_k, color='red', linestyle='--', linewidth=2, label=f'Coude: k={elbow_k}')
    ax1.set_xlabel('Nombre de clusters (k)', fontsize=12, fontweight='bold')
    ax1.set_ylabel('Inertie', fontsize=12, fontweight='bold')
    ax1.set_title('1. Méthode du Coude (Elbow Method)', fontsize=14, fontweight='bold')
    ax1.grid(True, alpha=0.3)
    ax1.legend(fontsize=10)
    ax1.set_xticks(k_list)
    
    # 2. Silhouette Score
    ax2 = axes[0, 1]
    ax2.plot(k_list, silhouette_scores, 'go-', linewidth=2, markersize=8)
    ax2.axvline(x=silhouette_k, color='red', linestyle='--', linewidth=2, 
                label=f'Meilleur: k={silhouette_k}')
    ax2.axhline(y=0.5, color='orange', linestyle=':', linewidth=1, label='Seuil bon (0.5)')
    ax2.set_xlabel('Nombre de clusters (k)', fontsize=12, fontweight='bold')
    ax2.set_ylabel('Silhouette Score', fontsize=12, fontweight='bold')
    ax2.set_title('2. Silhouette Score (maximiser)', fontsize=14, fontweight='bold')
    ax2.grid(True, alpha=0.3)
    ax2.legend(fontsize=10)
    ax2.set_xticks(k_list)
    
    # 3. Davies-Bouldin Index
    ax3 = axes[1, 0]
    ax3.plot(k_list, db_scores, 'ro-', linewidth=2, markersize=8)
    ax3.axvline(x=db_k, color='red', linestyle='--', linewidth=2, 
                label=f'Meilleur: k={db_k}')
    ax3.axhline(y=1.0, color='orange', linestyle=':', linewidth=1, label='Seuil excellent (1.0)')
    ax3.set_xlabel('Nombre de clusters (k)', fontsize=12, fontweight='bold')
    ax3.set_ylabel('Davies-Bouldin Index', fontsize=12, fontweight='bold')
    ax3.set_title('3. Davies-Bouldin Index (minimiser)', fontsize=14, fontweight='bold')
    ax3.grid(True, alpha=0.3)
    ax3.legend(fontsize=10)
    ax3.set_xticks(k_list)
    
    # 4. Calinski-Harabasz Index
    ax4 = axes[1, 1]
    ax4.plot(k_list, ch_scores, 'mo-', linewidth=2, markersize=8)
    ax4.axvline(x=ch_k, color='red', linestyle='--', linewidth=2, 
                label=f'Meilleur: k={ch_k}')
    ax4.set_xlabel('Nombre de clusters (k)', fontsize=12, fontweight='bold')
    ax4.set_ylabel('Calinski-Harabasz Index', fontsize=12, fontweight='bold')
    ax4.set_title('4. Calinski-Harabasz Index (maximiser)', fontsize=14, fontweight='bold')
    ax4.grid(True, alpha=0.3)
    ax4.legend(fontsize=10)
    ax4.set_xticks(k_list)
    
    plt.tight_layout()
    
    # Sauvegarder
    output_path = 'data/choix_clusters_4_methodes_5000.png'
    plt.savefig(output_path, dpi=300, bbox_inches='tight')
    print(f"✅ Visualisations sauvegardées : {output_path}")
    plt.close()
    
    print()

# ============================================================================
# ANALYSE DU CONSENSUS
# ============================================================================

def analyze_consensus(k_range, inertias, silhouette_scores, db_scores, ch_scores,
                      elbow_k, silhouette_k, db_k, ch_k):
    """Analyse le consensus entre les 4 méthodes"""
    print("⚖️ ANALYSE DU CONSENSUS")
    print("-" * 25)
    
    print("📊 RECOMMANDATIONS PAR MÉTHODE :")
    print(f"   1. Elbow Method         → k = {elbow_k}")
    print(f"   2. Silhouette Score     → k = {silhouette_k}")
    print(f"   3. Davies-Bouldin       → k = {db_k}")
    print(f"   4. Calinski-Harabasz    → k = {ch_k}")
    print()
    
    # Compter les votes pour chaque k
    votes = {}
    for k in [elbow_k, silhouette_k, db_k, ch_k]:
        votes[k] = votes.get(k, 0) + 1
    
    print("🗳️ VOTES PAR VALEUR DE k :")
    for k in sorted(votes.keys()):
        print(f"   k = {k} : {votes[k]} vote(s) {'⭐' * votes[k]}")
    
    # k avec le plus de votes
    consensus_k = max(votes, key=votes.get)
    print(f"\n   🎯 CONSENSUS : k = {consensus_k} ({votes[consensus_k]} votes)")
    print()
    
    # Analyse pour k=3 (besoin TARL)
    print("🎓 ANALYSE POUR k=3 (BESOIN TARL) :")
    k3_idx = list(k_range).index(3)
    k3_silhouette = silhouette_scores[k3_idx]
    k3_db = db_scores[k3_idx]
    k3_ch = ch_scores[k3_idx]
    k3_inertia = inertias[k3_idx]
    
    print(f"   - Silhouette     : {k3_silhouette:.3f}", end="")
    if k3_silhouette > 0.5:
        print(" ✅ BON")
    elif k3_silhouette > 0.3:
        print(" ⚠️ ACCEPTABLE")
    else:
        print(" ❌ FAIBLE")
    
    print(f"   - Davies-Bouldin : {k3_db:.3f}", end="")
    if k3_db < 1.0:
        print(" ✅ EXCELLENT")
    elif k3_db < 2.0:
        print(" ✅ BON")
    else:
        print(" ⚠️ MOYEN")
    
    print(f"   - Calinski-Harabasz : {k3_ch:.1f}")
    print(f"   - Inertie        : {k3_inertia:.1f}")
    print()
    
    return consensus_k, votes

# ============================================================================
# RECOMMANDATION FINALE
# ============================================================================

def final_recommendation(consensus_k, votes, silhouette_scores, k_range):
    """Fournit la recommandation finale"""
    print("💡 RECOMMANDATION FINALE")
    print("-" * 25)
    
    k3_idx = list(k_range).index(3)
    k3_silhouette = silhouette_scores[k3_idx]
    
    if consensus_k == 3:
        print("✅ RECOMMANDATION : k = 3")
        print("   Justification :")
        print("   - Consensus des 4 méthodes")
        print("   - Adapté au besoin TARL (3 parcours)")
        print(f"   - Silhouette acceptable ({k3_silhouette:.3f})")
        final_k = 3
        
    elif k3_silhouette > 0.4:
        print("✅ RECOMMANDATION : k = 3")
        print("   Justification :")
        print(f"   - Consensus suggère k={consensus_k}")
        print(f"   - MAIS k=3 a des métriques acceptables (Silhouette={k3_silhouette:.3f})")
        print("   - Besoin pédagogique TARL (3 parcours)")
        print("   - Interprétabilité pour enseignants")
        final_k = 3
        
    else:
        print(f"⚠️ RECOMMANDATION : k = {consensus_k}")
        print("   Justification :")
        print(f"   - Consensus des méthodes : k={consensus_k}")
        print(f"   - k=3 a des métriques trop faibles (Silhouette={k3_silhouette:.3f})")
        print("   - Considérer ajustement du besoin pédagogique")
        final_k = consensus_k
    
    print()
    
    return final_k

# ============================================================================
# SAUVEGARDE DES RÉSULTATS
# ============================================================================

def save_results(k_range, inertias, silhouette_scores, db_scores, ch_scores, final_k):
    """Sauvegarde les résultats"""
    print("💾 SAUVEGARDE DES RÉSULTATS")
    print("-" * 30)
    
    # Créer DataFrame des résultats
    results_df = pd.DataFrame({
        'k': list(k_range),
        'inertia': inertias,
        'silhouette_score': silhouette_scores,
        'davies_bouldin_score': db_scores,
        'calinski_harabasz_score': ch_scores,
        'is_optimal': [k == final_k for k in k_range]
    })
    
    # Sauvegarder
    output_file = 'data/choix_clusters_results_5000.csv'
    results_df.to_csv(output_file, index=False)
    print(f"✅ Résultats sauvegardés : {output_file}")
    
    # Créer résumé JSON
    import json
    summary = {
        'final_recommendation': final_k,
        'n_students': 5000,
        'n_features': 26,
        'k_tested': list(k_range),
        'best_k_by_method': {
            'elbow': int(results_df.loc[results_df['inertia'].idxmin(), 'k']),
            'silhouette': int(results_df.loc[results_df['silhouette_score'].idxmax(), 'k']),
            'davies_bouldin': int(results_df.loc[results_df['davies_bouldin_score'].idxmin(), 'k']),
            'calinski_harabasz': int(results_df.loc[results_df['calinski_harabasz_score'].idxmax(), 'k'])
        },
        'k3_metrics': {
            'silhouette': float(results_df.loc[results_df['k'] == 3, 'silhouette_score'].values[0]),
            'davies_bouldin': float(results_df.loc[results_df['k'] == 3, 'davies_bouldin_score'].values[0]),
            'calinski_harabasz': float(results_df.loc[results_df['k'] == 3, 'calinski_harabasz_score'].values[0]),
            'inertia': float(results_df.loc[results_df['k'] == 3, 'inertia'].values[0])
        }
    }
    
    summary_file = 'data/choix_clusters_summary_5000.json'
    with open(summary_file, 'w', encoding='utf-8') as f:
        json.dump(summary, f, indent=2, ensure_ascii=False)
    print(f"✅ Résumé sauvegardé : {summary_file}")
    print()

# ============================================================================
# EXÉCUTION PRINCIPALE
# ============================================================================

def main():
    # Charger les données
    features, feature_names = load_data()
    if features is None:
        return
    
    print(f"🎯 TEST DE k = {K_RANGE.start} à {K_RANGE.stop - 1}")
    print(f"📊 Nombre d'élèves : {len(features)}")
    print(f"📊 Nombre de features : {len(feature_names)}")
    print()
    
    # 1. Elbow Method
    inertias, elbow_k = elbow_method(features, K_RANGE)
    
    # 2. Silhouette Score
    silhouette_scores, silhouette_k = silhouette_analysis(features, K_RANGE)
    
    # 3. Davies-Bouldin Index
    db_scores, db_k = davies_bouldin_analysis(features, K_RANGE)
    
    # 4. Calinski-Harabasz Index
    ch_scores, ch_k = calinski_harabasz_analysis(features, K_RANGE)
    
    # Visualisations
    visualize_results(K_RANGE, inertias, silhouette_scores, db_scores, ch_scores,
                     elbow_k, silhouette_k, db_k, ch_k)
    
    # Analyse du consensus
    consensus_k, votes = analyze_consensus(K_RANGE, inertias, silhouette_scores, 
                                          db_scores, ch_scores,
                                          elbow_k, silhouette_k, db_k, ch_k)
    
    # Recommandation finale
    final_k = final_recommendation(consensus_k, votes, silhouette_scores, K_RANGE)
    
    # Sauvegarde
    save_results(K_RANGE, inertias, silhouette_scores, db_scores, ch_scores, final_k)
    
    print("🎯 CHOIX DU NOMBRE DE CLUSTERS TERMINÉ !")
    print("=" * 80)
    print()
    print("📋 RÉSUMÉ :")
    print(f"   ✅ 4 méthodes appliquées")
    print(f"   ✅ k testé de {K_RANGE.start} à {K_RANGE.stop - 1}")
    print(f"   ✅ Recommandation finale : k = {final_k}")
    print(f"   ✅ Résultats et visualisations sauvegardés")
    print()
    print("📋 PROCHAINES ÉTAPES :")
    print(f"   • Entraîner K-Means avec k = {final_k}")
    print("   • Analyser les clusters obtenus")
    print("   • Validation croisée avec DBSCAN")
    print()
    
    return final_k

if __name__ == "__main__":
    final_k = main()
