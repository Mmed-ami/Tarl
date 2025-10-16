# 📚 Documentation des Endpoints de Gestion des Utilisateurs

## 🎯 Vue d'ensemble

Cette documentation décrit les endpoints pour gérer les utilisateurs (élèves, enseignants et administrateurs) dans la plateforme TARL.

---

## 🔗 Endpoints Disponibles

### Base URL
```
http://localhost:8081/api/users
```

---

## 📋 1. Récupérer tous les utilisateurs

### Endpoint
```
GET /api/users/public/all
```

### Description
Récupère la liste complète de tous les utilisateurs avec leurs profils respectifs (Student, Teacher ou Admin).

### Exemple de requête
```bash
curl -X GET http://localhost:8081/api/users/public/all
```

### PowerShell
```powershell
Invoke-RestMethod -Uri "http://localhost:8081/api/users/public/all" -Method GET
```

### Réponse (Exemple)
```json
[
  {
    "id": 1,
    "email": "student1@tarl.ma",
    "role": "STUDENT",
    "isActive": true,
    "firstName": "Ahmed",
    "lastName": "Alami",
    "classLevel": "CE3",
    "school": "École TARL",
    "dateOfBirth": "2015-05-10",
    "createdAt": "2025-10-01T10:00:00",
    "updatedAt": "2025-10-08T15:30:00"
  },
  {
    "id": 2,
    "email": "teacher1@tarl.ma",
    "role": "TEACHER",
    "isActive": true,
    "firstName": "Fatima",
    "lastName": "Bennani",
    "teachingSubject": "Mathématiques",
    "department": "École TARL",
    "createdAt": "2025-10-01T10:00:00",
    "updatedAt": "2025-10-08T15:30:00"
  }
]
```

---

## ✏️ 2. Mettre à jour un utilisateur

### Endpoint
```
PUT /api/users/public/{id}
```

### Description
Met à jour les informations d'un utilisateur et son profil associé (Student, Teacher ou Admin).

### Paramètres d'URL
- `id` (Long) : ID de l'utilisateur à mettre à jour

### Corps de la requête

#### Pour un Étudiant (STUDENT)
```json
{
  "email": "student.updated@tarl.ma",
  "password": "nouveaumotdepasse2025!",
  "isActive": true,
  "firstName": "Ahmed",
  "lastName": "Alami",
  "dateOfBirth": "2015-05-10",
  "classLevel": "CE4",
  "school": "École TARL",
  "parentPhone": "+212600000000",
  "parentEmail": "parent@example.com",
  "address": "123 Rue Example, Casablanca"
}
```

#### Pour un Enseignant (TEACHER)
```json
{
  "email": "teacher.updated@tarl.ma",
  "password": "nouveaumotdepasse2025!",
  "isActive": true,
  "firstName": "Fatima",
  "lastName": "Bennani",
  "subject": "Mathématiques",
  "school": "École TARL",
  "phone": "+212700000000",
  "experienceYears": 10,
  "qualifications": "Master en Mathématiques, Certification TARL"
}
```

#### Pour un Administrateur (ADMIN)
```json
{
  "email": "admin.updated@tarl.ma",
  "password": "nouveaumotdepasse2025!",
  "isActive": true,
  "firstName": "Mohammed",
  "lastName": "Idrissi",
  "department": "Administration",
  "accessLevel": "FULL_ACCESS"
}
```

### Notes importantes
- Tous les champs sont **optionnels** - seuls les champs fournis seront mis à jour
- Le mot de passe est stocké en texte clair pour les étudiants TARL (format : `nom2025!`)
- Les niveaux de classe valides : `CE1`, `CE2`, `CE3`, `CE4`, `CE5`, `CE6`

### Exemple de requête (cURL)
```bash
curl -X PUT http://localhost:8081/api/users/public/1 \
  -H "Content-Type: application/json" \
  -d '{
    "firstName": "Ahmed",
    "lastName": "Alami-Updated",
    "classLevel": "CE4",
    "parentPhone": "+212600000000"
  }'
```

