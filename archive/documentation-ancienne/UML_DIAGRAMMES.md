# DIAGRAMMES UML - PLATEFORME TARL

## 📊 Table des Matières
1. Diagramme de Cas d'Utilisation Global
2. Diagrammes de Cas d'Utilisation par Acteur
3. Diagramme de Classes
4. Diagrammes de Séquence
5. Diagramme d'Activité
6. Diagramme de Déploiement

---

## 1. DIAGRAMME DE CAS D'UTILISATION GLOBAL

```plantuml
@startuml
left to right direction
skinparam packageStyle rectangle

actor Administrateur as admin
actor Directeur as dir
actor Enseignant as ens
actor Eleve as eleve
actor "Système IA" as ia

rectangle "Plateforme TARL" {
  
  package "Gestion Utilisateurs" {
    usecase "Créer établissement" as UC1
    usecase "Gérer utilisateurs" as UC2
    usecase "S'authentifier" as UC3
    usecase "Modifier profil" as UC4
  }
  
  package "Gestion Classes" {
    usecase "Créer classe" as UC5
    usecase "Affecter enseignant" as UC6
    usecase "Inscrire élèves" as UC7
  }
  
  package "Tests de Positionnement" {
    usecase "Créer test" as UC8
    usecase "Programmer test" as UC9
    usecase "Passer test" as UC10
    usecase "Corriger automatiquement" as UC11
    usecase "Consulter résultats" as UC12
  }
  
  package "Groupes TARL" {
    usecase "Analyser résultats IA" as UC13
    usecase "Former groupes" as UC14
    usecase "Valider groupes" as UC15
    usecase "Modifier groupes" as UC16
  }
  
  package "Contenu Pédagogique" {
    usecase "Créer contenu H5P" as UC17
    usecase "Recommander contenu" as UC18
    usecase "Assigner exercices" as UC19
    usecase "Faire exercices" as UC20
  }
  
  package "Suivi et Analytics" {
    usecase "Consulter dashboard" as UC21
    usecase "Générer rapports" as UC22
    usecase "Détecter alertes" as UC23
    usecase "Prédire progression" as UC24
  }
  
  package "Gamification" {
    usecase "Gagner XP/Badges" as UC25
    usecase "Voir progression" as UC26
    usecase "Relever défis" as UC27
  }
}

' Relations Administrateur
admin --> UC1
admin --> UC2
admin --> UC8
admin --> UC17
admin --> UC21
admin --> UC22

' Relations Directeur
dir --> UC3
dir --> UC5
dir --> UC6
dir --> UC7
dir --> UC21
dir --> UC22

' Relations Enseignant
ens --> UC3
ens --> UC9
ens --> UC12
ens --> UC15
ens --> UC16
ens --> UC17
ens --> UC18
ens --> UC19
ens --> UC21
ens --> UC23

' Relations Élève
eleve --> UC3
eleve --> UC10
eleve --> UC20
eleve --> UC25
eleve --> UC26
eleve --> UC27

' Relations Système IA
ia --> UC11
ia --> UC13
ia --> UC14
ia --> UC18
ia --> UC23
ia --> UC24

' Includes et Extends
UC10 ..> UC3 : <<include>>
UC9 ..> UC8 : <<include>>
UC14 ..> UC13 : <<include>>
UC18 ..> UC13 : <<include>>
UC23 ..> UC24 : <<include>>

@enduml
```

---

## 2. DIAGRAMME DE CAS D'UTILISATION - ÉLÈVE

```plantuml
@startuml
left to right direction

actor Eleve as eleve
actor "Système IA" as ia

rectangle "Espace Élève" {
  
  usecase "S'authentifier" as login
  usecase "Choisir langue (AR/FR)" as lang
  usecase "Consulter tableau de bord" as dashboard
  
  package "Tests" {
    usecase "Voir tests disponibles" as voirTests
    usecase "Passer test de positionnement" as passerTest
    usecase "Répondre aux questions H5P" as repondre
    usecase "Soumettre test" as soumettre
    usecase "Consulter résultats" as voirResultats
  }
  
  package "Exercices" {
    usecase "Voir exercices recommandés" as voirReco
    usecase "Voir exercices assignés" as voirAssignes
    usecase "Choisir exercice libre" as choisirLibre
    usecase "Faire exercice" as faireExo
    usecase "Recevoir feedback" as feedback
  }
  
  package "Progression" {
    usecase "Voir profil compétences" as voirProfil
    usecase "Consulter historique" as historique
    usecase "Voir badges obtenus" as badges
    usecase "Suivre progression TARL" as progression
  }
  
  package "Gamification" {
    usecase "Gagner points XP" as gagnerXP
    usecase "Débloquer badge" as debloquerBadge
    usecase "Relever défi" as defi
    usecase "Monter de niveau" as monterNiveau
  }
}

' Relations
eleve --> login
eleve --> lang
eleve --> dashboard
eleve --> voirTests
eleve --> passerTest
eleve --> voirReco
eleve --> voirAssignes
eleve --> choisirLibre
eleve --> voirProfil
eleve --> historique
eleve --> badges
eleve --> defi

' Système IA
ia --> voirReco : génère
ia --> feedback : génère
ia --> debloquerBadge : valide

' Dépendances
passerTest ..> repondre : <<include>>
repondre ..> soumettre : <<include>>
soumettre ..> voirResultats : <<include>>

faireExo ..> feedback : <<include>>
faireExo ..> gagnerXP : <<include>>

gagnerXP ..> debloquerBadge : <<extend>>
debloquerBadge ..> monterNiveau : <<extend>>

@enduml
```

