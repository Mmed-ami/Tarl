# 📚 Documentation Architecture Base de Données - Plateforme TARL

**Date de création**: 13 Octobre 2025  
**Version**: 1.0  
**Statut**: ✅ Complet

---

## 🎯 Vue d'Ensemble

Ce dossier contient une analyse complète de l'architecture des bases de données de la plateforme TARL, incluant :

- ✅ Documentation détaillée de toutes les tables
- ✅ Diagrammes d'architecture
- ✅ Scripts de diagnostic
- ✅ Identification des problèmes critiques
- ✅ Plan d'action avec recommandations

---

## 📋 Documents Disponibles

### 1. 📄 **RESUME_EXECUTIF_ARCHITECTURE.md** ⭐ COMMENCER ICI
**Résumé exécutif pour les décideurs**

📌 **Contenu**:
- Vue d'ensemble de l'architecture
- Problèmes critiques identifiés (avec niveaux de risque)
- Plan d'action prioritaire (3 phases)
- Estimation des coûts et délais
- Indicateurs de succès

👥 **Public cible**: CTO, Chef de projet, Product Owner

⏱️ **Temps de lecture**: 15-20 minutes

🔗 [Lire le résumé exécutif](./RESUME_EXECUTIF_ARCHITECTURE.md)

---

### 2. 📖 **database_architecture.md**
**Documentation technique complète**

📌 **Contenu**:
- Structure détaillée des 5 bases de données
- Toutes les tables avec colonnes et types
- Relations et clés étrangères
- Configuration des services
- Points d'attention et problèmes détectés
- Requêtes SQL utiles

👥 **Public cible**: Développeurs Backend, DBA, Architectes

⏱️ **Temps de lecture**: 45-60 minutes

🔗 [Lire la documentation complète](./database_architecture.md)

---

### 3. 🎨 **ARCHITECTURE_DIAGRAM.md**
**Diagrammes visuels de l'architecture**

📌 **Contenu**:
- Architecture microservices (diagramme ASCII)
- Schémas de bases de données
- Flux de données entre services
- Diagrammes de sécurité JWT
- Relations inter-services
- Stratégie de scalabilité

👥 **Public cible**: Tous (visuels faciles à comprendre)

⏱️ **Temps de lecture**: 20-30 minutes

🔗 [Voir les diagrammes](./ARCHITECTURE_DIAGRAM.md)

---

### 4. 🔧 **diagnostic_structure_db.sql**
**Script de diagnostic automatisé**

📌 **Contenu**:
- Analyse automatique des 5 bases de données
- Liste de toutes les tables
- Statistiques de données
- Détection des incohérences
- Vérification des données orphelines

👥 **Public cible**: DBA, Développeurs Backend

⏱️ **Durée d'exécution**: 2-3 minutes

🔗 **Utilisation**:
```bash
psql -U postgres -f diagnostic_structure_db.sql > rapport_diagnostic.txt
```

---

## 🚨 Alertes Importantes

### ⚠️ CRITIQUE - À lire immédiatement

1. **🔴 SÉCURITÉ**: Les mots de passe sont stockés en **TEXTE CLAIR** (PlainTextPasswordEncoder)
   - Format: `nom2025!` (ex: alami2025!)
   - ❌ Violation des standards de sécurité
   - ❌ Non-conformité RGPD
   - 🔧 **ACTION**: Migrer vers BCryptPasswordEncoder IMMÉDIATEMENT

2. **🟠 INCOHÉRENCE**: Plusieurs versions de schémas DB coexistent
   - `DATABASE_SCHEMA.sql` (schéma complet original)
   - `user-service-schema.sql` (schéma actuel simplifié)
   - `tarl-groups-schema.sql` (extension)
   - 🔧 **ACTION**: Identifier et consolider le schéma actif

3. **🟠 CONFIGURATION**: Hibernate avec stratégies différentes
   - Auth: `none` ✅
   - Assessment: `validate` ✅
   - AI/Content/Analytics: `update` ⚠️
   - 🔧 **ACTION**: Uniformiser vers `validate` + Flyway

---

## 📊 Architecture en Chiffres

| Métrique | Valeur |
|----------|--------|
| **Bases de données** | 5 PostgreSQL |
| **Microservices** | 5 (3 opérationnels, 2 en dev) |
| **Tables définies** | ~40+ |
| **Entités JPA** | 32 classes |
| **Scripts SQL disponibles** | 150+ fichiers |
| **Ports utilisés** | 8080-8085 |

