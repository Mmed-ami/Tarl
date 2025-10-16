# 📊 STRUCTURE ACTUALISÉE - BASE DE DONNÉES tarl_assessments

**Date:** 13 octobre 2025  
**Base de données:** tarl_assessments  
**Serveur:** PostgreSQL 15 (Docker - tarl_postgres)

---

## 📋 LISTE DES TABLES (21 tables)

### ✅ Tables avec Données

| Table | Lignes | Description |
|-------|--------|-------------|
| **placement_tests** | 19 | Tests de positionnement disponibles |
| **placement_test_questions** | 209 | Questions des tests de positionnement |
| **placement_test_sessions** | 101 | Sessions de passage des tests |
| **placement_test_results** | 163 | Résultats des tests de positionnement |
| **placement_test_objectives** | 67 | Objectifs pédagogiques des tests |
| **placement_test_domains** | 35 | Domaines de compétences |
| **student_levels** | 101 | Niveaux actuels des étudiants |
| **student_placement_levels** | 101 | Niveaux de positionnement des étudiants |
| **competence_domains** | 5 | Domaines de compétences généraux |
| **backup_placement_tests_20251012** | 12 | Backup des tests (12 oct.) |
| **backup_placement_test_questions_20251012** | 80 | Backup des questions (12 oct.) |
| **backup_placement_test_objectives_20251012** | 26 | Backup des objectifs (12 oct.) |

### ⚠️ Tables Vides

| Table | Lignes | Description |
|-------|--------|-------------|
| **h5p_test_results** | 0 | Résultats des tests H5P (enseignants) |
| **ai_groups** | 0 | Groupes TARL générés par IA |
| **ai_group_members** | 0 | Membres des groupes TARL |
| **ai_recommendations** | 0 | Recommandations de l'IA |
| **group_progression** | 0 | Progression des groupes TARL |
| **recommended_contents** | 0 | Contenus recommandés |
| **student_alerts** | 0 | Alertes pour les étudiants |
| **placement_test_domain_scores** | 0 | Scores par domaine de compétence |
| **teachers** | 0 | Réplique de la table enseignants |

---

## 🏗️ STRUCTURE DES TABLES PRINCIPALES

### 1. placement_tests (Tests de positionnement)

```sql
CREATE TABLE placement_tests (
    id BIGSERIAL PRIMARY KEY,
    title VARCHAR(255) NOT NULL,
    description TEXT,
    subject VARCHAR(50) NOT NULL,          -- maths, arabe, francais
    level VARCHAR(10) NOT NULL,            -- CE1, CE2, CE3, CE4, CE5, CE6
    duration_minutes INTEGER,
    passing_score DECIMAL(5,2) DEFAULT 70.00,
    total_questions INTEGER,
    is_active BOOLEAN DEFAULT true,
    created_by BIGINT,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
```

**État actuel:** ✅ 19 tests disponibles

---

### 2. placement_test_questions (Questions)

```sql
CREATE TABLE placement_test_questions (
    id BIGSERIAL PRIMARY KEY,
    test_id BIGINT NOT NULL REFERENCES placement_tests(id) ON DELETE CASCADE,
    question_text TEXT NOT NULL,
    question_type VARCHAR(50) NOT NULL,    -- MULTIPLE_CHOICE, OPEN_ENDED, etc.
    options JSONB,                         -- Pour les choix multiples
    correct_answer TEXT NOT NULL,
    points DECIMAL(5,2) DEFAULT 1.00,
    difficulty_level VARCHAR(20),
    axe_competence VARCHAR(50),           -- numeration, calcul, geometrie, etc.
    order_index INTEGER,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
```

**État actuel:** ✅ 209 questions disponibles

---

### 3. placement_test_sessions (Sessions de test)

```sql
CREATE TABLE placement_test_sessions (
    id BIGSERIAL PRIMARY KEY,
    test_id BIGINT NOT NULL REFERENCES placement_tests(id),
    student_id BIGINT NOT NULL,
    started_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    completed_at TIMESTAMP WITH TIME ZONE,
    status VARCHAR(20) DEFAULT 'IN_PROGRESS',  -- IN_PROGRESS, COMPLETED, ABANDONED
    time_spent INTEGER,                         -- en secondes
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
```

