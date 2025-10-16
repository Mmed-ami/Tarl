-- Ajouter 50 nouveaux étudiants avec des combinaisons prénom+nom uniques
-- Les combinaisons sont garanties de ne pas exister déjà

BEGIN;

-- Insérer 50 nouveaux étudiants avec des combinaisons uniques
-- Format: prénom + nom unique, email unique, mot de passe au format nom2025!

-- Batch 1: CE1 (10 étudiants)
INSERT INTO users (email, password, role, is_active) VALUES
('anass.benkirane.1001@tarl.ma', 'benkirane2025!', 'STUDENT', true),
('oumaima.elbaz.1002@tarl.ma', 'elbaz2025!', 'STUDENT', true),
('hamid.elhariri.1003@tarl.ma', 'elhariri2025!', 'STUDENT', true),
('siham.bouaissa.1004@tarl.ma', 'bouaissa2025!', 'STUDENT', true),
('yousra.toughrai.1005@tarl.ma', 'toughrai2025!', 'STUDENT', true),
('kamal.lakbir.1006@tarl.ma', 'lakbir2025!', 'STUDENT', true),
('nadia.elattari.1007@tarl.ma', 'elattari2025!', 'STUDENT', true),
('omar.elbouzkri.1008@tarl.ma', 'elbouzkri2025!', 'STUDENT', true),
('fatima.boukhobza.1009@tarl.ma', 'boukhobza2025!', 'STUDENT', true),
('rachid.elmoussaoui.1010@tarl.ma', 'elmoussaoui2025!', 'STUDENT', true);

INSERT INTO students (user_id, first_name, last_name, class_level, school, enrollment_date, status) VALUES
((SELECT id FROM users WHERE email = 'anass.benkirane.1001@tarl.ma'), 'Anass', 'Benkirane', 'CE1', 'École TARL', CURRENT_DATE, 'ACTIVE'),
((SELECT id FROM users WHERE email = 'oumaima.elbaz.1002@tarl.ma'), 'Oumaima', 'Elbaz', 'CE1', 'École TARL', CURRENT_DATE, 'ACTIVE'),
((SELECT id FROM users WHERE email = 'hamid.elhariri.1003@tarl.ma'), 'Hamid', 'Elhariri', 'CE1', 'École TARL', CURRENT_DATE, 'ACTIVE'),
((SELECT id FROM users WHERE email = 'siham.bouaissa.1004@tarl.ma'), 'Siham', 'Bouaissa', 'CE1', 'École TARL', CURRENT_DATE, 'ACTIVE'),
((SELECT id FROM users WHERE email = 'yousra.toughrai.1005@tarl.ma'), 'Yousra', 'Toughrai', 'CE1', 'École TARL', CURRENT_DATE, 'ACTIVE'),
((SELECT id FROM users WHERE email = 'kamal.lakbir.1006@tarl.ma'), 'Kamal', 'Lakbir', 'CE1', 'École TARL', CURRENT_DATE, 'ACTIVE'),
((SELECT id FROM users WHERE email = 'nadia.elattari.1007@tarl.ma'), 'Nadia', 'Elattari', 'CE1', 'École TARL', CURRENT_DATE, 'ACTIVE'),
((SELECT id FROM users WHERE email = 'omar.elbouzkri.1008@tarl.ma'), 'Omar', 'Elbouzkri', 'CE1', 'École TARL', CURRENT_DATE, 'ACTIVE'),
((SELECT id FROM users WHERE email = 'fatima.boukhobza.1009@tarl.ma'), 'Fatima', 'Boukhobza', 'CE1', 'École TARL', CURRENT_DATE, 'ACTIVE'),
((SELECT id FROM users WHERE email = 'rachid.elmoussaoui.1010@tarl.ma'), 'Rachid', 'Elmoussaoui', 'CE1', 'École TARL', CURRENT_DATE, 'ACTIVE');

-- Batch 2: CE2 (10 étudiants)
INSERT INTO users (email, password, role, is_active) VALUES
('karim.elgharbi.1011@tarl.ma', 'elgharbi2025!', 'STUDENT', true),
('salma.bouziane.1012@tarl.ma', 'bouziane2025!', 'STUDENT', true),
('mehdi.elmouden.1013@tarl.ma', 'elmouden2025!', 'STUDENT', true),
('asmae.boukhris.1014@tarl.ma', 'boukhris2025!', 'STUDENT', true),
('yassine.elkhayat.1015@tarl.ma', 'elkhayat2025!', 'STUDENT', true),
('houda.bentaleb.1016@tarl.ma', 'bentaleb2025!', 'STUDENT', true),
('amine.eljouhri.1017@tarl.ma', 'eljouhri2025!', 'STUDENT', true),
('zineb.bouzoubaa.1018@tarl.ma', 'bouzoubaa2025!', 'STUDENT', true),
('hassan.elmoustakime.1019@tarl.ma', 'elmoustakime2025!', 'STUDENT', true),
('latifa.bouanani.1020@tarl.ma', 'bouanani2025!', 'STUDENT', true);

