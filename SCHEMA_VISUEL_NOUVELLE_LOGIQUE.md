# 📊 SCHÉMAS VISUELS - NOUVELLE LOGIQUE TESTS TARL

## Diagrammes et Représentations Visuelles

**Date :** 14 Octobre 2025  
**Version :** 2.0  

---

## 1. VUE D'ENSEMBLE DU SYSTÈME

```
┌─────────────────────────────────────────────────────────────────────────┐
│                    NOUVELLE LOGIQUE TESTS TARL                          │
│              (Tests Fixes + Analyse + Regroupement K-Means)             │
└─────────────────────────────────────────────────────────────────────────┘

┌──────────────────┐         ┌──────────────────┐         ┌──────────────┐
│  ÉTAPE 1         │         │  ÉTAPE 2         │         │  ÉTAPE 3     │
│  PASSATION       │────────►│  ANALYSE         │────────►│  REGROUPEMENT│
│                  │         │                  │         │              │
│  Élève passe     │         │  Système analyse │         │  K-Means k=3 │
│  test CE6 Maths  │         │  les erreurs     │         │  → 3 parcours│
│  (15 questions)  │         │  détaillées      │         │              │
│  45 minutes      │         │                  │         │              │
└──────────────────┘         └──────────────────┘         └──────────────┘
         │                            │                            │
         │                            │                            │
         ▼                            ▼                            ▼
┌──────────────────┐         ┌──────────────────┐         ┌──────────────┐
│ Tables BDD :     │         │ Tables BDD :     │         │ Tables BDD : │
│                  │         │                  │         │              │
│ • Réponses       │         │ • Résumé test    │         │ • Groupes    │
│   détaillées     │         │ • Profil erreurs │         │ • Affectation│
│ • Temps/question │         │ • Lacunes        │         │   élèves     │
└──────────────────┘         └──────────────────┘         └──────────────┘
```

---

## 2. STRUCTURE D'UN TEST

```
┌─────────────────────────────────────────────────────────────────┐
│              TEST CE6 MATHÉMATIQUES                             │
├─────────────────────────────────────────────────────────────────┤
│  Durée : 45 minutes                                             │
│  Questions : 15 (5 objectifs × 3 questions)                     │
│  Points total : 30 (easy=1pt, medium=2pts, hard=3pts)           │
└─────────────────────────────────────────────────────────────────┘

┌─────────────────────────────────────────────────────────────────┐
│ OBJECTIF 1 : Numération et nombres décimaux                     │
│ Code : CE6_MATH_NUM                                             │
├─────────────────────────────────────────────────────────────────┤
│                                                                 │
│  ┌─────────────┐  ┌─────────────┐  ┌─────────────┐            │
│  │ Question 1  │  │ Question 2  │  │ Question 3  │            │
│  │   (EASY)    │  │  (MEDIUM)   │  │   (HARD)    │            │
│  ├─────────────┤  ├─────────────┤  ├─────────────┤            │
│  │ 1 point     │  │ 2 points    │  │ 3 points    │            │
│  │ 60 secondes │  │ 90 secondes │  │ 120 secondes│            │
│  └─────────────┘  └─────────────┘  └─────────────┘            │
│                                                                 │
│  Type erreur si raté : "Erreur de numération"                  │
└─────────────────────────────────────────────────────────────────┘

┌─────────────────────────────────────────────────────────────────┐
│ OBJECTIF 2 : Opérations sur décimaux                            │
│ Code : CE6_MATH_CALC                                            │
├─────────────────────────────────────────────────────────────────┤
│  Question 4 (Easy) + Question 5 (Medium) + Question 6 (Hard)    │
│  Type erreur : "Erreur de calcul"                              │
└─────────────────────────────────────────────────────────────────┘

┌─────────────────────────────────────────────────────────────────┐
│ OBJECTIF 3 : Fractions et proportions                           │
│ Code : CE6_MATH_FRAC                                            │
├─────────────────────────────────────────────────────────────────┤
│  Question 7 (Easy) + Question 8 (Medium) + Question 9 (Hard)    │
│  Type erreur : "Erreur sur fractions"                          │
└─────────────────────────────────────────────────────────────────┘

┌─────────────────────────────────────────────────────────────────┐
│ OBJECTIF 4 : Géométrie et mesures                               │
│ Code : CE6_MATH_GEO                                             │
├─────────────────────────────────────────────────────────────────┤
│  Question 10 (Easy) + Question 11 (Medium) + Question 12 (Hard) │
│  Type erreur : "Erreur de géométrie"                           │
└─────────────────────────────────────────────────────────────────┘

┌─────────────────────────────────────────────────────────────────┐
│ OBJECTIF 5 : Résolution de problèmes                            │
│ Code : CE6_MATH_PROB                                            │
├─────────────────────────────────────────────────────────────────┤
│  Question 13 (Easy) + Question 14 (Medium) + Question 15 (Hard) │
│  Type erreur : "Erreur de résolution de problèmes"             │
└─────────────────────────────────────────────────────────────────┘
```

