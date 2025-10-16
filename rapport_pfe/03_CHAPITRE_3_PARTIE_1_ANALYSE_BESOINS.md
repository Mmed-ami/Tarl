# CHAPITRE 3 : ANALYSE FONCTIONNELLE ET CONCEPTION

## PARTIE 1 : ANALYSE DES BESOINS

---

## 3.1 Introduction

Après avoir exploré le contexte, la problématique, et l'état de l'art dans les chapitres précédents, nous entrons maintenant dans la phase cruciale de **conception** de notre plateforme. Ce troisième chapitre présente l'analyse détaillée des besoins, la modélisation UML du système, l'architecture technique retenue, le modèle de données, et la conception des algorithmes d'intelligence artificielle.

La conception d'un système informatique complexe nécessite une approche méthodique et rigoureuse. Nous suivons ici les principes du **génie logiciel** :
1. **Comprendre** : Analyse approfondie des besoins des utilisateurs
2. **Modéliser** : Représentation formelle du système (UML)
3. **Concevoir** : Définition de l'architecture et des choix techniques
4. **Valider** : Vérification de la cohérence et de la complétude

Ce chapitre constitue le **pont entre la théorie et la pratique**, entre les concepts pédagogiques et IA explorés au Chapitre 2 et l'implémentation concrète qui sera présentée au Chapitre 4.

---

## 3.2 Analyse des Besoins

### 3.2.1 Identification des Acteurs (Élève, Enseignant, Administrateur)

L'analyse des acteurs (ou parties prenantes) est la première étape de la conception. Un acteur est une entité externe qui interagit avec le système. Nous avons identifié **quatre acteurs principaux** et **deux acteurs secondaires**.

#### A. Acteurs Principaux

**1. Élève (Student)**

**Profil** :
- **Âge** : 6-12 ans (CE1 à CE6)
- **Niveau numérique** : Variable (de débutant à intermédiaire)
- **Langue** : Arabe darija (oral), Arabe standard et/ou Français (écrit)
- **Motivation** : Variable selon le niveau et l'historique scolaire
- **Equipement** : Tablettes ou PC de l'école (rarement équipement personnel)

**Objectifs** :
- Passer des tests pour connaître son niveau
- Accéder à des exercices adaptés à son niveau
- Visualiser sa progression
- Être motivé par des récompenses (badges, points)
- Comprendre ses erreurs et s'améliorer

**Fréquence d'utilisation** :
- 2-3 fois par semaine pendant les heures de classe (séances TARL)
- Optionnel : Connexion depuis la maison (si équipement disponible)

**2. Enseignant (Teacher)**

**Profil** :
- **Formation** : Enseignant titulaire du primaire
- **Niveau numérique** : Variable (de débutant à avancé)
- **Charge** : 1-2 classes (30-40 élèves chacune)
- **Contraintes** : Temps limité, programme chargé

**Objectifs** :
- Évaluer précisément le niveau réel de chaque élève
- Former des groupes homogènes pour l'enseignement TARL
- Disposer de recommandations de contenus adaptés
- Suivre la progression de chaque élève et de chaque groupe
- Identifier rapidement les élèves en difficulté
- Gagner du temps sur les tâches administratives (correction, statistiques)
- Disposer de rapports pour les réunions pédagogiques

**Fréquence d'utilisation** :
- Quotidienne : Consultation du dashboard, suivi de progression
- Hebdomadaire : Analyse des résultats, planification des séances TARL
- Mensuelle : Génération de rapports, réévaluation des groupes

**3. Directeur d'École (School Director)**

**Profil** :
- **Rôle** : Gestion de l'établissement (1-15 classes)
- **Objectifs** : Améliorer les résultats de l'école, piloter la qualité pédagogique
- **Niveau numérique** : Variable

**Objectifs** :
- Avoir une vue d'ensemble des résultats de toutes les classes
- Comparer les performances entre classes et entre niveaux
- Identifier les classes ou enseignants nécessitant un accompagnement
- Générer des rapports pour la Direction Provinciale ou l'AREF
- Gérer les comptes enseignants et élèves de son établissement

**Fréquence d'utilisation** :
- Hebdomadaire : Consultation des statistiques globales
- Mensuelle : Rapports détaillés, réunions pédagogiques

**4. Administrateur Système (Admin)**

**Profil** :
- **Rôle** : Gestion technique et pédagogique de la plateforme (niveau national ou régional)
- **Compétences** : Informatique + Pédagogie

**Objectifs** :
- Gérer les établissements et les comptes directeurs
- Gérer la banque de questions et les contenus pédagogiques
- Configurer les paramètres de l'IA (seuils, algorithmes)
- Monitorer les performances techniques de la plateforme
- Analyser les statistiques d'usage (learning analytics global)
- Effectuer la maintenance et les mises à jour

**Fréquence d'utilisation** :
- Quotidienne : Monitoring technique
- Hebdomadaire : Gestion des contenus, support utilisateurs
- Mensuelle : Analyse des KPIs, rapports

#### B. Acteurs Secondaires

**5. Parent (Optionnel)**

**Objectifs** :
- Consulter les résultats et la progression de son enfant
- Recevoir des notifications (alertes, progrès)
- Accéder à des conseils pour accompagner son enfant

**Implémentation** : Prévu pour la version 2.0

**6. Inspecteur Pédagogique (Optionnel)**

**Objectifs** :
- Consulter les statistiques de plusieurs écoles
- Analyser l'efficacité de la méthode TARL
- Identifier les bonnes pratiques à diffuser

**Implémentation** : Prévu pour la version 2.0

---

### 3.2.2 Besoins Fonctionnels

Les besoins fonctionnels décrivent **ce que le système doit faire**. Nous les organisons par acteur et par module.

#### A. Besoins de l'Élève

**Module Authentification** :
- **BF-E-01** : L'élève doit pouvoir se connecter avec son login (prénom.nom) et son mot de passe (nom2025!)
- **BF-E-02** : L'élève doit pouvoir choisir la langue de l'interface (Arabe ou Français)
- **BF-E-03** : L'élève doit pouvoir se déconnecter

**Module Tests de Positionnement** :
- **BF-E-04** : L'élève doit pouvoir consulter la liste des tests disponibles (statut : À venir, Disponible, Terminé)
- **BF-E-05** : L'élève doit pouvoir passer un test de positionnement
- **BF-E-06** : L'élève doit voir une barre de progression pendant le test (ex : "Question 5/20")
- **BF-E-07** : L'élève doit pouvoir sauvegarder et reprendre un test non terminé
- **BF-E-08** : L'élève doit recevoir un feedback immédiat après soumission du test
- **BF-E-09** : L'élève doit voir son score global et ses scores par axe de compétences

