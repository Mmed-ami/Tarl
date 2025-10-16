# ⚡ COMMANDES RAPIDES - BASE DE DONNÉES TARL_ASSESSMENTS

**Date:** 12 octobre 2025  
**Base:** `tarl_assessments` (PostgreSQL)

---

## 🚀 DÉMARRAGE RAPIDE (5 minutes)

### 1. Connecter à la Base

```bash
# Windows PowerShell
$env:PGPASSWORD="SecureP@ssw0rd2023"
psql -U postgres -d tarl_assessments

# Linux/Mac
PGPASSWORD=SecureP@ssw0rd2023 psql -U postgres -d tarl_assessments
```

### 2. Générer un Rapport Complet

```powershell
# PowerShell
.\analyser-db-tarl.ps1

# Voir le rapport
notepad RAPPORT_ANALYSE_DB_TARL_ASSESSMENTS.txt
```

### 3. Vérifier les Tables

```sql
-- Dans psql
\dt
```

---

## 📊 REQUÊTES ESSENTIELLES (Copy-Paste)

### Vue d'Ensemble

```sql
-- Compter les enregistrements dans toutes les tables
SELECT 
    'placement_tests' as table_name, COUNT(*) FROM placement_tests
UNION ALL
SELECT 'placement_test_questions', COUNT(*) FROM placement_test_questions
UNION ALL
SELECT 'placement_test_sessions', COUNT(*) FROM placement_test_sessions
UNION ALL
SELECT 'placement_test_results', COUNT(*) FROM placement_test_results
UNION ALL
SELECT 'student_placement_levels', COUNT(*) FROM student_placement_levels;
```

### Tests et Questions

```sql
-- Tests par matière avec nombre de questions
SELECT 
    pt.subject,
    pt.level,
    pt.max_questions as configuré,
    COUNT(ptq.id) as créé,
    CASE 
        WHEN COUNT(ptq.id) >= pt.max_questions THEN '✅ OK'
        ELSE '⚠️ MANQUANT'
    END as statut
FROM placement_tests pt
LEFT JOIN placement_test_questions ptq ON pt.id = ptq.test_id
GROUP BY pt.id, pt.subject, pt.level, pt.max_questions
ORDER BY pt.subject, pt.level;
```

### Sessions Actives

```sql
-- Voir toutes les sessions actives
SELECT 
    id,
    student_id,
    subject,
    starting_level,
    current_level,
    tests_completed,
    ROUND(total_time_spent / 60::numeric, 2) as temps_minutes,
    session_start
FROM placement_test_sessions
WHERE session_status = 'active'
ORDER BY session_start DESC;
```

### Derniers Résultats

```sql
-- 10 derniers résultats de tests
SELECT 
    ptr.student_id,
    pt.subject,
    pt.level,
    ptr.score_percentage,
    CASE WHEN ptr.passed THEN '✅ RÉUSSI' ELSE '❌ ÉCHOUÉ' END as résultat,
    ptr.objectives_passed || '/' || (ptr.objectives_passed + ptr.objectives_failed) as objectifs,
    ROUND(ptr.time_spent / 60::numeric, 2) as temps_min,
    ptr.test_date
FROM placement_test_results ptr
JOIN placement_tests pt ON ptr.test_id = pt.id
ORDER BY ptr.test_date DESC
LIMIT 10;
```

### Statistiques de Performance

```sql
-- Performance par matière
SELECT 
    pt.subject as matière,
    COUNT(*) as total_tests,
    SUM(CASE WHEN ptr.passed THEN 1 ELSE 0 END) as réussis,
    ROUND(100.0 * SUM(CASE WHEN ptr.passed THEN 1 ELSE 0 END) / COUNT(*), 2) as taux_réussite_pct,
    ROUND(AVG(ptr.score_percentage), 2) as score_moyen_pct,
    ROUND(AVG(ptr.time_spent / 60), 2) as temps_moyen_min
FROM placement_test_results ptr
JOIN placement_tests pt ON ptr.test_id = pt.id
GROUP BY pt.subject
ORDER BY pt.subject;
```

### Objectifs d'un Test

