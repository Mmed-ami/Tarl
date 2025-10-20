# 🔍 Guide de Comparaison des Bases de Données

Ce guide explique comment comparer la base de données **tarl_assessments** entre votre instance **LOCALE** et **DOCKER**.

---

## 📋 Table des Matières

1. [Vue d'ensemble](#vue-densemble)
2. [Prérequis](#prérequis)
3. [Configuration](#configuration)
4. [Utilisation](#utilisation)
5. [Interprétation des résultats](#interprétation-des-résultats)
6. [Résolution des problèmes](#résolution-des-problèmes)

---

## 🎯 Vue d'ensemble

Le système TARL utilise PostgreSQL pour stocker les données d'évaluation. Vous pouvez avoir :

- **Base de données LOCALE** : PostgreSQL installé localement sur votre machine (port **5432** par défaut)
- **Base de données DOCKER** : PostgreSQL dans un conteneur Docker (port **5433**)

Ces outils vous permettent de :
- ✅ Comparer la structure des tables
- ✅ Comparer le nombre d'enregistrements
- ✅ Identifier les différences entre les deux bases
- ✅ Vérifier l'intégrité des données

---

## 🔧 Prérequis

### 1. PostgreSQL Client (`psql`)

Vous devez avoir le client PostgreSQL installé. Vérifiez avec :

```powershell
psql --version
```

Si non installé, téléchargez-le depuis : https://www.postgresql.org/download/

### 2. PowerShell

Windows 10/11 inclut PowerShell par défaut.

### 3. Accès aux bases de données

Assurez-vous que :
- PostgreSQL local est démarré (si vous l'utilisez)
- Docker est démarré et les conteneurs sont en cours d'exécution

Pour vérifier Docker :
```powershell
docker ps
```

---

## ⚙️ Configuration

### Ports utilisés

| Base de données | Port | Host      |
|----------------|------|-----------|
| LOCALE         | 5432 | localhost |
| DOCKER         | 5433 | localhost |

### Identifiants

- **Base de données** : `tarl_assessments`
- **Utilisateur** : `postgres`
- **Mot de passe** : `SecureP@ssw0rd2023`

---

## 🚀 Utilisation

### Méthode 1 : Comparaison Automatique (Recommandée)

Double-cliquez sur le fichier :

```
📁 database/
  └─ 🔧 COMPARER_BASES_DONNEES.bat
```

Ce script va :
1. ✅ Tester la connexion aux deux bases
2. ✅ Lister toutes les tables
3. ✅ Comparer le nombre d'enregistrements
4. ✅ Analyser les tables importantes
5. ✅ Générer un rapport détaillé

### Méthode 2 : Analyse SQL Manuelle

Pour analyser une base spécifique :

**Base LOCALE :**
```powershell
psql -h localhost -p 5432 -U postgres -d tarl_assessments -f COMPARER_BASES_DONNEES.sql
```

**Base DOCKER :**
```powershell
psql -h localhost -p 5433 -U postgres -d tarl_assessments -f COMPARER_BASES_DONNEES.sql
```

### Méthode 3 : PowerShell Direct

```powershell
cd database
.\COMPARER_BASES_DONNEES.ps1
```

---

## 📊 Interprétation des Résultats

### 1. État des Connexions

```
✅ Connexion LOCALE réussie
✅ Connexion DOCKER réussie
```

Si une connexion échoue, vérifiez que PostgreSQL est démarré.

### 2. Comparaison des Tables

Le script affiche un tableau comme celui-ci :

| Table                    | Local | Docker | Différence | Statut |
|--------------------------|-------|--------|------------|--------|
| placement_tests          | 18    | 18     | 0          | ✅     |
| objectives               | 180   | 180    | 0          | ✅     |
| questions                | 540   | 450    | -90        | ⬇️      |
| test_sessions            | 25    | 30     | +5         | ⬆️      |
| test_results             | 25    | 30     | +5         | ⬆️      |

**Légende :**
- ✅ : Identique (pas de différence)
- ⬆️  : Plus d'enregistrements dans Docker
- ⬇️  : Moins d'enregistrements dans Docker

### 3. Tables Importantes

Le script analyse en détail :

1. **placement_tests** : Tests de positionnement par niveau (CE1-CE6) et matière
2. **objectives** : 10 objectifs d'apprentissage par test
3. **questions** : 3 questions par objectif (30 questions/test)
4. **test_sessions** : Sessions de test des élèves
5. **student_answers** : Réponses détaillées
6. **test_results** : Résultats globaux

### 4. Vérification de l'Ancien Schéma

```
⚠️  Table assessments_tarl trouvée dans LOCAL
```

Si cette table existe, c'est l'ancien schéma (avant migration V2). Elle peut être supprimée si la migration est complète.

```
✅ Table assessments_tarl non trouvée (migration V2 effectuée)
```

C'est le comportement attendu après la migration.

---

## 🔍 Cas d'Usage

### Cas 1 : Synchronisation après Migration

Vous avez migré la base Docker mais pas la base locale :

**Résultat attendu :**
- DOCKER : Nouveau schéma V2 (placement_tests, objectives, questions...)
- LOCAL : Ancien schéma (assessments_tarl)

**Action :** Migrer la base locale avec le script de migration V2.

### Cas 2 : Vérification de Sauvegarde

Vous voulez vérifier que votre sauvegarde est à jour :

**Résultat attendu :**
- Toutes les tables doivent avoir le même nombre d'enregistrements (✅)

**Action :** Si des différences existent, effectuer une nouvelle sauvegarde.

### Cas 3 : Développement Local vs Production

Vous développez localement et voulez comparer avec Docker (pré-production) :

**Résultat attendu :**
- LOCAL peut avoir moins de données (environnement de test)
- DOCKER peut avoir plus de données (tests d'intégration)

**Action :** Documenter les différences pour traçabilité.

---

## 🛠️ Résolution des Problèmes

### Erreur : "psql : commande introuvable"

**Cause :** Client PostgreSQL non installé ou non dans le PATH

**Solution :**
1. Installez PostgreSQL : https://www.postgresql.org/download/
2. Ajoutez au PATH : `C:\Program Files\PostgreSQL\15\bin`

### Erreur : "Connexion refusée"

**Cause :** PostgreSQL n'est pas démarré ou le port est incorrect

**Solution :**

**Pour Docker :**
```powershell
docker-compose up -d postgres
```

**Pour LOCAL :**
- Démarrez le service PostgreSQL depuis les services Windows
- Ou utilisez pgAdmin

### Erreur : "Authentification échouée"

**Cause :** Mot de passe incorrect

**Solution :**
Vérifiez le mot de passe dans :
- `docker-compose.yml` pour Docker
- Configuration PostgreSQL locale pour LOCAL

### Erreur : "Base de données tarl_assessments n'existe pas"

**Cause :** La base n'a pas été créée

**Solution :**

**Pour Docker :**
```powershell
docker-compose down
docker-compose up -d postgres
```

Le script `init-db.sql` créera automatiquement les bases.

**Pour LOCAL :**
```sql
CREATE DATABASE tarl_assessments;
```

### Tables Manquantes

**Cause :** Schéma non initialisé

**Solution :**
Exécutez le script de création du schéma :

```powershell
psql -h localhost -p 5433 -U postgres -d tarl_assessments -f schema-tarl-assessments-v2.sql
```

---

## 📚 Fichiers Créés

| Fichier | Description |
|---------|-------------|
| `COMPARER_BASES_DONNEES.bat` | Lanceur Windows (double-clic) |
| `COMPARER_BASES_DONNEES.ps1` | Script PowerShell principal |
| `COMPARER_BASES_DONNEES.sql` | Analyse SQL détaillée |
| `README_COMPARAISON_BASES_DONNEES.md` | Ce guide |

---

## 🎯 Commandes Rapides

### Comparer les bases
```powershell
.\COMPARER_BASES_DONNEES.bat
```

### Analyser uniquement Docker
```powershell
psql -h localhost -p 5433 -U postgres -d tarl_assessments -f COMPARER_BASES_DONNEES.sql
```

### Analyser uniquement LOCAL
```powershell
psql -h localhost -p 5432 -U postgres -d tarl_assessments -f COMPARER_BASES_DONNEES.sql
```

### Compter les enregistrements d'une table
```powershell
psql -h localhost -p 5433 -U postgres -d tarl_assessments -c "SELECT COUNT(*) FROM placement_tests;"
```

---

## 📞 Support

Pour toute question ou problème :

1. Consultez d'abord ce guide
2. Vérifiez les logs Docker : `docker-compose logs postgres`
3. Vérifiez les logs PostgreSQL local : `C:\Program Files\PostgreSQL\15\data\log`

---

## ✅ Checklist de Vérification

Avant de considérer les bases comme synchronisées :

- [ ] Les deux connexions réussissent
- [ ] Le même nombre de tables existe
- [ ] `placement_tests` : Même nombre d'enregistrements
- [ ] `objectives` : Même nombre d'enregistrements (devrait être 180 pour 18 tests × 10 objectifs)
- [ ] `questions` : Même nombre d'enregistrements (devrait être 540 pour 18 tests × 30 questions)
- [ ] `learning_paths` : Même nombre d'enregistrements (devrait être 54 pour 18 tests × 3 parcours)
- [ ] L'ancienne table `assessments_tarl` n'existe plus (migration V2 complète)

---

## 📈 Statistiques Attendues (Système Complet)

| Table | Nombre Attendu | Description |
|-------|----------------|-------------|
| placement_tests | 18 | 6 niveaux × 3 matières |
| objectives | 180 | 18 tests × 10 objectifs |
| questions | 540 | 180 objectifs × 3 questions |
| learning_paths | 54 | 18 tests × 3 parcours |
| test_sessions | Variable | Dépend des tests passés |
| test_results | Variable | Dépend des tests complétés |
| student_answers | Variable | Dépend des réponses |

---

**Dernière mise à jour :** 18 octobre 2025  
**Version :** 1.0  
**Plateforme :** TARL - École Fakih Abdessalam Ezzahraoui