---

## 3. DIAGRAMME DE CAS D'UTILISATION - ENSEIGNANT

```plantuml
@startuml
left to right direction

actor Enseignant as ens
actor "Système IA" as ia

rectangle "Espace Enseignant" {
  
  usecase "S'authentifier" as login
  
  package "Gestion Tests" {
    usecase "Créer test personnalisé" as creerTest
    usecase "Sélectionner questions" as selectQ
    usecase "Programmer test" as progTest
    usecase "Lancer test en classe" as lancerTest
    usecase "Suivre progression temps réel" as suivreTest
    usecase "Consulter résultats classe" as voirResultats
    usecase "Analyser par axe" as analyser
  }
  
  package "Groupes TARL" {
    usecase "Demander analyse IA" as demanderIA
    usecase "Consulter groupes proposés" as voirGroupes
    usecase "Valider groupes" as validerGroupes
    usecase "Modifier manuellement" as modifierGroupes
    usecase "Définir objectifs groupe" as objectifs
  }
  
  package "Contenu Pédagogique" {
    usecase "Consulter recommandations IA" as voirReco
    usecase "Accepter/Rejeter recommandation" as validerReco
    usecase "Créer activité H5P" as creerActivite
    usecase "Modifier contenu" as modifierContenu
    usecase "Assigner à groupe" as assignerGroupe
    usecase "Assigner à élève" as assignerEleve
    usecase "Programmer session" as programmerSession
  }
  
  package "Suivi Individuel" {
    usecase "Consulter fiche élève" as ficheEleve
    usecase "Voir évolution temporelle" as evolution
    usecase "Identifier patterns erreurs" as patterns
    usecase "Ajouter annotation" as annoter
    usecase "Envoyer message" as message
  }
  
  package "Analytics" {
    usecase "Consulter dashboard classe" as dashboardClasse
    usecase "Comparer groupes" as comparer
    usecase "Recevoir alertes" as alertes
    usecase "Générer rapport parents" as rapportParents
    usecase "Exporter données" as exporter
  }
}

' Relations Enseignant
ens --> login
ens --> creerTest
ens --> progTest
ens --> lancerTest
ens --> voirResultats
ens --> voirGroupes
ens --> validerGroupes
ens --> modifierGroupes
ens --> voirReco
ens --> creerActivite
ens --> assignerGroupe
ens --> ficheEleve
ens --> dashboardClasse
ens --> alertes

' Système IA
ia --> demanderIA : exécute
ia --> voirReco : génère
ia --> patterns : détecte
ia --> alertes : génère

' Dépendances
creerTest ..> selectQ : <<include>>
progTest ..> lancerTest : <<include>>
lancerTest ..> suivreTest : <<include>>

demanderIA ..> voirGroupes : <<include>>
voirGroupes ..> validerGroupes : <<include>>
validerGroupes ..> objectifs : <<include>>

creerActivite ..> assignerGroupe : <<extend>>
creerActivite ..> assignerEleve : <<extend>>

ficheEleve ..> evolution : <<include>>
ficheEleve ..> patterns : <<include>>
ficheEleve ..> annoter : <<extend>>

@enduml
```

---

## 4. DIAGRAMME DE CLASSES - MODÈLE MÉTIER

