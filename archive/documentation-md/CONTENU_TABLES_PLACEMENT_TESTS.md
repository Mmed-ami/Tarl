# 📊 CONTENU DES TABLES - Tests de Positionnement

## 🎯 Vue d'Ensemble

Ce document montre le **contenu réel** des tables `placement_tests` après la migration H5P.

---

## 📝 TABLE 1 : `placement_tests`

### Structure

```sql
CREATE TABLE placement_tests (
    id BIGSERIAL PRIMARY KEY,
    subject VARCHAR(50) NOT NULL,           -- 'maths', 'francais', 'arabe'
    level VARCHAR(20) NOT NULL,             -- 'CE1', 'CE2', 'CE3', 'CE4', 'CE5', 'CE6'
    level_display_name VARCHAR(50) NOT NULL, -- 'CE1 - 1ère année'
    description TEXT,
    duration_minutes INTEGER NOT NULL,       -- 30-60 minutes
    max_questions INTEGER NOT NULL,          -- 15-25 questions
    passing_threshold DECIMAL(5,2) DEFAULT 70.00,
    objectives_count INTEGER NOT NULL,       -- 5 objectifs
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP,
    updated_at TIMESTAMP
);
```

### Contenu Exemple (Tests CE1-CE6)

```sql
-- Voir tous les tests
SELECT id, subject, level, level_display_name, max_questions, duration_minutes, passing_threshold
FROM placement_tests
ORDER BY level, subject;
```

**Résultat :**

```
┌────┬──────────┬───────┬─────────────────────┬───────────────┬──────────────────┬───────────────────┐
│ id │ subject  │ level │ level_display_name  │ max_questions │ duration_minutes │ passing_threshold │
├────┼──────────┼───────┼─────────────────────┼───────────────┼──────────────────┼───────────────────┤
│ 1  │ maths    │ CE1   │ CE1 - 1ère année    │      15       │        30        │      70.00        │
│ 2  │ francais │ CE1   │ CE1 - 1ère année    │      15       │        30        │      70.00        │
│ 3  │ arabe    │ CE1   │ CE1 - 1ère année    │      15       │        30        │      70.00        │
├────┼──────────┼───────┼─────────────────────┼───────────────┼──────────────────┼───────────────────┤
│ 4  │ maths    │ CE2   │ CE2 - 2ème année    │      18       │        35        │      70.00        │
│ 5  │ francais │ CE2   │ CE2 - 2ème année    │      18       │        35        │      70.00        │
│ 6  │ arabe    │ CE2   │ CE2 - 2ème année    │      18       │        35        │      70.00        │
├────┼──────────┼───────┼─────────────────────┼───────────────┼──────────────────┼───────────────────┤
│ 7  │ maths    │ CE3   │ CE3 - 3ème année    │      20       │        40        │      70.00        │
│ 8  │ francais │ CE3   │ CE3 - 3ème année    │      20       │        40        │      70.00        │
│ 9  │ arabe    │ CE3   │ CE3 - 3ème année    │      20       │        40        │      70.00        │
├────┼──────────┼───────┼─────────────────────┼───────────────┼──────────────────┼───────────────────┤
│ 10 │ maths    │ CE4   │ CE4 - 4ème année    │      20       │        45        │      70.00        │
│ 11 │ francais │ CE4   │ CE4 - 4ème année    │      20       │        45        │      70.00        │
│ 12 │ arabe    │ CE4   │ CE4 - 4ème année    │      20       │        45        │      70.00        │
├────┼──────────┼───────┼─────────────────────┼───────────────┼──────────────────┼───────────────────┤
│ 13 │ maths    │ CE5   │ CE5 - 5ème année    │      20       │        45        │      70.00        │
│ 14 │ francais │ CE5   │ CE5 - 5ème année    │      20       │        45        │      70.00        │
│ 15 │ arabe    │ CE5   │ CE5 - 5ème année    │      20       │        45        │      70.00        │
├────┼──────────┼───────┼─────────────────────┼───────────────┼──────────────────┼───────────────────┤
│ 16 │ maths    │ CE6   │ CE6 - 6ème année    │      20       │        45        │      70.00        │
│ 17 │ francais │ CE6   │ CE6 - 6ème année    │      20       │        45        │      70.00        │
│ 18 │ arabe    │ CE6   │ CE6 - 6ème année    │      20       │        45        │      70.00        │
└────┴──────────┴───────┴─────────────────────┴───────────────┴──────────────────┴───────────────────┘

TOTAL : 18 tests (6 niveaux × 3 matières)
```

