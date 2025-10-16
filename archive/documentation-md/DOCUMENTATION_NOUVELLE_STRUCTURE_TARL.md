# 🎓 DOCUMENTATION - NOUVELLE STRUCTURE SIMPLIFIÉE TARL

**Date de migration :** 12 octobre 2025  
**Base de données :** `tarl_assessments`

---

## ✅ RÉSUMÉ DE LA MIGRATION

### 📊 Ancienne Structure (SUPPRIMÉE)
- ❌ **15 tables** complexes et redondantes
- ❌ Duplications : `assessments`, `test_sessions`, `test_results`
- ❌ Tables vides : `h5p_test_results`, `student_placement_levels`, etc.
- ❌ Structure difficile à maintenir

### ✅ Nouvelle Structure (CRÉÉE)
- ✅ **7 tables** simples et efficaces (dont 1 table de backup)
- ✅ Pas de duplications
- ✅ Structure claire et maintenable
- ✅ Données initiales pour CE6 (Maths, Français, Arabe)

---

## 📋 TABLES DE LA NOUVELLE STRUCTURE

### 1️⃣ **tarl_assessments** - Tests TARL Principaux
**Rôle :** Contient les tests de positionnement TARL par niveau et matière

**Colonnes principales :**
- `assessment_id` (PK) : Identifiant unique du test
- `level` : Niveau (CE1 à CE6)
- `subject` : Matière (Mathématiques, Français, Arabe)
- `title` : Titre du test
- `objectives` (JSONB) : Liste des 10 objectifs pédagogiques
- `h5p_link` : Lien vers le contenu H5P interactif
- `duration_minutes` : Durée du test (défaut: 30 min)
- `max_questions` : Nombre maximum de questions (défaut: 10)
- `passing_threshold` : Seuil de réussite (défaut: 70%)

**Exemple de données :**
```sql
SELECT * FROM tarl_assessments WHERE level='CE6' AND subject='Mathématiques';
```

---

### 2️⃣ **tarl_results** - Résultats des Élèves
**Rôle :** Stocke les résultats détaillés de chaque élève après un test

**Colonnes principales :**
- `result_id` (PK) : Identifiant unique du résultat
- `student_id` : ID de l'élève
- `assessment_id` (FK) : Référence au test passé
- `score` : Score obtenu
- `total_questions` : Nombre total de questions
- `correct_answers` : Nombre de bonnes réponses
- `error_types` (JSONB) : Types d'erreurs {"lecture":2, "calcul":3}
- `objectives_results` (JSONB) : Performance par objectif {"objectif_1":80, "objectif_2":50}
- `level_recommendation` : Niveau recommandé
- `parcours_recommendation` : Parcours recommandé (1, 2 ou 3)
- `passed` : Test réussi (true/false)

**Exemple d'utilisation :**
```sql
-- Insérer un résultat
INSERT INTO tarl_results (
    student_id, assessment_id, score, total_questions, correct_answers,
    error_types, objectives_results, passed
) VALUES (
    1001, 1, 85.5, 10, 9,
    '{"calcul":1}'::jsonb,
    '{"objectif_1":100, "objectif_2":90, "objectif_3":80}'::jsonb,
    true
);
```

---

### 3️⃣ **tarl_objectives** - Objectifs Pédagogiques
**Rôle :** Stocke les objectifs réutilisables pour chaque niveau et matière

**Colonnes principales :**
- `objective_id` (PK) : Identifiant unique
- `level` : Niveau (CE1-CE6)
- `subject` : Matière
- `objective_number` : Numéro de l'objectif (1-10)
- `objective_text` : Texte de l'objectif
- `objective_text_ar` : Texte en arabe (optionnel)

**Objectifs actuels :**
- ✅ 10 objectifs pour CE6 - Mathématiques
- ✅ 10 objectifs pour CE6 - Français
- ✅ 10 objectifs pour CE6 - Arabe

**Exemple de requête :**
```sql
-- Récupérer les objectifs de Français CE6
SELECT objective_number, objective_text 
FROM tarl_objectives 
WHERE level='CE6' AND subject='Français'
ORDER BY objective_number;
```

---

### 4️⃣ **tarl_questions** - Questions des Tests
**Rôle :** Contient toutes les questions pour chaque test

