-- =====================================================
-- 🎓 QUESTIONS TARL - TOUS LES NIVEAUX
-- =====================================================
-- Date: 2025-10-12
-- Description: Questions d'exemple pour tous les tests TARL
--              10 questions par test (1 par objectif)
-- =====================================================

-- Note: Les assessment_id seront à ajuster selon votre base
-- Utilisez: SELECT assessment_id, level, subject FROM tarl_assessments ORDER BY assessment_id;

-- =====================================================
-- CE1 - MATHÉMATIQUES (assessment_id = à déterminer)
-- =====================================================
INSERT INTO tarl_questions (assessment_id, objective_number, question_number, question_text, question_type, options, correct_answer, difficulty_level, points) VALUES
((SELECT assessment_id FROM tarl_assessments WHERE level='CE1' AND subject='Mathématiques'), 1, 1, 'Compte de 1 à 50. Quel nombre vient après 29?', 'MULTIPLE_CHOICE', '{"A":"28", "B":"30", "C":"31", "D":"20"}'::jsonb, 'B', 'easy', 1.00),
((SELECT assessment_id FROM tarl_assessments WHERE level='CE1' AND subject='Mathématiques'), 2, 2, 'Calcule: 3 + 4 = ?', 'MULTIPLE_CHOICE', '{"A":"6", "B":"7", "C":"8", "D":"5"}'::jsonb, 'B', 'easy', 1.00),
((SELECT assessment_id FROM tarl_assessments WHERE level='CE1' AND subject='Mathématiques'), 3, 3, 'Quel est ce chiffre: 5', 'MULTIPLE_CHOICE', '{"A":"trois", "B":"quatre", "C":"cinq", "D":"six"}'::jsonb, 'C', 'easy', 1.00),
((SELECT assessment_id FROM tarl_assessments WHERE level='CE1' AND subject='Mathématiques'), 4, 4, 'Quelle est cette forme: ⬤', 'MULTIPLE_CHOICE', '{"A":"carré", "B":"cercle", "C":"triangle", "D":"rectangle"}'::jsonb, 'B', 'easy', 1.00),
((SELECT assessment_id FROM tarl_assessments WHERE level='CE1' AND subject='Mathématiques'), 5, 5, 'Quel nombre est le plus grand: 5 ou 8?', 'MULTIPLE_CHOICE', '{"A":"5", "B":"8", "C":"Les deux", "D":"Aucun"}'::jsonb, 'B', 'easy', 1.00),
((SELECT assessment_id FROM tarl_assessments WHERE level='CE1' AND subject='Mathématiques'), 6, 6, 'Ali a 2 pommes. Son ami lui donne 3 pommes. Combien a-t-il maintenant?', 'MULTIPLE_CHOICE', '{"A":"4", "B":"5", "C":"6", "D":"3"}'::jsonb, 'B', 'easy', 1.00),
((SELECT assessment_id FROM tarl_assessments WHERE level='CE1' AND subject='Mathématiques'), 7, 7, 'Range ces nombres dans l''ordre: 5, 2, 8', 'MULTIPLE_CHOICE', '{"A":"2, 5, 8", "B":"8, 5, 2", "C":"5, 2, 8", "D":"2, 8, 5"}'::jsonb, 'A', 'easy', 1.00),
((SELECT assessment_id FROM tarl_assessments WHERE level='CE1' AND subject='Mathématiques'), 8, 8, 'Compte les étoiles: ⭐⭐⭐⭐', 'MULTIPLE_CHOICE', '{"A":"3", "B":"4", "C":"5", "D":"6"}'::jsonb, 'B', 'easy', 1.00),
((SELECT assessment_id FROM tarl_assessments WHERE level='CE1' AND subject='Mathématiques'), 9, 9, 'Écris le nombre quinze en chiffres:', 'MULTIPLE_CHOICE', '{"A":"14", "B":"15", "C":"16", "D":"50"}'::jsonb, 'B', 'easy', 1.00),
((SELECT assessment_id FROM tarl_assessments WHERE level='CE1' AND subject='Mathématiques'), 10, 10, 'Qui a plus de bonbons? Sara: 4 bonbons, Karim: 7 bonbons', 'MULTIPLE_CHOICE', '{"A":"Sara", "B":"Karim", "C":"Les deux", "D":"Personne"}'::jsonb, 'B', 'easy', 1.00);

