-- =====================================================
-- CRÉER LES GROUPES TARL POUR TOUS LES ENSEIGNANTS
-- =====================================================
-- Ce script crée automatiquement les groupes TARL pour chaque enseignant
-- basé sur leur niveau (grade_level) et leur matière

\echo ''
\echo '========================================='
\echo '   CRÉATION DES GROUPES TARL'
\echo '========================================='
\echo ''

-- Fonction pour créer les groupes TARL pour un enseignant
CREATE OR REPLACE FUNCTION create_tarl_groups_for_teacher(
    p_teacher_id BIGINT,
    p_subject VARCHAR,
    p_class_level VARCHAR,
    p_teacher_name VARCHAR
) RETURNS INTEGER AS $$
DECLARE
    v_count INTEGER := 0;
    v_group_id BIGINT;
BEGIN
    -- Créer 4 groupes TARL par enseignant (Débutant, Intermédiaire, Avancé, Excellent)
    
    -- 1. Groupe Débutant
    INSERT INTO tarl_groups (
        teacher_id, group_name, subject, class_level, 
        tarl_level, tarl_level_display, description,
        max_students, current_student_count, is_active,
        created_at, updated_at
    ) VALUES (
        p_teacher_id,
        p_class_level || ' - ' || p_subject || ' - Débutant',
        p_subject,
        p_class_level,
        'debutant',
        'Débutant',
        'Groupe de niveau débutant pour ' || p_teacher_name,
        30,
        0,
        TRUE,
        CURRENT_TIMESTAMP,
        CURRENT_TIMESTAMP
    ) ON CONFLICT DO NOTHING;
    v_count := v_count + 1;
    
    -- 2. Groupe Intermédiaire
    INSERT INTO tarl_groups (
        teacher_id, group_name, subject, class_level, 
        tarl_level, tarl_level_display, description,
        max_students, current_student_count, is_active,
        created_at, updated_at
    ) VALUES (
        p_teacher_id,
        p_class_level || ' - ' || p_subject || ' - Intermédiaire',
        p_subject,
        p_class_level,
        'intermediaire',
        'Intermédiaire',
        'Groupe de niveau intermédiaire pour ' || p_teacher_name,
        30,
        0,
        TRUE,
        CURRENT_TIMESTAMP,
        CURRENT_TIMESTAMP
    ) ON CONFLICT DO NOTHING;
    v_count := v_count + 1;
    
    -- 3. Groupe Avancé
    INSERT INTO tarl_groups (
        teacher_id, group_name, subject, class_level, 
        tarl_level, tarl_level_display, description,
        max_students, current_student_count, is_active,
        created_at, updated_at
    ) VALUES (
        p_teacher_id,
        p_class_level || ' - ' || p_subject || ' - Avancé',
        p_subject,
        p_class_level,
        'avance',
        'Avancé',
        'Groupe de niveau avancé pour ' || p_teacher_name,
        30,
        0,
        TRUE,
        CURRENT_TIMESTAMP,
        CURRENT_TIMESTAMP
    ) ON CONFLICT DO NOTHING;
    v_count := v_count + 1;
    
    -- 4. Groupe Excellent
    INSERT INTO tarl_groups (
        teacher_id, group_name, subject, class_level, 
        tarl_level, tarl_level_display, description,
        max_students, current_student_count, is_active,
        created_at, updated_at
    ) VALUES (
        p_teacher_id,
        p_class_level || ' - ' || p_subject || ' - Excellent',
        p_subject,
        p_class_level,
        'excellent',
        'Excellent',
        'Groupe de niveau excellent pour ' || p_teacher_name,
        30,
        0,
        TRUE,
        CURRENT_TIMESTAMP,
        CURRENT_TIMESTAMP
    ) ON CONFLICT DO NOTHING;
    v_count := v_count + 1;
    
    RETURN v_count;
END;
$$ LANGUAGE plpgsql;

-- Créer les groupes TARL pour tous les enseignants qui ont un grade_level
\echo '📝 Création des groupes TARL pour tous les enseignants...'
\echo ''

DO $$
DECLARE
    v_teacher RECORD;
    v_groups_created INTEGER;
    v_total_groups INTEGER := 0;
BEGIN
    FOR v_teacher IN 
        SELECT 
            t.id,
            t.first_name,
            t.last_name,
            t.subject,
            t.grade_level
        FROM teachers t
        WHERE t.grade_level IS NOT NULL 
        AND t.status = 'ACTIVE'
        ORDER BY t.grade_level, t.subject
    LOOP
        v_groups_created := create_tarl_groups_for_teacher(
            v_teacher.id,
            v_teacher.subject,
            v_teacher.grade_level,
            v_teacher.first_name || ' ' || v_teacher.last_name
        );
        
        v_total_groups := v_total_groups + v_groups_created;
        
        RAISE NOTICE '✓ % groupes créés pour % % (% - %)', 
            v_groups_created,
            v_teacher.first_name, 
            v_teacher.last_name,
            v_teacher.grade_level,
            v_teacher.subject;
    END LOOP;
    
    RAISE NOTICE '';
    RAISE NOTICE '========================================';
    RAISE NOTICE '✅ Total: % groupes TARL créés !', v_total_groups;
    RAISE NOTICE '========================================';
END $$;

\echo ''
\echo '========================================='
\echo '   VÉRIFICATION DES GROUPES CRÉÉS'
\echo '========================================='
\echo ''

-- Afficher tous les groupes par enseignant
SELECT 
    t.first_name || ' ' || t.last_name AS "Enseignant",
    t.subject AS "Matière",
    t.grade_level AS "Niveau",
    COUNT(tg.id) AS "Nb Groupes TARL",
    STRING_AGG(tg.tarl_level_display, ', ' ORDER BY 
        CASE tg.tarl_level 
            WHEN 'debutant' THEN 1
            WHEN 'intermediaire' THEN 2
            WHEN 'avance' THEN 3
            WHEN 'excellent' THEN 4
        END
    ) AS "Niveaux TARL"
FROM teachers t
LEFT JOIN tarl_groups tg ON t.id = tg.teacher_id
WHERE t.grade_level IS NOT NULL
GROUP BY t.id, t.first_name, t.last_name, t.subject, t.grade_level
ORDER BY t.grade_level, t.subject;

\echo ''
\echo '========================================='
\echo '   FOCUS: SALIMA BOUGAR (CE6 - MATHS)'
\echo '========================================='
\echo ''

-- Focus sur Salima Bougar
SELECT 
    tg.id AS "ID",
    tg.group_name AS "Nom du Groupe",
    tg.tarl_level_display AS "Niveau TARL",
    tg.subject AS "Matière",
    tg.class_level AS "Niveau Classe",
    tg.current_student_count AS "Élèves",
    tg.max_students AS "Max",
    tg.is_active AS "Actif"
FROM tarl_groups tg
JOIN teachers t ON tg.teacher_id = t.id
WHERE t.first_name = 'Salima' AND t.last_name = 'Bougar'
ORDER BY 
    CASE tg.tarl_level 
        WHEN 'debutant' THEN 1
        WHEN 'intermediaire' THEN 2
        WHEN 'avance' THEN 3
        WHEN 'excellent' THEN 4
    END;

\echo ''
\echo '========================================='
\echo '✅ SCRIPT TERMINÉ AVEC SUCCÈS !'
\echo '========================================='
\echo ''

-- Nettoyer la fonction temporaire
DROP FUNCTION IF EXISTS create_tarl_groups_for_teacher;


