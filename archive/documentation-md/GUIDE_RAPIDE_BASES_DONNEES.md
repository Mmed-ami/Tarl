# ⚡ GUIDE RAPIDE - BASES DE DONNÉES PLATEFORME TARL

**Guide de référence rapide pour les opérations courantes sur les bases de données**

---

## 🚀 DÉMARRAGE RAPIDE

### Lancer PostgreSQL
```bash
# Via Docker Compose
docker-compose up -d postgres

# Vérifier que le conteneur tourne
docker ps | grep tarl_postgres
```

### Connexion Rapide
```powershell
# Depuis PowerShell (Windows)
docker exec -it tarl_postgres psql -U postgres -d tarl_users

# Lister toutes les bases TARL
docker exec -it tarl_postgres psql -U postgres -c "\l" | findstr tarl
```

---

## 📦 LES 5 BASES DE DONNÉES

```
┌──────────────────┬─────────┬──────────────────────────┐
│ Base             │ Port    │ Description              │
├──────────────────┼─────────┼──────────────────────────┤
│ tarl_users       │ 8081    │ Auth, Users, Classes     │
│ tarl_assessments │ 8082    │ Tests, Résultats         │
│ tarl_ai          │ 8083    │ IA, Parcours             │
│ tarl_content     │ 8084    │ Contenu Pédagogique      │
│ tarl_analytics   │ 8085    │ Statistiques, Rapports   │
└──────────────────┴─────────┴──────────────────────────┘
```

---

## 🔍 COMMANDES DE DIAGNOSTIC

### Vérifier l'état des bases
```sql
-- Liste des bases TARL
SELECT datname, pg_size_pretty(pg_database_size(datname)) AS taille
FROM pg_database 
WHERE datname LIKE 'tarl_%';

-- Nombre de connexions actives par base
SELECT datname, count(*) 
FROM pg_stat_activity 
WHERE datname LIKE 'tarl_%'
GROUP BY datname;
```

### Vérifier l'espace disque
```sql
-- Taille de chaque base
SELECT 
    datname AS base,
    pg_size_pretty(pg_database_size(datname)) AS taille
FROM pg_database
WHERE datname IN ('tarl_users', 'tarl_assessments', 'tarl_ai', 'tarl_content', 'tarl_analytics')
ORDER BY pg_database_size(datname) DESC;
```

---

## 📊 BASE: tarl_users - REQUÊTES COURANTES

### Se connecter
```bash
docker exec -it tarl_postgres psql -U postgres -d tarl_users
```

### Statistiques Utilisateurs
```sql
-- Nombre d'utilisateurs par rôle
SELECT role, COUNT(*) as nombre
FROM users 
WHERE est_actif = TRUE
GROUP BY role
ORDER BY nombre DESC;

-- Dernières connexions
SELECT username, role, derniere_connexion
FROM users 
WHERE derniere_connexion IS NOT NULL
ORDER BY derniere_connexion DESC
LIMIT 10;
```

### Statistiques Classes
```sql
-- Nombre de classes par niveau
SELECT niveau, COUNT(*) as nb_classes, SUM(effectif_max) as places_totales
FROM classes
GROUP BY niveau
ORDER BY niveau;

-- Classes avec leurs enseignants
SELECT 
    c.niveau,
    c.section,
    CONCAT(u.first_name, ' ', u.last_name) as enseignant,
    c.effectif_max
FROM classes c
LEFT JOIN users u ON c.enseignant_id = u.id
ORDER BY c.niveau, c.section;
```

### Statistiques Élèves
```sql
-- Répartition par niveau TARL
SELECT niveau_tarl, COUNT(*) as nombre
FROM eleves
GROUP BY niveau_tarl
ORDER BY 
    CASE niveau_tarl
        WHEN 'DEBUTANT' THEN 1
        WHEN 'INTERMEDIAIRE' THEN 2
        WHEN 'AVANCE' THEN 3
        WHEN 'EXCELLENT' THEN 4
    END;

-- Top 10 élèves par points XP
SELECT 
    u.first_name,
    u.last_name,
    e.points_xp,
    e.niveau_gamification,
    e.niveau_tarl
FROM eleves e
JOIN users u ON e.user_id = u.id
ORDER BY e.points_xp DESC
LIMIT 10;

-- Élèves par classe
SELECT 
    c.niveau,
    c.section,
    COUNT(e.user_id) as nb_eleves,
    c.effectif_max,
    ROUND((COUNT(e.user_id)::decimal / c.effectif_max * 100), 2) as taux_remplissage
FROM classes c
LEFT JOIN eleves e ON e.classe_id = c.id
GROUP BY c.id, c.niveau, c.section, c.effectif_max
ORDER BY c.niveau, c.section;
```

