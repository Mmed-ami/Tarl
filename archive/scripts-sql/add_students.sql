-- Script pour ajouter les élèves avec les spécifications demandées
-- IDs commençant à 5
-- Email format: nom.prenom-eleve@tarl.ma
-- Password format: nom2025!

-- Commencer la transaction
BEGIN;

-- Insérer les utilisateurs élèves
INSERT INTO users (id, email, password, role, is_active, created_at, updated_at) VALUES
(5, 'aitissa.adam-eleve@tarl.ma', 'aitissa2025!', 'STUDENT', true, NOW(), NOW()),
(6, 'aitomar.adam-eleve@tarl.ma', 'aitomar2025!', 'STUDENT', true, NOW(), NOW()),
(7, 'bouhlal.adam-eleve@tarl.ma', 'bouhlal2025!', 'STUDENT', true, NOW(), NOW()),
(8, 'lamrani.adam-eleve@tarl.ma', 'lamrani2025!', 'STUDENT', true, NOW(), NOW()),
(9, 'lamtiri.adam-eleve@tarl.ma', 'lamtiri2025!', 'STUDENT', true, NOW(), NOW()),
(10, 'tijani.adam-eleve@tarl.ma', 'tijani2025!', 'STUDENT', true, NOW(), NOW()),
(11, 'zitouni.adam-eleve@tarl.ma', 'zitouni2025!', 'STUDENT', true, NOW(), NOW()),
(12, 'aitbahri.adil-eleve@tarl.ma', 'aitbahri2025!', 'STUDENT', true, NOW(), NOW()),
(13, 'aitbihi.adil-eleve@tarl.ma', 'aitbihi2025!', 'STUDENT', true, NOW(), NOW()),
(14, 'boulghoud.adil-eleve@tarl.ma', 'boulghoud2025!', 'STUDENT', true, NOW(), NOW()),
(15, 'bouya.adil-eleve@tarl.ma', 'bouya2025!', 'STUDENT', true, NOW(), NOW()),
(16, 'mansouri.adil-eleve@tarl.ma', 'mansouri2025!', 'STUDENT', true, NOW(), NOW()),
(17, 'tadlaoui.adil-eleve@tarl.ma', 'tadlaoui2025!', 'STUDENT', true, NOW(), NOW()),
(18, 'tazniti.adil-eleve@tarl.ma', 'tazniti2025!', 'STUDENT', true, NOW(), NOW()),
(19, 'tazrout.adil-eleve@tarl.ma', 'tazrout2025!', 'STUDENT', true, NOW(), NOW()),
(20, 'aitamer.ahmed-eleve@tarl.ma', 'aitamer2025!', 'STUDENT', true, NOW(), NOW()),
(21, 'azzouzi.ahmed-eleve@tarl.ma', 'azzouzi2025!', 'STUDENT', true, NOW(), NOW()),
(22, 'bouakil.ahmed-eleve@tarl.ma', 'bouakil2025!', 'STUDENT', true, NOW(), NOW()),
(23, 'bouhlal.ahmed-eleve@tarl.ma', 'bouhlal2025!', 'STUDENT', true, NOW(), NOW()),
(24, 'boulaich.ahmed-eleve@tarl.ma', 'boulaich2025!', 'STUDENT', true, NOW(), NOW()),
(25, 'bouya.ahmed-eleve@tarl.ma', 'bouya2025!', 'STUDENT', true, NOW(), NOW()),
(26, 'chentouf.ahmed-eleve@tarl.ma', 'chentouf2025!', 'STUDENT', true, NOW(), NOW()),
(27, 'moufid.ahmed-eleve@tarl.ma', 'moufid2025!', 'STUDENT', true, NOW(), NOW()),
(28, 'oukhay.ahmed-eleve@tarl.ma', 'oukhay2025!', 'STUDENT', true, NOW(), NOW()),
(29, 'tazrini.ahmed-eleve@tarl.ma', 'tazrini2025!', 'STUDENT', true, NOW(), NOW()),
(30, 'zitouni.ahmed-eleve@tarl.ma', 'zitouni2025!', 'STUDENT', true, NOW(), NOW());

-- Continuer avec plus d'élèves...
-- (Le script complet serait très long, je vais continuer par parties)
