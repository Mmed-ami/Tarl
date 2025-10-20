# 🎓 GUIDE COMPLET - ENTRAÎNEMENT K-MEANS

**Objectif :** Comprendre et réaliser un **vrai entraînement** de modèle K-Means avec sauvegarde et réutilisation

---

## 🔍 PARTIE 1 : COMPRENDRE L'ENTRAÎNEMENT

### 1.1 Qu'est-ce que "entraîner" un modèle ?

**En Machine Learning supervisé (ex: régression) :**
> Entraîner = apprendre les paramètres (poids) à partir de données étiquetées (X, y)

**En Clustering non supervisé (K-Means) :**
> Entraîner = **découvrir les centres (centroïdes)** des k groupes qui minimisent la variance intra-cluster

**Résultat de l'entraînement K-Means :**
- Les **k centroïdes** (vecteurs de features moyennes)
- Le **scaler** (μ et σ de chaque feature pour normalisation)
- Les **labels** d'entraînement (quel élève dans quel cluster)

---

### 1.2 Différence : fit() vs fit_predict() vs predict()

```python
# fit() : ENTRAÎNE le modèle (apprend les centroïdes)
model.fit(X_train)  
# → Modèle a appris les centres

# fit_predict() : ENTRAÎNE ET PRÉDIT sur mêmes données
labels = model.fit_predict(X_train)
# → Équivalent à : model.fit(X_train) puis model.predict(X_train)

# predict() : PRÉDIT sur nouvelles données (modèle déjà entraîné)
labels_new = model.predict(X_new)
# → Utilise les centres appris, ne réentraîne PAS
```

**Pour TARL :**
- `fit_predict()` → Clustering à la volée (chaque nouvelle classe)
- `fit()` + `save()` → Entraînement modèle de référence
- `load()` + `predict()` → Réutilisation modèle de référence

---

## 🛠️ PARTIE 2 : ENTRAÎNEMENT PRATIQUE

### 2.1 Collecte des données d'entraînement

**Option A : Données historiques (si disponibles)**

```sql
-- Extraire résultats de toutes les classes CE6 maths de l'année
SELECT 
    student_id,
    score_global,
    error_rate_objective_1,
    error_rate_objective_2,
    error_rate_objective_3,
    error_rate_objective_4,
    error_rate_objective_5,
    average_time_per_question,
    -- ...autres features
FROM test_results
WHERE level = 'CE6' 
  AND subject = 'maths' 
  AND completed = true
  AND test_date >= '2024-01-01';  -- Dernière année
```

**Objectif :** Minimum 100-200 élèves pour modèle robuste

---

**Option B : Données simulées (pour démonstration)**

```python
import numpy as np

# Générer 200 élèves fictifs avec profils réalistes
np.random.seed(42)
n_samples = 200

# Cluster 0 : Difficultés calcul (33%)
cluster_0 = np.random.normal([60, 30, 65, 25, 30, 20, 55, 1, 2, 15, 0.6, 1], 
                             [10, 8, 12, 8, 10, 5, 10, 0.5, 1, 5, 0.15, 0.3], 
                             (66, 12))

# Cluster 1 : Niveau moyen (33%)
cluster_1 = np.random.normal([75, 15, 25, 20, 20, 15, 45, 2, 1, 5, 0.75, 0], 
                             [8, 5, 8, 6, 7, 4, 8, 0.4, 0.5, 3, 0.1, 0.2], 
                             (67, 12))

# Cluster 2 : Bon niveau (33%)
cluster_2 = np.random.normal([88, 5, 10, 8, 10, 7, 35, 2.5, 0, 2, 0.85, 2], 
                             [6, 3, 5, 4, 5, 3, 6, 0.3, 0, 2, 0.1, 0.2], 
                             (67, 12))

# Combiner
features_train = np.vstack([cluster_0, cluster_1, cluster_2])
```

---

### 2.2 Entraînement du modèle

```python
from services.model_training_service import ModelTrainingService

# Créer service
trainer = ModelTrainingService()

# Entraîner et sauvegarder
result = trainer.train_and_save(
    features=features_train,
    n_clusters=3,
    model_name='kmeans_ce6_maths',
    metadata={
        'subject': 'maths',
        'level': 'CE6',
        'academic_year': '2024',
        'description': 'Modèle de référence CE6 maths basé sur 200 élèves'
    }
)

print(f"✅ Modèle sauvegardé : {result['model_path']}")
print(f"✅ Silhouette Score : {result['training_info']['metrics']['silhouetteScore']:.3f}")
```