**Colonnes principales :**
- `question_id` (PK) : Identifiant unique
- `assessment_id` (FK) : Test associé
- `objective_number` : Objectif pédagogique (1-10)
- `question_text` : Texte de la question
- `question_type` : Type (MULTIPLE_CHOICE, TRUE_FALSE, FILL_BLANK, DRAG_DROP)
- `options` (JSONB) : Choix de réponse
- `correct_answer` : Bonne réponse
- `explanation` : Explication de la réponse
- `difficulty_level` : Difficulté (easy, medium, hard)
- `points` : Points attribués (défaut: 1.00)

**Exemple d'ajout de question :**
```sql
INSERT INTO tarl_questions (
    assessment_id, objective_number, question_number,
    question_text, question_type, options, correct_answer, difficulty_level
) VALUES (
    1, 1, 1,
    'Résoudre : x + 5 = 12',
    'MULTIPLE_CHOICE',
    '{"A":"x = 5", "B":"x = 7", "C":"x = 17", "D":"x = 6"}'::jsonb,
    'B',
    'easy'
);
```

---

### 5️⃣ **tarl_sessions** - Sessions d'Évaluation Adaptative
**Rôle :** Track le parcours adaptatif de l'élève à travers plusieurs tests

**Colonnes principales :**
- `session_id` (PK) : Identifiant unique
- `student_id` : ID de l'élève
- `subject` : Matière
- `starting_level` : Niveau de départ
- `current_level` : Niveau actuel
- `final_level` : Niveau final validé
- `session_status` : Statut (active, completed, abandoned)
- `tests_completed` : Nombre de tests passés
- `total_time_spent` : Temps total en secondes

**Exemple de flux :**
```
Élève commence au CE3 → Échoue → Descend au CE2 → Réussit → Niveau final = CE2
```

---

### 6️⃣ **tarl_student_levels** - Niveaux Validés des Élèves
**Rôle :** Garde l'historique des niveaux validés par élève et matière

**Colonnes principales :**
- `level_id` (PK) : Identifiant unique
- `student_id` : ID de l'élève
- `subject` : Matière
- `validated_level` : Niveau validé (CE1-CE6)
- `validation_date` : Date de validation
- `session_id` (FK) : Session qui a validé ce niveau
- `is_current` : Si c'est le niveau actuel (true) ou historique (false)

**Contrainte :** Un seul niveau actuel par élève et matière

---

### 7️⃣ **backup_old_data** - Sauvegarde de l'Ancienne Structure
**Rôle :** Contient une sauvegarde JSON des anciennes données

**Ne pas utiliser directement** - Sert uniquement de backup en cas de besoin

---

## 🎯 VUES CRÉÉES

### **v_student_statistics** - Statistiques par Élève
```sql
SELECT * FROM v_student_statistics WHERE student_id = 1001;
```

Retourne :
- Nombre total de tentatives
- Score moyen
- Meilleur score
- Nombre de tests réussis
- Date de la dernière tentative

### **v_current_student_levels** - Niveaux Actuels
```sql
SELECT * FROM v_current_student_levels WHERE student_id = 1001;
```

Retourne le niveau actuel validé pour chaque matière.

---

## ⚡ FONCTIONS UTILES

### **calculate_parcours_recommendation(errors, score)**
Calcule le parcours recommandé en fonction des erreurs et du score

```sql
SELECT calculate_parcours_recommendation(2, 85.5);
-- Retourne: "Parcours 3" (Avancé)
```

**Logique :**
- Score ≥ 80% et ≤ 2 erreurs → **Parcours 3** (Avancé)
- Score ≥ 60% et ≤ 5 erreurs → **Parcours 2** (Intermédiaire)
- Sinon → **Parcours 1** (Basique)

### **get_next_test_recommendation(current_level, passed)**
Détermine le prochain niveau à tester

```sql
SELECT get_next_test_recommendation('CE3', true);
-- Retourne: "CE4" (monte d'un niveau)

SELECT get_next_test_recommendation('CE3', false);
-- Retourne: "CE2" (descend d'un niveau)
```

---

## 📊 DONNÉES INITIALES CRÉÉES