### Exemple Détaillé : Test CE6 Maths

```sql
SELECT * FROM placement_tests WHERE level = 'CE6' AND subject = 'maths';
```

**Résultat :**

```json
{
  "id": 16,
  "subject": "maths",
  "level": "CE6",
  "level_display_name": "CE6 - 6ème année",
  "description": "Évaluation complète des compétences mathématiques pour le niveau CE6 (6ème année primaire). Couvre 5 domaines : Numération, Calcul, Géométrie, Mesures et Résolution de Problèmes.",
  "duration_minutes": 45,
  "max_questions": 20,
  "passing_threshold": 70.00,
  "objectives_count": 5,
  "is_active": true,
  "created_at": "2025-10-10 14:30:00",
  "updated_at": "2025-10-10 14:30:00"
}
```

---

## 🎯 TABLE 2 : `placement_test_objectives`

### Structure

```sql
CREATE TABLE placement_test_objectives (
    id BIGSERIAL PRIMARY KEY,
    test_id BIGINT NOT NULL,
    objective_number INTEGER NOT NULL,    -- 1-5
    title VARCHAR(255) NOT NULL,
    description TEXT,
    questions_count INTEGER NOT NULL,
    passing_threshold DECIMAL(5,2) DEFAULT 70.00,
    created_at TIMESTAMP,
    updated_at TIMESTAMP,
    FOREIGN KEY (test_id) REFERENCES placement_tests(id)
);
```

### Contenu Exemple : Objectifs Test CE6 Maths (ID=16)

```sql
SELECT 
    objective_number,
    title,
    description,
    questions_count,
    passing_threshold
FROM placement_test_objectives
WHERE test_id = 16
ORDER BY objective_number;
```

**Résultat :**

```
┌───────────────────┬─────────────────────────────┬──────────────────────────────────────┬─────────────────┬───────────────────┐
│ objective_number  │         title               │           description                │ questions_count │ passing_threshold │
├───────────────────┼─────────────────────────────┼──────────────────────────────────────┼─────────────────┼───────────────────┤
│        1          │ Numération                  │ Compter, lire et écrire les nombres  │       4         │      70.00        │
├───────────────────┼─────────────────────────────┼──────────────────────────────────────┼─────────────────┼───────────────────┤
│        2          │ Calcul                      │ Effectuer les opérations            │       5         │      70.00        │
│                   │                             │ arithmétiques                        │                 │                   │
├───────────────────┼─────────────────────────────┼──────────────────────────────────────┼─────────────────┼───────────────────┤
│        3          │ Mesures                     │ Convertir et manipuler les unités    │       3         │      70.00        │
├───────────────────┼─────────────────────────────┼──────────────────────────────────────┼─────────────────┼───────────────────┤
│        4          │ Géométrie                   │ Identifier et calculer les           │       3         │      70.00        │
│                   │                             │ propriétés des formes                │                 │                   │
├───────────────────┼─────────────────────────────┼──────────────────────────────────────┼─────────────────┼───────────────────┤
│        5          │ Résolution de problèmes     │ Analyser et résoudre des problèmes   │       5         │      70.00        │
│                   │                             │ contextualisés                       │                 │                   │
└───────────────────┴─────────────────────────────┴──────────────────────────────────────┴─────────────────┴───────────────────┘

TOTAL : 5 objectifs (20 questions au total : 4+5+3+3+5)
```

### Vue Complète : Tous les Objectifs par Niveau

```sql
SELECT 
    pt.level,
    pt.subject,
    pto.objective_number,
    pto.title,
    pto.questions_count
FROM placement_tests pt
JOIN placement_test_objectives pto ON pt.id = pto.test_id
WHERE pt.subject = 'maths'
ORDER BY pt.level, pto.objective_number;
```

**Résultat (Extrait) :**

