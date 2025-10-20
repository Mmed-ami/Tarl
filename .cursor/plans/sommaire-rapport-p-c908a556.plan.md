<!-- c908a556-48f8-4906-b99f-94bdce2b4225 d327b807-7059-4dca-a2a1-0fc24c891441 -->
# Plan : Créer un document Word du sommaire

## Objectif

Créer un document Word professionnel (.docx) du sommaire restructuré en 4 chapitres pour le rapport de fin d'études.

## Actions à réaliser

1. Installer le package `python-docx` pour générer des fichiers Word
2. Créer un script Python qui génère le document Word avec mise en forme professionnelle
3. Générer le fichier SOMMAIRE_RAPPORT_PFE.docx

---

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

### 1.2 Contexte Éducatif et Problématique ................................... 5

- 1.2.1 Système éducatif marocain : défis et enjeux ......................... 5
- 1.2.2 Hétérogénéité des niveaux et besoins de différenciation ............ 6
- 1.2.3 Plan LEM et nécessité d'innovation pédagogique ...................... 7

### 1.3 La Méthode TARL (Teaching At the Right Level) ........................ 8

- 1.3.1 Origine et principes fondamentaux ................................... 8
- 1.3.2 Mise en œuvre et résultats internationaux ........................... 9
- 1.3.3 Adaptation au contexte marocain ..................................... 10

### 1.4 Objectifs du Projet .................................................. 11

- 1.4.1 Objectifs pédagogiques .............................................. 11
- 1.4.2 Objectifs techniques et scientifiques (IA/ML) ....................... 12

### 1.5 État de l'Art : IA et Enseignement Adaptatif ......................... 13

- 1.5.1 Intelligence artificielle dans l'éducation (EdTech) ................ 13
- 1.5.2 Systèmes tutoriels intelligents et pédagogie différenciée .......... 14
- 1.5.3 Techniques d'IA : clustering, recommandation, analyse prédictive ... 15
- 1.5.4 Plateformes existantes et analyse comparative ....................... 17

### 1.6 Technologies et Architecture Cloud ................................... 18

- 1.6.1 Stack technologique (React, Spring Boot, Python IA) ................. 18
- 1.6.2 Architectures microservices et cloud computing ...................... 19
- 1.6.3 Sécurité, RGPD et protection des données ............................ 20

### 1.7 Méthodologie de Travail .............................................. 21

- 1.7.1 Approche et planification du projet ................................. 21
- 1.7.2 Outils de développement et gestion de versions ...................... 22

### 1.8 Conclusion ........................................................... 23

---

## **CHAPITRE 2 : CONCEPTION ET MODÉLISATION** ................................ 24

### 2.1 Introduction ......................................................... 24

### 2.2 Analyse des Besoins et Spécifications ................................ 25

- 2.2.1 Identification des acteurs et cas d'usage ........................... 25
- 2.2.2 Besoins fonctionnels ................................................ 26
- 2.2.3 Besoins non fonctionnels (performance, sécurité, scalabilité) ...... 28

### 2.3 Spécifications des Modules Fonctionnels .............................. 29

- 2.3.1 Module d'authentification et gestion des rôles ...................... 29
- 2.3.2 Module de tests de positionnement TARL .............................. 30
- 2.3.3 Module de formation de groupes (clustering IA) ...................... 31
- 2.3.4 Module de recommandation de contenus pédagogiques ................... 32
- 2.3.5 Module de suivi et tableau de bord enseignant ....................... 33
- 2.3.6 Module de progression et parcours élève ............................. 34

### 2.4 Modélisation UML ..................................................... 35

- 2.4.1 Diagramme de cas d'utilisation global ............................... 35
- 2.4.2 Diagramme de classes ................................................ 37
- 2.4.3 Diagrammes de séquence (tests TARL, recommandation IA) .............. 39
- 2.4.4 Diagramme d'activité : processus TARL complet ....................... 41

### 2.5 Architecture Technique ............................................... 42

- 2.5.1 Architecture globale 3-tiers + microservices ........................ 42
- 2.5.2 Architecture du module IA (Python) .................................. 43
- 2.5.3 Choix technologiques justifiés ...................................... 44
- 2.5.4 Schémas d'architecture et flux de communication ..................... 45

### 2.6 Modèle de Données .................................................... 46

- 2.6.1 Modèle conceptuel de données (MCD) .................................. 46
- 2.6.2 Schéma relationnel PostgreSQL ....................................... 47
- 2.6.3 Dictionnaire de données et contraintes d'intégrité .................. 48

### 2.7 Conception des Algorithmes IA ........................................ 49

- 2.7.1 Algorithme de clustering (K-Means + DBSCAN) ......................... 49
- 2.7.2 Système de recommandation hybride ................................... 51
- 2.7.3 Analyse prédictive de progression ................................... 52

### 2.8 Conclusion ........................................................... 53

---

## **CHAPITRE 3 : RÉALISATION ET IMPLÉMENTATION** ............................. 54

### 3.1 Introduction ......................................................... 54

### 3.2 Environnement de Développement ....................................... 55

- 3.2.1 Outils et IDE de développement ...................................... 55
- 3.2.2 Gestion de versions (Git/GitHub) et workflow ........................ 56
- 3.2.3 Environnements de déploiement (Dev, Test, Prod) ..................... 57