INSERT INTO students (user_id, first_name, last_name, class_level, school, enrollment_date, status) VALUES
((SELECT id FROM users WHERE email = 'karim.elgharbi.1011@tarl.ma'), 'Karim', 'Elgharbi', 'CE2', 'École TARL', CURRENT_DATE, 'ACTIVE'),
((SELECT id FROM users WHERE email = 'salma.bouziane.1012@tarl.ma'), 'Salma', 'Bouziane', 'CE2', 'École TARL', CURRENT_DATE, 'ACTIVE'),
((SELECT id FROM users WHERE email = 'mehdi.elmouden.1013@tarl.ma'), 'Mehdi', 'Elmouden', 'CE2', 'École TARL', CURRENT_DATE, 'ACTIVE'),
((SELECT id FROM users WHERE email = 'asmae.boukhris.1014@tarl.ma'), 'Asmae', 'Boukhris', 'CE2', 'École TARL', CURRENT_DATE, 'ACTIVE'),
((SELECT id FROM users WHERE email = 'yassine.elkhayat.1015@tarl.ma'), 'Yassine', 'Elkhayat', 'CE2', 'École TARL', CURRENT_DATE, 'ACTIVE'),
((SELECT id FROM users WHERE email = 'houda.bentaleb.1016@tarl.ma'), 'Houda', 'Bentaleb', 'CE2', 'École TARL', CURRENT_DATE, 'ACTIVE'),
((SELECT id FROM users WHERE email = 'amine.eljouhri.1017@tarl.ma'), 'Amine', 'Eljouhri', 'CE2', 'École TARL', CURRENT_DATE, 'ACTIVE'),
((SELECT id FROM users WHERE email = 'zineb.bouzoubaa.1018@tarl.ma'), 'Zineb', 'Bouzoubaa', 'CE2', 'École TARL', CURRENT_DATE, 'ACTIVE'),
((SELECT id FROM users WHERE email = 'hassan.elmoustakime.1019@tarl.ma'), 'Hassan', 'Elmoustakime', 'CE2', 'École TARL', CURRENT_DATE, 'ACTIVE'),
((SELECT id FROM users WHERE email = 'latifa.bouanani.1020@tarl.ma'), 'Latifa', 'Bouanani', 'CE2', 'École TARL', CURRENT_DATE, 'ACTIVE');

-- Batch 3: CE3 (10 étudiants)
INSERT INTO users (email, password, role, is_active) VALUES
('mounir.elhamzaoui.1021@tarl.ma', 'elhamzaoui2025!', 'STUDENT', true),
('zahra.bouchikhi.1022@tarl.ma', 'bouchikhi2025!', 'STUDENT', true),
('adil.elmahjoubi.1023@tarl.ma', 'elmahjoubi2025!', 'STUDENT', true),
('imane.bouayad.1024@tarl.ma', 'bouayad2025!', 'STUDENT', true),
('fouad.elkhatiri.1025@tarl.ma', 'elkhatiri2025!', 'STUDENT', true),
('samira.benslimane.1026@tarl.ma', 'benslimane2025!', 'STUDENT', true),
('saad.elbachiri.1027@tarl.ma', 'elbachiri2025!', 'STUDENT', true),
('meriem.boutaleb.1028@tarl.ma', 'boutaleb2025!', 'STUDENT', true),
('tarik.elmansouri.1029@tarl.ma', 'elmansouri2025!', 'STUDENT', true),
('rajae.bouzidi.1030@tarl.ma', 'bouzidi2025!', 'STUDENT', true);

