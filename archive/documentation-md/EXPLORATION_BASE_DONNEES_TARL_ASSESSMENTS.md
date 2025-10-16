# 🔍 Exploration de la Base de Données TARL_ASSESSMENTS

**Date d'exploration :** 12 octobre 2025  
**Base de données :** `tarl_assessments`  
**Serveur :** PostgreSQL (localhost:5432)

---

## 📊 Vue d'Ensemble

La base de données **`tarl_assessments`** contient **15 tables** qui gèrent l'ensemble du système d'évaluation TARL (Teaching at the Right Level).

### Informations de Connexion
- **Host:** localhost
- **Port:** 5432
- **Database:** tarl_assessments
- **Username:** postgres
- **Password:** SecureP@ssw0rd2023

---

## 📋 Liste des Tables

### 1️⃣ Tests de Placement (Placement Tests)
- `placement_tests` - Tests de positionnement principaux
- `placement_test_objectives` - Objectifs pédagogiques des tests
- `placement_test_questions` - Questions des tests
- `placement_test_sessions` - Sessions de passage de tests
- `placement_test_results` - Résultats des tests

### 2️⃣ Niveaux des Étudiants
- `student_placement_levels` - Niveaux validés par les tests de placement
- `student_levels` - Historique des niveaux

### 3️⃣ Évaluations Générales
- `assessments` - Évaluations diverses
- `assessment_questions` - Questions des évaluations

### 4️⃣ Sessions et Résultats
- `test_sessions` - Sessions de tests
- `test_results` - Résultats généraux
- `student_responses` - Réponses des étudiants

### 5️⃣ Tests H5P (Interactifs)
- `h5p_test_results` - Résultats des tests H5P
- `teacher_h5p_tests` - Tests H5P créés par les enseignants

### 6️⃣ Enseignants
- `teachers` - Informations des enseignants

---

## 🗂️ Détails des Tables Principales

### 📝 **placement_tests** (Tests de Placement)

**Structure:**
| Colonne | Type | Description |
|---------|------|-------------|
| id | bigint | Identifiant unique |
| subject | varchar(255) | Matière (maths, francais, arabe) |
| level | varchar(255) | Niveau (debutant, intermediaire, avance, etc.) |
| level_display_name | varchar(255) | Nom affiché du niveau |
| description | text | Description du test |
| duration_minutes | integer | Durée du test en minutes |
| max_questions | integer | Nombre maximum de questions |
| passing_threshold | double | Seuil de réussite (par défaut: 70%) |
| objectives_count | integer | Nombre d'objectifs |
| is_active | boolean | Test actif ou non |
| created_at | timestamp | Date de création |
| updated_at | timestamp | Date de mise à jour |

**Statistiques:**
- **Total:** 10 tests
- **Répartition par matière:**
  - Maths: 6 tests (pre_bases, debutant x2, intermediaire x2, avance, excellent)
  - Français: 2 tests (debutant, intermediaire)
  - Arabe: 1 test (debutant)

**Exemple de données:**
```
Subject  | Level          | Questions | Threshold | Active
---------|----------------|-----------|-----------|-------
maths    | pre_bases      | 8         | 70%       | Oui
maths    | debutant       | 10        | 70%       | Oui
maths    | intermediaire  | 12        | 70%       | Oui
maths    | avance         | 15        | 70%       | Oui
maths    | excellent      | 10        | 70%       | Oui
francais | debutant       | 20        | 70%       | Oui
francais | intermediaire  | 25        | 70%       | Oui
arabe    | debutant       | 20        | 70%       | Oui
```

---

### 🎯 **placement_test_objectives** (Objectifs des Tests)

**Structure:**
| Colonne | Type | Description |
|---------|------|-------------|
| id | bigint | Identifiant unique |
| test_id | bigint | Référence au test (FK) |
| objective_number | integer | Numéro de l'objectif |
| title | varchar(255) | Titre de l'objectif |
| description | text | Description détaillée |
| questions_count | integer | Nombre de questions pour cet objectif |
| passing_threshold | double | Seuil de réussite (70%) |
| created_at | timestamp | Date de création |
| updated_at | timestamp | Date de mise à jour |

**Statistiques:**
- **Total:** 19 objectifs
- **Répartition par test:**
  - Test 1: 3 objectifs
  - Test 2: 4 objectifs
  - Test 3: 4 objectifs
  - Test 4: 5 objectifs
  - Test 5: 3 objectifs

