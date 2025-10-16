-- =====================================================
-- Script d'insertion des 18 VRAIS ENSEIGNANTS H5P
-- Plateforme TARL - NOMS RÉELS
-- =====================================================

-- ATTENTION : Ce script supprime les anciens enseignants et insère les vrais !
-- Format du mot de passe : matiere_niveau (ex: math_ce1)

-- Supprimer les anciens enseignants (si existants)
TRUNCATE TABLE teacher_h5p_tests CASCADE;
TRUNCATE TABLE teachers CASCADE;

-- =====================================================
-- MATHÉMATIQUES (6 enseignants)
-- =====================================================

INSERT INTO teachers (username, password, nom, prenom, email, matiere, matiere_ar, niveau, test_id, telephone, is_active, is_verified) VALUES

-- 1. Salima Bougar - CE1 Mathématiques
('teacher_CE1_MATH', 'math_ce1', 'Bougar', 'Salima', 'salima.bougar@tarl.ma', 'Mathématiques', 'الرياضيات', 'CE1', 'CE1_MATH', '0612345601', TRUE, TRUE),

-- 2. Rachid Mamoun - CE2 Mathématiques
('teacher_CE2_MATH', 'math_ce2', 'Mamoun', 'Rachid', 'rachid.mamoun@tarl.ma', 'Mathématiques', 'الرياضيات', 'CE2', 'CE2_MATH', '0612345602', TRUE, TRUE),

-- 3. Lamia Dreoua - CE3 Mathématiques
('teacher_CE3_MATH', 'math_ce3', 'Dreoua', 'Lamia', 'lamia.dreoua@tarl.ma', 'Mathématiques', 'الرياضيات', 'CE3', 'CE3_MATH', '0612345603', TRUE, TRUE),

-- 4. Rabia Belahcen - CE4 Mathématiques
('teacher_CE4_MATH', 'math_ce4', 'Belahcen', 'Rabia', 'rabia.belahcen@tarl.ma', 'Mathématiques', 'الرياضيات', 'CE4', 'CE4_MATH', '0612345604', TRUE, TRUE),

-- 5. Jalal Harouch - CE5 Mathématiques
('teacher_CE5_MATH', 'math_ce5', 'Harouch', 'Jalal', 'jalal.harouch@tarl.ma', 'Mathématiques', 'الرياضيات', 'CE5', 'CE5_MATH', '0612345605', TRUE, TRUE),

-- 6. Fatima Zahra Zouine - CE6 Mathématiques
('teacher_CE6_MATH', 'math_ce6', 'Zouine', 'Fatima Zahra', 'fatimazahra.zouine@tarl.ma', 'Mathématiques', 'الرياضيات', 'CE6', 'CE6_MATH', '0612345606', TRUE, TRUE);

-- =====================================================
-- FRANÇAIS (6 enseignants)
-- =====================================================

INSERT INTO teachers (username, password, nom, prenom, email, matiere, matiere_ar, niveau, test_id, telephone, is_active, is_verified) VALUES

-- 1. Jalila Dib - CE1 Français
('teacher_CE1_FR', 'francais_ce1', 'Dib', 'Jalila', 'jalila.dib@tarl.ma', 'Français', 'الفرنسية', 'CE1', 'CE1_FR', '0612345611', TRUE, TRUE),

-- 2. Azzedine Alaoui - CE2 Français
('teacher_CE2_FR', 'francais_ce2', 'Alaoui', 'Azzedine', 'azzedine.alaoui@tarl.ma', 'Français', 'الفرنسية', 'CE2', 'CE2_FR', '0612345612', TRUE, TRUE),

-- 3. Imane Mssili - CE3 Français
('teacher_CE3_FR', 'francais_ce3', 'Mssili', 'Imane', 'imane.mssili@tarl.ma', 'Français', 'الفرنسية', 'CE3', 'CE3_FR', '0612345613', TRUE, TRUE),

-- 4. Hajiba Meliani - CE4 Français
('teacher_CE4_FR', 'francais_ce4', 'Meliani', 'Hajiba', 'hajiba.meliani@tarl.ma', 'Français', 'الفرنسية', 'CE4', 'CE4_FR', '0612345614', TRUE, TRUE),

-- 5. Hanane Lotfy - CE5 Français
('teacher_CE5_FR', 'francais_ce5', 'Lotfy', 'Hanane', 'hanane.lotfy@tarl.ma', 'Français', 'الفرنسية', 'CE5', 'CE5_FR', '0612345615', TRUE, TRUE),

-- 6. Fatima Zahra Elmasmari - CE6 Français
('teacher_CE6_FR', 'francais_ce6', 'Elmasmari', 'Fatima Zahra', 'fatimazahra.elmasmari@tarl.ma', 'Français', 'الفرنسية', 'CE6', 'CE6_FR', '0612345616', TRUE, TRUE);

-- =====================================================
-- ARABE (6 enseignants)
-- =====================================================

