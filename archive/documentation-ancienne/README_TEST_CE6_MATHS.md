# 📐 TEST DE POSITIONNEMENT CE6 - MATHÉMATIQUES
## رائز الموضعة - الرياضيات المستوى السادس

**Créé par Salima Bougar - 8 octobre 2025**

---

## 🎯 VUE D'ENSEMBLE

Ce dossier contient un **test de positionnement complet en mathématiques pour le niveau CE6**, conforme au programme marocain et à la méthode TARL (Teaching at the Right Level).

### Ce qui a été créé :

✅ **20 questions** couvrant 6 axes de compétences  
✅ **Format JSON** prêt pour intégration numérique  
✅ **Bilingue** (Français/Arabe)  
✅ **4 niveaux TARL** : Débutant, Intermédiaire, Avancé, Excellent  
✅ **Guide d'intégration technique** complet  
✅ **Script d'importation automatique** pour PostgreSQL  
✅ **Composants React** prêts à l'emploi  
✅ **Documentation pédagogique** pour enseignants  

---

## 📦 FICHIERS INCLUS

| Fichier | Description | Taille |
|---------|-------------|--------|
| `test_positionnement_ce6_maths.json` | **Données complètes du test** (20 questions avec métadonnées, barèmes, recommandations) | ~15 KB |
| `GUIDE_INTEGRATION_TEST_CE6_MATHS.md` | **Guide technique** : SQL, Java, React, API REST | ~10 pages |
| `TEST_CE6_MATHS_PRESENTATION.md` | **Présentation pédagogique** bilingue pour enseignants | ~8 pages |
| `import-test-ce6-maths.ps1` | **Script PowerShell** d'importation automatique dans PostgreSQL | ~150 lignes |
| `README_TEST_CE6_MATHS.md` | Ce fichier récapitulatif | - |

---

## 🚀 DÉMARRAGE RAPIDE (3 ÉTAPES)

### Étape 1️⃣ : Importer le test dans la base de données

```powershell
# Exécuter le script d'importation
.\import-test-ce6-maths.ps1
```

**Ce script va :**
- ✅ Créer les tables nécessaires (placement_tests, placement_test_responses, placement_test_results)
- ✅ Importer le test JSON dans PostgreSQL
- ✅ Créer les index pour optimiser les performances
- ✅ Vérifier que tout fonctionne correctement

### Étape 2️⃣ : Démarrer le backend

```powershell
cd backend
.\mvnw spring-boot:run
```

Le backend sera accessible sur : `http://localhost:8080`

### Étape 3️⃣ : Démarrer le frontend

```powershell
cd frontend
npm install  # Si première fois seulement
npm start
```

Le frontend sera accessible sur : `http://localhost:3000`

### ✅ Tester le test !

Accéder à : `http://localhost:3000/placement-test/ce6/math`

---

## 📊 STRUCTURE DU TEST

### **PARTIE A : Calculs et Numération (20 minutes)**
```
9 questions | 11 points maximum
├── Q1 : Écriture de nombres (facile - 1pt)
├── Q2 : Comparaison de décimaux (facile - 1pt)
├── Q3 : Valeur de position (moyen - 1pt)
├── Q4 : Addition (facile - 1pt)
├── Q5 : Soustraction (facile - 1pt)
├── Q6 : Multiplication (moyen - 1pt)
├── Q7 : Division (moyen - 1pt)
├── Q8 : Décimaux (moyen - 2pts)
└── Q9 : Fractions (moyen - 1pt)
```

### **PARTIE B : Mesures, Géométrie, Données (15 minutes)**
```
7 questions | 11 points maximum
├── Q10 : Conversion longueur (facile - 1pt)
├── Q11 : Conversion masse (moyen - 2pts)
├── Q12 : Périmètre rectangle (moyen - 2pts)
├── Q13 : Identification figure (facile - 1pt)
├── Q14 : Angles (moyen - 1pt)
├── Q15 : Lecture tableau (moyen - 2pts)
└── Q16 : Calcul moyenne (difficile - 2pts)
```

