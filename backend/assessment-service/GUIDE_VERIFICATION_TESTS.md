# 📋 Guide de Vérification des Tests TARL

Ce guide vous explique comment vérifier que les résultats des tests sont correctement enregistrés dans la base de données.

## 🎯 Objectifs

1. Vérifier que le service assessment-service fonctionne
2. Soumettre un test via l'API
3. Vérifier que les résultats sont enregistrés dans PostgreSQL

---

## 📦 Prérequis

### 1. Service backend en cours d'exécution

```bash
# Dans backend/assessment-service
java -jar target/assessment-service-0.0.1-SNAPSHOT.jar
```

Le service doit être accessible sur `http://localhost:8082`

### 2. PostgreSQL client (psql)

Pour vérifier les résultats dans la base de données, vous avez besoin de `psql`.

**Vérification :**
```bash
psql --version
```

**Installation si nécessaire :**
- Téléchargez PostgreSQL depuis https://www.postgresql.org/download/
- Ou ajoutez psql au PATH : `C:\Program Files\PostgreSQL\16\bin`

---

## 🚀 Méthode 1 : Test via l'Interface Web

### Étapes :

1. **Ouvrez votre navigateur** sur `http://localhost:3001`

2. **Connectez-vous** avec un compte étudiant (ID: 818)

3. **Accédez au test** :
   ```
   http://localhost:3001/tarl-test?subject=maths&level=CE6
   ```

4. **Répondez aux questions** du test

5. **Cliquez sur "Terminer le test"**

6. **Vérifiez les résultats affichés** :
   - Score global
   - Scores par difficulté
   - Objectifs pédagogiques
   - Recommandations

7. **Vérifiez dans la base de données** :
   ```bash
   cd backend/assessment-service
   .\verify-results.bat
   ```

---

## 🤖 Méthode 2 : Test Automatisé via API (PowerShell)

Cette méthode teste directement l'API sans passer par l'interface.

### Exécution :

```powershell
# Dans backend/assessment-service
powershell -ExecutionPolicy Bypass -File test-submit-api.ps1
```

### Ce que fait le script :

1. ✓ Vérifie que le service est UP
2. ✓ Récupère le test CE6 Maths (ID: 6)
3. ✓ Récupère les questions du test
4. ✓ Génère des réponses simulées (80% correctes)
5. ✓ Soumet le test à l'API
6. ✓ Affiche les résultats reçus

### Résultat attendu :

```
========================================
  ✓ TEST SOUMIS AVEC SUCCÈS!
========================================

📊 RÉSULTATS:
  • ID Résultat: 123
  • Score Global: 75.5%
  • Questions totales: 20
  • Réponses correctes: 16
  • Erreurs: 4
  • Niveau recommandé: CE6
```

---

## 🗄️ Vérification dans la Base de Données

### Script automatique (Recommandé)

```bash
cd backend/assessment-service
.\verify-results.bat
```

Ce script affiche :
1. ✓ Tests disponibles
2. ✓ Résumés des tests complétés (10 derniers)
3. ✓ Détails des réponses (5 dernières)
4. ✓ Statistiques globales
5. ✓ Dernier test soumis (détails complets)
6. ✓ Questions avec erreurs

### Vérification manuelle (Alternative)

```bash
# Connexion à PostgreSQL
psql -U postgres -d tarl_assessments

# Vérifier les résultats
SELECT * FROM test_result_summary ORDER BY created_at DESC LIMIT 5;

# Vérifier les détails des réponses
SELECT * FROM student_answer_details ORDER BY created_at DESC LIMIT 10;

# Quitter
\q
```

---

## 📊 Tables de la Base de Données

### 1. `test_result_summary`
Contient le résumé de chaque test complété :
- `student_id` : ID de l'élève
- `test_id` : ID du test
- `score_global` : Score global (%)
- `score_easy`, `score_medium`, `score_hard` : Scores par difficulté
- `total_questions`, `correct_answers`, `total_errors`
- `recommended_level` : Niveau recommandé
- `objectifs_maitrises`, `objectifs_a_renforcer` : Objectifs pédagogiques
- `questions_avec_erreurs` : Détails des erreurs (JSONB)

### 2. `student_answer_details`
Contient chaque réponse individuelle :
- `student_id`, `test_id`, `question_id`
- `objective_id`, `objective_code`
- `student_answer`, `correct_answer`
- `is_correct` : Réponse correcte ou non
- `error_type` : Type d'erreur
- `error_analysis` : Analyse fine de l'erreur
- `difficulty_level` : Niveau de difficulté
- `time_spent_seconds` : Temps passé

---

## ✅ Critères de Validation

### Le test est considéré comme réussi si :

1. ✓ **Soumission réussie** : HTTP 200 OK
2. ✓ **Résultat affiché** : Frontend affiche les scores
3. ✓ **Enregistrement BDD** :
   - 1 ligne dans `test_result_summary`
   - N lignes dans `student_answer_details` (N = nombre de questions)
4. ✓ **Données cohérentes** :
   - Score calculé = (correct_answers / total_questions) * 100
   - Niveau recommandé basé sur le score
   - Objectifs identifiés correctement

---

## 🐛 Dépannage

### Erreur : "Service non disponible"

```bash
# Vérifiez que le service est démarré
curl http://localhost:8082/actuator/health
```

### Erreur : "psql : commande introuvable"

Ajoutez psql au PATH Windows :
```
C:\Program Files\PostgreSQL\16\bin
```

### Erreur : "Connection refused" à PostgreSQL

Vérifiez que PostgreSQL est démarré :
```bash
# Windows Services
services.msc
# Cherchez "postgresql-x64-16"
```

### Erreur 500 lors de la soumission

Vérifiez les logs du service :
```bash
# Dans le terminal où tourne assessment-service
# Recherchez les erreurs Java / Spring Boot
```

---

## 📝 Exemple de Résultat Complet

```json
{
  "id": 42,
  "testId": 6,
  "studentId": 818,
  "subject": "maths",
  "level": "CE6",
  "scoreGlobal": 75.5,
  "scoreFacile": 90.0,
  "scoreMoyenne": 70.0,
  "scoreDifficile": 60.0,
  "totalQuestions": 20,
  "correctAnswers": 16,
  "totalErrors": 4,
  "totalTimeSeconds": 1200,
  "averageTimePerQuestion": 60.0,
  "recommendedLevel": "CE6",
  "objectifsMaitrises": ["OBJ_ADD", "OBJ_SUB"],
  "objectifsARenforcer": ["OBJ_MULT"],
  "questionsAvecErreurs": [
    {
      "question_id": 45,
      "student_answer": "12",
      "correct_answer": "15",
      "error_type": "CALCUL",
      "error_analysis": "Erreur de calcul mineure"
    }
  ],
  "completedAt": "2025-10-18T03:45:00"
}
```

---

## 🎯 Checklist Finale

- [ ] Le service assessment-service est démarré
- [ ] Un test peut être soumis via l'interface web
- [ ] Les résultats s'affichent correctement
- [ ] Les données sont présentes dans `test_result_summary`
- [ ] Les détails sont présents dans `student_answer_details`
- [ ] Un élève ne peut pas repasser le même test
- [ ] Le message de blocage s'affiche si tentative de re-passage

---

## 📞 Besoin d'aide ?

Si les tests échouent, vérifiez :
1. Les logs du backend (erreurs Java/Spring)
2. Les logs du frontend (console navigateur F12)
3. Les connexions PostgreSQL
4. Les ports (8082 pour backend, 3001 pour frontend)

