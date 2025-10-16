# SPÉCIFICATIONS API REST - PLATEFORME TARL

## 📋 Table des Matières
1. Informations Générales
2. Authentification
3. API Utilisateurs
4. API Tests de Positionnement
5. API Groupes TARL
6. API Contenu Pédagogique
7. API Analytics
8. API IA (Module Python)
9. Codes d'Erreur
10. Exemples de Requêtes

---

## 1. INFORMATIONS GÉNÉRALES

### Base URL
```
Production:  https://api.tarl-platform.ma/v1
Development: http://localhost:8080/api/v1
IA Module:   http://localhost:8000/api/ml/v1
```

### Format
- **Requêtes** : JSON (`Content-Type: application/json`)
- **Réponses** : JSON
- **Encodage** : UTF-8
- **Date/Time** : ISO 8601 (ex: `2024-10-09T14:30:00Z`)

### Authentification
- **Type** : JWT (JSON Web Token)
- **Header** : `Authorization: Bearer <token>`
- **Expiration** : 15 minutes (access token), 7 jours (refresh token)

### Pagination
```json
{
  "page": 0,
  "size": 20,
  "sort": "createdAt,desc"
}
```

**Réponse paginée :**
```json
{
  "content": [...],
  "page": 0,
  "size": 20,
  "totalElements": 150,
  "totalPages": 8,
  "first": true,
  "last": false
}
```

### Codes HTTP
- `200 OK` : Succès
- `201 Created` : Ressource créée
- `204 No Content` : Suppression réussie
- `400 Bad Request` : Requête invalide
- `401 Unauthorized` : Non authentifié
- `403 Forbidden` : Non autorisé
- `404 Not Found` : Ressource introuvable
- `409 Conflict` : Conflit (ex: doublon)
- `422 Unprocessable Entity` : Validation échouée
- `500 Internal Server Error` : Erreur serveur

---

## 2. AUTHENTIFICATION

### 2.1 Connexion

**POST** `/auth/login`

**Corps de la requête :**
```json
{
  "username": "ahmed.alami",
  "password": "alami2025!",
  "langue": "ar"
}
```

**Réponse (200 OK) :**
```json
{
  "accessToken": "eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9...",
  "refreshToken": "eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9...",
  "tokenType": "Bearer",
  "expiresIn": 900,
  "user": {
    "id": 123,
    "username": "ahmed.alami",
    "firstName": "Ahmed",
    "lastName": "Alami",
    "email": "ahmed.alami@ecole.ma",
    "role": "ELEVE",
    "langue": "ar",
    "etablissement": {
      "id": 5,
      "nom": "École Primaire Al Amal"
    },
    "classe": {
      "id": 12,
      "niveau": "CE3",
      "section": "A"
    },
    "niveauTARL": "INTERMEDIAIRE",
    "avatar": "https://cdn.tarl.ma/avatars/default-1.png"
  }
}
```

**Erreurs :**
- `401` : Identifiants incorrects
- `403` : Compte désactivé

---

### 2.2 Rafraîchir le Token

**POST** `/auth/refresh`

**Corps :**
```json
{
  "refreshToken": "eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9..."
}
```

**Réponse (200 OK) :**
```json
{
  "accessToken": "eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9...",
  "tokenType": "Bearer",
  "expiresIn": 900
}
```

---

### 2.3 Déconnexion

**POST** `/auth/logout`

**Headers :**
```
Authorization: Bearer <token>
```

**Réponse (204 No Content)**

---

## 3. API UTILISATEURS

### 3.1 Obtenir le Profil Actuel

**GET** `/users/me`

**Headers :**
```
Authorization: Bearer <token>
```

**Réponse (200 OK) :**
```json
{
  "id": 123,
  "username": "ahmed.alami",
  "firstName": "Ahmed",
  "lastName": "Alami",
  "email": "ahmed.alami@ecole.ma",
  "role": "ELEVE",
  "langue": "ar",
  "dateNaissance": "2012-05-15",
  "classe": {
    "id": 12,
    "niveau": "CE3",
    "section": "A",
    "enseignant": {
      "id": 45,
      "firstName": "Mohammed",
      "lastName": "Bennani"
    }
  },
  "niveauTARL": "INTERMEDIAIRE",
  "groupeTARL": {
    "id": 8,
    "nom": "Groupe Champions",
    "niveauTARL": "INTERMEDIAIRE"
  },
  "pointsXP": 1250,
  "niveauGamification": 3,
  "badges": [
    {
      "id": 1,
      "nom": "Premier Test",
      "icone": "🏆",
      "dateObtention": "2024-09-15T10:30:00Z"
    }
  ],
  "stats": {
    "testsPassés": 5,
    "exercicesComplétés": 42,
    "tauxRéussite": 78.5,
    "tempsMoyenExercice": 180
  }
}
```

---

### 3.2 Créer un Utilisateur (Admin/Directeur)

