-- =====================================================
-- Script d'ajout des 18 ENSEIGNANTS TARL - VERSION SIMPLIFIÉE
-- =====================================================

-- MATHÉMATIQUES
DO $$
DECLARE
    v_user_id BIGINT;
BEGIN
    -- 1. Salima Bougar
    INSERT INTO users (email, password, role, is_active) VALUES
    ('salima.bougar@tarl.ma', 'bougar2025!', 'TEACHER', true)
    ON CONFLICT (email) DO NOTHING;
    
    SELECT id INTO v_user_id FROM users WHERE email = 'salima.bougar@tarl.ma';
    INSERT INTO teachers (user_id, first_name, last_name, subject, phone, school, experience_years, status)
    VALUES (v_user_id, 'Salima', 'Bougar', 'Mathématiques', '0612345601', 'École TARL', 5, 'ACTIVE')
    ON CONFLICT DO NOTHING;

    -- 2. Rachid Mamoun
    INSERT INTO users (email, password, role, is_active) VALUES
    ('rachid.mamoun@tarl.ma', 'mamoun2025!', 'TEACHER', true)
    ON CONFLICT (email) DO NOTHING;
    
    SELECT id INTO v_user_id FROM users WHERE email = 'rachid.mamoun@tarl.ma';
    INSERT INTO teachers (user_id, first_name, last_name, subject, phone, school, experience_years, status)
    VALUES (v_user_id, 'Rachid', 'Mamoun', 'Mathématiques', '0612345602', 'École TARL', 7, 'ACTIVE')
    ON CONFLICT DO NOTHING;

    -- 3. Lamia Dreoua
    INSERT INTO users (email, password, role, is_active) VALUES
    ('lamia.dreoua@tarl.ma', 'dreoua2025!', 'TEACHER', true)
    ON CONFLICT (email) DO NOTHING;
    
    SELECT id INTO v_user_id FROM users WHERE email = 'lamia.dreoua@tarl.ma';
    INSERT INTO teachers (user_id, first_name, last_name, subject, phone, school, experience_years, status)
    VALUES (v_user_id, 'Lamia', 'Dreoua', 'Mathématiques', '0612345603', 'École TARL', 6, 'ACTIVE')
    ON CONFLICT DO NOTHING;

    -- 4. Rabia Belahcen
    INSERT INTO users (email, password, role, is_active) VALUES
    ('rabia.belahcen@tarl.ma', 'belahcen2025!', 'TEACHER', true)
    ON CONFLICT (email) DO NOTHING;
    
    SELECT id INTO v_user_id FROM users WHERE email = 'rabia.belahcen@tarl.ma';
    INSERT INTO teachers (user_id, first_name, last_name, subject, phone, school, experience_years, status)
    VALUES (v_user_id, 'Rabia', 'Belahcen', 'Mathématiques', '0612345604', 'École TARL', 8, 'ACTIVE')
    ON CONFLICT DO NOTHING;

    -- 5. Jalal Harouch
    INSERT INTO users (email, password, role, is_active) VALUES
    ('jalal.harouch@tarl.ma', 'harouch2025!', 'TEACHER', true)
    ON CONFLICT (email) DO NOTHING;
    
    SELECT id INTO v_user_id FROM users WHERE email = 'jalal.harouch@tarl.ma';
    INSERT INTO teachers (user_id, first_name, last_name, subject, phone, school, experience_years, status)
    VALUES (v_user_id, 'Jalal', 'Harouch', 'Mathématiques', '0612345605', 'École TARL', 9, 'ACTIVE')
    ON CONFLICT DO NOTHING;

    -- 6. Fatima Zahra Zouine
    INSERT INTO users (email, password, role, is_active) VALUES
    ('fatimazahra.zouine@tarl.ma', 'zouine2025!', 'TEACHER', true)
    ON CONFLICT (email) DO NOTHING;
    
    SELECT id INTO v_user_id FROM users WHERE email = 'fatimazahra.zouine@tarl.ma';
    INSERT INTO teachers (user_id, first_name, last_name, subject, phone, school, experience_years, status)
    VALUES (v_user_id, 'Fatima Zahra', 'Zouine', 'Mathématiques', '0612345606', 'École TARL', 10, 'ACTIVE')
    ON CONFLICT DO NOTHING;

    -- FRANÇAIS
    -- 1. Jalila Dib
    INSERT INTO users (email, password, role, is_active) VALUES
    ('jalila.dib@tarl.ma', 'dib2025!', 'TEACHER', true)
    ON CONFLICT (email) DO NOTHING;
    
    SELECT id INTO v_user_id FROM users WHERE email = 'jalila.dib@tarl.ma';
    INSERT INTO teachers (user_id, first_name, last_name, subject, phone, school, experience_years, status)
    VALUES (v_user_id, 'Jalila', 'Dib', 'Français', '0612345611', 'École TARL', 6, 'ACTIVE')
    ON CONFLICT DO NOTHING;

    -- 2. Azzedine Alaoui
    INSERT INTO users (email, password, role, is_active) VALUES
    ('azzedine.alaoui@tarl.ma', 'alaoui2025!', 'TEACHER', true)
    ON CONFLICT (email) DO NOTHING;
    
    SELECT id INTO v_user_id FROM users WHERE email = 'azzedine.alaoui@tarl.ma';
    INSERT INTO teachers (user_id, first_name, last_name, subject, phone, school, experience_years, status)
    VALUES (v_user_id, 'Azzedine', 'Alaoui', 'Français', '0612345612', 'École TARL', 7, 'ACTIVE')
    ON CONFLICT DO NOTHING;

    -- 3. Imane Mssili
    INSERT INTO users (email, password, role, is_active) VALUES
    ('imane.mssili@tarl.ma', 'mssili2025!', 'TEACHER', true)
    ON CONFLICT (email) DO NOTHING;
    
    SELECT id INTO v_user_id FROM users WHERE email = 'imane.mssili@tarl.ma';
    INSERT INTO teachers (user_id, first_name, last_name, subject, phone, school, experience_years, status)
    VALUES (v_user_id, 'Imane', 'Mssili', 'Français', '0612345613', 'École TARL', 5, 'ACTIVE')
    ON CONFLICT DO NOTHING;

    -- 4. Karima Benkirane
    INSERT INTO users (email, password, role, is_active) VALUES
    ('karima.benkirane@tarl.ma', 'benkirane2025!', 'TEACHER', true)
    ON CONFLICT (email) DO NOTHING;
    
    SELECT id INTO v_user_id FROM users WHERE email = 'karima.benkirane@tarl.ma';
    INSERT INTO teachers (user_id, first_name, last_name, subject, phone, school, experience_years, status)
    VALUES (v_user_id, 'Karima', 'Benkirane', 'Français', '0612345614', 'École TARL', 8, 'ACTIVE')
    ON CONFLICT DO NOTHING;

    -- 5. Hassan Mounir
    INSERT INTO users (email, password, role, is_active) VALUES
    ('hassan.mounir@tarl.ma', 'mounir2025!', 'TEACHER', true)
    ON CONFLICT (email) DO NOTHING;
    
    SELECT id INTO v_user_id FROM users WHERE email = 'hassan.mounir@tarl.ma';
    INSERT INTO teachers (user_id, first_name, last_name, subject, phone, school, experience_years, status)
    VALUES (v_user_id, 'Hassan', 'Mounir', 'Français', '0612345615', 'École TARL', 9, 'ACTIVE')
    ON CONFLICT DO NOTHING;

    -- 6. Nawal Zakaria
    INSERT INTO users (email, password, role, is_active) VALUES
    ('nawal.zakaria@tarl.ma', 'zakaria2025!', 'TEACHER', true)
    ON CONFLICT (email) DO NOTHING;
    
    SELECT id INTO v_user_id FROM users WHERE email = 'nawal.zakaria@tarl.ma';
    INSERT INTO teachers (user_id, first_name, last_name, subject, phone, school, experience_years, status)
    VALUES (v_user_id, 'Nawal', 'Zakaria', 'Français', '0612345616', 'École TARL', 10, 'ACTIVE')
    ON CONFLICT DO NOTHING;

    -- ARABE
    -- 1. Meryem Tahiri
    INSERT INTO users (email, password, role, is_active) VALUES
    ('meryem.tahiri@tarl.ma', 'tahiri2025!', 'TEACHER', true)
    ON CONFLICT (email) DO NOTHING;
    
    SELECT id INTO v_user_id FROM users WHERE email = 'meryem.tahiri@tarl.ma';
    INSERT INTO teachers (user_id, first_name, last_name, subject, phone, school, experience_years, status)
    VALUES (v_user_id, 'Meryem', 'Tahiri', 'Arabe', '0612345621', 'École TARL', 7, 'ACTIVE')
    ON CONFLICT DO NOTHING;

    -- 2. Abdelilah Rami
    INSERT INTO users (email, password, role, is_active) VALUES
    ('abdelilah.rami@tarl.ma', 'rami2025!', 'TEACHER', true)
    ON CONFLICT (email) DO NOTHING;
    
    SELECT id INTO v_user_id FROM users WHERE email = 'abdelilah.rami@tarl.ma';
    INSERT INTO teachers (user_id, first_name, last_name, subject, phone, school, experience_years, status)
    VALUES (v_user_id, 'Abdelilah', 'Rami', 'Arabe', '0612345622', 'École TARL', 8, 'ACTIVE')
    ON CONFLICT DO NOTHING;

    -- 3. Khadija Bennani
    INSERT INTO users (email, password, role, is_active) VALUES
    ('khadija.bennani@tarl.ma', 'bennani2025!', 'TEACHER', true)
    ON CONFLICT (email) DO NOTHING;
    
    SELECT id INTO v_user_id FROM users WHERE email = 'khadija.bennani@tarl.ma';
    INSERT INTO teachers (user_id, first_name, last_name, subject, phone, school, experience_years, status)
    VALUES (v_user_id, 'Khadija', 'Bennani', 'Arabe', '0612345623', 'École TARL', 6, 'ACTIVE')
    ON CONFLICT DO NOTHING;

    -- 4. Youssef Kadiri
    INSERT INTO users (email, password, role, is_active) VALUES
    ('youssef.kadiri@tarl.ma', 'kadiri2025!', 'TEACHER', true)
    ON CONFLICT (email) DO NOTHING;
    
    SELECT id INTO v_user_id FROM users WHERE email = 'youssef.kadiri@tarl.ma';
    INSERT INTO teachers (user_id, first_name, last_name, subject, phone, school, experience_years, status)
    VALUES (v_user_id, 'Youssef', 'Kadiri', 'Arabe', '0612345624', 'École TARL', 9, 'ACTIVE')
    ON CONFLICT DO NOTHING;

    -- 5. Leila Squalli
    INSERT INTO users (email, password, role, is_active) VALUES
    ('leila.squalli@tarl.ma', 'squalli2025!', 'TEACHER', true)
    ON CONFLICT (email) DO NOTHING;
    
    SELECT id INTO v_user_id FROM users WHERE email = 'leila.squalli@tarl.ma';
    INSERT INTO teachers (user_id, first_name, last_name, subject, phone, school, experience_years, status)
    VALUES (v_user_id, 'Leila', 'Squalli', 'Arabe', '0612345625', 'École TARL', 10, 'ACTIVE')
    ON CONFLICT DO NOTHING;

    -- 6. Omar Cherkaoui
    INSERT INTO users (email, password, role, is_active) VALUES
    ('omar.cherkaoui@tarl.ma', 'cherkaoui2025!', 'TEACHER', true)
    ON CONFLICT (email) DO NOTHING;
    
    SELECT id INTO v_user_id FROM users WHERE email = 'omar.cherkaoui@tarl.ma';
    INSERT INTO teachers (user_id, first_name, last_name, subject, phone, school, experience_years, status)
    VALUES (v_user_id, 'Omar', 'Cherkaoui', 'Arabe', '0612345626', 'École TARL', 11, 'ACTIVE')
    ON CONFLICT DO NOTHING;
END $$;

-- Afficher le résumé
SELECT 'Total Enseignants' as info, COUNT(*) as count FROM teachers;
SELECT subject, COUNT(*) as count FROM teachers GROUP BY subject ORDER BY subject;

