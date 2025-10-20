-- ============================================================================
-- VÉRIFICATION ET ORGANISATION DES ÉLÈVES PAR NIVEAU ADMINISTRATIF
-- ============================================================================
-- Ce script permet de :
-- 1. Vérifier les niveaux administratifs de chaque élève
-- 2. Créer une vue pour organiser les élèves par niveau
-- 3. Créer des listes d'élèves pour chaque niveau (CE1 à CE6)
-- ============================================================================

\c tarl_users;

-- ============================================================================
-- ÉTAPE 1 : VÉRIFIER LES DONNÉES ACTUELLES
-- ============================================================================

DO $$
BEGIN
    RAISE NOTICE '';
    RAISE NOTICE '╔══════════════════════════════════════════════════════════════╗';
    RAISE NOTICE '║  VÉRIFICATION DES NIVEAUX ADMINISTRATIFS DES ÉLÈVES         ║';
    RAISE NOTICE '╚══════════════════════════════════════════════════════════════╝';
    RAISE NOTICE '';
END $$;

-- Vérifier le nombre total d'élèves
DO $$
DECLARE
    total_students INTEGER;
BEGIN
    SELECT COUNT(*) INTO total_students FROM students;
    RAISE NOTICE '📊 TOTAL ÉLÈVES : %', total_students;
    RAISE NOTICE '';
END $$;

-- Statistiques par niveau
SELECT 
    '📈 RÉPARTITION PAR NIVEAU :' AS info;

SELECT 
    class_level AS "Niveau",
    COUNT(*) AS "Nombre d'élèves",
    ROUND(COUNT(*) * 100.0 / (SELECT COUNT(*) FROM students), 2) AS "Pourcentage %"
FROM students
WHERE status = 'ACTIVE'
GROUP BY class_level
ORDER BY class_level;

-- ============================================================================
-- ÉTAPE 2 : CRÉER UNE VUE POUR ORGANISER LES ÉLÈVES PAR NIVEAU
-- ============================================================================

DO $$
BEGIN
    RAISE NOTICE '';
    RAISE NOTICE '🔧 CRÉATION DE LA VUE students_by_level...';
END $$;

-- Drop de la vue si elle existe déjà
DROP VIEW IF EXISTS students_by_level CASCADE;

-- Créer la vue
CREATE VIEW students_by_level AS
SELECT 
    s.id AS student_id,
    s.user_id,
    u.email,
    s.first_name AS prenom,
    s.last_name AS nom,
    s.class_level AS niveau_administratif,
    s.date_of_birth AS date_naissance,
    s.school AS ecole,
    s.parent_name AS nom_parent,
    s.parent_phone AS telephone_parent,
    s.parent_email AS email_parent,
    s.enrollment_date AS date_inscription,
    s.status AS statut,
    s.created_at AS date_creation
FROM students s
INNER JOIN users u ON s.user_id = u.id
WHERE s.status = 'ACTIVE'
ORDER BY s.class_level, s.last_name, s.first_name;

-- Créer des index pour optimiser les requêtes
CREATE INDEX IF NOT EXISTS idx_students_class_level_active ON students(class_level, status);

DO $$
BEGIN
    RAISE NOTICE '✅ Vue students_by_level créée avec succès';
    RAISE NOTICE '';
END $$;

-- ============================================================================
-- ÉTAPE 3 : CRÉER UNE TABLE DE SYNTHÈSE (OPTIONNEL)
-- ============================================================================

DO $$
BEGIN
    RAISE NOTICE '🔧 CRÉATION DE LA TABLE level_statistics...';
END $$;

-- Drop de la table si elle existe déjà
DROP TABLE IF EXISTS level_statistics CASCADE;

