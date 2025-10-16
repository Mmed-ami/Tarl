-- =====================================================
-- SCRIPT DE UNIFICATION DES SYSTÈMES DE TESTS
-- =====================================================
-- Objectif : Garder uniquement placement-tests-schema.sql
-- Supprimer positionnement-tests et diagnostic-tests
-- =====================================================

-- 1. BACKUP des systèmes obsolètes (pour sécurité)
-- Créer backup avant suppression
CREATE SCHEMA IF NOT EXISTS backup_obsolete_tests;

-- Backup positionnement tests
CREATE TABLE backup_obsolete_tests.positionnement_tests AS 
SELECT * FROM positionnement_tests WHERE EXISTS (SELECT 1 FROM information_schema.tables WHERE table_name = 'positionnement_tests');

CREATE TABLE backup_obsolete_tests.positionnement_test_questions AS 
SELECT * FROM positionnement_test_questions WHERE EXISTS (SELECT 1 FROM information_schema.tables WHERE table_name = 'positionnement_test_questions');

CREATE TABLE backup_obsolete_tests.positionnement_test_results AS 
SELECT * FROM positionnement_test_results WHERE EXISTS (SELECT 1 FROM information_schema.tables WHERE table_name = 'positionnement_test_results');

CREATE TABLE backup_obsolete_tests.positionnement_test_criteria AS 
SELECT * FROM positionnement_test_criteria WHERE EXISTS (SELECT 1 FROM information_schema.tables WHERE table_name = 'positionnement_test_criteria');

-- Backup diagnostic tests
CREATE TABLE backup_obsolete_tests.diagnostic_tests AS 
SELECT * FROM diagnostic_tests WHERE EXISTS (SELECT 1 FROM information_schema.tables WHERE table_name = 'diagnostic_tests');

CREATE TABLE backup_obsolete_tests.diagnostic_questions AS 
SELECT * FROM diagnostic_questions WHERE EXISTS (SELECT 1 FROM information_schema.tables WHERE table_name = 'diagnostic_questions');

CREATE TABLE backup_obsolete_tests.diagnostic_results AS 
SELECT * FROM diagnostic_results WHERE EXISTS (SELECT 1 FROM information_schema.tables WHERE table_name = 'diagnostic_results');

-- 2. SUPPRESSION des systèmes obsolètes
-- Supprimer positionnement tests
DROP TABLE IF EXISTS positionnement_test_criteria CASCADE;
DROP TABLE IF EXISTS positionnement_test_results CASCADE;
DROP TABLE IF EXISTS positionnement_test_questions CASCADE;
DROP TABLE IF EXISTS positionnement_tests CASCADE;

-- Supprimer diagnostic tests
DROP TABLE IF EXISTS diagnostic_results CASCADE;
DROP TABLE IF EXISTS diagnostic_questions CASCADE;
DROP TABLE IF EXISTS diagnostic_tests CASCADE;

-- 3. ENRICHISSEMENT du système placement_tests (le gardé)
-- Ajouter colonnes manquantes pour la nouvelle logique

-- Enrichir placement_test_questions
ALTER TABLE placement_test_questions 
ADD COLUMN IF NOT EXISTS error_type VARCHAR(100),
ADD COLUMN IF NOT EXISTS objective_code VARCHAR(50),
ADD COLUMN IF NOT EXISTS difficulty_level VARCHAR(20) CHECK (difficulty_level IN ('easy', 'medium', 'hard'));

-- Enrichir placement_test_results
ALTER TABLE placement_test_results 
ADD COLUMN IF NOT EXISTS detailed_analysis JSONB,
ADD COLUMN IF NOT EXISTS time_spent_seconds INTEGER,
ADD COLUMN IF NOT EXISTS error_breakdown JSONB;

-- 4. CRÉATION des nouvelles tables pour la logique unifiée

-- Table pour détails des réponses (analyse fine)
CREATE TABLE IF NOT EXISTS student_answer_details (
    id BIGSERIAL PRIMARY KEY,
    student_id BIGINT NOT NULL,
    test_id BIGINT NOT NULL,
    question_id BIGINT NOT NULL,
    objective_id BIGINT NOT NULL,
    question_text TEXT,
    student_answer TEXT,
    correct_answer TEXT,
    is_correct BOOLEAN NOT NULL,
    error_type VARCHAR(100),      -- Type erreur basé sur objectif
    difficulty_level VARCHAR(20) CHECK (difficulty_level IN ('easy', 'medium', 'hard')),
    time_spent_seconds INTEGER,
    objective_code VARCHAR(50),   -- Code objectif (ex: CE6_MATH_NUM)
    created_at TIMESTAMP DEFAULT NOW()
);

-- Table pour résumé des résultats par test
CREATE TABLE IF NOT EXISTS test_results_summary (
    id BIGSERIAL PRIMARY KEY,
    student_id BIGINT NOT NULL,
    test_id BIGINT NOT NULL,
    class_id BIGINT,
    subject VARCHAR(50) NOT NULL,
    level VARCHAR(20) NOT NULL,
    score_global DECIMAL(5,2),
    total_questions INTEGER,
    correct_answers INTEGER,
    time_total_seconds INTEGER,
    objectives_count INTEGER,
    error_rate_by_objective JSONB, -- {obj1: 0.2, obj2: 0.5, ...}
    difficulty_mastered VARCHAR(20), -- easy/medium/hard
    created_at TIMESTAMP DEFAULT NOW()
);

-- 5. INDEX pour performances
CREATE INDEX IF NOT EXISTS idx_student_answer_details_student_test 
ON student_answer_details(student_id, test_id);

CREATE INDEX IF NOT EXISTS idx_student_answer_details_objective 
ON student_answer_details(objective_code);

CREATE INDEX IF NOT EXISTS idx_test_results_summary_student 
ON test_results_summary(student_id);

CREATE INDEX IF NOT EXISTS idx_test_results_summary_class_subject 
ON test_results_summary(class_id, subject);

-- 6. COMMENTAIRES pour documentation
COMMENT ON TABLE student_answer_details IS 'Détails des réponses des élèves avec analyse fine des erreurs';
COMMENT ON TABLE test_results_summary IS 'Résumé des performances par test pour analyse et regroupement';
COMMENT ON SCHEMA backup_obsolete_tests IS 'Backup des systèmes de tests obsolètes supprimés lors de la migration';

-- 7. VÉRIFICATION
DO $$
BEGIN
    RAISE NOTICE '=== MIGRATION UNIFICATION TESTS TERMINÉE ===';
    RAISE NOTICE '✅ Systèmes positionnement et diagnostic supprimés';
    RAISE NOTICE '✅ Backup créé dans schema backup_obsolete_tests';
    RAISE NOTICE '✅ Tables placement_tests enrichies';
    RAISE NOTICE '✅ Nouvelles tables créées pour logique unifiée';
    RAISE NOTICE '✅ Index de performance ajoutés';
END $$;
