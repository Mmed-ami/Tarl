# 📊 ANALYSE COMPLÈTE DES BASES DE DONNÉES - PLATEFORME TARL

**Date de création:** 11 Octobre 2025  
**Version:** 1.0  
**Statut:** Documentation Complète

---

## 🎯 VUE D'ENSEMBLE

La Plateforme TARL utilise une architecture **microservices** avec **PostgreSQL** comme système de gestion de base de données. Chaque microservice possède sa propre base de données indépendante, suivant le principe de **Database per Service**.

### Architecture Globale

```
┌─────────────────────────────────────────────────────────┐
│              PostgreSQL 15 (Container)                  │
│              Port: 5433:5432                            │
│              Container: tarl_postgres                   │
└─────────────────────────────────────────────────────────┘
                          │
        ┌─────────────────┼─────────────────┐
        │                 │                 │
        ▼                 ▼                 ▼
┌──────────────┐  ┌──────────────┐  ┌──────────────┐
│ tarl_users   │  │tarl_assess.. │  │  tarl_ai     │
│   (Auth)     │  │ (Assessment) │  │    (IA)      │
└──────────────┘  └──────────────┘  └──────────────┘
        │                 │                 │
        ▼                 ▼                 ▼
┌──────────────┐  ┌──────────────┐
│tarl_content  │  │tarl_analytics│
│  (Content)   │  │  (Analytics) │
└──────────────┘  └──────────────┘
```

---

## 📦 BASES DE DONNÉES DU PROJET

Le projet comprend **5 bases de données principales** :

### 1️⃣ **tarl_users** - Base de données principale (Authentification)
- **Service:** auth-service
- **Port:** 8081
- **Objectif:** Gestion des utilisateurs, authentification, établissements, classes

### 2️⃣ **tarl_assessments** - Évaluations et Tests
- **Service:** assessment-service
- **Port:** 8082
- **Objectif:** Tests de positionnement, résultats, questions H5P

### 3️⃣ **tarl_ai** - Intelligence Artificielle
- **Service:** ai-service
- **Port:** 8083
- **Objectif:** Recommandations, parcours d'apprentissage, clustering

### 4️⃣ **tarl_content** - Contenu Pédagogique
- **Service:** content-service
- **Port:** 8084
- **Objectif:** Gestion des ressources pédagogiques (cours, vidéos, exercices)

### 5️⃣ **tarl_analytics** - Analytiques et Statistiques
- **Service:** analytics-service
- **Port:** 8085
- **Objectif:** Performances, progression, rapports statistiques

---

## 🔍 ANALYSE DÉTAILLÉE PAR BASE DE DONNÉES

---

## 1️⃣ BASE DE DONNÉES: **tarl_users**

### 📋 Informations Générales
- **Nom:** tarl_users
- **SGBD:** PostgreSQL 15
- **Service associé:** auth-service (port 8081)
- **URL de connexion:** `jdbc:postgresql://postgres:5432/tarl_users`
- **Encodage:** UTF-8

### 🔐 Identifiants de connexion
```properties
Username: postgres
Password: SecureP@ssw0rd2023
Host: postgres (ou localhost:5433 depuis l'hôte)
```

### 📊 Structure de la Base de Données

#### **Types Énumérés (ENUMS)**
```sql
- role_type: ADMIN, DIRECTEUR, ENSEIGNANT, ELEVE
- niveau_scolaire: CE1, CE2, CE3, CE4, CE5, CE6
- niveau_tarl: DEBUTANT, INTERMEDIAIRE, AVANCE, EXCELLENT
- axe_competence: NUMERATION, CALCUL, MESURES, GEOMETRIE, DONNEES, PROBLEMES
- difficulte: FACILE, MOYEN, DIFFICILE
- statut_test: BROUILLON, ACTIF, TERMINE, ARCHIVE
- type_contenu: COURS, EXERCICE, VIDEO, JEU, EVALUATION
- statut_validation: BROUILLON, EN_ATTENTE, VALIDE, REJETE, ARCHIVE
- type_alerte: DECROCHAGE, STAGNATION, REGRESSION, INTERVENTION_URGENTE, PROGRESSION_EXCEPTIONNELLE
- niveau_alerte: INFO, ATTENTION, URGENT, CRITIQUE
- statut_recommandation: EN_ATTENTE, ACCEPTE, REJETE, MODIFIE
- categorie_badge: PERFORMANCE, PERSEVERANCE, PROGRESSION, SPECIALITE, COMPLETUDE, SPECIAL
- niveau_badge: BRONZE, ARGENT, OR, PLATINE, DIAMANT
```