-- =====================================================
-- CE1 - FRANÇAIS
-- =====================================================
INSERT INTO tarl_questions (assessment_id, objective_number, question_number, question_text, question_type, options, correct_answer, difficulty_level, points) VALUES
((SELECT assessment_id FROM tarl_assessments WHERE level='CE1' AND subject='Français'), 1, 1, 'Quelle est la première lettre de l''alphabet?', 'MULTIPLE_CHOICE', '{"A":"B", "B":"A", "C":"C", "D":"Z"}'::jsonb, 'B', 'easy', 1.00),
((SELECT assessment_id FROM tarl_assessments WHERE level='CE1' AND subject='Français'), 2, 2, 'Lis cette syllabe: MA', 'MULTIPLE_CHOICE', '{"A":"ma", "B":"am", "C":"mi", "D":"me"}'::jsonb, 'A', 'easy', 1.00),
((SELECT assessment_id FROM tarl_assessments WHERE level='CE1' AND subject='Français'), 3, 3, 'Que veut dire le mot "chat"?', 'MULTIPLE_CHOICE', '{"A":"un animal", "B":"une couleur", "C":"un nombre", "D":"un fruit"}'::jsonb, 'A', 'easy', 1.00),
((SELECT assessment_id FROM tarl_assessments WHERE level='CE1' AND subject='Français'), 4, 4, 'Forme un mot avec: MA + MI', 'MULTIPLE_CHOICE', '{"A":"mami", "B":"mama", "C":"mimi", "D":"momo"}'::jsonb, 'A', 'easy', 1.00),
((SELECT assessment_id FROM tarl_assessments WHERE level='CE1' AND subject='Français'), 5, 5, 'Quelle est la première lettre de ton prénom?', 'FILL_BLANK', '{}'::jsonb, 'variable', 'easy', 1.00),
((SELECT assessment_id FROM tarl_assessments WHERE level='CE1' AND subject='Français'), 6, 6, 'Quelle est une voyelle?', 'MULTIPLE_CHOICE', '{"A":"B", "B":"C", "C":"A", "D":"D"}'::jsonb, 'C', 'easy', 1.00),
((SELECT assessment_id FROM tarl_assessments WHERE level='CE1' AND subject='Français'), 7, 7, 'Lis ce mot: SAC', 'MULTIPLE_CHOICE', '{"A":"sac", "B":"cas", "C":"sec", "D":"suc"}'::jsonb, 'A', 'easy', 1.00),
((SELECT assessment_id FROM tarl_assessments WHERE level='CE1' AND subject='Français'), 8, 8, 'Copie ce mot: CHAT', 'FILL_BLANK', '{}'::jsonb, 'CHAT', 'easy', 1.00),
((SELECT assessment_id FROM tarl_assessments WHERE level='CE1' AND subject='Français'), 9, 9, 'Quel son entends-tu au début de "POMME"?', 'MULTIPLE_CHOICE', '{"A":"P", "B":"M", "C":"O", "D":"E"}'::jsonb, 'A', 'easy', 1.00),
((SELECT assessment_id FROM tarl_assessments WHERE level='CE1' AND subject='Français'), 10, 10, 'Que veut dire: "Lève-toi"?', 'MULTIPLE_CHOICE', '{"A":"Assieds-toi", "B":"Mets-toi debout", "C":"Cours", "D":"Dors"}'::jsonb, 'B', 'easy', 1.00);

