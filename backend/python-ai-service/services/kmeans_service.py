# -*- coding: utf-8 -*-
"""
Service K-Means pour clustering TARL
Regroupe les élèves en 3 parcours d'apprentissage
"""

import numpy as np
from sklearn.cluster import KMeans
from sklearn.preprocessing import StandardScaler
from sklearn.metrics import silhouette_score, davies_bouldin_score, calinski_harabasz_score
import logging

logger = logging.getLogger(__name__)


class KMeansClusteringService:
    """
    Service de clustering K-Means pour la plateforme TARL
    """
    
    def __init__(self):
        self.scaler = StandardScaler()
        self.model = None
        self.X_scaled = None
    
    def cluster(self, features, n_clusters=3, random_state=42, n_init=10):
        """
        Effectue le clustering K-Means
        
        Args:
            features: matrice (n_students, n_features) - données élèves
            n_clusters: nombre de clusters (3 pour TARL)
            random_state: seed pour reproductibilité
            n_init: nombre d'initialisations différentes
            
        Returns:
            Dict contenant labels, centroids, et métriques de qualité
        """
        logger.info(f"🔵 K-Means: {features.shape[0]} élèves, {features.shape[1]} features, k={n_clusters}")
        
        # 1. Validation des données
        if features.shape[0] < n_clusters:
            raise ValueError(f"Nombre d'élèves ({features.shape[0]}) < nombre de clusters ({n_clusters})")
        
        # 2. Normalisation (important pour K-Means)
        self.X_scaled = self.scaler.fit_transform(features)
        logger.info("✓ Normalisation terminée (StandardScaler)")
        
        # 3. K-Means avec k-means++ initialization
        self.model = KMeans(
            n_clusters=n_clusters,
            init='k-means++',  # Meilleure initialisation
            n_init=n_init,
            max_iter=300,
            random_state=random_state,
            algorithm='lloyd'
        )
        
        labels = self.model.fit_predict(self.X_scaled)
        logger.info(f"✓ Clustering terminé en {self.model.n_iter_} itérations")
        
        # 4. Métriques de qualité
        metrics = self._calculate_metrics(labels)
        logger.info(f"✓ Silhouette Score: {metrics['silhouetteScore']:.3f}")
        logger.info(f"✓ Davies-Bouldin Index: {metrics['daviesBouldin']:.3f}")
        logger.info(f"✓ Calinski-Harabasz Score: {metrics['calinskiHarabasz']:.1f}")
        
        # 5. Centroïdes (ramener à l'échelle originale)
        centroids_scaled = self.model.cluster_centers_
        centroids_original = self.scaler.inverse_transform(centroids_scaled)
        
        # 6. Statistiques par cluster
        cluster_stats = self._calculate_cluster_stats(features, labels, n_clusters)
        
        # 7. Construire le résultat
        result = {
            'labels': labels.tolist(),
            'centroids': centroids_original.tolist(),
            'silhouetteScore': float(metrics['silhouetteScore']),
            'daviesBouldinIndex': float(metrics['daviesBouldin']),
            'calinskiHarabaszScore': float(metrics['calinskiHarabasz']),
            'inertia': float(self.model.inertia_),
            'nIterations': int(self.model.n_iter_),
            'clusterStats': cluster_stats
        }
        
        logger.info(f"✅ K-Means terminé avec succès - {n_clusters} parcours créés")
        return result
    
    def _calculate_metrics(self, labels):
        """
        Calcule les métriques de qualité du clustering
        
        Returns:
            Dict avec silhouette, davies_bouldin, calinski_harabasz
        """
        # Silhouette Score (-1 à 1, plus élevé = meilleur)
        # Mesure la cohésion intra-cluster et séparation inter-cluster
        silhouette = silhouette_score(self.X_scaled, labels)
        
        # Davies-Bouldin Index (plus bas = meilleur)
        # Mesure la similarité entre clusters
        davies_bouldin = davies_bouldin_score(self.X_scaled, labels)
        
        # Calinski-Harabasz Score (plus élevé = meilleur)
        # Ratio variance inter-cluster / variance intra-cluster
        calinski_harabasz = calinski_harabasz_score(self.X_scaled, labels)
        
        return {
            'silhouetteScore': float(silhouette),
            'daviesBouldin': float(davies_bouldin),
            'calinskiHarabasz': float(calinski_harabasz)
        }
    
    def _calculate_cluster_stats(self, features, labels, n_clusters):
        """
        Calcule statistiques descriptives par cluster
        
        Returns:
            Liste de dictionnaires avec stats par cluster
        """
        stats = []
        
        for i in range(n_clusters):
            mask = labels == i
            cluster_features = features[mask]
            
            if len(cluster_features) == 0:
                logger.warning(f"⚠️ Cluster {i} est vide !")
                continue
            
            # Statistiques basées sur les 12 features
            # [0]=score_global, [6]=avg_time, [8]=questions_non_repondues, [9]=taux_abandon
            stats.append({
                'clusterId': int(i),
                'size': int(np.sum(mask)),
                'avgScore': float(np.mean(cluster_features[:, 0])) if cluster_features.shape[1] > 0 else 0.0,
                'avgTime': float(np.mean(cluster_features[:, 6])) if cluster_features.shape[1] > 6 else 0.0,
                'avgQuestionsNonRepondues': float(np.mean(cluster_features[:, 8])) if cluster_features.shape[1] > 8 else 0.0,
                'avgTauxAbandon': float(np.mean(cluster_features[:, 9])) if cluster_features.shape[1] > 9 else 0.0,
                'avgErrors': {
                    'obj1': float(np.mean(cluster_features[:, 1])) if cluster_features.shape[1] > 1 else 0.0,
                    'obj2': float(np.mean(cluster_features[:, 2])) if cluster_features.shape[1] > 2 else 0.0,
                    'obj3': float(np.mean(cluster_features[:, 3])) if cluster_features.shape[1] > 3 else 0.0,
                    'obj4': float(np.mean(cluster_features[:, 4])) if cluster_features.shape[1] > 4 else 0.0,
                    'obj5': float(np.mean(cluster_features[:, 5])) if cluster_features.shape[1] > 5 else 0.0
                }
            })
        
        return stats
    
    def find_optimal_k(self, features, k_range=(2, 7)):
        """
        Méthode du coude pour trouver le k optimal
        Teste différentes valeurs de k et calcule inertie + silhouette
        
        Args:
            features: matrice des données
            k_range: tuple (min_k, max_k) à tester
            
        Returns:
            Dict avec k_values, inertias, silhouette_scores
        """
        logger.info(f"🔍 Recherche k optimal entre {k_range[0]} et {k_range[1]}")
        
        self.X_scaled = self.scaler.fit_transform(features)
        
        results = {
            'k_values': [],
            'inertias': [],
            'silhouette_scores': []
        }
        
        for k in range(k_range[0], k_range[1] + 1):
            kmeans = KMeans(n_clusters=k, init='k-means++', n_init=10, random_state=42)
            labels = kmeans.fit_predict(self.X_scaled)
            
            results['k_values'].append(k)
            results['inertias'].append(float(kmeans.inertia_))
            
            # Silhouette score (pas calculable pour k=1)
            if k > 1:
                silhouette = silhouette_score(self.X_scaled, labels)
                results['silhouette_scores'].append(float(silhouette))
            else:
                results['silhouette_scores'].append(0.0)
            
            logger.info(f"  k={k}: inertia={kmeans.inertia_:.2f}, silhouette={results['silhouette_scores'][-1]:.3f}")
        
        logger.info(f"✅ Méthode du coude terminée")
        return results