**Fichiers créés :**
```
models/saved_models/
├── kmeans_ce6_maths_20241020_033000_model.pkl
├── kmeans_ce6_maths_20241020_033000_scaler.pkl
├── kmeans_ce6_maths_20241020_033000_metadata.json
├── kmeans_ce6_maths_latest_model.pkl  ← Lien vers dernier
├── kmeans_ce6_maths_latest_scaler.pkl
└── kmeans_ce6_maths_latest_metadata.json
```

---

### 2.3 Utilisation du modèle entraîné

```python
# Nouvelles données (1 nouvelle classe de 25 élèves)
features_new = ...  # Matrice 25×12

# Prédire avec modèle sauvegardé
result = trainer.predict_with_saved_model(
    features=features_new,
    model_name='kmeans_ce6_maths',
    version='latest'
)

print(f"Labels prédits : {result['labels']}")
print(f"Confiance moyenne : {np.mean(result['confidence_scores']):.2f}")
print(f"Modèle utilisé entraîné le : {result['model_used']['trained_at']}")
```

**Avantages :**
- ✅ Rapide (pas de réentraînement)
- ✅ Cohérent dans le temps
- ✅ Permet comparaison longitudinale

---

## 📊 PARTIE 3 : WORKFLOW COMPLET

### 3.1 Phase 1 : Entraînement initial (Début d'année)

```
┌────────────────────────────────────────────┐
│  SEPTEMBRE : Collecte données historiques  │
└──────────────────┬─────────────────────────┘
                   ↓
    Récupérer résultats année précédente
    (100-200 élèves si disponible)
                   ↓
┌────────────────────────────────────────────┐
│  Entraînement modèle de référence          │
└──────────────────┬─────────────────────────┘
                   ↓
    POST /api/ml/model/train
    {
      "features": [...],  // 200 élèves historiques
      "model_name": "kmeans_ce6_maths_2024",
      "metadata": {"year": "2024"}
    }
                   ↓
┌────────────────────────────────────────────┐
│  Sauvegarde modèle                         │
│  - kmeans_ce6_maths_2024_model.pkl         │
│  - kmeans_ce6_maths_2024_scaler.pkl        │
│  - metadata.json                           │
└────────────────────────────────────────────┘
```

---

### 3.2 Phase 2 : Utilisation courante (Année scolaire)

```
┌────────────────────────────────────────────┐
│  OCTOBRE-JUIN : Nouvelles classes          │
└──────────────────┬─────────────────────────┘
                   ↓
    Nouvelle classe 6AEP1 passe tests
    (25 élèves)
                   ↓
    ┌──────────────────┐
    │  CHOIX :         │
    └─────┬────────┬───┘
          │        │
          ↓        ↓
    Option A    Option B
    Modèle      Clustering
    sauvegardé  adaptatif
          │        │
          ↓        ↓
    Rapide      Optimal
    Cohérent    Personnalisé
```

**Option A : Utiliser modèle sauvegardé**
```python
POST /api/ml/model/predict
{
  "features": [...],  // 25 élèves nouveaux
  "model_name": "kmeans_ce6_maths_2024"
}
```

**Option B : Clustering adaptatif (actuel)**
```python
POST /api/ml/cluster/kmeans
{
  "features": [...],  // 25 élèves
  "n_clusters": 3
}
```

---

### 3.3 Phase 3 : Réentraînement périodique

```
┌────────────────────────────────────────────┐
│  FIN D'ANNÉE : Réentraînement              │
└──────────────────┬─────────────────────────┘
                   ↓
    Agréger toutes données année
    (10 classes × 25 élèves = 250 élèves)
                   ↓
    Réentraîner modèle avec données enrichies
                   ↓
    Comparer ancien vs nouveau modèle
                   ↓
    Sauvegarder nouvelle version
```

---

## 🚀 PARTIE 4 : ENDPOINTS À AJOUTER

### Endpoint 1 : Entraîner modèle

```python
@app.route('/api/ml/model/train', methods=['POST'])
def train_model():
    """
    Entraîne et sauvegarde un modèle K-Means
    
    Body:
    {
      "features": [[...], ...],
      "n_clusters": 3,
      "model_name": "kmeans_ce6_maths",
      "metadata": {
        "subject": "maths",
        "level": "CE6",
        "year": "2024"
      }
    }
    
    Returns:
    {
      "success": true,
      "model_path": "models/saved_models/...",
      "training_info": {...},
      "metrics": {...}
    }
    """
```

---

### Endpoint 2 : Prédire avec modèle sauvegardé