**État actuel:** ✅ 101 sessions enregistrées

---

### 4. placement_test_results (Résultats)

```sql
CREATE TABLE placement_test_results (
    id BIGSERIAL PRIMARY KEY,
    session_id BIGINT NOT NULL REFERENCES placement_test_sessions(id) ON DELETE CASCADE,
    student_id BIGINT NOT NULL,
    test_id BIGINT NOT NULL REFERENCES placement_tests(id),
    score DECIMAL(5,2) NOT NULL,
    max_score DECIMAL(5,2) NOT NULL,
    percentage DECIMAL(5,2) NOT NULL,
    passed BOOLEAN NOT NULL,
    correct_answers INTEGER,
    total_questions INTEGER,
    time_spent INTEGER,
    
    -- Scores par axe de compétence
    score_numeration DECIMAL(5,2),
    score_calcul DECIMAL(5,2),
    score_mesures DECIMAL(5,2),
    score_geometrie DECIMAL(5,2),
    score_donnees DECIMAL(5,2),
    score_problemes DECIMAL(5,2),
    
    -- Niveau assigné
    assigned_level VARCHAR(10),
    feedback JSONB,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
```

**État actuel:** ✅ 163 résultats enregistrés

---

### 5. student_levels (Niveaux actuels des étudiants)

```sql
CREATE TABLE student_levels (
    id BIGSERIAL PRIMARY KEY,
    student_id BIGINT NOT NULL,
    subject VARCHAR(50) NOT NULL,          -- maths, arabe, francais
    level VARCHAR(10) NOT NULL,            -- CE1, CE2, CE3, CE4, CE5, CE6
    tarl_level INTEGER,                    -- Niveau TARL (0-3)
    last_updated TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    UNIQUE(student_id, subject)
);
```

**État actuel:** ✅ 101 niveaux enregistrés

---

### 6. student_placement_levels (Niveaux de positionnement)

```sql
CREATE TABLE student_placement_levels (
    id BIGSERIAL PRIMARY KEY,
    student_id BIGINT NOT NULL,
    subject VARCHAR(50) NOT NULL,
    placement_level VARCHAR(10) NOT NULL,
    confidence_score DECIMAL(5,2),
    test_result_id BIGINT,
    determined_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
```

**État actuel:** ✅ 101 positionnements enregistrés

---

### 7. placement_test_objectives (Objectifs pédagogiques)

```sql
CREATE TABLE placement_test_objectives (
    id BIGSERIAL PRIMARY KEY,
    test_id BIGINT NOT NULL REFERENCES placement_tests(id) ON DELETE CASCADE,
    objective_code VARCHAR(50) NOT NULL,
    objective_description TEXT NOT NULL,
    competence_domain VARCHAR(100),
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
```

**État actuel:** ✅ 67 objectifs définis

---

### 8. placement_test_domains (Domaines de compétences)

```sql
CREATE TABLE placement_test_domains (
    id BIGSERIAL PRIMARY KEY,
    domain_code VARCHAR(50) NOT NULL UNIQUE,
    domain_name VARCHAR(200) NOT NULL,
    subject VARCHAR(50) NOT NULL,
    description TEXT,
    display_order INTEGER,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
```

**État actuel:** ✅ 35 domaines définis

---

### 9. h5p_test_results (Tests H5P - Enseignants)

```sql
CREATE TABLE h5p_test_results (
    id BIGSERIAL PRIMARY KEY,
    test_id BIGINT NOT NULL,
    student_id BIGINT NOT NULL,
    score DECIMAL(5,2) NOT NULL,
    max_score DECIMAL(5,2) NOT NULL,
    percentage DECIMAL(5,2) NOT NULL,
    passed BOOLEAN NOT NULL,
    time_spent INTEGER,
    answers JSONB,
    feedback JSONB,
    completed_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
```

**État actuel:** ⚠️ Aucun résultat enregistré

---

### 10. ai_groups (Groupes TARL générés par IA)

