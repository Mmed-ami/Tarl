-- ============================================================================
-- CRÉATION DES VUES POUR L'ANALYSE DES RÉSULTATS CE6
-- ============================================================================

\c tarl_assessments;

\echo ''
\echo '╔══════════════════════════════════════════════════════════════╗'
\echo '║  CRÉATION DES VUES D''ANALYSE - BILAN CE6                    ║'
\echo '╚══════════════════════════════════════════════════════════════╝'
\echo ''

-- ============================================================================
-- VUE 1 : Statistiques par élève
-- ============================================================================

\echo '📊 Vue 1: Statistiques par élève...'

CREATE OR REPLACE VIEW v_bilan_eleves AS
SELECT 
    student_id,
    student_name,
    class_level,
    ROUND(AVG(score_percentage), 2) as moyenne_generale,
    MAX(CASE WHEN subject = 'Arabe' THEN score_percentage END) as score_arabe,
    MAX(CASE WHEN subject = 'Français' THEN score_percentage END) as score_francais,
    MAX(CASE WHEN subject = 'Mathématiques' THEN score_percentage END) as score_maths,
    COUNT(*) as nombre_tests,
    COUNT(CASE WHEN passed = true THEN 1 END) as tests_reussis,
    COUNT(CASE WHEN passed = false THEN 1 END) as tests_echoues,
    ROUND(AVG(duration_seconds) / 60.0, 1) as duree_moyenne_min,
    CASE 
        WHEN AVG(score_percentage) >= 85 THEN 'Excellent'
        WHEN AVG(score_percentage) >= 70 THEN 'Bien'
        WHEN AVG(score_percentage) >= 60 THEN 'Satisfaisant'
        WHEN AVG(score_percentage) >= 50 THEN 'Passable'
        ELSE 'Insuffisant'
    END as niveau_global
FROM bilan_results
GROUP BY student_id, student_name, class_level;

\echo '✅ Vue v_bilan_eleves créée'

-- ============================================================================
-- VUE 2 : Statistiques par matière
-- ============================================================================

\echo '📊 Vue 2: Statistiques par matière...'

CREATE OR REPLACE VIEW v_bilan_matieres AS
SELECT 
    subject as matiere,
    COUNT(*) as nombre_tests,
    COUNT(DISTINCT student_id) as nombre_eleves,
    ROUND(AVG(score_percentage), 2) as score_moyen,
    MIN(score_percentage) as score_min,
    MAX(score_percentage) as score_max,
    ROUND(STDDEV(score_percentage), 2) as ecart_type,
    COUNT(CASE WHEN passed = true THEN 1 END) as tests_reussis,
    COUNT(CASE WHEN passed = false THEN 1 END) as tests_echoues,
    ROUND(100.0 * COUNT(CASE WHEN passed = true THEN 1 END) / COUNT(*), 1) as taux_reussite,
    COUNT(CASE WHEN score_percentage >= 85 THEN 1 END) as excellents,
    COUNT(CASE WHEN score_percentage >= 70 AND score_percentage < 85 THEN 1 END) as biens,
    COUNT(CASE WHEN score_percentage >= 60 AND score_percentage < 70 THEN 1 END) as satisfaisants,
    COUNT(CASE WHEN score_percentage >= 50 AND score_percentage < 60 THEN 1 END) as passables,
    COUNT(CASE WHEN score_percentage < 50 THEN 1 END) as insuffisants,
    ROUND(AVG(duration_seconds) / 60.0, 1) as duree_moyenne_min,
    ROUND(AVG(answered_questions::FLOAT / total_questions * 100), 1) as taux_completion
FROM bilan_results
GROUP BY subject;

\echo '✅ Vue v_bilan_matieres créée'

-- ============================================================================
-- VUE 3 : Classement général des élèves
-- ============================================================================

\echo '🏆 Vue 3: Classement des élèves...'

CREATE OR REPLACE VIEW v_classement_eleves AS
SELECT 
    ROW_NUMBER() OVER (ORDER BY AVG(score_percentage) DESC) as rang,
    student_id,
    student_name,
    ROUND(AVG(score_percentage), 2) as moyenne,
    MAX(CASE WHEN subject = 'Arabe' THEN score_percentage END) as arabe,
    MAX(CASE WHEN subject = 'Français' THEN score_percentage END) as francais,
    MAX(CASE WHEN subject = 'Mathématiques' THEN score_percentage END) as maths,
    COUNT(CASE WHEN passed = true THEN 1 END) as reussites,
    CASE 
        WHEN AVG(score_percentage) >= 85 THEN '⭐⭐⭐ Excellent'
        WHEN AVG(score_percentage) >= 70 THEN '⭐⭐ Bien'
        WHEN AVG(score_percentage) >= 60 THEN '⭐ Satisfaisant'
        WHEN AVG(score_percentage) >= 50 THEN '⚠️ Passable'
        ELSE '❌ Insuffisant'
    END as evaluation
