# 🗂️ NOUVELLE STRUCTURE DE LA BASE TARL_ASSESSMENTS

**Date :** 12 octobre 2025  
**Après suppression :** 22 tables (au lieu de 32)  
**Réduction :** -31.25%

---

## 📊 VUE D'ENSEMBLE

```
┌─────────────────────────────────────────────────────┐
│  NOUVELLE STRUCTURE - 22 TABLES                     │
├─────────────────────────────────────────────────────┤
│  ✅ Tables actives (avec données)    : 6            │
│  ⚙️ Tables préparées (prêtes)        : 13           │
│  📋 Tables générales (support)       : 3            │
└─────────────────────────────────────────────────────┘
```

---

## 1️⃣ SYSTÈME DE TESTS DE PLACEMENT (6 tables) ✅ ACTIF

### 📚 `placement_tests` - Tests de positionnement
**Colonnes :** 12 | **Entrées :** 12 tests

| Colonne | Type | Description |
|---------|------|-------------|
| id | bigint | Identifiant unique |
| subject | varchar(255) | Matière (maths, francais, arabe) |
| level | varchar(255) | Niveau du test |
| level_display_name | varchar(255) | Nom affiché |
| description | text | Description du test |
| duration_minutes | integer | Durée en minutes |
| max_questions | integer | Nombre de questions |
| passing_threshold | double | Seuil de réussite (70%) |
| objectives_count | integer | Nombre d'objectifs |
| is_active | boolean | Test actif |
| created_at | timestamp | Date de création |
| updated_at | timestamp | Date de mise à jour |

**Données :** 12 tests (6 maths, 3 français, 3 arabe)

---

### 🎯 `placement_test_objectives` - Objectifs pédagogiques
**Colonnes :** 9 | **Entrées :** 26 objectifs

| Colonne | Type | Description |
|---------|------|-------------|
| id | bigint | Identifiant unique |
| test_id | bigint | Référence au test |
| objective_number | integer | Numéro de l'objectif |
| title | varchar(255) | Titre de l'objectif |
| description | text | Description détaillée |
| questions_count | integer | Nombre de questions |
| passing_threshold | double | Seuil de réussite |
| created_at | timestamp | Date de création |
| updated_at | timestamp | Date de mise à jour |

**Données :** 26 objectifs pédagogiques

---

### ❓ `placement_test_questions` - Questions des tests
**Colonnes :** 14 | **Entrées :** 80 questions

| Colonne | Type | Description |
|---------|------|-------------|
| id | bigint | Identifiant unique |
| test_id | bigint | Référence au test |
| objective_id | bigint | Référence à l'objectif |
| question_number | integer | Numéro de la question |
| question_text | text | Texte de la question |
| question_type | varchar(255) | Type de question |
| options | jsonb | Options de réponse (JSON) |
| correct_answer | varchar(255) | Réponse correcte |
| explanation | text | Explication |
| difficulty_level | varchar(255) | Niveau de difficulté |
| time_limit_seconds | integer | Temps limite |
| points | double | Points attribués |
| created_at | timestamp | Date de création |
| updated_at | timestamp | Date de mise à jour |

**Données :** 80 questions (mathématiques uniquement)

---

### 🎮 `placement_test_sessions` - Sessions d'étudiants
**Colonnes :** 13 | **Entrées :** 101 sessions

| Colonne | Type | Description |
|---------|------|-------------|
| id | bigint | Identifiant unique |
| student_id | bigint | Référence à l'étudiant |
| subject | varchar(255) | Matière testée |
| starting_level | varchar(255) | Niveau de départ |
| current_level | varchar(255) | Niveau actuel |
| final_level | varchar(255) | Niveau final |
| session_status | varchar(255) | Statut de la session |
| tests_completed | integer | Tests complétés |
| total_time_spent | integer | Temps total (secondes) |
| session_start | timestamp | Début de session |
| session_end | timestamp | Fin de session |
| created_at | timestamp | Date de création |
| updated_at | timestamp | Date de mise à jour |

**Données :** 101 sessions complétées

---

