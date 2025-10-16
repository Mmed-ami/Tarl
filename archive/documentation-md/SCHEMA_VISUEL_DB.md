# 🎨 SCHÉMA VISUEL - BASE DE DONNÉES TARL_ASSESSMENTS

**Date:** 12 octobre 2025  
**Base:** tarl_assessments (PostgreSQL)

---

## 🗺️ VUE D'ENSEMBLE DE L'ARCHITECTURE

```
┌─────────────────────────────────────────────────────────────────┐
│                  BASE DE DONNÉES: tarl_assessments              │
│                         (15 tables)                             │
└─────────────────────────────────────────────────────────────────┘
                                 │
                ┌────────────────┴────────────────┐
                │                                 │
        ┌───────▼────────┐              ┌────────▼────────┐
        │  TESTS DE      │              │  ÉVALUATIONS    │
        │  PLACEMENT     │              │  GÉNÉRALES      │
        │  (5 tables)    │              │  (5 tables)     │
        └───────┬────────┘              └────────┬────────┘
                │                                 │
        ┌───────▼────────┐              ┌────────▼────────┐
        │  NIVEAUX       │              │  TESTS H5P      │
        │  ÉTUDIANTS     │              │  (2 tables)     │
        │  (2 tables)    │              └─────────────────┘
        └────────────────┘              
                │
        ┌───────▼────────┐
        │  ENSEIGNANTS   │
        │  (1 table)     │
        └────────────────┘
```

---

## 📊 SYSTÈME DE TESTS DE PLACEMENT (Cœur du Système)

```
┌──────────────────────────────────────────────────────────────────┐
│                    TESTS DE PLACEMENT                            │
└──────────────────────────────────────────────────────────────────┘

┌────────────────────────┐
│   placement_tests      │ (10 tests configurés)
│   ──────────────────   │
│   • id                 │ ◄─┐
│   • subject            │   │
│   • level              │   │
│   • max_questions      │   │
│   • passing_threshold  │   │
│   • is_active          │   │
└────────┬───────────────┘   │
         │                   │
         │ 1:N               │ FK
         │                   │
         ▼                   │
┌──────────────────────────┐ │
│ placement_test_objectives│ │ (19 objectifs pédagogiques)
│ ────────────────────────│ │
│ • id                    │ │
│ • test_id ──────────────┼─┘
│ • objective_number      │
│ • title                 │ ◄─┐
│ • questions_count       │   │
└────────┬────────────────┘   │
         │                    │
         │ 1:N                │ FK
         │                    │
         ▼                    │
┌──────────────────────────┐  │
│ placement_test_questions │  │ (55 questions créées)
│ ────────────────────────│  │
│ • id                    │  │
│ • test_id ─────────────────┘
│ • objective_id ─────────┼──┘
│ • question_text         │
│ • question_type         │
│ • options (JSON)        │
│ • correct_answer        │
│ • difficulty_level      │
└─────────────────────────┘


┌────────────────────────┐
│ placement_test_sessions│ (10 sessions, 3 actives)
│ ──────────────────────│
│ • id                   │ ◄─┐
│ • student_id           │   │
│ • subject              │   │
│ • starting_level       │   │
│ • current_level        │   │
│ • final_level          │   │
│ • session_status       │   │
│ • tests_completed      │   │
└────────┬───────────────┘   │
         │                   │
         │ 1:N               │ FK
         │                   │
         ▼                   │
┌────────────────────────┐   │
│ placement_test_results │   │ (7 résultats)
│ ──────────────────────│   │
│ • id                  │   │
│ • session_id ─────────┼───┘
│ • student_id          │
│ • test_id             │
│ • score_percentage    │
│ • passed              │
│ • objectives_passed   │
│ • objectives_failed   │
│ • time_spent          │
└────────┬──────────────┘
         │
         │ 1:1
         │
         ▼
┌─────────────────────────┐
│ student_placement_levels│ (0 niveaux validés)
│ ───────────────────────│
│ • id                   │
│ • student_id           │
│ • subject              │
│ • level                │
│ • is_current           │
│ • session_id           │
└────────────────────────┘
```

