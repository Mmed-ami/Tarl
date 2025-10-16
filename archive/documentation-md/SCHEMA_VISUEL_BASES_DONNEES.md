# 🎨 SCHÉMA VISUEL DES BASES DE DONNÉES - PLATEFORME TARL

## 📊 VUE D'ENSEMBLE ARCHITECTURE

```
┌──────────────────────────────────────────────────────────────────────────────┐
│                        PLATEFORME TARL - ARCHITECTURE BDD                     │
└──────────────────────────────────────────────────────────────────────────────┘

                            ┌─────────────────────┐
                            │   PostgreSQL 15     │
                            │   Port: 5433:5432   │
                            │   tarl_postgres     │
                            └──────────┬──────────┘
                                       │
                ┌──────────────────────┼──────────────────────┐
                │                      │                      │
    ┌───────────▼──────────┐  ┌────────▼────────┐  ┌────────▼────────┐
    │   🔐 tarl_users      │  │ 📝 tarl_assess  │  │ 🤖 tarl_ai      │
    │   (Auth Service)     │  │ (Assessment)    │  │ (AI Service)    │
    │   Port: 8081         │  │ Port: 8082      │  │ Port: 8083      │
    │   22 tables          │  │ 5 tables        │  │ 2 tables        │
    └──────────────────────┘  └─────────────────┘  └─────────────────┘
                │                      │                      │
    ┌───────────▼──────────┐  ┌────────▼────────┐           │
    │ 📚 tarl_content      │  │ 📊 tarl_analytics│           │
    │ (Content Service)    │  │ (Analytics)      │           │
    │ Port: 8084           │  │ Port: 8085       │           │
    │ 1 table              │  │ 2 tables         │           │
    └──────────────────────┘  └──────────────────┘           │
                │                      │                      │
                └──────────────────────┴──────────────────────┘
                                       │
                            Relations Logiques (IDs)
```

---

## 🔐 BASE 1: tarl_users (22 TABLES)

### 🏫 MODULE ÉTABLISSEMENTS & UTILISATEURS (5 tables)

```
┌────────────────────────────────────────────────────────────┐
│                    GESTION UTILISATEURS                    │
└────────────────────────────────────────────────────────────┘

    ┌─────────────────┐
    │ etablissements  │
    │ ─────────────── │
    │ • id            │ ← Table principale des écoles
    │ • code          │
    │ • nom           │
    │ • ville         │
    │ • region        │
    │ • directeur_id  │───┐
    └────────┬────────┘   │
             │            │
    ┌────────▼────────────▼──────┐
    │        users                │ ← Table polymorphe (tous utilisateurs)
    │ ────────────────────────    │
    │ • id                        │
    │ • username                  │
    │ • password (nom2025!)       │   Format: alami2025!
    │ • first_name, last_name     │   Stockage: TEXTE CLAIR
    │ • email                     │
    │ • role (ENUM)               │   ADMIN|DIRECTEUR|ENSEIGNANT|ELEVE
    │ • langue (fr/ar)            │
    │ • etablissement_id          │
    └──────┬──────────┬───────────┘
           │          │
┌──────────▼──┐  ┌───▼───────────┐
│   eleves    │  │  enseignants  │
│ ─────────── │  │ ───────────── │
│ • user_id   │  │ • user_id     │
│ • classe_id │  │ • specialite  │
│ • niveau_tarl│ │ • anciennete  │
│ • points_xp │  │ • matricule   │
│ • groupe_id │  └───────────────┘
└─────────────┘

    ┌─────────────────┐
    │    classes      │
    │ ─────────────── │
    │ • id            │
    │ • niveau (CE1-6)│
    │ • section (A,B) │
    │ • annee         │
    │ • enseignant_id │
    │ • effectif_max  │
    └─────────────────┘
```

### 📝 MODULE TESTS & ÉVALUATIONS (5 tables)

