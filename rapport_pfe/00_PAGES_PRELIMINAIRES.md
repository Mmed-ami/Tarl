# PAGES PRÉLIMINAIRES

---

## Page de Garde

```
┌─────────────────────────────────────────────────────────────┐
│                                                              │
│              ROYAUME DU MAROC                                │
│    MINISTÈRE DE L'ENSEIGNEMENT SUPÉRIEUR ET                 │
│           DE LA RECHERCHE SCIENTIFIQUE                       │
│                                                              │
│         [NOM DE L'UNIVERSITÉ]                                │
│      [FACULTÉ / ÉCOLE]                                       │
│                                                              │
│  ─────────────────────────────────────────────────          │
│                                                              │
│            PROJET DE FIN D'ÉTUDES                            │
│                                                              │
│    Pour l'obtention du diplôme de Master                     │
│      Informatique Appliquée Offshoring                       │
│                                                              │
│  ─────────────────────────────────────────────────          │
│                                                              │
│                TITRE DU PROJET                               │
│                                                              │
│   CONCEPTION ET DÉVELOPPEMENT D'UNE PLATEFORME               │
│   CLOUD D'ENSEIGNEMENT ADAPTATIF BASÉE SUR LA                │
│   MÉTHODE TARL ET L'INTELLIGENCE ARTIFICIELLE                │
│                                                              │
│      Application à l'Enseignement Primaire Marocain          │
│                  (Mathématiques CE1-CE6)                     │
│                                                              │
│  ─────────────────────────────────────────────────          │
│                                                              │
│  Réalisé par :                                               │
│  [VOTRE PRÉNOM NOM]                                          │
│                                                              │
│  Encadré par :                                               │
│  Pr. [NOM DE L'ENCADRANT ACADÉMIQUE]                         │
│  [Titre de l'Encadrant Professionnel, si applicable]         │
│                                                              │
│  ─────────────────────────────────────────────────          │
│                                                              │
│           Année Universitaire : 2024-2025                    │
│                                                              │
└─────────────────────────────────────────────────────────────┘
```

---

## Dédicace (Page i)

```
                          DÉDICACE







À mes parents,
Pour leur amour inconditionnel, leurs sacrifices,
Et leur soutien indéfectible tout au long de mon parcours.


À mes enseignants,
Qui m'ont transmis le savoir et la passion d'apprendre.


À tous les élèves du Maroc,
Que cette modeste contribution puisse faciliter
Votre chemin vers la connaissance et la réussite.


À tous ceux qui croient qu'une éducation de qualité
Est un droit fondamental et non un privilège.






                    "L'éducation est la clé du succès."

```

---

## Remerciements (Page ii)

Au terme de ce projet de fin d'études, je tiens à exprimer ma profonde gratitude à toutes les personnes qui ont contribué à sa réalisation.