**Exemple d'objectifs (Maths Débutant - Test ID 2):**
```
Objectif 1: Lire correctement des nombres à deux chiffres (2 questions)
Objectif 2: Effectuer des additions simples (3 questions)
Objectif 3: Effectuer des soustractions simples (3 questions)
Objectif 4: Répondre à des multiplications élémentaires (2 questions)
```

---

### ❓ **placement_test_questions** (Questions)

**Structure:**
| Colonne | Type | Description |
|---------|------|-------------|
| id | bigint | Identifiant unique |
| test_id | bigint | Référence au test (FK) |
| objective_id | bigint | Référence à l'objectif (FK) |
| question_number | integer | Numéro de la question |
| question_text | text | Texte de la question |
| question_type | varchar(255) | Type (multiple_choice, etc.) |
| options | jsonb | Options de réponse (JSON) |
| correct_answer | varchar(255) | Réponse correcte |
| explanation | text | Explication de la réponse |
| difficulty_level | varchar(255) | Niveau de difficulté |
| time_limit_seconds | integer | Temps limite (60s par défaut) |
| points | double | Points attribués (1.0 par défaut) |
| created_at | timestamp | Date de création |
| updated_at | timestamp | Date de mise à jour |

**Statistiques:**
- **Total:** 55 questions
- **Répartition par test:**
  - Maths pre_bases: 8 questions
  - Maths debutant: 10 questions
  - Maths intermediaire: 12 questions
  - Maths avance: 15 questions
  - Maths excellent: 10 questions
  - Français & Arabe: 0 questions (tests non encore remplis)

**Exemples de questions (Maths Débutant):**
```
Q1: Comment lit-on le nombre 25 ?
    Réponse: vingt-cinq

Q2: Combien font 15 + 12 ?
    Réponse: 27

Q3: Combien font 18 - 7 ?
    Réponse: 11

Q4: Combien font 3 × 4 ?
    Réponse: 12

Q5: Combien font 5 × 2 ?
    Réponse: 10
```

---

### 🎮 **placement_test_sessions** (Sessions de Test)

**Structure:**
| Colonne | Type | Description |
|---------|------|-------------|
| id | bigint | Identifiant unique |
| student_id | bigint | Référence à l'étudiant |
| subject | varchar(255) | Matière testée |
| starting_level | varchar(255) | Niveau de départ |
| current_level | varchar(255) | Niveau actuel |
| final_level | varchar(255) | Niveau final validé |
| session_status | varchar(255) | Statut (active, completed) |
| tests_completed | integer | Nombre de tests complétés |
| total_time_spent | integer | Temps total en secondes |
| session_start | timestamp | Début de la session |
| session_end | timestamp | Fin de la session |
| created_at | timestamp | Date de création |
| updated_at | timestamp | Date de mise à jour |

**Statistiques:**
- **Total:** 10 sessions
- **Répartition par statut et matière:**
  - Maths: 5 sessions (2 actives, 3 complétées)
  - Français: 4 sessions (1 active, 3 complétées)
  - Arabe: 1 session (1 complétée)

**Exemples de sessions:**
```
Session 1: 
- Étudiant: 1 | Matière: Maths
- Niveau départ: debutant | Niveau actuel: debutant
- Statut: active | Tests complétés: 0
- Temps passé: 450 secondes (7.5 min)

Session 4: 
- Étudiant: 4 | Matière: Maths
- Niveau départ: debutant | Niveau final: intermediaire
- Statut: completed | Tests complétés: 2
- Temps passé: 1800 secondes (30 min)
```

---

### 📈 **placement_test_results** (Résultats des Tests)

**Structure:**
| Colonne | Type | Description |
|---------|------|-------------|
| id | bigint | Identifiant unique |
| session_id | bigint | Référence à la session (FK) |
| student_id | bigint | Référence à l'étudiant |
| test_id | bigint | Référence au test (FK) |
| level | varchar(255) | Niveau testé |
| total_questions | integer | Nombre total de questions |
| correct_answers | integer | Nombre de bonnes réponses |
| score_percentage | double | Pourcentage de réussite |
| passed | boolean | Test réussi ou non |
| objectives_passed | integer | Objectifs réussis |
| objectives_failed | integer | Objectifs échoués |
| time_spent | integer | Temps passé (secondes) |
| test_date | timestamp | Date du test |
| created_at | timestamp | Date de création |
| updated_at | timestamp | Date de mise à jour |