---

## 🔄 FLUX DE DONNÉES - PARCOURS D'UN ÉTUDIANT

```
┌─────────────────┐
│   ÉTUDIANT      │
│   démarre       │
│   un test       │
└────────┬────────┘
         │
         ▼
┌─────────────────────────────────────────┐
│  1. CRÉATION DE SESSION                 │
│  ─────────────────────────              │
│  placement_test_sessions                │
│  • student_id = X                       │
│  • subject = "maths"                    │
│  • starting_level = "debutant"          │
│  • session_status = "active"            │
└────────┬────────────────────────────────┘
         │
         ▼
┌─────────────────────────────────────────┐
│  2. SÉLECTION DU TEST                   │
│  ─────────────────────                  │
│  placement_tests                        │
│  • WHERE subject = "maths"              │
│  • AND level = "debutant"               │
│  • AND is_active = true                 │
└────────┬────────────────────────────────┘
         │
         ▼
┌─────────────────────────────────────────┐
│  3. CHARGEMENT DES QUESTIONS            │
│  ────────────────────────               │
│  placement_test_questions               │
│  • WHERE test_id = Y                    │
│  • ORDER BY question_number             │
│  → Obtient 10 questions                 │
└────────┬────────────────────────────────┘
         │
         ▼
┌─────────────────────────────────────────┐
│  4. ÉTUDIANT RÉPOND                     │
│  ─────────────────────                  │
│  • Question 1: Réponse A                │
│  • Question 2: Réponse C                │
│  • ...                                  │
│  • Question 10: Réponse B               │
└────────┬────────────────────────────────┘
         │
         ▼
┌─────────────────────────────────────────┐
│  5. CALCUL DU SCORE                     │
│  ───────────────────                    │
│  • Bonnes réponses: 8/10                │
│  • Score: 80%                           │
│  • Objectifs réussis: 3/4               │
│  • Objectifs échoués: 1/4               │
└────────┬────────────────────────────────┘
         │
         ▼
┌─────────────────────────────────────────┐
│  6. ENREGISTREMENT DU RÉSULTAT          │
│  ──────────────────────────             │
│  placement_test_results                 │
│  • session_id = Z                       │
│  • score_percentage = 80                │
│  • passed = true (≥70%)                 │
└────────┬────────────────────────────────┘
         │
         ▼
         ┌────────────────────┐
         │  Score ≥ 70% ?     │
         └────────┬───────────┘
                  │
         ┌────────┴────────┐
         │                 │
      OUI│                 │NON
         │                 │
         ▼                 ▼
┌────────────────┐  ┌────────────────┐
│ Niveau +1      │  │ Niveau -1      │
│ (intermédiaire)│  │ (pré-bases)    │
└────────┬───────┘  └────────┬───────┘
         │                   │
         └─────────┬─────────┘
                   │
                   ▼
┌─────────────────────────────────────────┐
│  7. MISE À JOUR DE LA SESSION           │
│  ─────────────────────────              │
│  placement_test_sessions                │
│  • current_level = nouveau_niveau       │
│  • tests_completed += 1                 │
└────────┬────────────────────────────────┘
         │
         ▼
         ┌───────────────────┐
         │  Max tests atteint │
         │  ou niveau final?  │
         └────────┬──────────┘
                  │
         ┌────────┴────────┐
         │                 │
      OUI│                 │NON
         │                 │
         ▼                 ▼
┌────────────────┐  ┌────────────────┐
│ 8. FIN SESSION │  │ RETOUR ÉTAPE 2 │
│ ──────────────│  │ (nouveau test) │
│ • status =    │  └────────────────┘
│   "completed" │
│ • final_level │
│   = validé    │
└───────┬────────┘
        │
        ▼
┌─────────────────────────────────────────┐
│  9. VALIDATION DU NIVEAU                │
│  ────────────────────────               │
│  student_placement_levels               │
│  • student_id = X                       │
│  • subject = "maths"                    │
│  • level = "intermediaire"              │
│  • is_current = true                    │
└─────────────────────────────────────────┘
```

