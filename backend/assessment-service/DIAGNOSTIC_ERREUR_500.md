# 🔴 Diagnostic : Erreur 500 lors de la soumission du test

## 📋 Résumé du Problème

**Symptôme** : Erreur 500 (Internal Server Error) lors de `POST /api/tests/6/submit`

**État actuel** :
- ✅ Service UP (http://localhost:8082/actuator/health)
- ✅ Test récupéré avec succès (ID: 6, 30 questions)
- ✅ Questions chargées correctement
- ❌ **ÉCHEC** lors de la soumission des réponses

---

## 🔍 Causes Possibles

### 1. Le service tourne avec l'ANCIENNE version
**Probabilité : ÉLEVÉE** 🔴

Le service qui tourne actuellement a peut-être été démarré AVANT :
- Les corrections du code Java (NullPointerException)
- La mise à jour du port Docker (5433)
- La migration de la base de données

**Solution** : Redémarrer le service
```bash
# Arrêter (Ctrl+C)
# Puis relancer :
java -jar target\assessment-service-0.0.1-SNAPSHOT.jar
```

### 2. Base de données incomplète
**Probabilité : MOYENNE** 🟡

Les tables peuvent ne pas avoir toutes les colonnes :
- `test_results` devrait avoir 37 colonnes
- `student_answer_details` devrait exister avec 17 colonnes

**Vérification** :
```sql
-- Dans Docker PostgreSQL
docker exec tarl_postgres psql -U postgres -d tarl_assessments -c "SELECT COUNT(*) FROM information_schema.columns WHERE table_name='test_results';"
```

**Solution** : Exécuter la migration
```bash
docker exec -i tarl_postgres psql -U postgres -d tarl_assessments < create-student-answer-details.sql
```

### 3. Port PostgreSQL incorrect
**Probabilité : MOYENNE** 🟡

Le service peut essayer de se connecter au port 5432 au lieu de 5433 (Docker).

**Vérification dans les logs** :
```
spring.datasource.url: jdbc:postgresql://localhost:5433/tarl_assessments
```

Si vous voyez `5432`, c'est incorrect !

**Solution** : Vérifier `application.properties`

### 4. Questions sans objectif (objective_id NULL)
**Probabilité : ÉLEVÉE** 🔴

Le code essaie d'accéder à `question.getObjective().getCode()` mais certaines questions n'ont pas d'objectif associé.

**Vérification** :
```sql
SELECT COUNT(*) FROM questions WHERE objective_id IS NULL;
```

**Solution** : Code déjà corrigé avec filtres `.filter(a -> a.getObjectiveCode() != null)`

---

## ✅ Solutions Appliquées (à vérifier)

### Code Java corrigé
- [x] Filtrage des `objectiveCode` null (4 endroits)
- [x] Filtrage des `errorType` null
- [x] Try-catch autour du calcul des objectifs
- [x] Valeurs par défaut pour tableaux vides
- [x] Service recompilé (`mvn clean install`)

### Configuration mise à jour
- [x] Port PostgreSQL = 5433 dans `application.properties`
- [x] Port Redis = 6379 (localhost)
- [x] Profil Docker créé (`application-docker.properties`)

### Base de données migrée
- [x] Table `test_results` étendue (37 colonnes)
- [x] Table `student_answer_details` créée (17 colonnes)
- [x] Index optimisés

---

## 🔧 Plan d'Action

### Étape 1 : Vérifier la version du service

```bash
# Vérifier la date de compilation du JAR
dir target\assessment-service-0.0.1-SNAPSHOT.jar
```

La date devrait être récente (après 09:07:32 aujourd'hui).

### Étape 2 : Redémarrer le service

```bash
# Dans le terminal où tourne le service : Ctrl+C
# Puis :
cd backend\assessment-service
java -jar target\assessment-service-0.0.1-SNAPSHOT.jar
```

### Étape 3 : Vérifier les logs au démarrage

Cherchez dans les logs :
```
✅ HikariPool-1 - Start completed.
✅ Started AssessmentServiceApplication
✅ spring.datasource.url: jdbc:postgresql://localhost:5433/tarl_assessments
```

### Étape 4 : Tester à nouveau

```powershell
cd backend\assessment-service
powershell -ExecutionPolicy Bypass -File test-simple.ps1
```

---

## 📊 État des Corrections

| Composant | État | Notes |
|-----------|------|-------|
| Code Java | ✅ Corrigé | NullPointerException gérées |
| JAR recompilé | ✅ Fait | 18/10/2025 09:07:32 |
| Config Docker | ✅ Corrigé | Port 5433 |
| Table test_results | ✅ Migré | 37 colonnes |
| Table student_answer_details | ✅ Créé | 17 colonnes |
| **Service redémarré** | ❓ **À VÉRIFIER** | **CRITIQUE** |

---

## 🎯 Test de Validation

Une fois le service redémarré, le test devrait afficher :

```
[1/6] Verification du service... ✓
[2/6] Recuperation du test... ✓
[3/6] Recuperation des questions... ✓
[4/6] Preparation des reponses... ✓
[5/6] Soumission du test... ✓ Test soumis avec succes!
[6/6] Generation du rapport HTML... ✓

========================================
TEST TERMINE AVEC SUCCES
========================================

RESULTATS:
  Score Global:       XX.XX%
  Questions Totales:  30
  Reponses Correctes: XX
  Erreurs:            XX
  Niveau Recommande:  CEXX
```

---

## 📝 Logs Backend à Surveiller

### En cas de succès ✅
```
Analyse du test 6 pour l'élève 818
Test analysé avec succès. Score global: XX.XX%
```

### En cas d'erreur ❌
```
ERROR [...] NullPointerException: ...
ERROR [...] Could not commit JPA transaction
ERROR [...] PSQLException: ...
```

---

## 🆘 Si le problème persiste

1. **Vérifier les logs backend complets**
   - Chercher `ERROR` ou `Exception`
   - Noter le stack trace complet

2. **Vérifier la base de données**
   ```bash
   docker exec tarl_postgres psql -U postgres -d tarl_assessments -c "\d test_results"
   docker exec tarl_postgres psql -U postgres -d tarl_assessments -c "\d student_answer_details"
   ```

3. **Tester manuellement l'API**
   ```bash
   # Soumettre un test simple avec 1 seule réponse
   curl -X POST http://localhost:8082/api/tests/6/submit \
     -H "Content-Type: application/json" \
     -d '{
       "testId": 6,
       "studentId": 818,
       "subject": "maths",
       "level": "CE6",
       "answers": [
         {"questionId": 1, "studentAnswer": "test", "timeSpentSeconds": 30}
       ]
     }'
   ```

4. **Consulter les logs Docker PostgreSQL**
   ```bash
   docker logs tarl_postgres --tail 100
   ```

---

## ✅ Checklist Finale

Avant de relancer le test, vérifiez :

- [ ] Le service a été redémarré depuis la dernière compilation
- [ ] Les logs montrent la connexion au port 5433
- [ ] La table `test_results` a 37 colonnes
- [ ] La table `student_answer_details` existe
- [ ] Docker PostgreSQL est en cours d'exécution
- [ ] Aucune erreur dans les logs au démarrage

---

## 📞 Résumé

**Problème principal** : Le service tourne probablement avec l'ancienne version du code.

**Solution rapide** : **REDÉMARRER LE SERVICE** avec `java -jar target\assessment-service-0.0.1-SNAPSHOT.jar`

**Validation** : Exécuter `test-simple.ps1` - devrait réussir sans erreur 500.

---

*Diagnostic généré le : 18/10/2025*

