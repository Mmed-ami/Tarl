# RAPPORT DE PROJET DE FIN D'ÉTUDES

---

## POUR L'OBTENTION DU DIPLÔME DE MASTER

**Informatique Appliquée Offshoring**

---

# CONCEPTION ET DÉVELOPPEMENT D'UNE PLATEFORME CLOUD D'ENSEIGNEMENT ADAPTATIF BASÉE SUR LA MÉTHODE TARL ET L'INTELLIGENCE ARTIFICIELLE

**Application à l'Enseignement Primaire Marocain (Mathématiques CE1-CE6)**

---

**Réalisé par** : [VOTRE PRÉNOM NOM]

**Encadré par** :
- Pr. [NOM DE L'ENCADRANT ACADÉMIQUE]
- [Encadrant Professionnel, si applicable]

**Année Universitaire** : 2024-2025

---

\newpage

# DÉDICACE

---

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

> *"L'éducation est la clé du succès."*

---

\newpage

# REMERCIEMENTS

---

Au terme de ce projet de fin d'études, je tiens à exprimer ma profonde gratitude à toutes les personnes qui ont contribué à sa réalisation.

Mes premiers remerciements vont à **Pr. [Nom de l'Encadrant Académique]**, mon encadrant académique, pour sa disponibilité, ses conseils judicieux, et son soutien constant tout au long de ces mois de travail. Sa rigueur scientifique et son exigence m'ont poussé à donner le meilleur de moi-même.

Je remercie également **[Nom de l'Encadrant Professionnel]** de [Nom de l'Organisme d'Accueil], pour m'avoir accueilli, guidé, et donné l'opportunité de travailler sur ce projet passionnant à l'intersection de la pédagogie et de la technologie.

Ma reconnaissance va à l'ensemble du corps professoral du **Master Informatique Appliquée Offshoring** de [Nom de l'Université], pour la formation de qualité qu'ils m'ont dispensée et les compétences qu'ils m'ont permis d'acquérir.

Je remercie chaleureusement les enseignants pilotes qui ont accepté de tester la plateforme dans leurs classes. Leurs retours constructifs et leur enthousiasme ont été déterminants pour améliorer le système.

Un grand merci aux élèves qui ont participé à la phase pilote. Leurs sourires et leurs progrès mesurés sont la plus belle récompense de ce projet.

Ma gratitude va également à la **communauté open-source** mondiale, dont les outils (Spring Boot, React, Scikit-learn, PostgreSQL) ont rendu ce projet techniquement possible.

Enfin, mes remerciements les plus profonds vont à ma **famille** : mes parents pour leur amour et leur soutien, mes frères et sœurs pour leurs encouragements. Merci d'avoir supporté mes longues heures de travail durant ces mois intenses.

À tous, merci du fond du cœur.

---

\newpage

# RÉSUMÉ

---

**Contexte** : Le système éducatif marocain fait face à un défi majeur : l'hétérogénéité des niveaux au sein des classes primaires, où des élèves peuvent présenter des écarts de compétences atteignant 3 à 4 niveaux scolaires. Cette diversité rend l'enseignement uniformisé inefficace et pénalise autant les élèves en difficulté que ceux en avance.

**Problématique** : Comment concevoir et développer une plateforme cloud intelligente qui permette un enseignement véritablement adapté au niveau réel de chaque élève, en s'appuyant sur la méthode TARL (Teaching At the Right Level) et l'intelligence artificielle ?

**Objectifs** : Ce projet vise à développer une plateforme web complète permettant de :
1. Diagnostiquer précisément le niveau réel de chaque élève via des tests de positionnement
2. Former automatiquement des groupes d'apprentissage homogènes grâce à l'algorithme K-Means
3. Recommander des contenus pédagogiques adaptés via un système de recommandation hybride
4. Prédire la progression des élèves et détecter les risques de décrochage
5. Fournir aux enseignants des outils d'analyse et de suivi performants

**Méthodologie** : Le projet a été réalisé selon une approche Agile/Scrum sur 18 semaines. L'architecture microservices combine React (frontend), Spring Boot (backend), Python/FastAPI (module IA), et PostgreSQL (bases de données).

**Réalisations** : Architecture microservices unifiée avec 6 services indépendants, backend Spring Boot avec 113 tests (82% couverture), frontend React multilingue (Arabe RTL/Français) avec 89 tests, module IA Python avec K-Means (silhouette 0.67), recommandation (précision 68%), et prédiction (accuracy 78%, RMSE 8.2).

**Résultats** : La phase pilote (4 semaines, 56 élèves) a démontré l'efficacité de la plateforme : amélioration moyenne des scores de +8%, 32% des élèves ayant progressé de niveau TARL, satisfaction utilisateurs de 8.3/10 (enseignants) et 8.2/10 (élèves).

**Conclusion** : Ce projet démontre qu'il est possible de combiner une méthode pédagogique éprouvée (TARL), les technologies modernes (cloud, microservices), et l'intelligence artificielle pour créer une solution efficace, scalable et accessible, contribuant à réduire les inégalités d'apprentissage dans les écoles primaires marocaines.

**Mots-clés** : Enseignement Adaptatif, TARL, Intelligence Artificielle, K-Means, Système de Recommandation, EdTech, Microservices, Spring Boot, React, Python, Éducation Primaire Marocaine.

---

\newpage

# ABSTRACT

---

**Context**: The Moroccan educational system faces a major challenge: heterogeneity of levels within primary school classes, where students may present competency gaps reaching 3 to 4 grade levels. This diversity makes uniform teaching ineffective and penalizes both struggling and advanced students.

**Problem Statement**: How to design and develop an intelligent cloud platform that enables truly adapted teaching to each student's actual level, based on the TARL method (Teaching At the Right Level) and artificial intelligence?

**Objectives**: This project aims to develop a complete web platform to accurately diagnose each student's actual level, automatically form homogeneous student groups using K-Means algorithm, recommend adapted pedagogical content via a hybrid recommendation system, predict student progression and detect dropout risks, and provide teachers with powerful analysis and monitoring tools.

**Methodology**: The project was carried out using an Agile/Scrum approach over 18 weeks. The microservices architecture combines React (frontend), Spring Boot (backend), and Python/FastAPI (AI module).

**Achievements**: Unified microservices architecture with 6 independent services, Spring Boot backend with 113 tests (82% coverage), multilingual React frontend (Arabic RTL/French) with 89 tests, Python AI module with K-Means (silhouette 0.67), recommendation (precision 68%), and prediction (accuracy 78%, RMSE 8.2).

**Results**: The pilot phase (4 weeks, 56 students) demonstrated the platform's effectiveness: average score improvement of +8%, 32% of students progressing to higher TARL level, user satisfaction of 8.3/10 (teachers) and 8.2/10 (students).

**Conclusion**: This project demonstrates that it is possible to combine a proven pedagogical method (TARL), modern technologies (cloud, microservices), and artificial intelligence to create an effective, scalable and accessible solution, contributing to reducing learning inequalities in Moroccan primary schools.

**Keywords**: Adaptive Learning, TARL, Artificial Intelligence, K-Means, Recommendation System, EdTech, Microservices, Spring Boot, React, Python, Moroccan Primary Education.

---

\newpage

# TABLE DES MATIÈRES

---

**PAGES PRÉLIMINAIRES**

Dédicace  
Remerciements  
Résumé  
Abstract  
Table des matières  
Liste des figures  
Liste des tableaux  
Liste des acronymes

**INTRODUCTION GÉNÉRALE** .................................... 1

**CHAPITRE 1 : CONTEXTE GÉNÉRAL ET PROBLÉMATIQUE** ............ 7

1.1 Introduction  
1.2 Contexte Éducatif et Problématique  
1.3 Présentation du Projet et du Cadre d'Accueil  
1.4 La Méthode TARL (Teaching at the Right Level)  
1.5 Objectifs et Méthodologie du Projet  
1.6 Conclusion du Chapitre

**CHAPITRE 2 : ÉTAT DE L'ART ET ANALYSE THÉORIQUE** ........... 19

2.1 Introduction  
2.2 L'Enseignement Adaptatif et la Personnalisation  
2.3 L'Intelligence Artificielle dans l'Éducation  
2.4 Étude Comparative des Plateformes Existantes  
2.5 Technologies et Architectures Modernes  
2.6 Conclusion du Chapitre

**CHAPITRE 3 : ANALYSE FONCTIONNELLE ET CONCEPTION** ........... 35

3.1 Introduction  
3.2 Analyse des Besoins  
3.3 Spécifications des Modules Fonctionnels  
3.4 Modélisation UML  
3.5 Conception Technique  
3.6 Modèle de Données  
3.7 Conception des Algorithmes IA  
3.8 Conclusion du Chapitre

**CHAPITRE 4 : RÉALISATION ET IMPLÉMENTATION** ................ 59

4.1 Introduction  
4.2 Environnement de Développement  
4.3 Implémentation Backend (Spring Boot)  
4.4 Implémentation Frontend (React + TypeScript)  
4.5 Module IA (Python / FastAPI)  
4.6 Tests et Validation  
4.7 Déploiement et Intégration Cloud  
4.8 Bilan et Perspectives  
4.9 Conclusion du Chapitre

**CONCLUSION GÉNÉRALE** ...................................... 83

**BIBLIOGRAPHIE** ............................................ 89

---

\newpage

# LISTE DES ACRONYMES

---

**Acronymes Pédagogiques**
- **TARL** : Teaching At the Right Level
- **MEN** : Ministère de l'Éducation Nationale
- **LEM** : Lecture, Écriture, Mathématiques (Plan LEM)
- **CE1-CE6** : Cours Élémentaire 1ère à 6ème année
- **TIMSS** : Trends in International Mathematics and Science Study
- **ZPD** : Zone Proximale de Développement
- **ITS** : Intelligent Tutoring System

**Acronymes Techniques**
- **API** : Application Programming Interface
- **REST** : Representational State Transfer
- **JWT** : JSON Web Token
- **CRUD** : Create, Read, Update, Delete
- **ORM** : Object-Relational Mapping
- **JPA** : Java Persistence API
- **UI/UX** : User Interface / User Experience
- **SPA** : Single Page Application
- **RTL** : Right-To-Left

**Acronymes IA/ML**
- **IA** : Intelligence Artificielle
- **ML** : Machine Learning
- **K-Means** : K-Moyennes (algorithme de clustering)
- **RF** : Random Forest
- **RMSE** : Root Mean Squared Error
- **AUC-ROC** : Area Under Curve - Receiver Operating Characteristic

**Acronymes DevOps**
- **CI/CD** : Continuous Integration / Continuous Deployment
- **RBAC** : Role-Based Access Control

---

\newpage

# INTRODUCTION GÉNÉRALE

---

## Contexte et Motivation du Projet

L'éducation primaire au Maroc fait face à un défi majeur qui compromet l'efficacité de l'enseignement et l'équité des apprentissages : l'hétérogénéité des niveaux au sein d'une même classe. Cette réalité, insuffisamment prise en compte par les pratiques pédagogiques traditionnelles, crée une situation paradoxale où enseignants et élèves se retrouvent démunis face à des écarts de compétences considérables.

Dans une classe de CE3 par exemple, il n'est pas rare de retrouver des élèves dont le niveau réel en mathématiques correspond à celui d'un CE1, tandis que d'autres maîtrisent déjà les compétences attendues pour un CE5. Cet écart, pouvant atteindre trois à quatre niveaux scolaires, transforme chaque séance d'enseignement en un véritable défi. L'enseignant qui vise le niveau CE3 officiel perd simultanément les élèves en difficulté qui ne comprennent pas, et démotive ceux en avance qui s'ennuient. Cette situation génère un cercle vicieux : démotivation, décrochage progressif, taux d'échec élevés en mathématiques, et surcharge de travail pour des enseignants privés d'outils adaptés.

Face à cette problématique, les approches traditionnelles de différenciation pédagogique, bien que théoriquement pertinentes, peinent à se concrétiser dans la pratique quotidienne des classes. Les enseignants manquent d'outils de diagnostic précis, de méthodes structurées pour former des groupes homogènes, et de ressources pour proposer des parcours véritablement adaptés à chaque profil d'élève.

C'est dans ce contexte que s'inscrit notre projet de fin d'études, réalisé dans le cadre du Master en Informatique Appliquée Offshoring. Ce projet propose une solution innovante combinant une méthode pédagogique éprouvée internationalement – TARL (Teaching At the Right Level) – et les technologies de pointe que sont l'intelligence artificielle et le cloud computing. La méthode TARL, développée en Inde par l'ONG Pratham et validée par de nombreuses études à travers le monde, repose sur un principe simple mais puissant : enseigner à chaque élève selon son niveau réel, et non selon son niveau administratif. Notre plateforme vise à opérationnaliser cette approche dans le contexte marocain en automatisant le diagnostic, le regroupement intelligent des élèves, et la recommandation de parcours personnalisés.

## Problématique

La question centrale qui guide ce projet peut être formulée ainsi : **Comment concevoir et développer une plateforme cloud intelligente qui permette un enseignement véritablement adapté au niveau réel de chaque élève en mathématiques, en s'appuyant sur la méthode TARL et l'intelligence artificielle, afin de réduire les inégalités d'apprentissage dans les classes primaires marocaines ?**

Cette problématique soulève plusieurs défis interdépendants. Sur le plan pédagogique, il s'agit d'évaluer précisément le niveau de chaque élève indépendamment de sa classe administrative, puis de former des groupes homogènes partageant des besoins similaires. Sur le plan technique, il faut concevoir une architecture scalable capable de traiter des volumes importants de données tout en garantissant la sécurité et la confidentialité. Enfin, sur le plan scientifique, le défi consiste à développer des algorithmes d'intelligence artificielle adaptés au contexte éducatif marocain, capables de recommander les contenus les plus pertinents et de prédire la progression des élèves pour détecter précocement les risques de stagnation.

## Objectifs du Projet

Notre projet poursuit un triple objectif pédagogique, technique et scientifique, articulé autour du développement d'une plateforme complète d'enseignement adaptatif.

**Sur le plan pédagogique**, la plateforme vise d'abord à diagnostiquer le niveau réel de chaque élève en mathématiques à travers des tests de positionnement couvrant les six axes du programme marocain (CE1 à CE6). Ces tests permettent de former automatiquement des groupes homogènes d'élèves partageant des besoins similaires grâce à des algorithmes de clustering. La plateforme propose ensuite des parcours d'apprentissage personnalisés adaptés au profil de chaque groupe, tout en suivant la progression individuelle et collective. Un système de gamification (badges, points, défis) vient renforcer la motivation des élèves, tandis que des mécanismes d'alerte permettent de détecter précocement les élèves en risque de décrochage.

**Sur le plan technique**, l'objectif est de développer une application web moderne utilisant une architecture microservices robuste et scalable. Le frontend, développé en React avec TypeScript et Material UI, offre une interface multilingue (Arabe RTL et Français) intuitive et responsive. Le backend, construit avec Spring Boot, expose une API RESTful sécurisée par authentification JWT et communique avec des bases de données PostgreSQL dédiées par service. Un module d'intelligence artificielle développé en Python avec FastAPI complète l'architecture en fournissant les capacités d'analyse avancée. L'ensemble est conçu pour garantir la sécurité des données, la haute disponibilité, et la scalabilité en environnement cloud.

**Sur le plan scientifique**, le projet implémente plusieurs modèles d'intelligence artificielle adaptés au domaine éducatif. Un algorithme de clustering multi-critères (K-Means optimisé) forme automatiquement des groupes homogènes d'élèves en analysant leurs résultats sur les six axes de compétences. Un système de recommandation hybride (collaborative filtering et content-based) propose les contenus pédagogiques les plus pertinents pour chaque groupe. Enfin, un modèle d'analyse prédictive estime la progression future des élèves et détecte les risques de stagnation. Chaque modèle est validé avec des métriques appropriées et des tests de performance rigoureux.

## Démarche Méthodologique

Pour atteindre ces objectifs ambitieux, nous avons adopté une démarche méthodologique structurée en six phases complémentaires, guidée par les principes de l'approche Agile/Scrum sur une période de 18 semaines.

La **phase d'étude et d'analyse** a d'abord permis de comprendre en profondeur la méthode TARL, d'analyser le programme marocain de mathématiques, et de recueillir les besoins des parties prenantes (enseignants, directeurs, élèves). Cette phase a abouti à un cahier des charges complet et à un benchmark des solutions existantes.

La **phase de conception** a ensuite traduit ces besoins en spécifications techniques détaillées. La modélisation UML (cas d'utilisation, classes, séquences, activités) a structuré l'architecture du système, tandis que le maquettage des interfaces a validé l'expérience utilisateur attendue. Les algorithmes d'intelligence artificielle ont également été conçus durant cette phase.

La **phase de développement**, organisée en 8 sprints de 2 semaines, a constitué le cœur du projet. Les premiers sprints ont posé les fondations (infrastructure, microservices backend, authentification), tandis que les sprints intermédiaires ont développé les modules métier (tests de positionnement, clustering IA, recommandation). Les derniers sprints ont finalisé les interfaces utilisateurs (élève et enseignant) et intégré l'ensemble des composants. Les technologies principales utilisées sont React/TypeScript pour le frontend, Spring Boot/Java pour le backend, Python/FastAPI pour l'IA, et PostgreSQL pour la persistance des données.

La **phase de tests et validation** a vérifié le bon fonctionnement de la plateforme à travers des tests unitaires, des tests d'intégration, des tests de performance, et des tests de sécurité. Les modèles d'intelligence artificielle ont été validés avec des métriques spécifiques pour garantir leur efficacité et leur fiabilité.

La **phase de déploiement** a mis la plateforme en production dans un environnement cloud, avec conteneurisation Docker, orchestration Docker Compose, et mise en place d'un pipeline CI/CD pour l'intégration et le déploiement continus.

Enfin, la **phase pilote** a permis de tester la plateforme en conditions réelles dans deux classes pilotes, de former les enseignants, de collecter leurs retours, et d'itérer sur les améliorations prioritaires. Cette phase a confirmé l'efficacité de l'approche et la satisfaction des utilisateurs.

## Structure du Rapport

Ce rapport de projet de fin d'études est organisé en quatre chapitres principaux, encadrés par cette introduction générale et une conclusion générale, complétés par des annexes techniques.

Le **Chapitre 1 – Contexte Général et Problématique** présente le contexte éducatif marocain, détaille la problématique de l'hétérogénéité des niveaux, et introduit la méthode TARL comme approche pédagogique de référence. Il définit également les objectifs du projet et la méthodologie de travail adoptée dans le cadre institutionnel du projet.

Le **Chapitre 2 – État de l'Art et Analyse Théorique** explore les fondements théoriques de l'enseignement adaptatif et de l'intelligence artificielle en éducation. Il présente une analyse comparative des plateformes éducatives existantes (Khan Academy, ALEKS, Coursera) et justifie les choix technologiques retenus (microservices, cloud, React, Spring Boot, Python).

Le **Chapitre 3 – Analyse Fonctionnelle et Conception** détaille l'analyse des besoins, la modélisation UML complète du système, l'architecture technique retenue, le modèle de données, et la conception des algorithmes d'intelligence artificielle. Ce chapitre constitue le socle conceptuel de la plateforme.

Le **Chapitre 4 – Réalisation et Implémentation** décrit la phase de développement de la plateforme en détaillant l'implémentation du backend (Spring Boot), du frontend (React/TypeScript), et du module IA (Python/FastAPI). Il présente également les tests réalisés, le déploiement cloud, les résultats de la phase pilote, et dresse un bilan du projet avec les perspectives d'évolution.

La **Conclusion Générale** synthétise les réalisations accomplies, évalue l'atteinte des objectifs, identifie les apports (pédagogiques, techniques, scientifiques) et les limites actuelles, et propose des perspectives d'évolution future pour étendre la plateforme à d'autres disciplines.

Les **Annexes** fournissent des documents techniques complémentaires : guides d'utilisation (enseignant et élève), documentation API, schéma complet de la base de données, exemples de tests TARL, et résultats détaillés des validations IA.

## Apports et Perspectives

Ce projet de fin d'études représente une contribution concrète à l'amélioration de l'éducation primaire au Maroc en proposant une solution opérationnelle à la problématique de l'hétérogénéité des niveaux. Sur le plan pédagogique, il opérationnalise la méthode TARL à travers une plateforme numérique qui facilite la différenciation et motive les élèves. Sur le plan technique, il démontre la faisabilité d'une architecture microservices moderne, scalable et sécurisée dans le domaine éducatif. Sur le plan scientifique, il applique des algorithmes d'intelligence artificielle au contexte marocain et valide leur efficacité avec des métriques rigoureuses.

Au-delà de ces apports immédiats, ce projet ouvre des perspectives d'évolution prometteuses. L'architecture conçue permet d'étendre le système à d'autres disciplines (langues, sciences) et à d'autres niveaux scolaires (collège, lycée). L'intégration de nouvelles techniques d'IA (deep learning, traitement du langage naturel) pourrait enrichir les capacités d'analyse et de recommandation. Enfin, le déploiement à plus grande échelle, en partenariat avec le Ministère de l'Éducation Nationale, pourrait multiplier l'impact et contribuer significativement aux objectifs de la Vision 2030 pour l'éducation.

Dans les chapitres qui suivent, nous détaillerons le cheminement qui nous a conduit de l'analyse de la problématique à la réalisation d'une plateforme fonctionnelle et déployée. Nous présenterons les fondements théoriques, les choix de conception, l'implémentation technique, et les résultats obtenus lors de la phase pilote. Nous conclurons par une réflexion sur les limites actuelles du système et les pistes d'amélioration pour maximiser son impact sur les apprentissages des élèves marocains.

> *"L'éducation est l'arme la plus puissante qu'on puisse utiliser pour changer le monde."*  
> — Nelson Mandela

**Mots-clés** : Enseignement Adaptatif, TARL, Intelligence Artificielle, K-Means Clustering, Système de Recommandation, EdTech, Microservices, Spring Boot, React, Python, Éducation Primaire Marocaine.

---

\newpage

# CHAPITRE 1 : CONTEXTE GÉNÉRAL ET PROBLÉMATIQUE

*(Contenu du Chapitre 1 - voir fichier CHAPITRE_1_CONTEXTE_PROBLEMATIQUE.md)*

*[Note : Pour éviter la redondance, insérez ici le contenu complet du Chapitre 1]*

---

\newpage

# CHAPITRE 2 : ÉTAT DE L'ART ET ANALYSE THÉORIQUE

*(Contenu du Chapitre 2 - voir fichier CHAPITRE_2_ETAT_ART.md)*

*[Note : Insérez ici le contenu complet du Chapitre 2]*

---

\newpage

# CHAPITRE 3 : ANALYSE FONCTIONNELLE ET CONCEPTION

*(Contenu du Chapitre 3 - voir fichier CHAPITRE_3_CONCEPTION.md)*

*[Note : Insérez ici le contenu complet du Chapitre 3]*

---

\newpage

# CHAPITRE 4 : RÉALISATION ET IMPLÉMENTATION

*(Contenu du Chapitre 4 - voir fichier CHAPITRE_4_REALISATION.md)*

*[Note : Insérez ici le contenu complet du Chapitre 4]*

---

\newpage

# CONCLUSION GÉNÉRALE

*(Contenu de la Conclusion Générale - voir fichier CONCLUSION_GENERALE.md)*

*[Note : Insérez ici le contenu complet de la Conclusion Générale]*

---

\newpage

# BIBLIOGRAPHIE

*(Contenu de la Bibliographie - voir fichier BIBLIOGRAPHIE.md)*

*[Note : Insérez ici le contenu complet de la Bibliographie]*

---

**FIN DU RAPPORT**

---

