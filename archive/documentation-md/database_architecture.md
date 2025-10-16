# Architecture de la Base de Données - Plateforme TARL

## 📊 Vue d'ensemble

La plateforme TARL utilise une architecture **microservices** avec **5 bases de données PostgreSQL séparées** :

### 1. **tarl_users** (Auth Service - Port 8081)
### 2. **tarl_assessments** (Assessment Service - Port 8082)
### 3. **tarl_ai** (AI Service - Port 8083)
### 4. **tarl_content** (Content Service - Port 8084)
### 5. **tarl_analytics** (Analytics Service - Port 8085)

---

## 🗄️ Base de données 1: TARL_USERS (Auth Service)

### Tables principales:

#### **users** - Authentification de base
| Colonne | Type | Description |
|---------|------|-------------|
| id | BIGSERIAL | Clé primaire |
| email | VARCHAR (unique) | Email de connexion |
| password | VARCHAR | Mot de passe (encodé) |
| role | VARCHAR | STUDENT, TEACHER, ADMIN, DIRECTOR |
| is_active | BOOLEAN | Compte actif |
| failed_login_attempts | INTEGER | Nombre de tentatives échouées |
| locked_until | TIMESTAMP | Date de déverrouillage du compte |
| last_login | TIMESTAMP | Dernière connexion |
| created_at | TIMESTAMP | Date de création |
| updated_at | TIMESTAMP | Date de mise à jour |

#### **students** - Profils étudiants
| Colonne | Type | Description |
|---------|------|-------------|
| id | BIGSERIAL | Clé primaire |
| user_id | BIGINT | FK → users.id |
| first_name | VARCHAR | Prénom |
| last_name | VARCHAR | Nom |
| date_of_birth | DATE | Date de naissance |
| class_level | VARCHAR | CE1, CE2, CE3, CE4, CE5, CE6 |
| assigned_class | VARCHAR(20) | Classe assignée |
| school | VARCHAR | École TARL |
| parent_phone | VARCHAR | Téléphone parent |
| parent_email | VARCHAR | Email parent |
| address | TEXT | Adresse |
| created_at | TIMESTAMP | Date de création |
| updated_at | TIMESTAMP | Date de mise à jour |

#### **teachers** - Profils enseignants
| Colonne | Type | Description |
|---------|------|-------------|
| id | BIGSERIAL | Clé primaire |
| user_id | BIGINT | FK → users.id |
| first_name | VARCHAR | Prénom |
| last_name | VARCHAR | Nom |
| subject | VARCHAR | Matière enseignée |
| grade_level | VARCHAR | CE1-CE6 |
| school | VARCHAR | École TARL |
| phone | VARCHAR | Téléphone |
| experience_years | INTEGER | Années d'expérience |
| qualifications | TEXT | Qualifications |
| created_at | TIMESTAMP | Date de création |
| updated_at | TIMESTAMP | Date de mise à jour |

#### **classes** - Classes scolaires
| Colonne | Type | Description |
|---------|------|-------------|
| id | BIGSERIAL | Clé primaire |
| class_name | VARCHAR(50) | Nom de la classe |
| level | VARCHAR(10) | CE1-CE6 |
| group_number | INTEGER | Numéro de groupe |
| max_students | INTEGER | Nombre max d'élèves |
| current_students | INTEGER | Nombre actuel d'élèves |
| school | VARCHAR(100) | École |
| academic_year | VARCHAR(20) | Année scolaire |
| status | VARCHAR(20) | Statut |
| level_team_id | BIGINT | FK → level_teams |
| created_at | TIMESTAMP | Date de création |
| updated_at | TIMESTAMP | Date de mise à jour |

