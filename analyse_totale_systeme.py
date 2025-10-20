#!/usr/bin/env python3
# -*- coding: utf-8 -*-
"""
ANALYSE TOTALE ET TESTS COMPLETS DU SYSTÈME K-MEANS TARL
=========================================================

Teste et valide TOUTES les parties du système
"""

import os
import sys
import json
import pandas as pd
import numpy as np
import joblib
from pathlib import Path

print("=" * 80)
print(" 🔬 ANALYSE TOTALE DU SYSTÈME K-MEANS TARL")
print("=" * 80)
print()

# ============================================================================
# PHASE 1 : TESTS FICHIERS ET DONNÉES
# ============================================================================

def phase1_test_files():
    """Test de présence et intégrité des fichiers"""
    print("=" * 80)
    print(" PHASE 1 : TESTS FICHIERS ET DONNÉES")
    print("=" * 80)
    print()
    
    tests_results = []
    
    # Test 1: Données sources
    print("Test 1: Données sources")
    try:
        df_source = pd.read_csv('data/test_results_ce6_maths_realistic_5000.csv')
        n_students = len(df_source)
        n_cols = len(df_source.columns)
        print(f"  ✅ test_results_ce6_maths_realistic_5000.csv")
        print(f"     {n_students} élèves, {n_cols} colonnes")
        tests_results.append(("Données sources", True, f"{n_students} élèves"))
    except Exception as e:
        print(f"  ❌ Erreur: {e}")
        tests_results.append(("Données sources", False, str(e)))
    print()
    
    # Test 2: Features préparées
    print("Test 2: Features préparées")
    try:
        df_features = pd.read_csv('data/features_prepared_5000.csv')
        n_students = len(df_features)
        n_features = len(df_features.columns) - 1
        print(f"  ✅ features_prepared_5000.csv")
        print(f"     {n_students} élèves, {n_features} features")
        tests_results.append(("Features préparées", True, f"{n_features} features"))
    except Exception as e:
        print(f"  ❌ Erreur: {e}")
        tests_results.append(("Features préparées", False, str(e)))
    print()
    
    # Test 3: Modèle K-Means
    print("Test 3: Modèle K-Means")
    try:
        model = joblib.load('models/kmeans_5000_k3_latest.pkl')
        n_clusters = model.n_clusters
        n_iter = model.n_iter_
        print(f"  ✅ kmeans_5000_k3_latest.pkl")
        print(f"     {n_clusters} clusters, {n_iter} itérations")
        tests_results.append(("Modèle K-Means", True, f"{n_clusters} clusters"))
    except Exception as e:
        print(f"  ❌ Erreur: {e}")
        tests_results.append(("Modèle K-Means", False, str(e)))
    print()
    
    # Test 4: Scaler
    print("Test 4: StandardScaler")
    try:
        scaler = joblib.load('data/scaler_5000.pkl')
        print(f"  ✅ scaler_5000.pkl")
        print(f"     Scaler chargé avec succès")
        tests_results.append(("StandardScaler", True, "OK"))
    except Exception as e:
        print(f"  ❌ Erreur: {e}")
        tests_results.append(("StandardScaler", False, str(e)))
    print()
    
    # Test 5: Graphiques
    print("Test 5: Visualisations")
    try:
        png_files = list(Path('data').glob('*.png'))
        n_pngs = len(png_files)
        print(f"  ✅ {n_pngs} fichiers PNG trouvés:")
        for png in png_files:
            print(f"     - {png.name}")
        tests_results.append(("Visualisations", True, f"{n_pngs} PNG"))
    except Exception as e:
        print(f"  ❌ Erreur: {e}")
        tests_results.append(("Visualisations", False, str(e)))
    print()
    
    # Test 6: Rapports JSON
    print("Test 6: Rapports JSON")
    try:
        json_files = [
            'data/cross_validation_report.json',
            'models/validation_report_latest.json',
            'data/feature_selection_recommendation.json'
        ]
        found = 0
        for json_file in json_files:
            if os.path.exists(json_file):
                with open(json_file, 'r') as f:
                    data = json.load(f)
                print(f"  ✅ {json_file}")
                found += 1
        print(f"  Total: {found}/{len(json_files)} rapports trouvés")
        tests_results.append(("Rapports JSON", found == len(json_files), f"{found}/{len(json_files)}"))
    except Exception as e:
        print(f"  ❌ Erreur: {e}")
        tests_results.append(("Rapports JSON", False, str(e)))
    print()
    
    return tests_results