```sql
-- Voir les objectifs du test Maths Débutant (ID=2)
SELECT 
    pto.objective_number as num,
    pto.title as objectif,
    pto.questions_count as questions_configurées,
    COUNT(ptq.id) as questions_créées,
    CASE 
        WHEN COUNT(ptq.id) >= pto.questions_count THEN '✅'
        ELSE '⚠️'
    END as statut
FROM placement_test_objectives pto
LEFT JOIN placement_test_questions ptq ON pto.id = ptq.objective_id
WHERE pto.test_id = 2
GROUP BY pto.id, pto.objective_number, pto.title, pto.questions_count
ORDER BY pto.objective_number;
```

### Questions d'un Test

```sql
-- Voir les questions du test Maths Débutant (ID=2)
SELECT 
    ptq.question_number as num,
    LEFT(ptq.question_text, 50) as question,
    ptq.correct_answer as réponse,
    ptq.difficulty_level as difficulté
FROM placement_test_questions ptq
WHERE ptq.test_id = 2
ORDER BY ptq.question_number;
```

---

## 🔍 VÉRIFICATIONS RAPIDES

### Tests Sans Questions

```sql
-- Identifier les tests qui n'ont pas de questions
SELECT 
    pt.id,
    pt.subject,
    pt.level,
    pt.max_questions as requis,
    COUNT(ptq.id) as créé
FROM placement_tests pt
LEFT JOIN placement_test_questions ptq ON pt.id = ptq.test_id
GROUP BY pt.id, pt.subject, pt.level, pt.max_questions
HAVING COUNT(ptq.id) = 0;
```

### Intégrité des Objectifs

```sql
-- Vérifier que chaque objectif a le bon nombre de questions
SELECT 
    pt.subject,
    pt.level,
    pto.title,
    pto.questions_count as attendu,
    COUNT(ptq.id) as réel,
    CASE 
        WHEN COUNT(ptq.id) = pto.questions_count THEN '✅ OK'
        WHEN COUNT(ptq.id) < pto.questions_count THEN '⚠️ MANQUANT'
        ELSE '❌ TROP'
    END as statut
FROM placement_test_objectives pto
JOIN placement_tests pt ON pto.test_id = pt.id
LEFT JOIN placement_test_questions ptq ON pto.id = ptq.objective_id
GROUP BY pt.subject, pt.level, pto.id, pto.title, pto.questions_count
ORDER BY pt.subject, pt.level, pto.objective_number;
```

### Sessions Orphelines

```sql
-- Sessions sans résultats alors qu'elles ont des tests complétés
SELECT 
    pts.id,
    pts.student_id,
    pts.subject,
    pts.tests_completed,
    COUNT(ptr.id) as résultats_enregistrés
FROM placement_test_sessions pts
LEFT JOIN placement_test_results ptr ON pts.id = ptr.session_id
GROUP BY pts.id, pts.student_id, pts.subject, pts.tests_completed
HAVING pts.tests_completed > 0 AND COUNT(ptr.id) = 0;
```

---

## 🎯 RECHERCHES PAR ÉTUDIANT

### Parcours d'un Étudiant

```sql
-- Voir tout le parcours de l'étudiant ID=4
SELECT 
    'Session' as type,
    pts.id::text as id,
    pts.subject,
    pts.starting_level || ' → ' || COALESCE(pts.final_level, pts.current_level) as progression,
    pts.session_status as statut,
    pts.session_start::date as date
FROM placement_test_sessions pts
WHERE pts.student_id = 4

UNION ALL

SELECT 
    'Résultat' as type,
    ptr.id::text,
    pt.subject,
    pt.level || ' (' || ptr.score_percentage::text || '%)',
    CASE WHEN ptr.passed THEN 'Réussi' ELSE 'Échoué' END,
    ptr.test_date::date
FROM placement_test_results ptr
JOIN placement_tests pt ON ptr.test_id = pt.id
WHERE ptr.student_id = 4

ORDER BY date DESC, type;
```

### Niveaux Actuels d'un Étudiant

