-- =====================================================
-- 📊 SYSTÈME D'ANALYSE DES RÉSULTATS TARL
-- =====================================================
-- Date: 2025-10-12
-- Description: Analyses avancées pour ajuster le système
-- =====================================================

-- =====================================================
-- 1. ANALYSE GLOBALE DES PERFORMANCES
-- =====================================================

CREATE OR REPLACE VIEW v_analyse_globale AS
SELECT 
    COUNT(DISTINCT student_id) as total_eleves,
    COUNT(*) as total_tests_passes,
    ROUND(AVG(score), 2) as score_moyen_global,
    ROUND(AVG(time_spent_seconds) / 60.0, 1) as temps_moyen_minutes,
    COUNT(CASE WHEN passed THEN 1 END) as tests_reussis,
    COUNT(CASE WHEN NOT passed THEN 1 END) as tests_echoues,
    ROUND(100.0 * COUNT(CASE WHEN passed THEN 1 END) / COUNT(*), 1) as taux_reussite_pct
FROM tarl_results;

-- Afficher l'analyse globale
SELECT '📊 ANALYSE GLOBALE DES PERFORMANCES' as titre;
SELECT * FROM v_analyse_globale;

-- =====================================================
-- 2. PERFORMANCE PAR NIVEAU
-- =====================================================

CREATE OR REPLACE VIEW v_performance_par_niveau AS
SELECT 
    a.level as niveau,
    COUNT(DISTINCT r.student_id) as nb_eleves,
    COUNT(r.result_id) as nb_tests,
    ROUND(AVG(r.score), 2) as score_moyen,
    ROUND(100.0 * COUNT(CASE WHEN r.passed THEN 1 END) / COUNT(r.result_id), 1) as taux_reussite_pct,
    ROUND(AVG(r.time_spent_seconds) / 60.0, 1) as temps_moyen_min
FROM tarl_results r
JOIN tarl_assessments a ON r.assessment_id = a.assessment_id
GROUP BY a.level
ORDER BY a.level;

SELECT '📈 PERFORMANCE PAR NIVEAU' as titre;
SELECT * FROM v_performance_par_niveau;

-- =====================================================
-- 3. PERFORMANCE PAR MATIÈRE
-- =====================================================

CREATE OR REPLACE VIEW v_performance_par_matiere AS
SELECT 
    a.subject as matiere,
    COUNT(DISTINCT r.student_id) as nb_eleves,
    COUNT(r.result_id) as nb_tests,
    ROUND(AVG(r.score), 2) as score_moyen,
    ROUND(100.0 * COUNT(CASE WHEN r.passed THEN 1 END) / COUNT(r.result_id), 1) as taux_reussite_pct,
    MIN(r.score) as score_min,
    MAX(r.score) as score_max
FROM tarl_results r
JOIN tarl_assessments a ON r.assessment_id = a.assessment_id
GROUP BY a.subject
ORDER BY score_moyen DESC;

SELECT '📚 PERFORMANCE PAR MATIÈRE' as titre;
SELECT * FROM v_performance_par_matiere;

-- =====================================================
-- 4. ANALYSE DES ERREURS PAR TYPE
-- =====================================================

CREATE OR REPLACE VIEW v_analyse_erreurs AS
WITH erreurs_extraites AS (
    SELECT 
        a.subject,
        a.level,
        jsonb_each(r.error_types) as error_pair
    FROM tarl_results r
    JOIN tarl_assessments a ON r.assessment_id = a.assessment_id
    WHERE r.error_types IS NOT NULL
)
SELECT 
    subject as matiere,
    level as niveau,
    (error_pair).key as type_erreur,
    SUM((error_pair).value::integer) as total_erreurs,
    COUNT(*) as nb_eleves_concernes
FROM erreurs_extraites
GROUP BY subject, level, type_erreur
ORDER BY total_erreurs DESC;

SELECT '❌ ANALYSE DES ERREURS PAR TYPE' as titre;
SELECT * FROM v_analyse_erreurs LIMIT 20;

-- =====================================================
-- 5. OBJECTIFS LES PLUS DIFFICILES
-- =====================================================

CREATE OR REPLACE VIEW v_objectifs_difficiles AS
WITH objectifs_scores AS (
    SELECT 
        a.level,
        a.subject,
        jsonb_each(r.objectives_results) as obj_pair
    FROM tarl_results r
    JOIN tarl_assessments a ON r.assessment_id = a.assessment_id
    WHERE r.objectives_results IS NOT NULL
)
SELECT 
    level as niveau,
    subject as matiere,
    (obj_pair).key as objectif,
    ROUND(AVG((obj_pair).value::numeric), 1) as score_moyen,
    COUNT(*) as nb_evaluations,
    CASE 
        WHEN AVG((obj_pair).value::numeric) < 50 THEN '🔴 Critique'
        WHEN AVG((obj_pair).value::numeric) < 70 THEN '🟡 Difficile'
        ELSE '🟢 Maîtrisé'
    END as statut