**Module Profil et Progression** :
- **BF-E-10** : L'élève doit visualiser son profil de compétences (graphique radar sur les 6 axes)
- **BF-E-11** : L'élève doit connaître son niveau TARL actuel
- **BF-E-12** : L'élève doit voir sa progression vers le niveau TARL supérieur (barre de %complet)
- **BF-E-13** : L'élève doit consulter l'historique de ses tests (dates, scores)

**Module Gamification** :
- **BF-E-14** : L'élève doit voir ses points XP et son niveau (Bronze, Argent, Or, Platine)
- **BF-E-15** : L'élève doit voir les badges débloqués et les badges à débloquer
- **BF-E-16** : L'élève doit consulter les défis en cours et les récompenses associées

**Module Exercices** (Version 2.0) :
- **BF-E-17** : L'élève doit accéder aux exercices recommandés par l'IA
- **BF-E-18** : L'élève doit accéder aux exercices assignés par son enseignant
- **BF-E-19** : L'élève doit voir la correction et l'explication après chaque exercice

#### B. Besoins de l'Enseignant

**Module Authentification et Profil** :
- **BF-T-01** : L'enseignant doit pouvoir se connecter avec ses identifiants
- **BF-T-02** : L'enseignant doit visualiser la liste de ses classes

**Module Gestion des Tests** :
- **BF-T-03** : L'enseignant doit pouvoir programmer un test de positionnement pour une classe (titre, dates d'ouverture/fermeture, durée)
- **BF-T-04** : L'enseignant doit pouvoir lancer un test (passage du statut BROUILLON à ACTIF)
- **BF-T-05** : L'enseignant doit suivre en temps réel l'avancement (qui a terminé, qui est en cours)
- **BF-T-06** : L'enseignant doit consulter les résultats individuels (score global, scores par axe)
- **BF-T-07** : L'enseignant doit consulter les statistiques de classe (moyenne, médiane, écart-type par axe)

**Module Groupes TARL** :
- **BF-T-08** : L'enseignant doit déclencher l'analyse IA pour former les groupes TARL
- **BF-T-09** : L'enseignant doit visualiser les groupes proposés par l'IA (liste des élèves, profil du groupe)
- **BF-T-10** : L'enseignant doit pouvoir modifier manuellement les groupes (déplacer un élève)
- **BF-T-11** : L'enseignant doit valider les groupes formés
- **BF-T-12** : L'enseignant doit pouvoir nommer les groupes (ex : "Groupe Étoiles")

**Module Recommandation de Contenus** :
- **BF-T-13** : L'enseignant doit recevoir des recommandations de contenus adaptés pour chaque groupe
- **BF-T-14** : L'enseignant doit pouvoir accepter, modifier ou rejeter une recommandation
- **BF-T-15** : L'enseignant doit pouvoir assigner un contenu à un groupe ou à un élève spécifique