---

## 3. FLUX DE PASSATION DÉTAILLÉ

```
┌─────────┐
│ ÉLÈVE   │
│  CE6    │
└────┬────┘
     │
     │ 1. Connexion + Sélection matière
     ▼
┌─────────────────────────────────────┐
│ Chargement Test CE6 Maths           │
│ • 15 questions                      │
│ • 5 objectifs                       │
│ • Durée 45 min                      │
└────┬────────────────────────────────┘
     │
     │ Pour chaque question (15×)
     ▼
┌─────────────────────────────────────────────────────┐
│ Affichage Question                                  │
│ ┌─────────────────────────────────────────────┐    │
│ │ Question 1 - Numération (Easy)              │    │
│ │ Quel est le nombre décimal qui correspond   │    │
│ │ à : 5 unités, 3 dixièmes, 7 centièmes ?     │    │
│ │                                              │    │
│ │ [ ] 5.37    [ ] 5.73                        │    │
│ │ [ ] 537     [ ] 0.537                       │    │
│ │                                              │    │
│ │ Temps écoulé: 00:25 / 01:00                 │    │
│ │ [Suivant]                                    │    │
│ └─────────────────────────────────────────────┘    │
└──────┬──────────────────────────────────────────────┘
       │
       │ Élève répond + clique Suivant
       ▼
┌─────────────────────────────────────────────────────┐
│ Enregistrement dans student_answer_details :        │
│ • student_id: 45                                    │
│ • question_id: 1                                    │
│ • objective_code: CE6_MATH_NUM                      │
│ • student_answer: "5.37"                            │
│ • time_spent_seconds: 25                            │
└──────┬──────────────────────────────────────────────┘
       │
       │ Répéter pour Q2-Q15
       ▼
┌─────────────────────────────────────────────────────┐
│ Fin du test → Bouton "Soumettre"                   │
└──────┬──────────────────────────────────────────────┘
       │
       │ Soumission
       ▼
┌─────────────────────────────────────────────────────────────┐
│ ANALYSE AUTOMATIQUE (TestAnalysisService)                  │
│                                                             │
│ 1. Correction de chaque réponse                            │
│    ├─ Comparer student_answer vs correct_answer            │
│    └─ is_correct = true/false                              │
│                                                             │
│ 2. Détection type d'erreur                                 │
│    ├─ Si incorrect → error_type = basé sur objective_code  │
│    └─ Ex: CE6_MATH_NUM → "Erreur de numération"           │
│                                                             │
│ 3. Analyse fine (pour réponses numériques)                 │
│    ├─ Calculer proximité réponse                           │
│    ├─ < 10% diff → "Erreur calcul mineure"                │
│    ├─ 10-30% → "Erreur de calcul"                         │
│    ├─ 30-100% → "Erreur de méthode"                       │
│    └─ > 100% → "Erreur de compréhension"                  │
│                                                             │
│ 4. Calcul scores                                            │
│    ├─ score_global = (correctes / total) × 100            │
│    ├─ score_easy, score_medium, score_hard                │
│    └─ errors_by_objective (JSONB)                         │
│                                                             │
│ 5. Sauvegarde test_results_summary                         │
└─────────────┬───────────────────────────────────────────────┘
              │
              │ Analyse terminée
              ▼
┌─────────────────────────────────────────────────────────────┐
│ AFFICHAGE RÉSULTATS à l'élève                               │
│ ┌─────────────────────────────────────────────────────┐    │
│ │  🎯 Résultat : 73.33% (22/30 points)                │    │
│ │                                                      │    │
│ │  ✅ Points forts :                                  │    │
│ │     • Numération : 4/6 pts                          │    │
│ │     • Géométrie : 6/6 pts                           │    │
│ │                                                      │    │
│ │  ⚠️  À améliorer :                                  │    │
│ │     • Calcul : 4/6 pts (Erreur de calcul)          │    │
│ │     • Fractions : 3/6 pts (Erreur sur fractions)   │    │
│ │                                                      │    │
│ │  [Voir détails par question]                        │    │
│ └─────────────────────────────────────────────────────┘    │
└─────────────────────────────────────────────────────────────┘
```

