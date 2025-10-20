# 📊 DIAGRAMMES MERMAID POUR TA SOUTENANCE

Ces diagrammes sont prêts à être copiés dans tes slides PowerPoint ou rapport.

---

## 🎯 DIAGRAMME 1 : WORKFLOW GLOBAL

```mermaid
graph TB
    A[Élèves passent tests TARL] --> B[Résultats stockés PostgreSQL]
    B --> C[AI Service Java extrait features]
    C --> D{Préparation données}
    
    D --> E[Nettoyage NaN, outliers]
    E --> F[Encodage catégorielles]
    F --> G[Construction matrice N×12]
    G --> H[Normalisation StandardScaler]
    
    H --> I[Python AI Service]
    
    I --> J[K-Means k=3]
    J --> K[Calcul métriques qualité]
    K --> L{Validation}
    
    L -->|Silhouette > 0.5| M[✅ Clusters validés]
    L -->|Silhouette < 0.5| N[⚠️ Réajuster features]
    
    M --> O[Interprétation pédagogique]
    O --> P[Parcours 1: Renforcement]
    O --> Q[Parcours 2: Standard]
    O --> R[Parcours 3: Approfondissement]
    
    P --> S[Affectation élèves]
    Q --> S
    R --> S
    
    S --> T[Sauvegarde PostgreSQL]
    T --> U[Dashboard enseignant]
    
    style I fill:#4CAF50
    style J fill:#2196F3
    style M fill:#8BC34A
    style N fill:#FF9800
    style U fill:#9C27B0
```

---

## 🏗️ DIAGRAMME 2 : ARCHITECTURE MICROSERVICES

```mermaid
graph LR
    subgraph Frontend
        A[React :3001]
    end
    
    subgraph Backend
        B[Gateway :8080]
        C[AI Service Java :8083]
        D[Python AI Service :8000]
    end
    
    subgraph Data
        E[(PostgreSQL :5433)]
        F[(Redis :6379)]
    end
    
    A -->|HTTP/JSON| B
    B -->|Route| C
    C -->|REST API| D
    C -->|Save| E
    C -->|Cache| F
    D -.->|ML Results| C
    
    style D fill:#4CAF50,color:#fff
    style C fill:#2196F3,color:#fff
    style E fill:#336791,color:#fff
```

---

## 🔄 DIAGRAMME 3 : ALGORITHME K-MEANS

```mermaid
flowchart TD
    Start([Début K-Means]) --> Init[Initialiser k=3 centres aléatoires]
    Init --> Assign[ÉTAPE 1: Assignation<br/>Affecter chaque élève<br/>au centre le plus proche]
    Assign --> Update[ÉTAPE 2: Mise à jour<br/>Recalculer centres<br/>= moyenne des élèves]
    Update --> Check{Centres<br/>ont-ils bougé ?}
    Check -->|Oui| Assign
    Check -->|Non| Metrics[Calculer métriques<br/>Silhouette, DB, CH]
    Metrics --> Result[Retourner labels + centroids]
    Result --> End([Fin])
    
    style Init fill:#FFE082
    style Assign fill:#81C784
    style Update fill:#64B5F6
    style Metrics fill:#BA68C8
    style Result fill:#4DB6AC
```

---

## 📊 DIAGRAMME 4 : PRÉPARATION DES DONNÉES

```mermaid
graph TD
    A[Données brutes test_results] --> B{Validation}
    B -->|Données invalides| C[Correction/Suppression]
    C --> B
    B -->|Données valides| D[Traitement NaN]
    
    D --> E[Imputation moyenne/médiane]
    E --> F[Construction matrice features]
    
    F --> G[Encodage catégorielles]
    G --> H{Detection outliers}
    
    H -->|z-score > 3| I[Marquage outliers]
    H -->|z-score ≤ 3| J[Normalisation StandardScaler]
    
    I --> J
    J --> K[Matrice N×12 normalisée]
    K --> L[Prête pour clustering]
    
    style D fill:#FFB74D
    style G fill:#4DD0E1
    style J fill:#81C784
    style L fill:#AED581
```

---

## 🎯 DIAGRAMME 5 : VALIDATION CROISÉE

```mermaid
graph TB
    A[Données normalisées] --> B[K-Means k=3]
    A --> C[DBSCAN eps=auto]
    
    B --> D[Labels K-Means]
    C --> E[Labels DBSCAN + Bruit]
    
    D --> F{Comparaison}
    E --> F
    
    F --> G[Calcul ARI]
    F --> H[Calcul NMI]
    
    G --> I{ARI > 0.7 ?}
    H --> I
    
    I -->|Oui| J[✅ Parcours validés<br/>Forte concordance]
    I -->|Non| K{ARI > 0.5 ?}
    
    K -->|Oui| L[⚠️ Concordance modérée<br/>À surveiller]
    K -->|Non| M[🔴 Revoir features<br/>ou hyperparamètres]
    
    E --> N{Bruit détecté ?}
    N -->|Oui| O[Élèves atypiques<br/>→ Intervention individuelle]
    N -->|Non| J
    
    style J fill:#4CAF50,color:#fff
    style L fill:#FF9800,color:#fff
    style M fill:#F44336,color:#fff
    style O fill:#9C27B0,color:#fff
```