#### **tarl_groups** - Groupes TARL par compétence
| Colonne | Type | Description |
|---------|------|-------------|
| id | BIGSERIAL | Clé primaire |
| group_name | VARCHAR(100) | Nom du groupe |
| subject | VARCHAR(50) | Matière |
| competence_level | VARCHAR(50) | pre_bases, debutant, intermediaire, avance, excellent |
| level_display_name | VARCHAR(50) | Nom affiché du niveau |
| teacher_id | BIGINT | FK → teachers.id |
| class_level | VARCHAR(10) | CE1-CE6 |
| description | TEXT | Description |
| max_students | INTEGER | Max 15 étudiants |
| current_students | INTEGER | Nombre actuel |
| target_skills | TEXT[] | Compétences ciblées |
| academic_year | VARCHAR(20) | Année scolaire |
| status | VARCHAR | ACTIVE, INACTIVE, COMPLETED |
| auto_generated | BOOLEAN | Généré automatiquement |
| created_at | TIMESTAMP | Date de création |
| updated_at | TIMESTAMP | Date de mise à jour |

#### **tarl_group_students** - Relation Groupes-Étudiants
| Colonne | Type | Description |
|---------|------|-------------|
| id | BIGSERIAL | Clé primaire |
| group_id | BIGINT | FK → tarl_groups.id |
| student_id | BIGINT | FK → students.id |
| joined_at | TIMESTAMP | Date d'adhésion |
| status | VARCHAR | ACTIVE, INACTIVE, COMPLETED |
| progress_percentage | DECIMAL | Progression % |
| created_at | TIMESTAMP | Date de création |
| updated_at | TIMESTAMP | Date de mise à jour |

#### **admins** - Administrateurs
| Colonne | Type | Description |
|---------|------|-------------|
| id | BIGSERIAL | Clé primaire |
| user_id | BIGINT | FK → users.id |
| first_name | VARCHAR | Prénom |
| last_name | VARCHAR | Nom |
| phone | VARCHAR | Téléphone |
| created_at | TIMESTAMP | Date de création |
| updated_at | TIMESTAMP | Date de mise à jour |

#### **directors** - Directeurs
| Colonne | Type | Description |
|---------|------|-------------|
| id | BIGSERIAL | Clé primaire |
| user_id | BIGINT | FK → users.id |
| first_name | VARCHAR | Prénom |
| last_name | VARCHAR | Nom |
| phone | VARCHAR | Téléphone |
| school | VARCHAR | École |
| created_at | TIMESTAMP | Date de création |
| updated_at | TIMESTAMP | Date de mise à jour |

#### **user_sessions** - Sessions utilisateurs
| Colonne | Type | Description |
|---------|------|-------------|
| id | BIGSERIAL | Clé primaire |
| user_id | BIGINT | FK → users.id |
| refresh_token | VARCHAR | Token de rafraîchissement |
| device_info | VARCHAR | Infos appareil |
| ip_address | VARCHAR | Adresse IP |
| expires_at | TIMESTAMP | Date d'expiration |
| created_at | TIMESTAMP | Date de création |

#### **user_preferences** - Préférences utilisateurs
| Colonne | Type | Description |
|---------|------|-------------|
| id | BIGSERIAL | Clé primaire |
| user_id | BIGINT | FK → users.id |
| language | VARCHAR | Langue (FR, AR) |
| theme | VARCHAR | Thème |
| notifications_enabled | BOOLEAN | Notifications activées |
| created_at | TIMESTAMP | Date de création |
| updated_at | TIMESTAMP | Date de mise à jour |

#### **audit_logs** - Logs d'audit
| Colonne | Type | Description |
|---------|------|-------------|
| id | BIGSERIAL | Clé primaire |
| user_id | BIGINT | FK → users.id |
| action | VARCHAR | Action effectuée |
| entity_type | VARCHAR | Type d'entité |
| entity_id | BIGINT | ID de l'entité |
| changes | TEXT | Changements |
| ip_address | VARCHAR | Adresse IP |
| created_at | TIMESTAMP | Date de création |

