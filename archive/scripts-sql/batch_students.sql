-- Batch 1: Ajouter 10 élèves
INSERT INTO users (id, email, password, role, is_active, created_at, updated_at) VALUES 
(7, 'bouhlal.adam-eleve@tarl.ma', 'bouhlal2025!', 'STUDENT', true, NOW(), NOW()),
(8, 'lamrani.adam-eleve@tarl.ma', 'lamrani2025!', 'STUDENT', true, NOW(), NOW()),
(9, 'lamtiri.adam-eleve@tarl.ma', 'lamtiri2025!', 'STUDENT', true, NOW(), NOW()),
(10, 'tijani.adam-eleve@tarl.ma', 'tijani2025!', 'STUDENT', true, NOW(), NOW()),
(11, 'zitouni.adam-eleve@tarl.ma', 'zitouni2025!', 'STUDENT', true, NOW(), NOW()),
(12, 'aitbahri.adil-eleve@tarl.ma', 'aitbahri2025!', 'STUDENT', true, NOW(), NOW()),
(13, 'aitbihi.adil-eleve@tarl.ma', 'aitbihi2025!', 'STUDENT', true, NOW(), NOW()),
(14, 'boulghoud.adil-eleve@tarl.ma', 'boulghoud2025!', 'STUDENT', true, NOW(), NOW()),
(15, 'bouya.adil-eleve@tarl.ma', 'bouya2025!', 'STUDENT', true, NOW(), NOW()),
(16, 'mansouri.adil-eleve@tarl.ma', 'mansouri2025!', 'STUDENT', true, NOW(), NOW());

INSERT INTO students (id, user_id, first_name, last_name, class_level, school, date_of_birth, created_at, updated_at) VALUES 
(7, 7, 'adam', 'bouhlal', 'CE4', 'École TARL', '2015-01-01', NOW(), NOW()),
(8, 8, 'adam', 'lamrani', 'CE4', 'École TARL', '2015-01-01', NOW(), NOW()),
(9, 9, 'adam', 'lamtiri', 'CE4', 'École TARL', '2015-01-01', NOW(), NOW()),
(10, 10, 'adam', 'tijani', 'CE4', 'École TARL', '2015-01-01', NOW(), NOW()),
(11, 11, 'adam', 'zitouni', 'CE4', 'École TARL', '2015-01-01', NOW(), NOW()),
(12, 12, 'adil', 'aitbahri', 'CE4', 'École TARL', '2015-01-01', NOW(), NOW()),
(13, 13, 'adil', 'aitbihi', 'CE4', 'École TARL', '2015-01-01', NOW(), NOW()),
(14, 14, 'adil', 'boulghoud', 'CE4', 'École TARL', '2015-01-01', NOW(), NOW()),
(15, 15, 'adil', 'bouya', 'CE4', 'École TARL', '2015-01-01', NOW(), NOW()),
(16, 16, 'adil', 'mansouri', 'CE4', 'École TARL', '2015-01-01', NOW(), NOW());