#### **Tables Principales (34 tables)**

##### 🏫 **Gestion Établissements & Utilisateurs**
1. **etablissements** - Écoles primaires
   - Colonnes: id, code, nom, ville, region, adresse, telephone, email, directeur_id
   - Index: ville, region

2. **users** - Tous les utilisateurs (polymorphisme)
   - Colonnes: id, username, password, first_name, last_name, email, role, langue, etablissement_id
   - **Format mot de passe:** nom2025! (texte clair - PlainTextPasswordEncoder)
   - Index: username, role, etablissement_id, email

3. **classes** - Classes scolaires (CE1-A, CE2-B, etc.)
   - Colonnes: id, niveau, section, annee, etablissement_id, enseignant_id, effectif_max, salle
   - Index: etablissement_id, enseignant_id, annee

4. **eleves** - Extension de users pour les élèves
   - Colonnes: user_id, classe_id, niveau_tarl, groupe_tarl_id, points_xp, niveau_gamification
   - Index: classe_id, niveau_tarl, groupe_tarl_id

5. **enseignants** - Extension de users pour les enseignants
   - Colonnes: user_id, specialite, anciennete, numero_matricule

##### 📝 **Système de Tests & Questions**
6. **questions** - Banque de questions H5P
   - Colonnes: id, enonce, axe_competence, niveau_scolaire, niveau_tarl, difficulte, type_h5p, contenu_h5p (JSONB)
   - Index: axe_competence, niveau_scolaire, niveau_tarl, difficulte, type_h5p

7. **tests_positionnement** - Tests créés par enseignants
   - Colonnes: id, titre, description, classe_id, createur_id, date_ouverture, date_fermeture, duree_minutes, statut

8. **tests_questions** - Association tests ↔ questions
   - Colonnes: id, test_id, question_id, ordre, est_obligatoire

9. **resultats_tests** - Résultats des élèves
   - Colonnes: id, test_id, eleve_id, score_total, score_numeration, score_calcul, score_mesures, score_geometrie, score_donnees, score_problemes, niveau_tarl_obtenu, feedback_ia (TEXT), patterns_erreurs (JSONB)

10. **reponses_eleves** - Réponses détaillées
    - Colonnes: id, resultat_test_id, question_id, reponse_eleve (JSONB), est_correcte, temps_reponse, points_obtenus

##### 👥 **Groupes TARL & IA**
11. **groupes_tarl** - Groupes homogènes formés par clustering IA
    - Colonnes: id, nom, classe_id, niveau_tarl, algorithme, centroide (JSONB), score_homogeneite, lacunes_principales (array), forces_principales (array)
    - Index: classe_id, niveau_tarl, est_valide

##### 📚 **Contenu Pédagogique**
12. **contenus_pedagogiques** - Cours, exercices, vidéos
    - Colonnes: id, titre, description, type_contenu, axe_competence, niveau_tarl, difficulte, contenu_h5p (JSONB), url_externe, auteur_id, statut_validation

13. **recommandations** - Recommandations IA pour groupes
    - Colonnes: id, groupe_tarl_id, contenu_id, score_recommandation, composantes_score (JSONB), explication, algorithme

14. **assignments** - Contenus assignés à groupes/élèves
    - Colonnes: id, contenu_id, enseignant_id, groupe_tarl_id, eleve_id, date_debut, date_fin

15. **resultats_exercices** - Résultats des exercices
    - Colonnes: id, contenu_id, eleve_id, assignment_id, score_obtenu, reussite, reponses (JSONB)

##### 🏆 **Gamification**
16. **badges** - Badges disponibles
    - Colonnes: id, nom, description, icone, categorie, niveau, points_xp_requis, condition_obtention
    - **10 badges par défaut:** Premier Test, Travailleur Acharné, Maître du Calcul, etc.

17. **eleves_badges** - Badges obtenus
    - Colonnes: id, eleve_id, badge_id, date_obtention, contexte

