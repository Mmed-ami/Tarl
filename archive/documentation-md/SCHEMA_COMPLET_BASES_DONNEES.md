# 🗄️ SCHÉMA COMPLET DES BASES DE DONNÉES - Plateforme TARL

## 📊 Vue d'Ensemble

```
PostgreSQL 15 (Port 5433)
│
├─ 🔐 tarl_users (Port 8081) ─────────── Base Utilisateurs
│  └─ 22 tables
│
└─ 📝 tarl_assessments (Port 8082) ──── Base Tests & Évaluations
   └─ 5 tables principales + 1 table de migration
```

---

## 🔐 BASE DE DONNÉES 1 : `tarl_users`

**Port Backend** : 8081  
**Service** : auth-service  
**Rôle** : Gestion des utilisateurs, classes, groupes TARL, badges

### 📋 Tables (22 au total)

#### 👥 Gestion des Utilisateurs (5 tables)

```sql
1. users
   ├─ Colonnes principales : id, username, password, email, role, first_name, last_name
   ├─ Types : ADMIN, DIRECTEUR, ENSEIGNANT, ELEVE
   └─ Authentification JWT

2. students
   ├─ Extension de users pour élèves
   ├─ Colonnes : user_id, first_name, last_name, class_level, assigned_class
   └─ FK : user_id → users(id)

3. teachers
   ├─ Extension de users pour enseignants
   ├─ Colonnes : user_id, first_name, last_name, subject, grade_level
   └─ FK : user_id → users(id)

4. admins
   ├─ Extension de users pour administrateurs
   └─ Colonnes : user_id, access_level

5. user_sessions
   ├─ Sessions actives des utilisateurs
   └─ Colonnes : id, user_id, token, expires_at
```

#### 🏫 Gestion des Classes (3 tables)

```sql
6. classes
   ├─ Classes scolaires CE1-CE6
   ├─ Colonnes : id, name, level, teacher_id, school_year
   └─ Exemple : "6APG-1", "6APG-2", "5APG-1"

7. class_students
   ├─ Association élèves ↔ classes
   └─ Colonnes : id, class_id, student_id

8. teacher_classes
   ├─ Association enseignants ↔ classes
   └─ Colonnes : id, teacher_id, class_id
```

#### 👨‍👩‍👧‍👦 Groupes TARL (4 tables)

```sql
9. tarl_groups
   ├─ Groupes homogènes TARL
   ├─ Colonnes : id, name, level, subject, class_id, teacher_id
   ├─ Niveaux TARL : DEBUTANT, INTERMEDIAIRE, AVANCE, EXCELLENT
   └─ Créés automatiquement après tests de positionnement

10. tarl_group_students
    ├─ Élèves dans les groupes TARL
    ├─ Colonnes : id, group_id, student_id, entry_score, current_progress
    └─ FK : group_id → tarl_groups(id)

11. level_teams
    ├─ Équipes pédagogiques par niveau
    └─ Colonnes : id, level, team_name, members

12. team_members
    ├─ Membres des équipes
    └─ Colonnes : id, team_id, teacher_id, role
```

#### 🎮 Gamification (3 tables)

```sql
13. badges
    ├─ Badges disponibles
    ├─ Exemples : "Premier Test", "Maître du Calcul", "Champion"
    └─ Colonnes : id, name, description, icon, category, points_required

14. student_badges
    ├─ Badges obtenus par élèves
    └─ Colonnes : id, student_id, badge_id, earned_at

15. student_progress
    ├─ Progression générale des élèves
    └─ Colonnes : student_id, total_points, level, streak
```

#### ⚙️ Configuration & Logs (7 tables)

```sql
16. user_preferences
    ├─ Préférences utilisateurs
    └─ Colonnes : user_id, language, theme, notifications

17. notifications
    ├─ Notifications système
    └─ Colonnes : id, user_id, message, type, read_at

18. audit_logs
    ├─ Logs d'activité
    └─ Colonnes : id, user_id, action, timestamp, ip_address

19. system_settings
    ├─ Paramètres système
    └─ Colonnes : key, value, updated_at

20. api_logs
    ├─ Logs des appels API
    └─ Colonnes : id, endpoint, method, status_code, timestamp

21. error_logs
    ├─ Logs d'erreurs
    └─ Colonnes : id, error_type, message, stack_trace, timestamp

22. scheduled_tasks
    ├─ Tâches planifiées
    └─ Colonnes : id, task_name, schedule, last_run, next_run
```

---

## 📝 BASE DE DONNÉES 2 : `tarl_assessments`

**Port Backend** : 8082  
**Service** : assessment-service  
**Rôle** : Tests de positionnement adaptatifs CE1-CE6

### 📋 Tables (6 au total)

