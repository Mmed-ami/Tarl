# 📚 Questions Pédagogiques TARL - Guide Complet

## 🎯 Objectif

Créer **540 questions pédagogiques** pour évaluer les élèves selon la méthode TARL (Teaching at the Right Level).

## 📊 Structure Complète

| Matière | Niveaux | Objectifs/niveau | Questions/objectif | Total |
|---------|---------|------------------|-------------------|-------|
| **Mathématiques** | CE1-CE6 | 10 | 3 (F, M, D) | **180 ✅** |
| **Français** | CE1-CE6 | 10 | 3 (F, M, D) | **180 ⏳** |
| **Arabe** | CE1-CE6 | 10 | 3 (F, M, D) | **180 ⏳** |
| **TOTAL** | 6 | 180 | 1620 | **540** |

- F = Facile, M = Moyenne, D = Difficile

---

## ✅ Fichiers Créés

### 1. Mathématiques (180 questions - COMPLET)

#### Partie 1 : CE1, CE2, CE3 (90 questions)
**Fichier** : `QUESTIONS_PEDAGOGIQUES_COMPLETES_TARL.sql`

**Contenu** :
- ✅ CE1 : Compter jusqu'à 100, Addition/Soustraction, Formes, Pairs/Impairs...
- ✅ CE2 : Addition/Soustraction 1000, Tables multiplication, Division, Fractions...
- ✅ CE3 : Multiplication 10000, Fractions, Périmètre/Aire, Décimaux, Angles...

**Import** :
```bash
psql -U postgres -d tarl_assessments -f QUESTIONS_PEDAGOGIQUES_COMPLETES_TARL.sql
```

#### Partie 2 : CE4, CE5, CE6 (90 questions)
**Fichier** : `QUESTIONS_COMPLETE_PART2_CE4_CE5_CE6_MATHS.sql`

**Contenu** :
- ✅ CE4 : Nombres jusqu'à 1 million, Fractions équivalentes, Aires/Périmètres, Pourcentages...
- ✅ CE5 : Nombres jusqu'à 10 millions, Vitesse/Distance/Temps, Volumes, Moyennes...
- ✅ CE6 : Milliards, Puissances, Équations, Échelles, Probabilités...

**Import** :
```bash
psql -U postgres -d tarl_assessments -f QUESTIONS_COMPLETE_PART2_CE4_CE5_CE6_MATHS.sql
```

### 2. Français (30 questions créées, 150 à compléter)

**Fichier** : `QUESTIONS_FRANCAIS_COMPLETE_180Q.sql`

**Contenu** :
- ✅ CE1 (30 questions) : Alphabet, Voyelles/Consonnes, Articles, Masculin/Féminin, Ponctuation, Pluriel
- ⏳ CE2-CE6 (150 questions) : À compléter

**Import** :
```bash
psql -U postgres -d tarl_assessments -f QUESTIONS_FRANCAIS_COMPLETE_180Q.sql
```

### 3. Arabe (180 questions à créer)

**Status** : ⏳ À créer
**Objectifs suggérés par niveau** :
- CE1 : Alphabet arabe, Voyelles courtes/longues, Lecture de mots simples...
- CE2 : Conjugaison simple, Grammaire de base...
- CE3-CE6 : Analyse grammaticale, Compréhension de texte...

---

## 📝 Exemples de Questions par Difficulté

### Facile ⭐
```sql
'Combien de lettres y a-t-il dans l''alphabet français ?'
Options : 20, 24, 25, **26** ✅
```

### Moyenne ⭐⭐
```sql
'Combien font 450 + 275 ?'
Options : 625, 675, 700, **725** ✅
```

### Difficile ⭐⭐⭐
```sql
'Un fermier a 650 poules. Il en vend 185. Combien lui en reste-t-il ?'
Réponse courte : **465** ✅
```

---

## 🚀 Comment Utiliser

### 1. Importer les Questions Existantes