```plantuml
@startuml
skinparam classAttributeIconSize 0

' Énumérations
enum Role {
  ADMIN
  DIRECTEUR
  ENSEIGNANT
  ELEVE
}

enum NiveauScolaire {
  CE1
  CE2
  CE3
  CE4
  CE5
  CE6
}

enum NiveauTARL {
  DEBUTANT
  INTERMEDIAIRE
  AVANCE
  EXCELLENT
}

enum AxeCompetence {
  NUMERATION
  CALCUL
  MESURES
  GEOMETRIE
  DONNEES
  PROBLEMES
}

enum Difficulte {
  FACILE
  MOYEN
  DIFFICILE
}

enum StatutTest {
  BROUILLON
  ACTIF
  TERMINE
}

' Classes principales
class User {
  - id: Long
  - username: String
  - password: String
  - firstName: String
  - lastName: String
  - email: String
  - role: Role
  - langue: String
  - createdAt: DateTime
  - lastLogin: DateTime
  --
  + authenticate(): Boolean
  + changePassword(String): void
  + updateProfile(): void
}

class Etablissement {
  - id: Long
  - nom: String
  - ville: String
  - region: String
  - adresse: String
  - telephone: String
  - dateCreation: DateTime
  --
  + addClasse(Classe): void
  + getStatistiques(): Map
}

class Classe {
  - id: Long
  - niveau: NiveauScolaire
  - section: String
  - annee: String
  - effectif: Integer
  --
  + addEleve(Eleve): void
  + removeEleve(Eleve): void
  + getScoreMoyen(): Float
}

class Eleve {
  - dateNaissance: Date
  - niveauTARL: NiveauTARL
  - pointsXP: Integer
  - niveauGamification: Integer
  --
  + passerTest(TestPositionnement): ResultatTest
  + faireExercice(ContenuPedagogique): ResultatExercice
  + gagnerXP(Integer): void
  + debloquerBadge(Badge): void
}

class Enseignant {
  - specialite: String
  - anciennete: Integer
  --
  + creerTest(): TestPositionnement
  + assignerExercice(ContenuPedagogique, Eleve): void
  + validerGroupes(List<GroupeTARL>): void
}

class Directeur {
  --
  + creerClasse(Classe): void
  + affecterEnseignant(Enseignant, Classe): void
  + genererRapportEcole(): Rapport
}

class Administrateur {
  --
  + creerEtablissement(Etablissement): void
  + gererBanqueQuestions(): void
  + configurerParametresIA(): void
}

class TestPositionnement {
  - id: Long
  - titre: String
  - description: String
  - dateOuverture: DateTime
  - dateFermeture: DateTime
  - dureeMinutes: Integer
  - statut: StatutTest
  - nombreQuestions: Integer
  --
  + addQuestion(Question): void
  + lancer(): void
  + terminer(): void
  + getStatistiques(): Map
}

class Question {
  - id: Long
  - enonce: String
  - axeCompetence: AxeCompetence
  - niveauScolaire: NiveauScolaire
  - niveauTARL: NiveauTARL
  - difficulte: Difficulte
  - typeH5P: String
  - contenuH5P: JSON
  - bonneReponse: JSON
  - points: Integer
  - tempsEstime: Integer
  --
  + evaluerReponse(JSON): Boolean
  + getExplication(): String
}

class ResultatTest {
  - id: Long
  - dateDebut: DateTime
  - dateFin: DateTime
  - scoreTotal: Float
  - scoreNumeration: Float
  - scoreCalcul: Float
  - scoreMesures: Float
  - scoreGeometrie: Float
  - scoreDonnees: Float
  - scoreProblemes: Float
  - niveauTARLObtenu: NiveauTARL
  --
  + calculerScore(): Float
  + determinerNiveauTARL(): NiveauTARL
  + genererFeedback(): String
}

class ReponseEleve {
  - id: Long
  - reponseEleve: JSON
  - estCorrecte: Boolean
  - tempsReponse: Integer
  - pointsObtenus: Float
  - tentatives: Integer
  --
  + evaluer(): Boolean
  + analyserErreur(): String
}

class GroupeTARL {
  - id: Long
  - nom: String
  - niveauTARL: NiveauTARL
  - dateCreation: DateTime
  - algorithme: String
  - centroide: JSON
  - scoreHomogeneite: Float
  --
  + addEleve(Eleve): void
  + removeEleve(Eleve): void
  + calculerCentroide(): JSON
  + evaluerHomogeneite(): Float
}

class ContenuPedagogique {
  - id: Long
  - titre: String
  - description: String
  - typeContenu: String
  - axeCompetence: AxeCompetence
  - niveauTARL: NiveauTARL
  - difficulte: Difficulte
  - contenuH5P: JSON
  - dureeEstimee: Integer
  - objetifsPedagogiques: String
  - motsClefs: String[]
  --
  + editer(): void
  + dupliquer(): ContenuPedagogique
  + valider(): Boolean
}

class Recommandation {
  - id: Long
  - scoreRecommandation: Float
  - explication: String
  - algorithme: String
  - dateGeneration: DateTime
  - statutEnseignant: String
  --
  + accepter(): void
  + rejeter(): void
  + modifier(): void
}

class Badge {
  - id: Long
  - nom: String
  - description: String
  - icone: String
  - categorie: String
  - niveau: String
  - pointsXPRequis: Integer
  - conditionObtention: String
  --
  + verifierCondition(Eleve): Boolean
}

class Alerte {
  - id: Long
  - typeAlerte: String
  - niveau: String
  - message: String
  - dateCreation: DateTime
  - estLue: Boolean
  --
  + marquerCommeLue(): void
  + genererAction(): String
}

' Relations
User <|-- Eleve
User <|-- Enseignant
User <|-- Directeur
User <|-- Administrateur

Etablissement "1" -- "1" Directeur : dirigé par
Etablissement "1" *-- "many" Classe : contient

Classe "1" -- "1" Enseignant : enseignée par
Classe "1" *-- "many" Eleve : contient
Classe "1" *-- "0..many" GroupeTARL : a

GroupeTARL "0..1" o-- "many" Eleve : regroupe
GroupeTARL "1" -- "many" Recommandation : reçoit

TestPositionnement "1" *-- "many" Question : contient
TestPositionnement "1" -- "1" Classe : destiné à
TestPositionnement "1" -- "1" Enseignant : créé par
TestPositionnement "1" -- "many" ResultatTest : génère

ResultatTest "1" -- "1" Eleve : passé par
ResultatTest "1" *-- "many" ReponseEleve : contient

ReponseEleve "1" -- "1" Question : répond à

ContenuPedagogique "1" -- "1" Enseignant : créé par
ContenuPedagogique "1" -- "many" Recommandation : fait l'objet de

Eleve "many" -- "many" Badge : obtient
Eleve "many" -- "many" ContenuPedagogique : effectue

Enseignant "1" -- "many" Alerte : reçoit
Directeur "1" -- "many" Alerte : reçoit

@enduml
```