##### 🚨 **Alertes & Monitoring**
18. **alertes** - Alertes générées par IA/système
    - Colonnes: id, type_alerte, niveau, message, eleve_id, groupe_id, classe_id, donnees_contexte (JSONB)

19. **predictions_progression** - Prédictions IA
    - Colonnes: id, eleve_id, probabilite_progression, temps_estime_jours, risque_decrochage, confiance, modele, features_importance (JSONB)

##### 📈 **Analytics & Historique**
20. **sessions_activite** - Logs de sessions
    - Colonnes: id, user_id, date_connexion, date_deconnexion, ip_adresse, user_agent

21. **historique_niveau_tarl** - Historique changements de niveau
    - Colonnes: id, eleve_id, ancien_niveau, nouveau_niveau, date_changement, test_id

22. **jobs_ia** - Jobs asynchrones IA
    - Colonnes: id (UUID), type_job, statut, classe_id, groupe_id, parametres (JSONB), resultat (JSONB)

#### **Vues Matérialisées (Performance)**
23. **vue_stats_classes** - Statistiques par classe
    - Statistiques: nombre_eleves, score_moyen, écart_type, répartition niveaux TARL, scores par axe

24. **vue_stats_eleves** - Statistiques par élève
    - Statistiques: tests_passes, score_moyen, meilleur_score, exercices_completes, nombre_badges, progression_moyenne

#### **Fonctions & Triggers**
- `update_updated_at_column()` - MAJ automatique de updated_at
- `update_groupe_nombre_eleves()` - MAJ nombre d'élèves dans groupes
- `historiser_niveau_tarl()` - Historisation automatique changements niveau
- `refresh_materialized_views()` - Rafraîchissement vues matérialisées

#### **Extensions PostgreSQL Activées**
- `uuid-ossp` - Génération d'UUID
- `pg_trgm` - Recherche full-text
- `btree_gin` - Index optimisés

---

## 2️⃣ BASE DE DONNÉES: **tarl_assessments**

### 📋 Informations Générales
- **Service:** assessment-service (port 8082)
- **URL:** `jdbc:postgresql://localhost:5432/tarl_assessments`
- **JPA DDL:** update (création automatique de schéma)

### 📊 Tables (5 tables)

1. **student_levels** - Niveaux actuels des élèves
   - Colonnes: id, student_id, subject (maths/arabe/français), level (CE1-CE6), last_updated
   - Index: student_id, subject

2. **test_results** - Résultats de tests par matière
   - Colonnes: id, student_id, subject, test_level, score, passed (score >= 70%), correct_answers, total_questions, time_spent, test_date
   - Index: student_id, subject

3. **test_sessions** - Sessions de test de positionnement
   - Colonnes: id, student_id, subject, starting_level, current_level, final_level, tests_taken, session_start, session_end, completed
   - **Logique:** Tests adaptatifs - si échec, descendre d'un niveau; si succès, monter
   - Index: student_id, subject, completed

4. **assessments** - Évaluations génériques (compatibilité)
   - Colonnes: id, user_id, subject, skill_level, assessment_type, score, max_score, status
   - Index: user_id, subject, skill_level, status

5. **assessment_questions** - Questions d'évaluation
   - Colonnes: id, assessment_id, question_text, question_type, options (JSONB), correct_answer, user_answer, score
   - Index: assessment_id

### 🔧 Fonctionnalités
- Triggers automatiques de mise à jour `updated_at`
- Système de tests adaptatifs multi-niveaux
- Tracking complet du parcours de test

---

## 3️⃣ BASE DE DONNÉES: **tarl_ai**

### 📋 Informations Générales
- **Service:** ai-service (port 8083)
- **URL:** `jdbc:postgresql://postgres:5432/tarl_ai`
- **Objectif:** Parcours d'apprentissage personnalisés, recommandations IA

### 📊 Tables (2 tables)

1. **learning_paths** - Parcours d'apprentissage
   - Colonnes: id, user_id, subject, current_level, target_level, created_at, updated_at
   - Index: user_id, subject

2. **path_steps** - Étapes du parcours
   - Colonnes: id, learning_path_id, step_order, content_id, content_type (VIDEO/PDF/EXERCISE), title, description, estimated_duration, skill_level, status (PENDING/IN_PROGRESS/COMPLETED)
   - Index: learning_path_id, status

