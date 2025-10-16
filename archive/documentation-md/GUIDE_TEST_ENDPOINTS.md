# 🧪 Guide de Test - Nouveaux Endpoints Placement Tests

## 🎯 Comment Tester les Nouveaux Endpoints

---

## 1️⃣ Démarrer les Services

### Backend (Port 8082)
```bash
cd backend/assessment-service
./mvnw spring-boot:run
```

### Frontend (Port 3001)
```bash
cd frontend
npm start
```

---

## 2️⃣ Se Connecter

1. Aller sur: `http://localhost:3001`
2. Se connecter en tant qu'**Admin**
3. Naviguer vers: **Dashboard** → Onglet **Tests**

---

## 3️⃣ Tester avec l'Interface Web

### Vue d'Ensemble
- L'interface affiche les niveaux (CE1-CE6) dans la sidebar
- Pour chaque niveau, 3 matières: Mathématiques, Français, Arabe
- Chaque matière contient des objectifs avec leurs questions

### Tests à Effectuer:

#### ✅ Test 1: Affichage des Données
1. Sélectionner **CE6**
2. Vérifier que les objectifs s'affichent pour Mathématiques
3. Vérifier la console navigateur pour les logs API

**Résultat attendu:**
```
🔄 Récupération des tests pour la matière: CE6/Mathématiques
✅ Objectifs chargés depuis la base de données
```

#### ✅ Test 2: Créer un Objectif (À implémenter dans l'UI)
Le bouton "Ajouter un objectif" est visible mais pas encore fonctionnel.

---

## 4️⃣ Tester avec Postman/Insomnia

### 🔐 Obtenir le Token

1. Se connecter via l'interface web
2. Ouvrir les DevTools (F12)
3. Onglet **Application** → **Local Storage**
4. Copier le token JWT

---

### 📝 Exemples de Requêtes

#### 1. Récupérer les Objectifs (GET)
```http
GET http://localhost:8082/api/placement-tests/ce6/maths/objectives
Authorization: Bearer YOUR_TOKEN_HERE
```

**Réponse attendue:**
```json
[
  {
    "id": 1,
    "testId": 1,
    "objectiveNumber": 1,
    "title": "Numération et Sens du Nombre",
    "description": "Lire, écrire, comparer les nombres...",
    "questionsCount": 4,
    "questions": [
      {
        "id": 1,
        "questionNumber": 1,
        "questionText": "Écris en chiffres le nombre suivant...",
        "correctAnswer": "4023"
      }
    ]
  }
]
```

---

#### 2. Créer un Objectif (POST)
```http
POST http://localhost:8082/api/placement-tests/objectives
Authorization: Bearer YOUR_TOKEN_HERE
Content-Type: application/json

{
  "testId": 1,
  "objectiveNumber": 7,
  "title": "Test Nouveau Objectif",
  "description": "Description de test",
  "questionsCount": 0,
  "passingThreshold": 70.0
}
```

**Réponse attendue:** Code 200 + Objectif créé avec ID

---

#### 3. Créer une Question (POST)
```http
POST http://localhost:8082/api/placement-tests/questions
Authorization: Bearer YOUR_TOKEN_HERE
Content-Type: application/json

{
  "testId": 1,
  "objectiveId": 7,
  "questionNumber": 1,
  "questionText": "Question de test: Combien font 2 + 2 ?",
  "questionType": "multiple_choice",
  "options": ["3", "4", "5"],
  "correctAnswer": "4",
  "explanation": "2 + 2 = 4",
  "difficultyLevel": "easy",
  "timeLimitSeconds": 30,
  "points": 1.0
}
```

**Réponse attendue:** Code 200 + Question créée avec ID

---

#### 4. Modifier un Objectif (PUT)
```http
PUT http://localhost:8082/api/placement-tests/objectives/7
Authorization: Bearer YOUR_TOKEN_HERE
Content-Type: application/json

{
  "title": "Objectif Modifié",
  "description": "Description mise à jour"
}
```

**Réponse attendue:** Code 200 + Objectif mis à jour

---

#### 5. Supprimer une Question (DELETE)
```http
DELETE http://localhost:8082/api/placement-tests/questions/1
Authorization: Bearer YOUR_TOKEN_HERE
```

**Réponse attendue:** Code 200

---

#### 6. Supprimer un Objectif (DELETE)
```http
DELETE http://localhost:8082/api/placement-tests/objectives/7
Authorization: Bearer YOUR_TOKEN_HERE
```

**Réponse attendue:** Code 200

⚠️ **Note:** Cela supprime aussi toutes les questions associées (CASCADE)

---

## 5️⃣ Vérifier dans la Base de Données

### Se connecter à PostgreSQL
```bash
psql -U postgres -d tarl_assessments
```

### Requêtes de Vérification

#### Voir tous les tests
```sql
SELECT * FROM placement_tests;
```

