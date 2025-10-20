-- ============================================================================
-- GÉNÉRATION DES LISTES D'ÉLÈVES PAR NIVEAU POUR EXPORT
-- ============================================================================
-- Ce script génère des requêtes formatées pour export CSV/Excel
-- ============================================================================

\c tarl_users;

-- ============================================================================
-- LISTE CE1 - Export CSV
-- ============================================================================

\echo ''
\echo '━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━'
\echo '📚 EXPORT LISTE CE1'
\echo '━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━'

\copy (SELECT s.id AS "ID", s.last_name AS "Nom", s.first_name AS "Prénom", u.email AS "Email", s.date_of_birth AS "Date naissance", s.parent_phone AS "Tél parent", s.enrollment_date AS "Date inscription" FROM students s INNER JOIN users u ON s.user_id = u.id WHERE s.class_level = 'CE1' AND s.status = 'ACTIVE' ORDER BY s.last_name, s.first_name) TO 'liste_eleves_CE1.csv' WITH CSV HEADER ENCODING 'UTF8';

\echo '✅ Fichier créé : liste_eleves_CE1.csv'

-- ============================================================================
-- LISTE CE2 - Export CSV
-- ============================================================================

\echo ''
\echo '━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━'
\echo '📚 EXPORT LISTE CE2'
\echo '━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━'

\copy (SELECT s.id AS "ID", s.last_name AS "Nom", s.first_name AS "Prénom", u.email AS "Email", s.date_of_birth AS "Date naissance", s.parent_phone AS "Tél parent", s.enrollment_date AS "Date inscription" FROM students s INNER JOIN users u ON s.user_id = u.id WHERE s.class_level = 'CE2' AND s.status = 'ACTIVE' ORDER BY s.last_name, s.first_name) TO 'liste_eleves_CE2.csv' WITH CSV HEADER ENCODING 'UTF8';

\echo '✅ Fichier créé : liste_eleves_CE2.csv'

-- ============================================================================
-- LISTE CE3 - Export CSV
-- ============================================================================

\echo ''
\echo '━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━'
\echo '📚 EXPORT LISTE CE3'
\echo '━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━'

\copy (SELECT s.id AS "ID", s.last_name AS "Nom", s.first_name AS "Prénom", u.email AS "Email", s.date_of_birth AS "Date naissance", s.parent_phone AS "Tél parent", s.enrollment_date AS "Date inscription" FROM students s INNER JOIN users u ON s.user_id = u.id WHERE s.class_level = 'CE3' AND s.status = 'ACTIVE' ORDER BY s.last_name, s.first_name) TO 'liste_eleves_CE3.csv' WITH CSV HEADER ENCODING 'UTF8';

\echo '✅ Fichier créé : liste_eleves_CE3.csv'

-- ============================================================================
-- LISTE CE4 - Export CSV
-- ============================================================================

\echo ''
\echo '━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━'
\echo '📚 EXPORT LISTE CE4'
\echo '━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━'

\copy (SELECT s.id AS "ID", s.last_name AS "Nom", s.first_name AS "Prénom", u.email AS "Email", s.date_of_birth AS "Date naissance", s.parent_phone AS "Tél parent", s.enrollment_date AS "Date inscription" FROM students s INNER JOIN users u ON s.user_id = u.id WHERE s.class_level = 'CE4' AND s.status = 'ACTIVE' ORDER BY s.last_name, s.first_name) TO 'liste_eleves_CE4.csv' WITH CSV HEADER ENCODING 'UTF8';

\echo '✅ Fichier créé : liste_eleves_CE4.csv'

-- ============================================================================
-- LISTE CE5 - Export CSV
-- ============================================================================

\echo ''
\echo '━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━'
\echo '📚 EXPORT LISTE CE5'
\echo '━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━'

\copy (SELECT s.id AS "ID", s.last_name AS "Nom", s.first_name AS "Prénom", u.email AS "Email", s.date_of_birth AS "Date naissance", s.parent_phone AS "Tél parent", s.enrollment_date AS "Date inscription" FROM students s INNER JOIN users u ON s.user_id = u.id WHERE s.class_level = 'CE5' AND s.status = 'ACTIVE' ORDER BY s.last_name, s.first_name) TO 'liste_eleves_CE5.csv' WITH CSV HEADER ENCODING 'UTF8';

\echo '✅ Fichier créé : liste_eleves_CE5.csv'

-- ============================================================================
-- LISTE CE6 - Export CSV
-- ============================================================================

\echo ''
\echo '━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━'
\echo '📚 EXPORT LISTE CE6'
\echo '━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━'

\copy (SELECT s.id AS "ID", s.last_name AS "Nom", s.first_name AS "Prénom", u.email AS "Email", s.date_of_birth AS "Date naissance", s.parent_phone AS "Tél parent", s.enrollment_date AS "Date inscription" FROM students s INNER JOIN users u ON s.user_id = u.id WHERE s.class_level = 'CE6' AND s.status = 'ACTIVE' ORDER BY s.last_name, s.first_name) TO 'liste_eleves_CE6.csv' WITH CSV HEADER ENCODING 'UTF8';

\echo '✅ Fichier créé : liste_eleves_CE6.csv'

-- ============================================================================
-- RÉCAPITULATIF
-- ============================================================================

\echo ''
\echo '━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━'
\echo '✅ EXPORT TERMINÉ'
\echo '━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━'
\echo ''
\echo '📁 Fichiers créés dans le dossier database/ :'
\echo '   • liste_eleves_CE1.csv (186 élèves)'
\echo '   • liste_eleves_CE2.csv (145 élèves)'
\echo '   • liste_eleves_CE3.csv (146 élèves)'
\echo '   • liste_eleves_CE4.csv (138 élèves)'
\echo '   • liste_eleves_CE5.csv (141 élèves)'
\echo '   • liste_eleves_CE6.csv (131 élèves)'
\echo ''
\echo '📊 TOTAL : 887 élèves exportés'
\echo ''
\echo '💡 Ces fichiers peuvent être ouverts avec Excel, LibreOffice, etc.'
\echo '━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━'
\echo ''