#### **system_logs** - Logs système
| Colonne | Type | Description |
|---------|------|-------------|
| id | BIGSERIAL | Clé primaire |
| level | VARCHAR | DEBUG, INFO, WARN, ERROR |
| message | TEXT | Message |
| source | VARCHAR | Source |
| stack_trace | TEXT | Stack trace |
| created_at | TIMESTAMP | Date de création |

---

## 🗄️ Base de données 2: TARL_ASSESSMENTS (Assessment Service)

### Tables principales:

#### **tarl_assessments** - Tests TARL
| Colonne | Type | Description |
|---------|------|-------------|
| assessment_id | SERIAL | Clé primaire |
| level | VARCHAR(10) | CE1-CE6 |
| subject | VARCHAR(50) | Mathématiques, Français, Arabe |
| title | VARCHAR(100) | Titre du test |
| description | TEXT | Description |
| objectives | JSONB | Liste des 10 objectifs pédagogiques |
| h5p_link | TEXT | Lien H5P |
| duration_minutes | INTEGER | Durée (défaut: 30) |
| max_questions | INTEGER | Nombre max de questions (défaut: 10) |
| passing_threshold | DECIMAL(5,2) | Seuil de réussite (défaut: 70%) |
| is_active | BOOLEAN | Test actif |
| created_at | TIMESTAMP | Date de création |
| updated_at | TIMESTAMP | Date de mise à jour |

#### **tarl_objectives** - Objectifs pédagogiques
| Colonne | Type | Description |
|---------|------|-------------|
| objective_id | SERIAL | Clé primaire |
| assessment_id | INTEGER | FK → tarl_assessments |
| objective_number | INTEGER | Numéro (1-10) |
| objective_text | TEXT | Texte de l'objectif |
| competence_level | VARCHAR(50) | Niveau de compétence |
| created_at | TIMESTAMP | Date de création |
| updated_at | TIMESTAMP | Date de mise à jour |

#### **tarl_questions** - Questions TARL
| Colonne | Type | Description |
|---------|------|-------------|
| question_id | SERIAL | Clé primaire |
| assessment_id | INTEGER | FK → tarl_assessments |
| objective_id | INTEGER | FK → tarl_objectives |
| question_text | TEXT | Texte de la question |
| question_type | VARCHAR(50) | Type de question |
| options | JSONB | Options de réponse |
| correct_answer | VARCHAR(255) | Réponse correcte |
| points | DECIMAL(5,2) | Points |
| order_number | INTEGER | Ordre d'affichage |
| is_active | BOOLEAN | Question active |
| created_at | TIMESTAMP | Date de création |
| updated_at | TIMESTAMP | Date de mise à jour |

#### **tarl_sessions** - Sessions de test TARL
| Colonne | Type | Description |
|---------|------|-------------|
| session_id | SERIAL | Clé primaire |
| student_id | BIGINT | FK → students.id |
| assessment_id | INTEGER | FK → tarl_assessments |
| started_at | TIMESTAMP | Début du test |
| completed_at | TIMESTAMP | Fin du test |
| status | VARCHAR(20) | IN_PROGRESS, COMPLETED, ABANDONED |
| total_score | DECIMAL(5,2) | Score total |
| percentage_score | DECIMAL(5,2) | Pourcentage |
| created_at | TIMESTAMP | Date de création |
| updated_at | TIMESTAMP | Date de mise à jour |

#### **tarl_results** - Résultats par objectif
| Colonne | Type | Description |
|---------|------|-------------|
| result_id | SERIAL | Clé primaire |
| session_id | INTEGER | FK → tarl_sessions |
| objective_id | INTEGER | FK → tarl_objectives |
| is_mastered | BOOLEAN | Objectif maîtrisé |
| score | DECIMAL(5,2) | Score |
| created_at | TIMESTAMP | Date de création |
| updated_at | TIMESTAMP | Date de mise à jour |