```
┌────────────────────────────────────────────────────────────┐
│              SYSTÈME DE TESTS H5P COMPLET                  │
└────────────────────────────────────────────────────────────┘

    ┌──────────────────────────┐
    │      questions           │ ← Banque de questions H5P
    │ ──────────────────────   │
    │ • id                     │
    │ • enonce (TEXT)          │
    │ • axe_competence (ENUM)  │   NUMERATION|CALCUL|MESURES
    │ • niveau_scolaire (ENUM) │   GEOMETRIE|DONNEES|PROBLEMES
    │ • niveau_tarl (ENUM)     │
    │ • difficulte (ENUM)      │   CE1|CE2|CE3|CE4|CE5|CE6
    │ • type_h5p               │
    │ • contenu_h5p (JSONB)    │ ← Contenu H5P complet
    │ • bonne_reponse (JSONB)  │
    │ • taux_reussite          │
    └────────┬─────────────────┘
             │
             │ M:N
    ┌────────▼─────────────────┐
    │   tests_questions        │ ← Association
    │ ──────────────────────   │
    │ • test_id                │
    │ • question_id            │
    │ • ordre                  │
    └────────┬─────────────────┘
             │
    ┌────────▼─────────────────┐
    │  tests_positionnement    │ ← Tests créés par profs
    │ ──────────────────────   │
    │ • id                     │
    │ • titre                  │
    │ • classe_id              │
    │ • createur_id            │
    │ • date_ouverture         │
    │ • date_fermeture         │
    │ • duree_minutes          │
    │ • statut (ENUM)          │   BROUILLON|ACTIF|TERMINE
    │ • mode_adaptatif         │
    └────────┬─────────────────┘
             │
    ┌────────▼─────────────────┐
    │   resultats_tests        │ ← Résultats élèves
    │ ──────────────────────   │
    │ • id                     │
    │ • test_id                │
    │ • eleve_id               │
    │ • score_total            │
    │ • score_numeration       │
    │ • score_calcul           │
    │ • score_mesures          │
    │ • score_geometrie        │
    │ • score_donnees          │
    │ • score_problemes        │
    │ • niveau_tarl_obtenu     │
    │ • feedback_ia (TEXT)     │
    │ • patterns_erreurs (JSON)│ ← Analyse IA
    └────────┬─────────────────┘
             │
    ┌────────▼─────────────────┐
    │   reponses_eleves        │ ← Détail réponses
    │ ──────────────────────   │
    │ • resultat_test_id       │
    │ • question_id            │
    │ • reponse_eleve (JSONB)  │
    │ • est_correcte           │
    │ • temps_reponse          │
    │ • type_erreur            │
    └──────────────────────────┘
```

### 👥 MODULE GROUPES TARL & IA (1 table)

```
┌────────────────────────────────────────────────────────────┐
│                    GROUPES TARL (IA)                       │
└────────────────────────────────────────────────────────────┘

    ┌──────────────────────────┐
    │    groupes_tarl          │ ← Clustering IA K-Means + DBSCAN
    │ ──────────────────────   │
    │ • id                     │
    │ • nom                    │
    │ • classe_id              │
    │ • niveau_tarl (ENUM)     │   DEBUTANT|INTERMEDIAIRE
    │ • algorithme             │   AVANCE|EXCELLENT
    │ • centroide (JSONB)      │ ← Vecteur features
    │ • score_homogeneite      │   Silhouette score
    │ • lacunes_principales[]  │ ← ARRAY d'axes
    │ • forces_principales[]   │
    │ • score_moyen            │
    │ • nombre_eleves          │
    │ • est_valide             │   Validé par enseignant
    └──────────────────────────┘
                │
                │ 1:N
    ┌───────────▼──────────────┐
    │  eleves.groupe_tarl_id   │
    └──────────────────────────┘
```

### 📚 MODULE CONTENU PÉDAGOGIQUE (4 tables)