---

## 📚 RÉPARTITION DES DONNÉES ACTUELLES

### Tests par Matière

```
MATHÉMATIQUES (7 tests, 55 questions)
═══════════════════════════════════════
┌─────────────┬────────────┬────────────┐
│ Niveau      │ Questions  │ Objectifs  │
├─────────────┼────────────┼────────────┤
│ pre_bases   │  8/8  ✅  │     3      │
│ debutant    │ 10/10 ✅  │     4      │
│ debutant    │  0/20 ⚠️  │     0      │
│ interméd.   │ 12/12 ✅  │     4      │
│ interméd.   │  0/25 ⚠️  │     0      │
│ avance      │ 15/15 ✅  │     5      │
│ excellent   │ 10/10 ✅  │     3      │
└─────────────┴────────────┴────────────┘
Total: 55/100 questions (55%)


FRANÇAIS (2 tests, 0 questions)
═══════════════════════════════════════
┌─────────────┬────────────┬────────────┐
│ Niveau      │ Questions  │ Objectifs  │
├─────────────┼────────────┼────────────┤
│ debutant    │  0/20 ❌  │     0      │
│ interméd.   │  0/25 ❌  │     0      │
└─────────────┴────────────┴────────────┘
Total: 0/45 questions (0%)


ARABE (1 test, 0 questions)
═══════════════════════════════════════
┌─────────────┬────────────┬────────────┐
│ Niveau      │ Questions  │ Objectifs  │
├─────────────┼────────────┼────────────┤
│ debutant    │  0/20 ❌  │     0      │
└─────────────┴────────────┴────────────┘
Total: 0/20 questions (0%)
```

---

## 🎯 STATISTIQUES DES SESSIONS

```
SESSIONS ACTIVES (3)
═══════════════════════════════════════════
┌─────┬─────────┬──────────┬──────────────┐
│ ID  │ Matière │ Départ   │ Actuel       │
├─────┼─────────┼──────────┼──────────────┤
│  1  │ Maths   │ débutant │ débutant     │
│  2  │ Français│ interméd.│ interméd.    │
│  3  │ Maths   │ débutant │ interméd.    │
└─────┴─────────┴──────────┴──────────────┘


SESSIONS COMPLÉTÉES (7)
═══════════════════════════════════════════
┌─────┬─────────┬──────────┬──────────────┐
│ ID  │ Matière │ Départ   │ Final        │
├─────┼─────────┼──────────┼──────────────┤
│  4  │ Maths   │ débutant │ interméd.    │
│  5  │ Français│ débutant │ débutant     │
│  6  │ Maths   │ interméd.│ avancé       │
│  7  │ Français│ interméd.│ avancé       │
│  8  │ Arabe   │ débutant │ interméd.    │
│  9  │ Maths   │ débutant │ débutant     │
│ 10  │ Français│ débutant │ interméd.    │
└─────┴─────────┴──────────┴──────────────┘
```

---

## 📈 PERFORMANCES GLOBALES

```
TAUX DE RÉUSSITE PAR MATIÈRE
═══════════════════════════════════════════════════
           Tests  Réussis  Taux    Score Moy
           ─────  ───────  ────    ─────────
Maths        3      2      67%  ████████░  81%
Français     3      2      67%  ████████░  73%
Arabe        1      1     100%  ██████████ 75%
───────────────────────────────────────────────────
Total        7      5      71%  ████████░  77%


TEMPS MOYEN PAR MATIÈRE
═══════════════════════════════════════
Maths     ████████████████████░ 31 min
Français  ██████████████████░   29 min
Arabe     █████████████████░    27 min
```

---

## 🔗 RELATIONS ENTRE LES TABLES