---

## 4. REGROUPEMENT K-MEANS

```
┌─────────────────────────────────────────────────────────────────┐
│          ALGORITHME K-MEANS (k=3) - REGROUPEMENT                │
└─────────────────────────────────────────────────────────────────┘

CLASSE 6AEP1 - 25 ÉLÈVES - MATHS CE6

1. EXTRACTION DONNÉES
   ┌────────────────────────────────────────────────┐
   │ Élève 1 : [92, 0, 0, 10, 0, 0, 80, 3]         │ Score élevé
   │ Élève 2 : [88, 5, 10, 0, 0, 5, 95, 3]         │ ↓
   │ Élève 3 : [85, 10, 15, 5, 10, 0, 100, 3]      │
   │ ...                                            │
   │ Élève 12 : [68, 35, 40, 30, 25, 20, 130, 2]   │ Score moyen
   │ Élève 13 : [65, 40, 35, 30, 30, 25, 135, 2]   │ ↓
   │ ...                                            │
   │ Élève 23 : [42, 70, 80, 65, 60, 50, 170, 1]   │ Score faible
   │ Élève 24 : [38, 80, 75, 70, 65, 60, 180, 1]   │ ↓
   │ Élève 25 : [35, 85, 80, 75, 70, 65, 190, 0]   │
   └────────────────────────────────────────────────┘
                    │
                    │ 2. NORMALISATION
                    ▼
   ┌────────────────────────────────────────────────┐
   │ StandardScaler : (X - μ) / σ                   │
   │ Toutes features sur même échelle [-2, +2]      │
   └────────────────────────────────────────────────┘
                    │
                    │ 3. K-MEANS (k=3)
                    ▼
   ┌────────────────────────────────────────────────┐
   │ Initialisation K-Means++ (3 centroïdes)        │
   │ Itération :                                    │
   │  - Assigner chaque élève au centroïde proche   │
   │  - Recalculer centroïdes                       │
   │ Convergence après N itérations                 │
   └────────────────────────────────────────────────┘
                    │
                    │ 4. RÉSULTAT
                    ▼
   ┌──────────────┐  ┌──────────────┐  ┌──────────────┐
   │  CLUSTER 0   │  │  CLUSTER 1   │  │  CLUSTER 2   │
   │  (7 élèves)  │  │  (13 élèves) │  │  (5 élèves)  │
   ├──────────────┤  ├──────────────┤  ├──────────────┤
   │ Élèves 23-25 │  │ Élèves 10-22 │  │ Élèves 1-9   │
   │ Score: 38%   │  │ Score: 68%   │  │ Score: 87%   │
   └──────────────┘  └──────────────┘  └──────────────┘
         │                  │                  │
         ▼                  ▼                  ▼
   ┌──────────────┐  ┌──────────────┐  ┌──────────────┐
   │  PARCOURS 1  │  │  PARCOURS 2  │  │  PARCOURS 3  │
   │ Renforcement │  │  Standard    │  │Approfondiss. │
   └──────────────┘  └──────────────┘  └──────────────┘
```

---

## 5. LES 3 PARCOURS D'APPRENTISSAGE