```
┌────────────────────────────────────────────────────────────┐
│                 CONTENU & RECOMMANDATIONS                  │
└────────────────────────────────────────────────────────────┘

    ┌───────────────────────────┐
    │  contenus_pedagogiques    │ ← Cours, exercices, vidéos
    │ ───────────────────────   │
    │ • id                      │
    │ • titre                   │
    │ • type_contenu (ENUM)     │   COURS|EXERCICE|VIDEO
    │ • axe_competence          │   JEU|EVALUATION
    │ • niveau_tarl             │
    │ • difficulte              │
    │ • contenu_h5p (JSONB)     │
    │ • url_externe             │
    │ • statut_validation       │
    └──────┬────────────────────┘
           │
           │ M:N via recommandations
    ┌──────▼────────────────────┐
    │    recommandations        │ ← IA recommande contenus
    │ ───────────────────────   │
    │ • groupe_tarl_id          │
    │ • contenu_id              │
    │ • score_recommandation    │   0.0 à 1.0
    │ • composantes_score (JSON)│
    │ • algorithme              │
    │ • statut_enseignant       │   EN_ATTENTE|ACCEPTE
    └──────┬────────────────────┘
           │
    ┌──────▼────────────────────┐
    │      assignments          │ ← Affectations prof
    │ ───────────────────────   │
    │ • contenu_id              │
    │ • enseignant_id           │
    │ • groupe_tarl_id          │   OU
    │ • eleve_id                │   ← Groupe OU élève
    │ • date_debut/fin          │
    │ • est_obligatoire         │
    └──────┬────────────────────┘
           │
    ┌──────▼────────────────────┐
    │   resultats_exercices     │ ← Résultats élèves
    │ ───────────────────────   │
    │ • contenu_id              │
    │ • eleve_id                │
    │ • assignment_id           │
    │ • score_obtenu            │
    │ • reponses (JSONB)        │
    └───────────────────────────┘
```

### 🏆 MODULE GAMIFICATION (2 tables)

```
┌────────────────────────────────────────────────────────────┐
│                  SYSTÈME DE BADGES                         │
└────────────────────────────────────────────────────────────┘

    ┌───────────────────────────┐
    │        badges             │ ← 10 badges par défaut
    │ ───────────────────────   │
    │ • id                      │
    │ • nom                     │   Premier Test 🏆
    │ • description             │   Travailleur Acharné 💪
    │ • icone (emoji)           │   Maître du Calcul 🧮
    │ • categorie (ENUM)        │   Génie de la Géométrie 📐
    │ • niveau (ENUM)           │   En Route vers l'Excellence 🚀
    │ • points_xp_requis        │   Champion de la Régularité 📅
    │ • condition_obtention     │   Explorateur 🗺️
    └──────┬────────────────────┘   Série Royale 👑
           │                         Expert des Problèmes 🧩
           │ M:N                     Légende TARL ⭐
    ┌──────▼────────────────────┐
    │    eleves_badges          │
    │ ───────────────────────   │
    │ • eleve_id                │
    │ • badge_id                │
    │ • date_obtention          │
    │ • contexte                │
    └───────────────────────────┘
```

### 🚨 MODULE ALERTES & PRÉDICTIONS (2 tables)

```
┌────────────────────────────────────────────────────────────┐
│                 ALERTES & MONITORING IA                    │
└────────────────────────────────────────────────────────────┘

    ┌───────────────────────────┐
    │        alertes            │ ← Générées par IA
    │ ───────────────────────   │
    │ • type_alerte (ENUM)      │   DECROCHAGE
    │ • niveau (ENUM)           │   STAGNATION
    │ • message                 │   REGRESSION
    │ • eleve_id                │   INTERVENTION_URGENTE
    │ • groupe_id               │   PROGRESSION_EXCEPTIONNELLE
    │ • classe_id               │
    │ • donnees_contexte (JSON) │   Niveaux: INFO|ATTENTION
    │ • est_lue                 │           URGENT|CRITIQUE
    └───────────────────────────┘

    ┌───────────────────────────┐
    │  predictions_progression  │ ← Machine Learning
    │ ───────────────────────   │
    │ • eleve_id                │
    │ • probabilite_progression │   % passer niveau suivant
    │ • temps_estime_jours      │
    │ • score_predit_1_mois     │
    │ • score_predit_3_mois     │
    │ • risque_decrochage       │   FAIBLE|MOYEN|ELEVE
    │ • confiance               │   Confiance du modèle
    │ • modele                  │   Nom du modèle ML
    │ • features_importance (J) │
    └───────────────────────────┘
```

