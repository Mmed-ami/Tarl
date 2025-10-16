-- =====================================================
-- Script d'ajout des 18 ENSEIGNANTS TARL
-- Compatible avec la structure actuelle (users + teachers)
-- =====================================================

-- =====================================================
-- MATHÉMATIQUES (6 enseignants)
-- =====================================================

-- 1. Salima Bougar - CE1 Mathématiques
INSERT INTO users (email, password, role, is_active) VALUES
('salima.bougar@tarl.ma', 'bougar2025!', 'TEACHER', true)
ON CONFLICT (email) DO NOTHING;

INSERT INTO teachers (user_id, first_name, last_name, subject, phone, school, experience_years, status)
SELECT id, 'Salima', 'Bougar', 'Mathématiques', '0612345601', 'École TARL', 5, 'ACTIVE'
FROM users WHERE email = 'salima.bougar@tarl.ma'
AND NOT EXISTS (SELECT 1 FROM teachers WHERE user_id = (SELECT id FROM users WHERE email = 'salima.bougar@tarl.ma'));

-- 2. Rachid Mamoun - CE2 Mathématiques
INSERT INTO users (email, password, role, is_active) VALUES
('rachid.mamoun@tarl.ma', 'mamoun2025!', 'TEACHER', true)
ON CONFLICT (email) DO NOTHING;

INSERT INTO teachers (user_id, first_name, last_name, subject, phone, school, experience_years, status)
SELECT id, 'Rachid', 'Mamoun', 'Mathématiques', '0612345602', 'École TARL', 7, 'ACTIVE'
FROM users WHERE email = 'rachid.mamoun@tarl.ma'

-- 3. Lamia Dreoua - CE3 Mathématiques
INSERT INTO users (email, password, role, is_active) VALUES
('lamia.dreoua@tarl.ma', 'dreoua2025!', 'TEACHER', true)
ON CONFLICT (email) DO NOTHING;

INSERT INTO teachers (user_id, first_name, last_name, subject, phone, school, experience_years, status)
SELECT id, 'Lamia', 'Dreoua', 'Mathématiques', '0612345603', 'École TARL', 6, 'ACTIVE'
FROM users WHERE email = 'lamia.dreoua@tarl.ma'

-- 4. Rabia Belahcen - CE4 Mathématiques
INSERT INTO users (email, password, role, is_active) VALUES
('rabia.belahcen@tarl.ma', 'belahcen2025!', 'TEACHER', true)
ON CONFLICT (email) DO NOTHING;

INSERT INTO teachers (user_id, first_name, last_name, subject, phone, school, experience_years, status)
SELECT id, 'Rabia', 'Belahcen', 'Mathématiques', '0612345604', 'École TARL', 8, 'ACTIVE'
FROM users WHERE email = 'rabia.belahcen@tarl.ma'

-- 5. Jalal Harouch - CE5 Mathématiques
INSERT INTO users (email, password, role, is_active) VALUES
('jalal.harouch@tarl.ma', 'harouch2025!', 'TEACHER', true)
ON CONFLICT (email) DO NOTHING;

INSERT INTO teachers (user_id, first_name, last_name, subject, phone, school, experience_years, status)
SELECT id, 'Jalal', 'Harouch', 'Mathématiques', '0612345605', 'École TARL', 9, 'ACTIVE'
FROM users WHERE email = 'jalal.harouch@tarl.ma'

-- 6. Fatima Zahra Zouine - CE6 Mathématiques
INSERT INTO users (email, password, role, is_active) VALUES
('fatimazahra.zouine@tarl.ma', 'zouine2025!', 'TEACHER', true)
ON CONFLICT (email) DO NOTHING;

INSERT INTO teachers (user_id, first_name, last_name, subject, phone, school, experience_years, status)
SELECT id, 'Fatima Zahra', 'Zouine', 'Mathématiques', '0612345606', 'École TARL', 10, 'ACTIVE'
FROM users WHERE email = 'fatimazahra.zouine@tarl.ma'

-- =====================================================
-- FRANÇAIS (6 enseignants)
-- =====================================================

-- 1. Jalila Dib - CE1 Français
INSERT INTO users (email, password, role, is_active) VALUES
('jalila.dib@tarl.ma', 'dib2025!', 'TEACHER', true)
ON CONFLICT (email) DO NOTHING;

INSERT INTO teachers (user_id, first_name, last_name, subject, phone, school, experience_years, status)
SELECT id, 'Jalila', 'Dib', 'Français', '0612345611', 'École TARL', 6, 'ACTIVE'
FROM users WHERE email = 'jalila.dib@tarl.ma'

-- 2. Azzedine Alaoui - CE2 Français
INSERT INTO users (email, password, role, is_active) VALUES
('azzedine.alaoui@tarl.ma', 'alaoui2025!', 'TEACHER', true)
ON CONFLICT (email) DO NOTHING;

INSERT INTO teachers (user_id, first_name, last_name, subject, phone, school, experience_years, status)
SELECT id, 'Azzedine', 'Alaoui', 'Français', '0612345612', 'École TARL', 7, 'ACTIVE'
FROM users WHERE email = 'azzedine.alaoui@tarl.ma'

-- 3. Imane Mssili - CE3 Français
INSERT INTO users (email, password, role, is_active) VALUES
('imane.mssili@tarl.ma', 'mssili2025!', 'TEACHER', true)
ON CONFLICT (email) DO NOTHING;

INSERT INTO teachers (user_id, first_name, last_name, subject, phone, school, experience_years, status)
SELECT id, 'Imane', 'Mssili', 'Français', '0612345613', 'École TARL', 5, 'ACTIVE'
FROM users WHERE email = 'imane.mssili@tarl.ma'

