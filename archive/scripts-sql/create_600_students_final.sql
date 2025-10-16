-- Création de 600 élèves complets avec leurs comptes utilisateurs
-- Format email : nom.prenom-eleve@tarl.ma
-- Format mot de passe : nom2025!

BEGIN;


-- ======================================
-- NIVEAU CE1 (100 élèves)
-- ======================================

-- Élève 1/600 : Ilyas Alami
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('alami.ilyas-eleve@tarl.ma', 'alami2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Ilyas', 'Alami', '2018-05-09', 'CE1', 'École TARL',
    '0641068855', 'parent.ilyas0001@gmail.com', 'Amina', 'Ain Sbaâ, Rabat', '0622585320', 'Diabète', '2020-11-18', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 2/600 : Tahar Hakimi
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('hakimi.tahar-eleve@tarl.ma', 'hakimi2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Tahar', 'Hakimi', '2019-05-02', 'CE1', 'École TARL',
    '0657101220', 'parent.tahar0002@gmail.com', 'Ahmed', 'Bourgogne, Rabat', '0669747045', 'Allergie aux arachides', '2020-09-22', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 3/600 : Nora Mouhoub
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('mouhoub.nora-eleve@tarl.ma', 'mouhoub2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Nora', 'Mouhoub', '2018-07-14', 'CE1', 'École TARL',
    '0606868978', 'parent.nora0003@gmail.com', 'Mohamed', 'Taddart, Rabat', '0658021742', 'Asthme léger', '2023-05-01', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 4/600 : Sofia Toumi
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('toumi.sofia-eleve@tarl.ma', 'toumi2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Sofia', 'Toumi', '2018-11-20', 'CE1', 'École TARL',
    '0603915053', 'parent.sofia0004@gmail.com', 'Mohamed', 'Taddart, Rabat', '0688047387', 'Allergie pollen', '2024-05-11', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 5/600 : Samira Toumi
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('toumi.samira-eleve@tarl.ma', 'toumi2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Samira', 'Toumi', '2019-05-15', 'CE1', 'École TARL',
    '0627304546', 'parent.samira0005@gmail.com', 'Ahmed', 'Taddart, Rabat', '0601918511', 'Diabète', '2025-03-04', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 6/600 : Sofia Saidi
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('saidi.sofia-eleve@tarl.ma', 'saidi2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Sofia', 'Saidi', '2018-06-16', 'CE1', 'École TARL',
    '0605470856', 'parent.sofia0006@gmail.com', 'Amina', 'Yacoub Al Mansour, Rabat', '0602612531', 'Aucune', '2020-12-20', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 7/600 : Zineb Faqihi
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('faqihi.zineb-eleve@tarl.ma', 'faqihi2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Zineb', 'Faqihi', '2019-03-24', 'CE1', 'École TARL',
    '0665285812', 'parent.zineb0007@gmail.com', 'Nora', 'Mhamid, Rabat', '0666027057', 'Diabète', '2023-07-08', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 8/600 : Imane Ramdani
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('ramdani.imane-eleve@tarl.ma', 'ramdani2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Imane', 'Ramdani', '2018-09-12', 'CE1', 'École TARL',
    '0688825818', 'parent.imane0008@gmail.com', 'Mohamed', 'Yacoub Al Mansour, Rabat', '0639514833', 'Asthme léger', '2023-09-27', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 9/600 : Lina Kabbaj
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('kabbaj.lina-eleve@tarl.ma', 'kabbaj2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Lina', 'Kabbaj', '2019-04-26', 'CE1', 'École TARL',
    '0683034931', 'parent.lina0009@gmail.com', 'Samira', 'Mhamid, Rabat', '0651588282', 'Diabète', '2022-06-17', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 10/600 : Imane El Idrissi
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('elidrissi.imane-eleve@tarl.ma', 'elidrissi2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Imane', 'El Idrissi', '2018-06-06', 'CE1', 'École TARL',
    '0656382909', 'parent.imane0010@gmail.com', 'Khalid', 'Mhamid, Rabat', '0675910575', 'Diabète', '2023-06-14', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 11/600 : Nora Toumi
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('toumi.nora-eleve@tarl.ma', 'toumi2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Nora', 'Toumi', '2018-12-13', 'CE1', 'École TARL',
    '0626066842', 'parent.nora0011@gmail.com', 'Samira', 'Tamesna, Rabat', '0665141489', 'Asthme léger', '2024-11-29', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 12/600 : Lina El Haq
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('elhaq.lina-eleve@tarl.ma', 'elhaq2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Lina', 'El Haq', '2018-11-20', 'CE1', 'École TARL',
    '0617953747', 'parent.lina0012@gmail.com', 'Nora', 'Mhamid, Rabat', '0695378945', 'Aucune', '2024-03-13', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 13/600 : Youssef Haddad
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('haddad.youssef-eleve@tarl.ma', 'haddad2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Youssef', 'Haddad', '2018-07-03', 'CE1', 'École TARL',
    '0627807825', 'parent.youssef0013@gmail.com', 'Khalid', 'Yacoub Al Mansour, Rabat', '0639078949', 'Aucune', '2023-06-04', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 14/600 : Meryem Alami
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('alami.meryem-eleve@tarl.ma', 'alami2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Meryem', 'Alami', '2018-03-17', 'CE1', 'École TARL',
    '0642656090', 'parent.meryem0014@gmail.com', 'Nora', 'Hay Nahda, Rabat', '0623048283', 'Asthme léger', '2022-06-02', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 15/600 : Meryem Faqihi
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('faqihi.meryem-eleve@tarl.ma', 'faqihi2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Meryem', 'Faqihi', '2018-09-09', 'CE1', 'École TARL',
    '0617988438', 'parent.meryem0015@gmail.com', 'Fatima', 'Agdal, Rabat', '0666710966', 'Allergie aux arachides', '2023-03-22', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 16/600 : Yacine Zouiten
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('zouiten.yacine-eleve@tarl.ma', 'zouiten2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Yacine', 'Zouiten', '2019-02-27', 'CE1', 'École TARL',
    '0630331600', 'parent.yacine0016@gmail.com', 'Samira', 'Taddart, Rabat', '0658003642', 'Asthme léger', '2024-08-03', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 17/600 : Hind Chakiri
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('chakiri.hind-eleve@tarl.ma', 'chakiri2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Hind', 'Chakiri', '2018-09-16', 'CE1', 'École TARL',
    '0652736386', 'parent.hind0017@gmail.com', 'Ahmed', 'Taddart, Rabat', '0683617042', 'Diabète', '2021-02-13', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 18/600 : Anas Rais
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('rais.anas-eleve@tarl.ma', 'rais2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Anas', 'Rais', '2018-10-14', 'CE1', 'École TARL',
    '0689078545', 'parent.anas0018@gmail.com', 'Mohamed', 'Souissi, Rabat', '0660181951', 'Allergie pollen', '2023-01-24', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 19/600 : Ibrahim Zouiten
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('zouiten.ibrahim-eleve@tarl.ma', 'zouiten2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Ibrahim', 'Zouiten', '2018-03-15', 'CE1', 'École TARL',
    '0620215012', 'parent.ibrahim0019@gmail.com', 'Khalid', 'Souissi, Rabat', '0676360021', 'Diabète', '2021-04-27', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 20/600 : Anas Bennani
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('bennani.anas-eleve@tarl.ma', 'bennani2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Anas', 'Bennani', '2018-12-05', 'CE1', 'École TARL',
    '0633365210', 'parent.anas0020@gmail.com', 'Khalid', 'Bourgogne, Rabat', '0656530081', 'Aucune', '2023-10-27', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 21/600 : Meryem Zouiten
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('zouiten.meryem-eleve@tarl.ma', 'zouiten2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Meryem', 'Zouiten', '2018-08-25', 'CE1', 'École TARL',
    '0698468552', 'parent.meryem0021@gmail.com', 'Ahmed', 'Taddart, Rabat', '0609455058', 'Aucune', '2021-08-05', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 22/600 : Sofia Hakimi
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('hakimi.sofia-eleve@tarl.ma', 'hakimi2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Sofia', 'Hakimi', '2018-06-03', 'CE1', 'École TARL',
    '0695719836', 'parent.sofia0022@gmail.com', 'Hassan', 'Agdal, Rabat', '0633567488', 'Allergie pollen', '2023-01-18', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 23/600 : Ilyas El Fassi
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('elfassi.ilyas-eleve@tarl.ma', 'elfassi2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Ilyas', 'El Fassi', '2018-05-11', 'CE1', 'École TARL',
    '0635212914', 'parent.ilyas0023@gmail.com', 'Hassan', 'Agdal, Rabat', '0615045246', 'Aucune', '2021-09-27', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 24/600 : Laila Saidi
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('saidi.laila-eleve@tarl.ma', 'saidi2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Laila', 'Saidi', '2018-03-21', 'CE1', 'École TARL',
    '0681544730', 'parent.laila0024@gmail.com', 'Fatima', 'Agdal, Rabat', '0619176522', 'Diabète', '2025-03-21', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 25/600 : Nora Boukili
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('boukili.nora-eleve@tarl.ma', 'boukili2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Nora', 'Boukili', '2018-02-23', 'CE1', 'École TARL',
    '0662128462', 'parent.nora0025@gmail.com', 'Ahmed', 'Taddart, Rabat', '0641019649', 'Aucune', '2021-08-23', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 26/600 : Ayoub Faqihi
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('faqihi.ayoub-eleve@tarl.ma', 'faqihi2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Ayoub', 'Faqihi', '2018-08-05', 'CE1', 'École TARL',
    '0602443637', 'parent.ayoub0026@gmail.com', 'Mohamed', 'Ain Sbaâ, Rabat', '0661220831', 'Diabète', '2021-12-23', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 27/600 : Nadir El Haq
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('elhaq.nadir-eleve@tarl.ma', 'elhaq2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Nadir', 'El Haq', '2018-06-04', 'CE1', 'École TARL',
    '0685131708', 'parent.nadir0027@gmail.com', 'Amina', 'Bourgogne, Rabat', '0603028106', 'Diabète', '2021-10-08', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 28/600 : Hind Ramdani
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('ramdani.hind-eleve@tarl.ma', 'ramdani2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Hind', 'Ramdani', '2018-07-12', 'CE1', 'École TARL',
    '0661103229', 'parent.hind0028@gmail.com', 'Amina', 'Bourgogne, Rabat', '0658644628', 'Allergie aux arachides', '2020-06-25', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 29/600 : Youssef El Haq
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('elhaq.youssef-eleve@tarl.ma', 'elhaq2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Youssef', 'El Haq', '2018-08-01', 'CE1', 'École TARL',
    '0689917387', 'parent.youssef0029@gmail.com', 'Hassan', 'Ain Sbaâ, Rabat', '0654754899', 'Asthme léger', '2024-02-09', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 30/600 : Mehdi Benzineb
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('benzineb.mehdi-eleve@tarl.ma', 'benzineb2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Mehdi', 'Benzineb', '2019-05-11', 'CE1', 'École TARL',
    '0675621913', 'parent.mehdi0030@gmail.com', 'Fatima', 'Mhamid, Rabat', '0662817838', 'Diabète', '2023-05-05', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 31/600 : Ghita Haddad
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('haddad.ghita-eleve@tarl.ma', 'haddad2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Ghita', 'Haddad', '2018-04-30', 'CE1', 'École TARL',
    '0657231082', 'parent.ghita0031@gmail.com', 'Nora', 'Yacoub Al Mansour, Rabat', '0602226283', 'Allergie aux arachides', '2021-07-21', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 32/600 : Yacine Kabbaj
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('kabbaj.yacine-eleve@tarl.ma', 'kabbaj2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Yacine', 'Kabbaj', '2018-06-29', 'CE1', 'École TARL',
    '0672458731', 'parent.yacine0032@gmail.com', 'Ahmed', 'Taddart, Rabat', '0676506615', 'Diabète', '2022-08-15', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 33/600 : Rayan Bennani
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('bennani.rayan-eleve@tarl.ma', 'bennani2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Rayan', 'Bennani', '2018-06-06', 'CE1', 'École TARL',
    '0655388795', 'parent.rayan0033@gmail.com', 'Mohamed', 'Souissi, Rabat', '0602273760', 'Asthme léger', '2021-07-31', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 34/600 : Ilyas Benzineb
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('benzineb.ilyas-eleve@tarl.ma', 'benzineb2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Ilyas', 'Benzineb', '2018-09-01', 'CE1', 'École TARL',
    '0615301828', 'parent.ilyas0034@gmail.com', 'Nora', 'Ain Sbaâ, Rabat', '0697866713', 'Allergie pollen', '2023-04-07', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 35/600 : Khalid Haddad
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('haddad.khalid-eleve@tarl.ma', 'haddad2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Khalid', 'Haddad', '2018-05-25', 'CE1', 'École TARL',
    '0616158613', 'parent.khalid0035@gmail.com', 'Khalid', 'Bourgogne, Rabat', '0611523116', 'Diabète', '2021-02-15', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 36/600 : Wafae Bennani
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('bennani.wafae-eleve@tarl.ma', 'bennani2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Wafae', 'Bennani', '2018-11-06', 'CE1', 'École TARL',
    '0614866555', 'parent.wafae0036@gmail.com', 'Ahmed', 'Agdal, Rabat', '0659210768', 'Asthme léger', '2025-01-13', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 37/600 : Ayoub Oulad
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('oulad.ayoub-eleve@tarl.ma', 'oulad2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Ayoub', 'Oulad', '2018-06-12', 'CE1', 'École TARL',
    '0625975380', 'parent.ayoub0037@gmail.com', 'Nora', 'Mhamid, Rabat', '0672353783', 'Asthme léger', '2020-11-12', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 38/600 : Hamza Toumi
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('toumi.hamza-eleve@tarl.ma', 'toumi2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Hamza', 'Toumi', '2018-10-03', 'CE1', 'École TARL',
    '0677746416', 'parent.hamza0038@gmail.com', 'Mohamed', 'Hay Nahda, Rabat', '0619569998', 'Allergie pollen', '2023-11-30', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 39/600 : Othmane Haddad
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('haddad.othmane-eleve@tarl.ma', 'haddad2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Othmane', 'Haddad', '2018-04-28', 'CE1', 'École TARL',
    '0694934283', 'parent.othmane0039@gmail.com', 'Khalid', 'Taddart, Rabat', '0619681572', 'Allergie pollen', '2023-04-16', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 40/600 : Anas Faqihi
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('faqihi.anas-eleve@tarl.ma', 'faqihi2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Anas', 'Faqihi', '2018-11-06', 'CE1', 'École TARL',
    '0627493934', 'parent.anas0040@gmail.com', 'Hassan', 'Souissi, Rabat', '0699043970', 'Allergie pollen', '2024-05-01', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 41/600 : Ghita Ramdani
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('ramdani.ghita-eleve@tarl.ma', 'ramdani2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Ghita', 'Ramdani', '2018-12-22', 'CE1', 'École TARL',
    '0613053127', 'parent.ghita0041@gmail.com', 'Ahmed', 'Taddart, Rabat', '0621880931', 'Diabète', '2024-05-06', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 42/600 : Ayoub Ramdani
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('ramdani.ayoub-eleve@tarl.ma', 'ramdani2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Ayoub', 'Ramdani', '2018-10-19', 'CE1', 'École TARL',
    '0695609746', 'parent.ayoub0042@gmail.com', 'Hassan', 'Taddart, Rabat', '0692923347', 'Allergie aux arachides', '2024-05-26', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 43/600 : Othmane Kabbaj
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('kabbaj.othmane-eleve@tarl.ma', 'kabbaj2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Othmane', 'Kabbaj', '2019-03-12', 'CE1', 'École TARL',
    '0671142076', 'parent.othmane0043@gmail.com', 'Samira', 'Souissi, Rabat', '0683961448', 'Asthme léger', '2023-09-24', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 44/600 : Anas Mouhoub
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('mouhoub.anas-eleve@tarl.ma', 'mouhoub2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Anas', 'Mouhoub', '2019-02-22', 'CE1', 'École TARL',
    '0601684712', 'parent.anas0044@gmail.com', 'Samira', 'Hay Nahda, Rabat', '0658168417', 'Aucune', '2024-06-05', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 45/600 : Hind Zouiten
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('zouiten.hind-eleve@tarl.ma', 'zouiten2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Hind', 'Zouiten', '2018-10-24', 'CE1', 'École TARL',
    '0641775513', 'parent.hind0045@gmail.com', 'Khalid', 'Yacoub Al Mansour, Rabat', '0644981105', 'Asthme léger', '2020-07-18', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 46/600 : Wafae Hakimi
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('hakimi.wafae-eleve@tarl.ma', 'hakimi2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Wafae', 'Hakimi', '2019-03-21', 'CE1', 'École TARL',
    '0632537283', 'parent.wafae0046@gmail.com', 'Hassan', 'Taddart, Rabat', '0656249568', 'Diabète', '2021-05-14', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 47/600 : Adam Bensaid
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('bensaid.adam-eleve@tarl.ma', 'bensaid2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Adam', 'Bensaid', '2019-02-11', 'CE1', 'École TARL',
    '0629579507', 'parent.adam0047@gmail.com', 'Samira', 'Yacoub Al Mansour, Rabat', '0670304242', 'Diabète', '2024-03-13', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 48/600 : Adam Kabbaj
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('kabbaj.adam-eleve@tarl.ma', 'kabbaj2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Adam', 'Kabbaj', '2019-04-03', 'CE1', 'École TARL',
    '0646870696', 'parent.adam0048@gmail.com', 'Hassan', 'Bourgogne, Rabat', '0652137415', 'Allergie pollen', '2022-11-18', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 49/600 : Wafae Saidi
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('saidi.wafae-eleve@tarl.ma', 'saidi2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Wafae', 'Saidi', '2018-05-22', 'CE1', 'École TARL',
    '0690032763', 'parent.wafae0049@gmail.com', 'Khalid', 'Agdal, Rabat', '0687099523', 'Allergie pollen', '2025-02-09', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 50/600 : Sofiane Kabbaj
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('kabbaj.sofiane-eleve@tarl.ma', 'kabbaj2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Sofiane', 'Kabbaj', '2018-09-04', 'CE1', 'École TARL',
    '0687435638', 'parent.sofiane0050@gmail.com', 'Khalid', 'Mhamid, Rabat', '0633083447', 'Asthme léger', '2024-06-14', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 51/600 : Hind Zouiten
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('zouiten.hind1-eleve@tarl.ma', 'zouiten2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Hind', 'Zouiten', '2019-01-31', 'CE1', 'École TARL',
    '0615351970', 'parent.hind0051@gmail.com', 'Hassan', 'Ain Sbaâ, Rabat', '0659909651', 'Allergie pollen', '2021-08-28', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 52/600 : Ayoub Haddad
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('haddad.ayoub-eleve@tarl.ma', 'haddad2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Ayoub', 'Haddad', '2019-02-01', 'CE1', 'École TARL',
    '0694395479', 'parent.ayoub0052@gmail.com', 'Khalid', 'Bourgogne, Rabat', '0675895277', 'Allergie aux arachides', '2024-11-09', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 53/600 : Anas Haddad
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('haddad.anas-eleve@tarl.ma', 'haddad2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Anas', 'Haddad', '2018-05-23', 'CE1', 'École TARL',
    '0656733503', 'parent.anas0053@gmail.com', 'Ahmed', 'Souissi, Rabat', '0629243629', 'Allergie aux arachides', '2023-01-28', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 54/600 : Nora El Fassi
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('elfassi.nora-eleve@tarl.ma', 'elfassi2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Nora', 'El Fassi', '2019-05-05', 'CE1', 'École TARL',
    '0623075536', 'parent.nora0054@gmail.com', 'Samira', 'Taddart, Rabat', '0681846296', 'Allergie pollen', '2023-05-21', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 55/600 : Omar Saidi
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('saidi.omar-eleve@tarl.ma', 'saidi2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Omar', 'Saidi', '2018-06-01', 'CE1', 'École TARL',
    '0626571070', 'parent.omar0055@gmail.com', 'Ahmed', 'Mhamid, Rabat', '0606121253', 'Asthme léger', '2023-11-12', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 56/600 : Adam Toumi
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('toumi.adam-eleve@tarl.ma', 'toumi2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Adam', 'Toumi', '2019-05-26', 'CE1', 'École TARL',
    '0618375822', 'parent.adam0056@gmail.com', 'Ahmed', 'Hay Nahda, Rabat', '0679931617', 'Aucune', '2021-07-09', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 57/600 : Sofia Zouiten
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('zouiten.sofia-eleve@tarl.ma', 'zouiten2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Sofia', 'Zouiten', '2018-02-23', 'CE1', 'École TARL',
    '0698382333', 'parent.sofia0057@gmail.com', 'Khalid', 'Hay Riad, Rabat', '0614941330', 'Asthme léger', '2023-02-17', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 58/600 : Aya Boukili
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('boukili.aya-eleve@tarl.ma', 'boukili2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Aya', 'Boukili', '2018-09-16', 'CE1', 'École TARL',
    '0601418863', 'parent.aya0058@gmail.com', 'Nora', 'Yacoub Al Mansour, Rabat', '0657938670', 'Aucune', '2020-10-31', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 59/600 : Rayan Rais
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('rais.rayan-eleve@tarl.ma', 'rais2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Rayan', 'Rais', '2018-03-03', 'CE1', 'École TARL',
    '0663880835', 'parent.rayan0059@gmail.com', 'Khalid', 'Hay Riad, Rabat', '0629299441', 'Diabète', '2025-02-12', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 60/600 : Ilyas Kabbaj
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('kabbaj.ilyas-eleve@tarl.ma', 'kabbaj2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Ilyas', 'Kabbaj', '2019-04-28', 'CE1', 'École TARL',
    '0667512729', 'parent.ilyas0060@gmail.com', 'Nora', 'Tamesna, Rabat', '0699488579', 'Asthme léger', '2024-04-09', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 61/600 : Adam Toumi
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('toumi.adam1-eleve@tarl.ma', 'toumi2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Adam', 'Toumi', '2018-12-27', 'CE1', 'École TARL',
    '0617376364', 'parent.adam0061@gmail.com', 'Fatima', 'Yacoub Al Mansour, Rabat', '0688489808', 'Aucune', '2022-10-04', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 62/600 : Anas Bensaid
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('bensaid.anas-eleve@tarl.ma', 'bensaid2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Anas', 'Bensaid', '2018-03-10', 'CE1', 'École TARL',
    '0627142311', 'parent.anas0062@gmail.com', 'Amina', 'Mhamid, Rabat', '0694525641', 'Allergie pollen', '2020-04-26', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 63/600 : Bilal Hakimi
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('hakimi.bilal-eleve@tarl.ma', 'hakimi2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Bilal', 'Hakimi', '2018-11-29', 'CE1', 'École TARL',
    '0604347837', 'parent.bilal0063@gmail.com', 'Amina', 'Agdal, Rabat', '0633284252', 'Asthme léger', '2024-10-07', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 64/600 : Fatima Boukili
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('boukili.fatima-eleve@tarl.ma', 'boukili2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Fatima', 'Boukili', '2018-11-04', 'CE1', 'École TARL',
    '0620489037', 'parent.fatima0064@gmail.com', 'Khalid', 'Taddart, Rabat', '0624440373', 'Aucune', '2020-06-04', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 65/600 : Omar Faqihi
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('faqihi.omar-eleve@tarl.ma', 'faqihi2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Omar', 'Faqihi', '2018-04-01', 'CE1', 'École TARL',
    '0669137208', 'parent.omar0065@gmail.com', 'Hassan', 'Hay Riad, Rabat', '0612288880', 'Aucune', '2020-04-16', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 66/600 : Adam Toumi
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('toumi.adam2-eleve@tarl.ma', 'toumi2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Adam', 'Toumi', '2018-10-04', 'CE1', 'École TARL',
    '0626710943', 'parent.adam0066@gmail.com', 'Mohamed', 'Taddart, Rabat', '0695890822', 'Allergie pollen', '2023-08-01', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 67/600 : Yacine El Fassi
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('elfassi.yacine-eleve@tarl.ma', 'elfassi2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Yacine', 'El Fassi', '2018-11-12', 'CE1', 'École TARL',
    '0659787421', 'parent.yacine0067@gmail.com', 'Hassan', 'Souissi, Rabat', '0697513503', 'Asthme léger', '2022-06-02', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 68/600 : Lina Mouhoub
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('mouhoub.lina-eleve@tarl.ma', 'mouhoub2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Lina', 'Mouhoub', '2018-04-14', 'CE1', 'École TARL',
    '0673361989', 'parent.lina0068@gmail.com', 'Khalid', 'Taddart, Rabat', '0651330388', 'Allergie pollen', '2024-03-31', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 69/600 : Nada Faqihi
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('faqihi.nada-eleve@tarl.ma', 'faqihi2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Nada', 'Faqihi', '2018-05-16', 'CE1', 'École TARL',
    '0691048461', 'parent.nada0069@gmail.com', 'Hassan', 'Ain Sbaâ, Rabat', '0656695947', 'Diabète', '2023-01-17', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 70/600 : Othmane Alami
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('alami.othmane-eleve@tarl.ma', 'alami2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Othmane', 'Alami', '2018-02-22', 'CE1', 'École TARL',
    '0615300629', 'parent.othmane0070@gmail.com', 'Amina', 'Agdal, Rabat', '0634594924', 'Allergie aux arachides', '2024-04-10', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 71/600 : Zineb Bennani
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('bennani.zineb-eleve@tarl.ma', 'bennani2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Zineb', 'Bennani', '2019-01-03', 'CE1', 'École TARL',
    '0646018051', 'parent.zineb0071@gmail.com', 'Nora', 'Bourgogne, Rabat', '0618308897', 'Allergie aux arachides', '2024-12-20', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 72/600 : Ayoub El Idrissi
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('elidrissi.ayoub-eleve@tarl.ma', 'elidrissi2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Ayoub', 'El Idrissi', '2018-03-11', 'CE1', 'École TARL',
    '0686492833', 'parent.ayoub0072@gmail.com', 'Mohamed', 'Mhamid, Rabat', '0676302469', 'Diabète', '2024-12-04', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 73/600 : Amina Kabbaj
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('kabbaj.amina-eleve@tarl.ma', 'kabbaj2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Amina', 'Kabbaj', '2018-06-05', 'CE1', 'École TARL',
    '0637255558', 'parent.amina0073@gmail.com', 'Ahmed', 'Yacoub Al Mansour, Rabat', '0690192543', 'Allergie aux arachides', '2021-04-14', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 74/600 : Meryem Bensaid
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('bensaid.meryem-eleve@tarl.ma', 'bensaid2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Meryem', 'Bensaid', '2019-01-11', 'CE1', 'École TARL',
    '0657956577', 'parent.meryem0074@gmail.com', 'Samira', 'Ain Sbaâ, Rabat', '0699168284', 'Diabète', '2024-11-01', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 75/600 : Amina Rais
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('rais.amina-eleve@tarl.ma', 'rais2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Amina', 'Rais', '2019-04-04', 'CE1', 'École TARL',
    '0675251351', 'parent.amina0075@gmail.com', 'Hassan', 'Taddart, Rabat', '0616072830', 'Allergie pollen', '2022-04-15', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 76/600 : Othmane Bennani
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('bennani.othmane-eleve@tarl.ma', 'bennani2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Othmane', 'Bennani', '2018-07-11', 'CE1', 'École TARL',
    '0682135083', 'parent.othmane0076@gmail.com', 'Ahmed', 'Hay Nahda, Rabat', '0665250263', 'Allergie aux arachides', '2024-07-11', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 77/600 : Ghita Alami
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('alami.ghita-eleve@tarl.ma', 'alami2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Ghita', 'Alami', '2018-05-08', 'CE1', 'École TARL',
    '0608915278', 'parent.ghita0077@gmail.com', 'Fatima', 'Taddart, Rabat', '0670031206', 'Allergie pollen', '2024-01-18', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 78/600 : Ayoub Mouhoub
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('mouhoub.ayoub-eleve@tarl.ma', 'mouhoub2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Ayoub', 'Mouhoub', '2019-05-10', 'CE1', 'École TARL',
    '0678774126', 'parent.ayoub0078@gmail.com', 'Amina', 'Hay Nahda, Rabat', '0631965836', 'Asthme léger', '2023-03-31', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 79/600 : Omar Rais
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('rais.omar-eleve@tarl.ma', 'rais2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Omar', 'Rais', '2018-07-14', 'CE1', 'École TARL',
    '0661784855', 'parent.omar0079@gmail.com', 'Ahmed', 'Hay Nahda, Rabat', '0691850266', 'Diabète', '2021-02-11', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 80/600 : Laila Faqihi
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('faqihi.laila-eleve@tarl.ma', 'faqihi2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Laila', 'Faqihi', '2018-12-31', 'CE1', 'École TARL',
    '0687397561', 'parent.laila0080@gmail.com', 'Mohamed', 'Bourgogne, Rabat', '0653313859', 'Diabète', '2021-02-28', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 81/600 : Yacine Ramdani
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('ramdani.yacine-eleve@tarl.ma', 'ramdani2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Yacine', 'Ramdani', '2018-10-20', 'CE1', 'École TARL',
    '0600704168', 'parent.yacine0081@gmail.com', 'Mohamed', 'Hay Riad, Rabat', '0652421291', 'Asthme léger', '2023-05-14', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 82/600 : Tahar Mouhoub
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('mouhoub.tahar-eleve@tarl.ma', 'mouhoub2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Tahar', 'Mouhoub', '2018-11-24', 'CE1', 'École TARL',
    '0643814426', 'parent.tahar0082@gmail.com', 'Khalid', 'Bourgogne, Rabat', '0690113970', 'Allergie pollen', '2024-07-01', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 83/600 : Ghita Alami
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('alami.ghita1-eleve@tarl.ma', 'alami2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Ghita', 'Alami', '2018-02-27', 'CE1', 'École TARL',
    '0661400832', 'parent.ghita0083@gmail.com', 'Mohamed', 'Yacoub Al Mansour, Rabat', '0684559569', 'Diabète', '2023-09-21', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 84/600 : Youssef Haddad
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('haddad.youssef1-eleve@tarl.ma', 'haddad2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Youssef', 'Haddad', '2019-01-06', 'CE1', 'École TARL',
    '0634625562', 'parent.youssef0084@gmail.com', 'Ahmed', 'Hay Riad, Rabat', '0629543678', 'Asthme léger', '2020-08-22', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 85/600 : Kenza Benzineb
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('benzineb.kenza-eleve@tarl.ma', 'benzineb2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Kenza', 'Benzineb', '2018-05-18', 'CE1', 'École TARL',
    '0605027020', 'parent.kenza0085@gmail.com', 'Samira', 'Agdal, Rabat', '0623372138', 'Allergie aux arachides', '2024-12-28', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 86/600 : Tahar Kabbaj
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('kabbaj.tahar-eleve@tarl.ma', 'kabbaj2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Tahar', 'Kabbaj', '2018-04-21', 'CE1', 'École TARL',
    '0621693937', 'parent.tahar0086@gmail.com', 'Hassan', 'Hay Riad, Rabat', '0601753196', 'Diabète', '2023-03-02', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 87/600 : Ghita Bennani
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('bennani.ghita-eleve@tarl.ma', 'bennani2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Ghita', 'Bennani', '2019-05-07', 'CE1', 'École TARL',
    '0684987407', 'parent.ghita0087@gmail.com', 'Ahmed', 'Mhamid, Rabat', '0685605537', 'Asthme léger', '2022-02-16', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 88/600 : Salma El Fassi
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('elfassi.salma-eleve@tarl.ma', 'elfassi2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Salma', 'El Fassi', '2018-11-09', 'CE1', 'École TARL',
    '0627077826', 'parent.salma0088@gmail.com', 'Ahmed', 'Taddart, Rabat', '0695978555', 'Allergie aux arachides', '2023-07-28', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 89/600 : Zineb Oulad
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('oulad.zineb-eleve@tarl.ma', 'oulad2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Zineb', 'Oulad', '2018-09-12', 'CE1', 'École TARL',
    '0663929902', 'parent.zineb0089@gmail.com', 'Nora', 'Yacoub Al Mansour, Rabat', '0619741459', 'Aucune', '2023-10-02', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 90/600 : Mustapha El Idrissi
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('elidrissi.mustapha-eleve@tarl.ma', 'elidrissi2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Mustapha', 'El Idrissi', '2018-04-07', 'CE1', 'École TARL',
    '0607418526', 'parent.mustapha0090@gmail.com', 'Mohamed', 'Ain Sbaâ, Rabat', '0609618942', 'Allergie pollen', '2022-01-02', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 91/600 : Ilyas Bensaid
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('bensaid.ilyas-eleve@tarl.ma', 'bensaid2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Ilyas', 'Bensaid', '2019-04-25', 'CE1', 'École TARL',
    '0600795719', 'parent.ilyas0091@gmail.com', 'Mohamed', 'Hay Nahda, Rabat', '0693535149', 'Diabète', '2022-12-03', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 92/600 : Ilyas Ramdani
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('ramdani.ilyas-eleve@tarl.ma', 'ramdani2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Ilyas', 'Ramdani', '2019-04-16', 'CE1', 'École TARL',
    '0684494351', 'parent.ilyas0092@gmail.com', 'Mohamed', 'Hay Riad, Rabat', '0671420961', 'Diabète', '2024-09-03', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 93/600 : Yacine Hakimi
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('hakimi.yacine-eleve@tarl.ma', 'hakimi2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Yacine', 'Hakimi', '2019-04-30', 'CE1', 'École TARL',
    '0639456183', 'parent.yacine0093@gmail.com', 'Fatima', 'Taddart, Rabat', '0677973656', 'Diabète', '2024-10-20', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 94/600 : Rania Faqihi
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('faqihi.rania-eleve@tarl.ma', 'faqihi2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Rania', 'Faqihi', '2019-02-14', 'CE1', 'École TARL',
    '0678787407', 'parent.rania0094@gmail.com', 'Hassan', 'Tamesna, Rabat', '0698479156', 'Aucune', '2021-11-24', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 95/600 : Lina Bennani
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('bennani.lina-eleve@tarl.ma', 'bennani2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Lina', 'Bennani', '2019-05-25', 'CE1', 'École TARL',
    '0643381298', 'parent.lina0095@gmail.com', 'Fatima', 'Ain Sbaâ, Rabat', '0637175115', 'Diabète', '2024-03-31', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 96/600 : Sofiane Boukili
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('boukili.sofiane-eleve@tarl.ma', 'boukili2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Sofiane', 'Boukili', '2018-03-03', 'CE1', 'École TARL',
    '0652041351', 'parent.sofiane0096@gmail.com', 'Ahmed', 'Bourgogne, Rabat', '0671139567', 'Allergie aux arachides', '2022-10-11', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 97/600 : Sofiane Faqihi
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('faqihi.sofiane-eleve@tarl.ma', 'faqihi2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Sofiane', 'Faqihi', '2019-04-09', 'CE1', 'École TARL',
    '0693412066', 'parent.sofiane0097@gmail.com', 'Samira', 'Taddart, Rabat', '0626456959', 'Allergie pollen', '2020-11-23', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 98/600 : Sara Toumi
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('toumi.sara-eleve@tarl.ma', 'toumi2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Sara', 'Toumi', '2018-05-13', 'CE1', 'École TARL',
    '0665506594', 'parent.sara0098@gmail.com', 'Nora', 'Bourgogne, Rabat', '0668231602', 'Allergie aux arachides', '2023-10-30', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 99/600 : Yacine Oulad
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('oulad.yacine-eleve@tarl.ma', 'oulad2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Yacine', 'Oulad', '2018-08-08', 'CE1', 'École TARL',
    '0675474375', 'parent.yacine0099@gmail.com', 'Samira', 'Hay Nahda, Rabat', '0691491938', 'Allergie aux arachides', '2023-11-26', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 100/600 : Ismail Ramdani
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('ramdani.ismail-eleve@tarl.ma', 'ramdani2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Ismail', 'Ramdani', '2018-02-13', 'CE1', 'École TARL',
    '0636170988', 'parent.ismail0100@gmail.com', 'Samira', 'Hay Nahda, Rabat', '0652480553', 'Asthme léger', '2021-04-10', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;


-- ======================================
-- NIVEAU CE2 (100 élèves)
-- ======================================

-- Élève 101/600 : Ibrahim El Idrissi
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('elidrissi.ibrahim-eleve@tarl.ma', 'elidrissi2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Ibrahim', 'El Idrissi', '2017-07-18', 'CE2', 'École TARL',
    '0653709492', 'parent.ibrahim0101@gmail.com', 'Nora', 'Hay Riad, Rabat', '0641167885', 'Allergie pollen', '2021-08-08', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 102/600 : Ismail Boukili
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('boukili.ismail-eleve@tarl.ma', 'boukili2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Ismail', 'Boukili', '2017-07-14', 'CE2', 'École TARL',
    '0690903967', 'parent.ismail0102@gmail.com', 'Khalid', 'Yacoub Al Mansour, Rabat', '0602714288', 'Asthme léger', '2022-11-30', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 103/600 : Ibrahim Zouiten
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('zouiten.ibrahim1-eleve@tarl.ma', 'zouiten2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Ibrahim', 'Zouiten', '2018-02-01', 'CE2', 'École TARL',
    '0610581074', 'parent.ibrahim0103@gmail.com', 'Nora', 'Mhamid, Rabat', '0601912626', 'Asthme léger', '2021-10-19', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 104/600 : Mustapha Benzineb
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('benzineb.mustapha-eleve@tarl.ma', 'benzineb2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Mustapha', 'Benzineb', '2018-05-07', 'CE2', 'École TARL',
    '0684025063', 'parent.mustapha0104@gmail.com', 'Mohamed', 'Bourgogne, Rabat', '0621653923', 'Allergie aux arachides', '2022-04-28', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 105/600 : Zineb Bennani
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('bennani.zineb1-eleve@tarl.ma', 'bennani2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Zineb', 'Bennani', '2017-05-31', 'CE2', 'École TARL',
    '0606170368', 'parent.zineb0105@gmail.com', 'Mohamed', 'Souissi, Rabat', '0614742945', 'Asthme léger', '2021-07-05', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 106/600 : Tahar El Idrissi
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('elidrissi.tahar-eleve@tarl.ma', 'elidrissi2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Tahar', 'El Idrissi', '2018-02-08', 'CE2', 'École TARL',
    '0671371048', 'parent.tahar0106@gmail.com', 'Ahmed', 'Yacoub Al Mansour, Rabat', '0663280237', 'Allergie pollen', '2025-02-02', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 107/600 : Hamza Boukili
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('boukili.hamza-eleve@tarl.ma', 'boukili2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Hamza', 'Boukili', '2018-04-01', 'CE2', 'École TARL',
    '0633918400', 'parent.hamza0107@gmail.com', 'Mohamed', 'Souissi, Rabat', '0671940242', 'Allergie pollen', '2022-09-15', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 108/600 : Rania Chakiri
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('chakiri.rania-eleve@tarl.ma', 'chakiri2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Rania', 'Chakiri', '2017-09-01', 'CE2', 'École TARL',
    '0607596104', 'parent.rania0108@gmail.com', 'Fatima', 'Tamesna, Rabat', '0680623392', 'Aucune', '2022-05-26', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 109/600 : Ibrahim El Haq
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('elhaq.ibrahim-eleve@tarl.ma', 'elhaq2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Ibrahim', 'El Haq', '2017-06-08', 'CE2', 'École TARL',
    '0651195713', 'parent.ibrahim0109@gmail.com', 'Nora', 'Bourgogne, Rabat', '0652291947', 'Allergie pollen', '2022-10-23', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 110/600 : Sofiane Toumi
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('toumi.sofiane-eleve@tarl.ma', 'toumi2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Sofiane', 'Toumi', '2018-04-01', 'CE2', 'École TARL',
    '0686717070', 'parent.sofiane0110@gmail.com', 'Hassan', 'Souissi, Rabat', '0616084138', 'Allergie pollen', '2024-05-19', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 111/600 : Salma El Haq
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('elhaq.salma-eleve@tarl.ma', 'elhaq2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Salma', 'El Haq', '2017-06-05', 'CE2', 'École TARL',
    '0632353684', 'parent.salma0111@gmail.com', 'Amina', 'Mhamid, Rabat', '0692021332', 'Aucune', '2024-10-15', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 112/600 : Hassan Ramdani
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('ramdani.hassan-eleve@tarl.ma', 'ramdani2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Hassan', 'Ramdani', '2017-09-22', 'CE2', 'École TARL',
    '0663973860', 'parent.hassan0112@gmail.com', 'Fatima', 'Ain Sbaâ, Rabat', '0601557222', 'Diabète', '2024-12-02', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 113/600 : Nora Saidi
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('saidi.nora-eleve@tarl.ma', 'saidi2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Nora', 'Saidi', '2018-03-20', 'CE2', 'École TARL',
    '0665590188', 'parent.nora0113@gmail.com', 'Khalid', 'Tamesna, Rabat', '0688364426', 'Asthme léger', '2020-05-06', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 114/600 : Hamza Faqihi
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('faqihi.hamza-eleve@tarl.ma', 'faqihi2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Hamza', 'Faqihi', '2017-04-05', 'CE2', 'École TARL',
    '0645870009', 'parent.hamza0114@gmail.com', 'Nora', 'Ain Sbaâ, Rabat', '0616851928', 'Aucune', '2024-05-27', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 115/600 : Fatima Bennani
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('bennani.fatima-eleve@tarl.ma', 'bennani2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Fatima', 'Bennani', '2018-01-12', 'CE2', 'École TARL',
    '0673947077', 'parent.fatima0115@gmail.com', 'Samira', 'Hay Nahda, Rabat', '0631261992', 'Asthme léger', '2023-03-31', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 116/600 : Bilal Haddad
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('haddad.bilal-eleve@tarl.ma', 'haddad2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Bilal', 'Haddad', '2018-01-15', 'CE2', 'École TARL',
    '0619486227', 'parent.bilal0116@gmail.com', 'Amina', 'Taddart, Rabat', '0681046676', 'Allergie aux arachides', '2023-06-09', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 117/600 : Hind Hakimi
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('hakimi.hind-eleve@tarl.ma', 'hakimi2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Hind', 'Hakimi', '2018-03-13', 'CE2', 'École TARL',
    '0630005306', 'parent.hind0117@gmail.com', 'Samira', 'Hay Nahda, Rabat', '0656546884', 'Aucune', '2021-11-01', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 118/600 : Anas Mouhoub
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('mouhoub.anas1-eleve@tarl.ma', 'mouhoub2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Anas', 'Mouhoub', '2018-03-13', 'CE2', 'École TARL',
    '0697800248', 'parent.anas0118@gmail.com', 'Hassan', 'Taddart, Rabat', '0641038895', 'Diabète', '2024-07-23', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 119/600 : Nada El Idrissi
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('elidrissi.nada-eleve@tarl.ma', 'elidrissi2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Nada', 'El Idrissi', '2017-09-17', 'CE2', 'École TARL',
    '0605370850', 'parent.nada0119@gmail.com', 'Fatima', 'Bourgogne, Rabat', '0616216512', 'Diabète', '2020-11-29', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 120/600 : Wafae El Fassi
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('elfassi.wafae-eleve@tarl.ma', 'elfassi2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Wafae', 'El Fassi', '2018-01-02', 'CE2', 'École TARL',
    '0647910821', 'parent.wafae0120@gmail.com', 'Khalid', 'Ain Sbaâ, Rabat', '0635146336', 'Aucune', '2024-07-23', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 121/600 : Hind Rais
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('rais.hind-eleve@tarl.ma', 'rais2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Hind', 'Rais', '2017-10-30', 'CE2', 'École TARL',
    '0673282291', 'parent.hind0121@gmail.com', 'Samira', 'Taddart, Rabat', '0608314012', 'Asthme léger', '2021-06-20', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 122/600 : Adam Faqihi
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('faqihi.adam-eleve@tarl.ma', 'faqihi2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Adam', 'Faqihi', '2017-09-02', 'CE2', 'École TARL',
    '0684028853', 'parent.adam0122@gmail.com', 'Nora', 'Mhamid, Rabat', '0634607848', 'Aucune', '2021-05-26', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 123/600 : Ismail Oulad
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('oulad.ismail-eleve@tarl.ma', 'oulad2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Ismail', 'Oulad', '2018-01-29', 'CE2', 'École TARL',
    '0601146126', 'parent.ismail0123@gmail.com', 'Amina', 'Hay Riad, Rabat', '0690007144', 'Aucune', '2022-08-26', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 124/600 : Yacine Toumi
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('toumi.yacine-eleve@tarl.ma', 'toumi2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Yacine', 'Toumi', '2017-04-12', 'CE2', 'École TARL',
    '0660631642', 'parent.yacine0124@gmail.com', 'Amina', 'Tamesna, Rabat', '0655355426', 'Asthme léger', '2020-06-10', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 125/600 : Mehdi Alami
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('alami.mehdi-eleve@tarl.ma', 'alami2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Mehdi', 'Alami', '2018-05-29', 'CE2', 'École TARL',
    '0639908160', 'parent.mehdi0125@gmail.com', 'Amina', 'Taddart, Rabat', '0628607130', 'Aucune', '2023-02-08', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 126/600 : Adam Boukili
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('boukili.adam-eleve@tarl.ma', 'boukili2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Adam', 'Boukili', '2018-01-22', 'CE2', 'École TARL',
    '0645783866', 'parent.adam0126@gmail.com', 'Amina', 'Taddart, Rabat', '0667999702', 'Diabète', '2024-04-01', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 127/600 : Ilyas Toumi
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('toumi.ilyas-eleve@tarl.ma', 'toumi2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Ilyas', 'Toumi', '2017-04-25', 'CE2', 'École TARL',
    '0694499003', 'parent.ilyas0127@gmail.com', 'Fatima', 'Agdal, Rabat', '0631553374', 'Aucune', '2022-06-13', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 128/600 : Ibrahim El Haq
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('elhaq.ibrahim1-eleve@tarl.ma', 'elhaq2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Ibrahim', 'El Haq', '2018-04-12', 'CE2', 'École TARL',
    '0623203369', 'parent.ibrahim0128@gmail.com', 'Khalid', 'Taddart, Rabat', '0699713996', 'Allergie aux arachides', '2023-09-20', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 129/600 : Lina Benzineb
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('benzineb.lina-eleve@tarl.ma', 'benzineb2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Lina', 'Benzineb', '2017-09-07', 'CE2', 'École TARL',
    '0624752290', 'parent.lina0129@gmail.com', 'Khalid', 'Hay Nahda, Rabat', '0647447700', 'Allergie pollen', '2022-03-04', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 130/600 : Hamza El Idrissi
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('elidrissi.hamza-eleve@tarl.ma', 'elidrissi2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Hamza', 'El Idrissi', '2017-03-08', 'CE2', 'École TARL',
    '0656428054', 'parent.hamza0130@gmail.com', 'Hassan', 'Tamesna, Rabat', '0652056474', 'Diabète', '2024-09-01', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 131/600 : Ilyas Zouiten
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('zouiten.ilyas-eleve@tarl.ma', 'zouiten2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Ilyas', 'Zouiten', '2018-03-28', 'CE2', 'École TARL',
    '0654522066', 'parent.ilyas0131@gmail.com', 'Fatima', 'Yacoub Al Mansour, Rabat', '0613393542', 'Allergie pollen', '2024-10-07', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 132/600 : Anas Ramdani
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('ramdani.anas-eleve@tarl.ma', 'ramdani2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Anas', 'Ramdani', '2017-11-22', 'CE2', 'École TARL',
    '0672719640', 'parent.anas0132@gmail.com', 'Fatima', 'Mhamid, Rabat', '0670873444', 'Allergie aux arachides', '2020-12-31', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 133/600 : Yacine Faqihi
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('faqihi.yacine-eleve@tarl.ma', 'faqihi2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Yacine', 'Faqihi', '2018-04-30', 'CE2', 'École TARL',
    '0673975256', 'parent.yacine0133@gmail.com', 'Hassan', 'Bourgogne, Rabat', '0652846174', 'Aucune', '2020-11-01', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 134/600 : Hind Alami
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('alami.hind-eleve@tarl.ma', 'alami2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Hind', 'Alami', '2018-03-06', 'CE2', 'École TARL',
    '0604639958', 'parent.hind0134@gmail.com', 'Nora', 'Agdal, Rabat', '0628321169', 'Allergie pollen', '2022-12-06', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 135/600 : Rayan Bennani
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('bennani.rayan1-eleve@tarl.ma', 'bennani2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Rayan', 'Bennani', '2017-10-31', 'CE2', 'École TARL',
    '0692516716', 'parent.rayan0135@gmail.com', 'Hassan', 'Agdal, Rabat', '0664974473', 'Diabète', '2023-03-28', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 136/600 : Mustapha Bennani
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('bennani.mustapha-eleve@tarl.ma', 'bennani2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Mustapha', 'Bennani', '2017-09-05', 'CE2', 'École TARL',
    '0640098234', 'parent.mustapha0136@gmail.com', 'Fatima', 'Mhamid, Rabat', '0698599709', 'Allergie aux arachides', '2023-09-16', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 137/600 : Nada El Fassi
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('elfassi.nada-eleve@tarl.ma', 'elfassi2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Nada', 'El Fassi', '2017-09-20', 'CE2', 'École TARL',
    '0643971807', 'parent.nada0137@gmail.com', 'Khalid', 'Hay Nahda, Rabat', '0650391370', 'Aucune', '2023-04-29', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 138/600 : Fatima Toumi
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('toumi.fatima-eleve@tarl.ma', 'toumi2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Fatima', 'Toumi', '2017-08-29', 'CE2', 'École TARL',
    '0639436971', 'parent.fatima0138@gmail.com', 'Nora', 'Souissi, Rabat', '0628561969', 'Asthme léger', '2023-09-21', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 139/600 : Othmane Faqihi
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('faqihi.othmane-eleve@tarl.ma', 'faqihi2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Othmane', 'Faqihi', '2017-02-25', 'CE2', 'École TARL',
    '0682705987', 'parent.othmane0139@gmail.com', 'Amina', 'Hay Nahda, Rabat', '0609600761', 'Allergie pollen', '2025-02-02', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 140/600 : Aya Chakiri
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('chakiri.aya-eleve@tarl.ma', 'chakiri2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Aya', 'Chakiri', '2017-04-21', 'CE2', 'École TARL',
    '0600135180', 'parent.aya0140@gmail.com', 'Amina', 'Hay Nahda, Rabat', '0694357861', 'Allergie aux arachides', '2020-11-18', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 141/600 : Omar El Haq
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('elhaq.omar-eleve@tarl.ma', 'elhaq2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Omar', 'El Haq', '2017-05-01', 'CE2', 'École TARL',
    '0602732829', 'parent.omar0141@gmail.com', 'Ahmed', 'Agdal, Rabat', '0650943024', 'Aucune', '2020-10-29', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 142/600 : Kenza Bennani
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('bennani.kenza-eleve@tarl.ma', 'bennani2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Kenza', 'Bennani', '2018-02-19', 'CE2', 'École TARL',
    '0675116078', 'parent.kenza0142@gmail.com', 'Ahmed', 'Bourgogne, Rabat', '0611315849', 'Allergie pollen', '2021-08-08', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 143/600 : Hamza Chakiri
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('chakiri.hamza-eleve@tarl.ma', 'chakiri2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Hamza', 'Chakiri', '2018-01-08', 'CE2', 'École TARL',
    '0613838769', 'parent.hamza0143@gmail.com', 'Fatima', 'Agdal, Rabat', '0609838027', 'Allergie aux arachides', '2025-02-18', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 144/600 : Meryem Toumi
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('toumi.meryem-eleve@tarl.ma', 'toumi2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Meryem', 'Toumi', '2017-07-02', 'CE2', 'École TARL',
    '0617798226', 'parent.meryem0144@gmail.com', 'Fatima', 'Yacoub Al Mansour, Rabat', '0650454198', 'Aucune', '2022-06-21', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 145/600 : Aya Bensaid
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('bensaid.aya-eleve@tarl.ma', 'bensaid2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Aya', 'Bensaid', '2017-07-29', 'CE2', 'École TARL',
    '0615457673', 'parent.aya0145@gmail.com', 'Ahmed', 'Hay Riad, Rabat', '0652712432', 'Allergie pollen', '2021-09-20', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 146/600 : Nora Haddad
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('haddad.nora-eleve@tarl.ma', 'haddad2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Nora', 'Haddad', '2017-12-31', 'CE2', 'École TARL',
    '0643447820', 'parent.nora0146@gmail.com', 'Fatima', 'Mhamid, Rabat', '0672485462', 'Allergie pollen', '2022-08-16', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 147/600 : Sara Faqihi
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('faqihi.sara-eleve@tarl.ma', 'faqihi2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Sara', 'Faqihi', '2017-07-14', 'CE2', 'École TARL',
    '0606799184', 'parent.sara0147@gmail.com', 'Mohamed', 'Ain Sbaâ, Rabat', '0642720251', 'Allergie pollen', '2021-11-21', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 148/600 : Salma Bensaid
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('bensaid.salma-eleve@tarl.ma', 'bensaid2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Salma', 'Bensaid', '2017-03-10', 'CE2', 'École TARL',
    '0615987897', 'parent.salma0148@gmail.com', 'Hassan', 'Yacoub Al Mansour, Rabat', '0610052779', 'Allergie aux arachides', '2022-08-25', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 149/600 : Rayan Hakimi
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('hakimi.rayan-eleve@tarl.ma', 'hakimi2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Rayan', 'Hakimi', '2018-01-31', 'CE2', 'École TARL',
    '0656890679', 'parent.rayan0149@gmail.com', 'Khalid', 'Bourgogne, Rabat', '0685761854', 'Allergie aux arachides', '2020-09-20', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 150/600 : Sara Kabbaj
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('kabbaj.sara-eleve@tarl.ma', 'kabbaj2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Sara', 'Kabbaj', '2018-03-26', 'CE2', 'École TARL',
    '0688445956', 'parent.sara0150@gmail.com', 'Fatima', 'Agdal, Rabat', '0678507247', 'Diabète', '2024-08-28', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 151/600 : Sofia Benzineb
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('benzineb.sofia-eleve@tarl.ma', 'benzineb2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Sofia', 'Benzineb', '2017-06-21', 'CE2', 'École TARL',
    '0638766608', 'parent.sofia0151@gmail.com', 'Ahmed', 'Tamesna, Rabat', '0621229677', 'Diabète', '2021-03-28', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 152/600 : Nada Bensaid
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('bensaid.nada-eleve@tarl.ma', 'bensaid2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Nada', 'Bensaid', '2017-09-03', 'CE2', 'École TARL',
    '0604883335', 'parent.nada0152@gmail.com', 'Fatima', 'Hay Nahda, Rabat', '0664847057', 'Aucune', '2025-01-02', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 153/600 : Samira Kabbaj
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('kabbaj.samira-eleve@tarl.ma', 'kabbaj2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Samira', 'Kabbaj', '2017-04-20', 'CE2', 'École TARL',
    '0660395069', 'parent.samira0153@gmail.com', 'Amina', 'Mhamid, Rabat', '0658694342', 'Allergie pollen', '2022-02-13', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 154/600 : Anas Faqihi
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('faqihi.anas1-eleve@tarl.ma', 'faqihi2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Anas', 'Faqihi', '2018-05-05', 'CE2', 'École TARL',
    '0620649243', 'parent.anas0154@gmail.com', 'Samira', 'Agdal, Rabat', '0626631248', 'Allergie aux arachides', '2023-10-13', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 155/600 : Youssef Mouhoub
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('mouhoub.youssef-eleve@tarl.ma', 'mouhoub2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Youssef', 'Mouhoub', '2017-03-13', 'CE2', 'École TARL',
    '0694610211', 'parent.youssef0155@gmail.com', 'Amina', 'Souissi, Rabat', '0699974932', 'Asthme léger', '2024-09-24', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 156/600 : Othmane Bennani
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('bennani.othmane1-eleve@tarl.ma', 'bennani2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Othmane', 'Bennani', '2018-03-05', 'CE2', 'École TARL',
    '0611182528', 'parent.othmane0156@gmail.com', 'Mohamed', 'Hay Riad, Rabat', '0650865962', 'Allergie pollen', '2024-08-07', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 157/600 : Hassan Zouiten
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('zouiten.hassan-eleve@tarl.ma', 'zouiten2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Hassan', 'Zouiten', '2017-11-02', 'CE2', 'École TARL',
    '0691771332', 'parent.hassan0157@gmail.com', 'Mohamed', 'Ain Sbaâ, Rabat', '0668636636', 'Diabète', '2022-12-22', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 158/600 : Meryem Zouiten
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('zouiten.meryem1-eleve@tarl.ma', 'zouiten2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Meryem', 'Zouiten', '2018-02-24', 'CE2', 'École TARL',
    '0650151065', 'parent.meryem0158@gmail.com', 'Samira', 'Hay Riad, Rabat', '0637683888', 'Allergie aux arachides', '2021-11-20', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 159/600 : Hassan Bensaid
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('bensaid.hassan-eleve@tarl.ma', 'bensaid2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Hassan', 'Bensaid', '2018-01-20', 'CE2', 'École TARL',
    '0605449329', 'parent.hassan0159@gmail.com', 'Fatima', 'Ain Sbaâ, Rabat', '0645418035', 'Diabète', '2021-03-21', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 160/600 : Hind Alami
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('alami.hind1-eleve@tarl.ma', 'alami2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Hind', 'Alami', '2017-05-15', 'CE2', 'École TARL',
    '0665803189', 'parent.hind0160@gmail.com', 'Khalid', 'Souissi, Rabat', '0621114696', 'Aucune', '2023-08-18', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 161/600 : Fatima El Haq
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('elhaq.fatima-eleve@tarl.ma', 'elhaq2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Fatima', 'El Haq', '2018-04-12', 'CE2', 'École TARL',
    '0663256877', 'parent.fatima0161@gmail.com', 'Samira', 'Tamesna, Rabat', '0658767566', 'Asthme léger', '2022-04-10', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 162/600 : Fatima Faqihi
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('faqihi.fatima-eleve@tarl.ma', 'faqihi2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Fatima', 'Faqihi', '2017-09-15', 'CE2', 'École TARL',
    '0672023738', 'parent.fatima0162@gmail.com', 'Samira', 'Yacoub Al Mansour, Rabat', '0642615178', 'Asthme léger', '2023-01-17', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 163/600 : Nada Bennani
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('bennani.nada-eleve@tarl.ma', 'bennani2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Nada', 'Bennani', '2017-05-04', 'CE2', 'École TARL',
    '0697324395', 'parent.nada0163@gmail.com', 'Nora', 'Yacoub Al Mansour, Rabat', '0675529113', 'Aucune', '2020-12-29', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 164/600 : Hamza Bennani
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('bennani.hamza-eleve@tarl.ma', 'bennani2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Hamza', 'Bennani', '2017-07-05', 'CE2', 'École TARL',
    '0647010352', 'parent.hamza0164@gmail.com', 'Fatima', 'Hay Nahda, Rabat', '0626101087', 'Asthme léger', '2020-11-08', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 165/600 : Ilham Rais
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('rais.ilham-eleve@tarl.ma', 'rais2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Ilham', 'Rais', '2017-12-22', 'CE2', 'École TARL',
    '0655872471', 'parent.ilham0165@gmail.com', 'Nora', 'Ain Sbaâ, Rabat', '0684847020', 'Asthme léger', '2024-08-31', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 166/600 : Aya Saidi
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('saidi.aya-eleve@tarl.ma', 'saidi2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Aya', 'Saidi', '2017-06-10', 'CE2', 'École TARL',
    '0638329847', 'parent.aya0166@gmail.com', 'Amina', 'Agdal, Rabat', '0629960687', 'Diabète', '2021-02-18', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 167/600 : Ilham El Haq
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('elhaq.ilham-eleve@tarl.ma', 'elhaq2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Ilham', 'El Haq', '2017-10-21', 'CE2', 'École TARL',
    '0690894201', 'parent.ilham0167@gmail.com', 'Khalid', 'Souissi, Rabat', '0686346302', 'Allergie pollen', '2022-08-08', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 168/600 : Samira Toumi
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('toumi.samira1-eleve@tarl.ma', 'toumi2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Samira', 'Toumi', '2018-01-14', 'CE2', 'École TARL',
    '0660385499', 'parent.samira0168@gmail.com', 'Khalid', 'Mhamid, Rabat', '0662343189', 'Aucune', '2022-10-07', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 169/600 : Lina Ramdani
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('ramdani.lina-eleve@tarl.ma', 'ramdani2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Lina', 'Ramdani', '2017-03-07', 'CE2', 'École TARL',
    '0602387544', 'parent.lina0169@gmail.com', 'Ahmed', 'Taddart, Rabat', '0625021272', 'Allergie aux arachides', '2025-03-15', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 170/600 : Nada Oulad
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('oulad.nada-eleve@tarl.ma', 'oulad2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Nada', 'Oulad', '2017-05-31', 'CE2', 'École TARL',
    '0628000525', 'parent.nada0170@gmail.com', 'Nora', 'Taddart, Rabat', '0638716416', 'Allergie pollen', '2022-04-15', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 171/600 : Sara Bennani
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('bennani.sara-eleve@tarl.ma', 'bennani2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Sara', 'Bennani', '2017-11-23', 'CE2', 'École TARL',
    '0611377043', 'parent.sara0171@gmail.com', 'Amina', 'Mhamid, Rabat', '0655587236', 'Asthme léger', '2020-07-27', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 172/600 : Hassan Zouiten
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('zouiten.hassan1-eleve@tarl.ma', 'zouiten2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Hassan', 'Zouiten', '2017-12-07', 'CE2', 'École TARL',
    '0694398248', 'parent.hassan0172@gmail.com', 'Ahmed', 'Bourgogne, Rabat', '0615526123', 'Asthme léger', '2024-12-11', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 173/600 : Sofia Faqihi
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('faqihi.sofia-eleve@tarl.ma', 'faqihi2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Sofia', 'Faqihi', '2018-04-11', 'CE2', 'École TARL',
    '0616530041', 'parent.sofia0173@gmail.com', 'Nora', 'Agdal, Rabat', '0637873747', 'Asthme léger', '2025-03-15', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 174/600 : Sofiane Ramdani
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('ramdani.sofiane-eleve@tarl.ma', 'ramdani2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Sofiane', 'Ramdani', '2017-03-04', 'CE2', 'École TARL',
    '0657558006', 'parent.sofiane0174@gmail.com', 'Fatima', 'Souissi, Rabat', '0646903904', 'Allergie pollen', '2021-07-12', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 175/600 : Rayan Ramdani
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('ramdani.rayan-eleve@tarl.ma', 'ramdani2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Rayan', 'Ramdani', '2018-05-26', 'CE2', 'École TARL',
    '0645393578', 'parent.rayan0175@gmail.com', 'Amina', 'Agdal, Rabat', '0606058523', 'Asthme léger', '2021-06-03', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 176/600 : Omar Saidi
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('saidi.omar1-eleve@tarl.ma', 'saidi2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Omar', 'Saidi', '2018-03-06', 'CE2', 'École TARL',
    '0606074871', 'parent.omar0176@gmail.com', 'Samira', 'Hay Nahda, Rabat', '0669331971', 'Aucune', '2024-09-15', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 177/600 : Hind Oulad
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('oulad.hind-eleve@tarl.ma', 'oulad2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Hind', 'Oulad', '2018-01-24', 'CE2', 'École TARL',
    '0671221095', 'parent.hind0177@gmail.com', 'Ahmed', 'Taddart, Rabat', '0675196554', 'Allergie pollen', '2021-04-16', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 178/600 : Hamza Bensaid
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('bensaid.hamza-eleve@tarl.ma', 'bensaid2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Hamza', 'Bensaid', '2017-09-03', 'CE2', 'École TARL',
    '0644636105', 'parent.hamza0178@gmail.com', 'Nora', 'Ain Sbaâ, Rabat', '0634719925', 'Allergie pollen', '2021-05-02', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 179/600 : Youssef Zouiten
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('zouiten.youssef-eleve@tarl.ma', 'zouiten2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Youssef', 'Zouiten', '2017-08-24', 'CE2', 'École TARL',
    '0614063632', 'parent.youssef0179@gmail.com', 'Ahmed', 'Agdal, Rabat', '0648024170', 'Allergie pollen', '2022-04-18', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 180/600 : Mehdi Alami
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('alami.mehdi1-eleve@tarl.ma', 'alami2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Mehdi', 'Alami', '2017-07-26', 'CE2', 'École TARL',
    '0664437995', 'parent.mehdi0180@gmail.com', 'Fatima', 'Hay Riad, Rabat', '0625528332', 'Diabète', '2021-01-01', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 181/600 : Omar Alami
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('alami.omar-eleve@tarl.ma', 'alami2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Omar', 'Alami', '2017-12-18', 'CE2', 'École TARL',
    '0647064231', 'parent.omar0181@gmail.com', 'Ahmed', 'Taddart, Rabat', '0653952952', 'Asthme léger', '2023-07-08', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 182/600 : Mustapha Mouhoub
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('mouhoub.mustapha-eleve@tarl.ma', 'mouhoub2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Mustapha', 'Mouhoub', '2018-02-02', 'CE2', 'École TARL',
    '0665742756', 'parent.mustapha0182@gmail.com', 'Nora', 'Hay Riad, Rabat', '0601448928', 'Asthme léger', '2021-09-08', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 183/600 : Imane Chakiri
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('chakiri.imane-eleve@tarl.ma', 'chakiri2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Imane', 'Chakiri', '2017-06-06', 'CE2', 'École TARL',
    '0620755619', 'parent.imane0183@gmail.com', 'Khalid', 'Taddart, Rabat', '0636151283', 'Aucune', '2022-04-29', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 184/600 : Yacine Faqihi
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('faqihi.yacine1-eleve@tarl.ma', 'faqihi2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Yacine', 'Faqihi', '2018-02-17', 'CE2', 'École TARL',
    '0645555726', 'parent.yacine0184@gmail.com', 'Mohamed', 'Hay Nahda, Rabat', '0647737791', 'Diabète', '2020-07-20', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 185/600 : Aya El Haq
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('elhaq.aya-eleve@tarl.ma', 'elhaq2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Aya', 'El Haq', '2018-05-15', 'CE2', 'École TARL',
    '0606459737', 'parent.aya0185@gmail.com', 'Ahmed', 'Tamesna, Rabat', '0627093258', 'Diabète', '2024-04-08', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 186/600 : Kenza Chakiri
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('chakiri.kenza-eleve@tarl.ma', 'chakiri2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Kenza', 'Chakiri', '2017-05-29', 'CE2', 'École TARL',
    '0667623443', 'parent.kenza0186@gmail.com', 'Khalid', 'Yacoub Al Mansour, Rabat', '0672299558', 'Diabète', '2021-05-31', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 187/600 : Nadir Faqihi
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('faqihi.nadir-eleve@tarl.ma', 'faqihi2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Nadir', 'Faqihi', '2017-03-29', 'CE2', 'École TARL',
    '0698473938', 'parent.nadir0187@gmail.com', 'Nora', 'Ain Sbaâ, Rabat', '0648041802', 'Allergie aux arachides', '2025-01-03', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 188/600 : Sofiane Ramdani
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('ramdani.sofiane1-eleve@tarl.ma', 'ramdani2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Sofiane', 'Ramdani', '2017-08-09', 'CE2', 'École TARL',
    '0660697189', 'parent.sofiane0188@gmail.com', 'Nora', 'Taddart, Rabat', '0632776379', 'Allergie aux arachides', '2023-02-22', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 189/600 : Kenza El Idrissi
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('elidrissi.kenza-eleve@tarl.ma', 'elidrissi2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Kenza', 'El Idrissi', '2017-06-18', 'CE2', 'École TARL',
    '0650783057', 'parent.kenza0189@gmail.com', 'Fatima', 'Agdal, Rabat', '0620219501', 'Aucune', '2022-10-01', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 190/600 : Nada Hakimi
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('hakimi.nada-eleve@tarl.ma', 'hakimi2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Nada', 'Hakimi', '2018-04-07', 'CE2', 'École TARL',
    '0615292143', 'parent.nada0190@gmail.com', 'Ahmed', 'Tamesna, Rabat', '0694775216', 'Asthme léger', '2021-01-11', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 191/600 : Wafae Rais
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('rais.wafae-eleve@tarl.ma', 'rais2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Wafae', 'Rais', '2018-03-20', 'CE2', 'École TARL',
    '0613764046', 'parent.wafae0191@gmail.com', 'Hassan', 'Tamesna, Rabat', '0675448638', 'Aucune', '2023-11-03', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 192/600 : Othmane Toumi
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('toumi.othmane-eleve@tarl.ma', 'toumi2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Othmane', 'Toumi', '2017-10-16', 'CE2', 'École TARL',
    '0694748832', 'parent.othmane0192@gmail.com', 'Samira', 'Souissi, Rabat', '0685951939', 'Asthme léger', '2025-01-22', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 193/600 : Ilyas Mouhoub
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('mouhoub.ilyas-eleve@tarl.ma', 'mouhoub2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Ilyas', 'Mouhoub', '2018-03-28', 'CE2', 'École TARL',
    '0620081776', 'parent.ilyas0193@gmail.com', 'Ahmed', 'Yacoub Al Mansour, Rabat', '0699974075', 'Allergie pollen', '2021-09-01', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 194/600 : Ismail El Idrissi
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('elidrissi.ismail-eleve@tarl.ma', 'elidrissi2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Ismail', 'El Idrissi', '2018-02-18', 'CE2', 'École TARL',
    '0654281258', 'parent.ismail0194@gmail.com', 'Khalid', 'Agdal, Rabat', '0670770261', 'Asthme léger', '2024-04-22', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 195/600 : Wafae El Idrissi
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('elidrissi.wafae-eleve@tarl.ma', 'elidrissi2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Wafae', 'El Idrissi', '2017-06-25', 'CE2', 'École TARL',
    '0656067875', 'parent.wafae0195@gmail.com', 'Fatima', 'Hay Riad, Rabat', '0669417384', 'Allergie aux arachides', '2024-01-08', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 196/600 : Othmane El Idrissi
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('elidrissi.othmane-eleve@tarl.ma', 'elidrissi2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Othmane', 'El Idrissi', '2017-11-11', 'CE2', 'École TARL',
    '0686591093', 'parent.othmane0196@gmail.com', 'Ahmed', 'Tamesna, Rabat', '0653619527', 'Diabète', '2020-06-14', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 197/600 : Nora Benzineb
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('benzineb.nora-eleve@tarl.ma', 'benzineb2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Nora', 'Benzineb', '2017-07-15', 'CE2', 'École TARL',
    '0645972121', 'parent.nora0197@gmail.com', 'Khalid', 'Agdal, Rabat', '0623096043', 'Aucune', '2022-04-14', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 198/600 : Othmane Alami
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('alami.othmane1-eleve@tarl.ma', 'alami2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Othmane', 'Alami', '2017-05-14', 'CE2', 'École TARL',
    '0658644255', 'parent.othmane0198@gmail.com', 'Fatima', 'Mhamid, Rabat', '0615045812', 'Allergie pollen', '2021-08-01', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 199/600 : Ilham Bensaid
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('bensaid.ilham-eleve@tarl.ma', 'bensaid2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Ilham', 'Bensaid', '2017-11-02', 'CE2', 'École TARL',
    '0692205892', 'parent.ilham0199@gmail.com', 'Fatima', 'Agdal, Rabat', '0680234173', 'Diabète', '2021-11-07', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 200/600 : Bilal Mouhoub
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('mouhoub.bilal-eleve@tarl.ma', 'mouhoub2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Bilal', 'Mouhoub', '2018-01-28', 'CE2', 'École TARL',
    '0647612587', 'parent.bilal0200@gmail.com', 'Ahmed', 'Ain Sbaâ, Rabat', '0603362296', 'Aucune', '2023-06-30', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;


-- ======================================
-- NIVEAU CE3 (100 élèves)
-- ======================================

-- Élève 201/600 : Ilham Zouiten
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('zouiten.ilham-eleve@tarl.ma', 'zouiten2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Ilham', 'Zouiten', '2016-04-16', 'CE3', 'École TARL',
    '0604907847', 'parent.ilham0201@gmail.com', 'Ahmed', 'Yacoub Al Mansour, Rabat', '0650529992', 'Allergie aux arachides', '2021-05-19', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 202/600 : Ghita Ramdani
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('ramdani.ghita1-eleve@tarl.ma', 'ramdani2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Ghita', 'Ramdani', '2016-10-15', 'CE3', 'École TARL',
    '0644133601', 'parent.ghita0202@gmail.com', 'Hassan', 'Mhamid, Rabat', '0674723358', 'Diabète', '2021-12-06', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 203/600 : Hamza Bensaid
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('bensaid.hamza1-eleve@tarl.ma', 'bensaid2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Hamza', 'Bensaid', '2017-02-25', 'CE3', 'École TARL',
    '0676315192', 'parent.hamza0203@gmail.com', 'Samira', 'Mhamid, Rabat', '0699905829', 'Asthme léger', '2023-03-19', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 204/600 : Meryem Ramdani
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('ramdani.meryem-eleve@tarl.ma', 'ramdani2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Meryem', 'Ramdani', '2016-05-18', 'CE3', 'École TARL',
    '0604167062', 'parent.meryem0204@gmail.com', 'Nora', 'Taddart, Rabat', '0691263528', 'Allergie pollen', '2023-08-02', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 205/600 : Ghita Bennani
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('bennani.ghita1-eleve@tarl.ma', 'bennani2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Ghita', 'Bennani', '2017-02-24', 'CE3', 'École TARL',
    '0675213338', 'parent.ghita0205@gmail.com', 'Fatima', 'Ain Sbaâ, Rabat', '0647250656', 'Diabète', '2024-10-23', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 206/600 : Ismail Haddad
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('haddad.ismail-eleve@tarl.ma', 'haddad2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Ismail', 'Haddad', '2016-10-07', 'CE3', 'École TARL',
    '0648517797', 'parent.ismail0206@gmail.com', 'Fatima', 'Tamesna, Rabat', '0679562894', 'Allergie aux arachides', '2021-05-29', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 207/600 : Nora Zouiten
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('zouiten.nora-eleve@tarl.ma', 'zouiten2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Nora', 'Zouiten', '2016-11-24', 'CE3', 'École TARL',
    '0616938577', 'parent.nora0207@gmail.com', 'Amina', 'Agdal, Rabat', '0671320472', 'Diabète', '2021-12-01', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 208/600 : Tahar Mouhoub
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('mouhoub.tahar1-eleve@tarl.ma', 'mouhoub2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Tahar', 'Mouhoub', '2016-06-22', 'CE3', 'École TARL',
    '0622291528', 'parent.tahar0208@gmail.com', 'Samira', 'Hay Nahda, Rabat', '0672153815', 'Allergie aux arachides', '2024-08-08', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 209/600 : Lina Hakimi
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('hakimi.lina-eleve@tarl.ma', 'hakimi2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Lina', 'Hakimi', '2016-09-06', 'CE3', 'École TARL',
    '0651075776', 'parent.lina0209@gmail.com', 'Amina', 'Agdal, Rabat', '0602400593', 'Diabète', '2022-05-18', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 210/600 : Rania El Fassi
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('elfassi.rania-eleve@tarl.ma', 'elfassi2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Rania', 'El Fassi', '2016-06-07', 'CE3', 'École TARL',
    '0604648109', 'parent.rania0210@gmail.com', 'Nora', 'Mhamid, Rabat', '0686447579', 'Asthme léger', '2022-10-13', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 211/600 : Bilal Bensaid
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('bensaid.bilal-eleve@tarl.ma', 'bensaid2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Bilal', 'Bensaid', '2016-10-06', 'CE3', 'École TARL',
    '0695148178', 'parent.bilal0211@gmail.com', 'Nora', 'Ain Sbaâ, Rabat', '0693334239', 'Aucune', '2020-12-04', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 212/600 : Wafae Haddad
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('haddad.wafae-eleve@tarl.ma', 'haddad2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Wafae', 'Haddad', '2016-05-31', 'CE3', 'École TARL',
    '0688417228', 'parent.wafae0212@gmail.com', 'Nora', 'Ain Sbaâ, Rabat', '0635580889', 'Aucune', '2025-02-07', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 213/600 : Aya Bennani
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('bennani.aya-eleve@tarl.ma', 'bennani2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Aya', 'Bennani', '2017-05-22', 'CE3', 'École TARL',
    '0615431450', 'parent.aya0213@gmail.com', 'Samira', 'Yacoub Al Mansour, Rabat', '0642226250', 'Allergie aux arachides', '2024-12-31', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 214/600 : Ismail Haddad
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('haddad.ismail1-eleve@tarl.ma', 'haddad2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Ismail', 'Haddad', '2017-04-09', 'CE3', 'École TARL',
    '0650572040', 'parent.ismail0214@gmail.com', 'Amina', 'Tamesna, Rabat', '0666735739', 'Asthme léger', '2021-09-12', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 215/600 : Rayan Ramdani
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('ramdani.rayan1-eleve@tarl.ma', 'ramdani2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Rayan', 'Ramdani', '2016-07-08', 'CE3', 'École TARL',
    '0691200332', 'parent.rayan0215@gmail.com', 'Amina', 'Taddart, Rabat', '0624010484', 'Aucune', '2020-11-19', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 216/600 : Adam El Fassi
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('elfassi.adam-eleve@tarl.ma', 'elfassi2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Adam', 'El Fassi', '2017-05-20', 'CE3', 'École TARL',
    '0688175884', 'parent.adam0216@gmail.com', 'Ahmed', 'Ain Sbaâ, Rabat', '0602179894', 'Aucune', '2022-04-01', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 217/600 : Laila Chakiri
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('chakiri.laila-eleve@tarl.ma', 'chakiri2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Laila', 'Chakiri', '2016-04-28', 'CE3', 'École TARL',
    '0665844928', 'parent.laila0217@gmail.com', 'Hassan', 'Yacoub Al Mansour, Rabat', '0692346447', 'Aucune', '2021-07-04', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 218/600 : Ismail Hakimi
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('hakimi.ismail-eleve@tarl.ma', 'hakimi2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Ismail', 'Hakimi', '2016-02-18', 'CE3', 'École TARL',
    '0678392979', 'parent.ismail0218@gmail.com', 'Amina', 'Bourgogne, Rabat', '0607594745', 'Allergie aux arachides', '2020-09-07', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 219/600 : Hassan El Fassi
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('elfassi.hassan-eleve@tarl.ma', 'elfassi2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Hassan', 'El Fassi', '2016-02-16', 'CE3', 'École TARL',
    '0691937240', 'parent.hassan0219@gmail.com', 'Fatima', 'Ain Sbaâ, Rabat', '0651282642', 'Asthme léger', '2025-02-25', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 220/600 : Rayan Ramdani
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('ramdani.rayan2-eleve@tarl.ma', 'ramdani2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Rayan', 'Ramdani', '2016-04-23', 'CE3', 'École TARL',
    '0659179377', 'parent.rayan0220@gmail.com', 'Mohamed', 'Agdal, Rabat', '0642507152', 'Aucune', '2023-10-17', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 221/600 : Rania Ramdani
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('ramdani.rania-eleve@tarl.ma', 'ramdani2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Rania', 'Ramdani', '2016-09-01', 'CE3', 'École TARL',
    '0687992343', 'parent.rania0221@gmail.com', 'Mohamed', 'Bourgogne, Rabat', '0631128471', 'Allergie aux arachides', '2023-08-10', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 222/600 : Ayoub Alami
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('alami.ayoub-eleve@tarl.ma', 'alami2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Ayoub', 'Alami', '2016-10-25', 'CE3', 'École TARL',
    '0654301685', 'parent.ayoub0222@gmail.com', 'Khalid', 'Mhamid, Rabat', '0627457010', 'Allergie aux arachides', '2024-08-05', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 223/600 : Sofia Mouhoub
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('mouhoub.sofia-eleve@tarl.ma', 'mouhoub2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Sofia', 'Mouhoub', '2016-02-18', 'CE3', 'École TARL',
    '0674030361', 'parent.sofia0223@gmail.com', 'Khalid', 'Hay Nahda, Rabat', '0636344601', 'Asthme léger', '2024-10-29', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 224/600 : Nadir Toumi
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('toumi.nadir-eleve@tarl.ma', 'toumi2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Nadir', 'Toumi', '2017-03-17', 'CE3', 'École TARL',
    '0628439815', 'parent.nadir0224@gmail.com', 'Hassan', 'Agdal, Rabat', '0622225698', 'Allergie aux arachides', '2021-07-20', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 225/600 : Ghita Benzineb
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('benzineb.ghita-eleve@tarl.ma', 'benzineb2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Ghita', 'Benzineb', '2016-08-05', 'CE3', 'École TARL',
    '0699330987', 'parent.ghita0225@gmail.com', 'Ahmed', 'Ain Sbaâ, Rabat', '0668065246', 'Asthme léger', '2023-08-22', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 226/600 : Adam Oulad
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('oulad.adam-eleve@tarl.ma', 'oulad2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Adam', 'Oulad', '2016-10-24', 'CE3', 'École TARL',
    '0632209332', 'parent.adam0226@gmail.com', 'Hassan', 'Ain Sbaâ, Rabat', '0691797013', 'Asthme léger', '2024-01-08', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 227/600 : Mustapha Zouiten
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('zouiten.mustapha-eleve@tarl.ma', 'zouiten2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Mustapha', 'Zouiten', '2017-05-16', 'CE3', 'École TARL',
    '0622663671', 'parent.mustapha0227@gmail.com', 'Hassan', 'Agdal, Rabat', '0603936290', 'Allergie aux arachides', '2022-01-04', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 228/600 : Salma Faqihi
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('faqihi.salma-eleve@tarl.ma', 'faqihi2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Salma', 'Faqihi', '2016-03-08', 'CE3', 'École TARL',
    '0655552166', 'parent.salma0228@gmail.com', 'Samira', 'Ain Sbaâ, Rabat', '0692700017', 'Aucune', '2024-10-23', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 229/600 : Samira Hakimi
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('hakimi.samira-eleve@tarl.ma', 'hakimi2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Samira', 'Hakimi', '2016-07-24', 'CE3', 'École TARL',
    '0632423461', 'parent.samira0229@gmail.com', 'Mohamed', 'Hay Riad, Rabat', '0651844150', 'Allergie aux arachides', '2021-10-19', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 230/600 : Samira Zouiten
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('zouiten.samira-eleve@tarl.ma', 'zouiten2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Samira', 'Zouiten', '2016-12-02', 'CE3', 'École TARL',
    '0661209570', 'parent.samira0230@gmail.com', 'Ahmed', 'Agdal, Rabat', '0675803993', 'Aucune', '2023-09-20', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 231/600 : Ilyas Oulad
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('oulad.ilyas-eleve@tarl.ma', 'oulad2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Ilyas', 'Oulad', '2016-11-17', 'CE3', 'École TARL',
    '0697857279', 'parent.ilyas0231@gmail.com', 'Amina', 'Agdal, Rabat', '0695538154', 'Asthme léger', '2023-01-24', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 232/600 : Laila Oulad
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('oulad.laila-eleve@tarl.ma', 'oulad2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Laila', 'Oulad', '2016-04-18', 'CE3', 'École TARL',
    '0657870203', 'parent.laila0232@gmail.com', 'Ahmed', 'Taddart, Rabat', '0639831684', 'Aucune', '2025-02-20', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 233/600 : Hamza Bennani
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('bennani.hamza1-eleve@tarl.ma', 'bennani2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Hamza', 'Bennani', '2017-01-21', 'CE3', 'École TARL',
    '0666480746', 'parent.hamza0233@gmail.com', 'Mohamed', 'Taddart, Rabat', '0663001507', 'Allergie pollen', '2021-09-12', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 234/600 : Kenza Saidi
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('saidi.kenza-eleve@tarl.ma', 'saidi2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Kenza', 'Saidi', '2017-02-01', 'CE3', 'École TARL',
    '0605605738', 'parent.kenza0234@gmail.com', 'Khalid', 'Tamesna, Rabat', '0654739458', 'Allergie aux arachides', '2022-01-11', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 235/600 : Meryem Toumi
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('toumi.meryem1-eleve@tarl.ma', 'toumi2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Meryem', 'Toumi', '2017-02-24', 'CE3', 'École TARL',
    '0697321463', 'parent.meryem0235@gmail.com', 'Samira', 'Ain Sbaâ, Rabat', '0601579228', 'Allergie aux arachides', '2020-12-27', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 236/600 : Fatima Alami
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('alami.fatima-eleve@tarl.ma', 'alami2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Fatima', 'Alami', '2016-07-20', 'CE3', 'École TARL',
    '0676661790', 'parent.fatima0236@gmail.com', 'Fatima', 'Taddart, Rabat', '0652137090', 'Diabète', '2022-05-28', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 237/600 : Lina Toumi
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('toumi.lina-eleve@tarl.ma', 'toumi2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Lina', 'Toumi', '2016-12-05', 'CE3', 'École TARL',
    '0607382611', 'parent.lina0237@gmail.com', 'Mohamed', 'Mhamid, Rabat', '0632450321', 'Asthme léger', '2020-07-09', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 238/600 : Mustapha Chakiri
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('chakiri.mustapha-eleve@tarl.ma', 'chakiri2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Mustapha', 'Chakiri', '2016-10-18', 'CE3', 'École TARL',
    '0627474746', 'parent.mustapha0238@gmail.com', 'Ahmed', 'Hay Nahda, Rabat', '0649903429', 'Aucune', '2022-02-27', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 239/600 : Adam Chakiri
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('chakiri.adam-eleve@tarl.ma', 'chakiri2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Adam', 'Chakiri', '2016-11-05', 'CE3', 'École TARL',
    '0613766864', 'parent.adam0239@gmail.com', 'Ahmed', 'Agdal, Rabat', '0639180866', 'Aucune', '2023-10-21', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 240/600 : Bilal Saidi
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('saidi.bilal-eleve@tarl.ma', 'saidi2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Bilal', 'Saidi', '2016-05-21', 'CE3', 'École TARL',
    '0622589929', 'parent.bilal0240@gmail.com', 'Mohamed', 'Bourgogne, Rabat', '0647364834', 'Allergie pollen', '2021-04-03', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 241/600 : Fatima El Haq
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('elhaq.fatima1-eleve@tarl.ma', 'elhaq2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Fatima', 'El Haq', '2016-08-08', 'CE3', 'École TARL',
    '0672061040', 'parent.fatima0241@gmail.com', 'Fatima', 'Hay Riad, Rabat', '0635038163', 'Aucune', '2020-10-01', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 242/600 : Rayan Bensaid
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('bensaid.rayan-eleve@tarl.ma', 'bensaid2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Rayan', 'Bensaid', '2016-06-14', 'CE3', 'École TARL',
    '0661256528', 'parent.rayan0242@gmail.com', 'Samira', 'Mhamid, Rabat', '0654537761', 'Aucune', '2021-04-16', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 243/600 : Khalid Chakiri
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('chakiri.khalid-eleve@tarl.ma', 'chakiri2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Khalid', 'Chakiri', '2017-04-04', 'CE3', 'École TARL',
    '0693295319', 'parent.khalid0243@gmail.com', 'Ahmed', 'Mhamid, Rabat', '0624038229', 'Allergie pollen', '2023-05-24', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 244/600 : Nadir El Fassi
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('elfassi.nadir-eleve@tarl.ma', 'elfassi2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Nadir', 'El Fassi', '2016-02-13', 'CE3', 'École TARL',
    '0664331175', 'parent.nadir0244@gmail.com', 'Amina', 'Hay Riad, Rabat', '0653806705', 'Allergie pollen', '2024-11-06', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 245/600 : Sofiane Saidi
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('saidi.sofiane-eleve@tarl.ma', 'saidi2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Sofiane', 'Saidi', '2017-01-30', 'CE3', 'École TARL',
    '0683852092', 'parent.sofiane0245@gmail.com', 'Nora', 'Hay Riad, Rabat', '0677115004', 'Aucune', '2021-10-07', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 246/600 : Meryem El Haq
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('elhaq.meryem-eleve@tarl.ma', 'elhaq2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Meryem', 'El Haq', '2017-06-06', 'CE3', 'École TARL',
    '0654386883', 'parent.meryem0246@gmail.com', 'Mohamed', 'Bourgogne, Rabat', '0622147277', 'Allergie pollen', '2020-09-17', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 247/600 : Hassan El Haq
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('elhaq.hassan-eleve@tarl.ma', 'elhaq2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Hassan', 'El Haq', '2016-07-18', 'CE3', 'École TARL',
    '0690232083', 'parent.hassan0247@gmail.com', 'Nora', 'Souissi, Rabat', '0684274586', 'Aucune', '2021-07-22', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 248/600 : Ayoub Hakimi
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('hakimi.ayoub-eleve@tarl.ma', 'hakimi2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Ayoub', 'Hakimi', '2016-03-25', 'CE3', 'École TARL',
    '0639459492', 'parent.ayoub0248@gmail.com', 'Khalid', 'Bourgogne, Rabat', '0607311918', 'Allergie aux arachides', '2024-05-21', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 249/600 : Othmane El Fassi
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('elfassi.othmane-eleve@tarl.ma', 'elfassi2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Othmane', 'El Fassi', '2017-03-04', 'CE3', 'École TARL',
    '0653347371', 'parent.othmane0249@gmail.com', 'Fatima', 'Tamesna, Rabat', '0620758048', 'Allergie pollen', '2024-04-18', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 250/600 : Ghita El Haq
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('elhaq.ghita-eleve@tarl.ma', 'elhaq2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Ghita', 'El Haq', '2016-09-18', 'CE3', 'École TARL',
    '0652243446', 'parent.ghita0250@gmail.com', 'Khalid', 'Hay Nahda, Rabat', '0618797199', 'Aucune', '2024-02-26', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 251/600 : Laila El Haq
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('elhaq.laila-eleve@tarl.ma', 'elhaq2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Laila', 'El Haq', '2017-03-29', 'CE3', 'École TARL',
    '0678499713', 'parent.laila0251@gmail.com', 'Fatima', 'Mhamid, Rabat', '0604382106', 'Asthme léger', '2023-03-29', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 252/600 : Sofiane El Fassi
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('elfassi.sofiane-eleve@tarl.ma', 'elfassi2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Sofiane', 'El Fassi', '2016-09-11', 'CE3', 'École TARL',
    '0664758154', 'parent.sofiane0252@gmail.com', 'Nora', 'Souissi, Rabat', '0646170923', 'Diabète', '2021-08-28', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 253/600 : Yacine Benzineb
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('benzineb.yacine-eleve@tarl.ma', 'benzineb2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Yacine', 'Benzineb', '2016-08-15', 'CE3', 'École TARL',
    '0666694520', 'parent.yacine0253@gmail.com', 'Ahmed', 'Ain Sbaâ, Rabat', '0694077455', 'Diabète', '2022-04-07', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 254/600 : Yacine Toumi
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('toumi.yacine1-eleve@tarl.ma', 'toumi2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Yacine', 'Toumi', '2017-01-14', 'CE3', 'École TARL',
    '0635340699', 'parent.yacine0254@gmail.com', 'Mohamed', 'Hay Riad, Rabat', '0658991807', 'Asthme léger', '2020-11-27', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 255/600 : Ayoub Oulad
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('oulad.ayoub1-eleve@tarl.ma', 'oulad2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Ayoub', 'Oulad', '2016-12-08', 'CE3', 'École TARL',
    '0681783984', 'parent.ayoub0255@gmail.com', 'Nora', 'Mhamid, Rabat', '0629392343', 'Diabète', '2022-05-06', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 256/600 : Tahar Alami
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('alami.tahar-eleve@tarl.ma', 'alami2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Tahar', 'Alami', '2017-02-20', 'CE3', 'École TARL',
    '0653846916', 'parent.tahar0256@gmail.com', 'Mohamed', 'Souissi, Rabat', '0657340382', 'Asthme léger', '2020-04-23', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 257/600 : Yacine Zouiten
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('zouiten.yacine1-eleve@tarl.ma', 'zouiten2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Yacine', 'Zouiten', '2016-08-14', 'CE3', 'École TARL',
    '0693923437', 'parent.yacine0257@gmail.com', 'Amina', 'Yacoub Al Mansour, Rabat', '0629857770', 'Allergie aux arachides', '2023-09-20', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 258/600 : Ibrahim Rais
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('rais.ibrahim-eleve@tarl.ma', 'rais2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Ibrahim', 'Rais', '2016-08-07', 'CE3', 'École TARL',
    '0683746608', 'parent.ibrahim0258@gmail.com', 'Nora', 'Bourgogne, Rabat', '0601452085', 'Allergie aux arachides', '2022-11-20', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 259/600 : Anas Oulad
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('oulad.anas-eleve@tarl.ma', 'oulad2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Anas', 'Oulad', '2017-06-04', 'CE3', 'École TARL',
    '0698203859', 'parent.anas0259@gmail.com', 'Ahmed', 'Mhamid, Rabat', '0697195042', 'Aucune', '2020-12-07', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 260/600 : Nora Hakimi
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('hakimi.nora-eleve@tarl.ma', 'hakimi2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Nora', 'Hakimi', '2017-02-21', 'CE3', 'École TARL',
    '0695222307', 'parent.nora0260@gmail.com', 'Amina', 'Yacoub Al Mansour, Rabat', '0675760371', 'Asthme léger', '2023-07-29', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 261/600 : Ilyas Oulad
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('oulad.ilyas1-eleve@tarl.ma', 'oulad2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Ilyas', 'Oulad', '2016-07-22', 'CE3', 'École TARL',
    '0666749172', 'parent.ilyas0261@gmail.com', 'Mohamed', 'Ain Sbaâ, Rabat', '0697577215', 'Diabète', '2024-07-27', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 262/600 : Hind Oulad
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('oulad.hind1-eleve@tarl.ma', 'oulad2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Hind', 'Oulad', '2017-03-05', 'CE3', 'École TARL',
    '0685481102', 'parent.hind0262@gmail.com', 'Hassan', 'Souissi, Rabat', '0655871359', 'Allergie pollen', '2024-09-26', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 263/600 : Ismail Zouiten
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('zouiten.ismail-eleve@tarl.ma', 'zouiten2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Ismail', 'Zouiten', '2016-04-06', 'CE3', 'École TARL',
    '0600205683', 'parent.ismail0263@gmail.com', 'Ahmed', 'Taddart, Rabat', '0649910967', 'Asthme léger', '2024-10-01', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 264/600 : Hassan Oulad
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('oulad.hassan-eleve@tarl.ma', 'oulad2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Hassan', 'Oulad', '2016-03-27', 'CE3', 'École TARL',
    '0653370255', 'parent.hassan0264@gmail.com', 'Samira', 'Souissi, Rabat', '0645001718', 'Asthme léger', '2024-08-11', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 265/600 : Lina Hakimi
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('hakimi.lina1-eleve@tarl.ma', 'hakimi2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Lina', 'Hakimi', '2017-02-27', 'CE3', 'École TARL',
    '0691386877', 'parent.lina0265@gmail.com', 'Fatima', 'Tamesna, Rabat', '0611838164', 'Aucune', '2023-01-23', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 266/600 : Ilham Benzineb
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('benzineb.ilham-eleve@tarl.ma', 'benzineb2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Ilham', 'Benzineb', '2016-08-26', 'CE3', 'École TARL',
    '0629861787', 'parent.ilham0266@gmail.com', 'Samira', 'Ain Sbaâ, Rabat', '0633411475', 'Aucune', '2022-05-26', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 267/600 : Nadir Oulad
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('oulad.nadir-eleve@tarl.ma', 'oulad2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Nadir', 'Oulad', '2017-05-10', 'CE3', 'École TARL',
    '0692986429', 'parent.nadir0267@gmail.com', 'Amina', 'Mhamid, Rabat', '0612366035', 'Allergie aux arachides', '2023-06-19', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 268/600 : Zineb El Haq
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('elhaq.zineb-eleve@tarl.ma', 'elhaq2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Zineb', 'El Haq', '2016-04-15', 'CE3', 'École TARL',
    '0612409260', 'parent.zineb0268@gmail.com', 'Khalid', 'Mhamid, Rabat', '0615699574', 'Diabète', '2025-02-25', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 269/600 : Sofia El Idrissi
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('elidrissi.sofia-eleve@tarl.ma', 'elidrissi2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Sofia', 'El Idrissi', '2016-12-01', 'CE3', 'École TARL',
    '0690131284', 'parent.sofia0269@gmail.com', 'Khalid', 'Bourgogne, Rabat', '0627066677', 'Allergie pollen', '2023-01-05', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 270/600 : Bilal Zouiten
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('zouiten.bilal-eleve@tarl.ma', 'zouiten2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Bilal', 'Zouiten', '2017-05-07', 'CE3', 'École TARL',
    '0612296241', 'parent.bilal0270@gmail.com', 'Hassan', 'Mhamid, Rabat', '0699144930', 'Asthme léger', '2023-07-23', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 271/600 : Ilyas Oulad
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('oulad.ilyas2-eleve@tarl.ma', 'oulad2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Ilyas', 'Oulad', '2016-02-25', 'CE3', 'École TARL',
    '0621196925', 'parent.ilyas0271@gmail.com', 'Fatima', 'Mhamid, Rabat', '0646776075', 'Diabète', '2021-09-17', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 272/600 : Mehdi Ramdani
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('ramdani.mehdi-eleve@tarl.ma', 'ramdani2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Mehdi', 'Ramdani', '2016-05-22', 'CE3', 'École TARL',
    '0626912447', 'parent.mehdi0272@gmail.com', 'Samira', 'Mhamid, Rabat', '0617959674', 'Aucune', '2025-03-11', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 273/600 : Adam Bennani
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('bennani.adam-eleve@tarl.ma', 'bennani2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Adam', 'Bennani', '2016-08-25', 'CE3', 'École TARL',
    '0613947463', 'parent.adam0273@gmail.com', 'Hassan', 'Souissi, Rabat', '0636079975', 'Asthme léger', '2022-12-15', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 274/600 : Hassan Kabbaj
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('kabbaj.hassan-eleve@tarl.ma', 'kabbaj2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Hassan', 'Kabbaj', '2016-05-27', 'CE3', 'École TARL',
    '0664296257', 'parent.hassan0274@gmail.com', 'Amina', 'Yacoub Al Mansour, Rabat', '0669040229', 'Diabète', '2020-05-14', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 275/600 : Ghita Kabbaj
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('kabbaj.ghita-eleve@tarl.ma', 'kabbaj2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Ghita', 'Kabbaj', '2016-03-28', 'CE3', 'École TARL',
    '0691901606', 'parent.ghita0275@gmail.com', 'Hassan', 'Agdal, Rabat', '0629966030', 'Allergie aux arachides', '2022-04-21', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 276/600 : Sofiane Alami
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('alami.sofiane-eleve@tarl.ma', 'alami2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Sofiane', 'Alami', '2016-03-28', 'CE3', 'École TARL',
    '0698157580', 'parent.sofiane0276@gmail.com', 'Hassan', 'Hay Riad, Rabat', '0698162556', 'Aucune', '2023-10-14', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 277/600 : Ilyas El Fassi
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('elfassi.ilyas1-eleve@tarl.ma', 'elfassi2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Ilyas', 'El Fassi', '2016-07-05', 'CE3', 'École TARL',
    '0687317486', 'parent.ilyas0277@gmail.com', 'Nora', 'Tamesna, Rabat', '0647550553', 'Aucune', '2023-08-31', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 278/600 : Omar Benzineb
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('benzineb.omar-eleve@tarl.ma', 'benzineb2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Omar', 'Benzineb', '2016-10-15', 'CE3', 'École TARL',
    '0688312709', 'parent.omar0278@gmail.com', 'Fatima', 'Bourgogne, Rabat', '0688233555', 'Aucune', '2022-01-26', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 279/600 : Nada Alami
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('alami.nada-eleve@tarl.ma', 'alami2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Nada', 'Alami', '2017-05-15', 'CE3', 'École TARL',
    '0638304871', 'parent.nada0279@gmail.com', 'Nora', 'Agdal, Rabat', '0614771087', 'Aucune', '2021-08-28', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 280/600 : Imane Mouhoub
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('mouhoub.imane-eleve@tarl.ma', 'mouhoub2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Imane', 'Mouhoub', '2017-01-29', 'CE3', 'École TARL',
    '0630914244', 'parent.imane0280@gmail.com', 'Khalid', 'Taddart, Rabat', '0681061442', 'Allergie aux arachides', '2024-01-06', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 281/600 : Fatima Chakiri
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('chakiri.fatima-eleve@tarl.ma', 'chakiri2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Fatima', 'Chakiri', '2016-12-03', 'CE3', 'École TARL',
    '0617840821', 'parent.fatima0281@gmail.com', 'Ahmed', 'Hay Riad, Rabat', '0654463751', 'Allergie aux arachides', '2021-06-03', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 282/600 : Nora El Haq
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('elhaq.nora-eleve@tarl.ma', 'elhaq2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Nora', 'El Haq', '2017-04-24', 'CE3', 'École TARL',
    '0615978684', 'parent.nora0282@gmail.com', 'Fatima', 'Bourgogne, Rabat', '0656734003', 'Allergie aux arachides', '2021-01-15', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 283/600 : Wafae Oulad
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('oulad.wafae-eleve@tarl.ma', 'oulad2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Wafae', 'Oulad', '2016-06-16', 'CE3', 'École TARL',
    '0601429849', 'parent.wafae0283@gmail.com', 'Hassan', 'Mhamid, Rabat', '0661676874', 'Asthme léger', '2022-10-19', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 284/600 : Yacine Toumi
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('toumi.yacine2-eleve@tarl.ma', 'toumi2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Yacine', 'Toumi', '2017-01-08', 'CE3', 'École TARL',
    '0692368800', 'parent.yacine0284@gmail.com', 'Nora', 'Hay Nahda, Rabat', '0659915918', 'Asthme léger', '2020-05-07', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 285/600 : Ilham El Fassi
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('elfassi.ilham-eleve@tarl.ma', 'elfassi2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Ilham', 'El Fassi', '2017-02-27', 'CE3', 'École TARL',
    '0605447237', 'parent.ilham0285@gmail.com', 'Ahmed', 'Hay Riad, Rabat', '0620031329', 'Allergie pollen', '2022-01-08', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 286/600 : Nora El Fassi
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('elfassi.nora1-eleve@tarl.ma', 'elfassi2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Nora', 'El Fassi', '2017-05-30', 'CE3', 'École TARL',
    '0617951388', 'parent.nora0286@gmail.com', 'Mohamed', 'Tamesna, Rabat', '0694479791', 'Asthme léger', '2022-11-17', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 287/600 : Laila El Haq
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('elhaq.laila1-eleve@tarl.ma', 'elhaq2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Laila', 'El Haq', '2017-05-07', 'CE3', 'École TARL',
    '0640412130', 'parent.laila0287@gmail.com', 'Amina', 'Bourgogne, Rabat', '0677070748', 'Allergie pollen', '2024-11-09', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 288/600 : Wafae El Haq
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('elhaq.wafae-eleve@tarl.ma', 'elhaq2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Wafae', 'El Haq', '2016-12-28', 'CE3', 'École TARL',
    '0670273745', 'parent.wafae0288@gmail.com', 'Samira', 'Yacoub Al Mansour, Rabat', '0698776426', 'Diabète', '2020-11-18', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 289/600 : Ilham Benzineb
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('benzineb.ilham1-eleve@tarl.ma', 'benzineb2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Ilham', 'Benzineb', '2017-04-22', 'CE3', 'École TARL',
    '0622098989', 'parent.ilham0289@gmail.com', 'Nora', 'Mhamid, Rabat', '0614058477', 'Allergie aux arachides', '2024-12-25', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 290/600 : Youssef Oulad
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('oulad.youssef-eleve@tarl.ma', 'oulad2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Youssef', 'Oulad', '2016-08-22', 'CE3', 'École TARL',
    '0685922367', 'parent.youssef0290@gmail.com', 'Hassan', 'Ain Sbaâ, Rabat', '0650956375', 'Aucune', '2022-09-04', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 291/600 : Amina El Fassi
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('elfassi.amina-eleve@tarl.ma', 'elfassi2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Amina', 'El Fassi', '2017-01-17', 'CE3', 'École TARL',
    '0648570191', 'parent.amina0291@gmail.com', 'Khalid', 'Bourgogne, Rabat', '0614633159', 'Allergie aux arachides', '2025-02-20', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 292/600 : Youssef Rais
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('rais.youssef-eleve@tarl.ma', 'rais2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Youssef', 'Rais', '2017-05-31', 'CE3', 'École TARL',
    '0602693701', 'parent.youssef0292@gmail.com', 'Amina', 'Taddart, Rabat', '0697778290', 'Aucune', '2023-08-10', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 293/600 : Laila Haddad
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('haddad.laila-eleve@tarl.ma', 'haddad2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Laila', 'Haddad', '2016-11-26', 'CE3', 'École TARL',
    '0627515414', 'parent.laila0293@gmail.com', 'Nora', 'Souissi, Rabat', '0693992449', 'Diabète', '2024-12-30', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 294/600 : Tahar Chakiri
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('chakiri.tahar-eleve@tarl.ma', 'chakiri2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Tahar', 'Chakiri', '2017-01-10', 'CE3', 'École TARL',
    '0638906128', 'parent.tahar0294@gmail.com', 'Mohamed', 'Souissi, Rabat', '0686939612', 'Aucune', '2021-07-25', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 295/600 : Laila Bensaid
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('bensaid.laila-eleve@tarl.ma', 'bensaid2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Laila', 'Bensaid', '2016-12-13', 'CE3', 'École TARL',
    '0657619368', 'parent.laila0295@gmail.com', 'Khalid', 'Agdal, Rabat', '0622459082', 'Asthme léger', '2021-07-02', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 296/600 : Anas Oulad
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('oulad.anas1-eleve@tarl.ma', 'oulad2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Anas', 'Oulad', '2016-05-11', 'CE3', 'École TARL',
    '0618288884', 'parent.anas0296@gmail.com', 'Ahmed', 'Ain Sbaâ, Rabat', '0636745031', 'Allergie pollen', '2023-07-09', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 297/600 : Imane Rais
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('rais.imane-eleve@tarl.ma', 'rais2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Imane', 'Rais', '2016-05-24', 'CE3', 'École TARL',
    '0603430867', 'parent.imane0297@gmail.com', 'Hassan', 'Souissi, Rabat', '0635849186', 'Asthme léger', '2020-06-02', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 298/600 : Bilal Benzineb
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('benzineb.bilal-eleve@tarl.ma', 'benzineb2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Bilal', 'Benzineb', '2017-01-16', 'CE3', 'École TARL',
    '0615699994', 'parent.bilal0298@gmail.com', 'Ahmed', 'Taddart, Rabat', '0649532040', 'Allergie aux arachides', '2021-08-19', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 299/600 : Othmane El Fassi
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('elfassi.othmane1-eleve@tarl.ma', 'elfassi2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Othmane', 'El Fassi', '2017-03-22', 'CE3', 'École TARL',
    '0624213432', 'parent.othmane0299@gmail.com', 'Khalid', 'Hay Nahda, Rabat', '0611536188', 'Allergie pollen', '2022-10-28', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 300/600 : Meryem Benzineb
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('benzineb.meryem-eleve@tarl.ma', 'benzineb2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Meryem', 'Benzineb', '2017-03-29', 'CE3', 'École TARL',
    '0667589653', 'parent.meryem0300@gmail.com', 'Hassan', 'Bourgogne, Rabat', '0609988611', 'Allergie aux arachides', '2023-06-04', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;


-- ======================================
-- NIVEAU CE4 (100 élèves)
-- ======================================

-- Élève 301/600 : Othmane Ramdani
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('ramdani.othmane-eleve@tarl.ma', 'ramdani2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Othmane', 'Ramdani', '2016-03-22', 'CE4', 'École TARL',
    '0641624502', 'parent.othmane0301@gmail.com', 'Mohamed', 'Souissi, Rabat', '0687807614', 'Allergie aux arachides', '2021-07-07', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 302/600 : Fatima El Haq
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('elhaq.fatima2-eleve@tarl.ma', 'elhaq2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Fatima', 'El Haq', '2016-04-28', 'CE4', 'École TARL',
    '0649428130', 'parent.fatima0302@gmail.com', 'Fatima', 'Hay Riad, Rabat', '0656145706', 'Asthme léger', '2021-05-21', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 303/600 : Nora Boukili
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('boukili.nora1-eleve@tarl.ma', 'boukili2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Nora', 'Boukili', '2015-09-02', 'CE4', 'École TARL',
    '0666977433', 'parent.nora0303@gmail.com', 'Nora', 'Taddart, Rabat', '0688342519', 'Diabète', '2022-06-20', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 304/600 : Lina Faqihi
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('faqihi.lina-eleve@tarl.ma', 'faqihi2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Lina', 'Faqihi', '2015-11-03', 'CE4', 'École TARL',
    '0669170096', 'parent.lina0304@gmail.com', 'Nora', 'Yacoub Al Mansour, Rabat', '0615341625', 'Diabète', '2022-11-16', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 305/600 : Ghita Kabbaj
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('kabbaj.ghita1-eleve@tarl.ma', 'kabbaj2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Ghita', 'Kabbaj', '2015-04-20', 'CE4', 'École TARL',
    '0697781927', 'parent.ghita0305@gmail.com', 'Fatima', 'Hay Nahda, Rabat', '0667075538', 'Asthme léger', '2023-11-29', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 306/600 : Amina Faqihi
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('faqihi.amina-eleve@tarl.ma', 'faqihi2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Amina', 'Faqihi', '2015-03-27', 'CE4', 'École TARL',
    '0687833429', 'parent.amina0306@gmail.com', 'Hassan', 'Yacoub Al Mansour, Rabat', '0633250781', 'Allergie pollen', '2022-11-29', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 307/600 : Sara Toumi
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('toumi.sara1-eleve@tarl.ma', 'toumi2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Sara', 'Toumi', '2016-02-15', 'CE4', 'École TARL',
    '0646206678', 'parent.sara0307@gmail.com', 'Nora', 'Yacoub Al Mansour, Rabat', '0609331117', 'Asthme léger', '2024-08-06', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 308/600 : Ilyas Bensaid
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('bensaid.ilyas1-eleve@tarl.ma', 'bensaid2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Ilyas', 'Bensaid', '2015-12-15', 'CE4', 'École TARL',
    '0684778460', 'parent.ilyas0308@gmail.com', 'Mohamed', 'Tamesna, Rabat', '0672930820', 'Diabète', '2025-02-16', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 309/600 : Nadir Alami
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('alami.nadir-eleve@tarl.ma', 'alami2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Nadir', 'Alami', '2016-03-18', 'CE4', 'École TARL',
    '0653386085', 'parent.nadir0309@gmail.com', 'Fatima', 'Hay Nahda, Rabat', '0673608440', 'Asthme léger', '2021-12-26', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 310/600 : Bilal Bensaid
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('bensaid.bilal1-eleve@tarl.ma', 'bensaid2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Bilal', 'Bensaid', '2016-04-17', 'CE4', 'École TARL',
    '0699324281', 'parent.bilal0310@gmail.com', 'Fatima', 'Hay Nahda, Rabat', '0647416436', 'Allergie aux arachides', '2023-06-13', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 311/600 : Sofia Mouhoub
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('mouhoub.sofia1-eleve@tarl.ma', 'mouhoub2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Sofia', 'Mouhoub', '2015-04-29', 'CE4', 'École TARL',
    '0685498170', 'parent.sofia0311@gmail.com', 'Samira', 'Ain Sbaâ, Rabat', '0638581020', 'Allergie pollen', '2021-11-14', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 312/600 : Tahar Saidi
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('saidi.tahar-eleve@tarl.ma', 'saidi2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Tahar', 'Saidi', '2015-05-23', 'CE4', 'École TARL',
    '0691534741', 'parent.tahar0312@gmail.com', 'Mohamed', 'Mhamid, Rabat', '0631970597', 'Allergie aux arachides', '2024-08-24', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 313/600 : Fatima Saidi
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('saidi.fatima-eleve@tarl.ma', 'saidi2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Fatima', 'Saidi', '2016-05-14', 'CE4', 'École TARL',
    '0615341846', 'parent.fatima0313@gmail.com', 'Ahmed', 'Agdal, Rabat', '0620900532', 'Diabète', '2024-11-10', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 314/600 : Tahar Rais
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('rais.tahar-eleve@tarl.ma', 'rais2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Tahar', 'Rais', '2016-02-13', 'CE4', 'École TARL',
    '0607826456', 'parent.tahar0314@gmail.com', 'Ahmed', 'Agdal, Rabat', '0656561152', 'Allergie aux arachides', '2023-03-20', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 315/600 : Rania Chakiri
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('chakiri.rania1-eleve@tarl.ma', 'chakiri2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Rania', 'Chakiri', '2015-10-06', 'CE4', 'École TARL',
    '0696511389', 'parent.rania0315@gmail.com', 'Amina', 'Souissi, Rabat', '0679995523', 'Asthme léger', '2021-08-24', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 316/600 : Mehdi Bennani
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('bennani.mehdi-eleve@tarl.ma', 'bennani2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Mehdi', 'Bennani', '2015-09-28', 'CE4', 'École TARL',
    '0601948311', 'parent.mehdi0316@gmail.com', 'Fatima', 'Taddart, Rabat', '0616226292', 'Diabète', '2021-01-15', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 317/600 : Amina Hakimi
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('hakimi.amina-eleve@tarl.ma', 'hakimi2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Amina', 'Hakimi', '2015-05-21', 'CE4', 'École TARL',
    '0656584285', 'parent.amina0317@gmail.com', 'Hassan', 'Mhamid, Rabat', '0638875883', 'Allergie pollen', '2021-07-30', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 318/600 : Ibrahim Mouhoub
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('mouhoub.ibrahim-eleve@tarl.ma', 'mouhoub2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Ibrahim', 'Mouhoub', '2015-02-13', 'CE4', 'École TARL',
    '0601356775', 'parent.ibrahim0318@gmail.com', 'Samira', 'Hay Riad, Rabat', '0699331392', 'Diabète', '2025-01-13', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 319/600 : Zineb Benzineb
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('benzineb.zineb-eleve@tarl.ma', 'benzineb2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Zineb', 'Benzineb', '2015-10-16', 'CE4', 'École TARL',
    '0643511793', 'parent.zineb0319@gmail.com', 'Khalid', 'Agdal, Rabat', '0663915709', 'Allergie pollen', '2025-02-19', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 320/600 : Meryem Mouhoub
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('mouhoub.meryem-eleve@tarl.ma', 'mouhoub2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Meryem', 'Mouhoub', '2015-02-20', 'CE4', 'École TARL',
    '0604954603', 'parent.meryem0320@gmail.com', 'Ahmed', 'Taddart, Rabat', '0686205030', 'Diabète', '2022-07-07', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 321/600 : Anas Oulad
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('oulad.anas2-eleve@tarl.ma', 'oulad2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Anas', 'Oulad', '2015-09-28', 'CE4', 'École TARL',
    '0601325135', 'parent.anas0321@gmail.com', 'Samira', 'Bourgogne, Rabat', '0675707049', 'Aucune', '2023-07-13', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 322/600 : Yacine Zouiten
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('zouiten.yacine2-eleve@tarl.ma', 'zouiten2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Yacine', 'Zouiten', '2016-01-24', 'CE4', 'École TARL',
    '0668286718', 'parent.yacine0322@gmail.com', 'Nora', 'Agdal, Rabat', '0604796024', 'Asthme léger', '2023-06-23', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 323/600 : Nora Oulad
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('oulad.nora-eleve@tarl.ma', 'oulad2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Nora', 'Oulad', '2015-03-06', 'CE4', 'École TARL',
    '0613170947', 'parent.nora0323@gmail.com', 'Nora', 'Taddart, Rabat', '0638477574', 'Allergie aux arachides', '2023-04-14', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 324/600 : Hamza Mouhoub
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('mouhoub.hamza-eleve@tarl.ma', 'mouhoub2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Hamza', 'Mouhoub', '2015-06-14', 'CE4', 'École TARL',
    '0639438852', 'parent.hamza0324@gmail.com', 'Fatima', 'Souissi, Rabat', '0606477477', 'Diabète', '2021-04-20', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 325/600 : Kenza Chakiri
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('chakiri.kenza1-eleve@tarl.ma', 'chakiri2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Kenza', 'Chakiri', '2015-07-07', 'CE4', 'École TARL',
    '0693508449', 'parent.kenza0325@gmail.com', 'Nora', 'Hay Riad, Rabat', '0609939735', 'Allergie pollen', '2021-03-18', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 326/600 : Yacine Faqihi
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('faqihi.yacine2-eleve@tarl.ma', 'faqihi2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Yacine', 'Faqihi', '2016-02-23', 'CE4', 'École TARL',
    '0647567281', 'parent.yacine0326@gmail.com', 'Hassan', 'Agdal, Rabat', '0698631833', 'Aucune', '2021-02-08', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 327/600 : Mustapha Hakimi
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('hakimi.mustapha-eleve@tarl.ma', 'hakimi2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Mustapha', 'Hakimi', '2015-03-21', 'CE4', 'École TARL',
    '0623589665', 'parent.mustapha0327@gmail.com', 'Nora', 'Bourgogne, Rabat', '0677998828', 'Diabète', '2022-01-06', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 328/600 : Hassan Haddad
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('haddad.hassan-eleve@tarl.ma', 'haddad2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Hassan', 'Haddad', '2015-05-03', 'CE4', 'École TARL',
    '0695553693', 'parent.hassan0328@gmail.com', 'Ahmed', 'Ain Sbaâ, Rabat', '0603091683', 'Allergie pollen', '2022-09-23', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 329/600 : Lina Alami
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('alami.lina-eleve@tarl.ma', 'alami2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Lina', 'Alami', '2016-05-30', 'CE4', 'École TARL',
    '0650084471', 'parent.lina0329@gmail.com', 'Fatima', 'Mhamid, Rabat', '0624627057', 'Allergie aux arachides', '2021-02-17', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 330/600 : Hassan Kabbaj
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('kabbaj.hassan1-eleve@tarl.ma', 'kabbaj2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Hassan', 'Kabbaj', '2015-08-02', 'CE4', 'École TARL',
    '0633943799', 'parent.hassan0330@gmail.com', 'Nora', 'Ain Sbaâ, Rabat', '0614830775', 'Aucune', '2021-01-21', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 331/600 : Lina El Idrissi
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('elidrissi.lina-eleve@tarl.ma', 'elidrissi2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Lina', 'El Idrissi', '2015-07-24', 'CE4', 'École TARL',
    '0625998835', 'parent.lina0331@gmail.com', 'Khalid', 'Hay Riad, Rabat', '0662651266', 'Asthme léger', '2024-08-14', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 332/600 : Salma Hakimi
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('hakimi.salma-eleve@tarl.ma', 'hakimi2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Salma', 'Hakimi', '2016-05-18', 'CE4', 'École TARL',
    '0602677537', 'parent.salma0332@gmail.com', 'Nora', 'Ain Sbaâ, Rabat', '0608446143', 'Allergie pollen', '2024-09-20', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 333/600 : Fatima Bensaid
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('bensaid.fatima-eleve@tarl.ma', 'bensaid2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Fatima', 'Bensaid', '2015-12-05', 'CE4', 'École TARL',
    '0635424158', 'parent.fatima0333@gmail.com', 'Hassan', 'Tamesna, Rabat', '0631884557', 'Asthme léger', '2020-08-08', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 334/600 : Aya Hakimi
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('hakimi.aya-eleve@tarl.ma', 'hakimi2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Aya', 'Hakimi', '2015-09-12', 'CE4', 'École TARL',
    '0600979487', 'parent.aya0334@gmail.com', 'Khalid', 'Tamesna, Rabat', '0696261993', 'Allergie pollen', '2022-01-18', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 335/600 : Aya Faqihi
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('faqihi.aya-eleve@tarl.ma', 'faqihi2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Aya', 'Faqihi', '2015-07-16', 'CE4', 'École TARL',
    '0604647959', 'parent.aya0335@gmail.com', 'Amina', 'Souissi, Rabat', '0647324934', 'Aucune', '2020-10-29', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 336/600 : Adam El Idrissi
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('elidrissi.adam-eleve@tarl.ma', 'elidrissi2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Adam', 'El Idrissi', '2016-04-26', 'CE4', 'École TARL',
    '0697743502', 'parent.adam0336@gmail.com', 'Ahmed', 'Hay Nahda, Rabat', '0694644914', 'Allergie pollen', '2021-09-29', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 337/600 : Sara Toumi
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('toumi.sara2-eleve@tarl.ma', 'toumi2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Sara', 'Toumi', '2015-12-04', 'CE4', 'École TARL',
    '0660579804', 'parent.sara0337@gmail.com', 'Fatima', 'Bourgogne, Rabat', '0655441913', 'Allergie aux arachides', '2022-11-14', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 338/600 : Nadir Bennani
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('bennani.nadir-eleve@tarl.ma', 'bennani2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Nadir', 'Bennani', '2015-04-25', 'CE4', 'École TARL',
    '0662364285', 'parent.nadir0338@gmail.com', 'Ahmed', 'Taddart, Rabat', '0631356738', 'Allergie aux arachides', '2024-05-13', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 339/600 : Lina Bensaid
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('bensaid.lina-eleve@tarl.ma', 'bensaid2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Lina', 'Bensaid', '2015-09-04', 'CE4', 'École TARL',
    '0604214133', 'parent.lina0339@gmail.com', 'Amina', 'Hay Riad, Rabat', '0689107516', 'Asthme léger', '2022-09-08', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 340/600 : Tahar Bensaid
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('bensaid.tahar-eleve@tarl.ma', 'bensaid2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Tahar', 'Bensaid', '2015-09-23', 'CE4', 'École TARL',
    '0677774876', 'parent.tahar0340@gmail.com', 'Nora', 'Mhamid, Rabat', '0612983798', 'Allergie aux arachides', '2020-05-06', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 341/600 : Ilham Bennani
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('bennani.ilham-eleve@tarl.ma', 'bennani2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Ilham', 'Bennani', '2016-05-09', 'CE4', 'École TARL',
    '0610086836', 'parent.ilham0341@gmail.com', 'Fatima', 'Taddart, Rabat', '0693921737', 'Aucune', '2024-05-26', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 342/600 : Rayan Ramdani
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('ramdani.rayan3-eleve@tarl.ma', 'ramdani2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Rayan', 'Ramdani', '2016-02-11', 'CE4', 'École TARL',
    '0676937070', 'parent.rayan0342@gmail.com', 'Hassan', 'Taddart, Rabat', '0607550058', 'Allergie aux arachides', '2021-10-27', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 343/600 : Ghita Rais
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('rais.ghita-eleve@tarl.ma', 'rais2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Ghita', 'Rais', '2016-01-05', 'CE4', 'École TARL',
    '0612086398', 'parent.ghita0343@gmail.com', 'Nora', 'Yacoub Al Mansour, Rabat', '0628811670', 'Allergie aux arachides', '2021-02-08', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 344/600 : Hind Chakiri
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('chakiri.hind1-eleve@tarl.ma', 'chakiri2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Hind', 'Chakiri', '2015-07-14', 'CE4', 'École TARL',
    '0632433812', 'parent.hind0344@gmail.com', 'Nora', 'Tamesna, Rabat', '0662296888', 'Diabète', '2021-06-10', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 345/600 : Ghita Toumi
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('toumi.ghita-eleve@tarl.ma', 'toumi2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Ghita', 'Toumi', '2015-03-23', 'CE4', 'École TARL',
    '0661924146', 'parent.ghita0345@gmail.com', 'Ahmed', 'Hay Nahda, Rabat', '0604380173', 'Aucune', '2021-11-02', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 346/600 : Aya Mouhoub
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('mouhoub.aya-eleve@tarl.ma', 'mouhoub2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Aya', 'Mouhoub', '2015-04-18', 'CE4', 'École TARL',
    '0697887441', 'parent.aya0346@gmail.com', 'Fatima', 'Souissi, Rabat', '0656761045', 'Aucune', '2022-02-22', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 347/600 : Kenza Chakiri
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('chakiri.kenza2-eleve@tarl.ma', 'chakiri2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Kenza', 'Chakiri', '2015-10-04', 'CE4', 'École TARL',
    '0666620772', 'parent.kenza0347@gmail.com', 'Fatima', 'Mhamid, Rabat', '0613754515', 'Diabète', '2023-01-01', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 348/600 : Sofia Haddad
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('haddad.sofia-eleve@tarl.ma', 'haddad2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Sofia', 'Haddad', '2015-04-25', 'CE4', 'École TARL',
    '0697777128', 'parent.sofia0348@gmail.com', 'Fatima', 'Tamesna, Rabat', '0621000270', 'Diabète', '2024-01-01', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 349/600 : Wafae Boukili
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('boukili.wafae-eleve@tarl.ma', 'boukili2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Wafae', 'Boukili', '2016-01-10', 'CE4', 'École TARL',
    '0698589919', 'parent.wafae0349@gmail.com', 'Nora', 'Agdal, Rabat', '0614087788', 'Diabète', '2025-03-16', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 350/600 : Nora Bensaid
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('bensaid.nora-eleve@tarl.ma', 'bensaid2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Nora', 'Bensaid', '2015-08-27', 'CE4', 'École TARL',
    '0661100805', 'parent.nora0350@gmail.com', 'Fatima', 'Hay Riad, Rabat', '0632817558', 'Aucune', '2021-06-21', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 351/600 : Zineb Faqihi
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('faqihi.zineb1-eleve@tarl.ma', 'faqihi2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Zineb', 'Faqihi', '2016-03-18', 'CE4', 'École TARL',
    '0603820550', 'parent.zineb0351@gmail.com', 'Samira', 'Yacoub Al Mansour, Rabat', '0665891259', 'Allergie pollen', '2023-10-04', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 352/600 : Lina Bensaid
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('bensaid.lina1-eleve@tarl.ma', 'bensaid2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Lina', 'Bensaid', '2015-03-29', 'CE4', 'École TARL',
    '0671458923', 'parent.lina0352@gmail.com', 'Mohamed', 'Taddart, Rabat', '0669541774', 'Aucune', '2020-09-07', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 353/600 : Sofia Bennani
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('bennani.sofia-eleve@tarl.ma', 'bennani2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Sofia', 'Bennani', '2015-07-11', 'CE4', 'École TARL',
    '0625995844', 'parent.sofia0353@gmail.com', 'Hassan', 'Bourgogne, Rabat', '0636573113', 'Allergie aux arachides', '2024-12-01', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 354/600 : Rania Faqihi
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('faqihi.rania1-eleve@tarl.ma', 'faqihi2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Rania', 'Faqihi', '2016-05-03', 'CE4', 'École TARL',
    '0691034512', 'parent.rania0354@gmail.com', 'Mohamed', 'Souissi, Rabat', '0666922902', 'Allergie pollen', '2020-12-31', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 355/600 : Ilyas Chakiri
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('chakiri.ilyas-eleve@tarl.ma', 'chakiri2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Ilyas', 'Chakiri', '2015-06-04', 'CE4', 'École TARL',
    '0692079780', 'parent.ilyas0355@gmail.com', 'Mohamed', 'Taddart, Rabat', '0680817932', 'Allergie aux arachides', '2021-03-30', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 356/600 : Mustapha Toumi
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('toumi.mustapha-eleve@tarl.ma', 'toumi2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Mustapha', 'Toumi', '2015-07-07', 'CE4', 'École TARL',
    '0688586849', 'parent.mustapha0356@gmail.com', 'Nora', 'Souissi, Rabat', '0607871021', 'Allergie pollen', '2023-01-16', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 357/600 : Sofia Saidi
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('saidi.sofia1-eleve@tarl.ma', 'saidi2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Sofia', 'Saidi', '2015-02-26', 'CE4', 'École TARL',
    '0620214079', 'parent.sofia0357@gmail.com', 'Nora', 'Bourgogne, Rabat', '0653210330', 'Asthme léger', '2021-09-22', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 358/600 : Imane Faqihi
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('faqihi.imane-eleve@tarl.ma', 'faqihi2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Imane', 'Faqihi', '2015-02-18', 'CE4', 'École TARL',
    '0645106495', 'parent.imane0358@gmail.com', 'Fatima', 'Souissi, Rabat', '0626350641', 'Diabète', '2023-10-09', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 359/600 : Salma Bennani
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('bennani.salma-eleve@tarl.ma', 'bennani2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Salma', 'Bennani', '2015-06-27', 'CE4', 'École TARL',
    '0621616735', 'parent.salma0359@gmail.com', 'Fatima', 'Ain Sbaâ, Rabat', '0640619369', 'Allergie aux arachides', '2022-06-06', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 360/600 : Meryem El Idrissi
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('elidrissi.meryem-eleve@tarl.ma', 'elidrissi2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Meryem', 'El Idrissi', '2015-11-21', 'CE4', 'École TARL',
    '0686006073', 'parent.meryem0360@gmail.com', 'Ahmed', 'Ain Sbaâ, Rabat', '0635130264', 'Allergie aux arachides', '2020-08-06', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 361/600 : Hamza Toumi
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('toumi.hamza1-eleve@tarl.ma', 'toumi2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Hamza', 'Toumi', '2015-09-20', 'CE4', 'École TARL',
    '0610964013', 'parent.hamza0361@gmail.com', 'Nora', 'Agdal, Rabat', '0670272756', 'Allergie pollen', '2024-12-06', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 362/600 : Lina Faqihi
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('faqihi.lina1-eleve@tarl.ma', 'faqihi2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Lina', 'Faqihi', '2016-05-23', 'CE4', 'École TARL',
    '0633988927', 'parent.lina0362@gmail.com', 'Hassan', 'Yacoub Al Mansour, Rabat', '0621067935', 'Asthme léger', '2023-03-22', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 363/600 : Samira Oulad
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('oulad.samira-eleve@tarl.ma', 'oulad2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Samira', 'Oulad', '2015-06-19', 'CE4', 'École TARL',
    '0665940281', 'parent.samira0363@gmail.com', 'Khalid', 'Hay Riad, Rabat', '0611781661', 'Allergie aux arachides', '2022-06-23', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 364/600 : Othmane Hakimi
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('hakimi.othmane-eleve@tarl.ma', 'hakimi2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Othmane', 'Hakimi', '2015-10-17', 'CE4', 'École TARL',
    '0615145803', 'parent.othmane0364@gmail.com', 'Mohamed', 'Agdal, Rabat', '0678660279', 'Asthme léger', '2023-02-08', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 365/600 : Sofia Bensaid
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('bensaid.sofia-eleve@tarl.ma', 'bensaid2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Sofia', 'Bensaid', '2015-12-16', 'CE4', 'École TARL',
    '0666240493', 'parent.sofia0365@gmail.com', 'Mohamed', 'Tamesna, Rabat', '0614400350', 'Diabète', '2023-02-28', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 366/600 : Bilal Haddad
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('haddad.bilal1-eleve@tarl.ma', 'haddad2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Bilal', 'Haddad', '2016-01-28', 'CE4', 'École TARL',
    '0669043807', 'parent.bilal0366@gmail.com', 'Amina', 'Hay Nahda, Rabat', '0627814203', 'Allergie aux arachides', '2022-08-11', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 367/600 : Lina Oulad
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('oulad.lina-eleve@tarl.ma', 'oulad2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Lina', 'Oulad', '2015-11-18', 'CE4', 'École TARL',
    '0653191461', 'parent.lina0367@gmail.com', 'Khalid', 'Hay Nahda, Rabat', '0697980257', 'Asthme léger', '2022-02-26', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 368/600 : Mustapha Rais
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('rais.mustapha-eleve@tarl.ma', 'rais2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Mustapha', 'Rais', '2016-03-04', 'CE4', 'École TARL',
    '0696578365', 'parent.mustapha0368@gmail.com', 'Fatima', 'Hay Riad, Rabat', '0648168863', 'Aucune', '2023-02-08', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 369/600 : Ilham Rais
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('rais.ilham1-eleve@tarl.ma', 'rais2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Ilham', 'Rais', '2015-04-16', 'CE4', 'École TARL',
    '0640346294', 'parent.ilham0369@gmail.com', 'Nora', 'Mhamid, Rabat', '0653844681', 'Allergie aux arachides', '2022-10-24', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 370/600 : Fatima Toumi
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('toumi.fatima1-eleve@tarl.ma', 'toumi2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Fatima', 'Toumi', '2015-07-24', 'CE4', 'École TARL',
    '0633815326', 'parent.fatima0370@gmail.com', 'Ahmed', 'Ain Sbaâ, Rabat', '0676112157', 'Allergie aux arachides', '2024-02-27', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 371/600 : Lina Bensaid
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('bensaid.lina2-eleve@tarl.ma', 'bensaid2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Lina', 'Bensaid', '2015-02-13', 'CE4', 'École TARL',
    '0686134120', 'parent.lina0371@gmail.com', 'Ahmed', 'Mhamid, Rabat', '0690603661', 'Aucune', '2021-09-09', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 372/600 : Khalid Bensaid
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('bensaid.khalid-eleve@tarl.ma', 'bensaid2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Khalid', 'Bensaid', '2016-03-09', 'CE4', 'École TARL',
    '0676791907', 'parent.khalid0372@gmail.com', 'Mohamed', 'Yacoub Al Mansour, Rabat', '0660965107', 'Allergie aux arachides', '2022-07-15', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 373/600 : Sara El Haq
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('elhaq.sara-eleve@tarl.ma', 'elhaq2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Sara', 'El Haq', '2015-10-12', 'CE4', 'École TARL',
    '0627887318', 'parent.sara0373@gmail.com', 'Nora', 'Ain Sbaâ, Rabat', '0636029990', 'Asthme léger', '2020-08-07', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 374/600 : Kenza Kabbaj
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('kabbaj.kenza-eleve@tarl.ma', 'kabbaj2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Kenza', 'Kabbaj', '2016-05-16', 'CE4', 'École TARL',
    '0640850242', 'parent.kenza0374@gmail.com', 'Ahmed', 'Taddart, Rabat', '0615461199', 'Diabète', '2021-08-15', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 375/600 : Omar Chakiri
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('chakiri.omar-eleve@tarl.ma', 'chakiri2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Omar', 'Chakiri', '2016-03-05', 'CE4', 'École TARL',
    '0624455861', 'parent.omar0375@gmail.com', 'Ahmed', 'Bourgogne, Rabat', '0681979848', 'Asthme léger', '2020-08-09', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 376/600 : Kenza El Fassi
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('elfassi.kenza-eleve@tarl.ma', 'elfassi2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Kenza', 'El Fassi', '2015-02-27', 'CE4', 'École TARL',
    '0673766811', 'parent.kenza0376@gmail.com', 'Mohamed', 'Taddart, Rabat', '0660999752', 'Diabète', '2022-07-12', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 377/600 : Zineb Rais
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('rais.zineb-eleve@tarl.ma', 'rais2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Zineb', 'Rais', '2015-12-19', 'CE4', 'École TARL',
    '0666630105', 'parent.zineb0377@gmail.com', 'Hassan', 'Hay Nahda, Rabat', '0622147551', 'Allergie aux arachides', '2020-05-11', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 378/600 : Ilham Bennani
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('bennani.ilham1-eleve@tarl.ma', 'bennani2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Ilham', 'Bennani', '2015-06-23', 'CE4', 'École TARL',
    '0680373974', 'parent.ilham0378@gmail.com', 'Fatima', 'Yacoub Al Mansour, Rabat', '0626580585', 'Asthme léger', '2021-07-26', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 379/600 : Hind El Idrissi
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('elidrissi.hind-eleve@tarl.ma', 'elidrissi2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Hind', 'El Idrissi', '2015-03-25', 'CE4', 'École TARL',
    '0672287557', 'parent.hind0379@gmail.com', 'Nora', 'Bourgogne, Rabat', '0612206614', 'Asthme léger', '2021-03-25', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 380/600 : Ibrahim Zouiten
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('zouiten.ibrahim2-eleve@tarl.ma', 'zouiten2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Ibrahim', 'Zouiten', '2015-03-24', 'CE4', 'École TARL',
    '0600415645', 'parent.ibrahim0380@gmail.com', 'Khalid', 'Taddart, Rabat', '0692290541', 'Diabète', '2020-08-15', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 381/600 : Laila Ramdani
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('ramdani.laila-eleve@tarl.ma', 'ramdani2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Laila', 'Ramdani', '2015-03-16', 'CE4', 'École TARL',
    '0680384093', 'parent.laila0381@gmail.com', 'Ahmed', 'Ain Sbaâ, Rabat', '0653468836', 'Allergie aux arachides', '2022-03-30', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 382/600 : Meryem Toumi
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('toumi.meryem2-eleve@tarl.ma', 'toumi2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Meryem', 'Toumi', '2016-02-07', 'CE4', 'École TARL',
    '0667034127', 'parent.meryem0382@gmail.com', 'Fatima', 'Hay Riad, Rabat', '0617381638', 'Diabète', '2021-01-24', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 383/600 : Zineb Haddad
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('haddad.zineb-eleve@tarl.ma', 'haddad2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Zineb', 'Haddad', '2015-05-23', 'CE4', 'École TARL',
    '0692428651', 'parent.zineb0383@gmail.com', 'Khalid', 'Taddart, Rabat', '0629942232', 'Allergie pollen', '2024-08-12', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 384/600 : Nadir Benzineb
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('benzineb.nadir-eleve@tarl.ma', 'benzineb2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Nadir', 'Benzineb', '2016-02-29', 'CE4', 'École TARL',
    '0648468419', 'parent.nadir0384@gmail.com', 'Fatima', 'Taddart, Rabat', '0679267206', 'Allergie aux arachides', '2021-03-08', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 385/600 : Mustapha Haddad
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('haddad.mustapha-eleve@tarl.ma', 'haddad2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Mustapha', 'Haddad', '2015-04-15', 'CE4', 'École TARL',
    '0676603390', 'parent.mustapha0385@gmail.com', 'Nora', 'Agdal, Rabat', '0643104151', 'Allergie aux arachides', '2023-10-18', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 386/600 : Ibrahim Bennani
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('bennani.ibrahim-eleve@tarl.ma', 'bennani2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Ibrahim', 'Bennani', '2015-04-29', 'CE4', 'École TARL',
    '0641275297', 'parent.ibrahim0386@gmail.com', 'Ahmed', 'Ain Sbaâ, Rabat', '0697101540', 'Allergie pollen', '2021-12-17', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 387/600 : Amina Alami
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('alami.amina-eleve@tarl.ma', 'alami2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Amina', 'Alami', '2015-05-16', 'CE4', 'École TARL',
    '0678915186', 'parent.amina0387@gmail.com', 'Samira', 'Mhamid, Rabat', '0655533238', 'Asthme léger', '2023-02-24', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 388/600 : Youssef Zouiten
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('zouiten.youssef1-eleve@tarl.ma', 'zouiten2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Youssef', 'Zouiten', '2015-09-21', 'CE4', 'École TARL',
    '0680270685', 'parent.youssef0388@gmail.com', 'Samira', 'Agdal, Rabat', '0615092874', 'Asthme léger', '2024-03-23', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 389/600 : Rania El Idrissi
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('elidrissi.rania-eleve@tarl.ma', 'elidrissi2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Rania', 'El Idrissi', '2015-11-27', 'CE4', 'École TARL',
    '0657411621', 'parent.rania0389@gmail.com', 'Samira', 'Mhamid, Rabat', '0641753674', 'Allergie aux arachides', '2022-09-08', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 390/600 : Sofiane Bensaid
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('bensaid.sofiane-eleve@tarl.ma', 'bensaid2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Sofiane', 'Bensaid', '2015-03-13', 'CE4', 'École TARL',
    '0667041489', 'parent.sofiane0390@gmail.com', 'Samira', 'Ain Sbaâ, Rabat', '0684843457', 'Asthme léger', '2024-08-08', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 391/600 : Nada Chakiri
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('chakiri.nada-eleve@tarl.ma', 'chakiri2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Nada', 'Chakiri', '2016-02-10', 'CE4', 'École TARL',
    '0690205641', 'parent.nada0391@gmail.com', 'Samira', 'Yacoub Al Mansour, Rabat', '0687297161', 'Allergie aux arachides', '2021-11-24', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 392/600 : Yacine Chakiri
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('chakiri.yacine-eleve@tarl.ma', 'chakiri2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Yacine', 'Chakiri', '2015-06-25', 'CE4', 'École TARL',
    '0627057119', 'parent.yacine0392@gmail.com', 'Samira', 'Ain Sbaâ, Rabat', '0661605690', 'Aucune', '2020-08-14', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 393/600 : Fatima Alami
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('alami.fatima1-eleve@tarl.ma', 'alami2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Fatima', 'Alami', '2016-02-07', 'CE4', 'École TARL',
    '0617997194', 'parent.fatima0393@gmail.com', 'Samira', 'Hay Riad, Rabat', '0645009637', 'Asthme léger', '2021-01-31', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 394/600 : Sofia Kabbaj
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('kabbaj.sofia-eleve@tarl.ma', 'kabbaj2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Sofia', 'Kabbaj', '2016-05-19', 'CE4', 'École TARL',
    '0628418539', 'parent.sofia0394@gmail.com', 'Samira', 'Yacoub Al Mansour, Rabat', '0621115857', 'Asthme léger', '2023-08-08', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 395/600 : Yacine Kabbaj
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('kabbaj.yacine1-eleve@tarl.ma', 'kabbaj2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Yacine', 'Kabbaj', '2015-12-01', 'CE4', 'École TARL',
    '0675099061', 'parent.yacine0395@gmail.com', 'Ahmed', 'Souissi, Rabat', '0674657252', 'Diabète', '2020-08-04', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 396/600 : Bilal Zouiten
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('zouiten.bilal1-eleve@tarl.ma', 'zouiten2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Bilal', 'Zouiten', '2015-05-23', 'CE4', 'École TARL',
    '0677737639', 'parent.bilal0396@gmail.com', 'Mohamed', 'Hay Nahda, Rabat', '0632053600', 'Aucune', '2020-12-18', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 397/600 : Wafae Oulad
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('oulad.wafae1-eleve@tarl.ma', 'oulad2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Wafae', 'Oulad', '2015-02-15', 'CE4', 'École TARL',
    '0606611931', 'parent.wafae0397@gmail.com', 'Samira', 'Taddart, Rabat', '0617708298', 'Allergie pollen', '2023-03-14', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 398/600 : Aya Benzineb
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('benzineb.aya-eleve@tarl.ma', 'benzineb2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Aya', 'Benzineb', '2016-04-20', 'CE4', 'École TARL',
    '0646210078', 'parent.aya0398@gmail.com', 'Nora', 'Ain Sbaâ, Rabat', '0691421076', 'Asthme léger', '2024-02-07', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 399/600 : Hind Bensaid
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('bensaid.hind-eleve@tarl.ma', 'bensaid2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Hind', 'Bensaid', '2015-05-15', 'CE4', 'École TARL',
    '0625225994', 'parent.hind0399@gmail.com', 'Khalid', 'Hay Riad, Rabat', '0662828875', 'Aucune', '2022-08-16', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 400/600 : Amina Toumi
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('toumi.amina-eleve@tarl.ma', 'toumi2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Amina', 'Toumi', '2015-05-13', 'CE4', 'École TARL',
    '0634625496', 'parent.amina0400@gmail.com', 'Fatima', 'Taddart, Rabat', '0693519630', 'Allergie pollen', '2020-07-04', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;


-- ======================================
-- NIVEAU CE5 (100 élèves)
-- ======================================

-- Élève 401/600 : Rayan Saidi
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('saidi.rayan-eleve@tarl.ma', 'saidi2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Rayan', 'Saidi', '2015-02-20', 'CE5', 'École TARL',
    '0651186663', 'parent.rayan0401@gmail.com', 'Amina', 'Hay Nahda, Rabat', '0682403268', 'Allergie aux arachides', '2021-07-08', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 402/600 : Nada Ramdani
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('ramdani.nada-eleve@tarl.ma', 'ramdani2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Nada', 'Ramdani', '2014-05-19', 'CE5', 'École TARL',
    '0608074356', 'parent.nada0402@gmail.com', 'Hassan', 'Bourgogne, Rabat', '0646563095', 'Aucune', '2020-06-10', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 403/600 : Adam El Haq
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('elhaq.adam-eleve@tarl.ma', 'elhaq2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Adam', 'El Haq', '2014-06-27', 'CE5', 'École TARL',
    '0670093605', 'parent.adam0403@gmail.com', 'Fatima', 'Hay Riad, Rabat', '0690137166', 'Allergie aux arachides', '2020-04-18', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 404/600 : Anas Boukili
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('boukili.anas-eleve@tarl.ma', 'boukili2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Anas', 'Boukili', '2014-06-02', 'CE5', 'École TARL',
    '0673027992', 'parent.anas0404@gmail.com', 'Samira', 'Yacoub Al Mansour, Rabat', '0661262978', 'Aucune', '2023-04-03', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 405/600 : Sofiane Bensaid
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('bensaid.sofiane1-eleve@tarl.ma', 'bensaid2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Sofiane', 'Bensaid', '2014-12-18', 'CE5', 'École TARL',
    '0633324375', 'parent.sofiane0405@gmail.com', 'Fatima', 'Tamesna, Rabat', '0607852082', 'Diabète', '2023-02-28', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 406/600 : Hind Faqihi
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('faqihi.hind-eleve@tarl.ma', 'faqihi2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Hind', 'Faqihi', '2015-03-23', 'CE5', 'École TARL',
    '0604312811', 'parent.hind0406@gmail.com', 'Amina', 'Mhamid, Rabat', '0643074210', 'Allergie pollen', '2022-08-09', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 407/600 : Rayan El Fassi
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('elfassi.rayan-eleve@tarl.ma', 'elfassi2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Rayan', 'El Fassi', '2015-01-22', 'CE5', 'École TARL',
    '0640857652', 'parent.rayan0407@gmail.com', 'Ahmed', 'Mhamid, Rabat', '0623933656', 'Aucune', '2021-12-18', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 408/600 : Fatima Zouiten
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('zouiten.fatima-eleve@tarl.ma', 'zouiten2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Fatima', 'Zouiten', '2014-03-29', 'CE5', 'École TARL',
    '0630270732', 'parent.fatima0408@gmail.com', 'Fatima', 'Yacoub Al Mansour, Rabat', '0662418055', 'Diabète', '2023-11-18', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 409/600 : Mehdi El Fassi
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('elfassi.mehdi-eleve@tarl.ma', 'elfassi2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Mehdi', 'El Fassi', '2015-03-25', 'CE5', 'École TARL',
    '0623994838', 'parent.mehdi0409@gmail.com', 'Mohamed', 'Agdal, Rabat', '0695888557', 'Asthme léger', '2025-03-21', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 410/600 : Anas Kabbaj
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('kabbaj.anas-eleve@tarl.ma', 'kabbaj2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Anas', 'Kabbaj', '2015-05-16', 'CE5', 'École TARL',
    '0660884492', 'parent.anas0410@gmail.com', 'Amina', 'Agdal, Rabat', '0618106959', 'Aucune', '2022-06-29', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 411/600 : Ayoub Benzineb
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('benzineb.ayoub-eleve@tarl.ma', 'benzineb2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Ayoub', 'Benzineb', '2014-07-20', 'CE5', 'École TARL',
    '0638134955', 'parent.ayoub0411@gmail.com', 'Ahmed', 'Souissi, Rabat', '0621272795', 'Allergie pollen', '2022-05-13', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 412/600 : Rania El Fassi
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('elfassi.rania1-eleve@tarl.ma', 'elfassi2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Rania', 'El Fassi', '2015-05-18', 'CE5', 'École TARL',
    '0664923782', 'parent.rania0412@gmail.com', 'Fatima', 'Taddart, Rabat', '0695377620', 'Allergie pollen', '2021-09-26', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 413/600 : Sofia Ramdani
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('ramdani.sofia-eleve@tarl.ma', 'ramdani2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Sofia', 'Ramdani', '2014-05-08', 'CE5', 'École TARL',
    '0640379876', 'parent.sofia0413@gmail.com', 'Samira', 'Mhamid, Rabat', '0656401511', 'Allergie aux arachides', '2023-09-18', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 414/600 : Hamza Boukili
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('boukili.hamza1-eleve@tarl.ma', 'boukili2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Hamza', 'Boukili', '2015-06-07', 'CE5', 'École TARL',
    '0608900040', 'parent.hamza0414@gmail.com', 'Khalid', 'Hay Nahda, Rabat', '0678793656', 'Allergie pollen', '2021-07-02', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 415/600 : Rayan Ramdani
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('ramdani.rayan4-eleve@tarl.ma', 'ramdani2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Rayan', 'Ramdani', '2014-09-01', 'CE5', 'École TARL',
    '0622667160', 'parent.rayan0415@gmail.com', 'Khalid', 'Agdal, Rabat', '0671787135', 'Asthme léger', '2024-05-23', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 416/600 : Yacine Benzineb
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('benzineb.yacine1-eleve@tarl.ma', 'benzineb2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Yacine', 'Benzineb', '2014-04-01', 'CE5', 'École TARL',
    '0661330888', 'parent.yacine0416@gmail.com', 'Fatima', 'Tamesna, Rabat', '0685917470', 'Aucune', '2024-06-27', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 417/600 : Anas Haddad
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('haddad.anas1-eleve@tarl.ma', 'haddad2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Anas', 'Haddad', '2014-04-17', 'CE5', 'École TARL',
    '0612078352', 'parent.anas0417@gmail.com', 'Nora', 'Tamesna, Rabat', '0619126946', 'Aucune', '2022-01-19', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 418/600 : Rania Rais
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('rais.rania-eleve@tarl.ma', 'rais2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Rania', 'Rais', '2014-07-26', 'CE5', 'École TARL',
    '0606279273', 'parent.rania0418@gmail.com', 'Mohamed', 'Taddart, Rabat', '0686054628', 'Asthme léger', '2022-09-10', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 419/600 : Youssef Zouiten
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('zouiten.youssef2-eleve@tarl.ma', 'zouiten2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Youssef', 'Zouiten', '2014-06-15', 'CE5', 'École TARL',
    '0658543529', 'parent.youssef0419@gmail.com', 'Nora', 'Agdal, Rabat', '0665568112', 'Asthme léger', '2023-03-20', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 420/600 : Hassan Ramdani
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('ramdani.hassan1-eleve@tarl.ma', 'ramdani2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Hassan', 'Ramdani', '2014-07-07', 'CE5', 'École TARL',
    '0625970680', 'parent.hassan0420@gmail.com', 'Amina', 'Agdal, Rabat', '0619215696', 'Diabète', '2022-04-28', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 421/600 : Nada Benzineb
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('benzineb.nada-eleve@tarl.ma', 'benzineb2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Nada', 'Benzineb', '2014-07-24', 'CE5', 'École TARL',
    '0678923534', 'parent.nada0421@gmail.com', 'Amina', 'Agdal, Rabat', '0644617746', 'Allergie pollen', '2023-01-06', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 422/600 : Ayoub Bennani
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('bennani.ayoub-eleve@tarl.ma', 'bennani2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Ayoub', 'Bennani', '2014-10-13', 'CE5', 'École TARL',
    '0607107722', 'parent.ayoub0422@gmail.com', 'Hassan', 'Mhamid, Rabat', '0687764026', 'Diabète', '2020-09-20', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 423/600 : Rayan Zouiten
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('zouiten.rayan-eleve@tarl.ma', 'zouiten2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Rayan', 'Zouiten', '2014-02-25', 'CE5', 'École TARL',
    '0617739749', 'parent.rayan0423@gmail.com', 'Amina', 'Hay Riad, Rabat', '0639309730', 'Asthme léger', '2023-11-23', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 424/600 : Hassan Haddad
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('haddad.hassan1-eleve@tarl.ma', 'haddad2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Hassan', 'Haddad', '2015-01-04', 'CE5', 'École TARL',
    '0600361946', 'parent.hassan0424@gmail.com', 'Mohamed', 'Tamesna, Rabat', '0654449339', 'Aucune', '2024-03-31', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 425/600 : Adam El Idrissi
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('elidrissi.adam1-eleve@tarl.ma', 'elidrissi2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Adam', 'El Idrissi', '2014-10-13', 'CE5', 'École TARL',
    '0696586179', 'parent.adam0425@gmail.com', 'Ahmed', 'Bourgogne, Rabat', '0637503234', 'Asthme léger', '2023-06-17', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 426/600 : Zineb Benzineb
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('benzineb.zineb1-eleve@tarl.ma', 'benzineb2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Zineb', 'Benzineb', '2014-05-06', 'CE5', 'École TARL',
    '0613663751', 'parent.zineb0426@gmail.com', 'Samira', 'Tamesna, Rabat', '0637960644', 'Allergie pollen', '2023-04-18', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 427/600 : Samira Mouhoub
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('mouhoub.samira-eleve@tarl.ma', 'mouhoub2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Samira', 'Mouhoub', '2014-09-14', 'CE5', 'École TARL',
    '0660403525', 'parent.samira0427@gmail.com', 'Nora', 'Hay Riad, Rabat', '0642078057', 'Asthme léger', '2022-12-04', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 428/600 : Yacine Alami
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('alami.yacine-eleve@tarl.ma', 'alami2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Yacine', 'Alami', '2014-10-22', 'CE5', 'École TARL',
    '0657324333', 'parent.yacine0428@gmail.com', 'Amina', 'Yacoub Al Mansour, Rabat', '0652598102', 'Allergie pollen', '2020-06-27', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 429/600 : Sofia Hakimi
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('hakimi.sofia1-eleve@tarl.ma', 'hakimi2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Sofia', 'Hakimi', '2014-04-16', 'CE5', 'École TARL',
    '0621792359', 'parent.sofia0429@gmail.com', 'Khalid', 'Hay Nahda, Rabat', '0643846824', 'Asthme léger', '2022-04-01', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 430/600 : Nada Rais
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('rais.nada-eleve@tarl.ma', 'rais2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Nada', 'Rais', '2015-04-19', 'CE5', 'École TARL',
    '0650391678', 'parent.nada0430@gmail.com', 'Amina', 'Tamesna, Rabat', '0660743335', 'Diabète', '2020-07-08', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 431/600 : Ismail Alami
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('alami.ismail-eleve@tarl.ma', 'alami2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Ismail', 'Alami', '2014-03-17', 'CE5', 'École TARL',
    '0627715781', 'parent.ismail0431@gmail.com', 'Samira', 'Bourgogne, Rabat', '0607397130', 'Aucune', '2024-06-16', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 432/600 : Sofia El Idrissi
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('elidrissi.sofia1-eleve@tarl.ma', 'elidrissi2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Sofia', 'El Idrissi', '2014-02-16', 'CE5', 'École TARL',
    '0669311458', 'parent.sofia0432@gmail.com', 'Hassan', 'Bourgogne, Rabat', '0682204397', 'Asthme léger', '2023-07-04', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 433/600 : Ghita Bennani
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('bennani.ghita2-eleve@tarl.ma', 'bennani2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Ghita', 'Bennani', '2014-10-30', 'CE5', 'École TARL',
    '0697466303', 'parent.ghita0433@gmail.com', 'Ahmed', 'Agdal, Rabat', '0627491121', 'Diabète', '2023-01-25', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 434/600 : Ghita Oulad
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('oulad.ghita-eleve@tarl.ma', 'oulad2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Ghita', 'Oulad', '2015-02-17', 'CE5', 'École TARL',
    '0624657196', 'parent.ghita0434@gmail.com', 'Amina', 'Tamesna, Rabat', '0696647625', 'Allergie pollen', '2020-06-29', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 435/600 : Ismail Saidi
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('saidi.ismail-eleve@tarl.ma', 'saidi2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Ismail', 'Saidi', '2015-03-03', 'CE5', 'École TARL',
    '0602893898', 'parent.ismail0435@gmail.com', 'Nora', 'Bourgogne, Rabat', '0675709089', 'Aucune', '2020-06-30', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 436/600 : Kenza Haddad
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('haddad.kenza-eleve@tarl.ma', 'haddad2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Kenza', 'Haddad', '2014-07-13', 'CE5', 'École TARL',
    '0636763776', 'parent.kenza0436@gmail.com', 'Fatima', 'Hay Riad, Rabat', '0681074743', 'Asthme léger', '2024-05-04', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 437/600 : Laila Bennani
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('bennani.laila-eleve@tarl.ma', 'bennani2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Laila', 'Bennani', '2015-03-27', 'CE5', 'École TARL',
    '0609056511', 'parent.laila0437@gmail.com', 'Hassan', 'Agdal, Rabat', '0675441654', 'Allergie aux arachides', '2020-11-17', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 438/600 : Aya Toumi
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('toumi.aya-eleve@tarl.ma', 'toumi2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Aya', 'Toumi', '2014-09-17', 'CE5', 'École TARL',
    '0641236443', 'parent.aya0438@gmail.com', 'Fatima', 'Yacoub Al Mansour, Rabat', '0669395624', 'Allergie pollen', '2020-04-18', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 439/600 : Ilham Benzineb
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('benzineb.ilham2-eleve@tarl.ma', 'benzineb2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Ilham', 'Benzineb', '2014-09-24', 'CE5', 'École TARL',
    '0682302527', 'parent.ilham0439@gmail.com', 'Fatima', 'Ain Sbaâ, Rabat', '0686058458', 'Asthme léger', '2024-12-29', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 440/600 : Rania Zouiten
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('zouiten.rania-eleve@tarl.ma', 'zouiten2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Rania', 'Zouiten', '2014-07-25', 'CE5', 'École TARL',
    '0615975037', 'parent.rania0440@gmail.com', 'Hassan', 'Hay Nahda, Rabat', '0698401731', 'Asthme léger', '2022-08-13', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 441/600 : Ismail Boukili
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('boukili.ismail1-eleve@tarl.ma', 'boukili2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Ismail', 'Boukili', '2015-02-03', 'CE5', 'École TARL',
    '0633054665', 'parent.ismail0441@gmail.com', 'Hassan', 'Agdal, Rabat', '0637101059', 'Asthme léger', '2020-10-14', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 442/600 : Amina Benzineb
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('benzineb.amina-eleve@tarl.ma', 'benzineb2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Amina', 'Benzineb', '2014-09-03', 'CE5', 'École TARL',
    '0641965279', 'parent.amina0442@gmail.com', 'Amina', 'Hay Nahda, Rabat', '0655905527', 'Diabète', '2022-03-31', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 443/600 : Sofia Saidi
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('saidi.sofia2-eleve@tarl.ma', 'saidi2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Sofia', 'Saidi', '2015-03-26', 'CE5', 'École TARL',
    '0603322223', 'parent.sofia0443@gmail.com', 'Hassan', 'Tamesna, Rabat', '0607132050', 'Asthme léger', '2020-10-21', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 444/600 : Rania Rais
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('rais.rania1-eleve@tarl.ma', 'rais2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Rania', 'Rais', '2014-11-30', 'CE5', 'École TARL',
    '0612054329', 'parent.rania0444@gmail.com', 'Mohamed', 'Hay Riad, Rabat', '0657712770', 'Allergie aux arachides', '2024-02-22', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 445/600 : Bilal Alami
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('alami.bilal-eleve@tarl.ma', 'alami2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Bilal', 'Alami', '2014-07-04', 'CE5', 'École TARL',
    '0636920832', 'parent.bilal0445@gmail.com', 'Fatima', 'Hay Riad, Rabat', '0655662120', 'Asthme léger', '2021-02-22', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 446/600 : Hassan Rais
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('rais.hassan-eleve@tarl.ma', 'rais2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Hassan', 'Rais', '2014-08-25', 'CE5', 'École TARL',
    '0603233910', 'parent.hassan0446@gmail.com', 'Samira', 'Hay Riad, Rabat', '0647126452', 'Diabète', '2021-07-20', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 447/600 : Yacine Rais
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('rais.yacine-eleve@tarl.ma', 'rais2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Yacine', 'Rais', '2014-07-20', 'CE5', 'École TARL',
    '0629028035', 'parent.yacine0447@gmail.com', 'Fatima', 'Bourgogne, Rabat', '0657024078', 'Asthme léger', '2021-06-27', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 448/600 : Bilal Ramdani
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('ramdani.bilal-eleve@tarl.ma', 'ramdani2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Bilal', 'Ramdani', '2014-12-13', 'CE5', 'École TARL',
    '0694059098', 'parent.bilal0448@gmail.com', 'Hassan', 'Hay Riad, Rabat', '0605718008', 'Diabète', '2022-04-14', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 449/600 : Hamza Oulad
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('oulad.hamza-eleve@tarl.ma', 'oulad2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Hamza', 'Oulad', '2014-09-24', 'CE5', 'École TARL',
    '0669988426', 'parent.hamza0449@gmail.com', 'Nora', 'Ain Sbaâ, Rabat', '0627769830', 'Allergie aux arachides', '2023-03-05', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 450/600 : Aya Ramdani
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('ramdani.aya-eleve@tarl.ma', 'ramdani2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Aya', 'Ramdani', '2014-02-20', 'CE5', 'École TARL',
    '0692841263', 'parent.aya0450@gmail.com', 'Fatima', 'Tamesna, Rabat', '0653944620', 'Diabète', '2023-11-27', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 451/600 : Omar Rais
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('rais.omar1-eleve@tarl.ma', 'rais2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Omar', 'Rais', '2015-01-05', 'CE5', 'École TARL',
    '0695335716', 'parent.omar0451@gmail.com', 'Khalid', 'Bourgogne, Rabat', '0686769273', 'Aucune', '2022-08-03', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 452/600 : Adam Oulad
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('oulad.adam1-eleve@tarl.ma', 'oulad2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Adam', 'Oulad', '2015-05-11', 'CE5', 'École TARL',
    '0634464344', 'parent.adam0452@gmail.com', 'Ahmed', 'Hay Nahda, Rabat', '0660964077', 'Allergie aux arachides', '2021-08-09', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 453/600 : Hind Benzineb
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('benzineb.hind-eleve@tarl.ma', 'benzineb2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Hind', 'Benzineb', '2015-06-03', 'CE5', 'École TARL',
    '0647605786', 'parent.hind0453@gmail.com', 'Samira', 'Hay Nahda, Rabat', '0666273504', 'Diabète', '2024-08-14', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 454/600 : Nadir Kabbaj
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('kabbaj.nadir-eleve@tarl.ma', 'kabbaj2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Nadir', 'Kabbaj', '2014-11-17', 'CE5', 'École TARL',
    '0647966782', 'parent.nadir0454@gmail.com', 'Khalid', 'Hay Nahda, Rabat', '0688560512', 'Aucune', '2023-11-06', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 455/600 : Fatima Zouiten
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('zouiten.fatima1-eleve@tarl.ma', 'zouiten2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Fatima', 'Zouiten', '2014-07-29', 'CE5', 'École TARL',
    '0657870858', 'parent.fatima0455@gmail.com', 'Hassan', 'Bourgogne, Rabat', '0611315258', 'Allergie pollen', '2024-03-05', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 456/600 : Meryem Chakiri
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('chakiri.meryem-eleve@tarl.ma', 'chakiri2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Meryem', 'Chakiri', '2015-05-28', 'CE5', 'École TARL',
    '0660074883', 'parent.meryem0456@gmail.com', 'Khalid', 'Taddart, Rabat', '0609751074', 'Allergie aux arachides', '2025-02-17', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 457/600 : Sara Chakiri
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('chakiri.sara-eleve@tarl.ma', 'chakiri2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Sara', 'Chakiri', '2014-02-14', 'CE5', 'École TARL',
    '0656700599', 'parent.sara0457@gmail.com', 'Khalid', 'Souissi, Rabat', '0668308666', 'Allergie pollen', '2025-03-05', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 458/600 : Ismail Hakimi
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('hakimi.ismail1-eleve@tarl.ma', 'hakimi2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Ismail', 'Hakimi', '2014-11-27', 'CE5', 'École TARL',
    '0631236520', 'parent.ismail0458@gmail.com', 'Amina', 'Hay Riad, Rabat', '0642087504', 'Asthme léger', '2025-01-05', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 459/600 : Fatima Ramdani
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('ramdani.fatima-eleve@tarl.ma', 'ramdani2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Fatima', 'Ramdani', '2014-08-18', 'CE5', 'École TARL',
    '0688035615', 'parent.fatima0459@gmail.com', 'Fatima', 'Agdal, Rabat', '0697639389', 'Diabète', '2023-05-23', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 460/600 : Hamza El Haq
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('elhaq.hamza-eleve@tarl.ma', 'elhaq2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Hamza', 'El Haq', '2014-12-30', 'CE5', 'École TARL',
    '0633768395', 'parent.hamza0460@gmail.com', 'Samira', 'Hay Nahda, Rabat', '0692980278', 'Allergie aux arachides', '2024-06-09', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 461/600 : Zineb Mouhoub
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('mouhoub.zineb-eleve@tarl.ma', 'mouhoub2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Zineb', 'Mouhoub', '2015-04-03', 'CE5', 'École TARL',
    '0633879852', 'parent.zineb0461@gmail.com', 'Khalid', 'Yacoub Al Mansour, Rabat', '0607994284', 'Aucune', '2023-09-03', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 462/600 : Youssef Zouiten
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('zouiten.youssef3-eleve@tarl.ma', 'zouiten2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Youssef', 'Zouiten', '2014-09-11', 'CE5', 'École TARL',
    '0661317351', 'parent.youssef0462@gmail.com', 'Samira', 'Taddart, Rabat', '0629508944', 'Aucune', '2021-07-22', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 463/600 : Bilal Zouiten
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('zouiten.bilal2-eleve@tarl.ma', 'zouiten2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Bilal', 'Zouiten', '2014-07-20', 'CE5', 'École TARL',
    '0614634058', 'parent.bilal0463@gmail.com', 'Amina', 'Hay Riad, Rabat', '0659591270', 'Aucune', '2023-12-14', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 464/600 : Khalid Faqihi
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('faqihi.khalid-eleve@tarl.ma', 'faqihi2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Khalid', 'Faqihi', '2015-01-08', 'CE5', 'École TARL',
    '0622531297', 'parent.khalid0464@gmail.com', 'Ahmed', 'Taddart, Rabat', '0640366675', 'Aucune', '2023-05-22', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 465/600 : Nada El Fassi
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('elfassi.nada1-eleve@tarl.ma', 'elfassi2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Nada', 'El Fassi', '2015-02-10', 'CE5', 'École TARL',
    '0611067964', 'parent.nada0465@gmail.com', 'Amina', 'Ain Sbaâ, Rabat', '0683501855', 'Allergie aux arachides', '2024-02-16', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 466/600 : Sofia Boukili
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('boukili.sofia-eleve@tarl.ma', 'boukili2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Sofia', 'Boukili', '2015-05-11', 'CE5', 'École TARL',
    '0671605473', 'parent.sofia0466@gmail.com', 'Mohamed', 'Hay Nahda, Rabat', '0647507777', 'Asthme léger', '2021-04-04', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 467/600 : Hamza Bennani
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('bennani.hamza2-eleve@tarl.ma', 'bennani2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Hamza', 'Bennani', '2014-11-11', 'CE5', 'École TARL',
    '0661905282', 'parent.hamza0467@gmail.com', 'Samira', 'Hay Nahda, Rabat', '0697422774', 'Diabète', '2024-06-18', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 468/600 : Ibrahim El Haq
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('elhaq.ibrahim2-eleve@tarl.ma', 'elhaq2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Ibrahim', 'El Haq', '2015-05-01', 'CE5', 'École TARL',
    '0686852024', 'parent.ibrahim0468@gmail.com', 'Nora', 'Souissi, Rabat', '0667594164', 'Asthme léger', '2025-01-21', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 469/600 : Othmane Chakiri
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('chakiri.othmane-eleve@tarl.ma', 'chakiri2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Othmane', 'Chakiri', '2015-03-18', 'CE5', 'École TARL',
    '0671138494', 'parent.othmane0469@gmail.com', 'Ahmed', 'Yacoub Al Mansour, Rabat', '0634765082', 'Allergie pollen', '2021-12-15', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 470/600 : Anas Zouiten
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('zouiten.anas-eleve@tarl.ma', 'zouiten2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Anas', 'Zouiten', '2014-09-29', 'CE5', 'École TARL',
    '0687531576', 'parent.anas0470@gmail.com', 'Ahmed', 'Mhamid, Rabat', '0620269482', 'Asthme léger', '2022-09-12', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 471/600 : Tahar Saidi
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('saidi.tahar1-eleve@tarl.ma', 'saidi2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Tahar', 'Saidi', '2014-09-22', 'CE5', 'École TARL',
    '0614591543', 'parent.tahar0471@gmail.com', 'Khalid', 'Agdal, Rabat', '0684024195', 'Diabète', '2021-07-28', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 472/600 : Omar Oulad
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('oulad.omar-eleve@tarl.ma', 'oulad2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Omar', 'Oulad', '2014-05-04', 'CE5', 'École TARL',
    '0630107546', 'parent.omar0472@gmail.com', 'Ahmed', 'Taddart, Rabat', '0664206629', 'Diabète', '2024-03-24', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 473/600 : Youssef El Haq
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('elhaq.youssef1-eleve@tarl.ma', 'elhaq2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Youssef', 'El Haq', '2015-02-12', 'CE5', 'École TARL',
    '0606579691', 'parent.youssef0473@gmail.com', 'Hassan', 'Hay Riad, Rabat', '0643491775', 'Allergie aux arachides', '2021-02-03', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 474/600 : Ghita Ramdani
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('ramdani.ghita2-eleve@tarl.ma', 'ramdani2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Ghita', 'Ramdani', '2014-06-06', 'CE5', 'École TARL',
    '0624995060', 'parent.ghita0474@gmail.com', 'Khalid', 'Souissi, Rabat', '0604473328', 'Aucune', '2025-01-20', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 475/600 : Wafae Bennani
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('bennani.wafae1-eleve@tarl.ma', 'bennani2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Wafae', 'Bennani', '2014-10-25', 'CE5', 'École TARL',
    '0681184219', 'parent.wafae0475@gmail.com', 'Mohamed', 'Bourgogne, Rabat', '0657262138', 'Allergie aux arachides', '2024-08-06', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 476/600 : Ayoub Benzineb
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('benzineb.ayoub1-eleve@tarl.ma', 'benzineb2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Ayoub', 'Benzineb', '2014-08-16', 'CE5', 'École TARL',
    '0680215953', 'parent.ayoub0476@gmail.com', 'Khalid', 'Bourgogne, Rabat', '0686093227', 'Asthme léger', '2024-12-17', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 477/600 : Laila Oulad
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('oulad.laila1-eleve@tarl.ma', 'oulad2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Laila', 'Oulad', '2014-05-14', 'CE5', 'École TARL',
    '0632157075', 'parent.laila0477@gmail.com', 'Hassan', 'Taddart, Rabat', '0642644772', 'Aucune', '2023-06-29', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 478/600 : Othmane Kabbaj
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('kabbaj.othmane1-eleve@tarl.ma', 'kabbaj2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Othmane', 'Kabbaj', '2015-01-01', 'CE5', 'École TARL',
    '0685417212', 'parent.othmane0478@gmail.com', 'Hassan', 'Yacoub Al Mansour, Rabat', '0638718078', 'Allergie aux arachides', '2023-02-03', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 479/600 : Nadir El Haq
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('elhaq.nadir1-eleve@tarl.ma', 'elhaq2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Nadir', 'El Haq', '2014-03-07', 'CE5', 'École TARL',
    '0662970490', 'parent.nadir0479@gmail.com', 'Hassan', 'Tamesna, Rabat', '0650473227', 'Allergie pollen', '2020-11-01', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 480/600 : Yacine Faqihi
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('faqihi.yacine3-eleve@tarl.ma', 'faqihi2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Yacine', 'Faqihi', '2014-08-16', 'CE5', 'École TARL',
    '0679574123', 'parent.yacine0480@gmail.com', 'Nora', 'Ain Sbaâ, Rabat', '0649933541', 'Diabète', '2020-08-08', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 481/600 : Anas Boukili
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('boukili.anas1-eleve@tarl.ma', 'boukili2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Anas', 'Boukili', '2015-05-27', 'CE5', 'École TARL',
    '0684460255', 'parent.anas0481@gmail.com', 'Amina', 'Agdal, Rabat', '0694063031', 'Allergie aux arachides', '2022-03-27', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 482/600 : Hind Boukili
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('boukili.hind-eleve@tarl.ma', 'boukili2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Hind', 'Boukili', '2014-11-22', 'CE5', 'École TARL',
    '0683052725', 'parent.hind0482@gmail.com', 'Khalid', 'Mhamid, Rabat', '0675022248', 'Asthme léger', '2021-11-27', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 483/600 : Omar Chakiri
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('chakiri.omar1-eleve@tarl.ma', 'chakiri2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Omar', 'Chakiri', '2015-01-16', 'CE5', 'École TARL',
    '0610153508', 'parent.omar0483@gmail.com', 'Khalid', 'Bourgogne, Rabat', '0619247175', 'Allergie pollen', '2021-11-01', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 484/600 : Meryem Kabbaj
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('kabbaj.meryem-eleve@tarl.ma', 'kabbaj2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Meryem', 'Kabbaj', '2015-03-26', 'CE5', 'École TARL',
    '0667777714', 'parent.meryem0484@gmail.com', 'Amina', 'Tamesna, Rabat', '0637554099', 'Aucune', '2024-06-08', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 485/600 : Imane El Haq
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('elhaq.imane-eleve@tarl.ma', 'elhaq2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Imane', 'El Haq', '2015-05-11', 'CE5', 'École TARL',
    '0641825604', 'parent.imane0485@gmail.com', 'Amina', 'Hay Nahda, Rabat', '0612065862', 'Allergie pollen', '2023-05-14', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 486/600 : Bilal Oulad
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('oulad.bilal-eleve@tarl.ma', 'oulad2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Bilal', 'Oulad', '2015-05-30', 'CE5', 'École TARL',
    '0637288603', 'parent.bilal0486@gmail.com', 'Mohamed', 'Mhamid, Rabat', '0692527200', 'Diabète', '2024-09-01', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 487/600 : Ilham Haddad
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('haddad.ilham-eleve@tarl.ma', 'haddad2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Ilham', 'Haddad', '2014-09-30', 'CE5', 'École TARL',
    '0642527069', 'parent.ilham0487@gmail.com', 'Fatima', 'Ain Sbaâ, Rabat', '0686763841', 'Allergie aux arachides', '2023-08-07', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 488/600 : Rania Oulad
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('oulad.rania-eleve@tarl.ma', 'oulad2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Rania', 'Oulad', '2014-02-28', 'CE5', 'École TARL',
    '0640669272', 'parent.rania0488@gmail.com', 'Nora', 'Agdal, Rabat', '0622646120', 'Allergie pollen', '2024-10-23', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 489/600 : Samira Benzineb
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('benzineb.samira-eleve@tarl.ma', 'benzineb2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Samira', 'Benzineb', '2014-08-20', 'CE5', 'École TARL',
    '0603937169', 'parent.samira0489@gmail.com', 'Samira', 'Agdal, Rabat', '0614092107', 'Diabète', '2023-11-05', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 490/600 : Meryem Boukili
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('boukili.meryem-eleve@tarl.ma', 'boukili2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Meryem', 'Boukili', '2014-12-15', 'CE5', 'École TARL',
    '0602989550', 'parent.meryem0490@gmail.com', 'Khalid', 'Bourgogne, Rabat', '0607350328', 'Aucune', '2023-10-21', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 491/600 : Sofia Zouiten
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('zouiten.sofia1-eleve@tarl.ma', 'zouiten2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Sofia', 'Zouiten', '2015-03-20', 'CE5', 'École TARL',
    '0658313567', 'parent.sofia0491@gmail.com', 'Fatima', 'Ain Sbaâ, Rabat', '0674543478', 'Aucune', '2024-01-18', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 492/600 : Lina Rais
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('rais.lina-eleve@tarl.ma', 'rais2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Lina', 'Rais', '2015-05-01', 'CE5', 'École TARL',
    '0675286202', 'parent.lina0492@gmail.com', 'Khalid', 'Hay Riad, Rabat', '0663601474', 'Diabète', '2024-08-06', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 493/600 : Omar Rais
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('rais.omar2-eleve@tarl.ma', 'rais2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Omar', 'Rais', '2014-09-04', 'CE5', 'École TARL',
    '0603508458', 'parent.omar0493@gmail.com', 'Fatima', 'Tamesna, Rabat', '0699539558', 'Aucune', '2021-07-10', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 494/600 : Fatima Bensaid
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('bensaid.fatima1-eleve@tarl.ma', 'bensaid2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Fatima', 'Bensaid', '2014-03-02', 'CE5', 'École TARL',
    '0632711775', 'parent.fatima0494@gmail.com', 'Hassan', 'Souissi, Rabat', '0657293445', 'Diabète', '2024-01-11', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 495/600 : Rayan El Haq
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('elhaq.rayan-eleve@tarl.ma', 'elhaq2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Rayan', 'El Haq', '2014-04-01', 'CE5', 'École TARL',
    '0653992918', 'parent.rayan0495@gmail.com', 'Samira', 'Bourgogne, Rabat', '0612094909', 'Asthme léger', '2022-06-20', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 496/600 : Salma El Haq
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('elhaq.salma1-eleve@tarl.ma', 'elhaq2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Salma', 'El Haq', '2014-07-08', 'CE5', 'École TARL',
    '0607274920', 'parent.salma0496@gmail.com', 'Ahmed', 'Hay Nahda, Rabat', '0636947131', 'Diabète', '2021-10-18', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 497/600 : Salma Zouiten
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('zouiten.salma-eleve@tarl.ma', 'zouiten2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Salma', 'Zouiten', '2014-08-18', 'CE5', 'École TARL',
    '0602584014', 'parent.salma0497@gmail.com', 'Nora', 'Mhamid, Rabat', '0655403804', 'Asthme léger', '2023-01-13', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 498/600 : Khalid El Haq
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('elhaq.khalid-eleve@tarl.ma', 'elhaq2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Khalid', 'El Haq', '2014-09-17', 'CE5', 'École TARL',
    '0667288068', 'parent.khalid0498@gmail.com', 'Nora', 'Mhamid, Rabat', '0645936972', 'Aucune', '2024-09-20', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 499/600 : Tahar Bensaid
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('bensaid.tahar1-eleve@tarl.ma', 'bensaid2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Tahar', 'Bensaid', '2014-10-14', 'CE5', 'École TARL',
    '0679630252', 'parent.tahar0499@gmail.com', 'Amina', 'Bourgogne, Rabat', '0609430810', 'Aucune', '2024-11-20', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 500/600 : Khalid Boukili
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('boukili.khalid-eleve@tarl.ma', 'boukili2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Khalid', 'Boukili', '2014-05-04', 'CE5', 'École TARL',
    '0677140595', 'parent.khalid0500@gmail.com', 'Samira', 'Tamesna, Rabat', '0697056894', 'Diabète', '2021-12-11', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;


-- ======================================
-- NIVEAU CE6 (100 élèves)
-- ======================================

-- Élève 501/600 : Ibrahim Kabbaj
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('kabbaj.ibrahim-eleve@tarl.ma', 'kabbaj2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Ibrahim', 'Kabbaj', '2014-01-28', 'CE6', 'École TARL',
    '0671207566', 'parent.ibrahim0501@gmail.com', 'Nora', 'Taddart, Rabat', '0676628365', 'Aucune', '2021-04-27', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 502/600 : Othmane Zouiten
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('zouiten.othmane-eleve@tarl.ma', 'zouiten2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Othmane', 'Zouiten', '2013-02-19', 'CE6', 'École TARL',
    '0664771077', 'parent.othmane0502@gmail.com', 'Khalid', 'Hay Riad, Rabat', '0679453061', 'Aucune', '2022-04-01', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 503/600 : Samira Hakimi
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('hakimi.samira1-eleve@tarl.ma', 'hakimi2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Samira', 'Hakimi', '2013-08-18', 'CE6', 'École TARL',
    '0619379904', 'parent.samira0503@gmail.com', 'Mohamed', 'Hay Nahda, Rabat', '0648254931', 'Diabète', '2020-07-15', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 504/600 : Othmane Hakimi
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('hakimi.othmane1-eleve@tarl.ma', 'hakimi2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Othmane', 'Hakimi', '2014-04-01', 'CE6', 'École TARL',
    '0689726031', 'parent.othmane0504@gmail.com', 'Samira', 'Agdal, Rabat', '0602208376', 'Diabète', '2020-08-06', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 505/600 : Tahar El Idrissi
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('elidrissi.tahar1-eleve@tarl.ma', 'elidrissi2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Tahar', 'El Idrissi', '2014-01-20', 'CE6', 'École TARL',
    '0668022231', 'parent.tahar0505@gmail.com', 'Khalid', 'Souissi, Rabat', '0661010112', 'Aucune', '2023-03-07', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 506/600 : Ibrahim Boukili
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('boukili.ibrahim-eleve@tarl.ma', 'boukili2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Ibrahim', 'Boukili', '2013-03-21', 'CE6', 'École TARL',
    '0610568278', 'parent.ibrahim0506@gmail.com', 'Hassan', 'Bourgogne, Rabat', '0674674960', 'Asthme léger', '2022-07-06', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 507/600 : Ilyas Kabbaj
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('kabbaj.ilyas1-eleve@tarl.ma', 'kabbaj2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Ilyas', 'Kabbaj', '2013-03-07', 'CE6', 'École TARL',
    '0601114468', 'parent.ilyas0507@gmail.com', 'Nora', 'Bourgogne, Rabat', '0602200736', 'Asthme léger', '2021-10-01', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 508/600 : Fatima Benzineb
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('benzineb.fatima-eleve@tarl.ma', 'benzineb2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Fatima', 'Benzineb', '2013-10-08', 'CE6', 'École TARL',
    '0671830720', 'parent.fatima0508@gmail.com', 'Samira', 'Bourgogne, Rabat', '0683907424', 'Aucune', '2024-02-12', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 509/600 : Bilal Hakimi
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('hakimi.bilal1-eleve@tarl.ma', 'hakimi2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Bilal', 'Hakimi', '2014-02-17', 'CE6', 'École TARL',
    '0644333576', 'parent.bilal0509@gmail.com', 'Hassan', 'Hay Nahda, Rabat', '0666543146', 'Allergie pollen', '2020-12-11', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 510/600 : Youssef Saidi
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('saidi.youssef-eleve@tarl.ma', 'saidi2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Youssef', 'Saidi', '2013-03-27', 'CE6', 'École TARL',
    '0689521772', 'parent.youssef0510@gmail.com', 'Amina', 'Souissi, Rabat', '0612049923', 'Aucune', '2021-05-16', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 511/600 : Bilal Bennani
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('bennani.bilal-eleve@tarl.ma', 'bennani2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Bilal', 'Bennani', '2013-03-06', 'CE6', 'École TARL',
    '0655199758', 'parent.bilal0511@gmail.com', 'Khalid', 'Tamesna, Rabat', '0628056524', 'Aucune', '2022-11-30', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 512/600 : Hassan Benzineb
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('benzineb.hassan-eleve@tarl.ma', 'benzineb2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Hassan', 'Benzineb', '2013-06-23', 'CE6', 'École TARL',
    '0682405710', 'parent.hassan0512@gmail.com', 'Khalid', 'Bourgogne, Rabat', '0652690441', 'Diabète', '2023-10-04', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 513/600 : Ayoub El Haq
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('elhaq.ayoub-eleve@tarl.ma', 'elhaq2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Ayoub', 'El Haq', '2014-05-04', 'CE6', 'École TARL',
    '0655394388', 'parent.ayoub0513@gmail.com', 'Samira', 'Hay Nahda, Rabat', '0678942013', 'Allergie aux arachides', '2023-01-16', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 514/600 : Nora El Haq
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('elhaq.nora1-eleve@tarl.ma', 'elhaq2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Nora', 'El Haq', '2014-05-11', 'CE6', 'École TARL',
    '0682883453', 'parent.nora0514@gmail.com', 'Amina', 'Yacoub Al Mansour, Rabat', '0641568418', 'Allergie aux arachides', '2021-07-17', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 515/600 : Fatima Chakiri
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('chakiri.fatima1-eleve@tarl.ma', 'chakiri2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Fatima', 'Chakiri', '2013-05-13', 'CE6', 'École TARL',
    '0650327649', 'parent.fatima0515@gmail.com', 'Amina', 'Souissi, Rabat', '0696633238', 'Allergie pollen', '2021-05-22', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 516/600 : Hamza El Idrissi
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('elidrissi.hamza1-eleve@tarl.ma', 'elidrissi2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Hamza', 'El Idrissi', '2014-05-03', 'CE6', 'École TARL',
    '0658438347', 'parent.hamza0516@gmail.com', 'Ahmed', 'Mhamid, Rabat', '0697165313', 'Allergie aux arachides', '2020-07-13', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 517/600 : Mehdi Saidi
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('saidi.mehdi-eleve@tarl.ma', 'saidi2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Mehdi', 'Saidi', '2013-11-27', 'CE6', 'École TARL',
    '0636890400', 'parent.mehdi0517@gmail.com', 'Samira', 'Agdal, Rabat', '0662971460', 'Diabète', '2024-08-16', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 518/600 : Rania Saidi
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('saidi.rania-eleve@tarl.ma', 'saidi2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Rania', 'Saidi', '2013-12-16', 'CE6', 'École TARL',
    '0614024523', 'parent.rania0518@gmail.com', 'Ahmed', 'Tamesna, Rabat', '0652885854', 'Diabète', '2023-03-26', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 519/600 : Aya Hakimi
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('hakimi.aya1-eleve@tarl.ma', 'hakimi2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Aya', 'Hakimi', '2013-10-25', 'CE6', 'École TARL',
    '0630294946', 'parent.aya0519@gmail.com', 'Ahmed', 'Taddart, Rabat', '0687153425', 'Aucune', '2021-11-08', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 520/600 : Sofia Bennani
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('bennani.sofia1-eleve@tarl.ma', 'bennani2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Sofia', 'Bennani', '2014-02-12', 'CE6', 'École TARL',
    '0634254790', 'parent.sofia0520@gmail.com', 'Amina', 'Yacoub Al Mansour, Rabat', '0650204645', 'Diabète', '2024-07-08', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 521/600 : Aya Haddad
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('haddad.aya-eleve@tarl.ma', 'haddad2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Aya', 'Haddad', '2013-05-30', 'CE6', 'École TARL',
    '0603874563', 'parent.aya0521@gmail.com', 'Mohamed', 'Souissi, Rabat', '0606347116', 'Allergie aux arachides', '2024-09-18', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 522/600 : Hassan El Fassi
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('elfassi.hassan1-eleve@tarl.ma', 'elfassi2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Hassan', 'El Fassi', '2013-10-31', 'CE6', 'École TARL',
    '0659167110', 'parent.hassan0522@gmail.com', 'Hassan', 'Agdal, Rabat', '0651744104', 'Allergie pollen', '2023-01-12', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 523/600 : Ayoub Rais
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('rais.ayoub-eleve@tarl.ma', 'rais2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Ayoub', 'Rais', '2013-11-10', 'CE6', 'École TARL',
    '0652441483', 'parent.ayoub0523@gmail.com', 'Khalid', 'Tamesna, Rabat', '0632293621', 'Aucune', '2020-06-26', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 524/600 : Samira Rais
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('rais.samira-eleve@tarl.ma', 'rais2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Samira', 'Rais', '2014-03-18', 'CE6', 'École TARL',
    '0629551230', 'parent.samira0524@gmail.com', 'Mohamed', 'Souissi, Rabat', '0612436278', 'Allergie aux arachides', '2021-05-07', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 525/600 : Omar Bensaid
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('bensaid.omar-eleve@tarl.ma', 'bensaid2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Omar', 'Bensaid', '2013-09-23', 'CE6', 'École TARL',
    '0600843445', 'parent.omar0525@gmail.com', 'Hassan', 'Ain Sbaâ, Rabat', '0682635115', 'Aucune', '2024-09-22', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 526/600 : Hamza Haddad
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('haddad.hamza-eleve@tarl.ma', 'haddad2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Hamza', 'Haddad', '2013-06-16', 'CE6', 'École TARL',
    '0600523651', 'parent.hamza0526@gmail.com', 'Hassan', 'Hay Riad, Rabat', '0693500862', 'Asthme léger', '2024-01-01', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 527/600 : Youssef Kabbaj
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('kabbaj.youssef-eleve@tarl.ma', 'kabbaj2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Youssef', 'Kabbaj', '2013-06-17', 'CE6', 'École TARL',
    '0614198255', 'parent.youssef0527@gmail.com', 'Fatima', 'Hay Riad, Rabat', '0647717384', 'Aucune', '2020-09-21', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 528/600 : Wafae Chakiri
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('chakiri.wafae-eleve@tarl.ma', 'chakiri2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Wafae', 'Chakiri', '2013-09-20', 'CE6', 'École TARL',
    '0614820345', 'parent.wafae0528@gmail.com', 'Hassan', 'Mhamid, Rabat', '0624968662', 'Allergie pollen', '2022-11-16', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 529/600 : Lina Saidi
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('saidi.lina-eleve@tarl.ma', 'saidi2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Lina', 'Saidi', '2014-03-18', 'CE6', 'École TARL',
    '0693863544', 'parent.lina0529@gmail.com', 'Amina', 'Ain Sbaâ, Rabat', '0617620328', 'Asthme léger', '2022-06-16', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 530/600 : Hind Kabbaj
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('kabbaj.hind-eleve@tarl.ma', 'kabbaj2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Hind', 'Kabbaj', '2013-11-19', 'CE6', 'École TARL',
    '0616651988', 'parent.hind0530@gmail.com', 'Amina', 'Mhamid, Rabat', '0674400449', 'Asthme léger', '2022-05-30', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 531/600 : Ilham Haddad
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('haddad.ilham1-eleve@tarl.ma', 'haddad2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Ilham', 'Haddad', '2014-02-22', 'CE6', 'École TARL',
    '0623088098', 'parent.ilham0531@gmail.com', 'Samira', 'Bourgogne, Rabat', '0672706312', 'Aucune', '2024-04-21', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 532/600 : Tahar Bensaid
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('bensaid.tahar2-eleve@tarl.ma', 'bensaid2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Tahar', 'Bensaid', '2013-03-21', 'CE6', 'École TARL',
    '0651303921', 'parent.tahar0532@gmail.com', 'Khalid', 'Bourgogne, Rabat', '0638732508', 'Allergie pollen', '2023-02-22', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 533/600 : Sara Chakiri
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('chakiri.sara1-eleve@tarl.ma', 'chakiri2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Sara', 'Chakiri', '2013-03-05', 'CE6', 'École TARL',
    '0687106851', 'parent.sara0533@gmail.com', 'Amina', 'Taddart, Rabat', '0660924168', 'Aucune', '2023-05-26', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 534/600 : Lina Boukili
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('boukili.lina-eleve@tarl.ma', 'boukili2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Lina', 'Boukili', '2013-08-21', 'CE6', 'École TARL',
    '0661316739', 'parent.lina0534@gmail.com', 'Ahmed', 'Bourgogne, Rabat', '0662521171', 'Allergie pollen', '2021-10-05', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 535/600 : Zineb El Haq
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('elhaq.zineb1-eleve@tarl.ma', 'elhaq2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Zineb', 'El Haq', '2013-05-26', 'CE6', 'École TARL',
    '0638917616', 'parent.zineb0535@gmail.com', 'Khalid', 'Mhamid, Rabat', '0607008415', 'Allergie aux arachides', '2023-12-23', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 536/600 : Mehdi Bensaid
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('bensaid.mehdi-eleve@tarl.ma', 'bensaid2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Mehdi', 'Bensaid', '2013-11-11', 'CE6', 'École TARL',
    '0649966282', 'parent.mehdi0536@gmail.com', 'Khalid', 'Bourgogne, Rabat', '0666432623', 'Aucune', '2023-02-12', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 537/600 : Hamza Mouhoub
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('mouhoub.hamza1-eleve@tarl.ma', 'mouhoub2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Hamza', 'Mouhoub', '2013-11-26', 'CE6', 'École TARL',
    '0615978543', 'parent.hamza0537@gmail.com', 'Hassan', 'Taddart, Rabat', '0652981126', 'Asthme léger', '2022-05-05', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 538/600 : Imane Oulad
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('oulad.imane-eleve@tarl.ma', 'oulad2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Imane', 'Oulad', '2013-06-03', 'CE6', 'École TARL',
    '0652989093', 'parent.imane0538@gmail.com', 'Samira', 'Ain Sbaâ, Rabat', '0659251496', 'Asthme léger', '2023-02-27', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 539/600 : Laila Toumi
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('toumi.laila-eleve@tarl.ma', 'toumi2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Laila', 'Toumi', '2013-05-03', 'CE6', 'École TARL',
    '0635879958', 'parent.laila0539@gmail.com', 'Samira', 'Mhamid, Rabat', '0678379296', 'Allergie aux arachides', '2023-11-19', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 540/600 : Fatima Mouhoub
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('mouhoub.fatima-eleve@tarl.ma', 'mouhoub2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Fatima', 'Mouhoub', '2013-06-03', 'CE6', 'École TARL',
    '0663764837', 'parent.fatima0540@gmail.com', 'Ahmed', 'Hay Nahda, Rabat', '0672829212', 'Allergie pollen', '2022-02-27', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 541/600 : Ismail Ramdani
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('ramdani.ismail1-eleve@tarl.ma', 'ramdani2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Ismail', 'Ramdani', '2014-05-12', 'CE6', 'École TARL',
    '0672104699', 'parent.ismail0541@gmail.com', 'Mohamed', 'Mhamid, Rabat', '0655985493', 'Asthme léger', '2021-03-12', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 542/600 : Youssef Rais
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('rais.youssef1-eleve@tarl.ma', 'rais2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Youssef', 'Rais', '2014-01-26', 'CE6', 'École TARL',
    '0619076600', 'parent.youssef0542@gmail.com', 'Fatima', 'Bourgogne, Rabat', '0600736716', 'Asthme léger', '2022-10-15', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 543/600 : Ismail Toumi
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('toumi.ismail-eleve@tarl.ma', 'toumi2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Ismail', 'Toumi', '2013-10-19', 'CE6', 'École TARL',
    '0670170523', 'parent.ismail0543@gmail.com', 'Hassan', 'Hay Nahda, Rabat', '0664530158', 'Asthme léger', '2022-02-28', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 544/600 : Samira Boukili
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('boukili.samira-eleve@tarl.ma', 'boukili2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Samira', 'Boukili', '2013-12-24', 'CE6', 'École TARL',
    '0634665809', 'parent.samira0544@gmail.com', 'Fatima', 'Yacoub Al Mansour, Rabat', '0639378270', 'Asthme léger', '2024-03-10', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 545/600 : Omar Zouiten
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('zouiten.omar-eleve@tarl.ma', 'zouiten2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Omar', 'Zouiten', '2014-01-24', 'CE6', 'École TARL',
    '0609979587', 'parent.omar0545@gmail.com', 'Khalid', 'Mhamid, Rabat', '0651676323', 'Asthme léger', '2023-03-13', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 546/600 : Khalid Mouhoub
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('mouhoub.khalid-eleve@tarl.ma', 'mouhoub2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Khalid', 'Mouhoub', '2013-05-27', 'CE6', 'École TARL',
    '0605503106', 'parent.khalid0546@gmail.com', 'Nora', 'Mhamid, Rabat', '0654794515', 'Asthme léger', '2023-03-02', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 547/600 : Hind Haddad
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('haddad.hind-eleve@tarl.ma', 'haddad2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Hind', 'Haddad', '2013-11-17', 'CE6', 'École TARL',
    '0660423536', 'parent.hind0547@gmail.com', 'Mohamed', 'Ain Sbaâ, Rabat', '0618164267', 'Allergie pollen', '2020-08-26', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 548/600 : Sofia Bensaid
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('bensaid.sofia1-eleve@tarl.ma', 'bensaid2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Sofia', 'Bensaid', '2014-03-24', 'CE6', 'École TARL',
    '0640912844', 'parent.sofia0548@gmail.com', 'Fatima', 'Hay Riad, Rabat', '0640209749', 'Diabète', '2023-12-06', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 549/600 : Imane El Haq
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('elhaq.imane1-eleve@tarl.ma', 'elhaq2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Imane', 'El Haq', '2013-05-07', 'CE6', 'École TARL',
    '0622757951', 'parent.imane0549@gmail.com', 'Nora', 'Mhamid, Rabat', '0615669084', 'Asthme léger', '2021-01-06', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 550/600 : Mustapha Kabbaj
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('kabbaj.mustapha-eleve@tarl.ma', 'kabbaj2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Mustapha', 'Kabbaj', '2013-10-23', 'CE6', 'École TARL',
    '0689811284', 'parent.mustapha0550@gmail.com', 'Mohamed', 'Ain Sbaâ, Rabat', '0677606137', 'Asthme léger', '2020-05-21', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 551/600 : Fatima Oulad
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('oulad.fatima-eleve@tarl.ma', 'oulad2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Fatima', 'Oulad', '2013-05-12', 'CE6', 'École TARL',
    '0691208813', 'parent.fatima0551@gmail.com', 'Mohamed', 'Taddart, Rabat', '0616975723', 'Allergie pollen', '2023-09-05', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 552/600 : Youssef El Fassi
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('elfassi.youssef-eleve@tarl.ma', 'elfassi2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Youssef', 'El Fassi', '2013-04-29', 'CE6', 'École TARL',
    '0649419942', 'parent.youssef0552@gmail.com', 'Samira', 'Bourgogne, Rabat', '0614119647', 'Allergie aux arachides', '2021-11-19', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 553/600 : Lina Haddad
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('haddad.lina-eleve@tarl.ma', 'haddad2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Lina', 'Haddad', '2013-03-06', 'CE6', 'École TARL',
    '0666960253', 'parent.lina0553@gmail.com', 'Khalid', 'Ain Sbaâ, Rabat', '0627245377', 'Asthme léger', '2021-01-05', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 554/600 : Ilyas El Idrissi
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('elidrissi.ilyas-eleve@tarl.ma', 'elidrissi2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Ilyas', 'El Idrissi', '2014-01-25', 'CE6', 'École TARL',
    '0643283601', 'parent.ilyas0554@gmail.com', 'Mohamed', 'Ain Sbaâ, Rabat', '0615564217', 'Asthme léger', '2022-08-03', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 555/600 : Meryem Toumi
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('toumi.meryem3-eleve@tarl.ma', 'toumi2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Meryem', 'Toumi', '2014-03-02', 'CE6', 'École TARL',
    '0693162134', 'parent.meryem0555@gmail.com', 'Hassan', 'Taddart, Rabat', '0669554893', 'Allergie pollen', '2020-07-31', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 556/600 : Omar Kabbaj
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('kabbaj.omar-eleve@tarl.ma', 'kabbaj2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Omar', 'Kabbaj', '2013-08-13', 'CE6', 'École TARL',
    '0605456356', 'parent.omar0556@gmail.com', 'Khalid', 'Bourgogne, Rabat', '0620044912', 'Allergie aux arachides', '2023-01-18', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 557/600 : Fatima El Fassi
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('elfassi.fatima-eleve@tarl.ma', 'elfassi2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Fatima', 'El Fassi', '2013-04-22', 'CE6', 'École TARL',
    '0692066895', 'parent.fatima0557@gmail.com', 'Khalid', 'Hay Riad, Rabat', '0663813142', 'Asthme léger', '2024-08-29', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 558/600 : Yacine Zouiten
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('zouiten.yacine3-eleve@tarl.ma', 'zouiten2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Yacine', 'Zouiten', '2014-03-27', 'CE6', 'École TARL',
    '0668565668', 'parent.yacine0558@gmail.com', 'Mohamed', 'Souissi, Rabat', '0657101253', 'Diabète', '2025-02-08', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 559/600 : Sofia Rais
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('rais.sofia-eleve@tarl.ma', 'rais2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Sofia', 'Rais', '2014-01-08', 'CE6', 'École TARL',
    '0613187069', 'parent.sofia0559@gmail.com', 'Amina', 'Yacoub Al Mansour, Rabat', '0664392802', 'Aucune', '2024-05-15', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 560/600 : Nadir El Fassi
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('elfassi.nadir1-eleve@tarl.ma', 'elfassi2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Nadir', 'El Fassi', '2014-03-14', 'CE6', 'École TARL',
    '0657168235', 'parent.nadir0560@gmail.com', 'Ahmed', 'Bourgogne, Rabat', '0603294164', 'Aucune', '2021-12-27', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 561/600 : Tahar Saidi
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('saidi.tahar2-eleve@tarl.ma', 'saidi2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Tahar', 'Saidi', '2013-08-10', 'CE6', 'École TARL',
    '0664508534', 'parent.tahar0561@gmail.com', 'Mohamed', 'Mhamid, Rabat', '0697731423', 'Allergie pollen', '2023-08-11', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 562/600 : Hassan Alami
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('alami.hassan-eleve@tarl.ma', 'alami2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Hassan', 'Alami', '2014-04-11', 'CE6', 'École TARL',
    '0637066939', 'parent.hassan0562@gmail.com', 'Amina', 'Agdal, Rabat', '0607678151', 'Allergie aux arachides', '2024-07-13', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 563/600 : Yacine Hakimi
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('hakimi.yacine1-eleve@tarl.ma', 'hakimi2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Yacine', 'Hakimi', '2013-09-24', 'CE6', 'École TARL',
    '0601373229', 'parent.yacine0563@gmail.com', 'Hassan', 'Ain Sbaâ, Rabat', '0689982769', 'Asthme léger', '2020-08-30', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 564/600 : Youssef Faqihi
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('faqihi.youssef-eleve@tarl.ma', 'faqihi2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Youssef', 'Faqihi', '2013-12-26', 'CE6', 'École TARL',
    '0631752018', 'parent.youssef0564@gmail.com', 'Amina', 'Hay Riad, Rabat', '0659267527', 'Asthme léger', '2021-02-01', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 565/600 : Ibrahim Hakimi
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('hakimi.ibrahim-eleve@tarl.ma', 'hakimi2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Ibrahim', 'Hakimi', '2013-09-14', 'CE6', 'École TARL',
    '0614850331', 'parent.ibrahim0565@gmail.com', 'Ahmed', 'Taddart, Rabat', '0610220486', 'Aucune', '2024-02-09', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 566/600 : Othmane Bensaid
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('bensaid.othmane-eleve@tarl.ma', 'bensaid2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Othmane', 'Bensaid', '2013-04-14', 'CE6', 'École TARL',
    '0661349859', 'parent.othmane0566@gmail.com', 'Ahmed', 'Mhamid, Rabat', '0625431020', 'Aucune', '2024-03-22', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 567/600 : Nadir Oulad
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('oulad.nadir1-eleve@tarl.ma', 'oulad2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Nadir', 'Oulad', '2013-08-18', 'CE6', 'École TARL',
    '0655296425', 'parent.nadir0567@gmail.com', 'Mohamed', 'Hay Nahda, Rabat', '0623454745', 'Allergie pollen', '2020-09-07', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 568/600 : Ibrahim Bensaid
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('bensaid.ibrahim-eleve@tarl.ma', 'bensaid2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Ibrahim', 'Bensaid', '2013-03-08', 'CE6', 'École TARL',
    '0688525377', 'parent.ibrahim0568@gmail.com', 'Ahmed', 'Hay Riad, Rabat', '0645881356', 'Asthme léger', '2024-10-06', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 569/600 : Fatima El Idrissi
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('elidrissi.fatima-eleve@tarl.ma', 'elidrissi2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Fatima', 'El Idrissi', '2014-02-18', 'CE6', 'École TARL',
    '0621074282', 'parent.fatima0569@gmail.com', 'Ahmed', 'Agdal, Rabat', '0689056892', 'Diabète', '2023-03-03', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 570/600 : Imane Saidi
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('saidi.imane-eleve@tarl.ma', 'saidi2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Imane', 'Saidi', '2013-11-30', 'CE6', 'École TARL',
    '0639921255', 'parent.imane0570@gmail.com', 'Hassan', 'Tamesna, Rabat', '0606285181', 'Diabète', '2021-10-13', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 571/600 : Hind Rais
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('rais.hind1-eleve@tarl.ma', 'rais2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Hind', 'Rais', '2014-04-24', 'CE6', 'École TARL',
    '0640882365', 'parent.hind0571@gmail.com', 'Fatima', 'Bourgogne, Rabat', '0665849983', 'Allergie pollen', '2021-07-02', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 572/600 : Hind Oulad
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('oulad.hind2-eleve@tarl.ma', 'oulad2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Hind', 'Oulad', '2013-07-19', 'CE6', 'École TARL',
    '0673212124', 'parent.hind0572@gmail.com', 'Nora', 'Ain Sbaâ, Rabat', '0658685945', 'Aucune', '2023-03-03', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 573/600 : Hassan Kabbaj
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('kabbaj.hassan2-eleve@tarl.ma', 'kabbaj2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Hassan', 'Kabbaj', '2014-04-24', 'CE6', 'École TARL',
    '0618385210', 'parent.hassan0573@gmail.com', 'Ahmed', 'Yacoub Al Mansour, Rabat', '0644141497', 'Asthme léger', '2020-10-18', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 574/600 : Nora Oulad
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('oulad.nora1-eleve@tarl.ma', 'oulad2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Nora', 'Oulad', '2014-02-06', 'CE6', 'École TARL',
    '0617113318', 'parent.nora0574@gmail.com', 'Ahmed', 'Ain Sbaâ, Rabat', '0667779038', 'Aucune', '2022-09-03', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 575/600 : Samira Mouhoub
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('mouhoub.samira1-eleve@tarl.ma', 'mouhoub2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Samira', 'Mouhoub', '2014-02-27', 'CE6', 'École TARL',
    '0662106666', 'parent.samira0575@gmail.com', 'Hassan', 'Yacoub Al Mansour, Rabat', '0645769123', 'Aucune', '2022-06-20', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 576/600 : Khalid Bensaid
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('bensaid.khalid1-eleve@tarl.ma', 'bensaid2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Khalid', 'Bensaid', '2013-03-20', 'CE6', 'École TARL',
    '0687026502', 'parent.khalid0576@gmail.com', 'Hassan', 'Taddart, Rabat', '0666186571', 'Allergie aux arachides', '2020-10-13', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 577/600 : Yacine Haddad
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('haddad.yacine-eleve@tarl.ma', 'haddad2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Yacine', 'Haddad', '2014-04-29', 'CE6', 'École TARL',
    '0639488255', 'parent.yacine0577@gmail.com', 'Samira', 'Hay Nahda, Rabat', '0640115755', 'Aucune', '2022-06-19', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 578/600 : Nada El Haq
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('elhaq.nada-eleve@tarl.ma', 'elhaq2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Nada', 'El Haq', '2013-11-01', 'CE6', 'École TARL',
    '0693126754', 'parent.nada0578@gmail.com', 'Khalid', 'Tamesna, Rabat', '0698329005', 'Asthme léger', '2022-05-06', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 579/600 : Ayoub Zouiten
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('zouiten.ayoub-eleve@tarl.ma', 'zouiten2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Ayoub', 'Zouiten', '2014-05-27', 'CE6', 'École TARL',
    '0637873041', 'parent.ayoub0579@gmail.com', 'Mohamed', 'Yacoub Al Mansour, Rabat', '0698159938', 'Diabète', '2021-11-26', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 580/600 : Othmane Oulad
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('oulad.othmane-eleve@tarl.ma', 'oulad2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Othmane', 'Oulad', '2014-02-05', 'CE6', 'École TARL',
    '0605060747', 'parent.othmane0580@gmail.com', 'Mohamed', 'Tamesna, Rabat', '0690084853', 'Diabète', '2022-02-03', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 581/600 : Youssef Kabbaj
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('kabbaj.youssef1-eleve@tarl.ma', 'kabbaj2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Youssef', 'Kabbaj', '2014-03-14', 'CE6', 'École TARL',
    '0646639453', 'parent.youssef0581@gmail.com', 'Ahmed', 'Tamesna, Rabat', '0637962910', 'Diabète', '2025-02-23', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 582/600 : Omar Alami
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('alami.omar1-eleve@tarl.ma', 'alami2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Omar', 'Alami', '2014-04-10', 'CE6', 'École TARL',
    '0693109505', 'parent.omar0582@gmail.com', 'Ahmed', 'Hay Riad, Rabat', '0600788329', 'Asthme léger', '2024-12-19', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 583/600 : Rayan Haddad
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('haddad.rayan-eleve@tarl.ma', 'haddad2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Rayan', 'Haddad', '2014-03-15', 'CE6', 'École TARL',
    '0622718663', 'parent.rayan0583@gmail.com', 'Fatima', 'Yacoub Al Mansour, Rabat', '0672708384', 'Asthme léger', '2022-01-27', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 584/600 : Fatima Chakiri
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('chakiri.fatima2-eleve@tarl.ma', 'chakiri2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Fatima', 'Chakiri', '2014-01-27', 'CE6', 'École TARL',
    '0601354107', 'parent.fatima0584@gmail.com', 'Hassan', 'Bourgogne, Rabat', '0624741577', 'Diabète', '2022-12-09', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 585/600 : Ayoub Kabbaj
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('kabbaj.ayoub-eleve@tarl.ma', 'kabbaj2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Ayoub', 'Kabbaj', '2013-10-04', 'CE6', 'École TARL',
    '0694937809', 'parent.ayoub0585@gmail.com', 'Nora', 'Hay Nahda, Rabat', '0607561268', 'Allergie pollen', '2020-07-15', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 586/600 : Nadir Ramdani
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('ramdani.nadir-eleve@tarl.ma', 'ramdani2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Nadir', 'Ramdani', '2013-03-22', 'CE6', 'École TARL',
    '0673291610', 'parent.nadir0586@gmail.com', 'Khalid', 'Tamesna, Rabat', '0656922076', 'Aucune', '2020-07-18', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 587/600 : Ayoub Ramdani
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('ramdani.ayoub1-eleve@tarl.ma', 'ramdani2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Ayoub', 'Ramdani', '2014-02-04', 'CE6', 'École TARL',
    '0692903605', 'parent.ayoub0587@gmail.com', 'Nora', 'Taddart, Rabat', '0642130508', 'Allergie pollen', '2020-05-07', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 588/600 : Ghita Toumi
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('toumi.ghita1-eleve@tarl.ma', 'toumi2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Ghita', 'Toumi', '2014-05-13', 'CE6', 'École TARL',
    '0656920847', 'parent.ghita0588@gmail.com', 'Hassan', 'Hay Nahda, Rabat', '0616364205', 'Allergie pollen', '2024-07-26', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 589/600 : Meryem Boukili
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('boukili.meryem1-eleve@tarl.ma', 'boukili2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Meryem', 'Boukili', '2013-08-11', 'CE6', 'École TARL',
    '0697130436', 'parent.meryem0589@gmail.com', 'Amina', 'Hay Nahda, Rabat', '0614391291', 'Diabète', '2024-08-19', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 590/600 : Samira Faqihi
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('faqihi.samira-eleve@tarl.ma', 'faqihi2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Samira', 'Faqihi', '2013-10-18', 'CE6', 'École TARL',
    '0643747468', 'parent.samira0590@gmail.com', 'Khalid', 'Ain Sbaâ, Rabat', '0625720897', 'Allergie pollen', '2023-12-29', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 591/600 : Bilal Kabbaj
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('kabbaj.bilal-eleve@tarl.ma', 'kabbaj2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Bilal', 'Kabbaj', '2014-05-15', 'CE6', 'École TARL',
    '0639164908', 'parent.bilal0591@gmail.com', 'Fatima', 'Taddart, Rabat', '0687283132', 'Aucune', '2024-06-15', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 592/600 : Mehdi El Fassi
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('elfassi.mehdi1-eleve@tarl.ma', 'elfassi2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Mehdi', 'El Fassi', '2014-02-22', 'CE6', 'École TARL',
    '0649590740', 'parent.mehdi0592@gmail.com', 'Mohamed', 'Mhamid, Rabat', '0610517682', 'Allergie aux arachides', '2025-02-05', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 593/600 : Bilal Oulad
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('oulad.bilal1-eleve@tarl.ma', 'oulad2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Bilal', 'Oulad', '2014-02-02', 'CE6', 'École TARL',
    '0635965332', 'parent.bilal0593@gmail.com', 'Samira', 'Mhamid, Rabat', '0690646554', 'Diabète', '2022-01-02', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 594/600 : Hind Toumi
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('toumi.hind-eleve@tarl.ma', 'toumi2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Hind', 'Toumi', '2013-09-23', 'CE6', 'École TARL',
    '0672864410', 'parent.hind0594@gmail.com', 'Mohamed', 'Taddart, Rabat', '0677210783', 'Aucune', '2022-08-21', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 595/600 : Aya Toumi
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('toumi.aya1-eleve@tarl.ma', 'toumi2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Aya', 'Toumi', '2014-05-08', 'CE6', 'École TARL',
    '0648649921', 'parent.aya0595@gmail.com', 'Khalid', 'Ain Sbaâ, Rabat', '0666612399', 'Diabète', '2025-03-13', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 596/600 : Adam Saidi
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('saidi.adam-eleve@tarl.ma', 'saidi2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Adam', 'Saidi', '2013-07-26', 'CE6', 'École TARL',
    '0610521402', 'parent.adam0596@gmail.com', 'Nora', 'Taddart, Rabat', '0600428015', 'Allergie aux arachides', '2020-10-19', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 597/600 : Rania Faqihi
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('faqihi.rania2-eleve@tarl.ma', 'faqihi2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Rania', 'Faqihi', '2013-12-01', 'CE6', 'École TARL',
    '0692280673', 'parent.rania0597@gmail.com', 'Amina', 'Hay Riad, Rabat', '0675123873', 'Diabète', '2022-02-24', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 598/600 : Ismail Mouhoub
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('mouhoub.ismail-eleve@tarl.ma', 'mouhoub2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Ismail', 'Mouhoub', '2013-08-04', 'CE6', 'École TARL',
    '0658440167', 'parent.ismail0598@gmail.com', 'Nora', 'Tamesna, Rabat', '0660062971', 'Allergie pollen', '2023-02-15', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 599/600 : Lina El Idrissi
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('elidrissi.lina1-eleve@tarl.ma', 'elidrissi2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Lina', 'El Idrissi', '2013-05-28', 'CE6', 'École TARL',
    '0693455156', 'parent.lina0599@gmail.com', 'Amina', 'Souissi, Rabat', '0625403718', 'Diabète', '2022-06-14', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 600/600 : Bilal El Idrissi
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('elidrissi.bilal-eleve@tarl.ma', 'elidrissi2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Bilal', 'El Idrissi', '2013-06-26', 'CE6', 'École TARL',
    '0696477163', 'parent.bilal0600@gmail.com', 'Nora', 'Tamesna, Rabat', '0619009327', 'Asthme léger', '2024-08-17', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;


COMMIT;

-- Vérification
SELECT COUNT(*) as total_users FROM users WHERE role = 'STUDENT';
SELECT COUNT(*) as total_students FROM students;
SELECT class_level, COUNT(*) as count FROM students GROUP BY class_level ORDER BY class_level;
SELECT MAX(id) as dernier_user_id FROM users;
SELECT MAX(id) as dernier_student_id FROM students;

-- Exemples d'emails générés
SELECT email FROM users WHERE role = 'STUDENT' LIMIT 10;
