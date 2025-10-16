-- Création de 600 élèves complets avec leurs comptes utilisateurs
-- Format mot de passe : nom2025! (exemple: bennani2025!)

BEGIN;


-- ======================================
-- NIVEAU CE1 (100 élèves)
-- ======================================

-- Élève 1/600 : Ilyas Alami
INSERT INTO users (id, email, password, role, is_active, failed_login_attempts, created_at, updated_at) VALUES (
    1001, 'ilyas.alami1001@tarl.ma', 'alami2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at) VALUES (
    1001, 'Ilyas', 'Alami', '2018-05-09', 'CE1', 'École TARL',
    '0641068855', 'parent.ilyas1001@gmail.com', 'Amina', 'Ain Sbaâ, Rabat', '0622585320', 'Diabète', '2020-11-18', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

-- Élève 2/600 : Tahar Hakimi
INSERT INTO users (id, email, password, role, is_active, failed_login_attempts, created_at, updated_at) VALUES (
    1002, 'tahar.hakimi1002@tarl.ma', 'hakimi2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at) VALUES (
    1002, 'Tahar', 'Hakimi', '2019-05-02', 'CE1', 'École TARL',
    '0657101220', 'parent.tahar1002@gmail.com', 'Ahmed', 'Bourgogne, Rabat', '0669747045', 'Allergie aux arachides', '2020-09-22', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

-- Élève 3/600 : Nora Mouhoub
INSERT INTO users (id, email, password, role, is_active, failed_login_attempts, created_at, updated_at) VALUES (
    1003, 'nora.mouhoub1003@tarl.ma', 'mouhoub2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at) VALUES (
    1003, 'Nora', 'Mouhoub', '2018-07-14', 'CE1', 'École TARL',
    '0606868978', 'parent.nora1003@gmail.com', 'Mohamed', 'Taddart, Rabat', '0658021742', 'Asthme léger', '2023-05-01', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

-- Élève 4/600 : Sofia Toumi
INSERT INTO users (id, email, password, role, is_active, failed_login_attempts, created_at, updated_at) VALUES (
    1004, 'sofia.toumi1004@tarl.ma', 'toumi2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at) VALUES (
    1004, 'Sofia', 'Toumi', '2018-11-20', 'CE1', 'École TARL',
    '0603915053', 'parent.sofia1004@gmail.com', 'Mohamed', 'Taddart, Rabat', '0688047387', 'Allergie pollen', '2024-05-11', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

-- Élève 5/600 : Samira Toumi
INSERT INTO users (id, email, password, role, is_active, failed_login_attempts, created_at, updated_at) VALUES (
    1005, 'samira.toumi1005@tarl.ma', 'toumi2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at) VALUES (
    1005, 'Samira', 'Toumi', '2019-05-15', 'CE1', 'École TARL',
    '0627304546', 'parent.samira1005@gmail.com', 'Ahmed', 'Taddart, Rabat', '0601918511', 'Diabète', '2025-03-04', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

-- Élève 6/600 : Sofia Saidi
INSERT INTO users (id, email, password, role, is_active, failed_login_attempts, created_at, updated_at) VALUES (
    1006, 'sofia.saidi1006@tarl.ma', 'saidi2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at) VALUES (
    1006, 'Sofia', 'Saidi', '2018-06-16', 'CE1', 'École TARL',
    '0605470856', 'parent.sofia1006@gmail.com', 'Amina', 'Yacoub Al Mansour, Rabat', '0602612531', 'Aucune', '2020-12-20', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

-- Élève 7/600 : Zineb Faqihi
INSERT INTO users (id, email, password, role, is_active, failed_login_attempts, created_at, updated_at) VALUES (
    1007, 'zineb.faqihi1007@tarl.ma', 'faqihi2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at) VALUES (
    1007, 'Zineb', 'Faqihi', '2019-03-24', 'CE1', 'École TARL',
    '0665285812', 'parent.zineb1007@gmail.com', 'Nora', 'Mhamid, Rabat', '0666027057', 'Diabète', '2023-07-08', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

-- Élève 8/600 : Imane Ramdani
INSERT INTO users (id, email, password, role, is_active, failed_login_attempts, created_at, updated_at) VALUES (
    1008, 'imane.ramdani1008@tarl.ma', 'ramdani2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at) VALUES (
    1008, 'Imane', 'Ramdani', '2018-09-12', 'CE1', 'École TARL',
    '0688825818', 'parent.imane1008@gmail.com', 'Mohamed', 'Yacoub Al Mansour, Rabat', '0639514833', 'Asthme léger', '2023-09-27', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

-- Élève 9/600 : Lina Kabbaj
INSERT INTO users (id, email, password, role, is_active, failed_login_attempts, created_at, updated_at) VALUES (
    1009, 'lina.kabbaj1009@tarl.ma', 'kabbaj2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at) VALUES (
    1009, 'Lina', 'Kabbaj', '2019-04-26', 'CE1', 'École TARL',
    '0683034931', 'parent.lina1009@gmail.com', 'Samira', 'Mhamid, Rabat', '0651588282', 'Diabète', '2022-06-17', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

-- Élève 10/600 : Imane El Idrissi
INSERT INTO users (id, email, password, role, is_active, failed_login_attempts, created_at, updated_at) VALUES (
    1010, 'imane.elidrissi1010@tarl.ma', 'elidrissi2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at) VALUES (
    1010, 'Imane', 'El Idrissi', '2018-06-06', 'CE1', 'École TARL',
    '0656382909', 'parent.imane1010@gmail.com', 'Khalid', 'Mhamid, Rabat', '0675910575', 'Diabète', '2023-06-14', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

-- Élève 11/600 : Nora Toumi
INSERT INTO users (id, email, password, role, is_active, failed_login_attempts, created_at, updated_at) VALUES (
    1011, 'nora.toumi1011@tarl.ma', 'toumi2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at) VALUES (
    1011, 'Nora', 'Toumi', '2018-12-13', 'CE1', 'École TARL',
    '0626066842', 'parent.nora1011@gmail.com', 'Samira', 'Tamesna, Rabat', '0665141489', 'Asthme léger', '2024-11-29', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

-- Élève 12/600 : Lina El Haq
INSERT INTO users (id, email, password, role, is_active, failed_login_attempts, created_at, updated_at) VALUES (
    1012, 'lina.elhaq1012@tarl.ma', 'elhaq2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at) VALUES (
    1012, 'Lina', 'El Haq', '2018-11-20', 'CE1', 'École TARL',
    '0617953747', 'parent.lina1012@gmail.com', 'Nora', 'Mhamid, Rabat', '0695378945', 'Aucune', '2024-03-13', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

-- Élève 13/600 : Youssef Haddad
INSERT INTO users (id, email, password, role, is_active, failed_login_attempts, created_at, updated_at) VALUES (
    1013, 'youssef.haddad1013@tarl.ma', 'haddad2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at) VALUES (
    1013, 'Youssef', 'Haddad', '2018-07-03', 'CE1', 'École TARL',
    '0627807825', 'parent.youssef1013@gmail.com', 'Khalid', 'Yacoub Al Mansour, Rabat', '0639078949', 'Aucune', '2023-06-04', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

-- Élève 14/600 : Meryem Alami
INSERT INTO users (id, email, password, role, is_active, failed_login_attempts, created_at, updated_at) VALUES (
    1014, 'meryem.alami1014@tarl.ma', 'alami2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at) VALUES (
    1014, 'Meryem', 'Alami', '2018-03-17', 'CE1', 'École TARL',
    '0642656090', 'parent.meryem1014@gmail.com', 'Nora', 'Hay Nahda, Rabat', '0623048283', 'Asthme léger', '2022-06-02', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

-- Élève 15/600 : Meryem Faqihi
INSERT INTO users (id, email, password, role, is_active, failed_login_attempts, created_at, updated_at) VALUES (
    1015, 'meryem.faqihi1015@tarl.ma', 'faqihi2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at) VALUES (
    1015, 'Meryem', 'Faqihi', '2018-09-09', 'CE1', 'École TARL',
    '0617988438', 'parent.meryem1015@gmail.com', 'Fatima', 'Agdal, Rabat', '0666710966', 'Allergie aux arachides', '2023-03-22', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

-- Élève 16/600 : Yacine Zouiten
INSERT INTO users (id, email, password, role, is_active, failed_login_attempts, created_at, updated_at) VALUES (
    1016, 'yacine.zouiten1016@tarl.ma', 'zouiten2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at) VALUES (
    1016, 'Yacine', 'Zouiten', '2019-02-27', 'CE1', 'École TARL',
    '0630331600', 'parent.yacine1016@gmail.com', 'Samira', 'Taddart, Rabat', '0658003642', 'Asthme léger', '2024-08-03', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

-- Élève 17/600 : Hind Chakiri
INSERT INTO users (id, email, password, role, is_active, failed_login_attempts, created_at, updated_at) VALUES (
    1017, 'hind.chakiri1017@tarl.ma', 'chakiri2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at) VALUES (
    1017, 'Hind', 'Chakiri', '2018-09-16', 'CE1', 'École TARL',
    '0652736386', 'parent.hind1017@gmail.com', 'Ahmed', 'Taddart, Rabat', '0683617042', 'Diabète', '2021-02-13', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

-- Élève 18/600 : Anas Rais
INSERT INTO users (id, email, password, role, is_active, failed_login_attempts, created_at, updated_at) VALUES (
    1018, 'anas.rais1018@tarl.ma', 'rais2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at) VALUES (
    1018, 'Anas', 'Rais', '2018-10-14', 'CE1', 'École TARL',
    '0689078545', 'parent.anas1018@gmail.com', 'Mohamed', 'Souissi, Rabat', '0660181951', 'Allergie pollen', '2023-01-24', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

-- Élève 19/600 : Ibrahim Zouiten
INSERT INTO users (id, email, password, role, is_active, failed_login_attempts, created_at, updated_at) VALUES (
    1019, 'ibrahim.zouiten1019@tarl.ma', 'zouiten2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at) VALUES (
    1019, 'Ibrahim', 'Zouiten', '2018-03-15', 'CE1', 'École TARL',
    '0620215012', 'parent.ibrahim1019@gmail.com', 'Khalid', 'Souissi, Rabat', '0676360021', 'Diabète', '2021-04-27', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

-- Élève 20/600 : Anas Bennani
INSERT INTO users (id, email, password, role, is_active, failed_login_attempts, created_at, updated_at) VALUES (
    1020, 'anas.bennani1020@tarl.ma', 'bennani2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at) VALUES (
    1020, 'Anas', 'Bennani', '2018-12-05', 'CE1', 'École TARL',
    '0633365210', 'parent.anas1020@gmail.com', 'Khalid', 'Bourgogne, Rabat', '0656530081', 'Aucune', '2023-10-27', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

-- Élève 21/600 : Meryem Zouiten
INSERT INTO users (id, email, password, role, is_active, failed_login_attempts, created_at, updated_at) VALUES (
    1021, 'meryem.zouiten1021@tarl.ma', 'zouiten2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at) VALUES (
    1021, 'Meryem', 'Zouiten', '2018-08-25', 'CE1', 'École TARL',
    '0698468552', 'parent.meryem1021@gmail.com', 'Ahmed', 'Taddart, Rabat', '0609455058', 'Aucune', '2021-08-05', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

-- Élève 22/600 : Sofia Hakimi
INSERT INTO users (id, email, password, role, is_active, failed_login_attempts, created_at, updated_at) VALUES (
    1022, 'sofia.hakimi1022@tarl.ma', 'hakimi2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at) VALUES (
    1022, 'Sofia', 'Hakimi', '2018-06-03', 'CE1', 'École TARL',
    '0695719836', 'parent.sofia1022@gmail.com', 'Hassan', 'Agdal, Rabat', '0633567488', 'Allergie pollen', '2023-01-18', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

-- Élève 23/600 : Ilyas El Fassi
INSERT INTO users (id, email, password, role, is_active, failed_login_attempts, created_at, updated_at) VALUES (
    1023, 'ilyas.elfassi1023@tarl.ma', 'elfassi2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at) VALUES (
    1023, 'Ilyas', 'El Fassi', '2018-05-11', 'CE1', 'École TARL',
    '0635212914', 'parent.ilyas1023@gmail.com', 'Hassan', 'Agdal, Rabat', '0615045246', 'Aucune', '2021-09-27', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

-- Élève 24/600 : Laila Saidi
INSERT INTO users (id, email, password, role, is_active, failed_login_attempts, created_at, updated_at) VALUES (
    1024, 'laila.saidi1024@tarl.ma', 'saidi2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at) VALUES (
    1024, 'Laila', 'Saidi', '2018-03-21', 'CE1', 'École TARL',
    '0681544730', 'parent.laila1024@gmail.com', 'Fatima', 'Agdal, Rabat', '0619176522', 'Diabète', '2025-03-21', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

-- Élève 25/600 : Nora Boukili
INSERT INTO users (id, email, password, role, is_active, failed_login_attempts, created_at, updated_at) VALUES (
    1025, 'nora.boukili1025@tarl.ma', 'boukili2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at) VALUES (
    1025, 'Nora', 'Boukili', '2018-02-23', 'CE1', 'École TARL',
    '0662128462', 'parent.nora1025@gmail.com', 'Ahmed', 'Taddart, Rabat', '0641019649', 'Aucune', '2021-08-23', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

-- Élève 26/600 : Ayoub Faqihi
INSERT INTO users (id, email, password, role, is_active, failed_login_attempts, created_at, updated_at) VALUES (
    1026, 'ayoub.faqihi1026@tarl.ma', 'faqihi2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at) VALUES (
    1026, 'Ayoub', 'Faqihi', '2018-08-05', 'CE1', 'École TARL',
    '0602443637', 'parent.ayoub1026@gmail.com', 'Mohamed', 'Ain Sbaâ, Rabat', '0661220831', 'Diabète', '2021-12-23', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

-- Élève 27/600 : Nadir El Haq
INSERT INTO users (id, email, password, role, is_active, failed_login_attempts, created_at, updated_at) VALUES (
    1027, 'nadir.elhaq1027@tarl.ma', 'elhaq2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at) VALUES (
    1027, 'Nadir', 'El Haq', '2018-06-04', 'CE1', 'École TARL',
    '0685131708', 'parent.nadir1027@gmail.com', 'Amina', 'Bourgogne, Rabat', '0603028106', 'Diabète', '2021-10-08', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

-- Élève 28/600 : Hind Ramdani
INSERT INTO users (id, email, password, role, is_active, failed_login_attempts, created_at, updated_at) VALUES (
    1028, 'hind.ramdani1028@tarl.ma', 'ramdani2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at) VALUES (
    1028, 'Hind', 'Ramdani', '2018-07-12', 'CE1', 'École TARL',
    '0661103229', 'parent.hind1028@gmail.com', 'Amina', 'Bourgogne, Rabat', '0658644628', 'Allergie aux arachides', '2020-06-25', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

-- Élève 29/600 : Youssef El Haq
INSERT INTO users (id, email, password, role, is_active, failed_login_attempts, created_at, updated_at) VALUES (
    1029, 'youssef.elhaq1029@tarl.ma', 'elhaq2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at) VALUES (
    1029, 'Youssef', 'El Haq', '2018-08-01', 'CE1', 'École TARL',
    '0689917387', 'parent.youssef1029@gmail.com', 'Hassan', 'Ain Sbaâ, Rabat', '0654754899', 'Asthme léger', '2024-02-09', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

-- Élève 30/600 : Mehdi Benzineb
INSERT INTO users (id, email, password, role, is_active, failed_login_attempts, created_at, updated_at) VALUES (
    1030, 'mehdi.benzineb1030@tarl.ma', 'benzineb2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at) VALUES (
    1030, 'Mehdi', 'Benzineb', '2019-05-11', 'CE1', 'École TARL',
    '0675621913', 'parent.mehdi1030@gmail.com', 'Fatima', 'Mhamid, Rabat', '0662817838', 'Diabète', '2023-05-05', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

-- Élève 31/600 : Ghita Haddad
INSERT INTO users (id, email, password, role, is_active, failed_login_attempts, created_at, updated_at) VALUES (
    1031, 'ghita.haddad1031@tarl.ma', 'haddad2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at) VALUES (
    1031, 'Ghita', 'Haddad', '2018-04-30', 'CE1', 'École TARL',
    '0657231082', 'parent.ghita1031@gmail.com', 'Nora', 'Yacoub Al Mansour, Rabat', '0602226283', 'Allergie aux arachides', '2021-07-21', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

-- Élève 32/600 : Yacine Kabbaj
INSERT INTO users (id, email, password, role, is_active, failed_login_attempts, created_at, updated_at) VALUES (
    1032, 'yacine.kabbaj1032@tarl.ma', 'kabbaj2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at) VALUES (
    1032, 'Yacine', 'Kabbaj', '2018-06-29', 'CE1', 'École TARL',
    '0672458731', 'parent.yacine1032@gmail.com', 'Ahmed', 'Taddart, Rabat', '0676506615', 'Diabète', '2022-08-15', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

-- Élève 33/600 : Rayan Bennani
INSERT INTO users (id, email, password, role, is_active, failed_login_attempts, created_at, updated_at) VALUES (
    1033, 'rayan.bennani1033@tarl.ma', 'bennani2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at) VALUES (
    1033, 'Rayan', 'Bennani', '2018-06-06', 'CE1', 'École TARL',
    '0655388795', 'parent.rayan1033@gmail.com', 'Mohamed', 'Souissi, Rabat', '0602273760', 'Asthme léger', '2021-07-31', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

-- Élève 34/600 : Ilyas Benzineb
INSERT INTO users (id, email, password, role, is_active, failed_login_attempts, created_at, updated_at) VALUES (
    1034, 'ilyas.benzineb1034@tarl.ma', 'benzineb2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at) VALUES (
    1034, 'Ilyas', 'Benzineb', '2018-09-01', 'CE1', 'École TARL',
    '0615301828', 'parent.ilyas1034@gmail.com', 'Nora', 'Ain Sbaâ, Rabat', '0697866713', 'Allergie pollen', '2023-04-07', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

-- Élève 35/600 : Khalid Haddad
INSERT INTO users (id, email, password, role, is_active, failed_login_attempts, created_at, updated_at) VALUES (
    1035, 'khalid.haddad1035@tarl.ma', 'haddad2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at) VALUES (
    1035, 'Khalid', 'Haddad', '2018-05-25', 'CE1', 'École TARL',
    '0616158613', 'parent.khalid1035@gmail.com', 'Khalid', 'Bourgogne, Rabat', '0611523116', 'Diabète', '2021-02-15', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

-- Élève 36/600 : Wafae Bennani
INSERT INTO users (id, email, password, role, is_active, failed_login_attempts, created_at, updated_at) VALUES (
    1036, 'wafae.bennani1036@tarl.ma', 'bennani2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at) VALUES (
    1036, 'Wafae', 'Bennani', '2018-11-06', 'CE1', 'École TARL',
    '0614866555', 'parent.wafae1036@gmail.com', 'Ahmed', 'Agdal, Rabat', '0659210768', 'Asthme léger', '2025-01-13', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

-- Élève 37/600 : Ayoub Oulad
INSERT INTO users (id, email, password, role, is_active, failed_login_attempts, created_at, updated_at) VALUES (
    1037, 'ayoub.oulad1037@tarl.ma', 'oulad2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at) VALUES (
    1037, 'Ayoub', 'Oulad', '2018-06-12', 'CE1', 'École TARL',
    '0625975380', 'parent.ayoub1037@gmail.com', 'Nora', 'Mhamid, Rabat', '0672353783', 'Asthme léger', '2020-11-12', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

-- Élève 38/600 : Hamza Toumi
INSERT INTO users (id, email, password, role, is_active, failed_login_attempts, created_at, updated_at) VALUES (
    1038, 'hamza.toumi1038@tarl.ma', 'toumi2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at) VALUES (
    1038, 'Hamza', 'Toumi', '2018-10-03', 'CE1', 'École TARL',
    '0677746416', 'parent.hamza1038@gmail.com', 'Mohamed', 'Hay Nahda, Rabat', '0619569998', 'Allergie pollen', '2023-11-30', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

-- Élève 39/600 : Othmane Haddad
INSERT INTO users (id, email, password, role, is_active, failed_login_attempts, created_at, updated_at) VALUES (
    1039, 'othmane.haddad1039@tarl.ma', 'haddad2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at) VALUES (
    1039, 'Othmane', 'Haddad', '2018-04-28', 'CE1', 'École TARL',
    '0694934283', 'parent.othmane1039@gmail.com', 'Khalid', 'Taddart, Rabat', '0619681572', 'Allergie pollen', '2023-04-16', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

-- Élève 40/600 : Anas Faqihi
INSERT INTO users (id, email, password, role, is_active, failed_login_attempts, created_at, updated_at) VALUES (
    1040, 'anas.faqihi1040@tarl.ma', 'faqihi2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at) VALUES (
    1040, 'Anas', 'Faqihi', '2018-11-06', 'CE1', 'École TARL',
    '0627493934', 'parent.anas1040@gmail.com', 'Hassan', 'Souissi, Rabat', '0699043970', 'Allergie pollen', '2024-05-01', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

-- Élève 41/600 : Ghita Ramdani
INSERT INTO users (id, email, password, role, is_active, failed_login_attempts, created_at, updated_at) VALUES (
    1041, 'ghita.ramdani1041@tarl.ma', 'ramdani2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at) VALUES (
    1041, 'Ghita', 'Ramdani', '2018-12-22', 'CE1', 'École TARL',
    '0613053127', 'parent.ghita1041@gmail.com', 'Ahmed', 'Taddart, Rabat', '0621880931', 'Diabète', '2024-05-06', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

-- Élève 42/600 : Ayoub Ramdani
INSERT INTO users (id, email, password, role, is_active, failed_login_attempts, created_at, updated_at) VALUES (
    1042, 'ayoub.ramdani1042@tarl.ma', 'ramdani2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at) VALUES (
    1042, 'Ayoub', 'Ramdani', '2018-10-19', 'CE1', 'École TARL',
    '0695609746', 'parent.ayoub1042@gmail.com', 'Hassan', 'Taddart, Rabat', '0692923347', 'Allergie aux arachides', '2024-05-26', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

-- Élève 43/600 : Othmane Kabbaj
INSERT INTO users (id, email, password, role, is_active, failed_login_attempts, created_at, updated_at) VALUES (
    1043, 'othmane.kabbaj1043@tarl.ma', 'kabbaj2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at) VALUES (
    1043, 'Othmane', 'Kabbaj', '2019-03-12', 'CE1', 'École TARL',
    '0671142076', 'parent.othmane1043@gmail.com', 'Samira', 'Souissi, Rabat', '0683961448', 'Asthme léger', '2023-09-24', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

-- Élève 44/600 : Anas Mouhoub
INSERT INTO users (id, email, password, role, is_active, failed_login_attempts, created_at, updated_at) VALUES (
    1044, 'anas.mouhoub1044@tarl.ma', 'mouhoub2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at) VALUES (
    1044, 'Anas', 'Mouhoub', '2019-02-22', 'CE1', 'École TARL',
    '0601684712', 'parent.anas1044@gmail.com', 'Samira', 'Hay Nahda, Rabat', '0658168417', 'Aucune', '2024-06-05', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

-- Élève 45/600 : Hind Zouiten
INSERT INTO users (id, email, password, role, is_active, failed_login_attempts, created_at, updated_at) VALUES (
    1045, 'hind.zouiten1045@tarl.ma', 'zouiten2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at) VALUES (
    1045, 'Hind', 'Zouiten', '2018-10-24', 'CE1', 'École TARL',
    '0641775513', 'parent.hind1045@gmail.com', 'Khalid', 'Yacoub Al Mansour, Rabat', '0644981105', 'Asthme léger', '2020-07-18', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

-- Élève 46/600 : Wafae Hakimi
INSERT INTO users (id, email, password, role, is_active, failed_login_attempts, created_at, updated_at) VALUES (
    1046, 'wafae.hakimi1046@tarl.ma', 'hakimi2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at) VALUES (
    1046, 'Wafae', 'Hakimi', '2019-03-21', 'CE1', 'École TARL',
    '0632537283', 'parent.wafae1046@gmail.com', 'Hassan', 'Taddart, Rabat', '0656249568', 'Diabète', '2021-05-14', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

-- Élève 47/600 : Adam Bensaid
INSERT INTO users (id, email, password, role, is_active, failed_login_attempts, created_at, updated_at) VALUES (
    1047, 'adam.bensaid1047@tarl.ma', 'bensaid2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at) VALUES (
    1047, 'Adam', 'Bensaid', '2019-02-11', 'CE1', 'École TARL',
    '0629579507', 'parent.adam1047@gmail.com', 'Samira', 'Yacoub Al Mansour, Rabat', '0670304242', 'Diabète', '2024-03-13', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

-- Élève 48/600 : Adam Kabbaj
INSERT INTO users (id, email, password, role, is_active, failed_login_attempts, created_at, updated_at) VALUES (
    1048, 'adam.kabbaj1048@tarl.ma', 'kabbaj2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at) VALUES (
    1048, 'Adam', 'Kabbaj', '2019-04-03', 'CE1', 'École TARL',
    '0646870696', 'parent.adam1048@gmail.com', 'Hassan', 'Bourgogne, Rabat', '0652137415', 'Allergie pollen', '2022-11-18', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

-- Élève 49/600 : Wafae Saidi
INSERT INTO users (id, email, password, role, is_active, failed_login_attempts, created_at, updated_at) VALUES (
    1049, 'wafae.saidi1049@tarl.ma', 'saidi2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at) VALUES (
    1049, 'Wafae', 'Saidi', '2018-05-22', 'CE1', 'École TARL',
    '0690032763', 'parent.wafae1049@gmail.com', 'Khalid', 'Agdal, Rabat', '0687099523', 'Allergie pollen', '2025-02-09', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

-- Élève 50/600 : Sofiane Kabbaj
INSERT INTO users (id, email, password, role, is_active, failed_login_attempts, created_at, updated_at) VALUES (
    1050, 'sofiane.kabbaj1050@tarl.ma', 'kabbaj2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at) VALUES (
    1050, 'Sofiane', 'Kabbaj', '2018-09-04', 'CE1', 'École TARL',
    '0687435638', 'parent.sofiane1050@gmail.com', 'Khalid', 'Mhamid, Rabat', '0633083447', 'Asthme léger', '2024-06-14', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

-- Élève 51/600 : Hind Zouiten
INSERT INTO users (id, email, password, role, is_active, failed_login_attempts, created_at, updated_at) VALUES (
    1051, 'hind.zouiten1051@tarl.ma', 'zouiten2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at) VALUES (
    1051, 'Hind', 'Zouiten', '2019-01-31', 'CE1', 'École TARL',
    '0615351970', 'parent.hind1051@gmail.com', 'Hassan', 'Ain Sbaâ, Rabat', '0659909651', 'Allergie pollen', '2021-08-28', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

-- Élève 52/600 : Ayoub Haddad
INSERT INTO users (id, email, password, role, is_active, failed_login_attempts, created_at, updated_at) VALUES (
    1052, 'ayoub.haddad1052@tarl.ma', 'haddad2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at) VALUES (
    1052, 'Ayoub', 'Haddad', '2019-02-01', 'CE1', 'École TARL',
    '0694395479', 'parent.ayoub1052@gmail.com', 'Khalid', 'Bourgogne, Rabat', '0675895277', 'Allergie aux arachides', '2024-11-09', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

-- Élève 53/600 : Anas Haddad
INSERT INTO users (id, email, password, role, is_active, failed_login_attempts, created_at, updated_at) VALUES (
    1053, 'anas.haddad1053@tarl.ma', 'haddad2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at) VALUES (
    1053, 'Anas', 'Haddad', '2018-05-23', 'CE1', 'École TARL',
    '0656733503', 'parent.anas1053@gmail.com', 'Ahmed', 'Souissi, Rabat', '0629243629', 'Allergie aux arachides', '2023-01-28', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

-- Élève 54/600 : Nora El Fassi
INSERT INTO users (id, email, password, role, is_active, failed_login_attempts, created_at, updated_at) VALUES (
    1054, 'nora.elfassi1054@tarl.ma', 'elfassi2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at) VALUES (
    1054, 'Nora', 'El Fassi', '2019-05-05', 'CE1', 'École TARL',
    '0623075536', 'parent.nora1054@gmail.com', 'Samira', 'Taddart, Rabat', '0681846296', 'Allergie pollen', '2023-05-21', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

-- Élève 55/600 : Omar Saidi
INSERT INTO users (id, email, password, role, is_active, failed_login_attempts, created_at, updated_at) VALUES (
    1055, 'omar.saidi1055@tarl.ma', 'saidi2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at) VALUES (
    1055, 'Omar', 'Saidi', '2018-06-01', 'CE1', 'École TARL',
    '0626571070', 'parent.omar1055@gmail.com', 'Ahmed', 'Mhamid, Rabat', '0606121253', 'Asthme léger', '2023-11-12', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

-- Élève 56/600 : Adam Toumi
INSERT INTO users (id, email, password, role, is_active, failed_login_attempts, created_at, updated_at) VALUES (
    1056, 'adam.toumi1056@tarl.ma', 'toumi2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at) VALUES (
    1056, 'Adam', 'Toumi', '2019-05-26', 'CE1', 'École TARL',
    '0618375822', 'parent.adam1056@gmail.com', 'Ahmed', 'Hay Nahda, Rabat', '0679931617', 'Aucune', '2021-07-09', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

-- Élève 57/600 : Sofia Zouiten
INSERT INTO users (id, email, password, role, is_active, failed_login_attempts, created_at, updated_at) VALUES (
    1057, 'sofia.zouiten1057@tarl.ma', 'zouiten2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at) VALUES (
    1057, 'Sofia', 'Zouiten', '2018-02-23', 'CE1', 'École TARL',
    '0698382333', 'parent.sofia1057@gmail.com', 'Khalid', 'Hay Riad, Rabat', '0614941330', 'Asthme léger', '2023-02-17', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

-- Élève 58/600 : Aya Boukili
INSERT INTO users (id, email, password, role, is_active, failed_login_attempts, created_at, updated_at) VALUES (
    1058, 'aya.boukili1058@tarl.ma', 'boukili2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at) VALUES (
    1058, 'Aya', 'Boukili', '2018-09-16', 'CE1', 'École TARL',
    '0601418863', 'parent.aya1058@gmail.com', 'Nora', 'Yacoub Al Mansour, Rabat', '0657938670', 'Aucune', '2020-10-31', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

-- Élève 59/600 : Rayan Rais
INSERT INTO users (id, email, password, role, is_active, failed_login_attempts, created_at, updated_at) VALUES (
    1059, 'rayan.rais1059@tarl.ma', 'rais2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at) VALUES (
    1059, 'Rayan', 'Rais', '2018-03-03', 'CE1', 'École TARL',
    '0663880835', 'parent.rayan1059@gmail.com', 'Khalid', 'Hay Riad, Rabat', '0629299441', 'Diabète', '2025-02-12', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

-- Élève 60/600 : Ilyas Kabbaj
INSERT INTO users (id, email, password, role, is_active, failed_login_attempts, created_at, updated_at) VALUES (
    1060, 'ilyas.kabbaj1060@tarl.ma', 'kabbaj2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at) VALUES (
    1060, 'Ilyas', 'Kabbaj', '2019-04-28', 'CE1', 'École TARL',
    '0667512729', 'parent.ilyas1060@gmail.com', 'Nora', 'Tamesna, Rabat', '0699488579', 'Asthme léger', '2024-04-09', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

-- Élève 61/600 : Adam Toumi
INSERT INTO users (id, email, password, role, is_active, failed_login_attempts, created_at, updated_at) VALUES (
    1061, 'adam.toumi1061@tarl.ma', 'toumi2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at) VALUES (
    1061, 'Adam', 'Toumi', '2018-12-27', 'CE1', 'École TARL',
    '0617376364', 'parent.adam1061@gmail.com', 'Fatima', 'Yacoub Al Mansour, Rabat', '0688489808', 'Aucune', '2022-10-04', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

-- Élève 62/600 : Anas Bensaid
INSERT INTO users (id, email, password, role, is_active, failed_login_attempts, created_at, updated_at) VALUES (
    1062, 'anas.bensaid1062@tarl.ma', 'bensaid2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at) VALUES (
    1062, 'Anas', 'Bensaid', '2018-03-10', 'CE1', 'École TARL',
    '0627142311', 'parent.anas1062@gmail.com', 'Amina', 'Mhamid, Rabat', '0694525641', 'Allergie pollen', '2020-04-26', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

-- Élève 63/600 : Bilal Hakimi
INSERT INTO users (id, email, password, role, is_active, failed_login_attempts, created_at, updated_at) VALUES (
    1063, 'bilal.hakimi1063@tarl.ma', 'hakimi2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at) VALUES (
    1063, 'Bilal', 'Hakimi', '2018-11-29', 'CE1', 'École TARL',
    '0604347837', 'parent.bilal1063@gmail.com', 'Amina', 'Agdal, Rabat', '0633284252', 'Asthme léger', '2024-10-07', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

-- Élève 64/600 : Fatima Boukili
INSERT INTO users (id, email, password, role, is_active, failed_login_attempts, created_at, updated_at) VALUES (
    1064, 'fatima.boukili1064@tarl.ma', 'boukili2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at) VALUES (
    1064, 'Fatima', 'Boukili', '2018-11-04', 'CE1', 'École TARL',
    '0620489037', 'parent.fatima1064@gmail.com', 'Khalid', 'Taddart, Rabat', '0624440373', 'Aucune', '2020-06-04', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

-- Élève 65/600 : Omar Faqihi
INSERT INTO users (id, email, password, role, is_active, failed_login_attempts, created_at, updated_at) VALUES (
    1065, 'omar.faqihi1065@tarl.ma', 'faqihi2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at) VALUES (
    1065, 'Omar', 'Faqihi', '2018-04-01', 'CE1', 'École TARL',
    '0669137208', 'parent.omar1065@gmail.com', 'Hassan', 'Hay Riad, Rabat', '0612288880', 'Aucune', '2020-04-16', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

-- Élève 66/600 : Adam Toumi
INSERT INTO users (id, email, password, role, is_active, failed_login_attempts, created_at, updated_at) VALUES (
    1066, 'adam.toumi1066@tarl.ma', 'toumi2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at) VALUES (
    1066, 'Adam', 'Toumi', '2018-10-04', 'CE1', 'École TARL',
    '0626710943', 'parent.adam1066@gmail.com', 'Mohamed', 'Taddart, Rabat', '0695890822', 'Allergie pollen', '2023-08-01', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

-- Élève 67/600 : Yacine El Fassi
INSERT INTO users (id, email, password, role, is_active, failed_login_attempts, created_at, updated_at) VALUES (
    1067, 'yacine.elfassi1067@tarl.ma', 'elfassi2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at) VALUES (
    1067, 'Yacine', 'El Fassi', '2018-11-12', 'CE1', 'École TARL',
    '0659787421', 'parent.yacine1067@gmail.com', 'Hassan', 'Souissi, Rabat', '0697513503', 'Asthme léger', '2022-06-02', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

-- Élève 68/600 : Lina Mouhoub
INSERT INTO users (id, email, password, role, is_active, failed_login_attempts, created_at, updated_at) VALUES (
    1068, 'lina.mouhoub1068@tarl.ma', 'mouhoub2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at) VALUES (
    1068, 'Lina', 'Mouhoub', '2018-04-14', 'CE1', 'École TARL',
    '0673361989', 'parent.lina1068@gmail.com', 'Khalid', 'Taddart, Rabat', '0651330388', 'Allergie pollen', '2024-03-31', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

-- Élève 69/600 : Nada Faqihi
INSERT INTO users (id, email, password, role, is_active, failed_login_attempts, created_at, updated_at) VALUES (
    1069, 'nada.faqihi1069@tarl.ma', 'faqihi2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at) VALUES (
    1069, 'Nada', 'Faqihi', '2018-05-16', 'CE1', 'École TARL',
    '0691048461', 'parent.nada1069@gmail.com', 'Hassan', 'Ain Sbaâ, Rabat', '0656695947', 'Diabète', '2023-01-17', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

-- Élève 70/600 : Othmane Alami
INSERT INTO users (id, email, password, role, is_active, failed_login_attempts, created_at, updated_at) VALUES (
    1070, 'othmane.alami1070@tarl.ma', 'alami2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at) VALUES (
    1070, 'Othmane', 'Alami', '2018-02-22', 'CE1', 'École TARL',
    '0615300629', 'parent.othmane1070@gmail.com', 'Amina', 'Agdal, Rabat', '0634594924', 'Allergie aux arachides', '2024-04-10', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

-- Élève 71/600 : Zineb Bennani
INSERT INTO users (id, email, password, role, is_active, failed_login_attempts, created_at, updated_at) VALUES (
    1071, 'zineb.bennani1071@tarl.ma', 'bennani2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at) VALUES (
    1071, 'Zineb', 'Bennani', '2019-01-03', 'CE1', 'École TARL',
    '0646018051', 'parent.zineb1071@gmail.com', 'Nora', 'Bourgogne, Rabat', '0618308897', 'Allergie aux arachides', '2024-12-20', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

-- Élève 72/600 : Ayoub El Idrissi
INSERT INTO users (id, email, password, role, is_active, failed_login_attempts, created_at, updated_at) VALUES (
    1072, 'ayoub.elidrissi1072@tarl.ma', 'elidrissi2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at) VALUES (
    1072, 'Ayoub', 'El Idrissi', '2018-03-11', 'CE1', 'École TARL',
    '0686492833', 'parent.ayoub1072@gmail.com', 'Mohamed', 'Mhamid, Rabat', '0676302469', 'Diabète', '2024-12-04', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

-- Élève 73/600 : Amina Kabbaj
INSERT INTO users (id, email, password, role, is_active, failed_login_attempts, created_at, updated_at) VALUES (
    1073, 'amina.kabbaj1073@tarl.ma', 'kabbaj2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at) VALUES (
    1073, 'Amina', 'Kabbaj', '2018-06-05', 'CE1', 'École TARL',
    '0637255558', 'parent.amina1073@gmail.com', 'Ahmed', 'Yacoub Al Mansour, Rabat', '0690192543', 'Allergie aux arachides', '2021-04-14', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

-- Élève 74/600 : Meryem Bensaid
INSERT INTO users (id, email, password, role, is_active, failed_login_attempts, created_at, updated_at) VALUES (
    1074, 'meryem.bensaid1074@tarl.ma', 'bensaid2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at) VALUES (
    1074, 'Meryem', 'Bensaid', '2019-01-11', 'CE1', 'École TARL',
    '0657956577', 'parent.meryem1074@gmail.com', 'Samira', 'Ain Sbaâ, Rabat', '0699168284', 'Diabète', '2024-11-01', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

-- Élève 75/600 : Amina Rais
INSERT INTO users (id, email, password, role, is_active, failed_login_attempts, created_at, updated_at) VALUES (
    1075, 'amina.rais1075@tarl.ma', 'rais2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at) VALUES (
    1075, 'Amina', 'Rais', '2019-04-04', 'CE1', 'École TARL',
    '0675251351', 'parent.amina1075@gmail.com', 'Hassan', 'Taddart, Rabat', '0616072830', 'Allergie pollen', '2022-04-15', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

-- Élève 76/600 : Othmane Bennani
INSERT INTO users (id, email, password, role, is_active, failed_login_attempts, created_at, updated_at) VALUES (
    1076, 'othmane.bennani1076@tarl.ma', 'bennani2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at) VALUES (
    1076, 'Othmane', 'Bennani', '2018-07-11', 'CE1', 'École TARL',
    '0682135083', 'parent.othmane1076@gmail.com', 'Ahmed', 'Hay Nahda, Rabat', '0665250263', 'Allergie aux arachides', '2024-07-11', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

-- Élève 77/600 : Ghita Alami
INSERT INTO users (id, email, password, role, is_active, failed_login_attempts, created_at, updated_at) VALUES (
    1077, 'ghita.alami1077@tarl.ma', 'alami2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at) VALUES (
    1077, 'Ghita', 'Alami', '2018-05-08', 'CE1', 'École TARL',
    '0608915278', 'parent.ghita1077@gmail.com', 'Fatima', 'Taddart, Rabat', '0670031206', 'Allergie pollen', '2024-01-18', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

-- Élève 78/600 : Ayoub Mouhoub
INSERT INTO users (id, email, password, role, is_active, failed_login_attempts, created_at, updated_at) VALUES (
    1078, 'ayoub.mouhoub1078@tarl.ma', 'mouhoub2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at) VALUES (
    1078, 'Ayoub', 'Mouhoub', '2019-05-10', 'CE1', 'École TARL',
    '0678774126', 'parent.ayoub1078@gmail.com', 'Amina', 'Hay Nahda, Rabat', '0631965836', 'Asthme léger', '2023-03-31', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

-- Élève 79/600 : Omar Rais
INSERT INTO users (id, email, password, role, is_active, failed_login_attempts, created_at, updated_at) VALUES (
    1079, 'omar.rais1079@tarl.ma', 'rais2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at) VALUES (
    1079, 'Omar', 'Rais', '2018-07-14', 'CE1', 'École TARL',
    '0661784855', 'parent.omar1079@gmail.com', 'Ahmed', 'Hay Nahda, Rabat', '0691850266', 'Diabète', '2021-02-11', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

-- Élève 80/600 : Laila Faqihi
INSERT INTO users (id, email, password, role, is_active, failed_login_attempts, created_at, updated_at) VALUES (
    1080, 'laila.faqihi1080@tarl.ma', 'faqihi2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at) VALUES (
    1080, 'Laila', 'Faqihi', '2018-12-31', 'CE1', 'École TARL',
    '0687397561', 'parent.laila1080@gmail.com', 'Mohamed', 'Bourgogne, Rabat', '0653313859', 'Diabète', '2021-02-28', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

-- Élève 81/600 : Yacine Ramdani
INSERT INTO users (id, email, password, role, is_active, failed_login_attempts, created_at, updated_at) VALUES (
    1081, 'yacine.ramdani1081@tarl.ma', 'ramdani2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at) VALUES (
    1081, 'Yacine', 'Ramdani', '2018-10-20', 'CE1', 'École TARL',
    '0600704168', 'parent.yacine1081@gmail.com', 'Mohamed', 'Hay Riad, Rabat', '0652421291', 'Asthme léger', '2023-05-14', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

-- Élève 82/600 : Tahar Mouhoub
INSERT INTO users (id, email, password, role, is_active, failed_login_attempts, created_at, updated_at) VALUES (
    1082, 'tahar.mouhoub1082@tarl.ma', 'mouhoub2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at) VALUES (
    1082, 'Tahar', 'Mouhoub', '2018-11-24', 'CE1', 'École TARL',
    '0643814426', 'parent.tahar1082@gmail.com', 'Khalid', 'Bourgogne, Rabat', '0690113970', 'Allergie pollen', '2024-07-01', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

-- Élève 83/600 : Ghita Alami
INSERT INTO users (id, email, password, role, is_active, failed_login_attempts, created_at, updated_at) VALUES (
    1083, 'ghita.alami1083@tarl.ma', 'alami2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at) VALUES (
    1083, 'Ghita', 'Alami', '2018-02-27', 'CE1', 'École TARL',
    '0661400832', 'parent.ghita1083@gmail.com', 'Mohamed', 'Yacoub Al Mansour, Rabat', '0684559569', 'Diabète', '2023-09-21', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

-- Élève 84/600 : Youssef Haddad
INSERT INTO users (id, email, password, role, is_active, failed_login_attempts, created_at, updated_at) VALUES (
    1084, 'youssef.haddad1084@tarl.ma', 'haddad2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at) VALUES (
    1084, 'Youssef', 'Haddad', '2019-01-06', 'CE1', 'École TARL',
    '0634625562', 'parent.youssef1084@gmail.com', 'Ahmed', 'Hay Riad, Rabat', '0629543678', 'Asthme léger', '2020-08-22', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

-- Élève 85/600 : Kenza Benzineb
INSERT INTO users (id, email, password, role, is_active, failed_login_attempts, created_at, updated_at) VALUES (
    1085, 'kenza.benzineb1085@tarl.ma', 'benzineb2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at) VALUES (
    1085, 'Kenza', 'Benzineb', '2018-05-18', 'CE1', 'École TARL',
    '0605027020', 'parent.kenza1085@gmail.com', 'Samira', 'Agdal, Rabat', '0623372138', 'Allergie aux arachides', '2024-12-28', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

-- Élève 86/600 : Tahar Kabbaj
INSERT INTO users (id, email, password, role, is_active, failed_login_attempts, created_at, updated_at) VALUES (
    1086, 'tahar.kabbaj1086@tarl.ma', 'kabbaj2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at) VALUES (
    1086, 'Tahar', 'Kabbaj', '2018-04-21', 'CE1', 'École TARL',
    '0621693937', 'parent.tahar1086@gmail.com', 'Hassan', 'Hay Riad, Rabat', '0601753196', 'Diabète', '2023-03-02', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

-- Élève 87/600 : Ghita Bennani
INSERT INTO users (id, email, password, role, is_active, failed_login_attempts, created_at, updated_at) VALUES (
    1087, 'ghita.bennani1087@tarl.ma', 'bennani2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at) VALUES (
    1087, 'Ghita', 'Bennani', '2019-05-07', 'CE1', 'École TARL',
    '0684987407', 'parent.ghita1087@gmail.com', 'Ahmed', 'Mhamid, Rabat', '0685605537', 'Asthme léger', '2022-02-16', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

-- Élève 88/600 : Salma El Fassi
INSERT INTO users (id, email, password, role, is_active, failed_login_attempts, created_at, updated_at) VALUES (
    1088, 'salma.elfassi1088@tarl.ma', 'elfassi2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at) VALUES (
    1088, 'Salma', 'El Fassi', '2018-11-09', 'CE1', 'École TARL',
    '0627077826', 'parent.salma1088@gmail.com', 'Ahmed', 'Taddart, Rabat', '0695978555', 'Allergie aux arachides', '2023-07-28', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

-- Élève 89/600 : Zineb Oulad
INSERT INTO users (id, email, password, role, is_active, failed_login_attempts, created_at, updated_at) VALUES (
    1089, 'zineb.oulad1089@tarl.ma', 'oulad2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at) VALUES (
    1089, 'Zineb', 'Oulad', '2018-09-12', 'CE1', 'École TARL',
    '0663929902', 'parent.zineb1089@gmail.com', 'Nora', 'Yacoub Al Mansour, Rabat', '0619741459', 'Aucune', '2023-10-02', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

-- Élève 90/600 : Mustapha El Idrissi
INSERT INTO users (id, email, password, role, is_active, failed_login_attempts, created_at, updated_at) VALUES (
    1090, 'mustapha.elidrissi1090@tarl.ma', 'elidrissi2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at) VALUES (
    1090, 'Mustapha', 'El Idrissi', '2018-04-07', 'CE1', 'École TARL',
    '0607418526', 'parent.mustapha1090@gmail.com', 'Mohamed', 'Ain Sbaâ, Rabat', '0609618942', 'Allergie pollen', '2022-01-02', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

-- Élève 91/600 : Ilyas Bensaid
INSERT INTO users (id, email, password, role, is_active, failed_login_attempts, created_at, updated_at) VALUES (
    1091, 'ilyas.bensaid1091@tarl.ma', 'bensaid2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at) VALUES (
    1091, 'Ilyas', 'Bensaid', '2019-04-25', 'CE1', 'École TARL',
    '0600795719', 'parent.ilyas1091@gmail.com', 'Mohamed', 'Hay Nahda, Rabat', '0693535149', 'Diabète', '2022-12-03', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

-- Élève 92/600 : Ilyas Ramdani
INSERT INTO users (id, email, password, role, is_active, failed_login_attempts, created_at, updated_at) VALUES (
    1092, 'ilyas.ramdani1092@tarl.ma', 'ramdani2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at) VALUES (
    1092, 'Ilyas', 'Ramdani', '2019-04-16', 'CE1', 'École TARL',
    '0684494351', 'parent.ilyas1092@gmail.com', 'Mohamed', 'Hay Riad, Rabat', '0671420961', 'Diabète', '2024-09-03', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

-- Élève 93/600 : Yacine Hakimi
INSERT INTO users (id, email, password, role, is_active, failed_login_attempts, created_at, updated_at) VALUES (
    1093, 'yacine.hakimi1093@tarl.ma', 'hakimi2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at) VALUES (
    1093, 'Yacine', 'Hakimi', '2019-04-30', 'CE1', 'École TARL',
    '0639456183', 'parent.yacine1093@gmail.com', 'Fatima', 'Taddart, Rabat', '0677973656', 'Diabète', '2024-10-20', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

-- Élève 94/600 : Rania Faqihi
INSERT INTO users (id, email, password, role, is_active, failed_login_attempts, created_at, updated_at) VALUES (
    1094, 'rania.faqihi1094@tarl.ma', 'faqihi2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at) VALUES (
    1094, 'Rania', 'Faqihi', '2019-02-14', 'CE1', 'École TARL',
    '0678787407', 'parent.rania1094@gmail.com', 'Hassan', 'Tamesna, Rabat', '0698479156', 'Aucune', '2021-11-24', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

-- Élève 95/600 : Lina Bennani
INSERT INTO users (id, email, password, role, is_active, failed_login_attempts, created_at, updated_at) VALUES (
    1095, 'lina.bennani1095@tarl.ma', 'bennani2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at) VALUES (
    1095, 'Lina', 'Bennani', '2019-05-25', 'CE1', 'École TARL',
    '0643381298', 'parent.lina1095@gmail.com', 'Fatima', 'Ain Sbaâ, Rabat', '0637175115', 'Diabète', '2024-03-31', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

-- Élève 96/600 : Sofiane Boukili
INSERT INTO users (id, email, password, role, is_active, failed_login_attempts, created_at, updated_at) VALUES (
    1096, 'sofiane.boukili1096@tarl.ma', 'boukili2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at) VALUES (
    1096, 'Sofiane', 'Boukili', '2018-03-03', 'CE1', 'École TARL',
    '0652041351', 'parent.sofiane1096@gmail.com', 'Ahmed', 'Bourgogne, Rabat', '0671139567', 'Allergie aux arachides', '2022-10-11', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

-- Élève 97/600 : Sofiane Faqihi
INSERT INTO users (id, email, password, role, is_active, failed_login_attempts, created_at, updated_at) VALUES (
    1097, 'sofiane.faqihi1097@tarl.ma', 'faqihi2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at) VALUES (
    1097, 'Sofiane', 'Faqihi', '2019-04-09', 'CE1', 'École TARL',
    '0693412066', 'parent.sofiane1097@gmail.com', 'Samira', 'Taddart, Rabat', '0626456959', 'Allergie pollen', '2020-11-23', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

-- Élève 98/600 : Sara Toumi
INSERT INTO users (id, email, password, role, is_active, failed_login_attempts, created_at, updated_at) VALUES (
    1098, 'sara.toumi1098@tarl.ma', 'toumi2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at) VALUES (
    1098, 'Sara', 'Toumi', '2018-05-13', 'CE1', 'École TARL',
    '0665506594', 'parent.sara1098@gmail.com', 'Nora', 'Bourgogne, Rabat', '0668231602', 'Allergie aux arachides', '2023-10-30', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

-- Élève 99/600 : Yacine Oulad
INSERT INTO users (id, email, password, role, is_active, failed_login_attempts, created_at, updated_at) VALUES (
    1099, 'yacine.oulad1099@tarl.ma', 'oulad2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at) VALUES (
    1099, 'Yacine', 'Oulad', '2018-08-08', 'CE1', 'École TARL',
    '0675474375', 'parent.yacine1099@gmail.com', 'Samira', 'Hay Nahda, Rabat', '0691491938', 'Allergie aux arachides', '2023-11-26', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

-- Élève 100/600 : Ismail Ramdani
INSERT INTO users (id, email, password, role, is_active, failed_login_attempts, created_at, updated_at) VALUES (
    1100, 'ismail.ramdani1100@tarl.ma', 'ramdani2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at) VALUES (
    1100, 'Ismail', 'Ramdani', '2018-02-13', 'CE1', 'École TARL',
    '0636170988', 'parent.ismail1100@gmail.com', 'Samira', 'Hay Nahda, Rabat', '0652480553', 'Asthme léger', '2021-04-10', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);


-- ======================================
-- NIVEAU CE2 (100 élèves)
-- ======================================

-- Élève 101/600 : Ibrahim El Idrissi
INSERT INTO users (id, email, password, role, is_active, failed_login_attempts, created_at, updated_at) VALUES (
    1101, 'ibrahim.elidrissi1101@tarl.ma', 'elidrissi2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at) VALUES (
    1101, 'Ibrahim', 'El Idrissi', '2017-07-18', 'CE2', 'École TARL',
    '0653709492', 'parent.ibrahim1101@gmail.com', 'Nora', 'Hay Riad, Rabat', '0641167885', 'Allergie pollen', '2021-08-08', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

-- Élève 102/600 : Ismail Boukili
INSERT INTO users (id, email, password, role, is_active, failed_login_attempts, created_at, updated_at) VALUES (
    1102, 'ismail.boukili1102@tarl.ma', 'boukili2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at) VALUES (
    1102, 'Ismail', 'Boukili', '2017-07-14', 'CE2', 'École TARL',
    '0690903967', 'parent.ismail1102@gmail.com', 'Khalid', 'Yacoub Al Mansour, Rabat', '0602714288', 'Asthme léger', '2022-11-30', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

-- Élève 103/600 : Ibrahim Zouiten
INSERT INTO users (id, email, password, role, is_active, failed_login_attempts, created_at, updated_at) VALUES (
    1103, 'ibrahim.zouiten1103@tarl.ma', 'zouiten2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at) VALUES (
    1103, 'Ibrahim', 'Zouiten', '2018-02-01', 'CE2', 'École TARL',
    '0610581074', 'parent.ibrahim1103@gmail.com', 'Nora', 'Mhamid, Rabat', '0601912626', 'Asthme léger', '2021-10-19', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

-- Élève 104/600 : Mustapha Benzineb
INSERT INTO users (id, email, password, role, is_active, failed_login_attempts, created_at, updated_at) VALUES (
    1104, 'mustapha.benzineb1104@tarl.ma', 'benzineb2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at) VALUES (
    1104, 'Mustapha', 'Benzineb', '2018-05-07', 'CE2', 'École TARL',
    '0684025063', 'parent.mustapha1104@gmail.com', 'Mohamed', 'Bourgogne, Rabat', '0621653923', 'Allergie aux arachides', '2022-04-28', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

-- Élève 105/600 : Zineb Bennani
INSERT INTO users (id, email, password, role, is_active, failed_login_attempts, created_at, updated_at) VALUES (
    1105, 'zineb.bennani1105@tarl.ma', 'bennani2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at) VALUES (
    1105, 'Zineb', 'Bennani', '2017-05-31', 'CE2', 'École TARL',
    '0606170368', 'parent.zineb1105@gmail.com', 'Mohamed', 'Souissi, Rabat', '0614742945', 'Asthme léger', '2021-07-05', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

-- Élève 106/600 : Tahar El Idrissi
INSERT INTO users (id, email, password, role, is_active, failed_login_attempts, created_at, updated_at) VALUES (
    1106, 'tahar.elidrissi1106@tarl.ma', 'elidrissi2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at) VALUES (
    1106, 'Tahar', 'El Idrissi', '2018-02-08', 'CE2', 'École TARL',
    '0671371048', 'parent.tahar1106@gmail.com', 'Ahmed', 'Yacoub Al Mansour, Rabat', '0663280237', 'Allergie pollen', '2025-02-02', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

-- Élève 107/600 : Hamza Boukili
INSERT INTO users (id, email, password, role, is_active, failed_login_attempts, created_at, updated_at) VALUES (
    1107, 'hamza.boukili1107@tarl.ma', 'boukili2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at) VALUES (
    1107, 'Hamza', 'Boukili', '2018-04-01', 'CE2', 'École TARL',
    '0633918400', 'parent.hamza1107@gmail.com', 'Mohamed', 'Souissi, Rabat', '0671940242', 'Allergie pollen', '2022-09-15', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

-- Élève 108/600 : Rania Chakiri
INSERT INTO users (id, email, password, role, is_active, failed_login_attempts, created_at, updated_at) VALUES (
    1108, 'rania.chakiri1108@tarl.ma', 'chakiri2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at) VALUES (
    1108, 'Rania', 'Chakiri', '2017-09-01', 'CE2', 'École TARL',
    '0607596104', 'parent.rania1108@gmail.com', 'Fatima', 'Tamesna, Rabat', '0680623392', 'Aucune', '2022-05-26', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

-- Élève 109/600 : Ibrahim El Haq
INSERT INTO users (id, email, password, role, is_active, failed_login_attempts, created_at, updated_at) VALUES (
    1109, 'ibrahim.elhaq1109@tarl.ma', 'elhaq2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at) VALUES (
    1109, 'Ibrahim', 'El Haq', '2017-06-08', 'CE2', 'École TARL',
    '0651195713', 'parent.ibrahim1109@gmail.com', 'Nora', 'Bourgogne, Rabat', '0652291947', 'Allergie pollen', '2022-10-23', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

-- Élève 110/600 : Sofiane Toumi
INSERT INTO users (id, email, password, role, is_active, failed_login_attempts, created_at, updated_at) VALUES (
    1110, 'sofiane.toumi1110@tarl.ma', 'toumi2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at) VALUES (
    1110, 'Sofiane', 'Toumi', '2018-04-01', 'CE2', 'École TARL',
    '0686717070', 'parent.sofiane1110@gmail.com', 'Hassan', 'Souissi, Rabat', '0616084138', 'Allergie pollen', '2024-05-19', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

-- Élève 111/600 : Salma El Haq
INSERT INTO users (id, email, password, role, is_active, failed_login_attempts, created_at, updated_at) VALUES (
    1111, 'salma.elhaq1111@tarl.ma', 'elhaq2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at) VALUES (
    1111, 'Salma', 'El Haq', '2017-06-05', 'CE2', 'École TARL',
    '0632353684', 'parent.salma1111@gmail.com', 'Amina', 'Mhamid, Rabat', '0692021332', 'Aucune', '2024-10-15', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

-- Élève 112/600 : Hassan Ramdani
INSERT INTO users (id, email, password, role, is_active, failed_login_attempts, created_at, updated_at) VALUES (
    1112, 'hassan.ramdani1112@tarl.ma', 'ramdani2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at) VALUES (
    1112, 'Hassan', 'Ramdani', '2017-09-22', 'CE2', 'École TARL',
    '0663973860', 'parent.hassan1112@gmail.com', 'Fatima', 'Ain Sbaâ, Rabat', '0601557222', 'Diabète', '2024-12-02', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

-- Élève 113/600 : Nora Saidi
INSERT INTO users (id, email, password, role, is_active, failed_login_attempts, created_at, updated_at) VALUES (
    1113, 'nora.saidi1113@tarl.ma', 'saidi2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at) VALUES (
    1113, 'Nora', 'Saidi', '2018-03-20', 'CE2', 'École TARL',
    '0665590188', 'parent.nora1113@gmail.com', 'Khalid', 'Tamesna, Rabat', '0688364426', 'Asthme léger', '2020-05-06', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

-- Élève 114/600 : Hamza Faqihi
INSERT INTO users (id, email, password, role, is_active, failed_login_attempts, created_at, updated_at) VALUES (
    1114, 'hamza.faqihi1114@tarl.ma', 'faqihi2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at) VALUES (
    1114, 'Hamza', 'Faqihi', '2017-04-05', 'CE2', 'École TARL',
    '0645870009', 'parent.hamza1114@gmail.com', 'Nora', 'Ain Sbaâ, Rabat', '0616851928', 'Aucune', '2024-05-27', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

-- Élève 115/600 : Fatima Bennani
INSERT INTO users (id, email, password, role, is_active, failed_login_attempts, created_at, updated_at) VALUES (
    1115, 'fatima.bennani1115@tarl.ma', 'bennani2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at) VALUES (
    1115, 'Fatima', 'Bennani', '2018-01-12', 'CE2', 'École TARL',
    '0673947077', 'parent.fatima1115@gmail.com', 'Samira', 'Hay Nahda, Rabat', '0631261992', 'Asthme léger', '2023-03-31', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

-- Élève 116/600 : Bilal Haddad
INSERT INTO users (id, email, password, role, is_active, failed_login_attempts, created_at, updated_at) VALUES (
    1116, 'bilal.haddad1116@tarl.ma', 'haddad2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at) VALUES (
    1116, 'Bilal', 'Haddad', '2018-01-15', 'CE2', 'École TARL',
    '0619486227', 'parent.bilal1116@gmail.com', 'Amina', 'Taddart, Rabat', '0681046676', 'Allergie aux arachides', '2023-06-09', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

-- Élève 117/600 : Hind Hakimi
INSERT INTO users (id, email, password, role, is_active, failed_login_attempts, created_at, updated_at) VALUES (
    1117, 'hind.hakimi1117@tarl.ma', 'hakimi2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at) VALUES (
    1117, 'Hind', 'Hakimi', '2018-03-13', 'CE2', 'École TARL',
    '0630005306', 'parent.hind1117@gmail.com', 'Samira', 'Hay Nahda, Rabat', '0656546884', 'Aucune', '2021-11-01', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

-- Élève 118/600 : Anas Mouhoub
INSERT INTO users (id, email, password, role, is_active, failed_login_attempts, created_at, updated_at) VALUES (
    1118, 'anas.mouhoub1118@tarl.ma', 'mouhoub2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at) VALUES (
    1118, 'Anas', 'Mouhoub', '2018-03-13', 'CE2', 'École TARL',
    '0697800248', 'parent.anas1118@gmail.com', 'Hassan', 'Taddart, Rabat', '0641038895', 'Diabète', '2024-07-23', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

-- Élève 119/600 : Nada El Idrissi
INSERT INTO users (id, email, password, role, is_active, failed_login_attempts, created_at, updated_at) VALUES (
    1119, 'nada.elidrissi1119@tarl.ma', 'elidrissi2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at) VALUES (
    1119, 'Nada', 'El Idrissi', '2017-09-17', 'CE2', 'École TARL',
    '0605370850', 'parent.nada1119@gmail.com', 'Fatima', 'Bourgogne, Rabat', '0616216512', 'Diabète', '2020-11-29', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

-- Élève 120/600 : Wafae El Fassi
INSERT INTO users (id, email, password, role, is_active, failed_login_attempts, created_at, updated_at) VALUES (
    1120, 'wafae.elfassi1120@tarl.ma', 'elfassi2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at) VALUES (
    1120, 'Wafae', 'El Fassi', '2018-01-02', 'CE2', 'École TARL',
    '0647910821', 'parent.wafae1120@gmail.com', 'Khalid', 'Ain Sbaâ, Rabat', '0635146336', 'Aucune', '2024-07-23', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

-- Élève 121/600 : Hind Rais
INSERT INTO users (id, email, password, role, is_active, failed_login_attempts, created_at, updated_at) VALUES (
    1121, 'hind.rais1121@tarl.ma', 'rais2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at) VALUES (
    1121, 'Hind', 'Rais', '2017-10-30', 'CE2', 'École TARL',
    '0673282291', 'parent.hind1121@gmail.com', 'Samira', 'Taddart, Rabat', '0608314012', 'Asthme léger', '2021-06-20', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

-- Élève 122/600 : Adam Faqihi
INSERT INTO users (id, email, password, role, is_active, failed_login_attempts, created_at, updated_at) VALUES (
    1122, 'adam.faqihi1122@tarl.ma', 'faqihi2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at) VALUES (
    1122, 'Adam', 'Faqihi', '2017-09-02', 'CE2', 'École TARL',
    '0684028853', 'parent.adam1122@gmail.com', 'Nora', 'Mhamid, Rabat', '0634607848', 'Aucune', '2021-05-26', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

-- Élève 123/600 : Ismail Oulad
INSERT INTO users (id, email, password, role, is_active, failed_login_attempts, created_at, updated_at) VALUES (
    1123, 'ismail.oulad1123@tarl.ma', 'oulad2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at) VALUES (
    1123, 'Ismail', 'Oulad', '2018-01-29', 'CE2', 'École TARL',
    '0601146126', 'parent.ismail1123@gmail.com', 'Amina', 'Hay Riad, Rabat', '0690007144', 'Aucune', '2022-08-26', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

-- Élève 124/600 : Yacine Toumi
INSERT INTO users (id, email, password, role, is_active, failed_login_attempts, created_at, updated_at) VALUES (
    1124, 'yacine.toumi1124@tarl.ma', 'toumi2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at) VALUES (
    1124, 'Yacine', 'Toumi', '2017-04-12', 'CE2', 'École TARL',
    '0660631642', 'parent.yacine1124@gmail.com', 'Amina', 'Tamesna, Rabat', '0655355426', 'Asthme léger', '2020-06-10', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

-- Élève 125/600 : Mehdi Alami
INSERT INTO users (id, email, password, role, is_active, failed_login_attempts, created_at, updated_at) VALUES (
    1125, 'mehdi.alami1125@tarl.ma', 'alami2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at) VALUES (
    1125, 'Mehdi', 'Alami', '2018-05-29', 'CE2', 'École TARL',
    '0639908160', 'parent.mehdi1125@gmail.com', 'Amina', 'Taddart, Rabat', '0628607130', 'Aucune', '2023-02-08', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

-- Élève 126/600 : Adam Boukili
INSERT INTO users (id, email, password, role, is_active, failed_login_attempts, created_at, updated_at) VALUES (
    1126, 'adam.boukili1126@tarl.ma', 'boukili2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at) VALUES (
    1126, 'Adam', 'Boukili', '2018-01-22', 'CE2', 'École TARL',
    '0645783866', 'parent.adam1126@gmail.com', 'Amina', 'Taddart, Rabat', '0667999702', 'Diabète', '2024-04-01', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

-- Élève 127/600 : Ilyas Toumi
INSERT INTO users (id, email, password, role, is_active, failed_login_attempts, created_at, updated_at) VALUES (
    1127, 'ilyas.toumi1127@tarl.ma', 'toumi2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at) VALUES (
    1127, 'Ilyas', 'Toumi', '2017-04-25', 'CE2', 'École TARL',
    '0694499003', 'parent.ilyas1127@gmail.com', 'Fatima', 'Agdal, Rabat', '0631553374', 'Aucune', '2022-06-13', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

-- Élève 128/600 : Ibrahim El Haq
INSERT INTO users (id, email, password, role, is_active, failed_login_attempts, created_at, updated_at) VALUES (
    1128, 'ibrahim.elhaq1128@tarl.ma', 'elhaq2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at) VALUES (
    1128, 'Ibrahim', 'El Haq', '2018-04-12', 'CE2', 'École TARL',
    '0623203369', 'parent.ibrahim1128@gmail.com', 'Khalid', 'Taddart, Rabat', '0699713996', 'Allergie aux arachides', '2023-09-20', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

-- Élève 129/600 : Lina Benzineb
INSERT INTO users (id, email, password, role, is_active, failed_login_attempts, created_at, updated_at) VALUES (
    1129, 'lina.benzineb1129@tarl.ma', 'benzineb2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at) VALUES (
    1129, 'Lina', 'Benzineb', '2017-09-07', 'CE2', 'École TARL',
    '0624752290', 'parent.lina1129@gmail.com', 'Khalid', 'Hay Nahda, Rabat', '0647447700', 'Allergie pollen', '2022-03-04', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

-- Élève 130/600 : Hamza El Idrissi
INSERT INTO users (id, email, password, role, is_active, failed_login_attempts, created_at, updated_at) VALUES (
    1130, 'hamza.elidrissi1130@tarl.ma', 'elidrissi2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at) VALUES (
    1130, 'Hamza', 'El Idrissi', '2017-03-08', 'CE2', 'École TARL',
    '0656428054', 'parent.hamza1130@gmail.com', 'Hassan', 'Tamesna, Rabat', '0652056474', 'Diabète', '2024-09-01', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

-- Élève 131/600 : Ilyas Zouiten
INSERT INTO users (id, email, password, role, is_active, failed_login_attempts, created_at, updated_at) VALUES (
    1131, 'ilyas.zouiten1131@tarl.ma', 'zouiten2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at) VALUES (
    1131, 'Ilyas', 'Zouiten', '2018-03-28', 'CE2', 'École TARL',
    '0654522066', 'parent.ilyas1131@gmail.com', 'Fatima', 'Yacoub Al Mansour, Rabat', '0613393542', 'Allergie pollen', '2024-10-07', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

-- Élève 132/600 : Anas Ramdani
INSERT INTO users (id, email, password, role, is_active, failed_login_attempts, created_at, updated_at) VALUES (
    1132, 'anas.ramdani1132@tarl.ma', 'ramdani2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at) VALUES (
    1132, 'Anas', 'Ramdani', '2017-11-22', 'CE2', 'École TARL',
    '0672719640', 'parent.anas1132@gmail.com', 'Fatima', 'Mhamid, Rabat', '0670873444', 'Allergie aux arachides', '2020-12-31', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

-- Élève 133/600 : Yacine Faqihi
INSERT INTO users (id, email, password, role, is_active, failed_login_attempts, created_at, updated_at) VALUES (
    1133, 'yacine.faqihi1133@tarl.ma', 'faqihi2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at) VALUES (
    1133, 'Yacine', 'Faqihi', '2018-04-30', 'CE2', 'École TARL',
    '0673975256', 'parent.yacine1133@gmail.com', 'Hassan', 'Bourgogne, Rabat', '0652846174', 'Aucune', '2020-11-01', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

-- Élève 134/600 : Hind Alami
INSERT INTO users (id, email, password, role, is_active, failed_login_attempts, created_at, updated_at) VALUES (
    1134, 'hind.alami1134@tarl.ma', 'alami2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at) VALUES (
    1134, 'Hind', 'Alami', '2018-03-06', 'CE2', 'École TARL',
    '0604639958', 'parent.hind1134@gmail.com', 'Nora', 'Agdal, Rabat', '0628321169', 'Allergie pollen', '2022-12-06', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

-- Élève 135/600 : Rayan Bennani
INSERT INTO users (id, email, password, role, is_active, failed_login_attempts, created_at, updated_at) VALUES (
    1135, 'rayan.bennani1135@tarl.ma', 'bennani2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at) VALUES (
    1135, 'Rayan', 'Bennani', '2017-10-31', 'CE2', 'École TARL',
    '0692516716', 'parent.rayan1135@gmail.com', 'Hassan', 'Agdal, Rabat', '0664974473', 'Diabète', '2023-03-28', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

-- Élève 136/600 : Mustapha Bennani
INSERT INTO users (id, email, password, role, is_active, failed_login_attempts, created_at, updated_at) VALUES (
    1136, 'mustapha.bennani1136@tarl.ma', 'bennani2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at) VALUES (
    1136, 'Mustapha', 'Bennani', '2017-09-05', 'CE2', 'École TARL',
    '0640098234', 'parent.mustapha1136@gmail.com', 'Fatima', 'Mhamid, Rabat', '0698599709', 'Allergie aux arachides', '2023-09-16', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

-- Élève 137/600 : Nada El Fassi
INSERT INTO users (id, email, password, role, is_active, failed_login_attempts, created_at, updated_at) VALUES (
    1137, 'nada.elfassi1137@tarl.ma', 'elfassi2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at) VALUES (
    1137, 'Nada', 'El Fassi', '2017-09-20', 'CE2', 'École TARL',
    '0643971807', 'parent.nada1137@gmail.com', 'Khalid', 'Hay Nahda, Rabat', '0650391370', 'Aucune', '2023-04-29', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

-- Élève 138/600 : Fatima Toumi
INSERT INTO users (id, email, password, role, is_active, failed_login_attempts, created_at, updated_at) VALUES (
    1138, 'fatima.toumi1138@tarl.ma', 'toumi2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at) VALUES (
    1138, 'Fatima', 'Toumi', '2017-08-29', 'CE2', 'École TARL',
    '0639436971', 'parent.fatima1138@gmail.com', 'Nora', 'Souissi, Rabat', '0628561969', 'Asthme léger', '2023-09-21', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

-- Élève 139/600 : Othmane Faqihi
INSERT INTO users (id, email, password, role, is_active, failed_login_attempts, created_at, updated_at) VALUES (
    1139, 'othmane.faqihi1139@tarl.ma', 'faqihi2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at) VALUES (
    1139, 'Othmane', 'Faqihi', '2017-02-25', 'CE2', 'École TARL',
    '0682705987', 'parent.othmane1139@gmail.com', 'Amina', 'Hay Nahda, Rabat', '0609600761', 'Allergie pollen', '2025-02-02', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

-- Élève 140/600 : Aya Chakiri
INSERT INTO users (id, email, password, role, is_active, failed_login_attempts, created_at, updated_at) VALUES (
    1140, 'aya.chakiri1140@tarl.ma', 'chakiri2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at) VALUES (
    1140, 'Aya', 'Chakiri', '2017-04-21', 'CE2', 'École TARL',
    '0600135180', 'parent.aya1140@gmail.com', 'Amina', 'Hay Nahda, Rabat', '0694357861', 'Allergie aux arachides', '2020-11-18', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

-- Élève 141/600 : Omar El Haq
INSERT INTO users (id, email, password, role, is_active, failed_login_attempts, created_at, updated_at) VALUES (
    1141, 'omar.elhaq1141@tarl.ma', 'elhaq2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at) VALUES (
    1141, 'Omar', 'El Haq', '2017-05-01', 'CE2', 'École TARL',
    '0602732829', 'parent.omar1141@gmail.com', 'Ahmed', 'Agdal, Rabat', '0650943024', 'Aucune', '2020-10-29', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

-- Élève 142/600 : Kenza Bennani
INSERT INTO users (id, email, password, role, is_active, failed_login_attempts, created_at, updated_at) VALUES (
    1142, 'kenza.bennani1142@tarl.ma', 'bennani2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at) VALUES (
    1142, 'Kenza', 'Bennani', '2018-02-19', 'CE2', 'École TARL',
    '0675116078', 'parent.kenza1142@gmail.com', 'Ahmed', 'Bourgogne, Rabat', '0611315849', 'Allergie pollen', '2021-08-08', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

-- Élève 143/600 : Hamza Chakiri
INSERT INTO users (id, email, password, role, is_active, failed_login_attempts, created_at, updated_at) VALUES (
    1143, 'hamza.chakiri1143@tarl.ma', 'chakiri2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at) VALUES (
    1143, 'Hamza', 'Chakiri', '2018-01-08', 'CE2', 'École TARL',
    '0613838769', 'parent.hamza1143@gmail.com', 'Fatima', 'Agdal, Rabat', '0609838027', 'Allergie aux arachides', '2025-02-18', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

-- Élève 144/600 : Meryem Toumi
INSERT INTO users (id, email, password, role, is_active, failed_login_attempts, created_at, updated_at) VALUES (
    1144, 'meryem.toumi1144@tarl.ma', 'toumi2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at) VALUES (
    1144, 'Meryem', 'Toumi', '2017-07-02', 'CE2', 'École TARL',
    '0617798226', 'parent.meryem1144@gmail.com', 'Fatima', 'Yacoub Al Mansour, Rabat', '0650454198', 'Aucune', '2022-06-21', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

-- Élève 145/600 : Aya Bensaid
INSERT INTO users (id, email, password, role, is_active, failed_login_attempts, created_at, updated_at) VALUES (
    1145, 'aya.bensaid1145@tarl.ma', 'bensaid2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at) VALUES (
    1145, 'Aya', 'Bensaid', '2017-07-29', 'CE2', 'École TARL',
    '0615457673', 'parent.aya1145@gmail.com', 'Ahmed', 'Hay Riad, Rabat', '0652712432', 'Allergie pollen', '2021-09-20', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

-- Élève 146/600 : Nora Haddad
INSERT INTO users (id, email, password, role, is_active, failed_login_attempts, created_at, updated_at) VALUES (
    1146, 'nora.haddad1146@tarl.ma', 'haddad2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at) VALUES (
    1146, 'Nora', 'Haddad', '2017-12-31', 'CE2', 'École TARL',
    '0643447820', 'parent.nora1146@gmail.com', 'Fatima', 'Mhamid, Rabat', '0672485462', 'Allergie pollen', '2022-08-16', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

-- Élève 147/600 : Sara Faqihi
INSERT INTO users (id, email, password, role, is_active, failed_login_attempts, created_at, updated_at) VALUES (
    1147, 'sara.faqihi1147@tarl.ma', 'faqihi2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at) VALUES (
    1147, 'Sara', 'Faqihi', '2017-07-14', 'CE2', 'École TARL',
    '0606799184', 'parent.sara1147@gmail.com', 'Mohamed', 'Ain Sbaâ, Rabat', '0642720251', 'Allergie pollen', '2021-11-21', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

-- Élève 148/600 : Salma Bensaid
INSERT INTO users (id, email, password, role, is_active, failed_login_attempts, created_at, updated_at) VALUES (
    1148, 'salma.bensaid1148@tarl.ma', 'bensaid2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at) VALUES (
    1148, 'Salma', 'Bensaid', '2017-03-10', 'CE2', 'École TARL',
    '0615987897', 'parent.salma1148@gmail.com', 'Hassan', 'Yacoub Al Mansour, Rabat', '0610052779', 'Allergie aux arachides', '2022-08-25', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

-- Élève 149/600 : Rayan Hakimi
INSERT INTO users (id, email, password, role, is_active, failed_login_attempts, created_at, updated_at) VALUES (
    1149, 'rayan.hakimi1149@tarl.ma', 'hakimi2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at) VALUES (
    1149, 'Rayan', 'Hakimi', '2018-01-31', 'CE2', 'École TARL',
    '0656890679', 'parent.rayan1149@gmail.com', 'Khalid', 'Bourgogne, Rabat', '0685761854', 'Allergie aux arachides', '2020-09-20', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

-- Élève 150/600 : Sara Kabbaj
INSERT INTO users (id, email, password, role, is_active, failed_login_attempts, created_at, updated_at) VALUES (
    1150, 'sara.kabbaj1150@tarl.ma', 'kabbaj2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at) VALUES (
    1150, 'Sara', 'Kabbaj', '2018-03-26', 'CE2', 'École TARL',
    '0688445956', 'parent.sara1150@gmail.com', 'Fatima', 'Agdal, Rabat', '0678507247', 'Diabète', '2024-08-28', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

-- Élève 151/600 : Sofia Benzineb
INSERT INTO users (id, email, password, role, is_active, failed_login_attempts, created_at, updated_at) VALUES (
    1151, 'sofia.benzineb1151@tarl.ma', 'benzineb2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at) VALUES (
    1151, 'Sofia', 'Benzineb', '2017-06-21', 'CE2', 'École TARL',
    '0638766608', 'parent.sofia1151@gmail.com', 'Ahmed', 'Tamesna, Rabat', '0621229677', 'Diabète', '2021-03-28', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

-- Élève 152/600 : Nada Bensaid
INSERT INTO users (id, email, password, role, is_active, failed_login_attempts, created_at, updated_at) VALUES (
    1152, 'nada.bensaid1152@tarl.ma', 'bensaid2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at) VALUES (
    1152, 'Nada', 'Bensaid', '2017-09-03', 'CE2', 'École TARL',
    '0604883335', 'parent.nada1152@gmail.com', 'Fatima', 'Hay Nahda, Rabat', '0664847057', 'Aucune', '2025-01-02', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

-- Élève 153/600 : Samira Kabbaj
INSERT INTO users (id, email, password, role, is_active, failed_login_attempts, created_at, updated_at) VALUES (
    1153, 'samira.kabbaj1153@tarl.ma', 'kabbaj2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at) VALUES (
    1153, 'Samira', 'Kabbaj', '2017-04-20', 'CE2', 'École TARL',
    '0660395069', 'parent.samira1153@gmail.com', 'Amina', 'Mhamid, Rabat', '0658694342', 'Allergie pollen', '2022-02-13', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

-- Élève 154/600 : Anas Faqihi
INSERT INTO users (id, email, password, role, is_active, failed_login_attempts, created_at, updated_at) VALUES (
    1154, 'anas.faqihi1154@tarl.ma', 'faqihi2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at) VALUES (
    1154, 'Anas', 'Faqihi', '2018-05-05', 'CE2', 'École TARL',
    '0620649243', 'parent.anas1154@gmail.com', 'Samira', 'Agdal, Rabat', '0626631248', 'Allergie aux arachides', '2023-10-13', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

-- Élève 155/600 : Youssef Mouhoub
INSERT INTO users (id, email, password, role, is_active, failed_login_attempts, created_at, updated_at) VALUES (
    1155, 'youssef.mouhoub1155@tarl.ma', 'mouhoub2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at) VALUES (
    1155, 'Youssef', 'Mouhoub', '2017-03-13', 'CE2', 'École TARL',
    '0694610211', 'parent.youssef1155@gmail.com', 'Amina', 'Souissi, Rabat', '0699974932', 'Asthme léger', '2024-09-24', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

-- Élève 156/600 : Othmane Bennani
INSERT INTO users (id, email, password, role, is_active, failed_login_attempts, created_at, updated_at) VALUES (
    1156, 'othmane.bennani1156@tarl.ma', 'bennani2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at) VALUES (
    1156, 'Othmane', 'Bennani', '2018-03-05', 'CE2', 'École TARL',
    '0611182528', 'parent.othmane1156@gmail.com', 'Mohamed', 'Hay Riad, Rabat', '0650865962', 'Allergie pollen', '2024-08-07', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

-- Élève 157/600 : Hassan Zouiten
INSERT INTO users (id, email, password, role, is_active, failed_login_attempts, created_at, updated_at) VALUES (
    1157, 'hassan.zouiten1157@tarl.ma', 'zouiten2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at) VALUES (
    1157, 'Hassan', 'Zouiten', '2017-11-02', 'CE2', 'École TARL',
    '0691771332', 'parent.hassan1157@gmail.com', 'Mohamed', 'Ain Sbaâ, Rabat', '0668636636', 'Diabète', '2022-12-22', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

-- Élève 158/600 : Meryem Zouiten
INSERT INTO users (id, email, password, role, is_active, failed_login_attempts, created_at, updated_at) VALUES (
    1158, 'meryem.zouiten1158@tarl.ma', 'zouiten2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at) VALUES (
    1158, 'Meryem', 'Zouiten', '2018-02-24', 'CE2', 'École TARL',
    '0650151065', 'parent.meryem1158@gmail.com', 'Samira', 'Hay Riad, Rabat', '0637683888', 'Allergie aux arachides', '2021-11-20', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

-- Élève 159/600 : Hassan Bensaid
INSERT INTO users (id, email, password, role, is_active, failed_login_attempts, created_at, updated_at) VALUES (
    1159, 'hassan.bensaid1159@tarl.ma', 'bensaid2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at) VALUES (
    1159, 'Hassan', 'Bensaid', '2018-01-20', 'CE2', 'École TARL',
    '0605449329', 'parent.hassan1159@gmail.com', 'Fatima', 'Ain Sbaâ, Rabat', '0645418035', 'Diabète', '2021-03-21', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

-- Élève 160/600 : Hind Alami
INSERT INTO users (id, email, password, role, is_active, failed_login_attempts, created_at, updated_at) VALUES (
    1160, 'hind.alami1160@tarl.ma', 'alami2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at) VALUES (
    1160, 'Hind', 'Alami', '2017-05-15', 'CE2', 'École TARL',
    '0665803189', 'parent.hind1160@gmail.com', 'Khalid', 'Souissi, Rabat', '0621114696', 'Aucune', '2023-08-18', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

-- Élève 161/600 : Fatima El Haq
INSERT INTO users (id, email, password, role, is_active, failed_login_attempts, created_at, updated_at) VALUES (
    1161, 'fatima.elhaq1161@tarl.ma', 'elhaq2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at) VALUES (
    1161, 'Fatima', 'El Haq', '2018-04-12', 'CE2', 'École TARL',
    '0663256877', 'parent.fatima1161@gmail.com', 'Samira', 'Tamesna, Rabat', '0658767566', 'Asthme léger', '2022-04-10', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

-- Élève 162/600 : Fatima Faqihi
INSERT INTO users (id, email, password, role, is_active, failed_login_attempts, created_at, updated_at) VALUES (
    1162, 'fatima.faqihi1162@tarl.ma', 'faqihi2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at) VALUES (
    1162, 'Fatima', 'Faqihi', '2017-09-15', 'CE2', 'École TARL',
    '0672023738', 'parent.fatima1162@gmail.com', 'Samira', 'Yacoub Al Mansour, Rabat', '0642615178', 'Asthme léger', '2023-01-17', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

-- Élève 163/600 : Nada Bennani
INSERT INTO users (id, email, password, role, is_active, failed_login_attempts, created_at, updated_at) VALUES (
    1163, 'nada.bennani1163@tarl.ma', 'bennani2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at) VALUES (
    1163, 'Nada', 'Bennani', '2017-05-04', 'CE2', 'École TARL',
    '0697324395', 'parent.nada1163@gmail.com', 'Nora', 'Yacoub Al Mansour, Rabat', '0675529113', 'Aucune', '2020-12-29', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

-- Élève 164/600 : Hamza Bennani
INSERT INTO users (id, email, password, role, is_active, failed_login_attempts, created_at, updated_at) VALUES (
    1164, 'hamza.bennani1164@tarl.ma', 'bennani2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at) VALUES (
    1164, 'Hamza', 'Bennani', '2017-07-05', 'CE2', 'École TARL',
    '0647010352', 'parent.hamza1164@gmail.com', 'Fatima', 'Hay Nahda, Rabat', '0626101087', 'Asthme léger', '2020-11-08', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

-- Élève 165/600 : Ilham Rais
INSERT INTO users (id, email, password, role, is_active, failed_login_attempts, created_at, updated_at) VALUES (
    1165, 'ilham.rais1165@tarl.ma', 'rais2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at) VALUES (
    1165, 'Ilham', 'Rais', '2017-12-22', 'CE2', 'École TARL',
    '0655872471', 'parent.ilham1165@gmail.com', 'Nora', 'Ain Sbaâ, Rabat', '0684847020', 'Asthme léger', '2024-08-31', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

-- Élève 166/600 : Aya Saidi
INSERT INTO users (id, email, password, role, is_active, failed_login_attempts, created_at, updated_at) VALUES (
    1166, 'aya.saidi1166@tarl.ma', 'saidi2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at) VALUES (
    1166, 'Aya', 'Saidi', '2017-06-10', 'CE2', 'École TARL',
    '0638329847', 'parent.aya1166@gmail.com', 'Amina', 'Agdal, Rabat', '0629960687', 'Diabète', '2021-02-18', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

-- Élève 167/600 : Ilham El Haq
INSERT INTO users (id, email, password, role, is_active, failed_login_attempts, created_at, updated_at) VALUES (
    1167, 'ilham.elhaq1167@tarl.ma', 'elhaq2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at) VALUES (
    1167, 'Ilham', 'El Haq', '2017-10-21', 'CE2', 'École TARL',
    '0690894201', 'parent.ilham1167@gmail.com', 'Khalid', 'Souissi, Rabat', '0686346302', 'Allergie pollen', '2022-08-08', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

-- Élève 168/600 : Samira Toumi
INSERT INTO users (id, email, password, role, is_active, failed_login_attempts, created_at, updated_at) VALUES (
    1168, 'samira.toumi1168@tarl.ma', 'toumi2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at) VALUES (
    1168, 'Samira', 'Toumi', '2018-01-14', 'CE2', 'École TARL',
    '0660385499', 'parent.samira1168@gmail.com', 'Khalid', 'Mhamid, Rabat', '0662343189', 'Aucune', '2022-10-07', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

-- Élève 169/600 : Lina Ramdani
INSERT INTO users (id, email, password, role, is_active, failed_login_attempts, created_at, updated_at) VALUES (
    1169, 'lina.ramdani1169@tarl.ma', 'ramdani2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at) VALUES (
    1169, 'Lina', 'Ramdani', '2017-03-07', 'CE2', 'École TARL',
    '0602387544', 'parent.lina1169@gmail.com', 'Ahmed', 'Taddart, Rabat', '0625021272', 'Allergie aux arachides', '2025-03-15', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

-- Élève 170/600 : Nada Oulad
INSERT INTO users (id, email, password, role, is_active, failed_login_attempts, created_at, updated_at) VALUES (
    1170, 'nada.oulad1170@tarl.ma', 'oulad2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at) VALUES (
    1170, 'Nada', 'Oulad', '2017-05-31', 'CE2', 'École TARL',
    '0628000525', 'parent.nada1170@gmail.com', 'Nora', 'Taddart, Rabat', '0638716416', 'Allergie pollen', '2022-04-15', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

-- Élève 171/600 : Sara Bennani
INSERT INTO users (id, email, password, role, is_active, failed_login_attempts, created_at, updated_at) VALUES (
    1171, 'sara.bennani1171@tarl.ma', 'bennani2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at) VALUES (
    1171, 'Sara', 'Bennani', '2017-11-23', 'CE2', 'École TARL',
    '0611377043', 'parent.sara1171@gmail.com', 'Amina', 'Mhamid, Rabat', '0655587236', 'Asthme léger', '2020-07-27', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

-- Élève 172/600 : Hassan Zouiten
INSERT INTO users (id, email, password, role, is_active, failed_login_attempts, created_at, updated_at) VALUES (
    1172, 'hassan.zouiten1172@tarl.ma', 'zouiten2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at) VALUES (
    1172, 'Hassan', 'Zouiten', '2017-12-07', 'CE2', 'École TARL',
    '0694398248', 'parent.hassan1172@gmail.com', 'Ahmed', 'Bourgogne, Rabat', '0615526123', 'Asthme léger', '2024-12-11', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

-- Élève 173/600 : Sofia Faqihi
INSERT INTO users (id, email, password, role, is_active, failed_login_attempts, created_at, updated_at) VALUES (
    1173, 'sofia.faqihi1173@tarl.ma', 'faqihi2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at) VALUES (
    1173, 'Sofia', 'Faqihi', '2018-04-11', 'CE2', 'École TARL',
    '0616530041', 'parent.sofia1173@gmail.com', 'Nora', 'Agdal, Rabat', '0637873747', 'Asthme léger', '2025-03-15', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

-- Élève 174/600 : Sofiane Ramdani
INSERT INTO users (id, email, password, role, is_active, failed_login_attempts, created_at, updated_at) VALUES (
    1174, 'sofiane.ramdani1174@tarl.ma', 'ramdani2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at) VALUES (
    1174, 'Sofiane', 'Ramdani', '2017-03-04', 'CE2', 'École TARL',
    '0657558006', 'parent.sofiane1174@gmail.com', 'Fatima', 'Souissi, Rabat', '0646903904', 'Allergie pollen', '2021-07-12', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

-- Élève 175/600 : Rayan Ramdani
INSERT INTO users (id, email, password, role, is_active, failed_login_attempts, created_at, updated_at) VALUES (
    1175, 'rayan.ramdani1175@tarl.ma', 'ramdani2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at) VALUES (
    1175, 'Rayan', 'Ramdani', '2018-05-26', 'CE2', 'École TARL',
    '0645393578', 'parent.rayan1175@gmail.com', 'Amina', 'Agdal, Rabat', '0606058523', 'Asthme léger', '2021-06-03', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

-- Élève 176/600 : Omar Saidi
INSERT INTO users (id, email, password, role, is_active, failed_login_attempts, created_at, updated_at) VALUES (
    1176, 'omar.saidi1176@tarl.ma', 'saidi2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at) VALUES (
    1176, 'Omar', 'Saidi', '2018-03-06', 'CE2', 'École TARL',
    '0606074871', 'parent.omar1176@gmail.com', 'Samira', 'Hay Nahda, Rabat', '0669331971', 'Aucune', '2024-09-15', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

-- Élève 177/600 : Hind Oulad
INSERT INTO users (id, email, password, role, is_active, failed_login_attempts, created_at, updated_at) VALUES (
    1177, 'hind.oulad1177@tarl.ma', 'oulad2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at) VALUES (
    1177, 'Hind', 'Oulad', '2018-01-24', 'CE2', 'École TARL',
    '0671221095', 'parent.hind1177@gmail.com', 'Ahmed', 'Taddart, Rabat', '0675196554', 'Allergie pollen', '2021-04-16', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

-- Élève 178/600 : Hamza Bensaid
INSERT INTO users (id, email, password, role, is_active, failed_login_attempts, created_at, updated_at) VALUES (
    1178, 'hamza.bensaid1178@tarl.ma', 'bensaid2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at) VALUES (
    1178, 'Hamza', 'Bensaid', '2017-09-03', 'CE2', 'École TARL',
    '0644636105', 'parent.hamza1178@gmail.com', 'Nora', 'Ain Sbaâ, Rabat', '0634719925', 'Allergie pollen', '2021-05-02', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

-- Élève 179/600 : Youssef Zouiten
INSERT INTO users (id, email, password, role, is_active, failed_login_attempts, created_at, updated_at) VALUES (
    1179, 'youssef.zouiten1179@tarl.ma', 'zouiten2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at) VALUES (
    1179, 'Youssef', 'Zouiten', '2017-08-24', 'CE2', 'École TARL',
    '0614063632', 'parent.youssef1179@gmail.com', 'Ahmed', 'Agdal, Rabat', '0648024170', 'Allergie pollen', '2022-04-18', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

-- Élève 180/600 : Mehdi Alami
INSERT INTO users (id, email, password, role, is_active, failed_login_attempts, created_at, updated_at) VALUES (
    1180, 'mehdi.alami1180@tarl.ma', 'alami2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at) VALUES (
    1180, 'Mehdi', 'Alami', '2017-07-26', 'CE2', 'École TARL',
    '0664437995', 'parent.mehdi1180@gmail.com', 'Fatima', 'Hay Riad, Rabat', '0625528332', 'Diabète', '2021-01-01', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

-- Élève 181/600 : Omar Alami
INSERT INTO users (id, email, password, role, is_active, failed_login_attempts, created_at, updated_at) VALUES (
    1181, 'omar.alami1181@tarl.ma', 'alami2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at) VALUES (
    1181, 'Omar', 'Alami', '2017-12-18', 'CE2', 'École TARL',
    '0647064231', 'parent.omar1181@gmail.com', 'Ahmed', 'Taddart, Rabat', '0653952952', 'Asthme léger', '2023-07-08', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

-- Élève 182/600 : Mustapha Mouhoub
INSERT INTO users (id, email, password, role, is_active, failed_login_attempts, created_at, updated_at) VALUES (
    1182, 'mustapha.mouhoub1182@tarl.ma', 'mouhoub2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at) VALUES (
    1182, 'Mustapha', 'Mouhoub', '2018-02-02', 'CE2', 'École TARL',
    '0665742756', 'parent.mustapha1182@gmail.com', 'Nora', 'Hay Riad, Rabat', '0601448928', 'Asthme léger', '2021-09-08', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

-- Élève 183/600 : Imane Chakiri
INSERT INTO users (id, email, password, role, is_active, failed_login_attempts, created_at, updated_at) VALUES (
    1183, 'imane.chakiri1183@tarl.ma', 'chakiri2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at) VALUES (
    1183, 'Imane', 'Chakiri', '2017-06-06', 'CE2', 'École TARL',
    '0620755619', 'parent.imane1183@gmail.com', 'Khalid', 'Taddart, Rabat', '0636151283', 'Aucune', '2022-04-29', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

-- Élève 184/600 : Yacine Faqihi
INSERT INTO users (id, email, password, role, is_active, failed_login_attempts, created_at, updated_at) VALUES (
    1184, 'yacine.faqihi1184@tarl.ma', 'faqihi2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at) VALUES (
    1184, 'Yacine', 'Faqihi', '2018-02-17', 'CE2', 'École TARL',
    '0645555726', 'parent.yacine1184@gmail.com', 'Mohamed', 'Hay Nahda, Rabat', '0647737791', 'Diabète', '2020-07-20', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

-- Élève 185/600 : Aya El Haq
INSERT INTO users (id, email, password, role, is_active, failed_login_attempts, created_at, updated_at) VALUES (
    1185, 'aya.elhaq1185@tarl.ma', 'elhaq2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at) VALUES (
    1185, 'Aya', 'El Haq', '2018-05-15', 'CE2', 'École TARL',
    '0606459737', 'parent.aya1185@gmail.com', 'Ahmed', 'Tamesna, Rabat', '0627093258', 'Diabète', '2024-04-08', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

-- Élève 186/600 : Kenza Chakiri
INSERT INTO users (id, email, password, role, is_active, failed_login_attempts, created_at, updated_at) VALUES (
    1186, 'kenza.chakiri1186@tarl.ma', 'chakiri2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at) VALUES (
    1186, 'Kenza', 'Chakiri', '2017-05-29', 'CE2', 'École TARL',
    '0667623443', 'parent.kenza1186@gmail.com', 'Khalid', 'Yacoub Al Mansour, Rabat', '0672299558', 'Diabète', '2021-05-31', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

-- Élève 187/600 : Nadir Faqihi
INSERT INTO users (id, email, password, role, is_active, failed_login_attempts, created_at, updated_at) VALUES (
    1187, 'nadir.faqihi1187@tarl.ma', 'faqihi2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at) VALUES (
    1187, 'Nadir', 'Faqihi', '2017-03-29', 'CE2', 'École TARL',
    '0698473938', 'parent.nadir1187@gmail.com', 'Nora', 'Ain Sbaâ, Rabat', '0648041802', 'Allergie aux arachides', '2025-01-03', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

-- Élève 188/600 : Sofiane Ramdani
INSERT INTO users (id, email, password, role, is_active, failed_login_attempts, created_at, updated_at) VALUES (
    1188, 'sofiane.ramdani1188@tarl.ma', 'ramdani2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at) VALUES (
    1188, 'Sofiane', 'Ramdani', '2017-08-09', 'CE2', 'École TARL',
    '0660697189', 'parent.sofiane1188@gmail.com', 'Nora', 'Taddart, Rabat', '0632776379', 'Allergie aux arachides', '2023-02-22', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

-- Élève 189/600 : Kenza El Idrissi
INSERT INTO users (id, email, password, role, is_active, failed_login_attempts, created_at, updated_at) VALUES (
    1189, 'kenza.elidrissi1189@tarl.ma', 'elidrissi2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at) VALUES (
    1189, 'Kenza', 'El Idrissi', '2017-06-18', 'CE2', 'École TARL',
    '0650783057', 'parent.kenza1189@gmail.com', 'Fatima', 'Agdal, Rabat', '0620219501', 'Aucune', '2022-10-01', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

-- Élève 190/600 : Nada Hakimi
INSERT INTO users (id, email, password, role, is_active, failed_login_attempts, created_at, updated_at) VALUES (
    1190, 'nada.hakimi1190@tarl.ma', 'hakimi2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at) VALUES (
    1190, 'Nada', 'Hakimi', '2018-04-07', 'CE2', 'École TARL',
    '0615292143', 'parent.nada1190@gmail.com', 'Ahmed', 'Tamesna, Rabat', '0694775216', 'Asthme léger', '2021-01-11', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

-- Élève 191/600 : Wafae Rais
INSERT INTO users (id, email, password, role, is_active, failed_login_attempts, created_at, updated_at) VALUES (
    1191, 'wafae.rais1191@tarl.ma', 'rais2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at) VALUES (
    1191, 'Wafae', 'Rais', '2018-03-20', 'CE2', 'École TARL',
    '0613764046', 'parent.wafae1191@gmail.com', 'Hassan', 'Tamesna, Rabat', '0675448638', 'Aucune', '2023-11-03', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

-- Élève 192/600 : Othmane Toumi
INSERT INTO users (id, email, password, role, is_active, failed_login_attempts, created_at, updated_at) VALUES (
    1192, 'othmane.toumi1192@tarl.ma', 'toumi2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at) VALUES (
    1192, 'Othmane', 'Toumi', '2017-10-16', 'CE2', 'École TARL',
    '0694748832', 'parent.othmane1192@gmail.com', 'Samira', 'Souissi, Rabat', '0685951939', 'Asthme léger', '2025-01-22', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

-- Élève 193/600 : Ilyas Mouhoub
INSERT INTO users (id, email, password, role, is_active, failed_login_attempts, created_at, updated_at) VALUES (
    1193, 'ilyas.mouhoub1193@tarl.ma', 'mouhoub2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at) VALUES (
    1193, 'Ilyas', 'Mouhoub', '2018-03-28', 'CE2', 'École TARL',
    '0620081776', 'parent.ilyas1193@gmail.com', 'Ahmed', 'Yacoub Al Mansour, Rabat', '0699974075', 'Allergie pollen', '2021-09-01', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

-- Élève 194/600 : Ismail El Idrissi
INSERT INTO users (id, email, password, role, is_active, failed_login_attempts, created_at, updated_at) VALUES (
    1194, 'ismail.elidrissi1194@tarl.ma', 'elidrissi2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at) VALUES (
    1194, 'Ismail', 'El Idrissi', '2018-02-18', 'CE2', 'École TARL',
    '0654281258', 'parent.ismail1194@gmail.com', 'Khalid', 'Agdal, Rabat', '0670770261', 'Asthme léger', '2024-04-22', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

-- Élève 195/600 : Wafae El Idrissi
INSERT INTO users (id, email, password, role, is_active, failed_login_attempts, created_at, updated_at) VALUES (
    1195, 'wafae.elidrissi1195@tarl.ma', 'elidrissi2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at) VALUES (
    1195, 'Wafae', 'El Idrissi', '2017-06-25', 'CE2', 'École TARL',
    '0656067875', 'parent.wafae1195@gmail.com', 'Fatima', 'Hay Riad, Rabat', '0669417384', 'Allergie aux arachides', '2024-01-08', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

-- Élève 196/600 : Othmane El Idrissi
INSERT INTO users (id, email, password, role, is_active, failed_login_attempts, created_at, updated_at) VALUES (
    1196, 'othmane.elidrissi1196@tarl.ma', 'elidrissi2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at) VALUES (
    1196, 'Othmane', 'El Idrissi', '2017-11-11', 'CE2', 'École TARL',
    '0686591093', 'parent.othmane1196@gmail.com', 'Ahmed', 'Tamesna, Rabat', '0653619527', 'Diabète', '2020-06-14', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

-- Élève 197/600 : Nora Benzineb
INSERT INTO users (id, email, password, role, is_active, failed_login_attempts, created_at, updated_at) VALUES (
    1197, 'nora.benzineb1197@tarl.ma', 'benzineb2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at) VALUES (
    1197, 'Nora', 'Benzineb', '2017-07-15', 'CE2', 'École TARL',
    '0645972121', 'parent.nora1197@gmail.com', 'Khalid', 'Agdal, Rabat', '0623096043', 'Aucune', '2022-04-14', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

-- Élève 198/600 : Othmane Alami
INSERT INTO users (id, email, password, role, is_active, failed_login_attempts, created_at, updated_at) VALUES (
    1198, 'othmane.alami1198@tarl.ma', 'alami2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at) VALUES (
    1198, 'Othmane', 'Alami', '2017-05-14', 'CE2', 'École TARL',
    '0658644255', 'parent.othmane1198@gmail.com', 'Fatima', 'Mhamid, Rabat', '0615045812', 'Allergie pollen', '2021-08-01', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

-- Élève 199/600 : Ilham Bensaid
INSERT INTO users (id, email, password, role, is_active, failed_login_attempts, created_at, updated_at) VALUES (
    1199, 'ilham.bensaid1199@tarl.ma', 'bensaid2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at) VALUES (
    1199, 'Ilham', 'Bensaid', '2017-11-02', 'CE2', 'École TARL',
    '0692205892', 'parent.ilham1199@gmail.com', 'Fatima', 'Agdal, Rabat', '0680234173', 'Diabète', '2021-11-07', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

-- Élève 200/600 : Bilal Mouhoub
INSERT INTO users (id, email, password, role, is_active, failed_login_attempts, created_at, updated_at) VALUES (
    1200, 'bilal.mouhoub1200@tarl.ma', 'mouhoub2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at) VALUES (
    1200, 'Bilal', 'Mouhoub', '2018-01-28', 'CE2', 'École TARL',
    '0647612587', 'parent.bilal1200@gmail.com', 'Ahmed', 'Ain Sbaâ, Rabat', '0603362296', 'Aucune', '2023-06-30', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);


-- ======================================
-- NIVEAU CE3 (100 élèves)
-- ======================================

-- Élève 201/600 : Ilham Zouiten
INSERT INTO users (id, email, password, role, is_active, failed_login_attempts, created_at, updated_at) VALUES (
    1201, 'ilham.zouiten1201@tarl.ma', 'zouiten2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at) VALUES (
    1201, 'Ilham', 'Zouiten', '2016-04-16', 'CE3', 'École TARL',
    '0604907847', 'parent.ilham1201@gmail.com', 'Ahmed', 'Yacoub Al Mansour, Rabat', '0650529992', 'Allergie aux arachides', '2021-05-19', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

-- Élève 202/600 : Ghita Ramdani
INSERT INTO users (id, email, password, role, is_active, failed_login_attempts, created_at, updated_at) VALUES (
    1202, 'ghita.ramdani1202@tarl.ma', 'ramdani2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at) VALUES (
    1202, 'Ghita', 'Ramdani', '2016-10-15', 'CE3', 'École TARL',
    '0644133601', 'parent.ghita1202@gmail.com', 'Hassan', 'Mhamid, Rabat', '0674723358', 'Diabète', '2021-12-06', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

-- Élève 203/600 : Hamza Bensaid
INSERT INTO users (id, email, password, role, is_active, failed_login_attempts, created_at, updated_at) VALUES (
    1203, 'hamza.bensaid1203@tarl.ma', 'bensaid2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at) VALUES (
    1203, 'Hamza', 'Bensaid', '2017-02-25', 'CE3', 'École TARL',
    '0676315192', 'parent.hamza1203@gmail.com', 'Samira', 'Mhamid, Rabat', '0699905829', 'Asthme léger', '2023-03-19', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

-- Élève 204/600 : Meryem Ramdani
INSERT INTO users (id, email, password, role, is_active, failed_login_attempts, created_at, updated_at) VALUES (
    1204, 'meryem.ramdani1204@tarl.ma', 'ramdani2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at) VALUES (
    1204, 'Meryem', 'Ramdani', '2016-05-18', 'CE3', 'École TARL',
    '0604167062', 'parent.meryem1204@gmail.com', 'Nora', 'Taddart, Rabat', '0691263528', 'Allergie pollen', '2023-08-02', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

-- Élève 205/600 : Ghita Bennani
INSERT INTO users (id, email, password, role, is_active, failed_login_attempts, created_at, updated_at) VALUES (
    1205, 'ghita.bennani1205@tarl.ma', 'bennani2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at) VALUES (
    1205, 'Ghita', 'Bennani', '2017-02-24', 'CE3', 'École TARL',
    '0675213338', 'parent.ghita1205@gmail.com', 'Fatima', 'Ain Sbaâ, Rabat', '0647250656', 'Diabète', '2024-10-23', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

-- Élève 206/600 : Ismail Haddad
INSERT INTO users (id, email, password, role, is_active, failed_login_attempts, created_at, updated_at) VALUES (
    1206, 'ismail.haddad1206@tarl.ma', 'haddad2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at) VALUES (
    1206, 'Ismail', 'Haddad', '2016-10-07', 'CE3', 'École TARL',
    '0648517797', 'parent.ismail1206@gmail.com', 'Fatima', 'Tamesna, Rabat', '0679562894', 'Allergie aux arachides', '2021-05-29', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

-- Élève 207/600 : Nora Zouiten
INSERT INTO users (id, email, password, role, is_active, failed_login_attempts, created_at, updated_at) VALUES (
    1207, 'nora.zouiten1207@tarl.ma', 'zouiten2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at) VALUES (
    1207, 'Nora', 'Zouiten', '2016-11-24', 'CE3', 'École TARL',
    '0616938577', 'parent.nora1207@gmail.com', 'Amina', 'Agdal, Rabat', '0671320472', 'Diabète', '2021-12-01', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

-- Élève 208/600 : Tahar Mouhoub
INSERT INTO users (id, email, password, role, is_active, failed_login_attempts, created_at, updated_at) VALUES (
    1208, 'tahar.mouhoub1208@tarl.ma', 'mouhoub2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at) VALUES (
    1208, 'Tahar', 'Mouhoub', '2016-06-22', 'CE3', 'École TARL',
    '0622291528', 'parent.tahar1208@gmail.com', 'Samira', 'Hay Nahda, Rabat', '0672153815', 'Allergie aux arachides', '2024-08-08', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

-- Élève 209/600 : Lina Hakimi
INSERT INTO users (id, email, password, role, is_active, failed_login_attempts, created_at, updated_at) VALUES (
    1209, 'lina.hakimi1209@tarl.ma', 'hakimi2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at) VALUES (
    1209, 'Lina', 'Hakimi', '2016-09-06', 'CE3', 'École TARL',
    '0651075776', 'parent.lina1209@gmail.com', 'Amina', 'Agdal, Rabat', '0602400593', 'Diabète', '2022-05-18', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

-- Élève 210/600 : Rania El Fassi
INSERT INTO users (id, email, password, role, is_active, failed_login_attempts, created_at, updated_at) VALUES (
    1210, 'rania.elfassi1210@tarl.ma', 'elfassi2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at) VALUES (
    1210, 'Rania', 'El Fassi', '2016-06-07', 'CE3', 'École TARL',
    '0604648109', 'parent.rania1210@gmail.com', 'Nora', 'Mhamid, Rabat', '0686447579', 'Asthme léger', '2022-10-13', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

-- Élève 211/600 : Bilal Bensaid
INSERT INTO users (id, email, password, role, is_active, failed_login_attempts, created_at, updated_at) VALUES (
    1211, 'bilal.bensaid1211@tarl.ma', 'bensaid2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at) VALUES (
    1211, 'Bilal', 'Bensaid', '2016-10-06', 'CE3', 'École TARL',
    '0695148178', 'parent.bilal1211@gmail.com', 'Nora', 'Ain Sbaâ, Rabat', '0693334239', 'Aucune', '2020-12-04', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

-- Élève 212/600 : Wafae Haddad
INSERT INTO users (id, email, password, role, is_active, failed_login_attempts, created_at, updated_at) VALUES (
    1212, 'wafae.haddad1212@tarl.ma', 'haddad2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at) VALUES (
    1212, 'Wafae', 'Haddad', '2016-05-31', 'CE3', 'École TARL',
    '0688417228', 'parent.wafae1212@gmail.com', 'Nora', 'Ain Sbaâ, Rabat', '0635580889', 'Aucune', '2025-02-07', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

-- Élève 213/600 : Aya Bennani
INSERT INTO users (id, email, password, role, is_active, failed_login_attempts, created_at, updated_at) VALUES (
    1213, 'aya.bennani1213@tarl.ma', 'bennani2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at) VALUES (
    1213, 'Aya', 'Bennani', '2017-05-22', 'CE3', 'École TARL',
    '0615431450', 'parent.aya1213@gmail.com', 'Samira', 'Yacoub Al Mansour, Rabat', '0642226250', 'Allergie aux arachides', '2024-12-31', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

-- Élève 214/600 : Ismail Haddad
INSERT INTO users (id, email, password, role, is_active, failed_login_attempts, created_at, updated_at) VALUES (
    1214, 'ismail.haddad1214@tarl.ma', 'haddad2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at) VALUES (
    1214, 'Ismail', 'Haddad', '2017-04-09', 'CE3', 'École TARL',
    '0650572040', 'parent.ismail1214@gmail.com', 'Amina', 'Tamesna, Rabat', '0666735739', 'Asthme léger', '2021-09-12', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

-- Élève 215/600 : Rayan Ramdani
INSERT INTO users (id, email, password, role, is_active, failed_login_attempts, created_at, updated_at) VALUES (
    1215, 'rayan.ramdani1215@tarl.ma', 'ramdani2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at) VALUES (
    1215, 'Rayan', 'Ramdani', '2016-07-08', 'CE3', 'École TARL',
    '0691200332', 'parent.rayan1215@gmail.com', 'Amina', 'Taddart, Rabat', '0624010484', 'Aucune', '2020-11-19', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

-- Élève 216/600 : Adam El Fassi
INSERT INTO users (id, email, password, role, is_active, failed_login_attempts, created_at, updated_at) VALUES (
    1216, 'adam.elfassi1216@tarl.ma', 'elfassi2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at) VALUES (
    1216, 'Adam', 'El Fassi', '2017-05-20', 'CE3', 'École TARL',
    '0688175884', 'parent.adam1216@gmail.com', 'Ahmed', 'Ain Sbaâ, Rabat', '0602179894', 'Aucune', '2022-04-01', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

-- Élève 217/600 : Laila Chakiri
INSERT INTO users (id, email, password, role, is_active, failed_login_attempts, created_at, updated_at) VALUES (
    1217, 'laila.chakiri1217@tarl.ma', 'chakiri2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at) VALUES (
    1217, 'Laila', 'Chakiri', '2016-04-28', 'CE3', 'École TARL',
    '0665844928', 'parent.laila1217@gmail.com', 'Hassan', 'Yacoub Al Mansour, Rabat', '0692346447', 'Aucune', '2021-07-04', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

-- Élève 218/600 : Ismail Hakimi
INSERT INTO users (id, email, password, role, is_active, failed_login_attempts, created_at, updated_at) VALUES (
    1218, 'ismail.hakimi1218@tarl.ma', 'hakimi2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at) VALUES (
    1218, 'Ismail', 'Hakimi', '2016-02-18', 'CE3', 'École TARL',
    '0678392979', 'parent.ismail1218@gmail.com', 'Amina', 'Bourgogne, Rabat', '0607594745', 'Allergie aux arachides', '2020-09-07', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

-- Élève 219/600 : Hassan El Fassi
INSERT INTO users (id, email, password, role, is_active, failed_login_attempts, created_at, updated_at) VALUES (
    1219, 'hassan.elfassi1219@tarl.ma', 'elfassi2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at) VALUES (
    1219, 'Hassan', 'El Fassi', '2016-02-16', 'CE3', 'École TARL',
    '0691937240', 'parent.hassan1219@gmail.com', 'Fatima', 'Ain Sbaâ, Rabat', '0651282642', 'Asthme léger', '2025-02-25', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

-- Élève 220/600 : Rayan Ramdani
INSERT INTO users (id, email, password, role, is_active, failed_login_attempts, created_at, updated_at) VALUES (
    1220, 'rayan.ramdani1220@tarl.ma', 'ramdani2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at) VALUES (
    1220, 'Rayan', 'Ramdani', '2016-04-23', 'CE3', 'École TARL',
    '0659179377', 'parent.rayan1220@gmail.com', 'Mohamed', 'Agdal, Rabat', '0642507152', 'Aucune', '2023-10-17', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

-- Élève 221/600 : Rania Ramdani
INSERT INTO users (id, email, password, role, is_active, failed_login_attempts, created_at, updated_at) VALUES (
    1221, 'rania.ramdani1221@tarl.ma', 'ramdani2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at) VALUES (
    1221, 'Rania', 'Ramdani', '2016-09-01', 'CE3', 'École TARL',
    '0687992343', 'parent.rania1221@gmail.com', 'Mohamed', 'Bourgogne, Rabat', '0631128471', 'Allergie aux arachides', '2023-08-10', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

-- Élève 222/600 : Ayoub Alami
INSERT INTO users (id, email, password, role, is_active, failed_login_attempts, created_at, updated_at) VALUES (
    1222, 'ayoub.alami1222@tarl.ma', 'alami2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at) VALUES (
    1222, 'Ayoub', 'Alami', '2016-10-25', 'CE3', 'École TARL',
    '0654301685', 'parent.ayoub1222@gmail.com', 'Khalid', 'Mhamid, Rabat', '0627457010', 'Allergie aux arachides', '2024-08-05', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

-- Élève 223/600 : Sofia Mouhoub
INSERT INTO users (id, email, password, role, is_active, failed_login_attempts, created_at, updated_at) VALUES (
    1223, 'sofia.mouhoub1223@tarl.ma', 'mouhoub2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at) VALUES (
    1223, 'Sofia', 'Mouhoub', '2016-02-18', 'CE3', 'École TARL',
    '0674030361', 'parent.sofia1223@gmail.com', 'Khalid', 'Hay Nahda, Rabat', '0636344601', 'Asthme léger', '2024-10-29', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

-- Élève 224/600 : Nadir Toumi
INSERT INTO users (id, email, password, role, is_active, failed_login_attempts, created_at, updated_at) VALUES (
    1224, 'nadir.toumi1224@tarl.ma', 'toumi2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at) VALUES (
    1224, 'Nadir', 'Toumi', '2017-03-17', 'CE3', 'École TARL',
    '0628439815', 'parent.nadir1224@gmail.com', 'Hassan', 'Agdal, Rabat', '0622225698', 'Allergie aux arachides', '2021-07-20', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

-- Élève 225/600 : Ghita Benzineb
INSERT INTO users (id, email, password, role, is_active, failed_login_attempts, created_at, updated_at) VALUES (
    1225, 'ghita.benzineb1225@tarl.ma', 'benzineb2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at) VALUES (
    1225, 'Ghita', 'Benzineb', '2016-08-05', 'CE3', 'École TARL',
    '0699330987', 'parent.ghita1225@gmail.com', 'Ahmed', 'Ain Sbaâ, Rabat', '0668065246', 'Asthme léger', '2023-08-22', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

-- Élève 226/600 : Adam Oulad
INSERT INTO users (id, email, password, role, is_active, failed_login_attempts, created_at, updated_at) VALUES (
    1226, 'adam.oulad1226@tarl.ma', 'oulad2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at) VALUES (
    1226, 'Adam', 'Oulad', '2016-10-24', 'CE3', 'École TARL',
    '0632209332', 'parent.adam1226@gmail.com', 'Hassan', 'Ain Sbaâ, Rabat', '0691797013', 'Asthme léger', '2024-01-08', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

-- Élève 227/600 : Mustapha Zouiten
INSERT INTO users (id, email, password, role, is_active, failed_login_attempts, created_at, updated_at) VALUES (
    1227, 'mustapha.zouiten1227@tarl.ma', 'zouiten2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at) VALUES (
    1227, 'Mustapha', 'Zouiten', '2017-05-16', 'CE3', 'École TARL',
    '0622663671', 'parent.mustapha1227@gmail.com', 'Hassan', 'Agdal, Rabat', '0603936290', 'Allergie aux arachides', '2022-01-04', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

-- Élève 228/600 : Salma Faqihi
INSERT INTO users (id, email, password, role, is_active, failed_login_attempts, created_at, updated_at) VALUES (
    1228, 'salma.faqihi1228@tarl.ma', 'faqihi2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at) VALUES (
    1228, 'Salma', 'Faqihi', '2016-03-08', 'CE3', 'École TARL',
    '0655552166', 'parent.salma1228@gmail.com', 'Samira', 'Ain Sbaâ, Rabat', '0692700017', 'Aucune', '2024-10-23', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

-- Élève 229/600 : Samira Hakimi
INSERT INTO users (id, email, password, role, is_active, failed_login_attempts, created_at, updated_at) VALUES (
    1229, 'samira.hakimi1229@tarl.ma', 'hakimi2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at) VALUES (
    1229, 'Samira', 'Hakimi', '2016-07-24', 'CE3', 'École TARL',
    '0632423461', 'parent.samira1229@gmail.com', 'Mohamed', 'Hay Riad, Rabat', '0651844150', 'Allergie aux arachides', '2021-10-19', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

-- Élève 230/600 : Samira Zouiten
INSERT INTO users (id, email, password, role, is_active, failed_login_attempts, created_at, updated_at) VALUES (
    1230, 'samira.zouiten1230@tarl.ma', 'zouiten2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at) VALUES (
    1230, 'Samira', 'Zouiten', '2016-12-02', 'CE3', 'École TARL',
    '0661209570', 'parent.samira1230@gmail.com', 'Ahmed', 'Agdal, Rabat', '0675803993', 'Aucune', '2023-09-20', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

-- Élève 231/600 : Ilyas Oulad
INSERT INTO users (id, email, password, role, is_active, failed_login_attempts, created_at, updated_at) VALUES (
    1231, 'ilyas.oulad1231@tarl.ma', 'oulad2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at) VALUES (
    1231, 'Ilyas', 'Oulad', '2016-11-17', 'CE3', 'École TARL',
    '0697857279', 'parent.ilyas1231@gmail.com', 'Amina', 'Agdal, Rabat', '0695538154', 'Asthme léger', '2023-01-24', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

-- Élève 232/600 : Laila Oulad
INSERT INTO users (id, email, password, role, is_active, failed_login_attempts, created_at, updated_at) VALUES (
    1232, 'laila.oulad1232@tarl.ma', 'oulad2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at) VALUES (
    1232, 'Laila', 'Oulad', '2016-04-18', 'CE3', 'École TARL',
    '0657870203', 'parent.laila1232@gmail.com', 'Ahmed', 'Taddart, Rabat', '0639831684', 'Aucune', '2025-02-20', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

-- Élève 233/600 : Hamza Bennani
INSERT INTO users (id, email, password, role, is_active, failed_login_attempts, created_at, updated_at) VALUES (
    1233, 'hamza.bennani1233@tarl.ma', 'bennani2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at) VALUES (
    1233, 'Hamza', 'Bennani', '2017-01-21', 'CE3', 'École TARL',
    '0666480746', 'parent.hamza1233@gmail.com', 'Mohamed', 'Taddart, Rabat', '0663001507', 'Allergie pollen', '2021-09-12', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

-- Élève 234/600 : Kenza Saidi
INSERT INTO users (id, email, password, role, is_active, failed_login_attempts, created_at, updated_at) VALUES (
    1234, 'kenza.saidi1234@tarl.ma', 'saidi2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at) VALUES (
    1234, 'Kenza', 'Saidi', '2017-02-01', 'CE3', 'École TARL',
    '0605605738', 'parent.kenza1234@gmail.com', 'Khalid', 'Tamesna, Rabat', '0654739458', 'Allergie aux arachides', '2022-01-11', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

-- Élève 235/600 : Meryem Toumi
INSERT INTO users (id, email, password, role, is_active, failed_login_attempts, created_at, updated_at) VALUES (
    1235, 'meryem.toumi1235@tarl.ma', 'toumi2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at) VALUES (
    1235, 'Meryem', 'Toumi', '2017-02-24', 'CE3', 'École TARL',
    '0697321463', 'parent.meryem1235@gmail.com', 'Samira', 'Ain Sbaâ, Rabat', '0601579228', 'Allergie aux arachides', '2020-12-27', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

-- Élève 236/600 : Fatima Alami
INSERT INTO users (id, email, password, role, is_active, failed_login_attempts, created_at, updated_at) VALUES (
    1236, 'fatima.alami1236@tarl.ma', 'alami2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at) VALUES (
    1236, 'Fatima', 'Alami', '2016-07-20', 'CE3', 'École TARL',
    '0676661790', 'parent.fatima1236@gmail.com', 'Fatima', 'Taddart, Rabat', '0652137090', 'Diabète', '2022-05-28', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

-- Élève 237/600 : Lina Toumi
INSERT INTO users (id, email, password, role, is_active, failed_login_attempts, created_at, updated_at) VALUES (
    1237, 'lina.toumi1237@tarl.ma', 'toumi2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at) VALUES (
    1237, 'Lina', 'Toumi', '2016-12-05', 'CE3', 'École TARL',
    '0607382611', 'parent.lina1237@gmail.com', 'Mohamed', 'Mhamid, Rabat', '0632450321', 'Asthme léger', '2020-07-09', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

-- Élève 238/600 : Mustapha Chakiri
INSERT INTO users (id, email, password, role, is_active, failed_login_attempts, created_at, updated_at) VALUES (
    1238, 'mustapha.chakiri1238@tarl.ma', 'chakiri2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at) VALUES (
    1238, 'Mustapha', 'Chakiri', '2016-10-18', 'CE3', 'École TARL',
    '0627474746', 'parent.mustapha1238@gmail.com', 'Ahmed', 'Hay Nahda, Rabat', '0649903429', 'Aucune', '2022-02-27', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

-- Élève 239/600 : Adam Chakiri
INSERT INTO users (id, email, password, role, is_active, failed_login_attempts, created_at, updated_at) VALUES (
    1239, 'adam.chakiri1239@tarl.ma', 'chakiri2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at) VALUES (
    1239, 'Adam', 'Chakiri', '2016-11-05', 'CE3', 'École TARL',
    '0613766864', 'parent.adam1239@gmail.com', 'Ahmed', 'Agdal, Rabat', '0639180866', 'Aucune', '2023-10-21', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

-- Élève 240/600 : Bilal Saidi
INSERT INTO users (id, email, password, role, is_active, failed_login_attempts, created_at, updated_at) VALUES (
    1240, 'bilal.saidi1240@tarl.ma', 'saidi2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at) VALUES (
    1240, 'Bilal', 'Saidi', '2016-05-21', 'CE3', 'École TARL',
    '0622589929', 'parent.bilal1240@gmail.com', 'Mohamed', 'Bourgogne, Rabat', '0647364834', 'Allergie pollen', '2021-04-03', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

-- Élève 241/600 : Fatima El Haq
INSERT INTO users (id, email, password, role, is_active, failed_login_attempts, created_at, updated_at) VALUES (
    1241, 'fatima.elhaq1241@tarl.ma', 'elhaq2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at) VALUES (
    1241, 'Fatima', 'El Haq', '2016-08-08', 'CE3', 'École TARL',
    '0672061040', 'parent.fatima1241@gmail.com', 'Fatima', 'Hay Riad, Rabat', '0635038163', 'Aucune', '2020-10-01', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

-- Élève 242/600 : Rayan Bensaid
INSERT INTO users (id, email, password, role, is_active, failed_login_attempts, created_at, updated_at) VALUES (
    1242, 'rayan.bensaid1242@tarl.ma', 'bensaid2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at) VALUES (
    1242, 'Rayan', 'Bensaid', '2016-06-14', 'CE3', 'École TARL',
    '0661256528', 'parent.rayan1242@gmail.com', 'Samira', 'Mhamid, Rabat', '0654537761', 'Aucune', '2021-04-16', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

-- Élève 243/600 : Khalid Chakiri
INSERT INTO users (id, email, password, role, is_active, failed_login_attempts, created_at, updated_at) VALUES (
    1243, 'khalid.chakiri1243@tarl.ma', 'chakiri2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at) VALUES (
    1243, 'Khalid', 'Chakiri', '2017-04-04', 'CE3', 'École TARL',
    '0693295319', 'parent.khalid1243@gmail.com', 'Ahmed', 'Mhamid, Rabat', '0624038229', 'Allergie pollen', '2023-05-24', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

-- Élève 244/600 : Nadir El Fassi
INSERT INTO users (id, email, password, role, is_active, failed_login_attempts, created_at, updated_at) VALUES (
    1244, 'nadir.elfassi1244@tarl.ma', 'elfassi2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at) VALUES (
    1244, 'Nadir', 'El Fassi', '2016-02-13', 'CE3', 'École TARL',
    '0664331175', 'parent.nadir1244@gmail.com', 'Amina', 'Hay Riad, Rabat', '0653806705', 'Allergie pollen', '2024-11-06', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

-- Élève 245/600 : Sofiane Saidi
INSERT INTO users (id, email, password, role, is_active, failed_login_attempts, created_at, updated_at) VALUES (
    1245, 'sofiane.saidi1245@tarl.ma', 'saidi2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at) VALUES (
    1245, 'Sofiane', 'Saidi', '2017-01-30', 'CE3', 'École TARL',
    '0683852092', 'parent.sofiane1245@gmail.com', 'Nora', 'Hay Riad, Rabat', '0677115004', 'Aucune', '2021-10-07', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

-- Élève 246/600 : Meryem El Haq
INSERT INTO users (id, email, password, role, is_active, failed_login_attempts, created_at, updated_at) VALUES (
    1246, 'meryem.elhaq1246@tarl.ma', 'elhaq2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at) VALUES (
    1246, 'Meryem', 'El Haq', '2017-06-06', 'CE3', 'École TARL',
    '0654386883', 'parent.meryem1246@gmail.com', 'Mohamed', 'Bourgogne, Rabat', '0622147277', 'Allergie pollen', '2020-09-17', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

-- Élève 247/600 : Hassan El Haq
INSERT INTO users (id, email, password, role, is_active, failed_login_attempts, created_at, updated_at) VALUES (
    1247, 'hassan.elhaq1247@tarl.ma', 'elhaq2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at) VALUES (
    1247, 'Hassan', 'El Haq', '2016-07-18', 'CE3', 'École TARL',
    '0690232083', 'parent.hassan1247@gmail.com', 'Nora', 'Souissi, Rabat', '0684274586', 'Aucune', '2021-07-22', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

-- Élève 248/600 : Ayoub Hakimi
INSERT INTO users (id, email, password, role, is_active, failed_login_attempts, created_at, updated_at) VALUES (
    1248, 'ayoub.hakimi1248@tarl.ma', 'hakimi2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at) VALUES (
    1248, 'Ayoub', 'Hakimi', '2016-03-25', 'CE3', 'École TARL',
    '0639459492', 'parent.ayoub1248@gmail.com', 'Khalid', 'Bourgogne, Rabat', '0607311918', 'Allergie aux arachides', '2024-05-21', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

-- Élève 249/600 : Othmane El Fassi
INSERT INTO users (id, email, password, role, is_active, failed_login_attempts, created_at, updated_at) VALUES (
    1249, 'othmane.elfassi1249@tarl.ma', 'elfassi2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at) VALUES (
    1249, 'Othmane', 'El Fassi', '2017-03-04', 'CE3', 'École TARL',
    '0653347371', 'parent.othmane1249@gmail.com', 'Fatima', 'Tamesna, Rabat', '0620758048', 'Allergie pollen', '2024-04-18', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

-- Élève 250/600 : Ghita El Haq
INSERT INTO users (id, email, password, role, is_active, failed_login_attempts, created_at, updated_at) VALUES (
    1250, 'ghita.elhaq1250@tarl.ma', 'elhaq2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at) VALUES (
    1250, 'Ghita', 'El Haq', '2016-09-18', 'CE3', 'École TARL',
    '0652243446', 'parent.ghita1250@gmail.com', 'Khalid', 'Hay Nahda, Rabat', '0618797199', 'Aucune', '2024-02-26', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

-- Élève 251/600 : Laila El Haq
INSERT INTO users (id, email, password, role, is_active, failed_login_attempts, created_at, updated_at) VALUES (
    1251, 'laila.elhaq1251@tarl.ma', 'elhaq2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at) VALUES (
    1251, 'Laila', 'El Haq', '2017-03-29', 'CE3', 'École TARL',
    '0678499713', 'parent.laila1251@gmail.com', 'Fatima', 'Mhamid, Rabat', '0604382106', 'Asthme léger', '2023-03-29', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

-- Élève 252/600 : Sofiane El Fassi
INSERT INTO users (id, email, password, role, is_active, failed_login_attempts, created_at, updated_at) VALUES (
    1252, 'sofiane.elfassi1252@tarl.ma', 'elfassi2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at) VALUES (
    1252, 'Sofiane', 'El Fassi', '2016-09-11', 'CE3', 'École TARL',
    '0664758154', 'parent.sofiane1252@gmail.com', 'Nora', 'Souissi, Rabat', '0646170923', 'Diabète', '2021-08-28', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

-- Élève 253/600 : Yacine Benzineb
INSERT INTO users (id, email, password, role, is_active, failed_login_attempts, created_at, updated_at) VALUES (
    1253, 'yacine.benzineb1253@tarl.ma', 'benzineb2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at) VALUES (
    1253, 'Yacine', 'Benzineb', '2016-08-15', 'CE3', 'École TARL',
    '0666694520', 'parent.yacine1253@gmail.com', 'Ahmed', 'Ain Sbaâ, Rabat', '0694077455', 'Diabète', '2022-04-07', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

-- Élève 254/600 : Yacine Toumi
INSERT INTO users (id, email, password, role, is_active, failed_login_attempts, created_at, updated_at) VALUES (
    1254, 'yacine.toumi1254@tarl.ma', 'toumi2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at) VALUES (
    1254, 'Yacine', 'Toumi', '2017-01-14', 'CE3', 'École TARL',
    '0635340699', 'parent.yacine1254@gmail.com', 'Mohamed', 'Hay Riad, Rabat', '0658991807', 'Asthme léger', '2020-11-27', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

-- Élève 255/600 : Ayoub Oulad
INSERT INTO users (id, email, password, role, is_active, failed_login_attempts, created_at, updated_at) VALUES (
    1255, 'ayoub.oulad1255@tarl.ma', 'oulad2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at) VALUES (
    1255, 'Ayoub', 'Oulad', '2016-12-08', 'CE3', 'École TARL',
    '0681783984', 'parent.ayoub1255@gmail.com', 'Nora', 'Mhamid, Rabat', '0629392343', 'Diabète', '2022-05-06', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

-- Élève 256/600 : Tahar Alami
INSERT INTO users (id, email, password, role, is_active, failed_login_attempts, created_at, updated_at) VALUES (
    1256, 'tahar.alami1256@tarl.ma', 'alami2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at) VALUES (
    1256, 'Tahar', 'Alami', '2017-02-20', 'CE3', 'École TARL',
    '0653846916', 'parent.tahar1256@gmail.com', 'Mohamed', 'Souissi, Rabat', '0657340382', 'Asthme léger', '2020-04-23', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

-- Élève 257/600 : Yacine Zouiten
INSERT INTO users (id, email, password, role, is_active, failed_login_attempts, created_at, updated_at) VALUES (
    1257, 'yacine.zouiten1257@tarl.ma', 'zouiten2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at) VALUES (
    1257, 'Yacine', 'Zouiten', '2016-08-14', 'CE3', 'École TARL',
    '0693923437', 'parent.yacine1257@gmail.com', 'Amina', 'Yacoub Al Mansour, Rabat', '0629857770', 'Allergie aux arachides', '2023-09-20', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

-- Élève 258/600 : Ibrahim Rais
INSERT INTO users (id, email, password, role, is_active, failed_login_attempts, created_at, updated_at) VALUES (
    1258, 'ibrahim.rais1258@tarl.ma', 'rais2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at) VALUES (
    1258, 'Ibrahim', 'Rais', '2016-08-07', 'CE3', 'École TARL',
    '0683746608', 'parent.ibrahim1258@gmail.com', 'Nora', 'Bourgogne, Rabat', '0601452085', 'Allergie aux arachides', '2022-11-20', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

-- Élève 259/600 : Anas Oulad
INSERT INTO users (id, email, password, role, is_active, failed_login_attempts, created_at, updated_at) VALUES (
    1259, 'anas.oulad1259@tarl.ma', 'oulad2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at) VALUES (
    1259, 'Anas', 'Oulad', '2017-06-04', 'CE3', 'École TARL',
    '0698203859', 'parent.anas1259@gmail.com', 'Ahmed', 'Mhamid, Rabat', '0697195042', 'Aucune', '2020-12-07', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

-- Élève 260/600 : Nora Hakimi
INSERT INTO users (id, email, password, role, is_active, failed_login_attempts, created_at, updated_at) VALUES (
    1260, 'nora.hakimi1260@tarl.ma', 'hakimi2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at) VALUES (
    1260, 'Nora', 'Hakimi', '2017-02-21', 'CE3', 'École TARL',
    '0695222307', 'parent.nora1260@gmail.com', 'Amina', 'Yacoub Al Mansour, Rabat', '0675760371', 'Asthme léger', '2023-07-29', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

-- Élève 261/600 : Ilyas Oulad
INSERT INTO users (id, email, password, role, is_active, failed_login_attempts, created_at, updated_at) VALUES (
    1261, 'ilyas.oulad1261@tarl.ma', 'oulad2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at) VALUES (
    1261, 'Ilyas', 'Oulad', '2016-07-22', 'CE3', 'École TARL',
    '0666749172', 'parent.ilyas1261@gmail.com', 'Mohamed', 'Ain Sbaâ, Rabat', '0697577215', 'Diabète', '2024-07-27', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

-- Élève 262/600 : Hind Oulad
INSERT INTO users (id, email, password, role, is_active, failed_login_attempts, created_at, updated_at) VALUES (
    1262, 'hind.oulad1262@tarl.ma', 'oulad2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at) VALUES (
    1262, 'Hind', 'Oulad', '2017-03-05', 'CE3', 'École TARL',
    '0685481102', 'parent.hind1262@gmail.com', 'Hassan', 'Souissi, Rabat', '0655871359', 'Allergie pollen', '2024-09-26', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

-- Élève 263/600 : Ismail Zouiten
INSERT INTO users (id, email, password, role, is_active, failed_login_attempts, created_at, updated_at) VALUES (
    1263, 'ismail.zouiten1263@tarl.ma', 'zouiten2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at) VALUES (
    1263, 'Ismail', 'Zouiten', '2016-04-06', 'CE3', 'École TARL',
    '0600205683', 'parent.ismail1263@gmail.com', 'Ahmed', 'Taddart, Rabat', '0649910967', 'Asthme léger', '2024-10-01', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

-- Élève 264/600 : Hassan Oulad
INSERT INTO users (id, email, password, role, is_active, failed_login_attempts, created_at, updated_at) VALUES (
    1264, 'hassan.oulad1264@tarl.ma', 'oulad2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at) VALUES (
    1264, 'Hassan', 'Oulad', '2016-03-27', 'CE3', 'École TARL',
    '0653370255', 'parent.hassan1264@gmail.com', 'Samira', 'Souissi, Rabat', '0645001718', 'Asthme léger', '2024-08-11', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

-- Élève 265/600 : Lina Hakimi
INSERT INTO users (id, email, password, role, is_active, failed_login_attempts, created_at, updated_at) VALUES (
    1265, 'lina.hakimi1265@tarl.ma', 'hakimi2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at) VALUES (
    1265, 'Lina', 'Hakimi', '2017-02-27', 'CE3', 'École TARL',
    '0691386877', 'parent.lina1265@gmail.com', 'Fatima', 'Tamesna, Rabat', '0611838164', 'Aucune', '2023-01-23', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

-- Élève 266/600 : Ilham Benzineb
INSERT INTO users (id, email, password, role, is_active, failed_login_attempts, created_at, updated_at) VALUES (
    1266, 'ilham.benzineb1266@tarl.ma', 'benzineb2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at) VALUES (
    1266, 'Ilham', 'Benzineb', '2016-08-26', 'CE3', 'École TARL',
    '0629861787', 'parent.ilham1266@gmail.com', 'Samira', 'Ain Sbaâ, Rabat', '0633411475', 'Aucune', '2022-05-26', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

-- Élève 267/600 : Nadir Oulad
INSERT INTO users (id, email, password, role, is_active, failed_login_attempts, created_at, updated_at) VALUES (
    1267, 'nadir.oulad1267@tarl.ma', 'oulad2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at) VALUES (
    1267, 'Nadir', 'Oulad', '2017-05-10', 'CE3', 'École TARL',
    '0692986429', 'parent.nadir1267@gmail.com', 'Amina', 'Mhamid, Rabat', '0612366035', 'Allergie aux arachides', '2023-06-19', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

-- Élève 268/600 : Zineb El Haq
INSERT INTO users (id, email, password, role, is_active, failed_login_attempts, created_at, updated_at) VALUES (
    1268, 'zineb.elhaq1268@tarl.ma', 'elhaq2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at) VALUES (
    1268, 'Zineb', 'El Haq', '2016-04-15', 'CE3', 'École TARL',
    '0612409260', 'parent.zineb1268@gmail.com', 'Khalid', 'Mhamid, Rabat', '0615699574', 'Diabète', '2025-02-25', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

-- Élève 269/600 : Sofia El Idrissi
INSERT INTO users (id, email, password, role, is_active, failed_login_attempts, created_at, updated_at) VALUES (
    1269, 'sofia.elidrissi1269@tarl.ma', 'elidrissi2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at) VALUES (
    1269, 'Sofia', 'El Idrissi', '2016-12-01', 'CE3', 'École TARL',
    '0690131284', 'parent.sofia1269@gmail.com', 'Khalid', 'Bourgogne, Rabat', '0627066677', 'Allergie pollen', '2023-01-05', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

-- Élève 270/600 : Bilal Zouiten
INSERT INTO users (id, email, password, role, is_active, failed_login_attempts, created_at, updated_at) VALUES (
    1270, 'bilal.zouiten1270@tarl.ma', 'zouiten2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at) VALUES (
    1270, 'Bilal', 'Zouiten', '2017-05-07', 'CE3', 'École TARL',
    '0612296241', 'parent.bilal1270@gmail.com', 'Hassan', 'Mhamid, Rabat', '0699144930', 'Asthme léger', '2023-07-23', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

-- Élève 271/600 : Ilyas Oulad
INSERT INTO users (id, email, password, role, is_active, failed_login_attempts, created_at, updated_at) VALUES (
    1271, 'ilyas.oulad1271@tarl.ma', 'oulad2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at) VALUES (
    1271, 'Ilyas', 'Oulad', '2016-02-25', 'CE3', 'École TARL',
    '0621196925', 'parent.ilyas1271@gmail.com', 'Fatima', 'Mhamid, Rabat', '0646776075', 'Diabète', '2021-09-17', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

-- Élève 272/600 : Mehdi Ramdani
INSERT INTO users (id, email, password, role, is_active, failed_login_attempts, created_at, updated_at) VALUES (
    1272, 'mehdi.ramdani1272@tarl.ma', 'ramdani2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at) VALUES (
    1272, 'Mehdi', 'Ramdani', '2016-05-22', 'CE3', 'École TARL',
    '0626912447', 'parent.mehdi1272@gmail.com', 'Samira', 'Mhamid, Rabat', '0617959674', 'Aucune', '2025-03-11', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

-- Élève 273/600 : Adam Bennani
INSERT INTO users (id, email, password, role, is_active, failed_login_attempts, created_at, updated_at) VALUES (
    1273, 'adam.bennani1273@tarl.ma', 'bennani2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at) VALUES (
    1273, 'Adam', 'Bennani', '2016-08-25', 'CE3', 'École TARL',
    '0613947463', 'parent.adam1273@gmail.com', 'Hassan', 'Souissi, Rabat', '0636079975', 'Asthme léger', '2022-12-15', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

-- Élève 274/600 : Hassan Kabbaj
INSERT INTO users (id, email, password, role, is_active, failed_login_attempts, created_at, updated_at) VALUES (
    1274, 'hassan.kabbaj1274@tarl.ma', 'kabbaj2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at) VALUES (
    1274, 'Hassan', 'Kabbaj', '2016-05-27', 'CE3', 'École TARL',
    '0664296257', 'parent.hassan1274@gmail.com', 'Amina', 'Yacoub Al Mansour, Rabat', '0669040229', 'Diabète', '2020-05-14', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

-- Élève 275/600 : Ghita Kabbaj
INSERT INTO users (id, email, password, role, is_active, failed_login_attempts, created_at, updated_at) VALUES (
    1275, 'ghita.kabbaj1275@tarl.ma', 'kabbaj2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at) VALUES (
    1275, 'Ghita', 'Kabbaj', '2016-03-28', 'CE3', 'École TARL',
    '0691901606', 'parent.ghita1275@gmail.com', 'Hassan', 'Agdal, Rabat', '0629966030', 'Allergie aux arachides', '2022-04-21', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

-- Élève 276/600 : Sofiane Alami
INSERT INTO users (id, email, password, role, is_active, failed_login_attempts, created_at, updated_at) VALUES (
    1276, 'sofiane.alami1276@tarl.ma', 'alami2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at) VALUES (
    1276, 'Sofiane', 'Alami', '2016-03-28', 'CE3', 'École TARL',
    '0698157580', 'parent.sofiane1276@gmail.com', 'Hassan', 'Hay Riad, Rabat', '0698162556', 'Aucune', '2023-10-14', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

-- Élève 277/600 : Ilyas El Fassi
INSERT INTO users (id, email, password, role, is_active, failed_login_attempts, created_at, updated_at) VALUES (
    1277, 'ilyas.elfassi1277@tarl.ma', 'elfassi2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at) VALUES (
    1277, 'Ilyas', 'El Fassi', '2016-07-05', 'CE3', 'École TARL',
    '0687317486', 'parent.ilyas1277@gmail.com', 'Nora', 'Tamesna, Rabat', '0647550553', 'Aucune', '2023-08-31', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

-- Élève 278/600 : Omar Benzineb
INSERT INTO users (id, email, password, role, is_active, failed_login_attempts, created_at, updated_at) VALUES (
    1278, 'omar.benzineb1278@tarl.ma', 'benzineb2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at) VALUES (
    1278, 'Omar', 'Benzineb', '2016-10-15', 'CE3', 'École TARL',
    '0688312709', 'parent.omar1278@gmail.com', 'Fatima', 'Bourgogne, Rabat', '0688233555', 'Aucune', '2022-01-26', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

-- Élève 279/600 : Nada Alami
INSERT INTO users (id, email, password, role, is_active, failed_login_attempts, created_at, updated_at) VALUES (
    1279, 'nada.alami1279@tarl.ma', 'alami2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at) VALUES (
    1279, 'Nada', 'Alami', '2017-05-15', 'CE3', 'École TARL',
    '0638304871', 'parent.nada1279@gmail.com', 'Nora', 'Agdal, Rabat', '0614771087', 'Aucune', '2021-08-28', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

-- Élève 280/600 : Imane Mouhoub
INSERT INTO users (id, email, password, role, is_active, failed_login_attempts, created_at, updated_at) VALUES (
    1280, 'imane.mouhoub1280@tarl.ma', 'mouhoub2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at) VALUES (
    1280, 'Imane', 'Mouhoub', '2017-01-29', 'CE3', 'École TARL',
    '0630914244', 'parent.imane1280@gmail.com', 'Khalid', 'Taddart, Rabat', '0681061442', 'Allergie aux arachides', '2024-01-06', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

-- Élève 281/600 : Fatima Chakiri
INSERT INTO users (id, email, password, role, is_active, failed_login_attempts, created_at, updated_at) VALUES (
    1281, 'fatima.chakiri1281@tarl.ma', 'chakiri2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at) VALUES (
    1281, 'Fatima', 'Chakiri', '2016-12-03', 'CE3', 'École TARL',
    '0617840821', 'parent.fatima1281@gmail.com', 'Ahmed', 'Hay Riad, Rabat', '0654463751', 'Allergie aux arachides', '2021-06-03', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

-- Élève 282/600 : Nora El Haq
INSERT INTO users (id, email, password, role, is_active, failed_login_attempts, created_at, updated_at) VALUES (
    1282, 'nora.elhaq1282@tarl.ma', 'elhaq2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at) VALUES (
    1282, 'Nora', 'El Haq', '2017-04-24', 'CE3', 'École TARL',
    '0615978684', 'parent.nora1282@gmail.com', 'Fatima', 'Bourgogne, Rabat', '0656734003', 'Allergie aux arachides', '2021-01-15', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

-- Élève 283/600 : Wafae Oulad
INSERT INTO users (id, email, password, role, is_active, failed_login_attempts, created_at, updated_at) VALUES (
    1283, 'wafae.oulad1283@tarl.ma', 'oulad2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at) VALUES (
    1283, 'Wafae', 'Oulad', '2016-06-16', 'CE3', 'École TARL',
    '0601429849', 'parent.wafae1283@gmail.com', 'Hassan', 'Mhamid, Rabat', '0661676874', 'Asthme léger', '2022-10-19', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

-- Élève 284/600 : Yacine Toumi
INSERT INTO users (id, email, password, role, is_active, failed_login_attempts, created_at, updated_at) VALUES (
    1284, 'yacine.toumi1284@tarl.ma', 'toumi2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at) VALUES (
    1284, 'Yacine', 'Toumi', '2017-01-08', 'CE3', 'École TARL',
    '0692368800', 'parent.yacine1284@gmail.com', 'Nora', 'Hay Nahda, Rabat', '0659915918', 'Asthme léger', '2020-05-07', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

-- Élève 285/600 : Ilham El Fassi
INSERT INTO users (id, email, password, role, is_active, failed_login_attempts, created_at, updated_at) VALUES (
    1285, 'ilham.elfassi1285@tarl.ma', 'elfassi2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at) VALUES (
    1285, 'Ilham', 'El Fassi', '2017-02-27', 'CE3', 'École TARL',
    '0605447237', 'parent.ilham1285@gmail.com', 'Ahmed', 'Hay Riad, Rabat', '0620031329', 'Allergie pollen', '2022-01-08', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

-- Élève 286/600 : Nora El Fassi
INSERT INTO users (id, email, password, role, is_active, failed_login_attempts, created_at, updated_at) VALUES (
    1286, 'nora.elfassi1286@tarl.ma', 'elfassi2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at) VALUES (
    1286, 'Nora', 'El Fassi', '2017-05-30', 'CE3', 'École TARL',
    '0617951388', 'parent.nora1286@gmail.com', 'Mohamed', 'Tamesna, Rabat', '0694479791', 'Asthme léger', '2022-11-17', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

-- Élève 287/600 : Laila El Haq
INSERT INTO users (id, email, password, role, is_active, failed_login_attempts, created_at, updated_at) VALUES (
    1287, 'laila.elhaq1287@tarl.ma', 'elhaq2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at) VALUES (
    1287, 'Laila', 'El Haq', '2017-05-07', 'CE3', 'École TARL',
    '0640412130', 'parent.laila1287@gmail.com', 'Amina', 'Bourgogne, Rabat', '0677070748', 'Allergie pollen', '2024-11-09', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

-- Élève 288/600 : Wafae El Haq
INSERT INTO users (id, email, password, role, is_active, failed_login_attempts, created_at, updated_at) VALUES (
    1288, 'wafae.elhaq1288@tarl.ma', 'elhaq2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at) VALUES (
    1288, 'Wafae', 'El Haq', '2016-12-28', 'CE3', 'École TARL',
    '0670273745', 'parent.wafae1288@gmail.com', 'Samira', 'Yacoub Al Mansour, Rabat', '0698776426', 'Diabète', '2020-11-18', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

-- Élève 289/600 : Ilham Benzineb
INSERT INTO users (id, email, password, role, is_active, failed_login_attempts, created_at, updated_at) VALUES (
    1289, 'ilham.benzineb1289@tarl.ma', 'benzineb2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at) VALUES (
    1289, 'Ilham', 'Benzineb', '2017-04-22', 'CE3', 'École TARL',
    '0622098989', 'parent.ilham1289@gmail.com', 'Nora', 'Mhamid, Rabat', '0614058477', 'Allergie aux arachides', '2024-12-25', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

-- Élève 290/600 : Youssef Oulad
INSERT INTO users (id, email, password, role, is_active, failed_login_attempts, created_at, updated_at) VALUES (
    1290, 'youssef.oulad1290@tarl.ma', 'oulad2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at) VALUES (
    1290, 'Youssef', 'Oulad', '2016-08-22', 'CE3', 'École TARL',
    '0685922367', 'parent.youssef1290@gmail.com', 'Hassan', 'Ain Sbaâ, Rabat', '0650956375', 'Aucune', '2022-09-04', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

-- Élève 291/600 : Amina El Fassi
INSERT INTO users (id, email, password, role, is_active, failed_login_attempts, created_at, updated_at) VALUES (
    1291, 'amina.elfassi1291@tarl.ma', 'elfassi2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at) VALUES (
    1291, 'Amina', 'El Fassi', '2017-01-17', 'CE3', 'École TARL',
    '0648570191', 'parent.amina1291@gmail.com', 'Khalid', 'Bourgogne, Rabat', '0614633159', 'Allergie aux arachides', '2025-02-20', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

-- Élève 292/600 : Youssef Rais
INSERT INTO users (id, email, password, role, is_active, failed_login_attempts, created_at, updated_at) VALUES (
    1292, 'youssef.rais1292@tarl.ma', 'rais2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at) VALUES (
    1292, 'Youssef', 'Rais', '2017-05-31', 'CE3', 'École TARL',
    '0602693701', 'parent.youssef1292@gmail.com', 'Amina', 'Taddart, Rabat', '0697778290', 'Aucune', '2023-08-10', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

-- Élève 293/600 : Laila Haddad
INSERT INTO users (id, email, password, role, is_active, failed_login_attempts, created_at, updated_at) VALUES (
    1293, 'laila.haddad1293@tarl.ma', 'haddad2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at) VALUES (
    1293, 'Laila', 'Haddad', '2016-11-26', 'CE3', 'École TARL',
    '0627515414', 'parent.laila1293@gmail.com', 'Nora', 'Souissi, Rabat', '0693992449', 'Diabète', '2024-12-30', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

-- Élève 294/600 : Tahar Chakiri
INSERT INTO users (id, email, password, role, is_active, failed_login_attempts, created_at, updated_at) VALUES (
    1294, 'tahar.chakiri1294@tarl.ma', 'chakiri2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at) VALUES (
    1294, 'Tahar', 'Chakiri', '2017-01-10', 'CE3', 'École TARL',
    '0638906128', 'parent.tahar1294@gmail.com', 'Mohamed', 'Souissi, Rabat', '0686939612', 'Aucune', '2021-07-25', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

-- Élève 295/600 : Laila Bensaid
INSERT INTO users (id, email, password, role, is_active, failed_login_attempts, created_at, updated_at) VALUES (
    1295, 'laila.bensaid1295@tarl.ma', 'bensaid2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at) VALUES (
    1295, 'Laila', 'Bensaid', '2016-12-13', 'CE3', 'École TARL',
    '0657619368', 'parent.laila1295@gmail.com', 'Khalid', 'Agdal, Rabat', '0622459082', 'Asthme léger', '2021-07-02', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

-- Élève 296/600 : Anas Oulad
INSERT INTO users (id, email, password, role, is_active, failed_login_attempts, created_at, updated_at) VALUES (
    1296, 'anas.oulad1296@tarl.ma', 'oulad2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at) VALUES (
    1296, 'Anas', 'Oulad', '2016-05-11', 'CE3', 'École TARL',
    '0618288884', 'parent.anas1296@gmail.com', 'Ahmed', 'Ain Sbaâ, Rabat', '0636745031', 'Allergie pollen', '2023-07-09', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

-- Élève 297/600 : Imane Rais
INSERT INTO users (id, email, password, role, is_active, failed_login_attempts, created_at, updated_at) VALUES (
    1297, 'imane.rais1297@tarl.ma', 'rais2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at) VALUES (
    1297, 'Imane', 'Rais', '2016-05-24', 'CE3', 'École TARL',
    '0603430867', 'parent.imane1297@gmail.com', 'Hassan', 'Souissi, Rabat', '0635849186', 'Asthme léger', '2020-06-02', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

-- Élève 298/600 : Bilal Benzineb
INSERT INTO users (id, email, password, role, is_active, failed_login_attempts, created_at, updated_at) VALUES (
    1298, 'bilal.benzineb1298@tarl.ma', 'benzineb2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at) VALUES (
    1298, 'Bilal', 'Benzineb', '2017-01-16', 'CE3', 'École TARL',
    '0615699994', 'parent.bilal1298@gmail.com', 'Ahmed', 'Taddart, Rabat', '0649532040', 'Allergie aux arachides', '2021-08-19', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

-- Élève 299/600 : Othmane El Fassi
INSERT INTO users (id, email, password, role, is_active, failed_login_attempts, created_at, updated_at) VALUES (
    1299, 'othmane.elfassi1299@tarl.ma', 'elfassi2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at) VALUES (
    1299, 'Othmane', 'El Fassi', '2017-03-22', 'CE3', 'École TARL',
    '0624213432', 'parent.othmane1299@gmail.com', 'Khalid', 'Hay Nahda, Rabat', '0611536188', 'Allergie pollen', '2022-10-28', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

-- Élève 300/600 : Meryem Benzineb
INSERT INTO users (id, email, password, role, is_active, failed_login_attempts, created_at, updated_at) VALUES (
    1300, 'meryem.benzineb1300@tarl.ma', 'benzineb2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at) VALUES (
    1300, 'Meryem', 'Benzineb', '2017-03-29', 'CE3', 'École TARL',
    '0667589653', 'parent.meryem1300@gmail.com', 'Hassan', 'Bourgogne, Rabat', '0609988611', 'Allergie aux arachides', '2023-06-04', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);


-- ======================================
-- NIVEAU CE4 (100 élèves)
-- ======================================

-- Élève 301/600 : Othmane Ramdani
INSERT INTO users (id, email, password, role, is_active, failed_login_attempts, created_at, updated_at) VALUES (
    1301, 'othmane.ramdani1301@tarl.ma', 'ramdani2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at) VALUES (
    1301, 'Othmane', 'Ramdani', '2016-03-22', 'CE4', 'École TARL',
    '0641624502', 'parent.othmane1301@gmail.com', 'Mohamed', 'Souissi, Rabat', '0687807614', 'Allergie aux arachides', '2021-07-07', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

-- Élève 302/600 : Fatima El Haq
INSERT INTO users (id, email, password, role, is_active, failed_login_attempts, created_at, updated_at) VALUES (
    1302, 'fatima.elhaq1302@tarl.ma', 'elhaq2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at) VALUES (
    1302, 'Fatima', 'El Haq', '2016-04-28', 'CE4', 'École TARL',
    '0649428130', 'parent.fatima1302@gmail.com', 'Fatima', 'Hay Riad, Rabat', '0656145706', 'Asthme léger', '2021-05-21', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

-- Élève 303/600 : Nora Boukili
INSERT INTO users (id, email, password, role, is_active, failed_login_attempts, created_at, updated_at) VALUES (
    1303, 'nora.boukili1303@tarl.ma', 'boukili2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at) VALUES (
    1303, 'Nora', 'Boukili', '2015-09-02', 'CE4', 'École TARL',
    '0666977433', 'parent.nora1303@gmail.com', 'Nora', 'Taddart, Rabat', '0688342519', 'Diabète', '2022-06-20', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

-- Élève 304/600 : Lina Faqihi
INSERT INTO users (id, email, password, role, is_active, failed_login_attempts, created_at, updated_at) VALUES (
    1304, 'lina.faqihi1304@tarl.ma', 'faqihi2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at) VALUES (
    1304, 'Lina', 'Faqihi', '2015-11-03', 'CE4', 'École TARL',
    '0669170096', 'parent.lina1304@gmail.com', 'Nora', 'Yacoub Al Mansour, Rabat', '0615341625', 'Diabète', '2022-11-16', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

-- Élève 305/600 : Ghita Kabbaj
INSERT INTO users (id, email, password, role, is_active, failed_login_attempts, created_at, updated_at) VALUES (
    1305, 'ghita.kabbaj1305@tarl.ma', 'kabbaj2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at) VALUES (
    1305, 'Ghita', 'Kabbaj', '2015-04-20', 'CE4', 'École TARL',
    '0697781927', 'parent.ghita1305@gmail.com', 'Fatima', 'Hay Nahda, Rabat', '0667075538', 'Asthme léger', '2023-11-29', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

-- Élève 306/600 : Amina Faqihi
INSERT INTO users (id, email, password, role, is_active, failed_login_attempts, created_at, updated_at) VALUES (
    1306, 'amina.faqihi1306@tarl.ma', 'faqihi2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at) VALUES (
    1306, 'Amina', 'Faqihi', '2015-03-27', 'CE4', 'École TARL',
    '0687833429', 'parent.amina1306@gmail.com', 'Hassan', 'Yacoub Al Mansour, Rabat', '0633250781', 'Allergie pollen', '2022-11-29', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

-- Élève 307/600 : Sara Toumi
INSERT INTO users (id, email, password, role, is_active, failed_login_attempts, created_at, updated_at) VALUES (
    1307, 'sara.toumi1307@tarl.ma', 'toumi2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at) VALUES (
    1307, 'Sara', 'Toumi', '2016-02-15', 'CE4', 'École TARL',
    '0646206678', 'parent.sara1307@gmail.com', 'Nora', 'Yacoub Al Mansour, Rabat', '0609331117', 'Asthme léger', '2024-08-06', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

-- Élève 308/600 : Ilyas Bensaid
INSERT INTO users (id, email, password, role, is_active, failed_login_attempts, created_at, updated_at) VALUES (
    1308, 'ilyas.bensaid1308@tarl.ma', 'bensaid2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at) VALUES (
    1308, 'Ilyas', 'Bensaid', '2015-12-15', 'CE4', 'École TARL',
    '0684778460', 'parent.ilyas1308@gmail.com', 'Mohamed', 'Tamesna, Rabat', '0672930820', 'Diabète', '2025-02-16', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

-- Élève 309/600 : Nadir Alami
INSERT INTO users (id, email, password, role, is_active, failed_login_attempts, created_at, updated_at) VALUES (
    1309, 'nadir.alami1309@tarl.ma', 'alami2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at) VALUES (
    1309, 'Nadir', 'Alami', '2016-03-18', 'CE4', 'École TARL',
    '0653386085', 'parent.nadir1309@gmail.com', 'Fatima', 'Hay Nahda, Rabat', '0673608440', 'Asthme léger', '2021-12-26', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

-- Élève 310/600 : Bilal Bensaid
INSERT INTO users (id, email, password, role, is_active, failed_login_attempts, created_at, updated_at) VALUES (
    1310, 'bilal.bensaid1310@tarl.ma', 'bensaid2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at) VALUES (
    1310, 'Bilal', 'Bensaid', '2016-04-17', 'CE4', 'École TARL',
    '0699324281', 'parent.bilal1310@gmail.com', 'Fatima', 'Hay Nahda, Rabat', '0647416436', 'Allergie aux arachides', '2023-06-13', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

-- Élève 311/600 : Sofia Mouhoub
INSERT INTO users (id, email, password, role, is_active, failed_login_attempts, created_at, updated_at) VALUES (
    1311, 'sofia.mouhoub1311@tarl.ma', 'mouhoub2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at) VALUES (
    1311, 'Sofia', 'Mouhoub', '2015-04-29', 'CE4', 'École TARL',
    '0685498170', 'parent.sofia1311@gmail.com', 'Samira', 'Ain Sbaâ, Rabat', '0638581020', 'Allergie pollen', '2021-11-14', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

-- Élève 312/600 : Tahar Saidi
INSERT INTO users (id, email, password, role, is_active, failed_login_attempts, created_at, updated_at) VALUES (
    1312, 'tahar.saidi1312@tarl.ma', 'saidi2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at) VALUES (
    1312, 'Tahar', 'Saidi', '2015-05-23', 'CE4', 'École TARL',
    '0691534741', 'parent.tahar1312@gmail.com', 'Mohamed', 'Mhamid, Rabat', '0631970597', 'Allergie aux arachides', '2024-08-24', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

-- Élève 313/600 : Fatima Saidi
INSERT INTO users (id, email, password, role, is_active, failed_login_attempts, created_at, updated_at) VALUES (
    1313, 'fatima.saidi1313@tarl.ma', 'saidi2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at) VALUES (
    1313, 'Fatima', 'Saidi', '2016-05-14', 'CE4', 'École TARL',
    '0615341846', 'parent.fatima1313@gmail.com', 'Ahmed', 'Agdal, Rabat', '0620900532', 'Diabète', '2024-11-10', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

-- Élève 314/600 : Tahar Rais
INSERT INTO users (id, email, password, role, is_active, failed_login_attempts, created_at, updated_at) VALUES (
    1314, 'tahar.rais1314@tarl.ma', 'rais2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at) VALUES (
    1314, 'Tahar', 'Rais', '2016-02-13', 'CE4', 'École TARL',
    '0607826456', 'parent.tahar1314@gmail.com', 'Ahmed', 'Agdal, Rabat', '0656561152', 'Allergie aux arachides', '2023-03-20', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

-- Élève 315/600 : Rania Chakiri
INSERT INTO users (id, email, password, role, is_active, failed_login_attempts, created_at, updated_at) VALUES (
    1315, 'rania.chakiri1315@tarl.ma', 'chakiri2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at) VALUES (
    1315, 'Rania', 'Chakiri', '2015-10-06', 'CE4', 'École TARL',
    '0696511389', 'parent.rania1315@gmail.com', 'Amina', 'Souissi, Rabat', '0679995523', 'Asthme léger', '2021-08-24', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

-- Élève 316/600 : Mehdi Bennani
INSERT INTO users (id, email, password, role, is_active, failed_login_attempts, created_at, updated_at) VALUES (
    1316, 'mehdi.bennani1316@tarl.ma', 'bennani2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at) VALUES (
    1316, 'Mehdi', 'Bennani', '2015-09-28', 'CE4', 'École TARL',
    '0601948311', 'parent.mehdi1316@gmail.com', 'Fatima', 'Taddart, Rabat', '0616226292', 'Diabète', '2021-01-15', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

-- Élève 317/600 : Amina Hakimi
INSERT INTO users (id, email, password, role, is_active, failed_login_attempts, created_at, updated_at) VALUES (
    1317, 'amina.hakimi1317@tarl.ma', 'hakimi2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at) VALUES (
    1317, 'Amina', 'Hakimi', '2015-05-21', 'CE4', 'École TARL',
    '0656584285', 'parent.amina1317@gmail.com', 'Hassan', 'Mhamid, Rabat', '0638875883', 'Allergie pollen', '2021-07-30', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

-- Élève 318/600 : Ibrahim Mouhoub
INSERT INTO users (id, email, password, role, is_active, failed_login_attempts, created_at, updated_at) VALUES (
    1318, 'ibrahim.mouhoub1318@tarl.ma', 'mouhoub2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at) VALUES (
    1318, 'Ibrahim', 'Mouhoub', '2015-02-13', 'CE4', 'École TARL',
    '0601356775', 'parent.ibrahim1318@gmail.com', 'Samira', 'Hay Riad, Rabat', '0699331392', 'Diabète', '2025-01-13', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

-- Élève 319/600 : Zineb Benzineb
INSERT INTO users (id, email, password, role, is_active, failed_login_attempts, created_at, updated_at) VALUES (
    1319, 'zineb.benzineb1319@tarl.ma', 'benzineb2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at) VALUES (
    1319, 'Zineb', 'Benzineb', '2015-10-16', 'CE4', 'École TARL',
    '0643511793', 'parent.zineb1319@gmail.com', 'Khalid', 'Agdal, Rabat', '0663915709', 'Allergie pollen', '2025-02-19', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

-- Élève 320/600 : Meryem Mouhoub
INSERT INTO users (id, email, password, role, is_active, failed_login_attempts, created_at, updated_at) VALUES (
    1320, 'meryem.mouhoub1320@tarl.ma', 'mouhoub2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at) VALUES (
    1320, 'Meryem', 'Mouhoub', '2015-02-20', 'CE4', 'École TARL',
    '0604954603', 'parent.meryem1320@gmail.com', 'Ahmed', 'Taddart, Rabat', '0686205030', 'Diabète', '2022-07-07', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

-- Élève 321/600 : Anas Oulad
INSERT INTO users (id, email, password, role, is_active, failed_login_attempts, created_at, updated_at) VALUES (
    1321, 'anas.oulad1321@tarl.ma', 'oulad2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at) VALUES (
    1321, 'Anas', 'Oulad', '2015-09-28', 'CE4', 'École TARL',
    '0601325135', 'parent.anas1321@gmail.com', 'Samira', 'Bourgogne, Rabat', '0675707049', 'Aucune', '2023-07-13', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

-- Élève 322/600 : Yacine Zouiten
INSERT INTO users (id, email, password, role, is_active, failed_login_attempts, created_at, updated_at) VALUES (
    1322, 'yacine.zouiten1322@tarl.ma', 'zouiten2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at) VALUES (
    1322, 'Yacine', 'Zouiten', '2016-01-24', 'CE4', 'École TARL',
    '0668286718', 'parent.yacine1322@gmail.com', 'Nora', 'Agdal, Rabat', '0604796024', 'Asthme léger', '2023-06-23', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

-- Élève 323/600 : Nora Oulad
INSERT INTO users (id, email, password, role, is_active, failed_login_attempts, created_at, updated_at) VALUES (
    1323, 'nora.oulad1323@tarl.ma', 'oulad2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at) VALUES (
    1323, 'Nora', 'Oulad', '2015-03-06', 'CE4', 'École TARL',
    '0613170947', 'parent.nora1323@gmail.com', 'Nora', 'Taddart, Rabat', '0638477574', 'Allergie aux arachides', '2023-04-14', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

-- Élève 324/600 : Hamza Mouhoub
INSERT INTO users (id, email, password, role, is_active, failed_login_attempts, created_at, updated_at) VALUES (
    1324, 'hamza.mouhoub1324@tarl.ma', 'mouhoub2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at) VALUES (
    1324, 'Hamza', 'Mouhoub', '2015-06-14', 'CE4', 'École TARL',
    '0639438852', 'parent.hamza1324@gmail.com', 'Fatima', 'Souissi, Rabat', '0606477477', 'Diabète', '2021-04-20', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

-- Élève 325/600 : Kenza Chakiri
INSERT INTO users (id, email, password, role, is_active, failed_login_attempts, created_at, updated_at) VALUES (
    1325, 'kenza.chakiri1325@tarl.ma', 'chakiri2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at) VALUES (
    1325, 'Kenza', 'Chakiri', '2015-07-07', 'CE4', 'École TARL',
    '0693508449', 'parent.kenza1325@gmail.com', 'Nora', 'Hay Riad, Rabat', '0609939735', 'Allergie pollen', '2021-03-18', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

-- Élève 326/600 : Yacine Faqihi
INSERT INTO users (id, email, password, role, is_active, failed_login_attempts, created_at, updated_at) VALUES (
    1326, 'yacine.faqihi1326@tarl.ma', 'faqihi2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at) VALUES (
    1326, 'Yacine', 'Faqihi', '2016-02-23', 'CE4', 'École TARL',
    '0647567281', 'parent.yacine1326@gmail.com', 'Hassan', 'Agdal, Rabat', '0698631833', 'Aucune', '2021-02-08', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

-- Élève 327/600 : Mustapha Hakimi
INSERT INTO users (id, email, password, role, is_active, failed_login_attempts, created_at, updated_at) VALUES (
    1327, 'mustapha.hakimi1327@tarl.ma', 'hakimi2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at) VALUES (
    1327, 'Mustapha', 'Hakimi', '2015-03-21', 'CE4', 'École TARL',
    '0623589665', 'parent.mustapha1327@gmail.com', 'Nora', 'Bourgogne, Rabat', '0677998828', 'Diabète', '2022-01-06', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

-- Élève 328/600 : Hassan Haddad
INSERT INTO users (id, email, password, role, is_active, failed_login_attempts, created_at, updated_at) VALUES (
    1328, 'hassan.haddad1328@tarl.ma', 'haddad2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at) VALUES (
    1328, 'Hassan', 'Haddad', '2015-05-03', 'CE4', 'École TARL',
    '0695553693', 'parent.hassan1328@gmail.com', 'Ahmed', 'Ain Sbaâ, Rabat', '0603091683', 'Allergie pollen', '2022-09-23', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

-- Élève 329/600 : Lina Alami
INSERT INTO users (id, email, password, role, is_active, failed_login_attempts, created_at, updated_at) VALUES (
    1329, 'lina.alami1329@tarl.ma', 'alami2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at) VALUES (
    1329, 'Lina', 'Alami', '2016-05-30', 'CE4', 'École TARL',
    '0650084471', 'parent.lina1329@gmail.com', 'Fatima', 'Mhamid, Rabat', '0624627057', 'Allergie aux arachides', '2021-02-17', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

-- Élève 330/600 : Hassan Kabbaj
INSERT INTO users (id, email, password, role, is_active, failed_login_attempts, created_at, updated_at) VALUES (
    1330, 'hassan.kabbaj1330@tarl.ma', 'kabbaj2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at) VALUES (
    1330, 'Hassan', 'Kabbaj', '2015-08-02', 'CE4', 'École TARL',
    '0633943799', 'parent.hassan1330@gmail.com', 'Nora', 'Ain Sbaâ, Rabat', '0614830775', 'Aucune', '2021-01-21', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

-- Élève 331/600 : Lina El Idrissi
INSERT INTO users (id, email, password, role, is_active, failed_login_attempts, created_at, updated_at) VALUES (
    1331, 'lina.elidrissi1331@tarl.ma', 'elidrissi2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at) VALUES (
    1331, 'Lina', 'El Idrissi', '2015-07-24', 'CE4', 'École TARL',
    '0625998835', 'parent.lina1331@gmail.com', 'Khalid', 'Hay Riad, Rabat', '0662651266', 'Asthme léger', '2024-08-14', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

-- Élève 332/600 : Salma Hakimi
INSERT INTO users (id, email, password, role, is_active, failed_login_attempts, created_at, updated_at) VALUES (
    1332, 'salma.hakimi1332@tarl.ma', 'hakimi2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at) VALUES (
    1332, 'Salma', 'Hakimi', '2016-05-18', 'CE4', 'École TARL',
    '0602677537', 'parent.salma1332@gmail.com', 'Nora', 'Ain Sbaâ, Rabat', '0608446143', 'Allergie pollen', '2024-09-20', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

-- Élève 333/600 : Fatima Bensaid
INSERT INTO users (id, email, password, role, is_active, failed_login_attempts, created_at, updated_at) VALUES (
    1333, 'fatima.bensaid1333@tarl.ma', 'bensaid2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at) VALUES (
    1333, 'Fatima', 'Bensaid', '2015-12-05', 'CE4', 'École TARL',
    '0635424158', 'parent.fatima1333@gmail.com', 'Hassan', 'Tamesna, Rabat', '0631884557', 'Asthme léger', '2020-08-08', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

-- Élève 334/600 : Aya Hakimi
INSERT INTO users (id, email, password, role, is_active, failed_login_attempts, created_at, updated_at) VALUES (
    1334, 'aya.hakimi1334@tarl.ma', 'hakimi2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at) VALUES (
    1334, 'Aya', 'Hakimi', '2015-09-12', 'CE4', 'École TARL',
    '0600979487', 'parent.aya1334@gmail.com', 'Khalid', 'Tamesna, Rabat', '0696261993', 'Allergie pollen', '2022-01-18', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

-- Élève 335/600 : Aya Faqihi
INSERT INTO users (id, email, password, role, is_active, failed_login_attempts, created_at, updated_at) VALUES (
    1335, 'aya.faqihi1335@tarl.ma', 'faqihi2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at) VALUES (
    1335, 'Aya', 'Faqihi', '2015-07-16', 'CE4', 'École TARL',
    '0604647959', 'parent.aya1335@gmail.com', 'Amina', 'Souissi, Rabat', '0647324934', 'Aucune', '2020-10-29', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

-- Élève 336/600 : Adam El Idrissi
INSERT INTO users (id, email, password, role, is_active, failed_login_attempts, created_at, updated_at) VALUES (
    1336, 'adam.elidrissi1336@tarl.ma', 'elidrissi2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at) VALUES (
    1336, 'Adam', 'El Idrissi', '2016-04-26', 'CE4', 'École TARL',
    '0697743502', 'parent.adam1336@gmail.com', 'Ahmed', 'Hay Nahda, Rabat', '0694644914', 'Allergie pollen', '2021-09-29', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

-- Élève 337/600 : Sara Toumi
INSERT INTO users (id, email, password, role, is_active, failed_login_attempts, created_at, updated_at) VALUES (
    1337, 'sara.toumi1337@tarl.ma', 'toumi2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at) VALUES (
    1337, 'Sara', 'Toumi', '2015-12-04', 'CE4', 'École TARL',
    '0660579804', 'parent.sara1337@gmail.com', 'Fatima', 'Bourgogne, Rabat', '0655441913', 'Allergie aux arachides', '2022-11-14', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

-- Élève 338/600 : Nadir Bennani
INSERT INTO users (id, email, password, role, is_active, failed_login_attempts, created_at, updated_at) VALUES (
    1338, 'nadir.bennani1338@tarl.ma', 'bennani2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at) VALUES (
    1338, 'Nadir', 'Bennani', '2015-04-25', 'CE4', 'École TARL',
    '0662364285', 'parent.nadir1338@gmail.com', 'Ahmed', 'Taddart, Rabat', '0631356738', 'Allergie aux arachides', '2024-05-13', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

-- Élève 339/600 : Lina Bensaid
INSERT INTO users (id, email, password, role, is_active, failed_login_attempts, created_at, updated_at) VALUES (
    1339, 'lina.bensaid1339@tarl.ma', 'bensaid2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at) VALUES (
    1339, 'Lina', 'Bensaid', '2015-09-04', 'CE4', 'École TARL',
    '0604214133', 'parent.lina1339@gmail.com', 'Amina', 'Hay Riad, Rabat', '0689107516', 'Asthme léger', '2022-09-08', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

-- Élève 340/600 : Tahar Bensaid
INSERT INTO users (id, email, password, role, is_active, failed_login_attempts, created_at, updated_at) VALUES (
    1340, 'tahar.bensaid1340@tarl.ma', 'bensaid2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at) VALUES (
    1340, 'Tahar', 'Bensaid', '2015-09-23', 'CE4', 'École TARL',
    '0677774876', 'parent.tahar1340@gmail.com', 'Nora', 'Mhamid, Rabat', '0612983798', 'Allergie aux arachides', '2020-05-06', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

-- Élève 341/600 : Ilham Bennani
INSERT INTO users (id, email, password, role, is_active, failed_login_attempts, created_at, updated_at) VALUES (
    1341, 'ilham.bennani1341@tarl.ma', 'bennani2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at) VALUES (
    1341, 'Ilham', 'Bennani', '2016-05-09', 'CE4', 'École TARL',
    '0610086836', 'parent.ilham1341@gmail.com', 'Fatima', 'Taddart, Rabat', '0693921737', 'Aucune', '2024-05-26', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

-- Élève 342/600 : Rayan Ramdani
INSERT INTO users (id, email, password, role, is_active, failed_login_attempts, created_at, updated_at) VALUES (
    1342, 'rayan.ramdani1342@tarl.ma', 'ramdani2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at) VALUES (
    1342, 'Rayan', 'Ramdani', '2016-02-11', 'CE4', 'École TARL',
    '0676937070', 'parent.rayan1342@gmail.com', 'Hassan', 'Taddart, Rabat', '0607550058', 'Allergie aux arachides', '2021-10-27', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

-- Élève 343/600 : Ghita Rais
INSERT INTO users (id, email, password, role, is_active, failed_login_attempts, created_at, updated_at) VALUES (
    1343, 'ghita.rais1343@tarl.ma', 'rais2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at) VALUES (
    1343, 'Ghita', 'Rais', '2016-01-05', 'CE4', 'École TARL',
    '0612086398', 'parent.ghita1343@gmail.com', 'Nora', 'Yacoub Al Mansour, Rabat', '0628811670', 'Allergie aux arachides', '2021-02-08', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

-- Élève 344/600 : Hind Chakiri
INSERT INTO users (id, email, password, role, is_active, failed_login_attempts, created_at, updated_at) VALUES (
    1344, 'hind.chakiri1344@tarl.ma', 'chakiri2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at) VALUES (
    1344, 'Hind', 'Chakiri', '2015-07-14', 'CE4', 'École TARL',
    '0632433812', 'parent.hind1344@gmail.com', 'Nora', 'Tamesna, Rabat', '0662296888', 'Diabète', '2021-06-10', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

-- Élève 345/600 : Ghita Toumi
INSERT INTO users (id, email, password, role, is_active, failed_login_attempts, created_at, updated_at) VALUES (
    1345, 'ghita.toumi1345@tarl.ma', 'toumi2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at) VALUES (
    1345, 'Ghita', 'Toumi', '2015-03-23', 'CE4', 'École TARL',
    '0661924146', 'parent.ghita1345@gmail.com', 'Ahmed', 'Hay Nahda, Rabat', '0604380173', 'Aucune', '2021-11-02', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

-- Élève 346/600 : Aya Mouhoub
INSERT INTO users (id, email, password, role, is_active, failed_login_attempts, created_at, updated_at) VALUES (
    1346, 'aya.mouhoub1346@tarl.ma', 'mouhoub2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at) VALUES (
    1346, 'Aya', 'Mouhoub', '2015-04-18', 'CE4', 'École TARL',
    '0697887441', 'parent.aya1346@gmail.com', 'Fatima', 'Souissi, Rabat', '0656761045', 'Aucune', '2022-02-22', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

-- Élève 347/600 : Kenza Chakiri
INSERT INTO users (id, email, password, role, is_active, failed_login_attempts, created_at, updated_at) VALUES (
    1347, 'kenza.chakiri1347@tarl.ma', 'chakiri2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at) VALUES (
    1347, 'Kenza', 'Chakiri', '2015-10-04', 'CE4', 'École TARL',
    '0666620772', 'parent.kenza1347@gmail.com', 'Fatima', 'Mhamid, Rabat', '0613754515', 'Diabète', '2023-01-01', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

-- Élève 348/600 : Sofia Haddad
INSERT INTO users (id, email, password, role, is_active, failed_login_attempts, created_at, updated_at) VALUES (
    1348, 'sofia.haddad1348@tarl.ma', 'haddad2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at) VALUES (
    1348, 'Sofia', 'Haddad', '2015-04-25', 'CE4', 'École TARL',
    '0697777128', 'parent.sofia1348@gmail.com', 'Fatima', 'Tamesna, Rabat', '0621000270', 'Diabète', '2024-01-01', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

-- Élève 349/600 : Wafae Boukili
INSERT INTO users (id, email, password, role, is_active, failed_login_attempts, created_at, updated_at) VALUES (
    1349, 'wafae.boukili1349@tarl.ma', 'boukili2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at) VALUES (
    1349, 'Wafae', 'Boukili', '2016-01-10', 'CE4', 'École TARL',
    '0698589919', 'parent.wafae1349@gmail.com', 'Nora', 'Agdal, Rabat', '0614087788', 'Diabète', '2025-03-16', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

-- Élève 350/600 : Nora Bensaid
INSERT INTO users (id, email, password, role, is_active, failed_login_attempts, created_at, updated_at) VALUES (
    1350, 'nora.bensaid1350@tarl.ma', 'bensaid2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at) VALUES (
    1350, 'Nora', 'Bensaid', '2015-08-27', 'CE4', 'École TARL',
    '0661100805', 'parent.nora1350@gmail.com', 'Fatima', 'Hay Riad, Rabat', '0632817558', 'Aucune', '2021-06-21', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

-- Élève 351/600 : Zineb Faqihi
INSERT INTO users (id, email, password, role, is_active, failed_login_attempts, created_at, updated_at) VALUES (
    1351, 'zineb.faqihi1351@tarl.ma', 'faqihi2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at) VALUES (
    1351, 'Zineb', 'Faqihi', '2016-03-18', 'CE4', 'École TARL',
    '0603820550', 'parent.zineb1351@gmail.com', 'Samira', 'Yacoub Al Mansour, Rabat', '0665891259', 'Allergie pollen', '2023-10-04', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

-- Élève 352/600 : Lina Bensaid
INSERT INTO users (id, email, password, role, is_active, failed_login_attempts, created_at, updated_at) VALUES (
    1352, 'lina.bensaid1352@tarl.ma', 'bensaid2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at) VALUES (
    1352, 'Lina', 'Bensaid', '2015-03-29', 'CE4', 'École TARL',
    '0671458923', 'parent.lina1352@gmail.com', 'Mohamed', 'Taddart, Rabat', '0669541774', 'Aucune', '2020-09-07', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

-- Élève 353/600 : Sofia Bennani
INSERT INTO users (id, email, password, role, is_active, failed_login_attempts, created_at, updated_at) VALUES (
    1353, 'sofia.bennani1353@tarl.ma', 'bennani2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at) VALUES (
    1353, 'Sofia', 'Bennani', '2015-07-11', 'CE4', 'École TARL',
    '0625995844', 'parent.sofia1353@gmail.com', 'Hassan', 'Bourgogne, Rabat', '0636573113', 'Allergie aux arachides', '2024-12-01', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

-- Élève 354/600 : Rania Faqihi
INSERT INTO users (id, email, password, role, is_active, failed_login_attempts, created_at, updated_at) VALUES (
    1354, 'rania.faqihi1354@tarl.ma', 'faqihi2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at) VALUES (
    1354, 'Rania', 'Faqihi', '2016-05-03', 'CE4', 'École TARL',
    '0691034512', 'parent.rania1354@gmail.com', 'Mohamed', 'Souissi, Rabat', '0666922902', 'Allergie pollen', '2020-12-31', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

-- Élève 355/600 : Ilyas Chakiri
INSERT INTO users (id, email, password, role, is_active, failed_login_attempts, created_at, updated_at) VALUES (
    1355, 'ilyas.chakiri1355@tarl.ma', 'chakiri2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at) VALUES (
    1355, 'Ilyas', 'Chakiri', '2015-06-04', 'CE4', 'École TARL',
    '0692079780', 'parent.ilyas1355@gmail.com', 'Mohamed', 'Taddart, Rabat', '0680817932', 'Allergie aux arachides', '2021-03-30', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

-- Élève 356/600 : Mustapha Toumi
INSERT INTO users (id, email, password, role, is_active, failed_login_attempts, created_at, updated_at) VALUES (
    1356, 'mustapha.toumi1356@tarl.ma', 'toumi2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at) VALUES (
    1356, 'Mustapha', 'Toumi', '2015-07-07', 'CE4', 'École TARL',
    '0688586849', 'parent.mustapha1356@gmail.com', 'Nora', 'Souissi, Rabat', '0607871021', 'Allergie pollen', '2023-01-16', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

-- Élève 357/600 : Sofia Saidi
INSERT INTO users (id, email, password, role, is_active, failed_login_attempts, created_at, updated_at) VALUES (
    1357, 'sofia.saidi1357@tarl.ma', 'saidi2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at) VALUES (
    1357, 'Sofia', 'Saidi', '2015-02-26', 'CE4', 'École TARL',
    '0620214079', 'parent.sofia1357@gmail.com', 'Nora', 'Bourgogne, Rabat', '0653210330', 'Asthme léger', '2021-09-22', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

-- Élève 358/600 : Imane Faqihi
INSERT INTO users (id, email, password, role, is_active, failed_login_attempts, created_at, updated_at) VALUES (
    1358, 'imane.faqihi1358@tarl.ma', 'faqihi2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at) VALUES (
    1358, 'Imane', 'Faqihi', '2015-02-18', 'CE4', 'École TARL',
    '0645106495', 'parent.imane1358@gmail.com', 'Fatima', 'Souissi, Rabat', '0626350641', 'Diabète', '2023-10-09', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

-- Élève 359/600 : Salma Bennani
INSERT INTO users (id, email, password, role, is_active, failed_login_attempts, created_at, updated_at) VALUES (
    1359, 'salma.bennani1359@tarl.ma', 'bennani2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at) VALUES (
    1359, 'Salma', 'Bennani', '2015-06-27', 'CE4', 'École TARL',
    '0621616735', 'parent.salma1359@gmail.com', 'Fatima', 'Ain Sbaâ, Rabat', '0640619369', 'Allergie aux arachides', '2022-06-06', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

-- Élève 360/600 : Meryem El Idrissi
INSERT INTO users (id, email, password, role, is_active, failed_login_attempts, created_at, updated_at) VALUES (
    1360, 'meryem.elidrissi1360@tarl.ma', 'elidrissi2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at) VALUES (
    1360, 'Meryem', 'El Idrissi', '2015-11-21', 'CE4', 'École TARL',
    '0686006073', 'parent.meryem1360@gmail.com', 'Ahmed', 'Ain Sbaâ, Rabat', '0635130264', 'Allergie aux arachides', '2020-08-06', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

-- Élève 361/600 : Hamza Toumi
INSERT INTO users (id, email, password, role, is_active, failed_login_attempts, created_at, updated_at) VALUES (
    1361, 'hamza.toumi1361@tarl.ma', 'toumi2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at) VALUES (
    1361, 'Hamza', 'Toumi', '2015-09-20', 'CE4', 'École TARL',
    '0610964013', 'parent.hamza1361@gmail.com', 'Nora', 'Agdal, Rabat', '0670272756', 'Allergie pollen', '2024-12-06', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

-- Élève 362/600 : Lina Faqihi
INSERT INTO users (id, email, password, role, is_active, failed_login_attempts, created_at, updated_at) VALUES (
    1362, 'lina.faqihi1362@tarl.ma', 'faqihi2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at) VALUES (
    1362, 'Lina', 'Faqihi', '2016-05-23', 'CE4', 'École TARL',
    '0633988927', 'parent.lina1362@gmail.com', 'Hassan', 'Yacoub Al Mansour, Rabat', '0621067935', 'Asthme léger', '2023-03-22', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

-- Élève 363/600 : Samira Oulad
INSERT INTO users (id, email, password, role, is_active, failed_login_attempts, created_at, updated_at) VALUES (
    1363, 'samira.oulad1363@tarl.ma', 'oulad2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at) VALUES (
    1363, 'Samira', 'Oulad', '2015-06-19', 'CE4', 'École TARL',
    '0665940281', 'parent.samira1363@gmail.com', 'Khalid', 'Hay Riad, Rabat', '0611781661', 'Allergie aux arachides', '2022-06-23', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

-- Élève 364/600 : Othmane Hakimi
INSERT INTO users (id, email, password, role, is_active, failed_login_attempts, created_at, updated_at) VALUES (
    1364, 'othmane.hakimi1364@tarl.ma', 'hakimi2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at) VALUES (
    1364, 'Othmane', 'Hakimi', '2015-10-17', 'CE4', 'École TARL',
    '0615145803', 'parent.othmane1364@gmail.com', 'Mohamed', 'Agdal, Rabat', '0678660279', 'Asthme léger', '2023-02-08', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

-- Élève 365/600 : Sofia Bensaid
INSERT INTO users (id, email, password, role, is_active, failed_login_attempts, created_at, updated_at) VALUES (
    1365, 'sofia.bensaid1365@tarl.ma', 'bensaid2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at) VALUES (
    1365, 'Sofia', 'Bensaid', '2015-12-16', 'CE4', 'École TARL',
    '0666240493', 'parent.sofia1365@gmail.com', 'Mohamed', 'Tamesna, Rabat', '0614400350', 'Diabète', '2023-02-28', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

-- Élève 366/600 : Bilal Haddad
INSERT INTO users (id, email, password, role, is_active, failed_login_attempts, created_at, updated_at) VALUES (
    1366, 'bilal.haddad1366@tarl.ma', 'haddad2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at) VALUES (
    1366, 'Bilal', 'Haddad', '2016-01-28', 'CE4', 'École TARL',
    '0669043807', 'parent.bilal1366@gmail.com', 'Amina', 'Hay Nahda, Rabat', '0627814203', 'Allergie aux arachides', '2022-08-11', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

-- Élève 367/600 : Lina Oulad
INSERT INTO users (id, email, password, role, is_active, failed_login_attempts, created_at, updated_at) VALUES (
    1367, 'lina.oulad1367@tarl.ma', 'oulad2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at) VALUES (
    1367, 'Lina', 'Oulad', '2015-11-18', 'CE4', 'École TARL',
    '0653191461', 'parent.lina1367@gmail.com', 'Khalid', 'Hay Nahda, Rabat', '0697980257', 'Asthme léger', '2022-02-26', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

-- Élève 368/600 : Mustapha Rais
INSERT INTO users (id, email, password, role, is_active, failed_login_attempts, created_at, updated_at) VALUES (
    1368, 'mustapha.rais1368@tarl.ma', 'rais2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at) VALUES (
    1368, 'Mustapha', 'Rais', '2016-03-04', 'CE4', 'École TARL',
    '0696578365', 'parent.mustapha1368@gmail.com', 'Fatima', 'Hay Riad, Rabat', '0648168863', 'Aucune', '2023-02-08', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

-- Élève 369/600 : Ilham Rais
INSERT INTO users (id, email, password, role, is_active, failed_login_attempts, created_at, updated_at) VALUES (
    1369, 'ilham.rais1369@tarl.ma', 'rais2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at) VALUES (
    1369, 'Ilham', 'Rais', '2015-04-16', 'CE4', 'École TARL',
    '0640346294', 'parent.ilham1369@gmail.com', 'Nora', 'Mhamid, Rabat', '0653844681', 'Allergie aux arachides', '2022-10-24', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

-- Élève 370/600 : Fatima Toumi
INSERT INTO users (id, email, password, role, is_active, failed_login_attempts, created_at, updated_at) VALUES (
    1370, 'fatima.toumi1370@tarl.ma', 'toumi2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at) VALUES (
    1370, 'Fatima', 'Toumi', '2015-07-24', 'CE4', 'École TARL',
    '0633815326', 'parent.fatima1370@gmail.com', 'Ahmed', 'Ain Sbaâ, Rabat', '0676112157', 'Allergie aux arachides', '2024-02-27', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

-- Élève 371/600 : Lina Bensaid
INSERT INTO users (id, email, password, role, is_active, failed_login_attempts, created_at, updated_at) VALUES (
    1371, 'lina.bensaid1371@tarl.ma', 'bensaid2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at) VALUES (
    1371, 'Lina', 'Bensaid', '2015-02-13', 'CE4', 'École TARL',
    '0686134120', 'parent.lina1371@gmail.com', 'Ahmed', 'Mhamid, Rabat', '0690603661', 'Aucune', '2021-09-09', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

-- Élève 372/600 : Khalid Bensaid
INSERT INTO users (id, email, password, role, is_active, failed_login_attempts, created_at, updated_at) VALUES (
    1372, 'khalid.bensaid1372@tarl.ma', 'bensaid2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at) VALUES (
    1372, 'Khalid', 'Bensaid', '2016-03-09', 'CE4', 'École TARL',
    '0676791907', 'parent.khalid1372@gmail.com', 'Mohamed', 'Yacoub Al Mansour, Rabat', '0660965107', 'Allergie aux arachides', '2022-07-15', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

-- Élève 373/600 : Sara El Haq
INSERT INTO users (id, email, password, role, is_active, failed_login_attempts, created_at, updated_at) VALUES (
    1373, 'sara.elhaq1373@tarl.ma', 'elhaq2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at) VALUES (
    1373, 'Sara', 'El Haq', '2015-10-12', 'CE4', 'École TARL',
    '0627887318', 'parent.sara1373@gmail.com', 'Nora', 'Ain Sbaâ, Rabat', '0636029990', 'Asthme léger', '2020-08-07', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

-- Élève 374/600 : Kenza Kabbaj
INSERT INTO users (id, email, password, role, is_active, failed_login_attempts, created_at, updated_at) VALUES (
    1374, 'kenza.kabbaj1374@tarl.ma', 'kabbaj2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at) VALUES (
    1374, 'Kenza', 'Kabbaj', '2016-05-16', 'CE4', 'École TARL',
    '0640850242', 'parent.kenza1374@gmail.com', 'Ahmed', 'Taddart, Rabat', '0615461199', 'Diabète', '2021-08-15', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

-- Élève 375/600 : Omar Chakiri
INSERT INTO users (id, email, password, role, is_active, failed_login_attempts, created_at, updated_at) VALUES (
    1375, 'omar.chakiri1375@tarl.ma', 'chakiri2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at) VALUES (
    1375, 'Omar', 'Chakiri', '2016-03-05', 'CE4', 'École TARL',
    '0624455861', 'parent.omar1375@gmail.com', 'Ahmed', 'Bourgogne, Rabat', '0681979848', 'Asthme léger', '2020-08-09', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

-- Élève 376/600 : Kenza El Fassi
INSERT INTO users (id, email, password, role, is_active, failed_login_attempts, created_at, updated_at) VALUES (
    1376, 'kenza.elfassi1376@tarl.ma', 'elfassi2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at) VALUES (
    1376, 'Kenza', 'El Fassi', '2015-02-27', 'CE4', 'École TARL',
    '0673766811', 'parent.kenza1376@gmail.com', 'Mohamed', 'Taddart, Rabat', '0660999752', 'Diabète', '2022-07-12', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

-- Élève 377/600 : Zineb Rais
INSERT INTO users (id, email, password, role, is_active, failed_login_attempts, created_at, updated_at) VALUES (
    1377, 'zineb.rais1377@tarl.ma', 'rais2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at) VALUES (
    1377, 'Zineb', 'Rais', '2015-12-19', 'CE4', 'École TARL',
    '0666630105', 'parent.zineb1377@gmail.com', 'Hassan', 'Hay Nahda, Rabat', '0622147551', 'Allergie aux arachides', '2020-05-11', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

-- Élève 378/600 : Ilham Bennani
INSERT INTO users (id, email, password, role, is_active, failed_login_attempts, created_at, updated_at) VALUES (
    1378, 'ilham.bennani1378@tarl.ma', 'bennani2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at) VALUES (
    1378, 'Ilham', 'Bennani', '2015-06-23', 'CE4', 'École TARL',
    '0680373974', 'parent.ilham1378@gmail.com', 'Fatima', 'Yacoub Al Mansour, Rabat', '0626580585', 'Asthme léger', '2021-07-26', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

-- Élève 379/600 : Hind El Idrissi
INSERT INTO users (id, email, password, role, is_active, failed_login_attempts, created_at, updated_at) VALUES (
    1379, 'hind.elidrissi1379@tarl.ma', 'elidrissi2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at) VALUES (
    1379, 'Hind', 'El Idrissi', '2015-03-25', 'CE4', 'École TARL',
    '0672287557', 'parent.hind1379@gmail.com', 'Nora', 'Bourgogne, Rabat', '0612206614', 'Asthme léger', '2021-03-25', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

-- Élève 380/600 : Ibrahim Zouiten
INSERT INTO users (id, email, password, role, is_active, failed_login_attempts, created_at, updated_at) VALUES (
    1380, 'ibrahim.zouiten1380@tarl.ma', 'zouiten2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at) VALUES (
    1380, 'Ibrahim', 'Zouiten', '2015-03-24', 'CE4', 'École TARL',
    '0600415645', 'parent.ibrahim1380@gmail.com', 'Khalid', 'Taddart, Rabat', '0692290541', 'Diabète', '2020-08-15', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

-- Élève 381/600 : Laila Ramdani
INSERT INTO users (id, email, password, role, is_active, failed_login_attempts, created_at, updated_at) VALUES (
    1381, 'laila.ramdani1381@tarl.ma', 'ramdani2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at) VALUES (
    1381, 'Laila', 'Ramdani', '2015-03-16', 'CE4', 'École TARL',
    '0680384093', 'parent.laila1381@gmail.com', 'Ahmed', 'Ain Sbaâ, Rabat', '0653468836', 'Allergie aux arachides', '2022-03-30', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

-- Élève 382/600 : Meryem Toumi
INSERT INTO users (id, email, password, role, is_active, failed_login_attempts, created_at, updated_at) VALUES (
    1382, 'meryem.toumi1382@tarl.ma', 'toumi2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at) VALUES (
    1382, 'Meryem', 'Toumi', '2016-02-07', 'CE4', 'École TARL',
    '0667034127', 'parent.meryem1382@gmail.com', 'Fatima', 'Hay Riad, Rabat', '0617381638', 'Diabète', '2021-01-24', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

-- Élève 383/600 : Zineb Haddad
INSERT INTO users (id, email, password, role, is_active, failed_login_attempts, created_at, updated_at) VALUES (
    1383, 'zineb.haddad1383@tarl.ma', 'haddad2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at) VALUES (
    1383, 'Zineb', 'Haddad', '2015-05-23', 'CE4', 'École TARL',
    '0692428651', 'parent.zineb1383@gmail.com', 'Khalid', 'Taddart, Rabat', '0629942232', 'Allergie pollen', '2024-08-12', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

-- Élève 384/600 : Nadir Benzineb
INSERT INTO users (id, email, password, role, is_active, failed_login_attempts, created_at, updated_at) VALUES (
    1384, 'nadir.benzineb1384@tarl.ma', 'benzineb2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at) VALUES (
    1384, 'Nadir', 'Benzineb', '2016-02-29', 'CE4', 'École TARL',
    '0648468419', 'parent.nadir1384@gmail.com', 'Fatima', 'Taddart, Rabat', '0679267206', 'Allergie aux arachides', '2021-03-08', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

-- Élève 385/600 : Mustapha Haddad
INSERT INTO users (id, email, password, role, is_active, failed_login_attempts, created_at, updated_at) VALUES (
    1385, 'mustapha.haddad1385@tarl.ma', 'haddad2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at) VALUES (
    1385, 'Mustapha', 'Haddad', '2015-04-15', 'CE4', 'École TARL',
    '0676603390', 'parent.mustapha1385@gmail.com', 'Nora', 'Agdal, Rabat', '0643104151', 'Allergie aux arachides', '2023-10-18', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

-- Élève 386/600 : Ibrahim Bennani
INSERT INTO users (id, email, password, role, is_active, failed_login_attempts, created_at, updated_at) VALUES (
    1386, 'ibrahim.bennani1386@tarl.ma', 'bennani2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at) VALUES (
    1386, 'Ibrahim', 'Bennani', '2015-04-29', 'CE4', 'École TARL',
    '0641275297', 'parent.ibrahim1386@gmail.com', 'Ahmed', 'Ain Sbaâ, Rabat', '0697101540', 'Allergie pollen', '2021-12-17', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

-- Élève 387/600 : Amina Alami
INSERT INTO users (id, email, password, role, is_active, failed_login_attempts, created_at, updated_at) VALUES (
    1387, 'amina.alami1387@tarl.ma', 'alami2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at) VALUES (
    1387, 'Amina', 'Alami', '2015-05-16', 'CE4', 'École TARL',
    '0678915186', 'parent.amina1387@gmail.com', 'Samira', 'Mhamid, Rabat', '0655533238', 'Asthme léger', '2023-02-24', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

-- Élève 388/600 : Youssef Zouiten
INSERT INTO users (id, email, password, role, is_active, failed_login_attempts, created_at, updated_at) VALUES (
    1388, 'youssef.zouiten1388@tarl.ma', 'zouiten2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at) VALUES (
    1388, 'Youssef', 'Zouiten', '2015-09-21', 'CE4', 'École TARL',
    '0680270685', 'parent.youssef1388@gmail.com', 'Samira', 'Agdal, Rabat', '0615092874', 'Asthme léger', '2024-03-23', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

-- Élève 389/600 : Rania El Idrissi
INSERT INTO users (id, email, password, role, is_active, failed_login_attempts, created_at, updated_at) VALUES (
    1389, 'rania.elidrissi1389@tarl.ma', 'elidrissi2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at) VALUES (
    1389, 'Rania', 'El Idrissi', '2015-11-27', 'CE4', 'École TARL',
    '0657411621', 'parent.rania1389@gmail.com', 'Samira', 'Mhamid, Rabat', '0641753674', 'Allergie aux arachides', '2022-09-08', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

-- Élève 390/600 : Sofiane Bensaid
INSERT INTO users (id, email, password, role, is_active, failed_login_attempts, created_at, updated_at) VALUES (
    1390, 'sofiane.bensaid1390@tarl.ma', 'bensaid2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at) VALUES (
    1390, 'Sofiane', 'Bensaid', '2015-03-13', 'CE4', 'École TARL',
    '0667041489', 'parent.sofiane1390@gmail.com', 'Samira', 'Ain Sbaâ, Rabat', '0684843457', 'Asthme léger', '2024-08-08', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

-- Élève 391/600 : Nada Chakiri
INSERT INTO users (id, email, password, role, is_active, failed_login_attempts, created_at, updated_at) VALUES (
    1391, 'nada.chakiri1391@tarl.ma', 'chakiri2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at) VALUES (
    1391, 'Nada', 'Chakiri', '2016-02-10', 'CE4', 'École TARL',
    '0690205641', 'parent.nada1391@gmail.com', 'Samira', 'Yacoub Al Mansour, Rabat', '0687297161', 'Allergie aux arachides', '2021-11-24', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

-- Élève 392/600 : Yacine Chakiri
INSERT INTO users (id, email, password, role, is_active, failed_login_attempts, created_at, updated_at) VALUES (
    1392, 'yacine.chakiri1392@tarl.ma', 'chakiri2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at) VALUES (
    1392, 'Yacine', 'Chakiri', '2015-06-25', 'CE4', 'École TARL',
    '0627057119', 'parent.yacine1392@gmail.com', 'Samira', 'Ain Sbaâ, Rabat', '0661605690', 'Aucune', '2020-08-14', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

-- Élève 393/600 : Fatima Alami
INSERT INTO users (id, email, password, role, is_active, failed_login_attempts, created_at, updated_at) VALUES (
    1393, 'fatima.alami1393@tarl.ma', 'alami2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at) VALUES (
    1393, 'Fatima', 'Alami', '2016-02-07', 'CE4', 'École TARL',
    '0617997194', 'parent.fatima1393@gmail.com', 'Samira', 'Hay Riad, Rabat', '0645009637', 'Asthme léger', '2021-01-31', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

-- Élève 394/600 : Sofia Kabbaj
INSERT INTO users (id, email, password, role, is_active, failed_login_attempts, created_at, updated_at) VALUES (
    1394, 'sofia.kabbaj1394@tarl.ma', 'kabbaj2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at) VALUES (
    1394, 'Sofia', 'Kabbaj', '2016-05-19', 'CE4', 'École TARL',
    '0628418539', 'parent.sofia1394@gmail.com', 'Samira', 'Yacoub Al Mansour, Rabat', '0621115857', 'Asthme léger', '2023-08-08', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

-- Élève 395/600 : Yacine Kabbaj
INSERT INTO users (id, email, password, role, is_active, failed_login_attempts, created_at, updated_at) VALUES (
    1395, 'yacine.kabbaj1395@tarl.ma', 'kabbaj2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at) VALUES (
    1395, 'Yacine', 'Kabbaj', '2015-12-01', 'CE4', 'École TARL',
    '0675099061', 'parent.yacine1395@gmail.com', 'Ahmed', 'Souissi, Rabat', '0674657252', 'Diabète', '2020-08-04', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

-- Élève 396/600 : Bilal Zouiten
INSERT INTO users (id, email, password, role, is_active, failed_login_attempts, created_at, updated_at) VALUES (
    1396, 'bilal.zouiten1396@tarl.ma', 'zouiten2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at) VALUES (
    1396, 'Bilal', 'Zouiten', '2015-05-23', 'CE4', 'École TARL',
    '0677737639', 'parent.bilal1396@gmail.com', 'Mohamed', 'Hay Nahda, Rabat', '0632053600', 'Aucune', '2020-12-18', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

-- Élève 397/600 : Wafae Oulad
INSERT INTO users (id, email, password, role, is_active, failed_login_attempts, created_at, updated_at) VALUES (
    1397, 'wafae.oulad1397@tarl.ma', 'oulad2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at) VALUES (
    1397, 'Wafae', 'Oulad', '2015-02-15', 'CE4', 'École TARL',
    '0606611931', 'parent.wafae1397@gmail.com', 'Samira', 'Taddart, Rabat', '0617708298', 'Allergie pollen', '2023-03-14', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

-- Élève 398/600 : Aya Benzineb
INSERT INTO users (id, email, password, role, is_active, failed_login_attempts, created_at, updated_at) VALUES (
    1398, 'aya.benzineb1398@tarl.ma', 'benzineb2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at) VALUES (
    1398, 'Aya', 'Benzineb', '2016-04-20', 'CE4', 'École TARL',
    '0646210078', 'parent.aya1398@gmail.com', 'Nora', 'Ain Sbaâ, Rabat', '0691421076', 'Asthme léger', '2024-02-07', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

-- Élève 399/600 : Hind Bensaid
INSERT INTO users (id, email, password, role, is_active, failed_login_attempts, created_at, updated_at) VALUES (
    1399, 'hind.bensaid1399@tarl.ma', 'bensaid2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at) VALUES (
    1399, 'Hind', 'Bensaid', '2015-05-15', 'CE4', 'École TARL',
    '0625225994', 'parent.hind1399@gmail.com', 'Khalid', 'Hay Riad, Rabat', '0662828875', 'Aucune', '2022-08-16', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

-- Élève 400/600 : Amina Toumi
INSERT INTO users (id, email, password, role, is_active, failed_login_attempts, created_at, updated_at) VALUES (
    1400, 'amina.toumi1400@tarl.ma', 'toumi2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at) VALUES (
    1400, 'Amina', 'Toumi', '2015-05-13', 'CE4', 'École TARL',
    '0634625496', 'parent.amina1400@gmail.com', 'Fatima', 'Taddart, Rabat', '0693519630', 'Allergie pollen', '2020-07-04', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);


-- ======================================
-- NIVEAU CE5 (100 élèves)
-- ======================================

-- Élève 401/600 : Rayan Saidi
INSERT INTO users (id, email, password, role, is_active, failed_login_attempts, created_at, updated_at) VALUES (
    1401, 'rayan.saidi1401@tarl.ma', 'saidi2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at) VALUES (
    1401, 'Rayan', 'Saidi', '2015-02-20', 'CE5', 'École TARL',
    '0651186663', 'parent.rayan1401@gmail.com', 'Amina', 'Hay Nahda, Rabat', '0682403268', 'Allergie aux arachides', '2021-07-08', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

-- Élève 402/600 : Nada Ramdani
INSERT INTO users (id, email, password, role, is_active, failed_login_attempts, created_at, updated_at) VALUES (
    1402, 'nada.ramdani1402@tarl.ma', 'ramdani2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at) VALUES (
    1402, 'Nada', 'Ramdani', '2014-05-19', 'CE5', 'École TARL',
    '0608074356', 'parent.nada1402@gmail.com', 'Hassan', 'Bourgogne, Rabat', '0646563095', 'Aucune', '2020-06-10', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

-- Élève 403/600 : Adam El Haq
INSERT INTO users (id, email, password, role, is_active, failed_login_attempts, created_at, updated_at) VALUES (
    1403, 'adam.elhaq1403@tarl.ma', 'elhaq2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at) VALUES (
    1403, 'Adam', 'El Haq', '2014-06-27', 'CE5', 'École TARL',
    '0670093605', 'parent.adam1403@gmail.com', 'Fatima', 'Hay Riad, Rabat', '0690137166', 'Allergie aux arachides', '2020-04-18', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

-- Élève 404/600 : Anas Boukili
INSERT INTO users (id, email, password, role, is_active, failed_login_attempts, created_at, updated_at) VALUES (
    1404, 'anas.boukili1404@tarl.ma', 'boukili2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at) VALUES (
    1404, 'Anas', 'Boukili', '2014-06-02', 'CE5', 'École TARL',
    '0673027992', 'parent.anas1404@gmail.com', 'Samira', 'Yacoub Al Mansour, Rabat', '0661262978', 'Aucune', '2023-04-03', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

-- Élève 405/600 : Sofiane Bensaid
INSERT INTO users (id, email, password, role, is_active, failed_login_attempts, created_at, updated_at) VALUES (
    1405, 'sofiane.bensaid1405@tarl.ma', 'bensaid2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at) VALUES (
    1405, 'Sofiane', 'Bensaid', '2014-12-18', 'CE5', 'École TARL',
    '0633324375', 'parent.sofiane1405@gmail.com', 'Fatima', 'Tamesna, Rabat', '0607852082', 'Diabète', '2023-02-28', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

-- Élève 406/600 : Hind Faqihi
INSERT INTO users (id, email, password, role, is_active, failed_login_attempts, created_at, updated_at) VALUES (
    1406, 'hind.faqihi1406@tarl.ma', 'faqihi2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at) VALUES (
    1406, 'Hind', 'Faqihi', '2015-03-23', 'CE5', 'École TARL',
    '0604312811', 'parent.hind1406@gmail.com', 'Amina', 'Mhamid, Rabat', '0643074210', 'Allergie pollen', '2022-08-09', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

-- Élève 407/600 : Rayan El Fassi
INSERT INTO users (id, email, password, role, is_active, failed_login_attempts, created_at, updated_at) VALUES (
    1407, 'rayan.elfassi1407@tarl.ma', 'elfassi2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at) VALUES (
    1407, 'Rayan', 'El Fassi', '2015-01-22', 'CE5', 'École TARL',
    '0640857652', 'parent.rayan1407@gmail.com', 'Ahmed', 'Mhamid, Rabat', '0623933656', 'Aucune', '2021-12-18', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

-- Élève 408/600 : Fatima Zouiten
INSERT INTO users (id, email, password, role, is_active, failed_login_attempts, created_at, updated_at) VALUES (
    1408, 'fatima.zouiten1408@tarl.ma', 'zouiten2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at) VALUES (
    1408, 'Fatima', 'Zouiten', '2014-03-29', 'CE5', 'École TARL',
    '0630270732', 'parent.fatima1408@gmail.com', 'Fatima', 'Yacoub Al Mansour, Rabat', '0662418055', 'Diabète', '2023-11-18', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

-- Élève 409/600 : Mehdi El Fassi
INSERT INTO users (id, email, password, role, is_active, failed_login_attempts, created_at, updated_at) VALUES (
    1409, 'mehdi.elfassi1409@tarl.ma', 'elfassi2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at) VALUES (
    1409, 'Mehdi', 'El Fassi', '2015-03-25', 'CE5', 'École TARL',
    '0623994838', 'parent.mehdi1409@gmail.com', 'Mohamed', 'Agdal, Rabat', '0695888557', 'Asthme léger', '2025-03-21', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

-- Élève 410/600 : Anas Kabbaj
INSERT INTO users (id, email, password, role, is_active, failed_login_attempts, created_at, updated_at) VALUES (
    1410, 'anas.kabbaj1410@tarl.ma', 'kabbaj2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at) VALUES (
    1410, 'Anas', 'Kabbaj', '2015-05-16', 'CE5', 'École TARL',
    '0660884492', 'parent.anas1410@gmail.com', 'Amina', 'Agdal, Rabat', '0618106959', 'Aucune', '2022-06-29', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

-- Élève 411/600 : Ayoub Benzineb
INSERT INTO users (id, email, password, role, is_active, failed_login_attempts, created_at, updated_at) VALUES (
    1411, 'ayoub.benzineb1411@tarl.ma', 'benzineb2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at) VALUES (
    1411, 'Ayoub', 'Benzineb', '2014-07-20', 'CE5', 'École TARL',
    '0638134955', 'parent.ayoub1411@gmail.com', 'Ahmed', 'Souissi, Rabat', '0621272795', 'Allergie pollen', '2022-05-13', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

-- Élève 412/600 : Rania El Fassi
INSERT INTO users (id, email, password, role, is_active, failed_login_attempts, created_at, updated_at) VALUES (
    1412, 'rania.elfassi1412@tarl.ma', 'elfassi2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at) VALUES (
    1412, 'Rania', 'El Fassi', '2015-05-18', 'CE5', 'École TARL',
    '0664923782', 'parent.rania1412@gmail.com', 'Fatima', 'Taddart, Rabat', '0695377620', 'Allergie pollen', '2021-09-26', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

-- Élève 413/600 : Sofia Ramdani
INSERT INTO users (id, email, password, role, is_active, failed_login_attempts, created_at, updated_at) VALUES (
    1413, 'sofia.ramdani1413@tarl.ma', 'ramdani2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at) VALUES (
    1413, 'Sofia', 'Ramdani', '2014-05-08', 'CE5', 'École TARL',
    '0640379876', 'parent.sofia1413@gmail.com', 'Samira', 'Mhamid, Rabat', '0656401511', 'Allergie aux arachides', '2023-09-18', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

-- Élève 414/600 : Hamza Boukili
INSERT INTO users (id, email, password, role, is_active, failed_login_attempts, created_at, updated_at) VALUES (
    1414, 'hamza.boukili1414@tarl.ma', 'boukili2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at) VALUES (
    1414, 'Hamza', 'Boukili', '2015-06-07', 'CE5', 'École TARL',
    '0608900040', 'parent.hamza1414@gmail.com', 'Khalid', 'Hay Nahda, Rabat', '0678793656', 'Allergie pollen', '2021-07-02', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

-- Élève 415/600 : Rayan Ramdani
INSERT INTO users (id, email, password, role, is_active, failed_login_attempts, created_at, updated_at) VALUES (
    1415, 'rayan.ramdani1415@tarl.ma', 'ramdani2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at) VALUES (
    1415, 'Rayan', 'Ramdani', '2014-09-01', 'CE5', 'École TARL',
    '0622667160', 'parent.rayan1415@gmail.com', 'Khalid', 'Agdal, Rabat', '0671787135', 'Asthme léger', '2024-05-23', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

-- Élève 416/600 : Yacine Benzineb
INSERT INTO users (id, email, password, role, is_active, failed_login_attempts, created_at, updated_at) VALUES (
    1416, 'yacine.benzineb1416@tarl.ma', 'benzineb2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at) VALUES (
    1416, 'Yacine', 'Benzineb', '2014-04-01', 'CE5', 'École TARL',
    '0661330888', 'parent.yacine1416@gmail.com', 'Fatima', 'Tamesna, Rabat', '0685917470', 'Aucune', '2024-06-27', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

-- Élève 417/600 : Anas Haddad
INSERT INTO users (id, email, password, role, is_active, failed_login_attempts, created_at, updated_at) VALUES (
    1417, 'anas.haddad1417@tarl.ma', 'haddad2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at) VALUES (
    1417, 'Anas', 'Haddad', '2014-04-17', 'CE5', 'École TARL',
    '0612078352', 'parent.anas1417@gmail.com', 'Nora', 'Tamesna, Rabat', '0619126946', 'Aucune', '2022-01-19', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

-- Élève 418/600 : Rania Rais
INSERT INTO users (id, email, password, role, is_active, failed_login_attempts, created_at, updated_at) VALUES (
    1418, 'rania.rais1418@tarl.ma', 'rais2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at) VALUES (
    1418, 'Rania', 'Rais', '2014-07-26', 'CE5', 'École TARL',
    '0606279273', 'parent.rania1418@gmail.com', 'Mohamed', 'Taddart, Rabat', '0686054628', 'Asthme léger', '2022-09-10', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

-- Élève 419/600 : Youssef Zouiten
INSERT INTO users (id, email, password, role, is_active, failed_login_attempts, created_at, updated_at) VALUES (
    1419, 'youssef.zouiten1419@tarl.ma', 'zouiten2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at) VALUES (
    1419, 'Youssef', 'Zouiten', '2014-06-15', 'CE5', 'École TARL',
    '0658543529', 'parent.youssef1419@gmail.com', 'Nora', 'Agdal, Rabat', '0665568112', 'Asthme léger', '2023-03-20', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

-- Élève 420/600 : Hassan Ramdani
INSERT INTO users (id, email, password, role, is_active, failed_login_attempts, created_at, updated_at) VALUES (
    1420, 'hassan.ramdani1420@tarl.ma', 'ramdani2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at) VALUES (
    1420, 'Hassan', 'Ramdani', '2014-07-07', 'CE5', 'École TARL',
    '0625970680', 'parent.hassan1420@gmail.com', 'Amina', 'Agdal, Rabat', '0619215696', 'Diabète', '2022-04-28', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

-- Élève 421/600 : Nada Benzineb
INSERT INTO users (id, email, password, role, is_active, failed_login_attempts, created_at, updated_at) VALUES (
    1421, 'nada.benzineb1421@tarl.ma', 'benzineb2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at) VALUES (
    1421, 'Nada', 'Benzineb', '2014-07-24', 'CE5', 'École TARL',
    '0678923534', 'parent.nada1421@gmail.com', 'Amina', 'Agdal, Rabat', '0644617746', 'Allergie pollen', '2023-01-06', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

-- Élève 422/600 : Ayoub Bennani
INSERT INTO users (id, email, password, role, is_active, failed_login_attempts, created_at, updated_at) VALUES (
    1422, 'ayoub.bennani1422@tarl.ma', 'bennani2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at) VALUES (
    1422, 'Ayoub', 'Bennani', '2014-10-13', 'CE5', 'École TARL',
    '0607107722', 'parent.ayoub1422@gmail.com', 'Hassan', 'Mhamid, Rabat', '0687764026', 'Diabète', '2020-09-20', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

-- Élève 423/600 : Rayan Zouiten
INSERT INTO users (id, email, password, role, is_active, failed_login_attempts, created_at, updated_at) VALUES (
    1423, 'rayan.zouiten1423@tarl.ma', 'zouiten2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at) VALUES (
    1423, 'Rayan', 'Zouiten', '2014-02-25', 'CE5', 'École TARL',
    '0617739749', 'parent.rayan1423@gmail.com', 'Amina', 'Hay Riad, Rabat', '0639309730', 'Asthme léger', '2023-11-23', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

-- Élève 424/600 : Hassan Haddad
INSERT INTO users (id, email, password, role, is_active, failed_login_attempts, created_at, updated_at) VALUES (
    1424, 'hassan.haddad1424@tarl.ma', 'haddad2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at) VALUES (
    1424, 'Hassan', 'Haddad', '2015-01-04', 'CE5', 'École TARL',
    '0600361946', 'parent.hassan1424@gmail.com', 'Mohamed', 'Tamesna, Rabat', '0654449339', 'Aucune', '2024-03-31', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

-- Élève 425/600 : Adam El Idrissi
INSERT INTO users (id, email, password, role, is_active, failed_login_attempts, created_at, updated_at) VALUES (
    1425, 'adam.elidrissi1425@tarl.ma', 'elidrissi2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at) VALUES (
    1425, 'Adam', 'El Idrissi', '2014-10-13', 'CE5', 'École TARL',
    '0696586179', 'parent.adam1425@gmail.com', 'Ahmed', 'Bourgogne, Rabat', '0637503234', 'Asthme léger', '2023-06-17', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

-- Élève 426/600 : Zineb Benzineb
INSERT INTO users (id, email, password, role, is_active, failed_login_attempts, created_at, updated_at) VALUES (
    1426, 'zineb.benzineb1426@tarl.ma', 'benzineb2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at) VALUES (
    1426, 'Zineb', 'Benzineb', '2014-05-06', 'CE5', 'École TARL',
    '0613663751', 'parent.zineb1426@gmail.com', 'Samira', 'Tamesna, Rabat', '0637960644', 'Allergie pollen', '2023-04-18', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

-- Élève 427/600 : Samira Mouhoub
INSERT INTO users (id, email, password, role, is_active, failed_login_attempts, created_at, updated_at) VALUES (
    1427, 'samira.mouhoub1427@tarl.ma', 'mouhoub2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at) VALUES (
    1427, 'Samira', 'Mouhoub', '2014-09-14', 'CE5', 'École TARL',
    '0660403525', 'parent.samira1427@gmail.com', 'Nora', 'Hay Riad, Rabat', '0642078057', 'Asthme léger', '2022-12-04', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

-- Élève 428/600 : Yacine Alami
INSERT INTO users (id, email, password, role, is_active, failed_login_attempts, created_at, updated_at) VALUES (
    1428, 'yacine.alami1428@tarl.ma', 'alami2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at) VALUES (
    1428, 'Yacine', 'Alami', '2014-10-22', 'CE5', 'École TARL',
    '0657324333', 'parent.yacine1428@gmail.com', 'Amina', 'Yacoub Al Mansour, Rabat', '0652598102', 'Allergie pollen', '2020-06-27', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

-- Élève 429/600 : Sofia Hakimi
INSERT INTO users (id, email, password, role, is_active, failed_login_attempts, created_at, updated_at) VALUES (
    1429, 'sofia.hakimi1429@tarl.ma', 'hakimi2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at) VALUES (
    1429, 'Sofia', 'Hakimi', '2014-04-16', 'CE5', 'École TARL',
    '0621792359', 'parent.sofia1429@gmail.com', 'Khalid', 'Hay Nahda, Rabat', '0643846824', 'Asthme léger', '2022-04-01', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

-- Élève 430/600 : Nada Rais
INSERT INTO users (id, email, password, role, is_active, failed_login_attempts, created_at, updated_at) VALUES (
    1430, 'nada.rais1430@tarl.ma', 'rais2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at) VALUES (
    1430, 'Nada', 'Rais', '2015-04-19', 'CE5', 'École TARL',
    '0650391678', 'parent.nada1430@gmail.com', 'Amina', 'Tamesna, Rabat', '0660743335', 'Diabète', '2020-07-08', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

-- Élève 431/600 : Ismail Alami
INSERT INTO users (id, email, password, role, is_active, failed_login_attempts, created_at, updated_at) VALUES (
    1431, 'ismail.alami1431@tarl.ma', 'alami2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at) VALUES (
    1431, 'Ismail', 'Alami', '2014-03-17', 'CE5', 'École TARL',
    '0627715781', 'parent.ismail1431@gmail.com', 'Samira', 'Bourgogne, Rabat', '0607397130', 'Aucune', '2024-06-16', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

-- Élève 432/600 : Sofia El Idrissi
INSERT INTO users (id, email, password, role, is_active, failed_login_attempts, created_at, updated_at) VALUES (
    1432, 'sofia.elidrissi1432@tarl.ma', 'elidrissi2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at) VALUES (
    1432, 'Sofia', 'El Idrissi', '2014-02-16', 'CE5', 'École TARL',
    '0669311458', 'parent.sofia1432@gmail.com', 'Hassan', 'Bourgogne, Rabat', '0682204397', 'Asthme léger', '2023-07-04', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

-- Élève 433/600 : Ghita Bennani
INSERT INTO users (id, email, password, role, is_active, failed_login_attempts, created_at, updated_at) VALUES (
    1433, 'ghita.bennani1433@tarl.ma', 'bennani2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at) VALUES (
    1433, 'Ghita', 'Bennani', '2014-10-30', 'CE5', 'École TARL',
    '0697466303', 'parent.ghita1433@gmail.com', 'Ahmed', 'Agdal, Rabat', '0627491121', 'Diabète', '2023-01-25', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

-- Élève 434/600 : Ghita Oulad
INSERT INTO users (id, email, password, role, is_active, failed_login_attempts, created_at, updated_at) VALUES (
    1434, 'ghita.oulad1434@tarl.ma', 'oulad2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at) VALUES (
    1434, 'Ghita', 'Oulad', '2015-02-17', 'CE5', 'École TARL',
    '0624657196', 'parent.ghita1434@gmail.com', 'Amina', 'Tamesna, Rabat', '0696647625', 'Allergie pollen', '2020-06-29', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

-- Élève 435/600 : Ismail Saidi
INSERT INTO users (id, email, password, role, is_active, failed_login_attempts, created_at, updated_at) VALUES (
    1435, 'ismail.saidi1435@tarl.ma', 'saidi2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at) VALUES (
    1435, 'Ismail', 'Saidi', '2015-03-03', 'CE5', 'École TARL',
    '0602893898', 'parent.ismail1435@gmail.com', 'Nora', 'Bourgogne, Rabat', '0675709089', 'Aucune', '2020-06-30', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

-- Élève 436/600 : Kenza Haddad
INSERT INTO users (id, email, password, role, is_active, failed_login_attempts, created_at, updated_at) VALUES (
    1436, 'kenza.haddad1436@tarl.ma', 'haddad2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at) VALUES (
    1436, 'Kenza', 'Haddad', '2014-07-13', 'CE5', 'École TARL',
    '0636763776', 'parent.kenza1436@gmail.com', 'Fatima', 'Hay Riad, Rabat', '0681074743', 'Asthme léger', '2024-05-04', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

-- Élève 437/600 : Laila Bennani
INSERT INTO users (id, email, password, role, is_active, failed_login_attempts, created_at, updated_at) VALUES (
    1437, 'laila.bennani1437@tarl.ma', 'bennani2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at) VALUES (
    1437, 'Laila', 'Bennani', '2015-03-27', 'CE5', 'École TARL',
    '0609056511', 'parent.laila1437@gmail.com', 'Hassan', 'Agdal, Rabat', '0675441654', 'Allergie aux arachides', '2020-11-17', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

-- Élève 438/600 : Aya Toumi
INSERT INTO users (id, email, password, role, is_active, failed_login_attempts, created_at, updated_at) VALUES (
    1438, 'aya.toumi1438@tarl.ma', 'toumi2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at) VALUES (
    1438, 'Aya', 'Toumi', '2014-09-17', 'CE5', 'École TARL',
    '0641236443', 'parent.aya1438@gmail.com', 'Fatima', 'Yacoub Al Mansour, Rabat', '0669395624', 'Allergie pollen', '2020-04-18', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

-- Élève 439/600 : Ilham Benzineb
INSERT INTO users (id, email, password, role, is_active, failed_login_attempts, created_at, updated_at) VALUES (
    1439, 'ilham.benzineb1439@tarl.ma', 'benzineb2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at) VALUES (
    1439, 'Ilham', 'Benzineb', '2014-09-24', 'CE5', 'École TARL',
    '0682302527', 'parent.ilham1439@gmail.com', 'Fatima', 'Ain Sbaâ, Rabat', '0686058458', 'Asthme léger', '2024-12-29', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

-- Élève 440/600 : Rania Zouiten
INSERT INTO users (id, email, password, role, is_active, failed_login_attempts, created_at, updated_at) VALUES (
    1440, 'rania.zouiten1440@tarl.ma', 'zouiten2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at) VALUES (
    1440, 'Rania', 'Zouiten', '2014-07-25', 'CE5', 'École TARL',
    '0615975037', 'parent.rania1440@gmail.com', 'Hassan', 'Hay Nahda, Rabat', '0698401731', 'Asthme léger', '2022-08-13', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

-- Élève 441/600 : Ismail Boukili
INSERT INTO users (id, email, password, role, is_active, failed_login_attempts, created_at, updated_at) VALUES (
    1441, 'ismail.boukili1441@tarl.ma', 'boukili2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at) VALUES (
    1441, 'Ismail', 'Boukili', '2015-02-03', 'CE5', 'École TARL',
    '0633054665', 'parent.ismail1441@gmail.com', 'Hassan', 'Agdal, Rabat', '0637101059', 'Asthme léger', '2020-10-14', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

-- Élève 442/600 : Amina Benzineb
INSERT INTO users (id, email, password, role, is_active, failed_login_attempts, created_at, updated_at) VALUES (
    1442, 'amina.benzineb1442@tarl.ma', 'benzineb2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at) VALUES (
    1442, 'Amina', 'Benzineb', '2014-09-03', 'CE5', 'École TARL',
    '0641965279', 'parent.amina1442@gmail.com', 'Amina', 'Hay Nahda, Rabat', '0655905527', 'Diabète', '2022-03-31', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

-- Élève 443/600 : Sofia Saidi
INSERT INTO users (id, email, password, role, is_active, failed_login_attempts, created_at, updated_at) VALUES (
    1443, 'sofia.saidi1443@tarl.ma', 'saidi2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at) VALUES (
    1443, 'Sofia', 'Saidi', '2015-03-26', 'CE5', 'École TARL',
    '0603322223', 'parent.sofia1443@gmail.com', 'Hassan', 'Tamesna, Rabat', '0607132050', 'Asthme léger', '2020-10-21', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

-- Élève 444/600 : Rania Rais
INSERT INTO users (id, email, password, role, is_active, failed_login_attempts, created_at, updated_at) VALUES (
    1444, 'rania.rais1444@tarl.ma', 'rais2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at) VALUES (
    1444, 'Rania', 'Rais', '2014-11-30', 'CE5', 'École TARL',
    '0612054329', 'parent.rania1444@gmail.com', 'Mohamed', 'Hay Riad, Rabat', '0657712770', 'Allergie aux arachides', '2024-02-22', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

-- Élève 445/600 : Bilal Alami
INSERT INTO users (id, email, password, role, is_active, failed_login_attempts, created_at, updated_at) VALUES (
    1445, 'bilal.alami1445@tarl.ma', 'alami2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at) VALUES (
    1445, 'Bilal', 'Alami', '2014-07-04', 'CE5', 'École TARL',
    '0636920832', 'parent.bilal1445@gmail.com', 'Fatima', 'Hay Riad, Rabat', '0655662120', 'Asthme léger', '2021-02-22', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

-- Élève 446/600 : Hassan Rais
INSERT INTO users (id, email, password, role, is_active, failed_login_attempts, created_at, updated_at) VALUES (
    1446, 'hassan.rais1446@tarl.ma', 'rais2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at) VALUES (
    1446, 'Hassan', 'Rais', '2014-08-25', 'CE5', 'École TARL',
    '0603233910', 'parent.hassan1446@gmail.com', 'Samira', 'Hay Riad, Rabat', '0647126452', 'Diabète', '2021-07-20', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

-- Élève 447/600 : Yacine Rais
INSERT INTO users (id, email, password, role, is_active, failed_login_attempts, created_at, updated_at) VALUES (
    1447, 'yacine.rais1447@tarl.ma', 'rais2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at) VALUES (
    1447, 'Yacine', 'Rais', '2014-07-20', 'CE5', 'École TARL',
    '0629028035', 'parent.yacine1447@gmail.com', 'Fatima', 'Bourgogne, Rabat', '0657024078', 'Asthme léger', '2021-06-27', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

-- Élève 448/600 : Bilal Ramdani
INSERT INTO users (id, email, password, role, is_active, failed_login_attempts, created_at, updated_at) VALUES (
    1448, 'bilal.ramdani1448@tarl.ma', 'ramdani2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at) VALUES (
    1448, 'Bilal', 'Ramdani', '2014-12-13', 'CE5', 'École TARL',
    '0694059098', 'parent.bilal1448@gmail.com', 'Hassan', 'Hay Riad, Rabat', '0605718008', 'Diabète', '2022-04-14', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

-- Élève 449/600 : Hamza Oulad
INSERT INTO users (id, email, password, role, is_active, failed_login_attempts, created_at, updated_at) VALUES (
    1449, 'hamza.oulad1449@tarl.ma', 'oulad2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at) VALUES (
    1449, 'Hamza', 'Oulad', '2014-09-24', 'CE5', 'École TARL',
    '0669988426', 'parent.hamza1449@gmail.com', 'Nora', 'Ain Sbaâ, Rabat', '0627769830', 'Allergie aux arachides', '2023-03-05', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

-- Élève 450/600 : Aya Ramdani
INSERT INTO users (id, email, password, role, is_active, failed_login_attempts, created_at, updated_at) VALUES (
    1450, 'aya.ramdani1450@tarl.ma', 'ramdani2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at) VALUES (
    1450, 'Aya', 'Ramdani', '2014-02-20', 'CE5', 'École TARL',
    '0692841263', 'parent.aya1450@gmail.com', 'Fatima', 'Tamesna, Rabat', '0653944620', 'Diabète', '2023-11-27', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

-- Élève 451/600 : Omar Rais
INSERT INTO users (id, email, password, role, is_active, failed_login_attempts, created_at, updated_at) VALUES (
    1451, 'omar.rais1451@tarl.ma', 'rais2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at) VALUES (
    1451, 'Omar', 'Rais', '2015-01-05', 'CE5', 'École TARL',
    '0695335716', 'parent.omar1451@gmail.com', 'Khalid', 'Bourgogne, Rabat', '0686769273', 'Aucune', '2022-08-03', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

-- Élève 452/600 : Adam Oulad
INSERT INTO users (id, email, password, role, is_active, failed_login_attempts, created_at, updated_at) VALUES (
    1452, 'adam.oulad1452@tarl.ma', 'oulad2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at) VALUES (
    1452, 'Adam', 'Oulad', '2015-05-11', 'CE5', 'École TARL',
    '0634464344', 'parent.adam1452@gmail.com', 'Ahmed', 'Hay Nahda, Rabat', '0660964077', 'Allergie aux arachides', '2021-08-09', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

-- Élève 453/600 : Hind Benzineb
INSERT INTO users (id, email, password, role, is_active, failed_login_attempts, created_at, updated_at) VALUES (
    1453, 'hind.benzineb1453@tarl.ma', 'benzineb2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at) VALUES (
    1453, 'Hind', 'Benzineb', '2015-06-03', 'CE5', 'École TARL',
    '0647605786', 'parent.hind1453@gmail.com', 'Samira', 'Hay Nahda, Rabat', '0666273504', 'Diabète', '2024-08-14', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

-- Élève 454/600 : Nadir Kabbaj
INSERT INTO users (id, email, password, role, is_active, failed_login_attempts, created_at, updated_at) VALUES (
    1454, 'nadir.kabbaj1454@tarl.ma', 'kabbaj2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at) VALUES (
    1454, 'Nadir', 'Kabbaj', '2014-11-17', 'CE5', 'École TARL',
    '0647966782', 'parent.nadir1454@gmail.com', 'Khalid', 'Hay Nahda, Rabat', '0688560512', 'Aucune', '2023-11-06', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

-- Élève 455/600 : Fatima Zouiten
INSERT INTO users (id, email, password, role, is_active, failed_login_attempts, created_at, updated_at) VALUES (
    1455, 'fatima.zouiten1455@tarl.ma', 'zouiten2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at) VALUES (
    1455, 'Fatima', 'Zouiten', '2014-07-29', 'CE5', 'École TARL',
    '0657870858', 'parent.fatima1455@gmail.com', 'Hassan', 'Bourgogne, Rabat', '0611315258', 'Allergie pollen', '2024-03-05', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

-- Élève 456/600 : Meryem Chakiri
INSERT INTO users (id, email, password, role, is_active, failed_login_attempts, created_at, updated_at) VALUES (
    1456, 'meryem.chakiri1456@tarl.ma', 'chakiri2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at) VALUES (
    1456, 'Meryem', 'Chakiri', '2015-05-28', 'CE5', 'École TARL',
    '0660074883', 'parent.meryem1456@gmail.com', 'Khalid', 'Taddart, Rabat', '0609751074', 'Allergie aux arachides', '2025-02-17', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

-- Élève 457/600 : Sara Chakiri
INSERT INTO users (id, email, password, role, is_active, failed_login_attempts, created_at, updated_at) VALUES (
    1457, 'sara.chakiri1457@tarl.ma', 'chakiri2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at) VALUES (
    1457, 'Sara', 'Chakiri', '2014-02-14', 'CE5', 'École TARL',
    '0656700599', 'parent.sara1457@gmail.com', 'Khalid', 'Souissi, Rabat', '0668308666', 'Allergie pollen', '2025-03-05', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

-- Élève 458/600 : Ismail Hakimi
INSERT INTO users (id, email, password, role, is_active, failed_login_attempts, created_at, updated_at) VALUES (
    1458, 'ismail.hakimi1458@tarl.ma', 'hakimi2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at) VALUES (
    1458, 'Ismail', 'Hakimi', '2014-11-27', 'CE5', 'École TARL',
    '0631236520', 'parent.ismail1458@gmail.com', 'Amina', 'Hay Riad, Rabat', '0642087504', 'Asthme léger', '2025-01-05', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

-- Élève 459/600 : Fatima Ramdani
INSERT INTO users (id, email, password, role, is_active, failed_login_attempts, created_at, updated_at) VALUES (
    1459, 'fatima.ramdani1459@tarl.ma', 'ramdani2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at) VALUES (
    1459, 'Fatima', 'Ramdani', '2014-08-18', 'CE5', 'École TARL',
    '0688035615', 'parent.fatima1459@gmail.com', 'Fatima', 'Agdal, Rabat', '0697639389', 'Diabète', '2023-05-23', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

-- Élève 460/600 : Hamza El Haq
INSERT INTO users (id, email, password, role, is_active, failed_login_attempts, created_at, updated_at) VALUES (
    1460, 'hamza.elhaq1460@tarl.ma', 'elhaq2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at) VALUES (
    1460, 'Hamza', 'El Haq', '2014-12-30', 'CE5', 'École TARL',
    '0633768395', 'parent.hamza1460@gmail.com', 'Samira', 'Hay Nahda, Rabat', '0692980278', 'Allergie aux arachides', '2024-06-09', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

-- Élève 461/600 : Zineb Mouhoub
INSERT INTO users (id, email, password, role, is_active, failed_login_attempts, created_at, updated_at) VALUES (
    1461, 'zineb.mouhoub1461@tarl.ma', 'mouhoub2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at) VALUES (
    1461, 'Zineb', 'Mouhoub', '2015-04-03', 'CE5', 'École TARL',
    '0633879852', 'parent.zineb1461@gmail.com', 'Khalid', 'Yacoub Al Mansour, Rabat', '0607994284', 'Aucune', '2023-09-03', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

-- Élève 462/600 : Youssef Zouiten
INSERT INTO users (id, email, password, role, is_active, failed_login_attempts, created_at, updated_at) VALUES (
    1462, 'youssef.zouiten1462@tarl.ma', 'zouiten2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at) VALUES (
    1462, 'Youssef', 'Zouiten', '2014-09-11', 'CE5', 'École TARL',
    '0661317351', 'parent.youssef1462@gmail.com', 'Samira', 'Taddart, Rabat', '0629508944', 'Aucune', '2021-07-22', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

-- Élève 463/600 : Bilal Zouiten
INSERT INTO users (id, email, password, role, is_active, failed_login_attempts, created_at, updated_at) VALUES (
    1463, 'bilal.zouiten1463@tarl.ma', 'zouiten2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at) VALUES (
    1463, 'Bilal', 'Zouiten', '2014-07-20', 'CE5', 'École TARL',
    '0614634058', 'parent.bilal1463@gmail.com', 'Amina', 'Hay Riad, Rabat', '0659591270', 'Aucune', '2023-12-14', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

-- Élève 464/600 : Khalid Faqihi
INSERT INTO users (id, email, password, role, is_active, failed_login_attempts, created_at, updated_at) VALUES (
    1464, 'khalid.faqihi1464@tarl.ma', 'faqihi2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at) VALUES (
    1464, 'Khalid', 'Faqihi', '2015-01-08', 'CE5', 'École TARL',
    '0622531297', 'parent.khalid1464@gmail.com', 'Ahmed', 'Taddart, Rabat', '0640366675', 'Aucune', '2023-05-22', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

-- Élève 465/600 : Nada El Fassi
INSERT INTO users (id, email, password, role, is_active, failed_login_attempts, created_at, updated_at) VALUES (
    1465, 'nada.elfassi1465@tarl.ma', 'elfassi2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at) VALUES (
    1465, 'Nada', 'El Fassi', '2015-02-10', 'CE5', 'École TARL',
    '0611067964', 'parent.nada1465@gmail.com', 'Amina', 'Ain Sbaâ, Rabat', '0683501855', 'Allergie aux arachides', '2024-02-16', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

-- Élève 466/600 : Sofia Boukili
INSERT INTO users (id, email, password, role, is_active, failed_login_attempts, created_at, updated_at) VALUES (
    1466, 'sofia.boukili1466@tarl.ma', 'boukili2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at) VALUES (
    1466, 'Sofia', 'Boukili', '2015-05-11', 'CE5', 'École TARL',
    '0671605473', 'parent.sofia1466@gmail.com', 'Mohamed', 'Hay Nahda, Rabat', '0647507777', 'Asthme léger', '2021-04-04', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

-- Élève 467/600 : Hamza Bennani
INSERT INTO users (id, email, password, role, is_active, failed_login_attempts, created_at, updated_at) VALUES (
    1467, 'hamza.bennani1467@tarl.ma', 'bennani2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at) VALUES (
    1467, 'Hamza', 'Bennani', '2014-11-11', 'CE5', 'École TARL',
    '0661905282', 'parent.hamza1467@gmail.com', 'Samira', 'Hay Nahda, Rabat', '0697422774', 'Diabète', '2024-06-18', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

-- Élève 468/600 : Ibrahim El Haq
INSERT INTO users (id, email, password, role, is_active, failed_login_attempts, created_at, updated_at) VALUES (
    1468, 'ibrahim.elhaq1468@tarl.ma', 'elhaq2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at) VALUES (
    1468, 'Ibrahim', 'El Haq', '2015-05-01', 'CE5', 'École TARL',
    '0686852024', 'parent.ibrahim1468@gmail.com', 'Nora', 'Souissi, Rabat', '0667594164', 'Asthme léger', '2025-01-21', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

-- Élève 469/600 : Othmane Chakiri
INSERT INTO users (id, email, password, role, is_active, failed_login_attempts, created_at, updated_at) VALUES (
    1469, 'othmane.chakiri1469@tarl.ma', 'chakiri2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at) VALUES (
    1469, 'Othmane', 'Chakiri', '2015-03-18', 'CE5', 'École TARL',
    '0671138494', 'parent.othmane1469@gmail.com', 'Ahmed', 'Yacoub Al Mansour, Rabat', '0634765082', 'Allergie pollen', '2021-12-15', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

-- Élève 470/600 : Anas Zouiten
INSERT INTO users (id, email, password, role, is_active, failed_login_attempts, created_at, updated_at) VALUES (
    1470, 'anas.zouiten1470@tarl.ma', 'zouiten2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at) VALUES (
    1470, 'Anas', 'Zouiten', '2014-09-29', 'CE5', 'École TARL',
    '0687531576', 'parent.anas1470@gmail.com', 'Ahmed', 'Mhamid, Rabat', '0620269482', 'Asthme léger', '2022-09-12', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

-- Élève 471/600 : Tahar Saidi
INSERT INTO users (id, email, password, role, is_active, failed_login_attempts, created_at, updated_at) VALUES (
    1471, 'tahar.saidi1471@tarl.ma', 'saidi2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at) VALUES (
    1471, 'Tahar', 'Saidi', '2014-09-22', 'CE5', 'École TARL',
    '0614591543', 'parent.tahar1471@gmail.com', 'Khalid', 'Agdal, Rabat', '0684024195', 'Diabète', '2021-07-28', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

-- Élève 472/600 : Omar Oulad
INSERT INTO users (id, email, password, role, is_active, failed_login_attempts, created_at, updated_at) VALUES (
    1472, 'omar.oulad1472@tarl.ma', 'oulad2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at) VALUES (
    1472, 'Omar', 'Oulad', '2014-05-04', 'CE5', 'École TARL',
    '0630107546', 'parent.omar1472@gmail.com', 'Ahmed', 'Taddart, Rabat', '0664206629', 'Diabète', '2024-03-24', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

-- Élève 473/600 : Youssef El Haq
INSERT INTO users (id, email, password, role, is_active, failed_login_attempts, created_at, updated_at) VALUES (
    1473, 'youssef.elhaq1473@tarl.ma', 'elhaq2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at) VALUES (
    1473, 'Youssef', 'El Haq', '2015-02-12', 'CE5', 'École TARL',
    '0606579691', 'parent.youssef1473@gmail.com', 'Hassan', 'Hay Riad, Rabat', '0643491775', 'Allergie aux arachides', '2021-02-03', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

-- Élève 474/600 : Ghita Ramdani
INSERT INTO users (id, email, password, role, is_active, failed_login_attempts, created_at, updated_at) VALUES (
    1474, 'ghita.ramdani1474@tarl.ma', 'ramdani2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at) VALUES (
    1474, 'Ghita', 'Ramdani', '2014-06-06', 'CE5', 'École TARL',
    '0624995060', 'parent.ghita1474@gmail.com', 'Khalid', 'Souissi, Rabat', '0604473328', 'Aucune', '2025-01-20', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

-- Élève 475/600 : Wafae Bennani
INSERT INTO users (id, email, password, role, is_active, failed_login_attempts, created_at, updated_at) VALUES (
    1475, 'wafae.bennani1475@tarl.ma', 'bennani2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at) VALUES (
    1475, 'Wafae', 'Bennani', '2014-10-25', 'CE5', 'École TARL',
    '0681184219', 'parent.wafae1475@gmail.com', 'Mohamed', 'Bourgogne, Rabat', '0657262138', 'Allergie aux arachides', '2024-08-06', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

-- Élève 476/600 : Ayoub Benzineb
INSERT INTO users (id, email, password, role, is_active, failed_login_attempts, created_at, updated_at) VALUES (
    1476, 'ayoub.benzineb1476@tarl.ma', 'benzineb2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at) VALUES (
    1476, 'Ayoub', 'Benzineb', '2014-08-16', 'CE5', 'École TARL',
    '0680215953', 'parent.ayoub1476@gmail.com', 'Khalid', 'Bourgogne, Rabat', '0686093227', 'Asthme léger', '2024-12-17', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

-- Élève 477/600 : Laila Oulad
INSERT INTO users (id, email, password, role, is_active, failed_login_attempts, created_at, updated_at) VALUES (
    1477, 'laila.oulad1477@tarl.ma', 'oulad2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at) VALUES (
    1477, 'Laila', 'Oulad', '2014-05-14', 'CE5', 'École TARL',
    '0632157075', 'parent.laila1477@gmail.com', 'Hassan', 'Taddart, Rabat', '0642644772', 'Aucune', '2023-06-29', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

-- Élève 478/600 : Othmane Kabbaj
INSERT INTO users (id, email, password, role, is_active, failed_login_attempts, created_at, updated_at) VALUES (
    1478, 'othmane.kabbaj1478@tarl.ma', 'kabbaj2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at) VALUES (
    1478, 'Othmane', 'Kabbaj', '2015-01-01', 'CE5', 'École TARL',
    '0685417212', 'parent.othmane1478@gmail.com', 'Hassan', 'Yacoub Al Mansour, Rabat', '0638718078', 'Allergie aux arachides', '2023-02-03', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

-- Élève 479/600 : Nadir El Haq
INSERT INTO users (id, email, password, role, is_active, failed_login_attempts, created_at, updated_at) VALUES (
    1479, 'nadir.elhaq1479@tarl.ma', 'elhaq2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at) VALUES (
    1479, 'Nadir', 'El Haq', '2014-03-07', 'CE5', 'École TARL',
    '0662970490', 'parent.nadir1479@gmail.com', 'Hassan', 'Tamesna, Rabat', '0650473227', 'Allergie pollen', '2020-11-01', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

-- Élève 480/600 : Yacine Faqihi
INSERT INTO users (id, email, password, role, is_active, failed_login_attempts, created_at, updated_at) VALUES (
    1480, 'yacine.faqihi1480@tarl.ma', 'faqihi2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at) VALUES (
    1480, 'Yacine', 'Faqihi', '2014-08-16', 'CE5', 'École TARL',
    '0679574123', 'parent.yacine1480@gmail.com', 'Nora', 'Ain Sbaâ, Rabat', '0649933541', 'Diabète', '2020-08-08', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

-- Élève 481/600 : Anas Boukili
INSERT INTO users (id, email, password, role, is_active, failed_login_attempts, created_at, updated_at) VALUES (
    1481, 'anas.boukili1481@tarl.ma', 'boukili2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at) VALUES (
    1481, 'Anas', 'Boukili', '2015-05-27', 'CE5', 'École TARL',
    '0684460255', 'parent.anas1481@gmail.com', 'Amina', 'Agdal, Rabat', '0694063031', 'Allergie aux arachides', '2022-03-27', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

-- Élève 482/600 : Hind Boukili
INSERT INTO users (id, email, password, role, is_active, failed_login_attempts, created_at, updated_at) VALUES (
    1482, 'hind.boukili1482@tarl.ma', 'boukili2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at) VALUES (
    1482, 'Hind', 'Boukili', '2014-11-22', 'CE5', 'École TARL',
    '0683052725', 'parent.hind1482@gmail.com', 'Khalid', 'Mhamid, Rabat', '0675022248', 'Asthme léger', '2021-11-27', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

-- Élève 483/600 : Omar Chakiri
INSERT INTO users (id, email, password, role, is_active, failed_login_attempts, created_at, updated_at) VALUES (
    1483, 'omar.chakiri1483@tarl.ma', 'chakiri2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at) VALUES (
    1483, 'Omar', 'Chakiri', '2015-01-16', 'CE5', 'École TARL',
    '0610153508', 'parent.omar1483@gmail.com', 'Khalid', 'Bourgogne, Rabat', '0619247175', 'Allergie pollen', '2021-11-01', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

-- Élève 484/600 : Meryem Kabbaj
INSERT INTO users (id, email, password, role, is_active, failed_login_attempts, created_at, updated_at) VALUES (
    1484, 'meryem.kabbaj1484@tarl.ma', 'kabbaj2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at) VALUES (
    1484, 'Meryem', 'Kabbaj', '2015-03-26', 'CE5', 'École TARL',
    '0667777714', 'parent.meryem1484@gmail.com', 'Amina', 'Tamesna, Rabat', '0637554099', 'Aucune', '2024-06-08', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

-- Élève 485/600 : Imane El Haq
INSERT INTO users (id, email, password, role, is_active, failed_login_attempts, created_at, updated_at) VALUES (
    1485, 'imane.elhaq1485@tarl.ma', 'elhaq2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at) VALUES (
    1485, 'Imane', 'El Haq', '2015-05-11', 'CE5', 'École TARL',
    '0641825604', 'parent.imane1485@gmail.com', 'Amina', 'Hay Nahda, Rabat', '0612065862', 'Allergie pollen', '2023-05-14', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

-- Élève 486/600 : Bilal Oulad
INSERT INTO users (id, email, password, role, is_active, failed_login_attempts, created_at, updated_at) VALUES (
    1486, 'bilal.oulad1486@tarl.ma', 'oulad2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at) VALUES (
    1486, 'Bilal', 'Oulad', '2015-05-30', 'CE5', 'École TARL',
    '0637288603', 'parent.bilal1486@gmail.com', 'Mohamed', 'Mhamid, Rabat', '0692527200', 'Diabète', '2024-09-01', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

-- Élève 487/600 : Ilham Haddad
INSERT INTO users (id, email, password, role, is_active, failed_login_attempts, created_at, updated_at) VALUES (
    1487, 'ilham.haddad1487@tarl.ma', 'haddad2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at) VALUES (
    1487, 'Ilham', 'Haddad', '2014-09-30', 'CE5', 'École TARL',
    '0642527069', 'parent.ilham1487@gmail.com', 'Fatima', 'Ain Sbaâ, Rabat', '0686763841', 'Allergie aux arachides', '2023-08-07', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

-- Élève 488/600 : Rania Oulad
INSERT INTO users (id, email, password, role, is_active, failed_login_attempts, created_at, updated_at) VALUES (
    1488, 'rania.oulad1488@tarl.ma', 'oulad2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at) VALUES (
    1488, 'Rania', 'Oulad', '2014-02-28', 'CE5', 'École TARL',
    '0640669272', 'parent.rania1488@gmail.com', 'Nora', 'Agdal, Rabat', '0622646120', 'Allergie pollen', '2024-10-23', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

-- Élève 489/600 : Samira Benzineb
INSERT INTO users (id, email, password, role, is_active, failed_login_attempts, created_at, updated_at) VALUES (
    1489, 'samira.benzineb1489@tarl.ma', 'benzineb2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at) VALUES (
    1489, 'Samira', 'Benzineb', '2014-08-20', 'CE5', 'École TARL',
    '0603937169', 'parent.samira1489@gmail.com', 'Samira', 'Agdal, Rabat', '0614092107', 'Diabète', '2023-11-05', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

-- Élève 490/600 : Meryem Boukili
INSERT INTO users (id, email, password, role, is_active, failed_login_attempts, created_at, updated_at) VALUES (
    1490, 'meryem.boukili1490@tarl.ma', 'boukili2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at) VALUES (
    1490, 'Meryem', 'Boukili', '2014-12-15', 'CE5', 'École TARL',
    '0602989550', 'parent.meryem1490@gmail.com', 'Khalid', 'Bourgogne, Rabat', '0607350328', 'Aucune', '2023-10-21', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

-- Élève 491/600 : Sofia Zouiten
INSERT INTO users (id, email, password, role, is_active, failed_login_attempts, created_at, updated_at) VALUES (
    1491, 'sofia.zouiten1491@tarl.ma', 'zouiten2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at) VALUES (
    1491, 'Sofia', 'Zouiten', '2015-03-20', 'CE5', 'École TARL',
    '0658313567', 'parent.sofia1491@gmail.com', 'Fatima', 'Ain Sbaâ, Rabat', '0674543478', 'Aucune', '2024-01-18', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

-- Élève 492/600 : Lina Rais
INSERT INTO users (id, email, password, role, is_active, failed_login_attempts, created_at, updated_at) VALUES (
    1492, 'lina.rais1492@tarl.ma', 'rais2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at) VALUES (
    1492, 'Lina', 'Rais', '2015-05-01', 'CE5', 'École TARL',
    '0675286202', 'parent.lina1492@gmail.com', 'Khalid', 'Hay Riad, Rabat', '0663601474', 'Diabète', '2024-08-06', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

-- Élève 493/600 : Omar Rais
INSERT INTO users (id, email, password, role, is_active, failed_login_attempts, created_at, updated_at) VALUES (
    1493, 'omar.rais1493@tarl.ma', 'rais2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at) VALUES (
    1493, 'Omar', 'Rais', '2014-09-04', 'CE5', 'École TARL',
    '0603508458', 'parent.omar1493@gmail.com', 'Fatima', 'Tamesna, Rabat', '0699539558', 'Aucune', '2021-07-10', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

-- Élève 494/600 : Fatima Bensaid
INSERT INTO users (id, email, password, role, is_active, failed_login_attempts, created_at, updated_at) VALUES (
    1494, 'fatima.bensaid1494@tarl.ma', 'bensaid2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at) VALUES (
    1494, 'Fatima', 'Bensaid', '2014-03-02', 'CE5', 'École TARL',
    '0632711775', 'parent.fatima1494@gmail.com', 'Hassan', 'Souissi, Rabat', '0657293445', 'Diabète', '2024-01-11', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

-- Élève 495/600 : Rayan El Haq
INSERT INTO users (id, email, password, role, is_active, failed_login_attempts, created_at, updated_at) VALUES (
    1495, 'rayan.elhaq1495@tarl.ma', 'elhaq2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at) VALUES (
    1495, 'Rayan', 'El Haq', '2014-04-01', 'CE5', 'École TARL',
    '0653992918', 'parent.rayan1495@gmail.com', 'Samira', 'Bourgogne, Rabat', '0612094909', 'Asthme léger', '2022-06-20', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

-- Élève 496/600 : Salma El Haq
INSERT INTO users (id, email, password, role, is_active, failed_login_attempts, created_at, updated_at) VALUES (
    1496, 'salma.elhaq1496@tarl.ma', 'elhaq2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at) VALUES (
    1496, 'Salma', 'El Haq', '2014-07-08', 'CE5', 'École TARL',
    '0607274920', 'parent.salma1496@gmail.com', 'Ahmed', 'Hay Nahda, Rabat', '0636947131', 'Diabète', '2021-10-18', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

-- Élève 497/600 : Salma Zouiten
INSERT INTO users (id, email, password, role, is_active, failed_login_attempts, created_at, updated_at) VALUES (
    1497, 'salma.zouiten1497@tarl.ma', 'zouiten2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at) VALUES (
    1497, 'Salma', 'Zouiten', '2014-08-18', 'CE5', 'École TARL',
    '0602584014', 'parent.salma1497@gmail.com', 'Nora', 'Mhamid, Rabat', '0655403804', 'Asthme léger', '2023-01-13', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

-- Élève 498/600 : Khalid El Haq
INSERT INTO users (id, email, password, role, is_active, failed_login_attempts, created_at, updated_at) VALUES (
    1498, 'khalid.elhaq1498@tarl.ma', 'elhaq2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at) VALUES (
    1498, 'Khalid', 'El Haq', '2014-09-17', 'CE5', 'École TARL',
    '0667288068', 'parent.khalid1498@gmail.com', 'Nora', 'Mhamid, Rabat', '0645936972', 'Aucune', '2024-09-20', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

-- Élève 499/600 : Tahar Bensaid
INSERT INTO users (id, email, password, role, is_active, failed_login_attempts, created_at, updated_at) VALUES (
    1499, 'tahar.bensaid1499@tarl.ma', 'bensaid2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at) VALUES (
    1499, 'Tahar', 'Bensaid', '2014-10-14', 'CE5', 'École TARL',
    '0679630252', 'parent.tahar1499@gmail.com', 'Amina', 'Bourgogne, Rabat', '0609430810', 'Aucune', '2024-11-20', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

-- Élève 500/600 : Khalid Boukili
INSERT INTO users (id, email, password, role, is_active, failed_login_attempts, created_at, updated_at) VALUES (
    1500, 'khalid.boukili1500@tarl.ma', 'boukili2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at) VALUES (
    1500, 'Khalid', 'Boukili', '2014-05-04', 'CE5', 'École TARL',
    '0677140595', 'parent.khalid1500@gmail.com', 'Samira', 'Tamesna, Rabat', '0697056894', 'Diabète', '2021-12-11', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);


-- ======================================
-- NIVEAU CE6 (100 élèves)
-- ======================================

-- Élève 501/600 : Ibrahim Kabbaj
INSERT INTO users (id, email, password, role, is_active, failed_login_attempts, created_at, updated_at) VALUES (
    1501, 'ibrahim.kabbaj1501@tarl.ma', 'kabbaj2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at) VALUES (
    1501, 'Ibrahim', 'Kabbaj', '2014-01-28', 'CE6', 'École TARL',
    '0671207566', 'parent.ibrahim1501@gmail.com', 'Nora', 'Taddart, Rabat', '0676628365', 'Aucune', '2021-04-27', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

-- Élève 502/600 : Othmane Zouiten
INSERT INTO users (id, email, password, role, is_active, failed_login_attempts, created_at, updated_at) VALUES (
    1502, 'othmane.zouiten1502@tarl.ma', 'zouiten2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at) VALUES (
    1502, 'Othmane', 'Zouiten', '2013-02-19', 'CE6', 'École TARL',
    '0664771077', 'parent.othmane1502@gmail.com', 'Khalid', 'Hay Riad, Rabat', '0679453061', 'Aucune', '2022-04-01', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

-- Élève 503/600 : Samira Hakimi
INSERT INTO users (id, email, password, role, is_active, failed_login_attempts, created_at, updated_at) VALUES (
    1503, 'samira.hakimi1503@tarl.ma', 'hakimi2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at) VALUES (
    1503, 'Samira', 'Hakimi', '2013-08-18', 'CE6', 'École TARL',
    '0619379904', 'parent.samira1503@gmail.com', 'Mohamed', 'Hay Nahda, Rabat', '0648254931', 'Diabète', '2020-07-15', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

-- Élève 504/600 : Othmane Hakimi
INSERT INTO users (id, email, password, role, is_active, failed_login_attempts, created_at, updated_at) VALUES (
    1504, 'othmane.hakimi1504@tarl.ma', 'hakimi2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at) VALUES (
    1504, 'Othmane', 'Hakimi', '2014-04-01', 'CE6', 'École TARL',
    '0689726031', 'parent.othmane1504@gmail.com', 'Samira', 'Agdal, Rabat', '0602208376', 'Diabète', '2020-08-06', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

-- Élève 505/600 : Tahar El Idrissi
INSERT INTO users (id, email, password, role, is_active, failed_login_attempts, created_at, updated_at) VALUES (
    1505, 'tahar.elidrissi1505@tarl.ma', 'elidrissi2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at) VALUES (
    1505, 'Tahar', 'El Idrissi', '2014-01-20', 'CE6', 'École TARL',
    '0668022231', 'parent.tahar1505@gmail.com', 'Khalid', 'Souissi, Rabat', '0661010112', 'Aucune', '2023-03-07', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

-- Élève 506/600 : Ibrahim Boukili
INSERT INTO users (id, email, password, role, is_active, failed_login_attempts, created_at, updated_at) VALUES (
    1506, 'ibrahim.boukili1506@tarl.ma', 'boukili2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at) VALUES (
    1506, 'Ibrahim', 'Boukili', '2013-03-21', 'CE6', 'École TARL',
    '0610568278', 'parent.ibrahim1506@gmail.com', 'Hassan', 'Bourgogne, Rabat', '0674674960', 'Asthme léger', '2022-07-06', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

-- Élève 507/600 : Ilyas Kabbaj
INSERT INTO users (id, email, password, role, is_active, failed_login_attempts, created_at, updated_at) VALUES (
    1507, 'ilyas.kabbaj1507@tarl.ma', 'kabbaj2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at) VALUES (
    1507, 'Ilyas', 'Kabbaj', '2013-03-07', 'CE6', 'École TARL',
    '0601114468', 'parent.ilyas1507@gmail.com', 'Nora', 'Bourgogne, Rabat', '0602200736', 'Asthme léger', '2021-10-01', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

-- Élève 508/600 : Fatima Benzineb
INSERT INTO users (id, email, password, role, is_active, failed_login_attempts, created_at, updated_at) VALUES (
    1508, 'fatima.benzineb1508@tarl.ma', 'benzineb2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at) VALUES (
    1508, 'Fatima', 'Benzineb', '2013-10-08', 'CE6', 'École TARL',
    '0671830720', 'parent.fatima1508@gmail.com', 'Samira', 'Bourgogne, Rabat', '0683907424', 'Aucune', '2024-02-12', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

-- Élève 509/600 : Bilal Hakimi
INSERT INTO users (id, email, password, role, is_active, failed_login_attempts, created_at, updated_at) VALUES (
    1509, 'bilal.hakimi1509@tarl.ma', 'hakimi2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at) VALUES (
    1509, 'Bilal', 'Hakimi', '2014-02-17', 'CE6', 'École TARL',
    '0644333576', 'parent.bilal1509@gmail.com', 'Hassan', 'Hay Nahda, Rabat', '0666543146', 'Allergie pollen', '2020-12-11', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

-- Élève 510/600 : Youssef Saidi
INSERT INTO users (id, email, password, role, is_active, failed_login_attempts, created_at, updated_at) VALUES (
    1510, 'youssef.saidi1510@tarl.ma', 'saidi2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at) VALUES (
    1510, 'Youssef', 'Saidi', '2013-03-27', 'CE6', 'École TARL',
    '0689521772', 'parent.youssef1510@gmail.com', 'Amina', 'Souissi, Rabat', '0612049923', 'Aucune', '2021-05-16', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

-- Élève 511/600 : Bilal Bennani
INSERT INTO users (id, email, password, role, is_active, failed_login_attempts, created_at, updated_at) VALUES (
    1511, 'bilal.bennani1511@tarl.ma', 'bennani2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at) VALUES (
    1511, 'Bilal', 'Bennani', '2013-03-06', 'CE6', 'École TARL',
    '0655199758', 'parent.bilal1511@gmail.com', 'Khalid', 'Tamesna, Rabat', '0628056524', 'Aucune', '2022-11-30', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

-- Élève 512/600 : Hassan Benzineb
INSERT INTO users (id, email, password, role, is_active, failed_login_attempts, created_at, updated_at) VALUES (
    1512, 'hassan.benzineb1512@tarl.ma', 'benzineb2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at) VALUES (
    1512, 'Hassan', 'Benzineb', '2013-06-23', 'CE6', 'École TARL',
    '0682405710', 'parent.hassan1512@gmail.com', 'Khalid', 'Bourgogne, Rabat', '0652690441', 'Diabète', '2023-10-04', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

-- Élève 513/600 : Ayoub El Haq
INSERT INTO users (id, email, password, role, is_active, failed_login_attempts, created_at, updated_at) VALUES (
    1513, 'ayoub.elhaq1513@tarl.ma', 'elhaq2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at) VALUES (
    1513, 'Ayoub', 'El Haq', '2014-05-04', 'CE6', 'École TARL',
    '0655394388', 'parent.ayoub1513@gmail.com', 'Samira', 'Hay Nahda, Rabat', '0678942013', 'Allergie aux arachides', '2023-01-16', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

-- Élève 514/600 : Nora El Haq
INSERT INTO users (id, email, password, role, is_active, failed_login_attempts, created_at, updated_at) VALUES (
    1514, 'nora.elhaq1514@tarl.ma', 'elhaq2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at) VALUES (
    1514, 'Nora', 'El Haq', '2014-05-11', 'CE6', 'École TARL',
    '0682883453', 'parent.nora1514@gmail.com', 'Amina', 'Yacoub Al Mansour, Rabat', '0641568418', 'Allergie aux arachides', '2021-07-17', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

-- Élève 515/600 : Fatima Chakiri
INSERT INTO users (id, email, password, role, is_active, failed_login_attempts, created_at, updated_at) VALUES (
    1515, 'fatima.chakiri1515@tarl.ma', 'chakiri2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at) VALUES (
    1515, 'Fatima', 'Chakiri', '2013-05-13', 'CE6', 'École TARL',
    '0650327649', 'parent.fatima1515@gmail.com', 'Amina', 'Souissi, Rabat', '0696633238', 'Allergie pollen', '2021-05-22', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

-- Élève 516/600 : Hamza El Idrissi
INSERT INTO users (id, email, password, role, is_active, failed_login_attempts, created_at, updated_at) VALUES (
    1516, 'hamza.elidrissi1516@tarl.ma', 'elidrissi2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at) VALUES (
    1516, 'Hamza', 'El Idrissi', '2014-05-03', 'CE6', 'École TARL',
    '0658438347', 'parent.hamza1516@gmail.com', 'Ahmed', 'Mhamid, Rabat', '0697165313', 'Allergie aux arachides', '2020-07-13', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

-- Élève 517/600 : Mehdi Saidi
INSERT INTO users (id, email, password, role, is_active, failed_login_attempts, created_at, updated_at) VALUES (
    1517, 'mehdi.saidi1517@tarl.ma', 'saidi2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at) VALUES (
    1517, 'Mehdi', 'Saidi', '2013-11-27', 'CE6', 'École TARL',
    '0636890400', 'parent.mehdi1517@gmail.com', 'Samira', 'Agdal, Rabat', '0662971460', 'Diabète', '2024-08-16', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

-- Élève 518/600 : Rania Saidi
INSERT INTO users (id, email, password, role, is_active, failed_login_attempts, created_at, updated_at) VALUES (
    1518, 'rania.saidi1518@tarl.ma', 'saidi2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at) VALUES (
    1518, 'Rania', 'Saidi', '2013-12-16', 'CE6', 'École TARL',
    '0614024523', 'parent.rania1518@gmail.com', 'Ahmed', 'Tamesna, Rabat', '0652885854', 'Diabète', '2023-03-26', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

-- Élève 519/600 : Aya Hakimi
INSERT INTO users (id, email, password, role, is_active, failed_login_attempts, created_at, updated_at) VALUES (
    1519, 'aya.hakimi1519@tarl.ma', 'hakimi2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at) VALUES (
    1519, 'Aya', 'Hakimi', '2013-10-25', 'CE6', 'École TARL',
    '0630294946', 'parent.aya1519@gmail.com', 'Ahmed', 'Taddart, Rabat', '0687153425', 'Aucune', '2021-11-08', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

-- Élève 520/600 : Sofia Bennani
INSERT INTO users (id, email, password, role, is_active, failed_login_attempts, created_at, updated_at) VALUES (
    1520, 'sofia.bennani1520@tarl.ma', 'bennani2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at) VALUES (
    1520, 'Sofia', 'Bennani', '2014-02-12', 'CE6', 'École TARL',
    '0634254790', 'parent.sofia1520@gmail.com', 'Amina', 'Yacoub Al Mansour, Rabat', '0650204645', 'Diabète', '2024-07-08', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

-- Élève 521/600 : Aya Haddad
INSERT INTO users (id, email, password, role, is_active, failed_login_attempts, created_at, updated_at) VALUES (
    1521, 'aya.haddad1521@tarl.ma', 'haddad2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at) VALUES (
    1521, 'Aya', 'Haddad', '2013-05-30', 'CE6', 'École TARL',
    '0603874563', 'parent.aya1521@gmail.com', 'Mohamed', 'Souissi, Rabat', '0606347116', 'Allergie aux arachides', '2024-09-18', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

-- Élève 522/600 : Hassan El Fassi
INSERT INTO users (id, email, password, role, is_active, failed_login_attempts, created_at, updated_at) VALUES (
    1522, 'hassan.elfassi1522@tarl.ma', 'elfassi2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at) VALUES (
    1522, 'Hassan', 'El Fassi', '2013-10-31', 'CE6', 'École TARL',
    '0659167110', 'parent.hassan1522@gmail.com', 'Hassan', 'Agdal, Rabat', '0651744104', 'Allergie pollen', '2023-01-12', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

-- Élève 523/600 : Ayoub Rais
INSERT INTO users (id, email, password, role, is_active, failed_login_attempts, created_at, updated_at) VALUES (
    1523, 'ayoub.rais1523@tarl.ma', 'rais2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at) VALUES (
    1523, 'Ayoub', 'Rais', '2013-11-10', 'CE6', 'École TARL',
    '0652441483', 'parent.ayoub1523@gmail.com', 'Khalid', 'Tamesna, Rabat', '0632293621', 'Aucune', '2020-06-26', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

-- Élève 524/600 : Samira Rais
INSERT INTO users (id, email, password, role, is_active, failed_login_attempts, created_at, updated_at) VALUES (
    1524, 'samira.rais1524@tarl.ma', 'rais2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at) VALUES (
    1524, 'Samira', 'Rais', '2014-03-18', 'CE6', 'École TARL',
    '0629551230', 'parent.samira1524@gmail.com', 'Mohamed', 'Souissi, Rabat', '0612436278', 'Allergie aux arachides', '2021-05-07', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

-- Élève 525/600 : Omar Bensaid
INSERT INTO users (id, email, password, role, is_active, failed_login_attempts, created_at, updated_at) VALUES (
    1525, 'omar.bensaid1525@tarl.ma', 'bensaid2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at) VALUES (
    1525, 'Omar', 'Bensaid', '2013-09-23', 'CE6', 'École TARL',
    '0600843445', 'parent.omar1525@gmail.com', 'Hassan', 'Ain Sbaâ, Rabat', '0682635115', 'Aucune', '2024-09-22', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

-- Élève 526/600 : Hamza Haddad
INSERT INTO users (id, email, password, role, is_active, failed_login_attempts, created_at, updated_at) VALUES (
    1526, 'hamza.haddad1526@tarl.ma', 'haddad2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at) VALUES (
    1526, 'Hamza', 'Haddad', '2013-06-16', 'CE6', 'École TARL',
    '0600523651', 'parent.hamza1526@gmail.com', 'Hassan', 'Hay Riad, Rabat', '0693500862', 'Asthme léger', '2024-01-01', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

-- Élève 527/600 : Youssef Kabbaj
INSERT INTO users (id, email, password, role, is_active, failed_login_attempts, created_at, updated_at) VALUES (
    1527, 'youssef.kabbaj1527@tarl.ma', 'kabbaj2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at) VALUES (
    1527, 'Youssef', 'Kabbaj', '2013-06-17', 'CE6', 'École TARL',
    '0614198255', 'parent.youssef1527@gmail.com', 'Fatima', 'Hay Riad, Rabat', '0647717384', 'Aucune', '2020-09-21', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

-- Élève 528/600 : Wafae Chakiri
INSERT INTO users (id, email, password, role, is_active, failed_login_attempts, created_at, updated_at) VALUES (
    1528, 'wafae.chakiri1528@tarl.ma', 'chakiri2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at) VALUES (
    1528, 'Wafae', 'Chakiri', '2013-09-20', 'CE6', 'École TARL',
    '0614820345', 'parent.wafae1528@gmail.com', 'Hassan', 'Mhamid, Rabat', '0624968662', 'Allergie pollen', '2022-11-16', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

-- Élève 529/600 : Lina Saidi
INSERT INTO users (id, email, password, role, is_active, failed_login_attempts, created_at, updated_at) VALUES (
    1529, 'lina.saidi1529@tarl.ma', 'saidi2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at) VALUES (
    1529, 'Lina', 'Saidi', '2014-03-18', 'CE6', 'École TARL',
    '0693863544', 'parent.lina1529@gmail.com', 'Amina', 'Ain Sbaâ, Rabat', '0617620328', 'Asthme léger', '2022-06-16', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

-- Élève 530/600 : Hind Kabbaj
INSERT INTO users (id, email, password, role, is_active, failed_login_attempts, created_at, updated_at) VALUES (
    1530, 'hind.kabbaj1530@tarl.ma', 'kabbaj2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at) VALUES (
    1530, 'Hind', 'Kabbaj', '2013-11-19', 'CE6', 'École TARL',
    '0616651988', 'parent.hind1530@gmail.com', 'Amina', 'Mhamid, Rabat', '0674400449', 'Asthme léger', '2022-05-30', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

-- Élève 531/600 : Ilham Haddad
INSERT INTO users (id, email, password, role, is_active, failed_login_attempts, created_at, updated_at) VALUES (
    1531, 'ilham.haddad1531@tarl.ma', 'haddad2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at) VALUES (
    1531, 'Ilham', 'Haddad', '2014-02-22', 'CE6', 'École TARL',
    '0623088098', 'parent.ilham1531@gmail.com', 'Samira', 'Bourgogne, Rabat', '0672706312', 'Aucune', '2024-04-21', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

-- Élève 532/600 : Tahar Bensaid
INSERT INTO users (id, email, password, role, is_active, failed_login_attempts, created_at, updated_at) VALUES (
    1532, 'tahar.bensaid1532@tarl.ma', 'bensaid2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at) VALUES (
    1532, 'Tahar', 'Bensaid', '2013-03-21', 'CE6', 'École TARL',
    '0651303921', 'parent.tahar1532@gmail.com', 'Khalid', 'Bourgogne, Rabat', '0638732508', 'Allergie pollen', '2023-02-22', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

-- Élève 533/600 : Sara Chakiri
INSERT INTO users (id, email, password, role, is_active, failed_login_attempts, created_at, updated_at) VALUES (
    1533, 'sara.chakiri1533@tarl.ma', 'chakiri2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at) VALUES (
    1533, 'Sara', 'Chakiri', '2013-03-05', 'CE6', 'École TARL',
    '0687106851', 'parent.sara1533@gmail.com', 'Amina', 'Taddart, Rabat', '0660924168', 'Aucune', '2023-05-26', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

-- Élève 534/600 : Lina Boukili
INSERT INTO users (id, email, password, role, is_active, failed_login_attempts, created_at, updated_at) VALUES (
    1534, 'lina.boukili1534@tarl.ma', 'boukili2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at) VALUES (
    1534, 'Lina', 'Boukili', '2013-08-21', 'CE6', 'École TARL',
    '0661316739', 'parent.lina1534@gmail.com', 'Ahmed', 'Bourgogne, Rabat', '0662521171', 'Allergie pollen', '2021-10-05', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

-- Élève 535/600 : Zineb El Haq
INSERT INTO users (id, email, password, role, is_active, failed_login_attempts, created_at, updated_at) VALUES (
    1535, 'zineb.elhaq1535@tarl.ma', 'elhaq2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at) VALUES (
    1535, 'Zineb', 'El Haq', '2013-05-26', 'CE6', 'École TARL',
    '0638917616', 'parent.zineb1535@gmail.com', 'Khalid', 'Mhamid, Rabat', '0607008415', 'Allergie aux arachides', '2023-12-23', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

-- Élève 536/600 : Mehdi Bensaid
INSERT INTO users (id, email, password, role, is_active, failed_login_attempts, created_at, updated_at) VALUES (
    1536, 'mehdi.bensaid1536@tarl.ma', 'bensaid2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at) VALUES (
    1536, 'Mehdi', 'Bensaid', '2013-11-11', 'CE6', 'École TARL',
    '0649966282', 'parent.mehdi1536@gmail.com', 'Khalid', 'Bourgogne, Rabat', '0666432623', 'Aucune', '2023-02-12', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

-- Élève 537/600 : Hamza Mouhoub
INSERT INTO users (id, email, password, role, is_active, failed_login_attempts, created_at, updated_at) VALUES (
    1537, 'hamza.mouhoub1537@tarl.ma', 'mouhoub2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at) VALUES (
    1537, 'Hamza', 'Mouhoub', '2013-11-26', 'CE6', 'École TARL',
    '0615978543', 'parent.hamza1537@gmail.com', 'Hassan', 'Taddart, Rabat', '0652981126', 'Asthme léger', '2022-05-05', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

-- Élève 538/600 : Imane Oulad
INSERT INTO users (id, email, password, role, is_active, failed_login_attempts, created_at, updated_at) VALUES (
    1538, 'imane.oulad1538@tarl.ma', 'oulad2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at) VALUES (
    1538, 'Imane', 'Oulad', '2013-06-03', 'CE6', 'École TARL',
    '0652989093', 'parent.imane1538@gmail.com', 'Samira', 'Ain Sbaâ, Rabat', '0659251496', 'Asthme léger', '2023-02-27', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

-- Élève 539/600 : Laila Toumi
INSERT INTO users (id, email, password, role, is_active, failed_login_attempts, created_at, updated_at) VALUES (
    1539, 'laila.toumi1539@tarl.ma', 'toumi2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at) VALUES (
    1539, 'Laila', 'Toumi', '2013-05-03', 'CE6', 'École TARL',
    '0635879958', 'parent.laila1539@gmail.com', 'Samira', 'Mhamid, Rabat', '0678379296', 'Allergie aux arachides', '2023-11-19', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

-- Élève 540/600 : Fatima Mouhoub
INSERT INTO users (id, email, password, role, is_active, failed_login_attempts, created_at, updated_at) VALUES (
    1540, 'fatima.mouhoub1540@tarl.ma', 'mouhoub2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at) VALUES (
    1540, 'Fatima', 'Mouhoub', '2013-06-03', 'CE6', 'École TARL',
    '0663764837', 'parent.fatima1540@gmail.com', 'Ahmed', 'Hay Nahda, Rabat', '0672829212', 'Allergie pollen', '2022-02-27', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

-- Élève 541/600 : Ismail Ramdani
INSERT INTO users (id, email, password, role, is_active, failed_login_attempts, created_at, updated_at) VALUES (
    1541, 'ismail.ramdani1541@tarl.ma', 'ramdani2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at) VALUES (
    1541, 'Ismail', 'Ramdani', '2014-05-12', 'CE6', 'École TARL',
    '0672104699', 'parent.ismail1541@gmail.com', 'Mohamed', 'Mhamid, Rabat', '0655985493', 'Asthme léger', '2021-03-12', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

-- Élève 542/600 : Youssef Rais
INSERT INTO users (id, email, password, role, is_active, failed_login_attempts, created_at, updated_at) VALUES (
    1542, 'youssef.rais1542@tarl.ma', 'rais2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at) VALUES (
    1542, 'Youssef', 'Rais', '2014-01-26', 'CE6', 'École TARL',
    '0619076600', 'parent.youssef1542@gmail.com', 'Fatima', 'Bourgogne, Rabat', '0600736716', 'Asthme léger', '2022-10-15', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

-- Élève 543/600 : Ismail Toumi
INSERT INTO users (id, email, password, role, is_active, failed_login_attempts, created_at, updated_at) VALUES (
    1543, 'ismail.toumi1543@tarl.ma', 'toumi2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at) VALUES (
    1543, 'Ismail', 'Toumi', '2013-10-19', 'CE6', 'École TARL',
    '0670170523', 'parent.ismail1543@gmail.com', 'Hassan', 'Hay Nahda, Rabat', '0664530158', 'Asthme léger', '2022-02-28', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

-- Élève 544/600 : Samira Boukili
INSERT INTO users (id, email, password, role, is_active, failed_login_attempts, created_at, updated_at) VALUES (
    1544, 'samira.boukili1544@tarl.ma', 'boukili2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at) VALUES (
    1544, 'Samira', 'Boukili', '2013-12-24', 'CE6', 'École TARL',
    '0634665809', 'parent.samira1544@gmail.com', 'Fatima', 'Yacoub Al Mansour, Rabat', '0639378270', 'Asthme léger', '2024-03-10', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

-- Élève 545/600 : Omar Zouiten
INSERT INTO users (id, email, password, role, is_active, failed_login_attempts, created_at, updated_at) VALUES (
    1545, 'omar.zouiten1545@tarl.ma', 'zouiten2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at) VALUES (
    1545, 'Omar', 'Zouiten', '2014-01-24', 'CE6', 'École TARL',
    '0609979587', 'parent.omar1545@gmail.com', 'Khalid', 'Mhamid, Rabat', '0651676323', 'Asthme léger', '2023-03-13', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

-- Élève 546/600 : Khalid Mouhoub
INSERT INTO users (id, email, password, role, is_active, failed_login_attempts, created_at, updated_at) VALUES (
    1546, 'khalid.mouhoub1546@tarl.ma', 'mouhoub2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at) VALUES (
    1546, 'Khalid', 'Mouhoub', '2013-05-27', 'CE6', 'École TARL',
    '0605503106', 'parent.khalid1546@gmail.com', 'Nora', 'Mhamid, Rabat', '0654794515', 'Asthme léger', '2023-03-02', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

-- Élève 547/600 : Hind Haddad
INSERT INTO users (id, email, password, role, is_active, failed_login_attempts, created_at, updated_at) VALUES (
    1547, 'hind.haddad1547@tarl.ma', 'haddad2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at) VALUES (
    1547, 'Hind', 'Haddad', '2013-11-17', 'CE6', 'École TARL',
    '0660423536', 'parent.hind1547@gmail.com', 'Mohamed', 'Ain Sbaâ, Rabat', '0618164267', 'Allergie pollen', '2020-08-26', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

-- Élève 548/600 : Sofia Bensaid
INSERT INTO users (id, email, password, role, is_active, failed_login_attempts, created_at, updated_at) VALUES (
    1548, 'sofia.bensaid1548@tarl.ma', 'bensaid2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at) VALUES (
    1548, 'Sofia', 'Bensaid', '2014-03-24', 'CE6', 'École TARL',
    '0640912844', 'parent.sofia1548@gmail.com', 'Fatima', 'Hay Riad, Rabat', '0640209749', 'Diabète', '2023-12-06', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

-- Élève 549/600 : Imane El Haq
INSERT INTO users (id, email, password, role, is_active, failed_login_attempts, created_at, updated_at) VALUES (
    1549, 'imane.elhaq1549@tarl.ma', 'elhaq2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at) VALUES (
    1549, 'Imane', 'El Haq', '2013-05-07', 'CE6', 'École TARL',
    '0622757951', 'parent.imane1549@gmail.com', 'Nora', 'Mhamid, Rabat', '0615669084', 'Asthme léger', '2021-01-06', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

-- Élève 550/600 : Mustapha Kabbaj
INSERT INTO users (id, email, password, role, is_active, failed_login_attempts, created_at, updated_at) VALUES (
    1550, 'mustapha.kabbaj1550@tarl.ma', 'kabbaj2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at) VALUES (
    1550, 'Mustapha', 'Kabbaj', '2013-10-23', 'CE6', 'École TARL',
    '0689811284', 'parent.mustapha1550@gmail.com', 'Mohamed', 'Ain Sbaâ, Rabat', '0677606137', 'Asthme léger', '2020-05-21', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

-- Élève 551/600 : Fatima Oulad
INSERT INTO users (id, email, password, role, is_active, failed_login_attempts, created_at, updated_at) VALUES (
    1551, 'fatima.oulad1551@tarl.ma', 'oulad2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at) VALUES (
    1551, 'Fatima', 'Oulad', '2013-05-12', 'CE6', 'École TARL',
    '0691208813', 'parent.fatima1551@gmail.com', 'Mohamed', 'Taddart, Rabat', '0616975723', 'Allergie pollen', '2023-09-05', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

-- Élève 552/600 : Youssef El Fassi
INSERT INTO users (id, email, password, role, is_active, failed_login_attempts, created_at, updated_at) VALUES (
    1552, 'youssef.elfassi1552@tarl.ma', 'elfassi2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at) VALUES (
    1552, 'Youssef', 'El Fassi', '2013-04-29', 'CE6', 'École TARL',
    '0649419942', 'parent.youssef1552@gmail.com', 'Samira', 'Bourgogne, Rabat', '0614119647', 'Allergie aux arachides', '2021-11-19', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

-- Élève 553/600 : Lina Haddad
INSERT INTO users (id, email, password, role, is_active, failed_login_attempts, created_at, updated_at) VALUES (
    1553, 'lina.haddad1553@tarl.ma', 'haddad2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at) VALUES (
    1553, 'Lina', 'Haddad', '2013-03-06', 'CE6', 'École TARL',
    '0666960253', 'parent.lina1553@gmail.com', 'Khalid', 'Ain Sbaâ, Rabat', '0627245377', 'Asthme léger', '2021-01-05', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

-- Élève 554/600 : Ilyas El Idrissi
INSERT INTO users (id, email, password, role, is_active, failed_login_attempts, created_at, updated_at) VALUES (
    1554, 'ilyas.elidrissi1554@tarl.ma', 'elidrissi2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at) VALUES (
    1554, 'Ilyas', 'El Idrissi', '2014-01-25', 'CE6', 'École TARL',
    '0643283601', 'parent.ilyas1554@gmail.com', 'Mohamed', 'Ain Sbaâ, Rabat', '0615564217', 'Asthme léger', '2022-08-03', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

-- Élève 555/600 : Meryem Toumi
INSERT INTO users (id, email, password, role, is_active, failed_login_attempts, created_at, updated_at) VALUES (
    1555, 'meryem.toumi1555@tarl.ma', 'toumi2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at) VALUES (
    1555, 'Meryem', 'Toumi', '2014-03-02', 'CE6', 'École TARL',
    '0693162134', 'parent.meryem1555@gmail.com', 'Hassan', 'Taddart, Rabat', '0669554893', 'Allergie pollen', '2020-07-31', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

-- Élève 556/600 : Omar Kabbaj
INSERT INTO users (id, email, password, role, is_active, failed_login_attempts, created_at, updated_at) VALUES (
    1556, 'omar.kabbaj1556@tarl.ma', 'kabbaj2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at) VALUES (
    1556, 'Omar', 'Kabbaj', '2013-08-13', 'CE6', 'École TARL',
    '0605456356', 'parent.omar1556@gmail.com', 'Khalid', 'Bourgogne, Rabat', '0620044912', 'Allergie aux arachides', '2023-01-18', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

-- Élève 557/600 : Fatima El Fassi
INSERT INTO users (id, email, password, role, is_active, failed_login_attempts, created_at, updated_at) VALUES (
    1557, 'fatima.elfassi1557@tarl.ma', 'elfassi2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at) VALUES (
    1557, 'Fatima', 'El Fassi', '2013-04-22', 'CE6', 'École TARL',
    '0692066895', 'parent.fatima1557@gmail.com', 'Khalid', 'Hay Riad, Rabat', '0663813142', 'Asthme léger', '2024-08-29', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

-- Élève 558/600 : Yacine Zouiten
INSERT INTO users (id, email, password, role, is_active, failed_login_attempts, created_at, updated_at) VALUES (
    1558, 'yacine.zouiten1558@tarl.ma', 'zouiten2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at) VALUES (
    1558, 'Yacine', 'Zouiten', '2014-03-27', 'CE6', 'École TARL',
    '0668565668', 'parent.yacine1558@gmail.com', 'Mohamed', 'Souissi, Rabat', '0657101253', 'Diabète', '2025-02-08', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

-- Élève 559/600 : Sofia Rais
INSERT INTO users (id, email, password, role, is_active, failed_login_attempts, created_at, updated_at) VALUES (
    1559, 'sofia.rais1559@tarl.ma', 'rais2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at) VALUES (
    1559, 'Sofia', 'Rais', '2014-01-08', 'CE6', 'École TARL',
    '0613187069', 'parent.sofia1559@gmail.com', 'Amina', 'Yacoub Al Mansour, Rabat', '0664392802', 'Aucune', '2024-05-15', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

-- Élève 560/600 : Nadir El Fassi
INSERT INTO users (id, email, password, role, is_active, failed_login_attempts, created_at, updated_at) VALUES (
    1560, 'nadir.elfassi1560@tarl.ma', 'elfassi2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at) VALUES (
    1560, 'Nadir', 'El Fassi', '2014-03-14', 'CE6', 'École TARL',
    '0657168235', 'parent.nadir1560@gmail.com', 'Ahmed', 'Bourgogne, Rabat', '0603294164', 'Aucune', '2021-12-27', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

-- Élève 561/600 : Tahar Saidi
INSERT INTO users (id, email, password, role, is_active, failed_login_attempts, created_at, updated_at) VALUES (
    1561, 'tahar.saidi1561@tarl.ma', 'saidi2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at) VALUES (
    1561, 'Tahar', 'Saidi', '2013-08-10', 'CE6', 'École TARL',
    '0664508534', 'parent.tahar1561@gmail.com', 'Mohamed', 'Mhamid, Rabat', '0697731423', 'Allergie pollen', '2023-08-11', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

-- Élève 562/600 : Hassan Alami
INSERT INTO users (id, email, password, role, is_active, failed_login_attempts, created_at, updated_at) VALUES (
    1562, 'hassan.alami1562@tarl.ma', 'alami2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at) VALUES (
    1562, 'Hassan', 'Alami', '2014-04-11', 'CE6', 'École TARL',
    '0637066939', 'parent.hassan1562@gmail.com', 'Amina', 'Agdal, Rabat', '0607678151', 'Allergie aux arachides', '2024-07-13', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

-- Élève 563/600 : Yacine Hakimi
INSERT INTO users (id, email, password, role, is_active, failed_login_attempts, created_at, updated_at) VALUES (
    1563, 'yacine.hakimi1563@tarl.ma', 'hakimi2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at) VALUES (
    1563, 'Yacine', 'Hakimi', '2013-09-24', 'CE6', 'École TARL',
    '0601373229', 'parent.yacine1563@gmail.com', 'Hassan', 'Ain Sbaâ, Rabat', '0689982769', 'Asthme léger', '2020-08-30', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

-- Élève 564/600 : Youssef Faqihi
INSERT INTO users (id, email, password, role, is_active, failed_login_attempts, created_at, updated_at) VALUES (
    1564, 'youssef.faqihi1564@tarl.ma', 'faqihi2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at) VALUES (
    1564, 'Youssef', 'Faqihi', '2013-12-26', 'CE6', 'École TARL',
    '0631752018', 'parent.youssef1564@gmail.com', 'Amina', 'Hay Riad, Rabat', '0659267527', 'Asthme léger', '2021-02-01', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

-- Élève 565/600 : Ibrahim Hakimi
INSERT INTO users (id, email, password, role, is_active, failed_login_attempts, created_at, updated_at) VALUES (
    1565, 'ibrahim.hakimi1565@tarl.ma', 'hakimi2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at) VALUES (
    1565, 'Ibrahim', 'Hakimi', '2013-09-14', 'CE6', 'École TARL',
    '0614850331', 'parent.ibrahim1565@gmail.com', 'Ahmed', 'Taddart, Rabat', '0610220486', 'Aucune', '2024-02-09', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

-- Élève 566/600 : Othmane Bensaid
INSERT INTO users (id, email, password, role, is_active, failed_login_attempts, created_at, updated_at) VALUES (
    1566, 'othmane.bensaid1566@tarl.ma', 'bensaid2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at) VALUES (
    1566, 'Othmane', 'Bensaid', '2013-04-14', 'CE6', 'École TARL',
    '0661349859', 'parent.othmane1566@gmail.com', 'Ahmed', 'Mhamid, Rabat', '0625431020', 'Aucune', '2024-03-22', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

-- Élève 567/600 : Nadir Oulad
INSERT INTO users (id, email, password, role, is_active, failed_login_attempts, created_at, updated_at) VALUES (
    1567, 'nadir.oulad1567@tarl.ma', 'oulad2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at) VALUES (
    1567, 'Nadir', 'Oulad', '2013-08-18', 'CE6', 'École TARL',
    '0655296425', 'parent.nadir1567@gmail.com', 'Mohamed', 'Hay Nahda, Rabat', '0623454745', 'Allergie pollen', '2020-09-07', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

-- Élève 568/600 : Ibrahim Bensaid
INSERT INTO users (id, email, password, role, is_active, failed_login_attempts, created_at, updated_at) VALUES (
    1568, 'ibrahim.bensaid1568@tarl.ma', 'bensaid2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at) VALUES (
    1568, 'Ibrahim', 'Bensaid', '2013-03-08', 'CE6', 'École TARL',
    '0688525377', 'parent.ibrahim1568@gmail.com', 'Ahmed', 'Hay Riad, Rabat', '0645881356', 'Asthme léger', '2024-10-06', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

-- Élève 569/600 : Fatima El Idrissi
INSERT INTO users (id, email, password, role, is_active, failed_login_attempts, created_at, updated_at) VALUES (
    1569, 'fatima.elidrissi1569@tarl.ma', 'elidrissi2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at) VALUES (
    1569, 'Fatima', 'El Idrissi', '2014-02-18', 'CE6', 'École TARL',
    '0621074282', 'parent.fatima1569@gmail.com', 'Ahmed', 'Agdal, Rabat', '0689056892', 'Diabète', '2023-03-03', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

-- Élève 570/600 : Imane Saidi
INSERT INTO users (id, email, password, role, is_active, failed_login_attempts, created_at, updated_at) VALUES (
    1570, 'imane.saidi1570@tarl.ma', 'saidi2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at) VALUES (
    1570, 'Imane', 'Saidi', '2013-11-30', 'CE6', 'École TARL',
    '0639921255', 'parent.imane1570@gmail.com', 'Hassan', 'Tamesna, Rabat', '0606285181', 'Diabète', '2021-10-13', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

-- Élève 571/600 : Hind Rais
INSERT INTO users (id, email, password, role, is_active, failed_login_attempts, created_at, updated_at) VALUES (
    1571, 'hind.rais1571@tarl.ma', 'rais2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at) VALUES (
    1571, 'Hind', 'Rais', '2014-04-24', 'CE6', 'École TARL',
    '0640882365', 'parent.hind1571@gmail.com', 'Fatima', 'Bourgogne, Rabat', '0665849983', 'Allergie pollen', '2021-07-02', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

-- Élève 572/600 : Hind Oulad
INSERT INTO users (id, email, password, role, is_active, failed_login_attempts, created_at, updated_at) VALUES (
    1572, 'hind.oulad1572@tarl.ma', 'oulad2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at) VALUES (
    1572, 'Hind', 'Oulad', '2013-07-19', 'CE6', 'École TARL',
    '0673212124', 'parent.hind1572@gmail.com', 'Nora', 'Ain Sbaâ, Rabat', '0658685945', 'Aucune', '2023-03-03', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

-- Élève 573/600 : Hassan Kabbaj
INSERT INTO users (id, email, password, role, is_active, failed_login_attempts, created_at, updated_at) VALUES (
    1573, 'hassan.kabbaj1573@tarl.ma', 'kabbaj2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at) VALUES (
    1573, 'Hassan', 'Kabbaj', '2014-04-24', 'CE6', 'École TARL',
    '0618385210', 'parent.hassan1573@gmail.com', 'Ahmed', 'Yacoub Al Mansour, Rabat', '0644141497', 'Asthme léger', '2020-10-18', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

-- Élève 574/600 : Nora Oulad
INSERT INTO users (id, email, password, role, is_active, failed_login_attempts, created_at, updated_at) VALUES (
    1574, 'nora.oulad1574@tarl.ma', 'oulad2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at) VALUES (
    1574, 'Nora', 'Oulad', '2014-02-06', 'CE6', 'École TARL',
    '0617113318', 'parent.nora1574@gmail.com', 'Ahmed', 'Ain Sbaâ, Rabat', '0667779038', 'Aucune', '2022-09-03', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

-- Élève 575/600 : Samira Mouhoub
INSERT INTO users (id, email, password, role, is_active, failed_login_attempts, created_at, updated_at) VALUES (
    1575, 'samira.mouhoub1575@tarl.ma', 'mouhoub2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at) VALUES (
    1575, 'Samira', 'Mouhoub', '2014-02-27', 'CE6', 'École TARL',
    '0662106666', 'parent.samira1575@gmail.com', 'Hassan', 'Yacoub Al Mansour, Rabat', '0645769123', 'Aucune', '2022-06-20', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

-- Élève 576/600 : Khalid Bensaid
INSERT INTO users (id, email, password, role, is_active, failed_login_attempts, created_at, updated_at) VALUES (
    1576, 'khalid.bensaid1576@tarl.ma', 'bensaid2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at) VALUES (
    1576, 'Khalid', 'Bensaid', '2013-03-20', 'CE6', 'École TARL',
    '0687026502', 'parent.khalid1576@gmail.com', 'Hassan', 'Taddart, Rabat', '0666186571', 'Allergie aux arachides', '2020-10-13', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

-- Élève 577/600 : Yacine Haddad
INSERT INTO users (id, email, password, role, is_active, failed_login_attempts, created_at, updated_at) VALUES (
    1577, 'yacine.haddad1577@tarl.ma', 'haddad2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at) VALUES (
    1577, 'Yacine', 'Haddad', '2014-04-29', 'CE6', 'École TARL',
    '0639488255', 'parent.yacine1577@gmail.com', 'Samira', 'Hay Nahda, Rabat', '0640115755', 'Aucune', '2022-06-19', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

-- Élève 578/600 : Nada El Haq
INSERT INTO users (id, email, password, role, is_active, failed_login_attempts, created_at, updated_at) VALUES (
    1578, 'nada.elhaq1578@tarl.ma', 'elhaq2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at) VALUES (
    1578, 'Nada', 'El Haq', '2013-11-01', 'CE6', 'École TARL',
    '0693126754', 'parent.nada1578@gmail.com', 'Khalid', 'Tamesna, Rabat', '0698329005', 'Asthme léger', '2022-05-06', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

-- Élève 579/600 : Ayoub Zouiten
INSERT INTO users (id, email, password, role, is_active, failed_login_attempts, created_at, updated_at) VALUES (
    1579, 'ayoub.zouiten1579@tarl.ma', 'zouiten2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at) VALUES (
    1579, 'Ayoub', 'Zouiten', '2014-05-27', 'CE6', 'École TARL',
    '0637873041', 'parent.ayoub1579@gmail.com', 'Mohamed', 'Yacoub Al Mansour, Rabat', '0698159938', 'Diabète', '2021-11-26', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

-- Élève 580/600 : Othmane Oulad
INSERT INTO users (id, email, password, role, is_active, failed_login_attempts, created_at, updated_at) VALUES (
    1580, 'othmane.oulad1580@tarl.ma', 'oulad2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at) VALUES (
    1580, 'Othmane', 'Oulad', '2014-02-05', 'CE6', 'École TARL',
    '0605060747', 'parent.othmane1580@gmail.com', 'Mohamed', 'Tamesna, Rabat', '0690084853', 'Diabète', '2022-02-03', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

-- Élève 581/600 : Youssef Kabbaj
INSERT INTO users (id, email, password, role, is_active, failed_login_attempts, created_at, updated_at) VALUES (
    1581, 'youssef.kabbaj1581@tarl.ma', 'kabbaj2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at) VALUES (
    1581, 'Youssef', 'Kabbaj', '2014-03-14', 'CE6', 'École TARL',
    '0646639453', 'parent.youssef1581@gmail.com', 'Ahmed', 'Tamesna, Rabat', '0637962910', 'Diabète', '2025-02-23', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

-- Élève 582/600 : Omar Alami
INSERT INTO users (id, email, password, role, is_active, failed_login_attempts, created_at, updated_at) VALUES (
    1582, 'omar.alami1582@tarl.ma', 'alami2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at) VALUES (
    1582, 'Omar', 'Alami', '2014-04-10', 'CE6', 'École TARL',
    '0693109505', 'parent.omar1582@gmail.com', 'Ahmed', 'Hay Riad, Rabat', '0600788329', 'Asthme léger', '2024-12-19', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

-- Élève 583/600 : Rayan Haddad
INSERT INTO users (id, email, password, role, is_active, failed_login_attempts, created_at, updated_at) VALUES (
    1583, 'rayan.haddad1583@tarl.ma', 'haddad2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at) VALUES (
    1583, 'Rayan', 'Haddad', '2014-03-15', 'CE6', 'École TARL',
    '0622718663', 'parent.rayan1583@gmail.com', 'Fatima', 'Yacoub Al Mansour, Rabat', '0672708384', 'Asthme léger', '2022-01-27', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

-- Élève 584/600 : Fatima Chakiri
INSERT INTO users (id, email, password, role, is_active, failed_login_attempts, created_at, updated_at) VALUES (
    1584, 'fatima.chakiri1584@tarl.ma', 'chakiri2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at) VALUES (
    1584, 'Fatima', 'Chakiri', '2014-01-27', 'CE6', 'École TARL',
    '0601354107', 'parent.fatima1584@gmail.com', 'Hassan', 'Bourgogne, Rabat', '0624741577', 'Diabète', '2022-12-09', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

-- Élève 585/600 : Ayoub Kabbaj
INSERT INTO users (id, email, password, role, is_active, failed_login_attempts, created_at, updated_at) VALUES (
    1585, 'ayoub.kabbaj1585@tarl.ma', 'kabbaj2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at) VALUES (
    1585, 'Ayoub', 'Kabbaj', '2013-10-04', 'CE6', 'École TARL',
    '0694937809', 'parent.ayoub1585@gmail.com', 'Nora', 'Hay Nahda, Rabat', '0607561268', 'Allergie pollen', '2020-07-15', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

-- Élève 586/600 : Nadir Ramdani
INSERT INTO users (id, email, password, role, is_active, failed_login_attempts, created_at, updated_at) VALUES (
    1586, 'nadir.ramdani1586@tarl.ma', 'ramdani2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at) VALUES (
    1586, 'Nadir', 'Ramdani', '2013-03-22', 'CE6', 'École TARL',
    '0673291610', 'parent.nadir1586@gmail.com', 'Khalid', 'Tamesna, Rabat', '0656922076', 'Aucune', '2020-07-18', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

-- Élève 587/600 : Ayoub Ramdani
INSERT INTO users (id, email, password, role, is_active, failed_login_attempts, created_at, updated_at) VALUES (
    1587, 'ayoub.ramdani1587@tarl.ma', 'ramdani2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at) VALUES (
    1587, 'Ayoub', 'Ramdani', '2014-02-04', 'CE6', 'École TARL',
    '0692903605', 'parent.ayoub1587@gmail.com', 'Nora', 'Taddart, Rabat', '0642130508', 'Allergie pollen', '2020-05-07', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

-- Élève 588/600 : Ghita Toumi
INSERT INTO users (id, email, password, role, is_active, failed_login_attempts, created_at, updated_at) VALUES (
    1588, 'ghita.toumi1588@tarl.ma', 'toumi2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at) VALUES (
    1588, 'Ghita', 'Toumi', '2014-05-13', 'CE6', 'École TARL',
    '0656920847', 'parent.ghita1588@gmail.com', 'Hassan', 'Hay Nahda, Rabat', '0616364205', 'Allergie pollen', '2024-07-26', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

-- Élève 589/600 : Meryem Boukili
INSERT INTO users (id, email, password, role, is_active, failed_login_attempts, created_at, updated_at) VALUES (
    1589, 'meryem.boukili1589@tarl.ma', 'boukili2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at) VALUES (
    1589, 'Meryem', 'Boukili', '2013-08-11', 'CE6', 'École TARL',
    '0697130436', 'parent.meryem1589@gmail.com', 'Amina', 'Hay Nahda, Rabat', '0614391291', 'Diabète', '2024-08-19', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

-- Élève 590/600 : Samira Faqihi
INSERT INTO users (id, email, password, role, is_active, failed_login_attempts, created_at, updated_at) VALUES (
    1590, 'samira.faqihi1590@tarl.ma', 'faqihi2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at) VALUES (
    1590, 'Samira', 'Faqihi', '2013-10-18', 'CE6', 'École TARL',
    '0643747468', 'parent.samira1590@gmail.com', 'Khalid', 'Ain Sbaâ, Rabat', '0625720897', 'Allergie pollen', '2023-12-29', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

-- Élève 591/600 : Bilal Kabbaj
INSERT INTO users (id, email, password, role, is_active, failed_login_attempts, created_at, updated_at) VALUES (
    1591, 'bilal.kabbaj1591@tarl.ma', 'kabbaj2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at) VALUES (
    1591, 'Bilal', 'Kabbaj', '2014-05-15', 'CE6', 'École TARL',
    '0639164908', 'parent.bilal1591@gmail.com', 'Fatima', 'Taddart, Rabat', '0687283132', 'Aucune', '2024-06-15', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

-- Élève 592/600 : Mehdi El Fassi
INSERT INTO users (id, email, password, role, is_active, failed_login_attempts, created_at, updated_at) VALUES (
    1592, 'mehdi.elfassi1592@tarl.ma', 'elfassi2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at) VALUES (
    1592, 'Mehdi', 'El Fassi', '2014-02-22', 'CE6', 'École TARL',
    '0649590740', 'parent.mehdi1592@gmail.com', 'Mohamed', 'Mhamid, Rabat', '0610517682', 'Allergie aux arachides', '2025-02-05', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

-- Élève 593/600 : Bilal Oulad
INSERT INTO users (id, email, password, role, is_active, failed_login_attempts, created_at, updated_at) VALUES (
    1593, 'bilal.oulad1593@tarl.ma', 'oulad2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at) VALUES (
    1593, 'Bilal', 'Oulad', '2014-02-02', 'CE6', 'École TARL',
    '0635965332', 'parent.bilal1593@gmail.com', 'Samira', 'Mhamid, Rabat', '0690646554', 'Diabète', '2022-01-02', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

-- Élève 594/600 : Hind Toumi
INSERT INTO users (id, email, password, role, is_active, failed_login_attempts, created_at, updated_at) VALUES (
    1594, 'hind.toumi1594@tarl.ma', 'toumi2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at) VALUES (
    1594, 'Hind', 'Toumi', '2013-09-23', 'CE6', 'École TARL',
    '0672864410', 'parent.hind1594@gmail.com', 'Mohamed', 'Taddart, Rabat', '0677210783', 'Aucune', '2022-08-21', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

-- Élève 595/600 : Aya Toumi
INSERT INTO users (id, email, password, role, is_active, failed_login_attempts, created_at, updated_at) VALUES (
    1595, 'aya.toumi1595@tarl.ma', 'toumi2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at) VALUES (
    1595, 'Aya', 'Toumi', '2014-05-08', 'CE6', 'École TARL',
    '0648649921', 'parent.aya1595@gmail.com', 'Khalid', 'Ain Sbaâ, Rabat', '0666612399', 'Diabète', '2025-03-13', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

-- Élève 596/600 : Adam Saidi
INSERT INTO users (id, email, password, role, is_active, failed_login_attempts, created_at, updated_at) VALUES (
    1596, 'adam.saidi1596@tarl.ma', 'saidi2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at) VALUES (
    1596, 'Adam', 'Saidi', '2013-07-26', 'CE6', 'École TARL',
    '0610521402', 'parent.adam1596@gmail.com', 'Nora', 'Taddart, Rabat', '0600428015', 'Allergie aux arachides', '2020-10-19', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

-- Élève 597/600 : Rania Faqihi
INSERT INTO users (id, email, password, role, is_active, failed_login_attempts, created_at, updated_at) VALUES (
    1597, 'rania.faqihi1597@tarl.ma', 'faqihi2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at) VALUES (
    1597, 'Rania', 'Faqihi', '2013-12-01', 'CE6', 'École TARL',
    '0692280673', 'parent.rania1597@gmail.com', 'Amina', 'Hay Riad, Rabat', '0675123873', 'Diabète', '2022-02-24', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

-- Élève 598/600 : Ismail Mouhoub
INSERT INTO users (id, email, password, role, is_active, failed_login_attempts, created_at, updated_at) VALUES (
    1598, 'ismail.mouhoub1598@tarl.ma', 'mouhoub2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at) VALUES (
    1598, 'Ismail', 'Mouhoub', '2013-08-04', 'CE6', 'École TARL',
    '0658440167', 'parent.ismail1598@gmail.com', 'Nora', 'Tamesna, Rabat', '0660062971', 'Allergie pollen', '2023-02-15', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

-- Élève 599/600 : Lina El Idrissi
INSERT INTO users (id, email, password, role, is_active, failed_login_attempts, created_at, updated_at) VALUES (
    1599, 'lina.elidrissi1599@tarl.ma', 'elidrissi2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at) VALUES (
    1599, 'Lina', 'El Idrissi', '2013-05-28', 'CE6', 'École TARL',
    '0693455156', 'parent.lina1599@gmail.com', 'Amina', 'Souissi, Rabat', '0625403718', 'Diabète', '2022-06-14', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

-- Élève 600/600 : Bilal El Idrissi
INSERT INTO users (id, email, password, role, is_active, failed_login_attempts, created_at, updated_at) VALUES (
    1600, 'bilal.elidrissi1600@tarl.ma', 'elidrissi2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at) VALUES (
    1600, 'Bilal', 'El Idrissi', '2013-06-26', 'CE6', 'École TARL',
    '0696477163', 'parent.bilal1600@gmail.com', 'Nora', 'Tamesna, Rabat', '0619009327', 'Asthme léger', '2024-08-17', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);


COMMIT;

-- Vérification
SELECT COUNT(*) as total_users FROM users WHERE role = 'STUDENT';
SELECT COUNT(*) as total_students FROM students;
SELECT class_level, COUNT(*) as count FROM students GROUP BY class_level ORDER BY class_level;