#### **tarl_student_levels** - Niveaux validés par étudiant
| Colonne | Type | Description |
|---------|------|-------------|
| level_id | SERIAL | Clé primaire |
| student_id | BIGINT | FK → students.id |
| subject | VARCHAR(50) | Matière |
| validated_level | VARCHAR(10) | Niveau validé |
| level_display_name | VARCHAR(100) | Nom affiché |
| validation_date | TIMESTAMP | Date de validation |
| session_id | INTEGER | FK → tarl_sessions |
| is_current | BOOLEAN | Niveau actuel |
| created_at | TIMESTAMP | Date de création |
| updated_at | TIMESTAMP | Date de mise à jour |

#### **student_responses** - Réponses des étudiants
| Colonne | Type | Description |
|---------|------|-------------|
| response_id | SERIAL | Clé primaire |
| session_id | INTEGER | FK → tarl_sessions |
| question_id | INTEGER | FK → tarl_questions |
| student_answer | TEXT | Réponse de l'étudiant |
| is_correct | BOOLEAN | Réponse correcte |
| points_earned | DECIMAL(5,2) | Points gagnés |
| time_spent_seconds | INTEGER | Temps passé |
| answered_at | TIMESTAMP | Date de réponse |
| created_at | TIMESTAMP | Date de création |

#### **placement_tests** - Tests de placement
| Colonne | Type | Description |
|---------|------|-------------|
| test_id | SERIAL | Clé primaire |
| level | VARCHAR(10) | CE1-CE6 |
| subject | VARCHAR(50) | Matière |
| title | VARCHAR(100) | Titre |
| description | TEXT | Description |
| duration_minutes | INTEGER | Durée |
| is_active | BOOLEAN | Test actif |
| created_at | TIMESTAMP | Date de création |
| updated_at | TIMESTAMP | Date de mise à jour |

#### **placement_test_domains** - Domaines de placement
| Colonne | Type | Description |
|---------|------|-------------|
| domain_id | SERIAL | Clé primaire |
| test_id | INTEGER | FK → placement_tests |
| domain_name | VARCHAR(100) | Nom du domaine |
| description | TEXT | Description |
| order_number | INTEGER | Ordre |
| created_at | TIMESTAMP | Date de création |
| updated_at | TIMESTAMP | Date de mise à jour |

#### **placement_test_objectives** - Objectifs de placement
| Colonne | Type | Description |
|---------|------|-------------|
| objective_id | SERIAL | Clé primaire |
| domain_id | INTEGER | FK → placement_test_domains |
| objective_text | TEXT | Texte de l'objectif |
| competence_level | VARCHAR(50) | Niveau de compétence |
| order_number | INTEGER | Ordre |
| created_at | TIMESTAMP | Date de création |
| updated_at | TIMESTAMP | Date de mise à jour |

#### **placement_test_questions** - Questions de placement
| Colonne | Type | Description |
|---------|------|-------------|
| question_id | SERIAL | Clé primaire |
| objective_id | INTEGER | FK → placement_test_objectives |
| question_text | TEXT | Texte de la question |
| question_type | VARCHAR(50) | Type de question |
| options | JSONB | Options |
| correct_answer | VARCHAR(255) | Réponse correcte |
| points | DECIMAL(5,2) | Points |
| order_number | INTEGER | Ordre |
| is_active | BOOLEAN | Question active |
| created_at | TIMESTAMP | Date de création |
| updated_at | TIMESTAMP | Date de mise à jour |

#### **placement_test_sessions** - Sessions de placement
| Colonne | Type | Description |
|---------|------|-------------|
| session_id | SERIAL | Clé primaire |
| student_id | BIGINT | FK → students.id |
| test_id | INTEGER | FK → placement_tests |
| started_at | TIMESTAMP | Début |
| completed_at | TIMESTAMP | Fin |
| status | VARCHAR(20) | Statut |
| total_score | DECIMAL(5,2) | Score total |
| percentage_score | DECIMAL(5,2) | Pourcentage |
| created_at | TIMESTAMP | Date de création |
| updated_at | TIMESTAMP | Date de mise à jour |