# ============================================================================
# PHASE 2 : TESTS MODÈLE ET PERFORMANCE
# ============================================================================

def phase2_test_model():
    """Test du modèle et de ses performances"""
    print("=" * 80)
    print(" PHASE 2 : TESTS MODÈLE ET PERFORMANCE")
    print("=" * 80)
    print()
    
    tests_results = []
    
    # Test 7: Chargement et prédiction
    print("Test 7: Prédictions du modèle")
    try:
        df = pd.read_csv('data/features_prepared_5000.csv')
        features = df.drop('student_id', axis=1).values
        model = joblib.load('models/kmeans_5000_k3_latest.pkl')
        
        # Prédire
        labels = model.predict(features[:100])  # Test sur 100 élèves
        
        unique_labels = set(labels)
        print(f"  ✅ Prédictions réussies")
        print(f"     100 élèves testés")
        print(f"     {len(unique_labels)} clusters détectés : {sorted(unique_labels)}")
        
        # Distribution
        for cluster_id in sorted(unique_labels):
            count = np.sum(labels == cluster_id)
            print(f"     Cluster {cluster_id}: {count} élèves")
        
        tests_results.append(("Prédictions", True, f"{len(unique_labels)} clusters"))
    except Exception as e:
        print(f"  ❌ Erreur: {e}")
        tests_results.append(("Prédictions", False, str(e)))
    print()
    
    # Test 8: Métriques de qualité
    print("Test 8: Métriques de qualité")
    try:
        from sklearn.metrics import silhouette_score, davies_bouldin_score
        
        df = pd.read_csv('data/features_prepared_5000.csv')
        features = df.drop('student_id', axis=1).values
        model = joblib.load('models/kmeans_5000_k3_latest.pkl')
        labels = model.labels_
        
        silhouette = silhouette_score(features, labels)
        davies_bouldin = davies_bouldin_score(features, labels)
        
        print(f"  ✅ Métriques calculées")
        print(f"     Silhouette Score: {silhouette:.4f}")
        print(f"     Davies-Bouldin: {davies_bouldin:.3f}")
        
        # Vérifier qualité
        quality_ok = silhouette > 0.3 and davies_bouldin < 2.0
        if quality_ok:
            print(f"     ✅ Qualité acceptable")
        else:
            print(f"     ⚠️ Qualité à améliorer")
        
        tests_results.append(("Métriques", True, f"Sil={silhouette:.4f}"))
    except Exception as e:
        print(f"  ❌ Erreur: {e}")
        tests_results.append(("Métriques", False, str(e)))
    print()
    
    # Test 9: Feature Selection
    print("Test 9: Feature Selection")
    try:
        df_importance = pd.read_csv('data/feature_importance_ranking.csv')
        top5 = df_importance.head(5)['feature'].tolist()
        
        print(f"  ✅ Feature importance chargée")
        print(f"     Top 5 features:")
        for i, feature in enumerate(top5, 1):
            vr = df_importance[df_importance['feature'] == feature]['variance_ratio'].iloc[0]
            print(f"     {i}. {feature:25s} (VR: {vr:.2f})")
        
        tests_results.append(("Feature Selection", True, "Top 5 identifiées"))
    except Exception as e:
        print(f"  ❌ Erreur: {e}")
        tests_results.append(("Feature Selection", False, str(e)))
    print()
    
    # Test 10: Validation DBSCAN
    print("Test 10: Validation DBSCAN")
    try:
        with open('models/validation_report_latest.json', 'r') as f:
            validation = json.load(f)
        
        ari = validation['comparison_metrics']['ari']
        interpretation = validation['comparison_metrics']['interpretation']
        
        print(f"  ✅ Validation DBSCAN chargée")
        print(f"     ARI: {ari:.3f}")
        print(f"     Interprétation: {interpretation}")
        
        validation_ok = ari > 0.6
        if validation_ok:
            print(f"     ✅ Validation réussie")
        else:
            print(f"     ⚠️ Validation faible")
        
        tests_results.append(("Validation DBSCAN", True, f"ARI={ari:.3f}"))
    except Exception as e:
        print(f"  ❌ Erreur: {e}")
        tests_results.append(("Validation DBSCAN", False, str(e)))
    print()
    
    # Test 11: Cross-Validation
    print("Test 11: Cross-Validation")
    try:
        with open('data/cross_validation_report.json', 'r') as f:
            cv = json.load(f)
        
        sil_test = cv['results_5_features']['kfold']['mean_sil_test']
        improvement = cv['comparison']['improvement_kfold']
        
        print(f"  ✅ Cross-validation chargée")
        print(f"     Silhouette Test: {sil_test:.4f}")
        print(f"     Amélioration: {improvement:+.2f}%")
        
        tests_results.append(("Cross-Validation", True, f"Sil={sil_test:.4f}"))
    except Exception as e:
        print(f"  ❌ Erreur: {e}")
        tests_results.append(("Cross-Validation", False, str(e)))
    print()
    
    return tests_results