**Statistiques:**
- **Total:** 7 résultats

**Exemples de résultats:**
```
Résultat 1:
- Étudiant: 4 | Test: Maths Débutant
- Questions: 20 | Bonnes réponses: 17
- Score: 85% | Réussi: Oui
- Objectifs: 4 réussis, 0 échoués
- Temps: 1800s (30 min)

Résultat 6:
- Étudiant: 5 | Test: Français Débutant
- Questions: 20 | Bonnes réponses: 9
- Score: 45% | Réussi: Non
- Objectifs: 1 réussi, 3 échoués
- Temps: 1200s (20 min)
```

---

### 🎓 **student_placement_levels** (Niveaux Validés des Étudiants)

**Structure:**
| Colonne | Type | Description |
|---------|------|-------------|
| id | bigint | Identifiant unique |
| student_id | bigint | Référence à l'étudiant |
| subject | varchar(255) | Matière |
| level | varchar(255) | Niveau validé |
| level_display_name | varchar(255) | Nom affiché du niveau |
| placement_date | timestamp | Date de validation |
| session_id | bigint | Référence à la session (FK) |
| is_current | boolean | Niveau actuel ou ancien |
| created_at | timestamp | Date de création |
| updated_at | timestamp | Date de mise à jour |

**Statistiques:**
- **Total:** 0 niveaux validés actuellement
- Cette table se remplit au fur et à mesure que les étudiants complètent leurs tests

---

### 👨‍🏫 **teachers** (Enseignants)

**Structure:**
| Colonne | Type | Description |
|---------|------|-------------|
| id | bigint | Identifiant unique |
| user_id | bigint | Référence à l'utilisateur |
| first_name | varchar(255) | Prénom |
| last_name | varchar(255) | Nom |
| subject | varchar(255) | Matière enseignée |
| grade_level | varchar(255) | Niveau enseigné |
| school | varchar(255) | École |
| created_at | timestamp | Date de création |
| updated_at | timestamp | Date de mise à jour |

**Statistiques:**
- **Total:** 0 enseignants actuellement enregistrés

---

### 🎨 **h5p_test_results** (Résultats Tests H5P)

**Structure:**
| Colonne | Type | Description |
|---------|------|-------------|
| id | bigint | Identifiant unique |
| student_id | bigint | Référence à l'étudiant |
| test_id | varchar(255) | ID du test H5P |
| matiere | varchar(255) | Matière |
| niveau | varchar(255) | Niveau |
| score | integer | Score obtenu |
| max_score | integer | Score maximum |
| percentage | double | Pourcentage |
| tarl_level | varchar(255) | Niveau TARL correspondant |
| answers | text | Réponses (JSON) |
| interaction_data | text | Données d'interaction |
| duration_seconds | integer | Durée en secondes |
| completed_at | timestamp | Date de complétion |
| created_at | timestamp | Date de création |

**Statistiques:**
- **Total:** 0 résultats H5P actuellement

---

### 📚 **teacher_h5p_tests** (Tests H5P des Enseignants)

**Structure:**
| Colonne | Type | Description |
|---------|------|-------------|
| id | bigint | Identifiant unique |
| teacher_id | bigint | Référence à l'enseignant |
| test_id | varchar(255) | ID unique du test |
| titre | varchar(255) | Titre du test |
| titre_ar | varchar(255) | Titre en arabe |
| description | text | Description |
| description_ar | text | Description en arabe |
| matiere | varchar(255) | Matière |
| matiere_ar | varchar(255) | Matière en arabe |
| niveau | varchar(255) | Niveau |
| nombre_questions | integer | Nombre de questions |
| duree_minutes | integer | Durée en minutes |
| passing_score | double | Score de passage |
| h5p_file_path | text | Chemin du fichier H5P |
| h5p_file_name | varchar(255) | Nom du fichier |
| h5p_file_size | bigint | Taille du fichier |
| h5p_content | jsonb | Contenu H5P (JSON) |
| h5p_metadata | jsonb | Métadonnées (JSON) |
| is_published | boolean | Publié ou non |
| is_active | boolean | Actif ou non |
| published_at | timestamp | Date de publication |
| total_attempts | integer | Nombre total de tentatives |
| average_score | double | Score moyen |
| created_at | timestamp | Date de création |
| updated_at | timestamp | Date de mise à jour |