#### **placement_test_results** - Résultats de placement
| Colonne | Type | Description |
|---------|------|-------------|
| result_id | SERIAL | Clé primaire |
| session_id | INTEGER | FK → placement_test_sessions |
| objective_id | INTEGER | FK → placement_test_objectives |
| is_mastered | BOOLEAN | Objectif maîtrisé |
| score | DECIMAL(5,2) | Score |
| created_at | TIMESTAMP | Date de création |
| updated_at | TIMESTAMP | Date de mise à jour |

#### **student_placement_levels** - Niveaux de placement
| Colonne | Type | Description |
|---------|------|-------------|
| level_id | SERIAL | Clé primaire |
| student_id | BIGINT | FK → students.id |
| subject | VARCHAR(50) | Matière |
| determined_level | VARCHAR(10) | Niveau déterminé |
| level_display_name | VARCHAR(100) | Nom affiché |
| test_session_id | INTEGER | FK → placement_test_sessions |
| is_current | BOOLEAN | Niveau actuel |
| created_at | TIMESTAMP | Date de création |
| updated_at | TIMESTAMP | Date de mise à jour |

#### **test_sessions** - Sessions de test génériques
| Colonne | Type | Description |
|---------|------|-------------|
| session_id | SERIAL | Clé primaire |
| student_id | BIGINT | FK → students.id |
| test_type | VARCHAR(50) | Type de test |
| test_id | INTEGER | ID du test |
| started_at | TIMESTAMP | Début |
| completed_at | TIMESTAMP | Fin |
| status | VARCHAR(20) | Statut |
| score | DECIMAL(5,2) | Score |
| created_at | TIMESTAMP | Date de création |
| updated_at | TIMESTAMP | Date de mise à jour |

#### **test_results** - Résultats de test génériques
| Colonne | Type | Description |
|---------|------|-------------|
| result_id | SERIAL | Clé primaire |
| session_id | INTEGER | FK → test_sessions |
| question_id | INTEGER | FK → questions |
| answer | TEXT | Réponse |
| is_correct | BOOLEAN | Correcte |
| points | DECIMAL(5,2) | Points |
| created_at | TIMESTAMP | Date de création |

#### **student_levels** - Niveaux d'étudiants génériques
| Colonne | Type | Description |
|---------|------|-------------|
| level_id | SERIAL | Clé primaire |
| student_id | BIGINT | FK → students.id |
| subject | VARCHAR(50) | Matière |
| level | VARCHAR(10) | Niveau |
| is_current | BOOLEAN | Niveau actuel |
| created_at | TIMESTAMP | Date de création |
| updated_at | TIMESTAMP | Date de mise à jour |

---

## 🗄️ Base de données 3: TARL_AI (AI Service)

### Tables principales:

#### **learning_paths** - Parcours d'apprentissage personnalisés
| Colonne | Type | Description |
|---------|------|-------------|
| id | BIGSERIAL | Clé primaire |
| user_id | BIGINT | FK → users.id |
| student_id | BIGINT | FK → students.id |
| subject | VARCHAR(100) | Matière |
| current_level | VARCHAR(50) | Niveau actuel |
| target_level | VARCHAR(50) | Niveau cible |
| progress_percentage | DOUBLE | Progression % |
| status | VARCHAR(20) | ACTIVE, COMPLETED, PAUSED |
| created_at | TIMESTAMP | Date de création |
| updated_at | TIMESTAMP | Date de mise à jour |
| completed_at | TIMESTAMP | Date de complétion |

#### **path_steps** - Étapes du parcours
| Colonne | Type | Description |
|---------|------|-------------|
| id | BIGSERIAL | Clé primaire |
| learning_path_id | BIGINT | FK → learning_paths.id |
| step_order | INTEGER | Ordre de l'étape |
| step_type | VARCHAR(50) | Type (lesson, exercise, assessment) |
| content_id | BIGINT | ID du contenu |
| title | VARCHAR(200) | Titre |
| description | TEXT | Description |
| estimated_duration | INTEGER | Durée estimée (minutes) |
| status | VARCHAR(20) | NOT_STARTED, IN_PROGRESS, COMPLETED |
| completed_at | TIMESTAMP | Date de complétion |
| score | DOUBLE | Score obtenu |
| created_at | TIMESTAMP | Date de création |
| updated_at | TIMESTAMP | Date de mise à jour |

