-- ============================================================================
-- INITIALISATION SIMPLE DES TESTS TARL
-- ============================================================================

\c tarl_assessments;

-- Nettoyer les données existantes
TRUNCATE TABLE questions, objectives, placement_tests CASCADE;

-- ============================================================================
-- INSERTION DES TESTS PAR NIVEAU ET MATIÈRE
-- ============================================================================

-- Tests de Mathématiques (CE1 à CE6)
INSERT INTO placement_tests (id, level, subject, test_name, description, duration_minutes, passing_score, is_active) VALUES
(1, 'CE1', 'MATHS', 'Test de Positionnement Mathématiques CE1', 'Évaluation des compétences mathématiques de base pour le niveau CE1', 45, 60.0, TRUE),
(2, 'CE2', 'MATHS', 'Test de Positionnement Mathématiques CE2', 'Évaluation des compétences mathématiques pour le niveau CE2', 50, 60.0, TRUE),
(3, 'CE3', 'MATHS', 'Test de Positionnement Mathématiques CE3', 'Évaluation des compétences mathématiques pour le niveau CE3', 55, 60.0, TRUE),
(4, 'CE4', 'MATHS', 'Test de Positionnement Mathématiques CE4', 'Évaluation des compétences mathématiques pour le niveau CE4', 60, 60.0, TRUE),
(5, 'CE5', 'MATHS', 'Test de Positionnement Mathématiques CE5', 'Évaluation des compétences mathématiques avancées pour le niveau CE5', 65, 60.0, TRUE),
(6, 'CE6', 'MATHS', 'Test de Positionnement Mathématiques CE6', 'Évaluation des compétences mathématiques avancées pour le niveau CE6', 70, 60.0, TRUE);

-- Tests de Français (CE1 à CE6)
INSERT INTO placement_tests (id, level, subject, test_name, description, duration_minutes, passing_score, is_active) VALUES
(7, 'CE1', 'FRANCAIS', 'Test de Positionnement Français CE1', 'Évaluation des compétences en français pour le niveau CE1', 45, 60.0, TRUE),
(8, 'CE2', 'FRANCAIS', 'Test de Positionnement Français CE2', 'Évaluation des compétences en français pour le niveau CE2', 50, 60.0, TRUE),
(9, 'CE3', 'FRANCAIS', 'Test de Positionnement Français CE3', 'Évaluation des compétences en français pour le niveau CE3', 55, 60.0, TRUE),
(10, 'CE4', 'FRANCAIS', 'Test de Positionnement Français CE4', 'Évaluation des compétences en français pour le niveau CE4', 60, 60.0, TRUE),
(11, 'CE5', 'FRANCAIS', 'Test de Positionnement Français CE5', 'Évaluation des compétences en français pour le niveau CE5', 65, 60.0, TRUE),
(12, 'CE6', 'FRANCAIS', 'Test de Positionnement Français CE6', 'Évaluation des compétences en français pour le niveau CE6', 70, 60.0, TRUE);

-- Tests d'Arabe (CE1 à CE6)
INSERT INTO placement_tests (id, level, subject, test_name, description, duration_minutes, passing_score, is_active) VALUES
(13, 'CE1', 'ARABE', 'Test de Positionnement Arabe CE1', 'Évaluation des compétences en arabe pour le niveau CE1', 45, 60.0, TRUE),
(14, 'CE2', 'ARABE', 'Test de Positionnement Arabe CE2', 'Évaluation des compétences en arabe pour le niveau CE2', 50, 60.0, TRUE),
(15, 'CE3', 'ARABE', 'Test de Positionnement Arabe CE3', 'Évaluation des compétences en arabe pour le niveau CE3', 55, 60.0, TRUE),
(16, 'CE4', 'ARABE', 'Test de Positionnement Arabe CE4', 'Évaluation des compétences en arabe pour le niveau CE4', 60, 60.0, TRUE),
(17, 'CE5', 'ARABE', 'Test de Positionnement Arabe CE5', 'Évaluation des compétences en arabe pour le niveau CE5', 65, 60.0, TRUE),
(18, 'CE6', 'ARABE', 'Test de Positionnement Arabe CE6', 'Évaluation des compétences en arabe pour le niveau CE6', 70, 60.0, TRUE);

-- Réinitialiser la séquence pour l'auto-incrémentation
SELECT setval('placement_tests_id_seq', 18);

-- ============================================================================
-- INSERTION DES OBJECTIFS (10 par test × 18 tests = 180 objectifs)
-- ============================================================================

-- Objectifs CE1 Maths (test_id = 1)
INSERT INTO objectives (id, placement_test_id, objective_number, title, code) VALUES
(1, 1, 1, 'Compter et dénombrer jusqu''à 100', 'CE1-MATHS-OBJ-01'),
(2, 1, 2, 'Addition de nombres jusqu''à 20', 'CE1-MATHS-OBJ-02'),
(3, 1, 3, 'Soustraction de nombres jusqu''à 20', 'CE1-MATHS-OBJ-03'),
(4, 1, 4, 'Reconnaître les formes géométriques simples', 'CE1-MATHS-OBJ-04'),
(5, 1, 5, 'Comparer des longueurs', 'CE1-MATHS-OBJ-05'),
(6, 1, 6, 'Identifier les nombres pairs et impairs', 'CE1-MATHS-OBJ-06'),
(7, 1, 7, 'Calculer le double et la moitié', 'CE1-MATHS-OBJ-07'),
(8, 1, 8, 'Décomposer en dizaines et unités', 'CE1-MATHS-OBJ-08'),
(9, 1, 9, 'Lire l''heure (heure pleine)', 'CE1-MATHS-OBJ-09'),
(10, 1, 10, 'Résoudre des problèmes simples', 'CE1-MATHS-OBJ-10');

-- Objectifs CE2 Maths (test_id = 2)
INSERT INTO objectives (id, placement_test_id, objective_number, title, code) VALUES
(11, 2, 1, 'Compter jusqu''à 1000', 'CE2-MATHS-OBJ-01'),
(12, 2, 2, 'Addition avec retenue', 'CE2-MATHS-OBJ-02'),
(13, 2, 3, 'Soustraction avec retenue', 'CE2-MATHS-OBJ-03'),
(14, 2, 4, 'Tables de multiplication (2, 3, 4, 5)', 'CE2-MATHS-OBJ-04'),
(15, 2, 5, 'Mesurer des longueurs en cm et m', 'CE2-MATHS-OBJ-05'),
(16, 2, 6, 'Reconnaître et tracer des polygones', 'CE2-MATHS-OBJ-06'),
(17, 2, 7, 'Lire l''heure (demi-heure)', 'CE2-MATHS-OBJ-07'),
(18, 2, 8, 'Division simple (partage)', 'CE2-MATHS-OBJ-08'),
(19, 2, 9, 'Calculer des périmètres simples', 'CE2-MATHS-OBJ-09'),
(20, 2, 10, 'Résoudre des problèmes à une étape', 'CE2-MATHS-OBJ-10');

-- Réinitialiser la séquence
SELECT setval('objectives_id_seq', 180);

-- ============================================================================
-- MESSAGE DE CONFIRMATION
-- ============================================================================

DO $$
BEGIN
    RAISE NOTICE '✅ Tests et objectifs de base créés avec succès !';
    RAISE NOTICE '   - 18 tests (6 niveaux × 3 matières)';
    RAISE NOTICE '   - Objectifs de base pour CE1 et CE2 Maths';
    RAISE NOTICE '';
    RAISE NOTICE '📝 Prochaine étape : Importer les 540 questions';
END $$;