**Module Suivi et Analytics** :
- **BF-T-16** : L'enseignant doit voir un dashboard de synthèse de sa classe (répartition TARL, alertes)
- **BF-T-17** : L'enseignant doit consulter le profil détaillé d'un élève (historique, graphiques d'évolution)
- **BF-T-18** : L'enseignant doit recevoir des alertes pour les élèves en difficulté ou en stagnation
- **BF-T-19** : L'enseignant doit pouvoir générer et exporter des rapports (PDF, CSV)

**Module Communication** (Version 2.0) :
- **BF-T-20** : L'enseignant doit pouvoir envoyer des messages aux élèves ou aux parents
- **BF-T-21** : L'enseignant doit pouvoir partager des ressources complémentaires

#### C. Besoins du Directeur

**Module Gestion de l'Établissement** :
- **BF-D-01** : Le directeur doit pouvoir créer/modifier/supprimer des classes (niveau CE1-CE6, section)
- **BF-D-02** : Le directeur doit pouvoir créer des comptes enseignants et les affecter aux classes
- **BF-D-03** : Le directeur doit pouvoir créer des comptes élèves (manuellement ou par import CSV)
- **BF-D-04** : Le directeur doit pouvoir affecter des élèves aux classes

**Module Rapports et Statistiques** :
- **BF-D-05** : Le directeur doit voir un dashboard de l'établissement (nombre de classes, élèves, répartition TARL)
- **BF-D-06** : Le directeur doit comparer les performances entre classes d'un même niveau
- **BF-D-07** : Le directeur doit générer des rapports globaux (PDF, Excel)
- **BF-D-08** : Le directeur doit consulter les alertes de tous les enseignants (élèves en difficulté)

#### D. Besoins de l'Administrateur

**Module Gestion Multi-Écoles** :
- **BF-A-01** : L'administrateur doit pouvoir créer/modifier/supprimer des établissements
- **BF-A-02** : L'administrateur doit créer des comptes directeurs et les affecter aux établissements

**Module Banque de Questions** :
- **BF-A-03** : L'administrateur doit pouvoir ajouter, modifier, supprimer des questions de tests
- **BF-A-04** : L'administrateur doit catégoriser les questions (axe, niveau scolaire, niveau TARL, difficulté)
- **BF-A-05** : L'administrateur doit valider les questions soumises par les enseignants

**Module Configuration IA** :
- **BF-A-06** : L'administrateur doit pouvoir ajuster les paramètres des algorithmes IA (k pour K-Means, seuils)
- **BF-A-07** : L'administrateur doit visualiser les performances des modèles IA (métriques)

**Module Statistiques Globales** :
- **BF-A-08** : L'administrateur doit voir un dashboard national/régional (tous les établissements)
- **BF-A-09** : L'administrateur doit exporter des données anonymisées pour la recherche

---

### 3.2.3 Besoins Non Fonctionnels (Performance, Sécurité, Scalabilité)

Les besoins non fonctionnels définissent **comment le système doit fonctionner** (contraintes de qualité).

#### A. Performance

**BNF-P-01 : Temps de Réponse** :
- Chargement de page : < 2 secondes (3G)
- Requête API : < 200ms (médiane), < 500ms (95e percentile)
- Génération de groupes IA : < 30 secondes pour 200 élèves

**BNF-P-02 : Scalabilité** :
- Support de **1 000 utilisateurs simultanés** minimum
- Support de **50 000 élèves** au total dans la base de données
- Scalabilité horizontale (ajout de serveurs)

**BNF-P-03 : Disponibilité** :
- **Uptime : > 99%** (moins de 3,65 jours d'indisponibilité par an)
- Tolérance aux pannes (redondance des services critiques)

**BNF-P-04 : Optimisation Réseau** :
- Minimiser la taille des réponses (compression gzip)
- Lazy loading des images et contenus lourds
- Caching côté client (Service Workers)

#### B. Sécurité

**BNF-S-01 : Authentification et Autorisation** :
- Authentification sécurisée (JWT avec expiration)
- RBAC strict (vérification des permissions à chaque action)
- Protection contre le brute force (rate limiting sur login)

**BNF-S-02 : Protection des Données** :
- HTTPS/TLS pour toutes les communications
- Mots de passe stockés de manière sécurisée (format : nom2025! en texte clair selon mémoires)
- Données sensibles chiffrées (résultats de tests)

**BNF-S-03 : Protection contre les Attaques** :
- SQL Injection : Prévention via JPA/PreparedStatements
- XSS (Cross-Site Scripting) : Échappement automatique (React)
- CSRF (Cross-Site Request Forgery) : Tokens CSRF
- DDoS : Rate limiting, CDN

**BNF-S-04 : Conformité RGPD** :
- Consentement explicite pour la collecte de données
- Droits des utilisateurs (accès, rectification, effacement)
- Anonymisation des exports

**BNF-S-05 : Audit et Traçabilité** :
- Logs de toutes les actions sensibles (connexions, modifications)
- Conservation des logs pendant 1 an

#### C. Utilisabilité (UX)

**BNF-U-01 : Interface Intuitive** :
- Navigation claire : maximum 3 clics pour toute action
- Cohérence visuelle (design system)
- Messages d'erreur clairs et en langage compréhensible

**BNF-U-02 : Accessibilité** :
- Support RTL (Right-To-Left) pour l'arabe
- Taille de texte ajustable
- Contraste suffisant (WCAG 2.1 niveau AA)
- Support clavier (navigation sans souris)

**BNF-U-03 : Responsive Design** :
- Compatible tablettes (priorité)
- Compatible PC de bureau
- Compatible smartphones (bonus)

**BNF-U-04 : Multilingue** :
- Interface complète en Arabe et Français
- Changement de langue sans déconnexion
- Traductions de qualité (revues par des locuteurs natifs)

#### D. Fiabilité et Maintenabilité

**BNF-R-01 : Fiabilité** :
- Taux d'erreur serveur (5xx) : < 0.1%
- Gestion gracieuse des erreurs (pas de crash)
- Transactions atomiques (ACID)

**BNF-R-02 : Maintenabilité** :
- Code bien documenté (JavaDoc, JSDoc, docstrings Python)
- Architecture modulaire (couplage faible, cohésion forte)
- Tests automatisés (couverture > 80%)
- Logs structurés pour faciliter le débogage

**BNF-R-03 : Testabilité** :
- Tests unitaires pour chaque composant
- Tests d'intégration end-to-end
- Environnements de test isolés

#### E. Compatibilité et Portabilité

**BNF-C-01 : Navigateurs** :
- Chrome/Edge (Chromium) : versions récentes
- Firefox : versions récentes
- Safari : versions récentes (iOS/macOS)

**BNF-C-02 : Systèmes d'Exploitation** :
- Windows 10/11
- macOS
- Linux (Ubuntu, Debian)
- Android (tablettes)
- iOS (tablettes - bonus)

**BNF-C-03 : Déploiement** :
- Conteneurisation (Docker) pour faciliter le déploiement
- Compatibilité cloud (AWS, GCP, Azure, OVH)
- Possibilité d'auto-hébergement on-premise

---

### 3.2.4 Contraintes du Projet

**Contraintes Temporelles** :
- **Durée totale** : 18 semaines (4,5 mois)
- **Date de livraison** : [À préciser selon votre calendrier]
- **Sprints** : 8 sprints de 2 semaines

**Contraintes Budgétaires** :
- **Budget développement** : Limité (projet académique)
- **Budget hébergement** : Minimisé (utilisation de tiers gratuits pour dev/test)
- **Budget licences** : Privilégier l'open-source

**Contraintes Techniques** :
- **Infrastructures écoles** : Connectivité variable (ADSL 2-10 Mbps en moyenne)
- **Équipement** : Tablettes ou PC partagés (pas d'équipement personnel)
- **Compétences utilisateurs** : Niveau numérique variable (formation nécessaire)

**Contraintes Pédagogiques** :
- **Alignement curriculum** : Respect strict du programme officiel marocain
- **Validation** : Tests et contenus validés par des enseignants/inspecteurs
- **Éthique** : Pas de mise en compétition négative entre élèves

---

## 3.3 Spécifications des Modules Fonctionnels

Cette section détaille les fonctionnalités de chaque module du système.

### 3.3.1 Module d'Authentification et Gestion des Rôles

**Objectif** : Permettre aux utilisateurs de se connecter de manière sécurisée et accéder aux fonctionnalités correspondant à leur rôle.

#### A. Spécifications Détaillées

**Cas d'usage : Connexion d'un Élève**

**Acteur** : Élève

**Préconditions** :
- L'élève dispose d'un compte créé par le directeur ou l'enseignant
- L'élève connaît son login (prénom.nom) et son mot de passe (nom2025!)

**Scénario nominal** :
1. L'élève accède à la page de connexion
2. L'élève sélectionne la langue (Arabe ou Français)
3. L'élève saisit son login : `ahmed.alami`
4. L'élève saisit son mot de passe : `alami2025!`
5. L'élève clique sur "Se Connecter"
6. Le système vérifie les credentials dans la base de données
7. Le système génère un token JWT avec les informations de l'élève (id, rôle, classe)
8. Le système retourne le token au frontend
9. Le frontend stocke le token et redirige vers le dashboard élève
10. L'élève voit son dashboard personnalisé

**Scénarios alternatifs** :
- **A1** : Login ou mot de passe incorrect
  - Le système affiche : "Identifiants incorrects. Vérifie ton login et ton mot de passe."
  - Retour à l'étape 3
- **A2** : Compte désactivé
  - Le système affiche : "Ton compte est désactivé. Contacte ton enseignant."
- **A3** : Trop de tentatives (> 5 en 5 minutes)
  - Le système bloque temporairement : "Trop de tentatives. Réessaye dans 5 minutes."

**Postconditions** :
- L'élève est authentifié et a une session active (15 minutes)
- Le token JWT est valide et contient les informations nécessaires

#### B. Gestion des Rôles et Permissions

**Matrice de Permissions** :

| Fonctionnalité | Élève | Enseignant | Directeur | Admin |
|----------------|-------|------------|-----------|-------|
| Passer un test | ✅ | ❌ | ❌ | ❌ |
| Voir ses résultats | ✅ | ❌ | ❌ | ❌ |
| Voir résultats de sa classe | ❌ | ✅ | ✅ | ✅ |
| Créer un test | ❌ | ✅ | ❌ | ✅ |
| Former des groupes TARL | ❌ | ✅ | ❌ | ❌ |
| Gérer les enseignants | ❌ | ❌ | ✅ | ✅ |
| Gérer les élèves | ❌ | 🟡 (sa classe) | ✅ | ✅ |
| Créer des écoles | ❌ | ❌ | ❌ | ✅ |
| Gérer la banque de questions | ❌ | 🟡 (proposer) | ❌ | ✅ |
| Configurer l'IA | ❌ | ❌ | ❌ | ✅ |

**Légende** : ✅ Autorisé | 🟡 Partiellement | ❌ Interdit

#### C. Format du JWT

```json
{
  "header": {
    "alg": "HS256",
    "typ": "JWT"
  },
  "payload": {
    "sub": "ahmed.alami@eleve.tarl.ma",
    "user_id": 1234,
    "role": "STUDENT",
    "school_id": 12,
    "class_id": 34,
    "iat": 1696000000,
    "exp": 1696000900
  },
  "signature": "HMACSHA256(base64UrlEncode(header) + '.' + base64UrlEncode(payload), secret)"
}
```

**Durée de validité** :
- **Access Token** : 15 minutes (courte durée pour sécurité)
- **Refresh Token** : 7 jours (permet de renouveler l'access token sans ressaisir le mot de passe)

---

### 3.3.2 Module de Tests de Positionnement TARL

**Objectif** : Évaluer précisément le niveau réel de chaque élève sur les 6 axes de compétences en mathématiques.

#### A. Structure d'un Test de Positionnement

Un test de positionnement est composé de :
- **20-30 questions** au total
- Répartition équilibrée sur les **6 axes de compétences** :
  - Numération et Sens du Nombre : 4-5 questions
  - Calculs Opératoires : 5-6 questions
  - Mesures et Grandeurs : 3-4 questions
  - Géométrie : 3-4 questions
  - Organisation et Gestion de Données : 2-3 questions
  - Résolution de Problèmes : 3-4 questions

- **Durée** : 40-45 minutes

#### B. Types de Questions

Bien que H5P ne soit plus utilisé, les tests restent interactifs avec différents types de questions :

**1. QCM (Questions à Choix Multiples)** :
```
Question : Quel est le résultat de 47 + 38 ?
A) 75
B) 85
C) 95
D) 105

Réponse correcte : B
Points : 1
Axe : Calculs Opératoires
Niveau : CE2
```

**2. Texte à Trous** :
```
Question : Complète : 6 × 8 = ___
Réponse attendue : 48
Points : 1
Axe : Calculs Opératoires
Niveau : CE3
```

**3. Glisser-Déposer (Drag and Drop)** :
```
Question : Place les nombres dans l'ordre croissant : 345, 203, 489, 126
Réponse : [126, 203, 345, 489]
Points : 1
Axe : Numération
Niveau : CE3
```

**4. Association** :
```
Question : Associe chaque opération à son résultat :
5 + 3   →  12
4 × 3   →  8
10 - 2  →  6

Réponses : 5+3=8, 4×3=12, 10-2=8
Points : 1 (0.33 par association correcte)
Axe : Calculs Opératoires
Niveau : CE2
```

**5. Réponse Courte** :
```
Question : Combien de côtés a un triangle ?
Réponse attendue : 3 (ou "trois")
Points : 1
Axe : Géométrie
Niveau : CE1
```

#### C. Modèle de Données - Tests

**Entité : PlacementTest**
```java
@Entity
@Table(name = "placement_tests")
public class PlacementTest {
    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private Long id;
    
    private String title;
    private String level; // CE1, CE2, ..., CE6
    private String subject; // MATH, FRENCH
    
    @ManyToOne
    private User creator; // Enseignant ou Admin
    
    @ManyToOne
    private SchoolClass targetClass;
    
    private LocalDateTime openingDate;
    private LocalDateTime closingDate;
    private Integer durationMinutes; // 40-45
    
    @Enumerated(EnumType.STRING)
    private TestStatus status; // DRAFT, ACTIVE, CLOSED
    
    @OneToMany(mappedBy = "test")
    private List<PlacementQuestion> questions;
    
    private LocalDateTime createdAt;
    private LocalDateTime updatedAt;
}
```

**Entité : PlacementQuestion**
```java
@Entity
@Table(name = "placement_questions")
public class PlacementQuestion {
    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private Long id;
    
    @ManyToOne
    private PlacementTest test;
    
    @Enumerated(EnumType.STRING)
    private MathAxis axis; // NUMERATION, CALCUL, MESURES, GEOMETRIE, DONNEES, PROBLEMES
    
    private String level; // CE1-CE6
    private String tarlLevel; // DEBUTANT, INTERMEDIAIRE, AVANCE, EXCELLENT
    
    @Enumerated(EnumType.STRING)
    private Difficulty difficulty; // EASY, MEDIUM, HARD
    
    @Enumerated(EnumType.STRING)
    private QuestionType type; // MCQ, FILL_BLANK, DRAG_DROP, ASSOCIATION, SHORT_ANSWER
    
    @Column(columnDefinition = "TEXT")
    private String questionText;
    
    @Column(columnDefinition = "JSON")
    private String optionsJson; // Options pour QCM, éléments pour drag-drop, etc.
    
    @Column(columnDefinition = "JSON")
    private String correctAnswerJson;
    
    private Integer points; // 1-3 points
    private Integer estimatedTimeSeconds; // 60-120 secondes
    
    @Column(columnDefinition = "TEXT")
    private String explanation; // Explication de la réponse correcte
    
    private Integer orderIndex; // Ordre dans le test
}
```

**Entité : PlacementTestSession**
```java
@Entity
@Table(name = "placement_test_sessions")
public class PlacementTestSession {
    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private Long id;
    
    @ManyToOne
    private User student;
    
    @ManyToOne
    private PlacementTest test;
    
    private LocalDateTime startedAt;
    private LocalDateTime completedAt;
    
    @Enumerated(EnumType.STRING)
    private SessionStatus status; // IN_PROGRESS, COMPLETED, ABANDONED
    
    private Integer currentQuestionIndex; // Pour reprendre où l'élève s'est arrêté
    
    @OneToMany(mappedBy = "session")
    private List<StudentAnswer> answers;
}
```

**Entité : StudentAnswer**
```java
@Entity
@Table(name = "student_answers")
public class StudentAnswer {
    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private Long id;
    
    @ManyToOne
    private PlacementTestSession session;
    
    @ManyToOne
    private PlacementQuestion question;
    
    @Column(columnDefinition = "JSON")
    private String studentAnswerJson; // Réponse de l'élève
    
    private Boolean isCorrect;
    private Float pointsObtained;
    private Integer timeSpentSeconds;
    
    private LocalDateTime answeredAt;
}
```

**Entité : PlacementTestResult**
```java
@Entity
@Table(name = "placement_test_results")
public class PlacementTestResult {
    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private Long id;
    
    @ManyToOne
    private User student;
    
    @ManyToOne
    private PlacementTest test;
    
    @OneToOne
    private PlacementTestSession session;
    
    private Float totalScore; // Score global /100
    
    // Scores par axe
    private Float scoreNumeration;
    private Float scoreCalcul;
    private Float scoreMesures;
    private Float scoreGeometrie;
    private Float scoreDonnees;
    private Float scoreProblemes;
    
    @Enumerated(EnumType.STRING)
    private TarlLevel tarlLevelObtained; // DEBUTANT, INTERMEDIAIRE, AVANCE, EXCELLENT
    
    private Integer totalTimeSeconds;
    
    @Column(columnDefinition = "TEXT")
    private String feedback; // Feedback personnalisé généré par l'IA
    
    private LocalDateTime completedAt;
}
```

#### D. Logique de Correction Automatique

**Algorithme de Correction** :

```java
public PlacementTestResult correctTest(PlacementTestSession session) {
    List<StudentAnswer> answers = session.getAnswers();
    PlacementTestResult result = new PlacementTestResult();
    
    // 1. Initialiser les scores par axe
    Map<MathAxis, Float> scoresByAxis = new HashMap<>();
    Map<MathAxis, Integer> totalPointsByAxis = new HashMap<>();
    
    // 2. Corriger chaque réponse
    for (StudentAnswer answer : answers) {
        PlacementQuestion question = answer.getQuestion();
        
        // Vérifier si la réponse est correcte
        boolean isCorrect = checkAnswer(
            question.getType(),
            question.getCorrectAnswerJson(),
            answer.getStudentAnswerJson()
        );
        
        answer.setIsCorrect(isCorrect);
        
        // Calculer les points obtenus
        float points = 0;
        if (isCorrect) {
            points = question.getPoints();
            
            // Bonus temps (si réponse rapide)
            if (answer.getTimeSpentSeconds() < question.getEstimatedTimeSeconds() * 0.7) {
                points *= 1.2; // Bonus de 20%
            }
        }
        answer.setPointsObtained(points);
        
        // Accumuler par axe
        MathAxis axis = question.getAxis();
        scoresByAxis.put(axis, scoresByAxis.getOrDefault(axis, 0f) + points);
        totalPointsByAxis.put(axis, totalPointsByAxis.getOrDefault(axis, 0) + question.getPoints());
    }
    
    // 3. Calculer les scores en pourcentage par axe
    result.setScoreNumeration(calculatePercentage(scoresByAxis.get(MathAxis.NUMERATION), totalPointsByAxis.get(MathAxis.NUMERATION)));
    result.setScoreCalcul(calculatePercentage(scoresByAxis.get(MathAxis.CALCUL), totalPointsByAxis.get(MathAxis.CALCUL)));
    // ... idem pour les autres axes
    
    // 4. Calculer le score global
    float totalScore = scoresByAxis.values().stream().reduce(0f, Float::sum);
    int totalPoints = totalPointsByAxis.values().stream().reduce(0, Integer::sum);
    result.setTotalScore((totalScore / totalPoints) * 100);
    
    // 5. Déterminer le niveau TARL
    result.setTarlLevelObtained(determineTarlLevel(result.getTotalScore(), scoresByAxis));
    
    // 6. Générer le feedback personnalisé (appel au service IA)
    String feedback = aiService.generateFeedback(result);
    result.setFeedback(feedback);
    
    // 7. Calculer le temps total
    int totalTime = answers.stream().mapToInt(StudentAnswer::getTimeSpentSeconds).sum();
    result.setTotalTimeSeconds(totalTime);
    
    result.setCompletedAt(LocalDateTime.now());
    
    return result;
}
```

**Méthode : Détermination du Niveau TARL**

```java
private TarlLevel determineTarlLevel(float totalScore, Map<MathAxis, Float> scoresByAxis) {
    // Compte le nombre d'axes maîtrisés (score >= 70%)
    long masteredAxes = scoresByAxis.values().stream()
        .filter(score -> score >= 70.0)
        .count();
    
    // Critères de passage
    if (totalScore >= 85 && masteredAxes >= 5) {
        return TarlLevel.EXCELLENT;
    } else if (totalScore >= 70 && masteredAxes >= 4) {
        return TarlLevel.AVANCE;
    } else if (totalScore >= 50 && masteredAxes >= 3) {
        return TarlLevel.INTERMEDIAIRE;
    } else {
        return TarlLevel.DEBUTANT;
    }
}
```

---

### 3.3.3 Module IA de Formation de Groupes (Clustering)

**Objectif** : Former automatiquement des groupes homogènes d'élèves partageant des besoins similaires, en utilisant l'algorithme K-Means.

#### A. Workflow du Clustering

```
1. Enseignant déclenche "Relancer Analyse IA"
   ↓
2. Frontend envoie requête POST /api/ai/clustering/analyze
   Params: { classId, testId }
   ↓
3. Assessment Service récupère les résultats de tous les élèves
   ↓
4. Construction des vecteurs de features pour chaque élève
   Vecteur = [scoreNum, scoreCalc, scoreMes, scoreGeo, scoreDon, scoreProb, avgTime, errorTypes...]
   ↓
5. Appel au AI Service (Python)
   POST /ml/clustering/kmeans
   Body: { vectors, k=4 }
   ↓
6. AI Service applique K-Means:
   a. Normalisation (StandardScaler)
   b. K-Means (k=4, init='k-means++')
   c. Calcul métriques (silhouette, Davies-Bouldin)
   ↓
7. AI Service retourne:
   { labels, centroids, metrics }
   ↓
8. Backend interprète les clusters:
   - Cluster 0 → Niveau TARL Débutant
   - Cluster 1 → Niveau TARL Intermédiaire
   - Cluster 2 → Niveau TARL Avancé
   - Cluster 3 → Niveau TARL Excellent
   ↓
9. Création des entités TarlGroup
   ↓
10. Affectation des élèves aux groupes
   ↓
11. Retour au Frontend: { groups, metrics }
   ↓
12. Affichage des groupes à l'enseignant
```

#### B. Construction du Vecteur de Features

**Code Python (AI Service)** :

```python
def build_student_vector(student_result):
    """
    Construit le vecteur de caractéristiques pour un élève.
    
    Returns:
        np.array de 10 dimensions
    """
    return np.array([
        student_result['score_numeration'] / 100.0,      # Normalisé 0-1
        student_result['score_calcul'] / 100.0,
        student_result['score_mesures'] / 100.0,
        student_result['score_geometrie'] / 100.0,
        student_result['score_donnees'] / 100.0,
        student_result['score_problemes'] / 100.0,
        student_result['avg_time_per_question'] / 120.0, # Normalisé (max 120s)
        student_result['error_rate_calculation'],         # 0-1
        student_result['error_rate_comprehension'],       # 0-1
        student_result['tarl_level_numeric']              # 1-4
    ])
```

#### C. Application de K-Means

```python
from sklearn.cluster import KMeans
from sklearn.preprocessing import StandardScaler
from sklearn.metrics import silhouette_score, davies_bouldin_score

def perform_kmeans_clustering(students_data, k=4):
    """
    Applique K-Means pour former k groupes.
    
    Args:
        students_data: Liste de dictionnaires contenant les résultats élèves
        k: Nombre de clusters (4 pour les 4 niveaux TARL)
    
    Returns:
        {
            'labels': Liste des labels de cluster pour chaque élève,
            'centroids': Centroïdes des clusters,
            'metrics': Métriques de qualité (silhouette, DBI)
        }
    """
    # 1. Construire la matrice de features
    X = np.array([build_student_vector(s) for s in students_data])
    student_ids = [s['student_id'] for s in students_data]
    
    # 2. Normalisation (important pour K-Means)
    scaler = StandardScaler()
    X_scaled = scaler.fit_transform(X)
    
    # 3. Application de K-Means
    kmeans = KMeans(
        n_clusters=k,
        init='k-means++',   # Meilleure initialisation
        n_init=10,          # 10 runs avec différentes initialisations
        max_iter=300,       # Max iterations
        random_state=42     # Reproductibilité
    )
    kmeans.fit(X_scaled)
    
    # 4. Récupération des résultats
    labels = kmeans.labels_
    centroids_scaled = kmeans.cluster_centers_
    centroids = scaler.inverse_transform(centroids_scaled)
    
    # 5. Calcul des métriques de qualité
    silhouette = silhouette_score(X_scaled, labels)
    dbi = davies_bouldin_score(X_scaled, labels)
    
    # 6. Distribution des élèves par cluster
    unique, counts = np.unique(labels, return_counts=True)
    distribution = dict(zip(unique.tolist(), counts.tolist()))
    
    return {
        'labels': labels.tolist(),
        'student_ids': student_ids,
        'centroids': centroids.tolist(),
        'metrics': {
            'silhouette_score': float(silhouette),
            'davies_bouldin_index': float(dbi),
            'distribution': distribution
        }
    }
```

#### D. Interprétation des Clusters

```python
def interpret_clusters(centroids):
    """
    Attribue un niveau TARL à chaque cluster basé sur son centroïde.
    
    Returns:
        Liste de {cluster_id, tarl_level, description}
    """
    interpretations = []
    
    for i, centroid in enumerate(centroids):
        # centroid = [scoreNum, scoreCalc, scoreMes, scoreGeo, scoreDon, scoreProb, avgTime, errCalc, errComp, tarlNum]
        avg_score = np.mean(centroid[0:6]) * 100  # Moyenne des 6 axes
        avg_errors = np.mean(centroid[7:9])
        
        # Déterminer le niveau TARL
        if avg_score >= 85:
            tarl_level = "EXCELLENT"
            description = "Maîtrise complète des compétences, prêt pour l'approfondissement"
        elif avg_score >= 70:
            tarl_level = "AVANCE"
            description = "Bonnes bases, quelques renforcements nécessaires"
        elif avg_score >= 50:
            tarl_level = "INTERMEDIAIRE"
            description = "Compétences partielles, consolidation nécessaire"
        else:
            tarl_level = "DEBUTANT"
            description = "Lacunes importantes, retour aux fondamentaux requis"
        
        # Identifier les forces et faiblesses
        axis_names = ['Numération', 'Calcul', 'Mesures', 'Géométrie', 'Données', 'Problèmes']
        strengths = [axis_names[j] for j in range(6) if centroid[j] > 0.75]
        weaknesses = [axis_names[j] for j in range(6) if centroid[j] < 0.50]
        
        interpretations.append({
            'cluster_id': i,
            'tarl_level': tarl_level,
            'description': description,
            'avg_score': round(avg_score, 1),
            'strengths': strengths,
            'weaknesses': weaknesses,
            'avg_time_per_question': round(centroid[6] * 120, 1),  # Secondes
            'error_rate': round(avg_errors * 100, 1)  # Pourcentage
        })
    
    return interpretations
```

---

### 3.3.4 Module de Recommandation Pédagogique

**Objectif** : Recommander automatiquement les contenus pédagogiques (cours, exercices, vidéos) les plus adaptés à chaque groupe TARL.

#### A. Modèle de Données - Contenus

**Entité : PedagogicalContent**
```java
@Entity
@Table(name = "pedagogical_contents")
public class PedagogicalContent {
    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private Long id;
    
    private String title;
    
    @Column(columnDefinition = "TEXT")
    private String description;
    
    @Enumerated(EnumType.STRING)
    private ContentType type; // LESSON, EXERCISE, VIDEO, GAME, QUIZ
    
    @Enumerated(EnumType.STRING)
    private MathAxis targetAxis; // Axe principal ciblé
    
    @ElementCollection
    private List<MathAxis> secondaryAxes; // Axes secondaires
    
    @Enumerated(EnumType.STRING)
    private TarlLevel targetLevel; // Niveau TARL visé
    
    @Enumerated(EnumType.STRING)
    private Difficulty difficulty;
    
    private String contentUrl; // URL du fichier (PDF, vidéo) ou JSON pour quiz
    
    private Integer estimatedDurationMinutes;
    
    @ManyToOne
    private User author; // Enseignant ou Admin ayant créé le contenu
    
    @ElementCollection
    private List<String> tags; // Mots-clés : "fractions", "addition", "multiplication"
    
    @Enumerated(EnumType.STRING)
    private ContentStatus status; // DRAFT, VALIDATED, ARCHIVED
    
    private LocalDateTime createdAt;
    private LocalDateTime updatedAt;
}
```

**Entité : ContentRecommendation**
```java
@Entity
@Table(name = "content_recommendations")
public class ContentRecommendation {
    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private Long id;
    
    @ManyToOne
    private TarlGroup group; // Groupe TARL ciblé
    
    @ManyToOne
    private PedagogicalContent content; // Contenu recommandé
    
    private Float recommendationScore; // Score 0-1
    
    @Column(columnDefinition = "TEXT")
    private String explanation; // Pourquoi ce contenu est recommandé
    
    @Enumerated(EnumType.STRING)
    private RecommendationStatus status; // PENDING, ACCEPTED, REJECTED
    
    private LocalDateTime generatedAt;
    
    @ManyToOne
    private User reviewedBy; // Enseignant ayant validé/rejeté
    
    private LocalDateTime reviewedAt;
}
```

#### B. Algorithme de Recommandation Hybride

**Score de Pertinence des Lacunes** :

```python
def calculate_gap_relevance(group_weaknesses, content_axes):
    """
    Calcule à quel point le contenu cible les lacunes du groupe.
    
    Args:
        group_weaknesses: Liste des axes faibles du groupe ['CALCUL', 'MESURES']
        content_axes: Axes ciblés par le contenu (principal + secondaires)
    
    Returns:
        Score 0-1
    """
    if not group_weaknesses:
        return 0.5  # Pas de lacune identifiée
    
    # Compte combien d'axes faibles sont couverts par le contenu
    coverage = sum(1 for axis in group_weaknesses if axis in content_axes)
    
    return coverage / len(group_weaknesses)
```

**Score de Difficulté Adaptée** :

```python
def calculate_difficulty_match(group_tarl_level, content_difficulty, content_target_level):
    """
    Calcule l'adéquation difficulté contenu ↔ niveau groupe.
    
    Returns:
        Score 0-1
    """
    # Correspondance idéale : niveau groupe = niveau cible du contenu
    if group_tarl_level == content_target_level:
        return 1.0
    
    # Légèrement au-dessus (challenge) : acceptable
    elif (group_tarl_level == 'DEBUTANT' and content_target_level == 'INTERMEDIAIRE') or \
         (group_tarl_level == 'INTERMEDIAIRE' and content_target_level == 'AVANCE') or \
         (group_tarl_level == 'AVANCE' and content_target_level == 'EXCELLENT'):
        return 0.7
    
    # Trop facile ou trop difficile : faible score
    else:
        return 0.3
```

**Score de Succès de Groupes Similaires** (Collaborative Filtering) :

```python
def calculate_collaborative_score(group_id, content_id, historical_data):
    """
    Calcule le taux de réussite de groupes similaires sur ce contenu.
    
    Args:
        group_id: ID du groupe actuel
        content_id: ID du contenu
        historical_data: Historique d'utilisation des contenus
    
    Returns:
        Score 0-1
    """
    # Trouver les groupes similaires (même niveau TARL, profil proche)
    similar_groups = find_similar_groups(group_id, historical_data)
    
    if not similar_groups:
        return 0.5  # Pas d'historique, score neutre
    
    # Calculer le taux de réussite moyen sur ce contenu
    success_rates = []
    for sim_group in similar_groups:
        if content_id in historical_data[sim_group]:
            success_rate = historical_data[sim_group][content_id]['success_rate']
            success_rates.append(success_rate)
    
    if not success_rates:
        return 0.5
    
    return np.mean(success_rates)
```

**Score Final de Recommandation** :

```python
def calculate_recommendation_score(group, content, historical_data):
    """
    Calcule le score final de recommandation (0-1).
    """
    # 1. Pertinence des lacunes (40%)
    gap_score = calculate_gap_relevance(group['weaknesses'], content['axes'])
    
    # 2. Difficulté adaptée (30%)
    difficulty_score = calculate_difficulty_match(group['tarl_level'], content['difficulty'], content['target_level'])
    
    # 3. Succès de groupes similaires (20%)
    collaborative_score = calculate_collaborative_score(group['id'], content['id'], historical_data)
    
    # 4. Nouveauté (10%)
    novelty_score = 1.0 if content['id'] not in group['used_contents'] else 0.3
    
    # Score final pondéré
    final_score = (
        0.4 * gap_score +
        0.3 * difficulty_score +
        0.2 * collaborative_score +
        0.1 * novelty_score
    )
    
    return final_score
```

---

### 3.3.5 Tableau de Bord Enseignant et Suivi de Progression

**Objectif** : Fournir aux enseignants une vision claire et actionnable de l'état de leur classe et de la progression de chaque élève.

#### A. Composants du Dashboard Enseignant

**1. Vue d'Ensemble de la Classe**

**Éléments affichés** :
```
┌─────────────────────────────────────────────────────┐
│  Classe CE3-A - Dashboard Enseignant                │
├─────────────────────────────────────────────────────┤
│  📊 Statistiques Globales                           │
│  ├─ Effectif: 28 élèves                             │
│  ├─ Score moyen dernier test: 68.5%                 │
│  ├─ Taux de participation: 96% (27/28)              │
│  └─ Progression moyenne: +8.2% depuis 1 mois        │
│                                                      │
│  🎯 Répartition TARL (Camembert):                   │
│  ├─ Débutant:       7 élèves (25%)                  │
│  ├─ Intermédiaire: 12 élèves (43%)                  │
│  ├─ Avancé:         7 élèves (25%)                  │
│  └─ Excellent:      2 élèves (7%)                   │
│                                                      │
│  📈 Scores par Axe (Graphique en Barres):           │
│  ├─ Numération:      72%  ▓▓▓▓▓▓▓░░░                │
│  ├─ Calcul:          65%  ▓▓▓▓▓▓░░░░                │
│  ├─ Mesures:         70%  ▓▓▓▓▓▓▓░░░                │
│  ├─ Géométrie:       75%  ▓▓▓▓▓▓▓▓░░                │
│  ├─ Données:         68%  ▓▓▓▓▓▓▓░░░                │
│  └─ Problèmes:       62%  ▓▓▓▓▓▓░░░░                │
│                                                      │
│  🚨 Alertes (3):                                     │
│  ├─ 🔴 Ahmed: Stagnation depuis 3 semaines          │
│  ├─ 🟠 Fatima: Baisse de 12% en Calcul              │
│  └─ 🟠 Youssef: Participation faible (60%)          │
│                                                      │
│  🤖 Recommandations IA du jour:                     │
│  └─ "Groupe Intermédiaire: Renforcer les fractions" │
│      [Voir les contenus recommandés]                │
└─────────────────────────────────────────────────────┘
```

**2. Vue Détaillée d'un Groupe TARL**

```
┌─────────────────────────────────────────────────────┐
│  Groupe "Champions" - Niveau Intermédiaire          │
├─────────────────────────────────────────────────────┤
│  👥 Élèves (12):                                     │
│  ├─ Ahmed ALAMI       (Score: 68%, Tend: ↗️ +5%)    │
│  ├─ Fatima BENNANI    (Score: 64%, Tend: → +1%)     │
│  ├─ ...                                             │
│  └─ Youssef ZIANI     (Score: 71%, Tend: ↗️ +7%)    │
│                                                      │
│  📊 Profil du Groupe:                               │
│  ├─ Score moyen: 67.8%                              │
│  ├─ Forces: Géométrie (78%), Numération (72%)       │
│  ├─ Faiblesses: Calcul (58%), Problèmes (62%)       │
│  └─ Temps moyen: 95 secondes/question               │
│                                                      │
│  🎯 Contenus Recommandés (Top 5):                   │
│  ├─ 1. "Multiplication à 2 chiffres" (Score: 0.89)  │
│  │     [Accepter] [Modifier] [Rejeter]              │
│  ├─ 2. "Résolution de problèmes guidés" (0.85)      │
│  │     [Accepter] [Modifier] [Rejeter]              │
│  ├─ ...                                             │
│  └─ 5. "Calcul mental interactif" (0.78)            │
│      [Accepter] [Modifier] [Rejeter]                │
│                                                      │
│  📅 Prochaine Session TARL: Mercredi 10h-11h        │
│  [Programmer une activité] [Exporter la liste]      │
└─────────────────────────────────────────────────────┘
```

**3. Fiche Individuelle d'un Élève**

```
┌─────────────────────────────────────────────────────┐
│  Ahmed ALAMI - CE3-A                                │
│  Niveau TARL: Intermédiaire                         │
├─────────────────────────────────────────────────────┤
│  📊 Profil de Compétences (Graphique Radar):        │
│                                                      │
│               Numération (72%)                       │
│                     /\                              │
│                    /  \                             │
│      Problèmes    /    \    Calcul                  │
│         (62%)    |      |   (58%)                   │
│                  |  🎯  |                           │
│        Données   |      |   Mesures                 │
│         (68%)     \    /    (70%)                   │
│                    \  /                             │
│                     \/                              │
│               Géométrie (78%)                        │
│                                                      │
│  📈 Évolution du Score (Graphique Linéaire):        │
│  100% ┤                                             │
│   80% ┤              ●────●                         │
│   60% ┤        ●────●                               │
│   40% ┤  ●────●                                     │
│   20% ┤                                             │
│    0% └────────────────────────────                 │
│       Sep   Oct   Nov   Dec                         │
│                                                      │
│  🎯 Progrès: +15% depuis septembre                  │
│  📅 Derniers tests (3):                             │
│  ├─ 05/12: 71% (Niveau Intermédiaire) ↗️            │
│  ├─ 15/11: 68% (Niveau Intermédiaire) →             │
│  └─ 10/10: 65% (Niveau Débutant→Intermédiaire)      │
│                                                      │
│  🏆 Badges obtenus (5):                             │
│  🥉 Persévérant   🥈 Maître Géométrie  ⭐ Progrès+  │
│                                                      │
│  🤖 Prédiction IA:                                  │
│  "Ahmed a 72% de chances d'atteindre le niveau      │
│   Avancé dans les 4 prochaines semaines."           │
│                                                      │
│  💡 Recommandations:                                │
│  ├─ Focus sur le Calcul (axe le plus faible)        │
│  ├─ Exercices quotidiens de 10 minutes              │
│  └─ Utiliser sa force en Géométrie pour motiver    │
│                                                      │
│  📝 Notes de l'enseignant:                          │
│  [Zone de texte libre pour annotations qualitatives]│
│  "Ahmed est motivé mais manque de rigueur dans      │
│   les calculs. Encourage-le à vérifier ses réponses."│
│                                                      │
│  [Envoyer un message] [Assigner un exercice]        │
└─────────────────────────────────────────────────────┘
```

---

### 3.3.6 Module de Parcours et Progression Élève

**Objectif** : Permettre à chaque élève de suivre son parcours d'apprentissage personnalisé et visualiser sa progression.

#### A. Tableau de Bord Élève

```
┌─────────────────────────────────────────────────────┐
│  👋 Bonjour Ahmed !                [AR] [FR]  [🔔]  │
├─────────────────────────────────────────────────────┤
│  🎯 Ton Niveau: Intermédiaire ⭐⭐⭐                 │
│  ▓▓▓▓▓▓▓▓░░░░░░░ 65% vers Avancé                    │
│                                                      │
│  📊 Tes Compétences (Clic pour détails):            │
│  ┌──────────────────────────────────────┐           │
│  │         [Graphique Radar]            │           │
│  │     Voir section 3.3.5 ci-dessus     │           │
│  └──────────────────────────────────────┘           │
│                                                      │
│  📝 Tests Disponibles (1):                          │
│  ┌─────────────────────────────────────────┐        │
│  │ Test de Mathématiques - Novembre        │        │
│  │ 📅 Disponible jusqu'au 20/11            │        │
│  │ ⏱️ Durée: 40 minutes                    │        │
│  │ [Commencer le test] ───────────────────│        │
│  └─────────────────────────────────────────┘        │
│                                                      │
│  💪 Exercices Recommandés pour Toi (3):             │
│  ┌─────────────────────────────────────────┐        │
│  │ 🧮 Multiplication à 2 chiffres          │        │
│  │ Difficulté: ⭐⭐  Temps: 15 min        │        │
│  │ [Commencer] ───────────────────────────│        │
│  └─────────────────────────────────────────┘        │
│  ┌─────────────────────────────────────────┐        │
│  │ 📐 Périmètre des figures                │        │
│  │ Difficulté: ⭐⭐⭐  Temps: 20 min      │        │
│  │ [Commencer] ───────────────────────────│        │
│  └─────────────────────────────────────────┘        │
│                                                      │
│  🏆 Tes Récompenses:                                │
│  ├─ Points XP: 1,250 / 1,500 pour Niveau Argent     │
│  ├─ Badges: 5 débloqués, 8 à débloquer              │
│  └─ [Voir tous mes badges]                          │
│                                                      │
│  🎯 Défi de la Semaine:                             │
│  "Résous 10 exercices de calcul"                    │
│  ▓▓▓▓░░░░░░ 4/10 complétés                          │
│  Récompense: Badge "Champion du Calcul" + 200 XP    │
└─────────────────────────────────────────────────────┘
```

---

**[FIN DE LA PARTIE 1 - ANALYSE DES BESOINS]**

---