### **PARTIE C : Problèmes de Raisonnement (10 minutes)**
```
4 questions | 11 points maximum
├── Q17 : Problème division (moyen - 2pts)
├── Q18 : Proportionnalité (difficile - 3pts)
├── Q19 : Multi-étapes (difficile - 3pts)
└── Q20 : Géométrie appliquée (difficile - 3pts)
```

**TOTAL : 20 questions | 33 points (ramenés à 20)**

---

## 🎓 NIVEAUX TARL

Le score sur 20 détermine le niveau :

| Score | Niveau | Description |
|-------|--------|-------------|
| **0 - 5** | 🔴 **Débutant** (مبتدئ) | Bases à renforcer, manipulation concrète recommandée |
| **6 - 10** | 🟠 **Intermédiaire** (متوسط) | Acquis en cours, consolidation des techniques |
| **11 - 15** | 🔵 **Avancé** (متقدم) | Bonnes compétences, approfondissement nécessaire |
| **16 - 20** | 🟢 **Excellent** (ممتاز) | Maîtrise complète, enrichissement proposé |

---

## 💻 INTÉGRATION TECHNIQUE

### Architecture

```
┌─────────────────────────────────────────────────┐
│              Frontend (React)                   │
│  ┌──────────────────────────────────────────┐  │
│  │  PlacementTest.jsx                       │  │
│  │  • Affichage des questions               │  │
│  │  • Gestion des réponses                  │  │
│  │  • Timer par partie                      │  │
│  └──────────────────────────────────────────┘  │
│  ┌──────────────────────────────────────────┐  │
│  │  PlacementTestResults.jsx                │  │
│  │  • Affichage du score                    │  │
│  │  • Graphique radar des compétences       │  │
│  │  • Recommandations personnalisées        │  │
│  └──────────────────────────────────────────┘  │
└─────────────────────────────────────────────────┘
                      ↕ HTTP/REST
┌─────────────────────────────────────────────────┐
│          Backend (Spring Boot)                  │
│  ┌──────────────────────────────────────────┐  │
│  │  PlacementTestController                 │  │
│  │  GET  /api/placement-tests/{testId}      │  │
│  │  POST /api/placement-tests/responses     │  │
│  │  POST /api/.../complete                  │  │
│  └──────────────────────────────────────────┘  │
│  ┌──────────────────────────────────────────┐  │
│  │  PlacementTestService                    │  │
│  │  • Chargement du test                    │  │
│  │  • Correction automatique                │  │
│  │  • Calcul du niveau TARL                 │  │
│  │  • Génération des recommandations        │  │
│  └──────────────────────────────────────────┘  │
└─────────────────────────────────────────────────┘
                      ↕ JDBC
┌─────────────────────────────────────────────────┐
│           PostgreSQL Database                   │
│  • placement_tests (données JSON)              │
│  • placement_test_responses (réponses élèves)  │
│  • placement_test_results (résultats finaux)   │
└─────────────────────────────────────────────────┘
```

### Endpoints API

```
GET    /api/placement-tests/{testId}
       → Récupère les données du test

POST   /api/placement-tests/responses
       → Enregistre une réponse d'élève

POST   /api/placement-tests/{testId}/students/{studentId}/complete
       → Calcule le résultat final

GET    /api/placement-tests/{testId}/students/{studentId}/results
       → Récupère les résultats d'un élève

GET    /api/placement-tests/{testId}/class-report
       → Génère le rapport de classe pour l'enseignant
```

---

## 📈 RAPPORTS GÉNÉRÉS

### Pour l'élève :
```json
{
  "studentId": 123,
  "studentName": "Ahmed El Amrani",
  "scoreSur20": 13.5,
  "niveauTarl": "Avancé",
  "pointsForts": [
    "Calculs opératoires : 5/6",
    "Géométrie : 2/2",
    "Mesures : 4/5"
  ],
  "pointsAmeliorer": [
    "Problèmes complexes : 6/11",
    "Organisation de données : 3/4"
  ],
  "recommandations": "Approfondir la résolution de problèmes..."
}
```

### Pour l'enseignant (rapport classe) :
```json
{
  "classeId": "CE6-A",
  "moyenneClasse": 11.8,
  "repartitionNiveaux": {
    "debutant": 3,
    "intermediaire": 8,
    "avance": 12,
    "excellent": 5
  },
  "tauxReussiteParAxe": {
    "numeration": 0.75,
    "calculs": 0.68,
    "mesures": 0.72,
    "geometrie": 0.85,
    "donnees": 0.63,
    "problemes": 0.58
  }
}
```