---

## 5. DIAGRAMME DE SÉQUENCE - PASSER UN TEST

```plantuml
@startuml
actor Eleve
participant "Interface Web" as UI
participant "Backend API" as API
participant "Test Service" as TS
participant "Question Service" as QS
participant "Database" as DB
participant "IA Module" as IA
participant "H5P Player" as H5P

Eleve -> UI : Se connecter
UI -> API : POST /auth/login
API -> DB : Vérifier credentials
DB --> API : User + Token JWT
API --> UI : Token JWT + User Info
UI --> Eleve : Dashboard affiché

Eleve -> UI : Cliquer "Passer Test"
UI -> API : GET /tests/available
API -> TS : getAvailableTests(eleveId)
TS -> DB : SELECT tests WHERE...
DB --> TS : List<Test>
TS --> API : Tests disponibles
API --> UI : Tests JSON
UI --> Eleve : Liste des tests

Eleve -> UI : Sélectionner test
UI -> API : POST /tests/{testId}/start
API -> TS : startTest(testId, eleveId)
TS -> DB : INSERT ResultatTest
DB --> TS : ResultatTest.id
TS -> QS : getQuestionsForTest(testId)
QS -> DB : SELECT questions...
DB --> QS : List<Question>
QS --> TS : Questions adaptées
TS --> API : Test Session + Questions
API --> UI : Questions JSON
UI -> H5P : Charger contenu H5P
H5P --> UI : Rendu interactif
UI --> Eleve : Affichage questions

loop Pour chaque question
    Eleve -> UI : Répondre à question
    UI -> API : POST /tests/sessions/{id}/answer
    API -> TS : saveAnswer(questionId, reponse)
    TS -> DB : INSERT ReponseEleve
    DB --> TS : Confirmation
    TS --> API : Réponse sauvegardée
    API --> UI : Confirmation + Question suivante
end

Eleve -> UI : Soumettre test
UI -> API : POST /tests/sessions/{id}/submit
API -> TS : submitTest(sessionId)
TS -> DB : SELECT toutes réponses
DB --> TS : List<ReponseEleve>

TS -> TS : Calculer scores par axe
TS -> TS : Calculer score total

TS -> DB : UPDATE ResultatTest
DB --> TS : Confirmation

API -> IA : POST /analyze/result
note right
  {
    "resultatId": 123,
    "scores": {...},
    "reponses": [...]
  }
end note

IA -> IA : Analyser patterns d'erreurs
IA -> IA : Déterminer niveau TARL
IA -> IA : Générer feedback personnalisé
IA --> API : Analyse + Niveau TARL + Feedback

API -> TS : updateWithIAAnalysis(...)
TS -> DB : UPDATE ResultatTest
DB --> TS : Confirmation

TS --> API : Résultat complet
API --> UI : Résultat JSON + Feedback
UI --> Eleve : Affichage résultats + Badge

alt Si nouveau niveau TARL atteint
    UI -> Eleve : Animation + Badge débloqué
    Eleve -> UI : Voir nouveau badge
end

@enduml
```

---

## 6. DIAGRAMME DE SÉQUENCE - FORMATION DES GROUPES TARL