### 📈 MODULE ANALYTICS & HISTORIQUE (3 tables)

```
┌────────────────────────────────────────────────────────────┐
│                  LOGS & HISTORIQUE                         │
└────────────────────────────────────────────────────────────┘

    ┌───────────────────────────┐
    │   sessions_activite       │ ← Tracking utilisateurs
    │ ───────────────────────   │
    │ • user_id                 │
    │ • date_connexion          │
    │ • date_deconnexion        │
    │ • duree_minutes           │
    │ • ip_adresse (INET)       │
    │ • user_agent              │
    └───────────────────────────┘

    ┌───────────────────────────┐
    │  historique_niveau_tarl   │ ← Traçabilité niveaux
    │ ───────────────────────   │
    │ • eleve_id                │
    │ • ancien_niveau           │
    │ • nouveau_niveau          │
    │ • date_changement         │
    │ • test_id                 │
    └───────────────────────────┘
              ↑
              │ TRIGGER automatique
              │ (historiser_niveau_tarl)
    ┌─────────┴─────────────────┐
    │  eleves.niveau_tarl       │
    └───────────────────────────┘

    ┌───────────────────────────┐
    │       jobs_ia             │ ← Jobs asynchrones
    │ ───────────────────────   │
    │ • id (UUID)               │
    │ • type_job                │   CLUSTERING
    │ • statut                  │   RECOMMENDATION
    │ • parametres (JSONB)      │   PREDICTION
    │ • resultat (JSONB)        │
    │ • progression (0-100%)    │   Statuts: PENDING
    └───────────────────────────┘            PROCESSING
                                              COMPLETED
                                              FAILED
```

### 📊 VUES MATÉRIALISÉES (2 vues)

```
┌────────────────────────────────────────────────────────────┐
│            VUES MATÉRIALISÉES (PERFORMANCE)                │
└────────────────────────────────────────────────────────────┘

    ┌───────────────────────────┐
    │   vue_stats_classes       │ ← Refresh périodique
    │ ───────────────────────   │
    │ • classe_id               │
    │ • nombre_eleves           │
    │ • score_moyen             │
    │ • ecart_type_score        │
    │ • nb_debutant             │
    │ • nb_intermediaire        │
    │ • nb_avance               │
    │ • nb_excellent            │
    │ • score_moyen_numeration  │
    │ • score_moyen_calcul      │
    │ • score_moyen_mesures     │
    │ • score_moyen_geometrie   │
    │ • score_moyen_donnees     │
    │ • score_moyen_problemes   │
    └───────────────────────────┘

    ┌───────────────────────────┐
    │   vue_stats_eleves        │
    │ ───────────────────────   │
    │ • eleve_id                │
    │ • tests_passes            │
    │ • score_moyen             │
    │ • meilleur_score          │
    │ • exercices_completes     │
    │ • nombre_badges           │
    │ • temps_total_minutes     │
    │ • progression_moyenne     │ ← Calculée
    └───────────────────────────┘

    Fonction de refresh:
    → refresh_materialized_views()
```

---

## 📝 BASE 2: tarl_assessments (5 TABLES)

```
┌────────────────────────────────────────────────────────────┐
│           SYSTÈME DE TESTS ADAPTATIFS CE1-CE6              │
└────────────────────────────────────────────────────────────┘

    ┌───────────────────────────┐
    │    student_levels         │ ← Niveaux actuels
    │ ───────────────────────   │
    │ • student_id              │   Relations logiques vers
    │ • subject                 │   tarl_users.users.id
    │ • level (CE1-CE6)         │
    └───────────────────────────┘

    ┌───────────────────────────┐
    │     test_sessions         │ ← Session de positionnement
    │ ───────────────────────   │
    │ • student_id              │   Logique adaptative:
    │ • subject                 │   • Échec → descendre niveau
    │ • starting_level          │   • Succès → monter niveau
    │ • current_level           │   • Validation finale
    │ • final_level             │
    │ • tests_taken             │
    │ • completed               │
    └──────┬────────────────────┘
           │
    ┌──────▼────────────────────┐
    │     test_results          │ ← Historique tests
    │ ───────────────────────   │
    │ • student_id              │
    │ • subject                 │   Matières:
    │ • test_level              │   • Mathématiques
    │ • score (%)               │   • Arabe
    │ • passed (score >= 70%)   │   • Français
    │ • correct_answers         │
    │ • total_questions         │
    │ • time_spent              │
    └───────────────────────────┘

    ┌───────────────────────────┐
    │      assessments          │ ← Évaluations (legacy)
    │ ───────────────────────   │
    │ • user_id                 │
    │ • subject                 │
    │ • skill_level             │
    │ • score / max_score       │
    │ • status                  │
    └──────┬────────────────────┘
           │
    ┌──────▼────────────────────┐
    │  assessment_questions     │
    │ ───────────────────────   │
    │ • assessment_id           │
    │ • question_text           │
    │ • question_type           │
    │ • options (JSONB)         │
    │ • correct_answer          │
    │ • user_answer             │
    └───────────────────────────┘
```