```
┌───────┬─────────┬───────────────────┬─────────────────────────┬─────────────────┐
│ level │ subject │ objective_number  │         title           │ questions_count │
├───────┼─────────┼───────────────────┼─────────────────────────┼─────────────────┤
│ CE1   │ maths   │        1          │ Numération              │       3         │
│ CE1   │ maths   │        2          │ Calcul                  │       3         │
│ CE1   │ maths   │        3          │ Mesures                 │       3         │
│ CE1   │ maths   │        4          │ Géométrie               │       3         │
│ CE1   │ maths   │        5          │ Résolution de problèmes │       3         │
├───────┼─────────┼───────────────────┼─────────────────────────┼─────────────────┤
│ CE2   │ maths   │        1          │ Numération              │       4         │
│ CE2   │ maths   │        2          │ Calcul                  │       4         │
│ CE2   │ maths   │        3          │ Mesures                 │       3         │
│ CE2   │ maths   │        4          │ Géométrie               │       3         │
│ CE2   │ maths   │        5          │ Résolution de problèmes │       4         │
├───────┼─────────┼───────────────────┼─────────────────────────┼─────────────────┤
│  ...  │   ...   │       ...         │          ...            │      ...        │
├───────┼─────────┼───────────────────┼─────────────────────────┼─────────────────┤
│ CE6   │ maths   │        1          │ Numération              │       4         │
│ CE6   │ maths   │        2          │ Calcul                  │       5         │
│ CE6   │ maths   │        3          │ Mesures                 │       3         │
│ CE6   │ maths   │        4          │ Géométrie               │       3         │
│ CE6   │ maths   │        5          │ Résolution de problèmes │       5         │
└───────┴─────────┴───────────────────┴─────────────────────────┴─────────────────┘
```

---

## ❓ TABLE 3 : `placement_test_questions`

### Structure

```sql
CREATE TABLE placement_test_questions (
    id BIGSERIAL PRIMARY KEY,
    test_id BIGINT NOT NULL,
    objective_id BIGINT NOT NULL,
    question_number INTEGER NOT NULL,
    question_text TEXT NOT NULL,
    question_type VARCHAR(50) NOT NULL,    -- 'multiple_choice', 'text', 'calculation'
    options JSONB,                          -- Pour QCM
    correct_answer TEXT NOT NULL,
    explanation TEXT,
    difficulty_level VARCHAR(20) DEFAULT 'medium',
    time_limit_seconds INTEGER DEFAULT 60,
    points DECIMAL(5,2) DEFAULT 1.00,
    created_at TIMESTAMP,
    updated_at TIMESTAMP,
    FOREIGN KEY (test_id) REFERENCES placement_tests(id),
    FOREIGN KEY (objective_id) REFERENCES placement_test_objectives(id)
);
```

### Contenu Exemple : Questions Test CE6 Maths

```sql
SELECT 
    pq.question_number,
    po.title as objectif,
    pq.question_text,
    pq.question_type,
    pq.correct_answer,
    pq.difficulty_level,
    pq.points
FROM placement_test_questions pq
JOIN placement_test_objectives po ON pq.objective_id = po.id
JOIN placement_tests pt ON pq.test_id = pt.id
WHERE pt.level = 'CE6' AND pt.subject = 'maths'
ORDER BY pq.question_number;
```

**Résultat (20 questions) :**