### Tests & Résultats
```sql
-- Tests actifs
SELECT 
    t.titre,
    c.niveau,
    c.section,
    t.date_ouverture,
    t.date_fermeture,
    t.nombre_questions_total
FROM tests_positionnement t
JOIN classes c ON t.classe_id = c.id
WHERE t.statut = 'ACTIF'
ORDER BY t.date_ouverture DESC;

-- Taux de réussite par test
SELECT 
    t.titre,
    COUNT(rt.id) as nb_eleves,
    AVG(rt.score_total) as score_moyen,
    COUNT(CASE WHEN rt.est_complete THEN 1 END) as nb_completes
FROM tests_positionnement t
LEFT JOIN resultats_tests rt ON t.id = rt.test_id
GROUP BY t.id, t.titre
ORDER BY score_moyen DESC;

-- Performances par axe de compétence
SELECT 
    AVG(score_numeration) as moy_numeration,
    AVG(score_calcul) as moy_calcul,
    AVG(score_mesures) as moy_mesures,
    AVG(score_geometrie) as moy_geometrie,
    AVG(score_donnees) as moy_donnees,
    AVG(score_problemes) as moy_problemes
FROM resultats_tests
WHERE est_complete = TRUE;
```

### Groupes TARL
```sql
-- Répartition des groupes par classe
SELECT 
    c.niveau,
    c.section,
    g.nom,
    g.niveau_tarl,
    g.nombre_eleves,
    g.score_moyen
FROM groupes_tarl g
JOIN classes c ON g.classe_id = c.id
WHERE g.est_valide = TRUE
ORDER BY c.niveau, c.section;

-- Groupes avec lacunes principales
SELECT 
    g.nom,
    g.niveau_tarl,
    g.lacunes_principales,
    g.forces_principales,
    g.nombre_eleves
FROM groupes_tarl g
WHERE g.est_valide = TRUE
ORDER BY g.score_moyen;
```

### Badges & Gamification
```sql
-- Badges les plus obtenus
SELECT 
    b.nom,
    b.categorie,
    b.niveau,
    COUNT(eb.id) as fois_obtenu
FROM badges b
LEFT JOIN eleves_badges eb ON b.id = eb.badge_id
GROUP BY b.id, b.nom, b.categorie, b.niveau
ORDER BY fois_obtenu DESC;

-- Élèves avec le plus de badges
SELECT 
    u.first_name,
    u.last_name,
    COUNT(eb.badge_id) as nb_badges,
    e.points_xp
FROM users u
JOIN eleves e ON u.id = e.user_id
LEFT JOIN eleves_badges eb ON u.id = eb.eleve_id
GROUP BY u.id, u.first_name, u.last_name, e.points_xp
ORDER BY nb_badges DESC, e.points_xp DESC
LIMIT 20;
```

### Alertes Actives
```sql
-- Alertes non lues par niveau
SELECT 
    niveau,
    type_alerte,
    COUNT(*) as nombre
FROM alertes
WHERE est_lue = FALSE
GROUP BY niveau, type_alerte
ORDER BY 
    CASE niveau
        WHEN 'CRITIQUE' THEN 1
        WHEN 'URGENT' THEN 2
        WHEN 'ATTENTION' THEN 3
        WHEN 'INFO' THEN 4
    END;

-- Élèves en difficulté (alertes critiques)
SELECT 
    u.first_name,
    u.last_name,
    a.type_alerte,
    a.message,
    a.created_at
FROM alertes a
JOIN users u ON a.eleve_id = u.id
WHERE a.niveau IN ('CRITIQUE', 'URGENT')
  AND a.est_lue = FALSE
ORDER BY a.created_at DESC;
```

### Vues Matérialisées
```sql
-- Rafraîchir les vues
SELECT refresh_materialized_views();

-- Consulter stats classes
SELECT * FROM vue_stats_classes
ORDER BY score_moyen DESC;

-- Consulter stats élèves
SELECT * FROM vue_stats_eleves
WHERE tests_passes >= 1
ORDER BY progression_moyenne DESC NULLS LAST
LIMIT 20;
```

---

## 📝 BASE: tarl_assessments - REQUÊTES COURANTES

### Se connecter
```bash
docker exec -it tarl_postgres psql -U postgres -d tarl_assessments
```

