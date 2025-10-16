# 🤖 SPÉCIFICATIONS - SYSTÈME IA DE GROUPEMENT CE6

## 📋 Vue d'ensemble

**Objectif:** Système intelligent de regroupement d'élèves CE6 basé sur l'analyse des résultats d'un test diagnostic, avec recommandations automatiques de contenus pédagogiques.

---

## 🎯 Méthodologie

### 1. Test Diagnostic CE6

**5 Domaines évalués** (20% chacun):

#### 1️⃣ CALCUL & OPÉRATIONS (20%)
- Addition/soustraction de nombres entiers et décimaux
- Multiplication et division
- Calcul mental
- Opérations sur les fractions
- **5 questions** (4 points chacune)

#### 2️⃣ GÉOMÉTRIE (20%)
- Figures géométriques et leurs propriétés
- Périmètres et aires
- Angles et mesures
- Symétrie et transformations
- **5 questions** (4 points chacune)

#### 3️⃣ MESURES (20%)
- Unités de mesure (longueur, masse, capacité, temps)
- Conversions d'unités
- Lecture et interprétation
- Problèmes de mesure
- **5 questions** (4 points chacune)

#### 4️⃣ NUMÉRATION (20%)
- Nombres jusqu'à 1 000 000
- Fractions et nombres décimaux
- Comparaison et rangement
- Décomposition et composition
- **5 questions** (4 points chacune)

#### 5️⃣ RÉSOLUTION DE PROBLÈMES (20%)
- Problèmes à étapes multiples
- Raisonnement logique
- Interprétation de données
- Applications concrètes
- **5 questions** (4 points chacune)

**Total: 25 questions = 100 points**
**Durée: 45 minutes**

---

## 🤖 Algorithme de Clustering

### Approche: K-Means Adaptatif

**Input:**
```
Matrice M (N élèves × 5 domaines)
M[i,j] = score de l'élève i dans le domaine j (0-100%)
```

**Algorithme:**

```python
1. Normalisation des scores (0-1)

2. Détermination du nombre optimal de clusters K:
   - Test pour K = 3, 4, 5
   - Calcul du score silhouette pour chaque K
   - Contrainte: taille min groupe = 10 élèves
   - Sélection du K optimal

3. Application K-Means:
   - Initialisation: K-means++
   - Distance: Euclidienne
   - Itérations max: 300
   - Critère de convergence: 1e-4

4. Caractérisation des clusters:
   Pour chaque cluster C:
     - Calculer centroïde (score moyen par domaine)
     - Identifier domaine(s) faible(s): score < 60%
     - Nommer le parcours selon lacune dominante
     - Calculer statistiques: min, max, médiane, écart-type
```

**Output:**
```json
{
  "nombre_groupes": 4,
  "groupes": [
    {
      "id": 1,
      "nom": "Renforcement Calcul",
      "effectif": 35,
      "profil": {
        "calcul": 42.5,
        "geometrie": 68.2,
        "mesures": 71.0,
        "numeration": 65.5,
        "problemes": 58.3
      },
      "lacunes_principales": ["calcul", "problemes"],
      "niveau_global": "moyen"
    },
    ...
  ]
}
```

---

## 📚 Système de Recommandation

### Moteur de Recommandation par Règles

**Input:** Profil d'un groupe (scores par domaine)

**Règles de priorisation:**

```python
1. Identifier lacunes graves (score < 50%)
2. Identifier lacunes moyennes (50% ≤ score < 60%)
3. Identifier points faibles (60% ≤ score < 70%)

Ordre de priorité:
  1. Lacunes graves (urgence haute)
  2. Lacunes moyennes (urgence moyenne)
  3. Points faibles (consolidation)
  4. Points forts (enrichissement)
```

**Mapping Domaine → Contenus:**

```json
{
  "calcul": {
    "lacune_grave": [
      "Bases des 4 opérations",
      "Tables de multiplication",
      "Techniques de calcul mental"
    ],
    "lacune_moyenne": [
      "Opérations sur grands nombres",
      "Calcul avec décimaux",
      "Estimation et ordre de grandeur"
    ],
    "consolidation": [
      "Opérations sur fractions",
      "Calcul littéral simple",
      "Stratégies de calcul rapide"
    ]
  },
  "geometrie": {
    "lacune_grave": [
      "Figures géométriques de base",
      "Propriétés des figures",
      "Vocabulaire géométrique"
    ],
    "lacune_moyenne": [
      "Calcul de périmètres",
      "Calcul d'aires",
      "Reconnaissance et tracés"
    ],
    "consolidation": [
      "Géométrie dans l'espace",
      "Transformations géométriques",
      "Problèmes géométriques complexes"
    ]
  },
  "mesures": {
    "lacune_grave": [
      "Système métrique de base",
      "Unités usuelles",
      "Lecture de mesures"
    ],
    "lacune_moyenne": [
      "Conversions simples",
      "Mesure du temps",
      "Problèmes de mesure"
    ],
    "consolidation": [
      "Conversions complexes",
      "Unités composées",
      "Précision et estimation"
    ]
  },
  "numeration": {
    "lacune_grave": [
      "Nombres jusqu'à 10 000",
      "Valeur positionnelle",
      "Écriture des nombres"
    ],
    "lacune_moyenne": [
      "Nombres jusqu'à 1 000 000",
      "Fractions simples",
      "Nombres décimaux"
    ],
    "consolidation": [
      "Fractions complexes",
      "Opérations sur décimaux",
      "Pourcentages"
    ]
  },
  "problemes": {
    "lacune_grave": [
      "Compréhension d'énoncés",
      "Identification des données",
      "Choix de l'opération"
    ],
    "lacune_moyenne": [
      "Problèmes à 1-2 étapes",
      "Organisation des données",
      "Vérification des résultats"
    ],
    "consolidation": [
      "Problèmes multi-étapes",
      "Problèmes ouverts",
      "Raisonnement logique"
    ]
  }
}
```