---

## 🔬 DIAGRAMME 6 : MÉTRIQUES DE QUALITÉ

```mermaid
graph LR
    A[Résultats Clustering] --> B[Calcul Métriques]
    
    B --> C[Silhouette Score<br/>Cohésion intra-cluster]
    B --> D[Davies-Bouldin<br/>Similarité inter-cluster]
    B --> E[Calinski-Harabasz<br/>Ratio variance]
    
    C --> F{s > 0.5 ?}
    D --> G{DB < 1.0 ?}
    E --> H{CH > 100 ?}
    
    F -->|Oui| I[✅ Bonne cohésion]
    F -->|Non| J[⚠️ Clusters flous]
    
    G -->|Oui| K[✅ Bien séparés]
    G -->|Non| L[⚠️ Chevauchement]
    
    H -->|Oui| M[✅ Variance significative]
    H -->|Non| N[⚠️ Variance faible]
    
    I --> O{Toutes OK ?}
    K --> O
    M --> O
    
    O -->|Oui| P[✅ CLUSTERING VALIDÉ]
    O -->|Non| Q[⚠️ Analyse approfondie]
    
    style P fill:#4CAF50,color:#fff
    style Q fill:#FF9800,color:#fff
```

---

## 📈 DIAGRAMME 7 : MÉTHODE DU COUDE

```mermaid
graph TD
    A[Tester k = 2 à 7] --> B[Pour chaque k]
    B --> C[K-Means clustering]
    C --> D[Calculer inertie]
    C --> E[Calculer Silhouette]
    
    D --> F[Tracer courbe<br/>Inertie vs k]
    E --> G[Tracer courbe<br/>Silhouette vs k]
    
    F --> H{Identifier coude}
    G --> H
    
    H --> I[k optimal trouvé]
    I --> J[Exemple:<br/>k=3 pour TARL]
    
    style H fill:#FFB74D
    style J fill:#66BB6A,color:#fff
```

---

## 🔗 DIAGRAMME 8 : COMMUNICATION INTER-SERVICES

```mermaid
sequenceDiagram
    participant F as Frontend React
    participant G as Gateway :8080
    participant A as AI Service :8083
    participant P as Python AI :8000
    participant D as PostgreSQL
    
    F->>G: POST /api/ai/groups/create
    G->>A: Forward request
    
    Note over A: Extraction features<br/>depuis test_results
    
    A->>D: SELECT test_results
    D-->>A: Données élèves
    
    Note over A: Construction matrice<br/>N×12 features
    
    A->>P: POST /api/ml/cluster/kmeans
    Note over P: Normalisation<br/>K-Means clustering<br/>Calcul métriques
    P-->>A: Labels + Centroids + Métriques
    
    Note over A: Interprétation<br/>pédagogique
    
    A->>D: INSERT learning_groups
    A->>D: INSERT group_students
    
    A-->>G: GroupingResultDTO
    G-->>F: 3 parcours créés
    
    Note over F: Affichage<br/>dashboard enseignant
```

---

## 🎨 COMMENT UTILISER CES DIAGRAMMES

### Dans PowerPoint :
1. Installer extension Mermaid (ou copier en image)
2. Copier-coller le code Mermaid
3. Ajuster couleurs selon ta charte

### En ligne :
- [mermaid.live](https://mermaid.live) - Éditeur en ligne
- Copier le code → Exporter PNG/SVG

### Dans ton rapport :
- Inclure comme figures avec légendes
- Référencer dans le texte : "La Figure 1 illustre..."

---

## 📝 LÉGENDES SUGGÉRÉES

**Figure 1 :** Workflow global du système de clustering intelligent TARL

**Figure 2 :** Architecture microservices de la plateforme (Java + Python)

**Figure 3 :** Algorithme itératif K-Means avec critère de convergence

**Figure 4 :** Pipeline de préparation et nettoyage des données

**Figure 5 :** Processus de validation croisée K-Means vs DBSCAN

**Figure 6 :** Métriques de qualité et critères de validation

**Figure 7 :** Méthode du coude pour détermination du k optimal

**Figure 8 :** Diagramme de séquence de la communication inter-services

---

**Ces 8 diagrammes couvrent tous les aspects techniques de ton projet !**

**Tu peux les utiliser directement dans ta soutenance. 🎓**