```powershell
# Depuis le dossier database/
cd C:\Users\Toshiba\Desktop\STIDRAK\Plateforme_Tarl\database

# Importer Mathématiques CE1-CE3
psql -U postgres -d tarl_assessments -f QUESTIONS_PEDAGOGIQUES_COMPLETES_TARL.sql

# Importer Mathématiques CE4-CE6
psql -U postgres -d tarl_assessments -f QUESTIONS_COMPLETE_PART2_CE4_CE5_CE6_MATHS.sql

# Importer Français CE1
psql -U postgres -d tarl_assessments -f QUESTIONS_FRANCAIS_COMPLETE_180Q.sql
```

### 2. Vérifier l'Import

```sql
-- Se connecter à la base
\c tarl_assessments

-- Compter les questions par matière et niveau
SELECT 
    p.subject as matiere,
    p.level as niveau,
    COUNT(q.id) as nb_questions
FROM placement_tests p
LEFT JOIN objectives o ON o.placement_test_id = p.id
LEFT JOIN questions q ON q.objective_id = o.id
GROUP BY p.subject, p.level
ORDER BY p.subject, p.level;
```

### 3. Tester une Question

```sql
-- Afficher une question aléatoire de CE1 Mathématiques
SELECT 
    o.title as objectif,
    q.question_text,
    q.difficulty_level,
    q.correct_answer
FROM questions q
JOIN objectives o ON q.objective_id = o.id
JOIN placement_tests p ON o.placement_test_id = p.id
WHERE p.level = 'CE1' AND p.subject = 'MATHS'
ORDER BY RANDOM()
LIMIT 1;
```

---

## 📋 Modèle pour Créer les Questions Manquantes

### Template SQL

```sql
-- ============================================
-- NIVEAU : [CE2/CE3/CE4/CE5/CE6]
-- MATIÈRE : [FRANÇAIS/ARABE]
-- OBJECTIF : [Nom de l'objectif]
-- ============================================

-- 1. Créer l'objectif
INSERT INTO objectives (placement_test_id, objective_number, title, title_ar, code, competency_domain)
VALUES (
    [placement_test_id],  -- ID du test (voir table placement_tests)
    [numero],              -- Numéro de l'objectif (1-10)
    '[Titre français]',
    '[العنوان بالعربية]',
    '[CE2-FR-OBJ-01]',    -- Code unique
    '[Domaine]'            -- Ex: Grammaire, Lecture, Conjugaison...
);

-- 2. Créer les 3 questions

-- Question FACILE
INSERT INTO questions (objective_id, question_text, question_type, difficulty_level, difficulty_order, correct_answer, option_a, option_b, option_c, option_d, explanation, points) 
VALUES (
    (SELECT id FROM objectives WHERE code = '[CE2-FR-OBJ-01]'),
    '[Texte de la question facile ?]',
    'MULTIPLE_CHOICE',  -- ou 'SHORT_ANSWER'
    'FACILE',
    1,
    'A',  -- ou 'B', 'C', 'D' pour QCM, ou la réponse directe pour SHORT_ANSWER
    '[Option A]',
    '[Option B]',
    '[Option C]',
    '[Option D]',
    '[Explication de la bonne réponse]',
    1.0
);

-- Question MOYENNE
INSERT INTO questions (objective_id, question_text, question_type, difficulty_level, difficulty_order, correct_answer, option_a, option_b, option_c, option_d, explanation, points) 
VALUES (
    (SELECT id FROM objectives WHERE code = '[CE2-FR-OBJ-01]'),
    '[Texte de la question moyenne ?]',
    'MULTIPLE_CHOICE',
    'MOYENNE',
    2,
    'C',
    '[Option A]',
    '[Option B]',
    '[Option C correcte]',
    '[Option D]',
    '[Explication]',
    1.0
);

-- Question DIFFICILE
INSERT INTO questions (objective_id, question_text, question_type, difficulty_level, difficulty_order, correct_answer, explanation, points) 
VALUES (
    (SELECT id FROM objectives WHERE code = '[CE2-FR-OBJ-01]'),
    '[Question complexe nécessitant réflexion]',
    'SHORT_ANSWER',
    'DIFFICILE',
    3,
    '[réponse]',
    '[Explication détaillée]',
    1.0
);
```

---