```python
@app.route('/api/ml/model/predict', methods=['POST'])
def predict_with_model():
    """
    Prédit avec modèle sauvegardé
    
    Body:
    {
      "features": [[...], ...],
      "model_name": "kmeans_ce6_maths",
      "version": "latest"
    }
    
    Returns:
    {
      "labels": [0, 1, 2, ...],
      "confidence_scores": [0.85, 0.92, ...],
      "model_used": {...}
    }
    """
```

---

### Endpoint 3 : Lister modèles

```python
@app.route('/api/ml/model/list', methods=['GET'])
def list_models():
    """
    Liste tous les modèles sauvegardés
    
    Returns:
    [
      {
        "model_name": "kmeans_ce6_maths",
        "trained_at": "2024-10-20T03:30:00",
        "n_training_samples": 200,
        "metrics": {...}
      },
      ...
    ]
    """
```

---

### Endpoint 4 : Comparer avec référence

```python
@app.route('/api/ml/model/compare', methods=['POST'])
def compare_with_reference():
    """
    Compare clustering actuel avec modèle de référence
    
    Body:
    {
      "features": [[...], ...],
      "labels_new": [0, 1, 2, ...],
      "model_name": "kmeans_ce6_maths"
    }
    
    Returns:
    {
      "adjustedRandIndex": 0.75,
      "normalizedMutualInfo": 0.82,
      "interpretation": "...",
      "recommendation": "..."
    }
    """
```

---

## 📝 PARTIE 5 : EXEMPLE PRATIQUE COMPLET

### Scénario : Entraînement pour CE6 Maths

#### **Étape 1 : Préparer données d'entraînement**

```python
# Fichier : train_kmeans_ce6_maths.py

import numpy as np
from services.model_training_service import ModelTrainingService

# Option A : Charger depuis CSV
import pandas as pd
df = pd.read_csv('data/test_results_ce6_maths_historique.csv')
features = df[[
    'score_global', 'error_obj1', 'error_obj2', 'error_obj3',
    'error_obj4', 'error_obj5', 'avg_time', 'difficulty',
    'questions_non_repondues', 'taux_abandon', 
    'consistance', 'error_type'
]].values

# Option B : Générer données simulées (pour démo)
features = np.random.rand(200, 12) * 100

print(f"📊 Données d'entraînement : {features.shape[0]} élèves")
```

---

#### **Étape 2 : Entraîner et sauvegarder**

```python
# Créer service d'entraînement
trainer = ModelTrainingService(models_dir='models/saved_models')

# Entraîner
result = trainer.train_and_save(
    features=features,
    n_clusters=3,
    model_name='kmeans_ce6_maths',
    metadata={
        'subject': 'maths',
        'level': 'CE6',
        'academic_year': '2024-2025',
        'school': 'École Fakih Abdessalam Ezzahraoui',
        'description': 'Modèle de référence CE6 maths 2024-2025',
        'data_source': 'Tests positionnement septembre 2024'
    }
)

# Afficher résultats
print("=" * 60)
print("✅ ENTRAÎNEMENT TERMINÉ")
print("=" * 60)
print(f"Modèle sauvegardé : {result['model_path']}")
print(f"Silhouette Score : {result['training_info']['metrics']['silhouetteScore']:.3f}")
print(f"Davies-Bouldin : {result['training_info']['metrics']['daviesBouldinIndex']:.3f}")
print(f"Calinski-Harabasz : {result['training_info']['metrics']['calinskiHarabaszScore']:.1f}")
print(f"Itérations : {result['training_info'].get('n_iterations', 'N/A')}")
```

---

#### **Étape 3 : Vérifier modèle sauvegardé**

```python
# Lister tous les modèles
models = trainer.list_saved_models()

print("\n📋 MODÈLES DISPONIBLES :")
for model_info in models:
    print(f"  - {model_info['model_name']}")
    print(f"    Entraîné le : {model_info['trained_at']}")
    print(f"    Échantillons : {model_info['n_training_samples']}")
    print(f"    Silhouette : {model_info['metrics']['silhouetteScore']:.3f}")
    print()
```

---

#### **Étape 4 : Utiliser modèle pour prédire**

```python
# Nouvelle classe arrive (25 élèves)
features_new_class = np.random.rand(25, 12) * 100

# Prédire avec modèle sauvegardé
result_pred = trainer.predict_with_saved_model(
    features=features_new_class,
    model_name='kmeans_ce6_maths',
    version='latest'
)

print("\n🔮 PRÉDICTION SUR NOUVELLE CLASSE :")
print(f"Labels : {result_pred['labels']}")
print(f"Confiance moyenne : {np.mean(result_pred['confidence_scores']):.2f}")
print(f"Modèle utilisé entraîné le : {result_pred['model_used']['trained_at']}")
```

