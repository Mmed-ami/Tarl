-- =====================================================
-- Script COMPLET : 18 Enseignants + Leurs Groupes TARL
-- Plateforme TARL
-- Chaque enseignant + 4 groupes TARL automatiques
-- =====================================================

-- Supprimer les données existantes
TRUNCATE TABLE tarl_group_students CASCADE;
TRUNCATE TABLE tarl_groups CASCADE;
TRUNCATE TABLE teacher_h5p_tests CASCADE;
TRUNCATE TABLE teachers CASCADE;

-- =====================================================
-- PARTIE 1 : INSERTION DES 18 ENSEIGNANTS
-- =====================================================

-- MATHÉMATIQUES (6 enseignants)
INSERT INTO teachers (username, password, nom, prenom, email, matiere, matiere_ar, niveau, test_id, telephone, is_active, is_verified) VALUES
('teacher_CE1_MATH', 'math_ce1', 'Bougar', 'Salima', 'salima.bougar@tarl.ma', 'Mathématiques', 'الرياضيات', 'CE1', 'CE1_MATH', '0612345601', TRUE, TRUE),
('teacher_CE2_MATH', 'math_ce2', 'Mamoun', 'Rachid', 'rachid.mamoun@tarl.ma', 'Mathématiques', 'الرياضيات', 'CE2', 'CE2_MATH', '0612345602', TRUE, TRUE),
('teacher_CE3_MATH', 'math_ce3', 'Dreoua', 'Lamia', 'lamia.dreoua@tarl.ma', 'Mathématiques', 'الرياضيات', 'CE3', 'CE3_MATH', '0612345603', TRUE, TRUE),
('teacher_CE4_MATH', 'math_ce4', 'Belahcen', 'Rabia', 'rabia.belahcen@tarl.ma', 'Mathématiques', 'الرياضيات', 'CE4', 'CE4_MATH', '0612345604', TRUE, TRUE),
('teacher_CE5_MATH', 'math_ce5', 'Harouch', 'Jalal', 'jalal.harouch@tarl.ma', 'Mathématiques', 'الرياضيات', 'CE5', 'CE5_MATH', '0612345605', TRUE, TRUE),
('teacher_CE6_MATH', 'math_ce6', 'Zouine', 'Fatima Zahra', 'fatimazahra.zouine@tarl.ma', 'Mathématiques', 'الرياضيات', 'CE6', 'CE6_MATH', '0612345606', TRUE, TRUE);

-- FRANÇAIS (6 enseignants)
INSERT INTO teachers (username, password, nom, prenom, email, matiere, matiere_ar, niveau, test_id, telephone, is_active, is_verified) VALUES
('teacher_CE1_FR', 'francais_ce1', 'Dib', 'Jalila', 'jalila.dib@tarl.ma', 'Français', 'الفرنسية', 'CE1', 'CE1_FR', '0612345611', TRUE, TRUE),
('teacher_CE2_FR', 'francais_ce2', 'Alaoui', 'Azzedine', 'azzedine.alaoui@tarl.ma', 'Français', 'الفرنسية', 'CE2', 'CE2_FR', '0612345612', TRUE, TRUE),
('teacher_CE3_FR', 'francais_ce3', 'Mssili', 'Imane', 'imane.mssili@tarl.ma', 'Français', 'الفرنسية', 'CE3', 'CE3_FR', '0612345613', TRUE, TRUE),
('teacher_CE4_FR', 'francais_ce4', 'Meliani', 'Hajiba', 'hajiba.meliani@tarl.ma', 'Français', 'الفرنسية', 'CE4', 'CE4_FR', '0612345614', TRUE, TRUE),
('teacher_CE5_FR', 'francais_ce5', 'Lotfy', 'Hanane', 'hanane.lotfy@tarl.ma', 'Français', 'الفرنسية', 'CE5', 'CE5_FR', '0612345615', TRUE, TRUE),
('teacher_CE6_FR', 'francais_ce6', 'Elmasmari', 'Fatima Zahra', 'fatimazahra.elmasmari@tarl.ma', 'Français', 'الفرنسية', 'CE6', 'CE6_FR', '0612345616', TRUE, TRUE);