```
┌─────────────────────────────────────────────────────────────────┐
│                    PARCOURS 1 - RENFORCEMENT                    │
│                         (Score < 50%)                           │
├─────────────────────────────────────────────────────────────────┤
│  👥 7 élèves (28%)                                              │
│  📊 Score moyen : 42%                                           │
│                                                                 │
│  🎯 LACUNES COMMUNES :                                          │
│  • Numération (80% d'erreurs)                                  │
│  • Calcul de base (75% d'erreurs)                              │
│  • Fractions (70% d'erreurs)                                   │
│                                                                 │
│  📚 RECOMMANDATIONS PÉDAGOGIQUES :                              │
│  • Reprendre les fondamentaux (nombres, opérations)            │
│  • Manipulation concrète (matériel didactique)                 │
│  • Séances courtes (20 min) et fréquentes                      │
│  • Travail en petits groupes de 3-4                            │
│  • Exercices guidés pas à pas                                  │
└─────────────────────────────────────────────────────────────────┘

┌─────────────────────────────────────────────────────────────────┐
│                    PARCOURS 2 - STANDARD                        │
│                      (Score 50-75%)                             │
├─────────────────────────────────────────────────────────────────┤
│  👥 13 élèves (52%)                                             │
│  📊 Score moyen : 68%                                           │
│                                                                 │
│  🎯 LACUNES COMMUNES :                                          │
│  • Fractions (55% d'erreurs)                                   │
│  • Géométrie (45% d'erreurs)                                   │
│  • Problèmes complexes (40% d'erreurs)                         │
│                                                                 │
│  📚 RECOMMANDATIONS PÉDAGOGIQUES :                              │
│  • Renforcer fractions (simplification, comparaison)           │
│  • Exercices variés sur géométrie                              │
│  • Problèmes à 2-3 étapes                                      │
│  • Travail collaboratif                                         │
│  • Projets courts                                               │
└─────────────────────────────────────────────────────────────────┘

┌─────────────────────────────────────────────────────────────────┐
│                PARCOURS 3 - APPROFONDISSEMENT                   │
│                       (Score > 75%)                             │
├─────────────────────────────────────────────────────────────────┤
│  👥 5 élèves (20%)                                              │
│  📊 Score moyen : 87%                                           │
│                                                                 │
│  🎯 LACUNES COMMUNES :                                          │
│  • Aucune lacune majeure                                       │
│  • Quelques erreurs sur problèmes complexes                    │
│                                                                 │
│  📚 RECOMMANDATIONS PÉDAGOGIQUES :                              │
│  • Problèmes complexes (4-5 étapes)                            │
│  • Défis mathématiques                                          │
│  • Projets d'application concrète                              │
│  • Tutorat (aider parcours 1)                                  │
│  • Compétitions mathématiques                                   │
└─────────────────────────────────────────────────────────────────┘
```

---

## 6. VECTEUR DE FEATURES (8 Dimensions)

```
Pour chaque élève, on construit un vecteur de 8 dimensions :

Élève Ahmed (ID: 45) - Score global: 73.33%

Features[0] = 73.33    ─► Score global
                           
Features[1] = 33.33    ─► Taux erreur Objectif 1 (Numération)
Features[2] = 33.33    ─► Taux erreur Objectif 2 (Calcul)
Features[3] = 33.33    ─► Taux erreur Objectif 3 (Fractions)
Features[4] = 0.00     ─► Taux erreur Objectif 4 (Géométrie)
Features[5] = 33.33    ─► Taux erreur Objectif 5 (Problèmes)
                           
Features[6] = 84.67    ─► Temps moyen par question (secondes)
                           
Features[7] = 2.00     ─► Difficulté maîtrisée (0=none, 1=easy, 2=medium, 3=hard)

Vecteur final : [73.33, 33.33, 33.33, 33.33, 0.00, 33.33, 84.67, 2.00]

Ce vecteur est utilisé pour K-Means → Assigne Ahmed au Parcours 2
```

---

## 7. TABLES BASE DE DONNÉES