FROM objectifs_scores
GROUP BY level, subject, objectif
HAVING AVG((obj_pair).value::numeric) < 70
ORDER BY score_moyen ASC;

SELECT '🎯 OBJECTIFS LES PLUS DIFFICILES' as titre;
SELECT * FROM v_objectifs_difficiles LIMIT 15;

-- =====================================================
-- 6. TEMPS DE PASSAGE PAR TEST
-- =====================================================

CREATE OR REPLACE VIEW v_temps_passage AS
SELECT 
    a.level as niveau,
    a.subject as matiere,
    ROUND(AVG(r.time_spent_seconds) / 60.0, 1) as temps_moyen_min,
    ROUND(MIN(r.time_spent_seconds) / 60.0, 1) as temps_min_min,
    ROUND(MAX(r.time_spent_seconds) / 60.0, 1) as temps_max_min,
    COUNT(*) as nb_tests,
    CASE 
        WHEN AVG(r.time_spent_seconds) / 60.0 < 15 THEN '⚡ Rapide'
        WHEN AVG(r.time_spent_seconds) / 60.0 > 40 THEN '🐌 Lent'
        ELSE '✅ Normal'
    END as evaluation
FROM tarl_results r
JOIN tarl_assessments a ON r.assessment_id = a.assessment_id
WHERE r.time_spent_seconds > 0
GROUP BY a.level, a.subject
ORDER BY temps_moyen_min DESC;

SELECT '⏱️ TEMPS DE PASSAGE PAR TEST' as titre;
SELECT * FROM v_temps_passage;

-- =====================================================
-- 7. ÉLÈVES NÉCESSITANT UN SUIVI
-- =====================================================

CREATE OR REPLACE VIEW v_eleves_suivi_necessaire AS
SELECT 
    r.student_id as id_eleve,
    COUNT(r.result_id) as nb_tests_passes,
    COUNT(CASE WHEN NOT r.passed THEN 1 END) as nb_echecs,
    ROUND(AVG(r.score), 1) as score_moyen,
    STRING_AGG(DISTINCT a.subject, ', ') as matieres_difficiles,
    CASE 
        WHEN COUNT(CASE WHEN NOT r.passed THEN 1 END) >= 3 THEN '🔴 Urgent'
        WHEN COUNT(CASE WHEN NOT r.passed THEN 1 END) = 2 THEN '🟡 Important'
        ELSE '🟢 À surveiller'
    END as priorite
FROM tarl_results r
JOIN tarl_assessments a ON r.assessment_id = a.assessment_id
GROUP BY r.student_id
HAVING COUNT(CASE WHEN NOT r.passed THEN 1 END) >= 2
ORDER BY nb_echecs DESC, score_moyen ASC;

SELECT '👨‍🎓 ÉLÈVES NÉCESSITANT UN SUIVI' as titre;
SELECT * FROM v_eleves_suivi_necessaire;

-- =====================================================
-- 8. PARCOURS RECOMMANDÉS
-- =====================================================

CREATE OR REPLACE VIEW v_distribution_parcours AS
SELECT 
    parcours_recommendation as parcours,
    COUNT(*) as nb_eleves,
    ROUND(100.0 * COUNT(*) / SUM(COUNT(*)) OVER(), 1) as pourcentage,
    ROUND(AVG(score), 1) as score_moyen,
    STRING_AGG(DISTINCT a.subject, ', ') as matieres
FROM tarl_results r
JOIN tarl_assessments a ON r.assessment_id = a.assessment_id
WHERE parcours_recommendation IS NOT NULL
GROUP BY parcours_recommendation
ORDER BY parcours_recommendation;

SELECT '🛤️ DISTRIBUTION DES PARCOURS RECOMMANDÉS' as titre;
SELECT * FROM v_distribution_parcours;

-- =====================================================
-- 9. EFFICACITÉ DES TESTS (Questions discriminantes)
-- =====================================================

