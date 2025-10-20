#!/usr/bin/env python3
# -*- coding: utf-8 -*-
"""
Script d'exemple : Entraînement K-Means avec données simulées
Démontre le processus complet d'entraînement, sauvegarde et réutilisation
"""

import numpy as np
from services.model_training_service import ModelTrainingService
from services.kmeans_service import KMeansClusteringService

print("=" * 80)
print(" 🎓 EXEMPLE COMPLET D'ENTRAÎNEMENT K-MEANS POUR TARL")
print("=" * 80)
print()

# ============================================================================
# ÉTAPE 1 : GÉNÉRATION DE DONNÉES D'ENTRAÎNEMENT
# ============================================================================

print("📊 ÉTAPE 1 : Génération données d'entraînement")
print("-" * 80)

# Simuler données historiques (200 élèves CE6 maths)
np.random.seed(42)

# Cluster 0 : Difficultés calcul (70 élèves)
cluster_0 = np.random.normal(
    [58, 35, 70, 25, 30, 20, 45, 40, 35, 25, 30, 58, 1, 3, 15, 0.6, 1],  # Moyennes (17 features)
    [10, 8, 12, 8, 10, 5, 8, 10, 9, 7, 8, 10, 0.5, 1.5, 5, 0.15, 0.3],  # Écarts-types
    (70, 17)
)

# Cluster 1 : Niveau standard (80 élèves)
cluster_1 = np.random.normal(
    [73, 18, 28, 22, 25, 15, 20, 18, 22, 25, 20, 47, 2, 1, 6, 0.72, 0],
    [8, 6, 8, 6, 7, 4, 6, 5, 7, 6, 5, 8, 0.4, 0.8, 4, 0.12, 0.3],
    (80, 17)
)

# Cluster 2 : Bon niveau (50 élèves)
cluster_2 = np.random.normal(
    [86, 8, 12, 10, 12, 8, 5, 8, 10, 12, 8, 38, 2.5, 0.5, 3, 0.83, 2],
    [6, 4, 5, 4, 5, 3, 3, 4, 5, 4, 3, 6, 0.3, 0.5, 2, 0.1, 0.3],
    (50, 17)
)

# Combiner
features_train = np.vstack([cluster_0, cluster_1, cluster_2])

print(f"✅ {features_train.shape[0]} élèves générés")
print(f"   - Cluster 0 (difficultés): 70 élèves")
print(f"   - Cluster 1 (standard): 80 élèves")
print(f"   - Cluster 2 (bon): 50 élèves")
print(f"   - Features: {features_train.shape[1]} dimensions (10 objectifs + 7 autres)")
print()

# ============================================================================
# ÉTAPE 2 : ENTRAÎNEMENT DU MODÈLE
# ============================================================================

print("🎓 ÉTAPE 2 : Entraînement du modèle K-Means")
print("-" * 80)

trainer = ModelTrainingService()

result_training = trainer.train_and_save(
    features=features_train,
    n_clusters=3,
    model_name='kmeans_ce6_maths_demo',
    metadata={
        'subject': 'maths',
        'level': 'CE6',
        'academic_year': '2024-2025',
        'school': 'École Fakih Abdessalam Ezzahraoui',
        'description': 'Modèle de démonstration CE6 maths avec données simulées',
        'data_source': 'Simulation (200 élèves)'
    }
)

print(f"✅ Modèle entraîné et sauvegardé")
print(f"   Chemin : {result_training['model_path']}")
print()
print("📊 MÉTRIQUES D'ENTRAÎNEMENT :")
metrics = result_training['training_info']['metrics']
print(f"   - Silhouette Score    : {metrics['silhouetteScore']:.3f} (cohésion clusters)")
print(f"   - Davies-Bouldin Index: {metrics['daviesBouldinIndex']:.3f} (séparation)")
print(f"   - Calinski-Harabasz   : {metrics['calinskiHarabaszScore']:.1f} (variance)")
print(f"   - Inertie             : {metrics['inertia']:.1f}")
print()

# ============================================================================
# ÉTAPE 3 : VÉRIFICATION MODÈLE SAUVEGARDÉ
# ============================================================================

print("🔍 ÉTAPE 3 : Vérification modèle sauvegardé")
print("-" * 80)

