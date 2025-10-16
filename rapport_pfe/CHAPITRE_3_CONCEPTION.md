# CHAPITRE 3 : ANALYSE FONCTIONNELLE ET CONCEPTION

---

## 3.1 Introduction

Après avoir posé le contexte éducatif, présenté la méthode TARL, et analysé l'état de l'art de l'enseignement adaptatif et de l'IA en éducation, ce chapitre détaille la phase de conception de notre plateforme. Il s'agit de traduire les besoins pédagogiques et les concepts théoriques en spécifications techniques opérationnelles.

Ce chapitre se structure en six sections complémentaires. Nous commençons par une analyse détaillée des besoins, identifiant les acteurs du système et leurs exigences fonctionnelles et non-fonctionnelles. Nous présentons ensuite les spécifications des principaux modules fonctionnels. La modélisation UML constitue le cœur du chapitre, avec les diagrammes de cas d'utilisation, de classes, de séquences, et d'activités. Nous détaillons ensuite l'architecture technique retenue (microservices 3-tiers), le modèle de données (PostgreSQL multi-schémas), et enfin la conception détaillée des algorithmes d'intelligence artificielle.

L'objectif est de fournir une vision complète et structurée du système avant sa réalisation, garantissant que toutes les parties prenantes (enseignants, élèves, directeurs, développeurs) partagent une compréhension commune de ce qui sera développé.

## 3.2 Analyse des Besoins

### 3.2.1 Identification des Acteurs

L'analyse des besoins débute par l'identification précise des acteurs qui interagissent avec le système. Un acteur est une entité externe (personne, système) qui utilise le système pour atteindre un objectif.

**Tableau 3.1 : Acteurs du Système**

| Acteur | Description | Rôle Principal | Nombre |
|--------|-------------|----------------|--------|
| **Élève** | Enfant de 6-12 ans (CE1-CE6) | Passer des tests, consulter ses résultats, faire des exercices | 30-50 par classe |
| **Enseignant** | Professeur du primaire | Créer/lancer des tests, visualiser les groupes TARL, suivre la progression, recommander des contenus | 1-2 par classe |
| **Directeur** | Directeur d'établissement | Superviser plusieurs classes, consulter les statistiques globales, gérer les enseignants | 1 par école |
| **Admin** | Administrateur système | Gérer les utilisateurs, configurer la plateforme, maintenance technique | 1-2 au total |
| **Module IA** | Système d'IA (acteur secondaire) | Analyser les données, former des groupes, recommander, prédire | 1 (service) |

### 3.2.2 Besoins Fonctionnels

Les besoins fonctionnels décrivent ce que le système doit faire. Nous les organisons par acteur.

**A. Besoins de l'Élève**

1. **Authentification** : Se connecter avec login (prénom.nom) et mot de passe (nom2025!)
2. **Tableau de bord** : Visualiser son profil, ses statistiques, ses badges, son niveau TARL actuel
3. **Tests de positionnement** :
   - Passer un test de mathématiques (6 axes, questions variées)
   - Voir la barre de progression pendant le test
   - Sauvegarder et reprendre un test
   - Consulter ses résultats détaillés (score par axe)
4. **Parcours personnalisé** :
   - Accéder aux exercices recommandés pour son groupe TARL
   - Suivre sa progression (graphiques, historique)
   - Recevoir des feedbacks personnalisés
5. **Gamification** :
   - Gagner des badges (réussite, progression, assiduité)
   - Accumuler des points d'expérience (XP)
   - Voir son rang dans la classe (optionnel)
6. **Préférences** : Changer la langue d'interface (Arabe / Français)

**B. Besoins de l'Enseignant**

1. **Authentification** : Se connecter de manière sécurisée
2. **Gestion de classe** :
   - Créer une classe (nom, niveau)
   - Ajouter/supprimer des élèves
   - Importer une liste d'élèves (CSV)
3. **Gestion des tests** :
   - Créer un test de positionnement (sélectionner axes, niveaux, durée)
   - Programmer un test (date, heure)
   - Lancer un test pour la classe
   - Consulter les résultats en temps réel
4. **Groupes TARL** :
   - Visualiser les 3-4 groupes proposés par l'IA
   - Voir le profil de chaque groupe (forces, lacunes, élèves)
   - Modifier manuellement les groupes si nécessaire
   - Valider et enregistrer les groupes
5. **Recommandations de contenus** :
   - Consulter les contenus H5P recommandés pour chaque groupe
   - Filtrer par axe, difficulté, type (vidéo, exercice, jeu)
   - Assigner des contenus aux groupes
6. **Suivi de progression** :
   - Dashboard avec vue d'ensemble de la classe
   - Graphiques de progression (individuelle, par groupe, classe)
   - Alertes pour élèves en difficulté
   - Télécharger des rapports (PDF, Excel)
7. **Communication** :
   - Envoyer des feedbacks personnalisés aux élèves
   - Consulter l'historique des tests de chaque élève

**C. Besoins du Directeur**

1. **Authentification** : Se connecter avec droits étendus
2. **Vue d'ensemble multi-classes** :
   - Consulter les statistiques de toutes les classes de l'école
   - Comparer les performances entre classes
   - Identifier les classes/enseignants nécessitant un soutien
3. **Rapports et analytics** :
   - Générer des rapports consolidés
   - Visualiser les tendances (progression globale)
   - Exporter les données pour analyse externe