### Tests de Positionnement
```sql
-- Niveaux actuels des élèves
SELECT 
    subject,
    level,
    COUNT(*) as nb_eleves
FROM student_levels
GROUP BY subject, level
ORDER BY subject, level;

-- Taux de réussite par matière et niveau
SELECT 
    subject,
    test_level,
    COUNT(*) as total_tests,
    SUM(CASE WHEN passed THEN 1 ELSE 0 END) as reussites,
    ROUND(AVG(score), 2) as score_moyen
FROM test_results
GROUP BY subject, test_level
ORDER BY subject, test_level;

-- Sessions de test en cours
SELECT 
    student_id,
    subject,
    starting_level,
    current_level,
    tests_taken,
    session_start
FROM test_sessions
WHERE completed = FALSE
ORDER BY session_start;

-- Progression dans les sessions
SELECT 
    subject,
    starting_level,
    final_level,
    COUNT(*) as nb_sessions,
    ROUND(AVG(tests_taken), 1) as moy_tests
FROM test_sessions
WHERE completed = TRUE
GROUP BY subject, starting_level, final_level
ORDER BY subject, starting_level;
```

---

## 🤖 BASE: tarl_ai - REQUÊTES COURANTES

### Se connecter
```bash
docker exec -it tarl_postgres psql -U postgres -d tarl_ai
```

### Parcours d'Apprentissage
```sql
-- Parcours actifs
SELECT 
    lp.user_id,
    lp.subject,
    lp.current_level,
    lp.target_level,
    COUNT(ps.id) as total_etapes,
    SUM(CASE WHEN ps.status = 'COMPLETED' THEN 1 ELSE 0 END) as etapes_terminees,
    SUM(ps.estimated_duration) as duree_totale_min
FROM learning_paths lp
LEFT JOIN path_steps ps ON lp.id = ps.learning_path_id
GROUP BY lp.id, lp.user_id, lp.subject, lp.current_level, lp.target_level;

-- Étapes par parcours
SELECT 
    ps.learning_path_id,
    ps.step_order,
    ps.title,
    ps.content_type,
    ps.estimated_duration,
    ps.status
FROM path_steps ps
ORDER BY ps.learning_path_id, ps.step_order;

-- Taux de complétion par type de contenu
SELECT 
    content_type,
    COUNT(*) as total,
    SUM(CASE WHEN status = 'COMPLETED' THEN 1 ELSE 0 END) as completes,
    ROUND(SUM(CASE WHEN status = 'COMPLETED' THEN 1 ELSE 0 END)::decimal / COUNT(*) * 100, 2) as taux_completion
FROM path_steps
GROUP BY content_type;
```

---

## 📚 BASE: tarl_content - REQUÊTES COURANTES

### Se connecter
```bash
docker exec -it tarl_postgres psql -U postgres -d tarl_content
```

### Contenu Disponible
```sql
-- Inventaire par type et niveau
SELECT 
    content_type,
    skill_level,
    COUNT(*) as nb_ressources,
    SUM(duration) as duree_totale_min
FROM content
GROUP BY content_type, skill_level
ORDER BY content_type, skill_level;

-- Contenu par matière
SELECT 
    subject,
    content_type,
    COUNT(*) as nombre
FROM content
GROUP BY subject, content_type
ORDER BY subject, nombre DESC;

-- Ressources les plus longues
SELECT 
    title,
    content_type,
    subject,
    skill_level,
    duration as duree_min
FROM content
ORDER BY duration DESC
LIMIT 10;
```

---

## 📊 BASE: tarl_analytics - REQUÊTES COURANTES

### Se connecter
```bash
docker exec -it tarl_postgres psql -U postgres -d tarl_analytics
```

### Progression Utilisateurs
```sql
-- Progression moyenne par matière
SELECT 
    subject,
    skill_level,
    COUNT(*) as nb_utilisateurs,
    ROUND(AVG(progress_percentage), 2) as progression_moyenne,
    SUM(time_spent) as temps_total_min
FROM user_progress
GROUP BY subject, skill_level
ORDER BY subject, skill_level;

-- Utilisateurs les plus actifs
SELECT 
    user_id,
    SUM(time_spent) as temps_total_min,
    COUNT(*) as nb_matieres,
    ROUND(AVG(progress_percentage), 2) as prog_moyenne
FROM user_progress
GROUP BY user_id
ORDER BY temps_total_min DESC
LIMIT 20;
```

