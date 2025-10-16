# Plateforme TARL - Projet Organisé

## 📁 Structure du Projet

```
Plateforme_Tarl/
├── backend/              # Code backend (services Spring Boot)
├── frontend/             # Code frontend (React/Angular)
├── database/             # Scripts de base de données
├── docs/                 # Documentation officielle
├── archive/              # Fichiers archivés (voir ci-dessous)
├── node_modules/         # Dépendances Node.js
├── docker-compose.yml    # Configuration Docker
└── package.json          # Configuration npm
```

## 📚 Documentation

La documentation principale se trouve dans le dossier `docs/`. Les guides de développement et de déploiement y sont disponibles.

## 🗂️ Structure d'Archive

Les fichiers temporaires, scripts de migration et documentation intermédiaire ont été organisés dans `archive/` :

### Archive Structure

```
archive/
├── documentation-md/        # Documentation et guides temporaires (111 fichiers)
│   ├── Guides de tests et d'intégration
│   ├── Documentation des API
│   ├── Analyses de base de données
│   └── Instructions de configuration
│
├── scripts-bat-ps1/        # Scripts PowerShell et Batch (30 fichiers)
│   ├── Scripts de démarrage
│   ├── Scripts de diagnostic
│   └── Scripts d'importation
│
├── scripts-sql-temp/       # Scripts SQL temporaires (36 fichiers)
│   ├── Scripts de migration
│   ├── Scripts d'importation de données
│   └── Scripts de création de tables
│
├── fichiers-excel/         # Fichiers Excel d'export (83 fichiers)
│   ├── Identifiants élèves par classe
│   ├── Codes de connexion
│   └── Affectations pédagogiques
│
├── fichiers-csv/           # Fichiers CSV d'export (5 fichiers)
│   ├── Données étudiants
│   ├── Classes extraites
│   └── Équipes par niveau
│
├── backups/                # Fichiers de sauvegarde (5 fichiers)
│   ├── Sauvegardes SQL
│   └── Sauvegardes de configuration
│
├── scripts-python-temp/    # Scripts Python temporaires (18 fichiers)
│   ├── Scripts d'export
│   ├── Scripts d'extraction de données
│   └── Scripts d'analyse
│
└── fichiers-texte/         # Fichiers texte et PDF temporaires (3 fichiers)
    ├── Extractions PDF
    └── Contenus temporaires
```

## 🚀 Démarrage Rapide

### Prérequis
- Java 17 ou supérieur
- Node.js 18 ou supérieur
- PostgreSQL 14 ou supérieur
- Docker (optionnel)

### Lancer le projet

**Avec Docker :**
```bash
docker-compose up
```

**Sans Docker :**

1. Backend :
```bash
cd backend
./mvnw spring-boot:run
```

2. Frontend :
```bash
cd frontend
npm install
npm start
```

## 📊 Base de Données

Les scripts de base de données se trouvent dans le dossier `database/`. Les scripts de migration historiques sont dans `archive/scripts-sql-temp/`.

## 🔧 Configuration

- Configuration backend : `backend/src/main/resources/application.properties`
- Configuration frontend : `frontend/src/config/`
- Variables d'environnement : `.env` (à créer à partir de `.env.example`)

## 📝 Notes sur l'Archivage

Date d'archivage : 14 octobre 2025

**287 fichiers** ont été archivés et organisés dans des dossiers thématiques pour :
- Nettoyer le répertoire racine du projet
- Faciliter la navigation et la maintenance
- Préserver l'historique de développement
- Maintenir une structure claire et professionnelle

Les fichiers archivés restent accessibles si nécessaire mais ne sont plus dans le flux de développement actif.

## 🤝 Contribution

Pour contribuer au projet :
1. Travailler uniquement dans les dossiers principaux (`backend/`, `frontend/`, `database/`, `docs/`)
2. Ne pas ajouter de fichiers temporaires dans le répertoire racine
3. Utiliser les dossiers d'archive si nécessaire pour l'historique

## 📧 Contact

Pour toute question sur la structure du projet, consulter la documentation dans `docs/` ou les archives.