---

## 🗂️ Structure des Bases de Données

### Base 1: **tarl_users** (Auth Service - Port 8081)
```
📦 Tables principales:
├── users (authentification)
├── students (profils élèves)
├── teachers (profils enseignants)
├── admins (administrateurs)
├── directors (directeurs)
├── classes (classes scolaires)
├── tarl_groups (groupes TARL par compétence)
├── tarl_group_students (assignations)
├── user_sessions (sessions JWT)
└── user_preferences (préférences)
```

### Base 2: **tarl_assessments** (Assessment Service - Port 8082)
```
📦 Tables principales:
├── tarl_assessments (tests TARL)
├── tarl_objectives (objectifs pédagogiques)
├── tarl_questions (questions)
├── tarl_sessions (sessions de test)
├── tarl_results (résultats par objectif)
├── tarl_student_levels (niveaux validés)
├── student_responses (réponses détaillées)
├── placement_tests (tests de placement)
├── placement_test_sessions
└── placement_test_results
```

### Base 3: **tarl_ai** (AI Service - Port 8083)
```
📦 Tables principales:
├── learning_paths (parcours personnalisés)
└── path_steps (étapes du parcours)
```

### Base 4: **tarl_content** (Content Service - Port 8084)
```
⚠️ EN DÉVELOPPEMENT
📦 Aucune table définie
```

### Base 5: **tarl_analytics** (Analytics Service - Port 8085)
```
⚠️ EN DÉVELOPPEMENT
📦 Aucune table définie
```

---

## 🔗 Relations Clés

### Relations Intra-Service (avec FK)
```
tarl_users:
  users (1) ←→ (1) students/teachers/admins
  teachers (1) ←→ (N) tarl_groups
  tarl_groups (1) ←→ (N) tarl_group_students

tarl_assessments:
  tarl_assessments (1) ←→ (N) tarl_objectives
  tarl_objectives (1) ←→ (N) tarl_questions
  tarl_sessions (1) ←→ (N) tarl_results

tarl_ai:
  learning_paths (1) ←→ (N) path_steps
```

### Relations Inter-Service (logiques, sans FK)
```
tarl_users.students.id
    ↓ (référence logique)
tarl_assessments.tarl_sessions.student_id
    ↓ (référence logique)
tarl_ai.learning_paths.student_id
```

---

## 🛠️ Technologies Utilisées

| Composant | Technologie | Version |
|-----------|-------------|---------|
| **Backend** | Spring Boot | 3.x |
| **Base de données** | PostgreSQL | 15+ |
| **ORM** | Hibernate/JPA | - |
| **API Gateway** | Spring Cloud Gateway | - |
| **Authentication** | JWT | - |
| **Password** | PlainText ⚠️ | - |
| **Frontend** | React | 18+ |
| **Mobile** | React Native | - |

---

## 📅 Plan d'Action

### Phase 1: Corrections Critiques (2 semaines)
- [ ] Migrer les mots de passe vers BCrypt
- [ ] Auditer la structure DB réelle
- [ ] Uniformiser la configuration Hibernate

### Phase 2: Consolidation (3 semaines)
- [ ] Implémenter Flyway pour migrations
- [ ] Consolider les tables redondantes (assessment)
- [ ] Ajouter validation inter-services

### Phase 3: Complétion (4 semaines)
- [ ] Compléter Content Service
- [ ] Compléter Analytics Service
- [ ] Documentation API (Swagger)

**Durée totale estimée**: 9 semaines  
**Coût estimé**: 36 000 €

---

## 🚀 Démarrage Rapide

### 1. Lire la documentation
```bash
# Commencer par le résumé exécutif
cat RESUME_EXECUTIF_ARCHITECTURE.md

# Puis la doc complète
cat database_architecture.md

# Voir les diagrammes
cat ARCHITECTURE_DIAGRAM.md
```

### 2. Exécuter le diagnostic
```bash
# Diagnostic complet des 5 DBs
psql -U postgres -f diagnostic_structure_db.sql > rapport.txt

# Consulter le rapport
cat rapport.txt
```