---

## 🤖 BASE 3: tarl_ai (2 TABLES)

```
┌────────────────────────────────────────────────────────────┐
│          PARCOURS D'APPRENTISSAGE PERSONNALISÉS            │
└────────────────────────────────────────────────────────────┘

    ┌───────────────────────────┐
    │    learning_paths         │ ← Parcours IA
    │ ───────────────────────   │
    │ • user_id                 │ → tarl_users.users.id
    │ • subject                 │
    │ • current_level           │   BEGINNER →
    │ • target_level            │   → INTERMEDIATE →
    └──────┬────────────────────┘   → ADVANCED
           │
           │ 1:N
    ┌──────▼────────────────────┐
    │      path_steps           │ ← Étapes séquentielles
    │ ───────────────────────   │
    │ • learning_path_id        │
    │ • step_order              │   Ordre dans parcours
    │ • content_id              │ → tarl_content.content.id
    │ • content_type            │   VIDEO|PDF|EXERCISE
    │ • title                   │
    │ • description             │
    │ • estimated_duration      │
    │ • skill_level             │
    │ • status                  │   PENDING|IN_PROGRESS
    └───────────────────────────┘   |COMPLETED

    Exemples de parcours:
    ───────────────────────────
    User 1: Mathematics BEGINNER → INTERMEDIATE
    ├─ Step 1: VIDEO "Introduction to Addition" (15 min)
    └─ Step 2: EXERCISE "Addition Practice" (20 min)

    User 2: Reading BEGINNER → ADVANCED
    └─ ...
```

---

## 📚 BASE 4: tarl_content (1 TABLE)

```
┌────────────────────────────────────────────────────────────┐
│              BIBLIOTHÈQUE DE RESSOURCES                    │
└────────────────────────────────────────────────────────────┘

    ┌───────────────────────────┐
    │        content            │ ← Contenu pédagogique
    │ ───────────────────────   │
    │ • id                      │
    │ • title                   │   Introduction to Addition
    │ • description             │   Reading Comprehension
    │ • content_type            │   Multiplication Tables
    │ • content_url             │
    │ • skill_level             │   BEGINNER|INTERMEDIATE
    │ • subject                 │   |ADVANCED
    │ • thumbnail_url           │
    │ • duration                │   En minutes
    └───────────────────────────┘

    Types de contenu:
    ─────────────────
    📹 VIDEO     - Vidéos pédagogiques
    📄 PDF       - Documents imprimables
    ✏️ EXERCISE  - Exercices interactifs
    🎮 GAME      - Jeux éducatifs
    📋 QUIZ      - Questionnaires
```

---

## 📊 BASE 5: tarl_analytics (2 TABLES)