### PowerShell
```powershell
$updateData = @{
    firstName = "Ahmed"
    lastName = "Alami-Updated"
    classLevel = "CE4"
    parentPhone = "+212600000000"
} | ConvertTo-Json

Invoke-RestMethod -Uri "http://localhost:8081/api/users/public/1" `
    -Method PUT `
    -ContentType "application/json" `
    -Body $updateData
```

### Réponse (Succès)
```json
{
  "message": "Utilisateur mis à jour avec succès",
  "user": {
    "id": 1,
    "email": "student1@tarl.ma",
    "role": "STUDENT",
    "isActive": true,
    "firstName": "Ahmed",
    "lastName": "Alami-Updated",
    "classLevel": "CE4",
    "school": "École TARL",
    "dateOfBirth": "2015-05-10",
    "createdAt": "2025-10-01T10:00:00",
    "updatedAt": "2025-10-08T17:30:00"
  }
}
```

### Réponse (Erreur)
```json
{
  "error": "Utilisateur non trouvé avec l'ID: 999"
}
```

---

## 🗑️ 3. Supprimer un utilisateur

### Endpoint
```
DELETE /api/users/public/{id}
```

### Description
Supprime un utilisateur et son profil associé de la base de données.

⚠️ **ATTENTION** : Cette opération est **irréversible** et supprime également :
- Le profil associé (Student, Teacher ou Admin)
- Tous les enregistrements liés (grâce au ON DELETE CASCADE)

### Paramètres d'URL
- `id` (Long) : ID de l'utilisateur à supprimer

### Exemple de requête (cURL)
```bash
curl -X DELETE http://localhost:8081/api/users/public/1
```

### PowerShell
```powershell
Invoke-RestMethod -Uri "http://localhost:8081/api/users/public/1" -Method DELETE
```

### Réponse (Succès)
```json
{
  "message": "Utilisateur supprimé avec succès"
}
```

### Réponse (Erreur)
```json
{
  "error": "Utilisateur non trouvé avec l'ID: 999"
}
```

---

## 📊 4. Champs disponibles par type d'utilisateur

### Champs communs à tous les utilisateurs
| Champ | Type | Requis | Description |
|-------|------|--------|-------------|
| email | String | Non | Adresse email de l'utilisateur |
| password | String | Non | Mot de passe (texte clair pour TARL) |
| isActive | Boolean | Non | Statut actif/inactif |

### Champs pour Student
| Champ | Type | Requis | Description |
|-------|------|--------|-------------|
| firstName | String | Non | Prénom de l'élève |
| lastName | String | Non | Nom de famille de l'élève |
| dateOfBirth | Date | Non | Date de naissance (YYYY-MM-DD) |
| classLevel | String | Non | Niveau (CE1-CE6) |
| school | String | Non | Nom de l'école |
| parentPhone | String | Non | Téléphone du parent |
| parentEmail | String | Non | Email du parent |
| address | String | Non | Adresse complète |

### Champs pour Teacher
| Champ | Type | Requis | Description |
|-------|------|--------|-------------|
| firstName | String | Non | Prénom de l'enseignant |
| lastName | String | Non | Nom de famille |
| subject | String | Non | Matière enseignée |
| school | String | Non | Nom de l'école |
| phone | String | Non | Téléphone |
| experienceYears | Integer | Non | Années d'expérience |
| qualifications | String | Non | Qualifications/Diplômes |

### Champs pour Admin
| Champ | Type | Requis | Description |
|-------|------|--------|-------------|
| firstName | String | Non | Prénom de l'administrateur |
| lastName | String | Non | Nom de famille |
| department | String | Non | Département |
| accessLevel | String | Non | Niveau d'accès (enum) |

---

## 🔒 Gestion des erreurs

### Codes de statut HTTP
| Code | Signification |
|------|---------------|
| 200 | Succès |
| 404 | Utilisateur non trouvé |
| 500 | Erreur serveur |

### Messages d'erreur possibles
- `"Utilisateur non trouvé avec l'ID: {id}"`
- `"Profil étudiant non trouvé"`
- `"Profil enseignant non trouvé"`
- `"Profil administrateur non trouvé"`
- `"Niveau de classe invalide: {level}"`
- `"Niveau d'accès invalide: {level}"`

---

## 🧪 Tests

### Script de test PowerShell
Un script de test est disponible : `test-user-endpoints.ps1`

```powershell
.\test-user-endpoints.ps1
```

Ce script teste automatiquement :
1. ✅ Récupération de tous les utilisateurs
2. ✅ Mise à jour d'un étudiant
3. ✅ Mise à jour d'un enseignant
4. ⚠️ Suppression (désactivé par sécurité)

---

## 💡 Exemples d'utilisation Frontend

### JavaScript/Fetch
```javascript
// Mettre à jour un utilisateur
async function updateUser(userId, updateData) {
  const response = await fetch(`http://localhost:8081/api/users/public/${userId}`, {
    method: 'PUT',
    headers: {
      'Content-Type': 'application/json'
    },
    body: JSON.stringify(updateData)
  });
  
  const result = await response.json();
  return result;
}