-- Créer la table de statistiques par niveau
CREATE TABLE level_statistics (
    id SERIAL PRIMARY KEY,
    class_level VARCHAR(10) NOT NULL UNIQUE,
    total_students INTEGER DEFAULT 0,
    active_students INTEGER DEFAULT 0,
    inactive_students INTEGER DEFAULT 0,
    male_students INTEGER DEFAULT 0,
    female_students INTEGER DEFAULT 0,
    average_age NUMERIC(4,2),
    last_updated TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- Insérer les statistiques initiales
INSERT INTO level_statistics (class_level, total_students, active_students, inactive_students)
SELECT 
    class_level,
    COUNT(*) AS total_students,
    COUNT(CASE WHEN status = 'ACTIVE' THEN 1 END) AS active_students,
    COUNT(CASE WHEN status != 'ACTIVE' THEN 1 END) AS inactive_students
FROM students
GROUP BY class_level;

DO $$
BEGIN
    RAISE NOTICE '✅ Table level_statistics créée et initialisée';
    RAISE NOTICE '';
END $$;

-- ============================================================================
-- ÉTAPE 4 : LISTES D'ÉLÈVES PAR NIVEAU
-- ============================================================================

DO $$
BEGIN
    RAISE NOTICE '';
    RAISE NOTICE '╔══════════════════════════════════════════════════════════════╗';
    RAISE NOTICE '║  LISTES DES ÉLÈVES PAR NIVEAU ADMINISTRATIF                 ║';
    RAISE NOTICE '╚══════════════════════════════════════════════════════════════╝';
    RAISE NOTICE '';
END $$;

-- ============================================================================
-- LISTE DES ÉLÈVES CE1
-- ============================================================================

DO $$
DECLARE
    count_ce1 INTEGER;
BEGIN
    SELECT COUNT(*) INTO count_ce1 FROM students_by_level WHERE niveau_administratif = 'CE1';
    RAISE NOTICE '';
    RAISE NOTICE '📚 NIVEAU CE1 : % élèves', count_ce1;
    RAISE NOTICE '━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━';
END $$;

SELECT 
    student_id AS "ID",
    nom AS "Nom",
    prenom AS "Prénom",
    email AS "Email",
    date_inscription AS "Inscrit le"
FROM students_by_level
WHERE niveau_administratif = 'CE1'
ORDER BY nom, prenom;

-- ============================================================================
-- LISTE DES ÉLÈVES CE2
-- ============================================================================

DO $$
DECLARE
    count_ce2 INTEGER;
BEGIN
    SELECT COUNT(*) INTO count_ce2 FROM students_by_level WHERE niveau_administratif = 'CE2';
    RAISE NOTICE '';
    RAISE NOTICE '📚 NIVEAU CE2 : % élèves', count_ce2;
    RAISE NOTICE '━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━';
END $$;

SELECT 
    student_id AS "ID",
    nom AS "Nom",
    prenom AS "Prénom",
    email AS "Email",
    date_inscription AS "Inscrit le"
FROM students_by_level
WHERE niveau_administratif = 'CE2'
ORDER BY nom, prenom;

-- ============================================================================
-- LISTE DES ÉLÈVES CE3
-- ============================================================================

DO $$
DECLARE
    count_ce3 INTEGER;
BEGIN
    SELECT COUNT(*) INTO count_ce3 FROM students_by_level WHERE niveau_administratif = 'CE3';
    RAISE NOTICE '';
    RAISE NOTICE '📚 NIVEAU CE3 : % élèves', count_ce3;
    RAISE NOTICE '━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━';
END $$;

SELECT 
    student_id AS "ID",
    nom AS "Nom",
    prenom AS "Prénom",
    email AS "Email",
    date_inscription AS "Inscrit le"
FROM students_by_level
WHERE niveau_administratif = 'CE3'
ORDER BY nom, prenom;

-- ============================================================================
-- LISTE DES ÉLÈVES CE4
-- ============================================================================

DO $$
DECLARE
    count_ce4 INTEGER;
BEGIN
    SELECT COUNT(*) INTO count_ce4 FROM students_by_level WHERE niveau_administratif = 'CE4';
    RAISE NOTICE '';
    RAISE NOTICE '📚 NIVEAU CE4 : % élèves', count_ce4;
    RAISE NOTICE '━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━';
END $$;

SELECT 
    student_id AS "ID",
    nom AS "Nom",
    prenom AS "Prénom",
    email AS "Email",
    date_inscription AS "Inscrit le"
FROM students_by_level
WHERE niveau_administratif = 'CE4'
ORDER BY nom, prenom;

-- ============================================================================
-- LISTE DES ÉLÈVES CE5
-- ============================================================================

DO $$
DECLARE
    count_ce5 INTEGER;
BEGIN
    SELECT COUNT(*) INTO count_ce5 FROM students_by_level WHERE niveau_administratif = 'CE5';
    RAISE NOTICE '';
    RAISE NOTICE '📚 NIVEAU CE5 : % élèves', count_ce5;
    RAISE NOTICE '━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━';
END $$;

SELECT 
    student_id AS "ID",
    nom AS "Nom",
    prenom AS "Prénom",
    email AS "Email",
    date_inscription AS "Inscrit le"
FROM students_by_level
WHERE niveau_administratif = 'CE5'
ORDER BY nom, prenom;

-- ============================================================================
-- LISTE DES ÉLÈVES CE6
-- ============================================================================

DO $$
DECLARE
    count_ce6 INTEGER;
BEGIN
    SELECT COUNT(*) INTO count_ce6 FROM students_by_level WHERE niveau_administratif = 'CE6';
    RAISE NOTICE '';
    RAISE NOTICE '📚 NIVEAU CE6 : % élèves', count_ce6;
    RAISE NOTICE '━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━';
END $$;

SELECT 
    student_id AS "ID",
    nom AS "Nom",
    prenom AS "Prénom",
    email AS "Email",
    date_inscription AS "Inscrit le"
FROM students_by_level
WHERE niveau_administratif = 'CE6'
ORDER BY nom, prenom;

-- ============================================================================
-- ÉTAPE 5 : CRÉER UNE FONCTION POUR OBTENIR LA LISTE DES ÉLÈVES PAR NIVEAU
-- ============================================================================

CREATE OR REPLACE FUNCTION get_students_by_level(level_name VARCHAR)
RETURNS TABLE (
    student_id BIGINT,
    nom VARCHAR,
    prenom VARCHAR,
    email VARCHAR,
    telephone_parent VARCHAR,
    date_inscription DATE,
    statut VARCHAR
) AS $$
BEGIN
    RETURN QUERY
    SELECT 
        s.id,
        s.last_name,
        s.first_name,
        u.email,
        s.parent_phone,
        s.enrollment_date,
        s.status
    FROM students s
    INNER JOIN users u ON s.user_id = u.id
    WHERE s.class_level = level_name
    AND s.status = 'ACTIVE'
    ORDER BY s.last_name, s.first_name;
END;
$$ LANGUAGE plpgsql;

-- Exemple d'utilisation : SELECT * FROM get_students_by_level('CE6');

-- ============================================================================
-- ÉTAPE 6 : TABLEAU RÉCAPITULATIF FINAL
-- ============================================================================

DO $$
BEGIN
    RAISE NOTICE '';
    RAISE NOTICE '╔══════════════════════════════════════════════════════════════╗';
    RAISE NOTICE '║  RÉCAPITULATIF FINAL                                        ║';
    RAISE NOTICE '╚══════════════════════════════════════════════════════════════╝';
    RAISE NOTICE '';
END $$;

SELECT 
    '📊 TABLEAU RÉCAPITULATIF PAR NIVEAU' AS titre;

SELECT 
    class_level AS "Niveau",
    COUNT(*) AS "Total",
    COUNT(CASE WHEN status = 'ACTIVE' THEN 1 END) AS "Actifs",
    COUNT(CASE WHEN status != 'ACTIVE' THEN 1 END) AS "Inactifs",
    ROUND(AVG(EXTRACT(YEAR FROM AGE(date_of_birth))), 1) AS "Âge moyen"
FROM students
GROUP BY class_level
ORDER BY class_level;

-- ============================================================================
-- ÉTAPE 7 : EXPORT DES DONNÉES (OPTIONNEL)
-- ============================================================================

-- Créer une vue pour export facile
CREATE OR REPLACE VIEW export_students_by_level AS
SELECT 
    s.class_level AS niveau,
    s.id AS student_id,
    s.last_name AS nom,
    s.first_name AS prenom,
    u.email,
    s.date_of_birth AS date_naissance,
    s.parent_name AS parent,
    s.parent_phone AS telephone,
    s.enrollment_date AS inscription,
    s.status AS statut
FROM students s
INNER JOIN users u ON s.user_id = u.id
ORDER BY s.class_level, s.last_name, s.first_name;

-- Pour exporter en CSV (depuis psql) :
-- \copy (SELECT * FROM export_students_by_level WHERE niveau = 'CE1') TO 'eleves_ce1.csv' WITH CSV HEADER
-- \copy (SELECT * FROM export_students_by_level WHERE niveau = 'CE2') TO 'eleves_ce2.csv' WITH CSV HEADER
-- \copy (SELECT * FROM export_students_by_level WHERE niveau = 'CE3') TO 'eleves_ce3.csv' WITH CSV HEADER
-- \copy (SELECT * FROM export_students_by_level WHERE niveau = 'CE4') TO 'eleves_ce4.csv' WITH CSV HEADER
-- \copy (SELECT * FROM export_students_by_level WHERE niveau = 'CE5') TO 'eleves_ce5.csv' WITH CSV HEADER
-- \copy (SELECT * FROM export_students_by_level WHERE niveau = 'CE6') TO 'eleves_ce6.csv' WITH CSV HEADER

DO $$
BEGIN
    RAISE NOTICE '';
    RAISE NOTICE '╔══════════════════════════════════════════════════════════════╗';
    RAISE NOTICE '║  ✅ VÉRIFICATION TERMINÉE AVEC SUCCÈS                       ║';
    RAISE NOTICE '║                                                              ║';
    RAISE NOTICE '║  OBJETS CRÉÉS :                                             ║';
    RAISE NOTICE '║  • Vue : students_by_level                                  ║';
    RAISE NOTICE '║  • Table : level_statistics                                 ║';
    RAISE NOTICE '║  • Fonction : get_students_by_level(level)                  ║';
    RAISE NOTICE '║  • Vue : export_students_by_level                           ║';
    RAISE NOTICE '║                                                              ║';
    RAISE NOTICE '║  UTILISATION :                                              ║';
    RAISE NOTICE '║  SELECT * FROM students_by_level WHERE niveau_administratif = ''CE6''; ║';
    RAISE NOTICE '║  SELECT * FROM get_students_by_level(''CE6'');                 ║';
    RAISE NOTICE '║  SELECT * FROM level_statistics;                            ║';
    RAISE NOTICE '╚══════════════════════════════════════════════════════════════╝';
    RAISE NOTICE '';
END $$;