### 3.3 Implémentation Backend (Spring Boot) ................................. 58

- 3.3.1 Architecture en couches (Controller, Service, Repository, DTO) ...... 58
- 3.3.2 Sécurité et authentification JWT .................................... 59
- 3.3.3 API RESTful et documentation Swagger/OpenAPI ........................ 60
- 3.3.4 Gestion des bases de données et JPA/Hibernate ....................... 61

### 3.4 Implémentation Frontend (React + TypeScript) ......................... 62

- 3.4.1 Structure du projet React et organisation des composants ............ 62
- 3.4.2 Gestion d'état global avec Redux Toolkit ............................ 63
- 3.4.3 Interface utilisateur (Material-UI) et design responsive ............ 64
- 3.4.4 Internationalisation (i18next) : Arabe, Français .................... 65

### 3.5 Module Intelligence Artificielle (Python/FastAPI) .................... 66

- 3.5.1 Structure du module IA et pipeline de traitement ................... 66
- 3.5.2 Implémentation du clustering pour groupes TARL ...................... 67
- 3.5.3 Implémentation du système de recommandation ......................... 69
- 3.5.4 Analyse prédictive et modèles ML .................................... 70
- 3.5.5 API FastAPI et intégration avec Spring Boot ......................... 71

### 3.6 Tests de Positionnement TARL ......................................... 72

- 3.6.1 Structure et contenu des tests par niveau (CE1-CE6) ................. 72
- 3.6.2 Algorithme d'évaluation adaptative .................................. 73
- 3.6.3 Système de scoring et détermination du niveau TARL .................. 74

### 3.7 Fonctionnalités Principales Implémentées ............................. 75

- 3.7.1 Tableau de bord enseignant et analytics ............................. 75
- 3.7.2 Interface élève : tests, parcours personnalisés, progression ........ 76
- 3.7.3 Gestion des groupes TARL et affectations ............................ 77
- 3.7.4 Rapports, statistiques et visualisations ............................ 78

### 3.8 Déploiement et Intégration ........................................... 79

- 3.8.1 Conteneurisation Docker (Backend, Frontend, IA, DB) ................. 79
- 3.8.2 Orchestration avec Docker Compose ................................... 80
- 3.8.3 Configuration cloud et CI/CD ........................................ 81

### 3.9 Conclusion ........................................................... 82

---

## **CHAPITRE 4 : TESTS, VALIDATION ET BILAN** ................................ 83

### 4.1 Introduction ......................................................... 83

### 4.2 Stratégie et Plan de Tests ........................................... 84

- 4.2.1 Approche de test et méthodologie .................................... 84
- 4.2.2 Tests unitaires (JUnit, Pytest, Jest) ............................... 85
- 4.2.3 Tests d'intégration et tests end-to-end ............................. 86

### 4.3 Tests du Module IA ................................................... 87

- 4.3.1 Validation de l'algorithme de clustering ............................ 87
- 4.3.2 Métriques de performance (Silhouette, Davies-Bouldin, Accuracy) ..... 88
- 4.3.3 Tests du système de recommandation et analyse prédictive ............ 89

### 4.4 Tests Fonctionnels et d'Acceptation .................................. 90

- 4.4.1 Tests des modules fonctionnels ...................................... 90
- 4.4.2 Tests de sécurité et de performance ................................. 91
- 4.4.3 Tests de compatibilité et responsive design ......................... 92

### 4.5 Tests Utilisateurs et Validation Pédagogique ......................... 93

- 4.5.1 Tests avec les enseignants : retours et ajustements ................. 93
- 4.5.2 Tests avec les élèves : ergonomie et engagement ..................... 94
- 4.5.3 Validation pédagogique et conformité au programme marocain .......... 95
- 4.5.4 Évaluation de la pertinence des groupes TARL formés ................. 96

### 4.6 Bilan du Projet ....................................................... 97

- 4.6.1 Objectifs atteints et fonctionnalités livrées ....................... 97
- 4.6.2 Difficultés rencontrées et solutions apportées ....................... 98
- 4.6.3 Apports personnels et compétences acquises .......................... 99
- 4.6.4 Gestion de projet et organisation du travail ........................ 100

### 4.7 Perspectives et Évolutions Future .................................... 101

- 4.7.1 Extensions fonctionnelles court terme ............................... 101
- 4.7.2 Améliorations de l'IA et nouveaux algorithmes ....................... 102
- 4.7.3 Évolutions techniques et scalabilité ................................ 103
- 4.7.4 Impact pédagogique et vision de déploiement national ................ 104

### 4.8 Conclusion ........................................................... 105

---

### **Conclusion Générale** ................................................... 114

---

### **Bibliographie** .......................................................... 116

---

### **Annexes** ................................................................ 120

- **Annexe A** : Guide d'utilisation enseignant ............................... 120
- **Annexe B** : Guide d'utilisation élève .................................... 125
- **Annexe C** : Documentation API (extraits) ................................. 128
- **Annexe D** : Schéma complet de la base de données ......................... 132
- **Annexe E** : Exemples de tests TARL ....................................... 135
- **Annexe F** : Résultats détaillés des tests IA ............................. 140

---

**Total estimé : 75-85 pages** (hors annexes)

### To-dos

- [ ] 