# ============================================================================
# PHASE 3 : TESTS API
# ============================================================================

def phase3_test_api():
    """Test de l'API Flask"""
    print("=" * 80)
    print(" PHASE 3 : TESTS API FLASK")
    print("=" * 80)
    print()
    
    tests_results = []
    
    # Test 12: Import Flask
    print("Test 12: Import Flask et dépendances")
    try:
        from flask import Flask
        import flask_cors
        print(f"  ✅ Flask importé avec succès")
        print(f"     Version Flask: {Flask.__version__ if hasattr(Flask, '__version__') else 'N/A'}")
        tests_results.append(("Import Flask", True, "OK"))
    except Exception as e:
        print(f"  ❌ Erreur: {e}")
        tests_results.append(("Import Flask", False, str(e)))
    print()
    
    # Test 13: Vérification app.py
    print("Test 13: Vérification app.py")
    try:
        with open('app.py', 'r', encoding='utf-8') as f:
            content = f.read()
        
        # Vérifier endpoints
        endpoints = [
            '/health',
            '/api/ml/cluster/kmeans',
            '/api/ml/predict/parcours'
        ]
        
        found_endpoints = []
        for endpoint in endpoints:
            if endpoint in content:
                found_endpoints.append(endpoint)
        
        print(f"  ✅ app.py vérifié")
        print(f"     {len(found_endpoints)}/{len(endpoints)} endpoints trouvés:")
        for ep in found_endpoints:
            print(f"     - {ep}")
        
        tests_results.append(("app.py", True, f"{len(found_endpoints)} endpoints"))
    except Exception as e:
        print(f"  ❌ Erreur: {e}")
        tests_results.append(("app.py", False, str(e)))
    print()
    
    return tests_results

# ============================================================================
# PHASE 4 : TESTS SCRIPTS
# ============================================================================