#### 🎯 Tests de Positionnement Adaptatifs (5 tables principales)

```sql
1. placement_tests
   ├─ Tests CE1 à CE6 par matière (Maths, Français, Arabe)
   ├─ Colonnes clés :
   │  ├─ id : Identifiant unique
   │  ├─ subject : 'maths', 'francais', 'arabe'
   │  ├─ level : 'CE1', 'CE2', 'CE3', 'CE4', 'CE5', 'CE6'
   │  ├─ level_display_name : 'CE1 - 1ère année', etc.
   │  ├─ duration_minutes : Durée du test (ex: 45 min)
   │  ├─ max_questions : Nombre de questions (ex: 20)
   │  ├─ passing_threshold : Seuil de réussite (70%)
   │  ├─ objectives_count : Nombre d'objectifs (5)
   │  └─ is_active : Test actif ou non
   │
   └─ Exemple : Test CE6 Maths avec 20 questions, 45 min, 5 objectifs

2. placement_test_objectives
   ├─ 5 objectifs pédagogiques par test
   ├─ Objectifs standards :
   │  1️⃣ Numération (compter, lire, écrire les nombres)
   │  2️⃣ Calcul (opérations arithmétiques)
   │  3️⃣ Mesures (conversions, unités)
   │  4️⃣ Géométrie (formes, angles, aires)
   │  5️⃣ Résolution de problèmes (problèmes contextualisés)
   │
   ├─ Colonnes :
   │  ├─ id : Identifiant
   │  ├─ test_id : Référence au test
   │  ├─ objective_number : Numéro 1-5
   │  ├─ title : Titre de l'objectif
   │  ├─ description : Description détaillée
   │  ├─ questions_count : Nombre de questions pour cet objectif
   │  └─ passing_threshold : Seuil de réussite pour l'objectif (70%)
   │
   └─ FK : test_id → placement_tests(id)

3. placement_test_questions
   ├─ Questions des tests (migrées depuis H5P)
   ├─ Colonnes :
   │  ├─ id : Identifiant
   │  ├─ test_id : Référence au test
   │  ├─ objective_id : Référence à l'objectif
   │  ├─ question_number : Numéro de la question (1-20)
   │  ├─ question_text : Texte de la question
   │  ├─ question_type : 'multiple_choice', 'text', 'calculation'
   │  ├─ options : Options JSON (pour QCM)
   │  ├─ correct_answer : Réponse correcte
   │  ├─ explanation : Explication de la réponse
   │  ├─ difficulty_level : 'easy', 'medium', 'hard'
   │  ├─ time_limit_seconds : Temps limite (60-240s)
   │  └─ points : Points attribués (1.0-3.0)
   │
   ├─ Classification automatique par objectif :
   │  ├─ Mots-clés "nombre, chiffre" → Objectif 1 (Numération)
   │  ├─ Mots-clés "calcule, +, -, ×, ÷" → Objectif 2 (Calcul)
   │  ├─ Mots-clés "convertis, mètre, kg" → Objectif 3 (Mesures)
   │  ├─ Mots-clés "hexagone, angle, aire" → Objectif 4 (Géométrie)
   │  └─ Mots-clés "problème, moyenne" → Objectif 5 (Problèmes)
   │
   └─ FK : test_id → placement_tests(id), objective_id → placement_test_objectives(id)

4. placement_test_sessions
   ├─ Sessions de tests actives/complétées
   ├─ Colonnes :
   │  ├─ id : Identifiant session
   │  ├─ student_id : Élève qui passe le test
   │  ├─ subject : Matière testée
   │  ├─ starting_level : Niveau de départ (CE1-CE6)
   │  ├─ current_level : Niveau actuellement testé
   │  ├─ final_level : Niveau final déterminé
   │  ├─ session_status : 'active', 'completed', 'abandoned'
   │  ├─ tests_completed : Nombre de tests passés
   │  ├─ total_time_spent : Temps total en secondes
   │  ├─ session_start : Date/heure de début
   │  └─ session_end : Date/heure de fin
   │
   ├─ Algorithme adaptatif :
   │  ├─ Score ≥ 70% → Niveau suivant (CE1→CE2→CE3→...)
   │  ├─ Score < 70% → Niveau final déterminé
   │  └─ Maximum 5 tests par session
   │
   └─ FK : student_id → students(id) dans tarl_users

5. placement_test_results
   ├─ Résultats détaillés des tests
   ├─ Colonnes :
   │  ├─ id : Identifiant résultat
   │  ├─ session_id : Référence à la session
   │  ├─ student_id : Élève
   │  ├─ test_id : Test passé
   │  ├─ level : Niveau testé (CE1-CE6)
   │  ├─ total_questions : Nombre de questions
   │  ├─ correct_answers : Réponses correctes
   │  ├─ score_percentage : Pourcentage (0-100)
   │  ├─ passed : true/false (≥ 70%)
   │  ├─ objectives_passed : Objectifs réussis (0-5)
   │  ├─ objectives_failed : Objectifs échoués (0-5)
   │  ├─ time_spent : Temps passé en secondes
   │  └─ test_date : Date du test
   │
   ├─ Utilisé pour :
   │  ├─ Déterminer le niveau TARL de l'élève
   │  ├─ Créer les groupes TARL automatiquement
   │  ├─ Générer des statistiques
   │  └─ Analytics enseignants
   │
   └─ FK : session_id → placement_test_sessions(id), 
           test_id → placement_tests(id)
```