---

## 🎨 CAPTURES D'ÉCRAN (DESIGN ATTENDU)

### Interface élève - Question

```
┌────────────────────────────────────────────────┐
│  📐 Test de Positionnement CE6 - Maths        │
│  ════════════════════════════════════════════  │
│  Question 6 / 20                    ⏱ 18:32   │
└────────────────────────────────────────────────┘

┌────────────────────────────────────────────────┐
│                                                │
│  Question 6                                    │
│                                                │
│  Calcule : 67 × 5 = ?                         │
│  احسب: 67 × 5 = ؟                             │
│                                                │
│  ┌──────────────────────────────────────────┐ │
│  │                                          │ │
│  │  Ta réponse : _____________              │ │
│  │                                          │ │
│  └──────────────────────────────────────────┘ │
│                                                │
│  💡 Astuce : Tu peux utiliser :               │
│     (60 × 5) + (7 × 5)                        │
│                                                │
│                        [Question suivante →]  │
└────────────────────────────────────────────────┘
```

### Interface résultats

```
┌────────────────────────────────────────────────┐
│  🎉 Félicitations ! Tu as terminé le test     │
└────────────────────────────────────────────────┘

┌────────────────────────────────────────────────┐
│                                                │
│             TON SCORE : 13,5 / 20              │
│                                                │
│            🔵 Niveau : AVANCÉ                  │
│               (متقدم)                          │
│                                                │
└────────────────────────────────────────────────┘

       [Graphique radar des 6 compétences]

┌────────────────────────────────────────────────┐
│  ✅ Tes points forts                          │
│  • Calculs opératoires                        │
│  • Géométrie                                  │
│                                                │
│  📈 À améliorer                                │
│  • Problèmes complexes                        │
│  • Organisation de données                    │
└────────────────────────────────────────────────┘
```

---

## 🧪 TESTS ET VALIDATION

### Tests unitaires backend

```java
@Test
public void testCalculateScore() {
    PlacementTestResult result = testService.calculateResult(
        "TARL_CE6_MATH_PLACEMENT_2025", 
        123
    );
    assertEquals(13.5, result.getScoreSur20(), 0.1);
    assertEquals("Avancé", result.getNiveauTarl());
}

@Test
public void testDetermineNiveauTarl() {
    assertEquals("Débutant", service.determineNiveauTarl(4.5));
    assertEquals("Intermédiaire", service.determineNiveauTarl(8.0));
    assertEquals("Avancé", service.determineNiveauTarl(13.0));
    assertEquals("Excellent", service.determineNiveauTarl(18.5));
}
```

### Tests d'intégration

```powershell
# Tester l'API
.\test-placement-test-api.ps1

# Résultat attendu :
# ✅ GET /api/placement-tests/TARL_CE6_MATH_PLACEMENT_2025 : OK
# ✅ POST /api/placement-tests/responses : OK
# ✅ POST /api/.../complete : OK
# ✅ GET /api/.../results : OK
```

---

## 📚 DOCUMENTATION COMPLÈTE

### Pour les enseignants :
📄 **TEST_CE6_MATHS_PRESENTATION.md**
- Vue d'ensemble du test
- Exemples de questions
- Recommandations par niveau
- Guide de passation
- Interprétation des résultats

### Pour les développeurs :
📄 **GUIDE_INTEGRATION_TEST_CE6_MATHS.md**
- Scripts SQL complets
- Code Java (Spring Boot)
- Composants React
- API REST endpoints
- Configuration PostgreSQL

### Données du test :
📄 **test_positionnement_ce6_maths.json**
- Métadonnées du test
- 20 questions complètes (FR/AR)
- Barèmes détaillés
- Grille d'analyse
- Recommandations de remédiation

---

## ✅ CHECKLIST D'INTÉGRATION

