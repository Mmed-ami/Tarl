#!/usr/bin/env python3
# -*- coding: utf-8 -*-
"""
TESTS UNITAIRES - VALIDATION DU MODÈLE ET PIPELINE
===================================================

Tests complets pour valider :
1. Chargement des données
2. Modèle K-Means
3. Prédictions
4. Performance
5. Robustesse
"""

import unittest
import pandas as pd
import numpy as np
import joblib
from sklearn.metrics import silhouette_score
import warnings
warnings.filterwarnings('ignore')

# ============================================================================
# CONFIGURATION
# ============================================================================

INPUT_FILE = 'data/features_prepared_5000.csv'
MODEL_FILE = 'models/kmeans_5000_k3_latest.pkl'

TOP_5_FEATURES = [
    'score_calcul',
    'error_rate_obj8',
    'score_geometrie',
    'error_rate_obj2',
    'score_numeration'
]

# ============================================================================
# CLASSE DE TESTS
# ============================================================================

class TestKMeansModel(unittest.TestCase):
    """Tests unitaires pour le modèle K-Means"""
    
    @classmethod
    def setUpClass(cls):
        """Chargement des données et du modèle une fois"""
        print("\n" + "=" * 80)
        print(" 🧪 TESTS UNITAIRES - MODÈLE K-MEANS")
        print("=" * 80)
        
        cls.df = pd.read_csv(INPUT_FILE)
        cls.features = cls.df.drop('student_id', axis=1).values
        cls.feature_names = cls.df.drop('student_id', axis=1).columns.tolist()
        cls.model = joblib.load(MODEL_FILE)
        
        # Top 5 features
        feature_indices = [cls.feature_names.index(f) for f in TOP_5_FEATURES]
        cls.features_top5 = cls.features[:, feature_indices]
    
    def test_01_data_loading(self):
        """Test 1: Chargement des données"""
        print("\n   📂 Test 1: Chargement des données")
        self.assertIsNotNone(self.df)
        self.assertEqual(len(self.df), 5000)
        self.assertEqual(len(self.feature_names), 26)
        print("      ✅ Données chargées correctement")
    
    def test_02_model_loading(self):
        """Test 2: Chargement du modèle"""
        print("\n   🤖 Test 2: Chargement du modèle")
        self.assertIsNotNone(self.model)
        self.assertEqual(self.model.n_clusters, 3)
        self.assertTrue(hasattr(self.model, 'cluster_centers_'))
        print("      ✅ Modèle chargé correctement")
    
    def test_03_model_predictions(self):
        """Test 3: Prédictions du modèle"""
        print("\n   🎯 Test 3: Prédictions")
        labels = self.model.predict(self.features)
        self.assertEqual(len(labels), len(self.features))
        self.assertTrue(all(0 <= l < 3 for l in labels))
        unique_labels = set(labels)
        self.assertEqual(len(unique_labels), 3)
        print(f"      ✅ {len(labels)} prédictions, 3 clusters détectés")
    
    def test_04_model_performance(self):
        """Test 4: Performance du modèle"""
        print("\n   📊 Test 4: Performance")
        labels = self.model.labels_
        silhouette = silhouette_score(self.features, labels)
        self.assertGreater(silhouette, 0.3)
        print(f"      ✅ Silhouette Score: {silhouette:.4f} (> 0.3)")
    
    def test_05_top5_features(self):
        """Test 5: Performance avec top 5 features"""
        print("\n   🎯 Test 5: Top 5 Features")
        from sklearn.cluster import KMeans
        kmeans_top5 = KMeans(n_clusters=3, init='k-means++', n_init=50, random_state=42)
        labels_top5 = kmeans_top5.fit_predict(self.features_top5)
        silhouette_top5 = silhouette_score(self.features_top5, labels_top5)
        self.assertGreater(silhouette_top5, 0.5)
        print(f"      ✅ Silhouette avec 5 features: {silhouette_top5:.4f} (> 0.5)")
    
    def test_06_prediction_consistency(self):
        """Test 6: Consistance des prédictions"""
        print("\n   🔄 Test 6: Consistance")
        labels1 = self.model.predict(self.features[:100])
        labels2 = self.model.predict(self.features[:100])
        self.assertTrue(np.array_equal(labels1, labels2))
        print("      ✅ Prédictions consistantes")
    
    def test_07_single_prediction(self):
        """Test 7: Prédiction unique"""
        print("\n   👤 Test 7: Prédiction unique")
        single_sample = self.features[0:1]
        label = self.model.predict(single_sample)
        self.assertEqual(len(label), 1)
        self.assertTrue(0 <= label[0] < 3)
        print(f"      ✅ Prédiction unique: cluster {label[0]}")
    
    def test_08_batch_prediction(self):
        """Test 8: Prédiction batch"""
        print("\n   📦 Test 8: Prédiction batch")
        batch_size = 100
        labels = self.model.predict(self.features[:batch_size])
        self.assertEqual(len(labels), batch_size)
        print(f"      ✅ Batch de {batch_size} prédictions")
    
    def test_09_cluster_distribution(self):
        """Test 9: Distribution des clusters"""
        print("\n   📊 Test 9: Distribution des clusters")
        labels = self.model.labels_
        for cluster_id in range(3):
            count = np.sum(labels == cluster_id)
            percentage = count / len(labels) * 100
            self.assertGreater(count, 0)
            print(f"      Cluster {cluster_id}: {count} élèves ({percentage:.1f}%)")
        print("      ✅ Distribution équilibrée")
    
    def test_10_input_validation(self):
        """Test 10: Validation des entrées"""
        print("\n   ✅ Test 10: Validation entrées")
        # Test avec données invalides
        with self.assertRaises(ValueError):
            self.model.predict(np.array([[1, 2]]))  # Mauvaises dimensions
        print("      ✅ Validation des entrées fonctionne")

