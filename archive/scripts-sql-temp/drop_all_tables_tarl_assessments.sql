-- Script de suppression de toutes les tables et vues de tarl_assessments
-- Date: 2025-10-13 16:18:31

-- 1. Supprimer toutes les vues
DROP VIEW IF EXISTS v_analyse_erreurs CASCADE;
DROP VIEW IF EXISTS v_analyse_globale CASCADE;
DROP VIEW IF EXISTS v_current_student_levels CASCADE;
DROP VIEW IF EXISTS v_distribution_parcours CASCADE;
DROP VIEW IF EXISTS v_efficacite_tests CASCADE;
DROP VIEW IF EXISTS v_eleves_suivi_necessaire CASCADE;
DROP VIEW IF EXISTS v_objectifs_difficiles CASCADE;
DROP VIEW IF EXISTS v_performance_par_matiere CASCADE;
DROP VIEW IF EXISTS v_performance_par_niveau CASCADE;
DROP VIEW IF EXISTS v_progression_eleves CASCADE;
DROP VIEW IF EXISTS v_rapport_complet CASCADE;
DROP VIEW IF EXISTS v_student_statistics CASCADE;
DROP VIEW IF EXISTS v_temps_passage CASCADE;

-- 2. Supprimer toutes les tables
DROP TABLE IF EXISTS tarl_questions CASCADE;
DROP TABLE IF EXISTS tarl_results CASCADE;
DROP TABLE IF EXISTS tarl_sessions CASCADE;
DROP TABLE IF EXISTS tarl_objectives CASCADE;
DROP TABLE IF EXISTS tarl_assessments CASCADE;
DROP TABLE IF EXISTS tarl_student_levels CASCADE;
DROP TABLE IF EXISTS backup_ce6_objectives_ CASCADE;
DROP TABLE IF EXISTS backup_ce6_questions_ CASCADE;
DROP TABLE IF EXISTS backup_old_data CASCADE;

-- 3. Supprimer les fonctions et triggers associés
DROP FUNCTION IF EXISTS update_updated_at_column() CASCADE;