```sql
-- Niveaux validés pour un étudiant
SELECT 
    student_id,
    subject,
    level,
    level_display_name,
    placement_date
FROM student_placement_levels
WHERE student_id = 1 AND is_current = true
ORDER BY subject;
```

---

## 📈 STATISTIQUES AVANCÉES

### Temps Moyen par Niveau

```sql
-- Temps moyen passé par niveau de difficulté
SELECT 
    pt.subject,
    pt.level,
    COUNT(ptr.id) as nb_tests,
    ROUND(AVG(ptr.time_spent / 60), 2) as temps_moyen_min,
    MIN(ptr.time_spent / 60) as temps_min,
    MAX(ptr.time_spent / 60) as temps_max
FROM placement_test_results ptr
JOIN placement_tests pt ON ptr.test_id = pt.id
GROUP BY pt.subject, pt.level
ORDER BY pt.subject, pt.level;
```

### Tests les Plus Difficiles

```sql
-- Tests avec le taux d'échec le plus élevé
SELECT 
    pt.subject,
    pt.level,
    COUNT(ptr.id) as tentatives,
    SUM(CASE WHEN ptr.passed THEN 1 ELSE 0 END) as réussis,
    ROUND(100.0 * SUM(CASE WHEN ptr.passed THEN 1 ELSE 0 END) / COUNT(ptr.id), 2) as taux_réussite_pct,
    ROUND(AVG(ptr.score_percentage), 2) as score_moyen
FROM placement_tests pt
JOIN placement_test_results ptr ON pt.id = ptr.test_id
GROUP BY pt.id, pt.subject, pt.level
HAVING COUNT(ptr.id) > 0
ORDER BY taux_réussite_pct ASC, score_moyen ASC;
```

### Activité par Jour

```sql
-- Tests passés par jour (7 derniers jours)
SELECT 
    DATE(test_date) as date,
    COUNT(*) as nb_tests,
    SUM(CASE WHEN passed THEN 1 ELSE 0 END) as réussis,
    ROUND(AVG(score_percentage), 2) as score_moyen
FROM placement_test_results
WHERE test_date >= NOW() - INTERVAL '7 days'
GROUP BY DATE(test_date)
ORDER BY date DESC;
```

---

## 🛠️ MAINTENANCE

### Nettoyer Sessions Expirées

```sql
-- Marquer les sessions actives de plus de 24h comme expirées
UPDATE placement_test_sessions
SET 
    session_status = 'expired',
    updated_at = CURRENT_TIMESTAMP
WHERE session_status = 'active' 
  AND session_start < NOW() - INTERVAL '24 hours';
```

### Recalculer un Score

```sql
-- Recalculer le score d'un test (exemple ID=1)
-- Note: Vérifier d'abord les valeurs actuelles
SELECT * FROM placement_test_results WHERE id = 1;

-- Puis mettre à jour si nécessaire
UPDATE placement_test_results
SET 
    score_percentage = (correct_answers::numeric / total_questions * 100),
    passed = (correct_answers::numeric / total_questions * 100) >= 70,
    updated_at = CURRENT_TIMESTAMP
WHERE id = 1;
```

### Réinitialiser une Session

```sql
-- Réinitialiser une session pour permettre à l'étudiant de recommencer
UPDATE placement_test_sessions
SET 
    session_status = 'active',
    current_level = starting_level,
    tests_completed = 0,
    total_time_spent = 0,
    session_start = CURRENT_TIMESTAMP,
    updated_at = CURRENT_TIMESTAMP
WHERE id = 1;
```

---

## 💾 EXPORTS

### Export CSV: Liste des Tests

```sql
-- Exporter la liste des tests (à copier-coller dans Excel)
COPY (
    SELECT 
        pt.id,
        pt.subject,
        pt.level,
        pt.max_questions,
        COUNT(ptq.id) as questions_créées,
        pt.passing_threshold,
        pt.is_active
    FROM placement_tests pt
    LEFT JOIN placement_test_questions ptq ON pt.id = ptq.test_id
    GROUP BY pt.id
    ORDER BY pt.subject, pt.level
) TO 'C:\temp\tests_placement.csv' WITH CSV HEADER;
```

### Export CSV: Résultats Étudiants