### 📈 `placement_test_results` - Résultats des tests
**Colonnes :** 15 | **Entrées :** 163 résultats

| Colonne | Type | Description |
|---------|------|-------------|
| id | bigint | Identifiant unique |
| session_id | bigint | Référence à la session |
| student_id | bigint | Référence à l'étudiant |
| test_id | bigint | Référence au test |
| level | varchar(255) | Niveau testé |
| total_questions | integer | Nombre de questions |
| correct_answers | integer | Bonnes réponses |
| score_percentage | double | Pourcentage |
| passed | boolean | Test réussi |
| objectives_passed | integer | Objectifs réussis |
| objectives_failed | integer | Objectifs échoués |
| time_spent | integer | Temps passé |
| test_date | timestamp | Date du test |
| created_at | timestamp | Date de création |
| updated_at | timestamp | Date de mise à jour |

**Données :** 163 résultats de tests

---

### 🎓 `student_placement_levels` - Niveaux validés
**Colonnes :** 10 | **Entrées :** 101 niveaux

| Colonne | Type | Description |
|---------|------|-------------|
| id | bigint | Identifiant unique |
| student_id | bigint | Référence à l'étudiant |
| subject | varchar(255) | Matière |
| level | varchar(255) | Niveau validé |
| level_display_name | varchar(255) | Nom affiché |
| placement_date | timestamp | Date de validation |
| session_id | bigint | Référence à la session |
| is_current | boolean | Niveau actuel |
| created_at | timestamp | Date de création |
| updated_at | timestamp | Date de mise à jour |

**Données :** 101 étudiants avec niveaux validés

---

## 2️⃣ SYSTÈME DE TESTS DIAGNOSTIQUES (3 tables) ⚙️ PRÉPARÉ

### 🔍 `diagnostic_tests` - Tests diagnostiques
**Colonnes :** 10 | **Entrées :** 1 test

| Colonne | Type | Description |
|---------|------|-------------|
| id | bigint | Identifiant unique |
| name | varchar(255) | Nom du test |
| description | text | Description |
| target_level | varchar(50) | Niveau cible |
| total_points | integer | Points totaux |
| total_questions | integer | Nombre de questions |
| duration_minutes | integer | Durée |
| is_active | boolean | Test actif |
| created_at | timestamp | Date de création |
| updated_at | timestamp | Date de mise à jour |

**Données :** 1 test (Mathématiques CE6)

---

### 📐 `diagnostic_domains` - Domaines d'évaluation
**Colonnes :** 7 | **Entrées :** Variable

| Colonne | Type | Description |
|---------|------|-------------|
| id | bigint | Identifiant unique |
| test_id | bigint | Référence au test |
| name | varchar(255) | Nom du domaine |
| description | text | Description |
| order_number | integer | Ordre d'affichage |
| created_at | timestamp | Date de création |
| updated_at | timestamp | Date de mise à jour |

**Données :** Domaines (Calcul, Géométrie, Mesures, etc.)

---

### ❓ `diagnostic_questions` - Questions diagnostiques
**Colonnes :** 15 | **Entrées :** 25 questions

| Colonne | Type | Description |
|---------|------|-------------|
| id | bigint | Identifiant unique |
| test_id | bigint | Référence au test |
| domain_id | bigint | Référence au domaine |
| question_number | integer | Numéro de question |
| question_text | text | Texte de la question |
| question_type | varchar(50) | Type de question |
| options | jsonb | Options (JSON) |
| correct_answer | text | Réponse correcte |
| points | integer | Points |
| difficulty | varchar(50) | Difficulté |
| explanation | text | Explication |
| time_limit_seconds | integer | Temps limite |
| order_in_domain | integer | Ordre dans le domaine |
| created_at | timestamp | Date de création |
| updated_at | timestamp | Date de mise à jour |

**Données :** 25 questions (Mathématiques CE6)

---

## 3️⃣ TESTS H5P INTERACTIFS (2 tables) ⚙️ PRÉPARÉ

### 🎨 `teacher_h5p_tests` - Tests H5P des enseignants
**Colonnes :** 25 | **Entrées :** 0