### 📝 Données Exemple
- **Exemple 1:** User 1 - Mathematics: BEGINNER → INTERMEDIATE
  - Step 1: VIDEO - "Introduction to Addition" (15 min)
  - Step 2: EXERCISE - "Addition Practice" (20 min)

- **Exemple 2:** User 2 - Reading: BEGINNER → ADVANCED

---

## 4️⃣ BASE DE DONNÉES: **tarl_content**

### 📋 Informations Générales
- **Service:** content-service (port 8084)
- **URL:** `jdbc:postgresql://postgres:5432/tarl_content`
- **Objectif:** Gestion centralisée des ressources pédagogiques

### 📊 Tables (1 table)

1. **content** - Contenu pédagogique
   - Colonnes: id, title, description, content_type (VIDEO/PDF/EXERCISE), content_url, skill_level (BEGINNER/INTERMEDIATE/ADVANCED), subject, thumbnail_url, duration
   - Index: subject, skill_level, content_type

### 📚 Contenu Exemple
1. **Introduction to Addition** (VIDEO)
   - Level: BEGINNER, Subject: Mathematics, Duration: 15 min
   
2. **Reading Comprehension Exercise** (EXERCISE)
   - Level: INTERMEDIATE, Subject: Reading, Duration: 30 min
   
3. **Multiplication Tables** (PDF)
   - Level: BEGINNER, Subject: Mathematics, Duration: 20 min

---

## 5️⃣ BASE DE DONNÉES: **tarl_analytics**

### 📋 Informations Générales
- **Service:** analytics-service (port 8085)
- **URL:** `jdbc:postgresql://postgres:5432/tarl_analytics`
- **Objectif:** Rapports de performance, statistiques, tableaux de bord

### 📊 Tables (2 tables)

1. **user_progress** - Progression individuelle
   - Colonnes: id, user_id, subject, skill_level, progress_percentage, time_spent (minutes), last_activity
   - Index: user_id, subject, skill_level

2. **class_performance** - Performance par classe
   - Colonnes: id, class_id, class_name, subject, average_progress, student_count, completed_assessments, average_score
   - Index: class_id, subject

### 📊 Données Exemple
**User Progress:**
- User 1: Mathematics, BEGINNER, 75% progress, 120 min
- User 2: Reading, INTERMEDIATE, 60% progress, 90 min

**Class Performance:**
- Class A: Mathematics, 70% avg progress, 25 students, 75% avg score
- Class B: Reading, 65% avg progress, 22 students, 70% avg score

---

## 🔗 RELATIONS INTER-BASES

### Relations Logiques (via IDs)
```
tarl_users.users.id → tarl_assessments.student_levels.student_id
tarl_users.users.id → tarl_ai.learning_paths.user_id
tarl_users.users.id → tarl_analytics.user_progress.user_id
tarl_users.classes.id → tarl_analytics.class_performance.class_id
tarl_content.content.id → tarl_ai.path_steps.content_id
```

⚠️ **Note:** Les relations sont **logiques** (pas de FK entre bases) - c'est une approche microservices.

---

## 📊 STATISTIQUES GLOBALES

### Nombre de Tables par Base
| Base de Données    | Nombre de Tables | Vues Matérialisées |
|-------------------|------------------|-------------------|
| tarl_users        | 22               | 2                 |
| tarl_assessments  | 5                | 0                 |
| tarl_ai           | 2                | 0                 |
| tarl_content      | 1                | 0                 |
| tarl_analytics    | 2                | 0                 |
| **TOTAL**         | **32**           | **2**             |

### Types de Données Spéciales
- **JSONB**: 9 colonnes (contenu_h5p, patterns_erreurs, composantes_score, etc.)
- **ARRAY**: 4 colonnes (mots_clefs, lacunes_principales, forces_principales, recommandations)
- **ENUM**: 13 types énumérés personnalisés
- **UUID**: 1 colonne (jobs_ia.id)
- **INET**: 1 colonne (sessions_activite.ip_adresse)

---

## 🔐 SÉCURITÉ & AUTHENTIFICATION

### Format des Mots de Passe
**Format:** `nom2025!` (exemple: `alami2025!`)
- Stockage: **Texte clair** (PlainTextPasswordEncoder)
- Structure: nom de famille en minuscules + "2025!"