---

#### **Étape 5 : Comparer avec clustering adaptatif**

```python
from services.kmeans_service import KMeansClusteringService

# Clustering adaptatif (à la volée)
kmeans_service = KMeansClusteringService()
result_adaptive = kmeans_service.cluster(features_new_class, n_clusters=3)
labels_adaptive = np.array(result_adaptive['labels'])

# Comparer
comparison = trainer.compare_with_reference(
    features=features_new_class,
    labels_new=labels_adaptive,
    model_name='kmeans_ce6_maths'
)

print("\n🔍 COMPARAISON MODÈLE DE RÉFÉRENCE VS ADAPTATIF :")
print(f"ARI : {comparison['adjustedRandIndex']:.3f}")
print(f"NMI : {comparison['normalizedMutualInfo']:.3f}")
print(f"Interprétation : {comparison['interpretation']}")
print(f"Recommandation : {comparison['recommendation']}")
```

---

## 🎯 PARTIE 6 : STRATÉGIES D'ENTRAÎNEMENT

### 6.1 Stratégie "Modèle global"

**Principe :** Un seul modèle pour toutes les classes d'un niveau

```
Entraînement :
- Toutes données CE6 maths (200+ élèves)
- 1 modèle commun

Utilisation :
- Chaque nouvelle classe CE6 → prédit avec ce modèle

Avantage : Cohérence entre classes
Inconvénient : Moins adapté à spécificités locales
```

---

### 6.2 Stratégie "Modèle par école"

**Principe :** Un modèle par établissement

```
Entraînement :
- Données École Fakih seulement
- 1 modèle par école

Utilisation :
- Classes de cette école → modèle spécifique

Avantage : Adapté au contexte local
Inconvénient : Nécessite assez de données par école
```

---

### 6.3 Stratégie "Adaptatif avec référence" ⭐ RECOMMANDÉ TARL

**Principe :** Hybride

```
1. Entraîner modèle de référence (données historiques)
2. Pour nouvelle classe :
   a. Faire clustering adaptatif (fit_predict)
   b. Comparer avec référence (ARI)
   c. Si ARI > 0.7 → Utiliser référence (cohérence)
      Si ARI < 0.5 → Utiliser adaptatif (spécificité)
```

**Avantages :**
- ✅ Cohérence si population stable
- ✅ Adaptation si population change
- ✅ Validation automatique

---

## 🧪 PARTIE 7 : TESTS D'ENTRAÎNEMENT

### Test 1 : Entraînement sur données factices

```python
# test_training.py

from services.model_training_service import ModelTrainingService
import numpy as np

# Données factices
features = np.random.rand(100, 12) * 100
trainer = ModelTrainingService()

# Entraîner
result = trainer.train_and_save(
    features=features,
    model_name='test_model'
)

assert result['success'] == True
assert os.path.exists(result['model_path'])
print("✅ Test entraînement OK")
```

---

### Test 2 : Chargement modèle

```python
# Charger
model, scaler, metadata = trainer.load_model('test_model', 'latest')

assert model is not None
assert scaler is not None
print("✅ Test chargement OK")
```

---

### Test 3 : Prédiction

```python
# Nouvelles données
features_new = np.random.rand(10, 12) * 100

# Prédire
result = trainer.predict_with_saved_model(
    features=features_new,
    model_name='test_model'
)

assert len(result['labels']) == 10
print("✅ Test prédiction OK")
```

---

## 📋 PARTIE 8 : CHECKLIST ENTRAÎNEMENT

### Avant l'entraînement
- [ ] Collecter données (minimum 50 élèves, idéal 100-200)
- [ ] Vérifier qualité données (pas de NaN)
- [ ] Préparer metadata (level, subject, year)

### Pendant l'entraînement
- [ ] Normalisation appliquée
- [ ] Choisir bon k (méthode du coude)
- [ ] Calculer métriques qualité
- [ ] Vérifier Silhouette > 0.5

### Après l'entraînement
- [ ] Modèle sauvegardé (.pkl)
- [ ] Scaler sauvegardé (.pkl)
- [ ] Metadata sauvegardées (.json)
- [ ] Tester chargement
- [ ] Tester prédiction sur nouvelles données

---

## 🎯 PROCHAINE ÉTAPE POUR TOI

**Veux-tu que je :**

**A)** Ajoute les endpoints d'entraînement à `app.py` ?

**B)** Crée un script d'entraînement complet prêt à l'emploi ?

**C)** Génère des données fictives pour tester l'entraînement ?

**D)** Explique juste le concept sans implémenter ?

**Dis-moi et je continue ! 🚀**


