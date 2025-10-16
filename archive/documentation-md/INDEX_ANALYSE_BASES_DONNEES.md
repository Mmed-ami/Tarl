# 📚 INDEX - DOCUMENTATION BASES DE DONNÉES PLATEFORME TARL

**Centre de documentation complet pour les bases de données de la Plateforme TARL**

---

## 🎯 NAVIGATION RAPIDE

### 📖 Documents d'Analyse

| Document | Description | Utilisation Recommandée |
|----------|-------------|-------------------------|
| **[ANALYSE_BASES_DONNEES_COMPLETE.md](ANALYSE_BASES_DONNEES_COMPLETE.md)** | Analyse exhaustive de toutes les bases de données | Comprendre l'architecture complète |
| **[SCHEMA_VISUEL_BASES_DONNEES.md](SCHEMA_VISUEL_BASES_DONNEES.md)** | Schémas visuels et diagrammes ASCII | Visualiser les relations et structures |
| **[GUIDE_RAPIDE_BASES_DONNEES.md](GUIDE_RAPIDE_BASES_DONNEES.md)** | Commandes et requêtes courantes | Référence quotidienne pour développeurs |
| **[DATABASE_SCHEMA.sql](DATABASE_SCHEMA.sql)** | Schéma SQL complet de tarl_users | Référence technique détaillée |

---

## 🗂️ STRUCTURE DE LA DOCUMENTATION

### 1️⃣ ANALYSE_BASES_DONNEES_COMPLETE.md
**📄 Type:** Documentation Complète  
**📏 Contenu:** ~900 lignes

#### Contenu Principal:
- Vue d'ensemble de l'architecture
- Détail des 5 bases de données
- Structure complète de tarl_users (22 tables)
- Types énumérés et données spéciales
- Relations inter-bases
- Statistiques et volumétrie
- Optimisations et performances
- Recommandations de sécurité

#### Quand l'utiliser?
✅ Découvrir le projet pour la première fois  
✅ Comprendre l'architecture microservices  
✅ Planifier des évolutions  
✅ Formation de nouveaux développeurs  
✅ Audit de sécurité  

---

### 2️⃣ SCHEMA_VISUEL_BASES_DONNEES.md
**📄 Type:** Documentation Visuelle  
**📏 Contenu:** ~1200 lignes

#### Contenu Principal:
- Diagrammes ASCII de l'architecture
- Schémas détaillés de chaque module:
  - 🏫 Établissements & Utilisateurs
  - 📝 Tests & Évaluations H5P
  - 👥 Groupes TARL & IA
  - 📚 Contenu Pédagogique
  - 🏆 Gamification (Badges)
  - 🚨 Alertes & Prédictions
  - 📈 Analytics & Historique
- Relations inter-bases illustrées
- Volumétrie estimée
- Checklist de maintenance

#### Quand l'utiliser?
✅ Comprendre les relations entre tables  
✅ Visualiser l'architecture rapidement  
✅ Présenter le projet à des parties prenantes  
✅ Identifier les dépendances  
✅ Planifier des migrations  

---

### 3️⃣ GUIDE_RAPIDE_BASES_DONNEES.md
**📄 Type:** Guide Pratique  
**📏 Contenu:** ~800 lignes