| Colonne | Type | Description |
|---------|------|-------------|
| id | bigint | Identifiant unique |
| teacher_id | bigint | Référence enseignant |
| test_id | varchar(255) | ID du test |
| titre | varchar(255) | Titre |
| titre_ar | varchar(255) | Titre en arabe |
| description | text | Description |
| description_ar | text | Description en arabe |
| matiere | varchar(255) | Matière |
| matiere_ar | varchar(255) | Matière en arabe |
| niveau | varchar(255) | Niveau |
| nombre_questions | integer | Nombre de questions |
| duree_minutes | integer | Durée |
| passing_score | double | Score de passage |
| h5p_file_path | text | Chemin du fichier |
| h5p_file_name | varchar(255) | Nom du fichier |
| h5p_file_size | bigint | Taille du fichier |
| h5p_content | jsonb | Contenu H5P |
| h5p_metadata | jsonb | Métadonnées |
| is_published | boolean | Publié |
| is_active | boolean | Actif |
| published_at | timestamp | Date publication |
| total_attempts | integer | Tentatives totales |
| average_score | double | Score moyen |
| created_at | timestamp | Date de création |
| updated_at | timestamp | Date de mise à jour |

**Données :** 0 tests H5P créés (système prêt)

---

### 📊 `h5p_test_results` - Résultats tests H5P
**Colonnes :** 14 | **Entrées :** 0

| Colonne | Type | Description |
|---------|------|-------------|
| id | bigint | Identifiant unique |
| student_id | bigint | Référence étudiant |
| test_id | varchar(255) | ID du test H5P |
| matiere | varchar(255) | Matière |
| niveau | varchar(255) | Niveau |
| score | integer | Score obtenu |
| max_score | integer | Score maximum |
| percentage | double | Pourcentage |
| tarl_level | varchar(255) | Niveau TARL |
| answers | text | Réponses (JSON) |
| interaction_data | text | Données d'interaction |
| duration_seconds | integer | Durée |
| completed_at | timestamp | Date de complétion |
| created_at | timestamp | Date de création |

**Données :** 0 résultats (en attente de tests H5P)

---

## 4️⃣ INTELLIGENCE ARTIFICIELLE (4 tables) ⚙️ PRÉPARÉ

### 🤖 `ai_groups` - Groupes adaptatifs IA
**Colonnes :** 13 | **Entrées :** 0

| Colonne | Type | Description |
|---------|------|-------------|
| id | bigint | Identifiant unique |
| name | varchar(255) | Nom du groupe |
| subject | varchar(100) | Matière |
| level | varchar(50) | Niveau |
| formation_criteria | text | Critères de formation |
| min_performance | numeric(5,2) | Performance minimum |
| max_performance | numeric(5,2) | Performance maximum |
| recommended_content | text | Contenu recommandé |
| target_skills | text | Compétences ciblées |
| member_count | integer | Nombre de membres |
| status | varchar(50) | Statut du groupe |
| created_at | timestamp | Date de création |
| updated_at | timestamp | Date de mise à jour |

**Données :** 0 groupes (système à activer)

---

### 👥 `ai_group_members` - Membres des groupes IA
**Colonnes :** 9 | **Entrées :** 0

| Colonne | Type | Description |
|---------|------|-------------|
| id | bigint | Identifiant unique |
| group_id | bigint | Référence au groupe |
| student_id | bigint | Référence étudiant |
| performance_score | numeric(5,2) | Score de performance |
| strengths | text | Points forts |
| weaknesses | text | Points faibles |
| joined_at | timestamp | Date d'adhésion |
| created_at | timestamp | Date de création |
| updated_at | timestamp | Date de mise à jour |

**Données :** 0 membres (en attente de groupes)

---

### 💡 `ai_recommendations` - Recommandations IA
**Colonnes :** 9 | **Entrées :** 0

| Colonne | Type | Description |
|---------|------|-------------|
| id | bigint | Identifiant unique |
| student_id | bigint | Référence étudiant |
| recommendation_type | varchar(100) | Type de recommandation |
| content_id | bigint | Référence contenu |
| priority | varchar(50) | Priorité |
| reasoning | text | Justification |
| status | varchar(50) | Statut |
| created_at | timestamp | Date de création |
| updated_at | timestamp | Date de mise à jour |

