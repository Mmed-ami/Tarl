# 🎓 Plateforme TARL - Évaluation et Apprentissage Personnalisé

> Plateforme d'évaluation pédagogique basée sur la méthodologie TARL (Teaching at the Right Level) avec parcours d'apprentissage personnalisés.

[![Docker](https://img.shields.io/badge/Docker-Enabled-blue)](https://www.docker.com/)
[![Spring Boot](https://img.shields.io/badge/Spring%20Boot-3.1-green)](https://spring.io/projects/spring-boot)
[![React](https://img.shields.io/badge/React-18.2-blue)](https://reactjs.org/)
[![PostgreSQL](https://img.shields.io/badge/PostgreSQL-15-blue)](https://www.postgresql.org/)

---

## 📋 Table des matières

- [À propos](#-à-propos)
- [Architecture](#-architecture)
- [Prérequis](#-prérequis)
- [Démarrage rapide](#-démarrage-rapide)
- [Structure du projet](#-structure-du-projet)
- [Bases de données](#-bases-de-données)
- [API et Services](#-api-et-services)
- [Documentation](#-documentation)
- [Tests](#-tests)

---

## 🎯 À propos

La **Plateforme TARL** est une solution complète d'évaluation et d'apprentissage personnalisé pour l'enseignement primaire (CE1 à CE6). Elle implémente la méthodologie **TARL (Teaching at the Right Level)** développée par Pratham.

### Fonctionnalités principales

- ✅ **Tests de positionnement** pour 3 matières (Mathématiques, Français, Arabe)
- ✅ **Évaluation adaptative** avec 10 objectifs × 3 niveaux de difficulté par test
- ✅ **Parcours personnalisés** basés sur clustering K-means (3 parcours différenciés)
- ✅ **Gestion complète** des élèves, enseignants, classes et directeurs
- ✅ **Tableaux de bord** pour le suivi de la progression
- ✅ **Architecture microservices** scalable et maintenable
- ✅ **Support bilingue** français/arabe

---

## 🏗️ Architecture

### Architecture Microservices

```
┌──────────────────┐
│   Frontend       │  React (Port 3001)
│   (React/Vite)   │
└────────┬─────────┘
         │
         ▼
┌──────────────────┐
│  API Gateway     │  Spring Cloud Gateway (Port 8080)
│                  │  • Routing • Auth • CORS
└────────┬─────────┘
         │
    ┌────┴────┬─────────┬─────────┬─────────┐
    │         │         │         │         │
    ▼         ▼         ▼         ▼         ▼
┌───────┐ ┌───────┐ ┌───────┐ ┌───────┐ ┌───────┐
│ User  │ │Assess │ │  AI   │ │Content│ │Analytics│
│Service│ │Service│ │Service│ │Service│ │ Service │
│ :8081 │ │ :8082 │ │ :8083 │ │ :8084 │ │  :8085  │
└───┬───┘ └───┬───┘ └───┬───┘ └───┬───┘ └───┬───┘
    │         │         │         │         │
    └────┬────┴────┬────┴────┬────┴─────────┘
         │         │         │
         ▼         ▼         ▼
    ┌─────────────────────────┐    ┌────────┐
    │   PostgreSQL (6 BDD)    │    │ Redis  │
    │   Port: 5433            │    │ :6379  │
    └─────────────────────────┘    └────────┘
```

### Bases de données (PostgreSQL)

| Base de données | Service | Description |
|-----------------|---------|-------------|
| **tarl_users** | user-service | Utilisateurs, étudiants, enseignants, directeurs |
| **tarl_assessments** | assessment-service | Tests, questions, résultats (540 questions) |
| **tarl_content** | content-service | Contenus pédagogiques |
| **tarl_ai** | ai-service | Parcours d'apprentissage IA |
| **tarl_analytics** | analytics-service | Statistiques et métriques |
| **tarl_audit** | user-service | Logs d'audit système |

---

## 🔧 Prérequis

### Obligatoires
- **Docker** 20.10+ & **Docker Compose** 2.0+
- **Git** 2.30+

### Pour développement local (optionnel)
- **Java** 17+
- **Node.js** 18+ & **npm** 9+
- **Maven** 3.8+
- **PostgreSQL** 15+

---

## 🚀 Démarrage rapide

### 1️⃣ Cloner le projet

```bash
git clone https://github.com/Elbou-MoAmine/Tarl_Stidrak.git
cd Tarl_Stidrak
```

### 2️⃣ Lancer avec Docker (Recommandé)

```bash
# Démarrer tous les services
docker-compose up -d

# Vérifier le statut
docker-compose ps

# Voir les logs
docker-compose logs -f
```

### 3️⃣ Accéder à la plateforme

| Service | URL | Description |
|---------|-----|-------------|
| **Frontend** | http://localhost:3001 | Interface utilisateur |
| **API Gateway** | http://localhost:8080 | Point d'entrée API |
| **PostgreSQL** | localhost:5433 | Base de données |
| **Redis** | localhost:6379 | Cache |

### 4️⃣ Comptes de test

#### Directeur
- **Email:** `abderrahmane.elbouhali@tarl.ma`
- **Mot de passe:** `elbouhali2025!`
- **Rôle:** Accès complet à la plateforme

#### Enseignant
- **Email:** `salima.bougar-enseignant@tarl.ma`
- **Mot de passe:** `bougar2025!`
- **Matière:** Mathématiques CE6

#### Étudiant
- **Email:** `hicham.oukas@tarl.ma`
- **Mot de passe:** `oukas2025!`
- **Niveau:** CE6

---

## 📁 Structure du projet

```
Plateforme_Tarl/
├── backend/                    # Services Spring Boot
│   ├── auth-service/          # Service utilisateurs (port 8081)
│   ├── assessment-service/    # Service évaluations (port 8082)
│   ├── ai-service/           # Service IA (port 8083)
│   ├── content-service/      # Service contenus (port 8084)
│   ├── analytics-service/    # Service analytics (port 8085)
│   └── gateway-service/      # API Gateway (port 8080)
│
├── frontend/                  # Application React
│   ├── src/
│   │   ├── components/       # Composants réutilisables
│   │   ├── pages/           # Pages principales
│   │   ├── services/        # Services API
│   │   └── config/          # Configuration
│   └── public/
│
├── database/                  # Scripts SQL
│   ├── schema-tarl-assessments-v2.sql
│   ├── user-service-schema.sql
│   ├── migrations/          # Migrations
│   └── README.md
│
├── docs/                     # Documentation
├── archive/                  # Archives (backups, anciennes versions)
├── rapport_pfe/             # Rapport académique
├── banque_questions/        # Questions pédagogiques
│
├── docker-compose.yml       # Configuration Docker
├── .gitignore
└── README.md
```

---

## 🗄️ Bases de données

### Accès Docker PostgreSQL

```bash
# Se connecter à PostgreSQL via Docker
docker exec -it tarl_postgres psql -U postgres -d tarl_assessments

# Lister les tables
\dt

# Voir les tests disponibles
SELECT level, subject, test_name FROM placement_tests;
```

### Structure tarl_assessments (Exemple)

| Table | Lignes | Description |
|-------|--------|-------------|
| placement_tests | 18 | Tests CE1-CE6 × 3 matières |
| objectives | 180 | 10 objectifs par test |
| questions | 540 | 30 questions par test (3 par objectif) |
| test_results | - | Résultats des élèves |
| student_levels | 2481+ | Niveaux pédagogiques |
| learning_paths | - | 3 parcours différenciés |

📖 **Documentation complète:** [STRUCTURE_BASE_DONNEES_TARL.md](./STRUCTURE_BASE_DONNEES_TARL.md)

---

## 🔌 API et Services

### Gateway API

**Base URL:** `http://localhost:8080/api`

#### Authentification
```bash
POST /api/auth/login
POST /api/auth/register
POST /api/auth/refresh
```

#### Tests et Évaluations
```bash
GET  /api/assessments/tests              # Liste des tests
GET  /api/assessments/tests/{id}         # Détails d'un test
POST /api/assessments/sessions           # Démarrer une session
POST /api/assessments/submit             # Soumettre les réponses
GET  /api/assessments/results/{studentId} # Résultats d'un élève
```

#### Parcours d'apprentissage
```bash
GET  /api/learning-paths/{studentId}     # Parcours d'un élève
POST /api/learning-paths/assign          # Assigner un parcours
```

#### Gestion des utilisateurs
```bash
GET  /api/users/students                 # Liste des élèves
GET  /api/users/teachers                 # Liste des enseignants
GET  /api/users/profile                  # Profil utilisateur
```

---

## 📚 Documentation

| Document | Description |
|----------|-------------|
| [STRUCTURE_BASE_DONNEES_TARL.md](./STRUCTURE_BASE_DONNEES_TARL.md) | Architecture complète des 6 bases de données |
| [GUIDE_VISUALISATION_BASES_DONNEES.md](./GUIDE_VISUALISATION_BASES_DONNEES.md) | Guide de visualisation BDD |
| [database/README.md](./database/README.md) | Scripts SQL et migrations |
| [🧹_RAPPORT_NETTOYAGE_18_OCT_2025.md](./🧹_RAPPORT_NETTOYAGE_18_OCT_2025.md) | Rapport de nettoyage du projet |

---

## 🧪 Tests

### Vérifier le système

```bash
# Vérifier les conteneurs Docker
docker-compose ps

# Vérifier la base de données
docker exec -it tarl_postgres psql -U postgres -d tarl_assessments -c "\dt"

# Vérifier les services
curl http://localhost:8080/actuator/health
```

### Tests d'intégration

```bash
# Backend (chaque service)
cd backend/assessment-service
./mvnw test

# Frontend
cd frontend
npm test
```

---

## 🛠️ Commandes utiles

### Docker

```bash
# Démarrer
docker-compose up -d

# Arrêter
docker-compose down

# Rebuild après modifications
docker-compose up -d --build

# Voir les logs
docker-compose logs -f [service-name]

# Restart un service
docker-compose restart [service-name]
```

### Base de données

```bash
# Backup
docker exec tarl_postgres pg_dump -U postgres tarl_assessments > backup.sql

# Restore
docker exec -i tarl_postgres psql -U postgres tarl_assessments < backup.sql

# Accès psql
docker exec -it tarl_postgres psql -U postgres -d tarl_assessments
```

---

## 🤝 Contribution

1. Travailler uniquement dans les dossiers principaux : `backend/`, `frontend/`, `database/`, `docs/`
2. Ne pas ajouter de fichiers temporaires à la racine
3. Toujours utiliser Docker pour accéder aux bases de données
4. Respecter les conventions de nommage
5. Documenter les changements importants

---

## 📊 Statistiques du projet

- **6** microservices Spring Boot
- **6** bases de données PostgreSQL
- **18** tests de positionnement (CE1-CE6 × 3 matières)
- **540** questions pédagogiques
- **3** parcours d'apprentissage différenciés
- **2481+** élèves enregistrés

---

## 📄 Licence

Ce projet est développé dans le cadre d'un Projet de Fin d'Études (PFE).

---

## 📧 Support

Pour toute question:
- Consulter la [documentation](./docs/)
- Vérifier les [archives](./archive/) pour l'historique
- Consulter le [rapport PFE](./rapport_pfe/)

---

**Dernière mise à jour:** 18 Octobre 2025  
**Version:** 2.0  
**Statut:** ✅ Production Ready
