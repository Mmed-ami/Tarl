# Rapport sur la Table student_responses

## 📊 État Actuel

**Base de données:** `tarl_assessments`  
**Table:** `student_responses`  
**Statut:** ✅ Existe mais **vide** (0 enregistrements)

---

## 🏗️ Structure de la Table

La table `student_responses` contient les colonnes suivantes :

| Colonne | Type | Description |
|---------|------|-------------|
| `id` | INTEGER | Identifiant unique (clé primaire, auto-incrémenté) |
| `student_id` | INTEGER | ID de l'étudiant (obligatoire) |
| `subject` | VARCHAR(50) | Matière (obligatoire) - ex: maths, arabe, français |
| `level` | VARCHAR(10) | Niveau (obligatoire) - ex: CE1, CE2, CE3, CE4, CE5, CE6 |
| `question_number` | INTEGER | Numéro de la question (obligatoire) |
| `is_correct` | BOOLEAN | Réponse correcte ou non (obligatoire) |
| `created_at` | TIMESTAMP | Date de création (auto) |
| `updated_at` | TIMESTAMP | Date de mise à jour (auto) |

---

## 🔍 Index Créés (pour performance)

- **Clé primaire:** `student_responses_pkey` sur `id`
- **Index sur étudiant:** `idx_student_responses_student_id`
- **Index sur matière:** `idx_student_responses_subject`
- **Index sur niveau:** `idx_student_responses_level`
- **Index sur question:** `idx_student_responses_question_number`
- **Index sur correction:** `idx_student_responses_is_correct`
- **Index composites:**
  - `idx_student_responses_student_subject_level` (student_id, subject, level)
  - `idx_student_responses_level_question` (level, question_number)
  - `idx_student_responses_date` (student_id, subject, level, created_at)

---

## 📈 Données Actuelles

### Nombre d'enregistrements: **0**

**Aucune réponse d'étudiant n'a encore été enregistrée dans le système.**

---

## 📝 Autres Tables de Réponses (toutes vides)

| Table | Base de données | Enregistrements |
|-------|----------------|-----------------|
| `test_results` | tarl_assessments | 0 |
| `test_sessions` | tarl_assessments | 0 |
| `student_levels` | tarl_assessments | 0 |
| `assessments` | tarl_assessments | 0 |
| `assessment_questions` | tarl_assessments | 0 |
| `placement_test_results` | tarl_assessments | 0 |

---

## 👥 Utilisateurs Enregistrés

Le système contient des utilisateurs prêts à passer des tests :

- **Étudiants (STUDENT):** 612
- **Enseignants (TEACHER):** 11
- **Administrateurs (ADMIN):** 2

**Total:** 625 utilisateurs

---

## 💡 Conclusion

La table `student_responses` existe et est correctement structurée avec tous les index nécessaires pour de bonnes performances. Cependant, **aucun test n'a encore été passé** par les étudiants, d'où l'absence de données.

### Pour générer des données:

1. Les étudiants doivent se connecter à la plateforme
2. Passer des tests dans les différentes matières (maths, arabe, français)
3. Les réponses seront alors automatiquement enregistrées dans cette table

### Commandes utiles:

```bash
# Voir toutes les réponses
pwsh -File .\afficher-reponses-etudiants.ps1

# Vérifier l'état complet
pwsh -File .\verifier-donnees-completes.ps1

# Interroger directement la table
$env:PGPASSWORD = "SecureP@ssw0rd2023"
psql -h localhost -p 5433 -U postgres -d tarl_assessments -c "SELECT * FROM student_responses;"
```

---

**Date du rapport:** ${((Get-Date).ToString('yyyy-MM-dd HH:mm:ss'))}