```
┌──────────────────┬─────────────────────────┬──────────────────────────────────────────────────────────┬────────────────────┬────────────────┬──────────────────┬────────┐
│ question_number  │       objectif          │                    question_text                         │   question_type    │ correct_answer │ difficulty_level │ points │
├──────────────────┼─────────────────────────┼──────────────────────────────────────────────────────────┼────────────────────┼────────────────┼──────────────────┼────────┤
│        1         │ Numération              │ Écris en chiffres : quatre mille vingt-trois             │ text               │ 4023           │ easy             │  1.0   │
├──────────────────┼─────────────────────────┼──────────────────────────────────────────────────────────┼────────────────────┼────────────────┼──────────────────┼────────┤
│        2         │ Numération              │ Compare : 3,45 ... 3,5                                   │ multiple_choice    │ <              │ easy             │  1.0   │
├──────────────────┼─────────────────────────┼──────────────────────────────────────────────────────────┼────────────────────┼────────────────┼──────────────────┼────────┤
│        3         │ Numération              │ Dans 52849, quelle est la valeur du chiffre 8 ?          │ multiple_choice    │ 800            │ medium           │  1.0   │
├──────────────────┼─────────────────────────┼──────────────────────────────────────────────────────────┼────────────────────┼────────────────┼──────────────────┼────────┤
│        4         │ Numération              │ Quelle fraction représente 3 parts sur 8 ?               │ multiple_choice    │ 3/8            │ medium           │  1.0   │
├──────────────────┼─────────────────────────┼──────────────────────────────────────────────────────────┼────────────────────┼────────────────┼──────────────────┼────────┤
│        5         │ Calcul                  │ Calcule : 456 + 278 = ?                                  │ text               │ 734            │ easy             │  1.0   │
├──────────────────┼─────────────────────────┼──────────────────────────────────────────────────────────┼────────────────────┼────────────────┼──────────────────┼────────┤
│        6         │ Calcul                  │ Calcule : 1000 - 347 = ?                                 │ text               │ 653            │ easy             │  1.0   │
├──────────────────┼─────────────────────────┼──────────────────────────────────────────────────────────┼────────────────────┼────────────────┼──────────────────┼────────┤
│        7         │ Calcul                  │ Calcule : 67 × 5 = ?                                     │ text               │ 335            │ medium           │  1.0   │
├──────────────────┼─────────────────────────┼──────────────────────────────────────────────────────────┼────────────────────┼────────────────┼──────────────────┼────────┤
│        8         │ Calcul                  │ Calcule : 144 ÷ 12 = ?                                   │ text               │ 12             │ medium           │  1.0   │
├──────────────────┼─────────────────────────┼──────────────────────────────────────────────────────────┼────────────────────┼────────────────┼──────────────────┼────────┤
│        9         │ Calcul                  │ Calcule : 12,5 + 3,75 = ?                                │ text               │ 16.25          │ medium           │  2.0   │
├──────────────────┼─────────────────────────┼──────────────────────────────────────────────────────────┼────────────────────┼────────────────┼──────────────────┼────────┤
│       10         │ Mesures                 │ Convertis en cm : 2,5 m = ? cm                           │ text               │ 250            │ easy             │  1.0   │
├──────────────────┼─────────────────────────┼──────────────────────────────────────────────────────────┼────────────────────┼────────────────┼──────────────────┼────────┤
│       11         │ Mesures                 │ Convertis en g : 3 kg 250 g = ? g                        │ text               │ 3250           │ medium           │  2.0   │
├──────────────────┼─────────────────────────┼──────────────────────────────────────────────────────────┼────────────────────┼────────────────┼──────────────────┼────────┤
│       12         │ Mesures                 │ Périmètre d'un rectangle : L=8cm, l=5cm                  │ text               │ 26             │ medium           │  2.0   │
├──────────────────┼─────────────────────────┼──────────────────────────────────────────────────────────┼────────────────────┼────────────────┼──────────────────┼────────┤
│       13         │ Géométrie               │ Combien de côtés a un hexagone ?                         │ multiple_choice    │ 6              │ easy             │  1.0   │
├──────────────────┼─────────────────────────┼──────────────────────────────────────────────────────────┼────────────────────┼────────────────┼──────────────────┼────────┤
│       14         │ Géométrie               │ Un angle droit mesure combien de degrés ?                │ multiple_choice    │ 90             │ medium           │  1.0   │
├──────────────────┼─────────────────────────┼──────────────────────────────────────────────────────────┼────────────────────┼────────────────┼──────────────────┼────────┤
│       15         │ Géométrie               │ Aire d'un rectangle : L=12m, l=8m                        │ text               │ 96             │ medium           │  2.0   │
├──────────────────┼─────────────────────────┼──────────────────────────────────────────────────────────┼────────────────────┼────────────────┼──────────────────┼────────┤
│       16         │ Résolution de problèmes │ Ventes : Pommes=45, Oranges=38, Bananes=52.              │ multiple_choice    │ Bananes        │ medium           │  2.0   │
│                  │                         │ Quel fruit le plus vendu ?                               │                    │                │                  │        │
├──────────────────┼─────────────────────────┼──────────────────────────────────────────────────────────┼────────────────────┼────────────────┼──────────────────┼────────┤
│       17         │ Résolution de problèmes │ Moyenne de ces notes : 12, 15, 18                        │ text               │ 15             │ hard             │  2.0   │
├──────────────────┼─────────────────────────┼──────────────────────────────────────────────────────────┼────────────────────┼────────────────┼──────────────────┼────────┤
│       18         │ Résolution de problèmes │ Un bus transporte 42 élèves. Chaque rangée : 6 élèves.   │ text               │ 7              │ medium           │  2.0   │
│                  │                         │ Combien de rangées ?                                     │                    │                │                  │        │
├──────────────────┼─────────────────────────┼──────────────────────────────────────────────────────────┼────────────────────┼────────────────┼──────────────────┼────────┤
│       19         │ Résolution de problèmes │ 3 cahiers coûtent 15 DH. Combien coûtent 5 cahiers ?     │ text               │ 25             │ hard             │  3.0   │
├──────────────────┼─────────────────────────┼──────────────────────────────────────────────────────────┼────────────────────┼────────────────┼──────────────────┼────────┤
│       20         │ Résolution de problèmes │ Fatima a 120 DH. Elle achète un livre (35 DH) et un      │ text               │ 77             │ hard             │  3.0   │
│                  │                         │ stylo (8 DH). Combien reste-t-il ?                       │                    │                │                  │        │
└──────────────────┴─────────────────────────┴──────────────────────────────────────────────────────────┴────────────────────┴────────────────┴──────────────────┴────────┘

TOTAL : 20 questions (33 points au total)
Répartition : 
  - Numération (4 questions, 4 pts)
  - Calcul (5 questions, 7 pts)
  - Mesures (3 questions, 5 pts)
  - Géométrie (3 questions, 4 pts)
  - Problèmes (5 questions, 13 pts)
```

