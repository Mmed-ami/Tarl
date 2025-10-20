#!/usr/bin/env python3
# -*- coding: utf-8 -*-
"""
Script de test rapide pour le service TARL AI
Teste les endpoints avec des données factices
"""

import requests
import json
import numpy as np

BASE_URL = "http://localhost:8000"

def test_health():
    """Test du endpoint /health"""
    print("🔍 Test 1: Health Check")
    print("-" * 50)
    
    response = requests.get(f"{BASE_URL}/health")
    
    print(f"Status Code: {response.status_code}")
    print(f"Response: {json.dumps(response.json(), indent=2)}")
    
    assert response.status_code == 200
    assert response.json()['status'] == 'healthy'
    
    print("✅ Health check OK\n")


def test_kmeans():
    """Test du endpoint K-Means avec données factices"""
    print("🔍 Test 2: K-Means Clustering")
    print("-" * 50)
    
    # Générer données factices (10 élèves, 12 features)
    np.random.seed(42)
    features = np.random.rand(10, 12) * 100
    
    # Adapter certaines features
    features[:, 0] = np.random.uniform(40, 95, 10)  # scores 40-95
    features[:, 6] = np.random.uniform(20, 60, 10)  # temps 20-60s
    features[:, 7] = np.random.choice([0, 1, 2, 3], 10)  # difficulté
    features[:, 8] = np.random.randint(0, 5, 10)  # questions non répondues
    features[:, 9] = np.random.uniform(0, 20, 10)  # taux abandon
    features[:, 11] = np.random.choice([0, 1, 2], 10)  # type erreur
    
    payload = {
        "features": features.tolist(),
        "n_clusters": 3,
        "random_state": 42,
        "n_init": 10
    }
    
    response = requests.post(
        f"{BASE_URL}/api/ml/cluster/kmeans",
        json=payload,
        headers={'Content-Type': 'application/json'}
    )
    
    print(f"Status Code: {response.status_code}")
    
    if response.status_code == 200:
        result = response.json()
        print(f"Labels: {result['labels']}")
        print(f"Silhouette Score: {result['silhouetteScore']:.3f}")
        print(f"Davies-Bouldin Index: {result['daviesBouldinIndex']:.3f}")
        print(f"Iterations: {result['nIterations']}")
        print(f"Cluster Stats: {len(result['clusterStats'])} clusters")
        
        for stat in result['clusterStats']:
            print(f"  - Cluster {stat['clusterId']}: {stat['size']} élèves, score moyen={stat['avgScore']:.1f}")
        
        print("✅ K-Means clustering OK\n")
    else:
        print(f"❌ Erreur: {response.json()}\n")


def test_elbow():
    """Test de la méthode du coude"""
    print("🔍 Test 3: Méthode du Coude")
    print("-" * 50)
    
    # Générer données factices
    np.random.seed(42)
    features = np.random.rand(20, 12) * 100
    
    payload = {
        "features": features.tolist(),
        "k_min": 2,
        "k_max": 6
    }
    
    response = requests.post(
        f"{BASE_URL}/api/ml/cluster/elbow",
        json=payload,
        headers={'Content-Type': 'application/json'}
    )
    
    print(f"Status Code: {response.status_code}")
    
    if response.status_code == 200:
        result = response.json()
        print(f"K values tested: {result['k_values']}")
        print(f"Inertias: {[f'{x:.1f}' for x in result['inertias']]}")
        print(f"Silhouette scores: {[f'{x:.3f}' for x in result['silhouette_scores']]}")
        print("✅ Méthode du coude OK\n")
    else:
        print(f"❌ Erreur: {response.json()}\n")


if __name__ == '__main__':
    print("=" * 50)
    print("🧪 TESTS DU SERVICE TARL AI")
    print("=" * 50)
    print()
    
    try:
        test_health()
        test_kmeans()
        test_elbow()
        
        print("=" * 50)
        print("✅ TOUS LES TESTS SONT PASSÉS")
        print("=" * 50)
        
    except requests.exceptions.ConnectionError:
        print("❌ ERREUR: Impossible de se connecter au service")
        print("Assurez-vous que le service tourne sur http://localhost:8000")
        print("Lancez: python app.py")
    
    except Exception as e:
        print(f"❌ ERREUR: {str(e)}")