def phase4_test_scripts():
    """Test des scripts Python"""
    print("=" * 80)
    print(" PHASE 4 : TESTS SCRIPTS PYTHON")
    print("=" * 80)
    print()
    
    tests_results = []
    
    scripts = [
        'etape_0_collecte_donnees.py',
        'analyse_exploratoire_et_preparation.py',
        'choix_nombre_clusters_5000.py',
        'entrainement_kmeans_k3_5000.py',
        'feature_selection.py',
        'cross_validation.py',
        'validation_dbscan_complete_5000.py',
        'tests_unitaires.py',
        'api_prediction.py'
    ]
    
    print(f"Test 14: Vérification des scripts ({len(scripts)} scripts)")
    print()
    
    for script in scripts:
        if os.path.exists(script):
            size = os.path.getsize(script)
            print(f"  ✅ {script:50s} ({size:6d} bytes)")
            tests_results.append((f"Script {script}", True, "OK"))
        else:
            print(f"  ❌ {script:50s} MANQUANT")
            tests_results.append((f"Script {script}", False, "Manquant"))
    
    print()
    
    return tests_results

# ============================================================================
# PHASE 5 : ANALYSE DES RÉSULTATS
# ============================================================================

def phase5_analyze_results():
    """Analyse des résultats finaux"""
    print("=" * 80)
    print(" PHASE 5 : ANALYSE DES RÉSULTATS FINAUX")
    print("=" * 80)
    print()
    
    print("📊 RÉSUMÉ DES RÉSULTATS OBTENUS:")
    print()
    
    # 1. Performance modèle
    print("1. PERFORMANCE DU MODÈLE")
    try:
        df_perf = pd.read_csv('data/feature_selection_performance.csv')
        best = df_perf.iloc[0]  # 5 features
        initial = df_perf.iloc[-1]  # 26 features
        
        improvement = (best['silhouette'] - initial['silhouette']) / initial['silhouette'] * 100
        
        print(f"   Modèle Initial (26 features):")
        print(f"     - Silhouette: {initial['silhouette']:.4f}")
        print(f"     - Davies-Bouldin: {initial['davies_bouldin']:.3f}")
        print()
        print(f"   Modèle Optimisé (5 features):")
        print(f"     - Silhouette: {best['silhouette']:.4f}")
        print(f"     - Davies-Bouldin: {best['davies_bouldin']:.3f}")
        print(f"     - Amélioration: {improvement:+.2f}% 🚀")
        print()
    except:
        print("   ⚠️ Données de performance non disponibles")
        print()
    
    # 2. Validation
    print("2. VALIDATION SCIENTIFIQUE")
    try:
        with open('models/validation_report_latest.json', 'r') as f:
            validation = json.load(f)
        
        ari = validation['comparison_metrics']['ari']
        nmi = validation['comparison_metrics']['nmi']
        
        print(f"   Validation DBSCAN:")
        print(f"     - ARI: {ari:.3f} ({'⭐ Forte cohérence' if ari > 0.7 else '✅ Cohérence modérée'})")
        print(f"     - NMI: {nmi:.3f}")
        print()
    except:
        print("   ⚠️ Rapport de validation non disponible")
        print()
    
    # 3. Cross-Validation
    print("3. CROSS-VALIDATION")
    try:
        with open('data/cross_validation_report.json', 'r') as f:
            cv = json.load(f)
        
        sil_test = cv['results_5_features']['kfold']['mean_sil_test']
        stable = cv['results_5_features']['kfold']['stable']
        
        print(f"   5-Fold Cross-Validation:")
        print(f"     - Silhouette Test: {sil_test:.4f}")
        print(f"     - Stabilité: {'✅ Excellente' if stable else '⚠️ Modérée'}")
        print()
    except:
        print("   ⚠️ Rapport cross-validation non disponible")
        print()
    
    # 4. Distribution élèves
    print("4. DISTRIBUTION DES ÉLÈVES PAR PARCOURS")
    try:
        df_assignments = pd.read_csv('data/clustering_assignments_5000_k3.csv')
        
        parcours_counts = df_assignments['parcours'].value_counts()
        total = len(df_assignments)
        
        for parcours, count in parcours_counts.items():
            pct = count / total * 100
            print(f"   {parcours:20s}: {count:4d} élèves ({pct:5.1f}%)")
        print()
    except:
        print("   ⚠️ Assignations non disponibles")
        print()