```
┌─────────────────────────────────────────────────────────────────┐
│                  SCHÉMA BASE DE DONNÉES                         │
└─────────────────────────────────────────────────────────────────┘

┌──────────────────────┐
│  placement_tests     │  Test CE6 Maths
│  (existante)         │
├──────────────────────┤
│ id = 100             │
│ subject = 'maths'    │
│ level = 'CE6'        │
│ max_questions = 15   │
└──────┬───────────────┘
       │ 1:N
       ▼
┌──────────────────────────────┐
│ placement_test_objectives    │  5 Objectifs
│ (existante + enrichie)       │
├──────────────────────────────┤
│ id = 1001-1005               │
│ objective_code = 'CE6_MATH_NUM' ◄─── NOUVEAU
│ title = 'Numération...'      │
└──────┬───────────────────────┘
       │ 1:3
       ▼
┌───────────────────────────────┐
│ placement_test_questions      │  15 Questions (5×3)
│ (existante + enrichie)        │
├───────────────────────────────┤
│ id = 1-15                     │
│ objective_code = 'CE6_MATH_NUM' ◄─── NOUVEAU
│ error_type = 'Erreur de...'   ◄─── NOUVEAU
│ difficulty_level = 'easy/med/hard'│
└──────┬────────────────────────┘
       │ Utilisée par
       ▼
┌───────────────────────────────┐
│ student_answer_details        │  Réponses détaillées
│ (NOUVELLE TABLE)              │
├───────────────────────────────┤
│ student_id                    │
│ question_id                   │
│ objective_code                │
│ student_answer                │
│ is_correct                    │
│ error_type                    │ ◄─── Type basé sur objectif
│ error_analysis                │ ◄─── Analyse fine (calcul vs compréhension)
│ time_spent_seconds            │ ◄─── Temps par question
│ points_earned                 │
└──────┬────────────────────────┘
       │ Agrégée dans
       ▼
┌───────────────────────────────┐
│ test_results_summary          │  Résumé global
│ (NOUVELLE TABLE)              │
├───────────────────────────────┤
│ student_id                    │
│ score_global                  │
│ score_easy / medium / hard    │ ◄─── Par difficulté
│ total_time_seconds            │
│ errors_by_objective (JSONB)   │ ◄─── Erreurs par objectif
│ dominant_error_type           │
└──────┬────────────────────────┘
       │ Utilisée pour
       ▼
┌───────────────────────────────┐
│ learning_groups               │  3 Parcours
│ (NOUVELLE TABLE)              │
├───────────────────────────────┤
│ class_id                      │
│ subject                       │
│ group_number (1, 2, 3)        │ ◄─── Les 3 parcours
│ group_name                    │
│ average_score                 │
│ profile_description           │ ◄─── Lacunes communes
│ algorithm_version             │
└──────┬────────────────────────┘
       │ 1:N
       ▼
┌───────────────────────────────┐
│ learning_group_students       │  Affectations
│ (NOUVELLE TABLE)              │
├───────────────────────────────┤
│ group_id                      │
│ student_id                    │
│ manually_assigned             │ ◄─── Modifié par prof ?
│ student_score                 │
└───────────────────────────────┘
```

---

## 8. INTERFACE PROFESSEUR

```
┌──────────────────────────────────────────────────────────────────┐
│         PARCOURS D'APPRENTISSAGE - Classe 6AEP1                  │
├──────────────────────────────────────────────────────────────────┤
│  Matière : [Maths ▼]   [🤖 Regrouper automatiquement]           │
└──────────────────────────────────────────────────────────────────┘

┌─────────────────────┐ ┌─────────────────────┐ ┌────────────────┐
│ 🔴 PARCOURS 1       │ │ 🟡 PARCOURS 2       │ │ 🟢 PARCOURS 3  │
│ Renforcement        │ │ Standard            │ │ Approfondiss.  │
├─────────────────────┤ ├─────────────────────┤ ├────────────────┤
│ 👥 7 élèves         │ │ 👥 13 élèves        │ │ 👥 5 élèves    │
│ 📊 Moy: 42%         │ │ 📊 Moy: 68%         │ │ 📊 Moy: 87%    │
│ ▓▓▓▓░░░░░░ 42%      │ │ ▓▓▓▓▓▓▓░░░ 68%      │ │ ▓▓▓▓▓▓▓▓▓░ 87% │
│                     │ │                     │ │                │
│ 📋 Profil :         │ │ 📋 Profil :         │ │ 📋 Profil :    │
│ Lacunes importantes │ │ Niveau moyen, à     │ │ Bon niveau,    │
│ sur numération et   │ │ renforcer fractions │ │ peut approfondir│
│ calcul de base      │ │ et géométrie        │ │                │
│                     │ │                     │ │                │
│ 👨‍🎓 Élèves :        │ │ 👨‍🎓 Élèves :        │ │ 👨‍🎓 Élèves :   │
│ • Ahmed (38%)       │ │ • Fatima (65%)      │ │ • Ali (92%)    │
│ • Sara (42%)        │ │ • Omar (70%)        │ │ • Leila (88%)  │
│ • Youssef (45%)     │ │ • Zineb (67%)       │ │ • Karim (85%)  │
│ • ...               │ │ • ...               │ │ • ...          │
│                     │ │                     │ │                │
│ [Modifier groupe]   │ │ [Modifier groupe]   │ │ [Modifier]     │
└─────────────────────┘ └─────────────────────┘ └────────────────┘
```