### JWT Configuration
```properties
jwt.secret=404E635266556A586E3272357538782F413F4428472B4B6250645367566B5970
jwt.expiration=900000 (15 minutes)
jwt.refresh.expiration=604800000 (7 jours)
```

### Connexion à PostgreSQL
```bash
# Depuis l'hôte Windows
Host: localhost
Port: 5433
Username: postgres
Password: SecureP@ssw0rd2023

# Depuis un conteneur Docker
Host: postgres
Port: 5432
```

---

## 🚀 INITIALISATION DES BASES

### Script d'Initialisation Automatique
**Fichier:** `database/init-db.sql`

Le script crée automatiquement les 4 bases (hors tarl_users qui est créée par défaut):
1. tarl_assessments
2. tarl_content
3. tarl_ai
4. tarl_analytics

**Exécution:** Lors du premier démarrage du conteneur PostgreSQL via Docker Compose

### Schémas SQL Disponibles
- `DATABASE_SCHEMA.sql` - Schéma complet de tarl_users
- `database/assessment-service-schema.sql`
- `database/ai-service-schema.sql`
- `database/content-service-schema.sql`
- `database/analytics-service-schema.sql`

---

## 🛠️ COMMANDES UTILES

### Connexion aux Bases de Données

#### Via psql (PowerShell)
```powershell
# Connexion à tarl_users
docker exec -it tarl_postgres psql -U postgres -d tarl_users

# Connexion à tarl_assessments
docker exec -it tarl_postgres psql -U postgres -d tarl_assessments

# Connexion à tarl_ai
docker exec -it tarl_postgres psql -U postgres -d tarl_ai

# Connexion à tarl_content
docker exec -it tarl_postgres psql -U postgres -d tarl_content

# Connexion à tarl_analytics
docker exec -it tarl_postgres psql -U postgres -d tarl_analytics
```

#### Lister toutes les bases TARL
```sql
SELECT datname FROM pg_database WHERE datname LIKE 'tarl_%';
```

### Requêtes Utiles

#### tarl_users - Statistiques globales
```sql
-- Nombre d'utilisateurs par rôle
SELECT role, COUNT(*) FROM users GROUP BY role;

-- Nombre de classes par niveau
SELECT niveau, COUNT(*) FROM classes GROUP BY niveau ORDER BY niveau;

-- Nombre d'élèves par niveau TARL
SELECT niveau_tarl, COUNT(*) FROM eleves GROUP BY niveau_tarl;

-- Badges les plus obtenus
SELECT b.nom, COUNT(eb.id) as nombre_fois
FROM badges b
LEFT JOIN eleves_badges eb ON b.id = eb.badge_id
GROUP BY b.id, b.nom
ORDER BY nombre_fois DESC;
```

#### tarl_assessments - Performance tests
```sql
-- Taux de réussite par matière
SELECT subject, 
       COUNT(*) as total_tests,
       SUM(CASE WHEN passed THEN 1 ELSE 0 END) as passed_tests,
       AVG(score) as avg_score
FROM test_results
GROUP BY subject;

-- Sessions de test en cours
SELECT * FROM test_sessions WHERE completed = FALSE;
```

#### tarl_ai - Parcours en cours
```sql
-- Parcours actifs
SELECT lp.*, COUNT(ps.id) as total_steps,
       SUM(CASE WHEN ps.status = 'COMPLETED' THEN 1 ELSE 0 END) as completed_steps
FROM learning_paths lp
LEFT JOIN path_steps ps ON lp.id = ps.learning_path_id
GROUP BY lp.id;
```

#### tarl_analytics - Rapports
```sql
-- Progression moyenne par matière
SELECT subject, AVG(progress_percentage) as avg_progress
FROM user_progress
GROUP BY subject;

-- Performance des classes
SELECT * FROM class_performance
ORDER BY average_score DESC;
```

---

## 📝 MIGRATIONS ET ÉVOLUTIONS

### Migrations Existantes
**Dossier:** `database/migrations/`
- `add_admin_role_column.sql` - Ajout colonne admin

### Stratégie de Migration
- **tarl_users:** `ddl-auto=none` - Migrations manuelles contrôlées
- **Autres services:** `ddl-auto=update` - Hibernate crée/modifie schémas automatiquement

---

## ⚠️ POINTS D'ATTENTION