INSERT INTO teachers (username, password, nom, prenom, email, matiere, matiere_ar, niveau, test_id, telephone, is_active, is_verified) VALUES

-- 1. Abdelali Affane - CE1 Arabe
('teacher_CE1_AR', 'arabe_ce1', 'Affane', 'Abdelali', 'abdelali.affane@tarl.ma', 'Arabe', 'العربية', 'CE1', 'CE1_AR', '0612345621', TRUE, TRUE),

-- 2. Woroud Bouharas - CE2 Arabe
('teacher_CE2_AR', 'arabe_ce2', 'Bouharas', 'Woroud', 'woroud.bouharas@tarl.ma', 'Arabe', 'العربية', 'CE2', 'CE2_AR', '0612345622', TRUE, TRUE),

-- 3. Hanane Bouzid - CE3 Arabe
('teacher_CE3_AR', 'arabe_ce3', 'Bouzid', 'Hanane', 'hanane.bouzid@tarl.ma', 'Arabe', 'العربية', 'CE3', 'CE3_AR', '0612345623', TRUE, TRUE),

-- 4. Hanane Mani - CE4 Arabe
('teacher_CE4_AR', 'arabe_ce4', 'Mani', 'Hanane', 'hanane.mani@tarl.ma', 'Arabe', 'العربية', 'CE4', 'CE4_AR', '0612345624', TRUE, TRUE),

-- 5. Ahmad Qali - CE5 Arabe
('teacher_CE5_AR', 'arabe_ce5', 'Qali', 'Ahmad', 'ahmad.qali@tarl.ma', 'Arabe', 'العربية', 'CE5', 'CE5_AR', '0612345625', TRUE, TRUE),

-- 6. Hassane Errahchidi - CE6 Arabe
('teacher_CE6_AR', 'arabe_ce6', 'Errahchidi', 'Hassane', 'hassane.errahchidi@tarl.ma', 'Arabe', 'العربية', 'CE6', 'CE6_AR', '0612345626', TRUE, TRUE);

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
    RAISE NOTICE '║      ✅ 18 VRAIS ENSEIGNANTS CRÉÉS AVEC SUCCÈS        ║';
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
END $$;

-- =====================================================
-- Afficher la liste complète des VRAIS enseignants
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
-- Affichage formaté pour copie
-- =====================================================

\echo ''
\echo '╔════════════════════════════════════════════════════════════════════╗'
\echo '║              LISTE DES 18 VRAIS ENSEIGNANTS TARL                   ║'
\echo '╚════════════════════════════════════════════════════════════════════╝'
\echo ''
\echo 'MATHÉMATIQUES (6 enseignants)'
\echo '--------------------------------------------------------------------'
\echo 'CE1 | Salima Bougar           | teacher_CE1_MATH | math_ce1'
\echo 'CE2 | Rachid Mamoun           | teacher_CE2_MATH | math_ce2'
\echo 'CE3 | Lamia Dreoua            | teacher_CE3_MATH | math_ce3'
\echo 'CE4 | Rabia Belahcen          | teacher_CE4_MATH | math_ce4'
\echo 'CE5 | Jalal Harouch           | teacher_CE5_MATH | math_ce5'
\echo 'CE6 | Fatima Zahra Zouine     | teacher_CE6_MATH | math_ce6'
\echo ''
\echo 'FRANÇAIS (6 enseignants)'
\echo '--------------------------------------------------------------------'
\echo 'CE1 | Jalila Dib              | teacher_CE1_FR   | francais_ce1'
\echo 'CE2 | Azzedine Alaoui         | teacher_CE2_FR   | francais_ce2'
\echo 'CE3 | Imane Mssili            | teacher_CE3_FR   | francais_ce3'
\echo 'CE4 | Hajiba Meliani          | teacher_CE4_FR   | francais_ce4'
\echo 'CE5 | Hanane Lotfy            | teacher_CE5_FR   | francais_ce5'
\echo 'CE6 | Fatima Zahra Elmasmari  | teacher_CE6_FR   | francais_ce6'
\echo ''
\echo 'ARABE (6 enseignants)'
\echo '--------------------------------------------------------------------'
\echo 'CE1 | Abdelali Affane         | teacher_CE1_AR   | arabe_ce1'
\echo 'CE2 | Woroud Bouharas         | teacher_CE2_AR   | arabe_ce2'
\echo 'CE3 | Hanane Bouzid           | teacher_CE3_AR   | arabe_ce3'
\echo 'CE4 | Hanane Mani             | teacher_CE4_AR   | arabe_ce4'
\echo 'CE5 | Ahmad Qali              | teacher_CE5_AR   | arabe_ce5'
\echo 'CE6 | Hassane Errahchidi      | teacher_CE6_AR   | arabe_ce6'
\echo ''
\echo '✅ Les vrais enseignants peuvent maintenant se connecter !'
\echo '📧 Format email : prenom.nom@tarl.ma'
\echo ''

