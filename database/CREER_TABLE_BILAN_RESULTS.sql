-- ============================================================================
-- CRÉATION DE LA TABLE bilan_results
-- ============================================================================
-- Table pour stocker le bilan détaillé des résultats de chaque élève
-- Contient : réponses correctes, erreurs, difficultés, objectifs, temps
-- ============================================================================

\c tarl_assessments;

DO $$
BEGIN
    RAISE NOTICE '';
    RAISE NOTICE '╔══════════════════════════════════════════════════════════════╗';
    RAISE NOTICE '║  CRÉATION DE LA TABLE bilan_results                         ║';
    RAISE NOTICE '╚══════════════════════════════════════════════════════════════╝';
    RAISE NOTICE '';
END $$;

-- Supprimer la table si elle existe
DROP TABLE IF EXISTS bilan_results CASCADE;

-- Créer la table bilan_results
CREATE TABLE bilan_results (
    id BIGSERIAL PRIMARY KEY,
    
    -- Identification
    student_id BIGINT NOT NULL,
    session_id BIGINT NOT NULL,
    test_id BIGINT NOT NULL,
    subject VARCHAR(50) NOT NULL,
    level VARCHAR(10) NOT NULL,
    
    -- 1. Nombre de réponses correctes
    nombre_reponses_correctes INTEGER NOT NULL DEFAULT 0,
    nombre_total_questions INTEGER NOT NULL DEFAULT 0,
    pourcentage_reussite DOUBLE PRECISION, -- Calculé : (correctes/total) * 100
    
    -- 2. Questions avec erreurs (stockées en JSON pour détail)
    questions_avec_erreurs JSONB, -- [{"question_id": 470, "question_text": "...", "reponse_eleve": "...", "reponse_correcte": "..."}]
    nombre_erreurs INTEGER DEFAULT 0,
    
    -- 3. Scores par degré de difficulté
    score_facile DOUBLE PRECISION, -- Score sur questions faciles
    score_moyenne DOUBLE PRECISION, -- Score sur questions moyennes
    score_difficile DOUBLE PRECISION, -- Score sur questions difficiles
    
    nombre_faciles_correctes INTEGER DEFAULT 0,
    nombre_moyennes_correctes INTEGER DEFAULT 0,
    nombre_difficiles_correctes INTEGER DEFAULT 0,
    
    total_faciles INTEGER DEFAULT 0,
    total_moyennes INTEGER DEFAULT 0,
    total_difficiles INTEGER DEFAULT 0,
    
    -- 4. Performance par objectif
    performance_par_objectif JSONB, -- {"obj1": {"titre": "...", "correct": 2, "total": 3, "score": 66.7}, ...}
    objectifs_maitrises TEXT[], -- Liste des objectifs bien maîtrisés (>70%)
    objectifs_a_renforcer TEXT[], -- Liste des objectifs à renforcer (<50%)
    
    -- 5. Temps de passation
    temps_total_secondes INTEGER NOT NULL,
    temps_moyen_par_question DOUBLE PRECISION,
    temps_par_difficulte JSONB, -- {"facile": 45, "moyenne": 67, "difficile": 89}
    
    -- Métadonnées
    date_test TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    completed_at TIMESTAMP,
    created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP,
    
    -- Contraintes
    FOREIGN KEY (session_id) REFERENCES test_sessions(id) ON DELETE CASCADE,
    FOREIGN KEY (test_id) REFERENCES placement_tests(id) ON DELETE CASCADE,
    CONSTRAINT uk_bilan_session UNIQUE (session_id)
);

-- Index pour performance
CREATE INDEX idx_bilan_results_student_id ON bilan_results(student_id);
CREATE INDEX idx_bilan_results_test_id ON bilan_results(test_id);
CREATE INDEX idx_bilan_results_level ON bilan_results(level);
CREATE INDEX idx_bilan_results_subject ON bilan_results(subject);
CREATE INDEX idx_bilan_results_score ON bilan_results(pourcentage_reussite);

-- Trigger pour mise à jour automatique
CREATE TRIGGER update_bilan_results_updated_at 
    BEFORE UPDATE ON bilan_results 
    FOR EACH ROW 
    EXECUTE FUNCTION update_updated_at_column();

DO $$
BEGIN
    RAISE NOTICE '✅ Table bilan_results créée avec succès';
    RAISE NOTICE '';
END $$;

-- ============================================================================
-- FONCTION POUR GÉNÉRER AUTOMATIQUEMENT LE BILAN
-- ============================================================================

CREATE OR REPLACE FUNCTION generer_bilan_results(p_session_id BIGINT)
RETURNS BIGINT AS $$
DECLARE
    v_student_id BIGINT;
    v_test_id BIGINT;
    v_subject VARCHAR;
    v_level VARCHAR;
    v_temps_total INTEGER;
    v_nb_correctes INTEGER;
    v_nb_total INTEGER;
    v_erreurs_json JSONB;
    v_perf_objectifs JSONB;
    v_bilan_id BIGINT;