### Performance Classes
```sql
-- Classement des classes
SELECT 
    class_name,
    subject,
    average_progress,
    student_count,
    completed_assessments,
    average_score
FROM class_performance
ORDER BY average_score DESC;

-- Performance globale par matière
SELECT 
    subject,
    COUNT(DISTINCT class_id) as nb_classes,
    SUM(student_count) as total_eleves,
    ROUND(AVG(average_progress), 2) as prog_moyenne,
    ROUND(AVG(average_score), 2) as score_moyen
FROM class_performance
GROUP BY subject;
```

---

## 🔧 OPÉRATIONS DE MAINTENANCE

### Backup Bases de Données
```bash
# Backup d'une base spécifique
docker exec -t tarl_postgres pg_dump -U postgres -d tarl_users > backup_tarl_users_$(date +%Y%m%d).sql

# Backup de toutes les bases TARL
for db in tarl_users tarl_assessments tarl_ai tarl_content tarl_analytics; do
    docker exec -t tarl_postgres pg_dump -U postgres -d $db > backup_${db}_$(date +%Y%m%d).sql
done
```

### Restauration
```bash
# Restaurer une base
docker exec -i tarl_postgres psql -U postgres -d tarl_users < backup_tarl_users_20251011.sql
```

### Nettoyage
```sql
-- Supprimer anciennes sessions (> 6 mois)
DELETE FROM sessions_activite 
WHERE date_connexion < NOW() - INTERVAL '6 months';

-- Archiver anciens tests (> 1 an)
UPDATE tests_positionnement 
SET statut = 'ARCHIVE'
WHERE statut = 'TERMINE' 
  AND date_fermeture < NOW() - INTERVAL '1 year';

-- VACUUM pour récupérer l'espace
VACUUM ANALYZE;
```

### Optimisation
```sql
-- Analyser les statistiques
ANALYZE;

-- Identifier les tables volumineuses
SELECT 
    schemaname,
    tablename,
    pg_size_pretty(pg_total_relation_size(schemaname||'.'||tablename)) AS size
FROM pg_tables
WHERE schemaname = 'public'
ORDER BY pg_total_relation_size(schemaname||'.'||tablename) DESC
LIMIT 10;

-- Identifier les index non utilisés
SELECT 
    schemaname,
    tablename,
    indexname,
    idx_scan,
    pg_size_pretty(pg_relation_size(indexrelid)) AS size
FROM pg_stat_user_indexes
WHERE idx_scan = 0
ORDER BY pg_relation_size(indexrelid) DESC;
```

---

## 🛠️ CRÉATION & MODIFICATION

### Créer un Nouvel Utilisateur
```sql
-- Dans tarl_users
INSERT INTO users (username, password, first_name, last_name, email, role)
VALUES ('nouvel.eleve', 'nouvel2025!', 'Nouvel', 'Élève', 'nouvel@example.com', 'ELEVE');

-- Récupérer l'ID créé
SELECT id FROM users WHERE username = 'nouvel.eleve';

-- Créer l'entrée élève (supposons id = 650)
INSERT INTO eleves (user_id, classe_id, niveau_tarl)
VALUES (650, 1, 'INTERMEDIAIRE');
```

### Créer une Nouvelle Classe
```sql
INSERT INTO classes (niveau, section, annee, etablissement_id, enseignant_id, effectif_max)
VALUES ('CE3', 'E', '2024-2025', 1, 10, 30);
```

### Créer un Test de Positionnement
```sql
-- Créer le test
INSERT INTO tests_positionnement (
    titre, 
    description, 
    classe_id, 
    createur_id, 
    date_ouverture, 
    date_fermeture, 
    duree_minutes,
    statut
)
VALUES (
    'Test CE3 - Mathématiques Novembre 2025',
    'Test de positionnement pour évaluer les compétences en mathématiques',
    1,  -- ID de la classe
    10, -- ID de l'enseignant
    NOW(),
    NOW() + INTERVAL '7 days',
    60,
    'ACTIF'
);
```

---

## 🔐 GESTION DES ACCÈS

### Vérifier les Permissions
```sql
-- Lister les rôles PostgreSQL
\du

-- Permissions sur une table
\dp users

-- Vérifier qui peut se connecter
SELECT rolname, rolcanlogin FROM pg_roles;
```

