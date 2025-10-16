# Guide de Correction - Placement Test Service

## 🔴 Problème Identifié

Le service `placementTestService.js` dans le frontend utilise des **endpoints qui n'existent pas** dans le backend.

### Endpoints Frontend vs Backend

| Frontend Appelle | Backend Offre | Statut |
|------------------|---------------|--------|
| `GET /api/placement-tests/subject/:subject` | ❌ N'existe pas | 🔴 INCOMPATIBLE |
| `GET /api/positionnement-tests/:id/questions` | ❌ N'existe pas | 🔴 INCOMPATIBLE |
| `POST /api/placement-tests/start` | ❌ N'existe pas | 🔴 INCOMPATIBLE |
| `GET /api/placement-tests/student/:studentId/subject/:subject/active-session` | ❌ N'existe pas | 🔴 INCOMPATIBLE |
| ❌ Non utilisé | `GET /api/tests/by-level/:level/by-subject/:subject` | ✅ DISPONIBLE |
| ❌ Non utilisé | `GET /api/tests/:testId/questions` | ✅ DISPONIBLE |
| ❌ Non utilisé | `POST /api/tests/:testId/submit` | ✅ DISPONIBLE |
| ❌ Non utilisé | `GET /api/tests/student/:studentId/history` | ✅ DISPONIBLE |

---

## ✅ Solution

Mettre à jour `frontend/src/services/placementTestService.js` pour utiliser les endpoints corrects.

---

## 📝 Fichier Corrigé Complet

Voici le fichier `placementTestService.js` corrigé:

```javascript
import axios from 'axios';
import { getAccessToken } from './authService';
import { ENV_CONFIG } from '../config/env';

// Créer une instance axios configurée
const api = axios.create({
  baseURL: ENV_CONFIG.ASSESSMENT_API_URL || '/api',
  timeout: 30000,
});

// Intercepteur pour ajouter le token JWT
api.interceptors.request.use(
  (config) => {
    const token = getAccessToken();
    if (token) {
      config.headers.Authorization = `Bearer ${token}`;
    }
    return config;
  },
  (error) => {
    return Promise.reject(error);
  }
);

class PlacementTestService {
  /**
   * ✅ CORRIGÉ: Obtenir un test par niveau et matière
   * Ancien: /placement-tests/subject/:subject
   * Nouveau: /tests/by-level/:level/by-subject/:subject
   */
  async getTestByLevelAndSubject(level, subject) {
    try {
      console.log(`🔄 Récupération du test: ${level} - ${subject}`);
      const response = await api.get(`/tests/by-level/${level}/by-subject/${subject}`);
      console.log(`✅ Test récupéré:`, response.data);
      return response.data;
    } catch (error) {
      console.error('❌ Erreur lors de la récupération du test:', error);
      
      if (error.response?.status === 404) {
        console.log('ℹ️ Aucun test trouvé pour ce niveau et cette matière');
        return null;
      }
      
      throw error;
    }
  }

  /**
   * ✅ CORRIGÉ: Obtenir les tests disponibles pour un niveau
   * Ancien: /placement-tests/subject/:subject
   * Nouveau: /tests/available/:level
   */
  async getAvailableTests(level) {
    try {
      console.log(`🔄 Récupération des tests disponibles pour: ${level}`);
      const response = await api.get(`/tests/available/${level}`);
      console.log(`✅ Tests récupérés:`, response.data);
      return response.data;
    } catch (error) {
      console.error('❌ Erreur lors de la récupération des tests:', error);
      
      if (error.response?.status === 404) {
        console.log('ℹ️ Aucun test trouvé pour ce niveau');
        return [];
      }
      
      throw error;
    }
  }

  /**
   * ✅ CORRIGÉ: Obtenir toutes les questions d'un test
   * Ancien: /positionnement-tests/:id/questions
   * Nouveau: /tests/:testId/questions
   */
  async getTestQuestions(testId) {
    try {
      console.log(`🔄 Récupération des questions pour le test: ${testId}`);
      const response = await api.get(`/tests/${testId}/questions`);
      console.log(`✅ Questions récupérées:`, response.data);
      return response.data;
    } catch (error) {
      console.error('❌ Erreur lors de la récupération des questions:', error);
      throw error;
    }
  }

  /**
   * ✅ CORRIGÉ: Soumettre un test
   * Ancien: Logique de session complexe
   * Nouveau: Soumission directe avec analyse
   */
  async submitTest(testId, studentId, answers) {
    try {
      console.log(`🔄 Soumission du test ${testId} pour l'élève ${studentId}`);
      
      const submission = {
        studentId: studentId,
        answers: answers,
        submittedAt: new Date().toISOString()
      };
      
      const response = await api.post(`/tests/${testId}/submit`, submission);
      console.log(`✅ Test soumis avec succès:`, response.data);
      return response.data;
    } catch (error) {
      console.error('❌ Erreur lors de la soumission du test:', error);
      throw error;
    }
  }

  /**
   * ✅ CORRIGÉ: Obtenir les résultats d'un test pour un élève
   * Ancien: Logique de session
   * Nouveau: Résultats directs
   */
  async getTestResults(testId, studentId) {
    try {
      console.log(`🔄 Récupération des résultats: Test ${testId}, Élève ${studentId}`);
      const response = await api.get(`/tests/${testId}/results/${studentId}`);
      console.log(`✅ Résultats récupérés:`, response.data);
      return response.data;
    } catch (error) {
      console.error('❌ Erreur lors de la récupération des résultats:', error);
      
      if (error.response?.status === 404) {
        console.log('ℹ️ Aucun résultat trouvé');
        return null;
      }
      
      throw error;
    }
  }

  /**
   * ✅ CORRIGÉ: Obtenir l'historique des tests d'un élève
   * Ancien: /placement-tests/student/:studentId/subject/:subject/history
   * Nouveau: /tests/student/:studentId/history
   */
  async getStudentTestHistory(studentId) {
    try {
      console.log(`🔄 Récupération de l'historique pour l'élève: ${studentId}`);
      const response = await api.get(`/tests/student/${studentId}/history`);
      console.log(`✅ Historique récupéré:`, response.data);
      return response.data;
    } catch (error) {
      console.error('❌ Erreur lors de la récupération de l\'historique:', error);
      
      if (error.response?.status === 404) {
        return [];
      }
      
      throw error;
    }
  }

  /**
   * ✅ CORRIGÉ: Obtenir les statistiques d'un test
   * Nouveau endpoint disponible backend
   */
  async getTestStats(testId) {
    try {
      console.log(`🔄 Récupération des statistiques du test: ${testId}`);
      const response = await api.get(`/tests/${testId}/stats`);
      console.log(`✅ Statistiques récupérées:`, response.data);
      return response.data;
    } catch (error) {
      console.error('❌ Erreur lors de la récupération des statistiques:', error);
      throw error;
    }
  }

  /**
   * Calculer le score d'un test (logique locale)
   */
  calculateTestScore(answers, questions) {
    let correctAnswers = 0;
    let totalQuestions = questions.length;
    let objectivesResults = {};

    questions.forEach(question => {
      const userAnswer = answers[question.id];
      const isCorrect = userAnswer === question.correctAnswer;
      
      if (isCorrect) {
        correctAnswers++;
      }

      // Compter les résultats par objectif
      const objectiveId = question.objectiveId;
      if (!objectivesResults[objectiveId]) {
        objectivesResults[objectiveId] = { correct: 0, total: 0 };
      }
      objectivesResults[objectiveId].total++;
      if (isCorrect) {
        objectivesResults[objectiveId].correct++;
      }
    });

    const scorePercentage = (correctAnswers / totalQuestions) * 100;
    const passed = scorePercentage >= 70;

    // Calculer les objectifs réussis/échoués
    let objectivesPassed = 0;
    let objectivesFailed = 0;

    Object.values(objectivesResults).forEach(result => {
      const objectiveScore = (result.correct / result.total) * 100;
      if (objectiveScore >= 70) {
        objectivesPassed++;
      } else {
        objectivesFailed++;
      }
    });

    return {
      totalQuestions,
      correctAnswers,
      scorePercentage: Math.round(scorePercentage * 100) / 100,
      passed,
      objectivesPassed,
      objectivesFailed,
      objectivesResults
    };
  }

  /**
   * Obtenir les informations d'affichage pour un niveau
   */
  getLevelDisplayInfo(level) {
    const levelInfo = {
      'CE1': {
        displayName: 'CE1',
        description: 'Cours Élémentaire 1ère année',
        color: 'blue',
        icon: '📚'
      },
      'CE2': {
        displayName: 'CE2',
        description: 'Cours Élémentaire 2ème année',
        color: 'green',
        icon: '📖'
      },
      'CE3': {
        displayName: 'CE3',
        description: 'Cours Élémentaire 3ème année',
        color: 'yellow',
        icon: '📘'
      },
      'CE4': {
        displayName: 'CE4',
        description: 'Cours Élémentaire 4ème année',
        color: 'orange',
        icon: '📙'
      },
      'CE5': {
        displayName: 'CE5',
        description: 'Cours Élémentaire 5ème année',
        color: 'red',
        icon: '📕'
      },
      'CE6': {
        displayName: 'CE6',
        description: 'Cours Élémentaire 6ème année',
        color: 'purple',
        icon: '📗'
      }
    };

    return levelInfo[level] || {
      displayName: level,
      description: 'Niveau non défini',
      color: 'gray',
      icon: '❓'
    };
  }

  /**
   * Obtenir les informations d'affichage pour une matière
   */
  getSubjectDisplayInfo(subject) {
    const subjectInfo = {
      'maths': {
        displayName: 'Mathématiques',
        icon: '🔢',
        color: 'blue'
      },
      'francais': {
        displayName: 'Français',
        icon: '📖',
        color: 'green'
      },
      'arabe': {
        displayName: 'Arabe',
        icon: '📝',
        color: 'amber'
      }
    };

    const normalizedSubject = subject.toLowerCase();
    return subjectInfo[normalizedSubject] || {
      displayName: subject,
      icon: '📚',
      color: 'gray'
    };
  }
}