4. **Gestion des enseignants** :
   - Ajouter/désactiver des comptes enseignants
   - Assigner des classes aux enseignants

**D. Besoins de l'Admin**

1. **Gestion des utilisateurs** : CRUD complet sur tous les comptes
2. **Configuration** : Paramètres système, thresholds IA, maintenance
3. **Monitoring** : Logs, performance, alertes système
4. **Sauvegarde** : Backup/restore base de données

### 3.2.3 Besoins Non-Fonctionnels

Les besoins non-fonctionnels définissent les contraintes qualitatives du système.

**Tableau 3.2 : Besoins Non-Fonctionnels**

| Catégorie | Besoin | Critère d'Acceptation |
|-----------|--------|----------------------|
| **Performance** | Temps de réponse API | Médiane < 200ms, P95 < 500ms |
| | Chargement pages | < 2 secondes |
| | Support utilisateurs | 1000 utilisateurs simultanés |
| **Disponibilité** | Uptime | > 99% (max 7h downtime/mois) |
| | Sauvegarde données | Backup quotidien automatique |
| **Sécurité** | Authentification | JWT avec expiration 15min |
| | Chiffrement | HTTPS obligatoire, TLS 1.2+ |
| | Protection données | Conformité RGPD (principes) |
| | Permissions | RBAC (4 rôles) |
| **Scalabilité** | Élèves | Jusqu'à 10 000 élèves |
| | Classes | Jusqu'à 200 classes |
| | Tests | 1000 tests simultanés |
| **Utilisabilité** | Interface élève | Intuitive (utilisable par enfant de 6 ans) |
| | Formation enseignant | < 2 heures pour maîtriser |
| | Accessibilité | WCAG 2.1 niveau AA |
| **Multilingue** | Langues | Arabe (RTL) + Français |
| | Changement | À la volée, sans redémarrage |
| **Compatibilité** | Navigateurs | Chrome, Firefox, Edge, Safari |
| | Appareils | PC, tablettes (iOS/Android) |
| | Résolution | Responsive 1024px - 1920px |
| **Maintenabilité** | Code | Couverture tests > 80% |
| | Documentation | API (Swagger), Code (JavaDoc/JSDoc) |
| | Architecture | Microservices découplés |

## 3.3 Spécifications des Modules Fonctionnels

### 3.3.1 Module d'Authentification et Gestion des Rôles

**Objectif** : Gérer l'accès sécurisé à la plateforme avec différents niveaux de permissions.

**Fonctionnalités clés** :
- Authentification via JWT (JSON Web Tokens)
- RBAC avec 4 rôles : ADMIN, DIRECTEUR, ENSEIGNANT, ELEVE
- Sessions avec expiration automatique (15 minutes)
- Refresh token pour renouvellement transparent
- Gestion des mots de passe (format spécifique : nom2025!)
- Déconnexion sécurisée (révocation token)

**Flux d'authentification** :
1. Utilisateur saisit login + mot de passe
2. Backend vérifie les credentials (User Service)
3. Si valides : génération JWT (contient userId, role, expiration)
4. JWT retourné au frontend et stocké (localStorage)
5. Chaque requête ultérieure inclut le JWT en header (Authorization: Bearer <token>)
6. Backend valide le JWT et autorise/refuse l'accès selon le rôle

### 3.3.2 Module de Tests de Positionnement TARL

**Objectif** : Évaluer précisément le niveau réel de chaque élève sur les 6 axes du programme marocain.

**Structure d'un test** :
- **Nombre de questions** : 30 (5 par axe)
- **Axes couverts** : Numération, Calculs, Mesures, Géométrie, Gestion données, Résolution problèmes
- **Niveaux** : CE1 à CE6 (questions de difficulté progressive)
- **Types de questions** : QCM (4 choix), Texte à trous, Vrai/Faux, Association
- **Durée** : 45 minutes (chronométré)
- **Scoring** : 0-100 points (pondéré par axe)

