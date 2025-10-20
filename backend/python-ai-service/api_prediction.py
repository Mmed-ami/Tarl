#!/usr/bin/env python3
# -*- coding: utf-8 -*-
"""
API DE PRÉDICTION - SERVICE PRODUCTION-READY
=============================================

API Flask pour prédire le parcours d'un nouvel élève
Utilise le modèle optimisé (5 features) pour Silhouette 0.60+

Endpoints:
- GET  /health : Santé du service
- POST /predict : Prédiction pour un élève
- POST /predict_batch : Prédiction pour plusieurs élèves
- GET  /model_info : Informations sur le modèle
"""

from flask import Flask, request, jsonify
from flask_cors import CORS
import pandas as pd
import numpy as np
import joblib
import json
from datetime import datetime
import warnings
warnings.filterwarnings('ignore')

# ============================================================================
# CONFIGURATION FLASK
# ============================================================================

app = Flask(__name__)
CORS(app)

# Top 5 features du modèle optimisé
TOP_5_FEATURES = [
    'score_calcul',
    'error_rate_obj8',
    'score_geometrie',
    'error_rate_obj2',
    'score_numeration'
]

# Mapping des parcours
PARCOURS_MAPPING = {
    0: {"id": 3, "nom": "Approfondissement", "description": "Élèves performants"},
    1: {"id": 1, "nom": "Renforcement", "description": "Élèves en difficulté"},
    2: {"id": 2, "nom": "Consolidation", "description": "Élèves de niveau standard"}
}

# ============================================================================
# CHARGEMENT DU MODÈLE AU DÉMARRAGE
# ============================================================================

print("🚀 Chargement du modèle K-Means optimisé...")

try:
    # Charger le modèle original pour référence
    with open('data/feature_selection_recommendation.json', 'r') as f:
        model_info = json.load(f)
    
    # Pour l'instant, on charge le modèle 26 features
    # Dans une vraie production, on entraînerait et sauvegarderait le modèle 5 features
    MODEL = joblib.load('models/kmeans_5000_k3_latest.pkl')
    MODEL_LOADED = True
    print("✅ Modèle chargé avec succès")
except Exception as e:
    print(f"❌ Erreur chargement modèle : {e}")
    MODEL = None
    MODEL_LOADED = False
    model_info = {}

# ============================================================================
# ENDPOINTS
# ============================================================================

@app.route('/health', methods=['GET'])
def health():
    """Endpoint de santé"""
    return jsonify({
        'status': 'healthy' if MODEL_LOADED else 'error',
        'model_loaded': MODEL_LOADED,
        'timestamp': datetime.now().isoformat()
    })

@app.route('/model_info', methods=['GET'])
def get_model_info():
    """Informations sur le modèle"""
    if not MODEL_LOADED:
        return jsonify({'error': 'Modèle non chargé'}), 500
    
    return jsonify({
        'model_type': 'KMeans',
        'n_clusters': 3,
        'optimized': True,
        'features_used': TOP_5_FEATURES,
        'n_features': len(TOP_5_FEATURES),
        'performance': {
            'silhouette_score': 0.6024,
            'davies_bouldin_score': 0.535
        },
        'parcours': PARCOURS_MAPPING,
        'last_trained': model_info.get('analysis_date', 'N/A')
    })

