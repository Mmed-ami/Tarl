# 📊 BASE DE DONNÉES: tarl_assessments - ÉTAT ACTUEL

> **Dernière mise à jour:** 13 octobre 2025  
> **Serveur:** PostgreSQL 15 (Docker)

---

## 📋 RÉSUMÉ RAPIDE

| Statistique | Valeur |
|------------|--------|
| **Total de tables** | 21 |
| **Tables avec données** | 12 |
| **Tables vides** | 9 |
| **Tests disponibles** | 19 |
| **Questions** | 209 |
| **Sessions complétées** | 101 |
| **Résultats enregistrés** | 163 |
| **Étudiants avec niveaux** | 101 |

---

## 🗂️ LISTE COMPLÈTE DES TABLES

### ✅ TABLES ACTIVES (avec données)

| # | Table | Lignes | Usage |
|---|-------|--------|-------|
| 1 | `placement_tests` | **19** | Tests de positionnement disponibles |
| 2 | `placement_test_questions` | **209** | Questions des tests |
| 3 | `placement_test_sessions` | **101** | Sessions de passage |
| 4 | `placement_test_results` | **163** | Résultats des tests |
| 5 | `placement_test_objectives` | **67** | Objectifs pédagogiques |
| 6 | `placement_test_domains` | **35** | Domaines de compétences |
| 7 | `student_levels` | **101** | Niveaux actuels élèves |
| 8 | `student_placement_levels` | **101** | Positionnement élèves |
| 9 | `competence_domains` | **5** | Domaines généraux |
| 10 | `backup_placement_tests_20251012` | **12** | 🔄 Backup 12 oct. |
| 11 | `backup_placement_test_questions_20251012` | **80** | 🔄 Backup 12 oct. |
| 12 | `backup_placement_test_objectives_20251012` | **26** | 🔄 Backup 12 oct. |

### ⚠️ TABLES VIDES (en attente)

| # | Table | Statut | À venir |
|---|-------|--------|---------|
| 1 | `h5p_test_results` | 🔴 Vide | Tests H5P enseignants |
| 2 | `ai_groups` | 🔴 Vide | Groupes TARL IA |
| 3 | `ai_group_members` | 🔴 Vide | Membres groupes |
| 4 | `ai_recommendations` | 🔴 Vide | Recommandations IA |
| 5 | `group_progression` | 🔴 Vide | Progression groupes |
| 6 | `recommended_contents` | 🔴 Vide | Contenus recommandés |
| 7 | `student_alerts` | 🔴 Vide | Alertes élèves |
| 8 | `placement_test_domain_scores` | 🔴 Vide | Scores par domaine |
| 9 | `teachers` | 🔴 Vide | Réplique enseignants |

---

## 🏗️ ARCHITECTURE SIMPLIFIÉE

```
📦 tarl_assessments (21 tables)
│
├── 📝 TESTS DE POSITIONNEMENT
│   ├── placement_tests (19)                    ← Tests disponibles
│   ├── placement_test_questions (209)          ← Questions
│   ├── placement_test_sessions (101)           ← Sessions élèves
│   ├── placement_test_results (163)            ← Résultats
│   ├── placement_test_objectives (67)          ← Objectifs
│   └── placement_test_domains (35)             ← Domaines
│
├── 👨‍🎓 ÉLÈVES & NIVEAUX
│   ├── student_levels (101)                    ← Niveaux actuels
│   └── student_placement_levels (101)          ← Positionnement
│
├── 👨‍🏫 TESTS H5P (ENSEIGNANTS)
│   └── h5p_test_results (0)                    ← ⚠️ Pas encore utilisé
│
├── 🤖 INTELLIGENCE ARTIFICIELLE
│   ├── ai_groups (0)                           ← ⚠️ Groupes TARL
│   ├── ai_group_members (0)                    ← ⚠️ Membres
│   ├── ai_recommendations (0)                  ← ⚠️ Recommandations
│   └── group_progression (0)                   ← ⚠️ Progression
│
├── 📊 AUTRES
│   ├── competence_domains (5)                  ← Domaines compétences
│   ├── recommended_contents (0)                ← ⚠️ Contenus
│   ├── student_alerts (0)                      ← ⚠️ Alertes
│   ├── placement_test_domain_scores (0)        ← ⚠️ Scores détaillés
│   └── teachers (0)                            ← ⚠️ Enseignants
│
└── 🔄 BACKUPS
    ├── backup_placement_tests_20251012 (12)
    ├── backup_placement_test_questions_20251012 (80)
    └── backup_placement_test_objectives_20251012 (26)
```

---

## 🔑 TABLES PRINCIPALES - DÉTAILS

### 1️⃣ placement_tests
```
Colonnes principales:
• id, title, description
• subject (maths, arabe, francais)
• level (CE1-CE6)
• total_questions, duration_minutes
• passing_score, is_active

État: ✅ 19 tests actifs
```

### 2️⃣ placement_test_questions
```
Colonnes principales:
• id, test_id
• question_text, question_type
• options (JSONB), correct_answer
• axe_competence, difficulty_level
• points, order_index

État: ✅ 209 questions
```