### 3. Backups avant modifications
```bash
# Sauvegarder toutes les DBs
pg_dump -U postgres tarl_users > backup_users.sql
pg_dump -U postgres tarl_assessments > backup_assessments.sql
pg_dump -U postgres tarl_ai > backup_ai.sql
```

### 4. Vérifier les connexions
```bash
# Test connexion auth-service
psql -U postgres -d tarl_users -c "SELECT COUNT(*) FROM users;"

# Test connexion assessment-service
psql -U postgres -d tarl_assessments -c "SELECT COUNT(*) FROM tarl_assessments;"

# Test connexion ai-service
psql -U postgres -d tarl_ai -c "SELECT COUNT(*) FROM learning_paths;"
```

---

## 📞 Support et Questions

### Pour les questions techniques:
- 📧 Email: dev-team@tarl.ma
- 💬 Slack: #backend-support

### Pour les décisions d'architecture:
- 📧 Email: architecture@tarl.ma
- 📅 Réunion: Tous les lundis 10h

### Ressources utiles:
- 📚 [Documentation Spring Boot](https://spring.io/projects/spring-boot)
- 🐘 [PostgreSQL Documentation](https://www.postgresql.org/docs/)
- 🔐 [JWT Best Practices](https://jwt.io/introduction)
- 🔄 [Flyway Migrations](https://flywaydb.org/documentation/)

---

## 📝 Historique des Versions

| Version | Date | Auteur | Modifications |
|---------|------|--------|---------------|
| 1.0 | 13/10/2025 | Analyse Technique | Création initiale - Analyse complète |

---

## ⚠️ Avertissement de Déploiement

**🚫 NE PAS DÉPLOYER EN PRODUCTION** dans l'état actuel

**Raisons**:
1. Mots de passe en texte clair (risque critique)
2. Configuration Hibernate non sécurisée (update en prod)
3. Services incomplets (Content, Analytics)

**Déploiement autorisé après**:
- ✅ Phase 1 complétée (sécurité)
- ✅ Tests de sécurité validés
- ✅ Audit de conformité RGPD passé

---

## 🎯 Prochaines Étapes

1. **IMMÉDIAT** (Cette semaine)
   - [ ] Lire le résumé exécutif
   - [ ] Exécuter le diagnostic SQL
   - [ ] Planifier Sprint Phase 1

2. **COURT TERME** (2 semaines)
   - [ ] Corriger la sécurité des mots de passe
   - [ ] Consolider les schémas DB
   - [ ] Uniformiser Hibernate

3. **MOYEN TERME** (3-4 semaines)
   - [ ] Implémenter Flyway
   - [ ] Refactoring tables assessment
   - [ ] Validation inter-services

4. **LONG TERME** (2-3 mois)
   - [ ] Compléter tous les services
   - [ ] Documentation API complète
   - [ ] Tests d'intégration

---

## 📚 Index des Fichiers

| Fichier | Description | Public | Priorité |
|---------|-------------|--------|----------|
| 📄 [RESUME_EXECUTIF_ARCHITECTURE.md](./RESUME_EXECUTIF_ARCHITECTURE.md) | Résumé exécutif | Décideurs | ⭐⭐⭐ |
| 📖 [database_architecture.md](./database_architecture.md) | Documentation technique | Développeurs | ⭐⭐⭐ |
| 🎨 [ARCHITECTURE_DIAGRAM.md](./ARCHITECTURE_DIAGRAM.md) | Diagrammes visuels | Tous | ⭐⭐ |
| 🔧 [diagnostic_structure_db.sql](./diagnostic_structure_db.sql) | Script diagnostic | DBA | ⭐⭐ |
| 📋 [README_ARCHITECTURE.md](./README_ARCHITECTURE.md) | Ce fichier (index) | Tous | ⭐⭐⭐ |

---

## ✅ Checklist de Lecture

Pour bien comprendre l'architecture, suivez cet ordre :

- [ ] 1. Lire ce README (index)
- [ ] 2. Lire le résumé exécutif
- [ ] 3. Exécuter le diagnostic SQL
- [ ] 4. Consulter les diagrammes
- [ ] 5. Lire la documentation technique complète
- [ ] 6. Planifier les actions correctives

---

**📌 Document INDEX - Plateforme TARL**  
**Dernière mise à jour**: 13 Octobre 2025  
**Maintenu par**: Équipe Architecture Backend