-- ARABE (6 enseignants)
INSERT INTO teachers (username, password, nom, prenom, email, matiere, matiere_ar, niveau, test_id, telephone, is_active, is_verified) VALUES
('teacher_CE1_AR', 'arabe_ce1', 'Affane', 'Abdelali', 'abdelali.affane@tarl.ma', 'Arabe', 'العربية', 'CE1', 'CE1_AR', '0612345621', TRUE, TRUE),
('teacher_CE2_AR', 'arabe_ce2', 'Bouharas', 'Woroud', 'woroud.bouharas@tarl.ma', 'Arabe', 'العربية', 'CE2', 'CE2_AR', '0612345622', TRUE, TRUE),
('teacher_CE3_AR', 'arabe_ce3', 'Bouzid', 'Hanane', 'hanane.bouzid@tarl.ma', 'Arabe', 'العربية', 'CE3', 'CE3_AR', '0612345623', TRUE, TRUE),
('teacher_CE4_AR', 'arabe_ce4', 'Mani', 'Hanane', 'hanane.mani@tarl.ma', 'Arabe', 'العربية', 'CE4', 'CE4_AR', '0612345624', TRUE, TRUE),
('teacher_CE5_AR', 'arabe_ce5', 'Qali', 'Ahmad', 'ahmad.qali@tarl.ma', 'Arabe', 'العربية', 'CE5', 'CE5_AR', '0612345625', TRUE, TRUE),
('teacher_CE6_AR', 'arabe_ce6', 'Errahchidi', 'Hassane', 'hassane.errahchidi@tarl.ma', 'Arabe', 'العربية', 'CE6', 'CE6_AR', '0612345626', TRUE, TRUE);

-- =====================================================
-- PARTIE 2 : CRÉATION DES GROUPES TARL POUR CHAQUE ENSEIGNANT
-- 4 groupes par enseignant (Débutant, Intermédiaire, Avancé, Excellent)
-- Total : 18 enseignants × 4 groupes = 72 groupes TARL
-- =====================================================

DO $$
DECLARE
    teacher_record RECORD;
    group_count INTEGER := 0;
BEGIN
    -- Pour chaque enseignant
    FOR teacher_record IN SELECT * FROM teachers ORDER BY id LOOP
        
        -- Groupe 1 : Débutant
        INSERT INTO tarl_groups (
            teacher_id, 
            group_name, 
            group_name_ar,
            subject, 
            subject_ar,
            class_level, 
            tarl_level, 
            tarl_level_display,
            tarl_level_display_ar,
            description,
            max_students,
            is_active
        ) VALUES (
            teacher_record.id,
            teacher_record.niveau || ' ' || teacher_record.matiere || ' - Débutant',
            teacher_record.niveau || ' ' || teacher_record.matiere_ar || ' - مبتدئ',
            teacher_record.matiere,
            teacher_record.matiere_ar,
            teacher_record.niveau,
            'debutant',
            'Débutant',
            'مبتدئ',
            'Groupe pour élèves débutants en ' || teacher_record.matiere || ' niveau ' || teacher_record.niveau,
            30,
            TRUE
        );
        
        -- Groupe 2 : Intermédiaire
        INSERT INTO tarl_groups (
            teacher_id, 
            group_name, 
            group_name_ar,
            subject, 
            subject_ar,
            class_level, 
            tarl_level, 
            tarl_level_display,
            tarl_level_display_ar,
            description,
            max_students,
            is_active
        ) VALUES (
            teacher_record.id,
            teacher_record.niveau || ' ' || teacher_record.matiere || ' - Intermédiaire',
            teacher_record.niveau || ' ' || teacher_record.matiere_ar || ' - متوسط',
            teacher_record.matiere,
            teacher_record.matiere_ar,
            teacher_record.niveau,
            'intermediaire',
            'Intermédiaire',
            'متوسط',
            'Groupe pour élèves intermédiaires en ' || teacher_record.matiere || ' niveau ' || teacher_record.niveau,
            30,
            TRUE
        );
        
        -- Groupe 3 : Avancé
        INSERT INTO tarl_groups (
            teacher_id, 
            group_name, 
            group_name_ar,
            subject, 
            subject_ar,
            class_level, 
            tarl_level, 
            tarl_level_display,
            tarl_level_display_ar,
            description,
            max_students,
            is_active
        ) VALUES (
            teacher_record.id,
            teacher_record.niveau || ' ' || teacher_record.matiere || ' - Avancé',
            teacher_record.niveau || ' ' || teacher_record.matiere_ar || ' - متقدم',
            teacher_record.matiere,
            teacher_record.matiere_ar,
            teacher_record.niveau,
            'avance',
            'Avancé',
            'متقدم',
            'Groupe pour élèves avancés en ' || teacher_record.matiere || ' niveau ' || teacher_record.niveau,
            30,
            TRUE
        );
        
        -- Groupe 4 : Excellent
        INSERT INTO tarl_groups (
            teacher_id, 
            group_name, 
            group_name_ar,
            subject, 
            subject_ar,
            class_level, 
            tarl_level, 
            tarl_level_display,
            tarl_level_display_ar,
            description,
            max_students,
            is_active
        ) VALUES (
            teacher_record.id,
            teacher_record.niveau || ' ' || teacher_record.matiere || ' - Excellent',
            teacher_record.niveau || ' ' || teacher_record.matiere_ar || ' - ممتاز',
            teacher_record.matiere,
            teacher_record.matiere_ar,
            teacher_record.niveau,
            'excellent',
            'Excellent',
            'ممتاز',
            'Groupe pour élèves excellents en ' || teacher_record.matiere || ' niveau ' || teacher_record.niveau,
            30,
            TRUE
        );
        
        group_count := group_count + 4;
        
    END LOOP;
    
    RAISE NOTICE '✅ % groupes TARL créés pour les 18 enseignants', group_count;