**Logique de correction automatique** :
1. Élève soumet les réponses
2. Backend compare avec les bonnes réponses (stockées en BDD)
3. Calcul du score par axe : (nombre_bonnes_réponses_axe / 5) × 100
4. Calcul du score global : moyenne des 6 scores d'axes
5. Détermination du niveau TARL : mapping score → niveau
   - [0-40[ : Renforcement (niveau CE1-CE2)
   - [40-60[ : Standard (niveau CE3-CE4)
   - [60-80[ : Approfondissement (niveau CE5)
   - [80-100] : Excellence (niveau CE6)
6. Stockage des résultats avec timestamp

**Détail de stockage** :
- Table `assessments` : id, student_id, date, duration, global_score
- Table `assessment_results` : assessment_id, axis_id, score, level
- Table `assessment_answers` : assessment_id, question_id, answer_given, is_correct

### 3.3.3 Module IA de Formation de Groupes

**Objectif** : Former automatiquement des groupes homogènes d'élèves partageant des besoins similaires.

**Algorithme : K-Means Clustering Optimisé**

**Entrées** :
- Vecteur de features pour chaque élève (10 dimensions) :
  - Scores aux 6 axes (6 features)
  - Temps moyen par question (1 feature)
  - Taux d'erreurs par type de question QCM/Texte/VF (3 features)

**Processus** :
1. **Prétraitement** :
   - Normalisation des features (StandardScaler) : moyenne=0, écart-type=1
   - Élimination des valeurs aberrantes (outliers > 3σ)

2. **Détermination de k** (nombre de groupes) :
   - Méthode du coude (Elbow Method) : tester k=2 à k=6
   - Calculer inertie pour chaque k
   - Choisir k où la courbe "casse" (généralement k=3 ou k=4)
   - Par défaut : k=3 (Renforcement, Standard, Approfondissement)

3. **Application K-Means** :
   ```python
   from sklearn.cluster import KMeans
   
   kmeans = KMeans(
       n_clusters=3,
       init='k-means++',  # Initialisation intelligente
       n_init=20,          # 20 initialisations différentes
       max_iter=300,
       random_state=42
   )
   
   clusters = kmeans.fit_predict(features_normalized)
   ```

4. **Raffinement** :
   - Analyse des clusters : taille, centroïdes, variance intra-cluster
   - Si cluster trop petit (< 5 élèves) : fusion avec cluster le plus proche
   - Si cluster trop grand (> 40% de la classe) : subdivision

5. **Validation** :
   - Coefficient de silhouette : mesure de cohésion/séparation (objectif > 0.5)
   - Indice de Davies-Bouldin : mesure de séparation (objectif < 1.5)

**Sorties** :
- Attribution de chaque élève à un groupe (0, 1, ou 2)
- Profil de chaque groupe :
  - Centroïde (scores moyens par axe)
  - Forces (axes avec score > 70)
  - Lacunes (axes avec score < 50)
  - Liste des élèves
  - Niveau TARL moyen du groupe

### 3.3.4 Module de Recommandation Pédagogique

**Objectif** : Proposer automatiquement les contenus H5P les plus adaptés à chaque groupe TARL.

**Approche Hybride : Collaborative Filtering + Content-Based**

**A. Content-Based Filtering (60%)**

Principe : Matcher les caractéristiques du contenu avec les besoins du groupe.

```python
def content_based_score(content, group_profile):
    score = 0
    
    # 1. Pertinence des lacunes (40%)
    for lacune in group_profile.lacunes:
        if lacune.axis in content.axes_covered:
            if content.difficulty == lacune.level:
                score += 0.4
    
    # 2. Difficulté adaptée (30%)
    if abs(content.difficulty - group_profile.avg_level) <= 1:
        score += 0.3
    
    # 3. Variété des types (10%)
    if content.type not in group_profile.recent_content_types:
        score += 0.1
    
    return score * 0.6  # Pondération 60%
```

**B. Collaborative Filtering (40%)**

Principe : Recommander les contenus ayant réussi à des groupes similaires.

```python
def collaborative_score(content, group, historical_data):
    similar_groups = find_similar_groups(group, historical_data)
    
    success_rate = 0
    for similar_group in similar_groups:
        if content in similar_group.completed_contents:
            success_rate += similar_group.success_rate(content)
    
    avg_success = success_rate / len(similar_groups)
    return avg_success * 0.4  # Pondération 40%
```

**C. Score Final**

```python
final_score = content_based_score + collaborative_score
```

Les contenus sont triés par score décroissant et les 10 premiers sont recommandés.

**Métriques de validation** :
- **Précision** : % de contenus recommandés effectivement utilisés (objectif > 65%)
- **Couverture** : % du catalogue couvert par les recommandations (objectif > 70%)
- **Taux d'acceptation enseignants** : % de recommandations validées (objectif > 75%)

### 3.3.5 Module de Prédiction de Progression

**Objectif** : Prédire la probabilité qu'un élève progresse au niveau TARL supérieur.

**Algorithme : Random Forest Regressor/Classifier**

**Features (10 variables)** :
1. Score actuel (dernier test)
2. Score précédent (avant-dernier test)
3. Delta de progression (score_actuel - score_précédent)
4. Tendance (pente de régression linéaire sur les 3 derniers tests)
5. Niveau TARL actuel (encodé : 0=Renforcement, 1=Standard, 2=Approfondissement)
6. Nombre de tests passés (expérience)
7. Taux de participation aux exercices (%)
8. Temps hebdomadaire passé sur la plateforme (minutes)
9. Taux de complétion des exercices (%)
10. Nombre de badges obtenus

**Target** :
- Variable de classification : progressera au niveau supérieur dans 1 mois (OUI/NON)
- Variable de régression : score prédit dans 1 mois (0-100)

**Entraînement** :
```python
from sklearn.ensemble import RandomForestClassifier
from sklearn.model_selection import train_test_split

# Split données (80% train, 20% test)
X_train, X_test, y_train, y_test = train_test_split(
    features, target, test_size=0.2, random_state=42
)

# Entraînement
rf_model = RandomForestClassifier(
    n_estimators=100,      # 100 arbres
    max_depth=10,          # Profondeur max
    min_samples_split=20,  # Min samples pour split
    random_state=42
)

rf_model.fit(X_train, y_train)
```

**Prédiction** :
```python
proba_progression = rf_model.predict_proba(student_features)[:,1]
# Retourne probabilité entre 0 et 1

if proba_progression > 0.7:
    risque = "FAIBLE"  # Progresse bien
elif proba_progression > 0.4:
    risque = "MOYEN"   # Progression incertaine
else:
    risque = "ÉLEVÉ"   # Risque de stagnation
```

**Métriques de validation** :
- **Accuracy** : % de bonnes prédictions (objectif > 75%)
- **Precision / Recall** : Pour détecter les élèves en risque
- **AUC-ROC** : Capacité à distinguer progressants / non-progressants (objectif > 0.80)
- **RMSE** : Pour la prédiction de score (objectif < 10 points)

## 3.4 Modélisation UML

*Note : Les diagrammes UML complets sont fournis en tant que figures dans le rapport Word. Nous présentons ici une description textuelle structurée.*

### 3.4.1 Diagramme de Cas d'Utilisation Global

**Figure 3.1 : Diagramme de Cas d'Utilisation**

**Acteur : Élève**
- S'authentifier
- Consulter son dashboard
- Passer un test de positionnement
- Consulter ses résultats
- Faire des exercices recommandés
- Consulter ses badges et XP
- Modifier ses préférences (langue)

**Acteur : Enseignant**
- S'authentifier
- Gérer sa classe (créer, ajouter élèves)
- Créer/programmer un test
- Lancer un test
- Consulter les résultats de la classe
- Visualiser les groupes TARL (proposés par IA)
- Modifier les groupes
- Valider les groupes
- Consulter les contenus recommandés
- Assigner des contenus à un groupe
- Consulter la progression de la classe
- Générer des rapports
- Envoyer des feedbacks aux élèves

**Acteur : Directeur**
- S'authentifier
- Consulter les statistiques multi-classes
- Comparer les classes
- Générer des rapports consolidés
- Gérer les enseignants

**Acteur : Admin**
- S'authentifier
- Gérer tous les utilisateurs (CRUD)
- Configurer la plateforme
- Consulter les logs
- Effectuer des sauvegardes

**Acteur : Module IA** (système)
- Analyser les résultats de tests
- Former des groupes (clustering)
- Recommander des contenus
- Prédire la progression des élèves
- Générer des feedbacks personnalisés

**Relations** :
- <<include>> : "Consulter résultats" include "S'authentifier"
- <<extend>> : "Modifier groupes" extend "Visualiser groupes"

### 3.4.2 Diagramme de Classes (Métier)

**Figure 3.2 : Diagramme de Classes**

**Classe User** (abstraite)
- Attributs : id, firstName, lastName, email, password, role, createdAt
- Méthodes : authenticate(), logout(), changePassword()

**Classe Student** extends User
- Attributs : grade, className, totalXP, badges[], tarlLevel
- Méthodes : takeAssessment(), viewResults(), earnBadge()

**Classe Teacher** extends User
- Attributs : classes[], school
- Méthodes : createClass(), launchAssessment(), viewClassResults()

**Classe Director** extends User
- Attributs : school, managedTeachers[]
- Méthodes : viewSchoolStats(), compareClasses()

**Classe Admin** extends User
- Méthodes : manageUsers(), configureSystem()

**Classe Class**
- Attributs : id, name, grade, teacherId, students[], createdAt
- Méthodes : addStudent(), removeStudent(), getStats()

**Classe Assessment**
- Attributs : id, title, axes[], duration, questions[], createdBy, scheduledDate
- Méthodes : launch(), submit(), calculateScore()

**Classe Question**
- Attributs : id, text, type, axis, level, choices[], correctAnswer
- Méthodes : validate(answer)

**Classe AssessmentResult**
- Attributs : id, studentId, assessmentId, globalScore, axesScores{}, completedAt
- Méthodes : getScoreByAxis(), determineTarlLevel()

**Classe TarlGroup**
- Attributs : id, classId, name, level, students[], profile{lacunes[], forces[]}
- Méthodes : addStudent(), removeStudent(), getProfile()

**Classe Content**
- Attributs : id, title, type, axes[], difficulty, url, metadata
- Méthodes : assign(group), track()

**Classe Recommendation**
- Attributs : id, groupId, contents[], scores[], createdAt
- Méthodes : generate(), sort()

**Classe Prediction**
- Attributs : id, studentId, probabilityProgression, scorePredit, risque, createdAt
- Méthodes : calculate(), update()

**Relations** :
- Student --* Class (agrégation : une classe contient plusieurs élèves)
- Teacher --o Class (composition : un enseignant possède des classes)
- Assessment --o Question (composition : un test contient des questions)
- Student -- AssessmentResult (association : un élève a des résultats)
- Class -- TarlGroup (association : une classe a des groupes TARL)
- TarlGroup -- Recommendation (association : un groupe reçoit des recommandations)

### 3.4.3 Diagrammes de Séquence

**Figure 3.3 : Diagramme de Séquence - Passage d'un Test**

Acteurs : Élève, Frontend, API Gateway, Assessment Service, User Service, Database

1. Élève → Frontend : Cliquer "Passer le test"
2. Frontend → API Gateway : GET /api/assessments/{id} (avec JWT)
3. Gateway → User Service : Valider JWT
4. User Service → Gateway : JWT valide, userId, role
5. Gateway → Assessment Service : GET /assessments/{id}?userId={userId}
6. Assessment Service → Database : SELECT assessment, questions
7. Database → Assessment Service : Data
8. Assessment Service → Gateway : Assessment JSON
9. Gateway → Frontend : 200 OK, Assessment
10. Frontend → Élève : Afficher les questions
11. Élève → Frontend : Répondre aux 30 questions (durée : 45 min)
12. Frontend → API Gateway : POST /api/assessments/{id}/submit (body: answers[])
13. Gateway → Assessment Service : POST /submit
14. Assessment Service : Calculer scores par axe
15. Assessment Service → Database : INSERT INTO assessment_results
16. Database → Assessment Service : Confirmation
17. Assessment Service → AI Service (async) : POST /analyze-results (studentId, scores)
18. Assessment Service → Gateway : 201 Created, Result JSON
19. Gateway → Frontend : 200 OK, Results
20. Frontend → Élève : Afficher résultats + feedback

**Figure 3.4 : Diagramme de Séquence - Formation de Groupes IA**

Acteurs : Enseignant, Frontend, API Gateway, Assessment Service, AI Service, Database

1. Enseignant → Frontend : Cliquer "Générer groupes TARL"
2. Frontend → Gateway : POST /api/classes/{id}/generate-groups
3. Gateway → Assessment Service : POST /generate-groups?classId={id}
4. Assessment Service → Database : SELECT all students results WHERE class_id={id}
5. Database → Assessment Service : Students data (id, scores[], time, errors)
6. Assessment Service → AI Service : POST /cluster (body: students_features[])
7. AI Service : Prétraiter données (normalisation)
8. AI Service : Appliquer K-Means (k=3)
9. AI Service : Calculer métriques (silhouette, DBI)
10. AI Service : Générer profils de groupes
11. AI Service → Assessment Service : 200 OK, Groups JSON (assignments, profiles, metrics)
12. Assessment Service → Database : INSERT INTO tarl_groups
13. Database → Assessment Service : Confirmation
14. Assessment Service → Gateway : 200 OK, Groups
15. Gateway → Frontend : 200 OK, Groups JSON
16. Frontend → Enseignant : Afficher les 3 groupes (tableau, visualisation)

### 3.4.4 Diagramme d'Activité - Processus TARL Complet

**Figure 3.5 : Diagramme d'Activité**

**Phase 1 : Évaluation**
1. [Début] Enseignant crée un test
2. Enseignant lance le test pour la classe
3. **Parallèle** : Tous les élèves passent le test
4. Système corrige automatiquement
5. Calcul des scores par axe
6. Détermination du niveau TARL individuel
7. Stockage des résultats

**Phase 2 : Regroupement**
8. Enseignant demande formation de groupes
9. Module IA collecte toutes les données élèves
10. Prétraitement (normalisation)
11. Application K-Means clustering
12. Validation des clusters (silhouette > 0.5 ?)
   - OUI → Étape 13
   - NON → Retour étape 11 (ajuster k)
13. Génération des profils de groupes
14. Affichage des groupes à l'enseignant
15. Enseignant valide/modifie les groupes ?
   - Modification → Retour étape 14
   - Validation → Étape 16

**Phase 3 : Enseignement Adapté**
16. Système génère recommandations de contenus pour chaque groupe
17. Enseignant consulte les recommandations
18. Enseignant assigne des contenus aux groupes
19. **Parallèle** : Chaque groupe travaille sur ses contenus adaptés
20. Système suit la progression en temps réel

**Phase 4 : Réévaluation**
21. Après 3 semaines : nouveau test de positionnement
22. Retour étape 3 (correction, calcul scores)
23. Comparaison scores actuels vs précédents
24. Détection progressions (passage niveau supérieur ?)
25. Réaffectation aux groupes si progression
26. [Fin du cycle] → Retour étape 16 (nouveau cycle)

## 3.5 Conception Technique

### 3.5.1 Architecture 3-Tiers et Microservices

**Figure 3.6 : Architecture Microservices**

Notre architecture suit le pattern 3-tiers (Présentation, Logique Métier, Données) organisé en microservices découplés.

**Tier 1 : Présentation (Frontend)**
- **React Application** (Port 3000)
  - Composants UI : Dashboard, Tests, Groupes, Rapports
  - Gestion d'état : Redux Toolkit
  - Routing : React Router
  - UI Framework : Material UI (MUI)
  - Internationalisation : react-i18next (Arabe RTL / Français)
  - Communication : Axios HTTP Client
  
**Tier 2 : Logique Métier (Backend Microservices)**

1. **API Gateway** (Port 8080)
   - Rôle : Point d'entrée unique, routage, load balancing
   - Tech : Spring Cloud Gateway
   - Fonctions : Authentification JWT, Rate limiting, CORS

2. **Auth Service** (Port 8081)
   - Rôle : Authentification, gestion utilisateurs, RBAC
   - Tech : Spring Boot + Spring Security + JWT
   - Base de données : PostgreSQL (schema: auth_db)

3. **Assessment Service** (Port 8082)
   - Rôle : Gestion tests, correction, scoring, résultats
   - Tech : Spring Boot + JPA/Hibernate
   - Base de données : PostgreSQL (schema: assessment_db)

4. **AI Service** (Port 8083)
   - Rôle : Clustering, recommandation, prédiction, feedbacks
   - Tech : Python + FastAPI + Scikit-learn + Pandas
   - Base de données : PostgreSQL (schema: ai_db)

5. **Content Service** (Port 8084)
   - Rôle : Gestion contenus H5P, métadonnées, tracking
   - Tech : Spring Boot
   - Base de données : PostgreSQL (schema: content_db)

6. **Analytics Service** (Port 8085)
   - Rôle : Tableaux de bord, rapports, statistiques, cache
   - Tech : Spring Boot + Redis Cache
   - Base de données : PostgreSQL (schema: analytics_db) + Redis

**Tier 3 : Données**

- **PostgreSQL** : Base de données relationnelle principale (6 schemas séparés par service)
- **Redis** : Cache in-memory pour Analytics (sessions, stats temps réel)
- **Stockage objet** (S3-compatible) : Fichiers H5P, images, exports PDF

**Communication Inter-Services** :
- Synchrone : REST API (HTTP/JSON)
- Asynchrone (optionnel future) : Message Queue (RabbitMQ/Kafka)

**Avantages de cette architecture** :
- Déploiement indépendant de chaque service
- Scalabilité sélective (on scale uniquement AI Service si clustering intensif)
- Isolation des pannes (panne d'un service n'affecte pas les autres)
- Choix technologiques adaptés (Python pour IA, Java pour métier robuste)
- Équipes autonomes (une équipe par service)

### 3.5.2 Architecture du Module IA (Python/FastAPI)

**Figure 3.7 : Architecture Module IA**

Le module IA est structuré en 4 composants principaux :

**1. API Layer (FastAPI)**
- Endpoints REST :
  - POST /cluster : Formation de groupes
  - POST /recommend : Recommandations de contenus
  - POST /predict : Prédiction de progression
  - POST /feedback : Génération de feedbacks

**2. ML Pipeline Layer**
- **Preprocessing Module** :
  - Nettoyage des données (outliers, valeurs manquantes)
  - Normalisation (StandardScaler)
  - Feature engineering (calcul tendances, deltas)
  
- **Clustering Module** :
  - K-Means implementation
  - Elbow method (détermination k optimal)
  - Validation (silhouette, DBI)
  
- **Recommendation Module** :
  - Content-based filtering
  - Collaborative filtering
  - Hybrid scoring
  
- **Prediction Module** :
  - Random Forest training
  - Cross-validation
  - Feature importance

**3. Models Storage Layer**
- Modèles sérialisés (pickle/joblib)
- Versioning des modèles
- Métriques de validation stockées

**4. Database Access Layer**
- SQLAlchemy ORM pour accès PostgreSQL
- Lecture : données élèves, historiques
- Écriture : résultats IA, métriques

**Workflow Clustering** :
```
Requête FastAPI
  ↓
Extraction données BDD (SQLAlchemy)
  ↓
Preprocessing (normalisation)
  ↓
K-Means clustering (scikit-learn)
  ↓
Validation (silhouette, DBI)
  ↓
Génération profils groupes
  ↓
Stockage BDD
  ↓
Réponse JSON
```

### 3.5.3 Schéma de Flux de Communication

**Flux typique : Élève passe un test**

```
Élève (Browser)
  ↓ HTTPS
Frontend React (localhost:3000)
  ↓ HTTP + JWT
API Gateway (localhost:8080)
  ↓ JWT Validation
Auth Service (localhost:8081) → PostgreSQL (auth_db)
  ↓ JWT OK
Assessment Service (localhost:8082)
  ↓ Get Questions
PostgreSQL (assessment_db)
  ↓ Return Questions
Frontend (affiche test)
  ↓ Submit Answers
Assessment Service (correction)
  ↓ Store Results
PostgreSQL (assessment_db)
  ↓ Async Call
AI Service (localhost:8083) → Analyse
  ↓
Frontend (affiche résultats + feedback)
```

## 3.6 Modèle de Données

### 3.6.1 MCD et MLD PostgreSQL

**Figure 3.8 : Schéma Base de Données (Extrait Simplifié)**

**Schema : auth_db**

**Table : users**
| Colonne | Type | Contrainte |
|---------|------|------------|
| id | SERIAL | PRIMARY KEY |
| first_name | VARCHAR(50) | NOT NULL |
| last_name | VARCHAR(50) | NOT NULL |
| email | VARCHAR(100) | UNIQUE NOT NULL |
| password | VARCHAR(255) | NOT NULL |
| role | ENUM('ADMIN','DIRECTOR','TEACHER','STUDENT') | NOT NULL |
| created_at | TIMESTAMP | DEFAULT NOW() |

**Schema : assessment_db**

**Table : classes**
| Colonne | Type | Contrainte |
|---------|------|------------|
| id | SERIAL | PRIMARY KEY |
| name | VARCHAR(100) | NOT NULL |
| grade | VARCHAR(10) | NOT NULL |
| teacher_id | INT | FOREIGN KEY → users(id) |
| created_at | TIMESTAMP | DEFAULT NOW() |

**Table : assessments**
| Colonne | Type | Contrainte |
|---------|------|------------|
| id | SERIAL | PRIMARY KEY |
| title | VARCHAR(200) | NOT NULL |
| duration | INT | NOT NULL (minutes) |
| created_by | INT | FOREIGN KEY → users(id) |
| scheduled_date | TIMESTAMP | NULL |
| created_at | TIMESTAMP | DEFAULT NOW() |

**Table : questions**
| Colonne | Type | Contrainte |
|---------|------|------------|
| id | SERIAL | PRIMARY KEY |
| text | TEXT | NOT NULL |
| type | ENUM('QCM','TEXT','TF','ASSOC') | NOT NULL |
| axis | ENUM('NUM','CALC','MES','GEO','DATA','PROB') | NOT NULL |
| level | INT | CHECK (level BETWEEN 1 AND 6) |
| choices | JSONB | NULL (pour QCM) |
| correct_answer | TEXT | NOT NULL |

**Table : assessment_questions** (table de liaison)
| Colonne | Type | Contrainte |
|---------|------|------------|
| assessment_id | INT | FOREIGN KEY → assessments(id) |
| question_id | INT | FOREIGN KEY → questions(id) |
| order | INT | NOT NULL |

**Table : assessment_results**
| Colonne | Type | Contrainte |
|---------|------|------------|
| id | SERIAL | PRIMARY KEY |
| student_id | INT | FOREIGN KEY → users(id) |
| assessment_id | INT | FOREIGN KEY → assessments(id) |
| global_score | DECIMAL(5,2) | CHECK (0 <= score <= 100) |
| axes_scores | JSONB | NOT NULL |
| tarl_level | VARCHAR(20) | NOT NULL |
| completed_at | TIMESTAMP | DEFAULT NOW() |

**Table : tarl_groups**
| Colonne | Type | Contrainte |
|---------|------|------------|
| id | SERIAL | PRIMARY KEY |
| class_id | INT | FOREIGN KEY → classes(id) |
| name | VARCHAR(100) | NOT NULL |
| level | VARCHAR(50) | NOT NULL |
| profile | JSONB | NOT NULL |
| created_at | TIMESTAMP | DEFAULT NOW() |

**Table : group_students** (table de liaison)
| Colonne | Type | Contrainte |
|---------|------|------------|
| group_id | INT | FOREIGN KEY → tarl_groups(id) |
| student_id | INT | FOREIGN KEY → users(id) |

### 3.6.2 Dictionnaire de Données (Extrait)

**Entité : USER**
- **id** : Identifiant unique (clé primaire, auto-incrémenté)
- **first_name** : Prénom de l'utilisateur (chaîne 50 car max)
- **last_name** : Nom de famille (chaîne 50 car max)
- **email** : Adresse email (unique, utilisée pour connexion alternative)
- **password** : Mot de passe (stocké en PlainText pour phase pilote - BCrypt en production)
- **role** : Rôle de l'utilisateur (ADMIN / DIRECTOR / TEACHER / STUDENT)
- **created_at** : Date de création du compte

**Entité : ASSESSMENT_RESULT**
- **axes_scores** : JSON avec structure : `{"NUM": 80, "CALC": 60, "MES": 70, "GEO": 55, "DATA": 75, "PROB": 65}`
- **tarl_level** : Niveau déterminé ("Renforcement" / "Standard" / "Approfondissement" / "Excellence")

**Entité : TARL_GROUP**
- **profile** : JSON avec structure :
```json
{
  "centroid": {"NUM": 75, "CALC": 68, ...},
  "lacunes": ["CALC", "GEO"],
  "forces": ["NUM", "DATA"],
  "avg_score": 70.5,
  "silhouette": 0.62
}
```

## 3.7 Conception des Algorithmes IA

### 3.7.1 Algorithme de Clustering K-Means (Pseudo-code)

```
FONCTION cluster_students(students_data, k=3):
    // Étape 1 : Extraction features
    features = []
    POUR CHAQUE student DANS students_data:
        vector = [
            student.scores.NUM,
            student.scores.CALC,
            student.scores.MES,
            student.scores.GEO,
            student.scores.DATA,
            student.scores.PROB,
            student.avg_time_per_question,
            student.error_rate_QCM,
            student.error_rate_TEXT,
            student.error_rate_TF
        ]
        features.append(vector)
    
    // Étape 2 : Normalisation
    scaler = StandardScaler()
    features_normalized = scaler.fit_transform(features)
    
    // Étape 3 : Détermination k optimal (Elbow Method)
    SI k == AUTO:
        inertias = []
        POUR k_test DE 2 À 6:
            kmeans_test = KMeans(n_clusters=k_test)
            kmeans_test.fit(features_normalized)
            inertias.append(kmeans_test.inertia_)
        k = trouver_coude(inertias)  // Généralement k=3
    
    // Étape 4 : Application K-Means
    kmeans = KMeans(
        n_clusters=k,
        init='k-means++',
        n_init=20,
        max_iter=300
    )
    clusters = kmeans.fit_predict(features_normalized)
    
    // Étape 5 : Validation
    silhouette = calcul_silhouette(features_normalized, clusters)
    SI silhouette < 0.5:
        RENVOYER erreur "Clustering de mauvaise qualité"
    
    // Étape 6 : Génération profils
    groups = []
    POUR i DE 0 À k-1:
        students_in_group = students WHERE clusters[index] == i
        
        profile = {
            "centroid": moyenne(features[students_in_group]),
            "lacunes": axes WHERE centroid[axe] < 50,
            "forces": axes WHERE centroid[axe] >= 70,
            "students": students_in_group,
            "avg_score": moyenne(scores[students_in_group]),
            "size": len(students_in_group)
        }
        
        groups.append(profile)
    
    // Étape 7 : Nommage groupes
    groups = trier(groups, par="avg_score")
    groups[0].name = "Renforcement"
    groups[1].name = "Standard"
    groups[2].name = "Approfondissement"
    
    RENVOYER {
        "groups": groups,
        "metrics": {
            "silhouette": silhouette,
            "k": k
        }
    }
FIN FONCTION
```

### 3.7.2 Système de Recommandation (Pseudo-code)

```
FONCTION recommend_contents(group_profile, all_contents, historical_data):
    recommendations = []
    
    POUR CHAQUE content DANS all_contents:
        // Content-Based Score
        cb_score = 0
        
        // Pertinence lacunes (40%)
        POUR CHAQUE lacune DANS group_profile.lacunes:
            SI lacune DANS content.axes_covered:
                SI |content.difficulty - lacune.level| <= 1:
                    cb_score += 0.4
        
        // Difficulté adaptée (30%)
        SI |content.difficulty - group_profile.avg_level| <= 1:
            cb_score += 0.3
        
        // Nouveauté (10%)
        SI content.type PAS DANS group_profile.recent_types:
            cb_score += 0.1
        
        // Collaborative Filtering Score
        cf_score = 0
        similar_groups = trouver_groupes_similaires(group_profile, historical_data)
        
        SI len(similar_groups) > 0:
            success_sum = 0
            POUR CHAQUE similar_group DANS similar_groups:
                SI content DANS similar_group.completed_contents:
                    success_sum += similar_group.success_rate(content)
            cf_score = success_sum / len(similar_groups)
        
        // Score final
        final_score = (cb_score * 0.6) + (cf_score * 0.4)
        
        recommendations.append({
            "content": content,
            "score": final_score,
            "reason": generer_justification(cb_score, cf_score, lacunes)
        })
    
    // Tri et sélection top 10
    recommendations = trier(recommendations, par="score", desc=VRAI)
    top_10 = recommendations[0:10]
    
    RENVOYER top_10
FIN FONCTION
```

### 3.7.3 Modèle de Prédiction (Pseudo-code)

```
FONCTION predict_progression(student_history, model):
    // Extraction features
    features = extraire_features(student_history)
    // features = [score_actuel, score_precedent, delta, tendance, 
    //             tarl_level, nb_tests, taux_participation, 
    //             temps_hebdo, taux_completion, nb_badges]
    
    // Prédiction
    proba_progression = model.predict_proba([features])[0][1]
    score_predit = model_regression.predict([features])[0]
    
    // Détermination risque
    SI proba_progression > 0.7:
        risque = "FAIBLE"
        message = "Progresse bien, passage niveau supérieur probable"
    SINON SI proba_progression > 0.4:
        risque = "MOYEN"
        message = "Progression incertaine, nécessite suivi"
    SINON:
        risque = "ÉLEVÉ"
        message = "Risque de stagnation, intervention recommandée"
    
    // Identification facteurs clés
    feature_importance = model.feature_importances_
    top_factors = trier(zip(feature_names, feature_importance), desc=VRAI)[0:3]
    
    RENVOYER {
        "probabilite_progression": proba_progression,
        "score_predit_1_mois": score_predit,
        "risque": risque,
        "message": message,
        "facteurs_cles": top_factors,
        "confiance": calcul_confiance(model, features)
    }
FIN FONCTION
```

## 3.8 Conclusion du Chapitre

Ce chapitre a présenté l'analyse fonctionnelle et la conception complète de la plateforme TARL intelligente. Nous avons traduit les besoins pédagogiques identifiés au Chapitre 1 en spécifications techniques opérationnelles.

**Synthèse des Apports**

L'analyse des besoins a permis d'identifier précisément les 4 acteurs principaux (Élève, Enseignant, Directeur, Admin) et leurs besoins fonctionnels et non-fonctionnels. Les spécifications des modules fonctionnels détaillent les 5 composants clés : authentification/RBAC, tests de positionnement, formation de groupes IA, recommandation de contenus, et prédiction de progression.

La modélisation UML fournit une vision structurée du système à travers 4 perspectives complémentaires : les cas d'utilisation (interactions utilisateur-système), les classes (structure du domaine métier), les séquences (déroulement temporel des opérations), et les activités (processus métier complet TARL).

L'architecture technique retenue, basée sur le pattern microservices 3-tiers, offre scalabilité, résilience et flexibilité technologique. Les 6 microservices (Gateway, Auth, Assessment, AI, Content, Analytics) communiquent via API REST, chacun avec sa base PostgreSQL dédiée.

Le modèle de données PostgreSQL, organisé en 6 schémas indépendants, garantit l'isolation des données par service tout en permettant les jointures nécessaires. Les contraintes d'intégrité (clés étrangères, CHECK, UNIQUE) assurent la cohérence des données.

Enfin, la conception détaillée des algorithmes IA (K-Means clustering, recommandation hybride, Random Forest prédiction) fournit les pseudo-codes nécessaires à l'implémentation, avec les métriques de validation associées.

**Transition vers le Chapitre 4**

La phase de conception étant achevée, le chapitre suivant détaillera la réalisation et l'implémentation concrète de la plateforme. Nous y présenterons l'environnement de développement, l'implémentation du backend (Spring Boot), du frontend (React/TypeScript), et du module IA (Python/FastAPI). Nous décrirons également les tests réalisés, le déploiement cloud, et dresserons un bilan du projet avec les perspectives d'évolution.

---

**Mots-clés** : Analyse Besoins, UML, Cas d'Utilisation, Diagramme Classes, Diagramme Séquence, Microservices, PostgreSQL, K-Means, Recommandation Hybride, Random Forest, API REST, Architecture 3-Tiers.

---