#### Contenu Principal:
- Commandes de démarrage rapide
- Requêtes SQL courantes par base:
  - tarl_users (statistiques, tests, groupes, badges)
  - tarl_assessments (positionnement, sessions)
  - tarl_ai (parcours d'apprentissage)
  - tarl_content (ressources)
  - tarl_analytics (performances)
- Opérations de maintenance (backup, restauration)
- Monitoring et logs
- Dépannage rapide
- Scripts PowerShell utiles

#### Quand l'utiliser?
✅ Opérations quotidiennes  
✅ Requêtes de diagnostic  
✅ Extraction de statistiques  
✅ Backup/restauration  
✅ Résolution de problèmes  

---

### 4️⃣ DATABASE_SCHEMA.sql
**📄 Type:** Schéma SQL Source  
**📏 Contenu:** ~900 lignes

#### Contenu Principal:
- Extensions PostgreSQL
- 13 types ENUM
- 22 tables principales
- 2 vues matérialisées
- Fonctions et triggers
- Index et contraintes
- Données de seed (badges)
- Scripts de maintenance

#### Quand l'utiliser?
✅ Créer/recréer la base tarl_users  
✅ Référence pour types de données  
✅ Comprendre les triggers  
✅ Modifier le schéma  
✅ Développement de migrations  

---

## 🔍 RECHERCHE PAR SUJET

### Architecture & Conception
| Sujet | Document Principal | Section |
|-------|-------------------|---------|
| Vue d'ensemble architecture | ANALYSE_BASES_DONNEES_COMPLETE | § VUE D'ENSEMBLE |
| Diagrammes architecture | SCHEMA_VISUEL_BASES_DONNEES | § VUE D'ENSEMBLE ARCHITECTURE |
| Microservices | ANALYSE_BASES_DONNEES_COMPLETE | § Architecture Globale |
| Relations inter-bases | SCHEMA_VISUEL_BASES_DONNEES | § RELATIONS INTER-BASES |

### Bases de Données Spécifiques
| Base | Analyse | Schéma | Requêtes |
|------|---------|--------|----------|
| tarl_users | ANALYSE § 1️⃣ | SCHEMA_VISUEL § 1️⃣ | GUIDE § tarl_users |
| tarl_assessments | ANALYSE § 2️⃣ | SCHEMA_VISUEL § 2️⃣ | GUIDE § tarl_assessments |
| tarl_ai | ANALYSE § 3️⃣ | SCHEMA_VISUEL § 3️⃣ | GUIDE § tarl_ai |
| tarl_content | ANALYSE § 4️⃣ | SCHEMA_VISUEL § 4️⃣ | GUIDE § tarl_content |
| tarl_analytics | ANALYSE § 5️⃣ | SCHEMA_VISUEL § 5️⃣ | GUIDE § tarl_analytics |

### Modules Fonctionnels
| Module | Schéma Visuel | SQL Source |
|--------|---------------|------------|
| Utilisateurs & Auth | § MODULE ÉTABLISSEMENTS | DATABASE_SCHEMA (users, eleves) |
| Tests H5P | § MODULE TESTS & ÉVALUATIONS | DATABASE_SCHEMA (questions, tests) |
| Groupes TARL | § MODULE GROUPES TARL | DATABASE_SCHEMA (groupes_tarl) |
| Contenu | § MODULE CONTENU PÉDAGOGIQUE | DATABASE_SCHEMA (contenus_pedagogiques) |
| Gamification | § MODULE GAMIFICATION | DATABASE_SCHEMA (badges) |
| Alertes IA | § MODULE ALERTES | DATABASE_SCHEMA (alertes) |

### Opérations
| Opération | Document | Section |
|-----------|----------|---------|
| Connexion aux bases | GUIDE_RAPIDE | § DÉMARRAGE RAPIDE |
| Requêtes courantes | GUIDE_RAPIDE | § BASE: * - REQUÊTES COURANTES |
| Backup/Restauration | GUIDE_RAPIDE | § OPÉRATIONS DE MAINTENANCE |
| Monitoring | GUIDE_RAPIDE | § MONITORING & LOGS |
| Dépannage | GUIDE_RAPIDE | § DÉPANNAGE RAPIDE |

### Performances & Optimisation
| Sujet | Document | Section |
|-------|----------|---------|
| Optimisations actives | ANALYSE | § Points Forts |
| Index | DATABASE_SCHEMA | Indexes sur chaque table |
| Vues matérialisées | SCHEMA_VISUEL | § VUES MATÉRIALISÉES |
| Connection pooling | ANALYSE | § BASE 1: tarl_users |
| Maintenance | SCHEMA_VISUEL | § CHECKLIST MAINTENANCE |

---

## 📊 LES 5 BASES EN UN COUP D'ŒIL

```
┌───────────────────┬────────┬──────────┬─────────────────────────┐
│ Base              │ Tables │ Service  │ Objectif Principal      │
├───────────────────┼────────┼──────────┼─────────────────────────┤
│ tarl_users        │   22   │ 8081     │ Users, Auth, Tests H5P  │
│ tarl_assessments  │    5   │ 8082     │ Tests Adaptatifs        │
│ tarl_ai           │    2   │ 8083     │ Parcours IA             │
│ tarl_content      │    1   │ 8084     │ Ressources Pédago       │
│ tarl_analytics    │    2   │ 8085     │ Statistiques            │
├───────────────────┼────────┼──────────┼─────────────────────────┤
│ TOTAL             │   32   │          │                         │
└───────────────────┴────────┴──────────┴─────────────────────────┘

+ 2 Vues Matérialisées (vue_stats_classes, vue_stats_eleves)
```

---

## 🎓 PARCOURS D'APPRENTISSAGE SUGGÉRÉS

### 🆕 Nouveau sur le Projet
1. Lire **ANALYSE_BASES_DONNEES_COMPLETE.md** - § VUE D'ENSEMBLE
2. Consulter **SCHEMA_VISUEL_BASES_DONNEES.md** - § VUE D'ENSEMBLE ARCHITECTURE
3. Tester quelques commandes du **GUIDE_RAPIDE_BASES_DONNEES.md**
4. Explorer **DATABASE_SCHEMA.sql** pour les détails techniques

### 👨‍💻 Développeur Backend
1. **SCHEMA_VISUEL** - Modules correspondant à votre service
2. **DATABASE_SCHEMA.sql** - Tables et relations de votre domaine
3. **GUIDE_RAPIDE** - Requêtes de développement
4. **ANALYSE** - Relations inter-bases si API entre services

### 📊 Analyste / Data Engineer
1. **ANALYSE** - § Statistiques & Volumétrie
2. **SCHEMA_VISUEL** - § MODULE ANALYTICS & HISTORIQUE
3. **GUIDE_RAPIDE** - § tarl_analytics - REQUÊTES COURANTES
4. **GUIDE_RAPIDE** - § Vues Matérialisées

### 🔐 DBA / Admin Système
1. **ANALYSE** - § Sécurité & Authentification
2. **GUIDE_RAPIDE** - § OPÉRATIONS DE MAINTENANCE
3. **GUIDE_RAPIDE** - § MONITORING & LOGS
4. **SCHEMA_VISUEL** - § CHECKLIST MAINTENANCE

### 🎨 Chef de Projet / Product Owner
1. **SCHEMA_VISUEL** - Diagrammes généraux
2. **ANALYSE** - § VUE D'ENSEMBLE et § Statistiques Globales
3. **ANALYSE** - § Recommandations

---

## 🔧 COMMANDES ESSENTIELLES

### Lancer les Services
```bash
# Démarrer PostgreSQL
docker-compose up -d postgres

# Démarrer tous les services
docker-compose up -d
```

### Connexion Rapide
```bash
# tarl_users (base principale)
docker exec -it tarl_postgres psql -U postgres -d tarl_users

# tarl_assessments
docker exec -it tarl_postgres psql -U postgres -d tarl_assessments

# Lister les bases TARL
docker exec -it tarl_postgres psql -U postgres -c "\l" | findstr tarl
```

### Diagnostic Rapide
```sql
-- Vérifier les 5 bases
SELECT datname FROM pg_database WHERE datname LIKE 'tarl_%';

-- Taille des bases
SELECT datname, pg_size_pretty(pg_database_size(datname))
FROM pg_database WHERE datname LIKE 'tarl_%';

-- Connexions actives
SELECT datname, count(*) FROM pg_stat_activity 
WHERE datname LIKE 'tarl_%' GROUP BY datname;
```

---

## 📚 RESSOURCES COMPLÉMENTAIRES

### Dans le Projet
| Fichier | Description |
|---------|-------------|
| `docker-compose.yml` | Configuration Docker des services |
| `database/init-db.sql` | Script d'initialisation auto |
| `database/*-schema.sql` | Schémas des services individuels |
| `backend/*/application.properties` | Configuration connexions BDD |
| `README.md` | Documentation générale du projet |

### Dossier database/
```
database/
├── init-db.sql                    # Init automatique
├── assessment-service-schema.sql   # Schéma assessments
├── ai-service-schema.sql          # Schéma IA
├── content-service-schema.sql     # Schéma content
├── analytics-service-schema.sql   # Schéma analytics
├── migrations/                    # Migrations SQL
└── README.md                      # Guide DB
```

---

## 🎯 CHEATSHEET PAR BESOIN

### Besoin: Comprendre l'architecture
→ **SCHEMA_VISUEL_BASES_DONNEES.md** § VUE D'ENSEMBLE ARCHITECTURE

### Besoin: Extraire des statistiques élèves
→ **GUIDE_RAPIDE_BASES_DONNEES.md** § BASE: tarl_users - Statistiques Élèves

### Besoin: Créer un nouveau test
→ **GUIDE_RAPIDE_BASES_DONNEES.md** § Créer un Test de Positionnement

### Besoin: Comprendre les groupes TARL
→ **SCHEMA_VISUEL_BASES_DONNEES.md** § MODULE GROUPES TARL & IA

### Besoin: Faire un backup
→ **GUIDE_RAPIDE_BASES_DONNEES.md** § Backup Bases de Données

### Besoin: Résoudre un problème de connexion
→ **GUIDE_RAPIDE_BASES_DONNEES.md** § DÉPANNAGE RAPIDE

### Besoin: Connaître le format des mots de passe
→ **ANALYSE_BASES_DONNEES_COMPLETE.md** § Sécurité & Authentification

### Besoin: Optimiser les performances
→ **ANALYSE_BASES_DONNEES_COMPLETE.md** § Optimisations & Performance

### Besoin: Ajouter une table
→ **DATABASE_SCHEMA.sql** (voir structure existante) + Créer migration

---

## 📞 SUPPORT & CONTACTS

### Documentation Générée
- **Date:** 11 Octobre 2025
- **Version:** 1.0
- **Plateforme:** Plateforme TARL - Enseignement Adaptatif

### En Cas de Questions
1. Consulter d'abord cette documentation
2. Vérifier les logs: `docker logs tarl_postgres`
3. Tester les commandes du GUIDE_RAPIDE
4. Consulter le README.md du projet

---

## 🔄 MISES À JOUR

### Historique
| Date | Version | Modifications |
|------|---------|---------------|
| 11 Oct 2025 | 1.0 | Création documentation initiale |

### Maintenance Documentation
Cette documentation doit être mise à jour lors de:
- ✅ Ajout/suppression de tables
- ✅ Modifications du schéma
- ✅ Nouvelles bases de données
- ✅ Changements d'architecture
- ✅ Nouvelles optimisations

---

## ✅ CHECKLIST UTILISATION

### ☑️ Premier Démarrage
- [ ] Lire ce fichier INDEX
- [ ] Parcourir ANALYSE_BASES_DONNEES_COMPLETE.md
- [ ] Consulter SCHEMA_VISUEL_BASES_DONNEES.md
- [ ] Tester commandes de GUIDE_RAPIDE_BASES_DONNEES.md
- [ ] Vérifier que les 5 bases existent
- [ ] Exécuter une requête simple sur chaque base

### ☑️ Développement
- [ ] SCHEMA_VISUEL pour comprendre les relations
- [ ] DATABASE_SCHEMA.sql pour les détails techniques
- [ ] GUIDE_RAPIDE pour les requêtes courantes
- [ ] Créer scripts de seed pour tests locaux

### ☑️ Production
- [ ] Configurer backups automatiques
- [ ] Mettre en place monitoring
- [ ] Tester restauration depuis backup
- [ ] Documenter procédures d'urgence
- [ ] Hardening sécurité (mots de passe BCrypt)

---

## 🎯 CONCLUSION

Cette documentation complète couvre:
- ✅ **5 bases de données** PostgreSQL
- ✅ **32 tables** + 2 vues matérialisées
- ✅ Architecture **microservices**
- ✅ **Commandes pratiques** pour tous les besoins
- ✅ **Schémas visuels** pour comprendre rapidement
- ✅ **Recommandations** de sécurité et performance

**Bonne exploration de la Plateforme TARL! 🚀**

---

**📖 Navigation:**
- [🏠 Retour au README principal](README.md)
- [📊 Analyse Complète](ANALYSE_BASES_DONNEES_COMPLETE.md)
- [🎨 Schémas Visuels](SCHEMA_VISUEL_BASES_DONNEES.md)
- [⚡ Guide Rapide](GUIDE_RAPIDE_BASES_DONNEES.md)
- [💾 Schéma SQL](DATABASE_SCHEMA.sql)