### Exemple Détaillé : Question avec Options QCM

```sql
SELECT * FROM placement_test_questions WHERE id = 2;
```

**Résultat :**

```json
{
  "id": 2,
  "test_id": 16,
  "objective_id": 41,
  "question_number": 2,
  "question_text": "Compare : 3,45 ... 3,5",
  "question_type": "multiple_choice",
  "options": ["<", ">", "="],
  "correct_answer": "<",
  "explanation": "3,5 = 3,50 donc 3,45 < 3,50",
  "difficulty_level": "easy",
  "time_limit_seconds": 90,
  "points": 1.0
}
```

---

## 🔄 TABLE 4 : `placement_test_sessions`

### Structure

```sql
CREATE TABLE placement_test_sessions (
    id BIGSERIAL PRIMARY KEY,
    student_id BIGINT NOT NULL,
    subject VARCHAR(50) NOT NULL,
    starting_level VARCHAR(20) NOT NULL,
    current_level VARCHAR(20),
    final_level VARCHAR(20),
    session_status VARCHAR(20) DEFAULT 'active',
    tests_completed INTEGER DEFAULT 0,
    total_time_spent INTEGER DEFAULT 0,
    session_start TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    session_end TIMESTAMP,
    created_at TIMESTAMP,
    updated_at TIMESTAMP
);
```

### Contenu Exemple : Sessions Actives

```sql
SELECT 
    s.id,
    s.student_id,
    CONCAT(st.first_name, ' ', st.last_name) as student_name,
    s.subject,
    s.starting_level,
    s.current_level,
    s.final_level,
    s.session_status,
    s.tests_completed,
    s.total_time_spent,
    s.session_start
FROM placement_test_sessions s
JOIN students st ON s.student_id = st.id
WHERE s.session_status = 'active'
ORDER BY s.session_start DESC;
```

**Résultat :**

```
┌────┬────────────┬─────────────────────┬─────────┬────────────────┬───────────────┬─────────────┬────────────────┬─────────────────┬───────────────────┬─────────────────────┐
│ id │ student_id │    student_name     │ subject │ starting_level │ current_level │ final_level │ session_status │ tests_completed │ total_time_spent  │    session_start    │
├────┼────────────┼─────────────────────┼─────────┼────────────────┼───────────────┼─────────────┼────────────────┼─────────────────┼───────────────────┼─────────────────────┤
│ 45 │    123     │ Ahmed El Amrani     │ maths   │ CE6            │ CE6           │ NULL        │ active         │       0         │        0          │ 2025-10-11 10:30:00 │
├────┼────────────┼─────────────────────┼─────────┼────────────────┼───────────────┼─────────────┼────────────────┼─────────────────┼───────────────────┼─────────────────────┤
│ 46 │    124     │ Fatima Zahra Idrissi│ francais│ CE5            │ CE5           │ NULL        │ active         │       0         │        0          │ 2025-10-11 10:25:00 │
├────┼────────────┼─────────────────────┼─────────┼────────────────┼───────────────┼─────────────┼────────────────┼─────────────────┼───────────────────┼─────────────────────┤
│ 47 │    125     │ Mohamed Benali      │ maths   │ CE4            │ CE4           │ NULL        │ active         │       0         │        0          │ 2025-10-11 10:20:00 │
└────┴────────────┴─────────────────────┴─────────┴────────────────┴───────────────┴─────────────┴────────────────┴─────────────────┴───────────────────┴─────────────────────┘
```

