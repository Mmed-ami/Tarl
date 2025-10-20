-- ============================================================================
-- FUSION DES TABLES test_results ET bilan_results
-- ============================================================================
-- Objectif : Unifier les deux tables en une seule table test_results enrichie
-- Date : 2025-10-18
-- ============================================================================

\c tarl_assessments;

DO $$
BEGIN
    RAISE NOTICE '';
    RAISE NOTICE '╔══════════════════════════════════════════════════════════════╗';
    RAISE NOTICE '║  FUSION test_results + bilan_results                        ║';
    RAISE NOTICE '╚══════════════════════════════════════════════════════════════╝';
    RAISE NOTICE '';
END $$;

-- ============================================================================
-- ÉTAPE 1 : BACKUP DE bilan_results
-- ============================================================================

DO $$ BEGIN RAISE NOTICE '📦 Étape 1 : Backup de bilan_results...'; END $$;

CREATE TABLE IF NOT EXISTS bilan_results_backup AS 
SELECT * FROM bilan_results;

DO $$ 
BEGIN 
    RAISE NOTICE '✅ Backup créé : bilan_results_backup';
    RAISE NOTICE '   Lignes sauvegardées : ' || (SELECT COUNT(*) FROM bilan_results_backup);
END $$;

-- ============================================================================
-- ÉTAPE 2 : ENRICHIR test_results avec les champs de bilan_results
-- ============================================================================

DO $$ BEGIN RAISE NOTICE ''; RAISE NOTICE '🔧 Étape 2 : Enrichissement de test_results...'; END $$;

-- Ajouter les colonnes détaillées de bilan_results
ALTER TABLE test_results 
    -- Questions avec erreurs (détail complet)
    ADD COLUMN IF NOT EXISTS questions_avec_erreurs JSONB,
    
    -- Compteurs par difficulté
    ADD COLUMN IF NOT EXISTS nombre_faciles_correctes INTEGER DEFAULT 0,
    ADD COLUMN IF NOT EXISTS nombre_moyennes_correctes INTEGER DEFAULT 0,
    ADD COLUMN IF NOT EXISTS nombre_difficiles_correctes INTEGER DEFAULT 0,
    ADD COLUMN IF NOT EXISTS total_faciles INTEGER DEFAULT 0,
    ADD COLUMN IF NOT EXISTS total_moyennes INTEGER DEFAULT 0,
    ADD COLUMN IF NOT EXISTS total_difficiles INTEGER DEFAULT 0,
    
    -- Performance par objectif (plus détaillée)
    ADD COLUMN IF NOT EXISTS performance_par_objectif JSONB,
    
    -- Objectifs maîtrisés et à renforcer
    ADD COLUMN IF NOT EXISTS objectifs_maitrises TEXT[],
    ADD COLUMN IF NOT EXISTS objectifs_a_renforcer TEXT[],
    
    -- Temps par difficulté
    ADD COLUMN IF NOT EXISTS temps_par_difficulte JSONB,
    
    -- Niveau recommandé (déjà existe mais renommé pour cohérence)
    ADD COLUMN IF NOT EXISTS recommended_level VARCHAR(10),
    
    -- Type d'erreur dominant
    ADD COLUMN IF NOT EXISTS dominant_error_type VARCHAR(100),
    
    -- Date de test (en plus de completed_at)
    ADD COLUMN IF NOT EXISTS test_date TIMESTAMP,
    
    -- Pourcentage de réussite (alias de score_global)
    ADD COLUMN IF NOT EXISTS pourcentage_reussite DOUBLE PRECISION;

DO $$ BEGIN RAISE NOTICE '✅ Colonnes ajoutées à test_results'; END $$;

-- ============================================================================
-- ÉTAPE 3 : MIGRER LES DONNÉES de bilan_results vers test_results
-- ============================================================================

DO $$ BEGIN RAISE NOTICE ''; RAISE NOTICE '📥 Étape 3 : Migration des données...'; END $$;

