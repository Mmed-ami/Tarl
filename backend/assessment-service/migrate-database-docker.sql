-- ================================================================
-- Migration de la base de données pour les nouvelles fonctionnalités
-- À exécuter sur PostgreSQL Docker
-- ================================================================

\echo '=========================================='
\echo 'MIGRATION : Ajout des colonnes manquantes'
\echo '=========================================='

-- 1. Ajouter les colonnes manquantes à test_results
ALTER TABLE test_results 
ADD COLUMN IF NOT EXISTS pourcentage_reussite DOUBLE PRECISION,
ADD COLUMN IF NOT EXISTS nombre_faciles_correctes INTEGER DEFAULT 0,
ADD COLUMN IF NOT EXISTS nombre_moyennes_correctes INTEGER DEFAULT 0,
ADD COLUMN IF NOT EXISTS nombre_difficiles_correctes INTEGER DEFAULT 0,
ADD COLUMN IF NOT EXISTS total_faciles INTEGER DEFAULT 0,
ADD COLUMN IF NOT EXISTS total_moyennes INTEGER DEFAULT 0,
ADD COLUMN IF NOT EXISTS total_difficiles INTEGER DEFAULT 0,
ADD COLUMN IF NOT EXISTS questions_avec_erreurs JSONB DEFAULT '[]'::jsonb,
ADD COLUMN IF NOT EXISTS performance_par_objectif JSONB DEFAULT '{}'::jsonb,
ADD COLUMN IF NOT EXISTS objectifs_maitrises TEXT[] DEFAULT ARRAY[]::TEXT[],
ADD COLUMN IF NOT EXISTS objectifs_a_renforcer TEXT[] DEFAULT ARRAY[]::TEXT[],
ADD COLUMN IF NOT EXISTS temps_par_difficulte JSONB DEFAULT '{}'::jsonb,
ADD COLUMN IF NOT EXISTS recommended_level VARCHAR(10),
ADD COLUMN IF NOT EXISTS dominant_error_type VARCHAR(100),
ADD COLUMN IF NOT EXISTS completed BOOLEAN DEFAULT TRUE;

\echo 'Colonnes ajoutées à test_results !'

-- 2. Créer la table student_answer_details si elle n'existe pas
CREATE TABLE IF NOT EXISTS student_answer_details (
    id BIGSERIAL PRIMARY KEY,
    student_id BIGINT NOT NULL,
    test_id BIGINT NOT NULL,
    question_id BIGINT NOT NULL,
    objective_id BIGINT,
    objective_code VARCHAR(50),
    question_text TEXT,
    student_answer TEXT,
    correct_answer TEXT,
    is_correct BOOLEAN NOT NULL DEFAULT FALSE,
    error_type VARCHAR(100),
    error_analysis TEXT,
    difficulty_level VARCHAR(20),
    time_spent_seconds INTEGER DEFAULT 0,
    points_earned DOUBLE PRECISION DEFAULT 0.0,
    max_points DOUBLE PRECISION DEFAULT 1.0,
    created_at TIMESTAMP DEFAULT NOW(),
    
    -- Index pour améliorer les performances
    CONSTRAINT fk_sad_student FOREIGN KEY (student_id) REFERENCES students(id) ON DELETE CASCADE,
    CONSTRAINT fk_sad_test FOREIGN KEY (test_id) REFERENCES placement_tests(id) ON DELETE CASCADE,
    CONSTRAINT fk_sad_question FOREIGN KEY (question_id) REFERENCES questions(id) ON DELETE CASCADE,
    CONSTRAINT fk_sad_objective FOREIGN KEY (objective_id) REFERENCES objectives(id) ON DELETE SET NULL
);

-- Index pour les requêtes fréquentes
CREATE INDEX IF NOT EXISTS idx_sad_student_test ON student_answer_details(student_id, test_id);
CREATE INDEX IF NOT EXISTS idx_sad_test ON student_answer_details(test_id);
CREATE INDEX IF NOT EXISTS idx_sad_objective ON student_answer_details(objective_id);
CREATE INDEX IF NOT EXISTS idx_sad_is_correct ON student_answer_details(is_correct);

\echo 'Table student_answer_details créée !'

-- 3. Mettre à jour les valeurs existantes
UPDATE test_results 
SET pourcentage_reussite = score_global,
    completed = TRUE
WHERE pourcentage_reussite IS NULL;

\echo 'Valeurs par défaut appliquées !'

-- 4. Afficher le résumé
\echo ''
\echo '=========================================='
\echo 'RÉSUMÉ DE LA MIGRATION'
\echo '=========================================='

SELECT 
    'test_results' as table_name,
    COUNT(*) as nombre_colonnes
FROM information_schema.columns 
WHERE table_name = 'test_results';

SELECT 
    'student_answer_details' as table_name,
    COUNT(*) as nombre_colonnes
FROM information_schema.columns 
WHERE table_name = 'student_answer_details';

\echo ''
\echo '=========================================='
\echo 'MIGRATION TERMINÉE AVEC SUCCÈS !'
\echo '=========================================='