END $$;

-- =====================================================
-- VÉRIFICATION ET AFFICHAGE
-- =====================================================

DO $$
DECLARE
    total_teachers INTEGER;
    total_groups INTEGER;
    math_teachers INTEGER;
    french_teachers INTEGER;
    arabic_teachers INTEGER;
BEGIN
    SELECT COUNT(*) INTO total_teachers FROM teachers;
    SELECT COUNT(*) INTO total_groups FROM tarl_groups;
    SELECT COUNT(*) INTO math_teachers FROM teachers WHERE matiere = 'Mathématiques';
    SELECT COUNT(*) INTO french_teachers FROM teachers WHERE matiere = 'Français';
    SELECT COUNT(*) INTO arabic_teachers FROM teachers WHERE matiere = 'Arabe';
    
    RAISE NOTICE '';
    RAISE NOTICE '╔════════════════════════════════════════════════════════════╗';
    RAISE NOTICE '║     ✅ SYSTÈME COMPLET CRÉÉ AVEC SUCCÈS                   ║';
    RAISE NOTICE '╚════════════════════════════════════════════════════════════╝';
    RAISE NOTICE '';
    RAISE NOTICE '👥 ENSEIGNANTS :';
    RAISE NOTICE '   • Total : % enseignants', total_teachers;
    RAISE NOTICE '   • Mathématiques : %', math_teachers;
    RAISE NOTICE '   • Français : %', french_teachers;
    RAISE NOTICE '   • Arabe : %', arabic_teachers;
    RAISE NOTICE '';
    RAISE NOTICE '📚 GROUPES TARL :';
    RAISE NOTICE '   • Total : % groupes (4 par enseignant)', total_groups;
    RAISE NOTICE '   • Débutant : % groupes', total_teachers;
    RAISE NOTICE '   • Intermédiaire : % groupes', total_teachers;
    RAISE NOTICE '   • Avancé : % groupes', total_teachers;
    RAISE NOTICE '   • Excellent : % groupes', total_teachers;
    RAISE NOTICE '';
    RAISE NOTICE '🎯 STRUCTURE :';
    RAISE NOTICE '   • Chaque enseignant → 1 matière + 1 niveau';
    RAISE NOTICE '   • Chaque enseignant → 4 groupes TARL automatiques';
    RAISE NOTICE '   • Prêt pour assignation d''élèves !';
    RAISE NOTICE '';
END $$;

-- Afficher un exemple de groupes
SELECT 
    t.prenom || ' ' || t.nom as enseignant,
    t.matiere,
    t.niveau,
    tg.group_name as groupe_tarl,
    tg.tarl_level as niveau_tarl,
    tg.max_students as capacite_max
FROM teachers t
JOIN tarl_groups tg ON t.id = tg.teacher_id
WHERE t.niveau = 'CE1'
ORDER BY t.matiere, tg.tarl_level;

\echo ''
\echo '✅ Installation terminée !'
\echo '📋 18 enseignants + 72 groupes TARL créés'
\echo ''

