-- ============================================================================
-- VÉRIFICATION ET CRÉATION DE LA TABLE test_results ENRICHIE
-- ============================================================================
-- Ce script vérifie si test_results existe et l'enrichit avec tous les champs
-- nécessaires pour l'affichage complet des résultats côté frontend
-- ============================================================================

\c tarl_assessments;

DO $$
BEGIN
    RAISE NOTICE '';
    RAISE NOTICE '╔══════════════════════════════════════════════════════════════╗';
    RAISE NOTICE '║  VÉRIFICATION TABLE test_results                            ║';
    RAISE NOTICE '╚══════════════════════════════════════════════════════════════╝';
    RAISE NOTICE '';
END $$;

-- ============================================================================
-- ÉTAPE 1 : VÉRIFIER SI LA TABLE EXISTE
-- ============================================================================

DO $$
DECLARE
    table_exists BOOLEAN;
BEGIN
    SELECT EXISTS (
        SELECT FROM information_schema.tables 
        WHERE table_schema = 'public' 
        AND table_name = 'test_results'
    ) INTO table_exists;
    
    IF table_exists THEN
        RAISE NOTICE '✅ La table test_results existe déjà';
    ELSE
        RAISE NOTICE '⚠️  La table test_results n''existe PAS - Elle sera créée';
    END IF;
END $$;

-- ============================================================================
-- ÉTAPE 2 : CRÉER LA TABLE SI ELLE N'EXISTE PAS (version minimale)
-- ============================================================================

CREATE TABLE IF NOT EXISTS test_results (
    id BIGSERIAL PRIMARY KEY,
    session_id BIGINT UNIQUE,
    student_id BIGINT NOT NULL,
    test_id BIGINT NOT NULL,
    subject VARCHAR(50) NOT NULL,
    level VARCHAR(10) NOT NULL,
    
    -- Scores globaux
    score_global DOUBLE PRECISION NOT NULL,
    total_questions INTEGER NOT NULL,
    correct_answers INTEGER NOT NULL,
    total_errors INTEGER DEFAULT 0,
    
    -- Temps
    total_time_seconds INTEGER NOT NULL,
    average_time_per_question DOUBLE PRECISION,
    
    -- Métadonnées
    test_date TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    completed BOOLEAN DEFAULT TRUE,
    completed_at TIMESTAMP,
    created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP
);

DO $$ BEGIN RAISE NOTICE '✅ Table test_results créée (si elle n''existait pas)'; END $$;

-- ============================================================================
-- ÉTAPE 3 : ENRICHIR LA TABLE AVEC TOUS LES CHAMPS NÉCESSAIRES
-- ============================================================================

DO $$ BEGIN RAISE NOTICE ''; RAISE NOTICE '🔧 Enrichissement de test_results...'; END $$;

-- Scores par difficulté
ALTER TABLE test_results ADD COLUMN IF NOT EXISTS score_facile DOUBLE PRECISION;
ALTER TABLE test_results ADD COLUMN IF NOT EXISTS score_moyenne DOUBLE PRECISION;
ALTER TABLE test_results ADD COLUMN IF NOT EXISTS score_difficile DOUBLE PRECISION;

-- Compteurs par difficulté
ALTER TABLE test_results ADD COLUMN IF NOT EXISTS nombre_faciles_correctes INTEGER DEFAULT 0;
ALTER TABLE test_results ADD COLUMN IF NOT EXISTS nombre_moyennes_correctes INTEGER DEFAULT 0;
ALTER TABLE test_results ADD COLUMN IF NOT EXISTS nombre_difficiles_correctes INTEGER DEFAULT 0;
ALTER TABLE test_results ADD COLUMN IF NOT EXISTS total_faciles INTEGER DEFAULT 0;
ALTER TABLE test_results ADD COLUMN IF NOT EXISTS total_moyennes INTEGER DEFAULT 0;
ALTER TABLE test_results ADD COLUMN IF NOT EXISTS total_difficiles INTEGER DEFAULT 0;

-- Questions avec erreurs (JSONB)
ALTER TABLE test_results ADD COLUMN IF NOT EXISTS questions_avec_erreurs JSONB;

-- Erreurs par objectif (JSONB)
ALTER TABLE test_results ADD COLUMN IF NOT EXISTS errors_by_objective JSONB;
ALTER TABLE test_results ADD COLUMN IF NOT EXISTS error_types JSONB;
ALTER TABLE test_results ADD COLUMN IF NOT EXISTS dominant_error_type VARCHAR(100);

