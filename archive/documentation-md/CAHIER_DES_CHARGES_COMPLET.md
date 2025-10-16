# CAHIER DES CHARGES COMPLET
## Plateforme Cloud d'Enseignement Adaptatif TARL
### Intelligence Artificielle pour l'Éducation Primaire Marocaine

---

## 📋 INFORMATIONS DU PROJET

**Titre du Projet :** Conception et Développement d'une Plateforme Cloud d'Enseignement Adaptatif basée sur la Méthode TARL et l'Intelligence Artificielle

**Contexte :** Projet de Fin d'Études (PFE) - Master Informatique Appliquée Offshoring

**Domaine :** EdTech - Intelligence Artificielle - Cloud Computing

**Période :** 2024-2025

**Secteur d'application :** Enseignement Primaire Marocain (CE1-CE6)

---

## 🎯 1. CONTEXTE ET PROBLÉMATIQUE

### 1.1 Contexte National
Le système éducatif marocain fait face à des défis importants en matière d'apprentissage des mathématiques :
- **Hétérogénéité des niveaux** : Dans une même classe, les élèves présentent des écarts de compétences pouvant atteindre 3 à 4 niveaux.
- **Enseignement uniformisé** : L'approche traditionnelle ne permet pas une différenciation pédagogique efficace.
- **Plan LEM** : Le Plan National pour l'Amélioration de la Lecture, de l'Écriture et des Mathématiques nécessite des outils innovants.
- **Manque d'outils de diagnostic** : Les enseignants manquent de dispositifs pour évaluer précisément le niveau réel de chaque élève.

### 1.2 La Méthode TARL
**TARL (Teaching At the Right Level)** est une approche pédagogique développée par l'ONG Pratham en Inde, ayant démontré son efficacité dans plus de 60 pays.

**Principes clés :**
- Évaluation du niveau réel (et non administratif) de l'élève
- Regroupement flexible par compétences
- Enseignement adapté au niveau effectif
- Réévaluations périodiques et progression
- Objectif : maîtrise des fondamentaux avant progression

### 1.3 Problématique du Projet
**Comment concevoir une plateforme cloud intelligente qui permette :**
1. Un diagnostic précis et automatisé du niveau réel des élèves en mathématiques ?
2. La formation de groupes homogènes intra-classe basée sur les compétences réelles ?
3. Une proposition automatique de contenus pédagogiques adaptés via IA ?
4. Un suivi personnalisé de la progression de chaque élève ?
5. Un accompagnement des enseignants dans la différenciation pédagogique ?

---

## 🎓 2. OBJECTIFS DU PROJET

### 2.1 Objectifs Pédagogiques
- ✅ Diagnostiquer le niveau réel des élèves en mathématiques selon les 6 axes du programme marocain
- ✅ Identifier précisément les lacunes et forces de chaque élève
- ✅ Former des groupes homogènes TARL au sein de chaque niveau (CE1-CE6)
- ✅ Proposer automatiquement des parcours d'apprentissage personnalisés
- ✅ Permettre une remédiation ciblée et un enrichissement pour les élèves avancés
- ✅ Mesurer et suivre la progression individuelle et collective
- ✅ Réduire les inégalités d'apprentissage en mathématiques

### 2.2 Objectifs Techniques
- ✅ Développer une application web cloud moderne et responsive
- ✅ Intégrer un module IA robuste de clustering et recommandation
- ✅ Implémenter des tests interactifs H5P pour un engagement maximal
- ✅ Créer un système multilingue (Arabe/Français)
- ✅ Garantir la sécurité et la confidentialité des données (RGPD)
- ✅ Assurer la scalabilité et la haute disponibilité (architecture cloud)
- ✅ Fournir des tableaux de bord analytiques temps réel

### 2.3 Objectifs Scientifiques (IA/ML)
- ✅ Développer un algorithme de clustering multi-critères (K-Means + DBSCAN)
- ✅ Créer un système de recommandation de contenu pédagogique basé sur le profil d'apprentissage
- ✅ Implémenter une analyse prédictive de la progression des élèves
- ✅ Détecter automatiquement les patterns d'erreurs récurrentes
- ✅ Générer des feedbacks personnalisés intelligents

---

## 📚 3. RÉFÉRENTIEL PÉDAGOGIQUE

### 3.1 Programme Marocain de Mathématiques (MEN 2021)
Le module couvre l'intégralité du programme officiel structuré en **6 axes de compétences** :

#### **AXE 1 : Numération et Sens du Nombre**
**Compétences par niveau :**
- **CE1-CE2** : Nombres de 0 à 1000, décomposition, valeur positionnelle, comparaison
- **CE3-CE4** : Nombres de 0 à 1 000 000, fractions simples (1/2, 1/4, 1/3), nombres décimaux
- **CE5-CE6** : Nombres décimaux, fractions équivalentes, pourcentages, nombres relatifs (initiation)

#### **AXE 2 : Calculs Opératoires**
**Compétences par niveau :**
- **CE1-CE2** : Addition/soustraction (avec et sans retenue), tables de multiplication (2-5)
- **CE3-CE4** : Multiplication à 2 chiffres, division euclidienne, calcul mental
- **CE5-CE6** : Opérations sur décimaux, division décimale, calcul algébrique simple

#### **AXE 3 : Mesures et Grandeurs**
**Compétences par niveau :**
- **CE1-CE2** : Longueur (m, cm), masse (kg, g), temps (heure, minute)
- **CE3-CE4** : Conversions simples, capacité (L, mL), périmètre
- **CE5-CE6** : Aire (m², cm²), volume, échelles, vitesse

#### **AXE 4 : Géométrie**
**Compétences par niveau :**
- **CE1-CE2** : Figures planes (carré, rectangle, triangle, cercle), reproduction
- **CE3-CE4** : Propriétés géométriques, angles droits, symétrie axiale
- **CE5-CE6** : Solides (cube, pavé, cylindre), angles, constructions complexes

#### **AXE 5 : Organisation et Gestion de Données**
**Compétences par niveau :**
- **CE1-CE2** : Lecture de tableaux simples, diagrammes en barres
- **CE3-CE4** : Graphiques cartésiens, proportionnalité directe
- **CE5-CE6** : Tableaux à double entrée, statistiques descriptives, probabilités simples

#### **AXE 6 : Résolution de Problèmes**
**Compétences transversales :**
- Identifier les données utiles et inutiles
- Choisir l'opération ou la stratégie appropriée
- Vérifier la cohérence du résultat
- Résoudre des problèmes à plusieurs étapes
- Justifier et expliquer sa démarche

