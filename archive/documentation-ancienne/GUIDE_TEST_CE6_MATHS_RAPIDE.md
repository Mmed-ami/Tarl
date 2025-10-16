# 🚀 GUIDE DE TEST RAPIDE - TEST CE6 MATHÉMATIQUES

**Date : 8 octobre 2025**  
**Créé par : Salima Bougar**

---

## ✅ ÉTAPE 1 : IMPORTER LE TEST DANS LA BASE DE DONNÉES

### Option A : Utiliser le script BAT (Windows - Le plus simple)

1. Double-cliquer sur le fichier :
   ```
   executer-import-test-ce6-maths.bat
   ```

2. Attendre que le script termine l'importation

3. Vérifier les messages de succès

### Option B : Utiliser PowerShell directement

```powershell
.\executer-import-test-ce6-maths.ps1
```

### Option C : Utiliser psql directement

```bash
psql -h localhost -U tarl_user -d tarl_assessments -f database\import_test_ce6_maths_complete.sql
```

### ✅ Vérification de l'import

Après l'import, vérifier que tout est correct :

```sql
-- Connexion
psql -h localhost -U tarl_user -d tarl_assessments

-- Vérifier le test
SELECT id, level, level_display_name, max_questions, objectives_count 
FROM placement_tests 
WHERE level = 'ce6' AND subject = 'maths';

-- Résultat attendu :
-- id | level | level_display_name      | max_questions | objectives_count
-- ---+-------+-------------------------+---------------+-----------------
--  X | ce6   | CE6 - Sixième Année     | 20            | 6

-- Vérifier les objectifs
SELECT COUNT(*) as nombre_objectifs 
FROM placement_test_objectives o
JOIN placement_tests t ON o.test_id = t.id
WHERE t.level = 'ce6' AND t.subject = 'maths';

-- Résultat attendu : 6

-- Vérifier les questions
SELECT COUNT(*) as nombre_questions 
FROM placement_test_questions q
JOIN placement_tests t ON q.test_id = t.id
WHERE t.level = 'ce6' AND t.subject = 'maths';

-- Résultat attendu : 20

-- Quitter psql
\q
```

---

## ✅ ÉTAPE 2 : DÉMARRER LE BACKEND

### Ouvrir un premier terminal

```powershell
cd backend\assessment-service
.\mvnw spring-boot:run
```

### ⏱ Attendre le démarrage complet

Attendre de voir :
```
Started AssessmentServiceApplication in X.XXX seconds
```

Le backend sera accessible sur : `http://localhost:8080`

---

## ✅ ÉTAPE 3 : DÉMARRER LE FRONTEND

### Ouvrir un deuxième terminal

```powershell
cd frontend
npm start
```

### ⏱ Attendre le démarrage

Le navigateur devrait s'ouvrir automatiquement sur :
```
http://localhost:3000
```

---

## ✅ ÉTAPE 4 : TESTER LE TEST CE6 MATHS

### 1. Se connecter à la plateforme

- Aller sur : `http://localhost:3000`
- Se connecter avec un compte **élève** CE6
  
**Exemple de compte test :**
```
Email : jamila2025@test.ma
Mot de passe : jamila2025!
```

### 2. Accéder au test

Deux méthodes possibles :

#### Méthode A : Via la page des tests de positionnement
1. Cliquer sur "Tests de Positionnement" dans le menu
2. Sélectionner "Mathématiques CE6"
3. Cliquer sur "Commencer le test"

#### Méthode B : Accès direct
- Aller directement sur : `http://localhost:3000/ce6-math-test`

### 3. Passer le test

1. **Page d'introduction** : Lire les consignes et cliquer sur "Commencer le test"

2. **Partie A - Questions 1 à 9** (Calculs et Numération)
   - Répondre aux questions
   - Utiliser les indices 💡 si besoin
   - Naviguer avec les boutons "Précédent" / "Suivant"

3. **Partie B - Questions 10 à 16** (Mesures, Géométrie, Données)
   - Continuer à répondre
   - Observer la barre de progression

4. **Partie C - Questions 17 à 20** (Problèmes de Raisonnement)
   - Questions plus complexes
   - Prendre le temps de lire attentivement

5. **Soumettre le test**
   - Cliquer sur "Terminer le test" à la dernière question

### 4. Voir les résultats

La page de résultats devrait afficher :
- ✅ Score sur 20 avec pourcentage
- 🎯 Niveau TARL attribué (Débutant, Intermédiaire, Avancé, Excellent)
- 📊 Résultats détaillés par axe de compétences
- ✅ Points forts identifiés
- 📈 Points à améliorer
- 💡 Recommandations personnalisées

---

## 🧪 TESTS À EFFECTUER

### Test 1 : Affichage des questions ✓

- [ ] Les 20 questions s'affichent correctement
- [ ] Les textes en français sont lisibles
- [ ] Les textes en arabe s'affichent (RTL)
- [ ] Les choix multiples s'affichent pour les questions QCM
- [ ] Le champ de texte s'affiche pour les questions ouvertes