---

## 🗄️ Base de données 4: TARL_CONTENT (Content Service)

**Note**: Service en développement, pas encore d'entités définies.

Structure prévue:
- Ressources pédagogiques
- Exercices
- Leçons
- Médias (vidéos, images, audios)
- Documents PDF/PPTX

---

## 🗄️ Base de données 5: TARL_ANALYTICS (Analytics Service)

**Note**: Service en développement, pas encore d'entités définies.

Structure prévue:
- Statistiques de progression
- Rapports de performance
- Analyse des résultats
- Métriques d'engagement
- Tableaux de bord

---

## 🔗 Relations Inter-Services

### Clés étrangères logiques (via ID):

1. **Auth Service ↔ Assessment Service**
   - `tarl_sessions.student_id` → `students.id`
   - `placement_test_sessions.student_id` → `students.id`

2. **Auth Service ↔ AI Service**
   - `learning_paths.user_id` → `users.id`
   - `learning_paths.student_id` → `students.id`

3. **Auth Service ↔ Content Service**
   - À définir (via student_id, teacher_id)

4. **AI Service ↔ Content Service**
   - `path_steps.content_id` → content resources

5. **Assessment Service ↔ AI Service**
   - Les résultats TARL influencent les parcours AI

---

## 📝 Configuration des Bases de Données

### Auth Service (tarl_users)
```properties
spring.datasource.url=jdbc:postgresql://postgres:5432/tarl_users
spring.jpa.hibernate.ddl-auto=none
```

### Assessment Service (tarl_assessments)
```properties
spring.datasource.url=jdbc:postgresql://localhost:5432/tarl_assessments
spring.jpa.hibernate.ddl-auto=validate
```

### AI Service (tarl_ai)
```properties
spring.datasource.url=jdbc:postgresql://postgres:5432/tarl_ai
spring.jpa.hibernate.ddl-auto=update
```

### Content Service (tarl_content)
```properties
spring.datasource.url=jdbc:postgresql://postgres:5432/tarl_content
spring.jpa.hibernate.ddl-auto=update
```

### Analytics Service (tarl_analytics)
```properties
spring.datasource.url=jdbc:postgresql://postgres:5432/tarl_analytics
spring.jpa.hibernate.ddl-auto=update
```

---

## ⚠️ Points d'attention identifiés

### 1. **Cohérence des données**
- Les IDs des étudiants sont partagés entre services
- Pas de contraintes FK au niveau base de données (architecture microservices)
- Nécessité de mécanismes de synchronisation

### 2. **Migration des données**
- Assessment Service utilise `ddl-auto=validate` (production-ready)
- AI Service, Content et Analytics utilisent `ddl-auto=update` (développement)
- Auth Service utilise `ddl-auto=none` (migrations manuelles)

### 3. **Sécurité**
- Mot de passe par défaut: `SecureP@ssw0rd2023` (à changer en production)
- JWT secrets à sécuriser via variables d'environnement
- Les mots de passe étudiants suivent le format: `nom2025!` (texte clair)
- ⚠️ **CRITIQUE**: Les mots de passe sont stockés en texte clair (PlainTextPasswordEncoder)

### 4. **Niveaux scolaires**
- Système: CE1, CE2, CE3, CE4, CE5, CE6
- Pas de CP ou CM

### 5. **Niveaux de compétence TARL**
- pre_bases (Pré-bases)
- debutant (Débutant)
- intermediaire (Intermédiaire)
- avance (Avancé)
- excellent (Excellent)