**POST** `/users`

**Permissions :** ADMIN, DIRECTEUR

**Corps :**
```json
{
  "username": "fatima.eljaouhari",
  "password": "eljaouhari2025!",
  "firstName": "Fatima",
  "lastName": "El Jaouhari",
  "email": "fatima.eljaouhari@ecole.ma",
  "role": "ELEVE",
  "langue": "ar",
  "dateNaissance": "2012-08-20",
  "classeId": 12,
  "etablissementId": 5
}
```

**Réponse (201 Created) :**
```json
{
  "id": 456,
  "username": "fatima.eljaouhari",
  "message": "Utilisateur créé avec succès"
}
```

**Erreurs :**
- `409` : Username déjà existant
- `422` : Validation échouée (format email, âge, etc.)

---

### 3.3 Lister les Élèves d'une Classe

**GET** `/classes/{classeId}/eleves`

**Permissions :** ENSEIGNANT, DIRECTEUR, ADMIN

**Query Params :**
- `page` (default: 0)
- `size` (default: 20)
- `sort` (default: lastName,asc)
- `niveauTARL` (optionnel: DEBUTANT, INTERMEDIAIRE, AVANCE, EXCELLENT)
- `search` (optionnel: recherche par nom)

**Exemple :**
```
GET /classes/12/eleves?niveauTARL=INTERMEDIAIRE&search=ahmed
```

**Réponse (200 OK) :**
```json
{
  "content": [
    {
      "id": 123,
      "firstName": "Ahmed",
      "lastName": "Alami",
      "niveauTARL": "INTERMEDIAIRE",
      "groupeTARL": {
        "id": 8,
        "nom": "Groupe Champions"
      },
      "dernierTest": {
        "date": "2024-10-01T10:00:00Z",
        "scoreTotal": 72.5
      },
      "progression": "+8%"
    }
  ],
  "page": 0,
  "size": 20,
  "totalElements": 28
}
```

---

## 4. API TESTS DE POSITIONNEMENT

### 4.1 Créer un Test

**POST** `/tests`

**Permissions :** ENSEIGNANT, ADMIN

**Corps :**
```json
{
  "titre": "Test de Positionnement - Octobre 2024",
  "description": "Évaluation mensuelle CE3",
  "classeId": 12,
  "dateOuverture": "2024-10-15T08:00:00Z",
  "dateFermeture": "2024-10-15T17:00:00Z",
  "dureeMinutes": 45,
  "axes": ["NUMERATION", "CALCUL", "MESURES", "GEOMETRIE", "DONNEES", "PROBLEMES"],
  "niveauxDifficulte": ["FACILE", "MOYEN", "DIFFICILE"],
  "nombreQuestionsParAxe": 2,
  "modeAdaptatif": true
}
```

**Réponse (201 Created) :**
```json
{
  "id": 789,
  "titre": "Test de Positionnement - Octobre 2024",
  "statut": "BROUILLON",
  "nombreQuestionsTotal": 12,
  "createdAt": "2024-10-09T15:00:00Z",
  "message": "Test créé. Ajoutez des questions ou laissez le système les sélectionner automatiquement."
}
```

---

### 4.2 Lancer un Test

**POST** `/tests/{testId}/launch`

**Permissions :** ENSEIGNANT

**Réponse (200 OK) :**
```json
{
  "id": 789,
  "statut": "ACTIF",
  "nombreElevesNotifies": 28,
  "message": "Test lancé. Les élèves peuvent maintenant le passer."
}
```

---

### 4.3 Tests Disponibles pour un Élève

**GET** `/users/me/tests/available`

**Permissions :** ELEVE

**Réponse (200 OK) :**
```json
{
  "tests": [
    {
      "id": 789,
      "titre": "Test de Positionnement - Octobre 2024",
      "description": "Évaluation mensuelle CE3",
      "dateOuverture": "2024-10-15T08:00:00Z",
      "dateFermeture": "2024-10-15T17:00:00Z",
      "dureeMinutes": 45,
      "nombreQuestions": 12,
      "estDemarre": false,
      "tempsDemarre": null
    }
  ]
}
```

---

### 4.4 Démarrer un Test (Élève)

**POST** `/tests/{testId}/start`

**Permissions :** ELEVE

**Réponse (200 OK) :**
```json
{
  "sessionId": "uuid-session-123456",
  "testId": 789,
  "dateDebut": "2024-10-15T09:30:00Z",
  "dateLimite": "2024-10-15T10:15:00Z",
  "questions": [
    {
      "id": 1001,
      "ordre": 1,
      "axeCompetence": "NUMERATION",
      "typeH5P": "MultipleChoice",
      "contenuH5P": {
        "type": "H5P.MultipleChoice",
        "params": {
          "question": "Quel est le nombre qui vient après 1999 ?",
          "answers": [
            { "text": "1998", "correct": false },
            { "text": "2000", "correct": true },
            { "text": "2001", "correct": false },
            { "text": "1000", "correct": false }
          ]
        }
      },
      "points": 10,
      "tempsEstime": 60
    },
    {
      "id": 1002,
      "ordre": 2,
      "axeCompetence": "CALCUL",
      "typeH5P": "FillInTheBlanks",
      "contenuH5P": {
        "type": "H5P.Blanks",
        "params": {
          "text": "45 + 37 = *82*",
          "questions": ["82"]
        }
      },
      "points": 10,
      "tempsEstime": 90
    }
  ]
}
```

