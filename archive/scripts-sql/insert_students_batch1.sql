-- Script pour ajouter les élèves (batch 1)
BEGIN;

-- Adam
INSERT INTO users (id, email, password, role, is_active, created_at, updated_at) VALUES (5, 'aitissa.adam-eleve@tarl.ma', 'aitissa2025!', 'STUDENT', true, NOW(), NOW());
INSERT INTO students (id, user_id, first_name, last_name, class_level, school, date_of_birth, created_at, updated_at) VALUES (5, 5, 'adam', 'aitissa', 'CE4', 'École TARL', '2015-01-01', NOW(), NOW());

INSERT INTO users (id, email, password, role, is_active, created_at, updated_at) VALUES (6, 'aitomar.adam-eleve@tarl.ma', 'aitomar2025!', 'STUDENT', true, NOW(), NOW());
INSERT INTO students (id, user_id, first_name, last_name, class_level, school, date_of_birth, created_at, updated_at) VALUES (6, 6, 'adam', 'aitomar', 'CE4', 'École TARL', '2015-01-01', NOW(), NOW());

INSERT INTO users (id, email, password, role, is_active, created_at, updated_at) VALUES (7, 'bouhlal.adam-eleve@tarl.ma', 'bouhlal2025!', 'STUDENT', true, NOW(), NOW());
INSERT INTO students (id, user_id, first_name, last_name, class_level, school, date_of_birth, created_at, updated_at) VALUES (7, 7, 'adam', 'bouhlal', 'CE4', 'École TARL', '2015-01-01', NOW(), NOW());

INSERT INTO users (id, email, password, role, is_active, created_at, updated_at) VALUES (8, 'lamrani.adam-eleve@tarl.ma', 'lamrani2025!', 'STUDENT', true, NOW(), NOW());
INSERT INTO students (id, user_id, first_name, last_name, class_level, school, date_of_birth, created_at, updated_at) VALUES (8, 8, 'adam', 'lamrani', 'CE4', 'École TARL', '2015-01-01', NOW(), NOW());

INSERT INTO users (id, email, password, role, is_active, created_at, updated_at) VALUES (9, 'lamtiri.adam-eleve@tarl.ma', 'lamtiri2025!', 'STUDENT', true, NOW(), NOW());
INSERT INTO students (id, user_id, first_name, last_name, class_level, school, date_of_birth, created_at, updated_at) VALUES (9, 9, 'adam', 'lamtiri', 'CE4', 'École TARL', '2015-01-01', NOW(), NOW());

INSERT INTO users (id, email, password, role, is_active, created_at, updated_at) VALUES (10, 'tijani.adam-eleve@tarl.ma', 'tijani2025!', 'STUDENT', true, NOW(), NOW());
INSERT INTO students (id, user_id, first_name, last_name, class_level, school, date_of_birth, created_at, updated_at) VALUES (10, 10, 'adam', 'tijani', 'CE4', 'École TARL', '2015-01-01', NOW(), NOW());

INSERT INTO users (id, email, password, role, is_active, created_at, updated_at) VALUES (11, 'zitouni.adam-eleve@tarl.ma', 'zitouni2025!', 'STUDENT', true, NOW(), NOW());
INSERT INTO students (id, user_id, first_name, last_name, class_level, school, date_of_birth, created_at, updated_at) VALUES (11, 11, 'adam', 'zitouni', 'CE4', 'École TARL', '2015-01-01', NOW(), NOW());

COMMIT;