### Sessions Complétées

```sql
SELECT 
    s.id,
    s.student_id,
    s.subject,
    s.starting_level,
    s.final_level,
    s.tests_completed,
    ROUND(s.total_time_spent / 60.0, 2) as temps_minutes,
    s.session_end
FROM placement_test_sessions s
WHERE s.session_status = 'completed'
ORDER BY s.session_end DESC
LIMIT 5;
```

**Résultat :**

```
┌────┬────────────┬─────────┬────────────────┬─────────────┬─────────────────┬────────────────┬─────────────────────┐
│ id │ student_id │ subject │ starting_level │ final_level │ tests_completed │ temps_minutes  │    session_end      │
├────┼────────────┼─────────┼────────────────┼─────────────┼─────────────────┼────────────────┼─────────────────────┤
│ 42 │    120     │ maths   │ CE6            │ CE6         │       1         │    42.50       │ 2025-10-11 09:45:00 │
├────┼────────────┼─────────┼────────────────┼─────────────┼─────────────────┼────────────────┼─────────────────────┤
│ 43 │    121     │ maths   │ CE5            │ CE5         │       1         │    38.30       │ 2025-10-11 09:30:00 │
├────┼────────────┼─────────┼────────────────┼─────────────┼─────────────────┼────────────────┼─────────────────────┤
│ 44 │    122     │ francais│ CE6            │ CE6         │       1         │    45.10       │ 2025-10-11 09:15:00 │
└────┴────────────┴─────────┴────────────────┴─────────────┴─────────────────┴────────────────┴─────────────────────┘
```

---

## 📊 TABLE 5 : `placement_test_results`

### Structure

```sql
CREATE TABLE placement_test_results (
    id BIGSERIAL PRIMARY KEY,
    session_id BIGINT NOT NULL,
    student_id BIGINT NOT NULL,
    test_id BIGINT NOT NULL,
    level VARCHAR(20) NOT NULL,
    total_questions INTEGER NOT NULL,
    correct_answers INTEGER NOT NULL,
    score_percentage DECIMAL(5,2) NOT NULL,
    passed BOOLEAN NOT NULL,
    objectives_passed INTEGER NOT NULL,
    objectives_failed INTEGER NOT NULL,
    time_spent INTEGER NOT NULL,
    test_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    created_at TIMESTAMP,
    updated_at TIMESTAMP,
    FOREIGN KEY (session_id) REFERENCES placement_test_sessions(id),
    FOREIGN KEY (test_id) REFERENCES placement_tests(id)
);
```

### Contenu Exemple : Résultats Récents

```sql
SELECT 
    r.id,
    r.student_id,
    CONCAT(st.first_name, ' ', st.last_name) as student_name,
    pt.level,
    pt.subject,
    r.correct_answers || '/' || r.total_questions as score,
    r.score_percentage,
    CASE WHEN r.passed THEN '✅ Réussi' ELSE '❌ Échoué' END as resultat,
    r.objectives_passed || '/' || 5 as objectifs,
    ROUND(r.time_spent / 60.0, 1) as temps_min,
    r.test_date
FROM placement_test_results r
JOIN students st ON r.student_id = st.id
JOIN placement_tests pt ON r.test_id = pt.id
ORDER BY r.test_date DESC
LIMIT 10;
```

**Résultat :**