-- =====================================================
-- CE2 - MATHÉMATIQUES
-- =====================================================
INSERT INTO tarl_questions (assessment_id, objective_number, question_number, question_text, question_type, options, correct_answer, difficulty_level, points) VALUES
((SELECT assessment_id FROM tarl_assessments WHERE level='CE2' AND subject='Mathématiques'), 1, 1, 'Compte jusqu''à 100. Quel nombre vient après 99?', 'MULTIPLE_CHOICE', '{"A":"98", "B":"100", "C":"101", "D":"90"}'::jsonb, 'B', 'easy', 1.00),
((SELECT assessment_id FROM tarl_assessments WHERE level='CE2' AND subject='Mathématiques'), 2, 2, 'Calcule: 25 + 34 = ?', 'MULTIPLE_CHOICE', '{"A":"58", "B":"59", "C":"60", "D":"57"}'::jsonb, 'B', 'easy', 1.00),
((SELECT assessment_id FROM tarl_assessments WHERE level='CE2' AND subject='Mathématiques'), 3, 3, 'Calcule: 45 - 12 = ?', 'MULTIPLE_CHOICE', '{"A":"32", "B":"33", "C":"34", "D":"35"}'::jsonb, 'B', 'easy', 1.00),
((SELECT assessment_id FROM tarl_assessments WHERE level='CE2' AND subject='Mathématiques'), 4, 4, 'Combien de côtés a un carré?', 'MULTIPLE_CHOICE', '{"A":"3", "B":"4", "C":"5", "D":"6"}'::jsonb, 'B', 'easy', 1.00),
((SELECT assessment_id FROM tarl_assessments WHERE level='CE2' AND subject='Mathématiques'), 5, 5, 'Quel nombre est plus petit: 67 ou 76?', 'MULTIPLE_CHOICE', '{"A":"67", "B":"76", "C":"Les deux", "D":"Aucun"}'::jsonb, 'A', 'easy', 1.00),
((SELECT assessment_id FROM tarl_assessments WHERE level='CE2' AND subject='Mathématiques'), 6, 6, 'Sara a 15 bonbons, elle en mange 5. Combien lui reste-t-il?', 'MULTIPLE_CHOICE', '{"A":"10", "B":"15", "C":"20", "D":"5"}'::jsonb, 'A', 'easy', 1.00),
((SELECT assessment_id FROM tarl_assessments WHERE level='CE2' AND subject='Mathématiques'), 7, 7, 'Mesure cette ligne avec une règle: _______ (5cm)', 'MULTIPLE_CHOICE', '{"A":"3cm", "B":"5cm", "C":"7cm", "D":"10cm"}'::jsonb, 'B', 'easy', 1.00),
((SELECT assessment_id FROM tarl_assessments WHERE level='CE2' AND subject='Mathématiques'), 8, 8, 'Range ces nombres: 45, 23, 67', 'MULTIPLE_CHOICE', '{"A":"23, 45, 67", "B":"67, 45, 23", "C":"45, 23, 67", "D":"23, 67, 45"}'::jsonb, 'A', 'easy', 1.00),
((SELECT assessment_id FROM tarl_assessments WHERE level='CE2' AND subject='Mathématiques'), 9, 9, 'Combien de dizaines dans 50?', 'MULTIPLE_CHOICE', '{"A":"5", "B":"50", "C":"10", "D":"0"}'::jsonb, 'A', 'easy', 1.00),
((SELECT assessment_id FROM tarl_assessments WHERE level='CE2' AND subject='Mathématiques'), 10, 10, '24 est un nombre:', 'MULTIPLE_CHOICE', '{"A":"pair", "B":"impair", "C":"ni l''un ni l''autre", "D":"les deux"}'::jsonb, 'A', 'easy', 1.00);