### 6. **Schémas multiples détectés**
- ⚠️ Il existe un **schéma général complet** (DATABASE_SCHEMA.sql) qui n'est peut-être pas utilisé
- Les schémas actuels sont plus simples (user-service-schema.sql, tarl-groups-schema.sql)
- Risque de confusion entre la documentation et l'implémentation réelle

---

## 📊 Schéma relationnel simplifié

```
TARL_USERS
├── users (auth)
├── students ──┐
├── teachers   │
├── admins     │
├── directors  │
├── classes    │
├── tarl_groups├─── tarl_group_students
├── user_sessions
├── user_preferences
├── audit_logs
└── system_logs

TARL_ASSESSMENTS
├── tarl_assessments ──┬── tarl_objectives ──┬── tarl_questions
│                      │                      │
│                      └── tarl_sessions ────┴── student_responses
│                                            │
│                                            └── tarl_results
├── tarl_student_levels
├── placement_tests ──┬── placement_test_domains ──┬── placement_test_objectives
│                     │                             │
│                     └── placement_test_sessions ─┴── placement_test_questions
│                                                   │
│                                                   └── placement_test_results
└── student_placement_levels

TARL_AI
├── learning_paths ──── path_steps
│
└── (IA adaptative basée sur les résultats TARL)

TARL_CONTENT (en développement)
└── (Ressources pédagogiques, exercices, leçons)

TARL_ANALYTICS (en développement)
└── (Statistiques, rapports, métriques)
```

---

## 🔍 Requêtes SQL utiles

### Obtenir le niveau TARL actuel d'un étudiant
```sql
SELECT * FROM tarl_student_levels 
WHERE student_id = ? AND subject = ? AND is_current = true;
```

### Obtenir les groupes d'un étudiant
```sql
SELECT g.* FROM tarl_groups g
JOIN tarl_group_students tgs ON g.id = tgs.group_id
WHERE tgs.student_id = ? AND tgs.status = 'ACTIVE';
```

### Obtenir le parcours d'apprentissage actif
```sql
SELECT * FROM learning_paths 
WHERE student_id = ? AND status = 'ACTIVE';
```

### Statistiques de réussite par objectif
```sql
SELECT o.objective_text, 
       COUNT(*) as total_attempts,
       SUM(CASE WHEN r.is_mastered THEN 1 ELSE 0 END) as mastered_count
FROM tarl_objectives o
JOIN tarl_results r ON o.objective_id = r.objective_id
GROUP BY o.objective_id, o.objective_text;
```

---

## 📅 Date de création
13 Octobre 2025

## 🔄 Dernière mise à jour
13 Octobre 2025

---

## 🔍 Analyse et Diagnostic des Problèmes

### Problèmes critiques détectés :

#### 1. ⚠️ **Incohérence dans les schémas de base de données**

**Problème**: Plusieurs fichiers de schéma existent avec des structures différentes :
- `DATABASE_SCHEMA.sql` - Schéma complet avec types ENUM, vues matérialisées, triggers complexes
- `user-service-schema.sql` - Schéma simplifié actuellement utilisé
- `tarl-groups-schema.sql` - Schéma pour les groupes TARL

**Impact**: 
- Confusion sur quelle structure est réellement utilisée
- Risque de conflits lors des migrations
- Documentation possiblement incorrecte

**Recommandation**: 
- Identifier le schéma actif dans chaque base de données
- Archiver les schémas obsolètes
- Utiliser un outil de migration (Flyway ou Liquibase) pour versionner les changements

#### 2. 🔒 **Sécurité des mots de passe**

**Problème**: Les mots de passe sont stockés en **TEXTE CLAIR** avec PlainTextPasswordEncoder

**Détails**:
- Format des mots de passe étudiants: `nom2025!` (ex: alami2025!)
- Aucun hashage BCrypt ou autre algorithme sécurisé
- Violation des bonnes pratiques de sécurité

**Risque**: 
- Exposition des mots de passe en cas de fuite de données
- Non-conformité RGPD/LPD (protection des données personnelles)
- Vulnérabilité critique en production

