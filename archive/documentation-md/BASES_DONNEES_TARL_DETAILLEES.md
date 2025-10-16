# 🗄️ BASES DE DONNÉES PLATEFORME TARL - DOCUMENTATION DÉTAILLÉE

## Vue Complète de toutes les Tables et Contenus

**Date de création :** 14 Octobre 2025  
**Version :** 1.0  
**SGBD :** PostgreSQL 15  

---

## 📋 TABLE DES MATIÈRES

1. [Vue d'ensemble](#vue-densemble)
2. [Base de données: tarl_users](#1-base-de-données-tarl_users)
3. [Base de données: tarl_assessments](#2-base-de-données-tarl_assessments)
4. [Base de données: tarl_placement_tests](#3-base-de-données-tarl_placement_tests)
5. [Base de données: tarl_ai](#4-base-de-données-tarl_ai)
6. [Base de données: tarl_content](#5-base-de-données-tarl_content)
7. [Base de données: tarl_analytics](#6-base-de-données-tarl_analytics)
8. [Relations inter-bases](#7-relations-inter-bases)
9. [Statistiques globales](#8-statistiques-globales)

---

## VUE D'ENSEMBLE

### Architecture Base de Données

```
┌─────────────────────────────────────────────────────────────┐
│               POSTGRESQL 15 (Port 5433)                     │
├─────────────────────────────────────────────────────────────┤
│                                                             │
│  ┌────────────────┐  ┌────────────────┐  ┌──────────────┐ │
│  │  tarl_users    │  │tarl_assessments│  │tarl_placement│ │
│  │  (8 tables)    │  │  (5 tables)    │  │  (6 tables)  │ │
│  └────────────────┘  └────────────────┘  └──────────────┘ │
│                                                             │
│  ┌────────────────┐  ┌────────────────┐  ┌──────────────┐ │
│  │   tarl_ai      │  │  tarl_content  │  │tarl_analytics│ │
│  │  (2 tables)    │  │  (1 table)     │  │  (2 tables)  │ │
│  └────────────────┘  └────────────────┘  └──────────────┘ │
│                                                             │
│                   Total: 24 tables                          │
└─────────────────────────────────────────────────────────────┘
```

### Récapitulatif

| Base de données | Tables | Rôle principal |
|----------------|--------|----------------|
| **tarl_users** | 8 | Authentification, profils utilisateurs |
| **tarl_assessments** | 5 | Évaluations générales |
| **tarl_placement_tests** | 6 | Tests de positionnement TARL |
| **tarl_ai** | 2 | Intelligence artificielle, parcours |
| **tarl_content** | 1 | Contenus pédagogiques |
| **tarl_analytics** | 2 | Statistiques et rapports |
| **TOTAL** | **24** | **Système complet** |

---

## 1. BASE DE DONNÉES: tarl_users

**Rôle :** Gestion des utilisateurs, authentification et profils  
**Port service :** 8081 (Auth Service)  
**Tables :** 8

### 1.1 Table: users

**Description :** Table principale d'authentification pour tous les utilisateurs

| Colonne | Type | Description | Contrainte |
|---------|------|-------------|------------|
| `id` | BIGSERIAL | Identifiant unique | PRIMARY KEY |
| `email` | VARCHAR(255) | Email de connexion | UNIQUE, NOT NULL |
| `password` | VARCHAR(255) | Mot de passe | NOT NULL |
| `role` | VARCHAR(50) | Rôle utilisateur | NOT NULL, CHECK |
| `is_active` | BOOLEAN | Compte actif | DEFAULT true |
| `failed_login_attempts` | INTEGER | Tentatives échouées | DEFAULT 0 |
| `locked_until` | TIMESTAMP | Verrouillage temporaire | NULLABLE |
| `last_login` | TIMESTAMP | Dernière connexion | NULLABLE |
| `created_at` | TIMESTAMP | Date création | DEFAULT NOW() |
| `updated_at` | TIMESTAMP | Dernière MAJ | DEFAULT NOW() |

**Valeurs rôle :** `'STUDENT'`, `'TEACHER'`, `'ADMIN'`, `'DIRECTOR'`

**Index :**
- `idx_users_email` sur `email`
- `idx_users_role` sur `role`
- `idx_users_is_active` sur `is_active`
- `idx_users_last_login` sur `last_login`

**Données de test :**
```sql
-- Admin principal
email: elbouhaliadmin@tarl.ma
role: ADMIN
```

---

### 1.2 Table: students

**Description :** Informations détaillées des élèves

| Colonne | Type | Description | Contrainte |
|---------|------|-------------|------------|
| `id` | BIGSERIAL | Identifiant unique | PRIMARY KEY |
| `user_id` | BIGINT | Référence à users | FK UNIQUE |
| `first_name` | VARCHAR(100) | Prénom | NOT NULL |
| `last_name` | VARCHAR(100) | Nom de famille | NOT NULL |
| `date_of_birth` | DATE | Date de naissance | NULLABLE |
| `class_level` | VARCHAR(10) | Niveau scolaire | NOT NULL, CHECK |
| `school` | VARCHAR(255) | École | DEFAULT 'École TARL' |
| `parent_phone` | VARCHAR(20) | Téléphone parent | NULLABLE |
| `parent_email` | VARCHAR(255) | Email parent | NULLABLE |
| `parent_name` | VARCHAR(200) | Nom parent/tuteur | NULLABLE |
| `address` | TEXT | Adresse | NULLABLE |
| `emergency_contact` | VARCHAR(20) | Contact urgence | NULLABLE |
| `medical_info` | TEXT | Infos médicales | NULLABLE |
| `enrollment_date` | DATE | Date d'inscription | DEFAULT CURRENT_DATE |
| `status` | VARCHAR(20) | Statut élève | CHECK |
| `created_at` | TIMESTAMP | Date création | DEFAULT NOW() |
| `updated_at` | TIMESTAMP | Dernière MAJ | DEFAULT NOW() |

**Valeurs class_level :** `'CE1'`, `'CE2'`, `'CE3'`, `'CE4'`, `'CE5'`, `'CE6'`  
**Valeurs status :** `'ACTIVE'`, `'INACTIVE'`, `'SUSPENDED'`, `'GRADUATED'`

**Index :**
- `idx_students_user_id` sur `user_id`
- `idx_students_class_level` sur `class_level`
- `idx_students_school` sur `school`
- `idx_students_status` sur `status`

**Relation :** `user_id` → `users(id)` ON DELETE CASCADE

---

### 1.3 Table: teachers

**Description :** Informations des enseignants

| Colonne | Type | Description | Contrainte |
|---------|------|-------------|------------|
| `id` | BIGSERIAL | Identifiant unique | PRIMARY KEY |
| `user_id` | BIGINT | Référence à users | FK UNIQUE |
| `first_name` | VARCHAR(100) | Prénom | NOT NULL |
| `last_name` | VARCHAR(100) | Nom de famille | NOT NULL |
| `subject` | VARCHAR(100) | Matière enseignée | NOT NULL |
| `school` | VARCHAR(255) | École | DEFAULT 'École TARL' |
| `phone` | VARCHAR(20) | Téléphone | NULLABLE |
| `email_secondary` | VARCHAR(255) | Email secondaire | NULLABLE |
| `experience_years` | INTEGER | Années d'expérience | DEFAULT 0 |
| `qualifications` | TEXT | Qualifications | NULLABLE |
| `specializations` | TEXT[] | Spécialisations | ARRAY |
| `hire_date` | DATE | Date d'embauche | DEFAULT CURRENT_DATE |
| `salary_grade` | VARCHAR(20) | Échelon salarial | NULLABLE |
| `status` | VARCHAR(20) | Statut | CHECK |
| `created_at` | TIMESTAMP | Date création | DEFAULT NOW() |
| `updated_at` | TIMESTAMP | Dernière MAJ | DEFAULT NOW() |

**Valeurs status :** `'ACTIVE'`, `'INACTIVE'`, `'ON_LEAVE'`, `'TERMINATED'`

**Index :**
- `idx_teachers_user_id` sur `user_id`
- `idx_teachers_subject` sur `subject`
- `idx_teachers_school` sur `school`
- `idx_teachers_status` sur `status`

---

### 1.4 Table: admins

**Description :** Informations des administrateurs système

| Colonne | Type | Description | Contrainte |
|---------|------|-------------|------------|
| `id` | BIGSERIAL | Identifiant unique | PRIMARY KEY |
| `user_id` | BIGINT | Référence à users | FK UNIQUE |
| `first_name` | VARCHAR(100) | Prénom | NOT NULL |
| `last_name` | VARCHAR(100) | Nom de famille | NOT NULL |
| `department` | VARCHAR(100) | Département | NULLABLE |
| `permissions` | TEXT[] | Permissions spéciales | ARRAY |
| `access_level` | VARCHAR(20) | Niveau d'accès | CHECK |
| `last_access` | TIMESTAMP | Dernier accès | NULLABLE |
| `created_at` | TIMESTAMP | Date création | DEFAULT NOW() |
| `updated_at` | TIMESTAMP | Dernière MAJ | DEFAULT NOW() |

**Valeurs access_level :** `'STANDARD'`, `'ELEVATED'`, `'SUPER'`

---

### 1.5 Table: directors

**Description :** Informations des directeurs d'établissement

| Colonne | Type | Description | Contrainte |
|---------|------|-------------|------------|
| `id` | BIGSERIAL | Identifiant unique | PRIMARY KEY |
| `user_id` | BIGINT | Référence à users | FK UNIQUE |
| `first_name` | VARCHAR(100) | Prénom | NOT NULL |
| `last_name` | VARCHAR(100) | Nom de famille | NOT NULL |
| `school` | VARCHAR(255) | École dirigée | NOT NULL |
| `phone` | VARCHAR(20) | Téléphone | NULLABLE |
| `email_secondary` | VARCHAR(255) | Email secondaire | NULLABLE |
| `experience_years` | INTEGER | Années d'expérience | DEFAULT 0 |
| `qualifications` | TEXT | Qualifications | NULLABLE |
| `appointment_date` | DATE | Date nomination | DEFAULT CURRENT_DATE |
| `status` | VARCHAR(20) | Statut | CHECK |
| `created_at` | TIMESTAMP | Date création | DEFAULT NOW() |
| `updated_at` | TIMESTAMP | Dernière MAJ | DEFAULT NOW() |

**Valeurs status :** `'ACTIVE'`, `'INACTIVE'`, `'RETIRED'`

---

### 1.6 Table: system_logs

**Description :** Journal des événements système

| Colonne | Type | Description | Contrainte |
|---------|------|-------------|------------|
| `id` | BIGSERIAL | Identifiant unique | PRIMARY KEY |
| `user_id` | BIGINT | Utilisateur concerné | FK NULLABLE |
| `level` | VARCHAR(20) | Niveau de log | NOT NULL, CHECK |
| `service` | VARCHAR(50) | Service émetteur | NOT NULL |
| `action` | VARCHAR(100) | Action effectuée | NOT NULL |
| `message` | TEXT | Message détaillé | NOT NULL |
| `ip_address` | INET | Adresse IP | NULLABLE |
| `user_agent` | TEXT | User agent | NULLABLE |
| `session_id` | VARCHAR(255) | ID de session | NULLABLE |
| `metadata` | JSONB | Métadonnées JSON | NULLABLE |
| `timestamp` | TIMESTAMP | Horodatage | DEFAULT NOW() |
| `created_at` | TIMESTAMP | Date création | DEFAULT NOW() |

**Valeurs level :** `'DEBUG'`, `'INFO'`, `'WARN'`, `'ERROR'`, `'FATAL'`

**Index :**
- `idx_system_logs_user_id` sur `user_id`
- `idx_system_logs_level` sur `level`
- `idx_system_logs_service` sur `service`
- `idx_system_logs_timestamp` sur `timestamp`
- `idx_system_logs_action` sur `action`

---

### 1.7 Table: user_sessions

**Description :** Gestion des sessions utilisateur (JWT)

| Colonne | Type | Description | Contrainte |
|---------|------|-------------|------------|
| `id` | BIGSERIAL | Identifiant unique | PRIMARY KEY |
| `user_id` | BIGINT | Utilisateur | FK NOT NULL |
| `session_token` | VARCHAR(500) | Access token | UNIQUE NOT NULL |
| `refresh_token` | VARCHAR(500) | Refresh token | NULLABLE |
| `ip_address` | INET | Adresse IP | NULLABLE |
| `user_agent` | TEXT | User agent | NULLABLE |
| `device_info` | JSONB | Infos appareil | NULLABLE |
| `login_time` | TIMESTAMP | Heure connexion | DEFAULT NOW() |
| `last_activity` | TIMESTAMP | Dernière activité | DEFAULT NOW() |
| `expires_at` | TIMESTAMP | Expiration | NOT NULL |
| `is_active` | BOOLEAN | Session active | DEFAULT true |
| `logout_time` | TIMESTAMP | Heure déconnexion | NULLABLE |

**Index :**
- `idx_user_sessions_user_id` sur `user_id`
- `idx_user_sessions_token` sur `session_token`
- `idx_user_sessions_is_active` sur `is_active`
- `idx_user_sessions_expires_at` sur `expires_at`

---

### 1.8 Table: user_preferences

**Description :** Préférences utilisateur

| Colonne | Type | Description | Contrainte |
|---------|------|-------------|------------|
| `id` | BIGSERIAL | Identifiant unique | PRIMARY KEY |
| `user_id` | BIGINT | Utilisateur | FK NOT NULL |
| `language` | VARCHAR(10) | Langue interface | DEFAULT 'fr' |
| `timezone` | VARCHAR(50) | Fuseau horaire | DEFAULT 'Africa/Casablanca' |
| `theme` | VARCHAR(20) | Thème UI | DEFAULT 'light' |
| `notifications` | JSONB | Config notifications | DEFAULT '{}' |
| `privacy_settings` | JSONB | Paramètres vie privée | DEFAULT '{}' |
| `created_at` | TIMESTAMP | Date création | DEFAULT NOW() |
| `updated_at` | TIMESTAMP | Dernière MAJ | DEFAULT NOW() |

---

## 2. BASE DE DONNÉES: tarl_assessments

**Rôle :** Évaluations et tests généraux  
**Port service :** 8082 (Assessment Service)  
**Tables :** 5

### 2.1 Table: student_levels

**Description :** Niveaux actuels des élèves par matière

| Colonne | Type | Description | Contrainte |
|---------|------|-------------|------------|
| `id` | BIGSERIAL | Identifiant unique | PRIMARY KEY |
| `student_id` | BIGINT | ID élève | NOT NULL |
| `subject` | VARCHAR(50) | Matière | NOT NULL |
| `level` | VARCHAR(10) | Niveau validé | NOT NULL |
| `last_updated` | TIMESTAMP | Dernière MAJ | DEFAULT NOW() |
| `created_at` | TIMESTAMP | Date création | DEFAULT NOW() |
| `updated_at` | TIMESTAMP | Dernière MAJ | DEFAULT NOW() |

**Valeurs subject :** `'maths'`, `'arabe'`, `'français'`  
**Valeurs level :** `'CE1'`, `'CE2'`, `'CE3'`, `'CE4'`, `'CE5'`, `'CE6'`

**Index :**
- `idx_student_levels_student_id` sur `student_id`
- `idx_student_levels_subject` sur `subject`

---

### 2.2 Table: test_results

**Description :** Résultats des tests passés

| Colonne | Type | Description | Contrainte |
|---------|------|-------------|------------|
| `id` | BIGSERIAL | Identifiant unique | PRIMARY KEY |
| `student_id` | BIGINT | ID élève | NOT NULL |
| `subject` | VARCHAR(50) | Matière testée | NOT NULL |
| `test_level` | VARCHAR(10) | Niveau du test | NOT NULL |
| `score` | DECIMAL(5,2) | Score en % | NULLABLE |
| `passed` | BOOLEAN | Test réussi? | NULLABLE |
| `correct_answers` | INTEGER | Réponses correctes | NULLABLE |
| `total_questions` | INTEGER | Total questions | NULLABLE |
| `time_spent` | INTEGER | Temps en secondes | NULLABLE |
| `test_date` | TIMESTAMP | Date du test | DEFAULT NOW() |
| `created_at` | TIMESTAMP | Date création | DEFAULT NOW() |
| `updated_at` | TIMESTAMP | Dernière MAJ | DEFAULT NOW() |

**Logique :** `passed = true` si `score >= 70%`

**Index :**
- `idx_test_results_student_id` sur `student_id`
- `idx_test_results_subject` sur `subject`

---

### 2.3 Table: test_sessions

**Description :** Sessions de test adaptatives

| Colonne | Type | Description | Contrainte |
|---------|------|-------------|------------|
| `id` | BIGSERIAL | Identifiant unique | PRIMARY KEY |
| `student_id` | BIGINT | ID élève | NOT NULL |
| `subject` | VARCHAR(50) | Matière | NOT NULL |
| `starting_level` | VARCHAR(10) | Niveau départ | NOT NULL |
| `current_level` | VARCHAR(10) | Niveau en cours | NULLABLE |
| `final_level` | VARCHAR(10) | Niveau final | NULLABLE |
| `tests_taken` | INTEGER | Tests passés | DEFAULT 0 |
| `session_start` | TIMESTAMP | Début session | DEFAULT NOW() |
| `session_end` | TIMESTAMP | Fin session | NULLABLE |
| `completed` | BOOLEAN | Session terminée | DEFAULT false |
| `created_at` | TIMESTAMP | Date création | DEFAULT NOW() |
| `updated_at` | TIMESTAMP | Dernière MAJ | DEFAULT NOW() |

**Index :**
- `idx_test_sessions_student_id` sur `student_id`
- `idx_test_sessions_subject` sur `subject`
- `idx_test_sessions_completed` sur `completed`

---

### 2.4 Table: assessments

**Description :** Évaluations générales (compatibilité)

| Colonne | Type | Description | Contrainte |
|---------|------|-------------|------------|
| `id` | BIGSERIAL | Identifiant unique | PRIMARY KEY |
| `user_id` | BIGINT | ID utilisateur | NOT NULL |
| `subject` | VARCHAR(100) | Matière | NOT NULL |
| `skill_level` | VARCHAR(50) | Niveau compétence | NOT NULL |
| `assessment_type` | VARCHAR(50) | Type d'évaluation | NOT NULL |
| `score` | DECIMAL(5,2) | Score obtenu | NULLABLE |
| `max_score` | DECIMAL(5,2) | Score maximum | NULLABLE |
| `started_at` | TIMESTAMP | Début évaluation | DEFAULT NOW() |
| `completed_at` | TIMESTAMP | Fin évaluation | NULLABLE |
| `time_spent` | INTEGER | Temps en secondes | NULLABLE |
| `status` | VARCHAR(50) | Statut | DEFAULT 'IN_PROGRESS' |
| `created_at` | TIMESTAMP | Date création | DEFAULT NOW() |
| `updated_at` | TIMESTAMP | Dernière MAJ | DEFAULT NOW() |

**Index :**
- `idx_assessments_user_id` sur `user_id`
- `idx_assessments_subject` sur `subject`
- `idx_assessments_skill_level` sur `skill_level`
- `idx_assessments_status` sur `status`

---

### 2.5 Table: assessment_questions

**Description :** Questions des évaluations

| Colonne | Type | Description | Contrainte |
|---------|------|-------------|------------|
| `id` | BIGSERIAL | Identifiant unique | PRIMARY KEY |
| `assessment_id` | BIGINT | ID évaluation | FK NOT NULL |
| `question_text` | TEXT | Texte de la question | NOT NULL |
| `question_type` | VARCHAR(50) | Type de question | NOT NULL |
| `options` | JSONB | Options QCM | NULLABLE |
| `correct_answer` | TEXT | Réponse correcte | NULLABLE |
| `user_answer` | TEXT | Réponse de l'élève | NULLABLE |
| `score` | DECIMAL(5,2) | Points obtenus | NULLABLE |
| `max_score` | DECIMAL(5,2) | Points max | DEFAULT 1.00 |
| `difficulty_level` | VARCHAR(50) | Difficulté | NULLABLE |
| `time_spent` | INTEGER | Temps en secondes | NULLABLE |
| `created_at` | TIMESTAMP | Date création | DEFAULT NOW() |
| `updated_at` | TIMESTAMP | Dernière MAJ | DEFAULT NOW() |

**Valeurs question_type :** `'MULTIPLE_CHOICE'`, `'OPEN_ENDED'`, etc.

**Relation :** `assessment_id` → `assessments(id)` ON DELETE CASCADE

**Index :** `idx_assessment_questions_assessment_id` sur `assessment_id`

---

## 3. BASE DE DONNÉES: tarl_placement_tests

**Rôle :** Tests de positionnement TARL (adaptatifs)  
**Port service :** 8082 (Assessment Service)  
**Tables :** 6

### 3.1 Table: placement_tests

**Description :** Configuration des tests de positionnement

| Colonne | Type | Description | Contrainte |
|---------|------|-------------|------------|
| `id` | BIGSERIAL | Identifiant unique | PRIMARY KEY |
| `subject` | VARCHAR(50) | Matière | NOT NULL |
| `level` | VARCHAR(20) | Niveau TARL | NOT NULL |
| `level_display_name` | VARCHAR(50) | Nom affiché | NOT NULL |
| `description` | TEXT | Description | NULLABLE |
| `duration_minutes` | INTEGER | Durée conseillée | NOT NULL |
| `max_questions` | INTEGER | Nombre max questions | NOT NULL |
| `passing_threshold` | DECIMAL(5,2) | Seuil de réussite | DEFAULT 70.00 |
| `objectives_count` | INTEGER | Nombre objectifs | NOT NULL |
| `is_active` | BOOLEAN | Test actif | DEFAULT true |
| `created_at` | TIMESTAMP | Date création | DEFAULT NOW() |
| `updated_at` | TIMESTAMP | Dernière MAJ | DEFAULT NOW() |

**Valeurs level :** `'pre_bases'`, `'debutant'`, `'intermediaire'`, `'avance'`, `'excellent'`

**Données initiales :**
```sql
-- 5 tests maths
('maths', 'pre_bases', 'Pré-bases', ..., 15, 8, 3)
('maths', 'debutant', 'Débutant', ..., 20, 10, 4)
('maths', 'intermediaire', 'Intermédiaire', ..., 20, 12, 4)
('maths', 'avance', 'Avancé', ..., 25, 15, 5)
('maths', 'excellent', 'Excellent', ..., 25, 10, 3)
```

**Index :**
- `idx_placement_tests_subject` sur `subject`
- `idx_placement_tests_level` sur `level`
- `idx_placement_tests_active` sur `is_active`

---

### 3.2 Table: placement_test_objectives

**Description :** Objectifs pédagogiques par test

| Colonne | Type | Description | Contrainte |
|---------|------|-------------|------------|
| `id` | BIGSERIAL | Identifiant unique | PRIMARY KEY |
| `test_id` | BIGINT | ID test | FK NOT NULL |
| `objective_number` | INTEGER | Numéro objectif | NOT NULL |
| `title` | VARCHAR(255) | Titre | NOT NULL |
| `description` | TEXT | Description détaillée | NULLABLE |
| `questions_count` | INTEGER | Nb questions | NOT NULL |
| `passing_threshold` | DECIMAL(5,2) | Seuil réussite | DEFAULT 70.00 |
| `created_at` | TIMESTAMP | Date création | DEFAULT NOW() |
| `updated_at` | TIMESTAMP | Dernière MAJ | DEFAULT NOW() |

**Relation :** `test_id` → `placement_tests(id)` ON DELETE CASCADE

**Exemples d'objectifs (Pré-bases) :**
1. "Reconnaître et lire les chiffres de 1 à 9"
2. "Compter et comparer de petites quantités (≤ 10)"
3. "Résoudre des additions et soustractions simples"

**Index :** `idx_placement_test_objectives_test_id` sur `test_id`

---

### 3.3 Table: placement_test_questions

**Description :** Questions des tests de positionnement

| Colonne | Type | Description | Contrainte |
|---------|------|-------------|------------|
| `id` | BIGSERIAL | Identifiant unique | PRIMARY KEY |
| `test_id` | BIGINT | ID test | FK NOT NULL |
| `objective_id` | BIGINT | ID objectif | FK NOT NULL |
| `question_number` | INTEGER | Numéro dans objectif | NOT NULL |
| `question_text` | TEXT | Texte question | NOT NULL |
| `question_type` | VARCHAR(50) | Type de question | NOT NULL |
| `options` | JSONB | Options (QCM) | NULLABLE |
| `correct_answer` | TEXT | Réponse correcte | NOT NULL |
| `explanation` | TEXT | Explication | NULLABLE |
| `difficulty_level` | VARCHAR(20) | Difficulté | DEFAULT 'medium' |
| `time_limit_seconds` | INTEGER | Temps limite | DEFAULT 60 |
| `points` | DECIMAL(5,2) | Points | DEFAULT 1.00 |
| `created_at` | TIMESTAMP | Date création | DEFAULT NOW() |
| `updated_at` | TIMESTAMP | Dernière MAJ | DEFAULT NOW() |

**Valeurs question_type :** `'multiple_choice'`, `'open_ended'`, `'calculation'`  
**Valeurs difficulty_level :** `'easy'`, `'medium'`, `'hard'`

**Relations :**
- `test_id` → `placement_tests(id)` ON DELETE CASCADE
- `objective_id` → `placement_test_objectives(id)` ON DELETE CASCADE

**Index :**
- `idx_placement_test_questions_test_id` sur `test_id`
- `idx_placement_test_questions_objective_id` sur `objective_id`

---

### 3.4 Table: placement_test_sessions

**Description :** Sessions de test adaptatif

| Colonne | Type | Description | Contrainte |
|---------|------|-------------|------------|
| `id` | BIGSERIAL | Identifiant unique | PRIMARY KEY |
| `student_id` | BIGINT | ID élève | NOT NULL |
| `subject` | VARCHAR(50) | Matière | NOT NULL |
| `starting_level` | VARCHAR(20) | Niveau départ | NOT NULL |
| `current_level` | VARCHAR(20) | Niveau en cours | NULLABLE |
| `final_level` | VARCHAR(20) | Niveau final | NULLABLE |
| `session_status` | VARCHAR(20) | Statut | DEFAULT 'active' |
| `tests_completed` | INTEGER | Tests complétés | DEFAULT 0 |
| `total_time_spent` | INTEGER | Temps total (s) | DEFAULT 0 |
| `session_start` | TIMESTAMP | Début session | DEFAULT NOW() |
| `session_end` | TIMESTAMP | Fin session | NULLABLE |
| `created_at` | TIMESTAMP | Date création | DEFAULT NOW() |
| `updated_at` | TIMESTAMP | Dernière MAJ | DEFAULT NOW() |

**Valeurs session_status :** `'active'`, `'completed'`, `'abandoned'`

**Index :**
- `idx_placement_test_sessions_student_id` sur `student_id`
- `idx_placement_test_sessions_subject` sur `subject`
- `idx_placement_test_sessions_status` sur `session_status`

---

### 3.5 Table: placement_test_results

**Description :** Résultats des tests de positionnement

| Colonne | Type | Description | Contrainte |
|---------|------|-------------|------------|
| `id` | BIGSERIAL | Identifiant unique | PRIMARY KEY |
| `session_id` | BIGINT | ID session | FK NOT NULL |
| `student_id` | BIGINT | ID élève | NOT NULL |
| `test_id` | BIGINT | ID test | FK NOT NULL |
| `level` | VARCHAR(20) | Niveau testé | NOT NULL |
| `total_questions` | INTEGER | Total questions | NOT NULL |
| `correct_answers` | INTEGER | Réponses correctes | NOT NULL |
| `score_percentage` | DECIMAL(5,2) | Score en % | NOT NULL |
| `passed` | BOOLEAN | Test réussi | NOT NULL |
| `objectives_passed` | INTEGER | Objectifs réussis | NOT NULL |
| `objectives_failed` | INTEGER | Objectifs échoués | NOT NULL |
| `time_spent` | INTEGER | Temps (secondes) | NOT NULL |
| `test_date` | TIMESTAMP | Date du test | DEFAULT NOW() |
| `created_at` | TIMESTAMP | Date création | DEFAULT NOW() |
| `updated_at` | TIMESTAMP | Dernière MAJ | DEFAULT NOW() |

**Relations :**
- `session_id` → `placement_test_sessions(id)` ON DELETE CASCADE
- `test_id` → `placement_tests(id)` ON DELETE CASCADE

**Index :**
- `idx_placement_test_results_student_id` sur `student_id`
- `idx_placement_test_results_session_id` sur `session_id`
- `idx_placement_test_results_test_id` sur `test_id`

---

### 3.6 Table: student_placement_levels

**Description :** Niveaux TARL validés des élèves

| Colonne | Type | Description | Contrainte |
|---------|------|-------------|------------|
| `id` | BIGSERIAL | Identifiant unique | PRIMARY KEY |
| `student_id` | BIGINT | ID élève | NOT NULL |
| `subject` | VARCHAR(50) | Matière | NOT NULL |
| `level` | VARCHAR(20) | Niveau validé | NOT NULL |
| `level_display_name` | VARCHAR(50) | Nom affiché | NOT NULL |
| `placement_date` | TIMESTAMP | Date placement | DEFAULT NOW() |
| `session_id` | BIGINT | ID session | FK NULLABLE |
| `is_current` | BOOLEAN | Niveau actuel | DEFAULT true |
| `created_at` | TIMESTAMP | Date création | DEFAULT NOW() |
| `updated_at` | TIMESTAMP | Dernière MAJ | DEFAULT NOW() |

**Relation :** `session_id` → `placement_test_sessions(id)` ON DELETE SET NULL

**Index :**
- `idx_student_placement_levels_student_id` sur `student_id`
- `idx_student_placement_levels_subject` sur `subject`
- `idx_student_placement_levels_current` sur `is_current`

---

## 4. BASE DE DONNÉES: tarl_ai

**Rôle :** Intelligence artificielle et parcours d'apprentissage  
**Port service :** 8083 (AI Service)  
**Tables :** 2

### 4.1 Table: learning_paths

**Description :** Parcours d'apprentissage personnalisés

| Colonne | Type | Description | Contrainte |
|---------|------|-------------|------------|
| `id` | BIGSERIAL | Identifiant unique | PRIMARY KEY |
| `user_id` | BIGINT | ID utilisateur | NOT NULL |
| `subject` | VARCHAR(100) | Matière | NOT NULL |
| `current_level` | VARCHAR(50) | Niveau actuel | NOT NULL |
| `target_level` | VARCHAR(50) | Niveau cible | NOT NULL |
| `created_at` | TIMESTAMP | Date création | DEFAULT NOW() |
| `updated_at` | TIMESTAMP | Dernière MAJ | DEFAULT NOW() |

**Exemples de niveaux :** `'BEGINNER'`, `'INTERMEDIATE'`, `'ADVANCED'`

**Index :**
- `idx_learning_paths_user_id` sur `user_id`
- `idx_learning_paths_subject` sur `subject`

**Données de test :**
```sql
(1, 'Mathematics', 'BEGINNER', 'INTERMEDIATE')
(2, 'Reading', 'BEGINNER', 'ADVANCED')
```

---

### 4.2 Table: path_steps

**Description :** Étapes des parcours d'apprentissage

| Colonne | Type | Description | Contrainte |
|---------|------|-------------|------------|
| `id` | BIGSERIAL | Identifiant unique | PRIMARY KEY |
| `learning_path_id` | BIGINT | ID parcours | FK NOT NULL |
| `step_order` | INTEGER | Ordre de l'étape | NOT NULL |
| `content_id` | BIGINT | ID contenu | NOT NULL |
| `content_type` | VARCHAR(50) | Type de contenu | NOT NULL |
| `title` | VARCHAR(255) | Titre | NOT NULL |
| `description` | TEXT | Description | NULLABLE |
| `estimated_duration` | INTEGER | Durée (minutes) | NULLABLE |
| `skill_level` | VARCHAR(50) | Niveau compétence | NOT NULL |
| `status` | VARCHAR(50) | Statut | DEFAULT 'PENDING' |
| `created_at` | TIMESTAMP | Date création | DEFAULT NOW() |
| `updated_at` | TIMESTAMP | Dernière MAJ | DEFAULT NOW() |

**Valeurs content_type :** `'VIDEO'`, `'PDF'`, `'EXERCISE'`, etc.  
**Valeurs status :** `'PENDING'`, `'IN_PROGRESS'`, `'COMPLETED'`

**Relation :** `learning_path_id` → `learning_paths(id)` ON DELETE CASCADE

**Index :**
- `idx_path_steps_learning_path_id` sur `learning_path_id`
- `idx_path_steps_status` sur `status`

**Données de test :**
```sql
(1, 1, 1, 'VIDEO', 'Introduction to Addition', ..., 15, 'BEGINNER')
(1, 2, 2, 'EXERCISE', 'Addition Practice', ..., 20, 'BEGINNER')
```

---

## 5. BASE DE DONNÉES: tarl_content

**Rôle :** Gestion des contenus pédagogiques  
**Port service :** 8084 (Content Service)  
**Tables :** 1

### 5.1 Table: content

**Description :** Bibliothèque de contenus pédagogiques

| Colonne | Type | Description | Contrainte |
|---------|------|-------------|------------|
| `id` | BIGSERIAL | Identifiant unique | PRIMARY KEY |
| `title` | VARCHAR(255) | Titre du contenu | NOT NULL |
| `description` | TEXT | Description | NULLABLE |
| `content_type` | VARCHAR(50) | Type de contenu | NOT NULL |
| `content_url` | TEXT | URL/chemin | NOT NULL |
| `skill_level` | VARCHAR(50) | Niveau | NOT NULL |
| `subject` | VARCHAR(100) | Matière | NOT NULL |
| `thumbnail_url` | TEXT | URL miniature | NULLABLE |
| `duration` | INTEGER | Durée (minutes) | NULLABLE |
| `created_at` | TIMESTAMP | Date création | DEFAULT NOW() |
| `updated_at` | TIMESTAMP | Dernière MAJ | DEFAULT NOW() |

**Valeurs content_type :** `'VIDEO'`, `'PDF'`, `'EXERCISE'`, `'GAME'`, etc.  
**Valeurs skill_level :** `'BEGINNER'`, `'INTERMEDIATE'`, `'ADVANCED'`

**Index :**
- `idx_content_subject` sur `subject`
- `idx_content_skill_level` sur `skill_level`
- `idx_content_content_type` sur `content_type`

**Données de test :**
```sql
('Introduction to Addition', ..., 'VIDEO', 'https://...', 'BEGINNER', 'Mathematics', 15)
('Reading Comprehension Exercise', ..., 'EXERCISE', 'https://...', 'INTERMEDIATE', 'Reading', 30)
('Multiplication Tables', ..., 'PDF', 'https://...', 'BEGINNER', 'Mathematics', 20)
```

---

## 6. BASE DE DONNÉES: tarl_analytics

**Rôle :** Statistiques et rapports  
**Port service :** 8085 (Analytics Service)  
**Tables :** 2

### 6.1 Table: user_progress

**Description :** Progression des utilisateurs

| Colonne | Type | Description | Contrainte |
|---------|------|-------------|------------|
| `id` | BIGSERIAL | Identifiant unique | PRIMARY KEY |
| `user_id` | BIGINT | ID utilisateur | NOT NULL |
| `subject` | VARCHAR(100) | Matière | NOT NULL |
| `skill_level` | VARCHAR(50) | Niveau compétence | NOT NULL |
| `progress_percentage` | DECIMAL(5,2) | Progression % | NOT NULL |
| `time_spent` | INTEGER | Temps (minutes) | NOT NULL |
| `last_activity` | TIMESTAMP | Dernière activité | DEFAULT NOW() |
| `created_at` | TIMESTAMP | Date création | DEFAULT NOW() |
| `updated_at` | TIMESTAMP | Dernière MAJ | DEFAULT NOW() |

**Index :**
- `idx_user_progress_user_id` sur `user_id`
- `idx_user_progress_subject` sur `subject`
- `idx_user_progress_skill_level` sur `skill_level`

**Données de test :**
```sql
(1, 'Mathematics', 'BEGINNER', 75.00, 120)
(2, 'Reading', 'INTERMEDIATE', 60.00, 90)
```

---

### 6.2 Table: class_performance

**Description :** Performances des classes

| Colonne | Type | Description | Contrainte |
|---------|------|-------------|------------|
| `id` | BIGSERIAL | Identifiant unique | PRIMARY KEY |
| `class_id` | BIGINT | ID classe | NOT NULL |
| `class_name` | VARCHAR(255) | Nom de la classe | NOT NULL |
| `subject` | VARCHAR(100) | Matière | NOT NULL |
| `average_progress` | DECIMAL(5,2) | Progression moyenne | NOT NULL |
| `student_count` | INTEGER | Nombre élèves | NOT NULL |
| `completed_assessments` | INTEGER | Évaluations terminées | NOT NULL |
| `average_score` | DECIMAL(5,2) | Score moyen | NOT NULL |
| `created_at` | TIMESTAMP | Date création | DEFAULT NOW() |
| `updated_at` | TIMESTAMP | Dernière MAJ | DEFAULT NOW() |

**Index :**
- `idx_class_performance_class_id` sur `class_id`
- `idx_class_performance_subject` sur `subject`

**Données de test :**
```sql
(1, 'Class A', 'Mathematics', 70.00, 25, 20, 75.00)
(2, 'Class B', 'Reading', 65.00, 22, 18, 70.00)
```

---

## 7. RELATIONS INTER-BASES

### 7.1 Références Croisées (Logiques)

```
┌──────────────────────────────────────────────────────────┐
│           RELATIONS ENTRE BASES DE DONNÉES               │
└──────────────────────────────────────────────────────────┘

tarl_users.students.id
    ↓ (utilisé dans)
    ├─ tarl_assessments.student_levels.student_id
    ├─ tarl_assessments.test_results.student_id
    ├─ tarl_assessments.test_sessions.student_id
    ├─ tarl_placement_tests.placement_test_sessions.student_id
    ├─ tarl_placement_tests.placement_test_results.student_id
    └─ tarl_placement_tests.student_placement_levels.student_id

tarl_users.users.id
    ↓ (utilisé dans)
    ├─ tarl_assessments.assessments.user_id
    ├─ tarl_ai.learning_paths.user_id
    └─ tarl_analytics.user_progress.user_id

tarl_content.content.id
    ↓ (utilisé dans)
    └─ tarl_ai.path_steps.content_id

tarl_placement_tests.placement_test_sessions.id
    ↓ (utilisé dans)
    ├─ tarl_placement_tests.placement_test_results.session_id
    └─ tarl_placement_tests.student_placement_levels.session_id
```

### 7.2 Flux de Données Typique

```
1. Authentification (tarl_users)
   users → students/teachers/admins/directors

2. Passage Test (tarl_placement_tests OU tarl_assessments)
   placement_test_sessions → placement_test_results 
                           → student_placement_levels

3. Génération Parcours IA (tarl_ai)
   student_placement_levels → learning_paths → path_steps

4. Recommandation Contenu (tarl_content)
   path_steps.content_id → content

5. Suivi Progression (tarl_analytics)
   test_results → user_progress → class_performance
```

---

## 8. STATISTIQUES GLOBALES

### 8.1 Récapitulatif par Base

| Base de données | Tables | Index | Triggers | Fonctions | Vues |
|----------------|--------|-------|----------|-----------|------|
| tarl_users | 8 | 20+ | 6 | 1 | 0 |
| tarl_assessments | 5 | 10+ | 5 | 1 | 0 |
| tarl_placement_tests | 6 | 10+ | 6 | 1 | 0 |
| tarl_ai | 2 | 4 | 2 | 1 | 0 |
| tarl_content | 1 | 3 | 1 | 1 | 0 |
| tarl_analytics | 2 | 5 | 2 | 1 | 0 |
| **TOTAL** | **24** | **52+** | **22** | **6** | **0** |

### 8.2 Types de Colonnes

| Type | Utilisation | Description |
|------|-------------|-------------|
| BIGSERIAL | Clés primaires | Auto-incrémentées |
| BIGINT | Clés étrangères | Références |
| VARCHAR | Textes courts | Noms, emails, statuts |
| TEXT | Textes longs | Descriptions, messages |
| DECIMAL(5,2) | Scores/pourcentages | Précision 2 décimales |
| INTEGER | Compteurs | Nombres entiers |
| BOOLEAN | Drapeaux | Vrai/Faux |
| TIMESTAMP | Dates/heures | Horodatage |
| JSONB | Données flexibles | JSON binaire |
| INET | Adresses IP | Format réseau |
| TEXT[] | Tableaux | Listes de valeurs |

### 8.3 Patterns Communs

**Audit Trail :**
- `created_at` : Date de création
- `updated_at` : Dernière mise à jour
- Trigger automatique sur UPDATE

**Soft Delete :**
- `status` avec valeurs `'ACTIVE'`, `'INACTIVE'`, etc.
- Pas de suppression physique

**Optimisation :**
- Index sur colonnes fréquemment recherchées
- Index composites sur relations
- Fonction `update_updated_at_column()` réutilisable

---

## 9. COMMANDES UTILES

### 9.1 Connexion à PostgreSQL

```bash
# Via Docker
docker exec -it tarl_postgres psql -U postgres

# Direct
psql -h localhost -p 5433 -U postgres
```

### 9.2 Sélection de Base

```sql
-- Lister toutes les bases TARL
SELECT datname FROM pg_database WHERE datname LIKE 'tarl_%';

-- Se connecter à une base
\c tarl_users
\c tarl_assessments
\c tarl_placement_tests
\c tarl_ai
\c tarl_content
\c tarl_analytics
```

### 9.3 Inspection Tables

```sql
-- Lister toutes les tables
\dt

-- Description d'une table
\d users
\d students
\d placement_tests

-- Compter les enregistrements
SELECT COUNT(*) FROM users;
SELECT COUNT(*) FROM students;
SELECT COUNT(*) FROM placement_tests;

-- Voir les index
\di

-- Voir les contraintes
\d+ users
```

### 9.4 Requêtes Statistiques

```sql
-- Nombre d'utilisateurs par rôle
SELECT role, COUNT(*) FROM users GROUP BY role;

-- Élèves par niveau
SELECT class_level, COUNT(*) FROM students GROUP BY class_level;

-- Tests actifs
SELECT subject, level, COUNT(*) 
FROM placement_tests 
WHERE is_active = true 
GROUP BY subject, level;

-- Sessions complétées
SELECT COUNT(*) FROM placement_test_sessions WHERE session_status = 'completed';
```

---

## 📊 CONCLUSION

### Résumé de l'Architecture

La plateforme TARL utilise **6 bases de données PostgreSQL** avec **24 tables au total**, organisées de manière modulaire selon l'architecture microservices :

✅ **tarl_users** : Fondation (authentification, profils)  
✅ **tarl_assessments** : Évaluations générales  
✅ **tarl_placement_tests** : Tests adaptatifs TARL (cœur pédagogique)  
✅ **tarl_ai** : Intelligence artificielle  
✅ **tarl_content** : Bibliothèque pédagogique  
✅ **tarl_analytics** : Reporting et statistiques  

### Points Forts

- ✅ Séparation claire des responsabilités
- ✅ Normalisation appropriée
- ✅ Index pour performances
- ✅ Triggers pour cohérence
- ✅ Audit trail complet
- ✅ Support JSONB pour flexibilité

### Prochaines Étapes

- [ ] Implémenter les données de test complètes
- [ ] Créer vues matérialisées pour rapports
- [ ] Ajouter partitionnement si volumes importants
- [ ] Configurer réplication master-slave
- [ ] Mettre en place backup automatique

---

**Document créé le :** 14 Octobre 2025  
**Version :** 1.0  
**Maintenance :** À jour avec schémas actuels  

**🗄️ Documentation Complète des Bases de Données TARL**

