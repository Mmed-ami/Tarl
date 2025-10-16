-- Remplacement des élèves par 600 nouveaux élèves
-- École: FAKIH ABDESSALAM EZZAHRAOUI - Salé
-- Format email: nom.prenom-eleve@tarl.ma
-- Format mot de passe: nom2025!

BEGIN;

-- Étape 1: Suppression des anciens élèves
DELETE FROM students;
DELETE FROM users WHERE role = 'STUDENT';
-- Réinitialiser les séquences
ALTER SEQUENCE users_id_seq RESTART WITH 700;
ALTER SEQUENCE students_id_seq RESTART WITH 700;

-- Étape 2: Insertion des 600 nouveaux élèves


-- ========== NIVEAU CE1 (100 élèves) ==========

-- Élève 1/600: Rayan El Idrissi (CE1)
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('elidrissi.rayan-eleve@tarl.ma', 'elidrissi2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Rayan', 'El Idrissi', '2018-06-02', 'CE1', 'FAKIH ABDESSALAM EZZAHRAOUI',
    '0616234272', 'parent.rayan700@gmail.com', 'Samira', 'Quartier Hay Rahma, Salé', '0656097466', 'Allergie aux arachides', '2024-04-29', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 2/600: Othmane Sbai (CE1)
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('sbai.othmane-eleve@tarl.ma', 'sbai2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Othmane', 'Sbai', '2018-06-21', 'CE1', 'FAKIH ABDESSALAM EZZAHRAOUI',
    '0633478293', 'parent.othmane701@gmail.com', 'Hassan', 'Quartier Tabriquet, Salé', '0682371142', 'Aucune', '2022-06-05', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 3/600: Abdelaziz El Idrissi (CE1)
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('elidrissi.abdelaziz-eleve@tarl.ma', 'elidrissi2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Abdelaziz', 'El Idrissi', '2018-05-22', 'CE1', 'FAKIH ABDESSALAM EZZAHRAOUI',
    '0638396144', 'parent.abdelaziz702@gmail.com', 'Amina', 'Quartier Hay Rahma, Salé', '0644329330', 'Aucune', '2022-12-04', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 4/600: Hamza Amrani (CE1)
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('amrani.hamza-eleve@tarl.ma', 'amrani2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Hamza', 'Amrani', '2018-07-20', 'CE1', 'FAKIH ABDESSALAM EZZAHRAOUI',
    '0671275816', 'parent.hamza703@gmail.com', 'Nora', 'Quartier Hay Rahma, Salé', '0641702452', 'Diabète', '2020-09-01', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 5/600: Dounia Maaroufi (CE1)
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('maaroufi.dounia-eleve@tarl.ma', 'maaroufi2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Dounia', 'Maaroufi', '2018-08-12', 'CE1', 'FAKIH ABDESSALAM EZZAHRAOUI',
    '0617755135', 'parent.dounia704@gmail.com', 'Nora', 'Quartier Bettana, Salé', '0649811055', 'Diabète', '2022-09-18', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 6/600: Sofiane Hakimi (CE1)
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('hakimi.sofiane-eleve@tarl.ma', 'hakimi2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Sofiane', 'Hakimi', '2018-09-22', 'CE1', 'FAKIH ABDESSALAM EZZAHRAOUI',
    '0623253728', 'parent.sofiane705@gmail.com', 'Hassan', 'Quartier Tabriquet, Salé', '0665624956', 'Allergie aux arachides', '2021-04-14', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 7/600: Salma Saidi (CE1)
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('saidi.salma-eleve@tarl.ma', 'saidi2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Salma', 'Saidi', '2018-08-30', 'CE1', 'FAKIH ABDESSALAM EZZAHRAOUI',
    '0637393295', 'parent.salma706@gmail.com', 'Ahmed', 'Quartier Sidi Moussa, Salé', '0695075703', 'Aucune', '2023-10-08', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 8/600: Nabil Oulad (CE1)
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('oulad.nabil-eleve@tarl.ma', 'oulad2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Nabil', 'Oulad', '2019-01-30', 'CE1', 'FAKIH ABDESSALAM EZZAHRAOUI',
    '0627223822', 'parent.nabil707@gmail.com', 'Nora', 'Quartier Bettana, Salé', '0668706964', 'Allergie pollen', '2020-10-09', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 9/600: Chaimae Bennani (CE1)
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('bennani.chaimae-eleve@tarl.ma', 'bennani2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Chaimae', 'Bennani', '2019-01-29', 'CE1', 'FAKIH ABDESSALAM EZZAHRAOUI',
    '0637415264', 'parent.chaimae708@gmail.com', 'Fatima', 'Quartier Sidi Moussa, Salé', '0687900327', 'Diabète', '2023-12-09', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 10/600: Khalid Zouiten (CE1)
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('zouiten.khalid-eleve@tarl.ma', 'zouiten2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Khalid', 'Zouiten', '2019-02-15', 'CE1', 'FAKIH ABDESSALAM EZZAHRAOUI',
    '0609952330', 'parent.khalid709@gmail.com', 'Khalid', 'Quartier Hay Salam, Salé', '0618887874', 'Asthme léger', '2023-05-28', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 11/600: Nabil Saidi (CE1)
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('saidi.nabil-eleve@tarl.ma', 'saidi2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Nabil', 'Saidi', '2018-09-20', 'CE1', 'FAKIH ABDESSALAM EZZAHRAOUI',
    '0689330834', 'parent.nabil710@gmail.com', 'Samira', 'Quartier Bettana, Salé', '0674286523', 'Asthme léger', '2024-10-16', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 12/600: Nabil Benjelloun (CE1)
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('benjelloun.nabil-eleve@tarl.ma', 'benjelloun2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Nabil', 'Benjelloun', '2018-09-30', 'CE1', 'FAKIH ABDESSALAM EZZAHRAOUI',
    '0651970059', 'parent.nabil711@gmail.com', 'Samira', 'Quartier Hay Rahma, Salé', '0609651234', 'Diabète', '2023-11-05', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 13/600: Yacine Ramdani (CE1)
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('ramdani.yacine-eleve@tarl.ma', 'ramdani2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Yacine', 'Ramdani', '2018-08-25', 'CE1', 'FAKIH ABDESSALAM EZZAHRAOUI',
    '0639547947', 'parent.yacine712@gmail.com', 'Nora', 'Quartier Bettana, Salé', '0689527781', 'Asthme léger', '2024-05-31', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 14/600: Youssef Cherkaoui (CE1)
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('cherkaoui.youssef-eleve@tarl.ma', 'cherkaoui2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Youssef', 'Cherkaoui', '2018-05-16', 'CE1', 'FAKIH ABDESSALAM EZZAHRAOUI',
    '0605673350', 'parent.youssef713@gmail.com', 'Amina', 'Quartier Tabriquet, Salé', '0632924362', 'Allergie aux arachides', '2022-05-05', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 15/600: Saad Sbai (CE1)
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('sbai.saad-eleve@tarl.ma', 'sbai2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Saad', 'Sbai', '2018-09-25', 'CE1', 'FAKIH ABDESSALAM EZZAHRAOUI',
    '0630199323', 'parent.saad714@gmail.com', 'Amina', 'Quartier Hay Salam, Salé', '0675536681', 'Allergie aux arachides', '2023-06-25', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 16/600: Othmane Cherkaoui (CE1)
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('cherkaoui.othmane-eleve@tarl.ma', 'cherkaoui2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Othmane', 'Cherkaoui', '2018-05-11', 'CE1', 'FAKIH ABDESSALAM EZZAHRAOUI',
    '0629625358', 'parent.othmane715@gmail.com', 'Amina', 'Quartier Hay Rahma, Salé', '0690265710', 'Diabète', '2025-02-13', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 17/600: Kenza Hakimi (CE1)
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('hakimi.kenza-eleve@tarl.ma', 'hakimi2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Kenza', 'Hakimi', '2018-05-24', 'CE1', 'FAKIH ABDESSALAM EZZAHRAOUI',
    '0661212534', 'parent.kenza716@gmail.com', 'Ahmed', 'Quartier Tabriquet, Salé', '0633700183', 'Diabète', '2023-05-18', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 18/600: Anas El Fassi (CE1)
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('elfassi.anas-eleve@tarl.ma', 'elfassi2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Anas', 'El Fassi', '2018-06-30', 'CE1', 'FAKIH ABDESSALAM EZZAHRAOUI',
    '0627799316', 'parent.anas717@gmail.com', 'Hassan', 'Quartier Hay Salam, Salé', '0671512798', 'Asthme léger', '2020-08-14', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 19/600: Hicham Chraibi (CE1)
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('chraibi.hicham-eleve@tarl.ma', 'chraibi2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Hicham', 'Chraibi', '2018-06-28', 'CE1', 'FAKIH ABDESSALAM EZZAHRAOUI',
    '0633321494', 'parent.hicham718@gmail.com', 'Hassan', 'Quartier Hay Salam, Salé', '0633045513', 'Allergie aux arachides', '2023-06-23', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 20/600: Mohamed Rais (CE1)
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('rais.mohamed-eleve@tarl.ma', 'rais2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Mohamed', 'Rais', '2019-04-01', 'CE1', 'FAKIH ABDESSALAM EZZAHRAOUI',
    '0641886355', 'parent.mohamed719@gmail.com', 'Fatima', 'Quartier Sidi Moussa, Salé', '0693867010', 'Aucune', '2024-08-28', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 21/600: Dounia Bennani (CE1)
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('bennani.dounia-eleve@tarl.ma', 'bennani2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Dounia', 'Bennani', '2018-08-09', 'CE1', 'FAKIH ABDESSALAM EZZAHRAOUI',
    '0638808352', 'parent.dounia720@gmail.com', 'Amina', 'Quartier Tabriquet, Salé', '0692994417', 'Aucune', '2020-05-15', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 22/600: Othmane Berrada (CE1)
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('berrada.othmane-eleve@tarl.ma', 'berrada2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Othmane', 'Berrada', '2019-02-21', 'CE1', 'FAKIH ABDESSALAM EZZAHRAOUI',
    '0681467512', 'parent.othmane721@gmail.com', 'Nora', 'Quartier Sidi Moussa, Salé', '0629899488', 'Allergie pollen', '2022-06-07', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 23/600: Ayoub Zouiten (CE1)
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('zouiten.ayoub-eleve@tarl.ma', 'zouiten2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Ayoub', 'Zouiten', '2018-05-20', 'CE1', 'FAKIH ABDESSALAM EZZAHRAOUI',
    '0623375117', 'parent.ayoub722@gmail.com', 'Nora', 'Quartier Tabriquet, Salé', '0676364588', 'Allergie pollen', '2021-06-22', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 24/600: Houda Rifi (CE1)
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('rifi.houda-eleve@tarl.ma', 'rifi2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Houda', 'Rifi', '2018-07-01', 'CE1', 'FAKIH ABDESSALAM EZZAHRAOUI',
    '0681722762', 'parent.houda723@gmail.com', 'Ahmed', 'Quartier Sidi Moussa, Salé', '0614231199', 'Allergie pollen', '2023-05-01', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 25/600: Mehdi Faqihi (CE1)
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('faqihi.mehdi-eleve@tarl.ma', 'faqihi2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Mehdi', 'Faqihi', '2019-01-28', 'CE1', 'FAKIH ABDESSALAM EZZAHRAOUI',
    '0664139086', 'parent.mehdi724@gmail.com', 'Mohamed', 'Quartier Bettana, Salé', '0660434783', 'Diabète', '2024-10-28', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 26/600: Malak Haddad (CE1)
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('haddad.malak-eleve@tarl.ma', 'haddad2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Malak', 'Haddad', '2018-12-22', 'CE1', 'FAKIH ABDESSALAM EZZAHRAOUI',
    '0628425241', 'parent.malak725@gmail.com', 'Samira', 'Quartier Sidi Moussa, Salé', '0653672048', 'Allergie aux arachides', '2025-03-07', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 27/600: Nora Bensaid (CE1)
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('bensaid.nora-eleve@tarl.ma', 'bensaid2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Nora', 'Bensaid', '2018-12-16', 'CE1', 'FAKIH ABDESSALAM EZZAHRAOUI',
    '0662444037', 'parent.nora726@gmail.com', 'Khalid', 'Quartier Tabriquet, Salé', '0600542691', 'Asthme léger', '2020-12-07', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 28/600: Bilal Bensaid (CE1)
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('bensaid.bilal-eleve@tarl.ma', 'bensaid2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Bilal', 'Bensaid', '2018-08-16', 'CE1', 'FAKIH ABDESSALAM EZZAHRAOUI',
    '0608212288', 'parent.bilal727@gmail.com', 'Hassan', 'Quartier Hay Rahma, Salé', '0680013778', 'Allergie aux arachides', '2023-03-19', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 29/600: Siham Bennani (CE1)
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('bennani.siham-eleve@tarl.ma', 'bennani2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Siham', 'Bennani', '2019-01-05', 'CE1', 'FAKIH ABDESSALAM EZZAHRAOUI',
    '0671094369', 'parent.siham728@gmail.com', 'Amina', 'Quartier Bettana, Salé', '0689082234', 'Asthme léger', '2022-06-03', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 30/600: Ghita Faqihi (CE1)
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('faqihi.ghita-eleve@tarl.ma', 'faqihi2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Ghita', 'Faqihi', '2019-03-30', 'CE1', 'FAKIH ABDESSALAM EZZAHRAOUI',
    '0625978742', 'parent.ghita729@gmail.com', 'Amina', 'Quartier Hay Salam, Salé', '0639751350', 'Asthme léger', '2023-07-23', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 31/600: Nabil Kabbaj (CE1)
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('kabbaj.nabil-eleve@tarl.ma', 'kabbaj2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Nabil', 'Kabbaj', '2018-07-27', 'CE1', 'FAKIH ABDESSALAM EZZAHRAOUI',
    '0609773361', 'parent.nabil730@gmail.com', 'Amina', 'Quartier Hay Rahma, Salé', '0689651330', 'Asthme léger', '2022-04-12', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 32/600: Asmae Bensaid (CE1)
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('bensaid.asmae-eleve@tarl.ma', 'bensaid2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Asmae', 'Bensaid', '2018-05-15', 'CE1', 'FAKIH ABDESSALAM EZZAHRAOUI',
    '0624642910', 'parent.asmae731@gmail.com', 'Samira', 'Quartier Bettana, Salé', '0684610566', 'Allergie aux arachides', '2020-06-08', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 33/600: Ibrahim Amrani (CE1)
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('amrani.ibrahim-eleve@tarl.ma', 'amrani2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Ibrahim', 'Amrani', '2018-10-12', 'CE1', 'FAKIH ABDESSALAM EZZAHRAOUI',
    '0677622161', 'parent.ibrahim732@gmail.com', 'Nora', 'Quartier Bettana, Salé', '0630062913', 'Allergie pollen', '2021-07-04', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 34/600: Kenza Fassi (CE1)
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('fassi.kenza-eleve@tarl.ma', 'fassi2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Kenza', 'Fassi', '2018-10-03', 'CE1', 'FAKIH ABDESSALAM EZZAHRAOUI',
    '0692482878', 'parent.kenza733@gmail.com', 'Nora', 'Quartier Hay Salam, Salé', '0644460180', 'Allergie pollen', '2021-02-18', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 35/600: Aya El Haq (CE1)
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('elhaq.aya-eleve@tarl.ma', 'elhaq2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Aya', 'El Haq', '2019-02-24', 'CE1', 'FAKIH ABDESSALAM EZZAHRAOUI',
    '0618308897', 'parent.aya734@gmail.com', 'Nora', 'Quartier Hay Rahma, Salé', '0602445864', 'Allergie aux arachides', '2024-03-18', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 36/600: Asmae Oulad (CE1)
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('oulad.asmae-eleve@tarl.ma', 'oulad2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Asmae', 'Oulad', '2018-06-27', 'CE1', 'FAKIH ABDESSALAM EZZAHRAOUI',
    '0639763024', 'parent.asmae735@gmail.com', 'Samira', 'Quartier Sidi Moussa, Salé', '0697054803', 'Diabète', '2024-06-20', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 37/600: Youssef Hakimi (CE1)
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('hakimi.youssef-eleve@tarl.ma', 'hakimi2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Youssef', 'Hakimi', '2018-05-21', 'CE1', 'FAKIH ABDESSALAM EZZAHRAOUI',
    '0655585901', 'parent.youssef736@gmail.com', 'Mohamed', 'Quartier Hay Rahma, Salé', '0625438537', 'Allergie pollen', '2021-04-03', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 38/600: Dounia Sbai (CE1)
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('sbai.dounia-eleve@tarl.ma', 'sbai2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Dounia', 'Sbai', '2018-07-06', 'CE1', 'FAKIH ABDESSALAM EZZAHRAOUI',
    '0657956577', 'parent.dounia737@gmail.com', 'Samira', 'Quartier Hay Salam, Salé', '0699168284', 'Diabète', '2024-11-02', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 39/600: Fatima Kabbaj (CE1)
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('kabbaj.fatima-eleve@tarl.ma', 'kabbaj2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Fatima', 'Kabbaj', '2018-11-19', 'CE1', 'FAKIH ABDESSALAM EZZAHRAOUI',
    '0611275251', 'parent.fatima738@gmail.com', 'Nora', 'Quartier Tabriquet, Salé', '0651616072', 'Allergie aux arachides', '2023-11-19', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 40/600: Saad Berrada (CE1)
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('berrada.saad-eleve@tarl.ma', 'berrada2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Saad', 'Berrada', '2019-03-09', 'CE1', 'FAKIH ABDESSALAM EZZAHRAOUI',
    '0682200821', 'parent.saad739@gmail.com', 'Samira', 'Quartier Tabriquet, Salé', '0650837652', 'Allergie pollen', '2024-12-15', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 41/600: Salma Fassi (CE1)
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('fassi.salma-eleve@tarl.ma', 'fassi2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Salma', 'Fassi', '2019-01-27', 'CE1', 'FAKIH ABDESSALAM EZZAHRAOUI',
    '0638149181', 'parent.salma740@gmail.com', 'Amina', 'Quartier Hay Salam, Salé', '0689152786', 'Diabète', '2024-12-01', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 42/600: Houda Berrada (CE1)
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('berrada.houda-eleve@tarl.ma', 'berrada2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Houda', 'Berrada', '2019-03-13', 'CE1', 'FAKIH ABDESSALAM EZZAHRAOUI',
    '0612063381', 'parent.houda741@gmail.com', 'Samira', 'Quartier Bettana, Salé', '0690678774', 'Aucune', '2024-06-24', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 43/600: Kenza Cherkaoui (CE1)
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('cherkaoui.kenza-eleve@tarl.ma', 'cherkaoui2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Kenza', 'Cherkaoui', '2018-09-05', 'CE1', 'FAKIH ABDESSALAM EZZAHRAOUI',
    '0631965836', 'parent.kenza742@gmail.com', 'Khalid', 'Quartier Bettana, Salé', '0652510617', 'Allergie aux arachides', '2023-09-13', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 44/600: Siham Bensaid (CE1)
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('bensaid.siham-eleve@tarl.ma', 'bensaid2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Siham', 'Bensaid', '2018-07-07', 'CE1', 'FAKIH ABDESSALAM EZZAHRAOUI',
    '0657918502', 'parent.siham743@gmail.com', 'Mohamed', 'Quartier Sidi Moussa, Salé', '0666784458', 'Diabète', '2023-12-16', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 45/600: Aya Berrada (CE1)
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('berrada.aya-eleve@tarl.ma', 'berrada2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Aya', 'Berrada', '2018-06-17', 'CE1', 'FAKIH ABDESSALAM EZZAHRAOUI',
    '0656145331', 'parent.aya744@gmail.com', 'Khalid', 'Quartier Tabriquet, Salé', '0685960727', 'Allergie pollen', '2024-11-16', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 46/600: Abdelaziz Benzineb (CE1)
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('benzineb.abdelaziz-eleve@tarl.ma', 'benzineb2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Abdelaziz', 'Benzineb', '2019-04-07', 'CE1', 'FAKIH ABDESSALAM EZZAHRAOUI',
    '0604168252', 'parent.abdelaziz745@gmail.com', 'Khalid', 'Quartier Bettana, Salé', '0621291558', 'Asthme léger', '2021-10-21', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 47/600: Sofia Bennani (CE1)
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('bennani.sofia-eleve@tarl.ma', 'bennani2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Sofia', 'Bennani', '2018-05-29', 'CE1', 'FAKIH ABDESSALAM EZZAHRAOUI',
    '0674381442', 'parent.sofia746@gmail.com', 'Amina', 'Quartier Sidi Moussa, Salé', '0649011397', 'Aucune', '2020-08-23', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 48/600: Chaimae Sbai (CE1)
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('sbai.chaimae-eleve@tarl.ma', 'sbai2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Chaimae', 'Sbai', '2018-12-11', 'CE1', 'FAKIH ABDESSALAM EZZAHRAOUI',
    '0669156140', 'parent.chaimae747@gmail.com', 'Hassan', 'Quartier Hay Salam, Salé', '0683258455', 'Allergie aux arachides', '2023-04-28', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 49/600: Fatima Ramdani (CE1)
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('ramdani.fatima-eleve@tarl.ma', 'ramdani2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Fatima', 'Ramdani', '2018-09-05', 'CE1', 'FAKIH ABDESSALAM EZZAHRAOUI',
    '0648106403', 'parent.fatima748@gmail.com', 'Khalid', 'Quartier Bettana, Salé', '0662556222', 'Allergie aux arachides', '2023-04-26', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 50/600: Laila Amrani (CE1)
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('amrani.laila-eleve@tarl.ma', 'amrani2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Laila', 'Amrani', '2018-11-01', 'CE1', 'FAKIH ABDESSALAM EZZAHRAOUI',
    '0667848885', 'parent.laila749@gmail.com', 'Samira', 'Quartier Bettana, Salé', '0658305027', 'Aucune', '2024-05-21', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 51/600: Othmane Rifi (CE1)
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('rifi.othmane-eleve@tarl.ma', 'rifi2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Othmane', 'Rifi', '2018-05-14', 'CE1', 'FAKIH ABDESSALAM EZZAHRAOUI',
    '0612337213', 'parent.othmane750@gmail.com', 'Ahmed', 'Quartier Hay Rahma, Salé', '0680098221', 'Diabète', '2021-05-24', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 52/600: Lina Berrada (CE1)
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('berrada.lina-eleve@tarl.ma', 'berrada2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Lina', 'Berrada', '2018-06-09', 'CE1', 'FAKIH ABDESSALAM EZZAHRAOUI',
    '0693720175', 'parent.lina751@gmail.com', 'Samira', 'Quartier Tabriquet, Salé', '0619665590', 'Aucune', '2021-04-14', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 53/600: Bilal Ramdani (CE1)
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('ramdani.bilal-eleve@tarl.ma', 'ramdani2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Bilal', 'Ramdani', '2019-03-30', 'CE1', 'FAKIH ABDESSALAM EZZAHRAOUI',
    '0698740798', 'parent.bilal752@gmail.com', 'Nora', 'Quartier Bettana, Salé', '0660553748', 'Allergie pollen', '2020-06-28', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 54/600: Sara Hakimi (CE1)
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('hakimi.sara-eleve@tarl.ma', 'hakimi2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Sara', 'Hakimi', '2019-02-03', 'CE1', 'FAKIH ABDESSALAM EZZAHRAOUI',
    '0660270778', 'parent.sara753@gmail.com', 'Ahmed', 'Quartier Tabriquet, Salé', '0666959785', 'Allergie pollen', '2023-02-18', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 55/600: Rachida Alami (CE1)
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('alami.rachida-eleve@tarl.ma', 'alami2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Rachida', 'Alami', '2018-05-30', 'CE1', 'FAKIH ABDESSALAM EZZAHRAOUI',
    '0685858463', 'parent.rachida754@gmail.com', 'Nora', 'Quartier Hay Rahma, Salé', '0629902519', 'Diabète', '2021-03-31', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 56/600: Laila Toumi (CE1)
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('toumi.laila-eleve@tarl.ma', 'toumi2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Laila', 'Toumi', '2018-11-19', 'CE1', 'FAKIH ABDESSALAM EZZAHRAOUI',
    '0645914928', 'parent.laila755@gmail.com', 'Fatima', 'Quartier Bettana, Salé', '0650741852', 'Diabète', '2021-02-05', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 57/600: Zakaria El Haq (CE1)
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('elhaq.zakaria-eleve@tarl.ma', 'elhaq2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Zakaria', 'El Haq', '2019-03-11', 'CE1', 'FAKIH ABDESSALAM EZZAHRAOUI',
    '0696189422', 'parent.zakaria756@gmail.com', 'Ahmed', 'Quartier Hay Rahma, Salé', '0634715007', 'Allergie aux arachides', '2023-05-28', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 58/600: Ghita Oulad (CE1)
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('oulad.ghita-eleve@tarl.ma', 'oulad2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Ghita', 'Oulad', '2018-08-01', 'CE1', 'FAKIH ABDESSALAM EZZAHRAOUI',
    '0697935351', 'parent.ghita757@gmail.com', 'Fatima', 'Quartier Bettana, Salé', '0696634215', 'Allergie aux arachides', '2023-09-25', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 59/600: Mehdi Chakiri (CE1)
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('chakiri.mehdi-eleve@tarl.ma', 'chakiri2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Mehdi', 'Chakiri', '2018-11-19', 'CE1', 'FAKIH ABDESSALAM EZZAHRAOUI',
    '0635127142', 'parent.mehdi758@gmail.com', 'Nora', 'Quartier Hay Salam, Salé', '0696171376', 'Aucune', '2024-10-25', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 60/600: Meryem Alami (CE1)
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('alami.meryem-eleve@tarl.ma', 'alami2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Meryem', 'Alami', '2019-01-01', 'CE1', 'FAKIH ABDESSALAM EZZAHRAOUI',
    '0656183677', 'parent.meryem759@gmail.com', 'Nora', 'Quartier Hay Rahma, Salé', '0673656716', 'Diabète', '2023-08-04', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 61/600: Siham Fassi (CE1)
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('fassi.siham-eleve@tarl.ma', 'fassi2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Siham', 'Fassi', '2018-12-17', 'CE1', 'FAKIH ABDESSALAM EZZAHRAOUI',
    '0678787407', 'parent.siham760@gmail.com', 'Hassan', 'Quartier Hay Rahma, Salé', '0698479156', 'Aucune', '2021-11-25', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 62/600: Karim El Fassi (CE1)
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('elfassi.karim-eleve@tarl.ma', 'elfassi2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Karim', 'El Fassi', '2018-11-26', 'CE1', 'FAKIH ABDESSALAM EZZAHRAOUI',
    '0600143381', 'parent.karim761@gmail.com', 'Ahmed', 'Quartier Tabriquet, Salé', '0698037175', 'Aucune', '2020-08-20', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 63/600: Dounia Benzineb (CE1)
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('benzineb.dounia-eleve@tarl.ma', 'benzineb2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Dounia', 'Benzineb', '2019-02-07', 'CE1', 'FAKIH ABDESSALAM EZZAHRAOUI',
    '0672113052', 'parent.dounia762@gmail.com', 'Mohamed', 'Quartier Hay Salam, Salé', '0641351471', 'Aucune', '2024-01-07', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 64/600: Hassan Hakimi (CE1)
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('hakimi.hassan-eleve@tarl.ma', 'hakimi2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Hassan', 'Hakimi', '2018-05-01', 'CE1', 'FAKIH ABDESSALAM EZZAHRAOUI',
    '0667963141', 'parent.hassan763@gmail.com', 'Mohamed', 'Quartier Tabriquet, Salé', '0693412066', 'Diabète', '2020-07-31', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 65/600: Salma Kabbaj (CE1)
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('kabbaj.salma-eleve@tarl.ma', 'kabbaj2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Salma', 'Kabbaj', '2019-01-22', 'CE1', 'FAKIH ABDESSALAM EZZAHRAOUI',
    '0645695937', 'parent.salma764@gmail.com', 'Amina', 'Quartier Tabriquet, Salé', '0674655065', 'Allergie aux arachides', '2023-09-12', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 66/600: Malak Bennani (CE1)
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('bennani.malak-eleve@tarl.ma', 'bennani2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Malak', 'Bennani', '2018-11-27', 'CE1', 'FAKIH ABDESSALAM EZZAHRAOUI',
    '0682316028', 'parent.malak765@gmail.com', 'Amina', 'Quartier Tabriquet, Salé', '0627593754', 'Diabète', '2023-08-30', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 67/600: Hind Faqihi (CE1)
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('faqihi.hind-eleve@tarl.ma', 'faqihi2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Hind', 'Faqihi', '2018-12-14', 'CE1', 'FAKIH ABDESSALAM EZZAHRAOUI',
    '0657914919', 'parent.hind766@gmail.com', 'Khalid', 'Quartier Tabriquet, Salé', '0689309233', 'Diabète', '2024-10-21', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 68/600: Lina Sbai (CE1)
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('sbai.lina-eleve@tarl.ma', 'sbai2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Lina', 'Sbai', '2018-04-17', 'CE1', 'FAKIH ABDESSALAM EZZAHRAOUI',
    '0609887524', 'parent.lina767@gmail.com', 'Khalid', 'Quartier Hay Rahma, Salé', '0605535064', 'Allergie pollen', '2023-02-14', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 69/600: Hind Chraibi (CE1)
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('chraibi.hind-eleve@tarl.ma', 'chraibi2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Hind', 'Chraibi', '2018-12-18', 'CE1', 'FAKIH ABDESSALAM EZZAHRAOUI',
    '0609492241', 'parent.hind768@gmail.com', 'Khalid', 'Quartier Hay Salam, Salé', '0667885239', 'Asthme léger', '2021-08-19', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 70/600: Hassan Saidi (CE1)
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('saidi.hassan-eleve@tarl.ma', 'saidi2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Hassan', 'Saidi', '2018-08-09', 'CE1', 'FAKIH ABDESSALAM EZZAHRAOUI',
    '0690396750', 'parent.hassan769@gmail.com', 'Ahmed', 'Quartier Tabriquet, Salé', '0671428856', 'Asthme léger', '2022-11-19', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 71/600: Imane Ramdani (CE1)
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('ramdani.imane-eleve@tarl.ma', 'ramdani2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Imane', 'Ramdani', '2018-04-25', 'CE1', 'FAKIH ABDESSALAM EZZAHRAOUI',
    '0634105810', 'parent.imane770@gmail.com', 'Hassan', 'Quartier Sidi Moussa, Salé', '0649019126', 'Asthme léger', '2020-07-19', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 72/600: Ayoub Saidi (CE1)
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('saidi.ayoub-eleve@tarl.ma', 'saidi2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Ayoub', 'Saidi', '2018-09-16', 'CE1', 'FAKIH ABDESSALAM EZZAHRAOUI',
    '0692850584', 'parent.ayoub771@gmail.com', 'Nora', 'Quartier Hay Salam, Salé', '0625063421', 'Diabète', '2023-03-27', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 73/600: Mohamed Hakimi (CE1)
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('hakimi.mohamed-eleve@tarl.ma', 'hakimi2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Mohamed', 'Hakimi', '2018-12-21', 'CE1', 'FAKIH ABDESSALAM EZZAHRAOUI',
    '0639896809', 'parent.mohamed772@gmail.com', 'Hassan', 'Quartier Bettana, Salé', '0606170368', 'Asthme léger', '2024-09-09', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 74/600: Ilham Toumi (CE1)
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('toumi.ilham-eleve@tarl.ma', 'toumi2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Ilham', 'Toumi', '2018-11-16', 'CE1', 'FAKIH ABDESSALAM EZZAHRAOUI',
    '0642945429', 'parent.ilham773@gmail.com', 'Khalid', 'Quartier Bettana, Salé', '0630713710', 'Allergie pollen', '2022-04-12', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 75/600: Sofiane El Fassi (CE1)
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('elfassi.sofiane-eleve@tarl.ma', 'elfassi2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Sofiane', 'El Fassi', '2018-10-20', 'CE1', 'FAKIH ABDESSALAM EZZAHRAOUI',
    '0632802372', 'parent.sofiane774@gmail.com', 'Amina', 'Quartier Hay Salam, Salé', '0682332953', 'Asthme léger', '2021-09-28', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 76/600: Ilyas Toumi (CE1)
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('toumi.ilyas-eleve@tarl.ma', 'toumi2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Ilyas', 'Toumi', '2019-03-01', 'CE1', 'FAKIH ABDESSALAM EZZAHRAOUI',
    '0600371940', 'parent.ilyas775@gmail.com', 'Nora', 'Quartier Tabriquet, Salé', '0642376738', 'Aucune', '2025-01-18', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 77/600: Nadir El Fassi (CE1)
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('elfassi.nadir-eleve@tarl.ma', 'elfassi2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Nadir', 'El Fassi', '2018-08-05', 'CE1', 'FAKIH ABDESSALAM EZZAHRAOUI',
    '0696104880', 'parent.nadir776@gmail.com', 'Mohamed', 'Quartier Sidi Moussa, Salé', '0623392182', 'Diabète', '2021-11-26', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 78/600: Bilal Tahiri (CE1)
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('tahiri.bilal-eleve@tarl.ma', 'tahiri2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Bilal', 'Tahiri', '2018-11-09', 'CE1', 'FAKIH ABDESSALAM EZZAHRAOUI',
    '0611957134', 'parent.bilal777@gmail.com', 'Mohamed', 'Quartier Bettana, Salé', '0622919473', 'Diabète', '2022-04-04', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 79/600: Reda Berrada (CE1)
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('berrada.reda-eleve@tarl.ma', 'berrada2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Reda', 'Berrada', '2019-03-28', 'CE1', 'FAKIH ABDESSALAM EZZAHRAOUI',
    '0672286717', 'parent.reda778@gmail.com', 'Fatima', 'Quartier Hay Salam, Salé', '0670316084', 'Aucune', '2023-11-17', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 80/600: Mustapha Haddad (CE1)
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('haddad.mustapha-eleve@tarl.ma', 'haddad2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Mustapha', 'Haddad', '2018-07-24', 'CE1', 'FAKIH ABDESSALAM EZZAHRAOUI',
    '0629729896', 'parent.mustapha779@gmail.com', 'Hassan', 'Quartier Tabriquet, Salé', '0623536849', 'Allergie aux arachides', '2021-02-17', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 81/600: Hind Haddad (CE1)
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('haddad.hind-eleve@tarl.ma', 'haddad2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Hind', 'Haddad', '2019-01-28', 'CE1', 'FAKIH ABDESSALAM EZZAHRAOUI',
    '0621332110', 'parent.hind780@gmail.com', 'Ahmed', 'Quartier Sidi Moussa, Salé', '0628163973', 'Allergie aux arachides', '2022-11-16', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 82/600: Youssef Rais (CE1)
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('rais.youssef-eleve@tarl.ma', 'rais2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Youssef', 'Rais', '2019-03-08', 'CE1', 'FAKIH ABDESSALAM EZZAHRAOUI',
    '0601557222', 'parent.youssef781@gmail.com', 'Ahmed', 'Quartier Sidi Moussa, Salé', '0608538276', 'Allergie pollen', '2020-12-12', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 83/600: Amina Alami (CE1)
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('alami.amina-eleve@tarl.ma', 'alami2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Amina', 'Alami', '2018-09-29', 'CE1', 'FAKIH ABDESSALAM EZZAHRAOUI',
    '0618888836', 'parent.amina782@gmail.com', 'Ahmed', 'Quartier Bettana, Salé', '0642650344', 'Allergie pollen', '2023-05-27', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 84/600: Sofia Benzineb (CE1)
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('benzineb.sofia-eleve@tarl.ma', 'benzineb2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Sofia', 'Benzineb', '2018-05-09', 'CE1', 'FAKIH ABDESSALAM EZZAHRAOUI',
    '0600090168', 'parent.sofia783@gmail.com', 'Khalid', 'Quartier Bettana, Salé', '0619281255', 'Aucune', '2023-08-17', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 85/600: Rania Alami (CE1)
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('alami.rania-eleve@tarl.ma', 'alami2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Rania', 'Alami', '2018-12-19', 'CE1', 'FAKIH ABDESSALAM EZZAHRAOUI',
    '0639470777', 'parent.rania784@gmail.com', 'Khalid', 'Quartier Tabriquet, Salé', '0612619924', 'Allergie pollen', '2024-09-17', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 86/600: Othmane Haddad (CE1)
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('haddad.othmane-eleve@tarl.ma', 'haddad2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Othmane', 'Haddad', '2018-07-12', 'CE1', 'FAKIH ABDESSALAM EZZAHRAOUI',
    '0646194862', 'parent.othmane785@gmail.com', 'Amina', 'Quartier Tabriquet, Salé', '0676810466', 'Diabète', '2023-02-01', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 87/600: Dounia El Fassi (CE1)
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('elfassi.dounia-eleve@tarl.ma', 'elfassi2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Dounia', 'El Fassi', '2018-06-06', 'CE1', 'FAKIH ABDESSALAM EZZAHRAOUI',
    '0675628330', 'parent.dounia786@gmail.com', 'Mohamed', 'Quartier Hay Salam, Salé', '0605306756', 'Allergie pollen', '2023-09-21', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 88/600: Houda Saidi (CE1)
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('saidi.houda-eleve@tarl.ma', 'saidi2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Houda', 'Saidi', '2018-09-16', 'CE1', 'FAKIH ABDESSALAM EZZAHRAOUI',
    '0609329229', 'parent.houda787@gmail.com', 'Nora', 'Quartier Sidi Moussa, Salé', '0680024864', 'Aucune', '2025-02-22', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 89/600: Zakaria Alami (CE1)
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('alami.zakaria-eleve@tarl.ma', 'alami2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Zakaria', 'Alami', '2018-12-08', 'CE1', 'FAKIH ABDESSALAM EZZAHRAOUI',
    '0671896648', 'parent.zakaria788@gmail.com', 'Mohamed', 'Quartier Hay Rahma, Salé', '0610537085', 'Aucune', '2023-08-29', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 90/600: Salma Benjelloun (CE1)
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('benjelloun.salma-eleve@tarl.ma', 'benjelloun2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Salma', 'Benjelloun', '2019-03-04', 'CE1', 'FAKIH ABDESSALAM EZZAHRAOUI',
    '0621651274', 'parent.salma789@gmail.com', 'Amina', 'Quartier Sidi Moussa, Salé', '0604747910', 'Allergie aux arachides', '2020-04-18', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 91/600: Hind Hakimi (CE1)
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('hakimi.hind-eleve@tarl.ma', 'hakimi2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Hind', 'Hakimi', '2018-04-22', 'CE1', 'FAKIH ABDESSALAM EZZAHRAOUI',
    '0610351463', 'parent.hind790@gmail.com', 'Hassan', 'Quartier Tabriquet, Salé', '0661175163', 'Diabète', '2021-08-15', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 92/600: Mehdi Oulad (CE1)
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('oulad.mehdi-eleve@tarl.ma', 'oulad2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Mehdi', 'Oulad', '2018-04-17', 'CE1', 'FAKIH ABDESSALAM EZZAHRAOUI',
    '0628229160', 'parent.mehdi791@gmail.com', 'Samira', 'Quartier Hay Rahma, Salé', '0631401243', 'Asthme léger', '2023-07-04', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 93/600: Sofiane Sbai (CE1)
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('sbai.sofiane-eleve@tarl.ma', 'sbai2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Sofiane', 'Sbai', '2018-07-05', 'CE1', 'FAKIH ABDESSALAM EZZAHRAOUI',
    '0684028853', 'parent.sofiane792@gmail.com', 'Nora', 'Quartier Hay Rahma, Salé', '0634607848', 'Aucune', '2021-05-27', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 94/600: Sara Oulad (CE1)
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('oulad.sara-eleve@tarl.ma', 'oulad2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Sara', 'Oulad', '2018-04-21', 'CE1', 'FAKIH ABDESSALAM EZZAHRAOUI',
    '0695460114', 'parent.sara793@gmail.com', 'Ahmed', 'Quartier Sidi Moussa, Salé', '0612629000', 'Diabète', '2024-07-21', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 95/600: Mehdi Fassi (CE1)
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('fassi.mehdi-eleve@tarl.ma', 'fassi2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Mehdi', 'Fassi', '2018-11-21', 'CE1', 'FAKIH ABDESSALAM EZZAHRAOUI',
    '0607077660', 'parent.mehdi794@gmail.com', 'Nora', 'Quartier Sidi Moussa, Salé', '0631642855', 'Asthme léger', '2023-05-28', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 96/600: Hind Ramdani (CE1)
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('ramdani.hind-eleve@tarl.ma', 'ramdani2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Hind', 'Ramdani', '2018-10-19', 'CE1', 'FAKIH ABDESSALAM EZZAHRAOUI',
    '0626520106', 'parent.hind795@gmail.com', 'Nora', 'Quartier Tabriquet, Salé', '0699081606', 'Asthme léger', '2022-03-24', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 97/600: Rachida Haddad (CE1)
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('haddad.rachida-eleve@tarl.ma', 'haddad2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Rachida', 'Haddad', '2018-09-22', 'CE1', 'FAKIH ABDESSALAM EZZAHRAOUI',
    '0671301603', 'parent.rachida796@gmail.com', 'Ahmed', 'Quartier Tabriquet, Salé', '0646457838', 'Diabète', '2021-04-17', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 98/600: Anas Benjelloun (CE1)
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('benjelloun.anas-eleve@tarl.ma', 'benjelloun2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Anas', 'Benjelloun', '2018-09-05', 'CE1', 'FAKIH ABDESSALAM EZZAHRAOUI',
    '0667999702', 'parent.anas797@gmail.com', 'Amina', 'Quartier Sidi Moussa, Salé', '0620471944', 'Allergie aux arachides', '2021-12-16', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 99/600: Yasmina Berrada (CE1)
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('berrada.yasmina-eleve@tarl.ma', 'berrada2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Yasmina', 'Berrada', '2019-03-26', 'CE1', 'FAKIH ABDESSALAM EZZAHRAOUI',
    '0631315533', 'parent.yasmina798@gmail.com', 'Ahmed', 'Quartier Sidi Moussa, Salé', '0641736917', 'Asthme léger', '2023-10-29', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 100/600: Ayoub Benzineb (CE1)
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('benzineb.ayoub-eleve@tarl.ma', 'benzineb2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Ayoub', 'Benzineb', '2019-01-08', 'CE1', 'FAKIH ABDESSALAM EZZAHRAOUI',
    '0633696997', 'parent.ayoub799@gmail.com', 'Ahmed', 'Quartier Hay Salam, Salé', '0639968470', 'Allergie pollen', '2022-03-30', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;


-- ========== NIVEAU CE2 (100 élèves) ==========

-- Élève 101/600: Samira Boukili (CE2)
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('boukili.samira-eleve@tarl.ma', 'boukili2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Samira', 'Boukili', '2017-07-27', 'CE2', 'FAKIH ABDESSALAM EZZAHRAOUI',
    '0647522907', 'parent.samira800@gmail.com', 'Hassan', 'Quartier Bettana, Salé', '0674477003', 'Allergie aux arachides', '2024-11-05', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 102/600: Zineb Alami (CE2)
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('alami.zineb-eleve@tarl.ma', 'alami2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Zineb', 'Alami', '2017-12-28', 'CE2', 'FAKIH ABDESSALAM EZZAHRAOUI',
    '0625642805', 'parent.zineb801@gmail.com', 'Nora', 'Quartier Bettana, Salé', '0685205647', 'Allergie pollen', '2022-06-07', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 103/600: Ikram Cherkaoui (CE2)
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('cherkaoui.ikram-eleve@tarl.ma', 'cherkaoui2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Ikram', 'Cherkaoui', '2018-02-17', 'CE2', 'FAKIH ABDESSALAM EZZAHRAOUI',
    '0642215452', 'parent.ikram802@gmail.com', 'Hassan', 'Quartier Tabriquet, Salé', '0606651339', 'Asthme léger', '2020-07-28', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 104/600: Hind Bennani (CE2)
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('bennani.hind-eleve@tarl.ma', 'bennani2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Hind', 'Bennani', '2017-10-01', 'CE2', 'FAKIH ABDESSALAM EZZAHRAOUI',
    '0623181226', 'parent.hind803@gmail.com', 'Nora', 'Quartier Hay Salam, Salé', '0672719640', 'Allergie aux arachides', '2020-10-29', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 105/600: Ilham Kabbaj (CE2)
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('kabbaj.ilham-eleve@tarl.ma', 'kabbaj2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Ilham', 'Kabbaj', '2017-08-23', 'CE2', 'FAKIH ABDESSALAM EZZAHRAOUI',
    '0687344498', 'parent.ilham804@gmail.com', 'Ahmed', 'Quartier Tabriquet, Salé', '0674127397', 'Allergie pollen', '2024-05-08', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 106/600: Zakaria Saidi (CE2)
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('saidi.zakaria-eleve@tarl.ma', 'saidi2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Zakaria', 'Saidi', '2017-10-26', 'CE2', 'FAKIH ABDESSALAM EZZAHRAOUI',
    '0645284617', 'parent.zakaria805@gmail.com', 'Amina', 'Quartier Bettana, Salé', '0614512404', 'Diabète', '2021-08-06', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 107/600: Tahar Zouiten (CE2)
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('zouiten.tahar-eleve@tarl.ma', 'zouiten2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Tahar', 'Zouiten', '2017-04-26', 'CE2', 'FAKIH ABDESSALAM EZZAHRAOUI',
    '0699581283', 'parent.tahar806@gmail.com', 'Samira', 'Quartier Tabriquet, Salé', '0611693621', 'Aucune', '2022-10-31', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 108/600: Malak Fassi (CE2)
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('fassi.malak-eleve@tarl.ma', 'fassi2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Malak', 'Fassi', '2018-01-08', 'CE2', 'FAKIH ABDESSALAM EZZAHRAOUI',
    '0651671616', 'parent.malak807@gmail.com', 'Hassan', 'Quartier Bettana, Salé', '0697447375', 'Aucune', '2022-03-10', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 109/600: Ghita Rifi (CE2)
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('rifi.ghita-eleve@tarl.ma', 'rifi2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Ghita', 'Rifi', '2018-03-19', 'CE2', 'FAKIH ABDESSALAM EZZAHRAOUI',
    '0640098234', 'parent.ghita808@gmail.com', 'Fatima', 'Quartier Hay Rahma, Salé', '0698599709', 'Allergie aux arachides', '2023-09-17', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 110/600: Ismail Sbai (CE2)
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('sbai.ismail-eleve@tarl.ma', 'sbai2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Ismail', 'Sbai', '2017-04-15', 'CE2', 'FAKIH ABDESSALAM EZZAHRAOUI',
    '0660874397', 'parent.ismail809@gmail.com', 'Khalid', 'Quartier Hay Salam, Salé', '0680775039', 'Aucune', '2024-02-27', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 111/600: Siham Hakimi (CE2)
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('hakimi.siham-eleve@tarl.ma', 'hakimi2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Siham', 'Hakimi', '2017-07-31', 'CE2', 'FAKIH ABDESSALAM EZZAHRAOUI',
    '0605557843', 'parent.siham810@gmail.com', 'Ahmed', 'Quartier Hay Rahma, Salé', '0643697132', 'Allergie aux arachides', '2020-10-12', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 112/600: Karim Zouiten (CE2)
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('zouiten.karim-eleve@tarl.ma', 'zouiten2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Karim', 'Zouiten', '2017-10-17', 'CE2', 'FAKIH ABDESSALAM EZZAHRAOUI',
    '0619695432', 'parent.karim811@gmail.com', 'Amina', 'Quartier Bettana, Salé', '0668270598', 'Diabète', '2022-08-25', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 113/600: Salma Oulad (CE2)
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('oulad.salma-eleve@tarl.ma', 'oulad2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Salma', 'Oulad', '2018-04-02', 'CE2', 'FAKIH ABDESSALAM EZZAHRAOUI',
    '0600761304', 'parent.salma812@gmail.com', 'Amina', 'Quartier Hay Salam, Salé', '0636001351', 'Allergie aux arachides', '2024-12-07', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 114/600: Aya Rais (CE2)
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('rais.aya-eleve@tarl.ma', 'rais2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Aya', 'Rais', '2017-08-06', 'CE2', 'FAKIH ABDESSALAM EZZAHRAOUI',
    '0635786183', 'parent.aya813@gmail.com', 'Nora', 'Quartier Bettana, Salé', '0699800273', 'Asthme léger', '2022-02-03', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 115/600: Asmae El Haq (CE2)
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('elhaq.asmae-eleve@tarl.ma', 'elhaq2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Asmae', 'El Haq', '2018-01-13', 'CE2', 'FAKIH ABDESSALAM EZZAHRAOUI',
    '0650943024', 'parent.asmae814@gmail.com', 'Fatima', 'Quartier Hay Salam, Salé', '0674038075', 'Aucune', '2024-08-25', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 116/600: Zakaria Haddad (CE2)
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('haddad.zakaria-eleve@tarl.ma', 'haddad2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Zakaria', 'Haddad', '2017-09-06', 'CE2', 'FAKIH ABDESSALAM EZZAHRAOUI',
    '0678411315', 'parent.zakaria815@gmail.com', 'Ahmed', 'Quartier Hay Rahma, Salé', '0649383334', 'Aucune', '2024-09-04', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 117/600: Rayan Chraibi (CE2)
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('chraibi.rayan-eleve@tarl.ma', 'chraibi2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Rayan', 'Chraibi', '2017-12-12', 'CE2', 'FAKIH ABDESSALAM EZZAHRAOUI',
    '0687691098', 'parent.rayan816@gmail.com', 'Samira', 'Quartier Tabriquet, Salé', '0680278063', 'Diabète', '2021-07-02', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 118/600: Samira El Fassi (CE2)
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('elfassi.samira-eleve@tarl.ma', 'elfassi2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Samira', 'El Fassi', '2018-03-06', 'CE2', 'FAKIH ABDESSALAM EZZAHRAOUI',
    '0677982265', 'parent.samira817@gmail.com', 'Fatima', 'Quartier Bettana, Salé', '0604541981', 'Diabète', '2022-06-12', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 119/600: Reda Toumi (CE2)
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('toumi.reda-eleve@tarl.ma', 'toumi2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Reda', 'Toumi', '2018-02-04', 'CE2', 'FAKIH ABDESSALAM EZZAHRAOUI',
    '0698015457', 'parent.reda818@gmail.com', 'Khalid', 'Quartier Sidi Moussa, Salé', '0673252712', 'Allergie pollen', '2023-11-21', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 120/600: Yasmina Chraibi (CE2)
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('chraibi.yasmina-eleve@tarl.ma', 'chraibi2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Yasmina', 'Chraibi', '2018-01-18', 'CE2', 'FAKIH ABDESSALAM EZZAHRAOUI',
    '0697364143', 'parent.yasmina819@gmail.com', 'Samira', 'Quartier Bettana, Salé', '0647820972', 'Allergie pollen', '2020-12-12', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 121/600: Zineb Chraibi (CE2)
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('chraibi.zineb-eleve@tarl.ma', 'chraibi2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Zineb', 'Chraibi', '2017-07-23', 'CE2', 'FAKIH ABDESSALAM EZZAHRAOUI',
    '0646227624', 'parent.zineb820@gmail.com', 'Mohamed', 'Quartier Hay Rahma, Salé', '0650679918', 'Allergie pollen', '2025-01-08', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 122/600: Rania Berrada (CE2)
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('berrada.rania-eleve@tarl.ma', 'berrada2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Rania', 'Berrada', '2017-11-09', 'CE2', 'FAKIH ABDESSALAM EZZAHRAOUI',
    '0672025129', 'parent.rania821@gmail.com', 'Hassan', 'Quartier Bettana, Salé', '0627215987', 'Allergie aux arachides', '2020-09-23', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 123/600: Mohamed Faqihi (CE2)
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('faqihi.mohamed-eleve@tarl.ma', 'faqihi2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Mohamed', 'Faqihi', '2017-06-06', 'CE2', 'FAKIH ABDESSALAM EZZAHRAOUI',
    '0651005277', 'parent.mohamed822@gmail.com', 'Khalid', 'Quartier Hay Rahma, Salé', '0697016375', 'Diabète', '2022-05-18', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 124/600: Saad Tahiri (CE2)
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('tahiri.saad-eleve@tarl.ma', 'tahiri2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Saad', 'Tahiri', '2017-06-14', 'CE2', 'FAKIH ABDESSALAM EZZAHRAOUI',
    '0667948576', 'parent.saad823@gmail.com', 'Ahmed', 'Quartier Hay Salam, Salé', '0685499728', 'Asthme léger', '2020-09-02', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 125/600: Ghita El Fassi (CE2)
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('elfassi.ghita-eleve@tarl.ma', 'elfassi2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Ghita', 'El Fassi', '2018-02-16', 'CE2', 'FAKIH ABDESSALAM EZZAHRAOUI',
    '0645956178', 'parent.ghita824@gmail.com', 'Nora', 'Quartier Bettana, Salé', '0607247619', 'Diabète', '2024-10-29', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 126/600: Khalid Kabbaj (CE2)
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('kabbaj.khalid-eleve@tarl.ma', 'kabbaj2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Khalid', 'Kabbaj', '2017-10-08', 'CE2', 'FAKIH ABDESSALAM EZZAHRAOUI',
    '0638766608', 'parent.khalid825@gmail.com', 'Ahmed', 'Quartier Hay Rahma, Salé', '0621229677', 'Diabète', '2021-03-29', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 127/600: Hicham Maaroufi (CE2)
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('maaroufi.hicham-eleve@tarl.ma', 'maaroufi2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Hicham', 'Maaroufi', '2017-07-31', 'CE2', 'FAKIH ABDESSALAM EZZAHRAOUI',
    '0678104883', 'parent.hicham826@gmail.com', 'Amina', 'Quartier Tabriquet, Salé', '0635764847', 'Aucune', '2021-04-21', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 128/600: Aya Kabbaj (CE2)
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('kabbaj.aya-eleve@tarl.ma', 'kabbaj2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Aya', 'Kabbaj', '2017-04-14', 'CE2', 'FAKIH ABDESSALAM EZZAHRAOUI',
    '0671046866', 'parent.aya827@gmail.com', 'Mohamed', 'Quartier Hay Salam, Salé', '0639506995', 'Allergie aux arachides', '2022-11-21', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 129/600: Sara Zouiten (CE2)
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('zouiten.sara-eleve@tarl.ma', 'zouiten2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Sara', 'Zouiten', '2017-05-24', 'CE2', 'FAKIH ABDESSALAM EZZAHRAOUI',
    '0634228024', 'parent.sara828@gmail.com', 'Nora', 'Quartier Hay Salam, Salé', '0632064924', 'Asthme léger', '2024-08-16', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 130/600: Hamza Saidi (CE2)
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('saidi.hamza-eleve@tarl.ma', 'saidi2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Hamza', 'Saidi', '2018-01-19', 'CE2', 'FAKIH ABDESSALAM EZZAHRAOUI',
    '0663124894', 'parent.hamza829@gmail.com', 'Amina', 'Quartier Hay Rahma, Salé', '0610969461', 'Aucune', '2024-05-12', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 131/600: Laila Benzineb (CE2)
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('benzineb.laila-eleve@tarl.ma', 'benzineb2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Laila', 'Benzineb', '2018-02-23', 'CE2', 'FAKIH ABDESSALAM EZZAHRAOUI',
    '0639997493', 'parent.laila830@gmail.com', 'Fatima', 'Quartier Tabriquet, Salé', '0641220251', 'Aucune', '2020-12-06', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 132/600: Hassan Cherkaoui (CE2)
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('cherkaoui.hassan-eleve@tarl.ma', 'cherkaoui2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Hassan', 'Cherkaoui', '2018-02-17', 'CE2', 'FAKIH ABDESSALAM EZZAHRAOUI',
    '0652825086', 'parent.hassan831@gmail.com', 'Hassan', 'Quartier Bettana, Salé', '0696231937', 'Asthme léger', '2022-11-07', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 133/600: Nora Oulad (CE2)
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('oulad.nora-eleve@tarl.ma', 'oulad2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Nora', 'Oulad', '2017-10-02', 'CE2', 'FAKIH ABDESSALAM EZZAHRAOUI',
    '0677133206', 'parent.nora832@gmail.com', 'Fatima', 'Quartier Hay Rahma, Salé', '0663663676', 'Diabète', '2021-04-26', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 134/600: Othmane El Idrissi (CE2)
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('elidrissi.othmane-eleve@tarl.ma', 'elidrissi2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Othmane', 'El Idrissi', '2017-12-02', 'CE2', 'FAKIH ABDESSALAM EZZAHRAOUI',
    '0633501510', 'parent.othmane833@gmail.com', 'Hassan', 'Quartier Sidi Moussa, Salé', '0652376838', 'Allergie aux arachides', '2022-02-06', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 135/600: Soukaina Kabbaj (CE2)
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('kabbaj.soukaina-eleve@tarl.ma', 'kabbaj2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Soukaina', 'Kabbaj', '2017-07-21', 'CE2', 'FAKIH ABDESSALAM EZZAHRAOUI',
    '0677410544', 'parent.soukaina834@gmail.com', 'Fatima', 'Quartier Hay Rahma, Salé', '0632904541', 'Allergie aux arachides', '2025-01-26', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 136/600: Yacine Chakiri (CE2)
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('chakiri.yacine-eleve@tarl.ma', 'chakiri2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Yacine', 'Chakiri', '2017-12-15', 'CE2', 'FAKIH ABDESSALAM EZZAHRAOUI',
    '0669855188', 'parent.yacine835@gmail.com', 'Mohamed', 'Quartier Sidi Moussa, Salé', '0665803189', 'Asthme léger', '2024-06-07', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 137/600: Rachida Oulad (CE2)
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('oulad.rachida-eleve@tarl.ma', 'oulad2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Rachida', 'Oulad', '2018-02-06', 'CE2', 'FAKIH ABDESSALAM EZZAHRAOUI',
    '0614696044', 'parent.rachida836@gmail.com', 'Fatima', 'Quartier Bettana, Salé', '0691363256', 'Allergie aux arachides', '2022-07-10', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 138/600: Bilal Hakimi (CE2)
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('hakimi.bilal-eleve@tarl.ma', 'hakimi2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Bilal', 'Hakimi', '2017-08-23', 'CE2', 'FAKIH ABDESSALAM EZZAHRAOUI',
    '0687675664', 'parent.bilal837@gmail.com', 'Mohamed', 'Quartier Hay Rahma, Salé', '0655483720', 'Asthme léger', '2024-01-01', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 139/600: Sofiane Kabbaj (CE2)
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('kabbaj.sofiane-eleve@tarl.ma', 'kabbaj2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Sofiane', 'Kabbaj', '2017-08-05', 'CE2', 'FAKIH ABDESSALAM EZZAHRAOUI',
    '0685426151', 'parent.sofiane838@gmail.com', 'Samira', 'Quartier Sidi Moussa, Salé', '0684646049', 'Diabète', '2024-01-22', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 140/600: Othmane Chakiri (CE2)
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('chakiri.othmane-eleve@tarl.ma', 'chakiri2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Othmane', 'Chakiri', '2018-01-31', 'CE2', 'FAKIH ABDESSALAM EZZAHRAOUI',
    '0639557552', 'parent.othmane839@gmail.com', 'Nora', 'Quartier Hay Rahma, Salé', '0611309130', 'Aucune', '2023-08-04', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 141/600: Sofia Chakiri (CE2)
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('chakiri.sofia-eleve@tarl.ma', 'chakiri2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Sofia', 'Chakiri', '2017-08-10', 'CE2', 'FAKIH ABDESSALAM EZZAHRAOUI',
    '0610352726', 'parent.sofia840@gmail.com', 'Ahmed', 'Quartier Hay Salam, Salé', '0601087549', 'Aucune', '2023-05-25', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 142/600: Ilham Cherkaoui (CE2)
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('cherkaoui.ilham-eleve@tarl.ma', 'cherkaoui2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Ilham', 'Cherkaoui', '2017-11-02', 'CE2', 'FAKIH ABDESSALAM EZZAHRAOUI',
    '0658724710', 'parent.ilham841@gmail.com', 'Mohamed', 'Quartier Hay Rahma, Salé', '0648470204', 'Aucune', '2022-02-12', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 143/600: Nadir El Idrissi (CE2)
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('elidrissi.nadir-eleve@tarl.ma', 'elidrissi2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Nadir', 'El Idrissi', '2017-09-25', 'CE2', 'FAKIH ABDESSALAM EZZAHRAOUI',
    '0686383298', 'parent.nadir842@gmail.com', 'Fatima', 'Quartier Bettana, Salé', '0671299606', 'Allergie aux arachides', '2022-07-25', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 144/600: Nora Boukili (CE2)
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('boukili.nora-eleve@tarl.ma', 'boukili2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Nora', 'Boukili', '2017-09-28', 'CE2', 'FAKIH ABDESSALAM EZZAHRAOUI',
    '0699779089', 'parent.nora843@gmail.com', 'Nora', 'Quartier Bettana, Salé', '0620138634', 'Diabète', '2020-08-26', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 145/600: Othmane Mouhoub (CE2)
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('mouhoub.othmane-eleve@tarl.ma', 'mouhoub2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Othmane', 'Mouhoub', '2017-12-11', 'CE2', 'FAKIH ABDESSALAM EZZAHRAOUI',
    '0623794674', 'parent.othmane844@gmail.com', 'Ahmed', 'Quartier Sidi Moussa, Salé', '0660385499', 'Allergie aux arachides', '2022-12-16', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 146/600: Hicham Alami (CE2)
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('alami.hicham-eleve@tarl.ma', 'alami2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Hicham', 'Alami', '2018-01-08', 'CE2', 'FAKIH ABDESSALAM EZZAHRAOUI',
    '0643189075', 'parent.hicham845@gmail.com', 'Samira', 'Quartier Hay Salam, Salé', '0629002387', 'Allergie pollen', '2023-09-16', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 147/600: Salma Zouiten (CE2)
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('zouiten.salma-eleve@tarl.ma', 'zouiten2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Salma', 'Zouiten', '2017-11-23', 'CE2', 'FAKIH ABDESSALAM EZZAHRAOUI',
    '0625021272', 'parent.salma846@gmail.com', 'Amina', 'Quartier Hay Rahma, Salé', '0606654280', 'Aucune', '2024-11-25', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 148/600: Soukaina Cherkaoui (CE2)
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('cherkaoui.soukaina-eleve@tarl.ma', 'cherkaoui2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Soukaina', 'Cherkaoui', '2017-10-01', 'CE2', 'FAKIH ABDESSALAM EZZAHRAOUI',
    '0656387164', 'parent.soukaina847@gmail.com', 'Hassan', 'Quartier Hay Salam, Salé', '0662852068', 'Diabète', '2020-12-20', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 149/600: Asmae Rifi (CE2)
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('rifi.asmae-eleve@tarl.ma', 'rifi2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Asmae', 'Rifi', '2018-03-02', 'CE2', 'FAKIH ABDESSALAM EZZAHRAOUI',
    '0637704395', 'parent.asmae848@gmail.com', 'Fatima', 'Quartier Bettana, Salé', '0658723643', 'Diabète', '2024-06-28', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 150/600: Houda Cherkaoui (CE2)
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('cherkaoui.houda-eleve@tarl.ma', 'cherkaoui2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Houda', 'Cherkaoui', '2017-10-09', 'CE2', 'FAKIH ABDESSALAM EZZAHRAOUI',
    '0694398248', 'parent.houda849@gmail.com', 'Ahmed', 'Quartier Bettana, Salé', '0615526123', 'Allergie pollen', '2024-12-12', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 151/600: Imane Bensaid (CE2)
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('bensaid.imane-eleve@tarl.ma', 'bensaid2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Imane', 'Bensaid', '2017-07-26', 'CE2', 'FAKIH ABDESSALAM EZZAHRAOUI',
    '0614141653', 'parent.imane850@gmail.com', 'Nora', 'Quartier Hay Salam, Salé', '0604113787', 'Asthme léger', '2022-06-03', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 152/600: Laila Hakimi (CE2)
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('hakimi.laila-eleve@tarl.ma', 'hakimi2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Laila', 'Hakimi', '2017-11-22', 'CE2', 'FAKIH ABDESSALAM EZZAHRAOUI',
    '0640212157', 'parent.laila851@gmail.com', 'Khalid', 'Quartier Bettana, Salé', '0658006346', 'Allergie aux arachides', '2025-02-05', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 153/600: Bilal Benjelloun (CE2)
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('benjelloun.bilal-eleve@tarl.ma', 'benjelloun2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Bilal', 'Benjelloun', '2017-12-27', 'CE2', 'FAKIH ABDESSALAM EZZAHRAOUI',
    '0643212064', 'parent.bilal852@gmail.com', 'Ahmed', 'Quartier Bettana, Salé', '0639357810', 'Diabète', '2025-03-21', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 154/600: Siham Amrani (CE2)
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('amrani.siham-eleve@tarl.ma', 'amrani2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Siham', 'Amrani', '2017-10-13', 'CE2', 'FAKIH ABDESSALAM EZZAHRAOUI',
    '0623435823', 'parent.siham853@gmail.com', 'Mohamed', 'Quartier Hay Salam, Salé', '0660748717', 'Diabète', '2021-12-03', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 155/600: Nora Maaroufi (CE2)
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('maaroufi.nora-eleve@tarl.ma', 'maaroufi2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Nora', 'Maaroufi', '2017-12-15', 'CE2', 'FAKIH ABDESSALAM EZZAHRAOUI',
    '0619711145', 'parent.nora854@gmail.com', 'Samira', 'Quartier Bettana, Salé', '0649071221', 'Aucune', '2021-09-27', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 156/600: Lina Oulad (CE2)
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('oulad.lina-eleve@tarl.ma', 'oulad2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Lina', 'Oulad', '2017-10-16', 'CE2', 'FAKIH ABDESSALAM EZZAHRAOUI',
    '0675196554', 'parent.lina855@gmail.com', 'Amina', 'Quartier Tabriquet, Salé', '0603784446', 'Asthme léger', '2020-07-13', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 157/600: Adil Rifi (CE2)
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('rifi.adil-eleve@tarl.ma', 'rifi2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Adil', 'Rifi', '2017-09-09', 'CE2', 'FAKIH ABDESSALAM EZZAHRAOUI',
    '0605034719', 'parent.adil856@gmail.com', 'Fatima', 'Quartier Hay Rahma, Salé', '0625210280', 'Aucune', '2021-04-05', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 158/600: Hassan Amrani (CE2)
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('amrani.hassan-eleve@tarl.ma', 'amrani2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Hassan', 'Amrani', '2017-11-13', 'CE2', 'FAKIH ABDESSALAM EZZAHRAOUI',
    '0663632148', 'parent.hassan857@gmail.com', 'Ahmed', 'Quartier Hay Salam, Salé', '0624170382', 'Aucune', '2024-10-30', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 159/600: Sofia Rifi (CE2)
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('rifi.sofia-eleve@tarl.ma', 'rifi2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Sofia', 'Rifi', '2017-05-28', 'CE2', 'FAKIH ABDESSALAM EZZAHRAOUI',
    '0664437995', 'parent.sofia858@gmail.com', 'Fatima', 'Quartier Tabriquet, Salé', '0625528332', 'Diabète', '2021-01-02', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 160/600: Ilyas Mouhoub (CE2)
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('mouhoub.ilyas-eleve@tarl.ma', 'mouhoub2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Ilyas', 'Mouhoub', '2018-01-27', 'CE2', 'FAKIH ABDESSALAM EZZAHRAOUI',
    '0615047064', 'parent.ilyas859@gmail.com', 'Mohamed', 'Quartier Tabriquet, Salé', '0631653952', 'Allergie aux arachides', '2023-02-19', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 161/600: Hind El Fassi (CE2)
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('elfassi.hind-eleve@tarl.ma', 'elfassi2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Hind', 'El Fassi', '2018-01-19', 'CE2', 'FAKIH ABDESSALAM EZZAHRAOUI',
    '0642893465', 'parent.hind860@gmail.com', 'Mohamed', 'Quartier Sidi Moussa, Salé', '0642756201', 'Allergie pollen', '2023-09-06', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 162/600: Dounia Tahiri (CE2)
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('tahiri.dounia-eleve@tarl.ma', 'tahiri2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Dounia', 'Tahiri', '2017-06-27', 'CE2', 'FAKIH ABDESSALAM EZZAHRAOUI',
    '0684870372', 'parent.dounia861@gmail.com', 'Hassan', 'Quartier Hay Salam, Salé', '0675561963', 'Diabète', '2024-09-11', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 163/600: Houda Mouhoub (CE2)
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('mouhoub.houda-eleve@tarl.ma', 'mouhoub2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Houda', 'Mouhoub', '2017-10-07', 'CE2', 'FAKIH ABDESSALAM EZZAHRAOUI',
    '0628318074', 'parent.houda862@gmail.com', 'Fatima', 'Quartier Tabriquet, Salé', '0654555572', 'Diabète', '2022-08-06', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 164/600: Kenza Bensaid (CE2)
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('bensaid.kenza-eleve@tarl.ma', 'bensaid2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Kenza', 'Bensaid', '2017-11-30', 'CE2', 'FAKIH ABDESSALAM EZZAHRAOUI',
    '0673779164', 'parent.kenza863@gmail.com', 'Khalid', 'Quartier Hay Salam, Salé', '0690006459', 'Diabète', '2020-07-14', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 165/600: Meryem Rais (CE2)
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('rais.meryem-eleve@tarl.ma', 'rais2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Meryem', 'Rais', '2017-12-15', 'CE2', 'FAKIH ABDESSALAM EZZAHRAOUI',
    '0682709325', 'parent.meryem864@gmail.com', 'Khalid', 'Quartier Hay Rahma, Salé', '0672743767', 'Diabète', '2020-06-07', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 166/600: Wafae Bennani (CE2)
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('bennani.wafae-eleve@tarl.ma', 'bennani2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Wafae', 'Bennani', '2018-01-23', 'CE2', 'FAKIH ABDESSALAM EZZAHRAOUI',
    '0644357229', 'parent.wafae865@gmail.com', 'Samira', 'Quartier Hay Rahma, Salé', '0655879364', 'Allergie aux arachides', '2021-06-13', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 167/600: Karim Maaroufi (CE2)
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('maaroufi.karim-eleve@tarl.ma', 'maaroufi2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Karim', 'Maaroufi', '2017-11-26', 'CE2', 'FAKIH ABDESSALAM EZZAHRAOUI',
    '0673938048', 'parent.karim866@gmail.com', 'Nora', 'Quartier Hay Salam, Salé', '0641802903', 'Aucune', '2021-07-10', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 168/600: Amine Benzineb (CE2)
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('benzineb.amine-eleve@tarl.ma', 'benzineb2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Amine', 'Benzineb', '2017-05-12', 'CE2', 'FAKIH ABDESSALAM EZZAHRAOUI',
    '0694606971', 'parent.amine867@gmail.com', 'Hassan', 'Quartier Hay Rahma, Salé', '0696327763', 'Diabète', '2021-12-09', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 169/600: Samira Maaroufi (CE2)
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('maaroufi.samira-eleve@tarl.ma', 'maaroufi2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Samira', 'Maaroufi', '2017-07-17', 'CE2', 'FAKIH ABDESSALAM EZZAHRAOUI',
    '0664415078', 'parent.samira868@gmail.com', 'Mohamed', 'Quartier Tabriquet, Salé', '0605712021', 'Allergie aux arachides', '2023-06-19', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 170/600: Abdelaziz Oulad (CE2)
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('oulad.abdelaziz-eleve@tarl.ma', 'oulad2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Abdelaziz', 'Oulad', '2018-03-16', 'CE2', 'FAKIH ABDESSALAM EZZAHRAOUI',
    '0607466101', 'parent.abdelaziz869@gmail.com', 'Fatima', 'Quartier Bettana, Salé', '0629214389', 'Allergie pollen', '2022-08-30', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 171/600: Reda Chakiri (CE2)
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('chakiri.reda-eleve@tarl.ma', 'chakiri2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Reda', 'Chakiri', '2017-08-03', 'CE2', 'FAKIH ABDESSALAM EZZAHRAOUI',
    '0621656712', 'parent.reda870@gmail.com', 'Mohamed', 'Quartier Tabriquet, Salé', '0613764046', 'Allergie aux arachides', '2022-08-04', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 172/600: Ghita Toumi (CE2)
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('toumi.ghita-eleve@tarl.ma', 'toumi2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Ghita', 'Toumi', '2017-10-07', 'CE2', 'FAKIH ABDESSALAM EZZAHRAOUI',
    '0648638033', 'parent.ghita871@gmail.com', 'Nora', 'Quartier Tabriquet, Salé', '0677394748', 'Allergie aux arachides', '2024-01-12', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 173/600: Nabil Tahiri (CE2)
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('tahiri.nabil-eleve@tarl.ma', 'tahiri2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Nabil', 'Tahiri', '2018-02-03', 'CE2', 'FAKIH ABDESSALAM EZZAHRAOUI',
    '0685951939', 'parent.nabil872@gmail.com', 'Samira', 'Quartier Bettana, Salé', '0608049298', 'Aucune', '2024-06-27', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 174/600: Ilham Chakiri (CE2)
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('chakiri.ilham-eleve@tarl.ma', 'chakiri2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Ilham', 'Chakiri', '2018-03-20', 'CE2', 'FAKIH ABDESSALAM EZZAHRAOUI',
    '0681776599', 'parent.ilham873@gmail.com', 'Ahmed', 'Quartier Hay Rahma, Salé', '0674075398', 'Allergie aux arachides', '2025-02-01', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 175/600: Ikram Ramdani (CE2)
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('ramdani.ikram-eleve@tarl.ma', 'ramdani2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Ikram', 'Ramdani', '2017-06-21', 'CE2', 'FAKIH ABDESSALAM EZZAHRAOUI',
    '0639754281', 'parent.ikram874@gmail.com', 'Nora', 'Quartier Tabriquet, Salé', '0658170770', 'Asthme léger', '2022-12-20', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 176/600: Zakaria Tahiri (CE2)
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('tahiri.zakaria-eleve@tarl.ma', 'tahiri2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Zakaria', 'Tahiri', '2018-02-19', 'CE2', 'FAKIH ABDESSALAM EZZAHRAOUI',
    '0624748156', 'parent.zakaria875@gmail.com', 'Mohamed', 'Quartier Hay Salam, Salé', '0667875269', 'Allergie pollen', '2020-10-15', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 177/600: Rayan Amrani (CE2)
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('amrani.rayan-eleve@tarl.ma', 'amrani2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Rayan', 'Amrani', '2018-02-26', 'CE2', 'FAKIH ABDESSALAM EZZAHRAOUI',
    '0638493224', 'parent.rayan876@gmail.com', 'Khalid', 'Quartier Sidi Moussa, Salé', '0608659109', 'Asthme léger', '2022-02-16', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 178/600: Abdelaziz Hakimi (CE2)
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('hakimi.abdelaziz-eleve@tarl.ma', 'hakimi2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Abdelaziz', 'Hakimi', '2017-10-15', 'CE2', 'FAKIH ABDESSALAM EZZAHRAOUI',
    '0661952766', 'parent.abdelaziz877@gmail.com', 'Samira', 'Quartier Tabriquet, Salé', '0657459721', 'Asthme léger', '2024-09-16', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 179/600: Sofia El Idrissi (CE2)
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('elidrissi.sofia-eleve@tarl.ma', 'elidrissi2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Sofia', 'El Idrissi', '2018-02-18', 'CE2', 'FAKIH ABDESSALAM EZZAHRAOUI',
    '0630960431', 'parent.sofia878@gmail.com', 'Hassan', 'Quartier Hay Rahma, Salé', '0612115864', 'Allergie pollen', '2024-06-26', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 180/600: Siham Rifi (CE2)
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('rifi.siham-eleve@tarl.ma', 'rifi2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Siham', 'Rifi', '2017-05-14', 'CE2', 'FAKIH ABDESSALAM EZZAHRAOUI',
    '0659150458', 'parent.siham879@gmail.com', 'Mohamed', 'Quartier Hay Salam, Salé', '0623797619', 'Asthme léger', '2024-03-19', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 181/600: Omar Maaroufi (CE2)
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('maaroufi.omar-eleve@tarl.ma', 'maaroufi2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Omar', 'Maaroufi', '2018-04-02', 'CE2', 'FAKIH ABDESSALAM EZZAHRAOUI',
    '0689218023', 'parent.omar880@gmail.com', 'Mohamed', 'Quartier Bettana, Salé', '0617379089', 'Allergie pollen', '2025-03-09', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 182/600: Karim Alami (CE2)
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('alami.karim-eleve@tarl.ma', 'alami2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Karim', 'Alami', '2017-11-07', 'CE2', 'FAKIH ABDESSALAM EZZAHRAOUI',
    '0661258700', 'parent.karim881@gmail.com', 'Khalid', 'Quartier Tabriquet, Salé', '0636229604', 'Diabète', '2021-12-19', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 183/600: Malak Faqihi (CE2)
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('faqihi.malak-eleve@tarl.ma', 'faqihi2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Malak', 'Faqihi', '2018-02-03', 'CE2', 'FAKIH ABDESSALAM EZZAHRAOUI',
    '0604907847', 'parent.malak882@gmail.com', 'Ahmed', 'Quartier Bettana, Salé', '0650529992', 'Allergie aux arachides', '2021-05-20', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 184/600: Adam Rifi (CE2)
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('rifi.adam-eleve@tarl.ma', 'rifi2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Adam', 'Rifi', '2017-11-11', 'CE2', 'FAKIH ABDESSALAM EZZAHRAOUI',
    '0672441336', 'parent.adam883@gmail.com', 'Hassan', 'Quartier Hay Salam, Salé', '0619747233', 'Allergie pollen', '2021-06-23', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 185/600: Bilal Kabbaj (CE2)
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('kabbaj.bilal-eleve@tarl.ma', 'kabbaj2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Bilal', 'Kabbaj', '2017-06-25', 'CE2', 'FAKIH ABDESSALAM EZZAHRAOUI',
    '0692373376', 'parent.bilal884@gmail.com', 'Khalid', 'Quartier Tabriquet, Salé', '0615192999', 'Allergie aux arachides', '2025-01-30', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 186/600: Ikram Mouhoub (CE2)
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('mouhoub.ikram-eleve@tarl.ma', 'mouhoub2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Ikram', 'Mouhoub', '2017-10-12', 'CE2', 'FAKIH ABDESSALAM EZZAHRAOUI',
    '0695573294', 'parent.ikram885@gmail.com', 'Hassan', 'Quartier Hay Salam, Salé', '0641670626', 'Allergie aux arachides', '2024-08-14', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 187/600: Hicham Bennani (CE2)
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('bennani.hicham-eleve@tarl.ma', 'bennani2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Hicham', 'Bennani', '2018-01-05', 'CE2', 'FAKIH ABDESSALAM EZZAHRAOUI',
    '0635283469', 'parent.hicham886@gmail.com', 'Amina', 'Quartier Hay Salam, Salé', '0638175213', 'Asthme léger', '2024-01-28', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 188/600: Zakaria Bennani (CE2)
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('bennani.zakaria-eleve@tarl.ma', 'bennani2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Zakaria', 'Bennani', '2017-06-25', 'CE2', 'FAKIH ABDESSALAM EZZAHRAOUI',
    '0647250656', 'parent.zakaria887@gmail.com', 'Ahmed', 'Quartier Sidi Moussa, Salé', '0612967148', 'Allergie pollen', '2021-01-21', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 189/600: Meryem Hakimi (CE2)
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('hakimi.meryem-eleve@tarl.ma', 'hakimi2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Meryem', 'Hakimi', '2018-02-09', 'CE2', 'FAKIH ABDESSALAM EZZAHRAOUI',
    '0679787956', 'parent.meryem888@gmail.com', 'Khalid', 'Quartier Tabriquet, Salé', '0689495326', 'Diabète', '2024-07-20', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 190/600: Tahar Rais (CE2)
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('rais.tahar-eleve@tarl.ma', 'rais2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Tahar', 'Rais', '2017-09-20', 'CE2', 'FAKIH ABDESSALAM EZZAHRAOUI',
    '0685771713', 'parent.tahar889@gmail.com', 'Samira', 'Quartier Tabriquet, Salé', '0604726939', 'Allergie aux arachides', '2021-05-25', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 191/600: Amine El Haq (CE2)
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('elhaq.amine-eleve@tarl.ma', 'elhaq2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Amine', 'El Haq', '2017-12-28', 'CE2', 'FAKIH ABDESSALAM EZZAHRAOUI',
    '0622915287', 'parent.amine890@gmail.com', 'Hassan', 'Quartier Sidi Moussa, Salé', '0621538159', 'Aucune', '2021-11-08', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 192/600: Ilham Benjelloun (CE2)
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('benjelloun.ilham-eleve@tarl.ma', 'benjelloun2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Ilham', 'Benjelloun', '2017-09-28', 'CE2', 'FAKIH ABDESSALAM EZZAHRAOUI',
    '0668865107', 'parent.ilham891@gmail.com', 'Ahmed', 'Quartier Bettana, Salé', '0677610240', 'Aucune', '2023-04-21', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 193/600: Hicham Boukili (CE2)
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('boukili.hicham-eleve@tarl.ma', 'boukili2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Hicham', 'Boukili', '2017-05-29', 'CE2', 'FAKIH ABDESSALAM EZZAHRAOUI',
    '0678896704', 'parent.hicham892@gmail.com', 'Samira', 'Quartier Hay Salam, Salé', '0646481099', 'Allergie aux arachides', '2022-12-28', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 194/600: Fatima Toumi (CE2)
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('toumi.fatima-eleve@tarl.ma', 'toumi2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Fatima', 'Toumi', '2017-11-08', 'CE2', 'FAKIH ABDESSALAM EZZAHRAOUI',
    '0675794608', 'parent.fatima893@gmail.com', 'Nora', 'Quartier Sidi Moussa, Salé', '0674951481', 'Diabète', '2022-04-03', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 195/600: Mustapha Amrani (CE2)
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('amrani.mustapha-eleve@tarl.ma', 'amrani2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Mustapha', 'Amrani', '2018-03-24', 'CE2', 'FAKIH ABDESSALAM EZZAHRAOUI',
    '0633423905', 'parent.mustapha894@gmail.com', 'Samira', 'Quartier Sidi Moussa, Salé', '0669488417', 'Asthme léger', '2024-03-15', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 196/600: Mohamed El Haq (CE2)
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('elhaq.mohamed-eleve@tarl.ma', 'elhaq2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Mohamed', 'El Haq', '2017-07-19', 'CE2', 'FAKIH ABDESSALAM EZZAHRAOUI',
    '0635580889', 'parent.mohamed895@gmail.com', 'Ahmed', 'Quartier Hay Salam, Salé', '0609841008', 'Allergie aux arachides', '2024-02-06', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 197/600: Nora Benzineb (CE2)
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('benzineb.nora-eleve@tarl.ma', 'benzineb2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Nora', 'Benzineb', '2018-02-06', 'CE2', 'FAKIH ABDESSALAM EZZAHRAOUI',
    '0643145054', 'parent.nora896@gmail.com', 'Mohamed', 'Quartier Tabriquet, Salé', '0622625080', 'Aucune', '2021-06-04', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 198/600: Yacine Benjelloun (CE2)
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('benjelloun.yacine-eleve@tarl.ma', 'benjelloun2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Yacine', 'Benjelloun', '2017-06-19', 'CE2', 'FAKIH ABDESSALAM EZZAHRAOUI',
    '0616505720', 'parent.yacine897@gmail.com', 'Amina', 'Quartier Bettana, Salé', '0608667357', 'Asthme léger', '2021-07-25', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 199/600: Amine Kabbaj (CE2)
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('kabbaj.amine-eleve@tarl.ma', 'kabbaj2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Amine', 'Kabbaj', '2017-06-10', 'CE2', 'FAKIH ABDESSALAM EZZAHRAOUI',
    '0601269120', 'parent.amine898@gmail.com', 'Mohamed', 'Quartier Hay Salam, Salé', '0633262401', 'Aucune', '2023-09-19', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 200/600: Nora Cherkaoui (CE2)
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('cherkaoui.nora-eleve@tarl.ma', 'cherkaoui2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Nora', 'Cherkaoui', '2017-06-26', 'CE2', 'FAKIH ABDESSALAM EZZAHRAOUI',
    '0612300088', 'parent.nora899@gmail.com', 'Nora', 'Quartier Hay Salam, Salé', '0675884002', 'Aucune', '2021-04-03', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;


-- ========== NIVEAU CE3 (100 élèves) ==========

-- Élève 201/600: Soukaina El Idrissi (CE3)
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('elidrissi.soukaina-eleve@tarl.ma', 'elidrissi2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Soukaina', 'El Idrissi', '2016-08-11', 'CE3', 'FAKIH ABDESSALAM EZZAHRAOUI',
    '0608783265', 'parent.soukaina900@gmail.com', 'Nora', 'Quartier Hay Rahma, Salé', '0644928592', 'Asthme léger', '2023-09-12', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 202/600: Nabil Bennani (CE3)
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('bennani.nabil-eleve@tarl.ma', 'bennani2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Nabil', 'Bennani', '2016-05-13', 'CE3', 'FAKIH ABDESSALAM EZZAHRAOUI',
    '0644718888', 'parent.nabil901@gmail.com', 'Amina', 'Quartier Hay Rahma, Salé', '0682966783', 'Allergie aux arachides', '2021-06-27', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 203/600: Omar Rais (CE3)
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('rais.omar-eleve@tarl.ma', 'rais2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Omar', 'Rais', '2017-01-13', 'CE3', 'FAKIH ABDESSALAM EZZAHRAOUI',
    '0694075947', 'parent.omar902@gmail.com', 'Khalid', 'Quartier Bettana, Salé', '0658270191', 'Allergie aux arachides', '2024-02-03', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 204/600: Mehdi Haddad (CE3)
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('haddad.mehdi-eleve@tarl.ma', 'haddad2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Mehdi', 'Haddad', '2016-04-18', 'CE3', 'FAKIH ABDESSALAM EZZAHRAOUI',
    '0624005128', 'parent.mehdi903@gmail.com', 'Khalid', 'Quartier Tabriquet, Salé', '0664250212', 'Allergie pollen', '2023-03-18', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 205/600: Samira Bensaid (CE3)
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('bensaid.samira-eleve@tarl.ma', 'bensaid2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Samira', 'Bensaid', '2016-05-15', 'CE3', 'FAKIH ABDESSALAM EZZAHRAOUI',
    '0679377142', 'parent.samira904@gmail.com', 'Fatima', 'Quartier Bettana, Salé', '0607152045', 'Diabète', '2020-10-25', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 206/600: Laila Zouiten (CE3)
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('zouiten.laila-eleve@tarl.ma', 'zouiten2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Laila', 'Zouiten', '2016-05-02', 'CE3', 'FAKIH ABDESSALAM EZZAHRAOUI',
    '0685879923', 'parent.laila905@gmail.com', 'Hassan', 'Quartier Bettana, Salé', '0634311284', 'Diabète', '2024-09-07', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 207/600: Imane Saidi (CE3)
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('saidi.imane-eleve@tarl.ma', 'saidi2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Imane', 'Saidi', '2016-06-24', 'CE3', 'FAKIH ABDESSALAM EZZAHRAOUI',
    '0614177543', 'parent.imane906@gmail.com', 'Nora', 'Quartier Hay Salam, Salé', '0616859274', 'Allergie pollen', '2022-07-28', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 208/600: Sofiane Bensaid (CE3)
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('bensaid.sofiane-eleve@tarl.ma', 'bensaid2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Sofiane', 'Bensaid', '2017-03-26', 'CE3', 'FAKIH ABDESSALAM EZZAHRAOUI',
    '0608141977', 'parent.sofiane907@gmail.com', 'Fatima', 'Quartier Bettana, Salé', '0603036173', 'Diabète', '2020-09-09', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 209/600: Karim Cherkaoui (CE3)
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('cherkaoui.karim-eleve@tarl.ma', 'cherkaoui2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Karim', 'Cherkaoui', '2016-12-03', 'CE3', 'FAKIH ABDESSALAM EZZAHRAOUI',
    '0646015116', 'parent.karim908@gmail.com', 'Nora', 'Quartier Sidi Moussa, Salé', '0622284398', 'Aucune', '2023-02-27', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 210/600: Hassan Mouhoub (CE3)
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('mouhoub.hassan-eleve@tarl.ma', 'mouhoub2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Hassan', 'Mouhoub', '2017-02-12', 'CE3', 'FAKIH ABDESSALAM EZZAHRAOUI',
    '0622256989', 'parent.hassan909@gmail.com', 'Hassan', 'Quartier Hay Rahma, Salé', '0669590993', 'Asthme léger', '2025-02-19', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 211/600: Yasmina Bennani (CE3)
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('bennani.yasmina-eleve@tarl.ma', 'bennani2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Yasmina', 'Bennani', '2016-06-14', 'CE3', 'FAKIH ABDESSALAM EZZAHRAOUI',
    '0606806524', 'parent.yasmina910@gmail.com', 'Khalid', 'Quartier Sidi Moussa, Salé', '0654923572', 'Asthme léger', '2020-09-24', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 212/600: Dounia Rifi (CE3)
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('rifi.dounia-eleve@tarl.ma', 'rifi2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Dounia', 'Rifi', '2016-04-16', 'CE3', 'FAKIH ABDESSALAM EZZAHRAOUI',
    '0620933209', 'parent.dounia911@gmail.com', 'Hassan', 'Quartier Hay Salam, Salé', '0679701343', 'Aucune', '2022-03-19', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 213/600: Rachida Mouhoub (CE3)
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('mouhoub.rachida-eleve@tarl.ma', 'mouhoub2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Rachida', 'Mouhoub', '2017-01-27', 'CE3', 'FAKIH ABDESSALAM EZZAHRAOUI',
    '0622266367', 'parent.rachida912@gmail.com', 'Ahmed', 'Quartier Hay Salam, Salé', '0610393629', 'Aucune', '2022-04-15', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 214/600: Rania El Haq (CE3)
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('elhaq.rania-eleve@tarl.ma', 'elhaq2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Rania', 'El Haq', '2016-06-19', 'CE3', 'FAKIH ABDESSALAM EZZAHRAOUI',
    '0624993555', 'parent.rania913@gmail.com', 'Khalid', 'Quartier Bettana, Salé', '0621660927', 'Aucune', '2025-01-29', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 215/600: Zakaria Boukili (CE3)
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('boukili.zakaria-eleve@tarl.ma', 'boukili2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Zakaria', 'Boukili', '2017-03-29', 'CE3', 'FAKIH ABDESSALAM EZZAHRAOUI',
    '0671156695', 'parent.zakaria914@gmail.com', 'Fatima', 'Quartier Tabriquet, Salé', '0624234612', 'Allergie pollen', '2021-02-08', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 216/600: Wafae Cherkaoui (CE3)
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('cherkaoui.wafae-eleve@tarl.ma', 'cherkaoui2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Wafae', 'Cherkaoui', '2017-02-17', 'CE3', 'FAKIH ABDESSALAM EZZAHRAOUI',
    '0641509956', 'parent.wafae915@gmail.com', 'Nora', 'Quartier Tabriquet, Salé', '0650612095', 'Diabète', '2020-06-17', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 217/600: Anas Maaroufi (CE3)
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('maaroufi.anas-eleve@tarl.ma', 'maaroufi2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Anas', 'Maaroufi', '2017-03-30', 'CE3', 'FAKIH ABDESSALAM EZZAHRAOUI',
    '0675803993', 'parent.anas916@gmail.com', 'Fatima', 'Quartier Hay Salam, Salé', '0643456697', 'Allergie aux arachides', '2023-03-17', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 218/600: Bilal Faqihi (CE3)
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('faqihi.bilal-eleve@tarl.ma', 'faqihi2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Bilal', 'Faqihi', '2016-04-17', 'CE3', 'FAKIH ABDESSALAM EZZAHRAOUI',
    '0627919553', 'parent.bilal917@gmail.com', 'Khalid', 'Quartier Hay Rahma, Salé', '0615456978', 'Allergie pollen', '2020-09-07', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 219/600: Khalid Haddad (CE3)
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('haddad.khalid-eleve@tarl.ma', 'haddad2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Khalid', 'Haddad', '2017-04-07', 'CE3', 'FAKIH ABDESSALAM EZZAHRAOUI',
    '0678702036', 'parent.khalid918@gmail.com', 'Mohamed', 'Quartier Tabriquet, Salé', '0698316841', 'Aucune', '2020-06-01', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 220/600: Reda Haddad (CE3)
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('haddad.reda-eleve@tarl.ma', 'haddad2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Reda', 'Haddad', '2017-01-20', 'CE3', 'FAKIH ABDESSALAM EZZAHRAOUI',
    '0604566480', 'parent.reda919@gmail.com', 'Samira', 'Quartier Sidi Moussa, Salé', '0646663001', 'Allergie pollen', '2021-04-22', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 221/600: Sofiane Mouhoub (CE3)
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('mouhoub.sofiane-eleve@tarl.ma', 'mouhoub2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Sofiane', 'Mouhoub', '2017-03-21', 'CE3', 'FAKIH ABDESSALAM EZZAHRAOUI',
    '0634483705', 'parent.sofiane920@gmail.com', 'Khalid', 'Quartier Sidi Moussa, Salé', '0605738854', 'Diabète', '2024-02-28', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 222/600: Youssef Bensaid (CE3)
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('bensaid.youssef-eleve@tarl.ma', 'bensaid2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Youssef', 'Bensaid', '2016-05-28', 'CE3', 'FAKIH ABDESSALAM EZZAHRAOUI',
    '0658998437', 'parent.youssef921@gmail.com', 'Nora', 'Quartier Tabriquet, Salé', '0639732146', 'Asthme léger', '2020-07-01', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 223/600: Nada Ramdani (CE3)
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('ramdani.nada-eleve@tarl.ma', 'ramdani2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Nada', 'Ramdani', '2016-04-23', 'CE3', 'FAKIH ABDESSALAM EZZAHRAOUI',
    '0601579228', 'parent.nada922@gmail.com', 'Ahmed', 'Quartier Hay Rahma, Salé', '0655117666', 'Aucune', '2022-07-20', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 224/600: Nadir Bennani (CE3)
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('bennani.nadir-eleve@tarl.ma', 'bennani2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Nadir', 'Bennani', '2016-06-19', 'CE3', 'FAKIH ABDESSALAM EZZAHRAOUI',
    '0665213709', 'parent.nadir923@gmail.com', 'Ahmed', 'Quartier Hay Salam, Salé', '0678707595', 'Aucune', '2022-08-09', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 225/600: Mustapha Kabbaj (CE3)
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('kabbaj.mustapha-eleve@tarl.ma', 'kabbaj2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Mustapha', 'Kabbaj', '2016-12-05', 'CE3', 'FAKIH ABDESSALAM EZZAHRAOUI',
    '0661193245', 'parent.mustapha924@gmail.com', 'Hassan', 'Quartier Hay Salam, Salé', '0632150837', 'Allergie aux arachides', '2020-10-15', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 226/600: Khalid Sbai (CE3)
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('sbai.khalid-eleve@tarl.ma', 'sbai2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Khalid', 'Sbai', '2016-07-14', 'CE3', 'FAKIH ABDESSALAM EZZAHRAOUI',
    '0627474746', 'parent.khalid925@gmail.com', 'Ahmed', 'Quartier Sidi Moussa, Salé', '0649903429', 'Aucune', '2022-02-28', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 227/600: Zineb Rifi (CE3)
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('rifi.zineb-eleve@tarl.ma', 'rifi2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Zineb', 'Rifi', '2016-06-25', 'CE3', 'FAKIH ABDESSALAM EZZAHRAOUI',
    '0633601376', 'parent.zineb926@gmail.com', 'Samira', 'Quartier Sidi Moussa, Salé', '0686413918', 'Aucune', '2021-05-02', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 228/600: Aya Amrani (CE3)
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('amrani.aya-eleve@tarl.ma', 'amrani2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Aya', 'Amrani', '2016-07-03', 'CE3', 'FAKIH ABDESSALAM EZZAHRAOUI',
    '0661428852', 'parent.aya927@gmail.com', 'Amina', 'Quartier Tabriquet, Salé', '0658992944', 'Diabète', '2021-09-16', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 229/600: Nadir Faqihi (CE3)
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('faqihi.nadir-eleve@tarl.ma', 'faqihi2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Nadir', 'Faqihi', '2016-12-14', 'CE3', 'FAKIH ABDESSALAM EZZAHRAOUI',
    '0648342759', 'parent.nadir928@gmail.com', 'Amina', 'Quartier Hay Rahma, Salé', '0617206104', 'Aucune', '2024-05-08', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 230/600: Lina Maaroufi (CE3)
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('maaroufi.lina-eleve@tarl.ma', 'maaroufi2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Lina', 'Maaroufi', '2016-12-22', 'CE3', 'FAKIH ABDESSALAM EZZAHRAOUI',
    '0603816311', 'parent.lina929@gmail.com', 'Mohamed', 'Quartier Hay Salam, Salé', '0673612565', 'Asthme léger', '2022-04-02', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 231/600: Rachida Toumi (CE3)
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('toumi.rachida-eleve@tarl.ma', 'toumi2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Rachida', 'Toumi', '2016-05-29', 'CE3', 'FAKIH ABDESSALAM EZZAHRAOUI',
    '0645377610', 'parent.rachida930@gmail.com', 'Mohamed', 'Quartier Tabriquet, Salé', '0653109329', 'Allergie pollen', '2024-02-29', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 232/600: Hassan Faqihi (CE3)
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('faqihi.hassan-eleve@tarl.ma', 'faqihi2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Hassan', 'Faqihi', '2016-05-07', 'CE3', 'FAKIH ABDESSALAM EZZAHRAOUI',
    '0699240382', 'parent.hassan931@gmail.com', 'Fatima', 'Quartier Tabriquet, Salé', '0692506066', 'Allergie pollen', '2021-03-18', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 233/600: Aya Alami (CE3)
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('alami.aya-eleve@tarl.ma', 'alami2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Aya', 'Alami', '2016-12-12', 'CE3', 'FAKIH ABDESSALAM EZZAHRAOUI',
    '0611752538', 'parent.aya932@gmail.com', 'Samira', 'Quartier Hay Salam, Salé', '0667053101', 'Allergie aux arachides', '2023-10-31', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 234/600: Hamza Toumi (CE3)
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('toumi.hamza-eleve@tarl.ma', 'toumi2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Hamza', 'Toumi', '2016-11-27', 'CE3', 'FAKIH ABDESSALAM EZZAHRAOUI',
    '0685209227', 'parent.hamza933@gmail.com', 'Samira', 'Quartier Sidi Moussa, Salé', '0611500409', 'Allergie aux arachides', '2021-07-15', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 235/600: Amina Saidi (CE3)
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('saidi.amina-eleve@tarl.ma', 'saidi2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Amina', 'Saidi', '2016-06-05', 'CE3', 'FAKIH ABDESSALAM EZZAHRAOUI',
    '0639055438', 'parent.amina934@gmail.com', 'Nora', 'Quartier Sidi Moussa, Salé', '0688342214', 'Diabète', '2024-05-08', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 236/600: Sara El Idrissi (CE3)
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('elidrissi.sara-eleve@tarl.ma', 'elidrissi2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Sara', 'El Idrissi', '2016-08-20', 'CE3', 'FAKIH ABDESSALAM EZZAHRAOUI',
    '0633799994', 'parent.sara935@gmail.com', 'Khalid', 'Quartier Hay Rahma, Salé', '0602320833', 'Allergie aux arachides', '2021-07-15', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 237/600: Asmae Chakiri (CE3)
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('chakiri.asmae-eleve@tarl.ma', 'chakiri2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Asmae', 'Chakiri', '2016-10-31', 'CE3', 'FAKIH ABDESSALAM EZZAHRAOUI',
    '0674586004', 'parent.asmae936@gmail.com', 'Hassan', 'Quartier Sidi Moussa, Salé', '0673945949', 'Asthme léger', '2023-09-17', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 238/600: Aya Rifi (CE3)
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('rifi.aya-eleve@tarl.ma', 'rifi2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Aya', 'Rifi', '2017-04-07', 'CE3', 'FAKIH ABDESSALAM EZZAHRAOUI',
    '0631191882', 'parent.aya937@gmail.com', 'Khalid', 'Quartier Tabriquet, Salé', '0620215334', 'Diabète', '2024-01-12', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 239/600: Anas Fassi (CE3)
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('fassi.anas-eleve@tarl.ma', 'fassi2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Anas', 'Fassi', '2016-08-06', 'CE3', 'FAKIH ABDESSALAM EZZAHRAOUI',
    '0682075804', 'parent.anas938@gmail.com', 'Fatima', 'Quartier Hay Rahma, Salé', '0632599875', 'Asthme léger', '2020-07-23', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 240/600: Adil Haddad (CE3)
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('haddad.adil-eleve@tarl.ma', 'haddad2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Adil', 'Haddad', '2016-05-16', 'CE3', 'FAKIH ABDESSALAM EZZAHRAOUI',
    '0643446718', 'parent.adil939@gmail.com', 'Hassan', 'Quartier Sidi Moussa, Salé', '0697199139', 'Allergie aux arachides', '2022-03-29', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 241/600: Asmae Tahiri (CE3)
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('tahiri.asmae-eleve@tarl.ma', 'tahiri2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Asmae', 'Tahiri', '2016-07-07', 'CE3', 'FAKIH ABDESSALAM EZZAHRAOUI',
    '0689217849', 'parent.asmae940@gmail.com', 'Nora', 'Quartier Hay Rahma, Salé', '0671390438', 'Asthme léger', '2024-11-11', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 242/600: Rayan El Haq (CE3)
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('elhaq.rayan-eleve@tarl.ma', 'elhaq2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Rayan', 'El Haq', '2017-03-31', 'CE3', 'FAKIH ABDESSALAM EZZAHRAOUI',
    '0645010894', 'parent.rayan941@gmail.com', 'Amina', 'Quartier Sidi Moussa, Salé', '0647581543', 'Allergie pollen', '2022-11-20', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 243/600: Fatima Haddad (CE3)
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('haddad.fatima-eleve@tarl.ma', 'haddad2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Fatima', 'Haddad', '2017-03-01', 'CE3', 'FAKIH ABDESSALAM EZZAHRAOUI',
    '0609236907', 'parent.fatima942@gmail.com', 'Khalid', 'Quartier Bettana, Salé', '0690666945', 'Asthme léger', '2020-08-18', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 244/600: Aya Benzineb (CE3)
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('benzineb.aya-eleve@tarl.ma', 'benzineb2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Aya', 'Benzineb', '2017-04-07', 'CE3', 'FAKIH ABDESSALAM EZZAHRAOUI',
    '0694077455', 'parent.aya943@gmail.com', 'Ahmed', 'Quartier Sidi Moussa, Salé', '0681774895', 'Asthme léger', '2020-07-14', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 245/600: Ayoub Bensaid (CE3)
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('bensaid.ayoub-eleve@tarl.ma', 'bensaid2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Ayoub', 'Bensaid', '2016-10-28', 'CE3', 'FAKIH ABDESSALAM EZZAHRAOUI',
    '0640699258', 'parent.ayoub944@gmail.com', 'Samira', 'Quartier Hay Rahma, Salé', '0691807404', 'Allergie pollen', '2023-04-01', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 246/600: Ilyas Chakiri (CE3)
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('chakiri.ilyas-eleve@tarl.ma', 'chakiri2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Ilyas', 'Chakiri', '2016-12-01', 'CE3', 'FAKIH ABDESSALAM EZZAHRAOUI',
    '0678398492', 'parent.ilyas945@gmail.com', 'Fatima', 'Quartier Hay Rahma, Salé', '0639234368', 'Allergie aux arachides', '2023-11-12', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 247/600: Soukaina Chakiri (CE3)
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('chakiri.soukaina-eleve@tarl.ma', 'chakiri2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Soukaina', 'Chakiri', '2016-05-31', 'CE3', 'FAKIH ABDESSALAM EZZAHRAOUI',
    '0635538469', 'parent.soukaina946@gmail.com', 'Fatima', 'Quartier Hay Salam, Salé', '0663573403', 'Allergie aux arachides', '2020-12-01', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 248/600: Yacine Bennani (CE3)
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('bennani.yacine-eleve@tarl.ma', 'bennani2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Yacine', 'Bennani', '2017-01-15', 'CE3', 'FAKIH ABDESSALAM EZZAHRAOUI',
    '0607296939', 'parent.yacine947@gmail.com', 'Mohamed', 'Quartier Tabriquet, Salé', '0634375298', 'Allergie pollen', '2022-08-20', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 249/600: Yacine Rifi (CE3)
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('rifi.yacine-eleve@tarl.ma', 'rifi2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Yacine', 'Rifi', '2016-08-14', 'CE3', 'FAKIH ABDESSALAM EZZAHRAOUI',
    '0609436194', 'parent.yacine948@gmail.com', 'Khalid', 'Quartier Hay Rahma, Salé', '0637466084', 'Aucune', '2024-09-25', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 250/600: Ibrahim Alami (CE3)
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('alami.ibrahim-eleve@tarl.ma', 'alami2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Ibrahim', 'Alami', '2016-11-27', 'CE3', 'FAKIH ABDESSALAM EZZAHRAOUI',
    '0620858612', 'parent.ibrahim949@gmail.com', 'Mohamed', 'Quartier Bettana, Salé', '0600982038', 'Allergie pollen', '2020-06-14', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 251/600: Mehdi El Fassi (CE3)
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('elfassi.mehdi-eleve@tarl.ma', 'elfassi2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Mehdi', 'El Fassi', '2016-05-29', 'CE3', 'FAKIH ABDESSALAM EZZAHRAOUI',
    '0619504214', 'parent.mehdi950@gmail.com', 'Khalid', 'Quartier Tabriquet, Salé', '0663695222', 'Asthme léger', '2021-01-13', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 252/600: Abdelaziz Fassi (CE3)
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('fassi.abdelaziz-eleve@tarl.ma', 'fassi2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Abdelaziz', 'Fassi', '2017-03-23', 'CE3', 'FAKIH ABDESSALAM EZZAHRAOUI',
    '0657576037', 'parent.abdelaziz951@gmail.com', 'Khalid', 'Quartier Hay Salam, Salé', '0644924595', 'Diabète', '2020-08-14', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 253/600: Hicham Saidi (CE3)
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('saidi.hicham-eleve@tarl.ma', 'saidi2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Hicham', 'Saidi', '2016-09-22', 'CE3', 'FAKIH ABDESSALAM EZZAHRAOUI',
    '0649172097', 'parent.hicham952@gmail.com', 'Khalid', 'Quartier Bettana, Salé', '0677215617', 'Allergie pollen', '2021-08-09', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 254/600: Mehdi Bennani (CE3)
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('bennani.mehdi-eleve@tarl.ma', 'bennani2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Mehdi', 'Bennani', '2016-10-28', 'CE3', 'FAKIH ABDESSALAM EZZAHRAOUI',
    '0628548110', 'parent.mehdi953@gmail.com', 'Hassan', 'Quartier Tabriquet, Salé', '0635587135', 'Allergie aux arachides', '2021-09-06', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 255/600: Soukaina Boukili (CE3)
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('boukili.soukaina-eleve@tarl.ma', 'boukili2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Soukaina', 'Boukili', '2016-12-20', 'CE3', 'FAKIH ABDESSALAM EZZAHRAOUI',
    '0681920002', 'parent.soukaina954@gmail.com', 'Fatima', 'Quartier Hay Salam, Salé', '0656836499', 'Aucune', '2020-08-02', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 256/600: Laila Cherkaoui (CE3)
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('cherkaoui.laila-eleve@tarl.ma', 'cherkaoui2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Laila', 'Cherkaoui', '2017-03-14', 'CE3', 'FAKIH ABDESSALAM EZZAHRAOUI',
    '0675117535', 'parent.laila955@gmail.com', 'Amina', 'Quartier Tabriquet, Salé', '0637025534', 'Allergie pollen', '2021-05-29', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 257/600: Rachida Maaroufi (CE3)
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('maaroufi.rachida-eleve@tarl.ma', 'maaroufi2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Rachida', 'Maaroufi', '2017-04-03', 'CE3', 'FAKIH ABDESSALAM EZZAHRAOUI',
    '0617184170', 'parent.rachida956@gmail.com', 'Ahmed', 'Quartier Sidi Moussa, Salé', '0631913868', 'Diabète', '2020-11-22', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 258/600: Saad Benjelloun (CE3)
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('benjelloun.saad-eleve@tarl.ma', 'benjelloun2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Saad', 'Benjelloun', '2016-07-27', 'CE3', 'FAKIH ABDESSALAM EZZAHRAOUI',
    '0618381640', 'parent.saad957@gmail.com', 'Fatima', 'Quartier Sidi Moussa, Salé', '0669583298', 'Diabète', '2024-10-01', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 259/600: Ismail Rifi (CE3)
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('rifi.ismail-eleve@tarl.ma', 'rifi2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Ismail', 'Rifi', '2016-08-27', 'CE3', 'FAKIH ABDESSALAM EZZAHRAOUI',
    '0603341147', 'parent.ismail958@gmail.com', 'Khalid', 'Quartier Bettana, Salé', '0618065098', 'Allergie aux arachides', '2020-05-14', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 260/600: Omar Faqihi (CE3)
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('faqihi.omar-eleve@tarl.ma', 'faqihi2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Omar', 'Faqihi', '2016-09-13', 'CE3', 'FAKIH ABDESSALAM EZZAHRAOUI',
    '0698642991', 'parent.omar959@gmail.com', 'Hassan', 'Quartier Tabriquet, Salé', '0636603585', 'Diabète', '2022-03-16', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 261/600: Adam Faqihi (CE3)
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('faqihi.adam-eleve@tarl.ma', 'faqihi2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Adam', 'Faqihi', '2016-06-14', 'CE3', 'FAKIH ABDESSALAM EZZAHRAOUI',
    '0612409260', 'parent.adam960@gmail.com', 'Khalid', 'Quartier Hay Rahma, Salé', '0615699574', 'Diabète', '2025-02-26', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 262/600: Samira Fassi (CE3)
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('fassi.samira-eleve@tarl.ma', 'fassi2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Samira', 'Fassi', '2016-11-27', 'CE3', 'FAKIH ABDESSALAM EZZAHRAOUI',
    '0645790131', 'parent.samira961@gmail.com', 'Fatima', 'Quartier Tabriquet, Salé', '0684427066', 'Diabète', '2022-07-09', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 263/600: Ikram Oulad (CE3)
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('oulad.ikram-eleve@tarl.ma', 'oulad2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Ikram', 'Oulad', '2016-08-12', 'CE3', 'FAKIH ABDESSALAM EZZAHRAOUI',
    '0660820212', 'parent.ikram962@gmail.com', 'Hassan', 'Quartier Tabriquet, Salé', '0696241999', 'Aucune', '2023-07-02', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 264/600: Ibrahim Kabbaj (CE3)
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('kabbaj.ibrahim-eleve@tarl.ma', 'kabbaj2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Ibrahim', 'Kabbaj', '2016-11-26', 'CE3', 'FAKIH ABDESSALAM EZZAHRAOUI',
    '0605424512', 'parent.ibrahim963@gmail.com', 'Samira', 'Quartier Hay Salam, Salé', '0619692594', 'Diabète', '2022-06-28', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 265/600: Mehdi Chraibi (CE3)
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('chraibi.mehdi-eleve@tarl.ma', 'chraibi2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Mehdi', 'Chraibi', '2016-08-14', 'CE3', 'FAKIH ABDESSALAM EZZAHRAOUI',
    '0607560023', 'parent.mehdi964@gmail.com', 'Amina', 'Quartier Tabriquet, Salé', '0669124479', 'Aucune', '2022-08-06', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 266/600: Karim Tahiri (CE3)
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('tahiri.karim-eleve@tarl.ma', 'tahiri2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Karim', 'Tahiri', '2016-05-30', 'CE3', 'FAKIH ABDESSALAM EZZAHRAOUI',
    '0696741003', 'parent.karim965@gmail.com', 'Mohamed', 'Quartier Hay Salam, Salé', '0682139474', 'Diabète', '2021-08-19', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 267/600: Ayoub Toumi (CE3)
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('toumi.ayoub-eleve@tarl.ma', 'toumi2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Ayoub', 'Toumi', '2017-01-01', 'CE3', 'FAKIH ABDESSALAM EZZAHRAOUI',
    '0636079975', 'parent.ayoub966@gmail.com', 'Samira', 'Quartier Bettana, Salé', '0662786642', 'Allergie aux arachides', '2022-12-19', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 268/600: Hassan Haddad (CE3)
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('haddad.hassan-eleve@tarl.ma', 'haddad2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Hassan', 'Haddad', '2017-01-27', 'CE3', 'FAKIH ABDESSALAM EZZAHRAOUI',
    '0675690402', 'parent.hassan967@gmail.com', 'Mohamed', 'Quartier Tabriquet, Salé', '0696698291', 'Allergie aux arachides', '2020-08-15', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 269/600: Hassan Kabbaj (CE3)
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('kabbaj.hassan-eleve@tarl.ma', 'kabbaj2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Hassan', 'Kabbaj', '2017-03-30', 'CE3', 'FAKIH ABDESSALAM EZZAHRAOUI',
    '0660612996', 'parent.hassan968@gmail.com', 'Fatima', 'Quartier Sidi Moussa, Salé', '0603088111', 'Asthme léger', '2021-09-20', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 270/600: Samira Rifi (CE3)
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('rifi.samira-eleve@tarl.ma', 'rifi2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Samira', 'Rifi', '2016-07-16', 'CE3', 'FAKIH ABDESSALAM EZZAHRAOUI',
    '0657580298', 'parent.samira969@gmail.com', 'Fatima', 'Quartier Hay Salam, Salé', '0662556141', 'Allergie pollen', '2021-04-19', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 271/600: Saad Hakimi (CE3)
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('hakimi.saad-eleve@tarl.ma', 'hakimi2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Saad', 'Hakimi', '2017-03-24', 'CE3', 'FAKIH ABDESSALAM EZZAHRAOUI',
    '0687317486', 'parent.saad970@gmail.com', 'Nora', 'Quartier Hay Rahma, Salé', '0647550553', 'Aucune', '2023-09-01', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 272/600: Sara Chakiri (CE3)
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('chakiri.sara-eleve@tarl.ma', 'chakiri2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Sara', 'Chakiri', '2017-02-26', 'CE3', 'FAKIH ABDESSALAM EZZAHRAOUI',
    '0657188312', 'parent.sara971@gmail.com', 'Mohamed', 'Quartier Sidi Moussa, Salé', '0609488233', 'Allergie pollen', '2023-04-12', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 273/600: Dounia Bensaid (CE3)
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('bensaid.dounia-eleve@tarl.ma', 'bensaid2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Dounia', 'Bensaid', '2016-10-19', 'CE3', 'FAKIH ABDESSALAM EZZAHRAOUI',
    '0689561043', 'parent.dounia972@gmail.com', 'Ahmed', 'Quartier Hay Rahma, Salé', '0630487111', 'Allergie pollen', '2022-08-16', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 274/600: Ismail Zouiten (CE3)
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('zouiten.ismail-eleve@tarl.ma', 'zouiten2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Ismail', 'Zouiten', '2016-08-14', 'CE3', 'FAKIH ABDESSALAM EZZAHRAOUI',
    '0608715094', 'parent.ismail973@gmail.com', 'Fatima', 'Quartier Sidi Moussa, Salé', '0630914244', 'Diabète', '2021-08-27', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 275/600: Imane Chraibi (CE3)
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('chraibi.imane-eleve@tarl.ma', 'chraibi2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Imane', 'Chraibi', '2016-05-13', 'CE3', 'FAKIH ABDESSALAM EZZAHRAOUI',
    '0606144293', 'parent.imane974@gmail.com', 'Fatima', 'Quartier Hay Rahma, Salé', '0665350178', 'Allergie pollen', '2025-01-20', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 276/600: Laila Rifi (CE3)
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('rifi.laila-eleve@tarl.ma', 'rifi2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Laila', 'Rifi', '2016-06-30', 'CE3', 'FAKIH ABDESSALAM EZZAHRAOUI',
    '0612544637', 'parent.laila975@gmail.com', 'Hassan', 'Quartier Bettana, Salé', '0619943911', 'Aucune', '2023-03-14', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 277/600: Hamza Zouiten (CE3)
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('zouiten.hamza-eleve@tarl.ma', 'zouiten2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Hamza', 'Zouiten', '2016-05-24', 'CE3', 'FAKIH ABDESSALAM EZZAHRAOUI',
    '0686844567', 'parent.hamza976@gmail.com', 'Khalid', 'Quartier Tabriquet, Salé', '0640038877', 'Allergie pollen', '2021-04-30', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 278/600: Adam Toumi (CE3)
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('toumi.adam-eleve@tarl.ma', 'toumi2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Adam', 'Toumi', '2016-07-12', 'CE3', 'FAKIH ABDESSALAM EZZAHRAOUI',
    '0601429849', 'parent.adam977@gmail.com', 'Hassan', 'Quartier Hay Rahma, Salé', '0661676874', 'Allergie pollen', '2022-10-20', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 279/600: Soukaina Maaroufi (CE3)
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('maaroufi.soukaina-eleve@tarl.ma', 'maaroufi2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Soukaina', 'Maaroufi', '2017-01-31', 'CE3', 'FAKIH ABDESSALAM EZZAHRAOUI',
    '0674949236', 'parent.soukaina978@gmail.com', 'Khalid', 'Quartier Hay Rahma, Salé', '0680075991', 'Allergie pollen', '2022-01-24', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 280/600: Reda Saidi (CE3)
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('saidi.reda-eleve@tarl.ma', 'saidi2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Reda', 'Saidi', '2017-02-08', 'CE3', 'FAKIH ABDESSALAM EZZAHRAOUI',
    '0669030054', 'parent.reda979@gmail.com', 'Mohamed', 'Quartier Bettana, Salé', '0672372200', 'Asthme léger', '2024-11-04', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 281/600: Amina El Fassi (CE3)
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('elfassi.amina-eleve@tarl.ma', 'elfassi2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Amina', 'El Fassi', '2016-12-21', 'CE3', 'FAKIH ABDESSALAM EZZAHRAOUI',
    '0693943005', 'parent.amina980@gmail.com', 'Hassan', 'Quartier Hay Salam, Salé', '0679513888', 'Allergie aux arachides', '2023-08-11', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 282/600: Mohamed Kabbaj (CE3)
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('kabbaj.mohamed-eleve@tarl.ma', 'kabbaj2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Mohamed', 'Kabbaj', '2016-11-29', 'CE3', 'FAKIH ABDESSALAM EZZAHRAOUI',
    '0697915694', 'parent.mohamed981@gmail.com', 'Khalid', 'Quartier Hay Rahma, Salé', '0690640412', 'Aucune', '2023-11-23', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 283/600: Reda Faqihi (CE3)
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('faqihi.reda-eleve@tarl.ma', 'faqihi2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Reda', 'Faqihi', '2017-04-06', 'CE3', 'FAKIH ABDESSALAM EZZAHRAOUI',
    '0677070748', 'parent.reda982@gmail.com', 'Nora', 'Quartier Tabriquet, Salé', '0615795370', 'Asthme léger', '2020-09-26', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 284/600: Karim Chakiri (CE3)
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('chakiri.karim-eleve@tarl.ma', 'chakiri2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Karim', 'Chakiri', '2016-08-17', 'CE3', 'FAKIH ABDESSALAM EZZAHRAOUI',
    '0674559877', 'parent.karim983@gmail.com', 'Samira', 'Quartier Sidi Moussa, Salé', '0642667951', 'Allergie pollen', '2024-05-22', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 285/600: Zakaria Rifi (CE3)
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('rifi.zakaria-eleve@tarl.ma', 'rifi2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Zakaria', 'Rifi', '2017-01-19', 'CE3', 'FAKIH ABDESSALAM EZZAHRAOUI',
    '0698989914', 'parent.zakaria984@gmail.com', 'Ahmed', 'Quartier Hay Salam, Salé', '0658477903', 'Aucune', '2023-05-26', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 286/600: Rayan Rais (CE3)
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('rais.rayan-eleve@tarl.ma', 'rais2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Rayan', 'Rais', '2016-06-24', 'CE3', 'FAKIH ABDESSALAM EZZAHRAOUI',
    '0685922367', 'parent.rayan985@gmail.com', 'Hassan', 'Quartier Hay Salam, Salé', '0650956375', 'Aucune', '2022-09-05', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 287/600: Sofia Amrani (CE3)
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('amrani.sofia-eleve@tarl.ma', 'amrani2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Sofia', 'Amrani', '2016-08-29', 'CE3', 'FAKIH ABDESSALAM EZZAHRAOUI',
    '0604748570', 'parent.sofia986@gmail.com', 'Nora', 'Quartier Hay Salam, Salé', '0691414633', 'Aucune', '2020-05-15', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 288/600: Rachida Sbai (CE3)
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('sbai.rachida-eleve@tarl.ma', 'sbai2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Rachida', 'Sbai', '2016-10-14', 'CE3', 'FAKIH ABDESSALAM EZZAHRAOUI',
    '0693010986', 'parent.rachida987@gmail.com', 'Ahmed', 'Quartier Hay Salam, Salé', '0626937016', 'Allergie aux arachides', '2022-06-09', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 289/600: Hamza El Haq (CE3)
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('elhaq.hamza-eleve@tarl.ma', 'elhaq2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Hamza', 'El Haq', '2016-07-28', 'CE3', 'FAKIH ABDESSALAM EZZAHRAOUI',
    '0682900448', 'parent.hamza988@gmail.com', 'Khalid', 'Quartier Sidi Moussa, Salé', '0664275154', 'Aucune', '2023-09-06', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 290/600: Samira Oulad (CE3)
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('oulad.samira-eleve@tarl.ma', 'oulad2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Samira', 'Oulad', '2016-12-05', 'CE3', 'FAKIH ABDESSALAM EZZAHRAOUI',
    '0699244970', 'parent.samira989@gmail.com', 'Samira', 'Quartier Tabriquet, Salé', '0693453890', 'Diabète', '2024-09-19', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 291/600: Ghita Berrada (CE3)
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('berrada.ghita-eleve@tarl.ma', 'berrada2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Ghita', 'Berrada', '2017-01-11', 'CE3', 'FAKIH ABDESSALAM EZZAHRAOUI',
    '0686939612', 'parent.ghita990@gmail.com', 'Samira', 'Quartier Hay Salam, Salé', '0658758757', 'Diabète', '2021-01-01', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 292/600: Ibrahim Hakimi (CE3)
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('hakimi.ibrahim-eleve@tarl.ma', 'hakimi2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Ibrahim', 'Hakimi', '2017-02-05', 'CE3', 'FAKIH ABDESSALAM EZZAHRAOUI',
    '0668122459', 'parent.ibrahim991@gmail.com', 'Samira', 'Quartier Hay Salam, Salé', '0682402501', 'Allergie aux arachides', '2024-04-26', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 293/600: Omar Haddad (CE3)
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('haddad.omar-eleve@tarl.ma', 'haddad2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Omar', 'Haddad', '2016-07-16', 'CE3', 'FAKIH ABDESSALAM EZZAHRAOUI',
    '0603674503', 'parent.omar992@gmail.com', 'Nora', 'Quartier Hay Salam, Salé', '0634501203', 'Allergie pollen', '2023-12-21', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 294/600: Ilyas Cherkaoui (CE3)
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('cherkaoui.ilyas-eleve@tarl.ma', 'cherkaoui2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Ilyas', 'Cherkaoui', '2017-03-28', 'CE3', 'FAKIH ABDESSALAM EZZAHRAOUI',
    '0673358491', 'parent.ilyas993@gmail.com', 'Amina', 'Quartier Hay Rahma, Salé', '0665185401', 'Allergie pollen', '2022-10-11', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 295/600: Imane Zouiten (CE3)
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('zouiten.imane-eleve@tarl.ma', 'zouiten2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Imane', 'Zouiten', '2016-06-08', 'CE3', 'FAKIH ABDESSALAM EZZAHRAOUI',
    '0664953204', 'parent.imane994@gmail.com', 'Nora', 'Quartier Hay Salam, Salé', '0690202724', 'Asthme léger', '2024-10-18', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 296/600: Chaimae Maaroufi (CE3)
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('maaroufi.chaimae-eleve@tarl.ma', 'maaroufi2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Chaimae', 'Maaroufi', '2016-12-14', 'CE3', 'FAKIH ABDESSALAM EZZAHRAOUI',
    '0632711536', 'parent.chaimae995@gmail.com', 'Nora', 'Quartier Hay Salam, Salé', '0688366352', 'Asthme léger', '2020-10-28', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 297/600: Youssef Ramdani (CE3)
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('ramdani.youssef-eleve@tarl.ma', 'ramdani2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Youssef', 'Ramdani', '2016-09-04', 'CE3', 'FAKIH ABDESSALAM EZZAHRAOUI',
    '0658965340', 'parent.youssef996@gmail.com', 'Khalid', 'Quartier Hay Rahma, Salé', '0698861195', 'Allergie aux arachides', '2025-02-16', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 298/600: Houda Tahiri (CE3)
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('tahiri.houda-eleve@tarl.ma', 'tahiri2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Houda', 'Tahiri', '2017-01-12', 'CE3', 'FAKIH ABDESSALAM EZZAHRAOUI',
    '0625416245', 'parent.houda997@gmail.com', 'Hassan', 'Quartier Hay Salam, Salé', '0623878076', 'Aucune', '2020-09-28', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 299/600: Othmane Oulad (CE3)
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('oulad.othmane-eleve@tarl.ma', 'oulad2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Othmane', 'Oulad', '2016-12-01', 'CE3', 'FAKIH ABDESSALAM EZZAHRAOUI',
    '0659199149', 'parent.othmane998@gmail.com', 'Nora', 'Quartier Bettana, Salé', '0628130256', 'Aucune', '2023-07-07', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 300/600: Sofiane Rais (CE3)
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('rais.sofiane-eleve@tarl.ma', 'rais2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Sofiane', 'Rais', '2016-10-10', 'CE3', 'FAKIH ABDESSALAM EZZAHRAOUI',
    '0606496338', 'parent.sofiane999@gmail.com', 'Khalid', 'Quartier Hay Rahma, Salé', '0646697743', 'Asthme léger', '2021-01-08', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;


-- ========== NIVEAU CE4 (100 élèves) ==========

-- Élève 301/600: Ayoub Boukili (CE4)
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('boukili.ayoub-eleve@tarl.ma', 'boukili2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Ayoub', 'Boukili', '2015-09-06', 'CE4', 'FAKIH ABDESSALAM EZZAHRAOUI',
    '0642519674', 'parent.ayoub1000@gmail.com', 'Samira', 'Quartier Hay Salam, Salé', '0646469170', 'Aucune', '2021-02-06', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 302/600: Amine Haddad (CE4)
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('haddad.amine-eleve@tarl.ma', 'haddad2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Amine', 'Haddad', '2015-06-14', 'CE4', 'FAKIH ABDESSALAM EZZAHRAOUI',
    '0651534162', 'parent.amine1001@gmail.com', 'Amina', 'Quartier Bettana, Salé', '0676698197', 'Diabète', '2021-08-24', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 303/600: Samira Hakimi (CE4)
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('hakimi.samira-eleve@tarl.ma', 'hakimi2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Samira', 'Hakimi', '2015-07-02', 'CE4', 'FAKIH ABDESSALAM EZZAHRAOUI',
    '0692776707', 'parent.samira1002@gmail.com', 'Fatima', 'Quartier Bettana, Salé', '0653853874', 'Allergie pollen', '2020-06-07', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 304/600: Rayan Bennani (CE4)
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('bennani.rayan-eleve@tarl.ma', 'bennani2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Rayan', 'Bennani', '2016-01-29', 'CE4', 'FAKIH ABDESSALAM EZZAHRAOUI',
    '0683342953', 'parent.rayan1003@gmail.com', 'Khalid', 'Quartier Tabriquet, Salé', '0625078136', 'Diabète', '2024-04-13', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 305/600: Ayoub Rais (CE4)
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('rais.ayoub-eleve@tarl.ma', 'rais2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Ayoub', 'Rais', '2015-08-18', 'CE4', 'FAKIH ABDESSALAM EZZAHRAOUI',
    '0644620667', 'parent.ayoub1004@gmail.com', 'Samira', 'Quartier Hay Rahma, Salé', '0650933111', 'Diabète', '2023-09-10', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 306/600: Amine Benjelloun (CE4)
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('benjelloun.amine-eleve@tarl.ma', 'benjelloun2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Amine', 'Benjelloun', '2016-02-12', 'CE4', 'FAKIH ABDESSALAM EZZAHRAOUI',
    '0647558477', 'parent.amine1005@gmail.com', 'Hassan', 'Quartier Hay Rahma, Salé', '0646087293', 'Aucune', '2022-02-01', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 307/600: Othmane Zouiten (CE4)
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('zouiten.othmane-eleve@tarl.ma', 'zouiten2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Othmane', 'Zouiten', '2016-01-20', 'CE4', 'FAKIH ABDESSALAM EZZAHRAOUI',
    '0660836121', 'parent.othmane1006@gmail.com', 'Ahmed', 'Quartier Bettana, Salé', '0633860857', 'Diabète', '2024-02-18', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 308/600: Samira Bennani (CE4)
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('bennani.samira-eleve@tarl.ma', 'bennani2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Samira', 'Bennani', '2015-08-30', 'CE4', 'FAKIH ABDESSALAM EZZAHRAOUI',
    '0684405908', 'parent.samira1007@gmail.com', 'Ahmed', 'Quartier Sidi Moussa, Salé', '0618819932', 'Allergie pollen', '2024-05-11', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 309/600: Asmae Amrani (CE4)
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('amrani.asmae-eleve@tarl.ma', 'amrani2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Asmae', 'Amrani', '2015-06-27', 'CE4', 'FAKIH ABDESSALAM EZZAHRAOUI',
    '0674741643', 'parent.asmae1008@gmail.com', 'Fatima', 'Quartier Sidi Moussa, Salé', '0685989619', 'Asthme léger', '2020-09-08', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 310/600: Yacine Boukili (CE4)
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('boukili.yacine-eleve@tarl.ma', 'boukili2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Yacine', 'Boukili', '2015-07-09', 'CE4', 'FAKIH ABDESSALAM EZZAHRAOUI',
    '0649817003', 'parent.yacine1009@gmail.com', 'Mohamed', 'Quartier Hay Rahma, Salé', '0658102029', 'Allergie aux arachides', '2024-07-29', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 311/600: Houda Haddad (CE4)
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('haddad.houda-eleve@tarl.ma', 'haddad2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Houda', 'Haddad', '2015-06-02', 'CE4', 'FAKIH ABDESSALAM EZZAHRAOUI',
    '0691534741', 'parent.houda1010@gmail.com', 'Mohamed', 'Quartier Hay Rahma, Salé', '0631970597', 'Allergie aux arachides', '2024-08-25', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 312/600: Nabil Berrada (CE4)
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('berrada.nabil-eleve@tarl.ma', 'berrada2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Nabil', 'Berrada', '2015-10-26', 'CE4', 'FAKIH ABDESSALAM EZZAHRAOUI',
    '0680901534', 'parent.nabil1011@gmail.com', 'Mohamed', 'Quartier Hay Salam, Salé', '0684612090', 'Aucune', '2021-03-29', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 313/600: Ayoub Alami (CE4)
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('alami.ayoub-eleve@tarl.ma', 'alami2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Ayoub', 'Alami', '2015-10-21', 'CE4', 'FAKIH ABDESSALAM EZZAHRAOUI',
    '0627109130', 'parent.ayoub1012@gmail.com', 'Samira', 'Quartier Hay Salam, Salé', '0678264561', 'Allergie pollen', '2020-09-18', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 314/600: Nada El Fassi (CE4)
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('elfassi.nada-eleve@tarl.ma', 'elfassi2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Nada', 'El Fassi', '2015-09-18', 'CE4', 'FAKIH ABDESSALAM EZZAHRAOUI',
    '0661152956', 'parent.nada1013@gmail.com', 'Mohamed', 'Quartier Sidi Moussa, Salé', '0637696511', 'Asthme léger', '2022-03-09', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 315/600: Ismail Oulad (CE4)
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('oulad.ismail-eleve@tarl.ma', 'oulad2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Ismail', 'Oulad', '2015-06-12', 'CE4', 'FAKIH ABDESSALAM EZZAHRAOUI',
    '0679995523', 'parent.ismail1014@gmail.com', 'Samira', 'Quartier Bettana, Salé', '0600078101', 'Allergie aux arachides', '2023-10-22', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 316/600: Reda Tahiri (CE4)
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('tahiri.reda-eleve@tarl.ma', 'tahiri2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Reda', 'Tahiri', '2015-05-03', 'CE4', 'FAKIH ABDESSALAM EZZAHRAOUI',
    '0611616226', 'parent.reda1015@gmail.com', 'Samira', 'Quartier Tabriquet, Salé', '0692664625', 'Diabète', '2023-02-28', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 317/600: Sara Alami (CE4)
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('alami.sara-eleve@tarl.ma', 'alami2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Sara', 'Alami', '2015-07-07', 'CE4', 'FAKIH ABDESSALAM EZZAHRAOUI',
    '0628593887', 'parent.sara1016@gmail.com', 'Nora', 'Quartier Bettana, Salé', '0688329069', 'Allergie aux arachides', '2023-12-06', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 318/600: Yacine Faqihi (CE4)
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('faqihi.yacine-eleve@tarl.ma', 'faqihi2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Yacine', 'Faqihi', '2015-04-26', 'CE4', 'FAKIH ABDESSALAM EZZAHRAOUI',
    '0613567752', 'parent.yacine1017@gmail.com', 'Ahmed', 'Quartier Hay Rahma, Salé', '0693313927', 'Aucune', '2021-07-18', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 319/600: Yacine Zouiten (CE4)
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('zouiten.yacine-eleve@tarl.ma', 'zouiten2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Yacine', 'Zouiten', '2015-11-15', 'CE4', 'FAKIH ABDESSALAM EZZAHRAOUI',
    '0677435117', 'parent.yacine1018@gmail.com', 'Mohamed', 'Quartier Hay Rahma, Salé', '0631639157', 'Aucune', '2021-09-27', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 320/600: Sara Tahiri (CE4)
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('tahiri.sara-eleve@tarl.ma', 'tahiri2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Sara', 'Tahiri', '2015-12-04', 'CE4', 'FAKIH ABDESSALAM EZZAHRAOUI',
    '0673980049', 'parent.sara1019@gmail.com', 'Ahmed', 'Quartier Bettana, Salé', '0646036862', 'Aucune', '2023-06-07', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 321/600: Youssef Tahiri (CE4)
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('tahiri.youssef-eleve@tarl.ma', 'tahiri2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Youssef', 'Tahiri', '2015-04-17', 'CE4', 'FAKIH ABDESSALAM EZZAHRAOUI',
    '0630673257', 'parent.youssef1020@gmail.com', 'Ahmed', 'Quartier Tabriquet, Salé', '0601325135', 'Allergie pollen', '2022-06-09', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 322/600: Fatima Maaroufi (CE4)
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('maaroufi.fatima-eleve@tarl.ma', 'maaroufi2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Fatima', 'Maaroufi', '2015-10-23', 'CE4', 'FAKIH ABDESSALAM EZZAHRAOUI',
    '0607049141', 'parent.fatima1021@gmail.com', 'Khalid', 'Quartier Sidi Moussa, Salé', '0624468286', 'Diabète', '2024-10-19', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 323/600: Salma El Idrissi (CE4)
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('elidrissi.salma-eleve@tarl.ma', 'elidrissi2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Salma', 'El Idrissi', '2015-07-09', 'CE4', 'FAKIH ABDESSALAM EZZAHRAOUI',
    '0604796024', 'parent.salma1022@gmail.com', 'Fatima', 'Quartier Bettana, Salé', '0646358413', 'Aucune', '2020-06-14', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 324/600: Sara Benzineb (CE4)
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('benzineb.sara-eleve@tarl.ma', 'benzineb2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Sara', 'Benzineb', '2015-08-07', 'CE4', 'FAKIH ABDESSALAM EZZAHRAOUI',
    '0694763847', 'parent.sara1023@gmail.com', 'Ahmed', 'Quartier Sidi Moussa, Salé', '0657485039', 'Aucune', '2020-11-30', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 325/600: Karim Fassi (CE4)
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('fassi.karim-eleve@tarl.ma', 'fassi2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Karim', 'Fassi', '2015-12-21', 'CE4', 'FAKIH ABDESSALAM EZZAHRAOUI',
    '0638852306', 'parent.karim1024@gmail.com', 'Nora', 'Quartier Bettana, Salé', '0677477674', 'Asthme léger', '2021-07-20', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 326/600: Ilyas Maaroufi (CE4)
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('maaroufi.ilyas-eleve@tarl.ma', 'maaroufi2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Ilyas', 'Maaroufi', '2015-11-25', 'CE4', 'FAKIH ABDESSALAM EZZAHRAOUI',
    '0650844920', 'parent.ilyas1025@gmail.com', 'Samira', 'Quartier Hay Rahma, Salé', '0693973521', 'Diabète', '2023-08-11', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 327/600: Abdelaziz Cherkaoui (CE4)
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('cherkaoui.abdelaziz-eleve@tarl.ma', 'cherkaoui2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Abdelaziz', 'Cherkaoui', '2015-12-26', 'CE4', 'FAKIH ABDESSALAM EZZAHRAOUI',
    '0647567281', 'parent.abdelaziz1026@gmail.com', 'Hassan', 'Quartier Hay Salam, Salé', '0698631833', 'Aucune', '2021-02-09', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 328/600: Ismail Benzineb (CE4)
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('benzineb.ismail-eleve@tarl.ma', 'benzineb2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Ismail', 'Benzineb', '2015-12-11', 'CE4', 'FAKIH ABDESSALAM EZZAHRAOUI',
    '0642358966', 'parent.ismail1027@gmail.com', 'Amina', 'Quartier Bettana, Salé', '0647799882', 'Allergie aux arachides', '2022-12-16', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 329/600: Hicham Benjelloun (CE4)
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('benjelloun.hicham-eleve@tarl.ma', 'benjelloun2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Hicham', 'Benjelloun', '2015-06-21', 'CE4', 'FAKIH ABDESSALAM EZZAHRAOUI',
    '0676095553', 'parent.hicham1028@gmail.com', 'Ahmed', 'Quartier Sidi Moussa, Salé', '0693003091', 'Diabète', '2020-06-30', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 330/600: Siham El Fassi (CE4)
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('elfassi.siham-eleve@tarl.ma', 'elfassi2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Siham', 'El Fassi', '2015-06-30', 'CE4', 'FAKIH ABDESSALAM EZZAHRAOUI',
    '0627701015', 'parent.siham1029@gmail.com', 'Samira', 'Quartier Hay Salam, Salé', '0608447192', 'Allergie pollen', '2021-02-17', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 331/600: Asmae Benzineb (CE4)
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('benzineb.asmae-eleve@tarl.ma', 'benzineb2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Asmae', 'Benzineb', '2015-09-23', 'CE4', 'FAKIH ABDESSALAM EZZAHRAOUI',
    '0670578078', 'parent.asmae1030@gmail.com', 'Hassan', 'Quartier Hay Rahma, Salé', '0643394379', 'Allergie aux arachides', '2020-04-22', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 332/600: Sofia Sbai (CE4)
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('sbai.sofia-eleve@tarl.ma', 'sbai2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Sofia', 'Sbai', '2016-03-10', 'CE4', 'FAKIH ABDESSALAM EZZAHRAOUI',
    '0648307751', 'parent.sofia1031@gmail.com', 'Fatima', 'Quartier Sidi Moussa, Salé', '0604972599', 'Allergie aux arachides', '2022-04-05', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 333/600: Youssef Fassi (CE4)
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('fassi.youssef-eleve@tarl.ma', 'fassi2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Youssef', 'Fassi', '2015-12-23', 'CE4', 'FAKIH ABDESSALAM EZZAHRAOUI',
    '0626265126', 'parent.youssef1032@gmail.com', 'Mohamed', 'Quartier Sidi Moussa, Salé', '0641426094', 'Aucune', '2021-03-15', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 334/600: Ismail Alami (CE4)
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('alami.ismail-eleve@tarl.ma', 'alami2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Ismail', 'Alami', '2016-01-11', 'CE4', 'FAKIH ABDESSALAM EZZAHRAOUI',
    '0677537008', 'parent.ismail1033@gmail.com', 'Amina', 'Quartier Bettana, Salé', '0646143214', 'Allergie pollen', '2022-06-15', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 335/600: Zakaria Chraibi (CE4)
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('chraibi.zakaria-eleve@tarl.ma', 'chraibi2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Zakaria', 'Chraibi', '2015-10-07', 'CE4', 'FAKIH ABDESSALAM EZZAHRAOUI',
    '0635424158', 'parent.zakaria1034@gmail.com', 'Hassan', 'Quartier Hay Rahma, Salé', '0631884557', 'Allergie pollen', '2020-08-09', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 336/600: Omar Mouhoub (CE4)
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('mouhoub.omar-eleve@tarl.ma', 'mouhoub2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Omar', 'Mouhoub', '2015-06-29', 'CE4', 'FAKIH ABDESSALAM EZZAHRAOUI',
    '0616870097', 'parent.omar1035@gmail.com', 'Amina', 'Quartier Hay Rahma, Salé', '0648789626', 'Aucune', '2021-10-02', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 337/600: Hicham Toumi (CE4)
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('toumi.hicham-eleve@tarl.ma', 'toumi2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Hicham', 'Toumi', '2015-05-13', 'CE4', 'FAKIH ABDESSALAM EZZAHRAOUI',
    '0639414604', 'parent.hicham1036@gmail.com', 'Samira', 'Quartier Sidi Moussa, Salé', '0647959347', 'Asthme léger', '2024-05-31', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 338/600: Yasmina Rais (CE4)
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('rais.yasmina-eleve@tarl.ma', 'rais2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Yasmina', 'Rais', '2015-11-10', 'CE4', 'FAKIH ABDESSALAM EZZAHRAOUI',
    '0640334109', 'parent.yasmina1037@gmail.com', 'Samira', 'Quartier Sidi Moussa, Salé', '0674350279', 'Allergie pollen', '2022-12-25', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 339/600: Laila Mouhoub (CE4)
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('mouhoub.laila-eleve@tarl.ma', 'mouhoub2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Laila', 'Mouhoub', '2015-11-08', 'CE4', 'FAKIH ABDESSALAM EZZAHRAOUI',
    '0691439527', 'parent.laila1038@gmail.com', 'Nora', 'Quartier Bettana, Salé', '0616057980', 'Allergie pollen', '2020-08-26', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 340/600: Zineb Saidi (CE4)
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('saidi.zineb-eleve@tarl.ma', 'saidi2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Zineb', 'Saidi', '2015-11-05', 'CE4', 'FAKIH ABDESSALAM EZZAHRAOUI',
    '0654419139', 'parent.zineb1039@gmail.com', 'Mohamed', 'Quartier Sidi Moussa, Salé', '0606006236', 'Allergie pollen', '2021-01-14', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 341/600: Nadir Hakimi (CE4)
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('hakimi.nadir-eleve@tarl.ma', 'hakimi2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Nadir', 'Hakimi', '2016-01-18', 'CE4', 'FAKIH ABDESSALAM EZZAHRAOUI',
    '0663135673', 'parent.nadir1040@gmail.com', 'Mohamed', 'Quartier Hay Rahma, Salé', '0682707886', 'Aucune', '2023-08-12', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 342/600: Hind Berrada (CE4)
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('berrada.hind-eleve@tarl.ma', 'berrada2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Hind', 'Berrada', '2016-01-07', 'CE4', 'FAKIH ABDESSALAM EZZAHRAOUI',
    '0641332891', 'parent.hind1041@gmail.com', 'Fatima', 'Quartier Hay Salam, Salé', '0675164729', 'Diabète', '2022-05-27', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 343/600: Anas Chakiri (CE4)
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('chakiri.anas-eleve@tarl.ma', 'chakiri2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Anas', 'Chakiri', '2015-11-19', 'CE4', 'FAKIH ABDESSALAM EZZAHRAOUI',
    '0677748769', 'parent.anas1042@gmail.com', 'Khalid', 'Quartier Hay Salam, Salé', '0629837988', 'Allergie aux arachides', '2020-10-18', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 344/600: Ibrahim Chraibi (CE4)
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('chraibi.ibrahim-eleve@tarl.ma', 'chraibi2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Ibrahim', 'Chraibi', '2015-08-19', 'CE4', 'FAKIH ABDESSALAM EZZAHRAOUI',
    '0601100868', 'parent.ibrahim1043@gmail.com', 'Ahmed', 'Quartier Tabriquet, Salé', '0666939217', 'Asthme léger', '2020-08-10', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 345/600: Ghita Bensaid (CE4)
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('bensaid.ghita-eleve@tarl.ma', 'bensaid2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Ghita', 'Bensaid', '2015-08-04', 'CE4', 'FAKIH ABDESSALAM EZZAHRAOUI',
    '0621123827', 'parent.ghita1044@gmail.com', 'Fatima', 'Quartier Sidi Moussa, Salé', '0693707060', 'Diabète', '2023-05-26', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 346/600: Ismail Fassi (CE4)
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('fassi.ismail-eleve@tarl.ma', 'fassi2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Ismail', 'Fassi', '2015-10-27', 'CE4', 'FAKIH ABDESSALAM EZZAHRAOUI',
    '0605889591', 'parent.ismail1045@gmail.com', 'Ahmed', 'Quartier Bettana, Salé', '0641208639', 'Allergie aux arachides', '2023-05-16', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 347/600: Rachida Saidi (CE4)
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('saidi.rachida-eleve@tarl.ma', 'saidi2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Rachida', 'Saidi', '2016-01-17', 'CE4', 'FAKIH ABDESSALAM EZZAHRAOUI',
    '0616709653', 'parent.rachida1046@gmail.com', 'Fatima', 'Quartier Bettana, Salé', '0632433812', 'Allergie aux arachides', '2020-10-11', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 348/600: Salma Ramdani (CE4)
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('ramdani.salma-eleve@tarl.ma', 'ramdani2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Salma', 'Ramdani', '2015-09-09', 'CE4', 'FAKIH ABDESSALAM EZZAHRAOUI',
    '0629688874', 'parent.salma1047@gmail.com', 'Hassan', 'Quartier Hay Rahma, Salé', '0670619241', 'Allergie pollen', '2022-12-17', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 349/600: Zakaria El Fassi (CE4)
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('elfassi.zakaria-eleve@tarl.ma', 'elfassi2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Zakaria', 'El Fassi', '2015-05-20', 'CE4', 'FAKIH ABDESSALAM EZZAHRAOUI',
    '0604380173', 'parent.zakaria1048@gmail.com', 'Khalid', 'Quartier Hay Salam, Salé', '0696191978', 'Allergie aux arachides', '2022-09-26', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 350/600: Bilal Chraibi (CE4)
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('chraibi.bilal-eleve@tarl.ma', 'chraibi2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Bilal', 'Chraibi', '2015-12-02', 'CE4', 'FAKIH ABDESSALAM EZZAHRAOUI',
    '0613567610', 'parent.bilal1049@gmail.com', 'Nora', 'Quartier Bettana, Salé', '0650854378', 'Aucune', '2021-07-28', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 351/600: Mehdi Sbai (CE4)
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('sbai.mehdi-eleve@tarl.ma', 'sbai2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Mehdi', 'Sbai', '2015-09-06', 'CE4', 'FAKIH ABDESSALAM EZZAHRAOUI',
    '0662077291', 'parent.mehdi1050@gmail.com', 'Amina', 'Quartier Tabriquet, Salé', '0675451566', 'Allergie pollen', '2021-01-31', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 352/600: Malak Cherkaoui (CE4)
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('cherkaoui.malak-eleve@tarl.ma', 'cherkaoui2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Malak', 'Cherkaoui', '2016-03-05', 'CE4', 'FAKIH ABDESSALAM EZZAHRAOUI',
    '0619777712', 'parent.malak1051@gmail.com', 'Amina', 'Quartier Hay Rahma, Salé', '0682100027', 'Aucune', '2021-07-23', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 353/600: Nadir Benzineb (CE4)
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('benzineb.nadir-eleve@tarl.ma', 'benzineb2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Nadir', 'Benzineb', '2015-09-04', 'CE4', 'FAKIH ABDESSALAM EZZAHRAOUI',
    '0667344985', 'parent.nadir1052@gmail.com', 'Samira', 'Quartier Hay Rahma, Salé', '0699191140', 'Allergie aux arachides', '2022-10-04', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 354/600: Ilyas Benjelloun (CE4)
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('benjelloun.ilyas-eleve@tarl.ma', 'benjelloun2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Ilyas', 'Benjelloun', '2015-08-10', 'CE4', 'FAKIH ABDESSALAM EZZAHRAOUI',
    '0606378161', 'parent.ilyas1053@gmail.com', 'Amina', 'Quartier Hay Salam, Salé', '0600805232', 'Allergie aux arachides', '2024-11-10', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 355/600: Kenza Rais (CE4)
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('rais.kenza-eleve@tarl.ma', 'rais2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Kenza', 'Rais', '2015-08-02', 'CE4', 'FAKIH ABDESSALAM EZZAHRAOUI',
    '0658158423', 'parent.kenza1054@gmail.com', 'Mohamed', 'Quartier Hay Salam, Salé', '0638205505', 'Diabète', '2021-07-22', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 356/600: Mustapha Rais (CE4)
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('rais.mustapha-eleve@tarl.ma', 'rais2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Mustapha', 'Rais', '2015-10-06', 'CE4', 'FAKIH ABDESSALAM EZZAHRAOUI',
    '0625924840', 'parent.mustapha1055@gmail.com', 'Fatima', 'Quartier Sidi Moussa, Salé', '0657145892', 'Asthme léger', '2021-08-15', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 357/600: Anas Benzineb (CE4)
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('benzineb.anas-eleve@tarl.ma', 'benzineb2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Anas', 'Benzineb', '2015-09-15', 'CE4', 'FAKIH ABDESSALAM EZZAHRAOUI',
    '0695417741', 'parent.anas1056@gmail.com', 'Amina', 'Quartier Bettana, Salé', '0610822599', 'Allergie pollen', '2022-05-28', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 358/600: Rayan Rifi (CE4)
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('rifi.rayan-eleve@tarl.ma', 'rifi2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Rayan', 'Rifi', '2015-11-08', 'CE4', 'FAKIH ABDESSALAM EZZAHRAOUI',
    '0643657311', 'parent.rayan1057@gmail.com', 'Nora', 'Quartier Tabriquet, Salé', '0680474159', 'Aucune', '2025-02-18', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 359/600: Bilal Benzineb (CE4)
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('benzineb.bilal-eleve@tarl.ma', 'benzineb2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Bilal', 'Benzineb', '2015-12-11', 'CE4', 'FAKIH ABDESSALAM EZZAHRAOUI',
    '0651236692', 'parent.bilal1058@gmail.com', 'Nora', 'Quartier Tabriquet, Salé', '0690229804', 'Asthme léger', '2021-03-09', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 360/600: Ilyas El Idrissi (CE4)
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('elidrissi.ilyas-eleve@tarl.ma', 'elidrissi2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Ilyas', 'El Idrissi', '2015-10-06', 'CE4', 'FAKIH ABDESSALAM EZZAHRAOUI',
    '0607978068', 'parent.ilyas1059@gmail.com', 'Hassan', 'Quartier Hay Salam, Salé', '0681793292', 'Allergie aux arachides', '2022-09-16', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 361/600: Abdelaziz Alami (CE4)
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('alami.abdelaziz-eleve@tarl.ma', 'alami2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Abdelaziz', 'Alami', '2015-05-09', 'CE4', 'FAKIH ABDESSALAM EZZAHRAOUI',
    '0688586849', 'parent.abdelaziz1060@gmail.com', 'Nora', 'Quartier Tabriquet, Salé', '0607871021', 'Asthme léger', '2023-01-17', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 362/600: Amina El Idrissi (CE4)
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('elidrissi.amina-eleve@tarl.ma', 'elidrissi2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Amina', 'El Idrissi', '2015-06-22', 'CE4', 'FAKIH ABDESSALAM EZZAHRAOUI',
    '0618420214', 'parent.amina1061@gmail.com', 'Nora', 'Quartier Hay Salam, Salé', '0679453210', 'Asthme léger', '2023-12-09', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 363/600: Aya Tahiri (CE4)
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('tahiri.aya-eleve@tarl.ma', 'tahiri2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Aya', 'Tahiri', '2016-03-27', 'CE4', 'FAKIH ABDESSALAM EZZAHRAOUI',
    '0697049145', 'parent.aya1062@gmail.com', 'Mohamed', 'Quartier Hay Salam, Salé', '0606495326', 'Asthme léger', '2023-03-17', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 364/600: Sara Maaroufi (CE4)
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('maaroufi.sara-eleve@tarl.ma', 'maaroufi2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Sara', 'Maaroufi', '2016-03-14', 'CE4', 'FAKIH ABDESSALAM EZZAHRAOUI',
    '0641649520', 'parent.sara1063@gmail.com', 'Amina', 'Quartier Hay Rahma, Salé', '0612161673', 'Allergie pollen', '2021-04-08', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 365/600: Adam Berrada (CE4)
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('berrada.adam-eleve@tarl.ma', 'berrada2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Adam', 'Berrada', '2016-03-17', 'CE4', 'FAKIH ABDESSALAM EZZAHRAOUI',
    '0606193699', 'parent.adam1064@gmail.com', 'Nora', 'Quartier Sidi Moussa, Salé', '0643468086', 'Aucune', '2025-03-10', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 366/600: Salma Rais (CE4)
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('rais.salma-eleve@tarl.ma', 'rais2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Salma', 'Rais', '2015-09-29', 'CE4', 'FAKIH ABDESSALAM EZZAHRAOUI',
    '0673035130', 'parent.salma1065@gmail.com', 'Ahmed', 'Quartier Tabriquet, Salé', '0664882378', 'Allergie pollen', '2024-08-30', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 367/600: Malak Oulad (CE4)
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('oulad.malak-eleve@tarl.ma', 'oulad2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Malak', 'Oulad', '2016-03-30', 'CE4', 'FAKIH ABDESSALAM EZZAHRAOUI',
    '0640131702', 'parent.malak1066@gmail.com', 'Amina', 'Quartier Sidi Moussa, Salé', '0627563050', 'Allergie pollen', '2025-01-22', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 368/600: Ismail Tahiri (CE4)
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('tahiri.ismail-eleve@tarl.ma', 'tahiri2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Ismail', 'Tahiri', '2016-01-25', 'CE4', 'FAKIH ABDESSALAM EZZAHRAOUI',
    '0639889275', 'parent.ismail1067@gmail.com', 'Samira', 'Quartier Tabriquet, Salé', '0610679355', 'Allergie pollen', '2022-11-22', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 369/600: Asmae Fassi (CE4)
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('fassi.asmae-eleve@tarl.ma', 'fassi2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Asmae', 'Fassi', '2015-04-30', 'CE4', 'FAKIH ABDESSALAM EZZAHRAOUI',
    '0657659402', 'parent.asmae1068@gmail.com', 'Amina', 'Quartier Hay Rahma, Salé', '0612117816', 'Diabète', '2021-08-02', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 370/600: Yasmina Sbai (CE4)
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('sbai.yasmina-eleve@tarl.ma', 'sbai2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Yasmina', 'Sbai', '2016-02-07', 'CE4', 'FAKIH ABDESSALAM EZZAHRAOUI',
    '0691267515', 'parent.yasmina1069@gmail.com', 'Khalid', 'Quartier Hay Salam, Salé', '0645803178', 'Diabète', '2022-11-08', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 371/600: Samira Faqihi (CE4)
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('faqihi.samira-eleve@tarl.ma', 'faqihi2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Samira', 'Faqihi', '2016-04-04', 'CE4', 'FAKIH ABDESSALAM EZZAHRAOUI',
    '0679568417', 'parent.samira1070@gmail.com', 'Hassan', 'Quartier Bettana, Salé', '0685662404', 'Allergie aux arachides', '2023-11-30', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 372/600: Mohamed Boukili (CE4)
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('boukili.mohamed-eleve@tarl.ma', 'boukili2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Mohamed', 'Boukili', '2015-07-08', 'CE4', 'FAKIH ABDESSALAM EZZAHRAOUI',
    '0644003506', 'parent.mohamed1071@gmail.com', 'Fatima', 'Quartier Bettana, Salé', '0608646690', 'Allergie pollen', '2021-05-10', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 373/600: Youssef Alami (CE4)
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('alami.youssef-eleve@tarl.ma', 'alami2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Youssef', 'Alami', '2015-12-21', 'CE4', 'FAKIH ABDESSALAM EZZAHRAOUI',
    '0677278142', 'parent.youssef1072@gmail.com', 'Ahmed', 'Quartier Hay Salam, Salé', '0638750568', 'Diabète', '2023-03-03', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 374/600: Siham Rais (CE4)
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('rais.siham-eleve@tarl.ma', 'rais2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Siham', 'Rais', '2015-12-29', 'CE4', 'FAKIH ABDESSALAM EZZAHRAOUI',
    '0691461797', 'parent.siham1073@gmail.com', 'Fatima', 'Quartier Hay Rahma, Salé', '0680257588', 'Allergie aux arachides', '2021-06-23', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 375/600: Amina Rais (CE4)
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('rais.amina-eleve@tarl.ma', 'rais2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Amina', 'Rais', '2016-03-23', 'CE4', 'FAKIH ABDESSALAM EZZAHRAOUI',
    '0621965783', 'parent.amina1074@gmail.com', 'Fatima', 'Quartier Sidi Moussa, Salé', '0652481688', 'Diabète', '2020-09-12', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 376/600: Soukaina Sbai (CE4)
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('sbai.soukaina-eleve@tarl.ma', 'sbai2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Soukaina', 'Sbai', '2015-12-18', 'CE4', 'FAKIH ABDESSALAM EZZAHRAOUI',
    '0666914403', 'parent.soukaina1075@gmail.com', 'Fatima', 'Quartier Bettana, Salé', '0662949538', 'Allergie pollen', '2023-07-19', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 377/600: Mohamed Amrani (CE4)
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('amrani.mohamed-eleve@tarl.ma', 'amrani2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Mohamed', 'Amrani', '2015-08-29', 'CE4', 'FAKIH ABDESSALAM EZZAHRAOUI',
    '0686757903', 'parent.mohamed1076@gmail.com', 'Fatima', 'Quartier Tabriquet, Salé', '0681532607', 'Diabète', '2024-09-03', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 378/600: Zakaria Amrani (CE4)
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('amrani.zakaria-eleve@tarl.ma', 'amrani2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Zakaria', 'Amrani', '2016-03-04', 'CE4', 'FAKIH ABDESSALAM EZZAHRAOUI',
    '0615793707', 'parent.zakaria1077@gmail.com', 'Hassan', 'Quartier Hay Rahma, Salé', '0608613412', 'Aucune', '2020-07-09', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 379/600: Ilyas Hakimi (CE4)
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('hakimi.ilyas-eleve@tarl.ma', 'hakimi2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Ilyas', 'Hakimi', '2015-06-01', 'CE4', 'FAKIH ABDESSALAM EZZAHRAOUI',
    '0660366112', 'parent.ilyas1078@gmail.com', 'Ahmed', 'Quartier Bettana, Salé', '0672576791', 'Allergie aux arachides', '2024-12-19', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 380/600: Youssef Haddad (CE4)
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('haddad.youssef-eleve@tarl.ma', 'haddad2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Youssef', 'Haddad', '2015-08-22', 'CE4', 'FAKIH ABDESSALAM EZZAHRAOUI',
    '0660965107', 'parent.youssef1079@gmail.com', 'Mohamed', 'Quartier Hay Rahma, Salé', '0674297842', 'Diabète', '2022-05-07', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 381/600: Ibrahim Boukili (CE4)
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('boukili.ibrahim-eleve@tarl.ma', 'boukili2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Ibrahim', 'Boukili', '2015-06-30', 'CE4', 'FAKIH ABDESSALAM EZZAHRAOUI',
    '0631803602', 'parent.ibrahim1080@gmail.com', 'Khalid', 'Quartier Hay Rahma, Salé', '0699058548', 'Aucune', '2020-06-23', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 382/600: Malak El Fassi (CE4)
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('elfassi.malak-eleve@tarl.ma', 'elfassi2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Malak', 'El Fassi', '2016-03-10', 'CE4', 'FAKIH ABDESSALAM EZZAHRAOUI',
    '0608502426', 'parent.malak1081@gmail.com', 'Nora', 'Quartier Hay Salam, Salé', '0654611996', 'Aucune', '2023-04-13', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 383/600: Asmae Haddad (CE4)
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('haddad.asmae-eleve@tarl.ma', 'haddad2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Asmae', 'Haddad', '2015-12-28', 'CE4', 'FAKIH ABDESSALAM EZZAHRAOUI',
    '0690244558', 'parent.asmae1082@gmail.com', 'Hassan', 'Quartier Sidi Moussa, Salé', '0614819798', 'Allergie pollen', '2022-03-23', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 384/600: Ilyas Tahiri (CE4)
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('tahiri.ilyas-eleve@tarl.ma', 'tahiri2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Ilyas', 'Tahiri', '2015-10-13', 'CE4', 'FAKIH ABDESSALAM EZZAHRAOUI',
    '0640573766', 'parent.ilyas1083@gmail.com', 'Amina', 'Quartier Hay Rahma, Salé', '0611660999', 'Diabète', '2023-03-17', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 385/600: Chaimae Alami (CE4)
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('alami.chaimae-eleve@tarl.ma', 'alami2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Chaimae', 'Alami', '2016-02-03', 'CE4', 'FAKIH ABDESSALAM EZZAHRAOUI',
    '0676815266', 'parent.chaimae1084@gmail.com', 'Amina', 'Quartier Sidi Moussa, Salé', '0630105722', 'Aucune', '2023-08-23', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 386/600: Omar Saidi (CE4)
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('saidi.omar-eleve@tarl.ma', 'saidi2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Omar', 'Saidi', '2015-08-23', 'CE4', 'FAKIH ABDESSALAM EZZAHRAOUI',
    '0651849018', 'parent.omar1085@gmail.com', 'Mohamed', 'Quartier Hay Salam, Salé', '0637397452', 'Diabète', '2023-06-03', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 387/600: Rachida Hakimi (CE4)
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('hakimi.rachida-eleve@tarl.ma', 'hakimi2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Rachida', 'Hakimi', '2015-07-26', 'CE4', 'FAKIH ABDESSALAM EZZAHRAOUI',
    '0658559995', 'parent.rachida1086@gmail.com', 'Ahmed', 'Quartier Bettana, Salé', '0644722875', 'Allergie pollen', '2022-07-01', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 388/600: Ikram Faqihi (CE4)
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('faqihi.ikram-eleve@tarl.ma', 'faqihi2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Ikram', 'Faqihi', '2015-11-17', 'CE4', 'FAKIH ABDESSALAM EZZAHRAOUI',
    '0622066144', 'parent.ikram1087@gmail.com', 'Fatima', 'Quartier Hay Salam, Salé', '0662700415', 'Diabète', '2023-09-22', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 389/600: Mehdi Rais (CE4)
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('rais.mehdi-eleve@tarl.ma', 'rais2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Mehdi', 'Rais', '2015-10-27', 'CE4', 'FAKIH ABDESSALAM EZZAHRAOUI',
    '0692290541', 'parent.mehdi1088@gmail.com', 'Amina', 'Quartier Sidi Moussa, Salé', '0699958289', 'Allergie aux arachides', '2022-04-27', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 390/600: Houda El Haq (CE4)
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('elhaq.houda-eleve@tarl.ma', 'elhaq2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Houda', 'El Haq', '2016-03-14', 'CE4', 'FAKIH ABDESSALAM EZZAHRAOUI',
    '0638409305', 'parent.houda1089@gmail.com', 'Ahmed', 'Quartier Tabriquet, Salé', '0646883698', 'Allergie aux arachides', '2023-10-22', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 391/600: Adil El Idrissi (CE4)
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('elidrissi.adil-eleve@tarl.ma', 'elidrissi2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Adil', 'El Idrissi', '2015-12-07', 'CE4', 'FAKIH ABDESSALAM EZZAHRAOUI',
    '0631670341', 'parent.adil1090@gmail.com', 'Khalid', 'Quartier Tabriquet, Salé', '0672173816', 'Asthme léger', '2022-01-31', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 392/600: Nora Bennani (CE4)
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('bennani.nora-eleve@tarl.ma', 'bennani2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Nora', 'Bennani', '2015-08-10', 'CE4', 'FAKIH ABDESSALAM EZZAHRAOUI',
    '0686792428', 'parent.nora1091@gmail.com', 'Amina', 'Quartier Sidi Moussa, Salé', '0651629942', 'Asthme léger', '2023-12-05', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 393/600: Nadir Cherkaoui (CE4)
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('cherkaoui.nadir-eleve@tarl.ma', 'cherkaoui2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Nadir', 'Cherkaoui', '2016-01-22', 'CE4', 'FAKIH ABDESSALAM EZZAHRAOUI',
    '0610653148', 'parent.nadir1092@gmail.com', 'Hassan', 'Quartier Bettana, Salé', '0668419679', 'Asthme léger', '2022-11-30', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 394/600: Tahar Faqihi (CE4)
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('faqihi.tahar-eleve@tarl.ma', 'faqihi2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Tahar', 'Faqihi', '2015-08-22', 'CE4', 'FAKIH ABDESSALAM EZZAHRAOUI',
    '0606908694', 'parent.tahar1093@gmail.com', 'Hassan', 'Quartier Sidi Moussa, Salé', '0666033901', 'Allergie pollen', '2023-11-26', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 395/600: Kenza Saidi (CE4)
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('saidi.kenza-eleve@tarl.ma', 'saidi2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Kenza', 'Saidi', '2016-03-01', 'CE4', 'FAKIH ABDESSALAM EZZAHRAOUI',
    '0641519406', 'parent.kenza1094@gmail.com', 'Ahmed', 'Quartier Hay Salam, Salé', '0604127529', 'Diabète', '2025-01-20', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 396/600: Nabil El Fassi (CE4)
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('elfassi.nabil-eleve@tarl.ma', 'elfassi2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Nabil', 'El Fassi', '2015-06-05', 'CE4', 'FAKIH ABDESSALAM EZZAHRAOUI',
    '0610154029', 'parent.nabil1095@gmail.com', 'Khalid', 'Quartier Bettana, Salé', '0641378915', 'Aucune', '2022-05-27', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 397/600: Samira Zouiten (CE4)
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('zouiten.samira-eleve@tarl.ma', 'zouiten2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Samira', 'Zouiten', '2015-04-25', 'CE4', 'FAKIH ABDESSALAM EZZAHRAOUI',
    '0695553323', 'parent.samira1096@gmail.com', 'Amina', 'Quartier Hay Rahma, Salé', '0655202838', 'Aucune', '2020-05-18', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 398/600: Rachida Chakiri (CE4)
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('chakiri.rachida-eleve@tarl.ma', 'chakiri2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Rachida', 'Chakiri', '2016-01-09', 'CE4', 'FAKIH ABDESSALAM EZZAHRAOUI',
    '0606851150', 'parent.rachida1097@gmail.com', 'Khalid', 'Quartier Hay Rahma, Salé', '0628744257', 'Allergie pollen', '2023-02-13', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 399/600: Saad Chakiri (CE4)
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('chakiri.saad-eleve@tarl.ma', 'chakiri2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Saad', 'Chakiri', '2015-06-21', 'CE4', 'FAKIH ABDESSALAM EZZAHRAOUI',
    '0657411621', 'parent.saad1098@gmail.com', 'Samira', 'Quartier Hay Rahma, Salé', '0641753674', 'Allergie aux arachides', '2022-09-09', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 400/600: Lina Bennani (CE4)
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('bennani.lina-eleve@tarl.ma', 'bennani2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Lina', 'Bennani', '2016-01-29', 'CE4', 'FAKIH ABDESSALAM EZZAHRAOUI',
    '0673670414', 'parent.lina1099@gmail.com', 'Fatima', 'Quartier Hay Rahma, Salé', '0690848434', 'Allergie pollen', '2021-03-07', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;


-- ========== NIVEAU CE5 (100 élèves) ==========

-- Élève 401/600: Saad Alami (CE5)
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('alami.saad-eleve@tarl.ma', 'alami2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Saad', 'Alami', '2014-08-07', 'CE5', 'FAKIH ABDESSALAM EZZAHRAOUI',
    '0616633390', 'parent.saad1100@gmail.com', 'Mohamed', 'Quartier Tabriquet, Salé', '0605641587', 'Asthme léger', '2021-04-01', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 402/600: Yasmina Tahiri (CE5)
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('tahiri.yasmina-eleve@tarl.ma', 'tahiri2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Yasmina', 'Tahiri', '2014-05-27', 'CE5', 'FAKIH ABDESSALAM EZZAHRAOUI',
    '0616189373', 'parent.yasmina1101@gmail.com', 'Khalid', 'Quartier Tabriquet, Salé', '0627057119', 'Aucune', '2022-12-28', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 403/600: Asmae Zouiten (CE5)
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('zouiten.asmae-eleve@tarl.ma', 'zouiten2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Asmae', 'Zouiten', '2015-02-12', 'CE5', 'FAKIH ABDESSALAM EZZAHRAOUI',
    '0605690097', 'parent.asmae1102@gmail.com', 'Amina', 'Quartier Bettana, Salé', '0613931799', 'Diabète', '2020-05-02', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 404/600: Khalid Berrada (CE5)
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('berrada.khalid-eleve@tarl.ma', 'berrada2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Khalid', 'Berrada', '2014-05-21', 'CE5', 'FAKIH ABDESSALAM EZZAHRAOUI',
    '0694245009', 'parent.khalid1103@gmail.com', 'Fatima', 'Quartier Sidi Moussa, Salé', '0637461803', 'Asthme léger', '2022-05-05', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 405/600: Rayan Saidi (CE5)
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('saidi.rayan-eleve@tarl.ma', 'saidi2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Rayan', 'Saidi', '2014-11-05', 'CE5', 'FAKIH ABDESSALAM EZZAHRAOUI',
    '0685395211', 'parent.rayan1104@gmail.com', 'Fatima', 'Quartier Hay Salam, Salé', '0658575417', 'Allergie aux arachides', '2023-02-27', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 406/600: Siham Alami (CE5)
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('alami.siham-eleve@tarl.ma', 'alami2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Siham', 'Alami', '2015-03-15', 'CE5', 'FAKIH ABDESSALAM EZZAHRAOUI',
    '0650990613', 'parent.siham1105@gmail.com', 'Khalid', 'Quartier Sidi Moussa, Salé', '0646572527', 'Asthme léger', '2022-05-15', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 407/600: Nora Benjelloun (CE5)
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('benjelloun.nora-eleve@tarl.ma', 'benjelloun2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Nora', 'Benjelloun', '2015-02-02', 'CE5', 'FAKIH ABDESSALAM EZZAHRAOUI',
    '0677737639', 'parent.nora1106@gmail.com', 'Mohamed', 'Quartier Sidi Moussa, Salé', '0632053600', 'Aucune', '2020-12-19', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 408/600: Ikram Maaroufi (CE5)
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('maaroufi.ikram-eleve@tarl.ma', 'maaroufi2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Ikram', 'Maaroufi', '2014-04-16', 'CE5', 'FAKIH ABDESSALAM EZZAHRAOUI',
    '0675306611', 'parent.ikram1107@gmail.com', 'Khalid', 'Quartier Hay Rahma, Salé', '0631617708', 'Asthme léger', '2021-10-26', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 409/600: Salma Benzineb (CE5)
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('benzineb.salma-eleve@tarl.ma', 'benzineb2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Salma', 'Benzineb', '2014-07-25', 'CE5', 'FAKIH ABDESSALAM EZZAHRAOUI',
    '0656151844', 'parent.salma1108@gmail.com', 'Hassan', 'Quartier Sidi Moussa, Salé', '0621007809', 'Aucune', '2020-10-27', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 410/600: Anas Amrani (CE5)
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('amrani.anas-eleve@tarl.ma', 'amrani2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Anas', 'Amrani', '2014-11-13', 'CE5', 'FAKIH ABDESSALAM EZZAHRAOUI',
    '0610765399', 'parent.anas1109@gmail.com', 'Hassan', 'Quartier Bettana, Salé', '0657725225', 'Allergie aux arachides', '2021-09-29', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 411/600: Yasmina Chakiri (CE5)
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('chakiri.yasmina-eleve@tarl.ma', 'chakiri2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Yasmina', 'Chakiri', '2014-04-19', 'CE5', 'FAKIH ABDESSALAM EZZAHRAOUI',
    '0626282887', 'parent.yasmina1110@gmail.com', 'Nora', 'Quartier Bettana, Salé', '0607647813', 'Allergie pollen', '2023-01-11', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 412/600: Othmane Toumi (CE5)
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('toumi.othmane-eleve@tarl.ma', 'toumi2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Othmane', 'Toumi', '2015-01-30', 'CE5', 'FAKIH ABDESSALAM EZZAHRAOUI',
    '0649669351', 'parent.othmane1111@gmail.com', 'Mohamed', 'Quartier Hay Rahma, Salé', '0663033183', 'Allergie aux arachides', '2022-11-08', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 413/600: Sofiane Saidi (CE5)
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('saidi.sofiane-eleve@tarl.ma', 'saidi2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Sofiane', 'Saidi', '2014-05-04', 'CE5', 'FAKIH ABDESSALAM EZZAHRAOUI',
    '0611866637', 'parent.sofiane1112@gmail.com', 'Mohamed', 'Quartier Hay Rahma, Salé', '0624032689', 'Diabète', '2020-10-30', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 414/600: Soukaina Faqihi (CE5)
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('faqihi.soukaina-eleve@tarl.ma', 'faqihi2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Soukaina', 'Faqihi', '2014-09-08', 'CE5', 'FAKIH ABDESSALAM EZZAHRAOUI',
    '0620807435', 'parent.soukaina1113@gmail.com', 'Hassan', 'Quartier Sidi Moussa, Salé', '0644656309', 'Allergie pollen', '2024-12-28', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 415/600: Wafae El Fassi (CE5)
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('elfassi.wafae-eleve@tarl.ma', 'elfassi2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Wafae', 'El Fassi', '2015-01-01', 'CE5', 'FAKIH ABDESSALAM EZZAHRAOUI',
    '0699917009', 'parent.wafae1114@gmail.com', 'Samira', 'Quartier Tabriquet, Salé', '0660529013', 'Diabète', '2024-10-28', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 416/600: Ibrahim Berrada (CE5)
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('berrada.ibrahim-eleve@tarl.ma', 'berrada2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Ibrahim', 'Berrada', '2014-09-27', 'CE5', 'FAKIH ABDESSALAM EZZAHRAOUI',
    '0691239373', 'parent.ibrahim1115@gmail.com', 'Amina', 'Quartier Hay Salam, Salé', '0627992561', 'Asthme léger', '2023-01-02', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 417/600: Sofiane Zouiten (CE5)
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('zouiten.sofiane-eleve@tarl.ma', 'zouiten2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Sofiane', 'Zouiten', '2015-01-21', 'CE5', 'FAKIH ABDESSALAM EZZAHRAOUI',
    '0681521751', 'parent.sofiane1116@gmail.com', 'Khalid', 'Quartier Tabriquet, Salé', '0633243758', 'Aucune', '2022-06-30', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 418/600: Chaimae Fassi (CE5)
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('fassi.chaimae-eleve@tarl.ma', 'fassi2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Chaimae', 'Fassi', '2014-07-25', 'CE5', 'FAKIH ABDESSALAM EZZAHRAOUI',
    '0620827555', 'parent.chaimae1117@gmail.com', 'Mohamed', 'Quartier Bettana, Salé', '0628604312', 'Allergie aux arachides', '2024-10-27', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 419/600: Rania Bennani (CE5)
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('bennani.rania-eleve@tarl.ma', 'bennani2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Rania', 'Bennani', '2015-02-21', 'CE5', 'FAKIH ABDESSALAM EZZAHRAOUI',
    '0630742102', 'parent.rania1118@gmail.com', 'Nora', 'Quartier Sidi Moussa, Salé', '0621048040', 'Allergie aux arachides', '2023-04-17', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 420/600: Siham Haddad (CE5)
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('haddad.siham-eleve@tarl.ma', 'haddad2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Siham', 'Haddad', '2014-08-01', 'CE5', 'FAKIH ABDESSALAM EZZAHRAOUI',
    '0652923933', 'parent.siham1119@gmail.com', 'Amina', 'Quartier Sidi Moussa, Salé', '0656094521', 'Asthme léger', '2025-01-12', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 421/600: Asmae Chraibi (CE5)
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('chraibi.asmae-eleve@tarl.ma', 'chraibi2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Asmae', 'Chraibi', '2015-01-09', 'CE5', 'FAKIH ABDESSALAM EZZAHRAOUI',
    '0607325624', 'parent.asmae1120@gmail.com', 'Khalid', 'Quartier Hay Salam, Salé', '0680556330', 'Aucune', '2024-05-27', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 422/600: Rachida Bensaid (CE5)
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('bensaid.rachida-eleve@tarl.ma', 'bensaid2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Rachida', 'Bensaid', '2014-10-18', 'CE5', 'FAKIH ABDESSALAM EZZAHRAOUI',
    '0639948381', 'parent.rachida1121@gmail.com', 'Hassan', 'Quartier Hay Rahma, Salé', '0658885575', 'Aucune', '2024-10-03', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 423/600: Amina Hakimi (CE5)
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('hakimi.amina-eleve@tarl.ma', 'hakimi2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Amina', 'Hakimi', '2015-01-29', 'CE5', 'FAKIH ABDESSALAM EZZAHRAOUI',
    '0666088449', 'parent.amina1122@gmail.com', 'Ahmed', 'Quartier Tabriquet, Salé', '0611810695', 'Allergie aux arachides', '2024-08-02', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 424/600: Omar Fassi (CE5)
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('fassi.omar-eleve@tarl.ma', 'fassi2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Omar', 'Fassi', '2014-08-03', 'CE5', 'FAKIH ABDESSALAM EZZAHRAOUI',
    '0645038134', 'parent.omar1123@gmail.com', 'Ahmed', 'Quartier Hay Rahma, Salé', '0655321272', 'Diabète', '2021-11-08', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 425/600: Nada Rais (CE5)
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('rais.nada-eleve@tarl.ma', 'rais2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Nada', 'Rais', '2014-10-20', 'CE5', 'FAKIH ABDESSALAM EZZAHRAOUI',
    '0684700164', 'parent.nada1124@gmail.com', 'Hassan', 'Quartier Hay Rahma, Salé', '0623782695', 'Asthme léger', '2022-07-18', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 426/600: Othmane Bennani (CE5)
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('bennani.othmane-eleve@tarl.ma', 'bennani2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Othmane', 'Bennani', '2014-08-08', 'CE5', 'FAKIH ABDESSALAM EZZAHRAOUI',
    '0620399512', 'parent.othmane1125@gmail.com', 'Amina', 'Quartier Tabriquet, Salé', '0640379876', 'Allergie aux arachides', '2023-04-12', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 427/600: Ibrahim Zouiten (CE5)
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('zouiten.ibrahim-eleve@tarl.ma', 'zouiten2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Ibrahim', 'Zouiten', '2014-09-23', 'CE5', 'FAKIH ABDESSALAM EZZAHRAOUI',
    '0601511842', 'parent.ibrahim1126@gmail.com', 'Nora', 'Quartier Tabriquet, Salé', '0630870890', 'Aucune', '2021-05-31', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 428/600: Samira Tahiri (CE5)
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('tahiri.samira-eleve@tarl.ma', 'tahiri2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Samira', 'Tahiri', '2014-05-05', 'CE5', 'FAKIH ABDESSALAM EZZAHRAOUI',
    '0640778793', 'parent.samira1127@gmail.com', 'Ahmed', 'Quartier Sidi Moussa, Salé', '0656393128', 'Diabète', '2024-04-17', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 429/600: Fatima Zouiten (CE5)
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('zouiten.fatima-eleve@tarl.ma', 'zouiten2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Fatima', 'Zouiten', '2015-01-04', 'CE5', 'FAKIH ABDESSALAM EZZAHRAOUI',
    '0667160171', 'parent.fatima1128@gmail.com', 'Amina', 'Quartier Sidi Moussa, Salé', '0687135420', 'Diabète', '2023-02-25', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 430/600: Houda Benjelloun (CE5)
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('benjelloun.houda-eleve@tarl.ma', 'benjelloun2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Houda', 'Benjelloun', '2014-07-11', 'CE5', 'FAKIH ABDESSALAM EZZAHRAOUI',
    '0661330888', 'parent.houda1129@gmail.com', 'Fatima', 'Quartier Hay Rahma, Salé', '0685917470', 'Aucune', '2024-06-28', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 431/600: Samira El Haq (CE5)
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('elhaq.samira-eleve@tarl.ma', 'elhaq2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Samira', 'El Haq', '2014-04-19', 'CE5', 'FAKIH ABDESSALAM EZZAHRAOUI',
    '0626841207', 'parent.samira1130@gmail.com', 'Ahmed', 'Quartier Hay Rahma, Salé', '0635281912', 'Diabète', '2021-11-19', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 432/600: Tahar Benzineb (CE5)
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('benzineb.tahar-eleve@tarl.ma', 'benzineb2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Tahar', 'Benzineb', '2014-11-08', 'CE5', 'FAKIH ABDESSALAM EZZAHRAOUI',
    '0609571950', 'parent.tahar1131@gmail.com', 'Amina', 'Quartier Sidi Moussa, Salé', '0627927368', 'Diabète', '2025-03-10', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 433/600: Sofia Haddad (CE5)
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('haddad.sofia-eleve@tarl.ma', 'haddad2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Sofia', 'Haddad', '2014-10-29', 'CE5', 'FAKIH ABDESSALAM EZZAHRAOUI',
    '0662847202', 'parent.sofia1132@gmail.com', 'Nora', 'Quartier Bettana, Salé', '0658543529', 'Aucune', '2020-12-04', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 434/600: Rania El Idrissi (CE5)
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('elidrissi.rania-eleve@tarl.ma', 'elidrissi2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Rania', 'El Idrissi', '2014-08-31', 'CE5', 'FAKIH ABDESSALAM EZZAHRAOUI',
    '0656811245', 'parent.rania1133@gmail.com', 'Mohamed', 'Quartier Hay Salam, Salé', '0672625970', 'Diabète', '2020-11-21', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 435/600: Ismail Haddad (CE5)
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('haddad.ismail-eleve@tarl.ma', 'haddad2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Ismail', 'Haddad', '2014-04-30', 'CE5', 'FAKIH ABDESSALAM EZZAHRAOUI',
    '0611921569', 'parent.ismail1134@gmail.com', 'Ahmed', 'Quartier Sidi Moussa, Salé', '0668665967', 'Allergie aux arachides', '2020-08-27', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 436/600: Chaimae Ramdani (CE5)
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('ramdani.chaimae-eleve@tarl.ma', 'ramdani2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Chaimae', 'Ramdani', '2014-06-14', 'CE5', 'FAKIH ABDESSALAM EZZAHRAOUI',
    '0635341446', 'parent.chaimae1135@gmail.com', 'Hassan', 'Quartier Hay Salam, Salé', '0677462604', 'Aucune', '2022-08-16', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 437/600: Chaimae Berrada (CE5)
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('berrada.chaimae-eleve@tarl.ma', 'berrada2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Chaimae', 'Berrada', '2015-01-15', 'CE5', 'FAKIH ABDESSALAM EZZAHRAOUI',
    '0671077229', 'parent.chaimae1136@gmail.com', 'Ahmed', 'Quartier Hay Rahma, Salé', '0677640266', 'Aucune', '2024-09-05', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 438/600: Soukaina Saidi (CE5)
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('saidi.soukaina-eleve@tarl.ma', 'saidi2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Soukaina', 'Saidi', '2015-01-28', 'CE5', 'FAKIH ABDESSALAM EZZAHRAOUI',
    '0617739749', 'parent.soukaina1137@gmail.com', 'Amina', 'Quartier Tabriquet, Salé', '0639309730', 'Allergie pollen', '2023-11-24', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 439/600: Othmane Maaroufi (CE5)
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('maaroufi.othmane-eleve@tarl.ma', 'maaroufi2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Othmane', 'Maaroufi', '2015-02-04', 'CE5', 'FAKIH ABDESSALAM EZZAHRAOUI',
    '0664885003', 'parent.othmane1138@gmail.com', 'Khalid', 'Quartier Sidi Moussa, Salé', '0619468544', 'Allergie pollen', '2021-11-05', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 440/600: Soukaina El Fassi (CE5)
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('elfassi.soukaina-eleve@tarl.ma', 'elfassi2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Soukaina', 'El Fassi', '2014-12-15', 'CE5', 'FAKIH ABDESSALAM EZZAHRAOUI',
    '0691203470', 'parent.soukaina1139@gmail.com', 'Samira', 'Quartier Hay Rahma, Salé', '0665861794', 'Asthme léger', '2022-08-09', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 441/600: Rachida El Haq (CE5)
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('elhaq.rachida-eleve@tarl.ma', 'elhaq2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Rachida', 'El Haq', '2014-10-20', 'CE5', 'FAKIH ABDESSALAM EZZAHRAOUI',
    '0632345578', 'parent.rachida1140@gmail.com', 'Ahmed', 'Quartier Bettana, Salé', '0631366375', 'Aucune', '2022-03-05', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 442/600: Kenza Benjelloun (CE5)
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('benjelloun.kenza-eleve@tarl.ma', 'benjelloun2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Kenza', 'Benjelloun', '2015-01-03', 'CE5', 'FAKIH ABDESSALAM EZZAHRAOUI',
    '0696064435', 'parent.kenza1141@gmail.com', 'Khalid', 'Quartier Sidi Moussa, Salé', '0669846040', 'Asthme léger', '2023-06-12', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 443/600: Ayoub Kabbaj (CE5)
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('kabbaj.ayoub-eleve@tarl.ma', 'kabbaj2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Ayoub', 'Kabbaj', '2015-02-01', 'CE5', 'FAKIH ABDESSALAM EZZAHRAOUI',
    '0624207805', 'parent.ayoub1142@gmail.com', 'Mohamed', 'Quartier Sidi Moussa, Salé', '0646271765', 'Diabète', '2023-11-04', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 444/600: Ilham Mouhoub (CE5)
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('mouhoub.ilham-eleve@tarl.ma', 'mouhoub2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Ilham', 'Mouhoub', '2015-01-18', 'CE5', 'FAKIH ABDESSALAM EZZAHRAOUI',
    '0633355259', 'parent.ilham1143@gmail.com', 'Nora', 'Quartier Hay Rahma, Salé', '0610226167', 'Asthme léger', '2024-08-15', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 445/600: Samira Mouhoub (CE5)
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('mouhoub.samira-eleve@tarl.ma', 'mouhoub2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Samira', 'Mouhoub', '2014-08-11', 'CE5', 'FAKIH ABDESSALAM EZZAHRAOUI',
    '0635974384', 'parent.samira1144@gmail.com', 'Hassan', 'Quartier Sidi Moussa, Salé', '0682458561', 'Aucune', '2020-06-21', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 446/600: Yacine Fassi (CE5)
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('fassi.yacine-eleve@tarl.ma', 'fassi2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Yacine', 'Fassi', '2014-06-13', 'CE5', 'FAKIH ABDESSALAM EZZAHRAOUI',
    '0650391678', 'parent.yacine1145@gmail.com', 'Amina', 'Quartier Hay Rahma, Salé', '0660743335', 'Diabète', '2020-07-09', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 447/600: Sara Bensaid (CE5)
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('bensaid.sara-eleve@tarl.ma', 'bensaid2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Sara', 'Bensaid', '2015-01-17', 'CE5', 'FAKIH ABDESSALAM EZZAHRAOUI',
    '0632771578', 'parent.sara1146@gmail.com', 'Fatima', 'Quartier Hay Salam, Salé', '0640739713', 'Aucune', '2025-02-24', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 448/600: Mehdi Benzineb (CE5)
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('benzineb.mehdi-eleve@tarl.ma', 'benzineb2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Mehdi', 'Benzineb', '2015-01-30', 'CE5', 'FAKIH ABDESSALAM EZZAHRAOUI',
    '0614269311', 'parent.mehdi1147@gmail.com', 'Nora', 'Quartier Bettana, Salé', '0658482204', 'Asthme léger', '2021-10-19', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 449/600: Zineb Faqihi (CE5)
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('faqihi.zineb-eleve@tarl.ma', 'faqihi2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Zineb', 'Faqihi', '2014-05-05', 'CE5', 'FAKIH ABDESSALAM EZZAHRAOUI',
    '0654859060', 'parent.zineb1148@gmail.com', 'Khalid', 'Quartier Hay Rahma, Salé', '0674663031', 'Asthme léger', '2022-06-11', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 450/600: Siham Saidi (CE5)
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('saidi.siham-eleve@tarl.ma', 'saidi2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Siham', 'Saidi', '2014-12-01', 'CE5', 'FAKIH ABDESSALAM EZZAHRAOUI',
    '0612166595', 'parent.siham1149@gmail.com', 'Fatima', 'Quartier Tabriquet, Salé', '0662465719', 'Diabète', '2021-08-25', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 451/600: Ilham El Haq (CE5)
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('elhaq.ilham-eleve@tarl.ma', 'elhaq2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Ilham', 'El Haq', '2014-07-07', 'CE5', 'FAKIH ABDESSALAM EZZAHRAOUI',
    '0664762523', 'parent.ilham1150@gmail.com', 'Amina', 'Quartier Hay Rahma, Salé', '0683402893', 'Allergie aux arachides', '2021-10-26', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 452/600: Meryem Fassi (CE5)
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('fassi.meryem-eleve@tarl.ma', 'fassi2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Meryem', 'Fassi', '2014-06-26', 'CE5', 'FAKIH ABDESSALAM EZZAHRAOUI',
    '0675709089', 'parent.meryem1151@gmail.com', 'Nora', 'Quartier Hay Salam, Salé', '0654699136', 'Diabète', '2021-06-16', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 453/600: Houda Oulad (CE5)
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('oulad.houda-eleve@tarl.ma', 'oulad2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Houda', 'Oulad', '2014-09-28', 'CE5', 'FAKIH ABDESSALAM EZZAHRAOUI',
    '0677628107', 'parent.houda1152@gmail.com', 'Samira', 'Quartier Bettana, Salé', '0674342848', 'Aucune', '2024-06-04', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 454/600: Nadir Ramdani (CE5)
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('ramdani.nadir-eleve@tarl.ma', 'ramdani2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Nadir', 'Ramdani', '2015-01-31', 'CE5', 'FAKIH ABDESSALAM EZZAHRAOUI',
    '0690565111', 'parent.nadir1153@gmail.com', 'Ahmed', 'Quartier Sidi Moussa, Salé', '0654416548', 'Diabète', '2024-08-13', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 455/600: Sofiane Benzineb (CE5)
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('benzineb.sofiane-eleve@tarl.ma', 'benzineb2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Sofiane', 'Benzineb', '2014-08-25', 'CE5', 'FAKIH ABDESSALAM EZZAHRAOUI',
    '0641236443', 'parent.sofiane1154@gmail.com', 'Fatima', 'Quartier Bettana, Salé', '0669395624', 'Asthme léger', '2020-04-19', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 456/600: Hamza Bensaid (CE5)
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('bensaid.hamza-eleve@tarl.ma', 'bensaid2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Hamza', 'Bensaid', '2014-10-22', 'CE5', 'FAKIH ABDESSALAM EZZAHRAOUI',
    '0688182302', 'parent.hamza1155@gmail.com', 'Mohamed', 'Quartier Bettana, Salé', '0627086058', 'Allergie pollen', '2023-04-17', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 457/600: Ilham Haddad (CE5)
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('haddad.ilham-eleve@tarl.ma', 'haddad2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Ilham', 'Haddad', '2014-07-13', 'CE5', 'FAKIH ABDESSALAM EZZAHRAOUI',
    '0604729215', 'parent.ilham1156@gmail.com', 'Mohamed', 'Quartier Hay Rahma, Salé', '0675037798', 'Allergie pollen', '2024-12-27', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 458/600: Samira Ramdani (CE5)
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('ramdani.samira-eleve@tarl.ma', 'ramdani2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Samira', 'Ramdani', '2014-04-25', 'CE5', 'FAKIH ABDESSALAM EZZAHRAOUI',
    '0673157193', 'parent.samira1157@gmail.com', 'Fatima', 'Quartier Tabriquet, Salé', '0623305466', 'Allergie pollen', '2024-11-07', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 459/600: Dounia Rais (CE5)
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('rais.dounia-eleve@tarl.ma', 'rais2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Dounia', 'Rais', '2014-12-24', 'CE5', 'FAKIH ABDESSALAM EZZAHRAOUI',
    '0610105944', 'parent.dounia1158@gmail.com', 'Khalid', 'Quartier Bettana, Salé', '0658641965', 'Asthme léger', '2022-08-03', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 460/600: Anas Boukili (CE5)
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('boukili.anas-eleve@tarl.ma', 'boukili2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Anas', 'Boukili', '2014-06-04', 'CE5', 'FAKIH ABDESSALAM EZZAHRAOUI',
    '0655905527', 'parent.anas1159@gmail.com', 'Khalid', 'Quartier Sidi Moussa, Salé', '0686182203', 'Asthme léger', '2024-05-23', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 461/600: Nora Hakimi (CE5)
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('hakimi.nora-eleve@tarl.ma', 'hakimi2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Nora', 'Hakimi', '2015-01-16', 'CE5', 'FAKIH ABDESSALAM EZZAHRAOUI',
    '0623807132', 'parent.nora1160@gmail.com', 'Hassan', 'Quartier Hay Salam, Salé', '0650477155', 'Aucune', '2024-06-05', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 462/600: Ilyas Kabbaj (CE5)
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('kabbaj.ilyas-eleve@tarl.ma', 'kabbaj2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Ilyas', 'Kabbaj', '2015-03-18', 'CE5', 'FAKIH ABDESSALAM EZZAHRAOUI',
    '0643292577', 'parent.ilyas1161@gmail.com', 'Mohamed', 'Quartier Hay Salam, Salé', '0627709318', 'Aucune', '2021-07-08', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 463/600: Nada Benjelloun (CE5)
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('benjelloun.nada-eleve@tarl.ma', 'benjelloun2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Nada', 'Benjelloun', '2014-07-13', 'CE5', 'FAKIH ABDESSALAM EZZAHRAOUI',
    '0636920832', 'parent.nada1162@gmail.com', 'Fatima', 'Quartier Tabriquet, Salé', '0655662120', 'Allergie pollen', '2021-02-23', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 464/600: Hamza Sbai (CE5)
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('sbai.hamza-eleve@tarl.ma', 'sbai2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Hamza', 'Sbai', '2015-03-20', 'CE5', 'FAKIH ABDESSALAM EZZAHRAOUI',
    '0618303233', 'parent.hamza1163@gmail.com', 'Khalid', 'Quartier Hay Rahma, Salé', '0610247126', 'Allergie pollen', '2023-02-22', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 465/600: Soukaina Bensaid (CE5)
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('bensaid.soukaina-eleve@tarl.ma', 'bensaid2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Soukaina', 'Bensaid', '2015-01-10', 'CE5', 'FAKIH ABDESSALAM EZZAHRAOUI',
    '0627112902', 'parent.soukaina1164@gmail.com', 'Khalid', 'Quartier Hay Rahma, Salé', '0603545702', 'Allergie pollen', '2020-08-25', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 466/600: Ilham Boukili (CE5)
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('boukili.ilham-eleve@tarl.ma', 'boukili2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Ilham', 'Boukili', '2014-05-12', 'CE5', 'FAKIH ABDESSALAM EZZAHRAOUI',
    '0678538252', 'parent.ilham1165@gmail.com', 'Ahmed', 'Quartier Hay Rahma, Salé', '0640590982', 'Aucune', '2023-04-07', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 467/600: Rachida Fassi (CE5)
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('fassi.rachida-eleve@tarl.ma', 'fassi2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Rachida', 'Fassi', '2014-08-24', 'CE5', 'FAKIH ABDESSALAM EZZAHRAOUI',
    '0680086803', 'parent.rachida1166@gmail.com', 'Fatima', 'Quartier Bettana, Salé', '0684699884', 'Asthme léger', '2023-02-13', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 468/600: Houda Kabbaj (CE5)
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('kabbaj.houda-eleve@tarl.ma', 'kabbaj2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Houda', 'Kabbaj', '2015-04-03', 'CE5', 'FAKIH ABDESSALAM EZZAHRAOUI',
    '0677698309', 'parent.houda1167@gmail.com', 'Hassan', 'Quartier Bettana, Salé', '0651298192', 'Allergie aux arachides', '2021-08-01', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 469/600: Hicham Mouhoub (CE5)
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('mouhoub.hicham-eleve@tarl.ma', 'mouhoub2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Hicham', 'Mouhoub', '2014-11-21', 'CE5', 'FAKIH ABDESSALAM EZZAHRAOUI',
    '0626385394', 'parent.hicham1168@gmail.com', 'Fatima', 'Quartier Bettana, Salé', '0662063835', 'Aucune', '2023-07-19', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 470/600: Hind Maaroufi (CE5)
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('maaroufi.hind-eleve@tarl.ma', 'maaroufi2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Hind', 'Maaroufi', '2014-08-21', 'CE5', 'FAKIH ABDESSALAM EZZAHRAOUI',
    '0633571648', 'parent.hind1169@gmail.com', 'Mohamed', 'Quartier Sidi Moussa, Salé', '0676927307', 'Allergie aux arachides', '2021-08-24', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 471/600: Abdelaziz Tahiri (CE5)
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('tahiri.abdelaziz-eleve@tarl.ma', 'tahiri2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Abdelaziz', 'Tahiri', '2014-04-21', 'CE5', 'FAKIH ABDESSALAM EZZAHRAOUI',
    '0635003446', 'parent.abdelaziz1170@gmail.com', 'Hassan', 'Quartier Bettana, Salé', '0634476096', 'Allergie pollen', '2025-02-16', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 472/600: Dounia Cherkaoui (CE5)
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('cherkaoui.dounia-eleve@tarl.ma', 'cherkaoui2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Dounia', 'Cherkaoui', '2014-08-07', 'CE5', 'FAKIH ABDESSALAM EZZAHRAOUI',
    '0698555034', 'parent.dounia1171@gmail.com', 'Khalid', 'Quartier Sidi Moussa, Salé', '0660578676', 'Diabète', '2024-03-19', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 473/600: Ilham Fassi (CE5)
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('fassi.ilham-eleve@tarl.ma', 'fassi2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Ilham', 'Fassi', '2014-08-21', 'CE5', 'FAKIH ABDESSALAM EZZAHRAOUI',
    '0650471368', 'parent.ilham1172@gmail.com', 'Samira', 'Quartier Sidi Moussa, Salé', '0674796678', 'Asthme léger', '2022-07-04', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 474/600: Mustapha Oulad (CE5)
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('oulad.mustapha-eleve@tarl.ma', 'oulad2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Mustapha', 'Oulad', '2014-07-21', 'CE5', 'FAKIH ABDESSALAM EZZAHRAOUI',
    '0660512137', 'parent.mustapha1173@gmail.com', 'Mohamed', 'Quartier Bettana, Salé', '0629982578', 'Diabète', '2025-02-13', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 475/600: Nada Bensaid (CE5)
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('bensaid.nada-eleve@tarl.ma', 'bensaid2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Nada', 'Bensaid', '2014-05-24', 'CE5', 'FAKIH ABDESSALAM EZZAHRAOUI',
    '0684113152', 'parent.nada1174@gmail.com', 'Mohamed', 'Quartier Bettana, Salé', '0682253307', 'Diabète', '2025-01-15', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 476/600: Omar Boukili (CE5)
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('boukili.omar-eleve@tarl.ma', 'boukili2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Omar', 'Boukili', '2015-03-31', 'CE5', 'FAKIH ABDESSALAM EZZAHRAOUI',
    '0648836097', 'parent.omar1175@gmail.com', 'Khalid', 'Quartier Bettana, Salé', '0610749052', 'Asthme léger', '2021-06-04', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 477/600: Hamza Chraibi (CE5)
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('chraibi.hamza-eleve@tarl.ma', 'chraibi2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Hamza', 'Chraibi', '2014-04-24', 'CE5', 'FAKIH ABDESSALAM EZZAHRAOUI',
    '0656700599', 'parent.hamza1176@gmail.com', 'Khalid', 'Quartier Tabriquet, Salé', '0668308666', 'Asthme léger', '2025-03-06', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 478/600: Rania Amrani (CE5)
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('amrani.rania-eleve@tarl.ma', 'amrani2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Rania', 'Amrani', '2014-05-21', 'CE5', 'FAKIH ABDESSALAM EZZAHRAOUI',
    '0696663123', 'parent.rania1177@gmail.com', 'Samira', 'Quartier Sidi Moussa, Salé', '0652024208', 'Diabète', '2023-03-31', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 479/600: Rayan Benjelloun (CE5)
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('benjelloun.rayan-eleve@tarl.ma', 'benjelloun2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Rayan', 'Benjelloun', '2015-04-04', 'CE5', 'FAKIH ABDESSALAM EZZAHRAOUI',
    '0650845291', 'parent.rayan1178@gmail.com', 'Nora', 'Quartier Hay Rahma, Salé', '0680356151', 'Allergie aux arachides', '2022-07-05', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 480/600: Aya Benjelloun (CE5)
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('benjelloun.aya-eleve@tarl.ma', 'benjelloun2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Aya', 'Benjelloun', '2014-08-31', 'CE5', 'FAKIH ABDESSALAM EZZAHRAOUI',
    '0693896581', 'parent.aya1179@gmail.com', 'Samira', 'Quartier Tabriquet, Salé', '0694333768', 'Asthme léger', '2021-08-14', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 481/600: Ghita Zouiten (CE5)
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('zouiten.ghita-eleve@tarl.ma', 'zouiten2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Ghita', 'Zouiten', '2014-06-07', 'CE5', 'FAKIH ABDESSALAM EZZAHRAOUI',
    '0679298027', 'parent.ghita1180@gmail.com', 'Mohamed', 'Quartier Hay Rahma, Salé', '0682489273', 'Asthme léger', '2022-06-02', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 482/600: Karim Rifi (CE5)
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('rifi.karim-eleve@tarl.ma', 'rifi2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Karim', 'Rifi', '2014-05-08', 'CE5', 'FAKIH ABDESSALAM EZZAHRAOUI',
    '0698525079', 'parent.karim1181@gmail.com', 'Khalid', 'Quartier Hay Rahma, Salé', '0642840420', 'Asthme léger', '2022-04-11', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 483/600: Ayoub Tahiri (CE5)
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('tahiri.ayoub-eleve@tarl.ma', 'tahiri2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Ayoub', 'Tahiri', '2014-12-26', 'CE5', 'FAKIH ABDESSALAM EZZAHRAOUI',
    '0613173516', 'parent.ayoub1182@gmail.com', 'Amina', 'Quartier Tabriquet, Salé', '0695089440', 'Aucune', '2020-10-12', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 484/600: Nada Berrada (CE5)
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('berrada.nada-eleve@tarl.ma', 'berrada2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Nada', 'Berrada', '2014-07-20', 'CE5', 'FAKIH ABDESSALAM EZZAHRAOUI',
    '0661463405', 'parent.nada1183@gmail.com', 'Hassan', 'Quartier Hay Rahma, Salé', '0625959127', 'Aucune', '2020-11-24', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 485/600: Adil Chraibi (CE5)
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('chraibi.adil-eleve@tarl.ma', 'chraibi2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Adil', 'Chraibi', '2015-02-15', 'CE5', 'FAKIH ABDESSALAM EZZAHRAOUI',
    '0690544022', 'parent.adil1184@gmail.com', 'Samira', 'Quartier Bettana, Salé', '0631297640', 'Asthme léger', '2022-12-27', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 486/600: Asmae Ramdani (CE5)
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('ramdani.asmae-eleve@tarl.ma', 'ramdani2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Asmae', 'Ramdani', '2014-09-29', 'CE5', 'FAKIH ABDESSALAM EZZAHRAOUI',
    '0675155603', 'parent.asmae1185@gmail.com', 'Amina', 'Quartier Sidi Moussa, Salé', '0611067964', 'Aucune', '2022-02-23', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 487/600: Ghita Saidi (CE5)
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('saidi.ghita-eleve@tarl.ma', 'saidi2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Ghita', 'Saidi', '2014-12-18', 'CE5', 'FAKIH ABDESSALAM EZZAHRAOUI',
    '0601855935', 'parent.ghita1186@gmail.com', 'Mohamed', 'Quartier Hay Salam, Salé', '0630571605', 'Allergie pollen', '2022-09-13', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 488/600: Rachida Boukili (CE5)
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('boukili.rachida-eleve@tarl.ma', 'boukili2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Rachida', 'Boukili', '2014-12-30', 'CE5', 'FAKIH ABDESSALAM EZZAHRAOUI',
    '0647507777', 'parent.rachida1187@gmail.com', 'Khalid', 'Quartier Bettana, Salé', '0633063619', 'Aucune', '2020-05-11', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 489/600: Sofia Fassi (CE5)
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('fassi.sofia-eleve@tarl.ma', 'fassi2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Sofia', 'Fassi', '2014-10-04', 'CE5', 'FAKIH ABDESSALAM EZZAHRAOUI',
    '0682797422', 'parent.sofia1188@gmail.com', 'Hassan', 'Quartier Sidi Moussa, Salé', '0674720691', 'Allergie pollen', '2022-03-22', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 490/600: Omar Sbai (CE5)
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('sbai.omar-eleve@tarl.ma', 'sbai2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Omar', 'Sbai', '2014-09-16', 'CE5', 'FAKIH ABDESSALAM EZZAHRAOUI',
    '0620243675', 'parent.omar1189@gmail.com', 'Mohamed', 'Quartier Hay Rahma, Salé', '0641644032', 'Asthme léger', '2024-04-29', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 491/600: Lina Kabbaj (CE5)
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('kabbaj.lina-eleve@tarl.ma', 'kabbaj2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Lina', 'Kabbaj', '2015-04-08', 'CE5', 'FAKIH ABDESSALAM EZZAHRAOUI',
    '0611384945', 'parent.lina1190@gmail.com', 'Khalid', 'Quartier Tabriquet, Salé', '0647650822', 'Allergie aux arachides', '2024-06-08', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 492/600: Mustapha Benzineb (CE5)
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('benzineb.mustapha-eleve@tarl.ma', 'benzineb2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Mustapha', 'Benzineb', '2015-01-31', 'CE5', 'FAKIH ABDESSALAM EZZAHRAOUI',
    '0670875315', 'parent.mustapha1191@gmail.com', 'Hassan', 'Quartier Sidi Moussa, Salé', '0669202694', 'Allergie aux arachides', '2024-03-31', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 493/600: Nada Kabbaj (CE5)
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('kabbaj.nada-eleve@tarl.ma', 'kabbaj2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Nada', 'Kabbaj', '2014-04-30', 'CE5', 'FAKIH ABDESSALAM EZZAHRAOUI',
    '0672988971', 'parent.nada1192@gmail.com', 'Mohamed', 'Quartier Bettana, Salé', '0659154318', 'Allergie pollen', '2020-06-01', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 494/600: Hind Toumi (CE5)
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('toumi.hind-eleve@tarl.ma', 'toumi2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Hind', 'Toumi', '2015-04-08', 'CE5', 'FAKIH ABDESSALAM EZZAHRAOUI',
    '0641957055', 'parent.hind1193@gmail.com', 'Hassan', 'Quartier Hay Salam, Salé', '0630107546', 'Diabète', '2022-11-04', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 495/600: Hassan Alami (CE5)
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('alami.hassan-eleve@tarl.ma', 'alami2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Hassan', 'Alami', '2014-04-23', 'CE5', 'FAKIH ABDESSALAM EZZAHRAOUI',
    '0620662962', 'parent.hassan1194@gmail.com', 'Nora', 'Quartier Hay Salam, Salé', '0609382065', 'Diabète', '2022-01-17', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 496/600: Saad Chraibi (CE5)
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('chraibi.saad-eleve@tarl.ma', 'chraibi2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Saad', 'Chraibi', '2014-09-03', 'CE5', 'FAKIH ABDESSALAM EZZAHRAOUI',
    '0624349177', 'parent.saad1195@gmail.com', 'Fatima', 'Quartier Bettana, Salé', '0685928724', 'Allergie aux arachides', '2021-11-30', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 497/600: Chaimae Cherkaoui (CE5)
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('cherkaoui.chaimae-eleve@tarl.ma', 'cherkaoui2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Chaimae', 'Cherkaoui', '2014-10-18', 'CE5', 'FAKIH ABDESSALAM EZZAHRAOUI',
    '0660304473', 'parent.chaimae1196@gmail.com', 'Ahmed', 'Quartier Tabriquet, Salé', '0628107707', 'Allergie pollen', '2022-04-13', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 498/600: Imane Hakimi (CE5)
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('hakimi.imane-eleve@tarl.ma', 'hakimi2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Imane', 'Hakimi', '2015-03-07', 'CE5', 'FAKIH ABDESSALAM EZZAHRAOUI',
    '0684219457', 'parent.imane1197@gmail.com', 'Fatima', 'Quartier Tabriquet, Salé', '0662138918', 'Asthme léger', '2023-07-15', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 499/600: Yasmina Haddad (CE5)
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('haddad.yasmina-eleve@tarl.ma', 'haddad2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Yasmina', 'Haddad', '2014-10-14', 'CE5', 'FAKIH ABDESSALAM EZZAHRAOUI',
    '0680215953', 'parent.yasmina1198@gmail.com', 'Khalid', 'Quartier Bettana, Salé', '0686093227', 'Allergie pollen', '2024-12-18', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 500/600: Wafae Alami (CE5)
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('alami.wafae-eleve@tarl.ma', 'alami2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Wafae', 'Alami', '2014-10-01', 'CE5', 'FAKIH ABDESSALAM EZZAHRAOUI',
    '0623215707', 'parent.wafae1199@gmail.com', 'Mohamed', 'Quartier Bettana, Salé', '0664264477', 'Asthme léger', '2024-09-17', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;


-- ========== NIVEAU CE6 (100 élèves) ==========

-- Élève 501/600: Amine El Fassi (CE6)
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('elfassi.amine-eleve@tarl.ma', 'elfassi2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Amine', 'El Fassi', '2013-11-03', 'CE6', 'FAKIH ABDESSALAM EZZAHRAOUI',
    '0628428541', 'parent.amine1200@gmail.com', 'Hassan', 'Quartier Sidi Moussa, Salé', '0621253871', 'Allergie aux arachides', '2025-02-26', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 502/600: Adam Bennani (CE6)
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('bennani.adam-eleve@tarl.ma', 'bennani2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Adam', 'Bennani', '2013-08-13', 'CE6', 'FAKIH ABDESSALAM EZZAHRAOUI',
    '0691692629', 'parent.adam1201@gmail.com', 'Amina', 'Quartier Sidi Moussa, Salé', '0604908504', 'Diabète', '2023-11-07', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 503/600: Rania Benzineb (CE6)
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('benzineb.rania-eleve@tarl.ma', 'benzineb2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Rania', 'Benzineb', '2013-04-15', 'CE6', 'FAKIH ABDESSALAM EZZAHRAOUI',
    '0627317494', 'parent.rania1202@gmail.com', 'Hassan', 'Quartier Sidi Moussa, Salé', '0695741230', 'Allergie pollen', '2022-01-08', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 504/600: Karim Oulad (CE6)
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('oulad.karim-eleve@tarl.ma', 'oulad2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Karim', 'Oulad', '2013-06-11', 'CE6', 'FAKIH ABDESSALAM EZZAHRAOUI',
    '0635416223', 'parent.karim1203@gmail.com', 'Samira', 'Quartier Hay Salam, Salé', '0686844602', 'Allergie pollen', '2023-05-27', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 505/600: Ghita Boukili (CE6)
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('boukili.ghita-eleve@tarl.ma', 'boukili2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Ghita', 'Boukili', '2014-02-05', 'CE6', 'FAKIH ABDESSALAM EZZAHRAOUI',
    '0606303188', 'parent.ghita1204@gmail.com', 'Nora', 'Quartier Sidi Moussa, Salé', '0653687830', 'Allergie pollen', '2024-04-05', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 506/600: Wafae Saidi (CE6)
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('saidi.wafae-eleve@tarl.ma', 'saidi2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Wafae', 'Saidi', '2013-08-12', 'CE6', 'FAKIH ABDESSALAM EZZAHRAOUI',
    '0659750222', 'parent.wafae1205@gmail.com', 'Hassan', 'Quartier Bettana, Salé', '0685935347', 'Aucune', '2024-11-24', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 507/600: Wafae Berrada (CE6)
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('berrada.wafae-eleve@tarl.ma', 'berrada2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Wafae', 'Berrada', '2014-02-05', 'CE6', 'FAKIH ABDESSALAM EZZAHRAOUI',
    '0635084192', 'parent.wafae1206@gmail.com', 'Mohamed', 'Quartier Bettana, Salé', '0671753963', 'Allergie aux arachides', '2024-05-31', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 508/600: Malak Saidi (CE6)
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('saidi.malak-eleve@tarl.ma', 'saidi2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Malak', 'Saidi', '2013-09-03', 'CE6', 'FAKIH ABDESSALAM EZZAHRAOUI',
    '0677777148', 'parent.malak1207@gmail.com', 'Amina', 'Quartier Tabriquet, Salé', '0675540990', 'Asthme léger', '2021-08-04', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 509/600: Ghita Amrani (CE6)
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('amrani.ghita-eleve@tarl.ma', 'amrani2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Ghita', 'Amrani', '2013-08-02', 'CE6', 'FAKIH ABDESSALAM EZZAHRAOUI',
    '0690641825', 'parent.ghita1208@gmail.com', 'Ahmed', 'Quartier Sidi Moussa, Salé', '0604712065', 'Allergie aux arachides', '2022-11-15', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 510/600: Meryem Benjelloun (CE6)
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('benjelloun.meryem-eleve@tarl.ma', 'benjelloun2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Meryem', 'Benjelloun', '2013-04-30', 'CE6', 'FAKIH ABDESSALAM EZZAHRAOUI',
    '0625385053', 'parent.meryem1209@gmail.com', 'Hassan', 'Quartier Sidi Moussa, Salé', '0628860399', 'Asthme léger', '2023-03-25', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 511/600: Hassan Bennani (CE6)
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('bennani.hassan-eleve@tarl.ma', 'bennani2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Hassan', 'Bennani', '2014-01-07', 'CE6', 'FAKIH ABDESSALAM EZZAHRAOUI',
    '0620071496', 'parent.hassan1210@gmail.com', 'Khalid', 'Quartier Sidi Moussa, Salé', '0614252706', 'Allergie aux arachides', '2020-05-06', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 512/600: Omar Zouiten (CE6)
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('zouiten.omar-eleve@tarl.ma', 'zouiten2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Omar', 'Zouiten', '2014-04-03', 'CE6', 'FAKIH ABDESSALAM EZZAHRAOUI',
    '0676384184', 'parent.omar1211@gmail.com', 'Amina', 'Quartier Sidi Moussa, Salé', '0675440669', 'Asthme léger', '2020-09-11', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 513/600: Nadir Amrani (CE6)
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('amrani.nadir-eleve@tarl.ma', 'amrani2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Nadir', 'Amrani', '2013-07-28', 'CE6', 'FAKIH ABDESSALAM EZZAHRAOUI',
    '0612264612', 'parent.nadir1212@gmail.com', 'Hassan', 'Quartier Hay Salam, Salé', '0621465930', 'Asthme léger', '2021-12-22', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 514/600: Nada Amrani (CE6)
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('amrani.nada-eleve@tarl.ma', 'amrani2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Nada', 'Amrani', '2013-12-25', 'CE6', 'FAKIH ABDESSALAM EZZAHRAOUI',
    '0616911409', 'parent.nada1213@gmail.com', 'Khalid', 'Quartier Tabriquet, Salé', '0610763873', 'Asthme léger', '2023-04-26', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 515/600: Imane Haddad (CE6)
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('haddad.imane-eleve@tarl.ma', 'haddad2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Imane', 'Haddad', '2013-08-17', 'CE6', 'FAKIH ABDESSALAM EZZAHRAOUI',
    '0629895504', 'parent.imane1214@gmail.com', 'Ahmed', 'Quartier Hay Salam, Salé', '0673503280', 'Allergie pollen', '2020-09-27', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 516/600: Hind Amrani (CE6)
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('amrani.hind-eleve@tarl.ma', 'amrani2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Hind', 'Amrani', '2013-04-23', 'CE6', 'FAKIH ABDESSALAM EZZAHRAOUI',
    '0612215831', 'parent.hind1215@gmail.com', 'Khalid', 'Quartier Tabriquet, Salé', '0656707454', 'Asthme léger', '2023-07-07', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 517/600: Youssef Benzineb (CE6)
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('benzineb.youssef-eleve@tarl.ma', 'benzineb2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Youssef', 'Benzineb', '2013-08-14', 'CE6', 'FAKIH ABDESSALAM EZZAHRAOUI',
    '0635011775', 'parent.youssef1216@gmail.com', 'Fatima', 'Quartier Tabriquet, Salé', '0686202263', 'Diabète', '2025-02-22', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 518/600: Fatima Rifi (CE6)
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('rifi.fatima-eleve@tarl.ma', 'rifi2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Fatima', 'Rifi', '2014-02-08', 'CE6', 'FAKIH ABDESSALAM EZZAHRAOUI',
    '0674611518', 'parent.fatima1217@gmail.com', 'Nora', 'Quartier Hay Salam, Salé', '0603508458', 'Allergie aux arachides', '2022-01-19', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 519/600: Soukaina Benzineb (CE6)
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('benzineb.soukaina-eleve@tarl.ma', 'benzineb2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Soukaina', 'Benzineb', '2013-05-21', 'CE6', 'FAKIH ABDESSALAM EZZAHRAOUI',
    '0639558165', 'parent.soukaina1218@gmail.com', 'Mohamed', 'Quartier Sidi Moussa, Salé', '0623271177', 'Allergie pollen', '2024-01-02', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 520/600: Salma Faqihi (CE6)
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('faqihi.salma-eleve@tarl.ma', 'faqihi2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Salma', 'Faqihi', '2013-10-30', 'CE6', 'FAKIH ABDESSALAM EZZAHRAOUI',
    '0629344563', 'parent.salma1219@gmail.com', 'Khalid', 'Quartier Hay Rahma, Salé', '0631935399', 'Asthme léger', '2021-10-07', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 521/600: Nada Alami (CE6)
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('alami.nada-eleve@tarl.ma', 'alami2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Nada', 'Alami', '2014-02-05', 'CE6', 'FAKIH ABDESSALAM EZZAHRAOUI',
    '0612094909', 'parent.nada1220@gmail.com', 'Nora', 'Quartier Bettana, Salé', '0675290072', 'Diabète', '2020-11-23', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 522/600: Houda Bennani (CE6)
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('bennani.houda-eleve@tarl.ma', 'bennani2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Houda', 'Bennani', '2013-12-01', 'CE6', 'FAKIH ABDESSALAM EZZAHRAOUI',
    '0607369471', 'parent.houda1221@gmail.com', 'Hassan', 'Quartier Tabriquet, Salé', '0617952294', 'Aucune', '2024-06-04', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 523/600: Adam Saidi (CE6)
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('saidi.adam-eleve@tarl.ma', 'saidi2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Adam', 'Saidi', '2013-10-15', 'CE6', 'FAKIH ABDESSALAM EZZAHRAOUI',
    '0601495540', 'parent.adam1222@gmail.com', 'Nora', 'Quartier Tabriquet, Salé', '0680456059', 'Allergie aux arachides', '2020-06-05', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 524/600: Youssef Mouhoub (CE6)
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('mouhoub.youssef-eleve@tarl.ma', 'mouhoub2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Youssef', 'Mouhoub', '2013-06-05', 'CE6', 'FAKIH ABDESSALAM EZZAHRAOUI',
    '0667288068', 'parent.youssef1223@gmail.com', 'Nora', 'Quartier Hay Rahma, Salé', '0645936972', 'Aucune', '2024-09-21', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 525/600: Rania Bensaid (CE6)
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('bensaid.rania-eleve@tarl.ma', 'bensaid2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Rania', 'Bensaid', '2014-02-06', 'CE6', 'FAKIH ABDESSALAM EZZAHRAOUI',
    '0676796302', 'parent.rania1224@gmail.com', 'Khalid', 'Quartier Bettana, Salé', '0624094308', 'Aucune', '2024-12-30', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 526/600: Anas Tahiri (CE6)
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('tahiri.anas-eleve@tarl.ma', 'tahiri2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Anas', 'Tahiri', '2014-03-03', 'CE6', 'FAKIH ABDESSALAM EZZAHRAOUI',
    '0635337714', 'parent.anas1225@gmail.com', 'Ahmed', 'Quartier Hay Salam, Salé', '0659589705', 'Diabète', '2022-05-02', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 527/600: Reda Boukili (CE6)
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('boukili.reda-eleve@tarl.ma', 'boukili2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Reda', 'Boukili', '2013-06-13', 'CE6', 'FAKIH ABDESSALAM EZZAHRAOUI',
    '0679368499', 'parent.reda1226@gmail.com', 'Nora', 'Quartier Bettana, Salé', '0671207566', 'Diabète', '2021-08-04', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 528/600: Abdelaziz Chraibi (CE6)
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('chraibi.abdelaziz-eleve@tarl.ma', 'chraibi2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Abdelaziz', 'Chraibi', '2013-08-17', 'CE6', 'FAKIH ABDESSALAM EZZAHRAOUI',
    '0662836519', 'parent.abdelaziz1227@gmail.com', 'Amina', 'Quartier Tabriquet, Salé', '0622764771', 'Aucune', '2022-06-11', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 529/600: Lina Rais (CE6)
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('rais.lina-eleve@tarl.ma', 'rais2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Lina', 'Rais', '2013-08-25', 'CE6', 'FAKIH ABDESSALAM EZZAHRAOUI',
    '0679453061', 'parent.lina1228@gmail.com', 'Hassan', 'Quartier Hay Salam, Salé', '0686669951', 'Allergie aux arachides', '2024-02-02', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 530/600: Adil Alami (CE6)
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('alami.adil-eleve@tarl.ma', 'alami2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Adil', 'Alami', '2013-04-19', 'CE6', 'FAKIH ABDESSALAM EZZAHRAOUI',
    '0699047482', 'parent.adil1229@gmail.com', 'Khalid', 'Quartier Bettana, Salé', '0649317026', 'Asthme léger', '2024-02-10', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 531/600: Reda Kabbaj (CE6)
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('kabbaj.reda-eleve@tarl.ma', 'kabbaj2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Reda', 'Kabbaj', '2013-07-05', 'CE6', 'FAKIH ABDESSALAM EZZAHRAOUI',
    '0626031102', 'parent.reda1230@gmail.com', 'Khalid', 'Quartier Tabriquet, Salé', '0608376692', 'Allergie aux arachides', '2023-09-08', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 532/600: Zakaria Rais (CE6)
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('rais.zakaria-eleve@tarl.ma', 'rais2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Zakaria', 'Rais', '2013-11-22', 'CE6', 'FAKIH ABDESSALAM EZZAHRAOUI',
    '0668022231', 'parent.zakaria1231@gmail.com', 'Khalid', 'Quartier Tabriquet, Salé', '0661010112', 'Aucune', '2023-03-08', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 533/600: Othmane Benjelloun (CE6)
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('benjelloun.othmane-eleve@tarl.ma', 'benjelloun2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Othmane', 'Benjelloun', '2014-01-19', 'CE6', 'FAKIH ABDESSALAM EZZAHRAOUI',
    '0632105682', 'parent.othmane1232@gmail.com', 'Amina', 'Quartier Sidi Moussa, Salé', '0684746749', 'Diabète', '2024-12-19', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 534/600: Adam Benzineb (CE6)
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('benzineb.adam-eleve@tarl.ma', 'benzineb2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Adam', 'Benzineb', '2013-10-10', 'CE6', 'FAKIH ABDESSALAM EZZAHRAOUI',
    '0634884011', 'parent.adam1233@gmail.com', 'Khalid', 'Quartier Hay Salam, Salé', '0644684022', 'Aucune', '2025-01-12', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 535/600: Omar Chakiri (CE6)
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('chakiri.omar-eleve@tarl.ma', 'chakiri2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Omar', 'Chakiri', '2013-08-27', 'CE6', 'FAKIH ABDESSALAM EZZAHRAOUI',
    '0665955573', 'parent.omar1234@gmail.com', 'Samira', 'Quartier Sidi Moussa, Salé', '0618307204', 'Allergie aux arachides', '2020-12-12', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 536/600: Anas Haddad (CE6)
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('haddad.anas-eleve@tarl.ma', 'haddad2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Anas', 'Haddad', '2013-12-18', 'CE6', 'FAKIH ABDESSALAM EZZAHRAOUI',
    '0674240308', 'parent.anas1235@gmail.com', 'Ahmed', 'Quartier Sidi Moussa, Salé', '0632443335', 'Diabète', '2022-10-25', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 537/600: Ikram Fassi (CE6)
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('fassi.ikram-eleve@tarl.ma', 'fassi2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Ikram', 'Fassi', '2013-08-04', 'CE6', 'FAKIH ABDESSALAM EZZAHRAOUI',
    '0665431463', 'parent.ikram1236@gmail.com', 'Amina', 'Quartier Tabriquet, Salé', '0608689521', 'Diabète', '2022-06-29', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 538/600: Mohamed Rifi (CE6)
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('rifi.mohamed-eleve@tarl.ma', 'rifi2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Mohamed', 'Rifi', '2014-01-28', 'CE6', 'FAKIH ABDESSALAM EZZAHRAOUI',
    '0612049923', 'parent.mohamed1237@gmail.com', 'Samira', 'Quartier Hay Salam, Salé', '0618089755', 'Aucune', '2021-11-12', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 539/600: Laila Haddad (CE6)
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('haddad.laila-eleve@tarl.ma', 'haddad2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Laila', 'Haddad', '2013-06-25', 'CE6', 'FAKIH ABDESSALAM EZZAHRAOUI',
    '0658828056', 'parent.laila1238@gmail.com', 'Khalid', 'Quartier Bettana, Salé', '0624169275', 'Diabète', '2022-05-15', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 540/600: Mohamed Benjelloun (CE6)
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('benjelloun.mohamed-eleve@tarl.ma', 'benjelloun2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Mohamed', 'Benjelloun', '2013-05-02', 'CE6', 'FAKIH ABDESSALAM EZZAHRAOUI',
    '0640571045', 'parent.mohamed1239@gmail.com', 'Hassan', 'Quartier Tabriquet, Salé', '0669044174', 'Aucune', '2023-06-23', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 541/600: Sofiane Haddad (CE6)
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('haddad.sofiane-eleve@tarl.ma', 'haddad2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Sofiane', 'Haddad', '2013-06-21', 'CE6', 'FAKIH ABDESSALAM EZZAHRAOUI',
    '0635539438', 'parent.sofiane1240@gmail.com', 'Fatima', 'Quartier Hay Rahma, Salé', '0677894201', 'Asthme léger', '2022-04-12', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 542/600: Sofia Hakimi (CE6)
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('hakimi.sofia-eleve@tarl.ma', 'hakimi2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Sofia', 'Hakimi', '2013-09-23', 'CE6', 'FAKIH ABDESSALAM EZZAHRAOUI',
    '0639068288', 'parent.sofia1241@gmail.com', 'Nora', 'Quartier Tabriquet, Salé', '0645354156', 'Allergie aux arachides', '2023-09-04', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 543/600: Chaimae Chraibi (CE6)
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('chraibi.chaimae-eleve@tarl.ma', 'chraibi2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Chaimae', 'Chraibi', '2014-02-21', 'CE6', 'FAKIH ABDESSALAM EZZAHRAOUI',
    '0653650327', 'parent.chaimae1242@gmail.com', 'Khalid', 'Quartier Sidi Moussa, Salé', '0649396633', 'Asthme léger', '2021-03-24', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 544/600: Nabil Benzineb (CE6)
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('benzineb.nabil-eleve@tarl.ma', 'benzineb2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Nabil', 'Benzineb', '2013-12-13', 'CE6', 'FAKIH ABDESSALAM EZZAHRAOUI',
    '0603410584', 'parent.nabil1243@gmail.com', 'Hassan', 'Quartier Tabriquet, Salé', '0683479971', 'Diabète', '2021-04-10', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 545/600: Reda Alami (CE6)
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('alami.reda-eleve@tarl.ma', 'alami2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Reda', 'Alami', '2013-10-07', 'CE6', 'FAKIH ABDESSALAM EZZAHRAOUI',
    '0613989008', 'parent.reda1244@gmail.com', 'Samira', 'Quartier Sidi Moussa, Salé', '0633689040', 'Aucune', '2024-08-16', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 546/600: Nabil Mouhoub (CE6)
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('mouhoub.nabil-eleve@tarl.ma', 'mouhoub2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Nabil', 'Mouhoub', '2013-09-21', 'CE6', 'FAKIH ABDESSALAM EZZAHRAOUI',
    '0697146071', 'parent.nabil1245@gmail.com', 'Hassan', 'Quartier Sidi Moussa, Salé', '0678580140', 'Asthme léger', '2023-06-27', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 547/600: Mehdi Toumi (CE6)
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('toumi.mehdi-eleve@tarl.ma', 'toumi2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Mehdi', 'Toumi', '2013-04-23', 'CE6', 'FAKIH ABDESSALAM EZZAHRAOUI',
    '0623852885', 'parent.mehdi1246@gmail.com', 'Mohamed', 'Quartier Hay Rahma, Salé', '0654654167', 'Allergie aux arachides', '2022-02-01', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 548/600: Adil Kabbaj (CE6)
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('kabbaj.adil-eleve@tarl.ma', 'kabbaj2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Adil', 'Kabbaj', '2014-04-03', 'CE6', 'FAKIH ABDESSALAM EZZAHRAOUI',
    '0602949466', 'parent.adil1247@gmail.com', 'Samira', 'Quartier Hay Rahma, Salé', '0671534251', 'Allergie aux arachides', '2022-04-14', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 549/600: Ikram Chakiri (CE6)
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('chakiri.ikram-eleve@tarl.ma', 'chakiri2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Ikram', 'Chakiri', '2013-10-01', 'CE6', 'FAKIH ABDESSALAM EZZAHRAOUI',
    '0603634254', 'parent.ikram1248@gmail.com', 'Fatima', 'Quartier Sidi Moussa, Salé', '0690550204', 'Diabète', '2023-10-14', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 550/600: Asmae Faqihi (CE6)
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('faqihi.asmae-eleve@tarl.ma', 'faqihi2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Asmae', 'Faqihi', '2013-05-08', 'CE6', 'FAKIH ABDESSALAM EZZAHRAOUI',
    '0672897169', 'parent.asmae1249@gmail.com', 'Mohamed', 'Quartier Bettana, Salé', '0603874563', 'Asthme léger', '2021-02-11', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 551/600: Imane Benzineb (CE6)
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('benzineb.imane-eleve@tarl.ma', 'benzineb2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Imane', 'Benzineb', '2014-03-27', 'CE6', 'FAKIH ABDESSALAM EZZAHRAOUI',
    '0634711681', 'parent.imane1250@gmail.com', 'Amina', 'Quartier Hay Rahma, Salé', '0637062591', 'Diabète', '2022-09-12', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 552/600: Ilham Maaroufi (CE6)
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('maaroufi.ilham-eleve@tarl.ma', 'maaroufi2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Ilham', 'Maaroufi', '2014-02-09', 'CE6', 'FAKIH ABDESSALAM EZZAHRAOUI',
    '0601517441', 'parent.ilham1251@gmail.com', 'Fatima', 'Quartier Hay Salam, Salé', '0643624167', 'Allergie pollen', '2024-05-01', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 553/600: Imane Amrani (CE6)
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('amrani.imane-eleve@tarl.ma', 'amrani2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Imane', 'Amrani', '2013-11-28', 'CE6', 'FAKIH ABDESSALAM EZZAHRAOUI',
    '0614838322', 'parent.imane1252@gmail.com', 'Nora', 'Quartier Hay Rahma, Salé', '0636210761', 'Asthme léger', '2023-05-18', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 554/600: Ayoub Chakiri (CE6)
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('chakiri.ayoub-eleve@tarl.ma', 'chakiri2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Ayoub', 'Chakiri', '2014-01-26', 'CE6', 'FAKIH ABDESSALAM EZZAHRAOUI',
    '0651230312', 'parent.ayoub1253@gmail.com', 'Mohamed', 'Quartier Bettana, Salé', '0636278815', 'Diabète', '2022-05-29', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 555/600: Nabil Boukili (CE6)
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('boukili.nabil-eleve@tarl.ma', 'boukili2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Nabil', 'Boukili', '2014-01-20', 'CE6', 'FAKIH ABDESSALAM EZZAHRAOUI',
    '0608434450', 'parent.nabil1254@gmail.com', 'Ahmed', 'Quartier Hay Rahma, Salé', '0626351151', 'Aucune', '2024-02-01', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 556/600: Wafae Bensaid (CE6)
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('bensaid.wafae-eleve@tarl.ma', 'bensaid2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Wafae', 'Bensaid', '2013-12-21', 'CE6', 'FAKIH ABDESSALAM EZZAHRAOUI',
    '0620052365', 'parent.wafae1255@gmail.com', 'Amina', 'Quartier Hay Salam, Salé', '0629350086', 'Asthme léger', '2023-03-15', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 557/600: Sara Boukili (CE6)
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('boukili.sara-eleve@tarl.ma', 'boukili2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Sara', 'Boukili', '2013-12-19', 'CE6', 'FAKIH ABDESSALAM EZZAHRAOUI',
    '0608114198', 'parent.sara1256@gmail.com', 'Ahmed', 'Quartier Tabriquet, Salé', '0655247717', 'Asthme léger', '2020-09-13', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 558/600: Chaimae Faqihi (CE6)
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('faqihi.chaimae-eleve@tarl.ma', 'faqihi2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Chaimae', 'Faqihi', '2013-05-09', 'CE6', 'FAKIH ABDESSALAM EZZAHRAOUI',
    '0615738214', 'parent.chaimae1257@gmail.com', 'Nora', 'Quartier Hay Rahma, Salé', '0620345924', 'Allergie aux arachides', '2022-10-23', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 559/600: Malak Sbai (CE6)
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('sbai.malak-eleve@tarl.ma', 'sbai2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Malak', 'Sbai', '2013-07-07', 'CE6', 'FAKIH ABDESSALAM EZZAHRAOUI',
    '0662267082', 'parent.malak1258@gmail.com', 'Amina', 'Quartier Sidi Moussa, Salé', '0693863544', 'Aucune', '2020-09-06', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 560/600: Khalid Chakiri (CE6)
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('chakiri.khalid-eleve@tarl.ma', 'chakiri2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Khalid', 'Chakiri', '2014-03-08', 'CE6', 'FAKIH ABDESSALAM EZZAHRAOUI',
    '0662032857', 'parent.khalid1259@gmail.com', 'Khalid', 'Quartier Bettana, Salé', '0658696166', 'Allergie pollen', '2024-10-31', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 561/600: Amine Bensaid (CE6)
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('bensaid.amine-eleve@tarl.ma', 'bensaid2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Amine', 'Bensaid', '2013-06-17', 'CE6', 'FAKIH ABDESSALAM EZZAHRAOUI',
    '0644004494', 'parent.amine1260@gmail.com', 'Khalid', 'Quartier Hay Rahma, Salé', '0659638323', 'Aucune', '2022-01-27', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 562/600: Imane Fassi (CE6)
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('fassi.imane-eleve@tarl.ma', 'fassi2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Imane', 'Fassi', '2013-06-26', 'CE6', 'FAKIH ABDESSALAM EZZAHRAOUI',
    '0698472706', 'parent.imane1261@gmail.com', 'Ahmed', 'Quartier Tabriquet, Salé', '0612123977', 'Allergie pollen', '2024-09-03', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 563/600: Mohamed Toumi (CE6)
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('toumi.mohamed-eleve@tarl.ma', 'toumi2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Mohamed', 'Toumi', '2013-04-21', 'CE6', 'FAKIH ABDESSALAM EZZAHRAOUI',
    '0603921438', 'parent.mohamed1262@gmail.com', 'Samira', 'Quartier Sidi Moussa, Salé', '0632508354', 'Asthme léger', '2021-06-03', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 564/600: Fatima Hakimi (CE6)
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('hakimi.fatima-eleve@tarl.ma', 'hakimi2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Fatima', 'Hakimi', '2013-12-21', 'CE6', 'FAKIH ABDESSALAM EZZAHRAOUI',
    '0687106851', 'parent.fatima1263@gmail.com', 'Amina', 'Quartier Sidi Moussa, Salé', '0660924168', 'Aucune', '2023-05-27', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 565/600: Yasmina Toumi (CE6)
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('toumi.yasmina-eleve@tarl.ma', 'toumi2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Yasmina', 'Toumi', '2013-11-27', 'CE6', 'FAKIH ABDESSALAM EZZAHRAOUI',
    '0639061316', 'parent.yasmina1264@gmail.com', 'Ahmed', 'Quartier Sidi Moussa, Salé', '0639462521', 'Aucune', '2021-06-28', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 566/600: Hamza Rifi (CE6)
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('rifi.hamza-eleve@tarl.ma', 'rifi2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Hamza', 'Rifi', '2013-08-23', 'CE6', 'FAKIH ABDESSALAM EZZAHRAOUI',
    '0639489738', 'parent.hamza1265@gmail.com', 'Fatima', 'Quartier Hay Rahma, Salé', '0617616907', 'Aucune', '2025-02-23', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 567/600: Yasmina Mouhoub (CE6)
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('mouhoub.yasmina-eleve@tarl.ma', 'mouhoub2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Yasmina', 'Mouhoub', '2013-07-06', 'CE6', 'FAKIH ABDESSALAM EZZAHRAOUI',
    '0615831076', 'parent.yasmina1266@gmail.com', 'Nora', 'Quartier Hay Rahma, Salé', '0674996628', 'Asthme léger', '2021-05-20', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 568/600: Chaimae Oulad (CE6)
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('oulad.chaimae-eleve@tarl.ma', 'oulad2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Chaimae', 'Oulad', '2013-11-12', 'CE6', 'FAKIH ABDESSALAM EZZAHRAOUI',
    '0664326231', 'parent.chaimae1267@gmail.com', 'Amina', 'Quartier Sidi Moussa, Salé', '0603962159', 'Diabète', '2022-03-14', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 569/600: Nora Mouhoub (CE6)
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('mouhoub.nora-eleve@tarl.ma', 'mouhoub2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Nora', 'Mouhoub', '2013-05-12', 'CE6', 'FAKIH ABDESSALAM EZZAHRAOUI',
    '0643652981', 'parent.nora1268@gmail.com', 'Mohamed', 'Quartier Hay Salam, Salé', '0626485053', 'Allergie pollen', '2024-04-23', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 570/600: Aya Zouiten (CE6)
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('zouiten.aya-eleve@tarl.ma', 'zouiten2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Aya', 'Zouiten', '2013-06-18', 'CE6', 'FAKIH ABDESSALAM EZZAHRAOUI',
    '0693059251', 'parent.aya1269@gmail.com', 'Ahmed', 'Quartier Bettana, Salé', '0696557873', 'Asthme léger', '2021-04-12', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 571/600: Hassan Sbai (CE6)
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('sbai.hassan-eleve@tarl.ma', 'sbai2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Hassan', 'Sbai', '2013-10-22', 'CE6', 'FAKIH ABDESSALAM EZZAHRAOUI',
    '0699589783', 'parent.hassan1270@gmail.com', 'Khalid', 'Quartier Sidi Moussa, Salé', '0692968375', 'Allergie aux arachides', '2021-03-07', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 572/600: Rayan Ramdani (CE6)
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('ramdani.rayan-eleve@tarl.ma', 'ramdani2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Rayan', 'Ramdani', '2014-04-06', 'CE6', 'FAKIH ABDESSALAM EZZAHRAOUI',
    '0637648377', 'parent.rayan1271@gmail.com', 'Amina', 'Quartier Sidi Moussa, Salé', '0628292123', 'Allergie aux arachides', '2021-04-30', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 573/600: Wafae Haddad (CE6)
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('haddad.wafae-eleve@tarl.ma', 'haddad2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Wafae', 'Haddad', '2013-05-31', 'CE6', 'FAKIH ABDESSALAM EZZAHRAOUI',
    '0692057210', 'parent.wafae1272@gmail.com', 'Samira', 'Quartier Bettana, Salé', '0669995598', 'Allergie pollen', '2023-07-14', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 574/600: Mohamed Berrada (CE6)
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('berrada.mohamed-eleve@tarl.ma', 'berrada2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Mohamed', 'Berrada', '2013-06-22', 'CE6', 'FAKIH ABDESSALAM EZZAHRAOUI',
    '0643014119', 'parent.mohamed1273@gmail.com', 'Samira', 'Quartier Hay Salam, Salé', '0676600400', 'Diabète', '2023-12-10', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 575/600: Kenza Boukili (CE6)
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('boukili.kenza-eleve@tarl.ma', 'boukili2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Kenza', 'Boukili', '2013-09-20', 'CE6', 'FAKIH ABDESSALAM EZZAHRAOUI',
    '0616461977', 'parent.kenza1274@gmail.com', 'Khalid', 'Quartier Tabriquet, Salé', '0670170523', 'Diabète', '2022-11-15', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 576/600: Omar Rifi (CE6)
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('rifi.omar-eleve@tarl.ma', 'rifi2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Omar', 'Rifi', '2013-11-02', 'CE6', 'FAKIH ABDESSALAM EZZAHRAOUI',
    '0630158487', 'parent.omar1275@gmail.com', 'Mohamed', 'Quartier Sidi Moussa, Salé', '0635813466', 'Allergie pollen', '2020-05-22', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 577/600: Aya Boukili (CE6)
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('boukili.aya-eleve@tarl.ma', 'boukili2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Aya', 'Boukili', '2013-07-14', 'CE6', 'FAKIH ABDESSALAM EZZAHRAOUI',
    '0695393782', 'parent.aya1276@gmail.com', 'Ahmed', 'Quartier Sidi Moussa, Salé', '0604235247', 'Aucune', '2021-06-04', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 578/600: Malak Benjelloun (CE6)
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('benjelloun.malak-eleve@tarl.ma', 'benjelloun2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Malak', 'Benjelloun', '2013-06-08', 'CE6', 'FAKIH ABDESSALAM EZZAHRAOUI',
    '0695879516', 'parent.malak1277@gmail.com', 'Khalid', 'Quartier Sidi Moussa, Salé', '0663235535', 'Allergie aux arachides', '2021-02-05', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 579/600: Karim Toumi (CE6)
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('toumi.karim-eleve@tarl.ma', 'toumi2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Karim', 'Toumi', '2013-06-06', 'CE6', 'FAKIH ABDESSALAM EZZAHRAOUI',
    '0605503106', 'parent.karim1278@gmail.com', 'Nora', 'Quartier Hay Rahma, Salé', '0654794515', 'Allergie pollen', '2023-03-03', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 580/600: Wafae Fassi (CE6)
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('fassi.wafae-eleve@tarl.ma', 'fassi2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Wafae', 'Fassi', '2013-11-15', 'CE6', 'FAKIH ABDESSALAM EZZAHRAOUI',
    '0666560423', 'parent.wafae1279@gmail.com', 'Mohamed', 'Quartier Bettana, Salé', '0636018164', 'Asthme léger', '2022-11-20', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 581/600: Soukaina Zouiten (CE6)
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('zouiten.soukaina-eleve@tarl.ma', 'zouiten2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Soukaina', 'Zouiten', '2013-08-16', 'CE6', 'FAKIH ABDESSALAM EZZAHRAOUI',
    '0641721409', 'parent.soukaina1280@gmail.com', 'Hassan', 'Quartier Hay Salam, Salé', '0628442402', 'Aucune', '2022-01-13', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 582/600: Khalid Benzineb (CE6)
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('benzineb.khalid-eleve@tarl.ma', 'benzineb2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Khalid', 'Benzineb', '2013-08-19', 'CE6', 'FAKIH ABDESSALAM EZZAHRAOUI',
    '0696340942', 'parent.khalid1281@gmail.com', 'Nora', 'Quartier Tabriquet, Salé', '0675795191', 'Allergie pollen', '2022-10-15', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 583/600: Wafae El Haq (CE6)
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('elhaq.wafae-eleve@tarl.ma', 'elhaq2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Wafae', 'El Haq', '2013-09-21', 'CE6', 'FAKIH ABDESSALAM EZZAHRAOUI',
    '0684408878', 'parent.wafae1282@gmail.com', 'Ahmed', 'Quartier Hay Rahma, Salé', '0658981128', 'Allergie pollen', '2024-12-06', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 584/600: Ilyas Zouiten (CE6)
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('zouiten.ilyas-eleve@tarl.ma', 'zouiten2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Ilyas', 'Zouiten', '2013-08-15', 'CE6', 'FAKIH ABDESSALAM EZZAHRAOUI',
    '0660613759', 'parent.ilyas1283@gmail.com', 'Khalid', 'Quartier Bettana, Salé', '0655591208', 'Allergie aux arachides', '2020-11-09', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 585/600: Abdelaziz Zouiten (CE6)
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('zouiten.abdelaziz-eleve@tarl.ma', 'zouiten2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Abdelaziz', 'Zouiten', '2014-02-07', 'CE6', 'FAKIH ABDESSALAM EZZAHRAOUI',
    '0661697572', 'parent.abdelaziz1284@gmail.com', 'Samira', 'Quartier Tabriquet, Salé', '0624200349', 'Allergie pollen', '2024-10-24', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 586/600: Khalid Toumi (CE6)
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('toumi.khalid-eleve@tarl.ma', 'toumi2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Khalid', 'Toumi', '2013-05-29', 'CE6', 'FAKIH ABDESSALAM EZZAHRAOUI',
    '0624141196', 'parent.khalid1285@gmail.com', 'Nora', 'Quartier Bettana, Salé', '0678950676', 'Diabète', '2021-11-27', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 587/600: Mustapha Mouhoub (CE6)
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('mouhoub.mustapha-eleve@tarl.ma', 'mouhoub2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Mustapha', 'Mouhoub', '2013-05-13', 'CE6', 'FAKIH ABDESSALAM EZZAHRAOUI',
    '0602530272', 'parent.mustapha1286@gmail.com', 'Amina', 'Quartier Bettana, Salé', '0653775244', 'Allergie pollen', '2020-08-12', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 588/600: Ismail Chakiri (CE6)
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('chakiri.ismail-eleve@tarl.ma', 'chakiri2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Ismail', 'Chakiri', '2013-09-30', 'CE6', 'FAKIH ABDESSALAM EZZAHRAOUI',
    '0632836010', 'parent.ismail1287@gmail.com', 'Nora', 'Quartier Hay Salam, Salé', '0655642175', 'Diabète', '2021-04-25', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 589/600: Meryem Mouhoub (CE6)
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('mouhoub.meryem-eleve@tarl.ma', 'mouhoub2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Meryem', 'Mouhoub', '2013-08-31', 'CE6', 'FAKIH ABDESSALAM EZZAHRAOUI',
    '0673293162', 'parent.meryem1288@gmail.com', 'Samira', 'Quartier Hay Salam, Salé', '0634669554', 'Allergie aux arachides', '2021-10-08', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 590/600: Rayan Sbai (CE6)
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('sbai.rayan-eleve@tarl.ma', 'sbai2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Rayan', 'Sbai', '2014-01-02', 'CE6', 'FAKIH ABDESSALAM EZZAHRAOUI',
    '0635897054', 'parent.rayan1289@gmail.com', 'Samira', 'Quartier Bettana, Salé', '0663564200', 'Allergie pollen', '2023-08-12', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 591/600: Yasmina Faqihi (CE6)
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('faqihi.yasmina-eleve@tarl.ma', 'faqihi2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Yasmina', 'Faqihi', '2013-06-17', 'CE6', 'FAKIH ABDESSALAM EZZAHRAOUI',
    '0629655079', 'parent.yasmina1290@gmail.com', 'Fatima', 'Quartier Tabriquet, Salé', '0606689526', 'Asthme léger', '2020-08-01', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 592/600: Soukaina Rifi (CE6)
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('rifi.soukaina-eleve@tarl.ma', 'rifi2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Soukaina', 'Rifi', '2013-07-12', 'CE6', 'FAKIH ABDESSALAM EZZAHRAOUI',
    '0631425117', 'parent.soukaina1291@gmail.com', 'Fatima', 'Quartier Tabriquet, Salé', '0625685656', 'Diabète', '2022-03-07', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 593/600: Ghita Chakiri (CE6)
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('chakiri.ghita-eleve@tarl.ma', 'chakiri2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Ghita', 'Chakiri', '2013-12-27', 'CE6', 'FAKIH ABDESSALAM EZZAHRAOUI',
    '0671012537', 'parent.ghita1292@gmail.com', 'Mohamed', 'Quartier Hay Salam, Salé', '0684114613', 'Aucune', '2022-04-30', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 594/600: Amina Toumi (CE6)
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('toumi.amina-eleve@tarl.ma', 'toumi2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Amina', 'Toumi', '2013-04-17', 'CE6', 'FAKIH ABDESSALAM EZZAHRAOUI',
    '0606956439', 'parent.amina1293@gmail.com', 'Khalid', 'Quartier Tabriquet, Salé', '0680202160', 'Asthme léger', '2025-03-01', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 595/600: Mehdi Ramdani (CE6)
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('ramdani.mehdi-eleve@tarl.ma', 'ramdani2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Mehdi', 'Ramdani', '2013-10-25', 'CE6', 'FAKIH ABDESSALAM EZZAHRAOUI',
    '0616823540', 'parent.mehdi1294@gmail.com', 'Khalid', 'Quartier Tabriquet, Salé', '0629416409', 'Asthme léger', '2020-04-21', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 596/600: Khalid Oulad (CE6)
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('oulad.khalid-eleve@tarl.ma', 'oulad2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Khalid', 'Oulad', '2013-05-29', 'CE6', 'FAKIH ABDESSALAM EZZAHRAOUI',
    '0664508534', 'parent.khalid1295@gmail.com', 'Mohamed', 'Quartier Hay Rahma, Salé', '0697731423', 'Asthme léger', '2023-08-12', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 597/600: Othmane Ramdani (CE6)
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('ramdani.othmane-eleve@tarl.ma', 'ramdani2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Othmane', 'Ramdani', '2014-02-18', 'CE6', 'FAKIH ABDESSALAM EZZAHRAOUI',
    '0611637066', 'parent.othmane1296@gmail.com', 'Khalid', 'Quartier Hay Rahma, Salé', '0639107678', 'Aucune', '2023-06-11', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 598/600: Malak Toumi (CE6)
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('toumi.malak-eleve@tarl.ma', 'toumi2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Malak', 'Toumi', '2014-02-28', 'CE6', 'FAKIH ABDESSALAM EZZAHRAOUI',
    '0627682013', 'parent.malak1297@gmail.com', 'Fatima', 'Quartier Sidi Moussa, Salé', '0632290899', 'Allergie aux arachides', '2024-06-09', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 599/600: Saad Ramdani (CE6)
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('ramdani.saad-eleve@tarl.ma', 'ramdani2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Saad', 'Ramdani', '2013-04-15', 'CE6', 'FAKIH ABDESSALAM EZZAHRAOUI',
    '0669530456', 'parent.saad1298@gmail.com', 'Khalid', 'Quartier Tabriquet, Salé', '0617520182', 'Allergie pollen', '2022-01-07', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;

-- Élève 600/600: Aya Bennani (CE6)
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
    VALUES ('bennani.aya-eleve@tarl.ma', 'bennani2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    RETURNING id
)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, parent_phone, parent_email, parent_name, address, emergency_contact, medical_info, enrollment_date, status, created_at, updated_at)
SELECT id, 'Aya', 'Bennani', '2014-02-01', 'CE6', 'FAKIH ABDESSALAM EZZAHRAOUI',
    '0675274266', 'parent.aya1299@gmail.com', 'Amina', 'Quartier Hay Rahma, Salé', '0601485033', 'Aucune', '2021-01-08', 'ACTIVE',
    CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM new_user;


COMMIT;

-- Vérification
SELECT COUNT(*) as total_users FROM users WHERE role = 'STUDENT';
SELECT COUNT(*) as total_students FROM students;
SELECT class_level, COUNT(*) as nombre FROM students GROUP BY class_level ORDER BY class_level;
SELECT school, COUNT(*) as nombre FROM students GROUP BY school;

-- Exemples d'élèves créés
SELECT s.first_name, s.last_name, s.class_level, s.school, u.email FROM students s JOIN users u ON s.user_id = u.id LIMIT 10;