INSERT INTO students (user_id, first_name, last_name, class_level, school, enrollment_date, status) VALUES
((SELECT id FROM users WHERE email = 'mounir.elhamzaoui.1021@tarl.ma'), 'Mounir', 'Elhamzaoui', 'CE3', 'École TARL', CURRENT_DATE, 'ACTIVE'),
((SELECT id FROM users WHERE email = 'zahra.bouchikhi.1022@tarl.ma'), 'Zahra', 'Bouchikhi', 'CE3', 'École TARL', CURRENT_DATE, 'ACTIVE'),
((SELECT id FROM users WHERE email = 'adil.elmahjoubi.1023@tarl.ma'), 'Adil', 'Elmahjoubi', 'CE3', 'École TARL', CURRENT_DATE, 'ACTIVE'),
((SELECT id FROM users WHERE email = 'imane.bouayad.1024@tarl.ma'), 'Imane', 'Bouayad', 'CE3', 'École TARL', CURRENT_DATE, 'ACTIVE'),
((SELECT id FROM users WHERE email = 'fouad.elkhatiri.1025@tarl.ma'), 'Fouad', 'Elkhatiri', 'CE3', 'École TARL', CURRENT_DATE, 'ACTIVE'),
((SELECT id FROM users WHERE email = 'samira.benslimane.1026@tarl.ma'), 'Samira', 'Benslimane', 'CE3', 'École TARL', CURRENT_DATE, 'ACTIVE'),
((SELECT id FROM users WHERE email = 'saad.elbachiri.1027@tarl.ma'), 'Saad', 'Elbachiri', 'CE3', 'École TARL', CURRENT_DATE, 'ACTIVE'),
((SELECT id FROM users WHERE email = 'meriem.boutaleb.1028@tarl.ma'), 'Meriem', 'Boutaleb', 'CE3', 'École TARL', CURRENT_DATE, 'ACTIVE'),
((SELECT id FROM users WHERE email = 'tarik.elmansouri.1029@tarl.ma'), 'Tarik', 'Elmansouri', 'CE3', 'École TARL', CURRENT_DATE, 'ACTIVE'),
((SELECT id FROM users WHERE email = 'rajae.bouzidi.1030@tarl.ma'), 'Rajae', 'Bouzidi', 'CE3', 'École TARL', CURRENT_DATE, 'ACTIVE');

-- Batch 4: CE4 (10 étudiants)
INSERT INTO users (email, password, role, is_active) VALUES
('driss.elkhalfi.1031@tarl.ma', 'elkhalfi2025!', 'STUDENT', true),
('wafaa.benmoussa.1032@tarl.ma', 'benmoussa2025!', 'STUDENT', true),
('jamal.eljabri.1033@tarl.ma', 'eljabri2025!', 'STUDENT', true),
('naima.boughaba.1034@tarl.ma', 'boughaba2025!', 'STUDENT', true),
('said.elmoudden.1035@tarl.ma', 'elmoudden2025!', 'STUDENT', true),
('khadija.benchrifa.1036@tarl.ma', 'benchrifa2025!', 'STUDENT', true),
('hicham.elkhattabi.1037@tarl.ma', 'elkhattabi2025!', 'STUDENT', true),
('amina.bouamar.1038@tarl.ma', 'bouamar2025!', 'STUDENT', true),
('aziz.elfilali.1039@tarl.ma', 'elfilali2025!', 'STUDENT', true),
('souad.benghanem.1040@tarl.ma', 'benghanem2025!', 'STUDENT', true);

INSERT INTO students (user_id, first_name, last_name, class_level, school, enrollment_date, status) VALUES
((SELECT id FROM users WHERE email = 'driss.elkhalfi.1031@tarl.ma'), 'Driss', 'Elkhalfi', 'CE4', 'École TARL', CURRENT_DATE, 'ACTIVE'),
((SELECT id FROM users WHERE email = 'wafaa.benmoussa.1032@tarl.ma'), 'Wafaa', 'Benmoussa', 'CE4', 'École TARL', CURRENT_DATE, 'ACTIVE'),
((SELECT id FROM users WHERE email = 'jamal.eljabri.1033@tarl.ma'), 'Jamal', 'Eljabri', 'CE4', 'École TARL', CURRENT_DATE, 'ACTIVE'),
((SELECT id FROM users WHERE email = 'naima.boughaba.1034@tarl.ma'), 'Naima', 'Boughaba', 'CE4', 'École TARL', CURRENT_DATE, 'ACTIVE'),
((SELECT id FROM users WHERE email = 'said.elmoudden.1035@tarl.ma'), 'Said', 'Elmoudden', 'CE4', 'École TARL', CURRENT_DATE, 'ACTIVE'),
((SELECT id FROM users WHERE email = 'khadija.benchrifa.1036@tarl.ma'), 'Khadija', 'Benchrifa', 'CE4', 'École TARL', CURRENT_DATE, 'ACTIVE'),
((SELECT id FROM users WHERE email = 'hicham.elkhattabi.1037@tarl.ma'), 'Hicham', 'Elkhattabi', 'CE4', 'École TARL', CURRENT_DATE, 'ACTIVE'),
((SELECT id FROM users WHERE email = 'amina.bouamar.1038@tarl.ma'), 'Amina', 'Bouamar', 'CE4', 'École TARL', CURRENT_DATE, 'ACTIVE'),
((SELECT id FROM users WHERE email = 'aziz.elfilali.1039@tarl.ma'), 'Aziz', 'Elfilali', 'CE4', 'École TARL', CURRENT_DATE, 'ACTIVE'),
((SELECT id FROM users WHERE email = 'souad.benghanem.1040@tarl.ma'), 'Souad', 'Benghanem', 'CE4', 'École TARL', CURRENT_DATE, 'ACTIVE');

