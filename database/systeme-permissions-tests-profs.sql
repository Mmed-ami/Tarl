-- =====================================================
-- SYSTÈME DE PERMISSIONS TESTS POUR PROFESSEURS
-- Chaque prof gère les tests de SA matière
-- =====================================================

\echo ''
\echo '========================================='
\echo '   SYSTÈME PERMISSIONS TESTS'
\echo '========================================='
\echo ''

-- =====================================================
-- ÉTAPE 1: AJOUTER created_by DANS LES TABLES DE TESTS
-- =====================================================

\echo '📝 Ajout des colonnes created_by...'

-- Pour positionnement_tests (si pas déjà là)
DO $$ 
BEGIN
    IF NOT EXISTS (
        SELECT 1 FROM information_schema.columns 
        WHERE table_name = 'positionnement_tests' AND column_name = 'created_by'
    ) THEN
        ALTER TABLE positionnement_tests ADD COLUMN created_by BIGINT;
        ALTER TABLE positionnement_tests ADD FOREIGN KEY (created_by) REFERENCES users(id);
    END IF;
END $$;

-- Pour placement_tests
DO $$ 
BEGIN
    IF NOT EXISTS (
        SELECT 1 FROM information_schema.columns 
        WHERE table_name = 'placement_tests' AND column_name = 'created_by'
    ) THEN
        ALTER TABLE placement_tests ADD COLUMN created_by BIGINT;
        ALTER TABLE placement_tests ADD FOREIGN KEY (created_by) REFERENCES users(id);
    END IF;
END $$;

-- Pour assessments
DO $$ 
BEGIN
    IF NOT EXISTS (
        SELECT 1 FROM information_schema.columns 
        WHERE table_name = 'assessments' AND column_name = 'created_by'
    ) THEN
        ALTER TABLE assessments ADD COLUMN created_by BIGINT;
        ALTER TABLE assessments ADD FOREIGN KEY (created_by) REFERENCES users(id);
    END IF;
END $$;

\echo '✅ Colonnes created_by ajoutées !'
\echo ''

-- =====================================================
-- ÉTAPE 2: CRÉER VUE POUR ACCÈS TESTS DES PROFESSEURS
-- =====================================================

\echo '📚 Création de la vue teacher_tests_access...'

-- Vue qui montre les tests accessibles pour chaque professeur
-- selon sa matière et son niveau
CREATE OR REPLACE VIEW teacher_tests_access AS
SELECT 
    -- Info professeur
    t.id AS teacher_id,
    t.first_name || ' ' || t.last_name AS teacher_name,
    u.email AS teacher_email,
    t.subject AS teacher_subject,
    t.grade_level AS teacher_level,
    
    -- Mapping des matières (Mathématiques → maths, etc.)
    CASE t.subject
        WHEN 'Mathématiques' THEN 'maths'
        WHEN 'Français' THEN 'francais'
        WHEN 'Arabe' THEN 'arabe'
        ELSE LOWER(t.subject)
    END AS subject_code

FROM teachers t
JOIN users u ON t.user_id = u.id
WHERE t.grade_level IS NOT NULL AND t.status = 'ACTIVE';

\echo '✅ Vue créée !'
\echo ''

-- =====================================================
-- ÉTAPE 3: AFFICHER LES PERMISSIONS PAR PROFESSEUR
-- =====================================================

\echo '========================================='
\echo '   PERMISSIONS DES PROFESSEURS'
\echo '========================================='
\echo ''

SELECT 
    teacher_level AS "Niveau",
    teacher_name AS "Professeur",
    teacher_subject AS "Matière",
    subject_code AS "Code matière",
    teacher_email AS "Email"
FROM teacher_tests_access
ORDER BY teacher_level, teacher_subject;

\echo ''
\echo '========================================='
\echo ''

-- =====================================================
-- FOCUS CE6
-- =====================================================

\echo '📓 FOCUS CE6 - Permissions des 3 professeurs :'
\echo ''

SELECT 
    teacher_name AS "Professeur",
    teacher_subject AS "Matière",
    subject_code AS "Code pour tests",
    teacher_email AS "Email"
FROM teacher_tests_access
WHERE teacher_level = 'CE6'
ORDER BY CASE teacher_subject 
    WHEN 'Mathématiques' THEN 1 
    WHEN 'Français' THEN 2 
    WHEN 'Arabe' THEN 3 
END;

\echo ''
\echo 'Exemple :'
\echo '- Salima Bougar peut gérer les tests avec subject=''maths'' et level=''CE6'''
\echo '- Jalila Dib peut gérer les tests avec subject=''francais'' et level=''CE6'''
\echo '- Hassane Errachidi peut gérer les tests avec subject=''arabe'' et level=''CE6'''
\echo ''

\echo '========================================='
\echo '✅ SYSTÈME DE PERMISSIONS CRÉÉ !'
\echo '========================================='
\echo ''

