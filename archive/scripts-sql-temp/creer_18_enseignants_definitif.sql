-- Creation definitive des 18 enseignants
-- Version simple et directe

-- Creer les utilisateurs
DO $$
DECLARE
    v_user_id BIGINT;
BEGIN
    -- CE1 - Maths
    IF NOT EXISTS (SELECT 1 FROM users WHERE email = 'rachid.ghallab@tarl.ma') THEN
        INSERT INTO users (email, password, role, is_active) 
        VALUES ('rachid.ghallab@tarl.ma', 'ghallab2025!', 'TEACHER', true)
        RETURNING id INTO v_user_id;
        INSERT INTO teachers (user_id, first_name, last_name, subject, grade_level, school, status)
        VALUES (v_user_id, 'Rachid', 'Ghallab', 'Mathematiques', 'CE1', 'Ecole TARL', 'ACTIVE');
    END IF;

    -- CE1 - Francais
    IF NOT EXISTS (SELECT 1 FROM users WHERE email = 'loubna.mansouri@tarl.ma') THEN
        INSERT INTO users (email, password, role, is_active) 
        VALUES ('loubna.mansouri@tarl.ma', 'mansouri2025!', 'TEACHER', true)
        RETURNING id INTO v_user_id;
        INSERT INTO teachers (user_id, first_name, last_name, subject, grade_level, school, status)
        VALUES (v_user_id, 'Loubna', 'Mansouri', 'Francais', 'CE1', 'Ecole TARL', 'ACTIVE');
    END IF;

    -- CE1 - Arabe
    IF NOT EXISTS (SELECT 1 FROM users WHERE email = 'hanane.mani@tarl.ma') THEN
        INSERT INTO users (email, password, role, is_active) 
        VALUES ('hanane.mani@tarl.ma', 'mani2025!', 'TEACHER', true)
        RETURNING id INTO v_user_id;
        INSERT INTO teachers (user_id, first_name, last_name, subject, grade_level, school, status)
        VALUES (v_user_id, 'Hanane', 'Mani', 'Arabe', 'CE1', 'Ecole TARL', 'ACTIVE');
    END IF;

    -- CE2 - Maths
    IF NOT EXISTS (SELECT 1 FROM users WHERE email = 'rachid.mamoun@tarl.ma') THEN
        INSERT INTO users (email, password, role, is_active) 
        VALUES ('rachid.mamoun@tarl.ma', 'mamoun2025!', 'TEACHER', true)
        RETURNING id INTO v_user_id;
        INSERT INTO teachers (user_id, first_name, last_name, subject, grade_level, school, status)
        VALUES (v_user_id, 'Rachid', 'Mamoun', 'Mathematiques', 'CE2', 'Ecole TARL', 'ACTIVE');
    END IF;

    -- CE2 - Francais
    IF NOT EXISTS (SELECT 1 FROM users WHERE email = 'imane.loghzal@tarl.ma') THEN
        INSERT INTO users (email, password, role, is_active) 
        VALUES ('imane.loghzal@tarl.ma', 'loghzal2025!', 'TEACHER', true)
        RETURNING id INTO v_user_id;
        INSERT INTO teachers (user_id, first_name, last_name, subject, grade_level, school, status)
        VALUES (v_user_id, 'Imane', 'Loghzal', 'Francais', 'CE2', 'Ecole TARL', 'ACTIVE');
    END IF;

    -- CE2 - Arabe
    IF NOT EXISTS (SELECT 1 FROM users WHERE email = 'nadia.hanim@tarl.ma') THEN
        INSERT INTO users (email, password, role, is_active) 
        VALUES ('nadia.hanim@tarl.ma', 'hanim2025!', 'TEACHER', true)
        RETURNING id INTO v_user_id;
        INSERT INTO teachers (user_id, first_name, last_name, subject, grade_level, school, status)
        VALUES (v_user_id, 'Nadia', 'Hanim', 'Arabe', 'CE2', 'Ecole TARL', 'ACTIVE');
    END IF;

    -- CE3 - Maths
    IF NOT EXISTS (SELECT 1 FROM users WHERE email = 'lamia.dreoua@tarl.ma') THEN
        INSERT INTO users (email, password, role, is_active) 
        VALUES ('lamia.dreoua@tarl.ma', 'dreoua2025!', 'TEACHER', true)
        RETURNING id INTO v_user_id;
        INSERT INTO teachers (user_id, first_name, last_name, subject, grade_level, school, status)
        VALUES (v_user_id, 'Lamia', 'Dreoua', 'Mathematiques', 'CE3', 'Ecole TARL', 'ACTIVE');
    END IF;

    -- CE3 - Francais
    IF NOT EXISTS (SELECT 1 FROM users WHERE email = 'imane.elaissaoui@tarl.ma') THEN
        INSERT INTO users (email, password, role, is_active) 
        VALUES ('imane.elaissaoui@tarl.ma', 'elaissaoui2025!', 'TEACHER', true)
        RETURNING id INTO v_user_id;
        INSERT INTO teachers (user_id, first_name, last_name, subject, grade_level, school, status)
        VALUES (v_user_id, 'Imane', 'Elaissaoui', 'Francais', 'CE3', 'Ecole TARL', 'ACTIVE');
    END IF;

    -- CE3 - Arabe
    IF NOT EXISTS (SELECT 1 FROM users WHERE email = 'hanane.bouzaid@tarl.ma') THEN
        INSERT INTO users (email, password, role, is_active) 
        VALUES ('hanane.bouzaid@tarl.ma', 'bouzaid2025!', 'TEACHER', true)
        RETURNING id INTO v_user_id;
        INSERT INTO teachers (user_id, first_name, last_name, subject, grade_level, school, status)
        VALUES (v_user_id, 'Hanane', 'Bouzaid', 'Arabe', 'CE3', 'Ecole TARL', 'ACTIVE');
    END IF;

    -- CE4 - Maths
    IF NOT EXISTS (SELECT 1 FROM users WHERE email = 'rabia.belahcen@tarl.ma') THEN
        INSERT INTO users (email, password, role, is_active) 
        VALUES ('rabia.belahcen@tarl.ma', 'belahcen2025!', 'TEACHER', true)
        RETURNING id INTO v_user_id;
        INSERT INTO teachers (user_id, first_name, last_name, subject, grade_level, school, status)
        VALUES (v_user_id, 'Rabia', 'Belahcen', 'Mathematiques', 'CE4', 'Ecole TARL', 'ACTIVE');
    END IF;

    -- CE4 - Francais
    IF NOT EXISTS (SELECT 1 FROM users WHERE email = 'hajiba.meliani@tarl.ma') THEN
        INSERT INTO users (email, password, role, is_active) 
        VALUES ('hajiba.meliani@tarl.ma', 'meliani2025!', 'TEACHER', true)
        RETURNING id INTO v_user_id;
        INSERT INTO teachers (user_id, first_name, last_name, subject, grade_level, school, status)
        VALUES (v_user_id, 'Hajiba', 'Meliani', 'Francais', 'CE4', 'Ecole TARL', 'ACTIVE');
    END IF;

    -- CE4 - Arabe
    IF NOT EXISTS (SELECT 1 FROM users WHERE email = 'mohammed.chahidi@tarl.ma') THEN
        INSERT INTO users (email, password, role, is_active) 
        VALUES ('mohammed.chahidi@tarl.ma', 'chahidi2025!', 'TEACHER', true)
        RETURNING id INTO v_user_id;
        INSERT INTO teachers (user_id, first_name, last_name, subject, grade_level, school, status)
        VALUES (v_user_id, 'Mohammed', 'Chahidi', 'Arabe', 'CE4', 'Ecole TARL', 'ACTIVE');
    END IF;

    -- CE5 - Maths
    IF NOT EXISTS (SELECT 1 FROM users WHERE email = 'jalal.harouch@tarl.ma') THEN
        INSERT INTO users (email, password, role, is_active) 
        VALUES ('jalal.harouch@tarl.ma', 'harouch2025!', 'TEACHER', true)
        RETURNING id INTO v_user_id;
        INSERT INTO teachers (user_id, first_name, last_name, subject, grade_level, school, status)
        VALUES (v_user_id, 'Jalal', 'Harouch', 'Mathematiques', 'CE5', 'Ecole TARL', 'ACTIVE');
    END IF;

    -- CE5 - Francais
    IF NOT EXISTS (SELECT 1 FROM users WHERE email = 'jalila.dib@tarl.ma') THEN
        INSERT INTO users (email, password, role, is_active) 
        VALUES ('jalila.dib@tarl.ma', 'dib2025!', 'TEACHER', true)
        RETURNING id INTO v_user_id;
        INSERT INTO teachers (user_id, first_name, last_name, subject, grade_level, school, status)
        VALUES (v_user_id, 'Jalila', 'Dib', 'Francais', 'CE5', 'Ecole TARL', 'ACTIVE');
    END IF;

    -- CE5 - Arabe
    IF NOT EXISTS (SELECT 1 FROM users WHERE email = 'abdelali.affane@tarl.ma') THEN
        INSERT INTO users (email, password, role, is_active) 
        VALUES ('abdelali.affane@tarl.ma', 'affane2025!', 'TEACHER', true)
        RETURNING id INTO v_user_id;
        INSERT INTO teachers (user_id, first_name, last_name, subject, grade_level, school, status)
        VALUES (v_user_id, 'Abdelali', 'Affane', 'Arabe', 'CE5', 'Ecole TARL', 'ACTIVE');
    END IF;

    -- CE6 - Francais
    IF NOT EXISTS (SELECT 1 FROM users WHERE email = 'oumaima.eljaouhari@tarl.ma') THEN
        INSERT INTO users (email, password, role, is_active) 
        VALUES ('oumaima.eljaouhari@tarl.ma', 'eljaouhari2025!', 'TEACHER', true)
        RETURNING id INTO v_user_id;
        INSERT INTO teachers (user_id, first_name, last_name, subject, grade_level, school, status)
        VALUES (v_user_id, 'Oumaima', 'Eljaouhari', 'Francais', 'CE6', 'Ecole TARL', 'ACTIVE');
    END IF;

    -- CE6 - Arabe
    IF NOT EXISTS (SELECT 1 FROM users WHERE email = 'hassane.errachidi@tarl.ma') THEN
        INSERT INTO users (email, password, role, is_active) 
        VALUES ('hassane.errachidi@tarl.ma', 'errachidi2025!', 'TEACHER', true)
        RETURNING id INTO v_user_id;
        INSERT INTO teachers (user_id, first_name, last_name, subject, grade_level, school, status)
        VALUES (v_user_id, 'Hassane', 'Errachidi', 'Arabe', 'CE6', 'Ecole TARL', 'ACTIVE');
    END IF;

    -- Verifier Salima Bougar
    IF EXISTS (SELECT 1 FROM users WHERE email = 'salima.bougar@tarl.ma') AND 
       NOT EXISTS (SELECT 1 FROM teachers t JOIN users u ON t.user_id = u.id WHERE u.email = 'salima.bougar@tarl.ma' AND t.grade_level = 'CE6') THEN
        SELECT id INTO v_user_id FROM users WHERE email = 'salima.bougar@tarl.ma';
        UPDATE teachers SET grade_level = 'CE6', subject = 'Mathematiques' WHERE user_id = v_user_id;
    END IF;