```sql
-- Exporter tous les résultats
COPY (
    SELECT 
        ptr.student_id,
        pt.subject,
        pt.level,
        ptr.score_percentage,
        ptr.passed,
        ptr.time_spent,
        ptr.test_date
    FROM placement_test_results ptr
    JOIN placement_tests pt ON ptr.test_id = pt.id
    ORDER BY ptr.test_date DESC
) TO 'C:\temp\resultats_etudiants.csv' WITH CSV HEADER;
```

---

## 🔑 INFORMATIONS DE CONNEXION

```bash
# Données de connexion
Host: localhost
Port: 5432
Database: tarl_assessments
Username: postgres
Password: SecureP@ssw0rd2023

# Connexion rapide
psql -U postgres -d tarl_assessments

# Avec mot de passe en variable d'environnement
$env:PGPASSWORD="SecureP@ssw0rd2023"
psql -U postgres -d tarl_assessments
```

---

## 📱 COMMANDES PSQL UTILES

```sql
\dt                          -- Lister les tables
\d+ placement_tests          -- Décrire une table
\di                          -- Lister les index
\df                          -- Lister les fonctions
\l                           -- Lister les bases de données
\c autre_base                -- Changer de base
\q                           -- Quitter
\timing                      -- Activer le timing des requêtes
\x                           -- Mode étendu (vertical)
\! cls                       -- Nettoyer l'écran (Windows)
\! clear                     -- Nettoyer l'écran (Linux/Mac)
```

---

## 🎯 RACCOURCIS POWERSHELL

Créez un fichier `db-shortcuts.ps1` avec ces fonctions:

```powershell
# Raccourcis pour la base de données TARL

function Connect-TarlDB {
    $env:PGPASSWORD="SecureP@ssw0rd2023"
    psql -U postgres -d tarl_assessments
}

function Get-TarlStats {
    .\analyser-db-tarl.ps1
    notepad RAPPORT_ANALYSE_DB_TARL_ASSESSMENTS.txt
}

function Get-TarlActiveSessions {
    $env:PGPASSWORD="SecureP@ssw0rd2023"
    psql -U postgres -d tarl_assessments -c "SELECT * FROM placement_test_sessions WHERE session_status = 'active';"
}

function Get-TarlRecentResults {
    $env:PGPASSWORD="SecureP@ssw0rd2023"
    psql -U postgres -d tarl_assessments -c "SELECT ptr.*, pt.subject, pt.level FROM placement_test_results ptr JOIN placement_tests pt ON ptr.test_id = pt.id ORDER BY test_date DESC LIMIT 5;"
}

# Utilisation:
# . .\db-shortcuts.ps1
# Connect-TarlDB
# Get-TarlStats
# Get-TarlActiveSessions
# Get-TarlRecentResults
```

---

## 📞 AIDE RAPIDE

**Problème de connexion?**
```bash
# Vérifier que PostgreSQL est actif
Get-Service postgresql*

# Redémarrer si nécessaire
Restart-Service postgresql-x64-XX
```

**Mot de passe oublié?**
```
Voir: backend/assessment-service/src/main/resources/application.properties
Password: SecureP@ssw0rd2023
```

**Besoin d'aide sur les requêtes?**
```
Consulter: requetes_utiles_tarl_assessments.sql
14 catégories, 50+ requêtes prêtes
```

---

## 📚 DOCUMENTATION COMPLÈTE

- 📖 **LIRE_MOI_EXPLORATION_DB.md** - Commencez ici
- 📄 **RESUME_EXPLORATION_DB.md** - Résumé exécutif
- 📘 **EXPLORATION_BASE_DONNEES_TARL_ASSESSMENTS.md** - Documentation technique
- 📑 **INDEX_EXPLORATION_DB_TARL.md** - Index de navigation
- 🎨 **SCHEMA_VISUEL_DB.md** - Schémas visuels
- 💾 **requetes_utiles_tarl_assessments.sql** - Requêtes complètes

---

**✅ Gardez ce fichier à portée de main pour un accès rapide ! 📌**

**Date de création:** 12 octobre 2025  
**Version:** 1.0

