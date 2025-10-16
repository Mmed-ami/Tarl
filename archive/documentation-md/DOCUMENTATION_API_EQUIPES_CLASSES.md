# 📡 DOCUMENTATION API - ÉQUIPES & CLASSES

**Version:** 1.0  
**Date:** 11 Octobre 2025  
**Base URL:** `http://localhost:8081`

---

## 📋 Table des Matières

1. [Équipes Pédagogiques](#équipes-pédagogiques)
2. [Classes avec Équipes](#classes-avec-équipes)
3. [Exemples d'Utilisation](#exemples-dutilisation)
4. [Codes d'Erreur](#codes-derreur)

---

## 🎯 Équipes Pédagogiques

Base Path: `/api/teams`

### 1. Obtenir toutes les équipes

**GET** `/api/teams`

```bash
curl -X GET http://localhost:8081/api/teams
```

**Réponse 200:**
```json
[
  {
    "id": 1,
    "level": "CE1",
    "academicYear": "2024-2025",
    "mathTeacher": {
      "id": 37,
      "userId": 123,
      "firstName": "Rachid",
      "lastName": "Mamoun",
      "fullName": "Rachid Mamoun",
      "email": "rachid.mamoun@tarl.ma",
      "subject": "Mathématiques",
      "phone": null,
      "experienceYears": null
    },
    "frenchTeacher": {
      "id": 38,
      "userId": 124,
      "firstName": "Loubna",
      "lastName": "Mansouri",
      "fullName": "Loubna Mansouri",
      "email": "loubna.mansouri@tarl.ma",
      "subject": "Français"
    },
    "arabicTeacher": {
      "id": 39,
      "userId": 125,
      "firstName": "Hanane",
      "lastName": "Mani",
      "fullName": "Hanane Mani",
      "email": "hanane.mani@tarl.ma",
      "subject": "Arabe"
    },
    "numberOfClasses": 5,
    "numberOfStudents": 0,
    "classNames": ["CE1-1", "CE1-2", "CE1-3", "CE1-4", "CE1-5"],
    "createdAt": "2025-10-11T10:00:00",
    "updatedAt": "2025-10-11T10:00:00"
  },
  ...
]
```

---

### 2. Obtenir une équipe par niveau

**GET** `/api/teams/level/{level}`

**Paramètres:**
- `level` (path): CE1, CE2, CE3, CE4, CE5, ou CE6

**Exemple:**
```bash
curl -X GET http://localhost:8081/api/teams/level/CE6
```

**Réponse 200:**
```json
{
  "id": 6,
  "level": "CE6",
  "academicYear": "2024-2025",
  "mathTeacher": {
    "id": 52,
    "firstName": "Salima",
    "lastName": "Bougar",
    "fullName": "Salima Bougar",
    "email": "salima.bougar@tarl.ma",
    "subject": "Mathématiques"
  },
  "frenchTeacher": {
    "id": 53,
    "firstName": "Oumaima",
    "lastName": "Eljaouhari",
    "fullName": "Oumaima Eljaouhari",
    "email": "oumaima.eljaouhari@tarl.ma",
    "subject": "Français"
  },
  "arabicTeacher": {
    "id": 54,
    "firstName": "Abdelali",
    "lastName": "Affane",
    "fullName": "Abdelali Affane",
    "email": "abdelali.affane@tarl.ma",
    "subject": "Arabe"
  },
  "numberOfClasses": 5,
  "numberOfStudents": 0,
  "classNames": ["CE6-1", "CE6-2", "CE6-3", "CE6-4", "CE6-5"]
}
```

**Erreur 404:**
```json
{
  "error": "Équipe non trouvée pour le niveau: CE7"
}
```

---

### 3. Obtenir l'équipe d'un enseignant

**GET** `/api/teams/teacher/{teacherId}`

**Paramètres:**
- `teacherId` (path): ID de l'enseignant

**Exemple:**
```bash
curl -X GET http://localhost:8081/api/teams/teacher/52
```

**Réponse 200:**
```json
{
  "id": 6,
  "level": "CE6",
  "mathTeacher": { ... },
  "frenchTeacher": { ... },
  "arabicTeacher": { ... },
  "numberOfClasses": 5,
  "classNames": ["CE6-1", "CE6-2", "CE6-3", "CE6-4", "CE6-5"]
}
```

---

### 4. Obtenir les enseignants d'un élève

**GET** `/api/teams/student/{studentId}/teachers`

**Paramètres:**
- `studentId` (path): ID de l'élève (user_id)

**Exemple:**
```bash
curl -X GET http://localhost:8081/api/teams/student/500/teachers
```

**Réponse 200:**
```json
[
  {
    "id": 52,
    "firstName": "Salima",
    "lastName": "Bougar",
    "fullName": "Salima Bougar",
    "email": "salima.bougar@tarl.ma",
    "subject": "Mathématiques"
  },
  {
    "id": 53,
    "firstName": "Oumaima",
    "lastName": "Eljaouhari",
    "fullName": "Oumaima Eljaouhari",
    "email": "oumaima.eljaouhari@tarl.ma",
    "subject": "Français"
  },
  {
    "id": 54,
    "firstName": "Abdelali",
    "lastName": "Affane",
    "fullName": "Abdelali Affane",
    "email": "abdelali.affane@tarl.ma",
    "subject": "Arabe"
  }
]
```

---

### 5. Mettre à jour une équipe

**PUT** `/api/teams/level/{level}`

**Paramètres:**
- `level` (path): Niveau de l'équipe (CE1-CE6)

**Body:**
```json
{
  "mathTeacherId": 52,
  "frenchTeacherId": 53,
  "arabicTeacherId": 54
}
```

**Exemple:**
```bash
curl -X PUT http://localhost:8081/api/teams/level/CE6 \
  -H "Content-Type: application/json" \
  -d '{
    "mathTeacherId": 52,
    "frenchTeacherId": 53,
    "arabicTeacherId": 54
  }'
```

**Réponse 200:**
```json
{
  "id": 6,
  "level": "CE6",
  "mathTeacher": { ... },
  "frenchTeacher": { ... },
  "arabicTeacher": { ... },
  "updatedAt": "2025-10-11T15:30:00"
}
```

---

## 🏫 Classes avec Équipes

Base Path: `/api/classes`

### 1. Obtenir toutes les classes

**GET** `/api/classes`

```bash
curl -X GET http://localhost:8081/api/classes
```

**Réponse 200:**
```json
[
  {
    "className": "CE1-1",
    "level": "CE1",
    "nbEleves": 0,
    "maxStudents": 35,
    "profMaths": "Rachid Mamoun",
    "profFrancais": "Loubna Mansouri",
    "profArabe": "Hanane Mani",
    "tauxRemplissage": 0.0
  },
  {
    "className": "CE6-1",
    "level": "CE6",
    "nbEleves": 0,
    "maxStudents": 35,
    "profMaths": "Salima Bougar",
    "profFrancais": "Oumaima Eljaouhari",
    "profArabe": "Abdelali Affane",
    "tauxRemplissage": 0.0
  },
  ...
]
```

---

### 2. Obtenir une classe par ID

**GET** `/api/classes/{classId}`

**Paramètres:**
- `classId` (path): ID de la classe

**Exemple:**
```bash
curl -X GET http://localhost:8081/api/classes/25
```

**Réponse 200:**
```json
{
  "classId": 25,
  "className": "CE6-1",
  "level": "CE6",
  "groupNumber": 1,
  "maxStudents": 35,
  "currentStudents": 0,
  "academicYear": "2024-2025",
  "levelTeamId": 6,
  "teachers": [
    {
      "id": 52,
      "firstName": "Salima",
      "lastName": "Bougar",
      "fullName": "Salima Bougar",
      "email": "salima.bougar@tarl.ma",
      "subject": "Mathématiques"
    },
    {
      "id": 53,
      "firstName": "Oumaima",
      "lastName": "Eljaouhari",
      "fullName": "Oumaima Eljaouhari",
      "email": "oumaima.eljaouhari@tarl.ma",
      "subject": "Français"
    },
    {
      "id": 54,
      "firstName": "Abdelali",
      "lastName": "Affane",
      "fullName": "Abdelali Affane",
      "email": "abdelali.affane@tarl.ma",
      "subject": "Arabe"
    }
  ],
  "tauxRemplissage": 0.0,
  "placesDisponibles": 35
}
```

---

### 3. Obtenir une classe par nom

**GET** `/api/classes/name/{className}`

**Paramètres:**
- `className` (path): Nom de la classe (ex: "CE6-1")

**Exemple:**
```bash
curl -X GET http://localhost:8081/api/classes/name/CE6-1
```

**Réponse:** Identique à GET par ID

---

### 4. Obtenir les classes d'un niveau

**GET** `/api/classes/level/{level}`

**Paramètres:**
- `level` (path): CE1, CE2, CE3, CE4, CE5, ou CE6

**Exemple:**
```bash
curl -X GET http://localhost:8081/api/classes/level/CE6
```

**Réponse 200:**
```json
[
  {
    "className": "CE6-1",
    "level": "CE6",
    "nbEleves": 0,
    "maxStudents": 35,
    "profMaths": "Salima Bougar",
    "profFrancais": "Oumaima Eljaouhari",
    "profArabe": "Abdelali Affane"
  },
  {
    "className": "CE6-2",
    "level": "CE6",
    "nbEleves": 0,
    "maxStudents": 35,
    "profMaths": "Salima Bougar",
    "profFrancais": "Oumaima Eljaouhari",
    "profArabe": "Abdelali Affane"
  },
  ...
]
```

---

### 5. Obtenir les enseignants d'une classe

**GET** `/api/classes/{classId}/teachers`

**Paramètres:**
- `classId` (path): ID de la classe

**Exemple:**
```bash
curl -X GET http://localhost:8081/api/classes/25/teachers
```

**Réponse 200:**
```json
{
  "classId": 25,
  "className": "CE6-1",
  "level": "CE6",
  "teachers": [
    {
      "id": 52,
      "firstName": "Salima",
      "lastName": "Bougar",
      "subject": "Mathématiques",
      "email": "salima.bougar@tarl.ma"
    },
    {
      "id": 53,
      "firstName": "Oumaima",
      "lastName": "Eljaouhari",
      "subject": "Français",
      "email": "oumaima.eljaouhari@tarl.ma"
    },
    {
      "id": 54,
      "firstName": "Abdelali",
      "lastName": "Affane",
      "subject": "Arabe",
      "email": "abdelali.affane@tarl.ma"
    }
  ],
  "numberOfTeachers": 3
}
```

---

### 6. Obtenir les classes d'un enseignant

**GET** `/api/classes/teacher/{teacherId}`

**Paramètres:**
- `teacherId` (path): ID de l'enseignant

**Exemple:**
```bash
curl -X GET http://localhost:8081/api/classes/teacher/52
```

**Réponse 200:**
```json
[
  {
    "className": "CE6-1",
    "level": "CE6",
    "nbEleves": 0,
    "maxStudents": 35,
    "profMaths": "Salima Bougar",
    "profFrancais": "Oumaima Eljaouhari",
    "profArabe": "Abdelali Affane"
  },
  {
    "className": "CE6-2",
    "level": "CE6",
    "nbEleves": 0,
    "maxStudents": 35,
    "profMaths": "Salima Bougar",
    "profFrancais": "Oumaima Eljaouhari",
    "profArabe": "Abdelali Affane"
  },
  ...
]
```

---

### 7. Modifier l'équipe d'une classe

**PUT** `/api/classes/{classId}/team`

**Paramètres:**
- `classId` (path): ID de la classe

**Body:**
```json
{
  "levelTeamId": 6
}
```

**Exemple:**
```bash
curl -X PUT http://localhost:8081/api/classes/25/team \
  -H "Content-Type: application/json" \
  -d '{"levelTeamId": 6}'
```

**Réponse 200:**
```json
{
  "classId": 25,
  "className": "CE6-1",
  "level": "CE6",
  "levelTeamId": 6,
  "teachers": [ ... ]
}
```

---

### 8. Statistiques globales des classes

**GET** `/api/classes/stats`

```bash
curl -X GET http://localhost:8081/api/classes/stats
```

**Réponse 200:**
```json
{
  "total_classes": 30,
  "total_levels": 6,
  "total_teams": 6,
  "total_students": 0,
  "avg_students_per_class": 0.0,
  "byLevel": [
    {
      "level": "CE1",
      "nb_classes": 5
    },
    {
      "level": "CE2",
      "nb_classes": 5
    },
    ...
  ]
}
```

---

### 9. Statistiques par niveau

**GET** `/api/classes/stats/level`

```bash
curl -X GET http://localhost:8081/api/classes/stats/level
```

**Réponse 200:**
```json
[
  {
    "level": "CE1",
    "nb_classes": 5,
    "classes": "CE1-1, CE1-2, CE1-3, CE1-4, CE1-5",
    "prof_maths": "Rachid Mamoun",
    "prof_francais": "Loubna Mansouri",
    "prof_arabe": "Hanane Mani"
  },
  {
    "level": "CE6",
    "nb_classes": 5,
    "classes": "CE6-1, CE6-2, CE6-3, CE6-4, CE6-5",
    "prof_maths": "Salima Bougar",
    "prof_francais": "Oumaima Eljaouhari",
    "prof_arabe": "Abdelali Affane"
  },
  ...
]
```

---

## 💡 Exemples d'Utilisation

### Dashboard Élève

```javascript
// Récupérer mes enseignants
const studentId = getCurrentUserId();
const response = await fetch(
  `http://localhost:8081/api/teams/student/${studentId}/teachers`
);
const teachers = await response.json();

// Afficher
teachers.forEach(teacher => {
  console.log(`${teacher.subject}: ${teacher.fullName}`);
});

// Output:
// Mathématiques: Salima Bougar
// Français: Oumaima Eljaouhari
// Arabe: Abdelali Affane
```

### Dashboard Enseignant

```javascript
// Récupérer mes classes
const teacherId = getCurrentTeacherId();
const response = await fetch(
  `http://localhost:8081/api/classes/teacher/${teacherId}`
);
const classes = await response.json();

console.log(`Mes ${classes.length} classes:`);
classes.forEach(c => {
  console.log(`- ${c.className} (${c.nbEleves} élèves)`);
});

// Output:
// Mes 5 classes:
// - CE6-1 (0 élèves)
// - CE6-2 (0 élèves)
// - CE6-3 (0 élèves)
// - CE6-4 (0 élèves)
// - CE6-5 (0 élèves)
```

### Dashboard Admin

```javascript
// Vue d'ensemble des équipes
const response = await fetch('http://localhost:8081/api/teams');
const teams = await response.json();

teams.forEach(team => {
  console.log(`${team.level}: ${team.numberOfClasses} classes, ${team.numberOfStudents} élèves`);
  console.log(`  Maths: ${team.mathTeacher.fullName}`);
  console.log(`  Français: ${team.frenchTeacher.fullName}`);
  console.log(`  Arabe: ${team.arabicTeacher.fullName}`);
});
```

---

## ❌ Codes d'Erreur

| Code | Description |
|------|-------------|
| **200** | Succès |
| **404** | Ressource non trouvée (équipe, classe, enseignant) |
| **500** | Erreur serveur interne |

### Exemples de Réponses d'Erreur

**404 - Équipe non trouvée:**
```json
{
  "error": "Équipe non trouvée pour le niveau: CE7",
  "timestamp": "2025-10-11T10:30:00"
}
```

**404 - Classe non trouvée:**
```json
{
  "error": "Classe non trouvée: 999",
  "timestamp": "2025-10-11T10:30:00"
}
```

**500 - Erreur serveur:**
```json
{
  "error": "Internal server error",
  "message": "Database connection failed"
}
```

---

## 🔒 Authentification

Tous les endpoints nécessitent une authentification JWT (à implémenter si nécessaire).

**Header requis:**
```
Authorization: Bearer <JWT_TOKEN>
```

**Exemple:**
```bash
curl -X GET http://localhost:8081/api/teams \
  -H "Authorization: Bearer eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9..."
```

---

## 📊 Résumé des Endpoints

### Équipes (`/api/teams`)

| Méthode | Endpoint | Description |
|---------|----------|-------------|
| GET | `/api/teams` | Toutes les équipes |
| GET | `/api/teams/level/{level}` | Équipe par niveau |
| GET | `/api/teams/teacher/{teacherId}` | Équipe d'un enseignant |
| GET | `/api/teams/student/{studentId}/teachers` | Enseignants d'un élève |
| PUT | `/api/teams/level/{level}` | Mettre à jour une équipe |

### Classes (`/api/classes`)

| Méthode | Endpoint | Description |
|---------|----------|-------------|
| GET | `/api/classes` | Toutes les classes |
| GET | `/api/classes/{classId}` | Classe par ID |
| GET | `/api/classes/name/{className}` | Classe par nom |
| GET | `/api/classes/level/{level}` | Classes d'un niveau |
| GET | `/api/classes/{classId}/teachers` | Enseignants d'une classe |
| GET | `/api/classes/teacher/{teacherId}` | Classes d'un enseignant |
| PUT | `/api/classes/{classId}/team` | Modifier l'équipe |
| GET | `/api/classes/stats` | Statistiques globales |
| GET | `/api/classes/stats/level` | Statistiques par niveau |

---

## 🧪 Tests avec cURL

```bash
# Test rapide de tous les endpoints

# 1. Toutes les équipes
curl -X GET http://localhost:8081/api/teams

# 2. Équipe CE6
curl -X GET http://localhost:8081/api/teams/level/CE6

# 3. Toutes les classes
curl -X GET http://localhost:8081/api/classes

# 4. Classes CE6
curl -X GET http://localhost:8081/api/classes/level/CE6

# 5. Classe par nom
curl -X GET http://localhost:8081/api/classes/name/CE6-1

# 6. Statistiques globales
curl -X GET http://localhost:8081/api/classes/stats

# 7. Statistiques par niveau
curl -X GET http://localhost:8081/api/classes/stats/level
```

---

**Date de création:** 11 Octobre 2025  
**Version API:** 1.0  
**Plateforme:** TARL - Système de Gestion des Équipes Pédagogiques

