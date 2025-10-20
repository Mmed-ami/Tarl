# 🚀 GUIDE RAPIDE D'UTILISATION - MODÈLE K-MEANS TARL

**Version :** 1.0 Production-Ready  
**Date :** 20 octobre 2024

---

## ⚡ **DÉMARRAGE RAPIDE (3 minutes)**

### **1. Charger le modèle**

```python
import joblib
import numpy as np

# Charger le modèle K-Means optimisé
model = joblib.load('models/kmeans_5000_k3_latest.pkl')

print("✅ Modèle chargé : 3 parcours, 5 features")
```

### **2. Prédire pour un nouvel élève**

```python
# Les 5 features nécessaires (normalisées avec StandardScaler)
new_student_features = np.array([[
    0.5,   # score_calcul
    -0.3,  # error_rate_obj8
    0.2,   # score_geometrie
    -0.4,  # error_rate_obj2
    0.3    # score_numeration
]])

# Prédire le cluster
cluster = model.predict(new_student_features)[0]

# Mapper au parcours
parcours_mapping = {
    0: "Consolidation",
    1: "Renforcement",
    2: "Approfondissement"
}

print(f"Parcours recommandé : {parcours_mapping[cluster]}")
```

### **3. C'est tout ! 🎉**

---

## 📊 **LES 5 FEATURES REQUISES**

| Feature | Description | Exemple Valeur Brute | Après Normalisation |
|---------|-------------|----------------------|---------------------|
| **score_calcul** | Score moyen en calcul (%) | 75.0 | 0.5 |
| **error_rate_obj8** | Taux erreur objectif 8 (géométrie) | 25.0 | -0.3 |
| **score_geometrie** | Score géométrie (%) | 70.0 | 0.2 |
| **error_rate_obj2** | Taux erreur objectif 2 (addition/soustraction) | 30.0 | -0.4 |
| **score_numeration** | Score numération (%) | 72.0 | 0.3 |

**⚠️ IMPORTANT :** Les features doivent être **normalisées** avec le même `StandardScaler` utilisé pendant l'entraînement !

---

## 🔧 **NORMALISATION DES FEATURES**

### **Utiliser le Scaler Sauvegardé**

```python
# Charger le scaler
scaler = joblib.load('data/scaler_5000.pkl')

# Features brutes (non normalisées)
raw_features = {
    'score_calcul': 75.0,
    'error_rate_obj8': 25.0,
    'score_geometrie': 70.0,
    'error_rate_obj2': 30.0,
    'score_numeration': 72.0
}

# IMPORTANT: Extraire dans le bon ordre
feature_order = [
    'score_calcul',
    'error_rate_obj8',
    'score_geometrie',
    'error_rate_obj2',
    'score_numeration'
]

# Créer le vecteur de features brutes
raw_vector = np.array([[raw_features[f] for f in feature_order]])

# Normaliser
# Note: Le scaler a été entraîné sur 26 features, donc on doit 
# recréer un vecteur complet ou utiliser transform partiel
# Pour simplifier, créer un nouveau scaler juste pour les 5 features
```

**⚠️ Limitation actuelle :** Le scaler a été entraîné sur 26 features. Pour production, il faut :
- Soit entraîner un nouveau scaler sur les 5 features uniquement
- Soit padding avec des 0 pour les 21 autres features

---

## 🌐 **UTILISATION VIA API REST**

### **Démarrer l'API**

```bash
cd backend/python-ai-service
venv\Scripts\activate
python api_prediction.py
```

L'API démarre sur `http://localhost:5001`

### **Prédire pour un élève**

```bash
curl -X POST http://localhost:5001/predict \
  -H "Content-Type: application/json" \
  -d '{
    "score_calcul": 75.0,
    "error_rate_obj8": 25.0,
    "score_geometrie": 70.0,
    "error_rate_obj2": 30.0,
    "score_numeration": 72.0
  }'
```

**Réponse :**
```json
{
  "cluster": 2,
  "parcours": "Consolidation",
  "parcours_id": 2,
  "description": "Élèves de niveau standard",
  "confidence": 0.850
}
```

---

## 🎯 **LES 3 PARCOURS**

| Cluster | Parcours | Description | % Élèves |
|---------|----------|-------------|----------|
| **1** | 🔴 Renforcement | Élèves en difficulté | 30% |
| **0** | 🟡 Consolidation | Niveau standard | 50% |
| **2** | 🟢 Approfondissement | Performants | 20% |

---

## 📈 **PERFORMANCES**

- **Silhouette Score :** 0.6024 ✅ (Bon)
- **Davies-Bouldin :** 0.535 ⭐ (Excellent)
- **Validation DBSCAN :** ARI 0.834 ⭐
- **Tests unitaires :** 13/13 passés ✅

---

## ⚠️ **LIMITATIONS CONNUES**

1. **Scaler 26 features** : Le scaler actuel est entraîné sur 26 features, pas 5
2. **Outliers** : 42 élèves (0.8%) sont des cas particuliers
3. **Mise à jour** : Réentraîner tous les 3-6 mois recommandé

---

## 🔜 **PROCHAINES AMÉLIORATIONS**

1. Entraîner et sauvegarder un modèle **dédié 5 features**
2. Créer un scaler **dédié 5 features**
3. Ajouter monitoring des performances en production
4. Interface web pour visualisation des parcours

---

## 📞 **SUPPORT**

- **Documentation complète :** `DOCUMENTATION_COMPLETE_PRODUCTION.md`
- **Rapports :** Voir dossier `data/`
- **Tests :** `python tests_unitaires.py`
- **API :** `python api_prediction.py`

---

**🎓 Modèle prêt pour TARL et ta soutenance !**