---

### 4.5 Soumettre une Réponse

**POST** `/tests/sessions/{sessionId}/answers`

**Permissions :** ELEVE

**Corps :**
```json
{
  "questionId": 1001,
  "reponse": {
    "selectedAnswers": [1]
  },
  "tempsReponse": 45
}
```

**Réponse (200 OK) :**
```json
{
  "saved": true,
  "questionSuivante": {
    "id": 1002,
    "ordre": 2,
    "...": "..."
  }
}
```

---

### 4.6 Soumettre le Test

**POST** `/tests/sessions/{sessionId}/submit`

**Permissions :** ELEVE

**Réponse (200 OK) :**
```json
{
  "resultatId": 5001,
  "scoreTotal": 75.5,
  "scores": {
    "NUMERATION": 80,
    "CALCUL": 70,
    "MESURES": 75,
    "GEOMETRIE": 85,
    "DONNEES": 65,
    "PROBLEMES": 78
  },
  "niveauTARLObtenu": "AVANCE",
  "niveauTARLPrecedent": "INTERMEDIAIRE",
  "progression": true,
  "feedback": "Excellent travail ! Tu as progressé au niveau Avancé. Continue ainsi ! 🌟",
  "badges": [
    {
      "id": 15,
      "nom": "Progression Niveau",
      "icone": "🚀",
      "nouveau": true
    }
  ],
  "xpGagne": 150,
  "detailsReponses": [
    {
      "questionId": 1001,
      "estCorrecte": true,
      "feedback": "Parfait ! Tu maîtrises bien les nombres.",
      "explication": null
    },
    {
      "questionId": 1002,
      "estCorrecte": false,
      "feedback": "Attention à la retenue !",
      "explication": "Pour 45 + 37 : (40+30) + (5+7) = 70 + 12 = 82"
    }
  ]
}
```

---

### 4.7 Résultats d'un Test (Enseignant)

**GET** `/tests/{testId}/results`

**Permissions :** ENSEIGNANT, DIRECTEUR, ADMIN

**Query Params :**
- `page`, `size`, `sort`
- `niveauTARL` (filter)
- `minScore`, `maxScore` (filter)

**Réponse (200 OK) :**
```json
{
  "test": {
    "id": 789,
    "titre": "Test de Positionnement - Octobre 2024",
    "dateOuverture": "2024-10-15T08:00:00Z",
    "dateFermeture": "2024-10-15T17:00:00Z"
  },
  "statistiques": {
    "nombreEleves": 28,
    "nombreParticipants": 26,
    "tauxParticipation": 92.8,
    "scoreMoyen": 68.5,
    "scoreMedian": 70,
    "ecartType": 12.3,
    "scoreMin": 42,
    "scoreMax": 95,
    "repartitionNiveaux": {
      "DEBUTANT": 3,
      "INTERMEDIAIRE": 12,
      "AVANCE": 9,
      "EXCELLENT": 2
    },
    "scoresParAxe": {
      "NUMERATION": 72.5,
      "CALCUL": 65.8,
      "MESURES": 70.2,
      "GEOMETRIE": 68.9,
      "DONNEES": 63.5,
      "PROBLEMES": 71.0
    }
  },
  "resultats": [
    {
      "eleveId": 123,
      "eleveNom": "Ahmed Alami",
      "scoreTotal": 75.5,
      "niveauTARL": "AVANCE",
      "progression": "+1 niveau",
      "dateSoumission": "2024-10-15T10:12:00Z",
      "dureeReelle": 42
    }
  ]
}
```

---

## 5. API GROUPES TARL

### 5.1 Demander Formation de Groupes (IA)

**POST** `/classes/{classeId}/groups/analyze`

**Permissions :** ENSEIGNANT

**Corps (optionnel) :**
```json
{
  "nombreGroupes": 4,
  "tailleMin": 6,
  "tailleMax": 15,
  "algorithme": "KMEANS_DBSCAN",
  "testIds": [789, 788, 787]
}
```

**Réponse (202 Accepted) :**
```json
{
  "jobId": "job-uuid-987654",
  "status": "PROCESSING",
  "message": "Analyse IA en cours. Vous serez notifié à la fin.",
  "estimatedTime": 30
}
```

---

### 5.2 Statut de l'Analyse