---

## 9. EXEMPLE COMPLET

### Scénario : Classe 6AEP1 passe le test CE6 Maths

```
┌────────────────────────────────────────────────────────────┐
│ JOUR 1 : PASSATION DU TEST                                 │
└────────────────────────────────────────────────────────────┘

09:00 - Professeur lance le test pour la classe 6AEP1
09:15 - Les 25 élèves se connectent
09:20 - Début du test CE6 Maths (15 questions, 45 min max)

Pour chaque élève :
├─ Question 1 → Réponse + Temps enregistrés
├─ Question 2 → Réponse + Temps
├─ ...
└─ Question 15 → Fin du test

10:05 - Dernier élève soumet (tous terminés en ~45 min)

┌────────────────────────────────────────────────────────────┐
│ ANALYSE AUTOMATIQUE (Immédiate)                            │
└────────────────────────────────────────────────────────────┘

Pour chaque élève :
├─ Correction des 15 réponses
├─ Détection type d'erreur par question
├─ Analyse fine (calcul vs compréhension)
├─ Calcul scores (global, par difficulté, par objectif)
└─ Sauvegarde résumé

Résultat :
├─ 25 résumés créés (test_results_summary)
└─ 375 réponses détaillées (25 × 15 dans student_answer_details)

┌────────────────────────────────────────────────────────────┐
│ JOUR 2 : REGROUPEMENT K-MEANS                              │
└────────────────────────────────────────────────────────────┘

10:00 - Professeur clique "Regrouper automatiquement"

Algorithme :
├─ 1. Récupère les 25 résumés
├─ 2. Construit matrice 25×8 (vecteurs features)
├─ 3. K-Means k=3 → 3 clusters
├─ 4. Analyse profil de chaque cluster
└─ 5. Crée les 3 parcours en BDD

10:01 - Résultat affiché (< 1 seconde)

┌─────────────┐  ┌─────────────┐  ┌─────────────┐
│ Parcours 1  │  │ Parcours 2  │  │ Parcours 3  │
│ 7 élèves    │  │ 13 élèves   │  │ 5 élèves    │
└─────────────┘  └─────────────┘  └─────────────┘

10:05 - Professeur consulte profils et valide
10:10 - Réassigne 1 élève manuellement (Ahmed → Parcours 2)

┌────────────────────────────────────────────────────────────┐
│ SEMAINES SUIVANTES : EXPLOITATION PÉDAGOGIQUE              │
└────────────────────────────────────────────────────────────┘

Séances TARL 2×/semaine (30 min) :
├─ Parcours 1 : Révision numération + manipulation
├─ Parcours 2 : Exercices fractions + géométrie
└─ Parcours 3 : Problèmes complexes + projets

Après 4 semaines :
└─ Nouveau test → Nouveau regroupement → Progression
```

---

## 🎯 POINTS CLÉS

### Simplicité

✅ 1 test par niveau/matière (au lieu de tests adaptatifs)  
✅ Structure claire : 5 objectifs × 3 questions  
✅ Durée fixe : 45 minutes  

### Précision

✅ Type d'erreur basé sur objectif  
✅ Analyse fine : calcul vs compréhension  
✅ Temps par question capturé  

### Exploitation

✅ 3 parcours clairs  
✅ Profils détaillés  
✅ Recommandations pédagogiques  
✅ Modification manuelle possible  

---

## 📞 RESSOURCES

**Documentation :**
- Logique complète : `NOUVELLE_LOGIQUE_TESTS_TARL.md`
- Résumé : `RESUME_IMPLEMENTATION_NOUVELLE_LOGIQUE.md`
- Navigation : `INDEX_NOUVELLE_LOGIQUE_TARL.md`

**Code :**
- Migration BDD : `database/migrations/migrate_to_new_test_logic.sql`
- Test exemple : `database/tests/test_ce6_maths_complet.sql`
- Backend : `backend/assessment-service/` et `backend/ai-service/`
- Frontend : `frontend/src/pages/TeacherLearningGroupsPage.jsx`

**Support :**
- Voir commentaires dans le code
- Consulter la documentation
- Tester avec données de démo

---

**📊 Schémas Visuels - Nouvelle Logique TARL**

**Date :** 14 Octobre 2025  
**Version :** 2.0  