### 3.2 Niveaux TARL (Teaching At the Right Level)
Chaque élève est positionné sur **4 niveaux de maîtrise** indépendamment de sa classe administrative :

| Niveau TARL | Description | Compétences Clés |
|-------------|-------------|------------------|
| **Niveau 1 : Débutant** | Maîtrise fragile des fondamentaux | Nombres < 100, addition/soustraction simple, figures de base |
| **Niveau 2 : Intermédiaire** | Fondamentaux acquis, consolidation | Nombres < 1000, opérations avec retenue, mesures simples |
| **Niveau 3 : Avancé** | Maîtrise solide, vers l'approfondissement | Multiplication/division, fractions, problèmes directs |
| **Niveau 4 : Excellent** | Maîtrise complète, approfondissement | Décimaux, problèmes complexes, raisonnement logique |

**Critères de passage au niveau supérieur :** ≥ 70% de réussite globale + maîtrise d'au moins 4 des 6 axes

---

## 🧪 4. TESTS DE POSITIONNEMENT

### 4.1 Architecture des Tests
Chaque test de positionnement est structuré en **3 parties** :

#### **Partie A : Numération et Calculs (40% du score)**
- 10-12 questions
- QCM, glisser-déposer, calculs à trous
- Durée : 15-18 minutes

#### **Partie B : Mesures et Géométrie (35% du score)**
- 8-10 questions
- Manipulation interactive, identification visuelle
- Durée : 12-15 minutes

#### **Partie C : Résolution de Problèmes (25% du score)**
- 3-5 problèmes contextualisés
- Réponse courte ou choix multiples avec justification
- Durée : 10-12 minutes

**Durée totale :** 40-45 minutes maximum
**Format :** 100% numérique via technologie H5P (HTML5 Package)

### 4.2 Technologie H5P - Types d'Activités
Les questions utilisent les types H5P suivants pour un maximum d'interactivité :

| Type H5P | Usage | Exemple |
|----------|-------|---------|
| **Multiple Choice** | QCM classique | Quel est le résultat de 45 + 37 ? |
| **Drag and Drop** | Glisser-déposer nombres/figures | Place les nombres dans l'ordre croissant |
| **Fill in the Blanks** | Texte à trous | 5 × 8 = ___ |
| **Image Hotspots** | Cliquer sur zones d'image | Clique sur tous les triangles |
| **Arithmetic Quiz** | Calculs avec vérification | Effectue : 456 + 289 = ? |
| **True/False** | Vrai/Faux | Un carré a 5 côtés : Vrai/Faux |
| **Drag Text** | Ordonner/classer | Ordonne du plus petit au plus grand |
| **Memory Game** | Appariement | Associe fraction et représentation |

### 4.3 Banque de Questions
**Structure de la banque :**
- **6 axes de compétences** × **6 niveaux scolaires** × **4 niveaux TARL** = 144 catégories
- **Minimum 12 questions par catégorie** = 1728 questions au total
- Questions réparties par difficulté : Facile (30%), Moyen (50%), Difficile (20%)

**Sélection adaptative :**
- L'élève commence au niveau correspondant à sa classe administrative
- Si réussite ≥ 80% → questions de niveau supérieur
- Si réussite < 50% → questions de niveau inférieur
- Algorithme CAT (Computerized Adaptive Testing) pour optimiser la précision

### 4.4 Système de Scoring
**Calcul du score :**
```
Score_Total = Σ (Points_Question × Coefficient_Difficulté × Temps_Bonus)

Où :
- Points_Question = 1 (correct), 0 (incorrect)
- Coefficient_Difficulté = 1.0 (facile), 1.5 (moyen), 2.0 (difficile)
- Temps_Bonus = 1.2 (rapide), 1.0 (normal), 0.8 (lent)
```

**Scoring par axe :**
Chaque axe reçoit un score de 0 à 100 permettant de visualiser le profil de compétences.

**Détection des patterns d'erreurs :**
L'IA analyse :
- Erreurs de calcul vs erreurs de compréhension
- Erreurs de retenue, de virgule, de signe
- Confusion de concepts (périmètre/aire, multiplication/addition)
- Difficultés spécifiques (fractions, conversions, etc.)

---

## 🤖 5. MODULE INTELLIGENCE ARTIFICIELLE

### 5.1 Architecture IA
Le module IA est composé de **4 sous-systèmes** :

#### **5.1.1 Système de Clustering (Formation des Groupes)**
**Objectif :** Former des groupes homogènes d'élèves partageant des besoins similaires

**Algorithmes utilisés :**

**Étape 1 : Prétraitement des Données**
```python
Vecteur_Élève = [
    Score_Numération,
    Score_Calcul,
    Score_Mesures,
    Score_Géométrie,
    Score_Données,
    Score_Problèmes,
    Temps_Moyen_Réponse,
    Taux_Erreurs_Calcul,
    Taux_Erreurs_Compréhension,
    Niveau_TARL_Actuel
]
```

**Étape 2 : K-Means Clustering (k=4)**
- Initialisation : K-Means++ pour meilleurs centroïdes initiaux
- Distance : Distance euclidienne pondérée (axes prioritaires ++)
- Critère d'arrêt : Convergence ou 300 itérations
- Résultat : 4 groupes TARL par classe

**Étape 3 : Raffinement DBSCAN**
- Détection des outliers (élèves très différents)
- Identification de sous-groupes spécifiques
- Paramètres : eps=0.5, min_samples=3

**Étape 4 : Validation et Ajustement**
- Coefficient de silhouette (objectif : > 0.5)
- Indice de Davies-Bouldin (objectif : < 1.0)
- Validation pédagogique : groupes de 6-15 élèves

#### **5.1.2 Système de Recommandation de Contenu**
**Objectif :** Proposer automatiquement les cours/exercices les plus adaptés à chaque groupe

**Approche Hybride :**

**A. Filtrage Collaboratif (Collaborative Filtering)**
- Basé sur les parcours d'élèves similaires
- Algorithme : Matrix Factorization (SVD)
- Données : Historique de réussite des exercices

**B. Filtrage par Contenu (Content-Based)**
- Basé sur le profil de compétences de l'élève
- Matching : Lacunes détectées ↔ Objectifs pédagogiques du contenu
- Algorithme : Cosine Similarity

