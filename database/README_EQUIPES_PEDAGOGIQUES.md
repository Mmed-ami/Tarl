# 👥 GUIDE DES ÉQUIPES PÉDAGOGIQUES

## 📋 Vue d'Ensemble

Ce document explique le système de gestion des **équipes pédagogiques** dans la plateforme TARL.

### Concept

- **1 niveau scolaire = 1 équipe pédagogique**
- **1 équipe = 3 enseignants** (Mathématiques, Français, Arabe)
- **1 enseignant = 1 matière + 1 niveau**
- **Total: 6 équipes × 3 enseignants = 18 enseignants**

---

## 🎯 Structure des Équipes

```
CE1 (4 classes: 1APG-1 à 1APG-4)
├─ 📐 Enseignant Mathématiques
├─ 📝 Enseignant Français
└─ 📖 Enseignant Arabe

CE2 (4 classes: 2APG-1 à 2APG-4)
├─ 📐 Enseignant Mathématiques
├─ 📝 Enseignant Français
└─ 📖 Enseignant Arabe

... (idem pour CE3, CE4, CE5, CE6)
```

**Chaque enseignant gère 4 classes du même niveau**

---

## 🚀 Installation

### Méthode 1 : Script Batch (Windows CMD)

```bash
cd database
creer-equipes-pedagogiques.bat
```

### Méthode 2 : Script PowerShell

```powershell
cd database
.\creer-equipes-pedagogiques.ps1
```

### Méthode 3 : Commande Directe

```bash
# Depuis la racine du projet
docker exec -i tarl_postgres psql -U postgres -d tarl_users < database/add-level-teams-table.sql
```

---

## 📊 Structure de la Table `level_teams`

### Schéma

```sql
CREATE TABLE level_teams (
    id BIGSERIAL PRIMARY KEY,
    level VARCHAR(10) NOT NULL,              -- CE1, CE2, CE3, CE4, CE5, CE6
    math_teacher_id BIGINT,                  -- ID enseignant Maths
    french_teacher_id BIGINT,                -- ID enseignant Français
    arabic_teacher_id BIGINT,                -- ID enseignant Arabe
    academic_year VARCHAR(20),               -- Année scolaire (2024-2025)
    created_at TIMESTAMP,
    updated_at TIMESTAMP,
    UNIQUE(level, academic_year)
);
```

### Exemple de Données

| id | level | math_teacher_id | french_teacher_id | arabic_teacher_id | academic_year |
|----|-------|-----------------|-------------------|-------------------|---------------|
| 1  | CE1   | 1               | 2                 | 3                 | 2024-2025     |
| 2  | CE2   | 4               | 5                 | 6                 | 2024-2025     |
| 3  | CE3   | 7               | 8                 | 9                 | 2024-2025     |
| 4  | CE4   | 10              | 11                | 12                | 2024-2025     |
| 5  | CE5   | 13              | 14                | 15                | 2024-2025     |
| 6  | CE6   | 16              | 17                | 18                | 2024-2025     |

---

## 🔍 Requêtes SQL Utiles

### 1. Voir Toutes les Équipes

```sql
SELECT * FROM view_team_summary;
```

**Résultat:**
```
 niveau | nombre_classes | nombre_eleves_total | prof_maths      | prof_francais  | prof_arabe
--------+----------------+---------------------+-----------------+----------------+-------------
 CE1    |              4 |                 100 | Rachid ...      | Loubna ...     | Hanane ...
 CE2    |              4 |                 100 | Lamia ...       | Azzedine ...   | Imane ...
 CE3    |              4 |                 100 | Rabia ...       | Imane ...      | Nadia ...
 CE4    |              4 |                 100 | Jalal ...       | Hajiba ...     | Hanae ...
 CE5    |              4 |                 100 | Fatima Zahra .. | Jalila ...     | Mohammed ...
 CE6    |              4 |                 100 | Salima ...      | Oumaima ...    | Abdelali ...
```