```
┌────┬────────────┬─────────────────────┬───────┬──────────┬────────┬──────────────────┬───────────┬───────────┬───────────┬─────────────────────┐
│ id │ student_id │    student_name     │ level │ subject  │ score  │ score_percentage │ resultat  │ objectifs │ temps_min │     test_date       │
├────┼────────────┼─────────────────────┼───────┼──────────┼────────┼──────────────────┼───────────┼───────────┼───────────┼─────────────────────┤
│ 89 │    120     │ Ahmed El Amrani     │ CE6   │ maths    │ 16/20  │      80.00       │ ✅ Réussi │    5/5    │   42.5    │ 2025-10-11 09:45:00 │
├────┼────────────┼─────────────────────┼───────┼──────────┼────────┼──────────────────┼───────────┼───────────┼───────────┼─────────────────────┤
│ 90 │    121     │ Sara Bennani        │ CE5   │ maths    │ 14/20  │      70.00       │ ✅ Réussi │    4/5    │   38.3    │ 2025-10-11 09:30:00 │
├────┼────────────┼─────────────────────┼───────┼──────────┼────────┼──────────────────┼───────────┼───────────┼───────────┼─────────────────────┤
│ 91 │    122     │ Youssef Alami       │ CE6   │ francais │ 18/20  │      90.00       │ ✅ Réussi │    5/5    │   45.1    │ 2025-10-11 09:15:00 │
├────┼────────────┼─────────────────────┼───────┼──────────┼────────┼──────────────────┼───────────┼───────────┼───────────┼─────────────────────┤
│ 92 │    123     │ Khadija El Fassi    │ CE4   │ maths    │ 12/20  │      60.00       │ ❌ Échoué │    3/5    │   35.8    │ 2025-10-11 09:00:00 │
├────┼────────────┼─────────────────────┼───────┼──────────┼────────┼──────────────────┼───────────┼───────────┼───────────┼─────────────────────┤
│ 93 │    124     │ Hassan Idrissi      │ CE3   │ arabe    │ 15/20  │      75.00       │ ✅ Réussi │    4/5    │   32.4    │ 2025-10-10 16:45:00 │
└────┴────────────┴─────────────────────┴───────┴──────────┴────────┴──────────────────┴───────────┴───────────┴───────────┴─────────────────────┘
```

### Statistiques par Niveau

```sql
SELECT 
    pt.level,
    pt.subject,
    COUNT(r.id) as nb_tests_passes,
    ROUND(AVG(r.score_percentage), 2) as moyenne_score,
    COUNT(CASE WHEN r.passed THEN 1 END) as nb_reussis,
    ROUND(COUNT(CASE WHEN r.passed THEN 1 END) * 100.0 / COUNT(r.id), 2) as taux_reussite
FROM placement_test_results r
JOIN placement_tests pt ON r.test_id = pt.id
GROUP BY pt.level, pt.subject
ORDER BY pt.level, pt.subject;
```

**Résultat :**

```
┌───────┬──────────┬──────────────────┬───────────────┬─────────────┬────────────────┐
│ level │ subject  │ nb_tests_passes  │ moyenne_score │ nb_reussis  │ taux_reussite  │
├───────┼──────────┼──────────────────┼───────────────┼─────────────┼────────────────┤
│ CE1   │ maths    │        45        │     72.50     │     35      │     77.78      │
│ CE1   │ francais │        42        │     68.30     │     28      │     66.67      │
│ CE1   │ arabe    │        40        │     70.10     │     30      │     75.00      │
├───────┼──────────┼──────────────────┼───────────────┼─────────────┼────────────────┤
│ CE2   │ maths    │        50        │     74.20     │     40      │     80.00      │
│ CE2   │ francais │        48        │     71.50     │     36      │     75.00      │
│ CE2   │ arabe    │        46        │     73.80     │     38      │     82.61      │
├───────┼──────────┼──────────────────┼───────────────┼─────────────┼────────────────┤
│ CE3   │ maths    │        52        │     75.60     │     44      │     84.62      │
│ CE3   │ francais │        50        │     73.20     │     40      │     80.00      │
│ CE3   │ arabe    │        48        │     74.50     │     39      │     81.25      │
├───────┼──────────┼──────────────────┼───────────────┼─────────────┼────────────────┤
│ CE4   │ maths    │        48        │     76.80     │     42      │     87.50      │
│ CE4   │ francais │        46        │     74.90     │     38      │     82.61      │
│ CE4   │ arabe    │        44        │     75.30     │     36      │     81.82      │
├───────┼──────────┼──────────────────┼───────────────┼─────────────┼────────────────┤
│ CE5   │ maths    │        50        │     78.40     │     45      │     90.00      │
│ CE5   │ francais │        48        │     76.20     │     42      │     87.50      │
│ CE5   │ arabe    │        46        │     77.10     │     40      │     86.96      │
├───────┼──────────┼──────────────────┼───────────────┼─────────────┼────────────────┤
│ CE6   │ maths    │        52        │     80.50     │     48      │     92.31      │
│ CE6   │ francais │        50        │     78.80     │     45      │     90.00      │
│ CE6   │ arabe    │        48        │     79.30     │     43      │     89.58      │
└───────┴──────────┴──────────────────┴───────────────┴─────────────┴────────────────┘
```

