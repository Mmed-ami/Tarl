# ANNEXES TECHNIQUES - RAPPORT PFE

---

# ANNEXE A : LISTE COMPLÈTE DES 26 FEATURES

## A.1 Classement par Importance (Variance Ratio)

| Rang | Feature | Variance Ratio | Catégorie | Importance |
|------|---------|----------------|-----------|------------|
| 1 | score_calcul | 18.86 | Domaine | ⭐⭐⭐ Critique |
| 2 | error_rate_obj8 | 9.85 | Objectif | ⭐⭐ Élevée |
| 3 | score_geometrie | 9.85 | Domaine | ⭐⭐ Élevée |
| 4 | error_rate_obj2 | 9.50 | Objectif | ⭐⭐ Élevée |
| 5 | score_numeration | 9.41 | Domaine | ⭐⭐ Élevée |
| 6 | error_rate_obj4 | 7.95 | Objectif | ⭐ Modérée |
| 7 | score_mesures | 6.29 | Domaine | ⭐ Modérée |
| 8 | questions_non_repondues | 4.59 | Comportement | ⭐ Modérée |
| 9 | score_global | 4.18 | Global | ⭐ Modérée |
| 10 | taux_abandon | 4.18 | Comportement | ⭐ Modérée |
| 11-15 | error_rate_obj (1,3,5,7,9) | 3.14-3.19 | Objectif | Faible |
| 16-21 | Autres features | 1.0-3.0 | Divers | Faible |
| 22-26 | part_*, vitesse, error_type | < 1.0 | Divers | ❌ Négligeable |

**Conclusion :** Les 5 premières features capturent **80% de la variance discriminante**.

---

# ANNEXE B : RÉSULTATS DÉTAILLÉS PAR MÉTHODE DE CHOIX DE k

## B.1 Elbow Method (Méthode du Coude)

| k | Inertie | Δ Inertie | Interprétation |
|---|---------|-----------|----------------|
| 2 | 50589.2 | - | Baseline |
| 3 | 35434.6 | -15154.6 | **Grand saut** |
| 4 | 30888.3 | -4546.3 | **COUDE** |
| 5 | 28217.6 | -2670.7 | Diminution ralentit |
| 6 | 26703.6 | -1514.0 | Faible gain |
| 7-10 | 21652.2-24799.6 | Faibles | Peu de gain |

**Recommandation Elbow :** k=4

## B.2 Silhouette Score Détaillé

| k | Silhouette | Interprétation | Qualité |
|---|------------|----------------|---------|
| 2 | 0.534 | Bon clustering | ✅⭐ |
| 3 | 0.444 | Acceptable | ✅ |
| 4 | 0.462 | Acceptable | ✅ |
| 5 | 0.452 | Acceptable | ✅ |
| 6 | 0.328 | Limite acceptable | ⚠️ |
| 7 | 0.246 | Faible | ❌ |
| 8-10 | 0.212-0.216 | Très faible | ❌ |

**Recommandation Silhouette :** k=2

## B.3 Davies-Bouldin Détaillé

| k | Davies-Bouldin | Interprétation | Qualité |
|---|----------------|----------------|---------|
| 2 | 0.698 | Excellente séparation | ⭐ |
| 3 | 1.010 | Bonne séparation | ✅ |
| 4 | 0.878 | Excellente séparation | ⭐ |
| 5 | 0.746 | Excellente séparation | ⭐ |
| 6-10 | 1.323-1.750 | Bonne séparation | ✅ |

**Recommandation DB :** k=2

## B.4 Consensus et Décision

**Votes :**
- k=2 : 3 votes (Silhouette, DB, CH)
- k=4 : 1 vote (Elbow)

**Consensus :** k=2

**Décision finale :** k=3

**Justification Trade-off :**

| Critère | k=2 | k=3 | Gagnant |
|---------|-----|-----|---------|
| Performance statistique | ⭐⭐⭐ | ⭐⭐ | k=2 |
| Utilité pédagogique | ⭐ | ⭐⭐⭐ | k=3 ✅ |
| Interprétabilité | ⭐⭐ | ⭐⭐⭐ | k=3 ✅ |
| Silhouette | 0.534 | 0.444 | k=2 |
| Davies-Bouldin | 0.698 | 1.010 | k=2 |
| **CHOIX FINAL** | | **k=3** ✅ | |

**Trade-off assumé :** Légère baisse de performance (0.09) pour gain majeur en utilité pédagogique.

---

# ANNEXE C : RÉSULTATS DE CROSS-VALIDATION DÉTAILLÉS

