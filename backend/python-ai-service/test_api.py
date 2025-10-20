#!/usr/bin/env python3
# -*- coding: utf-8 -*-
"""
TESTS DE L'API DE PRÉDICTION
=============================

Teste tous les endpoints de l'API
"""

import requests
import json

API_URL = "http://localhost:5001"

print("=" * 80)
print(" 🧪 TESTS DE L'API DE PRÉDICTION")
print("=" * 80)
print()

# Test 1: Health
print("1. Test /health")
try:
    response = requests.get(f"{API_URL}/health")
    print(f"   Status: {response.status_code}")
    print(f"   Response: {response.json()}")
    print("   ✅ OK\n")
except Exception as e:
    print(f"   ❌ Erreur: {e}\n")

# Test 2: Model Info
print("2. Test /model_info")
try:
    response = requests.get(f"{API_URL}/model_info")
    print(f"   Status: {response.status_code}")
    data = response.json()
    print(f"   Modèle: {data['model_type']}, {data['n_clusters']} clusters")
    print(f"   Features: {data['n_features']}")
    print(f"   Silhouette: {data['performance']['silhouette_score']}")
    print("   ✅ OK\n")
except Exception as e:
    print(f"   ❌ Erreur: {e}\n")

# Test 3: Prédiction simple
print("3. Test /predict (élève moyen)")
try:
    student_data = {
        "score_calcul": 70.0,
        "error_rate_obj8": 30.0,
        "score_geometrie": 65.0,
        "error_rate_obj2": 35.0,
        "score_numeration": 68.0
    }
    response = requests.post(f"{API_URL}/predict", json=student_data)
    print(f"   Status: {response.status_code}")
    data = response.json()
    print(f"   Parcours: {data['parcours']}")
    print(f"   Confidence: {data['confidence']}")
    print("   ✅ OK\n")
except Exception as e:
    print(f"   ❌ Erreur: {e}\n")

# Test 4: Batch
print("4. Test /predict_batch (3 élèves)")
try:
    batch_data = {
        "students": [
            {"score_calcul": 85.0, "error_rate_obj8": 15.0, "score_geometrie": 90.0, 
             "error_rate_obj2": 10.0, "score_numeration": 88.0},
            {"score_calcul": 45.0, "error_rate_obj8": 55.0, "score_geometrie": 40.0,
             "error_rate_obj2": 60.0, "score_numeration": 42.0},
            {"score_calcul": 65.0, "error_rate_obj8": 35.0, "score_geometrie": 62.0,
             "error_rate_obj2": 38.0, "score_numeration": 67.0}
        ]
    }
    response = requests.post(f"{API_URL}/predict_batch", json=batch_data)
    print(f"   Status: {response.status_code}")
    data = response.json()
    print(f"   Total: {data['summary']['total']}")
    print(f"   Par parcours: {data['summary']['by_parcours']}")
    print("   ✅ OK\n")
except Exception as e:
    print(f"   ❌ Erreur: {e}\n")

print("=" * 80)
print(" 🎉 TESTS TERMINÉS")
print("=" * 80)