-- Performance par objectif (JSONB)
ALTER TABLE test_results ADD COLUMN IF NOT EXISTS performance_par_objectif JSONB;
ALTER TABLE test_results ADD COLUMN IF NOT EXISTS scores_by_objective JSONB;

-- Objectifs pédagogiques (Arrays)
ALTER TABLE test_results ADD COLUMN IF NOT EXISTS objectifs_maitrises TEXT[];
ALTER TABLE test_results ADD COLUMN IF NOT EXISTS objectifs_a_renforcer TEXT[];

-- Temps par difficulté (JSONB)
ALTER TABLE test_results ADD COLUMN IF NOT EXISTS temps_par_difficulte JSONB;

-- Recommandation
ALTER TABLE test_results ADD COLUMN IF NOT EXISTS recommended_level VARCHAR(10);

-- Alias pour compatibilité
ALTER TABLE test_results ADD COLUMN IF NOT EXISTS pourcentage_reussite DOUBLE PRECISION;

DO $$ BEGIN RAISE NOTICE '✅ Toutes les colonnes enrichies ont été ajoutées'; END $$;

-- ============================================================================
-- ÉTAPE 4 : CRÉER LES INDEX POUR PERFORMANCE
-- ============================================================================

CREATE INDEX IF NOT EXISTS idx_test_results_student_id ON test_results(student_id);
CREATE INDEX IF NOT EXISTS idx_test_results_test_id ON test_results(test_id);
CREATE INDEX IF NOT EXISTS idx_test_results_subject ON test_results(subject);
CREATE INDEX IF NOT EXISTS idx_test_results_level ON test_results(level);
CREATE INDEX IF NOT EXISTS idx_test_results_score ON test_results(score_global);
CREATE INDEX IF NOT EXISTS idx_test_results_date ON test_results(test_date);
CREATE INDEX IF NOT EXISTS idx_test_results_completed ON test_results(completed);

DO $$ BEGIN RAISE NOTICE '✅ Index créés pour performance'; END $$;

-- ============================================================================
-- ÉTAPE 5 : AFFICHER LA STRUCTURE FINALE
-- ============================================================================

DO $$
DECLARE
    col_count INTEGER;
    table_exists BOOLEAN;
BEGIN
    SELECT COUNT(*) INTO col_count
    FROM information_schema.columns
    WHERE table_name = 'test_results';
    
    SELECT EXISTS (
        SELECT FROM information_schema.tables 
        WHERE table_schema = 'public' 
        AND table_name = 'test_results'
    ) INTO table_exists;
    
    RAISE NOTICE '';
    RAISE NOTICE '╔══════════════════════════════════════════════════════════════╗';
    RAISE NOTICE '║  ✅ VÉRIFICATION TERMINÉE                                   ║';
    RAISE NOTICE '╚══════════════════════════════════════════════════════════════╝';
    RAISE NOTICE '';
    
    IF table_exists THEN
        RAISE NOTICE '📊 RÉSUMÉ :';
        RAISE NOTICE '   • Table test_results : ✅ EXISTE';
        RAISE NOTICE '   • Nombre de colonnes : %', col_count;
        RAISE NOTICE '   • Index créés : ✅';
        RAISE NOTICE '';
        RAISE NOTICE '📋 COLONNES PRINCIPALES :';
        RAISE NOTICE '   🆔 Identifiants : id, student_id, test_id, subject, level';
        RAISE NOTICE '   📊 Scores globaux : score_global, total_questions, correct_answers';
        RAISE NOTICE '   📈 Par difficulté : score_facile, score_moyenne, score_difficile';
        RAISE NOTICE '   ❌ Erreurs JSONB : questions_avec_erreurs, errors_by_objective';
        RAISE NOTICE '   🎯 Objectifs : performance_par_objectif, objectifs_maitrises';
        RAISE NOTICE '   ⏱️ Temps : total_time_seconds, temps_par_difficulte';
        RAISE NOTICE '   🎓 Recommandation : recommended_level';
    ELSE
        RAISE NOTICE '❌ ERREUR : La table test_results n''a pas pu être créée';
    END IF;
    
    RAISE NOTICE '';
END $$;

-- ============================================================================
-- ÉTAPE 6 : AFFICHER UN EXEMPLE DE STRUCTURE ATTENDUE
-- ============================================================================

\echo ''
\echo '📄 STRUCTURE COMPLÈTE DE LA TABLE test_results :'
\d test_results;

\echo ''
\echo '✅ Script terminé ! La table test_results est prête pour stocker tous les résultats.'
\echo ''