**Output - Parcours recommandé:**

```json
{
  "groupe_id": 1,
  "parcours": {
    "nom": "Renforcement Calcul et Problèmes",
    "duree_estimee": "6 semaines",
    "objectif_global": "Atteindre 70% en Calcul et Problèmes",
    "phases": [
      {
        "semaine": "1-2",
        "focus": "Calcul - Opérations de base",
        "contenus": [
          {
            "titre": "Maîtriser les 4 opérations",
            "type": "H5P",
            "duree": "120 min",
            "priorite": 1
          },
          {
            "titre": "Techniques de calcul mental",
            "type": "Vidéo + Exercices",
            "duree": "90 min",
            "priorite": 2
          }
        ]
      },
      {
        "semaine": "3-4",
        "focus": "Calcul - Nombres décimaux",
        "contenus": [...]
      },
      {
        "semaine": "5-6",
        "focus": "Résolution de problèmes",
        "contenus": [...]
      }
    ],
    "evaluation": {
      "type": "Test de progression",
      "date": "Fin semaine 6",
      "objectif": "Score ≥ 70% en Calcul et Problèmes"
    }
  }
}
```

---

## 🔄 Cycle de Ré-évaluation

**Fréquence: Mensuelle**

```
Mois 1:
├─ Test diagnostic initial
├─ Formation des groupes (3-5)
├─ Assignment des parcours
└─ Début de l'apprentissage

Mois 2:
├─ Test de progression (même structure)
├─ Analyse des évolutions
├─ Réajustement des groupes si nécessaire
├─ Nouvelles recommandations
└─ Continuation ou changement de parcours

Mois 3:
├─ Test de progression
├─ ...

Critères de changement de groupe:
  - Élève atteint objectifs (≥70%) → Peut changer de groupe
  - Nouvelle lacune identifiée → Réassignation
  - Aucune progression (< 5%) → Investigation individuelle
```

---

## 📊 Indicateurs de Performance

### Au niveau Groupe:

```
- Progression moyenne (%)
- Taux d'atteinte des objectifs
- Homogénéité du groupe (écart-type)
- Contenus complétés (%)
- Temps moyen par élève
```

### Au niveau Élève:

```
- Évolution par domaine
- Nombre de contenus complétés
- Temps d'apprentissage
- Prédiction de réussite
- Alertes (stagnation, difficulté)
```

---

## 🗄️ Structure de données

### Tables nécessaires:

```sql
-- Tests diagnostics
diagnostic_tests (id, name, total_points, duration_minutes, ...)

-- Questions par domaine
diagnostic_questions (id, test_id, domain, question_text, points, ...)

-- Résultats élèves
diagnostic_results (id, student_id, test_id, date, ...)
diagnostic_answers (id, result_id, question_id, score, ...)

-- Scores par domaine
domain_scores (id, result_id, domain, score_percentage)

-- Groupes IA
ai_groups (id, test_session_id, name, profile, created_at, ...)
ai_group_members (id, group_id, student_id, assignment_date, ...)

-- Recommandations
ai_recommendations (id, group_id, parcours_json, generated_at, ...)

-- Progression
group_progression (id, group_id, month, avg_improvement, ...)
```

---

## 🎯 Livrables

### Phase 1 (Cette semaine):
- ✅ Test diagnostic CE6 complet (25 questions)
- ✅ Structure base de données
- ✅ Script d'insertion des questions

### Phase 2 (Semaine prochaine):
- ✅ Algorithme K-Means clustering
- ✅ Système de recommandation
- ✅ API endpoints IA

### Phase 3 (Semaine 3):
- ✅ Dashboard enseignant
- ✅ Visualisations groupes
- ✅ Tests et validation

---

## 📝 Notes importantes

1. **Flexibilité:** Le système peut créer 3, 4 ou 5 groupes selon la distribution des résultats
2. **Adaptation:** Les seuils (50%, 60%, 70%) peuvent être ajustés
3. **Évolution:** Le système s'améliore avec les données accumulées
4. **Intervention humaine:** L'enseignant peut toujours modifier les groupes manuellement

---

**Date de création:** 9 octobre 2025  
**Version:** 1.0  
**Statut:** En développement

