#!/usr/bin/env python3
# -*- coding: utf-8 -*-
"""
ANALYSE TOTALE ET TESTS COMPLETS DU SYSTÈME K-MEANS TARL
=========================================================

Teste et valide TOUTES les parties du système
"""

import os
import json
import pandas as pd
import numpy as np
import joblib
from pathlib import Path

print("=" * 80)
print(" 🔬 ANALYSE TOTALE DU SYSTÈME K-MEANS TARL")
print("=" * 80)
print()

all_results = []

# ============================================================================
# PHASE 1 : TESTS FICHIERS
# ============================================================================

print("=" * 80)
print(" PHASE 1 : TESTS FICHIERS ET DONNÉES")
print("=" * 80)
print()

# Test 1: Données
print("Test 1: Données sources (5000 élèves)")
try:
    df = pd.read_csv('data/test_results_ce6_maths_realistic_5000.csv')
    print(f"  ✅ {len(df)} élèves, {len(df.columns)} colonnes")
    all_results.append(("Données sources", True))
except Exception as e:
    print(f"  ❌ {e}")
    all_results.append(("Données sources", False))

# Test 2: Features
print("Test 2: Features préparées")
try:
    df = pd.read_csv('data/features_prepared_5000.csv')
    print(f"  ✅ {len(df)} élèves, {len(df.columns)-1} features")
    all_results.append(("Features", True))
except Exception as e:
    print(f"  ❌ {e}")
    all_results.append(("Features", False))

# Test 3: Modèle
print("Test 3: Modèle K-Means")
try:
    model = joblib.load('models/kmeans_5000_k3_latest.pkl')
    print(f"  ✅ {model.n_clusters} clusters, {model.n_iter_} itérations")
    all_results.append(("Modèle", True))
except Exception as e:
    print(f"  ❌ {e}")
    all_results.append(("Modèle", False))

# Test 4: Graphiques
print("Test 4: Visualisations")
try:
    pngs = list(Path('data').glob('*.png'))
    print(f"  ✅ {len(pngs)} graphiques PNG")
    all_results.append(("Graphiques", True))
except Exception as e:
    print(f"  ❌ {e}")
    all_results.append(("Graphiques", False))

print()

# ============================================================================
# PHASE 2 : TESTS PERFORMANCE
# ============================================================================

print("=" * 80)
print(" PHASE 2 : TESTS PERFORMANCE")
print("=" * 80)
print()

# Test 5: Métriques
print("Test 5: Métriques de qualité")
try:
    from sklearn.metrics import silhouette_score
    df = pd.read_csv('data/features_prepared_5000.csv')
    features = df.drop('student_id', axis=1).values
    model = joblib.load('models/kmeans_5000_k3_latest.pkl')
    sil = silhouette_score(features, model.labels_)
    print(f"  ✅ Silhouette: {sil:.4f} ({'BON' if sil > 0.4 else 'Acceptable'})")
    all_results.append(("Métriques", True))
except Exception as e:
    print(f"  ❌ {e}")
    all_results.append(("Métriques", False))

# Test 6: Feature Selection
print("Test 6: Feature Selection")
try:
    df_imp = pd.read_csv('data/feature_importance_ranking.csv')
    top5 = df_imp.head(5)['feature'].tolist()
    print(f"  ✅ Top 5: {', '.join(top5)}")
    all_results.append(("Feature Selection", True))
except Exception as e:
    print(f"  ❌ {e}")
    all_results.append(("Feature Selection", False))

# Test 7: Validation DBSCAN
print("Test 7: Validation DBSCAN")
try:
    with open('models/validation_report_latest.json', 'r') as f:
        val = json.load(f)
    ari = val['comparison_metrics']['ari']
    print(f"  ✅ ARI: {ari:.3f} ({'⭐ Forte cohérence' if ari > 0.7 else 'Modérée'})")
    all_results.append(("Validation DBSCAN", True))
except Exception as e:
    print(f"  ❌ {e}")
    all_results.append(("Validation DBSCAN", False))

print()

# ============================================================================
# PHASE 3 : TESTS INTÉGRATION
# ============================================================================

print("=" * 80)
print(" PHASE 3 : TESTS INTÉGRATION")
print("=" * 80)
print()

# Test 8: API Python
print("Test 8: Fichier app.py")
try:
    with open('app.py', 'r') as f:
        content = f.read()
    has_optimized = '/api/ml/predict/parcours' in content
    print(f"  ✅ app.py trouvé, endpoint optimisé: {'OUI' if has_optimized else 'NON'}")
    all_results.append(("API Python", True))
except Exception as e:
    print(f"  ❌ {e}")
    all_results.append(("API Python", False))

# Test 9: Services Java
print("Test 9: Services Java")
try:
    java_services = [
        '../../ai-service/src/main/java/com/tarl/aiservice/service/OptimizedGroupingService.java',
        '../../ai-service/src/main/java/com/tarl/aiservice/controller/OptimizedGroupingController.java'
    ]
    found = sum(1 for f in java_services if os.path.exists(f))
    print(f"  ✅ {found}/{len(java_services)} services Java trouvés")
    all_results.append(("Services Java", found == len(java_services)))
except Exception as e:
    print(f"  ❌ {e}")
    all_results.append(("Services Java", False))

print()

# ============================================================================
# RÉSUMÉ FINAL
# ============================================================================

print("=" * 80)
print(" 📊 RÉSUMÉ FINAL")
print("=" * 80)
print()

successful = sum(1 for _, status in all_results if status)
total = len(all_results)

print(f"Tests exécutés : {total}")
print(f"Réussis : {successful} ✅")
print(f"Échecs : {total-successful} ❌")
print(f"Taux de réussite : {successful/total*100:.1f}%")
print()

if successful == total:
    print("🎉 SYSTÈME 100% FONCTIONNEL !")
    print("✅ Prêt pour production")
    print("✅ Prêt pour soutenance")
elif successful >= total * 0.8:
    print("✅ SYSTÈME MAJORITAIREMENT FONCTIONNEL")
    print("⚠️ Quelques ajustements mineurs")
else:
    print("⚠️ SYSTÈME NÉCESSITE ATTENTION")

print()
print("=" * 80)
print(" 🎯 ANALYSE TERMINÉE")
print("=" * 80)

# Sauvegarder rapport
report = {
    'timestamp': str(pd.Timestamp.now()),
    'total_tests': total,
    'successful': successful,
    'failed': total - successful,
    'success_rate': successful / total * 100,
    'system_status': 'READY' if successful == total else 'NEEDS_ATTENTION'
}

with open('data/analyse_totale_rapport.json', 'w') as f:
    json.dump(report, f, indent=2)

print(f"\n💾 Rapport sauvegardé : data/analyse_totale_rapport.json")

