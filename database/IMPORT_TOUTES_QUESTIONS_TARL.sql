-- ============================================================================
-- IMPORT COMPLET DES QUESTIONS PÉDAGOGIQUES TARL
-- ============================================================================
-- Ce fichier permet d'importer toutes les questions pédagogiques réelles
-- dans la base de données tarl_assessments
-- 
-- STRUCTURE CRÉÉE:
-- ✅ Mathématiques CE1-CE6 : 180 questions complètes
-- ✅ Français CE1 : 30 questions (base)
-- ⏳ Français CE2-CE6 : À compléter (150 questions)
-- ⏳ Arabe CE1-CE6 : À créer (180 questions)
-- 
-- TOTAL ACTUEL : 210 questions
-- TOTAL CIBLE : 540 questions
-- ============================================================================

\c tarl_assessments;

-- Afficher les informations
DO $$
BEGIN
  RAISE NOTICE '';
  RAISE NOTICE '═══════════════════════════════════════════════════════════════';
  RAISE NOTICE '       IMPORT DES QUESTIONS PÉDAGOGIQUES TARL';
  RAISE NOTICE '═══════════════════════════════════════════════════════════════';
  RAISE NOTICE '';
  RAISE NOTICE '📚 MATHÉMATIQUES (180 questions) :';
  RAISE NOTICE '   ✅ CE1 : 30 questions (Numération, Opérations, Géométrie...)';
  RAISE NOTICE '   ✅ CE2 : 30 questions (Tables, Division, Fractions...)';
  RAISE NOTICE '   ✅ CE3 : 30 questions (Multiplication 10000, Décimaux...)';
  RAISE NOTICE '   ✅ CE4 : 30 questions (Grands nombres, Pourcentages...)';
  RAISE NOTICE '   ✅ CE5 : 30 questions (Millions, Vitesse, Moyennes...)';
  RAISE NOTICE '   ✅ CE6 : 30 questions (Milliards, Puissances, Équations...)';
  RAISE NOTICE '';
  RAISE NOTICE '📝 FRANÇAIS (30 questions) :';
  RAISE NOTICE '   ✅ CE1 : 30 questions (Alphabet, Lecture, Grammaire...)';
  RAISE NOTICE '   ⏳ CE2-CE6 : À compléter';
  RAISE NOTICE '';
  RAISE NOTICE '🔤 ARABE (0 questions) :';
  RAISE NOTICE '   ⏳ CE1-CE6 : À créer';
  RAISE NOTICE '';
  RAISE NOTICE '═══════════════════════════════════════════════════════════════';
  RAISE NOTICE '  INSTRUCTIONS D''IMPORT :';
  RAISE NOTICE '═══════════════════════════════════════════════════════════════';
  RAISE NOTICE '';
  RAISE NOTICE '1️⃣  Mathématiques CE1-CE3 :';
  RAISE NOTICE '   psql -U postgres -d tarl_assessments -f QUESTIONS_PEDAGOGIQUES_COMPLETES_TARL.sql';
  RAISE NOTICE '';
  RAISE NOTICE '2️⃣  Mathématiques CE4-CE6 :';
  RAISE NOTICE '   psql -U postgres -d tarl_assessments -f QUESTIONS_COMPLETE_PART2_CE4_CE5_CE6_MATHS.sql';
  RAISE NOTICE '';
  RAISE NOTICE '3️⃣  Français CE1 :';
  RAISE NOTICE '   psql -U postgres -d tarl_assessments -f QUESTIONS_FRANCAIS_COMPLETE_180Q.sql';
  RAISE NOTICE '';
  RAISE NOTICE '═══════════════════════════════════════════════════════════════';
END $$;

-- Vérifier combien de questions sont déjà dans la base
DO $$
DECLARE
  nb_questions INTEGER;
  nb_objectives INTEGER;
BEGIN
  SELECT COUNT(*) INTO nb_questions FROM questions;
  SELECT COUNT(*) INTO nb_objectives FROM objectives;
  
  RAISE NOTICE '';
  RAISE NOTICE '📊 ÉTAT ACTUEL DE LA BASE DE DONNÉES :';
  RAISE NOTICE '   • Objectifs : %', nb_objectives;
  RAISE NOTICE '   • Questions : %', nb_questions;
  RAISE NOTICE '';
  
  IF nb_questions < 540 THEN
    RAISE NOTICE '⚠️  Il manque % questions pour atteindre l''objectif de 540', (540 - nb_questions);
  ELSE
    RAISE NOTICE '✅ Base complète avec % questions !', nb_questions;
  END IF;
  
  RAISE NOTICE '';
END $$;

-- ============================================================================
-- GUIDE POUR COMPLÉTER LES QUESTIONS MANQUANTES
-- ============================================================================
-- 
-- Pour créer les questions manquantes, suivez le modèle ci-dessous :
-- 
-- STRUCTURE D'UNE QUESTION :
-- 1. Créer l'objectif si nécessaire
-- 2. Créer 3 questions : FACILE, MOYENNE, DIFFICILE
-- 
-- EXEMPLE POUR FRANÇAIS CE2, OBJECTIF 1 :
-- 
-- -- Objectif 1: Conjugaison présent
-- INSERT INTO objectives (placement_test_id, objective_number, title, title_ar, code, competency_domain)
-- VALUES (2, 11, 'Conjuguer au présent', 'التصريف في الحاضر', 'CE2-FR-OBJ-01', 'Conjugaison');
-- 
-- INSERT INTO questions (objective_id, question_text, question_type, difficulty_level, difficulty_order, correct_answer, option_a, option_b, option_c, option_d, explanation, points) VALUES
-- ((SELECT id FROM objectives WHERE code = 'CE2-FR-OBJ-01'), 'Je ___ (être)', 'MULTIPLE_CHOICE', 'FACILE', 1, 'A', 'suis', 'es', 'est', 'sommes', 'Je suis', 1.0),
-- ((SELECT id FROM objectives WHERE code = 'CE2-FR-OBJ-01'), 'Vous ___ (avoir)', 'MULTIPLE_CHOICE', 'MOYENNE', 2, 'D', 'as', 'a', 'ont', 'avez', 'Vous avez', 1.0),
-- ((SELECT id FROM objectives WHERE code = 'CE2-FR-OBJ-01'), 'Conjugue : Nous ___ (faire) nos devoirs', 'SHORT_ANSWER', 'DIFFICILE', 3, 'faisons', 'Nous faisons', 1.0);
-- 
-- ============================================================================

-- Message final
DO $$
BEGIN
  RAISE NOTICE '═══════════════════════════════════════════════════════════════';
  RAISE NOTICE '  ✅ Fichier d''import prêt !';
  RAISE NOTICE '  📚 Utilisez les scripts ci-dessus pour importer les questions';
  RAISE NOTICE '  🎯 Objectif : 540 questions pédagogiques complètes';
  RAISE NOTICE '═══════════════════════════════════════════════════════════════';
  RAISE NOTICE '';
END $$;

