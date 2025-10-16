-- Script d'initialisation des tests de positionnement
-- À exécuter après avoir créé les tables avec placement-tests-schema.sql

-- Vérifier si les tables existent
DO $$
BEGIN
    -- Vérifier si la table placement_tests existe
    IF NOT EXISTS (SELECT FROM information_schema.tables WHERE table_name = 'placement_tests') THEN
        RAISE EXCEPTION 'Les tables de tests de positionnement n''existent pas. Veuillez d''abord exécuter placement-tests-schema.sql';
    END IF;
END $$;

-- Nettoyer les données existantes (optionnel)
-- TRUNCATE TABLE placement_test_questions CASCADE;
-- TRUNCATE TABLE placement_test_objectives CASCADE;
-- TRUNCATE TABLE placement_tests CASCADE;

-- Insérer les tests de positionnement pour les mathématiques
INSERT INTO placement_tests (subject, level, level_display_name, description, duration_minutes, max_questions, objectives_count) VALUES
('maths', 'pre_bases', 'Pré-bases', 'Consolidation de la numération élémentaire et des premiers calculs', 15, 8, 3),
('maths', 'debutant', 'Débutant', 'Niveau d''entrée avec opérations de base', 20, 10, 4),
('maths', 'intermediaire', 'Intermédiaire', 'Opérations avec retenue et problèmes simples', 20, 12, 4),
('maths', 'avance', 'Avancé', 'Nombres jusqu''à 999 999 et fractions simples', 25, 15, 5),
('maths', 'excellent', 'Excellent', 'Problèmes complexes et applications concrètes', 25, 10, 3)
ON CONFLICT (subject, level) DO NOTHING;

-- Insérer les objectifs pour le niveau Pré-bases
INSERT INTO placement_test_objectives (test_id, objective_number, title, description, questions_count) VALUES
((SELECT id FROM placement_tests WHERE subject = 'maths' AND level = 'pre_bases'), 1, 'Reconnaître et lire les chiffres de 1 à 9', 'L''élève doit pouvoir identifier et nommer les chiffres de 1 à 9', 3),
((SELECT id FROM placement_tests WHERE subject = 'maths' AND level = 'pre_bases'), 2, 'Compter et comparer de petites quantités (≤ 10)', 'L''élève doit pouvoir compter jusqu''à 10 et comparer des quantités', 3),
((SELECT id FROM placement_tests WHERE subject = 'maths' AND level = 'pre_bases'), 3, 'Résoudre des additions et soustractions simples', 'Additions et soustractions sans retenue avec des nombres ≤ 10', 2)
ON CONFLICT (test_id, objective_number) DO NOTHING;

-- Insérer les objectifs pour le niveau Débutant
INSERT INTO placement_test_objectives (test_id, objective_number, title, description, questions_count) VALUES
((SELECT id FROM placement_tests WHERE subject = 'maths' AND level = 'debutant'), 1, 'Lire correctement des nombres à deux chiffres', 'L''élève doit pouvoir lire et écrire des nombres de 10 à 99', 2),
((SELECT id FROM placement_tests WHERE subject = 'maths' AND level = 'debutant'), 2, 'Effectuer des additions simples', 'Additions sans retenue avec des nombres à deux chiffres', 3),
((SELECT id FROM placement_tests WHERE subject = 'maths' AND level = 'debutant'), 3, 'Effectuer des soustractions simples', 'Soustractions sans retenue avec des nombres à deux chiffres', 3),
((SELECT id FROM placement_tests WHERE subject = 'maths' AND level = 'debutant'), 4, 'Répondre à des multiplications élémentaires', 'Tables de multiplication de 1 à 5', 2)
ON CONFLICT (test_id, objective_number) DO NOTHING;

-- Insérer les objectifs pour le niveau Intermédiaire
INSERT INTO placement_test_objectives (test_id, objective_number, title, description, questions_count) VALUES
((SELECT id FROM placement_tests WHERE subject = 'maths' AND level = 'intermediaire'), 1, 'Effectuer des additions avec retenue', 'Additions avec retenue sur des nombres à deux ou trois chiffres', 3),
((SELECT id FROM placement_tests WHERE subject = 'maths' AND level = 'intermediaire'), 2, 'Effectuer des soustractions avec retenue', 'Soustractions avec retenue sur des nombres à deux ou trois chiffres', 3),
((SELECT id FROM placement_tests WHERE subject = 'maths' AND level = 'intermediaire'), 3, 'Résoudre des multiplications complètes', 'Tables de multiplication de 1 à 10', 3),
((SELECT id FROM placement_tests WHERE subject = 'maths' AND level = 'intermediaire'), 4, 'Résoudre des problèmes simples', 'Problèmes de la vie quotidienne (achats, partages, distances)', 3)
ON CONFLICT (test_id, objective_number) DO NOTHING;

-- Insérer les objectifs pour le niveau Avancé
INSERT INTO placement_test_objectives (test_id, objective_number, title, description, questions_count) VALUES
((SELECT id FROM placement_tests WHERE subject = 'maths' AND level = 'avance'), 1, 'Lire et écrire des nombres jusqu''à 999 999', 'Maîtrise de la numération jusqu''aux centaines de milliers', 3),
((SELECT id FROM placement_tests WHERE subject = 'maths' AND level = 'avance'), 2, 'Décomposer des nombres', 'Décomposition en unités, dizaines, centaines, milliers, etc.', 3),
((SELECT id FROM placement_tests WHERE subject = 'maths' AND level = 'avance'), 3, 'Maîtriser les quatre opérations', 'Addition, soustraction, multiplication, division avec reste', 3),
((SELECT id FROM placement_tests WHERE subject = 'maths' AND level = 'avance'), 4, 'Lire et interpréter des fractions simples', 'Fractions ½, ¼, ⅓ et leur signification', 3),
((SELECT id FROM placement_tests WHERE subject = 'maths' AND level = 'avance'), 5, 'Effectuer des opérations avec des fractions', 'Addition et comparaison de fractions simples', 3)
ON CONFLICT (test_id, objective_number) DO NOTHING;

-- Insérer les objectifs pour le niveau Excellent
INSERT INTO placement_test_objectives (test_id, objective_number, title, description, questions_count) VALUES
((SELECT id FROM placement_tests WHERE subject = 'maths' AND level = 'excellent'), 1, 'Résoudre des problèmes complexes', 'Problèmes combinant plusieurs opérations', 4),
((SELECT id FROM placement_tests WHERE subject = 'maths' AND level = 'excellent'), 2, 'Résoudre des problèmes avec fractions', 'Problèmes impliquant des fractions (partage équitable, recettes)', 3),
((SELECT id FROM placement_tests WHERE subject = 'maths' AND level = 'excellent'), 3, 'Applications concrètes élaborées', 'Situations concrètes (budget, surfaces, temps)', 3)
ON CONFLICT (test_id, objective_number) DO NOTHING;

-- Message de confirmation
DO $$
BEGIN
    RAISE NOTICE 'Tests de positionnement initialisés avec succès !';
    RAISE NOTICE 'Nombre de tests créés: %', (SELECT COUNT(*) FROM placement_tests WHERE subject = 'maths');
    RAISE NOTICE 'Nombre d''objectifs créés: %', (SELECT COUNT(*) FROM placement_test_objectives);
END $$;