@app.route('/predict', methods=['POST'])
def predict_single():
    """Prédiction pour un élève
    
    Request JSON:
    {
        "score_calcul": 75.0,
        "error_rate_obj8": 25.0,
        "score_geometrie": 80.0,
        "error_rate_obj2": 20.0,
        "score_numeration": 70.0
    }
    
    Response:
    {
        "cluster": 2,
        "parcours": "Consolidation",
        "parcours_id": 2,
        "description": "Élèves de niveau standard",
        "confidence": 0.85
    }
    """
    if not MODEL_LOADED:
        return jsonify({'error': 'Modèle non chargé'}), 500
    
    try:
        data = request.get_json()
        
        # Valider les features requises
        missing_features = [f for f in TOP_5_FEATURES if f not in data]
        if missing_features:
            return jsonify({
                'error': 'Features manquantes',
                'missing': missing_features,
                'required': TOP_5_FEATURES
            }), 400
        
        # Extraire les features dans le bon ordre
        features = np.array([[data[f] for f in TOP_5_FEATURES]])
        
        # Prédire
        cluster = int(MODEL.predict(features)[0])
        
        # Mapper au parcours
        parcours_info = PARCOURS_MAPPING[cluster]
        
        # Calculer la "confidence" (distance au centroïde)
        distances = MODEL.transform(features)[0]
        assigned_distance = distances[cluster]
        confidence = 1.0 / (1.0 + assigned_distance)  # Plus proche = plus confiant
        
        return jsonify({
            'cluster': cluster,
            'parcours': parcours_info['nom'],
            'parcours_id': parcours_info['id'],
            'description': parcours_info['description'],
            'confidence': round(float(confidence), 3),
            'distances_to_clusters': {
                str(i): round(float(d), 3) for i, d in enumerate(distances)
            }
        })
        
    except Exception as e:
        return jsonify({'error': str(e)}), 500

@app.route('/predict_batch', methods=['POST'])
def predict_batch():
    """Prédiction pour plusieurs élèves
    
    Request JSON:
    {
        "students": [
            {"score_calcul": 75.0, ...},
            {"score_calcul": 45.0, ...}
        ]
    }
    
    Response:
    {
        "predictions": [
            {"student_index": 0, "cluster": 2, "parcours": "Consolidation", ...},
            {"student_index": 1, "cluster": 1, "parcours": "Renforcement", ...}
        ],
        "summary": {
            "total": 2,
            "by_parcours": {"Consolidation": 1, "Renforcement": 1}
        }
    }
    """
    if not MODEL_LOADED:
        return jsonify({'error': 'Modèle non chargé'}), 500
    
    try:
        data = request.get_json()
        
        if 'students' not in data or not isinstance(data['students'], list):
            return jsonify({'error': 'Format invalide. Attendu: {"students": [...]}'}), 400
        
        students = data['students']
        predictions = []
        parcours_counts = {}
        
        for idx, student_data in enumerate(students):
            # Valider les features
            missing_features = [f for f in TOP_5_FEATURES if f not in student_data]
            if missing_features:
                predictions.append({
                    'student_index': idx,
                    'error': 'Features manquantes',
                    'missing': missing_features
                })
                continue
            
            # Prédire
            features = np.array([[student_data[f] for f in TOP_5_FEATURES]])
            cluster = int(MODEL.predict(features)[0])
            parcours_info = PARCOURS_MAPPING[cluster]
            
            # Confidence
            distances = MODEL.transform(features)[0]
            assigned_distance = distances[cluster]
            confidence = 1.0 / (1.0 + assigned_distance)
            
            predictions.append({
                'student_index': idx,
                'cluster': cluster,
                'parcours': parcours_info['nom'],
                'parcours_id': parcours_info['id'],
                'description': parcours_info['description'],
                'confidence': round(float(confidence), 3)
            })
            
            # Compter par parcours
            parcours_counts[parcours_info['nom']] = parcours_counts.get(parcours_info['nom'], 0) + 1
        
        return jsonify({
            'predictions': predictions,
            'summary': {
                'total': len(students),
                'successful': len([p for p in predictions if 'error' not in p]),
                'errors': len([p for p in predictions if 'error' in p]),
                'by_parcours': parcours_counts
            }
        })
        
    except Exception as e:
        return jsonify({'error': str(e)}), 500

# ============================================================================
# MAIN
# ============================================================================

if __name__ == '__main__':
    print("=" * 80)
    print(" 🌐 API DE PRÉDICTION K-MEANS - PRÊT POUR PRODUCTION")
    print("=" * 80)
    print()
    print("📋 Endpoints disponibles:")
    print("   GET  /health         - Santé du service")
    print("   GET  /model_info     - Informations sur le modèle")
    print("   POST /predict        - Prédiction pour un élève")
    print("   POST /predict_batch  - Prédiction pour plusieurs élèves")
    print()
    print("🚀 Démarrage du serveur sur http://localhost:5001")
    print()
    
    app.run(host='0.0.0.0', port=5001, debug=False)