**Statistiques:**
- **Total:** 0 tests H5P créés par les enseignants

---

### 📊 **assessments** (Évaluations Générales)

**Structure:**
| Colonne | Type | Description |
|---------|------|-------------|
| id | bigint | Identifiant unique |
| user_id | bigint | Référence à l'utilisateur |
| subject | varchar(100) | Matière |
| skill_level | varchar(50) | Niveau de compétence |
| assessment_type | varchar(50) | Type d'évaluation |
| score | numeric(5,2) | Score obtenu |
| max_score | numeric(5,2) | Score maximum |
| started_at | timestamp | Début |
| completed_at | timestamp | Fin |
| time_spent | integer | Temps passé (secondes) |
| status | varchar(50) | Statut (IN_PROGRESS, COMPLETED) |
| created_at | timestamp | Date de création |
| updated_at | timestamp | Date de mise à jour |

---

### ❓ **assessment_questions** (Questions d'Évaluation)

**Structure:**
| Colonne | Type | Description |
|---------|------|-------------|
| id | bigint | Identifiant unique |
| assessment_id | bigint | Référence à l'évaluation (FK) |
| question_text | text | Texte de la question |
| question_type | varchar(50) | Type de question |
| options | jsonb | Options (JSON) |
| correct_answer | text | Réponse correcte |
| user_answer | text | Réponse de l'utilisateur |
| score | numeric(5,2) | Score obtenu |
| max_score | numeric(5,2) | Score maximum |
| difficulty_level | varchar(50) | Niveau de difficulté |
| time_spent | integer | Temps passé |
| created_at | timestamp | Date de création |
| updated_at | timestamp | Date de mise à jour |

---

### 🎯 **student_responses** (Réponses des Étudiants)

**Structure:**
| Colonne | Type | Description |
|---------|------|-------------|
| id | bigint | Identifiant unique |
| student_id | bigint | Référence à l'étudiant |
| subject | varchar(50) | Matière |
| level | varchar(10) | Niveau |
| question_number | integer | Numéro de la question |
| is_correct | boolean | Réponse correcte ou non |
| created_at | timestamp | Date de création |
| updated_at | timestamp | Date de mise à jour |

---

### 🎮 **test_sessions** (Sessions de Test Générales)

**Structure:**
| Colonne | Type | Description |
|---------|------|-------------|
| id | bigint | Identifiant unique |
| student_id | bigint | Référence à l'étudiant |
| subject | varchar(255) | Matière |
| starting_level | varchar(255) | Niveau de départ |
| current_level | varchar(255) | Niveau actuel |
| final_level | varchar(255) | Niveau final |
| tests_taken | integer | Nombre de tests passés |
| session_start | timestamp | Début de la session |
| session_end | timestamp | Fin de la session |
| completed | boolean | Session complétée |
| created_at | timestamp | Date de création |
| updated_at | timestamp | Date de mise à jour |

---

### 📈 **test_results** (Résultats de Tests Généraux)

**Structure:**
| Colonne | Type | Description |
|---------|------|-------------|
| id | bigint | Identifiant unique |
| student_id | bigint | Référence à l'étudiant |
| subject | varchar(255) | Matière |
| test_level | varchar(255) | Niveau du test |
| score | double | Score obtenu |
| passed | boolean | Test réussi |
| correct_answers | integer | Bonnes réponses |
| total_questions | integer | Total de questions |
| time_spent | integer | Temps passé |
| test_date | timestamp | Date du test |
| created_at | timestamp | Date de création |
| updated_at | timestamp | Date de mise à jour |

---

### 📊 **student_levels** (Niveaux des Étudiants - Historique)

**Structure:**
| Colonne | Type | Description |
|---------|------|-------------|
| id | bigint | Identifiant unique |
| student_id | bigint | Référence à l'étudiant |
| subject | varchar(255) | Matière |
| level | varchar(255) | Niveau |
| last_updated | timestamp | Dernière mise à jour |
| created_at | timestamp | Date de création |
| updated_at | timestamp | Date de mise à jour |

---

## 🔗 Relations entre les Tables