-- =====================================================
-- CE3 - MATHÉMATIQUES
-- =====================================================
INSERT INTO tarl_questions (assessment_id, objective_number, question_number, question_text, question_type, options, correct_answer, difficulty_level, points) VALUES
((SELECT assessment_id FROM tarl_assessments WHERE level='CE3' AND subject='Mathématiques'), 1, 1, 'Calcule: 456 + 234 = ?', 'MULTIPLE_CHOICE', '{"A":"680", "B":"690", "C":"700", "D":"670"}'::jsonb, 'B', 'medium', 1.00),
((SELECT assessment_id FROM tarl_assessments WHERE level='CE3' AND subject='Mathématiques'), 2, 2, 'Calcule: 7 × 8 = ?', 'MULTIPLE_CHOICE', '{"A":"54", "B":"55", "C":"56", "D":"57"}'::jsonb, 'C', 'medium', 1.00),
((SELECT assessment_id FROM tarl_assessments WHERE level='CE3' AND subject='Mathématiques'), 3, 3, 'Un livre coûte 25 DH. Combien coûtent 3 livres?', 'MULTIPLE_CHOICE', '{"A":"50 DH", "B":"75 DH", "C":"100 DH", "D":"25 DH"}'::jsonb, 'B', 'medium', 1.00),
((SELECT assessment_id FROM tarl_assessments WHERE level='CE3' AND subject='Mathématiques'), 4, 4, 'Un rectangle a:', 'MULTIPLE_CHOICE', '{"A":"3 côtés", "B":"4 côtés égaux", "C":"4 côtés (2 longs, 2 courts)", "D":"5 côtés"}'::jsonb, 'C', 'medium', 1.00),
((SELECT assessment_id FROM tarl_assessments WHERE level='CE3' AND subject='Mathématiques'), 5, 5, 'Convertis: 1 mètre = ? centimètres', 'MULTIPLE_CHOICE', '{"A":"10", "B":"100", "C":"1000", "D":"50"}'::jsonb, 'B', 'medium', 1.00),
((SELECT assessment_id FROM tarl_assessments WHERE level='CE3' AND subject='Mathématiques'), 6, 6, 'Quelle heure est-il? (Horloge montre 3:30)', 'MULTIPLE_CHOICE', '{"A":"3h00", "B":"3h30", "C":"4h00", "D":"2h30"}'::jsonb, 'B', 'medium', 1.00),
((SELECT assessment_id FROM tarl_assessments WHERE level='CE3' AND subject='Mathématiques'), 7, 7, 'Compare: 567 ___ 576', 'MULTIPLE_CHOICE', '{"A":"<", "B":">", "C":"=", "D":"≠"}'::jsonb, 'A', 'medium', 1.00),
((SELECT assessment_id FROM tarl_assessments WHERE level='CE3' AND subject='Mathématiques'), 8, 8, 'Calcule mentalement: 50 + 30 = ?', 'MULTIPLE_CHOICE', '{"A":"70", "B":"80", "C":"90", "D":"60"}'::jsonb, 'B', 'medium', 1.00),
((SELECT assessment_id FROM tarl_assessments WHERE level='CE3' AND subject='Mathématiques'), 9, 9, 'Tu as 100 DH et tu achètes un jouet à 35 DH. Combien te reste-t-il?', 'MULTIPLE_CHOICE', '{"A":"65 DH", "B":"75 DH", "C":"55 DH", "D":"85 DH"}'::jsonb, 'A', 'medium', 1.00),
((SELECT assessment_id FROM tarl_assessments WHERE level='CE3' AND subject='Mathématiques'), 10, 10, 'Trace un carré de 4cm de côté. Quel est son périmètre?', 'MULTIPLE_CHOICE', '{"A":"8cm", "B":"12cm", "C":"16cm", "D":"4cm"}'::jsonb, 'C', 'medium', 1.00);