**C. Système de Scoring**
```
Score_Recommandation = 
    0.4 × Pertinence_Lacunes +
    0.3 × Difficulté_Adaptée +
    0.2 × Réussite_Élèves_Similaires +
    0.1 × Nouveauté_Contenu
```

**Résultat :** Top 10 contenus recommandés par groupe, classés par pertinence

#### **5.1.3 Système d'Analyse Prédictive**
**Objectif :** Prédire la progression et détecter les risques de décrochage

**Modèle de Prédiction :**
- **Algorithme :** Random Forest Classifier
- **Variables d'entrée :** 
  - Scores des 3 derniers tests
  - Taux de participation
  - Temps passé sur plateforme
  - Taux de complétion des exercices
  - Patterns d'erreurs
- **Variables de sortie :**
  - Probabilité de progression au niveau TARL supérieur (régression)
  - Risque de stagnation/régression (classification binaire)
  - Temps estimé pour maîtrise d'un objectif (régression)

**Alertes Automatiques :**
- 🔴 Rouge : Risque de décrochage élevé (< 30% chance de progression)
- 🟠 Orange : Stagnation probable (30-60% chance de progression)
- 🟢 Vert : Progression en bonne voie (> 60% chance de progression)

#### **5.1.4 Générateur de Feedbacks Personnalisés**
**Objectif :** Fournir des retours immédiats et constructifs aux élèves

**Système de Templates Intelligents :**
```python
Feedback = {
    'encouragement': Générer_Encouragement(niveau_élève, progression),
    'diagnostic': Analyser_Erreurs(réponses_incorrectes),
    'conseil': Recommander_Stratégie(pattern_erreurs),
    'prochaine_étape': Suggérer_Exercice_Suivant(profil_élève)
}
```

**Exemples de Feedbacks :**
- ✅ Réponse correcte : "Excellent ! Tu maîtrises bien la multiplication. Continue comme ça ! 🌟"
- ❌ Erreur de calcul : "Attention à la retenue ! Révise les étapes : 47 + 38 = (40+30) + (7+8) = 70 + 15 = 85"
- ⚠️ Erreur de concept : "Tu confonds périmètre et aire. Souviens-toi : le périmètre est le tour de la figure."

### 5.2 Stack Technique IA/ML

**Langages et Frameworks :**
- **Python 3.11+** : Langage principal
- **Scikit-learn** : Clustering, classification, régression
- **Pandas & NumPy** : Manipulation de données
- **TensorFlow/PyTorch** : Apprentissage profond (si extensions futures)
- **FastAPI** : API REST pour communication avec le backend