**GET** `/jobs/{jobId}`

**Réponse (200 OK) :**
```json
{
  "jobId": "job-uuid-987654",
  "status": "COMPLETED",
  "progress": 100,
  "result": {
    "groupesId": [101, 102, 103, 104]
  }
}
```

**Statuts possibles :**
- `PENDING` : En attente
- `PROCESSING` : En cours
- `COMPLETED` : Terminé
- `FAILED` : Échec

---

### 5.3 Obtenir les Groupes d'une Classe

**GET** `/classes/{classeId}/groups`

**Permissions :** ENSEIGNANT, DIRECTEUR, ADMIN

**Réponse (200 OK) :**
```json
{
  "classe": {
    "id": 12,
    "niveau": "CE3",
    "section": "A"
  },
  "dateCreation": "2024-10-10T14:30:00Z",
  "algorithme": "KMEANS_DBSCAN v1.0",
  "metriques": {
    "silhouetteScore": 0.67,
    "daviesBouldinIndex": 0.82
  },
  "groupes": [
    {
      "id": 101,
      "nom": "Groupe Étoiles",
      "niveauTARL": "EXCELLENT",
      "nombreEleves": 6,
      "scoreMoyen": 88.5,
      "progression": "+5%",
      "lacunesPrincipales": ["DONNEES"],
      "forcePrincipale": ["CALCUL", "GEOMETRIE"],
      "eleves": [
        {
          "id": 150,
          "nom": "Sara Alaoui",
          "scoreTotal": 92
        }
      ],
      "recommandations": [
        {
          "id": 2001,
          "contenu": {
            "id": 301,
            "titre": "Problèmes Complexes de Proportionnalité",
            "typeContenu": "EXERCICE"
          },
          "scoreRecommandation": 0.95,
          "explication": "Ce groupe excelle en calcul. Proposer des défis plus complexes."
        }
      ]
    },
    {
      "id": 102,
      "nom": "Groupe Champions",
      "niveauTARL": "AVANCE",
      "nombreEleves": 11,
      "scoreMoyen": 72.3,
      "progression": "+2%",
      "lacunesPrincipales": ["MESURES", "DONNEES"],
      "forcePrincipale": ["NUMERATION"],
      "eleves": [...],
      "recommandations": [...]
    },
    {
      "id": 103,
      "nom": "Groupe Braves",
      "niveauTARL": "INTERMEDIAIRE",
      "nombreEleves": 8,
      "scoreMoyen": 58.7,
      "progression": "+8%",
      "lacunesPrincipales": ["CALCUL"],
      "forcePrincipale": ["GEOMETRIE"],
      "alertes": [
        {
          "type": "STAGNATION",
          "message": "2 élèves stagnent depuis 2 semaines"
        }
      ],
      "eleves": [...],
      "recommandations": [...]
    },
    {
      "id": 104,
      "nom": "Groupe Explorateurs",
      "niveauTARL": "DEBUTANT",
      "nombreEleves": 3,
      "scoreMoyen": 42.1,
      "progression": "-1%",
      "lacunesPrincipales": ["CALCUL", "NUMERATION", "PROBLEMES"],
      "alertes": [
        {
          "type": "INTERVENTION_URGENTE",
          "niveau": "CRITIQUE",
          "message": "Intervention pédagogique urgente recommandée"
        }
      ],
      "eleves": [...],
      "recommandations": [...]
    }
  ]
}
```

---

### 5.4 Valider/Modifier les Groupes

**PUT** `/groups/{groupeId}`

**Permissions :** ENSEIGNANT

**Corps :**
```json
{
  "nom": "Groupe Super Champions",
  "eleveIds": [123, 124, 125, 126]
}
```

**Réponse (200 OK) :**
```json
{
  "id": 102,
  "nom": "Groupe Super Champions",
  "nombreEleves": 4,
  "centroideRecalcule": true,
  "message": "Groupe modifié avec succès"
}
```

---

### 5.5 Déplacer un Élève de Groupe

**POST** `/groups/{groupeId}/eleves`

**Permissions :** ENSEIGNANT

**Corps :**
```json
{
  "eleveId": 123,
  "ancienGroupeId": 102
}
```

**Réponse (200 OK) :**
```json
{
  "message": "Élève déplacé avec succès",
  "nouveauGroupe": {
    "id": 103,
    "nom": "Groupe Braves",
    "nombreEleves": 9
  }
}
```

---

## 6. API CONTENU PÉDAGOGIQUE

### 6.1 Créer un Contenu H5P

**POST** `/contents`

**Permissions :** ENSEIGNANT, ADMIN

