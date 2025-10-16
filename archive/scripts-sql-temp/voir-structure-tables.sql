-- Script SQL pour afficher la structure de toutes les tables
-- BASE DE DONNÉES: tarl_users et tarl_assessments

\c tarl_users;

\echo ''
\echo '========================================='
\echo '   BASE DE DONNÉES: tarl_users'
\echo '========================================='
\echo ''

-- Table users
\echo '📋 TABLE: users'
\d users;
\echo ''

-- Table students
\echo '📋 TABLE: students'
\d students;
\echo ''

-- Table teachers
\echo '📋 TABLE: teachers'
\d teachers;
\echo ''

-- Table admins
\echo '📋 TABLE: admins'
\d admins;
\echo ''

-- Table classes
\echo '📋 TABLE: classes'
\d classes;
\echo ''

-- Table class_students
\echo '📋 TABLE: class_students'
\d class_students;
\echo ''

-- Table level_teams
\echo '📋 TABLE: level_teams'
\d level_teams;
\echo ''

\c tarl_assessments;

\echo ''
\echo '========================================='
\echo '   BASE DE DONNÉES: tarl_assessments'
\echo '========================================='
\echo ''

-- Table placement_tests
\echo '📋 TABLE: placement_tests'
\d placement_tests;
\echo ''

-- Table placement_test_questions
\echo '📋 TABLE: placement_test_questions'
\d placement_test_questions;
\echo ''

-- Table placement_test_objectives
\echo '📋 TABLE: placement_test_objectives'
\d placement_test_objectives;
\echo ''

-- Table placement_test_domains
\echo '📋 TABLE: placement_test_domains'
\d placement_test_domains;
\echo ''

-- Table placement_test_sessions
\echo '📋 TABLE: placement_test_sessions'
\d placement_test_sessions;
\echo ''

-- Table placement_test_results
\echo '📋 TABLE: placement_test_results'
\d placement_test_results;
\echo ''

-- Table student_levels
\echo '📋 TABLE: student_levels'
\d student_levels;
\echo ''

-- Table student_placement_levels
\echo '📋 TABLE: student_placement_levels'
\d student_placement_levels;
\echo ''

-- Table competence_domains
\echo '📋 TABLE: competence_domains'
\d competence_domains;
\echo ''

\echo ''
\echo '========================================='
\echo 'Exploration terminée!'
\echo '========================================='