-- Insérer les bilans qui n'existent pas encore dans test_results
INSERT INTO test_results (
    session_id,
    student_id,
    test_id,
    subject,
    level,
    score_global,
    total_questions,
    correct_answers,
    score_facile,
    score_moyenne,
    score_difficile,
    questions_avec_erreurs,
    nombre_faciles_correctes,
    nombre_moyennes_correctes,
    nombre_difficiles_correctes,
    total_faciles,
    total_moyennes,
    total_difficiles,
    performance_par_objectif,
    objectifs_maitrises,
    objectifs_a_renforcer,
    temps_par_difficulte,
    total_time_seconds,
    average_time_per_question,
    total_errors,
    errors_by_objective,
    pourcentage_reussite,
    test_date,
    completed_at,
    completed,
    created_at,
    updated_at
)
SELECT 
    br.session_id,
    br.student_id,
    br.test_id,
    br.subject,
    br.level,
    br.pourcentage_reussite, -- score_global
    br.nombre_total_questions,
    br.nombre_reponses_correctes,
    br.score_facile,
    br.score_moyenne,
    br.score_difficile,
    br.questions_avec_erreurs,
    br.nombre_faciles_correctes,
    br.nombre_moyennes_correctes,
    br.nombre_difficiles_correctes,
    br.total_faciles,
    br.total_moyennes,
    br.total_difficiles,
    br.performance_par_objectif,
    br.objectifs_maitrises,
    br.objectifs_a_renforcer,
    br.temps_par_difficulte,
    br.temps_total_secondes,
    br.temps_moyen_par_question,
    br.nombre_erreurs,
    br.performance_par_objectif, -- errors_by_objective (réutiliser performance)
    br.pourcentage_reussite,
    br.date_test,
    br.completed_at,
    true, -- completed
    br.created_at,
    br.updated_at
FROM bilan_results br
WHERE NOT EXISTS (
    SELECT 1 FROM test_results tr 
    WHERE tr.session_id = br.session_id
)
ON CONFLICT (session_id) DO NOTHING;

DO $$ 
BEGIN 
    RAISE NOTICE '✅ Données migrées depuis bilan_results';
    RAISE NOTICE '   Lignes dans test_results : ' || (SELECT COUNT(*) FROM test_results);
END $$;

-- ============================================================================
-- ÉTAPE 4 : METTRE À JOUR l'entité Java TestResultSummary
-- ============================================================================

DO $$ 
BEGIN 
    RAISE NOTICE '';
    RAISE NOTICE '⚠️  ACTION MANUELLE REQUISE :';
    RAISE NOTICE '   Mettre à jour TestResultSummary.java pour ajouter :';
    RAISE NOTICE '   - questions_avec_erreurs (JSONB)';
    RAISE NOTICE '   - performance_par_objectif (JSONB)';
    RAISE NOTICE '   - objectifs_maitrises (String[])';
    RAISE NOTICE '   - objectifs_a_renforcer (String[])';
    RAISE NOTICE '   - temps_par_difficulte (JSONB)';
    RAISE NOTICE '';
END $$;

-- ============================================================================
-- ÉTAPE 5 : CRÉER UNE VUE DE COMPATIBILITÉ pour l'ancien code
-- ============================================================================

DO $$ BEGIN RAISE NOTICE '🔄 Étape 5 : Création vue de compatibilité...'; END $$;

-- Vue pour maintenir la compatibilité avec l'ancien code utilisant bilan_results
CREATE OR REPLACE VIEW bilan_results AS
SELECT 
    id,
    session_id,
    student_id,
    test_id,
    subject,
    level,
    correct_answers AS nombre_reponses_correctes,
    total_questions AS nombre_total_questions,
    score_global AS pourcentage_reussite,
    questions_avec_erreurs,
    total_errors AS nombre_erreurs,
    score_facile,
    score_moyenne AS score_moyenne,
    score_difficile,
    nombre_faciles_correctes,
    nombre_moyennes_correctes,
    nombre_difficiles_correctes,
    total_faciles,
    total_moyennes,
    total_difficiles,
    performance_par_objectif,
    objectifs_maitrises,
    objectifs_a_renforcer,
    total_time_seconds AS temps_total_secondes,
    average_time_per_question AS temps_moyen_par_question,
    temps_par_difficulte,
    test_date AS date_test,
    completed_at,
    created_at,
    updated_at
FROM test_results;

DO $$ BEGIN RAISE NOTICE '✅ Vue bilan_results créée (compatibilité)'; END $$;

-- ============================================================================
-- ÉTAPE 6 : SUPPRIMER l'ancienne table bilan_results
-- ============================================================================

DO $$ 
BEGIN 
    RAISE NOTICE '';
    RAISE NOTICE '⚠️  ÉTAPE OPTIONNELLE (à faire après vérification) :';
    RAISE NOTICE '   DROP TABLE bilan_results_backup CASCADE;';
    RAISE NOTICE '';
END $$;

-- Note : On garde la table bilan_results_backup pour l'instant
-- Elle peut être supprimée après vérification complète

-- ============================================================================
-- ÉTAPE 7 : FONCTION POUR GÉNÉRER UN BILAN (mise à jour)
-- ============================================================================

DO $$ BEGIN RAISE NOTICE '🔧 Étape 7 : Mise à jour fonction génération bilan...'; END $$;

CREATE OR REPLACE FUNCTION generer_bilan_complet(p_test_result_id BIGINT)
RETURNS BIGINT AS $$
DECLARE
    v_result_id BIGINT;