```plantuml
@startuml
actor Enseignant
participant "Interface Web" as UI
participant "Backend API" as API
participant "Group Service" as GS
participant "Database" as DB
participant "IA Module" as IA
participant "ML Engine" as ML

Enseignant -> UI : Accéder "Mes Groupes"
UI -> API : GET /classes/{classeId}/groups
API -> GS : getCurrentGroups(classeId)
GS -> DB : SELECT groupes WHERE classe=...
DB --> GS : List<GroupeTARL> (peut être vide)
GS --> API : Groupes actuels
API --> UI : Groupes JSON
UI --> Enseignant : Affichage groupes

Enseignant -> UI : Cliquer "Relancer Analyse IA"
UI --> Enseignant : Confirmation requise
Enseignant -> UI : Confirmer

UI -> API : POST /classes/{classeId}/analyze
API -> GS : requestIAAnalysis(classeId)

GS -> DB : SELECT ResultatTest WHERE classe=...
DB --> GS : List<ResultatTest>

GS -> GS : Préparer données pour IA
note right
  Extraire features:
  - Scores par axe
  - Temps de réponse
  - Patterns d'erreurs
end note

API -> IA : POST /ml/cluster
note right
  {
    "classeId": 123,
    "resultats": [
      {
        "eleveId": 1,
        "features": [score1, score2, ...]
      },
      ...
    ]
  }
end note

IA -> ML : preprocessData(resultats)
ML -> ML : Normalisation des features
ML -> ML : Feature engineering

ML -> ML : K-Means(k=4)
note right
  Initialisation K-Means++
  Itération jusqu'à convergence
  Calcul des centroïdes
end note

ML -> ML : DBSCAN Refinement
note right
  Détection des outliers
  Identification sous-groupes
  eps=0.5, min_samples=3
end note

ML -> ML : Validation
note right
  Calcul Silhouette Score
  Calcul Davies-Bouldin Index
  Vérification taille groupes (6-15)
end note

ML --> IA : Clusters + Métriques

IA -> IA : Profiler chaque groupe
note right
  Pour chaque cluster:
  - Identifier lacunes communes
  - Nommer le groupe
  - Définir niveau TARL
end note

IA -> IA : Générer recommandations
note right
  Système de recommandation:
  - Collaborative filtering
  - Content-based filtering
  - Scoring hybride
end note

IA --> API : Groupes + Profils + Recommandations
note right
  {
    "groupes": [
      {
        "nom": "Groupe Étoiles",
        "niveauTARL": "EXCELLENT",
        "eleves": [1, 5, 8],
        "centroide": [...],
        "recommandations": [...]
      },
      ...
    ],
    "metrics": {
      "silhouette": 0.67,
      "daviesBouldin": 0.82
    }
  }
end note

API -> GS : saveProposedGroups(...)

GS -> DB : BEGIN TRANSACTION
GS -> DB : DELETE anciens groupes
loop Pour chaque nouveau groupe
    GS -> DB : INSERT GroupeTARL
    DB --> GS : groupeId
    GS -> DB : UPDATE Eleve SET groupe=...
    GS -> DB : INSERT Recommandations
end
GS -> DB : COMMIT

DB --> GS : Confirmation
GS --> API : Groupes sauvegardés

API --> UI : Groupes JSON + Métriques
UI --> Enseignant : Affichage nouveaux groupes

Enseignant -> UI : Examiner groupes
UI --> Enseignant : Détails + Recommandations IA

alt Enseignant valide
    Enseignant -> UI : Valider groupes
    UI -> API : POST /groups/validate
    API -> GS : validateGroups(...)
    GS -> DB : UPDATE statut groupes
    DB --> GS : Confirmation
    GS --> API : Groupes validés
    API --> UI : Confirmation
    UI --> Enseignant : "Groupes validés avec succès"
else Enseignant modifie
    Enseignant -> UI : Déplacer élève
    UI -> API : PATCH /groups/{id}/eleves
    API -> GS : moveEleve(eleveId, newGroupId)
    GS -> DB : UPDATE Eleve
    DB --> GS : Confirmation
    GS -> GS : Recalculer centroïde
    GS -> DB : UPDATE GroupeTARL
    GS --> API : Confirmation
    API --> UI : Groupes mis à jour
    UI --> Enseignant : Affichage actualisé
end

@enduml
```

---

## 7. DIAGRAMME DE SÉQUENCE - RECOMMANDATION DE CONTENU

