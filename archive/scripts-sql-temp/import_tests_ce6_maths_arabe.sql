-- ===============================================
-- Import des Tests CE6 - Mathématiques (العربية فقط)
-- ===============================================
\c tarl_assessments;

DELETE FROM placement_test_questions WHERE test_id IN (SELECT id FROM placement_tests WHERE subject = 'maths' AND level = 'ce6');
DELETE FROM placement_test_objectives WHERE test_id IN (SELECT id FROM placement_tests WHERE subject = 'maths' AND level = 'ce6');
DELETE FROM placement_tests WHERE subject = 'maths' AND level = 'ce6';

INSERT INTO placement_tests (subject, level, level_display_name, description, duration_minutes, max_questions, passing_threshold, objectives_count, is_active, created_at, updated_at)
VALUES ('maths', 'ce6', 'CE6 (6ème année)', 'اختبار تحديد المستوى في الرياضيات للمستوى CE6', 45, 20, 70.0, 6, true, NOW(), NOW());

DO $$
DECLARE test_id_var BIGINT; obj1_id BIGINT; obj2_id BIGINT; obj3_id BIGINT; obj4_id BIGINT; obj5_id BIGINT; obj6_id BIGINT;
BEGIN
    SELECT id INTO test_id_var FROM placement_tests WHERE subject = 'maths' AND level = 'ce6';
    
    INSERT INTO placement_test_objectives (test_id, objective_number, title, description, questions_count, created_at, updated_at) VALUES
    (test_id_var, 1, 'الأعداد وفهم الأعداد', 'قراءة وكتابة ومقارنة الأعداد الكبيرة والكسور', 4, NOW(), NOW()),
    (test_id_var, 2, 'العمليات الحسابية', 'العمليات الأربع على الأعداد الصحيحة والعشرية', 5, NOW(), NOW()),
    (test_id_var, 3, 'القياسات والمقادير', 'تحويل الوحدات وحساب المحيطات والمساحات', 3, NOW(), NOW()),
    (test_id_var, 4, 'الهندسة', 'التعرف على الأشكال المستوية والمجسمات', 2, NOW(), NOW()),
    (test_id_var, 5, 'تنظيم البيانات', 'قراءة وتفسير الجداول والرسوم البيانية', 2, NOW(), NOW()),
    (test_id_var, 6, 'حل المسائل', 'مسائل من الواقع تتطلب عدة كفاءات', 4, NOW(), NOW())
    ON CONFLICT DO NOTHING;
    
    SELECT id INTO obj1_id FROM placement_test_objectives WHERE test_id = test_id_var AND objective_number = 1;
    SELECT id INTO obj2_id FROM placement_test_objectives WHERE test_id = test_id_var AND objective_number = 2;
    SELECT id INTO obj3_id FROM placement_test_objectives WHERE test_id = test_id_var AND objective_number = 3;
    SELECT id INTO obj4_id FROM placement_test_objectives WHERE test_id = test_id_var AND objective_number = 4;
    SELECT id INTO obj5_id FROM placement_test_objectives WHERE test_id = test_id_var AND objective_number = 5;
    SELECT id INTO obj6_id FROM placement_test_objectives WHERE test_id = test_id_var AND objective_number = 6;
    
    INSERT INTO placement_test_questions (test_id, objective_id, question_number, question_text, question_type, correct_answer, explanation, points, created_at, updated_at) VALUES
    (test_id_var, obj1_id, 1, 'اكتب بالأرقام العدد التالي: أربعة آلاف وثلاثة وعشرون', 'text_input', '4023', 'العدد أربعة آلاف وثلاثة وعشرون يكتب 4023', 1, NOW(), NOW()),
    (test_id_var, obj1_id, 2, 'قارن بين العددين باستخدام <، > أو =: 3,45 ... 3,5', 'text_input', '<', '3,5 = 3,50، إذن 3,45 < 3,50', 1, NOW(), NOW()),
    (test_id_var, obj1_id, 3, 'في العدد 52 849، ما قيمة الرقم 8؟ الخيارات: 8، 80، 800، 8000', 'multiple_choice', '800', 'الرقم 8 في خانة المئات = 800', 1, NOW(), NOW()),
    (test_id_var, obj1_id, 4, 'ما الكسر الذي يمثل الجزء الملون إذا كانت 3 أجزاء من 8 ملونة؟ الخيارات: 3/8، 8/3، 3/5، 5/8', 'multiple_choice', '3/8', '3 أجزاء من 8 = 3/8', 1, NOW(), NOW()),
    (test_id_var, obj2_id, 5, 'احسب: 456 + 278 = ؟', 'text_input', '734', '456 + 278 = 734', 1, NOW(), NOW()),
    (test_id_var, obj2_id, 6, 'احسب: 1 000 - 347 = ؟', 'text_input', '653', '1000 - 347 = 653', 1, NOW(), NOW()),
    (test_id_var, obj2_id, 7, 'احسب: 67 × 5 = ؟ 💡 مساعدة: (60 × 5) + (7 × 5)', 'text_input', '335', '67 × 5 = (60×5) + (7×5) = 300 + 35 = 335', 1, NOW(), NOW()),
    (test_id_var, obj2_id, 8, 'احسب: 144 ÷ 12 = ؟', 'text_input', '12', '144 ÷ 12 = 12', 1, NOW(), NOW()),
    (test_id_var, obj2_id, 9, 'احسب: 12,5 + 3,75 = ؟ 💡 مساعدة: ضع الفاصلة في مكانها الصحيح', 'text_input', '16.25', '12,5 + 3,75 = 16,25', 1, NOW(), NOW()),
    (test_id_var, obj3_id, 10, 'حول إلى سنتمتر: 2,5 متر = ؟ سم 💡 مساعدة: 1 متر = 100 سنتمتر', 'text_input', '250', '2,5 م = 2,5 × 100 = 250 سم', 1, NOW(), NOW()),
    (test_id_var, obj3_id, 11, 'حول إلى غرام: 3 كلغ و 250 غ = ؟ غ 💡 مساعدة: 1 كلغ = 1000 غ', 'text_input', '3250', '3 كلغ 250 غ = (3×1000) + 250 = 3250 غ', 1, NOW(), NOW()),
    (test_id_var, obj3_id, 12, 'احسب محيط مستطيل طوله 8 سم وعرضه 5 سم. 💡 مساعدة: المحيط = 2 × (الطول + العرض)', 'text_input', '26', 'المحيط = 2 × (8 + 5) = 2 × 13 = 26 سم', 1, NOW(), NOW()),
    (test_id_var, obj4_id, 13, 'كم عدد أضلاع السداسي؟ 💡 مساعدة: السداسي يعني ستة الخيارات: 4، 5، 6، 8', 'multiple_choice', '6', 'السداسي له 6 أضلاع', 1, NOW(), NOW()),
    (test_id_var, obj4_id, 14, 'الزاوية القائمة تقيس كم درجة؟ الخيارات: 45، 60، 90، 180', 'multiple_choice', '90', 'الزاوية القائمة = 90 درجة', 1, NOW(), NOW()),
    (test_id_var, obj5_id, 15, 'يوضح الجدول مبيعات الفواكه: التفاح = 45، البرتقال = 38، الموز = 52. ما الفاكهة الأكثر مبيعا؟ الخيارات: التفاح، البرتقال، الموز', 'multiple_choice', 'الموز', 'الموز بـ 52 وحدة هو الأكثر مبيعا', 1, NOW(), NOW()),
    (test_id_var, obj5_id, 16, 'احسب متوسط هذه النقط الثلاث: 12، 15 و 18. 💡 مساعدة: المتوسط = (المجموع) ÷ (العدد)', 'text_input', '15', 'المتوسط = (12 + 15 + 18) ÷ 3 = 45 ÷ 3 = 15', 1, NOW(), NOW()),
    (test_id_var, obj6_id, 17, 'تنقل حافلة 42 تلميذا. كل صف يحتوي على 6 تلاميذ. كم عدد الصفوف؟', 'text_input', '7', 'عدد الصفوف = 42 ÷ 6 = 7 صفوف', 1, NOW(), NOW()),
    (test_id_var, obj6_id, 18, 'إذا كانت 3 دفاتر تكلف 15 درهما، فكم تكلف 5 دفاتر؟ 💡 مساعدة: اوجد ثمن دفتر واحد', 'text_input', '25', 'ثمن دفتر واحد = 15 ÷ 3 = 5 دراهم. 5 دفاتر = 5 × 5 = 25 درهما', 1, NOW(), NOW()),
    (test_id_var, obj6_id, 19, 'لدى فاطمة 120 درهما. اشترت كتابا بـ 35 درهما وقلما بـ 8 دراهم. كم يتبقى لها؟ 💡 مساعدة: احسب المجموع أولا ثم اطرح من 120', 'text_input', '77', 'المجموع = 35 + 8 = 43 درهما. الباقي = 120 - 43 = 77 درهما', 1, NOW(), NOW()),
    (test_id_var, obj6_id, 20, 'حديقة مستطيلة طولها 12 مترا وعرضها 8 أمتار. نريد إحاطتها بسياج. ما طول السياج الذي يجب شراؤه؟ 💡 مساعدة: يجب حساب محيط المستطيل', 'text_input', '40', 'المحيط = 2 × (12 + 8) = 2 × 20 = 40 مترا', 1, NOW(), NOW())
    ON CONFLICT DO NOTHING;
END $$;

SELECT '✅ Import CE6 (عربي) - 20 questions' AS status;