**Corps :**
```json
{
  "titre": "Multiplication à 2 chiffres",
  "description": "Exercices progressifs sur la multiplication",
  "typeContenu": "EXERCICE",
  "axeCompetence": "CALCUL",
  "niveauTARL": "INTERMEDIAIRE",
  "difficulte": "MOYEN",
  "dureeEstimee": 15,
  "objetifsPedagogiques": "Maîtriser la technique de multiplication à 2 chiffres avec retenue",
  "motsClefs": ["multiplication", "retenue", "calcul"],
  "contenuH5P": {
    "type": "H5P.MultiChoice",
    "params": {
      "...": "..."
    }
  }
}
```

**Réponse (201 Created) :**
```json
{
  "id": 501,
  "titre": "Multiplication à 2 chiffres",
  "statutValidation": "VALIDE",
  "createdAt": "2024-10-09T16:00:00Z"
}
```

---

### 6.2 Assigner Contenu à un Groupe

**POST** `/groups/{groupeId}/assignments`

**Permissions :** ENSEIGNANT

**Corps :**
```json
{
  "contenuId": 501,
  "dateDebut": "2024-10-16T00:00:00Z",
  "dateFin": "2024-10-23T23:59:59Z",
  "obligatoire": true,
  "instructions": "À faire avant la prochaine séance"
}
```

**Réponse (201 Created) :**
```json
{
  "assignmentId": 6001,
  "nombreElevesNotifies": 8,
  "message": "Contenu assigné au groupe avec succès"
}
```

---

### 6.3 Exercices Disponibles pour Élève

**GET** `/users/me/exercises`

**Permissions :** ELEVE

**Query Params :**
- `type` : RECOMMANDE, ASSIGNE, LIBRE
- `axe` : NUMERATION, CALCUL, etc.
- `difficulte` : FACILE, MOYEN, DIFFICILE

**Réponse (200 OK) :**
```json
{
  "recommandes": [
    {
      "id": 501,
      "titre": "Multiplication à 2 chiffres",
      "typeContenu": "EXERCICE",
      "difficulte": "MOYEN",
      "dureeEstimee": 15,
      "scoreRecommandation": 0.92,
      "raison": "Recommandé pour améliorer tes compétences en calcul",
      "icone": "🧮",
      "estDejaTente": false
    }
  ],
  "assignes": [
    {
      "id": 502,
      "titre": "Périmètre des figures",
      "typeContenu": "EXERCICE",
      "difficulte": "FACILE",
      "dateLimite": "2024-10-20T23:59:59Z",
      "obligatoire": true,
      "estComplete": false,
      "progression": 0
    }
  ],
  "libres": [...]
}
```

---

### 6.4 Faire un Exercice

**POST** `/exercises/{exerciseId}/start`

**Permissions :** ELEVE

**Réponse (200 OK) :**
```json
{
  "sessionId": "uuid-exercise-123",
  "exercice": {
    "id": 501,
    "titre": "Multiplication à 2 chiffres",
    "contenuH5P": {...},
    "dureeEstimee": 15
  },
  "dateDebut": "2024-10-16T10:00:00Z"
}
```

---

### 6.5 Soumettre Exercice

**POST** `/exercises/sessions/{sessionId}/submit`

**Permissions :** ELEVE

**Corps :**
```json
{
  "reponses": [
    {
      "questionId": 1,
      "reponse": {...}
    }
  ],
  "dureeReelle": 12
}
```

**Réponse (200 OK) :**
```json
{
  "scoreObtenu": 85,
  "reussite": true,
  "feedback": "Très bien ! Tu maîtrises presque parfaitement la multiplication. 🌟",
  "corrections": [
    {
      "questionId": 1,
      "estCorrecte": true,
      "explication": null
    },
    {
      "questionId": 2,
      "estCorrecte": false,
      "reponseCorrecte": "56",
      "explication": "7 × 8 = 56. N'oublie pas tes tables !"
    }
  ],
  "xpGagne": 50,
  "nouveauBadge": null,
  "exerciceSuivant": {
    "id": 503,
    "titre": "Multiplication : Niveau Expert",
    "recommande": true
  }
}
```

---

## 7. API ANALYTICS

### 7.1 Dashboard Élève

**GET** `/users/me/analytics`

**Permissions :** ELEVE

**Réponse (200 OK) :**
```json
{
  "profil": {
    "niveauTARL": "INTERMEDIAIRE",
    "pointsXP": 1250,
    "niveauGamification": 3,
    "progressionVersNiveauSuivant": 65
  },
  "competences": {
    "NUMERATION": 75,
    "CALCUL": 68,
    "MESURES": 72,
    "GEOMETRIE": 80,
    "DONNEES": 60,
    "PROBLEMES": 70
  },
  "evolution": [
    {
      "date": "2024-09-01",
      "scoreGlobal": 60
    },
    {
      "date": "2024-09-15",
      "scoreGlobal": 65
    },
    {
      "date": "2024-10-01",
      "scoreGlobal": 72
    }
  ],
  "statistiques": {
    "testsPassés": 5,
    "exercicesComplétés": 42,
    "tauxRéussite": 78.5,
    "tempsTotalMinutes": 630,
    "sérieActuelle": 5,
    "meilleureAxe": "GEOMETRIE",
    "axeÀAméliorer": "DONNEES"
  },
  "badges": [
    {
      "id": 1,
      "nom": "Premier Test",
      "icone": "🏆",
      "dateObtention": "2024-09-15T10:30:00Z"
    }
  ],
  "prochainObjectif": {
    "titre": "Maîtriser les fractions",
    "progression": 40,
    "exercicesRestants": 3
  }
}
```