-- 4. Karima Benkirane - CE4 Français
INSERT INTO users (email, password, role, is_active) VALUES
('karima.benkirane@tarl.ma', 'benkirane2025!', 'TEACHER', true)
ON CONFLICT (email) DO NOTHING;

INSERT INTO teachers (user_id, first_name, last_name, subject, phone, school, experience_years, status)
SELECT id, 'Karima', 'Benkirane', 'Français', '0612345614', 'École TARL', 8, 'ACTIVE'
FROM users WHERE email = 'karima.benkirane@tarl.ma'

-- 5. Hassan Mounir - CE5 Français
INSERT INTO users (email, password, role, is_active) VALUES
('hassan.mounir@tarl.ma', 'mounir2025!', 'TEACHER', true)
ON CONFLICT (email) DO NOTHING;

INSERT INTO teachers (user_id, first_name, last_name, subject, phone, school, experience_years, status)
SELECT id, 'Hassan', 'Mounir', 'Français', '0612345615', 'École TARL', 9, 'ACTIVE'
FROM users WHERE email = 'hassan.mounir@tarl.ma'

-- 6. Nawal Zakaria - CE6 Français
INSERT INTO users (email, password, role, is_active) VALUES
('nawal.zakaria@tarl.ma', 'zakaria2025!', 'TEACHER', true)
ON CONFLICT (email) DO NOTHING;

INSERT INTO teachers (user_id, first_name, last_name, subject, phone, school, experience_years, status)
SELECT id, 'Nawal', 'Zakaria', 'Français', '0612345616', 'École TARL', 10, 'ACTIVE'
FROM users WHERE email = 'nawal.zakaria@tarl.ma'

-- =====================================================
-- ARABE (6 enseignants)
-- =====================================================

-- 1. Meryem Tahiri - CE1 Arabe
INSERT INTO users (email, password, role, is_active) VALUES
('meryem.tahiri@tarl.ma', 'tahiri2025!', 'TEACHER', true)
ON CONFLICT (email) DO NOTHING;

INSERT INTO teachers (user_id, first_name, last_name, subject, phone, school, experience_years, status)
SELECT id, 'Meryem', 'Tahiri', 'Arabe', '0612345621', 'École TARL', 7, 'ACTIVE'
FROM users WHERE email = 'meryem.tahiri@tarl.ma'

-- 2. Abdelilah Rami - CE2 Arabe
INSERT INTO users (email, password, role, is_active) VALUES
('abdelilah.rami@tarl.ma', 'rami2025!', 'TEACHER', true)
ON CONFLICT (email) DO NOTHING;

INSERT INTO teachers (user_id, first_name, last_name, subject, phone, school, experience_years, status)
SELECT id, 'Abdelilah', 'Rami', 'Arabe', '0612345622', 'École TARL', 8, 'ACTIVE'
FROM users WHERE email = 'abdelilah.rami@tarl.ma'

-- 3. Khadija Bennani - CE3 Arabe
INSERT INTO users (email, password, role, is_active) VALUES
('khadija.bennani@tarl.ma', 'bennani2025!', 'TEACHER', true)
ON CONFLICT (email) DO NOTHING;

INSERT INTO teachers (user_id, first_name, last_name, subject, phone, school, experience_years, status)
SELECT id, 'Khadija', 'Bennani', 'Arabe', '0612345623', 'École TARL', 6, 'ACTIVE'
FROM users WHERE email = 'khadija.bennani@tarl.ma'

-- 4. Youssef Kadiri - CE4 Arabe
INSERT INTO users (email, password, role, is_active) VALUES
('youssef.kadiri@tarl.ma', 'kadiri2025!', 'TEACHER', true)
ON CONFLICT (email) DO NOTHING;

INSERT INTO teachers (user_id, first_name, last_name, subject, phone, school, experience_years, status)
SELECT id, 'Youssef', 'Kadiri', 'Arabe', '0612345624', 'École TARL', 9, 'ACTIVE'
FROM users WHERE email = 'youssef.kadiri@tarl.ma'

-- 5. Leila Squalli - CE5 Arabe
INSERT INTO users (email, password, role, is_active) VALUES
('leila.squalli@tarl.ma', 'squalli2025!', 'TEACHER', true)
ON CONFLICT (email) DO NOTHING;

INSERT INTO teachers (user_id, first_name, last_name, subject, phone, school, experience_years, status)
SELECT id, 'Leila', 'Squalli', 'Arabe', '0612345625', 'École TARL', 10, 'ACTIVE'
FROM users WHERE email = 'leila.squalli@tarl.ma'

-- 6. Omar Cherkaoui - CE6 Arabe
INSERT INTO users (email, password, role, is_active) VALUES
('omar.cherkaoui@tarl.ma', 'cherkaoui2025!', 'TEACHER', true)
ON CONFLICT (email) DO NOTHING;

INSERT INTO teachers (user_id, first_name, last_name, subject, phone, school, experience_years, status)
SELECT id, 'Omar', 'Cherkaoui', 'Arabe', '0612345626', 'École TARL', 11, 'ACTIVE'
FROM users WHERE email = 'omar.cherkaoui@tarl.ma'

-- =====================================================
-- Vérification finale
-- =====================================================

-- Afficher le résumé
SELECT 
    'Total Enseignants' as info,
    COUNT(*) as count
FROM teachers;

SELECT 
    subject,
    COUNT(*) as count
FROM teachers
GROUP BY subject
ORDER BY subject;

