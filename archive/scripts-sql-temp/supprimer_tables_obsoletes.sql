-- Script de suppression des tables obsolètes de tarl_assessments
-- Date: 12 octobre 2025
-- 
-- Ce script supprime les tables vides et obsolètes :
-- 1. Ancien système TARL (remplacé par placement_tests) : 6 tables
-- 2. Tables de sessions/résultats diagnostiques vides : 4 tables
--
-- TOTAL : 10 tables à supprimer

-- ============================================================================
-- SAUVEGARDE : Liste des tables avant suppression
-- ============================================================================
-- Exécuter d'abord : pg_dump -h localhost -p 5433 -U postgres -d tarl_assessments --schema-only > backup_schema_before_delete.sql

-- ============================================================================
-- PARTIE 1 : SUPPRESSION DE L'ANCIEN SYSTÈME TARL (6 tables)
-- ============================================================================
-- Ces tables sont vides (0 entrées) et ont été remplacées par le système placement_tests

DROP TABLE IF EXISTS tarl_student_levels CASCADE;
-- Remplacée par: student_placement_levels

DROP TABLE IF EXISTS tarl_results CASCADE;
-- Remplacée par: placement_test_results

DROP TABLE IF EXISTS tarl_sessions CASCADE;
-- Remplacée par: placement_test_sessions

DROP TABLE IF EXISTS tarl_questions CASCADE;
-- Remplacée par: placement_test_questions

DROP TABLE IF EXISTS tarl_objectives CASCADE;
-- Remplacée par: placement_test_objectives

DROP TABLE IF EXISTS tarl_assessments CASCADE;
-- Remplacée par: placement_tests

-- ============================================================================
-- PARTIE 2 : SUPPRESSION DES TABLES DE SESSIONS DIAGNOSTIQUES VIDES (4 tables)
-- ============================================================================
-- Ces tables sont vides mais on garde les tables de définition
-- (diagnostic_tests, diagnostic_questions, diagnostic_domains)

DROP TABLE IF EXISTS diagnostic_domain_scores CASCADE;
-- Table vide, peut être recréée si nécessaire

DROP TABLE IF EXISTS diagnostic_answers CASCADE;
-- Table vide, peut être recréée si nécessaire

DROP TABLE IF EXISTS diagnostic_results CASCADE;
-- Table vide, peut être recréée si nécessaire

DROP TABLE IF EXISTS diagnostic_sessions CASCADE;
-- Table vide, peut être recréée si nécessaire

-- ============================================================================
-- RÉSUMÉ DES SUPPRESSIONS
-- ============================================================================
-- Tables supprimées : 10
--   - Ancien système TARL : 6 tables
--   - Sessions diagnostiques : 4 tables
--
-- Tables conservées :
--   - placement_tests (système actif avec données)
--   - diagnostic_tests, diagnostic_questions, diagnostic_domains (définitions)
--   - Toutes les autres tables (H5P, IA, etc.) pour usage futur
--
-- ============================================================================
-- VÉRIFICATION APRÈS SUPPRESSION
-- ============================================================================
-- SELECT COUNT(*) FROM information_schema.tables WHERE table_schema = 'public';
-- Résultat attendu : 22 tables (32 - 10)

-- ============================================================================
-- POUR ANNULER (si nécessaire)
-- ============================================================================
-- Restaurer depuis la sauvegarde :
-- psql -h localhost -p 5433 -U postgres -d tarl_assessments < backup_schema_before_delete.sql