```plantuml
@startuml
actor "Système IA" as IA
participant "Scheduler" as SCHED
participant "Backend API" as API
participant "Content Service" as CS
participant "Recommendation Service" as RS
participant "Database" as DB
participant "ML Recommender" as ML

SCHED -> SCHED : Cron: Chaque nuit à 2h
SCHED -> API : POST /recommendations/generate

API -> RS : generateDailyRecommendations()

RS -> DB : SELECT tous GroupeTARL
DB --> RS : List<GroupeTARL>

loop Pour chaque groupe
    RS -> DB : SELECT profil groupe
    DB --> RS : Profil (scores, lacunes, etc.)
    
    RS -> DB : SELECT contenus disponibles
    DB --> RS : List<ContenuPedagogique>
    
    RS -> ML : POST /recommend
    note right
      {
        "groupeId": 5,
        "profil": {
          "niveauTARL": "INTERMEDIAIRE",
          "lacunes": ["CALCUL", "MESURES"],
          "scores": {...}
        },
        "contenus": [...]
      }
    end note
    
    ML -> ML : Collaborative Filtering
    note right
      Trouver groupes similaires
      Récupérer leurs contenus réussis
      Matrix Factorization (SVD)
    end note
    
    ML -> ML : Content-Based Filtering
    note right
      Matcher lacunes ↔ objectifs
      Cosine Similarity
    end note
    
    ML -> ML : Calcul score hybride
    note right
      Score = 0.4×Pertinence_Lacunes
            + 0.3×Difficulté_Adaptée
            + 0.2×Succès_Groupes_Similaires
            + 0.1×Nouveauté
    end note
    
    ML -> ML : Ranking Top 10
    ML --> RS : Top 10 Contenus + Scores
    
    RS -> DB : INSERT Recommandations
    DB --> RS : Confirmation
end

RS --> API : Toutes recommandations générées
API --> SCHED : Succès

' Côté Enseignant (le lendemain)
actor Enseignant
participant "Interface Web" as UI

Enseignant -> UI : Se connecter
UI -> API : GET /groups/{groupId}/recommendations
API -> RS : getRecommendations(groupId)
RS -> DB : SELECT * WHERE groupe=...
DB --> RS : List<Recommandation>
RS --> API : Recommandations
API --> UI : JSON Recommandations
UI --> Enseignant : Affichage avec scores

Enseignant -> UI : Examiner recommandation
UI --> Enseignant : Détails + Explication IA

alt Enseignant accepte
    Enseignant -> UI : Accepter
    UI -> API : POST /recommendations/{id}/accept
    API -> RS : acceptRecommendation(id)
    RS -> CS : assignContentToGroup(...)
    CS -> DB : INSERT Assignment
    DB --> CS : Confirmation
    CS --> RS : Assigné
    RS -> DB : UPDATE Recommandation statut=ACCEPTE
    DB --> RS : Confirmation
    RS --> API : Succès
    API --> UI : Confirmation
    UI --> Enseignant : "Contenu assigné au groupe"
else Enseignant modifie
    Enseignant -> UI : Modifier contenu
    UI -> API : PUT /contents/{id}
    API -> CS : updateContent(...)
    CS -> DB : UPDATE ContenuPedagogique
    DB --> CS : Confirmation
    CS -> CS : assignContentToGroup(...)
    CS -> DB : INSERT Assignment
    CS --> API : Contenu modifié et assigné
    API --> UI : Confirmation
    UI --> Enseignant : Affichage mis à jour
else Enseignant rejette
    Enseignant -> UI : Rejeter
    UI -> API : POST /recommendations/{id}/reject
    API -> RS : rejectRecommendation(id)
    RS -> DB : UPDATE statut=REJETE
    
    ' Feedback pour améliorer l'IA
    RS -> ML : POST /feedback/rejection
    note right
      Ajuster poids algorithme
      Apprentissage continu
    end note
    
    RS --> API : Rejeté
    API --> UI : Confirmation
    UI --> Enseignant : Recommandation masquée
end

@enduml
```

---

## 8. DIAGRAMME D'ACTIVITÉ - PARCOURS ÉLÈVE

```plantuml
@startuml
start

:Élève se connecte;
:Choisir langue (AR/FR);

if (Premier test passé?) then (non)
  :Notification: "Passe ton test de positionnement";
  :Lancer test;
  :Répondre aux questions H5P;
  
  while (Encore des questions?) is (oui)
    :Afficher question suivante;
    :Élève répond;
    :Sauvegarder réponse;
  endwhile (non)
  
  :Soumettre test;
  :IA analyse résultats;
  :Calcul niveau TARL;
  :Affichage résultats + Feedback;
  :Gagner XP + Badge "Premier Test";
  
  if (Score excellent?) then (oui)
    :Débloquer badge spécial;
  endif
  
else (oui)
  :Afficher dashboard personnalisé;
endif

:Consulter profil de compétences;

partition "Parcours d'apprentissage" {
  
  fork
    :Voir exercices recommandés par IA;
  fork again
    :Voir exercices assignés par prof;
  fork again
    :Explorer bibliothèque libre;
  end fork
  
  :Choisir exercice;
  
  if (Exercice disponible?) then (oui)
    :Lancer exercice H5P;
    :Faire exercice;
    :Soumettre réponses;
    :Correction automatique;
    
    if (Réussite?) then (oui)
      :Afficher feedback positif;
      :Gagner XP;
      :Mettre à jour progression;
      
      if (Série de 5 réussites?) then (oui)
        :Bonus XP ×1.5;
        :Badge "Champion";
      endif
      
    else (non)
      :Afficher explication détaillée;
      :Proposer exercice similaire;
    endif
    
  else (non)
    :Afficher message "Exercice verrouillé";
    :Indiquer prérequis;
  endif
  
}

:Consulter progression;

if (Niveau TARL atteint?) then (oui)
  :Animation de félicitations;
  :Changer de groupe TARL;
  :Badge "Progression";
  :Notification enseignant;
endif

:Voir badges obtenus;

if (Défi hebdomadaire actif?) then (oui)
  :Afficher défi;
  :Suivre progression défi;
  
  if (Défi complété?) then (oui)
    :Récompense spéciale;
  endif
endif

:Se déconnecter;

stop
@enduml
```

---

## 9. DIAGRAMME D'ACTIVITÉ - PROCESSUS IA DE CLUSTERING