END $$;

-- Mettre a jour les equipes
DELETE FROM level_teams;

INSERT INTO level_teams (level, math_teacher_id, french_teacher_id, arabic_teacher_id)
SELECT 
    'CE1',
    (SELECT id FROM teachers WHERE grade_level='CE1' AND subject='Mathematiques' LIMIT 1),
    (SELECT id FROM teachers WHERE grade_level='CE1' AND subject='Francais' LIMIT 1),
    (SELECT id FROM teachers WHERE grade_level='CE1' AND subject='Arabe' LIMIT 1)
UNION ALL SELECT 
    'CE2',
    (SELECT id FROM teachers WHERE grade_level='CE2' AND subject='Mathematiques' LIMIT 1),
    (SELECT id FROM teachers WHERE grade_level='CE2' AND subject='Francais' LIMIT 1),
    (SELECT id FROM teachers WHERE grade_level='CE2' AND subject='Arabe' LIMIT 1)
UNION ALL SELECT 
    'CE3',
    (SELECT id FROM teachers WHERE grade_level='CE3' AND subject='Mathematiques' LIMIT 1),
    (SELECT id FROM teachers WHERE grade_level='CE3' AND subject='Francais' LIMIT 1),
    (SELECT id FROM teachers WHERE grade_level='CE3' AND subject='Arabe' LIMIT 1)