### Test 2 : Navigation ✓

- [ ] Bouton "Précédent" fonctionne
- [ ] Bouton "Suivant" fonctionne
- [ ] Mini-carte des questions fonctionne (clic sur un numéro)
- [ ] Les questions répondues sont marquées en vert
- [ ] La question actuelle est marquée en bleu

### Test 3 : Réponses ✓

- [ ] Peut saisir du texte dans les questions ouvertes
- [ ] Peut sélectionner un choix multiple
- [ ] Les réponses sont conservées lors de la navigation
- [ ] Les indices 💡 s'affichent correctement

### Test 4 : Timer ✓

- [ ] Le chronomètre s'affiche
- [ ] Le temps décompte correctement
- [ ] Le temps devient rouge si < 5 minutes

### Test 5 : Soumission ✓

- [ ] Le bouton "Terminer le test" apparaît à la Q20
- [ ] La soumission fonctionne
- [ ] Redirection vers la page de résultats

### Test 6 : Résultats ✓

- [ ] Le score s'affiche correctement
- [ ] Le niveau TARL est attribué
- [ ] Les graphiques s'affichent
- [ ] Les recommandations sont pertinentes
- [ ] Les boutons "Retour" et "Refaire" fonctionnent

---

## 🐛 DÉPANNAGE

### Problème : Le test ne s'affiche pas

**Solution :**
```powershell
# Vérifier que le test existe dans la DB
psql -h localhost -U tarl_user -d tarl_assessments -c "SELECT * FROM placement_tests WHERE level='ce6'"

# Si vide, réimporter :
.\executer-import-test-ce6-maths.bat
```

### Problème : "Failed to fetch" ou erreur réseau

**Solution :**
1. Vérifier que le backend est démarré (port 8080)
2. Vérifier les logs du backend pour voir les erreurs
3. Vérifier la configuration du proxy dans `frontend/vite.config.js`

### Problème : Les questions ne s'affichent pas

**Solution :**
```javascript
// Vérifier dans la console navigateur (F12)
// Regarder les erreurs réseau dans l'onglet "Network"
```

### Problème : La page de résultats est vide

**Solution :**
- Vérifier que le state est bien passé lors de la navigation
- Regarder dans la console navigateur pour voir les erreurs

---

## 📊 EXEMPLE DE RÉPONSES POUR TESTER

Voici des réponses correctes pour tester rapidement :

| Q | Réponse correcte |
|---|------------------|
| Q1 | 4023 |
| Q2 | < |
| Q3 | 800 |
| Q4 | 734 |
| Q5 | 653 |
| Q6 | 335 |
| Q7 | 12 |
| Q8 | 16.25 |
| Q9 | 3/8 |
| Q10 | 250 |
| Q11 | 3250 |
| Q12 | 26 |
| Q13 | 6 |
| Q14 | 90 |
| Q15 | Bananes |
| Q16 | 15 |
| Q17 | 7 |
| Q18 | 25 |
| Q19 | 77 |
| Q20 | 40 |

**Score attendu avec toutes les réponses correctes : 20/20 (100%) → Niveau Excellent** 🟢

---

## 📝 CHECKLIST COMPLÈTE

### Import ✓
- [ ] Script SQL exécuté sans erreur
- [ ] Test CE6 créé dans `placement_tests`
- [ ] 6 objectifs créés dans `placement_test_objectives`
- [ ] 20 questions créées dans `placement_test_questions`

### Backend ✓
- [ ] Assessment-service démarre sans erreur
- [ ] Endpoint `/api/placement-tests` accessible
- [ ] Peut récupérer le test CE6 via l'API

### Frontend ✓
- [ ] npm start fonctionne sans erreur
- [ ] Page CE6MathTestPage accessible
- [ ] Page CE6MathResultsPage accessible
- [ ] Routes configurées dans App.jsx

### Tests fonctionnels ✓
- [ ] Peut se connecter en tant qu'élève
- [ ] Peut accéder au test CE6
- [ ] Peut répondre aux questions
- [ ] Peut soumettre le test
- [ ] Peut voir les résultats
- [ ] Le niveau TARL est correct

---

## ✅ RÉSULTAT ATTENDU

Après avoir suivi ce guide, vous devriez avoir :

✅ Un test CE6 Mathématiques fonctionnel  
✅ 20 questions bilingues (FR/AR)  
✅ 6 axes de compétences évalués  
✅ Calcul automatique du niveau TARL  
✅ Interface moderne et intuitive  
✅ Système de navigation complet  
✅ Affichage des résultats détaillés  
✅ Recommandations personnalisées  

---

## 🎉 SUCCÈS !

Si tous les tests passent, vous avez réussi l'implémentation complète du test CE6 Mathématiques !

**Félicitations ! 🎊**

---

**Créé le 8 octobre 2025 par Salima Bougar**  
**Pour la Plateforme TARL Maroc**