```plantuml
@startuml
|Backend|
start
:Enseignant demande formation groupes;
:Récupérer tous résultats de tests;

|IA Module|
:Recevoir données élèves;

partition "Préparation des données" {
  :Extraction features par élève;
  note right
    - Score par axe (6 valeurs)
    - Temps moyen réponse
    - Taux erreurs calcul
    - Taux erreurs compréhension
    - Niveau TARL actuel
  end note
  
  :Normalisation (MinMaxScaler);
  :Gérer valeurs manquantes;
  :Feature engineering;
}

partition "Clustering K-Means" {
  :Initialisation K-Means++ (k=4);
  
  repeat
    :Assigner chaque élève au centroïde le plus proche;
    :Recalculer centroïdes;
    :Calculer inertie;
  repeat while (Convergence atteinte?) is (non)
  ->oui;
  
  :4 clusters initiaux formés;
}

partition "Raffinement DBSCAN" {
  :Appliquer DBSCAN (eps=0.5);
  
  if (Outliers détectés?) then (oui)
    :Créer groupe spécial "Soutien Intensif";
  endif
  
  if (Sous-groupes détectés?) then (oui)
    :Subdiviser clusters si nécessaire;
  endif
}

partition "Validation" {
  :Calculer Silhouette Score;
  
  if (Silhouette < 0.4?) then (oui)
    :Ajuster nombre de clusters (k±1);
    :Relancer K-Means;
  else (non)
    :Calculer Davies-Bouldin Index;
  endif
  
  :Vérifier taille groupes (6-15);
  
  if (Groupe trop petit/grand?) then (oui)
    :Rééquilibrer manuellement;
  endif
}

partition "Profilage des groupes" {
  fork
    :Groupe 1: Calculer caractéristiques moyennes;
  fork again
    :Groupe 2: Calculer caractéristiques moyennes;
  fork again
    :Groupe 3: Calculer caractéristiques moyennes;
  fork again
    :Groupe 4: Calculer caractéristiques moyennes;
  end fork
  
  :Identifier lacunes communes par groupe;
  :Attribuer niveau TARL;
  :Générer nom descriptif;
}

partition "Génération recommandations" {
  repeat
    :Pour chaque groupe;
    :Analyser profil de compétences;
    :Matcher avec banque de contenus;
    :Calculer scores de pertinence;
    :Sélectionner Top 10;
  repeat while (Tous groupes traités?) is (non)
  ->oui;
}

|Backend|
:Recevoir résultats IA;
:Sauvegarder groupes en base;
:Notifier enseignant;

if (Enseignant valide?) then (oui)
  :Activer groupes;
  :Notifier élèves;
else (non)
  :Modification manuelle;
  
  |IA Module|
  :Enregistrer feedback;
  :Ajuster paramètres pour prochaine fois;
  note right: Apprentissage continu
endif

|Backend|
stop
@enduml
```

---

## 10. DIAGRAMME DE DÉPLOIEMENT

```plantuml
@startuml
node "Client Layer" {
  component [Navigateur Web\nChrome/Firefox/Safari] as browser
  component [Tablette/PC] as device
}

node "CDN / Static Hosting" {
  component [React App\n(Build statique)] as react
  component [Assets\nImages, CSS, JS] as assets
}

node "Load Balancer" {
  component [Nginx\nReverse Proxy] as nginx
}

node "Application Layer" <<cluster>> {
  
  node "Backend Server 1" {
    component [Spring Boot API\n(REST)] as backend1
    component [JWT Auth\nService] as auth1
  }
  
  node "Backend Server 2" {
    component [Spring Boot API\n(REST)] as backend2
    component [JWT Auth\nService] as auth2
  }
  
  node "IA Server" {
    component [FastAPI\nPython] as fastapi
    component [ML Models\nScikit-learn] as ml
  }
}

node "Cache Layer" {
  database [Redis Cluster] as redis
}

node "Database Layer" {
  database [PostgreSQL\nMaster] as pgMaster
  database [PostgreSQL\nReplica 1] as pgReplica1
  database [PostgreSQL\nReplica 2] as pgReplica2
}

node "Storage Layer" {
  storage [MinIO / S3\nFichiers H5P] as s3
}

node "Monitoring & Logs" {
  component [Prometheus] as prometheus
  component [Grafana] as grafana
  component [ELK Stack] as elk
}

' Relations
device --> browser
browser --> react : HTTPS
react --> nginx : API Calls
nginx --> backend1 : Load Balance
nginx --> backend2 : Load Balance

backend1 --> redis : Cache
backend2 --> redis : Cache

backend1 --> pgMaster : Write
backend1 --> pgReplica1 : Read
backend2 --> pgMaster : Write
backend2 --> pgReplica2 : Read

pgMaster --> pgReplica1 : Réplication
pgMaster --> pgReplica2 : Réplication

backend1 --> fastapi : REST/gRPC
backend2 --> fastapi : REST/gRPC

fastapi --> ml : Inférence

backend1 --> s3 : Upload/Download
backend2 --> s3 : Upload/Download

backend1 --> prometheus : Metrics
backend2 --> prometheus : Metrics
fastapi --> prometheus : Metrics

prometheus --> grafana : Visualisation

backend1 --> elk : Logs
backend2 --> elk : Logs
fastapi --> elk : Logs

note right of nginx
  SSL/TLS Termination
  Rate Limiting
  CORS Headers
end note

note right of redis
  Session Storage
  Cache résultats
  Rate Limiting
end note

note bottom of pgMaster
  Données principales:
  - Utilisateurs
  - Tests
  - Résultats
  - Groupes
end note

@enduml
```