### Hiérarchie des Tests de Placement
```
placement_tests (Test principal)
    ├── placement_test_objectives (Objectifs pédagogiques)
    │   └── placement_test_questions (Questions par objectif)
    └── placement_test_sessions (Sessions d'étudiants)
        └── placement_test_results (Résultats par session)
            └── student_placement_levels (Niveaux validés)
```

### Relations Clés Étrangères
- `placement_test_objectives.test_id` → `placement_tests.id` (CASCADE DELETE)
- `placement_test_questions.test_id` → `placement_tests.id` (CASCADE DELETE)
- `placement_test_questions.objective_id` → `placement_test_objectives.id` (CASCADE DELETE)
- `placement_test_results.session_id` → `placement_test_sessions.id` (CASCADE DELETE)
- `placement_test_results.test_id` → `placement_tests.id` (CASCADE DELETE)
- `student_placement_levels.session_id` → `placement_test_sessions.id` (SET NULL)

---

## 📊 Statistiques Globales

### Contenu de la Base de Données
- **Tests de placement:** 10
- **Objectifs pédagogiques:** 19
- **Questions:** 55 (principalement pour les maths)
- **Sessions de test:** 10 (3 actives, 7 complétées)
- **Résultats de tests:** 7
- **Niveaux validés:** 0 (en attente de validation)
- **Enseignants:** 0 (à remplir)
- **Tests H5P:** 0 (à créer)

### Matières Disponibles
1. **Mathématiques** (maths)
   - Niveaux: pre_bases, debutant, intermediaire, avance, excellent
   - Questions: 55 (toutes les questions actuelles)
   
2. **Français** (francais)
   - Niveaux: debutant, intermediaire
   - Questions: 0 (à créer)

3. **Arabe** (arabe)
   - Niveaux: debutant
   - Questions: 0 (à créer)

---

## 🎯 Mécanisme de Fonctionnement

### 1. Processus de Test de Placement

1. **Démarrage de la session**
   - Création d'une entrée dans `placement_test_sessions`
   - Définition du `student_id`, `subject`, et `starting_level`
   - Statut: `active`

2. **Passage du test**
   - L'étudiant répond aux questions du test
   - Enregistrement des réponses et calcul du score

3. **Enregistrement du résultat**
   - Création d'une entrée dans `placement_test_results`
   - Score, pourcentage, objectifs réussis/échoués

4. **Détermination du niveau suivant**
   - Si score ≥ 70% → Niveau supérieur
   - Si score < 70% → Niveau inférieur ou maintien
   - Mise à jour de `current_level` dans la session

5. **Validation du niveau final**
   - Quand la session est `completed`
   - Enregistrement dans `student_placement_levels`
   - `is_current = true` pour le niveau validé

### 2. Structure des Questions

Chaque question contient:
- **question_text:** Le texte de la question
- **question_type:** Type (multiple_choice, open, etc.)
- **options:** Options de réponse en format JSON
- **correct_answer:** La bonne réponse
- **explanation:** Explication de la réponse (optionnel)
- **difficulty_level:** Niveau de difficulté
- **time_limit_seconds:** Temps limite (60s par défaut)
- **points:** Points attribués (1.0 par défaut)

### 3. Calcul des Scores

- **Score par question:** 1 point par défaut
- **Score total:** Somme des points obtenus
- **Pourcentage:** (Score obtenu / Score maximum) × 100
- **Seuil de réussite:** 70% par défaut
- **Validation des objectifs:** Chaque objectif doit être réussi à ≥70%

---

## 🔧 Triggers et Fonctions

### Triggers de Mise à Jour Automatique

Toutes les tables principales ont un trigger `update_<table>_updated_at` qui met automatiquement à jour le champ `updated_at` lors d'une modification:

- `update_assessments_updated_at`
- `update_placement_tests_updated_at`
- `update_placement_test_objectives_updated_at`
- `update_placement_test_questions_updated_at`
- `update_placement_test_sessions_updated_at`
- `update_placement_test_results_updated_at`
- `update_student_placement_levels_updated_at`
- `update_assessment_questions_updated_at`
- `update_student_levels_updated_at`
- `update_test_sessions_updated_at`
- `update_test_results_updated_at`

**Fonction utilisée:**
```sql
CREATE OR REPLACE FUNCTION update_updated_at_column()
RETURNS TRIGGER AS $$
BEGIN
    NEW.updated_at = CURRENT_TIMESTAMP;
    RETURN NEW;
END;
$$ language 'plpgsql';
```