### 2. Équipe d'un Niveau Spécifique

```sql
-- Équipe CE6
SELECT * FROM view_team_summary WHERE niveau = 'CE6';
```

### 3. Classes et Enseignants

```sql
SELECT * FROM view_class_team_assignments;
```

**Résultat:**
```
 nom_classe | niveau | nombre_eleves | prof_maths  | prof_francais | prof_arabe
------------+--------+---------------+-------------+---------------+------------
 1APG-1     | CE1    |            25 | Rachid ...  | Loubna ...    | Hanane ...
 1APG-2     | CE1    |            25 | Rachid ...  | Loubna ...    | Hanane ...
 1APG-3     | CE1    |            25 | Rachid ...  | Loubna ...    | Hanane ...
 1APG-4     | CE1    |            25 | Rachid ...  | Loubna ...    | Hanane ...
 2APG-1     | CE2    |            25 | Lamia ...   | Azzedine ...  | Imane ...
 ...
```

### 4. Enseignants d'un Élève

```sql
-- Récupérer les 3 enseignants de l'élève ID 500
SELECT 
    s.user_id,
    u.first_name || ' ' || u.last_name as eleve,
    c.class_name,
    vt.prof_maths,
    vt.prof_francais,
    vt.prof_arabe,
    vt.email_maths,
    vt.email_francais,
    vt.email_arabe
FROM students s
JOIN users u ON s.user_id = u.id
JOIN classes c ON s.class_id = c.id
JOIN view_team_summary vt ON c.level = vt.niveau
WHERE s.user_id = 500;
```

### 5. Charge de Travail d'un Enseignant

```sql
-- Nombre de classes et élèves par enseignant
SELECT 
    t.id,
    t.first_name || ' ' || t.last_name as enseignant,
    t.subject as matiere,
    t.grade_level as niveau,
    COUNT(DISTINCT c.id) as nombre_classes,
    COUNT(DISTINCT s.user_id) as nombre_eleves
FROM teachers t
JOIN level_teams lt ON (
    t.id = lt.math_teacher_id OR 
    t.id = lt.french_teacher_id OR 
    t.id = lt.arabic_teacher_id
)
JOIN classes c ON c.level = lt.level
LEFT JOIN students s ON s.class_id = c.id
GROUP BY t.id, t.first_name, t.last_name, t.subject, t.grade_level
ORDER BY t.grade_level, t.subject;
```

### 6. Modifier une Équipe

```sql
-- Remplacer l'enseignant de maths CE3
UPDATE level_teams
SET math_teacher_id = (SELECT id FROM teachers WHERE username = 'nouveau.prof'),
    updated_at = CURRENT_TIMESTAMP
WHERE level = 'CE3';

-- Remplacer l'enseignant de français CE5
UPDATE level_teams
SET french_teacher_id = (SELECT id FROM teachers WHERE username = 'autre.prof'),
    updated_at = CURRENT_TIMESTAMP
WHERE level = 'CE5';
```

---

## 🔌 API REST (Backend)

### Endpoints Disponibles

```
GET    /api/teams                      - Toutes les équipes
GET    /api/teams/level/{level}        - Équipe d'un niveau (ex: CE6)
GET    /api/teams/teacher/{teacherId}  - Équipe d'un enseignant
GET    /api/teams/student/{studentId}/teachers - Enseignants d'un élève
PUT    /api/teams/level/{level}        - Mettre à jour une équipe
```

### Exemple d'Utilisation