## 🎓 Objectifs Suggérés par Matière

### Français (CE2-CE6)

#### CE2
1. Conjugaison présent (être, avoir, verbes 1er groupe)
2. Passé composé simple
3. Accord sujet-verbe
4. Pluriel des noms en -s, -x, -z
5. Homophones (a/à, et/est, son/sont)
6. Lecture compréhension (texte court)
7. Types de phrases (déclarative, interrogative, exclamative)
8. Noms propres et noms communs
9. Adjectifs qualificatifs
10. Production d'écrit simple

#### CE3
1. Futur simple
2. Imparfait
3. COD et COI (introduction)
4. Adverbes
5. Synonymes et antonymes
6. Préfixes et suffixes
7. Lecture compréhension (texte narratif)
8. Discours direct et indirect
9. Champs lexicaux
10. Rédaction d'un paragraphe

#### CE4-CE6
Continuer sur ce modèle avec complexité croissante...

### Arabe (CE1-CE6)

#### CE1
1. الحروف الهجائية (Alphabet)
2. الحركات القصيرة (Voyelles courtes : fatḥa, kasra, ḍamma)
3. الحروف المتشابهة (Lettres similaires)
4. كتابة كلمات بسيطة (Écriture de mots simples)
5. قراءة جمل قصيرة (Lecture de phrases courtes)
6. الضمائر (Pronoms)
7. المذكر والمؤنث (Masculin et féminin)
8. المفرد والجمع (Singulier et pluriel)
9. أدوات التعريف (Articles définis)
10. الأفعال البسيطة (Verbes simples)

---

## 📈 Progression Pédagogique

### Principes TARL

1. **Adaptation au niveau** : Les questions doivent permettre d'identifier le niveau réel de l'élève
2. **Progression graduelle** : Facile → Moyenne → Difficile
3. **Contexte concret** : Utiliser des situations de la vie quotidienne
4. **Feedback immédiat** : Chaque question a une explication claire

### Critères de Qualité

✅ Question claire et sans ambiguïté
✅ Options plausibles pour les QCM
✅ Niveau de difficulté approprié
✅ Explication pédagogique
✅ Basée sur le curriculum officiel marocain

---

## 🔧 Outils de Vérification

### Script de Vérification

```sql
-- Vérifier la complétude
SELECT 
    p.subject,
    p.level,
    COUNT(DISTINCT o.id) as objectifs,
    COUNT(q.id) as questions,
    COUNT(CASE WHEN q.difficulty_level = 'FACILE' THEN 1 END) as faciles,
    COUNT(CASE WHEN q.difficulty_level = 'MOYENNE' THEN 1 END) as moyennes,
    COUNT(CASE WHEN q.difficulty_level = 'DIFFICILE' THEN 1 END) as difficiles
FROM placement_tests p
LEFT JOIN objectives o ON o.placement_test_id = p.id
LEFT JOIN questions q ON q.objective_id = o.id
GROUP BY p.subject, p.level
ORDER BY p.subject, p.level;
```

---

## 📞 Support

Pour toute question ou besoin d'aide :
- Consulter la documentation TARL officielle
- Référence : Curriculum du Ministère de l'Éducation Nationale du Maroc
- Méthode TARL : [https://www.teachingattherightlevel.org/](https://www.teachingattherightlevel.org/)

---

## ✅ Checklist de Complétion

- [x] Mathématiques CE1-CE6 (180 questions)
- [x] Français CE1 (30 questions)
- [ ] Français CE2 (30 questions)
- [ ] Français CE3 (30 questions)
- [ ] Français CE4 (30 questions)
- [ ] Français CE5 (30 questions)
- [ ] Français CE6 (30 questions)
- [ ] Arabe CE1 (30 questions)
- [ ] Arabe CE2 (30 questions)
- [ ] Arabe CE3 (30 questions)
- [ ] Arabe CE4 (30 questions)
- [ ] Arabe CE5 (30 questions)
- [ ] Arabe CE6 (30 questions)

**Progression** : 210 / 540 questions (39% ✅)

---

*Dernière mise à jour : 16 octobre 2024*
*Version : 1.0*

