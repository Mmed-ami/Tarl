-- ============================================================================
-- SCHÉMA DE BASE DE DONNÉES POSTGRESQL - PLATEFORME TARL
-- ============================================================================
-- Version: 1.0
-- Date: 9 Octobre 2024
-- SGBD: PostgreSQL 15+
-- Encodage: UTF-8
-- ============================================================================

-- ============================================================================
-- EXTENSIONS POSTGRESQL
-- ============================================================================

CREATE EXTENSION IF NOT EXISTS "uuid-ossp";
CREATE EXTENSION IF NOT EXISTS "pg_trgm"; -- Pour recherche full-text
CREATE EXTENSION IF NOT EXISTS "btree_gin"; -- Pour index optimisés

-- ============================================================================
-- TYPES ÉNUMÉRÉS (ENUMS)
-- ============================================================================

CREATE TYPE role_type AS ENUM ('ADMIN', 'DIRECTEUR', 'ENSEIGNANT', 'ELEVE');

CREATE TYPE niveau_scolaire AS ENUM ('CE1', 'CE2', 'CE3', 'CE4', 'CE5', 'CE6');

CREATE TYPE niveau_tarl AS ENUM ('DEBUTANT', 'INTERMEDIAIRE', 'AVANCE', 'EXCELLENT');

CREATE TYPE axe_competence AS ENUM (
    'NUMERATION',
    'CALCUL',
    'MESURES',
    'GEOMETRIE',
    'DONNEES',
    'PROBLEMES'
);

CREATE TYPE difficulte AS ENUM ('FACILE', 'MOYEN', 'DIFFICILE');

CREATE TYPE statut_test AS ENUM ('BROUILLON', 'ACTIF', 'TERMINE', 'ARCHIVE');

CREATE TYPE type_contenu AS ENUM ('COURS', 'EXERCICE', 'VIDEO', 'JEU', 'EVALUATION');

CREATE TYPE statut_validation AS ENUM ('BROUILLON', 'EN_ATTENTE', 'VALIDE', 'REJETE', 'ARCHIVE');

CREATE TYPE type_alerte AS ENUM (
    'DECROCHAGE',
    'STAGNATION',
    'REGRESSION',
    'INTERVENTION_URGENTE',
    'PROGRESSION_EXCEPTIONNELLE'
);

CREATE TYPE niveau_alerte AS ENUM ('INFO', 'ATTENTION', 'URGENT', 'CRITIQUE');

CREATE TYPE statut_recommandation AS ENUM ('EN_ATTENTE', 'ACCEPTE', 'REJETE', 'MODIFIE');

CREATE TYPE categorie_badge AS ENUM (
    'PERFORMANCE',
    'PERSEVERANCE',
    'PROGRESSION',
    'SPECIALITE',
    'COMPLETUDE',
    'SPECIAL'
);

CREATE TYPE niveau_badge AS ENUM ('BRONZE', 'ARGENT', 'OR', 'PLATINE', 'DIAMANT');

-- ============================================================================
-- TABLE: etablissements
-- Description: Écoles utilisant la plateforme
-- ============================================================================

