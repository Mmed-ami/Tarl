# Sommaire - Rapport de Fin d'Études

## Conception d'une Plateforme IA d'Enseignement Adaptatif basée sur l'IA et la Méthode TARL

---

### Pages Préliminaires
- **Dédicace** ............................................................... i
- **Remerciements** ........................................................ ii
- **Résumé** ................................................................. iii
- **Abstract** ............................................................... iv
- **Liste des figures** ...................................................... v
- **Liste des tableaux** ..................................................... vii
- **Liste des acronymes et abréviations** ................................... viii

---

### **Introduction Générale** ................................................ 1

---

## **CHAPITRE 1 : CONTEXTE, PROBLÉMATIQUE ET ÉTAT DE L'ART** ................ 4

### 1.1 Introduction ......................................................... 4

### 1.2 Contexte Éducatif et Problématique ................................... 4
- 1.2.1 Contexte éducatif marocain et défis actuels ......................... 4
- 1.2.2 Hétérogénéité des niveaux et besoins de différenciation ............ 5
- 1.2.3 Plan LEM et nécessité d'outils innovants ............................ 6

### 1.3 La Méthode TARL (Teaching At the Right Level) ........................ 7
- 1.3.1 Origine, principes et efficacité internationale ................... 7
- 1.3.2 Implémentation et adaptation au contexte marocain ................... 8

### 1.4 Objectifs et Enjeux du Projet ........................................ 9
- 1.4.1 Objectifs pédagogiques et techniques ................................ 9
- 1.4.2 Objectifs scientifiques (IA/ML) ..................................... 10

### 1.5 État de l'Art : IA et Enseignement Adaptatif ......................... 11
- 1.5.1 Intelligence artificielle dans l'éducation (EdTech) ................ 11
- 1.5.2 Techniques d'IA utilisées (clustering, recommandation, prédiction) . 12
- 1.5.3 Plateformes existantes et positionnement ........................... 13

### 1.6 Technologies et Architecture Cloud ................................... 14
- 1.6.1 Stack technologique moderne (React, Spring Boot, Python IA) ........ 14
- 1.6.2 Architecture microservices et cloud computing ...................... 15
- 1.6.3 Sécurité et protection des données (RGPD) ........................... 16

### 1.7 Conclusion ........................................................... 17

---

## **CHAPITRE 2 : CONCEPTION ET ARCHITECTURE** ................................ 18

### 2.1 Introduction ......................................................... 18

### 2.2 Analyse des Besoins et Spécifications ................................ 18
- 2.2.1 Identification des acteurs et cas d'usage ........................... 18
- 2.2.2 Besoins fonctionnels et non fonctionnels ........................... 19
- 2.2.3 Spécifications détaillées des modules ............................... 20