### 3️⃣ placement_test_results
```
Colonnes principales:
• id, session_id, student_id, test_id
• score, percentage, passed
• correct_answers, total_questions
• score_numeration, score_calcul
• score_geometrie, score_mesures
• assigned_level, feedback

État: ✅ 163 résultats
```

### 4️⃣ student_levels
```
Colonnes principales:
• id, student_id
• subject (maths, arabe, francais)
• level (CE1-CE6)
• tarl_level (0-3)
• last_updated

État: ✅ 101 niveaux
```

### 5️⃣ student_placement_levels
```
Colonnes principales:
• id, student_id, subject
• placement_level (CE1-CE6)
• confidence_score
• test_result_id
• determined_at

État: ✅ 101 positionnements
```

---

## 📈 FLUX DE DONNÉES

```mermaid
graph TD
    A[Élève commence test] --> B[placement_test_sessions]
    B --> C[Répond aux questions]
    C --> D[placement_test_results]
    D --> E[student_placement_levels]
    E --> F[student_levels]
    F --> G[Niveau final assigné]
```

**Étapes:**
1. Création session → `placement_test_sessions`
2. Réponses élève → Calculées en temps réel
3. Résultats → `placement_test_results`
4. Positionnement → `student_placement_levels`
5. Niveau final → `student_levels`

---

## 🎯 MATIÈRES ET NIVEAUX

### Matières disponibles
- 📐 **Mathématiques** (maths)
- 📖 **Arabe** (arabe)
- 🇫🇷 **Français** (francais)

### Niveaux disponibles
- CE1, CE2, CE3, CE4, CE5, CE6

### Axes de compétences (Maths)
1. **Numération** - Manipulation des nombres
2. **Calcul** - Opérations arithmétiques
3. **Géométrie** - Formes et espace
4. **Mesures** - Longueurs, masses, temps
5. **Données** - Tableaux et graphiques
6. **Problèmes** - Résolution de problèmes

---

## 🔍 REQUÊTES UTILES

### Voir les tests disponibles
```sql
SELECT id, title, subject, level, total_questions, is_active
FROM placement_tests
ORDER BY subject, level;
```

### Voir les résultats d'un élève
```sql
SELECT 
    ptr.student_id,
    pt.subject,
    pt.level,
    ptr.percentage,
    ptr.passed,
    ptr.assigned_level
FROM placement_test_results ptr
JOIN placement_tests pt ON ptr.test_id = pt.id
WHERE ptr.student_id = [ID_ELEVE]
ORDER BY ptr.created_at DESC;
```

### Voir les niveaux actuels
```sql
SELECT student_id, subject, level, tarl_level, last_updated
FROM student_levels
ORDER BY student_id, subject;
```

### Statistiques globales
```sql
SELECT 
    subject,
    COUNT(*) as nb_resultats,
    AVG(percentage) as score_moyen,
    SUM(CASE WHEN passed THEN 1 ELSE 0 END) as nb_reussis
FROM placement_test_results ptr
JOIN placement_tests pt ON ptr.test_id = pt.id
GROUP BY subject;
```

---

## 🚀 FONCTIONNALITÉS ACTIVES vs EN ATTENTE

### ✅ FONCTIONNALITÉS ACTIVES
- [x] Tests de positionnement
- [x] Gestion des sessions
- [x] Enregistrement des résultats
- [x] Attribution des niveaux
- [x] Scores par axe de compétence
- [x] Objectifs pédagogiques
- [x] Domaines de compétences

### ⏳ FONCTIONNALITÉS EN ATTENTE
- [ ] Tests H5P des enseignants
- [ ] Formation automatique des groupes TARL (IA)
- [ ] Recommandations personnalisées (IA)
- [ ] Suivi de progression des groupes
- [ ] Alertes pour les élèves
- [ ] Contenus recommandés
- [ ] Scores détaillés par domaine

---

## 💾 COMMANDES D'ACCÈS RAPIDE

### Via Docker
```bash
# Se connecter à la base
docker exec -it tarl_postgres psql -U postgres -d tarl_assessments

# Lister les tables
docker exec tarl_postgres psql -U postgres -d tarl_assessments -c "\dt"

# Compter les lignes d'une table
docker exec tarl_postgres psql -U postgres -d tarl_assessments -c "SELECT COUNT(*) FROM placement_tests;"
```

### Informations de connexion
- **Host:** localhost
- **Port:** 5433 (externe) → 5432 (interne)
- **Database:** tarl_assessments
- **User:** postgres
- **Password:** SecureP@ssw0rd2023

---

## 📝 NOTES IMPORTANTES

1. **Backups disponibles** - Tables sauvegardées le 12 octobre 2025
2. **101 étudiants** ont passé les tests de positionnement
3. **Taux de réussite global** - À calculer avec les requêtes SQL
4. **Modules IA** - En attente d'activation pour groupes TARL
5. **Tests H5P** - Fonctionnalité enseignants à activer

---

**📅 Document généré le:** 13 octobre 2025  
**🔄 Dernière actualisation base:** Temps réel