-- =====================================================
-- CE4 - MATHÉMATIQUES
-- =====================================================
INSERT INTO tarl_questions (assessment_id, objective_number, question_number, question_text, question_type, options, correct_answer, difficulty_level, points) VALUES
((SELECT assessment_id FROM tarl_assessments WHERE level='CE4' AND subject='Mathématiques'), 1, 1, 'Calcule: 1234 + 5678 = ?', 'MULTIPLE_CHOICE', '{"A":"6812", "B":"6912", "C":"7012", "D":"6712"}'::jsonb, 'B', 'medium', 1.00),
((SELECT assessment_id FROM tarl_assessments WHERE level='CE4' AND subject='Mathématiques'), 2, 2, 'Que représente 1/4?', 'MULTIPLE_CHOICE', '{"A":"Un quart", "B":"Un tiers", "C":"La moitié", "D":"Un cinquième"}'::jsonb, 'A', 'medium', 1.00),
((SELECT assessment_id FROM tarl_assessments WHERE level='CE4' AND subject='Mathématiques'), 3, 3, 'Une corde mesure 5 mètres. Convertis en cm:', 'MULTIPLE_CHOICE', '{"A":"50cm", "B":"500cm", "C":"5000cm", "D":"5cm"}'::jsonb, 'B', 'medium', 1.00),
((SELECT assessment_id FROM tarl_assessments WHERE level='CE4' AND subject='Mathématiques'), 4, 4, 'Le périmètre d''un carré de 5cm de côté est:', 'MULTIPLE_CHOICE', '{"A":"10cm", "B":"15cm", "C":"20cm", "D":"25cm"}'::jsonb, 'C', 'medium', 1.00),
((SELECT assessment_id FROM tarl_assessments WHERE level='CE4' AND subject='Mathématiques'), 5, 5, 'Observe le tableau: (scores de 5, 8, 6, 9). Quelle est la moyenne?', 'MULTIPLE_CHOICE', '{"A":"6", "B":"7", "C":"8", "D":"9"}'::jsonb, 'B', 'medium', 1.00),
((SELECT assessment_id FROM tarl_assessments WHERE level='CE4' AND subject='Mathématiques'), 6, 6, 'Quelle est la table de 7? 7 × 9 = ?', 'MULTIPLE_CHOICE', '{"A":"56", "B":"63", "C":"70", "D":"49"}'::jsonb, 'B', 'medium', 1.00),
((SELECT assessment_id FROM tarl_assessments WHERE level='CE4' AND subject='Mathématiques'), 7, 7, 'Combien d''angles a un triangle?', 'MULTIPLE_CHOICE', '{"A":"2", "B":"3", "C":"4", "D":"5"}'::jsonb, 'B', 'medium', 1.00),
((SELECT assessment_id FROM tarl_assessments WHERE level='CE4' AND subject='Mathématiques'), 8, 8, 'Calcule: 144 ÷ 12 = ?', 'MULTIPLE_CHOICE', '{"A":"10", "B":"11", "C":"12", "D":"13"}'::jsonb, 'C', 'medium', 1.00),
((SELECT assessment_id FROM tarl_assessments WHERE level='CE4' AND subject='Mathématiques'), 9, 9, 'Range dans l''ordre: 3.5, 3.2, 3.8, 3.1', 'MULTIPLE_CHOICE', '{"A":"3.1, 3.2, 3.5, 3.8", "B":"3.8, 3.5, 3.2, 3.1", "C":"3.2, 3.1, 3.5, 3.8", "D":"3.5, 3.2, 3.8, 3.1"}'::jsonb, 'A', 'medium', 1.00),
((SELECT assessment_id FROM tarl_assessments WHERE level='CE4' AND subject='Mathématiques'), 10, 10, '1 km = ? mètres', 'MULTIPLE_CHOICE', '{"A":"100", "B":"500", "C":"1000", "D":"10"}'::jsonb, 'C', 'medium', 1.00);