### Sécurité
❌ **Mots de passe en clair** - Les mots de passe sont stockés en texte clair (nom2025!)
- Risque de sécurité élevé en production
- Recommandation: Migrer vers BCrypt

### Performance
✅ **Optimisations en place:**
- 2 vues matérialisées pour statistiques
- 56+ index sur tables critiques
- Connection pooling HikariCP (5 connexions max)
- Extensions PostgreSQL (pg_trgm, btree_gin)

### Cohérence des Données
⚠️ **Absence de FK inter-bases**
- Les relations entre microservices sont logiques (via IDs)
- Nécessite gestion manuelle de l'intégrité référentielle
- Possibilité d'orphelins (ex: student_id inexistant dans tarl_users)

---

## 📈 VOLUMÉTRIE ATTENDUE

### Estimation pour 600 élèves
| Table               | Estimation Volumétrie        |
|--------------------|------------------------------|
| users              | ~650 lignes (élèves + profs)|
| eleves             | ~600 lignes                  |
| classes            | ~24 classes                  |
| tests_positionnement| ~100 tests/an               |
| resultats_tests    | ~60,000 lignes/an (600×100) |
| reponses_eleves    | ~600,000 lignes/an (10Q/test)|
| groupes_tarl       | ~96 groupes (4/classe)      |
| badges             | 10 (système)                 |
| eleves_badges      | ~3,000 (5 badges/élève)     |

---

## 🎯 RECOMMANDATIONS

### Court Terme
1. ✅ Documenter les relations logiques inter-bases
2. ✅ Créer scripts de sauvegarde automatique
3. ⚠️ Monitorer la croissance de `reponses_eleves`

### Moyen Terme
1. 🔐 Migrer les mots de passe vers BCrypt
2. 📊 Implémenter refresh automatique des vues matérialisées (cron)
3. 🧹 Mettre en place archivage des anciennes données

### Long Terme
1. 🔍 Évaluer besoins d'une base dédiée pour analytics (Data Warehouse)
2. 📈 Implémenter partitionnement des grandes tables
3. 🚀 Considérer mise en cache Redis pour queries fréquentes

---

## 📚 DOCUMENTATION ASSOCIÉE

### Fichiers de Référence
- `DATABASE_SCHEMA.sql` - Schéma complet avec commentaires
- `docker-compose.yml` - Configuration des services
- `database/README.md` - Guide de la base de données
- `database/init-db.sql` - Script d'initialisation

### Guides Spécifiques
- Tests CE6: `database/START_HERE_CE6.md`
- Système H5P: `database/SYSTEME_H5P_RESUME_FINAL.md`
- Gestion professeurs: `database/GUIDE_PROFS_GESTION_TESTS.md`

---

## 🔍 COMMANDES DE DIAGNOSTIC

### Vérifier l'état des bases
```bash
# Liste des bases
docker exec -it tarl_postgres psql -U postgres -c "\l"

# Taille des bases
docker exec -it tarl_postgres psql -U postgres -c "
SELECT datname, pg_size_pretty(pg_database_size(datname))
FROM pg_database WHERE datname LIKE 'tarl_%';"

# Nombre de tables par base
docker exec -it tarl_postgres psql -U postgres -d tarl_users -c "\dt"
```

### Vérifier les connexions actives
```sql
SELECT datname, count(*) FROM pg_stat_activity 
WHERE datname LIKE 'tarl_%'
GROUP BY datname;
```

---

## ✅ CONCLUSION

La Plateforme TARL utilise une architecture de bases de données **bien structurée** et **évolutive** :

### Points Forts ✅
- Architecture microservices avec séparation des responsabilités
- Schéma riche avec 13 types ENUM personnalisés
- Optimisations (index, vues matérialisées, triggers)
- Support JSONB pour données semi-structurées
- Extensions PostgreSQL pour performances

### Points d'Amélioration ⚠️
- Sécurité: Mots de passe en clair
- Cohérence: Absence de FK inter-bases
- Monitoring: Logs et métriques à améliorer

### Prêt pour Production? 🚀
- ✅ Développement: OUI
- ⚠️ Production: Nécessite hardening sécurité

---

**Auteur:** Analyse automatique  
**Contact:** Pour questions techniques, consulter `DATABASE_SCHEMA.sql`  
**Dernière mise à jour:** 11 Octobre 2025