---

## 📌 Index et Optimisations

### Index Principaux

**placement_tests:**
- `idx_placement_tests_subject` (subject)
- `idx_placement_tests_level` (level)
- `idx_placement_tests_active` (is_active)

**placement_test_sessions:**
- `idx_placement_test_sessions_student_id` (student_id)
- `idx_placement_test_sessions_subject` (subject)
- `idx_placement_test_sessions_status` (session_status)

**placement_test_results:**
- `idx_placement_test_results_session_id` (session_id)
- `idx_placement_test_results_student_id` (student_id)
- `idx_placement_test_results_test_id` (test_id)

**student_placement_levels:**
- `idx_student_placement_levels_student_id` (student_id)
- `idx_student_placement_levels_subject` (subject)
- `idx_student_placement_levels_current` (is_current)

Ces index optimisent les requêtes fréquentes sur ces champs.

---

## 🚀 Points d'Amélioration

### 1. Compléter les Questions
- ✅ Maths: 55 questions (OK)
- ⚠️ Français: 0 questions (À créer)
- ⚠️ Arabe: 0 questions (À créer)

### 2. Remplir les Données Enseignants
- La table `teachers` est vide
- À synchroniser avec la base de données auth

### 3. Données H5P
- Aucun test H5P créé actuellement
- Système en place mais non utilisé

### 4. Validation des Niveaux
- Aucun niveau validé dans `student_placement_levels`
- Les sessions doivent être complétées pour valider les niveaux

---

## 📝 Exemples de Requêtes Utiles

### Obtenir tous les tests d'une matière
```sql
SELECT * FROM placement_tests 
WHERE subject = 'maths' AND is_active = true
ORDER BY level;
```

### Obtenir les questions d'un test spécifique
```sql
SELECT ptq.*, pto.title as objective_title
FROM placement_test_questions ptq
JOIN placement_test_objectives pto ON ptq.objective_id = pto.id
WHERE ptq.test_id = 2
ORDER BY ptq.question_number;
```

### Obtenir les sessions actives d'un étudiant
```sql
SELECT * FROM placement_test_sessions
WHERE student_id = 1 AND session_status = 'active';
```

### Obtenir le niveau actuel d'un étudiant dans une matière
```sql
SELECT * FROM student_placement_levels
WHERE student_id = 1 AND subject = 'maths' AND is_current = true;
```

### Statistiques de réussite par matière
```sql
SELECT 
    subject,
    COUNT(*) as total_tests,
    SUM(CASE WHEN passed THEN 1 ELSE 0 END) as passed_tests,
    AVG(score_percentage) as avg_score
FROM placement_test_results ptr
JOIN placement_test_sessions pts ON ptr.session_id = pts.id
GROUP BY subject;
```

---

## 🔒 Sécurité

### Configuration Actuelle
- **Password:** SecureP@ssw0rd2023
- **Connexion:** localhost uniquement
- **SSL:** Non configuré

### Recommandations
1. ✅ Utiliser SSL pour les connexions en production
2. ✅ Changer le mot de passe par défaut
3. ✅ Limiter les accès réseau
4. ✅ Implémenter des sauvegardes régulières
5. ✅ Utiliser des comptes avec des privilèges limités pour les applications

---

## 📅 Historique

- **2025-10-10:** Ajout de données de test pour les sessions et résultats
- **2025-10-03:** Début des premiers tests étudiants
- **Date initiale:** Création de la base de données et des tables

---

## 🎉 Conclusion

La base de données **`tarl_assessments`** est bien structurée avec :

✅ **Points forts:**
- Structure relationnelle claire et normalisée
- Système de placement tests complet
- Triggers automatiques pour la traçabilité
- Index bien placés pour les performances
- Support multi-matières et multi-niveaux
- Intégration H5P prête

⚠️ **À améliorer:**
- Compléter les questions pour Français et Arabe
- Remplir la table des enseignants
- Valider les niveaux des étudiants
- Créer des tests H5P

🎯 **Prochaines étapes:**
1. Créer les questions pour Français (20-25 questions)
2. Créer les questions pour Arabe (20 questions)
3. Synchroniser les données enseignants
4. Tester le processus complet de placement
5. Valider les niveaux des étudiants existants

---

**Document créé le:** 12 octobre 2025  
**Par:** Exploration automatique de la base de données  
**Version:** 1.0