BEGIN
    -- Cette fonction enrichit un résultat de test existant avec les détails bilan
    
    WITH question_errors AS (
        SELECT 
            sad.test_id,
            jsonb_agg(
                jsonb_build_object(
                    'question_id', sad.question_id,
                    'question_text', sad.question_text,
                    'student_answer', sad.student_answer,
                    'correct_answer', sad.correct_answer,
                    'difficulty_level', sad.difficulty_level,
                    'objective_code', sad.objective_code,
                    'error_type', sad.error_type,
                    'error_analysis', sad.error_analysis
                )
            ) FILTER (WHERE sad.is_correct = FALSE) AS erreurs_json
        FROM student_answer_details sad
        WHERE sad.test_id = (SELECT test_id FROM test_results WHERE id = p_test_result_id)
        GROUP BY sad.test_id
    ),
    objectif_performance AS (
        SELECT 
            sad.test_id,
            jsonb_object_agg(
                sad.objective_code,
                jsonb_build_object(
                    'correct', COUNT(*) FILTER (WHERE sad.is_correct = TRUE),
                    'total', COUNT(*),
                    'score', ROUND((COUNT(*) FILTER (WHERE sad.is_correct = TRUE)::NUMERIC / COUNT(*) * 100)::NUMERIC, 1)
                )
            ) AS perf_json,
            array_agg(DISTINCT sad.objective_code) FILTER (
                WHERE (COUNT(*) FILTER (WHERE sad.is_correct = TRUE)::NUMERIC / COUNT(*) * 100) >= 70
            ) AS maitrises,
            array_agg(DISTINCT sad.objective_code) FILTER (
                WHERE (COUNT(*) FILTER (WHERE sad.is_correct = TRUE)::NUMERIC / COUNT(*) * 100) < 50
            ) AS a_renforcer
        FROM student_answer_details sad
        WHERE sad.test_id = (SELECT test_id FROM test_results WHERE id = p_test_result_id)
        GROUP BY sad.test_id, sad.objective_code
    )
    UPDATE test_results tr
    SET 
        questions_avec_erreurs = qe.erreurs_json,
        performance_par_objectif = op.perf_json,
        objectifs_maitrises = op.maitrises,
        objectifs_a_renforcer = op.a_renforcer,
        updated_at = CURRENT_TIMESTAMP
    FROM question_errors qe, objectif_performance op
    WHERE tr.id = p_test_result_id
    RETURNING tr.id INTO v_result_id;
    
    RETURN v_result_id;
END;
$$ LANGUAGE plpgsql;

DO $$ BEGIN RAISE NOTICE '✅ Fonction generer_bilan_complet créée'; END $$;

-- ============================================================================
-- RÉSUMÉ FINAL
-- ============================================================================

DO $$
DECLARE
    v_count_test_results INTEGER;
    v_count_backup INTEGER;
BEGIN
    SELECT COUNT(*) INTO v_count_test_results FROM test_results;
    SELECT COUNT(*) INTO v_count_backup FROM bilan_results_backup;
    
    RAISE NOTICE '';
    RAISE NOTICE '╔══════════════════════════════════════════════════════════════╗';
    RAISE NOTICE '║  ✅ FUSION TERMINÉE AVEC SUCCÈS                             ║';
    RAISE NOTICE '╚══════════════════════════════════════════════════════════════╝';
    RAISE NOTICE '';
    RAISE NOTICE '📊 STATISTIQUES :';
    RAISE NOTICE '   • test_results (table unifiée) : % lignes', v_count_test_results;
    RAISE NOTICE '   • bilan_results_backup : % lignes', v_count_backup;
    RAISE NOTICE '';
    RAISE NOTICE '✅ OBJETS CRÉÉS :';
    RAISE NOTICE '   • Table enrichie : test_results (avec tous les champs)';
    RAISE NOTICE '   • Vue compatibilité : bilan_results (→ test_results)';
    RAISE NOTICE '   • Fonction : generer_bilan_complet(test_result_id)';
    RAISE NOTICE '   • Backup : bilan_results_backup';
    RAISE NOTICE '';
    RAISE NOTICE '📝 PROCHAINES ACTIONS :';
    RAISE NOTICE '   1. Mettre à jour TestResultSummary.java (ajouter champs JSONB)';
    RAISE NOTICE '   2. Modifier TestAnalysisService pour remplir les nouveaux champs';
    RAISE NOTICE '   3. Tester que BilanResultsController fonctionne avec la vue';
    RAISE NOTICE '   4. Après validation, supprimer bilan_results_backup';
    RAISE NOTICE '';
    RAISE NOTICE '⚠️  NOTE IMPORTANTE :';
    RAISE NOTICE '   La vue bilan_results garantit la compatibilité avec';
    RAISE NOTICE '   le code existant. Aucun changement dans les controllers';
    RAISE NOTICE '   n''est nécessaire immédiatement.';
    RAISE NOTICE '';
END $$;