### Côté Base de Données
- [ ] PostgreSQL installé et démarré
- [ ] Base de données `tarl_assessments` créée
- [ ] Script `import-test-ce6-maths.ps1` exécuté
- [ ] Tables créées (placement_tests, placement_test_responses, placement_test_results)
- [ ] Test importé avec succès
- [ ] Index créés pour les performances

### Côté Backend (Spring Boot)
- [ ] Entités JPA créées (PlacementTest, PlacementTestResponse, PlacementTestResult)
- [ ] Repositories créés
- [ ] PlacementTestService implémenté
- [ ] PlacementTestController créé
- [ ] Endpoints testés avec Postman/curl
- [ ] Correction automatique fonctionnelle
- [ ] Calcul du niveau TARL validé

### Côté Frontend (React)
- [ ] Composant PlacementTest.jsx créé
- [ ] Composant PlacementTestResults.jsx créé
- [ ] Styles CSS ajoutés
- [ ] Navigation configurée
- [ ] Appels API fonctionnels
- [ ] Affichage des questions OK
- [ ] Enregistrement des réponses OK
- [ ] Affichage des résultats OK

### Tests et Validation
- [ ] Test élève complet effectué
- [ ] Scores calculés correctement
- [ ] Niveaux TARL attribués correctement
- [ ] Rapport enseignant généré
- [ ] Graphiques affichés
- [ ] Recommandations pertinentes
- [ ] Responsive design vérifié

---

## 🐛 DÉPANNAGE

### Problème : Le script d'importation échoue

**Solution :**
```powershell
# Vérifier que PostgreSQL est démarré
Get-Service postgresql*

# Vérifier la connexion
psql -h localhost -U tarl_user -d tarl_assessments -c "SELECT version();"

# Vérifier que le fichier JSON existe
Test-Path "test_positionnement_ce6_maths.json"
```

### Problème : Le test ne s'affiche pas

**Solution :**
```powershell
# Vérifier que le test est bien importé
psql -h localhost -U tarl_user -d tarl_assessments -c "SELECT test_id, titre FROM placement_tests;"

# Vérifier les logs du backend
cd backend
.\mvnw spring-boot:run
# Regarder les logs pour les erreurs
```

### Problème : Les scores sont incorrects

**Solution :**
- Vérifier la logique de correction dans `PlacementTestService.java`
- Vérifier le barème dans le JSON (33 points → 20)
- Vérifier la formule : `(scoreBrut / 33.0) * 20.0`

---

## 🔧 PERSONNALISATION

### Modifier une question

1. Éditer le fichier `test_positionnement_ce6_maths.json`
2. Modifier la question souhaitée
3. Réimporter : `.\import-test-ce6-maths.ps1`

### Changer les niveaux TARL

Éditer dans le JSON :
```json
"niveaux_tarl": {
  "debutant": { "min": 0, "max": 6 },
  "intermediaire": { "min": 7, "max": 12 },
  "avance": { "min": 13, "max": 17 },
  "excellent": { "min": 18, "max": 20 }
}
```

### Ajouter des axes de compétences

Modifier dans `grille_analyse` et ajouter les questions correspondantes.

---

## 📞 SUPPORT

### Questions pédagogiques
- **Auteur** : Salima Bougar
- **Email** : salima.bougar@tarl.ma

### Questions techniques
- **Documentation** : Voir `GUIDE_INTEGRATION_TEST_CE6_MATHS.md`
- **GitHub Issues** : (si applicable)

---

## 📜 LICENCE ET CRÉDITS

- **Auteur** : Salima Bougar
- **Date** : 8 octobre 2025
- **Projet** : Plateforme TARL Maroc
- **Méthode** : TARL (Teaching at the Right Level)
- **Conformité** : Programme officiel marocain (Ministère de l'Éducation Nationale)

---

## 🎯 PROCHAINES ÉTAPES

1. ✅ Test CE6 Mathématiques créé
2. 🔜 Créer le test CE6 Français/Arabe
3. 🔜 Créer les tests pour les autres niveaux (CE1-CE5)
4. 🔜 Intégration H5P pour contenu interactif
5. 🔜 Tableau de bord enseignant avancé
6. 🔜 Application mobile

---

**✨ Le test est prêt à être utilisé ! ✨**

*Document créé le 8 octobre 2025 par Salima Bougar*

