# 📂 STRUCTURE DU SERVICE PYTHON AI

```
backend/python-ai-service/
│
├── 📄 app.py                          # API Flask principale (endpoints REST)
├── 📄 requirements.txt                # Dépendances Python
├── 📄 Dockerfile                      # Configuration Docker
├── 📄 .dockerignore                   # Fichiers exclus du build Docker
├── 📄 .gitignore                      # Fichiers exclus de Git
├── 📄 .env.example                    # Template variables d'environnement
│
├── 📄 README.md                       # Documentation complète
├── 📄 QUICK_START.md                  # Guide de démarrage rapide (10 min)
├── 📄 STRUCTURE.md                    # Ce fichier
│
├── 📄 test_service.py                 # Script de test automatique
│
├── 📁 services/                       # Services de clustering
│   ├── __init__.py                    # Package Python
│   └── kmeans_service.py              # Service K-Means ✅
│
└── 📁 models/                         # Modèles entraînés (à créer)
    └── saved_models/                  # Modèles sauvegardés (.pkl)
```

---

## 📋 Description des fichiers

### `app.py` ⭐
**Rôle :** API REST Flask  
**Endpoints :**
- `GET /health` - Health check
- `POST /api/ml/cluster/kmeans` - Clustering K-Means
- `POST /api/ml/cluster/elbow` - Méthode du coude

**Lignes de code :** ~250  
**Dépendances :** flask, flask-cors, numpy

---

### `services/kmeans_service.py` ⭐
**Rôle :** Implémentation K-Means  
**Classe principale :** `KMeansClusteringService`  
**Méthodes :**
- `cluster()` - Clustering principal
- `find_optimal_k()` - Méthode du coude
- `_calculate_metrics()` - Calcul métriques qualité
- `_calculate_cluster_stats()` - Statistiques par cluster

**Lignes de code :** ~200  
**Dépendances :** scikit-learn, numpy

---

### `requirements.txt`
**Dépendances principales :**
- flask 3.0.0 - Framework web
- scikit-learn 1.3.0 - Machine learning
- numpy 1.24.3 - Calculs numériques
- pandas 2.0.3 - Manipulation données
- matplotlib 3.7.2 - Visualisations
- gunicorn 21.2.0 - Serveur production

---

### `Dockerfile` 🐳
**Base image :** python:3.10-slim  
**Port exposé :** 8000  
**CMD :** gunicorn (production)  
**Health check :** ✅ Activé

---

### `test_service.py` 🧪
**Tests inclus :**
1. Health check
2. K-Means avec données factices
3. Méthode du coude

**Usage :**
```bash
python test_service.py
```

---

## 🔄 Workflow typique

```
1. Client (Java) envoie requête POST /api/ml/cluster/kmeans
   ↓
2. app.py reçoit et valide la requête
   ↓
3. app.py appelle kmeans_service.cluster()
   ↓
4. kmeans_service normalise les données (StandardScaler)
   ↓
5. kmeans_service exécute K-Means (scikit-learn)
   ↓
6. kmeans_service calcule métriques (silhouette, etc.)
   ↓
7. app.py retourne résultat JSON
   ↓
8. Client (Java) reçoit labels + centroids + métriques
```

---

## 📊 Données en entrée (features matrix)

**Format :** `double[N][12]`  
**N** = nombre d'élèves  
**12 features par élève :**

| Index | Feature                    | Type   | Range      |
|-------|----------------------------|--------|------------|
| 0     | score_global               | Double | 0-100      |
| 1     | error_rate_obj1            | Double | 0-100      |
| 2     | error_rate_obj2            | Double | 0-100      |
| 3     | error_rate_obj3            | Double | 0-100      |
| 4     | error_rate_obj4            | Double | 0-100      |
| 5     | error_rate_obj5            | Double | 0-100      |
| 6     | average_time               | Double | 0-300      |
| 7     | max_difficulty (encodé)    | Double | 0,1,2,3    |
| 8     | questions_non_repondues    | Double | 0-30       |
| 9     | taux_abandon               | Double | 0-100      |
| 10    | consistance_reponses       | Double | 0-1        |
| 11    | dominant_error_type (enc.) | Double | 0,1,2      |

---

## 📤 Données en sortie

**Format :** JSON

```json
{
  "labels": [0, 1, 2, 0, 1, ...],           // Cluster assigné par élève
  "centroids": [[...], [...], [...]],       // Centres des 3 clusters
  "silhouetteScore": 0.75,                  // Qualité (0-1)
  "daviesBouldinIndex": 0.45,               // Similarité (0-∞, plus bas = mieux)
  "calinskiHarabaszScore": 125.3,           // Variance (0-∞, plus haut = mieux)
  "inertia": 234.5,                         // Distance intra-cluster
  "nIterations": 8,                         // Nombre d'itérations
  "clusterStats": [...]                     // Stats par cluster
}
```

---

## 🔧 Prochaines étapes (à implémenter)

- [ ] `services/dbscan_service.py` - DBSCAN clustering
- [ ] `services/comparison_service.py` - Comparaison K-Means vs DBSCAN
- [ ] `services/visualization_service.py` - Graphiques PCA/t-SNE
- [ ] `tests/` - Tests unitaires (pytest)
- [ ] Integration avec docker-compose

---

## 📝 Notes importantes

⚠️ **Normalisation obligatoire**  
Les données DOIVENT être normalisées (StandardScaler) avant K-Means.  
✅ C'est fait automatiquement dans `kmeans_service.py`

⚠️ **Nombre minimum d'élèves**  
Minimum requis : n_élèves ≥ n_clusters  
Recommandé : n_élèves ≥ 3 × n_clusters (pour k=3 → min 9 élèves)

⚠️ **Gestion NaN**  
Les valeurs NaN doivent être traitées AVANT l'envoi au service Python.  
Le service retournera une erreur 400 si NaN détectés.

---

**Version :** 1.0.0  
**Dernière mise à jour :** 20 octobre 2024