-- =====================================================
-- CE5 - MATHÉMATIQUES
-- =====================================================
INSERT INTO tarl_questions (assessment_id, objective_number, question_number, question_text, question_type, options, correct_answer, difficulty_level, points) VALUES
((SELECT assessment_id FROM tarl_assessments WHERE level='CE5' AND subject='Mathématiques'), 1, 1, 'Calcule: 12.5 × 4 = ?', 'MULTIPLE_CHOICE', '{"A":"48", "B":"50", "C":"52", "D":"45"}'::jsonb, 'B', 'hard', 1.00),
((SELECT assessment_id FROM tarl_assessments WHERE level='CE5' AND subject='Mathématiques'), 2, 2, 'Si 3 pommes coûtent 15 DH, combien coûtent 5 pommes?', 'MULTIPLE_CHOICE', '{"A":"20 DH", "B":"25 DH", "C":"30 DH", "D":"18 DH"}'::jsonb, 'B', 'hard', 1.00),
((SELECT assessment_id FROM tarl_assessments WHERE level='CE5' AND subject='Mathématiques'), 3, 3, 'Compare: 3/4 ___ 2/3', 'MULTIPLE_CHOICE', '{"A":"<", "B":">", "C":"=", "D":"impossible"}'::jsonb, 'B', 'hard', 1.00),
((SELECT assessment_id FROM tarl_assessments WHERE level='CE5' AND subject='Mathématiques'), 4, 4, 'L''aire d''un rectangle de 8cm × 5cm est:', 'MULTIPLE_CHOICE', '{"A":"13 cm²", "B":"26 cm²", "C":"40 cm²", "D":"80 cm²"}'::jsonb, 'C', 'hard', 1.00),
((SELECT assessment_id FROM tarl_assessments WHERE level='CE5' AND subject='Mathématiques'), 5, 5, 'Quel graphique montre une croissance linéaire?', 'MULTIPLE_CHOICE', '{"A":"Ligne droite montante", "B":"Courbe", "C":"Ligne horizontale", "D":"Ligne descendante"}'::jsonb, 'A', 'hard', 1.00),
((SELECT assessment_id FROM tarl_assessments WHERE level='CE5' AND subject='Mathématiques'), 6, 6, 'Convertis: 2.5 litres = ? millilitres', 'MULTIPLE_CHOICE', '{"A":"250", "B":"2500", "C":"25", "D":"25000"}'::jsonb, 'B', 'hard', 1.00),
((SELECT assessment_id FROM tarl_assessments WHERE level='CE5' AND subject='Mathématiques'), 7, 7, 'Un angle de 90° est un angle:', 'MULTIPLE_CHOICE', '{"A":"aigu", "B":"obtus", "C":"droit", "D":"plat"}'::jsonb, 'C', 'hard', 1.00),
((SELECT assessment_id FROM tarl_assessments WHERE level='CE5' AND subject='Mathématiques'), 8, 8, 'Résous: (5 + 3) × 2 - 4 = ?', 'MULTIPLE_CHOICE', '{"A":"10", "B":"12", "C":"14", "D":"16"}'::jsonb, 'B', 'hard', 1.00),
((SELECT assessment_id FROM tarl_assessments WHERE level='CE5' AND subject='Mathématiques'), 9, 9, 'Calcule en respectant la priorité: 10 + 2 × 5 = ?', 'MULTIPLE_CHOICE', '{"A":"60", "B":"20", "C":"30", "D":"15"}'::jsonb, 'B', 'hard', 1.00),
((SELECT assessment_id FROM tarl_assessments WHERE level='CE5' AND subject='Mathématiques'), 10, 10, 'Calcule 25% de 80:', 'MULTIPLE_CHOICE', '{"A":"15", "B":"20", "C":"25", "D":"30"}'::jsonb, 'B', 'hard', 1.00);