**Données :** 0 recommandations (système à activer)

---

### 📚 `recommended_contents` - Contenus recommandés
**Colonnes :** 11 | **Entrées :** 0

| Colonne | Type | Description |
|---------|------|-------------|
| id | bigint | Identifiant unique |
| title | varchar(255) | Titre |
| description | text | Description |
| content_type | varchar(100) | Type de contenu |
| subject | varchar(100) | Matière |
| level | varchar(50) | Niveau |
| url | text | URL du contenu |
| difficulty | varchar(50) | Difficulté |
| estimated_duration | integer | Durée estimée |
| created_at | timestamp | Date de création |
| updated_at | timestamp | Date de mise à jour |

**Données :** 0 contenus (à créer)

---

## 5️⃣ SUIVI ET ALERTES (2 tables) ⚙️ PRÉPARÉ

### 🚨 `student_alerts` - Alertes étudiants
**Colonnes :** 11 | **Entrées :** 0

| Colonne | Type | Description |
|---------|------|-------------|
| id | bigint | Identifiant unique |
| student_id | bigint | Référence étudiant |
| alert_type | varchar(100) | Type d'alerte |
| severity | varchar(50) | Sévérité |
| title | varchar(255) | Titre |
| message | text | Message |
| action_required | text | Action requise |
| is_read | boolean | Lu |
| resolved_at | timestamp | Date de résolution |
| created_at | timestamp | Date de création |
| updated_at | timestamp | Date de mise à jour |

**Données :** 0 alertes (système à activer)

---

### 📈 `group_progression` - Progression des groupes
**Colonnes :** 10 | **Entrées :** 0

| Colonne | Type | Description |
|---------|------|-------------|
| id | bigint | Identifiant unique |
| group_id | bigint | Référence au groupe |
| week_number | integer | Numéro de semaine |
| average_score | numeric(5,2) | Score moyen |
| completion_rate | numeric(5,2) | Taux de complétion |
| active_members | integer | Membres actifs |
| progress_notes | text | Notes de progression |
| recorded_at | timestamp | Date d'enregistrement |
| created_at | timestamp | Date de création |
| updated_at | timestamp | Date de mise à jour |

**Données :** 0 enregistrements (en attente)

---

## 6️⃣ TABLES GÉNÉRALES (5 tables) 📋 SUPPORT

### 👨‍🏫 `teachers` - Enseignants
**Colonnes :** 22 | **Entrées :** 0

| Colonne | Type | Description |
|---------|------|-------------|
| id | bigint | Identifiant unique |
| user_id | bigint | Référence utilisateur |
| first_name | varchar(255) | Prénom |
| last_name | varchar(255) | Nom |
| email | varchar(255) | Email |
| phone | varchar(50) | Téléphone |
| subject | varchar(255) | Matière enseignée |
| grade_level | varchar(255) | Niveau enseigné |
| school | varchar(255) | École |
| specialization | varchar(255) | Spécialisation |
| years_experience | integer | Années d'expérience |
| is_active | boolean | Actif |
| bio | text | Biographie |
| profile_picture | text | Photo de profil |
| address | text | Adresse |
| city | varchar(100) | Ville |
| country | varchar(100) | Pays |
| hire_date | date | Date d'embauche |
| last_login | timestamp | Dernière connexion |
| preferences | jsonb | Préférences |
| created_at | timestamp | Date de création |
| updated_at | timestamp | Date de mise à jour |

**Données :** 0 enseignants (à synchroniser)

---

### 🎓 `student_levels` - Niveaux des étudiants
**Colonnes :** 7 | **Entrées :** Variable

| Colonne | Type | Description |
|---------|------|-------------|
| id | bigint | Identifiant unique |
| student_id | bigint | Référence étudiant |
| subject | varchar(255) | Matière |
| level | varchar(255) | Niveau |
| last_updated | timestamp | Dernière mise à jour |
| created_at | timestamp | Date de création |
| updated_at | timestamp | Date de mise à jour |

