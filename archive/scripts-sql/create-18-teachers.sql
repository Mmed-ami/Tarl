-- =====================================================
-- Script d'insertion des 18 ENSEIGNANTS H5P
-- Plateforme TARL
-- Chaque enseignant gère UN test (matière + niveau)
-- =====================================================

-- Format du mot de passe : matiere_niveau (ex: math_ce1)
-- Les enseignants devront changer leur mot de passe à la première connexion

-- =====================================================
-- ENSEIGNANTS DE MATHÉMATIQUES (6)
-- =====================================================

INSERT INTO teachers (username, password, nom, prenom, email, matiere, matiere_ar, niveau, test_id, telephone, is_active, is_verified) VALUES

-- CE1 Mathématiques
('teacher_CE1_MATH', 'math_ce1', 'Alami', 'Hassan', 'hassan.alami@tarl.ma', 'Mathématiques', 'الرياضيات', 'CE1', 'CE1_MATH', '0612345601', TRUE, TRUE),

-- CE2 Mathématiques
('teacher_CE2_MATH', 'math_ce2', 'Bennani', 'Fatima', 'fatima.bennani@tarl.ma', 'Mathématiques', 'الرياضيات', 'CE2', 'CE2_MATH', '0612345602', TRUE, TRUE),

-- CE3 Mathématiques
('teacher_CE3_MATH', 'math_ce3', 'Idrissi', 'Ahmed', 'ahmed.idrissi@tarl.ma', 'Mathématiques', 'الرياضيات', 'CE3', 'CE3_MATH', '0612345603', TRUE, TRUE),

-- CE4 Mathématiques
('teacher_CE4_MATH', 'math_ce4', 'Fassi', 'Zineb', 'zineb.fassi@tarl.ma', 'Mathématiques', 'الرياضيات', 'CE4', 'CE4_MATH', '0612345604', TRUE, TRUE),

-- CE5 Mathématiques
('teacher_CE5_MATH', 'math_ce5', 'Tazi', 'Youssef', 'youssef.tazi@tarl.ma', 'Mathématiques', 'الرياضيات', 'CE5', 'CE5_MATH', '0612345605', TRUE, TRUE),

-- CE6 Mathématiques
('teacher_CE6_MATH', 'math_ce6', 'Chraibi', 'Samira', 'samira.chraibi@tarl.ma', 'Mathématiques', 'الرياضيات', 'CE6', 'CE6_MATH', '0612345606', TRUE, TRUE);

-- =====================================================
-- ENSEIGNANTS DE FRANÇAIS (6)
-- =====================================================

INSERT INTO teachers (username, password, nom, prenom, email, matiere, matiere_ar, niveau, test_id, telephone, is_active, is_verified) VALUES

-- CE1 Français
('teacher_CE1_FR', 'francais_ce1', 'Benjelloun', 'Laila', 'laila.benjelloun@tarl.ma', 'Français', 'الفرنسية', 'CE1', 'CE1_FR', '0612345611', TRUE, TRUE),

-- CE2 Français
('teacher_CE2_FR', 'francais_ce2', 'Filali', 'Mohamed', 'mohamed.filali@tarl.ma', 'Français', 'الفرنسية', 'CE2', 'CE2_FR', '0612345612', TRUE, TRUE),

-- CE3 Français
('teacher_CE3_FR', 'francais_ce3', 'Berrada', 'Amina', 'amina.berrada@tarl.ma', 'Français', 'الفرنسية', 'CE3', 'CE3_FR', '0612345613', TRUE, TRUE),

-- CE4 Français
('teacher_CE4_FR', 'francais_ce4', 'Kettani', 'Omar', 'omar.kettani@tarl.ma', 'Français', 'الفرنسية', 'CE4', 'CE4_FR', '0612345614', TRUE, TRUE),

-- CE5 Français
('teacher_CE5_FR', 'francais_ce5', 'Tazi', 'Nadia', 'nadia.tazi@tarl.ma', 'Français', 'الفرنسية', 'CE5', 'CE5_FR', '0612345615', TRUE, TRUE),

-- CE6 Français
('teacher_CE6_FR', 'francais_ce6', 'Alaoui', 'Rachid', 'rachid.alaoui@tarl.ma', 'Français', 'الفرنسية', 'CE6', 'CE6_FR', '0612345616', TRUE, TRUE);

-- =====================================================
-- ENSEIGNANTS D'ARABE (6)
-- =====================================================

INSERT INTO teachers (username, password, nom, prenom, email, matiere, matiere_ar, niveau, test_id, telephone, is_active, is_verified) VALUES

-- CE1 Arabe
('teacher_CE1_AR', 'arabe_ce1', 'Sefiani', 'Khadija', 'khadija.sefiani@tarl.ma', 'Arabe', 'العربية', 'CE1', 'CE1_AR', '0612345621', TRUE, TRUE),

-- CE2 Arabe
('teacher_CE2_AR', 'arabe_ce2', 'Hamidi', 'Karim', 'karim.hamidi@tarl.ma', 'Arabe', 'العربية', 'CE2', 'CE2_AR', '0612345622', TRUE, TRUE),

-- CE3 Arabe
('teacher_CE3_AR', 'arabe_ce3', 'Zniber', 'Salma', 'salma.zniber@tarl.ma', 'Arabe', 'العربية', 'CE3', 'CE3_AR', '0612345623', TRUE, TRUE),

-- CE4 Arabe
('teacher_CE4_AR', 'arabe_ce4', 'Bennani', 'Said', 'said.bennani@tarl.ma', 'Arabe', 'العربية', 'CE4', 'CE4_AR', '0612345624', TRUE, TRUE),