---

## 11. DIAGRAMME DE COMPOSANTS

```plantuml
@startuml
package "Frontend - React App" {
  [Auth Module] as AuthUI
  [Dashboard Module] as DashUI
  [Test Module] as TestUI
  [Exercise Module] as ExoUI
  [Analytics Module] as AnalUI
  [Admin Module] as AdminUI
  
  [H5P Player Component] as H5P
  [Chart Components] as Charts
  [i18n Service] as i18n
  [API Client] as APIClient
}

package "Backend - Spring Boot" {
  [Auth Controller] as AuthCtrl
  [User Controller] as UserCtrl
  [Test Controller] as TestCtrl
  [Group Controller] as GroupCtrl
  [Content Controller] as ContentCtrl
  [Analytics Controller] as AnalCtrl
  
  [Auth Service] as AuthSvc
  [User Service] as UserSvc
  [Test Service] as TestSvc
  [Group Service] as GroupSvc
  [Content Service] as ContentSvc
  [Analytics Service] as AnalSvc
  
  [JPA Repositories] as Repos
  [JWT Security] as JWT
  [IA Gateway] as IAGateway
}

package "IA Module - Python FastAPI" {
  [Clustering API] as ClusterAPI
  [Recommendation API] as RecoAPI
  [Prediction API] as PredAPI
  [Feedback Generator] as FeedAPI
  
  [K-Means Engine] as KMeans
  [DBSCAN Engine] as DBSCAN
  [Recommender System] as Recommender
  [ML Predictor] as Predictor
  
  [Data Preprocessor] as Preproc
  [Model Manager] as ModelMgr
}

database "PostgreSQL" as DB
database "Redis Cache" as Cache
storage "MinIO/S3" as Storage

' Relations Frontend
AuthUI --> APIClient
DashUI --> APIClient
TestUI --> APIClient
TestUI --> H5P
ExoUI --> H5P
AnalUI --> Charts
AdminUI --> APIClient

APIClient --> AuthCtrl : HTTP/REST
APIClient --> UserCtrl : HTTP/REST
APIClient --> TestCtrl : HTTP/REST
APIClient --> GroupCtrl : HTTP/REST
APIClient --> ContentCtrl : HTTP/REST
APIClient --> AnalCtrl : HTTP/REST

' Relations Backend Controllers -> Services
AuthCtrl --> AuthSvc
UserCtrl --> UserSvc
TestCtrl --> TestSvc
GroupCtrl --> GroupSvc
ContentCtrl --> ContentSvc
AnalCtrl --> AnalSvc

' Relations Services -> Data
AuthSvc --> JWT
AuthSvc --> Repos
UserSvc --> Repos
TestSvc --> Repos
GroupSvc --> Repos
GroupSvc --> IAGateway
ContentSvc --> Repos
ContentSvc --> Storage
AnalSvc --> Repos
AnalSvc --> IAGateway

Repos --> DB
AuthSvc --> Cache
TestSvc --> Cache

' Relations Backend -> IA
IAGateway --> ClusterAPI : HTTP/gRPC
IAGateway --> RecoAPI : HTTP/gRPC
IAGateway --> PredAPI : HTTP/gRPC
IAGateway --> FeedAPI : HTTP/gRPC

' Relations IA Interne
ClusterAPI --> Preproc
ClusterAPI --> KMeans
ClusterAPI --> DBSCAN

RecoAPI --> Preproc
RecoAPI --> Recommender

PredAPI --> Preproc
PredAPI --> Predictor

FeedAPI --> ModelMgr

KMeans --> ModelMgr
DBSCAN --> ModelMgr
Recommender --> ModelMgr
Predictor --> ModelMgr

@enduml
```

---

## 📝 NOTES D'UTILISATION

### Générer les diagrammes

Ces diagrammes utilisent la syntaxe **PlantUML**. Pour les visualiser :

#### **Option 1 : En ligne**
- Copier le code d'un diagramme
- Aller sur : https://www.plantuml.com/plantuml/uml/
- Coller le code et visualiser

#### **Option 2 : VS Code**
- Installer l'extension "PlantUML"
- Ouvrir ce fichier `.md`
- Clic droit sur le bloc de code → "Preview Current Diagram"

#### **Option 3 : Export PNG/SVG**
```bash
# Installer PlantUML
sudo apt-get install plantuml

# Générer tous les diagrammes
plantuml UML_DIAGRAMMES.md
```

### Personnalisation

Pour votre rapport de PFE, vous pouvez :
1. Exporter chaque diagramme en PNG haute résolution
2. Les intégrer dans votre document Word/LaTeX
3. Les personnaliser (couleurs, styles) selon votre charte

---

**FIN DU DOCUMENT UML**

