-- ================================================================
-- VERIFICATION DES RESULTATS CE6 - BILAN_RESULTS
-- ================================================================
-- Base de données : tarl_assessments
-- ================================================================

\c tarl_assessments;

\echo ''
\echo '================================================================'
\echo '          VERIFICATION DES RESULTATS DES TESTS CE6'
\echo '================================================================'
\echo ''

-- 1️⃣ Statistiques globales
\echo '1️⃣ STATISTIQUES GLOBALES CE6'
\echo '────────────────────────────────────────────────────────────────'

SELECT 
    COUNT(*) as "Total Tests Passes",
    COUNT(DISTINCT student_id) as "Nombre Eleves",
    COUNT(CASE WHEN subject = 'Mathématiques' THEN 1 END) as "Tests Maths",
    COUNT(CASE WHEN subject = 'Français' THEN 1 END) as "Tests Francais",
    COUNT(CASE WHEN subject = 'Arabe' THEN 1 END) as "Tests Arabe",
    ROUND(AVG(pourcentage_reussite), 2) || '%' as "Moyenne Generale",
    ROUND(AVG(temps_total_secondes)/60.0, 1) || ' min' as "Temps Moyen"
FROM bilan_results
WHERE level = 'CE6';

\echo ''

-- 2️⃣ Résultats par matière
\echo '2️⃣ RESULTATS PAR MATIERE'
\echo '────────────────────────────────────────────────────────────────'

SELECT 
    subject as "Matiere",
    COUNT(*) as "Nombre Tests",
    ROUND(AVG(pourcentage_reussite), 2) || '%' as "Score Moyen",
    ROUND(AVG(nombre_reponses_correctes), 1) || '/30' as "Reponses Correctes Moy",
    ROUND(AVG(temps_total_secondes)/60.0, 1) || ' min' as "Temps Moyen"
FROM bilan_results
WHERE level = 'CE6'
GROUP BY subject
ORDER BY subject;

\echo ''

-- 3️⃣ Distribution des scores
\echo '3️⃣ DISTRIBUTION DES SCORES'
\echo '────────────────────────────────────────────────────────────────'

SELECT 
    CASE 
        WHEN pourcentage_reussite >= 90 THEN '90-100% (Excellent)'
        WHEN pourcentage_reussite >= 70 THEN '70-89% (Bien)'
        WHEN pourcentage_reussite >= 50 THEN '50-69% (Passable)'
        ELSE '<50% (Insuffisant)'
    END as "Tranche Score",
    COUNT(*) as "Nombre Eleves",
    ROUND(COUNT(*) * 100.0 / (SELECT COUNT(*) FROM bilan_results WHERE level = 'CE6'), 1) || '%' as "Pourcentage"
FROM bilan_results
WHERE level = 'CE6'
GROUP BY 
    CASE 
        WHEN pourcentage_reussite >= 90 THEN '90-100% (Excellent)'
        WHEN pourcentage_reussite >= 70 THEN '70-89% (Bien)'
        WHEN pourcentage_reussite >= 50 THEN '50-69% (Passable)'
        ELSE '<50% (Insuffisant)'
    END
ORDER BY 
    CASE 
        WHEN pourcentage_reussite >= 90 THEN 1
        WHEN pourcentage_reussite >= 70 THEN 2
        WHEN pourcentage_reussite >= 50 THEN 3
        ELSE 4
    END;

\echo ''

-- 4️⃣ Performance par difficulté
\echo '4️⃣ PERFORMANCE PAR NIVEAU DE DIFFICULTE'
\echo '────────────────────────────────────────────────────────────────'

SELECT 
    subject as "Matiere",
    ROUND(AVG(CAST(nombre_faciles_correctes AS FLOAT) / NULLIF(total_faciles, 0) * 100), 1) || '%' as "Score Facile",
    ROUND(AVG(CAST(nombre_moyennes_correctes AS FLOAT) / NULLIF(total_moyennes, 0) * 100), 1) || '%' as "Score Moyen",
    ROUND(AVG(CAST(nombre_difficiles_correctes AS FLOAT) / NULLIF(total_difficiles, 0) * 100), 1) || '%' as "Score Difficile"
FROM bilan_results
WHERE level = 'CE6'
GROUP BY subject
ORDER BY subject;

\echo ''

-- 5️⃣ Les 10 derniers tests passés
\echo '5️⃣ LES 10 DERNIERS TESTS PASSES'
\echo '────────────────────────────────────────────────────────────────'

SELECT 
    br.id as "ID",
    br.student_id as "ID Eleve",
    br.subject as "Matiere",
    br.pourcentage_reussite || '%' as "Score",
    br.nombre_reponses_correctes || '/' || br.nombre_total_questions as "Correctes/Total",
    ROUND(br.temps_total_secondes/60.0, 1) || ' min' as "Duree",
    TO_CHAR(br.date_test, 'DD/MM/YYYY HH24:MI') as "Date Test"
FROM bilan_results br
WHERE br.level = 'CE6'
ORDER BY br.date_test DESC
LIMIT 10;

\echo ''

-- 6️⃣ Objectifs les plus maîtrisés
\echo '6️⃣ OBJECTIFS LES PLUS MAITRISES (TOP 10)'
\echo '────────────────────────────────────────────────────────────────'

SELECT 
    unnest(objectifs_maitrises) as "Objectif Maitrise",
    COUNT(*) as "Nombre Eleves"
FROM bilan_results
WHERE level = 'CE6' 
  AND objectifs_maitrises IS NOT NULL
GROUP BY unnest(objectifs_maitrises)
ORDER BY COUNT(*) DESC
LIMIT 10;

\echo ''

-- 7️⃣ Objectifs à renforcer
\echo '7️⃣ OBJECTIFS A RENFORCER (TOP 10)'
\echo '────────────────────────────────────────────────────────────────'

SELECT 
    unnest(objectifs_a_renforcer) as "Objectif a Renforcer",
    COUNT(*) as "Nombre Eleves Concernes"
FROM bilan_results
WHERE level = 'CE6' 
  AND objectifs_a_renforcer IS NOT NULL
GROUP BY unnest(objectifs_a_renforcer)
ORDER BY COUNT(*) DESC
LIMIT 10;

\echo ''

-- 8️⃣ Temps de réponse par matière
\echo '8️⃣ TEMPS DE REPONSE PAR MATIERE'
\echo '────────────────────────────────────────────────────────────────'

SELECT 
    subject as "Matiere",
    ROUND(MIN(temps_total_secondes)/60.0, 1) || ' min' as "Temps Min",
    ROUND(AVG(temps_total_secondes)/60.0, 1) || ' min' as "Temps Moyen",
    ROUND(MAX(temps_total_secondes)/60.0, 1) || ' min' as "Temps Max",
    ROUND(AVG(temps_moyen_par_question), 1) || ' sec' as "Sec/Question"
FROM bilan_results
WHERE level = 'CE6'
GROUP BY subject
ORDER BY subject;

\echo ''
\echo '================================================================'
\echo '          FIN DE LA VERIFICATION'
\echo '================================================================'
\echo ''
\echo 'Pour voir les details d un test specifique:'
\echo 'SELECT * FROM bilan_results WHERE id = <ID_DU_TEST>;'
\echo ''
\echo 'Pour voir tous les tests d un eleve:'
\echo 'SELECT * FROM bilan_results WHERE student_id = <ID_ELEVE> ORDER BY date_test;'
\echo ''