```
CLÉS ÉTRANGÈRES ET RELATIONS
═════════════════════════════════════════════

placement_test_objectives.test_id
    ↓ FK (CASCADE DELETE)
placement_tests.id

placement_test_questions.test_id
    ↓ FK (CASCADE DELETE)
placement_tests.id

placement_test_questions.objective_id
    ↓ FK (CASCADE DELETE)
placement_test_objectives.id

placement_test_results.session_id
    ↓ FK (CASCADE DELETE)
placement_test_sessions.id

placement_test_results.test_id
    ↓ FK (CASCADE DELETE)
placement_tests.id

student_placement_levels.session_id
    ↓ FK (SET NULL)
placement_test_sessions.id
```

---

## 🎨 EXEMPLE CONCRET: TEST MATHS DÉBUTANT

```
┌────────────────────────────────────────────────────────┐
│         TEST MATHS DÉBUTANT (ID: 2)                    │
│         ───────────────────────────                    │
│         • Niveau: débutant                             │
│         • Questions: 10                                │
│         • Seuil: 70%                                   │
│         • Durée: ~7 minutes                            │
└────────────────────────────────────────────────────────┘

┌──────────────────────────────────────────────────────────────┐
│  OBJECTIF 1: Lire des nombres à deux chiffres (2 questions) │
├──────────────────────────────────────────────────────────────┤
│  Q1: Comment lit-on le nombre 25 ?                          │
│      ○ vingt-quatre  ● vingt-cinq  ○ trente-cinq            │
│                                                              │
│  Q2: Quel nombre correspond à "soixante-trois" ?            │
│      ○ 73  ○ 53  ● 63  ○ 68                                 │
└──────────────────────────────────────────────────────────────┘

┌──────────────────────────────────────────────────────────────┐
│  OBJECTIF 2: Additions simples (3 questions)                │
├──────────────────────────────────────────────────────────────┤
│  Q3: Combien font 15 + 12 ?                                 │
│      ○ 25  ● 27  ○ 28  ○ 26                                 │
│                                                              │
│  Q4: Combien font 23 + 14 ?                                 │
│      ○ 36  ● 37  ○ 38  ○ 35                                 │
│                                                              │
│  Q5: Combien font 9 + 4 ?                                   │
│      ○ 12  ● 13  ○ 14  ○ 15                                 │
└──────────────────────────────────────────────────────────────┘

┌──────────────────────────────────────────────────────────────┐
│  OBJECTIF 3: Soustractions simples (3 questions)            │
├──────────────────────────────────────────────────────────────┤
│  Q6: Combien font 18 - 7 ?                                  │
│      ○ 10  ● 11  ○ 12  ○ 9                                  │
│                                                              │
│  Q7: Combien font 25 - 13 ?                                 │
│      ○ 11  ● 12  ○ 13  ○ 14                                 │
│                                                              │
│  Q8: Combien font 12 - 7 ?                                  │
│      ○ 4  ● 5  ○ 6  ○ 7                                     │
└──────────────────────────────────────────────────────────────┘

┌──────────────────────────────────────────────────────────────┐
│  OBJECTIF 4: Multiplications élémentaires (2 questions)     │
├──────────────────────────────────────────────────────────────┤
│  Q9: Combien font 3 × 4 ?                                   │
│      ○ 10  ○ 11  ● 12  ○ 13                                 │
│                                                              │
│  Q10: Combien font 5 × 2 ?                                  │
│       ○ 8  ○ 9  ● 10  ○ 11                                  │
└──────────────────────────────────────────────────────────────┘

RÉSULTAT EXEMPLE:
─────────────────
Bonnes réponses: 8/10 (80%)
Objectifs réussis: 4/4
Temps: 6 minutes
Verdict: ✅ RÉUSSI (≥70%)
Progression: débutant → intermédiaire
```

---

## 🎯 TABLES SECONDAIRES