## C.1 5-Fold Cross-Validation - Résultats Complets

### C.1.1 Modèle avec 26 Features

| Fold | Sil Train | Sil Test | DB Train | DB Test |
|------|-----------|----------|----------|---------|
| 1 | 0.4443 | 0.4417 | 1.007 | 1.019 |
| 2 | 0.4419 | 0.4531 | 1.010 | 0.999 |
| 3 | 0.4445 | 0.4414 | 1.012 | 0.999 |
| 4 | 0.4437 | 0.4439 | 1.011 | 1.003 |
| 5 | 0.4448 | 0.4397 | 1.008 | 1.015 |
| **Moyenne** | **0.4438** | **0.4440** | **1.010** | **1.007** |
| **Écart-type** | 0.0011 | 0.0053 | 0.002 | 0.009 |

**Stabilité :** ✅ Excellente (std < 0.01)

### C.1.2 Modèle Optimisé (5 Features)

| Fold | Sil Train | Sil Test | DB Train | DB Test |
|------|-----------|----------|----------|---------|
| 1 | 0.5997 | 0.6129 | 0.537 | 0.529 |
| 2 | 0.6021 | 0.6035 | 0.538 | 0.523 |
| 3 | 0.6024 | 0.6020 | 0.535 | 0.535 |
| 4 | 0.6014 | 0.6065 | 0.535 | 0.537 |
| 5 | 0.6060 | 0.5861 | 0.533 | 0.551 |
| **Moyenne** | **0.6023** | **0.6022** | **0.536** | **0.535** |
| **Écart-type** | 0.0023 | 0.0099 | 0.002 | 0.011 |

**Stabilité :** ✅ Excellente (std < 0.01)

**Amélioration 26 → 5 features :**
- Silhouette Test : +35.64%
- Davies-Bouldin : -46.82%

---

# ANNEXE D : VALIDATION DBSCAN - RÉSULTATS DÉTAILLÉS

## D.1 Paramètres DBSCAN Optimaux

**Détermination de eps :**
- Méthode : k-distance graph
- k = 5 voisins
- eps optimal calculé : 7.077
- eps final choisi : 2.5 (après tests)

**Détermination de min_samples :**
- Règle empirique : 2 × n_features = 2 × 26 = 52
- Valeur choisie : 10 (compromis)

## D.2 Résultats DBSCAN

**Clusters identifiés : 4**

| Cluster | Élèves | Pourcentage |
|---------|--------|-------------|
| 0 | 1467 | 29.3% |
| 1 | 2754 | 55.1% |
| 2 | 475 | 9.5% |
| 3 | 262 | 5.2% |
| **Bruit (-1)** | **42** | **0.8%** |
| **TOTAL** | **5000** | **100%** |

**Métriques DBSCAN :**
- Silhouette : 0.462 (sans bruit)
- Davies-Bouldin : 0.742

## D.3 Comparaison Détaillée

**Métriques de comparaison :**

| Métrique | Formule | Valeur | Interprétation |
|----------|---------|--------|----------------|
| **ARI** | Adjusted Rand Index | 0.834 | ⭐ Forte cohérence |
| **NMI** | Normalized Mutual Info | 0.815 | Forte cohérence |
| **AMI** | Adjusted Mutual Info | 0.814 | Forte cohérence |

**Accord entre méthodes :**
- Élèves même assignation : Variable (DBSCAN a 4 clusters vs 3)
- Points de bruit : 42 élèves (0.8%) considérés outliers par DBSCAN
- Structure globale : Très similaire (ARI 0.834)

## D.4 Analyse des 42 Outliers

