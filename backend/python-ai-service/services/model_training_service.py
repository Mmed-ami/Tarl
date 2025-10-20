# -*- coding: utf-8 -*-
"""
Service d'entraînement et sauvegarde de modèles K-Means
Permet d'entraîner un modèle une fois et de le réutiliser
"""

import numpy as np
from sklearn.cluster import KMeans
from sklearn.preprocessing import StandardScaler
from sklearn.metrics import silhouette_score, davies_bouldin_score, calinski_harabasz_score
import joblib
import logging
import os
from datetime import datetime
import json

logger = logging.getLogger(__name__)


class ModelTrainingService:
    """
    Service pour entraîner, sauvegarder et charger des modèles K-Means
    """
    
    def __init__(self, models_dir='models/saved_models'):
        self.models_dir = models_dir
        os.makedirs(models_dir, exist_ok=True)
    
    def train_and_save(self, features, n_clusters=3, model_name='kmeans_tarl', metadata=None):
        """
        Entraîne un modèle K-Means et le sauvegarde
        
        Args:
            features: matrice (n_students, n_features) - données d'entraînement
            n_clusters: nombre de clusters
            model_name: nom du modèle à sauvegarder
            metadata: dict avec infos supplémentaires (subject, level, date, etc.)
            
        Returns:
            Dict avec résultats entraînement + chemin sauvegarde
        """
        logger.info(f"🔵 ENTRAÎNEMENT : {features.shape[0]} élèves, {features.shape[1]} features, k={n_clusters}")
        
        # 1. Créer et ajuster le scaler
        scaler = StandardScaler()
        X_scaled = scaler.fit_transform(features)
        logger.info("✓ Normalisation terminée (StandardScaler entraîné)")
        
        # 2. Entraîner K-Means
        model = KMeans(
            n_clusters=n_clusters,
            init='k-means++',
            n_init=20,  # Plus d'initialisations pour modèle de référence
            max_iter=500,
            random_state=42,
            algorithm='lloyd'
        )
        
        model.fit(X_scaled)
        labels = model.labels_
        logger.info(f"✓ K-Means entraîné en {model.n_iter_} itérations")
        
        # 3. Calculer métriques sur données d'entraînement
        metrics = {
            'silhouetteScore': float(silhouette_score(X_scaled, labels)),
            'daviesBouldinIndex': float(davies_bouldin_score(X_scaled, labels)),
            'calinskiHarabaszScore': float(calinski_harabasz_score(X_scaled, labels)),
            'inertia': float(model.inertia_)
        }
        
        logger.info(f"✓ Silhouette: {metrics['silhouetteScore']:.3f}")
        logger.info(f"✓ Davies-Bouldin: {metrics['daviesBouldinIndex']:.3f}")
        logger.info(f"✓ Calinski-Harabasz: {metrics['calinskiHarabaszScore']:.1f}")
        
        # 4. Préparer métadonnées
        training_info = {
            'model_name': model_name,
            'n_clusters': n_clusters,
            'n_features': features.shape[1],
            'n_training_samples': features.shape[0],
            'trained_at': datetime.now().isoformat(),
            'metrics': metrics,
            'model_params': {
                'init': 'k-means++',
                'n_init': 20,
                'max_iter': 500,
                'random_state': 42
            }
        }
        
        # Ajouter métadonnées utilisateur
        if metadata:
            training_info.update(metadata)
        
        # 5. Sauvegarder modèle + scaler + métadonnées
        timestamp = datetime.now().strftime('%Y%m%d_%H%M%S')
        base_path = os.path.join(self.models_dir, f"{model_name}_{timestamp}")
        
        model_path = f"{base_path}_model.pkl"
        scaler_path = f"{base_path}_scaler.pkl"
        metadata_path = f"{base_path}_metadata.json"
        
        joblib.dump(model, model_path)
        joblib.dump(scaler, scaler_path)
        
        with open(metadata_path, 'w', encoding='utf-8') as f:
            json.dump(training_info, f, indent=2, ensure_ascii=False)
        
        logger.info(f"💾 Modèle sauvegardé : {model_path}")
        logger.info(f"💾 Scaler sauvegardé : {scaler_path}")
        logger.info(f"💾 Métadonnées sauvegardées : {metadata_path}")
        
        # 6. Sauvegarder aussi comme "latest" (dernier modèle)
        latest_model_path = os.path.join(self.models_dir, f"{model_name}_latest_model.pkl")
        latest_scaler_path = os.path.join(self.models_dir, f"{model_name}_latest_scaler.pkl")
        latest_metadata_path = os.path.join(self.models_dir, f"{model_name}_latest_metadata.json")
        
        joblib.dump(model, latest_model_path)
        joblib.dump(scaler, latest_scaler_path)
        with open(latest_metadata_path, 'w', encoding='utf-8') as f:
            json.dump(training_info, f, indent=2, ensure_ascii=False)
        
        logger.info(f"✅ Modèle aussi sauvegardé comme 'latest'")
        
        # 7. Retourner résultats
        return {
            'success': True,
            'model_path': model_path,
            'scaler_path': scaler_path,
            'metadata_path': metadata_path,
            'training_info': training_info,
            'labels': labels.tolist(),
            'centroids': scaler.inverse_transform(model.cluster_centers_).tolist()
        }
    
    def load_model(self, model_name='kmeans_tarl', version='latest'):
        """
        Charge un modèle sauvegardé
        
        Args:
            model_name: nom du modèle
            version: 'latest' ou timestamp spécifique
            
        Returns:
            Tuple (model, scaler, metadata)
        """
        logger.info(f"📂 Chargement modèle : {model_name} (version: {version})")
        
        if version == 'latest':
            model_path = os.path.join(self.models_dir, f"{model_name}_latest_model.pkl")
            scaler_path = os.path.join(self.models_dir, f"{model_name}_latest_scaler.pkl")
            metadata_path = os.path.join(self.models_dir, f"{model_name}_latest_metadata.json")
        else:
            base_path = os.path.join(self.models_dir, f"{model_name}_{version}")
            model_path = f"{base_path}_model.pkl"
            scaler_path = f"{base_path}_scaler.pkl"
            metadata_path = f"{base_path}_metadata.json"
        
        # Vérifier que les fichiers existent
        if not os.path.exists(model_path):
            raise FileNotFoundError(f"Modèle non trouvé : {model_path}")
        
        # Charger
        model = joblib.load(model_path)
        scaler = joblib.load(scaler_path)
        
        with open(metadata_path, 'r', encoding='utf-8') as f:
            metadata = json.load(f)
        
        logger.info(f"✅ Modèle chargé : {metadata.get('model_name')}")
        logger.info(f"   Entraîné le : {metadata.get('trained_at')}")
        logger.info(f"   Silhouette : {metadata.get('metrics', {}).get('silhouetteScore', 'N/A')}")
        
        return model, scaler, metadata
    
    def predict_with_saved_model(self, features, model_name='kmeans_tarl', version='latest'):
        """
        Utilise un modèle sauvegardé pour prédire
        
        Args:
            features: matrice (n_students, n_features) - nouvelles données
            model_name: nom du modèle
            version: version à utiliser
            
        Returns:
            Dict avec prédictions + infos modèle
        """
        logger.info(f"🔮 Prédiction avec modèle sauvegardé : {model_name}")
        
        # Charger modèle
        model, scaler, metadata = self.load_model(model_name, version)
        
        # Vérifier compatibilité features
        expected_features = metadata.get('n_features')
        if features.shape[1] != expected_features:
            raise ValueError(
                f"Nombre de features incompatible : {features.shape[1]} vs {expected_features} attendu"
            )
        
        # Normaliser avec le scaler d'entraînement
        X_scaled = scaler.transform(features)
        logger.info("✓ Normalisation appliquée (scaler d'entraînement)")
        
        # Prédire
        labels = model.predict(X_scaled)
        logger.info(f"✓ Prédiction terminée pour {features.shape[0]} élèves")
        
        # Calculer distance aux centroids (confiance)
        distances = model.transform(X_scaled)
        min_distances = np.min(distances, axis=1)
        confidence_scores = 1.0 / (1.0 + min_distances)  # 0-1, plus proche = plus confiant
        
        return {
            'labels': labels.tolist(),
            'confidence_scores': confidence_scores.tolist(),
            'model_used': {
                'name': model_name,
                'version': version,
                'trained_at': metadata.get('trained_at'),
                'training_samples': metadata.get('n_training_samples'),
                'training_metrics': metadata.get('metrics')
            },
            'centroids': scaler.inverse_transform(model.cluster_centers_).tolist()
        }
    
    def list_saved_models(self):
        """
        Liste tous les modèles sauvegardés
        
        Returns:
            Liste de dictionnaires avec infos modèles
        """
        models = []
        
        for filename in os.listdir(self.models_dir):
            if filename.endswith('_metadata.json'):
                filepath = os.path.join(self.models_dir, filename)
                with open(filepath, 'r', encoding='utf-8') as f:
                    metadata = json.load(f)
                    models.append(metadata)
        
        logger.info(f"📋 {len(models)} modèle(s) trouvé(s)")
        return models
    
    def compare_with_reference(self, features, labels_new, model_name='kmeans_tarl'):
        """
        Compare clustering actuel avec modèle de référence
        
        Args:
            features: données actuelles
            labels_new: labels du clustering actuel
            model_name: modèle de référence
            
        Returns:
            Dict avec comparaison et recommandation
        """
        logger.info("🔍 Comparaison avec modèle de référence")
        
        try:
            # Charger modèle de référence
            model, scaler, metadata = self.load_model(model_name, 'latest')
            
            # Prédire avec modèle de référence
            X_scaled = scaler.transform(features)
            labels_ref = model.predict(X_scaled)
            
            # Calculer similarité (Adjusted Rand Index)
            from sklearn.metrics import adjusted_rand_score, normalized_mutual_info_score
            
            ari = adjusted_rand_score(labels_new, labels_ref)
            nmi = normalized_mutual_info_score(labels_new, labels_ref)
            
            logger.info(f"✓ ARI: {ari:.3f}, NMI: {nmi:.3f}")
            
            # Interprétation
            if ari > 0.7:
                interpretation = "Forte cohérence - Groupes très similaires au modèle de référence"
                recommendation = "Utiliser modèle de référence pour cohérence historique"
            elif ari > 0.5:
                interpretation = "Cohérence modérée - Groupes globalement similaires"
                recommendation = "Clustering adaptatif recommandé avec validation enseignant"
            else:
                interpretation = "Faible cohérence - Population différente du modèle de référence"
                recommendation = "Clustering adaptatif fortement recommandé"
            
            return {
                'adjustedRandIndex': float(ari),
                'normalizedMutualInfo': float(nmi),
                'interpretation': interpretation,
                'recommendation': recommendation,
                'reference_model': {
                    'name': model_name,
                    'trained_at': metadata.get('trained_at'),
                    'training_samples': metadata.get('n_training_samples')
                }
            }
            
        except FileNotFoundError:
            logger.warning("⚠️ Aucun modèle de référence trouvé")
            return {
                'message': "Aucun modèle de référence disponible",
                'recommendation': "Entraîner un modèle de référence d'abord"
            }
    
    def retrain_incremental(self, new_features, model_name='kmeans_tarl'):
        """
        Réentraîne le modèle en incluant nouvelles données
        
        Args:
            new_features: nouvelles données à ajouter
            model_name: modèle à mettre à jour
            
        Returns:
            Résultats du réentraînement
        """
        logger.info("🔄 Réentraînement incrémental du modèle")
        
        try:
            # Charger ancien modèle
            old_model, old_scaler, old_metadata = self.load_model(model_name, 'latest')
            old_samples = old_metadata.get('n_training_samples', 0)
            
            logger.info(f"📊 Anciennes données : {old_samples} élèves")
            logger.info(f"📊 Nouvelles données : {new_features.shape[0]} élèves")
            
            # Note : K-Means n'est pas incrémental, on réentraîne sur tout
            # Dans une vraie implémentation, on chargerait les anciennes données aussi
            # Pour l'instant, on entraîne juste sur les nouvelles
            
            logger.warning("⚠️ Réentraînement complet nécessaire (K-Means pas incrémental)")
            logger.info("💡 Utilisation de MiniBatchKMeans recommandée pour incrémental")
            
            # Réentraîner
            result = self.train_and_save(
                features=new_features,
                n_clusters=old_metadata.get('n_clusters', 3),
                model_name=model_name,
                metadata={
                    'retrained': True,
                    'previous_version': old_metadata.get('trained_at'),
                    'previous_samples': old_samples,
                    'new_samples': new_features.shape[0]
                }
            )
            
            return result
            
        except FileNotFoundError:
            logger.info("ℹ️ Pas de modèle précédent, création d'un nouveau")
            return self.train_and_save(new_features, model_name=model_name)