```
ÉVALUATIONS GÉNÉRALES
═══════════════════════════════════════
┌──────────────────┐
│  assessments     │
│  ──────────────  │
│  • user_id       │
│  • subject       │
│  • status        │
│  • score         │
└────────┬─────────┘
         │ 1:N
         ▼
┌──────────────────────┐
│ assessment_questions │
│ ────────────────────│
│ • question_text     │
│ • user_answer       │
│ • is_correct        │
└─────────────────────┘


TESTS H5P
═══════════════════════════════════════
┌──────────────────────┐
│ teacher_h5p_tests    │
│ ────────────────────│
│ • teacher_id         │
│ • test_id            │
│ • h5p_content        │
│ • is_published       │
└──────────────────────┘

┌──────────────────────┐
│ h5p_test_results     │
│ ────────────────────│
│ • student_id         │
│ • test_id            │
│ • score              │
│ • percentage         │
└──────────────────────┘


ENSEIGNANTS
═══════════════════════════════════════
┌──────────────────────┐
│ teachers             │
│ ────────────────────│
│ • user_id            │
│ • first_name         │
│ • last_name          │
│ • subject            │
│ • grade_level        │
└──────────────────────┘
```

---

## 🔐 SÉCURITÉ ET INTÉGRITÉ

```
CONTRAINTES D'INTÉGRITÉ
═══════════════════════════════════════

✅ Clés primaires sur toutes les tables
✅ Clés étrangères avec CASCADE/SET NULL
✅ Index sur colonnes fréquemment recherchées
✅ Triggers pour updated_at automatiques
✅ Valeurs par défaut appropriées

INDEX PRINCIPAUX
═══════════════════════════════════════

placement_tests:
  • idx_placement_tests_subject
  • idx_placement_tests_level
  • idx_placement_tests_active

placement_test_sessions:
  • idx_placement_test_sessions_student_id
  • idx_placement_test_sessions_subject
  • idx_placement_test_sessions_status

placement_test_results:
  • idx_placement_test_results_session_id
  • idx_placement_test_results_student_id
  • idx_placement_test_results_test_id
```

---

## 📊 RÉSUMÉ VISUEL GLOBAL

```
╔═══════════════════════════════════════════════════════════╗
║         BASE DE DONNÉES: tarl_assessments                 ║
╚═══════════════════════════════════════════════════════════╝

┌─────────────┬─────────┬────────────┬──────────────┐
│   Élément   │ Quantité│   État     │ Progression  │
├─────────────┼─────────┼────────────┼──────────────┤
│ Tables      │   15    │ ✅ Créées  │ ██████████   │
│ Tests       │   10    │ ✅ Actifs  │ ██████████   │
│ Objectifs   │   19    │ ✅ Définis │ ████░░░░░░   │
│ Questions   │ 55/165  │ ⚠️ Partiel │ ███░░░░░░░   │
│ Sessions    │   10    │ ✅ Actives │ ███░░░░░░░   │
│ Résultats   │    7    │ ✅ OK      │ ██░░░░░░░░   │
│ Niveaux     │    0    │ ⚠️ Vide    │ ░░░░░░░░░░   │
│ Enseignants │    0    │ ❌ Vide    │ ░░░░░░░░░░   │
│ Tests H5P   │    0    │ ❌ Vide    │ ░░░░░░░░░░   │
└─────────────┴─────────┴────────────┴──────────────┘

ÉTAT GLOBAL: 🟡 PARTIELLEMENT OPÉRATIONNEL (55%)

PRIORITÉS:
  1. ⚡ Créer questions Français (45) et Arabe (20)
  2. ⚙️ Compléter questions Maths (45)
  3. ✅ Synchroniser enseignants
  4. ✅ Valider niveaux étudiants
```

---

**📅 Document créé le:** 12 octobre 2025  
**🎨 Type:** Schéma visuel ASCII  
**📊 Version:** 1.0

---

## 🎯 NAVIGATION

- 📖 **Résumé exécutif:** `RESUME_EXPLORATION_DB.md`
- 📘 **Documentation technique:** `EXPLORATION_BASE_DONNEES_TARL_ASSESSMENTS.md`
- 📑 **Index:** `INDEX_EXPLORATION_DB_TARL.md`
- 📝 **Guide de démarrage:** `LIRE_MOI_EXPLORATION_DB.md`
- 💾 **Requêtes SQL:** `requetes_utiles_tarl_assessments.sql`
- 🔧 **Script d'analyse:** `analyser-db-tarl.ps1`

**Explorez la base de données avec confiance ! 🚀**