UNION ALL SELECT 
    'CE4',
    (SELECT id FROM teachers WHERE grade_level='CE4' AND subject='Mathematiques' LIMIT 1),
    (SELECT id FROM teachers WHERE grade_level='CE4' AND subject='Francais' LIMIT 1),
    (SELECT id FROM teachers WHERE grade_level='CE4' AND subject='Arabe' LIMIT 1)
UNION ALL SELECT 
    'CE5',
    (SELECT id FROM teachers WHERE grade_level='CE5' AND subject='Mathematiques' LIMIT 1),
    (SELECT id FROM teachers WHERE grade_level='CE5' AND subject='Francais' LIMIT 1),
    (SELECT id FROM teachers WHERE grade_level='CE5' AND subject='Arabe' LIMIT 1)
UNION ALL SELECT 
    'CE6',
    (SELECT id FROM teachers WHERE grade_level='CE6' AND subject='Mathematiques' LIMIT 1),
    (SELECT id FROM teachers WHERE grade_level='CE6' AND subject='Francais' LIMIT 1),
    (SELECT id FROM teachers WHERE grade_level='CE6' AND subject='Arabe' LIMIT 1);

-- Afficher le resultat
SELECT COUNT(*) as total_enseignants FROM teachers WHERE grade_level IS NOT NULL;

SELECT 
    lt.level,
    tm.first_name || ' ' || tm.last_name as prof_maths,
    tf.first_name || ' ' || tf.last_name as prof_francais,
    ta.first_name || ' ' || ta.last_name as prof_arabe
FROM level_teams lt
LEFT JOIN teachers tm ON lt.math_teacher_id = tm.id
LEFT JOIN teachers tf ON lt.french_teacher_id = tf.id
LEFT JOIN teachers ta ON lt.arabic_teacher_id = ta.id
ORDER BY lt.level;