---

### 7.2 Dashboard Enseignant

**GET** `/classes/{classeId}/analytics`

**Permissions :** ENSEIGNANT, DIRECTEUR, ADMIN

**Query Params :**
- `periode` : SEMAINE, MOIS, TRIMESTRE, ANNEE

**Réponse (200 OK) :**
```json
{
  "classe": {
    "id": 12,
    "niveau": "CE3",
    "section": "A",
    "effectif": 28
  },
  "periode": "MOIS",
  "statistiquesGlobales": {
    "scoreMoyen": 68.5,
    "tauxParticipation": 92.8,
    "progressionMoyenne": "+6.2%",
    "repartitionNiveaux": {
      "DEBUTANT": 3,
      "INTERMEDIAIRE": 12,
      "AVANCE": 11,
      "EXCELLENT": 2
    }
  },
  "scoresParAxe": {
    "NUMERATION": 72.5,
    "CALCUL": 65.8,
    "MESURES": 70.2,
    "GEOMETRIE": 68.9,
    "DONNEES": 63.5,
    "PROBLEMES": 71.0
  },
  "evolutionTemporelle": [
    {
      "date": "2024-09-01",
      "scoreMoyen": 62
    },
    {
      "date": "2024-09-15",
      "scoreMoyen": 65
    },
    {
      "date": "2024-10-01",
      "scoreMoyen": 68.5
    }
  ],
  "groupesTARL": [
    {
      "id": 101,
      "nom": "Groupe Étoiles",
      "nombreEleves": 6,
      "scoreMoyen": 88.5,
      "tendance": "HAUSSE"
    }
  ],
  "alertes": [
    {
      "type": "DECROCHAGE",
      "niveau": "URGENT",
      "eleveId": 145,
      "eleveNom": "Youssef Tahiri",
      "message": "Aucun exercice complété depuis 2 semaines",
      "recommandation": "Entretien individuel + plan de soutien"
    },
    {
      "type": "STAGNATION",
      "niveau": "ATTENTION",
      "groupeId": 103,
      "groupeNom": "Groupe Braves",
      "message": "Pas de progression depuis 3 semaines",
      "recommandation": "Varier les méthodes pédagogiques"
    }
  ],
  "topPerformers": [
    {
      "eleveId": 150,
      "eleveNom": "Sara Alaoui",
      "scoreTotal": 92,
      "progression": "+15%"
    }
  ],
  "eleveEnDifficulte": [
    {
      "eleveId": 145,
      "eleveNom": "Youssef Tahiri",
      "scoreTotal": 38,
      "progression": "-5%",
      "lacunesPrincipales": ["CALCUL", "NUMERATION"]
    }
  ]
}
```

---

### 7.3 Dashboard Directeur

**GET** `/etablissements/{etablissementId}/analytics`

**Permissions :** DIRECTEUR, ADMIN

**Réponse (200 OK) :**
```json
{
  "etablissement": {
    "id": 5,
    "nom": "École Primaire Al Amal"
  },
  "periode": "TRIMESTRE",
  "statistiquesGlobales": {
    "nombreClasses": 12,
    "nombreEleves": 320,
    "nombreEnseignants": 12,
    "scoreMoyenEcole": 67.8,
    "tauxUtilisationPlateforme": 88.5
  },
  "comparaisonClasses": [
    {
      "classeId": 12,
      "niveau": "CE3-A",
      "enseignant": "M. Bennani",
      "scoreMoyen": 68.5,
      "progression": "+6.2%",
      "tauxParticipation": 92.8,
      "alertes": 2
    }
  ],
  "repartitionNiveauxEcole": {
    "DEBUTANT": 45,
    "INTERMEDIAIRE": 180,
    "AVANCE": 85,
    "EXCELLENT": 10
  },
  "evolutionGlobale": [...],
  "classesEnDifficulte": [
    {
      "classeId": 8,
      "niveau": "CE5-B",
      "scoreMoyen": 54.2,
      "recommandation": "Formation enseignant + ressources supplémentaires"
    }
  ]
}
```

---

## 8. API IA (MODULE PYTHON)

### 8.1 Clustering (Formation Groupes)

**POST** `/ml/cluster`