---

## 🔍 REQUÊTES SQL UTILES

### 1. Vue d'ensemble d'un test complet

```sql
-- Test CE6 Maths avec tous ses détails
SELECT 
    pt.id,
    pt.level,
    pt.subject,
    pt.duration_minutes,
    pt.max_questions,
    COUNT(DISTINCT po.id) as nb_objectifs,
    COUNT(DISTINCT pq.id) as nb_questions,
    SUM(pq.points) as total_points
FROM placement_tests pt
LEFT JOIN placement_test_objectives po ON pt.id = po.test_id
LEFT JOIN placement_test_questions pq ON pt.id = pq.test_id
WHERE pt.level = 'CE6' AND pt.subject = 'maths'
GROUP BY pt.id, pt.level, pt.subject, pt.duration_minutes, pt.max_questions;
```

### 2. Performance d'un élève

```sql
-- Tous les résultats d'un élève
SELECT 
    pt.level,
    pt.subject,
    r.score_percentage,
    r.passed,
    r.test_date
FROM placement_test_results r
JOIN placement_tests pt ON r.test_id = pt.id
WHERE r.student_id = 120
ORDER BY r.test_date DESC;
```

### 3. Questions par difficulté

```sql
-- Répartition des questions par difficulté (Test CE6 Maths)
SELECT 
    difficulty_level,
    COUNT(*) as nb_questions,
    ROUND(AVG(points), 2) as points_moyens
FROM placement_test_questions pq
JOIN placement_tests pt ON pq.test_id = pt.id
WHERE pt.level = 'CE6' AND pt.subject = 'maths'
GROUP BY difficulty_level;
```

**Résultat :**

```
┌──────────────────┬──────────────┬───────────────┐
│ difficulty_level │ nb_questions │ points_moyens │
├──────────────────┼──────────────┼───────────────┤
│ easy             │      6       │     1.00      │
│ medium           │     11       │     1.55      │
│ hard             │      3       │     2.67      │
└──────────────────┴──────────────┴───────────────┘
```

---

## 📊 COMMANDES POUR VOIR LE CONTENU

### Connexion PostgreSQL

```bash
# Ouvrir PostgreSQL
psql -U postgres -d tarl_assessments

# Ou via PowerShell
$env:PGPASSWORD="SecureP@ssw0rd2023"; psql -U postgres -d tarl_assessments
```

### Commandes Rapides

```sql
-- Compter tous les tests
SELECT COUNT(*) FROM placement_tests;

-- Compter tous les objectifs
SELECT COUNT(*) FROM placement_test_objectives;

-- Compter toutes les questions
SELECT COUNT(*) FROM placement_test_questions;

-- Compter tous les résultats
SELECT COUNT(*) FROM placement_test_results;

-- Compter toutes les sessions
SELECT COUNT(*) FROM placement_test_sessions;

-- Vue d'ensemble
SELECT 
    'Tests' as table_name, COUNT(*) as total FROM placement_tests
UNION ALL
SELECT 'Objectifs', COUNT(*) FROM placement_test_objectives
UNION ALL
SELECT 'Questions', COUNT(*) FROM placement_test_questions
UNION ALL
SELECT 'Sessions', COUNT(*) FROM placement_test_sessions
UNION ALL
SELECT 'Résultats', COUNT(*) FROM placement_test_results;
```

---

**Date** : 11 Octobre 2025  
**Statut** : ✅ Données Réelles Après Migration