#### 🔄 Table de Migration (1 table temporaire)

```sql
6. migration_h5p_mapping
   ├─ Mapping H5P → Placement Tests (traçabilité)
   ├─ Colonnes :
   │  ├─ h5p_test_id : ID du test H5P original
   │  ├─ h5p_test_name : Nom du test H5P
   │  ├─ h5p_subject : Matière H5P
   │  ├─ h5p_level : Niveau H5P (CE1-CE6)
   │  ├─ placement_test_id : ID du test placement créé
   │  ├─ placement_level : Niveau placement
   │  └─ migration_date : Date de migration
   │
   ├─ Utilité : Traçabilité de la migration
   └─ À conserver : Référence historique

   Exemple de données :
   ┌────────────┬─────────────────────────────────┬─────────────┬────────────┬──────────────────┐
   │h5p_test_id │ h5p_test_name                   │ h5p_subject │ h5p_level  │ placement_test_id│
   ├────────────┼─────────────────────────────────┼─────────────┼────────────┼──────────────────┤
   │     1      │ Test Positionnement CE6 Maths   │    maths    │    CE6     │        10        │
   │     2      │ Test CE5 Français               │  francais   │    CE5     │        11        │
   └────────────┴─────────────────────────────────┴─────────────┴────────────┴──────────────────┘
```

---

## 🔗 Relations Entre les Bases de Données

```
┌─────────────────────────────────────────────────────────────┐
│                     tarl_users                              │
│  ┌──────────┐      ┌──────────┐      ┌─────────────┐      │
│  │ students │──┬───│ classes  │──────│  teachers   │      │
│  └──────────┘  │   └──────────┘      └─────────────┘      │
│       │        │                                            │
│       │        │   ┌─────────────────┐                     │
│       │        └───│ tarl_groups     │                     │
│       │            └─────────────────┘                     │
│       │                                                     │
└───────┼─────────────────────────────────────────────────────┘
        │
        │ student_id (liaison logique via API)
        │
┌───────▼─────────────────────────────────────────────────────┐
│                  tarl_assessments                           │
│  ┌────────────────────┐                                     │
│  │ placement_test_    │──┐                                  │
│  │   sessions         │  │                                  │
│  └────────────────────┘  │                                  │
│         │                │                                  │
│         │                │                                  │
│  ┌──────▼──────────┐    │   ┌───────────────────┐         │
│  │ placement_test_ │    └───│ placement_tests   │         │
│  │   results       │────────│                   │         │
│  └─────────────────┘        └──────┬────────────┘         │
│                                     │                       │
│                      ┌──────────────┴─────────────┐        │
│                      │                            │        │
│           ┌──────────▼──────────┐   ┌────────────▼──────┐ │
│           │ placement_test_     │   │ placement_test_   │ │
│           │   objectives        │   │   questions       │ │
│           └─────────────────────┘   └───────────────────┘ │
└─────────────────────────────────────────────────────────────┘
```

---

## 📊 Statistiques Après Migration

### Base tarl_users

```
👥 Utilisateurs
├─ ~600 élèves (CE1-CE6)
├─ ~18 enseignants
├─ ~3 admins
└─ Total : ~621 users

🏫 Classes
├─ 24 classes (4 classes × 6 niveaux)
└─ Exemple : 6APG-1, 6APG-2, 6APG-3, 6APG-4

👨‍👩‍👧‍👦 Groupes TARL
├─ Créés automatiquement après tests
└─ 4 niveaux : Débutant, Intermédiaire, Avancé, Excellent

🏆 Badges
└─ 10 badges disponibles
```

### Base tarl_assessments

```
📝 Tests de Positionnement
├─ 6 niveaux × 3 matières = 18 tests minimum
├─ CE1 Maths, CE1 Français, CE1 Arabe
├─ CE2 Maths, CE2 Français, CE2 Arabe
├─ ... jusqu'à CE6
└─ ~20 questions par test

🎯 Objectifs
├─ 5 objectifs × 18 tests = 90 objectifs
└─ Numération, Calcul, Mesures, Géométrie, Problèmes

❓ Questions
├─ ~20 questions × 18 tests = 360+ questions
└─ Migrées depuis tests H5P

📈 Résultats
└─ Tous les résultats H5P migrés + nouveaux résultats
```