**Corps :**
```json
{
  "classeId": 12,
  "resultats": [
    {
      "eleveId": 123,
      "features": {
        "scoreNumeration": 75,
        "scoreCalcul": 68,
        "scoreMesures": 72,
        "scoreGeometrie": 80,
        "scoreDonnees": 60,
        "scoreProblemes": 70,
        "tempsMoyenReponse": 120,
        "tauxErreursCalcul": 0.25,
        "tauxErreursComprehension": 0.15,
        "niveauTARLActuel": 2
      }
    }
  ],
  "parametres": {
    "k": 4,
    "algorithme": "KMEANS_DBSCAN",
    "eps": 0.5,
    "minSamples": 3
  }
}
```

**Réponse (200 OK) :**
```json
{
  "jobId": "ml-job-123456",
  "clusters": [
    {
      "clusterId": 0,
      "niveauTARL": "EXCELLENT",
      "nombreEleves": 6,
      "centroide": [88, 92, 85, 90, 82, 89, 95, 0.08, 0.05, 3],
      "eleves": [150, 151, 152, 153, 154, 155],
      "caracteristiques": {
        "scoreMoyen": 88.5,
        "ecartType": 3.2,
        "lacunesPrincipales": ["DONNEES"],
        "forcePrincipale": ["CALCUL", "GEOMETRIE"]
      }
    },
    {
      "clusterId": 1,
      "niveauTARL": "AVANCE",
      "nombreEleves": 11,
      "centroide": [...],
      "eleves": [...],
      "caracteristiques": {...}
    },
    {
      "clusterId": 2,
      "niveauTARL": "INTERMEDIAIRE",
      "nombreEleves": 8,
      "centroide": [...],
      "eleves": [...],
      "caracteristiques": {...}
    },
    {
      "clusterId": 3,
      "niveauTARL": "DEBUTANT",
      "nombreEleves": 3,
      "centroide": [...],
      "eleves": [...],
      "caracteristiques": {...}
    }
  ],
  "metriques": {
    "silhouetteScore": 0.67,
    "daviesBouldinIndex": 0.82,
    "inertie": 123.45
  },
  "outliers": [],
  "tempsExecution": 2.5
}
```

---

### 8.2 Recommandation de Contenu

**POST** `/ml/recommend`

**Corps :**
```json
{
  "groupeId": 102,
  "profil": {
    "niveauTARL": "INTERMEDIAIRE",
    "lacunes": ["CALCUL", "MESURES"],
    "scores": {
      "NUMERATION": 72,
      "CALCUL": 58,
      "MESURES": 60,
      "GEOMETRIE": 75,
      "DONNEES": 68,
      "PROBLEMES": 70
    },
    "historiqueContenus": [301, 305, 310]
  },
  "contenusDisponibles": [
    {
      "id": 501,
      "axeCompetence": "CALCUL",
      "niveauTARL": "INTERMEDIAIRE",
      "difficulte": "MOYEN",
      "motsClefs": ["multiplication", "retenue"],
      "tauxReussiteMoyen": 0.75
    }
  ],
  "topK": 10
}
```

**Réponse (200 OK) :**
```json
{
  "recommandations": [
    {
      "contenuId": 501,
      "score": 0.92,
      "composantes": {
        "pertinenceLacunes": 0.95,
        "difficulteAdaptee": 0.90,
        "successGroupesSimilaires": 0.88,
        "nouveaute": 1.0
      },
      "explication": "Ce contenu cible directement la lacune principale du groupe (calcul) avec une difficulté adaptée.",
      "ordre": 1
    },
    {
      "contenuId": 502,
      "score": 0.88,
      "composantes": {...},
      "explication": "Renforcement des mesures avec exercices progressifs.",
      "ordre": 2
    }
  ],
  "algorithme": "HYBRID_CF_CBF",
  "tempsExecution": 0.8
}
```

---

### 8.3 Prédiction de Progression

**POST** `/ml/predict`

**Corps :**
```json
{
  "eleveId": 123,
  "historique": [
    {
      "date": "2024-09-01",
      "scoreGlobal": 60,
      "niveauTARL": 1
    },
    {
      "date": "2024-09-15",
      "scoreGlobal": 65,
      "niveauTARL": 1
    },
    {
      "date": "2024-10-01",
      "scoreGlobal": 72,
      "niveauTARL": 2
    }
  ],
  "engagement": {
    "tauxParticipation": 0.95,
    "tempsHebdomadaire": 120,
    "tauxCompletion": 0.88
  }
}
```

**Réponse (200 OK) :**
```json
{
  "predictions": {
    "probabiliteProgressionNiveauSuivant": 0.72,
    "tempsEstimeProgressionJours": 21,
    "scorePredit1Mois": 78.5,
    "risqueDecrochage": "FAIBLE",
    "confiance": 0.85
  },
  "recommandationsIA": [
    "Continuer sur cette lancée avec exercices réguliers",
    "Renforcer l'axe DONNEES pour progresser plus vite"
  ],
  "modele": "RandomForestRegressor v1.2",
  "features importance": {
    "progression_recente": 0.35,
    "taux_participation": 0.25,
    "score_actuel": 0.20,
    "temps_hebdomadaire": 0.15,
    "taux_completion": 0.05
  }
}
```