models_list = trainer.list_saved_models()
print(f"✅ {len(models_list)} modèle(s) trouvé(s) :")
for i, model_info in enumerate(models_list, 1):
    print(f"\n   Modèle {i} :")
    print(f"   - Nom : {model_info.get('model_name')}")
    print(f"   - Entraîné le : {model_info.get('trained_at')}")
    print(f"   - Échantillons : {model_info.get('n_training_samples')}")
    print(f"   - Silhouette : {model_info.get('metrics', {}).get('silhouetteScore', 'N/A'):.3f}")
print()

# ============================================================================
# ÉTAPE 4 : UTILISATION DU MODÈLE (PRÉDICTION SUR NOUVELLES DONNÉES)
# ============================================================================

print("🔮 ÉTAPE 4 : Prédiction sur nouvelle classe")
print("-" * 80)

# Simuler nouvelle classe (25 élèves)
np.random.seed(123)
features_new_class = np.random.rand(25, 17) * 100  # 17 features maintenant
# Ajuster pour réalisme
features_new_class[:, 0] = np.random.uniform(45, 92, 25)  # Scores 45-92

print(f"📝 Nouvelle classe : {features_new_class.shape[0]} élèves")

# Prédire avec modèle sauvegardé
result_pred = trainer.predict_with_saved_model(
    features=features_new_class,
    model_name='kmeans_ce6_maths_demo',
    version='latest'
)

print(f"✅ Prédiction terminée")
print(f"   Labels: {result_pred['labels']}")
print(f"   Confiance moyenne: {np.mean(result_pred['confidence_scores']):.2f}")
print(f"   Modèle utilisé entraîné le: {result_pred['model_used']['trained_at']}")
print()

# Compter répartition
unique, counts = np.unique(result_pred['labels'], return_counts=True)
print("📊 RÉPARTITION DES ÉLÈVES :")
for cluster_id, count in zip(unique, counts):
    print(f"   - Parcours {cluster_id + 1}: {count} élèves ({count/25*100:.1f}%)")
print()

# ============================================================================
# ÉTAPE 5 : COMPARAISON AVEC CLUSTERING ADAPTATIF
# ============================================================================

print("🔍 ÉTAPE 5 : Comparaison modèle sauvegardé vs clustering adaptatif")
print("-" * 80)

# Faire clustering adaptatif sur même classe
kmeans_service = KMeansClusteringService()
result_adaptive = kmeans_service.cluster(features_new_class, n_clusters=3)
labels_adaptive = np.array(result_adaptive['labels'])

print(f"✅ Clustering adaptatif terminé")
print(f"   Silhouette: {result_adaptive['silhouetteScore']:.3f}")
print()

# Comparer les deux approches
comparison = trainer.compare_with_reference(
    features=features_new_class,
    labels_new=labels_adaptive,
    model_name='kmeans_ce6_maths_demo'
)

print("📊 COMPARAISON :")
print(f"   - ARI (Adjusted Rand Index): {comparison['adjustedRandIndex']:.3f}")
print(f"   - NMI (Mutual Information) : {comparison['normalizedMutualInfo']:.3f}")
print(f"   - Interprétation : {comparison['interpretation']}")
print(f"   - Recommandation : {comparison['recommendation']}")
print()

# ============================================================================
# CONCLUSION
# ============================================================================

print("=" * 80)
print(" ✅ EXEMPLE COMPLET TERMINÉ")
print("=" * 80)
print()
print("📝 RÉSUMÉ :")
print(f"   1. Modèle entraîné sur 200 élèves")
print(f"   2. Modèle sauvegardé : {result_training['model_path']}")
print(f"   3. Prédiction sur 25 nouveaux élèves : Réussie")
print(f"   4. Comparaison avec adaptatif : ARI = {comparison['adjustedRandIndex']:.2f}")
print()
print("💡 NEXT STEPS :")
print("   - Utiliser ce modèle pour classes futures CE6 maths")
print("   - Ou faire clustering adaptatif si population différente")
print("   - Réentraîner trimestriellement avec nouvelles données")
print()
print("🎉 FIN DE LA DÉMONSTRATION")
print("=" * 80)