// Exemple d'utilisation
const userData = {
  firstName: "Ahmed",
  lastName: "Alami",
  classLevel: "CE4"
};

updateUser(1, userData)
  .then(result => console.log('Utilisateur mis à jour:', result))
  .catch(error => console.error('Erreur:', error));
```

### Supprimer un utilisateur
```javascript
async function deleteUser(userId) {
  const response = await fetch(`http://localhost:8081/api/users/public/${userId}`, {
    method: 'DELETE'
  });
  
  const result = await response.json();
  return result;
}

// Exemple d'utilisation
deleteUser(1)
  .then(result => console.log('Utilisateur supprimé:', result))
  .catch(error => console.error('Erreur:', error));
```

---

## 🔄 Intégration avec la configuration API Frontend

Les endpoints sont déjà configurés dans `frontend/src/config/api.js` :

```javascript
USERS: {
  ALL: `${API_CONFIG.USER_BASE_URL}/users/public/all`,
  BY_ID: (id) => `${API_CONFIG.USER_BASE_URL}/users/public/${id}`,
  UPDATE: (id) => `${API_CONFIG.USER_BASE_URL}/users/public/${id}`,
  DELETE: (id) => `${API_CONFIG.USER_BASE_URL}/users/public/${id}`,
}
```

---

## 📝 Notes importantes

1. **Format des mots de passe TARL** : Les mots de passe des étudiants suivent le format `nom2025!` (nom de famille en minuscules + "2025!")

2. **Suppression en cascade** : La suppression d'un utilisateur supprime automatiquement son profil associé grâce à `ON DELETE CASCADE` dans la base de données

3. **Mise à jour partielle** : Tous les champs sont optionnels lors de la mise à jour. Seuls les champs fournis seront modifiés

4. **Validation des enums** : Les valeurs pour `classLevel` et `accessLevel` doivent correspondre aux enums définis dans les entités Java

---

## ✅ Checklist d'implémentation

- [x] DTO `UpdateUserRequest` créé
- [x] Service `UserService.updateUserComplete()` implémenté
- [x] Endpoint `PUT /api/users/public/{id}` ajouté
- [x] Endpoint `DELETE /api/users/public/{id}` existant et fonctionnel
- [x] Gestion des erreurs complète
- [x] Support pour Student, Teacher et Admin
- [x] Script de test PowerShell créé
- [x] Documentation complète rédigée

---

## 🚀 Prochaines étapes

Pour utiliser ces endpoints dans le frontend :

1. Les endpoints sont déjà configurés dans `frontend/src/config/api.js`
2. Utiliser les méthodes HTTP appropriées (PUT, DELETE)
3. Gérer les réponses et les erreurs
4. Mettre à jour l'interface utilisateur après les opérations

---

**Date de création** : 8 octobre 2025
**Version** : 1.0
**Auteur** : Plateforme TARL - Backend Team