-- CE5 Arabe
('teacher_CE5_AR', 'arabe_ce5', 'Fathi', 'Meriem', 'meriem.fathi@tarl.ma', 'Arabe', 'العربية', 'CE5', 'CE5_AR', '0612345625', TRUE, TRUE),

-- CE6 Arabe
('teacher_CE6_AR', 'arabe_ce6', 'Cherkaoui', 'Abdellah', 'abdellah.cherkaoui@tarl.ma', 'Arabe', 'العربية', 'CE6', 'CE6_AR', '0612345626', TRUE, TRUE);

-- =====================================================
-- Vérification de l'insertion
-- =====================================================

DO $$
DECLARE
    total_teachers INTEGER;
    math_teachers INTEGER;
    french_teachers INTEGER;
    arabic_teachers INTEGER;
BEGIN
    SELECT COUNT(*) INTO total_teachers FROM teachers;
    SELECT COUNT(*) INTO math_teachers FROM teachers WHERE matiere = 'Mathématiques';
    SELECT COUNT(*) INTO french_teachers FROM teachers WHERE matiere = 'Français';
    SELECT COUNT(*) INTO arabic_teachers FROM teachers WHERE matiere = 'Arabe';
    
    RAISE NOTICE '';
    RAISE NOTICE '╔════════════════════════════════════════════════════════╗';
    RAISE NOTICE '║          ✅ 18 ENSEIGNANTS CRÉÉS AVEC SUCCÈS          ║';
    RAISE NOTICE '╚════════════════════════════════════════════════════════╝';
    RAISE NOTICE '';
    RAISE NOTICE '📊 RÉSUMÉ DE L''INSERTION :';
    RAISE NOTICE '   • Total enseignants : % ', total_teachers;
    RAISE NOTICE '   • Mathématiques 🔢 : % enseignants', math_teachers;
    RAISE NOTICE '   • Français 📚      : % enseignants', french_teachers;
    RAISE NOTICE '   • Arabe 📖         : % enseignants', arabic_teachers;
    RAISE NOTICE '';
    RAISE NOTICE '🔑 IDENTIFIANTS DE CONNEXION :';
    RAISE NOTICE '   Format : teacher_[NIVEAU]_[MATIERE]';
    RAISE NOTICE '   Exemples :';
    RAISE NOTICE '     - teacher_CE1_MATH / math_ce1';
    RAISE NOTICE '     - teacher_CE2_FR / francais_ce2';
    RAISE NOTICE '     - teacher_CE3_AR / arabe_ce3';
    RAISE NOTICE '';
    RAISE NOTICE '📧 EMAILS :';
    RAISE NOTICE '   Format : prenom.nom@tarl.ma';
    RAISE NOTICE '';
    RAISE NOTICE '🎯 ASSIGNATIONS :';
    RAISE NOTICE '   Chaque enseignant → 1 matière + 1 niveau';
    RAISE NOTICE '';
END $$;

-- =====================================================
-- Afficher la liste complète des enseignants
-- =====================================================

SELECT 
    id,
    username,
    CONCAT(prenom, ' ', nom) as nom_complet,
    email,
    matiere,
    niveau,
    test_id,
    is_active
FROM teachers
ORDER BY matiere, niveau;

-- =====================================================
-- Créer un fichier récapitulatif pour les enseignants
-- =====================================================

\echo ''
\echo '╔════════════════════════════════════════════════════════════════════╗'
\echo '║                    LISTE DES 18 ENSEIGNANTS                        ║'
\echo '╚════════════════════════════════════════════════════════════════════╝'
\echo ''
\echo 'MATHÉMATIQUES (6 enseignants)'
\echo '--------------------------------------------------------------------'
\echo 'CE1 | Hassan Alami        | teacher_CE1_MATH | math_ce1'
\echo 'CE2 | Fatima Bennani      | teacher_CE2_MATH | math_ce2'
\echo 'CE3 | Ahmed Idrissi       | teacher_CE3_MATH | math_ce3'
\echo 'CE4 | Zineb Fassi         | teacher_CE4_MATH | math_ce4'
\echo 'CE5 | Youssef Tazi        | teacher_CE5_MATH | math_ce5'
\echo 'CE6 | Samira Chraibi      | teacher_CE6_MATH | math_ce6'
\echo ''
\echo 'FRANÇAIS (6 enseignants)'
\echo '--------------------------------------------------------------------'
\echo 'CE1 | Laila Benjelloun    | teacher_CE1_FR   | francais_ce1'
\echo 'CE2 | Mohamed Filali      | teacher_CE2_FR   | francais_ce2'
\echo 'CE3 | Amina Berrada       | teacher_CE3_FR   | francais_ce3'
\echo 'CE4 | Omar Kettani        | teacher_CE4_FR   | francais_ce4'
\echo 'CE5 | Nadia Tazi          | teacher_CE5_FR   | francais_ce5'
\echo 'CE6 | Rachid Alaoui       | teacher_CE6_FR   | francais_ce6'
\echo ''
\echo 'ARABE (6 enseignants)'
\echo '--------------------------------------------------------------------'
\echo 'CE1 | Khadija Sefiani     | teacher_CE1_AR   | arabe_ce1'
\echo 'CE2 | Karim Hamidi        | teacher_CE2_AR   | arabe_ce2'
\echo 'CE3 | Salma Zniber        | teacher_CE3_AR   | arabe_ce3'
\echo 'CE4 | Said Bennani        | teacher_CE4_AR   | arabe_ce4'
\echo 'CE5 | Meriem Fathi        | teacher_CE5_AR   | arabe_ce5'
\echo 'CE6 | Abdellah Cherkaoui  | teacher_CE6_AR   | arabe_ce6'
\echo ''
\echo '✅ Les enseignants peuvent maintenant se connecter et créer leurs tests !'
\echo ''