```bash
# Obtenir l'équipe CE6
curl -X GET http://localhost:8081/api/teams/level/CE6 \
  -H "Authorization: Bearer <JWT_TOKEN>"

# Réponse JSON
{
  "id": 6,
  "level": "CE6",
  "academicYear": "2024-2025",
  "mathTeacher": {
    "id": 16,
    "firstName": "Salima",
    "subject": "Mathématiques",
    "email": "salima.prof@tarl.ma"
  },
  "frenchTeacher": {
    "id": 17,
    "firstName": "Oumaima",
    "subject": "Français",
    "email": "oumaima.prof@tarl.ma"
  },
  "arabicTeacher": {
    "id": 18,
    "firstName": "Abdelali",
    "subject": "Arabe",
    "email": "abdelali.prof@tarl.ma"
  },
  "numberOfClasses": 4,
  "numberOfStudents": 100,
  "classNames": ["6APG-1", "6APG-2", "6APG-3", "6APG-4"]
}
```

---

## ✅ Vérification de l'Installation

### Étape 1 : Se Connecter à PostgreSQL

```bash
docker exec -it tarl_postgres psql -U postgres -d tarl_users
```

### Étape 2 : Vérifier la Table

```sql
\d level_teams
```

**Résultat attendu:**
```
                                      Table "public.level_teams"
      Column       |            Type             | Collation | Nullable |        Default
-------------------+-----------------------------+-----------+----------+-----------------------
 id                | bigint                      |           | not null | nextval('level_teams_id_seq'::regclass)
 level             | character varying(10)       |           | not null |
 math_teacher_id   | bigint                      |           |          |
 french_teacher_id | bigint                      |           |          |
 arabic_teacher_id | bigint                      |           |          |
 academic_year     | character varying(20)       |           |          | '2024-2025'::character varying
 created_at        | timestamp without time zone |           |          | CURRENT_TIMESTAMP
 updated_at        | timestamp without time zone |           |          | CURRENT_TIMESTAMP
Indexes:
    "level_teams_pkey" PRIMARY KEY, btree (id)
    "level_teams_unique" UNIQUE CONSTRAINT, btree (level, academic_year)
```

### Étape 3 : Vérifier les Données

```sql
SELECT COUNT(*) FROM level_teams;
```

**Résultat attendu:** 6 équipes

```sql
SELECT * FROM view_team_summary;
```

**Résultat attendu:** 6 lignes (CE1 à CE6)

---

## 🎓 Cas d'Usage

### 1. Dashboard Élève

L'élève voit ses 3 enseignants automatiquement :

```sql
-- Basé sur la classe de l'élève
SELECT 
    vt.prof_maths,
    vt.email_maths,
    vt.prof_francais,
    vt.email_francais,
    vt.prof_arabe,
    vt.email_arabe
FROM students s
JOIN classes c ON s.class_id = c.id
JOIN view_team_summary vt ON c.level = vt.niveau
WHERE s.user_id = :studentId;
```

### 2. Dashboard Enseignant

L'enseignant voit son équipe et ses collègues :

```sql
-- Équipe de l'enseignant ID 16
SELECT * FROM view_team_summary 
WHERE math_teacher_id = 16 
   OR french_teacher_id = 16 
   OR arabic_teacher_id = 16;
```

### 3. Dashboard Admin

L'admin voit toutes les équipes et peut les gérer :

```sql
-- Vue d'ensemble complète
SELECT * FROM view_team_summary ORDER BY niveau;

-- Statistiques
SELECT 
    COUNT(*) as total_equipes,
    COUNT(DISTINCT math_teacher_id) as profs_maths,
    COUNT(DISTINCT french_teacher_id) as profs_francais,
    COUNT(DISTINCT arabic_teacher_id) as profs_arabe,
    SUM(nombre_classes) as total_classes,
    SUM(nombre_eleves_total) as total_eleves
FROM view_team_summary;
```

---

## 🔧 Maintenance

### Ajouter une Équipe pour une Nouvelle Année

```sql
-- Dupliquer les équipes pour 2025-2026
INSERT INTO level_teams (level, math_teacher_id, french_teacher_id, arabic_teacher_id, academic_year)
SELECT level, math_teacher_id, french_teacher_id, arabic_teacher_id, '2025-2026'
FROM level_teams
WHERE academic_year = '2024-2025';
```

### Remplacer un Enseignant