FROM bilan_results
GROUP BY student_id, student_name
ORDER BY AVG(score_percentage) DESC;

\echo '✅ Vue v_classement_eleves créée'

-- ============================================================================
-- VUE 4 : Élèves nécessitant un soutien
-- ============================================================================

\echo '⚠️ Vue 4: Élèves en difficulté...'

CREATE OR REPLACE VIEW v_eleves_soutien AS
SELECT 
    student_name as eleve,
    ROUND(AVG(score_percentage), 2) as moyenne,
    COUNT(CASE WHEN passed = false THEN 1 END) as echecs,
    STRING_AGG(
        CASE WHEN passed = false 
        THEN subject || ' (' || score_percentage::TEXT || '%)'
        END, ', '
    ) as matieres_en_difficulte,
    CASE 
        WHEN AVG(score_percentage) < 40 THEN 'Urgent'
        WHEN AVG(score_percentage) < 50 THEN 'Prioritaire'
        ELSE 'A surveiller'
    END as priorite
FROM bilan_results
GROUP BY student_id, student_name
HAVING AVG(score_percentage) < 60
ORDER BY AVG(score_percentage);

\echo '✅ Vue v_eleves_soutien créée'

-- ============================================================================
-- VUE 5 : Performance temporelle
-- ============================================================================

\echo '⏱️ Vue 5: Analyse temporelle...'

CREATE OR REPLACE VIEW v_analyse_temps AS
SELECT 
    subject as matiere,
    ROUND(AVG(duration_seconds) / 60.0, 1) as duree_moy_min,
    ROUND(MIN(duration_seconds) / 60.0, 1) as duree_min_min,
    ROUND(MAX(duration_seconds) / 60.0, 1) as duree_max_min,
    ROUND(AVG(CASE WHEN passed = true THEN duration_seconds END) / 60.0, 1) as duree_moy_reussis,
    ROUND(AVG(CASE WHEN passed = false THEN duration_seconds END) / 60.0, 1) as duree_moy_echoues,
    COUNT(CASE WHEN duration_seconds < 1800 THEN 1 END) as moins_30min,
    COUNT(CASE WHEN duration_seconds >= 1800 THEN 1 END) as plus_30min
FROM bilan_results
GROUP BY subject;

\echo '✅ Vue v_analyse_temps créée'

-- ============================================================================
-- AFFICHAGE DES RÉSULTATS DES VUES
-- ============================================================================

\echo ''
\echo '╔══════════════════════════════════════════════════════════════╗'
\echo '║  APERÇU DES VUES CRÉÉES                                     ║'
\echo '╚══════════════════════════════════════════════════════════════╝'
\echo ''

\echo '📊 STATISTIQUES PAR MATIÈRE :'
\echo '─────────────────────────────────────────────────────────────'
SELECT * FROM v_bilan_matieres ORDER BY score_moyen DESC;

\echo ''
\echo '🏆 TOP 5 ÉLÈVES :'
\echo '─────────────────────────────────────────────────────────────'
SELECT rang, student_name, moyenne, arabe, francais, maths, evaluation 
FROM v_classement_eleves LIMIT 5;

\echo ''
\echo '⚠️ ÉLÈVES NÉCESSITANT UN SOUTIEN :'
\echo '─────────────────────────────────────────────────────────────'
SELECT * FROM v_eleves_soutien;

\echo ''
\echo '⏱️ ANALYSE TEMPORELLE :'
\echo '─────────────────────────────────────────────────────────────'
SELECT * FROM v_analyse_temps;

\echo ''
\echo '╔══════════════════════════════════════════════════════════════╗'
\echo '║  ✅ VUES CRÉÉES AVEC SUCCÈS                                 ║'
\echo '╚══════════════════════════════════════════════════════════════╝'
\echo ''
\echo '📝 Utilisation des vues :'
\echo '   SELECT * FROM v_bilan_eleves;'
\echo '   SELECT * FROM v_bilan_matieres;'
\echo '   SELECT * FROM v_classement_eleves;'
\echo '   SELECT * FROM v_eleves_soutien;'
\echo '   SELECT * FROM v_analyse_temps;'
\echo ''