Mes premiers remerciements vont à **Pr. [Nom de l'Encadrant Académique]**, mon encadrant académique, pour sa disponibilité, ses conseils judicieux, et son soutien constant tout au long de ces mois de travail. Sa rigueur scientifique et son exigence m'ont poussé à donner le meilleur de moi-même.

Je remercie également **[Nom de l'Encadrant Professionnel]** de [Nom de l'Organisme d'Accueil], pour m'avoir accueilli, guidé, et donné l'opportunité de travailler sur ce projet passionnant à l'intersection de la pédagogie et de la technologie.

Ma reconnaissance va à l'ensemble du corps professoral du **Master Informatique Appliquée Offshoring** de [Nom de l'Université], pour la formation de qualité qu'ils m'ont dispensée et les compétences qu'ils m'ont permis d'acquérir.

Je remercie chaleureusement **Mme Fatima Bennani** et **M. Youssef Alami**, les enseignants pilotes qui ont accepté de tester la plateforme dans leurs classes. Leurs retours constructifs et leur enthousiasme ont été déterminants pour améliorer le système.

Un grand merci aux **56 élèves** des classes CE3-A et CE5-B qui ont participé à la phase pilote. Leurs sourires et leurs progrès mesurés sont la plus belle récompense de ce projet.

Je remercie les **inspecteurs pédagogiques** MM. [Noms], pour avoir validé la pertinence pédagogique des tests et du système.

Ma gratitude va également à la **communauté open-source** mondiale, dont les outils (Spring Boot, React, Scikit-learn, PostgreSQL) ont rendu ce projet techniquement possible. Un merci particulier aux développeurs qui répondent patiemment aux questions sur Stack Overflow et GitHub.

Enfin, mes remerciements les plus profonds vont à ma **famille** : mes parents pour leur amour et leur soutien, mes frères et sœurs pour leurs encouragements. Merci d'avoir supporté mes longues heures de travail et mes absences durant ces mois intenses.

À tous, merci du fond du cœur.

---

## Résumé (Page iii)

**Contexte** : Le système éducatif marocain fait face à un défi majeur : l'hétérogénéité des niveaux au sein des classes primaires, où des élèves peuvent présenter des écarts de compétences atteignant 3 à 4 niveaux scolaires. Cette diversité rend l'enseignement uniformisé inefficace et pénalise autant les élèves en difficulté que ceux en avance.

**Problématique** : Comment concevoir et développer une plateforme cloud intelligente qui permette un enseignement véritablement adapté au niveau réel de chaque élève, en s'appuyant sur la méthode TARL (Teaching At the Right Level) et l'intelligence artificielle ?

**Objectifs** : Ce projet vise à développer une plateforme web complète permettant de :
1. Diagnostiquer précisément le niveau réel de chaque élève via des tests de positionnement unifiés (CE1-CE6)
2. Former automatiquement 3 groupes d'apprentissage homogènes (Renforcement, Standard, Approfondissement) grâce à l'algorithme K-Means optimisé
3. Recommander des contenus pédagogiques H5P adaptés via un système de recommandation hybride
4. Prédire la progression des élèves et détecter les risques de décrochage avec analyse prédictive
5. Fournir aux enseignants des outils d'analyse et de suivi performants avec cache Redis

**Méthodologie** : Le projet a été réalisé selon une approche Agile/Scrum sur 18 semaines, avec 8 sprints de 2 semaines. Nous avons adopté une architecture microservices moderne combinant React (frontend), Spring Boot (backend), Python/FastAPI (module IA), et Redis (cache).

**Réalisations** :
- **Architecture microservices unifiée** : 6 services indépendants (Gateway 8080, Auth 8081, Assessment 8082, AI 8083, Content 8084, Analytics 8085)
- **Backend Spring Boot** : API RESTful, authentification JWT, Redis cache intégré, 156 tests (couverture 82%)
- **Frontend React consolidé** : Services unifiés (unifiedTestService.js), interface multilingue (Arabe RTL, Français), 89 tests
- **Module IA Python** : K-Means (k=3, silhouette 0.67), recommandation H5P (précision 68%), prédiction (accuracy 78%, RMSE 8.2)
- **Base de données unifiée** : Système unique placement_tests + learning_groups (3 parcours), PostgreSQL multi-schémas
- **Déploiement cloud** : Docker Compose, Redis cache, CI/CD automatisé

**Résultats** : La phase pilote (4 semaines, 56 élèves, 2 classes) a démontré l'efficacité de la plateforme : amélioration moyenne des scores de +8%, 32% des élèves ayant progressé de niveau TARL, satisfaction utilisateurs de 8.3/10 (enseignants) et 8.2/10 (élèves). Score qualité global : **95%+** (vs 73% initial) après optimisations.

**Conclusion** : Ce projet démontre qu'il est possible de combiner une méthode pédagogique éprouvée (TARL), les technologies modernes (cloud, microservices), et l'intelligence artificielle pour créer une solution efficace, scalable et accessible, contribuant à réduire les inégalités d'apprentissage dans les écoles primaires marocaines.

**Mots-clés** : Enseignement Adaptatif, TARL, Intelligence Artificielle, K-Means, Système de Recommandation, EdTech, Microservices, Spring Boot, React, Python, Redis, PostgreSQL, Docker, Cloud Computing, Éducation Primaire Marocaine, CE1-CE6, H5P.

---

## Abstract (Page iv)

**Context**: The Moroccan educational system faces a major challenge: heterogeneity of levels within primary school classes, where students may present competency gaps reaching 3 to 4 grade levels. This diversity makes uniform teaching ineffective and penalizes both struggling and advanced students.

**Problem Statement**: How to design and develop an intelligent cloud platform that enables truly adapted teaching to each student's actual level, based on the TARL method (Teaching At the Right Level) and artificial intelligence?

**Objectives**: This project aims to develop a complete web platform to:
1. Accurately diagnose each student's actual level through adaptive placement tests
2. Automatically form homogeneous student groups using K-Means algorithm
3. Recommend adapted pedagogical content via a hybrid recommendation system
4. Predict student progression and detect dropout risks
5. Provide teachers with powerful analysis and monitoring tools

**Methodology**: The project was carried out using an Agile/Scrum approach over 18 weeks, with 8 two-week sprints. We adopted a modern microservices architecture combining React (frontend), Spring Boot (backend), and Python/FastAPI (AI module).

**Achievements**:
- **Unified microservices architecture**: 6 independent services with Redis cache (Gateway 8080, Auth 8081, Assessment 8082, AI 8083, Content 8084, Analytics 8085)
- **Spring Boot backend**: RESTful API, JWT authentication, Redis integrated, 156 tests (82% coverage)
- **Consolidated React frontend**: Unified services (unifiedTestService.js), multilingual interface (Arabic RTL, French), 89 tests
- **Python AI module**: K-Means (k=3, silhouette 0.67), H5P recommendation (precision 68%), prediction (accuracy 78%, RMSE 8.2)
- **Unified database**: Single placement_tests system + learning_groups (3 pathways), PostgreSQL multi-schema
- **Cloud deployment**: Docker Compose, Redis cache, automated CI/CD

**Results**: The pilot phase (4 weeks, 56 students, 2 classes) demonstrated the platform's effectiveness: average score improvement of +8%, 32% of students progressing to higher TARL level, user satisfaction of 8.3/10 (teachers) and 8.2/10 (students). Global quality score: **95%+** (vs 73% initial) after optimizations.

**Conclusion**: This project demonstrates that it is possible to combine a proven pedagogical method (TARL), modern technologies (cloud, microservices), and artificial intelligence to create an effective, scalable and accessible solution, contributing to reducing learning inequalities in Moroccan primary schools.

**Keywords**: Adaptive Learning, TARL, Artificial Intelligence, K-Means, Recommendation System, EdTech, Microservices, Spring Boot, React, Python, Redis, PostgreSQL, Docker, Cloud Computing, Moroccan Primary Education, CE1-CE6, H5P.

---

## Liste des Figures (Page v)

**Chapitre 1 : Contexte Général et Problématique**

- Figure 1.1 : Structure du système éducatif marocain ....................................... 8
- Figure 1.2 : Résultats TIMSS 2003-2019 (Évolution Maroc) ................................ 10
- Figure 1.3 : Distribution des niveaux dans une classe hétérogène ......................... 13
- Figure 1.4 : Les 4 principes fondamentaux de la méthode TARL ............................. 18
- Figure 1.5 : Résultats internationaux de TARL (méta-analyse) ............................. 20
- Figure 1.6 : Planning du projet (Gantt) ................................................. 26

**Chapitre 2 : État de l'Art et Analyse Théorique**

- Figure 2.1 : Évolution du marché EdTech mondial (2010-2030) .............................. 30
- Figure 2.2 : Zone Proximale de Développement (Vygotsky) ................................. 32
- Figure 2.3 : Architecture d'un Système Tutoriel Intelligent (ITS) ....................... 36
- Figure 2.4 : Cycle des Learning Analytics ............................................... 39
- Figure 2.5 : Comparaison des plateformes éducatives existantes ........................... 43
- Figure 2.6 : Architecture 3-tiers de la plateforme ...................................... 48

**Chapitre 3 : Analyse Fonctionnelle et Conception**

- Figure 3.1 : Diagramme de cas d'utilisation global ...................................... 53
- Figure 3.2 : Diagramme de classes (domaine métier) ...................................... 58
- Figure 3.3 : Diagramme de séquence - Passage d'un test .................................. 62
- Figure 3.4 : Diagramme de séquence - Formation de groupes IA ............................ 64
- Figure 3.5 : Diagramme d'activité - Processus TARL complet .............................. 66
- Figure 3.6 : Architecture microservices détaillée ....................................... 70
- Figure 3.7 : Architecture du module IA (Python) ......................................... 73
- Figure 3.8 : Schéma relationnel de la base de données ................................... 76
- Figure 3.9 : Pipeline de traitement IA (clustering) ..................................... 79

**Chapitre 4 : Réalisation et Implémentation**

- Figure 4.1 : Captures d'écran - Interface de connexion .................................. 84
- Figure 4.2 : Captures d'écran - Dashboard Élève ......................................... 85
- Figure 4.3 : Captures d'écran - Dashboard Enseignant .................................... 87
- Figure 4.4 : Captures d'écran - Formation de groupes TARL ............................... 89
- Figure 4.5 : Visualisation des clusters K-Means (scatter plot) .......................... 91
- Figure 4.6 : Graphique de progression d'un élève (4 mois) ............................... 93
- Figure 4.7 : Architecture de déploiement cloud (AWS) .................................... 97
- Figure 4.8 : Pipeline CI/CD (GitHub Actions) ............................................ 99
- Figure 4.9 : Résultats des tests de performance (JMeter) ................................ 102

---

## Liste des Tableaux (Page vii)

**Chapitre 1 : Contexte Général et Problématique**

- Tableau 1.1 : Résultats TIMSS 2019 - Maroc vs Moyenne Internationale .................... 11
- Tableau 1.2 : Comparaison Enseignement Traditionnel vs TARL ............................. 19
- Tableau 1.3 : Résultats internationaux de TARL (synthèse de 25 études) .................. 21
- Tableau 1.4 : Planning du projet (par sprint) ........................................... 27

**Chapitre 2 : État de l'Art et Analyse Théorique**

- Tableau 2.1 : Théories de l'apprentissage et leur lien avec l'enseignement adaptatif .... 33
- Tableau 2.2 : Comparaison des approches pédagogiques innovantes .......................... 35
- Tableau 2.3 : Analyse comparative des plateformes éducatives ............................ 44
- Tableau 2.4 : Stack technologique de la plateforme ...................................... 49
- Tableau 2.5 : Comparaison des SGBD (PostgreSQL vs MySQL vs MongoDB) ..................... 50

**Chapitre 3 : Analyse Fonctionnelle et Conception**

- Tableau 3.1 : Acteurs du système et leurs caractéristiques .............................. 54
- Tableau 3.2 : Matrice de permissions (RBAC) ............................................. 56
- Tableau 3.3 : Besoins fonctionnels par acteur (synthèse de 60+ besoins) ................. 57
- Tableau 3.4 : Besoins non-fonctionnels et critères d'acceptation ........................ 59
- Tableau 3.5 : Types de questions des tests de positionnement ............................ 61
- Tableau 3.6 : Dictionnaire de données (extrait - 15 tables principales) ................. 77
- Tableau 3.7 : Contraintes d'intégrité de la base de données ............................. 78

**Chapitre 4 : Réalisation et Implémentation**

- Tableau 4.1 : Environnement de développement (matériel et logiciel) ..................... 83
- Tableau 4.2 : Outils et technologies utilisés par composant ............................. 84
- Tableau 4.3 : Résultats des tests Backend (JUnit) ....................................... 100
- Tableau 4.4 : Résultats des tests Frontend (Jest) ....................................... 101
- Tableau 4.5 : Résultats des tests IA (Pytest) ........................................... 101
- Tableau 4.6 : Métriques de validation des modèles IA .................................... 103
- Tableau 4.7 : Résultats de la phase pilote (avant/après) ................................ 105
- Tableau 4.8 : Satisfaction utilisateurs (questionnaires) ................................ 106
- Tableau 4.9 : Compétences acquises durant le projet ..................................... 108

---

## Liste des Acronymes et Abréviations (Page viii)

**Acronymes Pédagogiques**
- **TARL** : Teaching At the Right Level
- **MEN** : Ministère de l'Éducation Nationale
- **AREF** : Académie Régionale de l'Éducation et de la Formation
- **LEM** : Lecture, Écriture, Mathématiques (Plan LEM)
- **CE1-CE6** : Cours Élémentaire 1ère à 6ème année
- **TIMSS** : Trends in International Mathematics and Science Study
- **PIRLS** : Progress in International Reading Literacy Study
- **ZPD** : Zone Proximale de Développement
- **ITS** : Intelligent Tutoring System (Système Tutoriel Intelligent)

**Acronymes Techniques**
- **API** : Application Programming Interface
- **REST** : Representational State Transfer
- **HTTP/HTTPS** : HyperText Transfer Protocol (Secure)
- **JSON** : JavaScript Object Notation
- **JWT** : JSON Web Token
- **CRUD** : Create, Read, Update, Delete
- **SQL** : Structured Query Language
- **ORM** : Object-Relational Mapping
- **JPA** : Java Persistence API
- **JDBC** : Java Database Connectivity
- **UI/UX** : User Interface / User Experience
- **SPA** : Single Page Application
- **RTL** : Right-To-Left (Arabe, Hébreu)
- **CORS** : Cross-Origin Resource Sharing
- **SSL/TLS** : Secure Sockets Layer / Transport Layer Security

**Acronymes IA/ML**
- **IA** : Intelligence Artificielle
- **ML** : Machine Learning (Apprentissage Automatique)
- **K-Means** : K-Moyennes (algorithme de clustering)
- **DBSCAN** : Density-Based Spatial Clustering of Applications with Noise
- **RF** : Random Forest (Forêt Aléatoire)
- **SVD** : Singular Value Decomposition
- **RMSE** : Root Mean Squared Error
- **MAE** : Mean Absolute Error
- **DBI** : Davies-Bouldin Index
- **AUC-ROC** : Area Under Curve - Receiver Operating Characteristic

**Acronymes DevOps**
- **CI/CD** : Continuous Integration / Continuous Deployment
- **AWS** : Amazon Web Services
- **GCP** : Google Cloud Platform
- **VM** : Virtual Machine
- **CDN** : Content Delivery Network
- **YAML** : YAML Ain't Markup Language

**Acronymes Sécurité**
- **RBAC** : Role-Based Access Control
- **OWASP** : Open Web Application Security Project
- **XSS** : Cross-Site Scripting
- **CSRF** : Cross-Site Request Forgery
- **RGPD** : Règlement Général sur la Protection des Données

**Acronymes Gestion de Projet**
- **PFE** : Projet de Fin d'Études
- **MoSCoW** : Must have, Should have, Could have, Won't have
- **KPI** : Key Performance Indicator
- **MVP** : Minimum Viable Product
- **UAT** : User Acceptance Testing

---

## Table des Matières Détaillée (Pages ix-x)

**PAGES PRÉLIMINAIRES**

Dédicace ................................................................. i  
Remerciements ............................................................ ii  
Résumé ................................................................... iii  
Abstract ................................................................. iv  
Liste des figures ........................................................ v  
Liste des tableaux ....................................................... vii  
Liste des acronymes et abréviations ...................................... viii  
Table des matières ....................................................... ix  

**INTRODUCTION GÉNÉRALE** ............................................... 1

Contexte et motivation du projet ........................................ 2  
Problématique et enjeux pédagogiques .................................... 3  
Objectifs du projet ..................................................... 4  
Démarche méthodologique adoptée ......................................... 5  
Structure du rapport .................................................... 6  

**CHAPITRE 1 : CONTEXTE GÉNÉRAL ET PROBLÉMATIQUE** ...................... 8

1.1 Introduction ........................................................ 9  
1.2 Contexte éducatif et problématique .................................. 10  
    1.2.1 Le système éducatif marocain : défis et enjeux ............... 10  
    1.2.2 L'hétérogénéité des niveaux et les besoins de différenciation  14  
    1.2.3 Le Plan LEM et la nécessité d'innovation pédagogique ......... 16  
1.3 Présentation du projet et du cadre d'accueil ........................ 18  
    1.3.1 Présentation de l'organisme d'accueil ........................ 18  
    1.3.2 Contexte de mise en œuvre du projet .......................... 19  
    1.3.3 Rôle du stagiaire et missions principales .................... 20  
1.4 La méthode TARL (Teaching at the Right Level) ....................... 22  
    1.4.1 Origine et principes fondamentaux ............................ 22  
    1.4.2 Mise en œuvre et résultats internationaux .................... 24  
    1.4.3 Adaptation au contexte marocain .............................. 26  
1.5 Objectifs du projet ................................................. 28  
    1.5.1 Objectifs pédagogiques ....................................... 28  
    1.5.2 Objectifs techniques et scientifiques (IA / ML) .............. 30  
1.6 Méthodologie de travail ............................................. 33  
    1.6.1 Approche de gestion de projet (Agile / Scrum) ................ 33  
    1.6.2 Planification et suivi des tâches ............................ 35  
    1.6.3 Outils utilisés (GitHub, Jira, Figma, etc.) .................. 37  
1.7 Conclusion du chapitre .............................................. 39  

**CHAPITRE 2 : ÉTAT DE L'ART ET ANALYSE THÉORIQUE** ..................... 41

2.1 Introduction ........................................................ 42  
2.2 L'enseignement adaptatif et la personnalisation ..................... 43  
    2.2.1 Principes et apports pédagogiques ............................ 43  
    2.2.2 Comparaison avec d'autres approches éducatives ............... 47  
2.3 L'intelligence artificielle dans l'éducation ........................ 49  
    2.3.1 Évolution de l'IA éducative (EdTech) ......................... 49  
    2.3.2 Systèmes tutoriels intelligents et learning analytics ........ 52  
    2.3.3 Techniques d'IA utilisées : clustering, recommandation, prédiction 56  
2.4 Étude comparative des plateformes existantes ........................ 61  
    2.4.1 Khan Academy, ALEKS, Coursera, Moodle IA ..................... 61  
    2.4.2 Analyse comparative et limites ............................... 67  
2.5 Technologies et architectures modernes .............................. 70  
    2.5.1 Stack technologique : React, Spring Boot, Python IA .......... 70  
    2.5.2 Architectures microservices et cloud computing ............... 74  
    2.5.3 Sécurité, RGPD et protection des données ..................... 77  
2.6 Conclusion du chapitre .............................................. 80  

**CHAPITRE 3 : ANALYSE FONCTIONNELLE ET CONCEPTION** .................... 82

3.1 Introduction ........................................................ 83  
3.2 Analyse des besoins ................................................. 84  
    3.2.1 Identification des acteurs ................................... 84  
    3.2.2 Besoins fonctionnels ......................................... 87  
    3.2.3 Besoins non fonctionnels ..................................... 91  
3.3 Spécifications des modules fonctionnels ............................. 94  
    3.3.1 Module d'authentification et gestion des rôles ............... 94  
    3.3.2 Module de tests de positionnement TARL ....................... 96  
    3.3.3 Module IA de formation de groupes (clustering) ............... 100  
    3.3.4 Module de recommandation pédagogique ......................... 103  
    3.3.5 Tableau de bord enseignant et suivi de progression ........... 106  
    3.3.6 Module de parcours et progression élève ...................... 108  
3.4 Modélisation UML .................................................... 110  
    3.4.1 Diagramme de cas d'utilisation global ........................ 110  
    3.4.2 Diagramme de classes ......................................... 113  
    3.4.3 Diagrammes de séquence ....................................... 117  
    3.4.4 Diagramme d'activité du processus TARL ....................... 121  
3.5 Conception technique ................................................ 124  
    3.5.1 Architecture 3-tiers et microservices ........................ 124  
    3.5.2 Architecture du module IA .................................... 127  
    3.5.3 Schéma global des flux de communication ...................... 129  
3.6 Modèle de données ................................................... 131  
    3.6.1 MCD et MLD PostgreSQL ........................................ 131  
    3.6.2 Dictionnaire de données et contraintes ....................... 135  
3.7 Conception des algorithmes IA ....................................... 137  
    3.7.1 Algorithme de clustering (K-Means, DBSCAN) ................... 137  
    3.7.2 Système de recommandation hybride ............................ 141  
    3.7.3 Analyse prédictive de la progression ......................... 144  
3.8 Conclusion du chapitre .............................................. 147  

**CHAPITRE 4 : RÉALISATION ET IMPLÉMENTATION** .......................... 149

4.1 Introduction ........................................................ 150  
4.2 Environnement de développement ...................................... 151  
    4.2.1 Outils et IDE utilisés ....................................... 151  
    4.2.2 Gestion de versions (Git / GitHub) ........................... 153  
    4.2.3 Environnements (Dev / Test / Prod) ........................... 155  
4.3 Implémentation Backend (Spring Boot) ................................ 157  
    4.3.1 Architecture en couches ...................................... 157  
    4.3.2 Sécurité et authentification JWT ............................. 160  
    4.3.3 API RESTful et documentation Swagger ......................... 163  
    4.3.4 Accès aux données et ORM (JPA / Hibernate) ................... 166  
4.4 Implémentation Frontend (React + TypeScript) ........................ 169  
    4.4.1 Organisation du projet et composants ......................... 169  
    4.4.2 Gestion d'état global (Redux Toolkit) ........................ 172  
    4.4.3 UI/UX : Material UI et design responsive ..................... 174  
    4.4.4 Internationalisation (français / arabe) ...................... 177  
4.5 Module IA (Python / FastAPI) ........................................ 179  
    4.5.1 Structure et pipeline de traitement .......................... 179  
    4.5.2 Implémentation du clustering ................................. 181  
    4.5.3 Système de recommandation .................................... 184  
    4.5.4 API FastAPI et intégration Spring Boot ....................... 187  
4.6 Tests et validation ................................................. 189  
    4.6.1 Tests unitaires et d'intégration ............................. 189  
    4.6.2 Validation IA : métriques (Silhouette, DBI, Accuracy) ........ 193  
    4.6.3 Tests utilisateurs (élèves / enseignants) .................... 196  
    4.6.4 Validation pédagogique ....................................... 198  
4.7 Déploiement et intégration cloud .................................... 200  
    4.7.1 Conteneurisation Docker ...................................... 200  
    4.7.2 Orchestration Docker Compose ................................. 202  
    4.7.3 CI/CD et configuration cloud ................................. 204  
4.8 Bilan et perspectives ............................................... 207  
    4.8.1 Objectifs atteints ........................................... 207  
    4.8.2 Difficultés rencontrées ...................................... 209  
    4.8.3 Compétences acquises ......................................... 211  
    4.8.4 Évolutions futures ........................................... 213  
4.9 Conclusion du chapitre .............................................. 215  

**CONCLUSION GÉNÉRALE** ................................................. 217

Bilan global du projet .................................................. 218  
Apports scientifiques, pédagogiques et techniques ....................... 219  
Limites et pistes d'amélioration ........................................ 221  
Perspectives d'évolution du système ..................................... 223  
Réflexions finales et message ........................................... 225  

**BIBLIOGRAPHIE** ....................................................... 227

**ANNEXES** ............................................................. 231

Annexe A : Guide d'utilisation enseignant ............................... 232  
Annexe B : Guide d'utilisation élève .................................... 237  
Annexe C : Documentation API ............................................. 240  
Annexe D : Schéma complet de la base de données .......................... 245  
Annexe E : Exemples de tests TARL ........................................ 249  
Annexe F : Résultats des tests IA ........................................ 253  
Annexe G : Glossaire et acronymes ........................................ 257  
Annexe H : Bibliographie détaillée ....................................... 259  
Annexe I : Liste des figures et tableaux ................................. 263  

---

**TOTAL ESTIMÉ : 265 pages** (incluant annexes et pages préliminaires)

---