**Librairies Spécialisées :**
- **Mlxtend** : Association Rules Mining (patterns d'erreurs)
- **SHAP** : Explainabilité des modèles ML
- **Optuna** : Optimisation automatique des hyperparamètres

**Déploiement :**
- **Docker** : Conteneurisation du module IA
- **MLflow** : Tracking des expériences et versioning des modèles
- **Model Serving** : API REST avec cache Redis pour performances

### 5.3 Pipeline IA - Workflow
```
1. [COLLECTE] Résultats des tests → Base de données PostgreSQL
                    ↓
2. [EXTRACTION] API Backend récupère données élèves d'une classe
                    ↓
3. [PRÉTRAITEMENT] Normalisation, encodage, feature engineering
                    ↓
4. [CLUSTERING] K-Means + DBSCAN → Formation de groupes TARL
                    ↓
5. [RECOMMANDATION] Système hybride → Sélection contenu adapté
                    ↓
6. [PRÉDICTION] Random Forest → Estimation progression
                    ↓
7. [GÉNÉRATION] Feedbacks personnalisés + Alertes
                    ↓
8. [RETOUR] API renvoie résultats au backend → Affichage enseignant
```

---

## 👥 6. ACTEURS ET FONCTIONNALITÉS

### 6.1 Administrateur (Vous)
**Rôle :** Gestion globale de la plateforme multi-écoles

**Fonctionnalités :**
- ✅ Créer/modifier/supprimer des établissements scolaires
- ✅ Créer des comptes Directeurs d'école
- ✅ Vue d'ensemble sur toutes les données (dashboard global)
- ✅ Gestion de la banque de questions et du contenu pédagogique
- ✅ Configuration des paramètres IA (seuils, algorithmes)
- ✅ Export de données (CSV, Excel, PDF) et statistiques nationales
- ✅ Gestion des mises à jour et maintenance de la plateforme
- ✅ Monitoring technique (performances, logs, erreurs)

**Dashboard Administrateur :**
- Nombre total d'écoles, enseignants, élèves
- Taux d'utilisation de la plateforme par région
- Statistiques de progression globales
- Performances des algorithmes IA (accuracy, F1-score)

### 6.2 Directeur d'École
**Rôle :** Gestion de son établissement

**Fonctionnalités :**
- ✅ Créer/modifier/supprimer des classes (CE1 à CE6)
- ✅ Créer des comptes enseignants et les affecter aux classes
- ✅ Créer des comptes élèves (manuel ou import CSV)
- ✅ Visualiser les rapports de son école (par classe, par niveau)
- ✅ Exporter les résultats pour réunions pédagogiques
- ✅ Valider les plans de remédiation proposés par les enseignants
- ✅ Consulter les alertes de décrochage
- ✅ Gérer le calendrier des tests de positionnement

**Dashboard Directeur :**
- Vue par classe : moyennes, taux de réussite, progression
- Comparaison inter-classes
- Alertes élèves en difficulté (liste prioritaire)
- Taux de participation aux tests et exercices

### 6.3 Enseignant
**Rôle :** Accompagnement pédagogique de sa classe

**Fonctionnalités :**

**A. Gestion des Tests**
- ✅ Programmer un test de positionnement pour sa classe
- ✅ Lancer le test en mode synchrone (tous en même temps) ou asynchrone
- ✅ Suivre en temps réel l'avancement (qui a terminé, qui est bloqué)
- ✅ Consulter les résultats individuels et collectifs
- ✅ Analyser les statistiques par axe de compétences

**B. Gestion des Groupes TARL**
- ✅ Visualiser les groupes proposés par l'IA
- ✅ Valider ou modifier manuellement la composition
- ✅ Nommer les groupes (ex : "Groupe Étoiles", "Groupe Champions")
- ✅ Définir des objectifs prioritaires par groupe

**C. Gestion du Contenu Pédagogique**
- ✅ Consulter les cours/exercices recommandés par l'IA pour chaque groupe
- ✅ Modifier, enrichir ou adapter le contenu proposé
- ✅ Créer ses propres activités H5P personnalisées
- ✅ Assigner des exercices spécifiques à un groupe ou à un élève
- ✅ Programmer des sessions d'entraînement (dates, durées)

**D. Suivi et Évaluation**
- ✅ Tableau de bord de progression par élève et par groupe
- ✅ Historique des résultats et graphiques d'évolution
- ✅ Consulter les feedbacks automatiques et les compléter
- ✅ Ajouter des annotations qualitatives (effort, attitude, progrès)
- ✅ Recevoir des alertes IA (élève en difficulté, stagnation)

**E. Communication**
- ✅ Envoyer des messages aux élèves (encouragements, rappels)
- ✅ Partager des ressources complémentaires (liens, vidéos)
- ✅ Générer des rapports pour les parents (PDF automatique)

**Dashboard Enseignant :**
- Vue synthétique des 4 groupes TARL de sa classe
- Progression hebdomadaire/mensuelle
- Prochaines activités programmées
- Alertes prioritaires (3 élèves les plus en difficulté)
- Recommandations IA du jour

### 6.4 Élève
**Rôle :** Apprentissage autonome et guidé

**Fonctionnalités :**

**A. Authentification et Accueil**
- ✅ Connexion sécurisée (login : prénom+nom, password : nom2025!)
- ✅ Interface adaptée à l'âge (design ludique, coloré, simple)
- ✅ Choix de langue (Arabe/Français) dès la connexion
- ✅ Mascotte virtuelle qui guide l'élève

**B. Tests de Positionnement**
- ✅ Notification quand un test est disponible
- ✅ Instructions claires avant de commencer (audio + texte)
- ✅ Passage du test H5P avec barre de progression
- ✅ Sauvegarde automatique (peut reprendre si déconnexion)
- ✅ Feedback immédiat après soumission

**C. Espace Personnel**
- ✅ Voir son groupe TARL et ses camarades de groupe
- ✅ Consulter son profil de compétences (graphique radar)
- ✅ Historique des tests avec évolution des scores
- ✅ Badges et récompenses débloqués (gamification)
- ✅ Objectifs du moment et progression vers le niveau supérieur

**D. Exercices et Entraînement**
- ✅ Exercices recommandés par l'IA (parcours adaptatif)
- ✅ Exercices assignés par l'enseignant
- ✅ Bibliothèque d'exercices libre-accès (par axe et difficulté)
- ✅ Mode "Défi" : chronomètre et score à battre
- ✅ Correction automatique avec explication détaillée

**E. Motivation et Gamification**
- ✅ Système de points (XP) pour chaque exercice réussi
- ✅ Badges : "Maître du Calcul", "Génie de la Géométrie", etc.
- ✅ Niveaux : Bronze → Argent → Or → Platine
- ✅ Classement amical (optionnel, activable par enseignant)
- ✅ Défis hebdomadaires et missions spéciales

**Interface Élève :**
- Design responsive (tablette, PC)
- Navigation simple : 4 sections (Tests, Exercices, Profil, Récompenses)
- Accessibilité : texte lisible, couleurs contrastées, audio pour consignes

---

## 🏗️ 7. ARCHITECTURE TECHNIQUE

### 7.1 Stack Technologique

#### **Frontend (Interface Utilisateur)**
- **Framework :** React 18+ (avec TypeScript)
- **UI Library :** Material-UI (MUI) ou Ant Design
- **State Management :** Redux Toolkit ou Zustand
- **Routing :** React Router v6
- **Internationalisation :** i18next (support Arabe/Français avec RTL)
- **Charts :** Recharts ou Chart.js pour graphiques
- **H5P Integration :** H5P Standalone Player ou iframe sécurisé
- **Build Tool :** Vite (plus rapide que Webpack)

#### **Backend (Logique Métier)**
- **Framework :** Spring Boot 3.x (Java 17+)
- **Architecture :** RESTful API + Microservices (optionnel)
- **Security :** Spring Security + JWT (JSON Web Tokens)
- **Validation :** Bean Validation (JSR-380)
- **Documentation API :** Swagger/OpenAPI 3.0
- **Gestion des fichiers :** Upload/Download via S3 ou MinIO
- **Scheduler :** Quartz Scheduler pour tâches planifiées

#### **Base de Données**
- **SGBD Principal :** PostgreSQL 15+ (données relationnelles)
- **ORM :** Spring Data JPA (Hibernate)
- **Migrations :** Flyway ou Liquibase
- **Cache :** Redis (sessions, résultats fréquents)
- **Stockage NoSQL (optionnel) :** MongoDB pour logs et analytics

#### **Module IA/ML**
- **Langage :** Python 3.11+
- **Framework API :** FastAPI
- **ML Libraries :** Scikit-learn, Pandas, NumPy
- **Communication :** API REST ou gRPC avec le backend Spring
- **Data Science :** Jupyter Notebooks pour expérimentations

#### **Infrastructure Cloud**
- **Conteneurisation :** Docker + Docker Compose
- **Orchestration :** Kubernetes (K8s) ou Docker Swarm
- **CI/CD :** GitHub Actions, GitLab CI ou Jenkins
- **Monitoring :** Prometheus + Grafana
- **Logs :** ELK Stack (Elasticsearch, Logstash, Kibana)
- **Hébergement :** AWS, Google Cloud Platform ou Azure

### 7.2 Schéma d'Architecture

```
┌──────────────────────────────────────────────────────────────────┐
│                         COUCHE PRÉSENTATION                       │
├──────────────────────────────────────────────────────────────────┤
│  ┌──────────────┐  ┌──────────────┐  ┌──────────────┐           │
│  │  Interface   │  │  Interface   │  │  Interface   │           │
│  │  Élève       │  │  Enseignant  │  │  Directeur/  │           │
│  │  (React)     │  │  (React)     │  │  Admin       │           │
│  └──────────────┘  └──────────────┘  └──────────────┘           │
└───────────────────────────┬──────────────────────────────────────┘
                            │ HTTPS / REST API
┌───────────────────────────▼──────────────────────────────────────┐
│                       COUCHE APPLICATION                          │
├──────────────────────────────────────────────────────────────────┤
│                    Spring Boot Backend                            │
│  ┌────────────┐  ┌────────────┐  ┌────────────┐                 │
│  │ Auth       │  │ Test       │  │ User       │  ┌────────────┐ │
│  │ Service    │  │ Service    │  │ Service    │  │ AI Gateway │ │
│  └────────────┘  └────────────┘  └────────────┘  └──────┬─────┘ │
│  ┌────────────┐  ┌────────────┐  ┌────────────┐         │       │
│  │ Content    │  │ Group      │  │ Analytics  │         │       │
│  │ Service    │  │ Service    │  │ Service    │         │       │
│  └────────────┘  └────────────┘  └────────────┘         │       │
└────────────────────────────┬─────────────────────────────┼───────┘
                             │                             │
        ┌────────────────────┼─────────────────────────────┘
        │                    │ REST/gRPC
┌───────▼────────────────────▼──────────────────────────────────────┐
│                      COUCHE INTELLIGENCE                           │
├──────────────────────────────────────────────────────────────────┤
│                   Python FastAPI IA Module                        │
│  ┌──────────────┐  ┌──────────────┐  ┌──────────────┐           │
│  │  Clustering  │  │ Recommender  │  │  Prediction  │           │
│  │  Engine      │  │ System       │  │  Engine      │           │
│  └──────────────┘  └──────────────┘  └──────────────┘           │
└────────────────────────────┬──────────────────────────────────────┘
                             │
┌────────────────────────────▼──────────────────────────────────────┐
│                        COUCHE DONNÉES                              │
├──────────────────────────────────────────────────────────────────┤
│  ┌──────────────┐  ┌──────────────┐  ┌──────────────┐           │
│  │  PostgreSQL  │  │    Redis     │  │   MinIO/S3   │           │
│  │  (Principal) │  │    (Cache)   │  │   (Fichiers) │           │
│  └──────────────┘  └──────────────┘  └──────────────┘           │
└──────────────────────────────────────────────────────────────────┘
```

### 7.3 Modèle de Données (Simplifié)

#### **Entités Principales**

**User** (Utilisateur)
```java
- id: Long (PK)
- username: String (unique)
- password: String (encodé)
- firstName: String
- lastName: String
- email: String
- role: Enum (ADMIN, DIRECTEUR, ENSEIGNANT, ELEVE)
- etablissement: Etablissement (FK)
- createdAt: DateTime
- lastLogin: DateTime
```

**Etablissement** (École)
```java
- id: Long (PK)
- nom: String
- ville: String
- region: String
- directeur: User (FK)
- dateCreation: DateTime
```

**Classe**
```java
- id: Long (PK)
- niveau: Enum (CE1, CE2, CE3, CE4, CE5, CE6)
- section: String (ex: "A", "B")
- etablissement: Etablissement (FK)
- enseignant: User (FK)
- annee: String (ex: "2024-2025")
```

**Eleve** (Extension de User)
```java
- id: Long (PK extends User)
- classe: Classe (FK)
- dateNaissance: Date
- niveauTARL: Enum (DEBUTANT, INTERMEDIAIRE, AVANCE, EXCELLENT)
- groupeTARL: GroupeTARL (FK, nullable)
```

**TestPositionnement**
```java
- id: Long (PK)
- titre: String
- classe: Classe (FK)
- dateOuverture: DateTime
- dateFermeture: DateTime
- dureeMinutes: Integer
- statut: Enum (BROUILLON, ACTIF, TERMINE)
- createur: User (FK)
```

**Question**
```java
- id: Long (PK)
- axeCompetence: Enum (NUMERATION, CALCUL, MESURES, GEOMETRIE, DONNEES, PROBLEMES)
- niveauScolaire: Enum (CE1-CE6)
- niveauTARL: Enum (DEBUTANT-EXCELLENT)
- difficulte: Enum (FACILE, MOYEN, DIFFICILE)
- typeH5P: String (ex: "MultipleChoice", "DragAndDrop")
- contenuH5P: JSON
- bonneReponse: JSON
- points: Integer
- tempsEstime: Integer (secondes)
```

**ResultatTest**
```java
- id: Long (PK)
- eleve: Eleve (FK)
- test: TestPositionnement (FK)
- dateDebut: DateTime
- dateFin: DateTime
- scoreTotal: Float
- scoreNumeration: Float
- scoreCalcul: Float
- scoreMesures: Float
- scoreGeometrie: Float
- scoreDonnees: Float
- scoreProblemes: Float
- niveauTARLObtenu: Enum
- reponses: List<ReponseEleve>
```

**ReponseEleve**
```java
- id: Long (PK)
- resultatTest: ResultatTest (FK)
- question: Question (FK)
- reponseEleve: JSON
- estCorrecte: Boolean
- tempsReponse: Integer (secondes)
- pointsObtenus: Float
```

**GroupeTARL**
```java
- id: Long (PK)
- classe: Classe (FK)
- nom: String
- niveauTARL: Enum
- dateCreation: DateTime
- algorithme: String (ex: "KMeans-DBSCAN-v1.0")
- centroide: JSON (vecteur de features)
- eleves: List<Eleve>
```

**ContenuPedagogique**
```java
- id: Long (PK)
- titre: String
- description: String
- typeContenu: Enum (COURS, EXERCICE, VIDEO, JEU)
- axeCompetence: Enum
- niveauTARL: Enum
- difficulte: Enum
- contenuH5P: JSON
- dureeEstimee: Integer
- auteur: User (FK)
- statutValidation: Enum (BROUILLON, VALIDE, ARCHIVE)
```

**Recommandation**
```java
- id: Long (PK)
- groupeTARL: GroupeTARL (FK)
- contenu: ContenuPedagogique (FK)
- scoreRecommandation: Float (0-1)
- algorithme: String
- dateGeneration: DateTime
- statutEnseignant: Enum (EN_ATTENTE, VALIDE, REJETE)
```

### 7.4 Sécurité

#### **Authentification et Autorisation**
- **JWT (JSON Web Tokens)** : Token d'accès avec expiration (15 min) + Refresh token (7 jours)
- **Password Encoding** : PlainText (comme spécifié dans les mémoires : nom2025!)
- **RBAC (Role-Based Access Control)** : Permissions par rôle
  - ADMIN : Accès total
  - DIRECTEUR : Lecture/écriture sur son établissement
  - ENSEIGNANT : Lecture/écriture sur ses classes
  - ELEVE : Lecture sur ses données, écriture sur ses réponses

#### **Protection des Données**
- **HTTPS/TLS** : Chiffrement des communications
- **CORS** : Configuration stricte des origines autorisées
- **Validation des entrées** : Prévention des injections SQL, XSS
- **Rate Limiting** : Limitation des requêtes (prévention DDoS)
- **Anonymisation** : Données exportées anonymisées pour analyses

#### **Conformité RGPD**
- Consentement explicite pour collecte de données
- Droit d'accès, rectification, suppression
- Stockage limité dans le temps
- Journalisation des accès aux données sensibles

---

## 📊 8. TABLEAUX DE BORD ET ANALYTICS

### 8.1 Dashboard Élève

**Sections :**

**A. Vue d'ensemble**
- Avatar et niveau TARL actuel
- Barre de progression vers niveau supérieur (%)
- Points XP et badges récents

**B. Mes Compétences (Graphique Radar)**
```
       Numération
           /\
          /  \
    Problèmes  Calcul
        |    |
     Données  Mesures
          \  /
           \/
       Géométrie
```
Chaque axe : score de 0 à 100

**C. Historique des Tests**
- Tableau : Date | Score | Niveau TARL | Progression
- Graphique linéaire : évolution des scores dans le temps

**D. Mes Exercices**
- À faire (assignés par le prof)
- Recommandés par l'IA
- Derniers complétés avec résultats

### 8.2 Dashboard Enseignant

**Sections :**

**A. Vue Classe**
- Effectif total et répartition par niveau TARL (camembert)
- Score moyen de la classe par axe (graphique en barres)
- Taux de participation aux derniers tests

**B. Mes Groupes TARL**
Tableau résumé :
| Groupe | Niveau | Nb Élèves | Score Moyen | Tendance | Actions |
|--------|--------|-----------|-------------|----------|---------|
| Groupe A | Débutant | 8 | 45% | ↗️ | Voir détails |
| Groupe B | Intermédiaire | 12 | 68% | → | Voir détails |
| ... | ... | ... | ... | ... | ... |

**C. Alertes et Recommandations**
- 🔴 3 élèves à risque de décrochage → Action suggérée
- 🟠 Groupe A stagne en calcul → Contenu recommandé
- 🟢 Groupe D progresse excellemment → Enrichissement proposé

**D. Progression Individuelle**
- Sélecteur d'élève → Fiche détaillée :
  - Graphique évolution sur 3 mois
  - Derniers exercices effectués
  - Patterns d'erreurs détectés
  - Recommandations IA personnalisées

**E. Contenus et Planification**
- Contenus recommandés par l'IA pour chaque groupe
- Contenus créés/personnalisés
- Calendrier des activités programmées

### 8.3 Dashboard Directeur

**Sections :**

**A. Vue Établissement**
- Nombre total de classes, enseignants, élèves
- Répartition des élèves par niveau TARL (tous niveaux confondus)
- Taux de progression global (% d'élèves ayant progressé ce trimestre)

**B. Comparaison Inter-Classes**
Tableau :
| Classe | Enseignant | Effectif | Score Moyen | Taux Progression | Alertes |
|--------|------------|----------|-------------|------------------|---------|
| CE3-A | M. Alami | 28 | 72% | +12% | 2 🔴 |
| CE3-B | Mme Bennani | 25 | 68% | +8% | 0 🔴 |
| ... | ... | ... | ... | ... | ... |

**C. Analyses par Niveau Scolaire**
- CE1, CE2, ..., CE6 : moyenne, médiane, écart-type
- Identification des niveaux/classes en difficulté

**D. Rapports d'Activité**
- Taux d'utilisation de la plateforme (connexions, tests passés)
- Contenus les plus utilisés
- Temps moyen passé par élève/semaine

### 8.4 Dashboard Administrateur

**Sections :**

**A. Vue Nationale/Multi-Écoles**
- Nombre d'établissements actifs
- Total élèves, enseignants, classes
- Carte géographique de déploiement

**B. Performance des Algorithmes IA**
- Accuracy du clustering (coefficient de silhouette moyen)
- Taux d'acceptation des recommandations par les enseignants
- Précision des prédictions de progression (RMSE)

**C. Statistiques Globales**
- Distribution des niveaux TARL (national)
- Axes de compétences les plus faibles (détection tendances)
- Évolution temporelle des performances

**D. Monitoring Technique**
- Uptime de la plateforme (%)
- Temps de réponse moyen des API
- Logs d'erreurs et alertes système

---

## 🎮 9. GAMIFICATION ET ENGAGEMENT

### 9.1 Système de Points (XP)
- **Réussir un exercice :** 10-50 XP (selon difficulté)
- **Compléter un test :** 100 XP
- **Progresser de niveau TARL :** 500 XP
- **Série de réussite (streak) :** +20% XP bonus
- **Connexion quotidienne :** 5 XP

### 9.2 Badges et Récompenses
**Catégories de badges :**
- 🏆 **Performance :** "Maître du Calcul" (100% sur 5 exercices de calcul)
- 🔥 **Persévérance :** "Travailleur Acharné" (20 exercices en 1 semaine)
- 📈 **Progression :** "En Route vers l'Excellence" (passer au niveau supérieur)
- 🎯 **Spécialité :** "Génie de la Géométrie" (score > 90% en géométrie)
- ⭐ **Complétude :** "Explorateur" (essayer chaque type d'exercice)

**Niveaux de badges :** Bronze → Argent → Or → Platine → Diamant

### 9.3 Défis et Missions
**Défis hebdomadaires :** 
- "Résous 10 problèmes cette semaine"
- "Améliore ton score en mesures de 10%"
- "Aide un camarade (fonctionnalité tutorat peer-to-peer)"

**Missions spéciales :**
- "Parcours du combattant" : série de 10 exercices de difficulté croissante
- "Boss de fin de niveau" : problème complexe débloqué après X exercices

### 9.4 Avatar et Personnalisation
- Choix d'avatar parmi 20 options
- Déblocage de nouveaux avatars via badges
- Personnalisation de couleurs de profil

---

## 📱 10. INTERFACES ET UX DESIGN

### 10.1 Principes de Design
- **Simplicité :** Navigation intuitive, max 3 clics pour toute action
- **Clarté :** Textes lisibles (police 14-16px minimum), couleurs contrastées
- **Feedback :** Retours visuels immédiats (animations, messages)
- **Accessibilité :** Support RTL pour arabe, audio pour consignes
- **Responsiveness :** Adaptatif tablette (priorité) et PC

### 10.2 Charte Graphique
**Palette de couleurs :**
- **Primaire :** Bleu #2196F3 (confiance, apprentissage)
- **Secondaire :** Vert #4CAF50 (succès, progression)
- **Accent :** Orange #FF9800 (attention, motivation)
- **Danger :** Rouge #F44336 (erreur, alerte)
- **Neutre :** Gris #9E9E9E (arrière-plans)

**Typographie :**
- **Titres :** Poppins (moderne, arrondi)
- **Corps :** Roboto (lisible)
- **Arabe :** Noto Naskh Arabic

**Iconographie :**
- Material Icons ou Font Awesome
- Illustrations : style flat/isométrique

### 10.3 Wireframes (Exemples)

#### Interface Élève - Accueil
```
┌─────────────────────────────────────────────────┐
│ [Logo TARL]    👤 Ahmed Alami    [AR/FR] [🔔]  │
├─────────────────────────────────────────────────┤
│                                                 │
│  🎯 Mon Niveau : Intermédiaire ⭐⭐⭐            │
│  ▓▓▓▓▓▓▓▓▓░░░░░ 65% vers Avancé               │
│                                                 │
│  ┌──────────┐  ┌──────────┐  ┌──────────┐     │
│  │ 📝 Tests │  │ 💪 Exerc. │  │ 🏆 Profil│     │
│  └──────────┘  └──────────┘  └──────────┘     │
│                                                 │
│  📢 Nouveau test disponible ! Clique ici       │
│                                                 │
│  🎮 Exercices recommandés pour toi :           │
│  ┌─────────────────────────────┐               │
│  │ ✏️ Multiplication à 2 chiffres │             │
│  │ Difficulté: ⭐⭐            │               │
│  │ [Commencer] ────────────────│               │
│  └─────────────────────────────┘               │
│  ┌─────────────────────────────┐               │
│  │ 📐 Périmètre des figures    │               │
│  │ Difficulté: ⭐⭐⭐          │               │
│  │ [Commencer] ────────────────│               │
│  └─────────────────────────────┘               │
└─────────────────────────────────────────────────┘
```

#### Interface Enseignant - Groupes TARL
```
┌──────────────────────────────────────────────────────┐
│ Mes Groupes TARL - CE3-A (28 élèves)                 │
├──────────────────────────────────────────────────────┤
│ [Créer nouveau groupe] [Relancer analyse IA]         │
│                                                       │
│ ┌─────────────────────────────────────────┐          │
│ │ 🟢 Groupe Étoiles (Excellent) - 6 élèves│          │
│ │ Score moyen: 88% | Tendance: ↗️ +5%     │          │
│ │ [Voir détails] [Assigner exercices]     │          │
│ └─────────────────────────────────────────┘          │
│                                                       │
│ ┌─────────────────────────────────────────┐          │
│ │ 🔵 Groupe Champions (Avancé) - 11 élèves │          │
│ │ Score moyen: 72% | Tendance: → +1%      │          │
│ │ [Voir détails] [Assigner exercices]     │          │
│ │                                          │          │
│ │ 🤖 IA recommande: "Fractions équivalentes"│         │
│ │ [Accepter] [Modifier] [Ignorer]          │          │
│ └─────────────────────────────────────────┘          │
│                                                       │
│ ┌─────────────────────────────────────────┐          │
│ │ 🟠 Groupe Braves (Intermédiaire) - 8 él. │          │
│ │ Score moyen: 58% | Tendance: ↗️ +8%     │          │
│ │ [Voir détails] [Assigner exercices]     │          │
│ │                                          │          │
│ │ ⚠️ Alerte: 2 élèves stagnent en calcul  │          │
│ │ [Voir recommandations]                   │          │
│ └─────────────────────────────────────────┘          │
│                                                       │
│ ┌─────────────────────────────────────────┐          │
│ │ 🔴 Groupe Explorateurs (Débutant) - 3 él.│          │
│ │ Score moyen: 41% | Tendance: → -2%      │          │
│ │ [Voir détails] [Assigner exercices]     │          │
│ │                                          │          │
│ │ 🆘 Intervention urgente recommandée      │          │
│ │ [Plan de remédiation IA]                 │          │
│ └─────────────────────────────────────────┘          │
└──────────────────────────────────────────────────────┘
```

---

## 🚀 11. PLAN DE DÉVELOPPEMENT

### 11.1 Phases du Projet

#### **Phase 1 : Conception et Analyse (2 semaines)**
- ✅ Finalisation du cahier des charges
- ✅ Modélisation UML (diagrammes de cas d'utilisation, classes, séquence)
- ✅ Wireframes et maquettes Figma
- ✅ Définition de l'architecture technique
- ✅ Setup de l'environnement de développement

#### **Phase 2 : Backend et Base de Données (4 semaines)**
- ✅ Configuration Spring Boot + PostgreSQL
- ✅ Implémentation des entités JPA
- ✅ Développement des services métier (User, Test, Question, etc.)
- ✅ API REST avec Swagger documentation
- ✅ Authentification JWT et sécurité
- ✅ Tests unitaires et intégration (JUnit, Mockito)

#### **Phase 3 : Frontend (4 semaines)**
- ✅ Setup React + TypeScript + MUI
- ✅ Développement des interfaces Élève
- ✅ Développement des interfaces Enseignant
- ✅ Développement des interfaces Directeur/Admin
- ✅ Intégration H5P pour tests et exercices
- ✅ Internationalisation (i18next)
- ✅ Tests e2e (Cypress ou Playwright)

#### **Phase 4 : Module IA (3 semaines)**
- ✅ Setup Python FastAPI
- ✅ Implémentation K-Means + DBSCAN clustering
- ✅ Système de recommandation (collaborative + content-based)
- ✅ Modèle de prédiction (Random Forest)
- ✅ Générateur de feedbacks
- ✅ API REST et intégration avec backend Spring
- ✅ Tests et validation des modèles

#### **Phase 5 : Intégration et Tests (2 semaines)**
- ✅ Intégration Frontend ↔ Backend ↔ IA
- ✅ Tests d'intégration globaux
- ✅ Corrections de bugs
- ✅ Optimisation des performances
- ✅ Tests de charge (JMeter ou Gatling)

#### **Phase 6 : Déploiement et Documentation (1 semaine)**
- ✅ Dockerisation (Docker Compose)
- ✅ Déploiement cloud (AWS/GCP/Azure)
- ✅ Configuration CI/CD
- ✅ Documentation technique (README, Wiki)
- ✅ Guide utilisateur (PDF multilingue)

#### **Phase 7 : Phase Pilote (2 semaines)**
- ✅ Déploiement dans 1-2 écoles test
- ✅ Formation des enseignants
- ✅ Collecte de retours utilisateurs
- ✅ Ajustements et améliorations

**Durée totale estimée : 18 semaines (4,5 mois)**

### 11.2 Livrables du PFE

**Livrables Techniques :**
1. **Code source** (GitHub repository)
2. **Application déployée** (URL de prod + URL de démo)
3. **Documentation technique** (architecture, API, déploiement)
4. **Documentation utilisateur** (guides par rôle)
5. **Jeux de données** (tests, questions, résultats anonymisés)

**Livrables Académiques :**
1. **Rapport de PFE** (100-150 pages)
   - Contexte et problématique
   - État de l'art (TARL, IA en éducation, systèmes adaptatifs)
   - Conception (UML, architecture)
   - Implémentation (technologies, code)
   - Résultats et validation
   - Conclusion et perspectives
2. **Présentation PowerPoint** (30-40 slides)
3. **Poster scientifique** (format A0)
4. **Vidéo démo** (5-10 minutes)

---

## 📈 12. INDICATEURS DE PERFORMANCE (KPI)

### 12.1 KPI Pédagogiques
| Indicateur | Mesure | Objectif |
|------------|--------|----------|
| **Taux de progression TARL** | % élèves passant au niveau supérieur | > 60% après 3 mois |
| **Réduction des écarts** | Écart-type des scores de classe | Diminution de 20% |
| **Maîtrise des fondamentaux** | % élèves niveau ≥ Intermédiaire | > 80% en fin d'année |
| **Engagement élève** | Taux de complétion des exercices | > 75% |
| **Satisfaction enseignants** | Note sur 10 (questionnaire) | ≥ 8/10 |

### 12.2 KPI Techniques
| Indicateur | Mesure | Objectif |
|------------|--------|----------|
| **Disponibilité** | Uptime de la plateforme | > 99% |
| **Performance** | Temps de réponse API | < 200ms (médiane) |
| **Scalabilité** | Utilisateurs simultanés supportés | > 1000 |
| **Accuracy IA** | Coefficient de silhouette clustering | > 0.5 |
| **Précision prédictions** | RMSE progression | < 0.15 |

### 12.3 KPI d'Usage
| Indicateur | Mesure | Objectif |
|------------|--------|----------|
| **Taux d'adoption** | % enseignants utilisant activement | > 85% |
| **Fréquence utilisation** | Connexions/semaine par élève | ≥ 3 |
| **Temps moyen session** | Minutes par session élève | 15-25 min |
| **Taux de complétion tests** | % élèves finissant les tests | > 90% |

---

## 🔮 13. PERSPECTIVES ET ÉVOLUTIONS FUTURES

### 13.1 Extensions Fonctionnelles (V2)
- **Module Français** : Tests de positionnement en lecture/écriture
- **Module Arabe** : Idem pour langue arabe
- **Tutorat peer-to-peer** : Élèves excellents aident débutants
- **Classe virtuelle** : Visioconférence intégrée pour séances synchrones
- **Application mobile** : iOS et Android (React Native ou Flutter)
- **Mode hors-ligne** : Synchronisation différée pour zones à faible connectivité

### 13.2 Évolutions IA (V2-V3)
- **NLP (Traitement Langage Naturel)** : Analyse des réponses ouvertes
- **Vision par ordinateur** : Correction automatique de dessins géométriques
- **IA Générative** : Création automatique de nouvelles questions variées
- **Adaptive Learning** : Difficulté ajustée en temps réel (IRT - Item Response Theory)
- **Détection émotionnelle** : Analyse engagement via webcam (optionnel, avec consentement)

### 13.3 Déploiement National
- **Partenariat MEN** : Intégration au Plan LEM national
- **Formation enseignants** : Modules e-learning sur la plateforme
- **Réseau d'ambassadeurs** : Enseignants formateurs dans chaque région
- **Open Data** : Publication de données anonymisées pour recherche

---

## 📞 14. ANNEXES

### 14.1 Glossaire
- **TARL** : Teaching At the Right Level (enseigner au bon niveau)
- **MEN** : Ministère de l'Éducation Nationale (Maroc)
- **Plan LEM** : Plan Lecture-Écriture-Mathématiques
- **H5P** : HTML5 Package (format de contenu interactif)
- **CAT** : Computerized Adaptive Testing (test adaptatif informatisé)
- **K-Means** : Algorithme de clustering par centroïdes
- **DBSCAN** : Density-Based Spatial Clustering (clustering par densité)
- **JWT** : JSON Web Token (authentification)
- **RGPD** : Règlement Général sur la Protection des Données

### 14.2 Bibliographie (Exemples)
1. Banerjee, A. et al. (2017). "From Proof of Concept to Scalable Policies: Challenges and Solutions, with an Application." *Journal of Economic Perspectives*.
2. Pratham Education Foundation. (2019). "TARL Methodology: A Guide for Implementers."
3. VanLehn, K. (2011). "The Relative Effectiveness of Human Tutoring, Intelligent Tutoring Systems, and Other Tutoring Systems." *Educational Psychologist*.
4. Baker, R.S., Inventado, P.S. (2014). "Educational Data Mining and Learning Analytics." *Learning Analytics*.

### 14.3 Contacts Projet
- **Étudiant/Développeur** : [Votre Nom]
- **Encadrant Académique** : [Nom du professeur]
- **Encadrant Professionnel** : [Si stage en entreprise]
- **Email Projet** : plateforme.tarl@projet-pfe.ma (exemple)
- **Repository GitHub** : github.com/votre-repo/plateforme-tarl

---

## ✅ VALIDATION ET APPROBATION

**Version du document :** 1.0
**Date de création :** 9 Octobre 2024
**Dernière mise à jour :** 9 Octobre 2024

**Statut :** ✅ APPROUVÉ

**Signatures :**
- [ ] Étudiant (Porteur du projet)
- [ ] Encadrant Académique
- [ ] Directeur de Master
- [ ] Directeur d'École Pilote (si applicable)

---

**FIN DU CAHIER DES CHARGES**

---

*Ce document est confidentiel et destiné exclusivement au cadre du Projet de Fin d'Études.*
*Toute reproduction ou diffusion non autorisée est interdite.*

