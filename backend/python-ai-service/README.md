# 🤖 TARL AI Service - Python Microservice

Service de clustering intelligent pour la plateforme TARL (Teaching at the Right Level).

## 📋 Description

Ce service Python fournit des algorithmes de machine learning pour regrouper automatiquement les élèves en parcours d'apprentissage adaptatifs basés sur leurs résultats de tests.

### Fonctionnalités

- ✅ **K-Means Clustering** : Regroupement en 3 parcours (Renforcement, Standard, Approfondissement)
- ✅ **Méthode du coude** : Détermination automatique du nombre optimal de clusters
- ✅ **Métriques de qualité** : Silhouette, Davies-Bouldin, Calinski-Harabasz
- 🔄 **DBSCAN** : Validation croisée (à venir)
- 📊 **Visualisations** : Graphiques PCA (à venir)

## 🚀 Installation et Démarrage

### Prérequis

- Python 3.10+
- pip

### Installation locale

```bash
# Se placer dans le répertoire
cd backend/python-ai-service

# Créer un environnement virtuel
python -m venv venv

# Activer l'environnement
# Windows:
venv\Scripts\activate
# Linux/Mac:
source venv/bin/activate

# Installer les dépendances
pip install -r requirements.txt

# Lancer le service
python app.py
```

Le service démarre sur `http://localhost:8000`

### Avec Docker

```bash
# Build de l'image
docker build -t tarl-python-ai .

# Lancer le conteneur
docker run -p 8000:8000 tarl-python-ai

# Ou avec docker-compose (depuis la racine du projet)
docker-compose up python-ai-service
```

## 📡 Endpoints API

### Health Check

```bash
GET /health
```

**Réponse :**
```json
{
  "status": "healthy",
  "service": "TARL AI Clustering Service",
  "version": "1.0.0"
}
```

### K-Means Clustering

```bash
POST /api/ml/cluster/kmeans
Content-Type: application/json

{
  "features": [
    [80.0, 10.0, 20.0, 15.0, 25.0, 10.0, 45.0, 2.0, 0, 0.0, 0.5, 1.0],
    [60.0, 30.0, 40.0, 35.0, 50.0, 20.0, 60.0, 1.0, 2, 10.0, 0.8, 0.0],
    ...
  ],
  "n_clusters": 3,
  "random_state": 42,
  "n_init": 10
}
```

**Paramètres :**
- `features` : Matrice N×12 (N élèves, 12 features)
  - [0] : score_global
  - [1-5] : error_rate_obj1-5
  - [6] : average_time
  - [7] : max_difficulty (encodé)
  - [8] : questions_non_repondues
  - [9] : taux_abandon
  - [10] : consistance_reponses
  - [11] : dominant_error_type (encodé)
- `n_clusters` : Nombre de clusters (défaut: 3)
- `random_state` : Seed pour reproductibilité
- `n_init` : Nombre d'initialisations

**Réponse :**
```json
{
  "labels": [0, 1, 2, 0, 1, ...],
  "centroids": [[...], [...], [...]],
  "silhouetteScore": 0.75,
  "daviesBouldinIndex": 0.45,
  "calinskiHarabaszScore": 125.3,
  "inertia": 234.5,
  "nIterations": 8,
  "clusterStats": [
    {
      "clusterId": 0,
      "size": 10,
      "avgScore": 75.5,
      "avgTime": 45.2,
      "avgQuestionsNonRepondues": 0.5,
      "avgTauxAbandon": 2.3,
      "avgErrors": {
        "obj1": 15.2,
        "obj2": 20.5,
        ...
      }
    },
    ...
  ]
}
```

### Méthode du Coude

```bash
POST /api/ml/cluster/elbow
Content-Type: application/json

{
  "features": [[...], ...],
  "k_min": 2,
  "k_max": 7
}
```

**Réponse :**
```json
{
  "k_values": [2, 3, 4, 5, 6, 7],
  "inertias": [234.5, 145.2, 98.7, 76.3, 65.1, 58.9],
  "silhouette_scores": [0.45, 0.68, 0.72, 0.69, 0.65, 0.61]
}
```

## 🧪 Tests

```bash
# Test manuel avec curl
curl http://localhost:8000/health

# Test clustering avec données factices
curl -X POST http://localhost:8000/api/ml/cluster/kmeans \
  -H "Content-Type: application/json" \
  -d '{
    "features": [[80, 10, 20, 15, 25, 10, 45, 2, 0, 0, 0.5, 1], 
                 [60, 30, 40, 35, 50, 20, 60, 1, 2, 10, 0.8, 0]],
    "n_clusters": 2
  }'
```

## 📊 Métriques de Qualité

### Silhouette Score
- **Range** : [-1, 1]
- **Optimal** : Proche de 1
- **Signification** : Cohésion intra-cluster et séparation inter-cluster

### Davies-Bouldin Index
- **Range** : [0, +∞]
- **Optimal** : Proche de 0
- **Signification** : Similarité moyenne entre clusters

### Calinski-Harabasz Score
- **Range** : [0, +∞]
- **Optimal** : Plus élevé
- **Signification** : Ratio variance inter-cluster / intra-cluster

## 🔧 Configuration

Variables d'environnement (fichier `.env`) :

```env
FLASK_ENV=production
HOST=0.0.0.0
PORT=8000
LOG_LEVEL=INFO
DEFAULT_N_CLUSTERS=3
```

## 📝 Logs

Les logs sont affichés sur stdout avec le format :
```
2024-01-20 10:30:45 - app - INFO - 📥 Requête K-Means reçue
2024-01-20 10:30:45 - kmeans_service - INFO - 🔵 K-Means: 25 élèves, 12 features, k=3
2024-01-20 10:30:45 - kmeans_service - INFO - ✓ Normalisation terminée
2024-01-20 10:30:46 - kmeans_service - INFO - ✓ Clustering terminé en 8 itérations
2024-01-20 10:30:46 - kmeans_service - INFO - ✓ Silhouette Score: 0.753
2024-01-20 10:30:46 - app - INFO - ✅ K-Means terminé
```

## 🐛 Dépannage

### Le service ne démarre pas
```bash
# Vérifier les dépendances
pip list

# Réinstaller
pip install -r requirements.txt --force-reinstall
```

### Port 8000 déjà utilisé
```bash
# Windows
netstat -ano | findstr :8000

# Linux/Mac
lsof -i :8000
```

### Erreur de clustering
- Vérifier que `features` est une matrice 2D
- Vérifier que nombre d'élèves ≥ n_clusters
- Vérifier qu'il n'y a pas de NaN dans les données

## 📚 Documentation Technique

- [Scikit-learn K-Means](https://scikit-learn.org/stable/modules/generated/sklearn.cluster.KMeans.html)
- [Flask Documentation](https://flask.palletsprojects.com/)
- [Méthode du coude](https://en.wikipedia.org/wiki/Elbow_method_(clustering))

## 🤝 Contribution

Ce service fait partie de la plateforme TARL. Pour contribuer, consultez le README principal du projet.

## 📄 Licence

Projet éducatif - Plateforme TARL

---

**Version** : 1.0.0  
**Auteur** : TARL Platform Team  
**Date** : Janvier 2024