---

### 8.4 Génération de Feedback

**POST** `/ml/feedback`

**Corps :**
```json
{
  "eleveId": 123,
  "resultatTest": {
    "scoreTotal": 75,
    "niveauTARL": "AVANCE",
    "progression": true
  },
  "reponsesIncorrectes": [
    {
      "questionId": 1005,
      "axe": "CALCUL",
      "typeErreur": "RETENUE",
      "question": "47 + 38",
      "reponseEleve": "75",
      "bonneReponse": "85"
    }
  ],
  "langue": "ar"
}
```

**Réponse (200 OK) :**
```json
{
  "feedbackGlobal": "عمل ممتاز! لقد تقدمت إلى المستوى المتقدم. استمر هكذا! 🌟",
  "feedbackParAxe": {
    "CALCUL": "انتبه للاحتفاظ بالأرقام! راجع الخطوات",
    "NUMERATION": "ممتاز! أنت تتقن الأرقام جيداً",
    "...": "..."
  },
  "encouragement": "أنت في الطريق الصحيح! بقليل من التدريب ستصل للتميز",
  "conseilsPersonnalises": [
    "مارس عمليات الجمع مع الاحتفاظ لمدة 10 دقائق يومياً",
    "استخدم الألعاب التفاعلية لتحسين سرعتك"
  ],
  "prochaineEtape": "ركز على تمارين الضرب لتعزيز مهاراتك",
  "ton": "ENCOURAGEANT"
}
```

---

## 9. CODES D'ERREUR

### Format des Erreurs

```json
{
  "timestamp": "2024-10-09T15:30:00Z",
  "status": 400,
  "error": "Bad Request",
  "message": "Validation échouée",
  "path": "/api/v1/tests",
  "errors": [
    {
      "field": "dureeMinutes",
      "message": "La durée doit être entre 10 et 120 minutes",
      "rejectedValue": 150
    }
  ],
  "traceId": "abc123xyz"
}
```

### Codes Personnalisés

| Code | Message | Signification |
|------|---------|---------------|
| `AUTH_001` | Invalid credentials | Identifiants incorrects |
| `AUTH_002` | Token expired | Token expiré |
| `AUTH_003` | Account disabled | Compte désactivé |
| `USER_001` | Username already exists | Username déjà pris |
| `USER_002` | User not found | Utilisateur introuvable |
| `TEST_001` | Test not available | Test non disponible |
| `TEST_002` | Test already started | Test déjà commencé |
| `TEST_003` | Test time expired | Temps écoulé |
| `GROUP_001` | Analysis in progress | Analyse déjà en cours |
| `GROUP_002` | Insufficient data | Pas assez de données |
| `CONTENT_001` | Invalid H5P content | Contenu H5P invalide |
| `IA_001` | ML service unavailable | Service IA indisponible |
| `IA_002` | Clustering failed | Échec du clustering |

---

## 10. EXEMPLES DE REQUÊTES (cURL)

### Connexion
```bash
curl -X POST https://api.tarl-platform.ma/v1/auth/login \
  -H "Content-Type: application/json" \
  -d '{
    "username": "ahmed.alami",
    "password": "alami2025!",
    "langue": "ar"
  }'
```

### Obtenir Profil (avec Token)
```bash
curl -X GET https://api.tarl-platform.ma/v1/users/me \
  -H "Authorization: Bearer eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9..."
```

### Démarrer un Test
```bash
curl -X POST https://api.tarl-platform.ma/v1/tests/789/start \
  -H "Authorization: Bearer <token>" \
  -H "Content-Type: application/json"
```

### Demander Formation Groupes
```bash
curl -X POST https://api.tarl-platform.ma/v1/classes/12/groups/analyze \
  -H "Authorization: Bearer <token>" \
  -H "Content-Type: application/json" \
  -d '{
    "nombreGroupes": 4,
    "algorithme": "KMEANS_DBSCAN"
  }'
```

---

## 📚 RESSOURCES COMPLÉMENTAIRES

### Documentation Swagger
- **URL Production** : https://api.tarl-platform.ma/swagger-ui.html
- **URL Dev** : http://localhost:8080/swagger-ui.html

### Postman Collection
- Télécharger : [TARL_API_Collection.json](./postman/TARL_API_Collection.json)

### Webhooks (Optionnel)
Pour les notifications en temps réel :
```
POST https://votre-serveur.com/webhook
{
  "event": "TEST_COMPLETED",
  "data": {...}
}
```

---

**VERSION** : 1.0  
**DATE** : 9 Octobre 2024  
**AUTEUR** : Plateforme TARL - PFE Master  

**FIN DES SPÉCIFICATIONS API**