CREATE OR REPLACE VIEW v_efficacite_tests AS
SELECT 
    a.level as niveau,
    a.subject as matiere,
    a.title as test,
    ROUND(STDDEV(r.score), 2) as ecart_type_score,
    ROUND(AVG(r.score), 1) as score_moyen,
    COUNT(*) as nb_passages,
    CASE 
        WHEN STDDEV(r.score) < 10 THEN '⚠️ Peu discriminant'
        WHEN STDDEV(r.score) > 25 THEN '⚠️ Trop variable'
        ELSE '✅ Équilibré'
    END as evaluation
FROM tarl_results r
JOIN tarl_assessments a ON r.assessment_id = a.assessment_id
GROUP BY a.level, a.subject, a.title
HAVING COUNT(*) >= 2
ORDER BY ecart_type_score DESC;

SELECT '📐 EFFICACITÉ DES TESTS' as titre;
SELECT * FROM v_efficacite_tests;

-- =====================================================
-- 10. PROGRESSION DES ÉLÈVES (Sessions adaptatives)
-- =====================================================

CREATE OR REPLACE VIEW v_progression_eleves AS
SELECT 
    s.student_id as id_eleve,
    s.subject as matiere,
    s.starting_level as niveau_depart,
    s.final_level as niveau_final,
    CASE 
        WHEN s.final_level > s.starting_level THEN '📈 Progression'
        WHEN s.final_level < s.starting_level THEN '📉 Régression'
        ELSE '➡️ Stable'
    END as evolution,
    s.tests_completed as nb_tests,
    ROUND(s.total_time_spent / 60.0, 1) as temps_total_min,
    s.session_status as statut
FROM tarl_sessions s
WHERE s.session_status = 'completed'
ORDER BY s.session_id DESC;

SELECT '📊 PROGRESSION DES ÉLÈVES' as titre;
SELECT * FROM v_progression_eleves;

-- =====================================================
-- 11. RECOMMANDATIONS D'AJUSTEMENT
-- =====================================================

SELECT '💡 RECOMMANDATIONS D''AJUSTEMENT' as titre;

-- Tests avec taux de réussite trop élevé (> 85%)
SELECT '⚠️ Tests potentiellement trop faciles (taux réussite > 85%):' as info;
SELECT 
    a.level, 
    a.subject,
    ROUND(100.0 * COUNT(CASE WHEN r.passed THEN 1 END) / COUNT(*), 1) as taux_reussite
FROM tarl_results r
JOIN tarl_assessments a ON r.assessment_id = a.assessment_id
GROUP BY a.level, a.subject
HAVING COUNT(*) >= 2 
   AND 100.0 * COUNT(CASE WHEN r.passed THEN 1 END) / COUNT(*) > 85
ORDER BY taux_reussite DESC;

-- Tests avec taux de réussite trop bas (< 40%)
SELECT '⚠️ Tests potentiellement trop difficiles (taux réussite < 40%):' as info;
SELECT 
    a.level, 
    a.subject,
    ROUND(100.0 * COUNT(CASE WHEN r.passed THEN 1 END) / COUNT(*), 1) as taux_reussite
FROM tarl_results r
JOIN tarl_assessments a ON r.assessment_id = a.assessment_id
GROUP BY a.level, a.subject
HAVING COUNT(*) >= 2 
   AND 100.0 * COUNT(CASE WHEN r.passed THEN 1 END) / COUNT(*) < 40
ORDER BY taux_reussite ASC;

-- Objectifs nécessitant révision pédagogique
SELECT '🎯 Objectifs nécessitant révision (score moyen < 50%):' as info;
SELECT * FROM v_objectifs_difficiles WHERE score_moyen < 50 LIMIT 10;

-- =====================================================
-- 12. EXPORT POUR RAPPORT
-- =====================================================

-- Créer une vue consolidée pour export
CREATE OR REPLACE VIEW v_rapport_complet AS
SELECT 
    r.result_id,
    r.student_id,
    a.level as niveau,
    a.subject as matiere,
    r.score,
    r.passed as reussi,
    r.time_spent_seconds / 60.0 as temps_minutes,
    r.parcours_recommendation as parcours,
    r.level_recommendation as niveau_recommande,
    r.date_taken as date_test,
    s.final_level as niveau_final_session
FROM tarl_results r
JOIN tarl_assessments a ON r.assessment_id = a.assessment_id
LEFT JOIN tarl_sessions s ON r.student_id = s.student_id AND a.subject = s.subject
ORDER BY r.date_taken DESC;

SELECT '📄 Vue rapport_complet créée pour export' as info;

-- =====================================================
-- FIN DE L'ANALYSE
-- =====================================================

SELECT '✅ Analyse complète terminée!' as statut;
SELECT 'Toutes les vues analytiques ont été créées' as info;