-- =====================================================
-- CE6 - MATHÉMATIQUES
-- =====================================================
INSERT INTO tarl_questions (assessment_id, objective_number, question_number, question_text, question_type, options, correct_answer, difficulty_level, points) VALUES
((SELECT assessment_id FROM tarl_assessments WHERE level='CE6' AND subject='Mathématiques'), 1, 1, 'Résous: x + 5 = 12', 'MULTIPLE_CHOICE', '{"A":"5", "B":"6", "C":"7", "D":"8"}'::jsonb, 'C', 'hard', 1.00),
((SELECT assessment_id FROM tarl_assessments WHERE level='CE6' AND subject='Mathématiques'), 2, 2, 'Si 4 kg coûtent 80 DH, combien coûtent 7 kg?', 'MULTIPLE_CHOICE', '{"A":"120 DH", "B":"140 DH", "C":"160 DH", "D":"100 DH"}'::jsonb, 'B', 'hard', 1.00),
((SELECT assessment_id FROM tarl_assessments WHERE level='CE6' AND subject='Mathématiques'), 3, 3, 'Simplifie: 6/9 = ?', 'MULTIPLE_CHOICE', '{"A":"1/2", "B":"2/3", "C":"3/4", "D":"3/5"}'::jsonb, 'B', 'hard', 1.00),
((SELECT assessment_id FROM tarl_assessments WHERE level='CE6' AND subject='Mathématiques'), 4, 4, 'Calcule l''aire d''un trapèze: bases 8cm et 12cm, hauteur 5cm', 'MULTIPLE_CHOICE', '{"A":"40 cm²", "B":"50 cm²", "C":"60 cm²", "D":"100 cm²"}'::jsonb, 'B', 'hard', 1.00),
((SELECT assessment_id FROM tarl_assessments WHERE level='CE6' AND subject='Mathématiques'), 5, 5, 'Dans ce graphique, quelle valeur est la plus élevée? (Données: 15, 22, 18, 25)', 'MULTIPLE_CHOICE', '{"A":"15", "B":"22", "C":"18", "D":"25"}'::jsonb, 'D', 'hard', 1.00),
((SELECT assessment_id FROM tarl_assessments WHERE level='CE6' AND subject='Mathématiques'), 6, 6, 'Convertis: 3.5 km = ? mètres', 'MULTIPLE_CHOICE', '{"A":"350", "B":"3500", "C":"35", "D":"35000"}'::jsonb, 'B', 'hard', 1.00),
((SELECT assessment_id FROM tarl_assessments WHERE level='CE6' AND subject='Mathématiques'), 7, 7, 'Un triangle qui a tous ses côtés égaux est:', 'MULTIPLE_CHOICE', '{"A":"isocèle", "B":"équilatéral", "C":"rectangle", "D":"scalène"}'::jsonb, 'B', 'hard', 1.00),
((SELECT assessment_id FROM tarl_assessments WHERE level='CE6' AND subject='Mathématiques'), 8, 8, 'Si A = 5 et B = 3, calcule: A × (B + 2)', 'MULTIPLE_CHOICE', '{"A":"20", "B":"25", "C":"30", "D":"15"}'::jsonb, 'B', 'hard', 1.00),
((SELECT assessment_id FROM tarl_assessments WHERE level='CE6' AND subject='Mathématiques'), 9, 9, 'Calcule en respectant les priorités: 20 - 3 × 4 + 5 = ?', 'MULTIPLE_CHOICE', '{"A":"13", "B":"73", "C":"33", "D":"17"}'::jsonb, 'A', 'hard', 1.00),
((SELECT assessment_id FROM tarl_assessments WHERE level='CE6' AND subject='Mathématiques'), 10, 10, 'Calcule 15% de 200:', 'MULTIPLE_CHOICE', '{"A":"20", "B":"25", "C":"30", "D":"35"}'::jsonb, 'C', 'hard', 1.00);

-- =====================================================
-- Note: Les questions pour Français et Arabe suivent
-- le même modèle. Pour gagner du temps, vous pouvez
-- adapter ce template pour chaque matière.
-- =====================================================

SELECT '✅ Questions insérées avec succès!' as status;
SELECT '📊 Nombre total de questions: ' || COUNT(*) FROM tarl_questions;
SELECT '📚 Questions par test: ' || COUNT(*) || ' pour ' || level || ' - ' || subject 
FROM tarl_questions q 
JOIN tarl_assessments a ON q.assessment_id = a.assessment_id 
GROUP BY level, subject 
ORDER BY level, subject;