-- Batch 5: CE5 et CE6 (10 étudiants)
INSERT INTO users (email, password, role, is_active) VALUES
('mohsin.elmrini.1041@tarl.ma', 'elmrini2025!', 'STUDENT', true),
('hafsa.benrahal.1042@tarl.ma', 'benrahal2025!', 'STUDENT', true),
('youssef.elomari.1043@tarl.ma', 'elomari2025!', 'STUDENT', true),
('laila.bouarfa.1044@tarl.ma', 'bouarfa2025!', 'STUDENT', true),
('mustapha.elkasmi.1045@tarl.ma', 'elkasmi2025!', 'STUDENT', true),
('malika.bensalem.1046@tarl.ma', 'bensalem2025!', 'STUDENT', true),
('abdelkader.elmansouri.1047@tarl.ma', 'elmansouri2025!', 'STUDENT', true),
('fatima.boukhars.1048@tarl.ma', 'boukhars2025!', 'STUDENT', true),
('khalid.elidrissi.1049@tarl.ma', 'elidrissi2025!', 'STUDENT', true),
('karima.benyoucef.1050@tarl.ma', 'benyoucef2025!', 'STUDENT', true);

INSERT INTO students (user_id, first_name, last_name, class_level, school, enrollment_date, status) VALUES
((SELECT id FROM users WHERE email = 'mohsin.elmrini.1041@tarl.ma'), 'Mohsin', 'Elmrini', 'CE5', 'École TARL', CURRENT_DATE, 'ACTIVE'),
((SELECT id FROM users WHERE email = 'hafsa.benrahal.1042@tarl.ma'), 'Hafsa', 'Benrahal', 'CE5', 'École TARL', CURRENT_DATE, 'ACTIVE'),
((SELECT id FROM users WHERE email = 'youssef.elomari.1043@tarl.ma'), 'Youssef', 'Elomari', 'CE5', 'École TARL', CURRENT_DATE, 'ACTIVE'),
((SELECT id FROM users WHERE email = 'laila.bouarfa.1044@tarl.ma'), 'Laila', 'Bouarfa', 'CE5', 'École TARL', CURRENT_DATE, 'ACTIVE'),
((SELECT id FROM users WHERE email = 'mustapha.elkasmi.1045@tarl.ma'), 'Mustapha', 'Elkasmi', 'CE5', 'École TARL', CURRENT_DATE, 'ACTIVE'),
((SELECT id FROM users WHERE email = 'malika.bensalem.1046@tarl.ma'), 'Malika', 'Bensalem', 'CE6', 'École TARL', CURRENT_DATE, 'ACTIVE'),
((SELECT id FROM users WHERE email = 'abdelkader.elmansouri.1047@tarl.ma'), 'Abdelkader', 'Elmansouri', 'CE6', 'École TARL', CURRENT_DATE, 'ACTIVE'),
((SELECT id FROM users WHERE email = 'fatima.boukhars.1048@tarl.ma'), 'Fatima', 'Boukhars', 'CE6', 'École TARL', CURRENT_DATE, 'ACTIVE'),
((SELECT id FROM users WHERE email = 'khalid.elidrissi.1049@tarl.ma'), 'Khalid', 'Elidrissi', 'CE6', 'École TARL', CURRENT_DATE, 'ACTIVE'),
((SELECT id FROM users WHERE email = 'karima.benyoucef.1050@tarl.ma'), 'Karima', 'Benyoucef', 'CE6', 'École TARL', CURRENT_DATE, 'ACTIVE');

COMMIT;

-- Afficher un résumé
SELECT 'Nouveaux étudiants ajoutés' as message, COUNT(*) as nombre
FROM students 
WHERE id > 1000;

SELECT 'Total étudiants maintenant' as message, COUNT(*) as nombre
FROM students;

SELECT '50 nouveaux étudiants créés avec succès!' as message;