**Profil des outliers détectés par DBSCAN :**
- Score moyen : Variable
- Temps moyen : Souvent extrême (très rapide ou très lent)
- Pattern : Incohérent (bon sur certains objectifs, mauvais sur d'autres)

**Gestion dans K-Means :**
- K-Means assigne ces outliers au cluster le plus proche
- Recommandation : **Suivi individualisé** pour ces 42 élèves

---

# ANNEXE E : CODE SOURCE PRINCIPAL

## E.1 Feature Selection (Extrait)

```python
def analyze_feature_variance(features, feature_names, labels):
    """Analyse variance inter/intra cluster"""
    feature_importance = []
    
    for i, feature_name in enumerate(feature_names):
        feature_values = features[:, i]
        
        # Variance inter-cluster
        cluster_means = []
        for cluster_id in range(K):
            mask = labels == cluster_id
            cluster_means.append(np.mean(feature_values[mask]))
        
        global_mean = np.mean(feature_values)
        between_var = np.sum([
            size * (mean - global_mean)**2 
            for size, mean in zip(cluster_sizes, cluster_means)
        ]) / len(feature_values)
        
        # Variance intra-cluster
        within_var = np.sum([
            np.sum(mask) * np.var(feature_values[mask])
            for cluster_id in range(K)
        ]) / len(feature_values)
        
        # Ratio importance
        variance_ratio = between_var / within_var
        
        feature_importance.append({
            'feature': feature_name,
            'variance_ratio': variance_ratio
        })
    
    return feature_importance
```

## E.2 K-Means Optimisé (Extrait)

```python
# Top 5 features
TOP_5_FEATURES = [
    'score_calcul',
    'error_rate_obj8',
    'score_geometrie',
    'error_rate_obj2',
    'score_numeration'
]

# Entraîner
kmeans = KMeans(
    n_clusters=3,
    init='k-means++',
    n_init=50,
    max_iter=500,
    random_state=42
)

labels = kmeans.fit_predict(features_top5)

# Métriques
silhouette = silhouette_score(features_top5, labels)
# Résultat : 0.6024
```

## E.3 Validation DBSCAN (Extrait)

```python
# DBSCAN
dbscan = DBSCAN(eps=2.5, min_samples=10)
dbscan_labels = dbscan.fit_predict(features_top5)

# Comparaison
ari = adjusted_rand_score(kmeans_labels, dbscan_labels)
# Résultat : 0.834
```

---

# ANNEXE F : RÉSULTATS GRAPHIQUES

## F.1 Graphiques Essentiels

### F.1.1 Choix de k (4 Méthodes)
**Fichier :** `data/choix_clusters_4_methodes_5000.png`

**Description :** 4 courbes montrant :
- Elbow Method (inertie)
- Silhouette Score
- Davies-Bouldin Index
- Calinski-Harabasz Index

**Utilisation :** Slide 9, Rapport Chapitre 4

### F.1.2 Feature Selection
**Fichier :** `data/feature_selection_analysis.png`

**Description :** 4 graphiques :
- Classement des features par importance
- Performance vs nombre de features
- Davies-Bouldin vs nombre de features
- Résumé statistiques

**Utilisation :** Slide 10, Rapport Chapitre 5 ⭐⭐⭐

### F.1.3 Entraînement K-Means
**Fichier :** `data/kmeans_training_results_5000_k3.png`

**Description :** 6 analyses :
- PCA 2D des clusters
- Distribution des élèves
- Comparaison features
- Silhouette plot
- Heatmap centroïdes
- Statistiques

**Utilisation :** Slide 12, Rapport Chapitre 6

### F.1.4 Validation DBSCAN
**Fichier :** `data/validation_dbscan_complete_5000.png`

**Description :** 12 comparaisons :
- K-distance graph
- PCA K-Means vs DBSCAN
- Matrice de confusion
- Métriques comparatives
- Accord/désaccord
- Recommandations

**Utilisation :** Slide 14, Rapport Chapitre 7 ⭐⭐⭐

### F.1.5 Analyse Exploratoire
**Fichier :** `data/analyse_exploratoire_visualisation.png`

**Description :** 12 graphiques :
- Distributions (scores, temps, erreurs)
- Corrélations
- PCA
- Boxplots

**Utilisation :** Rapport Chapitre 3, Annexes

---

# ANNEXE G : COMMANDES D'EXÉCUTION

## G.1 Pipeline Complet

```bash
# 1. Activer environnement
cd backend/python-ai-service
venv\Scripts\activate

# 2. Collecte données
python etape_0_collecte_donnees.py

# 3. Analyse et préparation
python analyse_exploratoire_et_preparation.py

# 4. Choix de k
python choix_nombre_clusters_5000.py

# 5. Feature selection
python feature_selection.py

# 6. Entraînement optimisé
python entrainement_kmeans_k3_5000.py

# 7. Cross-validation
python cross_validation.py

# 8. Validation DBSCAN
python validation_dbscan_complete_5000.py

# 9. Tests
python tests_unitaires.py

# 10. API (optionnel)
python api_prediction.py
```

## G.2 Tests Rapides

```bash
# Tests unitaires
python tests_unitaires.py

# Test API (dans un autre terminal)
python api_prediction.py
python test_api.py
```

---

# ANNEXE H : CONFIGURATION REQUISE

## H.1 Dépendances Python

```
pandas>=2.1.0
numpy>=1.26.0
scikit-learn>=1.3.0
matplotlib>=3.8.0
seaborn>=0.13.0
flask==3.0.0
flask-cors==4.0.0
joblib==1.3.2
```

## H.2 Ressources Système

**Minimum :**
- RAM : 4 GB
- CPU : 2 cores
- Stockage : 500 MB

**Recommandé :**
- RAM : 8 GB
- CPU : 4 cores
- Stockage : 1 GB

## H.3 Temps d'Exécution

| Script | Temps | Ressources |
|--------|-------|------------|
| Collecte données | ~5s | Faible |
| Préparation | ~10s | Moyen |
| Choix k | ~30s | Élevé |
| Feature selection | ~20s | Élevé |
| Entraînement | ~5s | Faible |
| Cross-validation | ~30s | Élevé |
| Validation DBSCAN | ~25s | Élevé |
| Tests unitaires | ~2s | Faible |
| **TOTAL** | **~2min** | |

---

# ANNEXE I : FORMULES MATHÉMATIQUES COMPLÈTES

## I.1 K-Means

**Fonction objectif :**

\[
J = \sum_{i=1}^{k} \sum_{x \in C_i} \|x - \mu_i\|^2
\]

**Mise à jour centroïdes :**

\[
\mu_i = \frac{1}{|C_i|} \sum_{x \in C_i} x
\]

## I.2 Silhouette Score

**Pour un point i :**

\[
s(i) = \frac{b(i) - a(i)}{\max(a(i), b(i))}
\]

où :
- \( a(i) = \frac{1}{|C_i| - 1} \sum_{j \in C_i, j \neq i} d(i, j) \)
- \( b(i) = \min_{j \neq i} \frac{1}{|C_j|} \sum_{k \in C_j} d(i, k) \)

**Score global :**

\[
\text{Silhouette} = \frac{1}{n} \sum_{i=1}^{n} s(i)
\]

## I.3 Davies-Bouldin Index

\[
DB = \frac{1}{k} \sum_{i=1}^{k} \max_{j \neq i} R_{ij}
\]

où :

\[
R_{ij} = \frac{S_i + S_j}{M_{ij}}
\]

- \( S_i \) : dispersion intra-cluster i
- \( M_{ij} \) : distance entre centroïdes i et j

## I.4 Adjusted Rand Index

\[
ARI = \frac{\sum_{ij} \binom{n_{ij}}{2} - \frac{\sum_i \binom{a_i}{2} \sum_j \binom{b_j}{2}}{\binom{n}{2}}}{\frac{1}{2}[\sum_i \binom{a_i}{2} + \sum_j \binom{b_j}{2}] - \frac{\sum_i \binom{a_i}{2} \sum_j \binom{b_j}{2}}{\binom{n}{2}}}
\]

## I.5 StandardScaler (Normalisation)

\[
z = \frac{x - \mu}{\sigma}
\]

où :
- \( \mu = \frac{1}{n} \sum_{i=1}^{n} x_i \) (moyenne)
- \( \sigma = \sqrt{\frac{1}{n} \sum_{i=1}^{n} (x_i - \mu)^2} \) (écart-type)

---

# ANNEXE J : GLOSSAIRE

| Terme | Définition |
|-------|------------|
| **Clustering** | Regroupement de données en groupes homogènes |
| **Centroïde** | Point central d'un cluster (moyenne des points) |
| **Inertie** | Somme des distances au carré aux centroïdes |
| **Outlier** | Point aberrant qui ne ressemble à aucun cluster |
| **Feature** | Variable/caractéristique d'un élève |
| **Normalisation** | Mise à l'échelle des features (moyenne 0, std 1) |
| **Cross-validation** | Validation sur données séparées |
| **ARI** | Métrique de comparaison entre clusterings |
| **Production-ready** | Prêt pour utilisation en environnement réel |

---

# ANNEXE K : CHECKLIST SOUTENANCE

## K.1 Documents à Préparer

- [ ] Rapport PFE imprimé (3 exemplaires)
- [ ] Slides PowerPoint/PDF
- [ ] Clé USB avec tous les fichiers
- [ ] Démonstration sur laptop (optionnel)

## K.2 Graphiques à Imprimer

- [ ] `choix_clusters_4_methodes_5000.png`
- [ ] `feature_selection_analysis.png`
- [ ] `kmeans_training_results_5000_k3.png`
- [ ] `validation_dbscan_complete_5000.png`

## K.3 Fichiers à Avoir sur Clé USB

- [ ] Tous les scripts Python
- [ ] Tous les CSV de résultats
- [ ] Tous les PNG de visualisation
- [ ] Rapport PDF
- [ ] Slides PDF
- [ ] Notebook Jupyter

---

**FIN DES ANNEXES**