### Tests créés :
1. **CE6 - Mathématiques** : 10 objectifs, 30 min, seuil 70%
2. **CE6 - Français** : 10 objectifs, 30 min, seuil 70%
3. **CE6 - Arabe** : 10 objectifs, 30 min, seuil 70%

### Objectifs créés : 30 au total
- 10 pour CE6 - Mathématiques
- 10 pour CE6 - Français
- 10 pour CE6 - Arabe

---

## 🔧 PROCHAINES ÉTAPES

### ✅ FAIT
- [x] Sauvegarde des anciennes données
- [x] Suppression des 15 anciennes tables
- [x] Création de la nouvelle structure (7 tables)
- [x] Insertion des objectifs CE6
- [x] Création des tests CE6
- [x] Création des vues et fonctions utiles

### 📝 À FAIRE
- [ ] Créer les tests pour CE1 à CE5 (15 tests supplémentaires)
- [ ] Ajouter les objectifs pour CE1 à CE5 (120 objectifs)
- [ ] Créer les questions pour chaque test (environ 180 questions)
- [ ] Intégrer avec le backend Java Spring Boot
- [ ] Mettre à jour les controllers et services
- [ ] Ajouter les liens H5P pour chaque test
- [ ] Créer l'algorithme IA de recommandation de parcours

---

## 🔗 INTÉGRATION H5P

### Comment ajouter un lien H5P à un test ?

```sql
UPDATE tarl_assessments
SET h5p_link = 'https://votre-h5p-server.com/test/ce6-maths'
WHERE assessment_id = 1;
```

### Types d'activités H5P recommandées :
- ✅ QCM interactifs (Quiz)
- ✅ Texte à trous (Fill in the Blanks)
- ✅ Associations (Matching)
- ✅ Glisser-déposer (Drag & Drop)
- ✅ Compréhension orale ou écrite

---

## 📈 EXEMPLES D'UTILISATION

### 1. Créer un test pour un niveau

```sql
INSERT INTO tarl_assessments (level, subject, title, description, objectives, duration_minutes, max_questions)
VALUES (
    'CE5',
    'Mathématiques',
    'Test de positionnement CE5 - Mathématiques',
    'Évaluation des compétences mathématiques de niveau CE5',
    '["Objectif 1", "Objectif 2", ..., "Objectif 10"]'::jsonb,
    30,
    10
);
```

### 2. Enregistrer le résultat d'un élève

```sql
INSERT INTO tarl_results (
    student_id, assessment_id, score, total_questions, correct_answers,
    error_types, objectives_results, level_recommendation, passed
) VALUES (
    1001,
    1,
    75.0,
    10,
    8,
    '{"calcul":2}'::jsonb,
    '{"objectif_1":90, "objectif_2":70, "objectif_3":80}'::jsonb,
    'CE6',
    true
);
```

### 3. Créer une session adaptative

```sql
-- Démarrer une session
INSERT INTO tarl_sessions (student_id, subject, starting_level, current_level, session_status)
VALUES (1001, 'Mathématiques', 'CE3', 'CE3', 'active')
RETURNING session_id;

-- Mettre à jour après chaque test
UPDATE tarl_sessions
SET current_level = 'CE4', tests_completed = tests_completed + 1
WHERE session_id = 1;

-- Terminer la session
UPDATE tarl_sessions
SET session_status = 'completed', final_level = 'CE4', session_end = CURRENT_TIMESTAMP
WHERE session_id = 1;
```

### 4. Valider le niveau d'un élève

```sql
-- Désactiver l'ancien niveau actuel
UPDATE tarl_student_levels
SET is_current = FALSE
WHERE student_id = 1001 AND subject = 'Mathématiques' AND is_current = TRUE;

-- Créer le nouveau niveau actuel
INSERT INTO tarl_student_levels (student_id, subject, validated_level, level_display_name, session_id)
VALUES (1001, 'Mathématiques', 'CE4', 'Cours Élémentaire 4', 1);
```

### 5. Obtenir les statistiques d'un élève