### 2.3 Modélisation et Conception ............................................ 22
- 2.3.1 Modélisation UML (cas d'usage, classes, séquences) .................. 22
- 2.3.2 Architecture technique générale ..................................... 24
- 2.3.3 Modèle de données et schéma relationnel ............................ 25

### 2.4 Conception du Module IA ............................................... 26
- 2.4.1 Architecture du système d'intelligence artificielle ................ 26
- 2.4.2 Algorithmes de clustering pour formation de groupes TARL ........... 27
- 2.4.3 Système de recommandation de contenus pédagogiques ................. 29
- 2.4.4 Analyse prédictive et suivi de progression .......................... 30

### 2.5 Conception des Tests de Positionnement TARL .......................... 31
- 2.5.1 Structure et évaluation adaptative des tests ........................ 31
- 2.5.2 Algorithmes de décision et niveaux de compétence ................... 32

### 2.6 Sécurité et Performance ............................................... 33
- 2.6.1 Authentification et autorisation .................................... 33
- 2.6.2 Optimisation et scalabilité ......................................... 34

### 2.7 Conclusion ........................................................... 35

---

## **CHAPITRE 3 : RÉALISATION ET IMPLÉMENTATION** ............................. 36

### 3.1 Introduction ......................................................... 36

### 3.2 Environnement de Développement ....................................... 36
- 3.2.1 Outils et méthodologie de développement ............................. 36
- 3.2.2 Gestion de versions et environnements ............................... 37

### 3.3 Implémentation Backend (Spring Boot) ................................. 38
- 3.3.1 Architecture en couches et services ................................ 38
- 3.3.2 API RESTful et sécurité JWT ......................................... 39
- 3.3.3 Gestion des données et intégration IA ............................... 40

### 3.4 Implémentation Frontend (React) ...................................... 41
- 3.4.1 Structure React et gestion d'état ................................... 41
- 3.4.2 Interface utilisateur et internationalisation ...................... 42

### 3.5 Module Intelligence Artificielle (Python) ............................ 43
- 3.5.1 Implémentation des algorithmes de clustering ........................ 43
- 3.5.2 Système de recommandation et analyse prédictive ..................... 45
- 3.5.3 Intégration API FastAPI .............................................. 46

### 3.6 Fonctionnalités Principales .......................................... 47
- 3.6.1 Tableau de bord enseignant et gestion des groupes .................. 47
- 3.6.2 Interface élève et parcours personnalisé ............................ 48
- 3.6.3 Rapports et analytics ............................................... 49

### 3.7 Tests de Positionnement et Évaluation ................................ 50
- 3.7.1 Structure des tests par niveau (CE1-CE6) ............................ 50
- 3.7.2 Évaluation adaptative et algorithmes de décision .................... 51

### 3.8 Déploiement et Intégration ........................................... 52
- 3.8.1 Conteneurisation et orchestration .................................. 52
- 3.8.2 Configuration cloud et monitoring ................................... 53

### 3.9 Conclusion ........................................................... 54

---

## **CHAPITRE 4 : TESTS, VALIDATION ET BILAN** ................................ 55

### 4.1 Introduction ......................................................... 55

### 4.2 Tests Techniques et Validation ....................................... 55
- 4.2.1 Tests unitaires et d'intégration .................................... 55
- 4.2.2 Validation des algorithmes IA et métriques de performance .......... 56
- 4.2.3 Tests fonctionnels et validation technique .......................... 57

### 4.3 Tests Utilisateurs et Validation Pédagogique ......................... 58
- 4.3.1 Tests avec enseignants et retours utilisateurs ..................... 58
- 4.3.2 Tests avec élèves et validation pédagogique ......................... 59
- 4.3.3 Conformité programme marocain et pertinence groupes TARL ............ 60

### 4.4 Bilan du Projet ....................................................... 61
- 4.4.1 Objectifs atteints et résultats obtenus ............................ 61
- 4.4.2 Difficultés rencontrées et solutions apportées ...................... 62
- 4.4.3 Apports personnels et compétences acquises .......................... 63

### 4.5 Perspectives et Évolutions ........................................... 64
- 4.5.1 Extensions fonctionnelles et améliorations IA ....................... 64
- 4.5.2 Évolutions techniques et scalabilité ................................ 65
- 4.5.3 Impact pédagogique et vision de déploiement ......................... 66

### 4.6 Conclusion ........................................................... 67

---

### **Conclusion Générale** ................................................... 68

---

### **Bibliographie** .......................................................... 70

---

### **Annexes** ................................................................ 72
- **Annexe A** : Guide d'utilisation enseignant ............................... 72
- **Annexe B** : Guide d'utilisation élève .................................... 75
- **Annexe C** : Documentation API (extraits) ................................. 78
- **Annexe D** : Schéma complet de la base de données ......................... 80
- **Annexe E** : Exemples de tests TARL ....................................... 82
- **Annexe F** : Résultats détaillés des tests IA ............................. 85

---

**Total estimé : 75-85 pages** (hors annexes)

---

## **Avantages de cette structure en 4 chapitres :**

✅ **Plus équilibrée** : Chaque chapitre fait environ 15-20 pages  
✅ **Plus lisible** : Structure claire et logique  
✅ **Plus académique** : Respecte les standards des rapports PFE  
✅ **Intégration cohérente** : L'état de l'art est intégré au contexte  
✅ **Focus sur l'implémentation** : Le chapitre 3 est le plus développé  
✅ **Bilan complet** : Tests, validation et perspectives regroupés  

Cette structure permet une meilleure progression logique : **Contexte → Conception → Réalisation → Validation**