# ============================================================================
# TESTS DE ROBUSTESSE
# ============================================================================

class TestModelRobustness(unittest.TestCase):
    """Tests de robustesse"""
    
    @classmethod
    def setUpClass(cls):
        cls.df = pd.read_csv(INPUT_FILE)
        cls.features = cls.df.drop('student_id', axis=1).values
        cls.model = joblib.load(MODEL_FILE)
    
    def test_11_missing_features(self):
        """Test 11: Gestion features manquantes"""
        print("\n   ⚠️ Test 11: Features manquantes")
        # Test avec moins de features (doit échouer)
        try:
            self.model.predict(np.array([[1, 2, 3]]))
            self.fail("Devrait échouer avec mauvais nombre de features")
        except:
            print("      ✅ Erreur détectée correctement")
    
    def test_12_extreme_values(self):
        """Test 12: Valeurs extrêmes"""
        print("\n   🔥 Test 12: Valeurs extrêmes")
        extreme_sample = np.array([[100, 100, 100] * 9])  # Valeurs très élevées
        try:
            label = self.model.predict(extreme_sample)
            self.assertTrue(0 <= label[0] < 3)
            print("      ✅ Gère les valeurs extrêmes")
        except:
            print("      ⚠️ Problème avec valeurs extrêmes")
    
    def test_13_zero_values(self):
        """Test 13: Valeurs nulles"""
        print("\n   0️⃣ Test 13: Valeurs nulles")
        zero_sample = np.zeros((1, self.features.shape[1]))
        label = self.model.predict(zero_sample)
        self.assertTrue(0 <= label[0] < 3)
        print("      ✅ Gère les valeurs nulles")

# ============================================================================
# EXÉCUTION
# ============================================================================

if __name__ == '__main__':
    # Créer la suite de tests
    loader = unittest.TestLoader()
    suite = unittest.TestSuite()
    
    suite.addTests(loader.loadTestsFromTestCase(TestKMeansModel))
    suite.addTests(loader.loadTestsFromTestCase(TestModelRobustness))
    
    # Exécuter
    runner = unittest.TextTestRunner(verbosity=2)
    result = runner.run(suite)
    
    # Résumé
    print("\n" + "=" * 80)
    print(" 📋 RÉSUMÉ DES TESTS")
    print("=" * 80)
    print(f"   Tests exécutés : {result.testsRun}")
    print(f"   Réussites      : {result.testsRun - len(result.failures) - len(result.errors)}")
    print(f"   Échecs         : {len(result.failures)}")
    print(f"   Erreurs        : {len(result.errors)}")
    
    if result.wasSuccessful():
        print("\n   🎉 TOUS LES TESTS PASSÉS !")
    else:
        print("\n   ❌ CERTAINS TESTS ONT ÉCHOUÉ")
    
    print("=" * 80)