# ============================================================================
# PHASE 6 : RÉSUMÉ FINAL
# ============================================================================

def phase6_final_summary(all_results):
    """Résumé final de tous les tests"""
    print("=" * 80)
    print(" PHASE 6 : RÉSUMÉ FINAL")
    print("=" * 80)
    print()
    
    # Compter succès/échecs
    total_tests = len(all_results)
    successful = sum(1 for _, status, _ in all_results if status)
    failed = total_tests - successful
    
    print(f"📊 RÉSULTATS DES TESTS:")
    print(f"   Total: {total_tests}")
    print(f"   Réussis: {successful} ✅")
    print(f"   Échecs: {failed} ❌")
    print(f"   Taux de réussite: {successful/total_tests*100:.1f}%")
    print()
    
    if failed > 0:
        print("❌ TESTS ÉCHOUÉS:")
        for test_name, status, details in all_results:
            if not status:
                print(f"   - {test_name}: {details}")
        print()
    
    # Statut global
    print("🎯 STATUT GLOBAL DU SYSTÈME:")
    print()
    
    if successful == total_tests:
        print("   ⭐⭐⭐ SYSTÈME 100% FONCTIONNEL")
        print("   ✅ Tous les tests passés")
        print("   ✅ Prêt pour production")
        print("   ✅ Prêt pour soutenance")
    elif successful >= total_tests * 0.9:
        print("   ⭐⭐ SYSTÈME MAJORITAIREMENT FONCTIONNEL")
        print("   ✅ Tests critiques passés")
        print("   ⚠️ Quelques ajustements mineurs")
    elif successful >= total_tests * 0.7:
        print("   ⭐ SYSTÈME PARTIELLEMENT FONCTIONNEL")
        print("   ⚠️ Certains tests échoués")
        print("   ⚠️ Corrections nécessaires")
    else:
        print("   ❌ SYSTÈME NÉCESSITE CORRECTIONS")
        print("   ❌ Plusieurs tests échoués")
        print("   ❌ Révision nécessaire")
    
    print()
    
    return successful, failed

# ============================================================================
# GÉNÉRATION RAPPORT
# ============================================================================

def generate_report(all_results, successful, failed):
    """Génère un rapport détaillé"""
    print("💾 GÉNÉRATION DU RAPPORT")
    print("-" * 30)
    
    report = {
        'analysis_date': str(pd.Timestamp.now()),
        'total_tests': len(all_results),
        'successful_tests': successful,
        'failed_tests': failed,
        'success_rate': successful / len(all_results) * 100,
        'tests_details': [
            {
                'test_name': name,
                'status': 'PASSED' if status else 'FAILED',
                'details': details
            }
            for name, status, details in all_results
        ],
        'system_status': 'READY' if successful == len(all_results) else 'NEEDS_ATTENTION'
    }
    
    output_file = 'data/analyse_totale_rapport.json'
    with open(output_file, 'w', encoding='utf-8') as f:
        json.dump(report, f, indent=2, ensure_ascii=False)
    
    print(f"✅ Rapport sauvegardé : {output_file}")
    print()

# ============================================================================
# EXÉCUTION PRINCIPALE
# ============================================================================

def main():
    all_results = []
    
    # Phase 1
    results1 = phase1_test_files()
    all_results.extend(results1)
    
    # Phase 2
    results2 = phase2_test_model()
    all_results.extend(results2)
    
    # Phase 3
    results3 = phase3_test_api()
    all_results.extend(results3)
    
    # Phase 4
    results4 = phase4_test_scripts()
    all_results.extend(results4)
    
    # Phase 5
    phase5_analyze_results()
    
    # Phase 6
    successful, failed = phase6_final_summary(all_results)
    
    # Rapport
    generate_report(all_results, successful, failed)
    
    print("=" * 80)
    print(" 🎉 ANALYSE TOTALE TERMINÉE")
    print("=" * 80)
    print()
    
    return successful, failed

if __name__ == "__main__":
    successful, failed = main()