```sql
-- Statistiques détaillées
SELECT * FROM v_student_statistics WHERE student_id = 1001;

-- Niveau actuel
SELECT * FROM v_current_student_levels WHERE student_id = 1001;

-- Historique des résultats
SELECT 
    a.level,
    a.subject,
    r.score,
    r.passed,
    r.date_taken
FROM tarl_results r
JOIN tarl_assessments a ON r.assessment_id = a.assessment_id
WHERE r.student_id = 1001
ORDER BY r.date_taken DESC;
```

---

## 🧠 ALGORITHME DE RECOMMANDATION

### Logique de navigation adaptative :

```
1. L'élève commence au niveau de sa classe (ou CE3 par défaut)
2. Il passe le test de ce niveau
3. Si réussite (≥ 70%) :
   - Monter d'un niveau (CE3 → CE4)
   - Continuer jusqu'à échouer ou atteindre CE6
4. Si échec (< 70%) :
   - Descendre d'un niveau (CE3 → CE2)
   - Continuer jusqu'à réussir ou atteindre CE1
5. Le niveau final est le dernier niveau réussi
6. Recommander un parcours selon les erreurs
```

### Exemple de parcours :
```
Élève X : Classe CE4
└─ Test CE4 → 65% (ÉCHEC) → Descendre
   └─ Test CE3 → 55% (ÉCHEC) → Descendre
      └─ Test CE2 → 78% (RÉUSSITE) → NIVEAU VALIDÉ = CE2
         └─ Analyse des erreurs → Recommandation : Parcours 2
```

---

## 🎓 OBJECTIFS PÉDAGOGIQUES CE6

### Mathématiques (10 objectifs)
1. Résoudre des équations simples à une inconnue
2. Comprendre la notion de proportionnalité
3. Utiliser les fractions dans des contextes concrets
4. Calculer des aires et périmètres de figures composées
5. Lire et interpréter des graphiques et tableaux
6. Effectuer des conversions d'unités
7. Identifier les types d'angles et de triangles
8. Résoudre des problèmes de logique mathématique
9. Appliquer les règles de priorités des opérations
10. Comprendre la notion de pourcentage

### Français (10 objectifs)
1. Identifier le sujet et le verbe dans une phrase
2. Conjuguer les verbes au passé composé
3. Comprendre un texte narratif
4. Identifier les types de phrases
5. Utiliser les accords en genre et en nombre
6. Employer correctement les homophones grammaticaux
7. Enrichir le vocabulaire à travers la lecture
8. Rédiger un court texte descriptif
9. Identifier les compléments circonstanciels
10. Lire à haute voix avec fluidité

### Arabe (10 objectifs)
1. قراءة النصوص بطلاقة وفهمها (Lire les textes avec fluidité)
2. تحديد الفكرة العامة والأفكار الجزئية (Identifier l'idée principale)
3. استعمال قواعد النحو الأساسية (Utiliser les règles grammaticales)
4. التمييز بين أنواع الجمل (Distinguer les types de phrases)
5. تصريف الأفعال في الزمن الماضي والمضارع (Conjuguer les verbes)
6. إثراء الرصيد اللغوي (Enrichir le vocabulaire)
7. كتابة فقرة قصيرة (Rédiger un paragraphe)
8. استخراج المعلومات من النصوص (Extraire des informations)
9. توظيف علامات الترقيم (Utiliser la ponctuation)
10. قراءة الشعر واستنتاج معانيه (Lire la poésie)

---

## 🔒 SÉCURITÉ ET MAINTENANCE

### Backup automatique
La table `backup_old_data` contient une copie JSON de toutes les anciennes données.

### Triggers actifs
Toutes les tables ont un trigger `update_updated_at` qui met à jour automatiquement la colonne `updated_at`.

### Contraintes de données
- Les niveaux sont limités à CE1-CE6
- Les matières sont limitées à Mathématiques, Français, Arabe
- Les objectifs sont numérotés de 1 à 10
- Les types de questions sont limités à 4 types
- Les difficultés sont limitées à easy, medium, hard

---

## 📞 SUPPORT

Pour toute question ou problème :
1. Consulter cette documentation
2. Vérifier la table `backup_old_data` si besoin de restaurer
3. Utiliser les vues pour les requêtes courantes
4. Utiliser les fonctions utilitaires pour les calculs

---

**Fin de la documentation**

**Dernière mise à jour :** 12 octobre 2025