#### Voir les objectifs d'un test
```sql
SELECT * FROM placement_test_objectives WHERE test_id = 1;
```

#### Voir les questions d'un objectif
```sql
SELECT * FROM placement_test_questions WHERE objective_id = 1;
```

#### Compter les questions par objectif
```sql
SELECT 
    o.id,
    o.title,
    COUNT(q.id) as questions_count
FROM placement_test_objectives o
LEFT JOIN placement_test_questions q ON o.id = q.objective_id
GROUP BY o.id, o.title
ORDER BY o.objective_number;
```

---

## 6️⃣ Tester les Cas d'Erreur

### ❌ Test 1: Objectif avec ID inexistant
```http
PUT http://localhost:8082/api/placement-tests/objectives/9999
```
**Réponse attendue:** Code 404

### ❌ Test 2: Créer objectif avec testId inexistant
```http
POST http://localhost:8082/api/placement-tests/objectives
Body: { "testId": 9999, ... }
```
**Réponse attendue:** Code 400

### ❌ Test 3: Token invalide
```http
GET http://localhost:8082/api/placement-tests/ce6/maths/objectives
Authorization: Bearer INVALID_TOKEN
```
**Réponse attendue:** Code 401 (Unauthorized)

---

## 7️⃣ Logs à Surveiller

### Backend (Console Spring Boot)
```
✅ Bon:
INFO: GET /api/placement-tests/ce6/maths/objectives - 200 OK
INFO: POST /api/placement-tests/objectives - 200 OK

❌ Erreur:
ERROR: RuntimeException: Test non trouvé avec l'ID: 9999
```

### Frontend (Console Navigateur)
```
✅ Bon:
🔄 Chargement des données depuis la base de données...
✅ Tests chargés depuis l'API

❌ Erreur:
❌ Erreur lors de la récupération des objectifs pour CE6/Mathématiques
```

---

## 8️⃣ Checklist de Tests

### Endpoints GET
- [ ] Récupérer objectifs CE6/Maths
- [ ] Récupérer objectifs CE5/Français
- [ ] Récupérer objectifs CE4/Arabe
- [ ] Vérifier que les questions sont incluses
- [ ] Tester avec niveau inexistant (devrait retourner [])

### Endpoints POST
- [ ] Créer un objectif
- [ ] Créer une question
- [ ] Vérifier l'incrémentation des IDs
- [ ] Vérifier les timestamps (createdAt)

### Endpoints PUT
- [ ] Modifier un objectif existant
- [ ] Modifier une question existante
- [ ] Vérifier les timestamps (updatedAt)

### Endpoints DELETE
- [ ] Supprimer une question
- [ ] Supprimer un objectif (+ cascade questions)
- [ ] Vérifier la mise à jour de objectivesCount

---

## 9️⃣ Tests d'Intégration

### Scénario Complet
1. **Créer** un nouvel objectif
2. **Créer** 3 questions pour cet objectif
3. **Modifier** l'objectif (changer le titre)
4. **Modifier** une question (corriger l'explication)
5. **Supprimer** une question
6. **Récupérer** les objectifs et vérifier les changements
7. **Supprimer** l'objectif
8. **Vérifier** que toutes les questions associées ont été supprimées

---

## 🔟 Collection Postman

Vous pouvez créer une collection Postman avec toutes ces requêtes:

```json
{
  "info": {
    "name": "TARL - Placement Tests API",
    "schema": "https://schema.getpostman.com/json/collection/v2.1.0/collection.json"
  },
  "item": [
    {
      "name": "Get Objectives",
      "request": {
        "method": "GET",
        "url": "http://localhost:8082/api/placement-tests/ce6/maths/objectives"
      }
    },
    {
      "name": "Create Objective",
      "request": {
        "method": "POST",
        "url": "http://localhost:8082/api/placement-tests/objectives",
        "body": {
          "mode": "raw",
          "raw": "{ ... }"
        }
      }
    }
  ]
}
```

---

## ✅ Résultat Attendu Final

Après tous les tests, vous devriez avoir:

✅ Tous les endpoints répondent correctement  
✅ Les données sont bien enregistrées en base  
✅ Les relations entre tables sont respectées  
✅ Les cascades de suppression fonctionnent  
✅ Les compteurs (questionsCount, objectivesCount) sont à jour  
✅ Les erreurs sont gérées proprement  
✅ L'authentification fonctionne  

---

## 🆘 Problèmes Communs

### Problème: "Connection refused"
**Solution:** Vérifier que le backend est démarré sur le port 8082

### Problème: "401 Unauthorized"
**Solution:** Vérifier que le token est valide et non expiré

### Problème: "Test non trouvé"
**Solution:** Vérifier que des tests existent en base pour le niveau/matière demandé

### Problème: "CORS error"
**Solution:** Vérifier la configuration CORS dans le backend

---

**Bonne chance avec les tests! 🚀**