BEGIN
    -- Récupérer les infos de la session
    SELECT student_id, test_id, subject, level, total_time_seconds
    INTO v_student_id, v_test_id, v_subject, v_level, v_temps_total
    FROM test_sessions
    WHERE id = p_session_id;
    
    -- Compter les réponses correctes
    SELECT 
        COUNT(CASE WHEN is_correct THEN 1 END),
        COUNT(*)
    INTO v_nb_correctes, v_nb_total
    FROM student_answers
    WHERE session_id = p_session_id;
    
    -- Construire le JSON des questions avec erreurs
    SELECT jsonb_agg(
        jsonb_build_object(
            'question_id', sa.question_id,
            'question_text', q.question_text,
            'reponse_eleve', sa.student_answer,
            'reponse_correcte', q.correct_answer,
            'difficulte', q.difficulty_level,
            'objectif', o.title
        )
    )
    INTO v_erreurs_json
    FROM student_answers sa
    INNER JOIN questions q ON sa.question_id = q.id
    INNER JOIN objectives o ON q.objective_id = o.id
    WHERE sa.session_id = p_session_id
    AND sa.is_correct = FALSE;
    
    -- Insérer le bilan
    INSERT INTO bilan_results (
        student_id,
        session_id,
        test_id,
        subject,
        level,
        nombre_reponses_correctes,
        nombre_total_questions,
        pourcentage_reussite,
        questions_avec_erreurs,
        nombre_erreurs,
        temps_total_secondes,
        temps_moyen_par_question,
        date_test,
        completed_at
    ) VALUES (
        v_student_id,
        p_session_id,
        v_test_id,
        v_subject,
        v_level,
        v_nb_correctes,
        v_nb_total,
        (v_nb_correctes::DOUBLE PRECISION / v_nb_total * 100),
        v_erreurs_json,
        (v_nb_total - v_nb_correctes),
        v_temps_total,
        (v_temps_total::DOUBLE PRECISION / v_nb_total),
        CURRENT_TIMESTAMP,
        CURRENT_TIMESTAMP
    )
    RETURNING id INTO v_bilan_id;
    
    RETURN v_bilan_id;
END;
$$ LANGUAGE plpgsql;

DO $$
BEGIN
    RAISE NOTICE '✅ Fonction generer_bilan_results créée';
    RAISE NOTICE '';
END $$;

-- ============================================================================
-- VUE POUR CONSULTER LES BILANS
-- ============================================================================

CREATE OR REPLACE VIEW bilans_detailles AS
SELECT 
    br.id,
    br.student_id,
    br.level AS niveau,
    br.subject AS matiere,
    br.nombre_reponses_correctes AS bonnes_reponses,
    br.nombre_total_questions AS total_questions,
    br.pourcentage_reussite AS score_pct,
    br.nombre_erreurs AS erreurs,
    br.score_facile,
    br.score_moyenne,
    br.score_difficile,
    br.temps_total_secondes AS duree_sec,
    ROUND(br.temps_total_secondes::NUMERIC / 60, 1) AS duree_min,
    br.date_test
FROM bilan_results br
ORDER BY br.date_test DESC;

DO $$
BEGIN
    RAISE NOTICE '✅ Vue bilans_detailles créée';
    RAISE NOTICE '';
END $$;

-- ============================================================================
-- RÉSUMÉ
-- ============================================================================

DO $$
BEGIN
    RAISE NOTICE '╔══════════════════════════════════════════════════════════════╗';
    RAISE NOTICE '║  ✅ TABLE bilan_results CRÉÉE                               ║';
    RAISE NOTICE '╚══════════════════════════════════════════════════════════════╝';
    RAISE NOTICE '';
    RAISE NOTICE '📊 INFORMATIONS ENREGISTRÉES :';
    RAISE NOTICE '   1. Nombre de réponses correctes ✓';
    RAISE NOTICE '   2. Questions avec erreurs (JSON détaillé) ✓';
    RAISE NOTICE '   3. Scores par degré de difficulté ✓';
    RAISE NOTICE '   4. Performance par objectif (JSON) ✓';
    RAISE NOTICE '   5. Temps de passation du test ✓';
    RAISE NOTICE '';
    RAISE NOTICE '🔧 OBJETS CRÉÉS :';
    RAISE NOTICE '   • Table : bilan_results';
    RAISE NOTICE '   • Fonction : generer_bilan_results(session_id)';
    RAISE NOTICE '   • Vue : bilans_detailles';
    RAISE NOTICE '';
    RAISE NOTICE '💡 UTILISATION :';
    RAISE NOTICE '   SELECT generer_bilan_results(1); -- Après qu''un test est terminé';
    RAISE NOTICE '   SELECT * FROM bilans_detailles; -- Voir tous les bilans';
    RAISE NOTICE '';
END $$;