```
┌────────────────────────────────────────────────────────────┐
│           TABLEAUX DE BORD & RAPPORTS                      │
└────────────────────────────────────────────────────────────┘

    ┌───────────────────────────┐
    │     user_progress         │ ← Progression individuelle
    │ ───────────────────────   │
    │ • user_id                 │ → tarl_users.users.id
    │ • subject                 │
    │ • skill_level             │
    │ • progress_percentage     │   0.00 à 100.00
    │ • time_spent              │   En minutes
    │ • last_activity           │
    └───────────────────────────┘

    ┌───────────────────────────┐
    │   class_performance       │ ← Statistiques classe
    │ ───────────────────────   │
    │ • class_id                │ → tarl_users.classes.id
    │ • class_name              │
    │ • subject                 │
    │ • average_progress        │
    │ • student_count           │
    │ • completed_assessments   │
    │ • average_score           │
    └───────────────────────────┘

    Métriques calculées:
    ────────────────────
    ✅ Taux de complétion
    📈 Progression moyenne
    🏆 Score moyen classe
    ⏱️ Temps passé
```

---

## 🔗 RELATIONS INTER-BASES (Logiques)

```
┌────────────────────────────────────────────────────────────┐
│              RELATIONS LOGIQUES ENTRE BASES                │
│            (Pas de Foreign Keys physiques)                 │
└────────────────────────────────────────────────────────────┘

tarl_users                    tarl_assessments
─────────────────────────────────────────────────────
users.id ────────────────────→ student_levels.student_id
users.id ────────────────────→ test_sessions.student_id
users.id ────────────────────→ test_results.student_id
users.id ────────────────────→ assessments.user_id

tarl_users                    tarl_ai
─────────────────────────────────────────────────────
users.id ────────────────────→ learning_paths.user_id

tarl_users                    tarl_analytics
─────────────────────────────────────────────────────
users.id ────────────────────→ user_progress.user_id
classes.id ──────────────────→ class_performance.class_id

tarl_content                  tarl_ai
─────────────────────────────────────────────────────
content.id ──────────────────→ path_steps.content_id

⚠️ Attention: Pas d'intégrité référentielle automatique
   entre bases → Gestion manuelle requise
```

---

## 📊 STATISTIQUES & VOLUMÉTRIE

```
┌────────────────────────────────────────────────────────────┐
│                  VOLUMÉTRIE ATTENDUE                       │
│                   (600 élèves actifs)                      │
└────────────────────────────────────────────────────────────┘

Base: tarl_users
─────────────────
│ Table                    │ Volumétrie Estimée          │
├──────────────────────────┼─────────────────────────────┤
│ users                    │ ~650 (600 élèves + 50 staff)│
│ eleves                   │ ~600                        │
│ enseignants              │ ~30                         │
│ classes                  │ ~24 (4 classes × 6 niveaux) │
│ etablissements           │ 1-5                         │
│ tests_positionnement     │ ~100/an                     │
│ resultats_tests          │ ~60,000/an (100 tests/élève)│
│ reponses_eleves          │ ~600,000/an (10 Q/test)     │
│ groupes_tarl             │ ~96 (4 groupes/classe)      │
│ contenus_pedagogiques    │ ~500 ressources             │
│ badges                   │ 10 (système)                │
│ eleves_badges            │ ~3,000 (5 badges/élève)     │
│ alertes                  │ ~10,000/an                  │
└──────────────────────────┴─────────────────────────────┘

Base: tarl_assessments
──────────────────────
│ test_sessions            │ ~1,800/an (3/élève/an)      │
│ test_results             │ ~5,400/an (9 tests/session) │
│ student_levels           │ ~1,800 (3 matières × 600)   │

Taille totale estimée: ~5-10 GB/an
Croissance annuelle: ~30% si ajout d'élèves
```

---

## 🎯 TYPES DE DONNÉES SPÉCIAUX