```sql
CREATE TABLE ai_groups (
    id BIGSERIAL PRIMARY KEY,
    group_name VARCHAR(200) NOT NULL,
    subject VARCHAR(50) NOT NULL,
    tarl_level INTEGER NOT NULL,
    class_level VARCHAR(10),
    competence_profile JSONB,
    recommended_activities JSONB,
    created_by BIGINT,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
```

**État actuel:** ⚠️ Aucun groupe créé

---

### 11. ai_group_members (Membres des groupes)

```sql
CREATE TABLE ai_group_members (
    id BIGSERIAL PRIMARY KEY,
    group_id BIGINT NOT NULL REFERENCES ai_groups(id) ON DELETE CASCADE,
    student_id BIGINT NOT NULL,
    joined_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    UNIQUE(group_id, student_id)
);
```

**État actuel:** ⚠️ Aucun membre assigné

---

## 📊 STATISTIQUES GLOBALES

### Données Disponibles
- ✅ **19 tests de positionnement** actifs
- ✅ **209 questions** réparties sur les tests
- ✅ **101 sessions** de test complétées
- ✅ **163 résultats** enregistrés
- ✅ **101 étudiants** avec niveaux définis
- ✅ **67 objectifs pédagogiques** couverts
- ✅ **35 domaines de compétences** définis

### Fonctionnalités à Activer
- ⚠️ **Tests H5P des enseignants** (0 résultats)
- ⚠️ **Formation des groupes TARL par IA** (0 groupes)
- ⚠️ **Recommandations IA** (0 recommandations)
- ⚠️ **Suivi progression groupes** (0 données)

---

## 🔗 RELATIONS ENTRE LES TABLES

```
placement_tests (19)
    ↓
    ├── placement_test_questions (209)
    ├── placement_test_objectives (67)
    ├── placement_test_sessions (101)
    │       ↓
    │       └── placement_test_results (163)
    │               ↓
    │               └── student_placement_levels (101)
    │
    └── student_levels (101)

ai_groups (0)
    ↓
    └── ai_group_members (0)
```

---

## 🔍 INDEX DE PERFORMANCE

Les index suivants sont configurés pour optimiser les requêtes :

```sql
-- Sur placement_tests
CREATE INDEX idx_placement_tests_subject ON placement_tests(subject);
CREATE INDEX idx_placement_tests_level ON placement_tests(level);
CREATE INDEX idx_placement_tests_active ON placement_tests(is_active);

-- Sur placement_test_results
CREATE INDEX idx_placement_test_results_student_id ON placement_test_results(student_id);
CREATE INDEX idx_placement_test_results_test_id ON placement_test_results(test_id);

-- Sur student_levels
CREATE INDEX idx_student_levels_student_id ON student_levels(student_id);
CREATE INDEX idx_student_levels_subject ON student_levels(subject);

-- Sur placement_test_sessions
CREATE INDEX idx_placement_test_sessions_student_id ON placement_test_sessions(student_id);
CREATE INDEX idx_placement_test_sessions_status ON placement_test_sessions(status);
```

---

## ✅ COMMANDES UTILES

### Vérifier les tables
```sql
-- Lister toutes les tables
\dt

-- Voir la structure d'une table
\d placement_tests

-- Compter les lignes d'une table
SELECT COUNT(*) FROM placement_tests;
```

### Consulter les données
```sql
-- Voir les tests disponibles
SELECT id, title, subject, level, total_questions 
FROM placement_tests 
WHERE is_active = true;

-- Voir les résultats récents
SELECT ptr.id, ptr.student_id, pt.title, ptr.percentage, ptr.passed
FROM placement_test_results ptr
JOIN placement_tests pt ON ptr.test_id = pt.id
ORDER BY ptr.created_at DESC
LIMIT 10;

-- Voir les niveaux des étudiants
SELECT student_id, subject, level, tarl_level
FROM student_levels
ORDER BY student_id, subject;
```

---

## 🚀 PROCHAINES ÉTAPES

1. **Activer les tests H5P** - Permettre aux enseignants de créer des tests
2. **Implémenter la formation de groupes IA** - Générer automatiquement les groupes TARL
3. **Activer les recommandations** - Fournir des recommandations personnalisées
4. **Suivre la progression** - Implémenter le suivi de progression des groupes

---

**Document généré automatiquement le 13 octobre 2025**