export default new PlacementTestService();
```

---

## 🔧 Étapes de Correction

### 1. Sauvegarder l'ancien fichier
```powershell
cd frontend/src/services
Copy-Item placementTestService.js placementTestService.js.backup
```

### 2. Remplacer le contenu
Copier le nouveau code ci-dessus dans `frontend/src/services/placementTestService.js`

### 3. Mettre à jour les composants qui utilisent ce service

Vérifier les fichiers qui importent `placementTestService`:
```bash
grep -r "import.*placementTestService" frontend/src
```

Principaux fichiers à vérifier:
- `frontend/src/pages/PlacementTestPage.jsx`
- `frontend/src/pages/StudentHomePage.jsx`
- `frontend/src/components/PlacementTestComponent.jsx`

### 4. Adapter l'utilisation dans les composants

**Avant**:
```javascript
// Ancien code
const tests = await placementTestService.getPlacementTestsBySubject('maths');
const questions = await placementTestService.getTestQuestions(testId);
const session = await placementTestService.startPlacementTestSession(studentId, 'maths', 'CE3');
```

**Après**:
```javascript
// Nouveau code
const test = await placementTestService.getTestByLevelAndSubject('CE3', 'maths');
const questions = await placementTestService.getTestQuestions(testId);
const result = await placementTestService.submitTest(testId, studentId, answers);
```

### 5. Tester les changements

```powershell
cd frontend
npm run dev
```

Puis tester:
1. ✅ Accéder à la page de test de positionnement
2. ✅ Charger un test par niveau et matière
3. ✅ Afficher les questions
4. ✅ Soumettre les réponses
5. ✅ Voir les résultats

---

## 📊 Changements Principaux

| Fonctionnalité | Avant | Après |
|----------------|-------|-------|
| Récupérer tests | `/placement-tests/subject/:subject` | `/tests/by-level/:level/by-subject/:subject` |
| Questions | `/positionnement-tests/:id/questions` | `/tests/:testId/questions` |
| Démarrer test | `/placement-tests/start` | Supprimé (soumission directe) |
| Session active | `/placement-tests/student/:id/subject/:s/active-session` | Supprimé (pas de sessions) |
| Soumettre | Logique complexe | `/tests/:testId/submit` |
| Résultats | `/placement-tests/:id/result` | `/tests/:testId/results/:studentId` |
| Historique | `/placement-tests/student/:id/subject/:s/history` | `/tests/student/:studentId/history` |

---

## ✅ Vérification Post-Correction

### Tests à effectuer:

1. **Test de connexion**
```bash
curl http://localhost:8082/api/tests/available/CE3
```

2. **Test avec niveau et matière**
```bash
curl http://localhost:8082/api/tests/by-level/CE3/by-subject/maths
```

3. **Test de questions**
```bash
curl http://localhost:8082/api/tests/1/questions
```

4. **Via le frontend**
- [ ] Ouvrir http://localhost:5173
- [ ] Se connecter comme élève
- [ ] Accéder aux tests de positionnement
- [ ] Sélectionner un niveau et une matière
- [ ] Vérifier que le test se charge
- [ ] Répondre aux questions
- [ ] Soumettre et voir les résultats

---

## 🎯 Résultat Attendu

Après correction, le service de placement test sera:
- ✅ **100% connecté** avec le backend
- ✅ **Fonctionnel** pour tous les flux utilisateur
- ✅ **Compatible** avec l'architecture existante
- ✅ **Sans logique de session** (simplification)

---

## 📝 Notes Importantes

### Logique de Session Supprimée
L'ancien code avait une logique de "session active" qui n'existe pas backend. 
Cette logique n'est **pas nécessaire** car:
- Le backend gère déjà les résultats par `testId + studentId`
- Pas besoin de "démarrer" une session
- Soumission directe plus simple

### Migration des Composants
Si des composants utilisent l'ancienne logique de session:
1. Supprimer les appels à `startPlacementTestSession`
2. Supprimer les appels à `getActiveSession`
3. Utiliser directement `getTestByLevelAndSubject` + `submitTest`

---

**Document créé le**: 14 Octobre 2025  
**Version**: 1.0