```
┌────────────────────────────────────────────────────────────┐
│            COLONNES AVEC TYPES AVANCÉS                     │
└────────────────────────────────────────────────────────────┘

📦 JSONB (9 colonnes)
─────────────────────
✓ questions.contenu_h5p             - Contenu H5P complet
✓ questions.bonne_reponse           - Réponse attendue
✓ resultats_tests.patterns_erreurs  - Analyse IA erreurs
✓ reponses_eleves.reponse_eleve     - Réponse donnée
✓ groupes_tarl.centroide            - Vecteur de features
✓ recommandations.composantes_score - Détail scoring
✓ alertes.donnees_contexte          - Contexte alerte
✓ predictions_progression.features  - Importance features ML
✓ jobs_ia.parametres + resultat     - I/O jobs

📊 ARRAY (4 colonnes)
──────────────────────
✓ contenus_pedagogiques.mots_clefs[]
✓ groupes_tarl.lacunes_principales[]
✓ groupes_tarl.forces_principales[]
✓ predictions_progression.recommandations[]

🔢 TYPES SPÉCIAUX
─────────────────
✓ UUID         - jobs_ia.id
✓ INET         - sessions_activite.ip_adresse
✓ DECIMAL(5,2) - Tous les scores et pourcentages

📝 ENUMS (13 types)
───────────────────
✓ role_type            - 4 valeurs
✓ niveau_scolaire      - 6 valeurs (CE1-CE6)
✓ niveau_tarl          - 4 valeurs
✓ axe_competence       - 6 valeurs
✓ difficulte           - 3 valeurs
✓ statut_test          - 4 valeurs
✓ type_contenu         - 5 valeurs
✓ statut_validation    - 5 valeurs
✓ type_alerte          - 5 valeurs
✓ niveau_alerte        - 4 valeurs
✓ statut_recommandation- 4 valeurs
✓ categorie_badge      - 6 valeurs
✓ niveau_badge         - 5 valeurs
```

---

## ⚡ OPTIMISATIONS & PERFORMANCE

```
┌────────────────────────────────────────────────────────────┐
│                    OPTIMISATIONS ACTIVES                   │
└────────────────────────────────────────────────────────────┘

🔍 INDEX (56+ index)
────────────────────
Chaque table principale a:
✓ Index sur clés étrangères
✓ Index sur colonnes de filtrage fréquent
✓ Index composés sur recherches multi-critères
✓ Index GIN sur JSONB et ARRAY
✓ Index UNIQUE sur contraintes métier

📊 VUES MATÉRIALISÉES (2)
─────────────────────────
✓ vue_stats_classes    - Agrégations par classe
✓ vue_stats_eleves     - Agrégations par élève

Refresh: CONCURRENTLY (sans bloquer lectures)
Fonction: refresh_materialized_views()

🔧 TRIGGERS (10+ triggers)
──────────────────────────
✓ update_updated_at_column       - MAJ automatique timestamps
✓ update_groupe_nombre_eleves    - Comptage automatique
✓ historiser_niveau_tarl         - Audit trail

🔌 CONNECTION POOLING
─────────────────────
HikariCP Configuration:
✓ maximum-pool-size: 5
✓ minimum-idle: 2
✓ connection-timeout: 60s
✓ idle-timeout: 5 min
✓ max-lifetime: 20 min

🚀 EXTENSIONS POSTGRESQL
────────────────────────
✓ uuid-ossp      - UUID v4
✓ pg_trgm        - Recherche floue (similarity)
✓ btree_gin      - Index optimisés multi-colonnes
```

---

## 📋 CHECKLIST MAINTENANCE

```
┌────────────────────────────────────────────────────────────┐
│                 TÂCHES DE MAINTENANCE                      │
└────────────────────────────────────────────────────────────┘

📅 QUOTIDIEN
────────────
□ Vérifier connexions actives
□ Monitorer taille des bases
□ Vérifier logs d'erreurs

📅 HEBDOMADAIRE
───────────────
□ Refresh vues matérialisées
  → SELECT refresh_materialized_views();
□ Analyser les slow queries
□ Vérifier croissance des tables

📅 MENSUEL
──────────
□ VACUUM ANALYZE sur grandes tables
□ Archiver anciennes sessions (> 6 mois)
  → DELETE FROM sessions_activite 
    WHERE date_connexion < NOW() - INTERVAL '6 months';
□ Backup complet des bases

📅 ANNUEL
─────────
□ Archiver tests terminés (> 1 an)
  → UPDATE tests_positionnement SET statut = 'ARCHIVE'
    WHERE date_fermeture < NOW() - INTERVAL '1 year';
□ Revoir stratégie d'indexation
□ Analyser volumétrie et performances
```

---

**📖 Document créé le:** 11 Octobre 2025  
**🔄 Dernière mise à jour:** 11 Octobre 2025  
**👤 Pour:** Analyse Architecture BDD Plateforme TARL


