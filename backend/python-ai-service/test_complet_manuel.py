#!/usr/bin/env python3
# -*- coding: utf-8 -*-
"""
TEST COMPLET MANUEL - SYSTÈME K-MEANS TARL
===========================================

Tests manuels de tous les composants
"""

import pandas as pd
import numpy as np
import joblib
import os

print("=" * 80)
print(" 🧪 TESTS COMPLETS - SYSTÈME K-MEANS TARL")
print("=" * 80)
print()

score = {"passed": 0, "failed": 0}

# Test 1
print("1️⃣  Données 5000 élèves")
try:
    df = pd.read_csv('data/test_results_ce6_maths_realistic_5000.csv')
    assert len(df) == 5000
    print(f"   ✅ {len(df)} élèves chargés")
    score["passed"] += 1
except Exception as e:
    print(f"   ❌ {e}")
    score["failed"] += 1

# Test 2
print("2️⃣  Features préparées (26)")
try:
    df = pd.read_csv('data/features_prepared_5000.csv')
    assert len(df.columns) == 27  # 26 features + student_id
    print(f"   ✅ {len(df.columns)-1} features")
    score["passed"] += 1
except Exception as e:
    print(f"   ❌ {e}")
    score["failed"] += 1

# Test 3
print("3️⃣  Modèle K-Means (k=3)")
try:
    model = joblib.load('models/kmeans_5000_k3_latest.pkl')
    assert model.n_clusters == 3
    print(f"   ✅ {model.n_clusters} clusters, {model.n_iter_} itérations")
    score["passed"] += 1
except Exception as e:
    print(f"   ❌ {e}")
    score["failed"] += 1

# Test 4
print("4️⃣  Prédictions modèle")
try:
    df = pd.read_csv('data/features_prepared_5000.csv')
    features = df.drop('student_id', axis=1).values[:10]
    model = joblib.load('models/kmeans_5000_k3_latest.pkl')
    labels = model.predict(features)
    assert len(labels) == 10
    print(f"   ✅ 10 prédictions : {labels}")
    score["passed"] += 1
except Exception as e:
    print(f"   ❌ {e}")
    score["failed"] += 1

# Test 5
print("5️⃣  Métriques qualité")
try:
    from sklearn.metrics import silhouette_score
    df = pd.read_csv('data/features_prepared_5000.csv')
    features = df.drop('student_id', axis=1).values
    model = joblib.load('models/kmeans_5000_k3_latest.pkl')
    sil = silhouette_score(features, model.labels_)
    assert sil > 0.3
    print(f"   ✅ Silhouette: {sil:.4f} (bon)")
    score["passed"] += 1
except Exception as e:
    print(f"   ❌ {e}")
    score["failed"] += 1

# Test 6
print("6️⃣  Feature importance")
try:
    df = pd.read_csv('data/feature_importance_ranking.csv')
    top5 = df.head(5)['feature'].tolist()
    print(f"   ✅ Top 5: {top5[0]}, {top5[1]}, ...")
    score["passed"] += 1
except Exception as e:
    print(f"   ❌ {e}")
    score["failed"] += 1

# Test 7
print("7️⃣  Performance 5 vs 26 features")
try:
    df = pd.read_csv('data/feature_selection_performance.csv')
    best = df.iloc[0]['silhouette']
    initial = df.iloc[-1]['silhouette']
    improvement = (best - initial) / initial * 100
    assert improvement > 20
    print(f"   ✅ Amélioration: {improvement:+.2f}% (> 20%)")
    score["passed"] += 1
except Exception as e:
    print(f"   ❌ {e}")
    score["failed"] += 1

# Test 8
print("8️⃣  Choix de k (4 méthodes)")
try:
    df = pd.read_csv('data/choix_clusters_results_5000.csv')
    assert len(df) >= 9  # k de 2 à 10
    k3_row = df[df['k'] == 3].iloc[0]
    print(f"   ✅ k=3 → Silhouette: {k3_row['silhouette_score']:.4f}")
    score["passed"] += 1
except Exception as e:
    print(f"   ❌ {e}")
    score["failed"] += 1

# Test 9
print("9️⃣  Assignations élèves")
try:
    df = pd.read_csv('data/clustering_assignments_5000_k3.csv')
    assert 'parcours' in df.columns
    parcours_counts = df['parcours'].value_counts()
    print(f"   ✅ Parcours: {dict(parcours_counts)}")
    score["passed"] += 1
except Exception as e:
    print(f"   ❌ {e}")
    score["failed"] += 1

# Test 10
print("🔟 Graphiques PNG")
try:
    required_pngs = [
        'data/feature_selection_analysis.png',
        'data/choix_clusters_4_methodes_5000.png',
        'data/validation_dbscan_complete_5000.png',
        'data/kmeans_training_results_5000_k3.png'
    ]
    found = sum(1 for png in required_pngs if os.path.exists(png))
    print(f"   ✅ {found}/{len(required_pngs)} graphiques clés trouvés")
    score["passed"] += found == len(required_pngs) and 1 or 0
    score["failed"] += 0 if found == len(required_pngs) else 1
except Exception as e:
    print(f"   ❌ {e}")
    score["failed"] += 1

print()
print("=" * 80)
print(" 📊 RÉSUMÉ FINAL")
print("=" * 80)
print()

total = score["passed"] + score["failed"]
print(f"Total tests : {total}")
print(f"Réussis     : {score['passed']} ✅")
print(f"Échecs      : {score['failed']} ❌")
print(f"Taux        : {score['passed']/total*100:.1f}%")
print()

if score["passed"] == total:
    print("🎉 SYSTÈME 100% FONCTIONNEL !")
    print("✅ Prêt pour production")
    print("✅ Prêt pour soutenance")
elif score["passed"] >= total * 0.8:
    print("✅ SYSTÈME MAJORITAIREMENT FONCTIONNEL")
    print("⚠️ Quelques ajustements mineurs")
else:
    print("⚠️ SYSTÈME NÉCESSITE CORRECTIONS")

print()
print("=" * 80)