```sql
-- Remplacer l'enseignant de maths CE6
UPDATE level_teams
SET math_teacher_id = (SELECT id FROM teachers WHERE username = 'nouveau.prof.maths'),
    updated_at = CURRENT_TIMESTAMP
WHERE level = 'CE6' AND academic_year = '2024-2025';
```

### Archiver les Anciennes Équipes

```sql
-- Créer une table d'archive
CREATE TABLE level_teams_archive AS 
SELECT * FROM level_teams 
WHERE academic_year < '2024-2025';

-- Supprimer les anciennes
DELETE FROM level_teams 
WHERE academic_year < '2024-2025';
```

---

## 📊 Statistiques

### Répartition par Matière

```sql
SELECT 
    'Mathématiques' as matiere,
    COUNT(DISTINCT math_teacher_id) as nombre_enseignants,
    COUNT(*) as niveaux_couverts
FROM level_teams
UNION ALL
SELECT 
    'Français',
    COUNT(DISTINCT french_teacher_id),
    COUNT(*)
FROM level_teams
UNION ALL
SELECT 
    'Arabe',
    COUNT(DISTINCT arabic_teacher_id),
    COUNT(*)
FROM level_teams;
```

### Équipes Incomplètes

```sql
-- Équipes sans tous les enseignants
SELECT 
    level,
    CASE WHEN math_teacher_id IS NULL THEN '❌ Maths manquant' ELSE '✓ Maths' END as maths,
    CASE WHEN french_teacher_id IS NULL THEN '❌ Français manquant' ELSE '✓ Français' END as francais,
    CASE WHEN arabic_teacher_id IS NULL THEN '❌ Arabe manquant' ELSE '✓ Arabe' END as arabe
FROM level_teams
WHERE math_teacher_id IS NULL 
   OR french_teacher_id IS NULL 
   OR arabic_teacher_id IS NULL;
```

---

## 🐛 Dépannage

### Problème : Table n'existe pas

```sql
-- Vérifier si la table existe
SELECT EXISTS (
    SELECT FROM information_schema.tables 
    WHERE table_name = 'level_teams'
);
```

**Solution:** Réexécuter `creer-equipes-pedagogiques.bat`

### Problème : Pas de données

```sql
-- Vérifier le contenu
SELECT COUNT(*) FROM level_teams;
```

**Solution:** Réinsérer les données

```sql
-- Réinitialiser
TRUNCATE level_teams RESTART IDENTITY CASCADE;

-- Réexécuter l'insertion
-- (voir script add-level-teams-table.sql)
```

### Problème : Enseignants manquants

```sql
-- Vérifier les enseignants disponibles
SELECT 
    grade_level,
    subject,
    COUNT(*) as nombre
FROM teachers
GROUP BY grade_level, subject
ORDER BY grade_level, subject;
```

**Solution:** S'assurer que les 18 enseignants existent dans la table `teachers`

---

## 📚 Fichiers Associés

- `database/add-level-teams-table.sql` - Script SQL de création
- `database/creer-equipes-pedagogiques.bat` - Script Batch Windows
- `database/creer-equipes-pedagogiques.ps1` - Script PowerShell
- `backend/auth-service/src/main/java/com/tarl/authservice/model/LevelTeam.java` - Modèle JPA
- `backend/auth-service/src/main/java/com/tarl/authservice/repository/LevelTeamRepository.java` - Repository
- `backend/auth-service/src/main/java/com/tarl/authservice/service/TeamService.java` - Service
- `create_level_teams.sql` - Script original (racine)

---

## 📞 Support

Pour toute question ou problème :
1. Consulter ce README
2. Vérifier les logs PostgreSQL : `docker logs tarl_postgres`
3. Consulter la documentation complète : `ANALYSE_BASES_DONNEES_COMPLETE.md`

---

**Date de création:** 11 Octobre 2025  
**Version:** 1.0  
**Auteur:** Plateforme TARL - Système de Gestion des Équipes Pédagogiques