**Recommandation URGENTE**: 
- Migrer vers BCryptPasswordEncoder
- Hasher tous les mots de passe existants
- Implémenter une politique de réinitialisation des mots de passe

#### 3. 🔄 **Configuration incohérente de Hibernate**

**Problème**: Différentes stratégies `ddl-auto` par service :
- Auth Service: `none` (migrations manuelles)
- Assessment Service: `validate` (production)
- AI/Content/Analytics: `update` (développement)

**Impact**:
- Risque de perte de données avec `update` en production
- Incohérence entre environnements
- Difficultés de débogage

**Recommandation**: 
- Uniformiser avec `validate` ou `none` pour tous les services
- Utiliser Flyway/Liquibase pour gérer les migrations
- Séparer les configurations dev/prod

#### 4. 🔗 **Absence de contraintes de référence inter-services**

**Problème**: Architecture microservices sans contraintes FK au niveau DB

**Exemple**:
```java
// Dans tarl_sessions
student_id BIGINT  // FK logique vers students.id (autre DB)
```

**Risques**:
- Données orphelines possibles
- Incohérences référentielles
- Difficultés de maintenance

**Recommandation**: 
- Implémenter des checks applicatifs robustes
- Ajouter des mécanismes de validation inter-services
- Envisager des événements/messages pour synchronisation

#### 5. 📊 **Tables dupliquées ou redondantes**

**Problème détecté**: Plusieurs tables similaires dans assessment-service :
- `tarl_assessments` + `placement_tests`
- `tarl_sessions` + `placement_test_sessions` + `test_sessions`
- `tarl_results` + `placement_test_results` + `test_results`
- `tarl_student_levels` + `student_placement_levels` + `student_levels`

**Impact**:
- Complexité inutile
- Risques d'incohérence des données
- Code de maintenance plus difficile

**Recommandation**: 
- Consolider les tables similaires
- Utiliser un champ `type` pour différencier (TARL vs Placement)
- Refactoriser le code pour utiliser une structure unifiée

#### 6. 🗄️ **Bases de données vides**

**Problème**: Content Service et Analytics Service n'ont pas encore d'entités définies

**Impact**:
- Fonctionnalités incomplètes
- Architecture non finalisée

**Recommandation**: 
- Définir les schémas avant le déploiement
- Documenter les structures prévues

### Résumé des priorités :

| Priorité | Problème | Criticité | Effort |
|----------|----------|-----------|--------|
| 1 | Sécurité des mots de passe | 🔴 Critique | Moyen |
| 2 | Incohérence des schémas | 🟠 Élevée | Élevé |
| 3 | Configuration Hibernate | 🟠 Élevée | Faible |
| 4 | Tables redondantes | 🟡 Moyenne | Élevé |
| 5 | Contraintes inter-services | 🟡 Moyenne | Moyen |
| 6 | Services incomplets | 🟢 Faible | Élevé |

---

## 📋 Scripts SQL disponibles

Le projet contient plus de **150 scripts SQL**, notamment :

### Scripts de structure :
- `DATABASE_SCHEMA.sql` - Schéma complet original
- `database/user-service-schema.sql` - Schéma auth-service
- `database/tarl-groups-schema.sql` - Schéma groupes TARL
- `database/create-diagnostic-system-schema.sql` - Système de diagnostic

### Scripts de données :
- `import_tests_ce*.sql` - Import des tests par niveau (CE1-CE6)
- `questions_*.sql` - Import des questions
- `import_students*.sql` - Import des étudiants
- `create-18-teachers*.sql` - Création des enseignants

### Scripts de migration :
- `migration_*.sql` - Scripts de migration
- `backup_*.sql` - Scripts de sauvegarde
- `nettoyage_*.sql` - Scripts de nettoyage

### Scripts utiles :
- `requetes_utiles_tarl_assessments.sql` - Requêtes utiles
- `voir-structure-tables.sql` - Visualisation de la structure
- `analyse_resultats_system.sql` - Analyse des résultats