---

## 🎨 Schéma Visuel Complet

```
                    🏢 PLATEFORME TARL
                            │
        ┌───────────────────┴───────────────────┐
        │                                       │
┌───────▼────────┐                   ┌─────────▼─────────┐
│  tarl_users    │                   │ tarl_assessments  │
│   (Port 8081)  │                   │   (Port 8082)     │
└────────────────┘                   └───────────────────┘
        │                                       │
        │                                       │
┌───────▼─────────────────┐         ┌──────────▼────────────────┐
│                         │         │                           │
│ 👥 UTILISATEURS (5)     │         │ 📝 TESTS (5)              │
│  • users                │         │  • placement_tests        │
│  • students             │         │  • placement_test_        │
│  • teachers             │         │    objectives             │
│  • admins               │         │  • placement_test_        │
│  • user_sessions        │         │    questions              │
│                         │         │  • placement_test_        │
│ 🏫 CLASSES (3)          │         │    sessions               │
│  • classes              │         │  • placement_test_        │
│  • class_students       │         │    results                │
│  • teacher_classes      │         │                           │
│                         │         │ 🔄 MIGRATION (1)          │
│ 👨‍👩‍👧‍👦 GROUPES TARL (4)  │         │  • migration_h5p_       │
│  • tarl_groups          │         │    mapping                │
│  • tarl_group_students  │         │                           │
│  • level_teams          │         └───────────────────────────┘
│  • team_members         │
│                         │
│ 🎮 GAMIFICATION (3)     │
│  • badges               │
│  • student_badges       │
│  • student_progress     │
│                         │
│ ⚙️ SYSTÈME (7)          │
│  • user_preferences     │
│  • notifications        │
│  • audit_logs           │
│  • system_settings      │
│  • api_logs             │
│  • error_logs           │
│  • scheduled_tasks      │
│                         │
│ TOTAL: 22 TABLES        │
└─────────────────────────┘
                                     TOTAL: 6 TABLES
```

---

## 🔍 Requêtes SQL Utiles

### Compter toutes les tables

```sql
-- tarl_users
\c tarl_users
SELECT COUNT(*) as nombre_tables 
FROM information_schema.tables 
WHERE table_schema = 'public' AND table_type = 'BASE TABLE';

-- tarl_assessments
\c tarl_assessments
SELECT COUNT(*) as nombre_tables 
FROM information_schema.tables 
WHERE table_schema = 'public' AND table_type = 'BASE TABLE';
```

### Lister toutes les tables avec nombre de lignes

```sql
-- tarl_users
SELECT 
    schemaname,
    tablename,
    pg_size_pretty(pg_total_relation_size(schemaname||'.'||tablename)) AS size,
    n_live_tup AS rows
FROM pg_stat_user_tables
ORDER BY pg_total_relation_size(schemaname||'.'||tablename) DESC;

-- tarl_assessments
SELECT 
    tablename,
    pg_size_pretty(pg_total_relation_size('public.'||tablename)) AS size,
    n_live_tup AS rows
FROM pg_stat_user_tables
WHERE schemaname = 'public'
ORDER BY pg_total_relation_size('public.'||tablename) DESC;
```

### Vérifier relations entre tables

```sql
-- Relations placement_tests
SELECT
    tc.table_name,
    kcu.column_name,
    ccu.table_name AS foreign_table_name,
    ccu.column_name AS foreign_column_name
FROM information_schema.table_constraints AS tc
JOIN information_schema.key_column_usage AS kcu
    ON tc.constraint_name = kcu.constraint_name
JOIN information_schema.constraint_column_usage AS ccu
    ON ccu.constraint_name = tc.constraint_name
WHERE tc.constraint_type = 'FOREIGN KEY'
    AND tc.table_name LIKE 'placement_%';
```

---

## 📋 Checklist de Vérification

### Après Migration

- [ ] `placement_tests` contient tests CE1-CE6
- [ ] `placement_test_objectives` contient 5 objectifs par test
- [ ] `placement_test_questions` contient toutes les questions
- [ ] `placement_test_results` contient résultats migrés
- [ ] `migration_h5p_mapping` contient le mapping H5P
- [ ] Tables H5P archivées ou supprimées
- [ ] Relations FK correctes
- [ ] Index créés

---

**Date** : 11 Octobre 2025  
**Version** : 2.0 (Après Migration H5P)  
**Statut** : ✅ À JOUR