CREATE TABLE etablissements (
    id BIGSERIAL PRIMARY KEY,
    code VARCHAR(20) UNIQUE NOT NULL,
    nom VARCHAR(255) NOT NULL,
    ville VARCHAR(100) NOT NULL,
    region VARCHAR(100) NOT NULL,
    adresse TEXT,
    telephone VARCHAR(20),
    email VARCHAR(255),
    directeur_id BIGINT, -- FK vers users (définie plus tard)
    date_creation TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    est_actif BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE INDEX idx_etablissements_ville ON etablissements(ville);
CREATE INDEX idx_etablissements_region ON etablissements(region);

COMMENT ON TABLE etablissements IS 'Établissements scolaires (écoles primaires)';

-- ============================================================================
-- TABLE: users
-- Description: Tous les utilisateurs (Admin, Directeur, Enseignant, Élève)
-- ============================================================================

CREATE TABLE users (
    id BIGSERIAL PRIMARY KEY,
    username VARCHAR(100) UNIQUE NOT NULL,
    password VARCHAR(255) NOT NULL, -- Format: nom2025! (plain text comme spécifié)
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255),
    role role_type NOT NULL,
    langue VARCHAR(5) DEFAULT 'fr', -- 'fr' ou 'ar'
    etablissement_id BIGINT REFERENCES etablissements(id) ON DELETE SET NULL,
    date_naissance DATE, -- Pour ELEVE
    avatar_url VARCHAR(500),
    est_actif BOOLEAN DEFAULT TRUE,
    derniere_connexion TIMESTAMP,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE INDEX idx_users_username ON users(username);
CREATE INDEX idx_users_role ON users(role);
CREATE INDEX idx_users_etablissement ON users(etablissement_id);
CREATE INDEX idx_users_email ON users(email);

COMMENT ON TABLE users IS 'Utilisateurs de la plateforme (polymorphisme)';

-- Mise à jour de la FK directeur dans etablissements
ALTER TABLE etablissements 
    ADD CONSTRAINT fk_etablissements_directeur 
    FOREIGN KEY (directeur_id) REFERENCES users(id) ON DELETE SET NULL;

-- ============================================================================
-- TABLE: classes
-- Description: Classes scolaires (CE1-A, CE2-B, etc.)
-- ============================================================================

CREATE TABLE classes (
    id BIGSERIAL PRIMARY KEY,
    niveau niveau_scolaire NOT NULL,
    section VARCHAR(10) NOT NULL, -- 'A', 'B', 'C', etc.
    annee VARCHAR(20) NOT NULL, -- '2024-2025'
    etablissement_id BIGINT NOT NULL REFERENCES etablissements(id) ON DELETE CASCADE,
    enseignant_id BIGINT REFERENCES users(id) ON DELETE SET NULL,
    effectif_max INTEGER DEFAULT 35,
    salle VARCHAR(50),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    UNIQUE(niveau, section, annee, etablissement_id)
);

CREATE INDEX idx_classes_etablissement ON classes(etablissement_id);
CREATE INDEX idx_classes_enseignant ON classes(enseignant_id);
CREATE INDEX idx_classes_annee ON classes(annee);

COMMENT ON TABLE classes IS 'Classes scolaires';

-- ============================================================================
-- TABLE: eleves
-- Description: Extension de users pour les élèves
-- ============================================================================

CREATE TABLE eleves (
    user_id BIGINT PRIMARY KEY REFERENCES users(id) ON DELETE CASCADE,
    classe_id BIGINT REFERENCES classes(id) ON DELETE SET NULL,
    niveau_tarl niveau_tarl DEFAULT 'INTERMEDIAIRE',
    groupe_tarl_id BIGINT, -- FK vers groupes_tarl (définie plus tard)
    points_xp INTEGER DEFAULT 0,
    niveau_gamification INTEGER DEFAULT 1,
    serie_reussite_actuelle INTEGER DEFAULT 0, -- Streak
    meilleure_serie INTEGER DEFAULT 0,
    temps_total_minutes INTEGER DEFAULT 0,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE INDEX idx_eleves_classe ON eleves(classe_id);
CREATE INDEX idx_eleves_niveau_tarl ON eleves(niveau_tarl);
CREATE INDEX idx_eleves_groupe ON eleves(groupe_tarl_id);

COMMENT ON TABLE eleves IS 'Données spécifiques aux élèves';

-- ============================================================================
-- TABLE: enseignants
-- Description: Extension de users pour les enseignants
-- ============================================================================

CREATE TABLE enseignants (
    user_id BIGINT PRIMARY KEY REFERENCES users(id) ON DELETE CASCADE,
    specialite VARCHAR(100),
    anciennete INTEGER DEFAULT 0, -- En années
    numero_matricule VARCHAR(50) UNIQUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

COMMENT ON TABLE enseignants IS 'Données spécifiques aux enseignants';

-- ============================================================================
-- TABLE: questions
-- Description: Banque de questions H5P
-- ============================================================================

CREATE TABLE questions (
    id BIGSERIAL PRIMARY KEY,
    enonce TEXT NOT NULL,
    axe_competence axe_competence NOT NULL,
    niveau_scolaire niveau_scolaire NOT NULL,
    niveau_tarl niveau_tarl NOT NULL,
    difficulte difficulte NOT NULL,
    type_h5p VARCHAR(100) NOT NULL, -- 'MultipleChoice', 'DragAndDrop', etc.
    contenu_h5p JSONB NOT NULL, -- Contenu H5P complet
    bonne_reponse JSONB NOT NULL,
    explication TEXT,
    points INTEGER DEFAULT 10,
    temps_estime INTEGER DEFAULT 60, -- En secondes
    auteur_id BIGINT REFERENCES users(id) ON DELETE SET NULL,
    nombre_utilisations INTEGER DEFAULT 0,
    taux_reussite DECIMAL(5,2), -- Pourcentage de réussite global
    mots_clefs TEXT[], -- Array de mots-clés
    est_actif BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE INDEX idx_questions_axe ON questions(axe_competence);
CREATE INDEX idx_questions_niveau_scolaire ON questions(niveau_scolaire);
CREATE INDEX idx_questions_niveau_tarl ON questions(niveau_tarl);
CREATE INDEX idx_questions_difficulte ON questions(difficulte);
CREATE INDEX idx_questions_type ON questions(type_h5p);
CREATE INDEX idx_questions_mots_clefs ON questions USING GIN(mots_clefs);

COMMENT ON TABLE questions IS 'Banque de questions pour tests et exercices';

-- ============================================================================
-- TABLE: tests_positionnement
-- Description: Tests de positionnement créés par les enseignants
-- ============================================================================

CREATE TABLE tests_positionnement (
    id BIGSERIAL PRIMARY KEY,
    titre VARCHAR(255) NOT NULL,
    description TEXT,
    classe_id BIGINT NOT NULL REFERENCES classes(id) ON DELETE CASCADE,
    createur_id BIGINT NOT NULL REFERENCES users(id) ON DELETE SET NULL,
    date_ouverture TIMESTAMP NOT NULL,
    date_fermeture TIMESTAMP NOT NULL,
    duree_minutes INTEGER NOT NULL,
    statut statut_test DEFAULT 'BROUILLON',
    mode_adaptatif BOOLEAN DEFAULT FALSE, -- Si true, questions adaptées au niveau
    nombre_questions_total INTEGER DEFAULT 0,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    CHECK (date_fermeture > date_ouverture)
);

CREATE INDEX idx_tests_classe ON tests_positionnement(classe_id);
CREATE INDEX idx_tests_createur ON tests_positionnement(createur_id);
CREATE INDEX idx_tests_statut ON tests_positionnement(statut);
CREATE INDEX idx_tests_dates ON tests_positionnement(date_ouverture, date_fermeture);

COMMENT ON TABLE tests_positionnement IS 'Tests de positionnement TARL';

-- ============================================================================
-- TABLE: tests_questions
-- Description: Association entre tests et questions
-- ============================================================================

CREATE TABLE tests_questions (
    id BIGSERIAL PRIMARY KEY,
    test_id BIGINT NOT NULL REFERENCES tests_positionnement(id) ON DELETE CASCADE,
    question_id BIGINT NOT NULL REFERENCES questions(id) ON DELETE CASCADE,
    ordre INTEGER NOT NULL,
    est_obligatoire BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    UNIQUE(test_id, question_id),
    UNIQUE(test_id, ordre)
);

CREATE INDEX idx_tests_questions_test ON tests_questions(test_id);
CREATE INDEX idx_tests_questions_question ON tests_questions(question_id);

COMMENT ON TABLE tests_questions IS 'Questions composant chaque test';

-- ============================================================================
-- TABLE: resultats_tests
-- Description: Résultats des tests passés par les élèves
-- ============================================================================

CREATE TABLE resultats_tests (
    id BIGSERIAL PRIMARY KEY,
    test_id BIGINT NOT NULL REFERENCES tests_positionnement(id) ON DELETE CASCADE,
    eleve_id BIGINT NOT NULL REFERENCES users(id) ON DELETE CASCADE,
    date_debut TIMESTAMP NOT NULL,
    date_fin TIMESTAMP,
    score_total DECIMAL(5,2), -- Pourcentage (0-100)
    score_numeration DECIMAL(5,2),
    score_calcul DECIMAL(5,2),
    score_mesures DECIMAL(5,2),
    score_geometrie DECIMAL(5,2),
    score_donnees DECIMAL(5,2),
    score_problemes DECIMAL(5,2),
    niveau_tarl_obtenu niveau_tarl,
    niveau_tarl_precedent niveau_tarl,
    feedback_ia TEXT,
    patterns_erreurs JSONB, -- Analyse IA des erreurs
    duree_reelle_minutes INTEGER,
    est_complete BOOLEAN DEFAULT FALSE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    UNIQUE(test_id, eleve_id)
);

CREATE INDEX idx_resultats_test ON resultats_tests(test_id);
CREATE INDEX idx_resultats_eleve ON resultats_tests(eleve_id);
CREATE INDEX idx_resultats_niveau_tarl ON resultats_tests(niveau_tarl_obtenu);
CREATE INDEX idx_resultats_date ON resultats_tests(date_debut);

COMMENT ON TABLE resultats_tests IS 'Résultats individuels des tests';

-- ============================================================================
-- TABLE: reponses_eleves
-- Description: Réponses détaillées des élèves aux questions
-- ============================================================================

CREATE TABLE reponses_eleves (
    id BIGSERIAL PRIMARY KEY,
    resultat_test_id BIGINT NOT NULL REFERENCES resultats_tests(id) ON DELETE CASCADE,
    question_id BIGINT NOT NULL REFERENCES questions(id) ON DELETE CASCADE,
    reponse_eleve JSONB NOT NULL,
    est_correcte BOOLEAN NOT NULL,
    temps_reponse INTEGER, -- En secondes
    points_obtenus DECIMAL(5,2),
    tentatives INTEGER DEFAULT 1,
    feedback TEXT,
    type_erreur VARCHAR(50), -- 'CALCUL', 'COMPREHENSION', 'RETENUE', etc.
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE INDEX idx_reponses_resultat ON reponses_eleves(resultat_test_id);
CREATE INDEX idx_reponses_question ON reponses_eleves(question_id);
CREATE INDEX idx_reponses_correcte ON reponses_eleves(est_correcte);
CREATE INDEX idx_reponses_type_erreur ON reponses_eleves(type_erreur);

COMMENT ON TABLE reponses_eleves IS 'Réponses détaillées aux questions de tests';

-- ============================================================================
-- TABLE: groupes_tarl
-- Description: Groupes homogènes formés par l'IA
-- ============================================================================

CREATE TABLE groupes_tarl (
    id BIGSERIAL PRIMARY KEY,
    nom VARCHAR(100) NOT NULL,
    classe_id BIGINT NOT NULL REFERENCES classes(id) ON DELETE CASCADE,
    niveau_tarl niveau_tarl NOT NULL,
    date_creation TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    algorithme VARCHAR(100), -- 'KMEANS_DBSCAN v1.0'
    centroide JSONB, -- Vecteur de features du centroïde
    score_homogeneite DECIMAL(5,2), -- Silhouette score
    lacunes_principales axe_competence[],
    forces_principales axe_competence[],
    score_moyen DECIMAL(5,2),
    nombre_eleves INTEGER DEFAULT 0,
    est_valide BOOLEAN DEFAULT FALSE, -- Validé par enseignant
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE INDEX idx_groupes_classe ON groupes_tarl(classe_id);
CREATE INDEX idx_groupes_niveau_tarl ON groupes_tarl(niveau_tarl);
CREATE INDEX idx_groupes_valide ON groupes_tarl(est_valide);

COMMENT ON TABLE groupes_tarl IS 'Groupes TARL formés par clustering IA';

-- Mise à jour de la FK dans eleves
ALTER TABLE eleves
    ADD CONSTRAINT fk_eleves_groupe_tarl
    FOREIGN KEY (groupe_tarl_id) REFERENCES groupes_tarl(id) ON DELETE SET NULL;

-- ============================================================================
-- TABLE: contenus_pedagogiques
-- Description: Cours, exercices, vidéos, etc.
-- ============================================================================

CREATE TABLE contenus_pedagogiques (
    id BIGSERIAL PRIMARY KEY,
    titre VARCHAR(255) NOT NULL,
    description TEXT,
    type_contenu type_contenu NOT NULL,
    axe_competence axe_competence NOT NULL,
    niveau_tarl niveau_tarl NOT NULL,
    difficulte difficulte NOT NULL,
    contenu_h5p JSONB, -- Contenu H5P si applicable
    url_externe VARCHAR(500), -- Pour vidéos YouTube, etc.
    duree_estimee INTEGER, -- En minutes
    objectifs_pedagogiques TEXT,
    mots_clefs TEXT[],
    auteur_id BIGINT REFERENCES users(id) ON DELETE SET NULL,
    statut_validation statut_validation DEFAULT 'BROUILLON',
    validateur_id BIGINT REFERENCES users(id) ON DELETE SET NULL,
    date_validation TIMESTAMP,
    nombre_utilisations INTEGER DEFAULT 0,
    score_satisfaction DECIMAL(3,2), -- Note sur 5
    est_actif BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE INDEX idx_contenus_type ON contenus_pedagogiques(type_contenu);
CREATE INDEX idx_contenus_axe ON contenus_pedagogiques(axe_competence);
CREATE INDEX idx_contenus_niveau_tarl ON contenus_pedagogiques(niveau_tarl);
CREATE INDEX idx_contenus_difficulte ON contenus_pedagogiques(difficulte);
CREATE INDEX idx_contenus_statut ON contenus_pedagogiques(statut_validation);
CREATE INDEX idx_contenus_auteur ON contenus_pedagogiques(auteur_id);
CREATE INDEX idx_contenus_mots_clefs ON contenus_pedagogiques USING GIN(mots_clefs);

COMMENT ON TABLE contenus_pedagogiques IS 'Contenus pédagogiques (cours, exercices, etc.)';

-- ============================================================================
-- TABLE: recommandations
-- Description: Recommandations IA de contenus pour groupes
-- ============================================================================

CREATE TABLE recommandations (
    id BIGSERIAL PRIMARY KEY,
    groupe_tarl_id BIGINT NOT NULL REFERENCES groupes_tarl(id) ON DELETE CASCADE,
    contenu_id BIGINT NOT NULL REFERENCES contenus_pedagogiques(id) ON DELETE CASCADE,
    score_recommandation DECIMAL(5,4) NOT NULL, -- 0.0 à 1.0
    composantes_score JSONB, -- Détail des composantes du score
    explication TEXT,
    algorithme VARCHAR(100),
    date_generation TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    statut_enseignant statut_recommandation DEFAULT 'EN_ATTENTE',
    date_decision TIMESTAMP,
    commentaire_enseignant TEXT,
    ordre_priorite INTEGER,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE INDEX idx_recommandations_groupe ON recommandations(groupe_tarl_id);
CREATE INDEX idx_recommandations_contenu ON recommandations(contenu_id);
CREATE INDEX idx_recommandations_statut ON recommandations(statut_enseignant);
CREATE INDEX idx_recommandations_score ON recommandations(score_recommandation DESC);

COMMENT ON TABLE recommandations IS 'Recommandations IA de contenus pour groupes TARL';

-- ============================================================================
-- TABLE: assignments
-- Description: Contenus assignés à des groupes ou élèves
-- ============================================================================

CREATE TABLE assignments (
    id BIGSERIAL PRIMARY KEY,
    contenu_id BIGINT NOT NULL REFERENCES contenus_pedagogiques(id) ON DELETE CASCADE,
    enseignant_id BIGINT NOT NULL REFERENCES users(id) ON DELETE CASCADE,
    groupe_tarl_id BIGINT REFERENCES groupes_tarl(id) ON DELETE CASCADE,
    eleve_id BIGINT REFERENCES users(id) ON DELETE CASCADE,
    date_debut TIMESTAMP NOT NULL,
    date_fin TIMESTAMP,
    est_obligatoire BOOLEAN DEFAULT FALSE,
    instructions TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    CHECK (groupe_tarl_id IS NOT NULL OR eleve_id IS NOT NULL)
);

CREATE INDEX idx_assignments_contenu ON assignments(contenu_id);
CREATE INDEX idx_assignments_enseignant ON assignments(enseignant_id);
CREATE INDEX idx_assignments_groupe ON assignments(groupe_tarl_id);
CREATE INDEX idx_assignments_eleve ON assignments(eleve_id);
CREATE INDEX idx_assignments_dates ON assignments(date_debut, date_fin);

COMMENT ON TABLE assignments IS 'Assignations de contenus à groupes ou élèves';

-- ============================================================================
-- TABLE: resultats_exercices
-- Description: Résultats des exercices effectués par les élèves
-- ============================================================================

CREATE TABLE resultats_exercices (
    id BIGSERIAL PRIMARY KEY,
    contenu_id BIGINT NOT NULL REFERENCES contenus_pedagogiques(id) ON DELETE CASCADE,
    eleve_id BIGINT NOT NULL REFERENCES users(id) ON DELETE CASCADE,
    assignment_id BIGINT REFERENCES assignments(id) ON DELETE SET NULL,
    date_debut TIMESTAMP NOT NULL,
    date_fin TIMESTAMP,
    score_obtenu DECIMAL(5,2),
    reussite BOOLEAN,
    reponses JSONB, -- Détails des réponses
    feedback TEXT,
    duree_reelle_minutes INTEGER,
    est_complete BOOLEAN DEFAULT FALSE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE INDEX idx_resultats_exercices_contenu ON resultats_exercices(contenu_id);
CREATE INDEX idx_resultats_exercices_eleve ON resultats_exercices(eleve_id);
CREATE INDEX idx_resultats_exercices_assignment ON resultats_exercices(assignment_id);
CREATE INDEX idx_resultats_exercices_date ON resultats_exercices(date_debut);

COMMENT ON TABLE resultats_exercices IS 'Résultats des exercices effectués';

-- ============================================================================
-- TABLE: badges
-- Description: Badges disponibles dans le système de gamification
-- ============================================================================

CREATE TABLE badges (
    id BIGSERIAL PRIMARY KEY,
    nom VARCHAR(100) NOT NULL UNIQUE,
    description TEXT NOT NULL,
    icone VARCHAR(20), -- Emoji ou URL
    categorie categorie_badge NOT NULL,
    niveau niveau_badge NOT NULL,
    points_xp_requis INTEGER,
    condition_obtention TEXT NOT NULL,
    ordre_affichage INTEGER,
    est_actif BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE INDEX idx_badges_categorie ON badges(categorie);
CREATE INDEX idx_badges_niveau ON badges(niveau);

COMMENT ON TABLE badges IS 'Badges de gamification';

-- ============================================================================
-- TABLE: eleves_badges
-- Description: Badges obtenus par les élèves
-- ============================================================================

CREATE TABLE eleves_badges (
    id BIGSERIAL PRIMARY KEY,
    eleve_id BIGINT NOT NULL REFERENCES users(id) ON DELETE CASCADE,
    badge_id BIGINT NOT NULL REFERENCES badges(id) ON DELETE CASCADE,
    date_obtention TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    contexte TEXT, -- Détails sur comment le badge a été obtenu
    UNIQUE(eleve_id, badge_id)
);

CREATE INDEX idx_eleves_badges_eleve ON eleves_badges(eleve_id);
CREATE INDEX idx_eleves_badges_badge ON eleves_badges(badge_id);
CREATE INDEX idx_eleves_badges_date ON eleves_badges(date_obtention);

COMMENT ON TABLE eleves_badges IS 'Badges obtenus par les élèves';

-- ============================================================================
-- TABLE: alertes
-- Description: Alertes générées par l'IA ou le système
-- ============================================================================

CREATE TABLE alertes (
    id BIGSERIAL PRIMARY KEY,
    type_alerte type_alerte NOT NULL,
    niveau niveau_alerte NOT NULL,
    message TEXT NOT NULL,
    eleve_id BIGINT REFERENCES users(id) ON DELETE CASCADE,
    groupe_id BIGINT REFERENCES groupes_tarl(id) ON DELETE CASCADE,
    classe_id BIGINT REFERENCES classes(id) ON DELETE CASCADE,
    enseignant_id BIGINT REFERENCES users(id) ON DELETE CASCADE,
    directeur_id BIGINT REFERENCES users(id) ON DELETE CASCADE,
    recommandation TEXT,
    donnees_contexte JSONB,
    est_lue BOOLEAN DEFAULT FALSE,
    date_lecture TIMESTAMP,
    action_prise TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    CHECK (eleve_id IS NOT NULL OR groupe_id IS NOT NULL OR classe_id IS NOT NULL)
);

CREATE INDEX idx_alertes_type ON alertes(type_alerte);
CREATE INDEX idx_alertes_niveau ON alertes(niveau);
CREATE INDEX idx_alertes_eleve ON alertes(eleve_id);
CREATE INDEX idx_alertes_groupe ON alertes(groupe_id);
CREATE INDEX idx_alertes_classe ON alertes(classe_id);
CREATE INDEX idx_alertes_enseignant ON alertes(enseignant_id);
CREATE INDEX idx_alertes_lue ON alertes(est_lue);
CREATE INDEX idx_alertes_date ON alertes(created_at);

COMMENT ON TABLE alertes IS 'Alertes système et IA';

-- ============================================================================
-- TABLE: predictions_progression
-- Description: Prédictions IA de la progression des élèves
-- ============================================================================

CREATE TABLE predictions_progression (
    id BIGSERIAL PRIMARY KEY,
    eleve_id BIGINT NOT NULL REFERENCES users(id) ON DELETE CASCADE,
    date_prediction TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    probabilite_progression DECIMAL(5,2), -- Probabilité de passer au niveau suivant (%)
    temps_estime_jours INTEGER, -- Temps estimé pour progresser
    score_predit_1_mois DECIMAL(5,2),
    score_predit_3_mois DECIMAL(5,2),
    risque_decrochage VARCHAR(20), -- 'FAIBLE', 'MOYEN', 'ELEVE'
    confiance DECIMAL(5,2), -- Confiance du modèle (%)
    modele VARCHAR(100), -- Nom du modèle ML utilisé
    features_importance JSONB,
    recommandations TEXT[],
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE INDEX idx_predictions_eleve ON predictions_progression(eleve_id);
CREATE INDEX idx_predictions_date ON predictions_progression(date_prediction);
CREATE INDEX idx_predictions_risque ON predictions_progression(risque_decrochage);

COMMENT ON TABLE predictions_progression IS 'Prédictions IA de progression des élèves';

-- ============================================================================
-- TABLE: sessions_activite
-- Description: Logs de sessions pour analytics
-- ============================================================================

CREATE TABLE sessions_activite (
    id BIGSERIAL PRIMARY KEY,
    user_id BIGINT NOT NULL REFERENCES users(id) ON DELETE CASCADE,
    date_connexion TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    date_deconnexion TIMESTAMP,
    duree_minutes INTEGER,
    ip_adresse INET,
    user_agent TEXT,
    actions_effectuees INTEGER DEFAULT 0,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE INDEX idx_sessions_user ON sessions_activite(user_id);
CREATE INDEX idx_sessions_date ON sessions_activite(date_connexion);

COMMENT ON TABLE sessions_activite IS 'Sessions utilisateurs pour analytics';

-- ============================================================================
-- TABLE: historique_niveau_tarl
-- Description: Historique des changements de niveau TARL
-- ============================================================================

CREATE TABLE historique_niveau_tarl (
    id BIGSERIAL PRIMARY KEY,
    eleve_id BIGINT NOT NULL REFERENCES users(id) ON DELETE CASCADE,
    ancien_niveau niveau_tarl,
    nouveau_niveau niveau_tarl NOT NULL,
    date_changement TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    test_id BIGINT REFERENCES tests_positionnement(id) ON DELETE SET NULL,
    score_obtenu DECIMAL(5,2),
    commentaire TEXT
);

CREATE INDEX idx_historique_tarl_eleve ON historique_niveau_tarl(eleve_id);
CREATE INDEX idx_historique_tarl_date ON historique_niveau_tarl(date_changement);

COMMENT ON TABLE historique_niveau_tarl IS 'Historique des changements de niveau TARL';

-- ============================================================================
-- TABLE: jobs_ia
-- Description: Jobs asynchrones IA (clustering, recommandations, etc.)
-- ============================================================================

CREATE TABLE jobs_ia (
    id UUID PRIMARY KEY DEFAULT uuid_generate_v4(),
    type_job VARCHAR(50) NOT NULL, -- 'CLUSTERING', 'RECOMMENDATION', 'PREDICTION'
    statut VARCHAR(20) DEFAULT 'PENDING', -- 'PENDING', 'PROCESSING', 'COMPLETED', 'FAILED'
    classe_id BIGINT REFERENCES classes(id) ON DELETE CASCADE,
    groupe_id BIGINT REFERENCES groupes_tarl(id) ON DELETE CASCADE,
    parametres JSONB,
    resultat JSONB,
    erreur TEXT,
    progression INTEGER DEFAULT 0, -- 0-100%
    date_debut TIMESTAMP,
    date_fin TIMESTAMP,
    temps_execution_secondes INTEGER,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE INDEX idx_jobs_ia_type ON jobs_ia(type_job);
CREATE INDEX idx_jobs_ia_statut ON jobs_ia(statut);
CREATE INDEX idx_jobs_ia_classe ON jobs_ia(classe_id);
CREATE INDEX idx_jobs_ia_date ON jobs_ia(created_at);

COMMENT ON TABLE jobs_ia IS 'Jobs asynchrones du module IA';

-- ============================================================================
-- VUES MATÉRIALISÉES (Pour Performances)
-- ============================================================================

-- Vue: Statistiques par classe
CREATE MATERIALIZED VIEW vue_stats_classes AS
SELECT 
    c.id AS classe_id,
    c.niveau,
    c.section,
    c.annee,
    c.etablissement_id,
    COUNT(DISTINCT e.user_id) AS nombre_eleves,
    AVG(rt.score_total) AS score_moyen,
    STDDEV(rt.score_total) AS ecart_type_score,
    COUNT(DISTINCT CASE WHEN e.niveau_tarl = 'DEBUTANT' THEN e.user_id END) AS nb_debutant,
    COUNT(DISTINCT CASE WHEN e.niveau_tarl = 'INTERMEDIAIRE' THEN e.user_id END) AS nb_intermediaire,
    COUNT(DISTINCT CASE WHEN e.niveau_tarl = 'AVANCE' THEN e.user_id END) AS nb_avance,
    COUNT(DISTINCT CASE WHEN e.niveau_tarl = 'EXCELLENT' THEN e.user_id END) AS nb_excellent,
    AVG(rt.score_numeration) AS score_moyen_numeration,
    AVG(rt.score_calcul) AS score_moyen_calcul,
    AVG(rt.score_mesures) AS score_moyen_mesures,
    AVG(rt.score_geometrie) AS score_moyen_geometrie,
    AVG(rt.score_donnees) AS score_moyen_donnees,
    AVG(rt.score_problemes) AS score_moyen_problemes
FROM classes c
LEFT JOIN eleves e ON e.classe_id = c.id
LEFT JOIN resultats_tests rt ON rt.eleve_id = e.user_id
WHERE rt.est_complete = TRUE
GROUP BY c.id, c.niveau, c.section, c.annee, c.etablissement_id;

CREATE UNIQUE INDEX ON vue_stats_classes(classe_id);

-- Vue: Statistiques par élève
CREATE MATERIALIZED VIEW vue_stats_eleves AS
SELECT 
    u.id AS eleve_id,
    u.first_name,
    u.last_name,
    e.classe_id,
    e.niveau_tarl,
    e.groupe_tarl_id,
    e.points_xp,
    e.niveau_gamification,
    COUNT(DISTINCT rt.id) AS tests_passes,
    AVG(rt.score_total) AS score_moyen,
    MAX(rt.score_total) AS meilleur_score,
    MIN(rt.score_total) AS moins_bon_score,
    COUNT(DISTINCT rex.id) AS exercices_completes,
    AVG(rex.score_obtenu) AS score_moyen_exercices,
    COUNT(DISTINCT eb.badge_id) AS nombre_badges,
    e.temps_total_minutes,
    CASE 
        WHEN COUNT(DISTINCT rt.id) >= 2 THEN 
            (MAX(rt.score_total) - MIN(rt.score_total)) / NULLIF(COUNT(DISTINCT rt.id) - 1, 0)
        ELSE NULL 
    END AS progression_moyenne
FROM users u
JOIN eleves e ON e.user_id = u.id
LEFT JOIN resultats_tests rt ON rt.eleve_id = u.id AND rt.est_complete = TRUE
LEFT JOIN resultats_exercices rex ON rex.eleve_id = u.id AND rex.est_complete = TRUE
LEFT JOIN eleves_badges eb ON eb.eleve_id = u.id
GROUP BY u.id, u.first_name, u.last_name, e.classe_id, e.niveau_tarl, e.groupe_tarl_id, e.points_xp, e.niveau_gamification, e.temps_total_minutes;

CREATE UNIQUE INDEX ON vue_stats_eleves(eleve_id);

-- ============================================================================
-- FONCTIONS ET TRIGGERS
-- ============================================================================

-- Fonction: Mise à jour automatique de updated_at
CREATE OR REPLACE FUNCTION update_updated_at_column()
RETURNS TRIGGER AS $$
BEGIN
    NEW.updated_at = CURRENT_TIMESTAMP;
    RETURN NEW;
END;
$$ LANGUAGE plpgsql;

-- Application du trigger sur toutes les tables pertinentes
CREATE TRIGGER update_etablissements_updated_at BEFORE UPDATE ON etablissements
    FOR EACH ROW EXECUTE FUNCTION update_updated_at_column();

CREATE TRIGGER update_users_updated_at BEFORE UPDATE ON users
    FOR EACH ROW EXECUTE FUNCTION update_updated_at_column();

CREATE TRIGGER update_classes_updated_at BEFORE UPDATE ON classes
    FOR EACH ROW EXECUTE FUNCTION update_updated_at_column();

CREATE TRIGGER update_eleves_updated_at BEFORE UPDATE ON eleves
    FOR EACH ROW EXECUTE FUNCTION update_updated_at_column();

CREATE TRIGGER update_tests_updated_at BEFORE UPDATE ON tests_positionnement
    FOR EACH ROW EXECUTE FUNCTION update_updated_at_column();

CREATE TRIGGER update_resultats_tests_updated_at BEFORE UPDATE ON resultats_tests
    FOR EACH ROW EXECUTE FUNCTION update_updated_at_column();

CREATE TRIGGER update_groupes_tarl_updated_at BEFORE UPDATE ON groupes_tarl
    FOR EACH ROW EXECUTE FUNCTION update_updated_at_column();

CREATE TRIGGER update_contenus_updated_at BEFORE UPDATE ON contenus_pedagogiques
    FOR EACH ROW EXECUTE FUNCTION update_updated_at_column();

CREATE TRIGGER update_jobs_ia_updated_at BEFORE UPDATE ON jobs_ia
    FOR EACH ROW EXECUTE FUNCTION update_updated_at_column();

-- Fonction: Mettre à jour le nombre d'élèves dans un groupe
CREATE OR REPLACE FUNCTION update_groupe_nombre_eleves()
RETURNS TRIGGER AS $$
BEGIN
    IF TG_OP = 'INSERT' OR TG_OP = 'UPDATE' THEN
        UPDATE groupes_tarl 
        SET nombre_eleves = (
            SELECT COUNT(*) 
            FROM eleves 
            WHERE groupe_tarl_id = NEW.groupe_tarl_id
        )
        WHERE id = NEW.groupe_tarl_id;
    END IF;
    
    IF TG_OP = 'DELETE' OR (TG_OP = 'UPDATE' AND OLD.groupe_tarl_id IS DISTINCT FROM NEW.groupe_tarl_id) THEN
        UPDATE groupes_tarl 
        SET nombre_eleves = (
            SELECT COUNT(*) 
            FROM eleves 
            WHERE groupe_tarl_id = OLD.groupe_tarl_id
        )
        WHERE id = OLD.groupe_tarl_id;
    END IF;
    
    RETURN NEW;
END;
$$ LANGUAGE plpgsql;

CREATE TRIGGER trigger_update_groupe_nombre_eleves
AFTER INSERT OR UPDATE OR DELETE ON eleves
FOR EACH ROW EXECUTE FUNCTION update_groupe_nombre_eleves();

-- Fonction: Historiser les changements de niveau TARL
CREATE OR REPLACE FUNCTION historiser_niveau_tarl()
RETURNS TRIGGER AS $$
BEGIN
    IF OLD.niveau_tarl IS DISTINCT FROM NEW.niveau_tarl THEN
        INSERT INTO historique_niveau_tarl (eleve_id, ancien_niveau, nouveau_niveau, date_changement)
        VALUES (NEW.user_id, OLD.niveau_tarl, NEW.niveau_tarl, CURRENT_TIMESTAMP);
    END IF;
    RETURN NEW;
END;
$$ LANGUAGE plpgsql;

CREATE TRIGGER trigger_historiser_niveau_tarl
AFTER UPDATE ON eleves
FOR EACH ROW EXECUTE FUNCTION historiser_niveau_tarl();

-- Fonction: Rafraîchir les vues matérialisées
CREATE OR REPLACE FUNCTION refresh_materialized_views()
RETURNS VOID AS $$
BEGIN
    REFRESH MATERIALIZED VIEW CONCURRENTLY vue_stats_classes;
    REFRESH MATERIALIZED VIEW CONCURRENTLY vue_stats_eleves;
END;
$$ LANGUAGE plpgsql;

-- ============================================================================
-- DONNÉES INITIALES (SEEDS)
-- ============================================================================

-- Insertion des badges par défaut
INSERT INTO badges (nom, description, icone, categorie, niveau, points_xp_requis, condition_obtention, ordre_affichage) VALUES
('Premier Test', 'Félicitations ! Tu as passé ton premier test de positionnement', '🏆', 'COMPLETUDE', 'BRONZE', 0, 'Passer 1 test', 1),
('Travailleur Acharné', 'Tu as complété 20 exercices en une semaine !', '💪', 'PERSEVERANCE', 'ARGENT', 500, 'Compléter 20 exercices en 7 jours', 2),
('Maître du Calcul', 'Score parfait de 100% sur 5 exercices de calcul', '🧮', 'SPECIALITE', 'OR', 750, 'Score 100% sur 5 exercices CALCUL', 3),
('Génie de la Géométrie', 'Score > 90% en géométrie pendant 3 tests consécutifs', '📐', 'SPECIALITE', 'OR', 750, 'Score > 90% en GEOMETRIE sur 3 tests', 4),
('En Route vers l''Excellence', 'Tu as progressé d''un niveau TARL !', '🚀', 'PROGRESSION', 'OR', 1000, 'Passer au niveau TARL supérieur', 5),
('Champion de la Régularité', 'Connexion quotidienne pendant 30 jours', '📅', 'PERSEVERANCE', 'PLATINE', 1500, 'Connexion quotidienne 30 jours', 6),
('Explorateur', 'Tu as essayé au moins un exercice de chaque axe', '🗺️', 'COMPLETUDE', 'ARGENT', 300, 'Faire 1 exercice par axe', 7),
('Série Royale', 'Série de 10 réussites consécutives', '👑', 'PERFORMANCE', 'OR', 800, 'Série de 10 réussites', 8),
('Expert des Problèmes', 'Score > 90% sur 10 problèmes complexes', '🧩', 'SPECIALITE', 'PLATINE', 2000, 'Score > 90% sur 10 PROBLEMES', 9),
('Légende TARL', 'Niveau EXCELLENT atteint avec score > 90%', '⭐', 'PERFORMANCE', 'DIAMANT', 5000, 'Atteindre niveau EXCELLENT avec score > 90%', 10);

-- ============================================================================
-- SCRIPTS DE MAINTENANCE
-- ============================================================================

-- Rafraîchir les vues matérialisées (à exécuter périodiquement via cron)
-- SELECT refresh_materialized_views();

-- Nettoyer les anciennes sessions (> 6 mois)
-- DELETE FROM sessions_activite WHERE date_connexion < NOW() - INTERVAL '6 months';

-- Archiver les anciens tests terminés (> 1 an)
-- UPDATE tests_positionnement SET statut = 'ARCHIVE' 
-- WHERE statut = 'TERMINE' AND date_fermeture < NOW() - INTERVAL '1 year';

-- ============================================================================
-- PERMISSIONS (À adapter selon environnement)
-- ============================================================================

-- Créer les rôles
-- CREATE ROLE tarl_admin WITH LOGIN PASSWORD 'admin_password';
-- CREATE ROLE tarl_app WITH LOGIN PASSWORD 'app_password';
-- CREATE ROLE tarl_readonly WITH LOGIN PASSWORD 'readonly_password';

-- Permissions admin (tous droits)
-- GRANT ALL PRIVILEGES ON ALL TABLES IN SCHEMA public TO tarl_admin;
-- GRANT ALL PRIVILEGES ON ALL SEQUENCES IN SCHEMA public TO tarl_admin;

-- Permissions application (lecture/écriture normale)
-- GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO tarl_app;
-- GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO tarl_app;

-- Permissions lecture seule (analytics, BI)
-- GRANT SELECT ON ALL TABLES IN SCHEMA public TO tarl_readonly;

-- ============================================================================
-- FIN DU SCHÉMA
-- ============================================================================

COMMENT ON DATABASE postgres IS 'Base de données Plateforme TARL - Enseignement Adaptatif';