### Créer un Utilisateur Read-Only
```sql
-- Créer le rôle
CREATE ROLE tarl_readonly WITH LOGIN PASSWORD 'readonly_password';

-- Donner accès en lecture seule
GRANT CONNECT ON DATABASE tarl_users TO tarl_readonly;
GRANT USAGE ON SCHEMA public TO tarl_readonly;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO tarl_readonly;

-- Pour les futures tables
ALTER DEFAULT PRIVILEGES IN SCHEMA public
GRANT SELECT ON TABLES TO tarl_readonly;
```

---

## 📈 MONITORING & LOGS

### Connexions Actives
```sql
SELECT 
    datname,
    usename,
    application_name,
    client_addr,
    state,
    query_start,
    LEFT(query, 50) as query_preview
FROM pg_stat_activity
WHERE datname LIKE 'tarl_%'
ORDER BY query_start DESC;
```

### Queries Lentes
```sql
-- Activer le log des queries lentes (> 1 seconde)
ALTER DATABASE tarl_users SET log_min_duration_statement = 1000;

-- Voir les queries en cours depuis > 5 minutes
SELECT 
    pid,
    now() - query_start as duration,
    usename,
    query
FROM pg_stat_activity
WHERE state = 'active' 
  AND now() - query_start > interval '5 minutes'
ORDER BY duration DESC;
```

### Cache Hit Ratio
```sql
-- Ratio de cache (devrait être > 90%)
SELECT 
    sum(heap_blks_read) as heap_read,
    sum(heap_blks_hit) as heap_hit,
    sum(heap_blks_hit) / (sum(heap_blks_hit) + sum(heap_blks_read)) * 100 as cache_hit_ratio
FROM pg_statio_user_tables;
```

---

## 🚨 DÉPANNAGE RAPIDE

### Base de données ne répond pas
```bash
# Vérifier que PostgreSQL tourne
docker ps | grep postgres

# Redémarrer le conteneur
docker restart tarl_postgres

# Voir les logs
docker logs tarl_postgres --tail 100
```

### Connexion refusée
```bash
# Vérifier le port
netstat -an | grep 5433

# Tester la connexion
docker exec -it tarl_postgres psql -U postgres -c "SELECT version();"
```

### Table ou base manquante
```sql
-- Lister toutes les bases
\l

-- Lister toutes les tables
\dt

-- Re-créer les bases si nécessaire
docker exec -i tarl_postgres psql -U postgres < database/init-db.sql
```

### Performances dégradées
```sql
-- Reindexer une table
REINDEX TABLE users;

-- Analyser et vacuum
VACUUM ANALYZE users;

-- Vérifier les verrous
SELECT * FROM pg_locks WHERE NOT granted;
```

---

## 📚 RESSOURCES UTILES

### Fichiers de Référence
- `DATABASE_SCHEMA.sql` - Schéma complet avec documentation
- `docker-compose.yml` - Configuration des services
- `database/init-db.sql` - Script d'initialisation
- `ANALYSE_BASES_DONNEES_COMPLETE.md` - Documentation détaillée
- `SCHEMA_VISUEL_BASES_DONNEES.md` - Diagrammes et schémas

### Commandes psql Utiles
```sql
\l              -- Lister les bases de données
\c dbname       -- Se connecter à une base
\dt             -- Lister les tables
\d tablename    -- Décrire une table
\di             -- Lister les index
\dv             -- Lister les vues
\df             -- Lister les fonctions
\du             -- Lister les utilisateurs
\q              -- Quitter psql
\?              -- Aide sur les commandes psql
\h              -- Aide sur les commandes SQL
```

---

## ⚡ SCRIPTS BATCH UTILES

### Script de Connexion Rapide (PowerShell)
```powershell
# Sauvegarder dans: connect-db.ps1
param(
    [string]$database = "tarl_users"
)

docker exec -it tarl_postgres psql -U postgres -d $database
```

Usage: `.\connect-db.ps1 -database tarl_assessments`

### Script de Backup Automatique (PowerShell)
```powershell
# Sauvegarder dans: backup-all-db.ps1
$date = Get-Date -Format "yyyyMMdd_HHmmss"
$databases = @("tarl_users", "tarl_assessments", "tarl_ai", "tarl_content", "tarl_analytics")

foreach ($db in $databases) {
    Write-Host "Backup de $db..."
    docker exec -t tarl_postgres pg_dump -U postgres -d $db > "backup_${db}_${date}.sql"
}

Write-Host "Backups terminés!"
```

---

**📅 Dernière mise à jour:** 11 Octobre 2025  
**👤 Auteur:** Documentation Technique Plateforme TARL  
**📧 Support:** Consulter README.md pour informations de contact