---

### 💬 `student_responses` - Réponses des étudiants
**Colonnes :** 8 | **Entrées :** Variable

| Colonne | Type | Description |
|---------|------|-------------|
| id | bigint | Identifiant unique |
| student_id | bigint | Référence étudiant |
| subject | varchar(50) | Matière |
| level | varchar(10) | Niveau |
| question_number | integer | Numéro de question |
| is_correct | boolean | Réponse correcte |
| created_at | timestamp | Date de création |
| updated_at | timestamp | Date de mise à jour |

---

### 🎮 `test_sessions` - Sessions de tests générales
**Colonnes :** 12 | **Entrées :** Variable

| Colonne | Type | Description |
|---------|------|-------------|
| id | bigint | Identifiant unique |
| student_id | bigint | Référence étudiant |
| subject | varchar(255) | Matière |
| starting_level | varchar(255) | Niveau de départ |
| current_level | varchar(255) | Niveau actuel |
| final_level | varchar(255) | Niveau final |
| tests_taken | integer | Tests passés |
| session_start | timestamp | Début |
| session_end | timestamp | Fin |
| completed | boolean | Complété |
| created_at | timestamp | Date de création |
| updated_at | timestamp | Date de mise à jour |

---

### 📊 `test_results` - Résultats généraux
**Colonnes :** 12 | **Entrées :** Variable

| Colonne | Type | Description |
|---------|------|-------------|
| id | bigint | Identifiant unique |
| student_id | bigint | Référence étudiant |
| subject | varchar(255) | Matière |
| test_level | varchar(255) | Niveau du test |
| score | double | Score |
| passed | boolean | Réussi |
| correct_answers | integer | Bonnes réponses |
| total_questions | integer | Total questions |
| time_spent | integer | Temps passé |
| test_date | timestamp | Date du test |
| created_at | timestamp | Date de création |
| updated_at | timestamp | Date de mise à jour |

---

## 📊 RÉSUMÉ DE LA NOUVELLE STRUCTURE

### Par catégorie

```
┌────────────────────────────┬─────────┬──────────┬─────────┐
│        CATÉGORIE           │ TABLES  │  DONNÉES │  STATUT │
├────────────────────────────┼─────────┼──────────┼─────────┤
│ Tests de placement         │    6    │   ✅ Oui │  Actif  │
│ Tests diagnostiques        │    3    │   ⚠️ Peu │  Prêt   │
│ Tests H5P                  │    2    │   ❌ Non │  Prêt   │
│ Intelligence Artificielle  │    4    │   ❌ Non │  Prêt   │
│ Suivi et alertes           │    2    │   ❌ Non │  Prêt   │
│ Tables générales           │    5    │   ⚠️ Peu │  Mixte  │
├────────────────────────────┼─────────┼──────────┼─────────┤
│ TOTAL                      │   22    │          │         │
└────────────────────────────┴─────────┴──────────┴─────────┘
```

### Statistiques

```
Total de colonnes : 267 colonnes
Moyenne par table : 12.1 colonnes
Tables avec données : 6 tables (27%)
Tables préparées : 16 tables (73%)
```

---

## 🎯 AVANTAGES DE LA NOUVELLE STRUCTURE

✅ **Plus claire et organisée**  
✅ **Pas de tables obsolètes**  
✅ **Meilleure maintenabilité**  
✅ **Performance optimisée**  
✅ **Documentation plus simple**  
✅ **Évolutive et extensible**

---

## 📋 POUR VOIR LA STRUCTURE D'UNE TABLE

```bash
# Voir la structure complète
$env:PGPASSWORD='SecureP@ssw0rd2023'
psql -h localhost -p 5433 -U postgres -d tarl_assessments -c "\d placement_tests"

# Voir les données
psql -h localhost -p 5433 -U postgres -d tarl_assessments -c "SELECT * FROM placement_tests LIMIT 5;"
```

---

**Date du document :** 12 octobre 2025  
**Version de la structure :** 2.0 (après nettoyage)  
**Prochaine mise à jour :** Après ajout des questions FR/AR

