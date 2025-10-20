#!/usr/bin/env python3
# -*- coding: utf-8 -*-
"""
Script de génération des objectifs et questions pour les tests de positionnement TARL
Génère 180 objectifs et 540 questions pour 3 matières × 6 niveaux
"""

import json

# ============================================================================
# DÉFINITION DES OBJECTIFS PAR MATIÈRE ET NIVEAU
# ============================================================================

MATHS_OBJECTIVES = {
    'CE1': [
        {'title': 'Compter et dénombrer jusqu\'à 100', 'title_ar': 'العد والترقيم حتى 100', 'domain': 'Numération'},
        {'title': 'Addition de nombres jusqu\'à 20', 'title_ar': 'جمع الأعداد حتى 20', 'domain': 'Opérations'},
        {'title': 'Soustraction de nombres jusqu\'à 20', 'title_ar': 'طرح الأعداد حتى 20', 'domain': 'Opérations'},
        {'title': 'Reconnaître les formes géométriques simples', 'title_ar': 'التعرف على الأشكال الهندسية البسيطة', 'domain': 'Géométrie'},
        {'title': 'Comparer des longueurs', 'title_ar': 'مقارنة الأطوال', 'domain': 'Mesures'},
        {'title': 'Identifier les nombres pairs et impairs', 'title_ar': 'تحديد الأعداد الزوجية والفردية', 'domain': 'Numération'},
        {'title': 'Calculer le double et la moitié', 'title_ar': 'حساب الضعف والنصف', 'domain': 'Opérations'},
        {'title': 'Décomposer en dizaines et unités', 'title_ar': 'تفكيك الأعداد إلى عشرات وآحاد', 'domain': 'Numération'},
        {'title': 'Comparer et ranger des nombres', 'title_ar': 'مقارنة وترتيب الأعداد', 'domain': 'Numération'},
        {'title': 'Résoudre des problèmes simples', 'title_ar': 'حل مسائل بسيطة', 'domain': 'Résolution de problèmes'},
    ],
    'CE2': [
        {'title': 'Addition et soustraction jusqu\'à 1000', 'title_ar': 'الجمع والطرح حتى 1000', 'domain': 'Opérations'},
        {'title': 'Tables de multiplication (2, 3, 4, 5)', 'title_ar': 'جداول الضرب (2، 3، 4، 5)', 'domain': 'Opérations'},
        {'title': 'Division simple (partage)', 'title_ar': 'القسمة البسيطة (التقسيم)', 'domain': 'Opérations'},
        {'title': 'Fractions simples (demi, tiers, quart)', 'title_ar': 'الكسور البسيطة (نصف، ثلث، ربع)', 'domain': 'Numération'},
        {'title': 'Périmètre de figures simples', 'title_ar': 'محيط الأشكال البسيطة', 'domain': 'Géométrie'},
        {'title': 'Mesurer avec une règle (cm, m)', 'title_ar': 'القياس بالمسطرة (سم، م)', 'domain': 'Mesures'},
        {'title': 'Lire l\'heure (heures et demi-heures)', 'title_ar': 'قراءة الوقت (الساعات والأنصاف)', 'domain': 'Mesures'},
        {'title': 'Comparer et ordonner jusqu\'à 1000', 'title_ar': 'المقارنة والترتيب حتى 1000', 'domain': 'Numération'},
        {'title': 'Symétrie axiale', 'title_ar': 'التماثل المحوري', 'domain': 'Géométrie'},
        {'title': 'Problèmes à une étape', 'title_ar': 'مسائل ذات خطوة واحدة', 'domain': 'Résolution de problèmes'},
    ],
    'CE3': [
        {'title': 'Multiplication de nombres à 2 chiffres', 'title_ar': 'ضرب الأعداد ذات رقمين', 'domain': 'Opérations'},
        {'title': 'Division euclidienne', 'title_ar': 'القسمة الإقليدية', 'domain': 'Opérations'},
        {'title': 'Nombres décimaux (dixièmes)', 'title_ar': 'الأعداد العشرية (الأعشار)', 'domain': 'Numération'},
        {'title': 'Fractions équivalentes', 'title_ar': 'الكسور المتكافئة', 'domain': 'Numération'},
        {'title': 'Aires de rectangles et carrés', 'title_ar': 'مساحات المستطيلات والمربعات', 'domain': 'Géométrie'},
        {'title': 'Conversion d\'unités (cm, m, km)', 'title_ar': 'تحويل الوحدات (سم، م، كم)', 'domain': 'Mesures'},
        {'title': 'Angles droits et triangles', 'title_ar': 'الزوايا القائمة والمثلثات', 'domain': 'Géométrie'},
        {'title': 'Multiples et diviseurs', 'title_ar': 'المضاعفات والقواسم', 'domain': 'Numération'},
        {'title': 'Graphiques et tableaux', 'title_ar': 'الرسوم البيانية والجداول', 'domain': 'Données'},
        {'title': 'Problèmes à deux étapes', 'title_ar': 'مسائل ذات خطوتين', 'domain': 'Résolution de problèmes'},
    ],
    'CE4': [
        {'title': 'Opérations sur les décimaux', 'title_ar': 'العمليات على الأعداد العشرية', 'domain': 'Opérations'},
        {'title': 'Fractions décimales', 'title_ar': 'الكسور العشرية', 'domain': 'Numération'},
        {'title': 'Proportionnalité simple', 'title_ar': 'التناسب البسيط', 'domain': 'Proportionnalité'},
        {'title': 'Périmètres et aires de figures composées', 'title_ar': 'المحيطات والمساحات للأشكال المركبة', 'domain': 'Géométrie'},
        {'title': 'Volume du cube et du pavé', 'title_ar': 'حجم المكعب ومتوازي المستطيلات', 'domain': 'Géométrie'},
        {'title': 'Droites parallèles et perpendiculaires', 'title_ar': 'المستقيمات المتوازية والمتعامدة', 'domain': 'Géométrie'},
        {'title': 'Pourcentages simples', 'title_ar': 'النسب المئوية البسيطة', 'domain': 'Proportionnalité'},
        {'title': 'Nombres premiers', 'title_ar': 'الأعداد الأولية', 'domain': 'Numération'},
        {'title': 'Moyenne arithmétique', 'title_ar': 'المتوسط الحسابي', 'domain': 'Statistiques'},
        {'title': 'Problèmes de raisonnement', 'title_ar': 'مسائل التفكير المنطقي', 'domain': 'Résolution de problèmes'},
    ],
    'CE5': [
        {'title': 'Calcul avec les nombres relatifs', 'title_ar': 'الحساب بالأعداد النسبية', 'domain': 'Opérations'},
        {'title': 'Puissances de 10', 'title_ar': 'قوى العدد 10', 'domain': 'Numération'},
        {'title': 'Équations du premier degré', 'title_ar': 'المعادلات من الدرجة الأولى', 'domain': 'Algèbre'},
        {'title': 'Théorème de Pythagore (introduction)', 'title_ar': 'نظرية فيثاغورس (مقدمة)', 'domain': 'Géométrie'},
        {'title': 'Cercle : circonférence et aire', 'title_ar': 'الدائرة: المحيط والمساحة', 'domain': 'Géométrie'},
        {'title': 'Échelles et plans', 'title_ar': 'المقاييس والخرائط', 'domain': 'Proportionnalité'},
        {'title': 'Vitesse, distance, temps', 'title_ar': 'السرعة، المسافة، الوقت', 'domain': 'Proportionnalité'},
        {'title': 'Statistiques : médiane et étendue', 'title_ar': 'الإحصاء: الوسيط والمدى', 'domain': 'Statistiques'},
        {'title': 'Probabilités simples', 'title_ar': 'الاحتمالات البسيطة', 'domain': 'Probabilités'},
        {'title': 'Problèmes complexes', 'title_ar': 'مسائل معقدة', 'domain': 'Résolution de problèmes'},
    ],
    'CE6': [
        {'title': 'Calcul littéral et expressions algébriques', 'title_ar': 'الحساب الحرفي والتعبيرات الجبرية', 'domain': 'Algèbre'},
        {'title': 'Équations et inéquations', 'title_ar': 'المعادلات والمتباينات', 'domain': 'Algèbre'},
        {'title': 'Fonctions linéaires', 'title_ar': 'الدوال الخطية', 'domain': 'Fonctions'},
        {'title': 'Géométrie dans l\'espace', 'title_ar': 'الهندسة الفضائية', 'domain': 'Géométrie'},
        {'title': 'Trigonométrie de base (sin, cos, tan)', 'title_ar': 'حساب المثلثات الأساسي', 'domain': 'Géométrie'},
        {'title': 'Transformations géométriques', 'title_ar': 'التحويلات الهندسية', 'domain': 'Géométrie'},
        {'title': 'Calculs avec racines carrées', 'title_ar': 'الحسابات بالجذور التربيعية', 'domain': 'Numération'},
        {'title': 'Statistiques avancées', 'title_ar': 'الإحصاء المتقدم', 'domain': 'Statistiques'},
        {'title': 'Théorème de Thalès', 'title_ar': 'نظرية طاليس', 'domain': 'Géométrie'},
        {'title': 'Modélisation et résolution de problèmes', 'title_ar': 'النمذجة وحل المسائل', 'domain': 'Résolution de problèmes'},
    ],
}

FRANCAIS_OBJECTIVES = {
    'CE1': [
        {'title': 'Reconnaître les lettres de l\'alphabet', 'title_ar': 'التعرف على حروف الأبجدية', 'domain': 'Lecture'},
        {'title': 'Lire des syllabes simples', 'title_ar': 'قراءة المقاطع البسيطة', 'domain': 'Lecture'},
        {'title': 'Comprendre une phrase simple', 'title_ar': 'فهم جملة بسيطة', 'domain': 'Compréhension'},
        {'title': 'Écrire des mots simples', 'title_ar': 'كتابة كلمات بسيطة', 'domain': 'Écriture'},
        {'title': 'Identifier le genre (masculin/féminin)', 'title_ar': 'تحديد الجنس (مذكر/مؤنث)', 'domain': 'Grammaire'},
        {'title': 'Identifier le nombre (singulier/pluriel)', 'title_ar': 'تحديد العدد (مفرد/جمع)', 'domain': 'Grammaire'},
        {'title': 'Conjuguer "être" et "avoir" au présent', 'title_ar': 'تصريف être و avoir في المضارع', 'domain': 'Conjugaison'},
        {'title': 'Reconnaître les sons (phonétique de base)', 'title_ar': 'التعرف على الأصوات', 'domain': 'Phonétique'},
        {'title': 'Former une phrase simple', 'title_ar': 'تكوين جملة بسيطة', 'domain': 'Expression'},
        {'title': 'Vocabulaire de base (famille, école)', 'title_ar': 'المفردات الأساسية (العائلة، المدرسة)', 'domain': 'Vocabulaire'},
    ],
    'CE2': [
        {'title': 'Lire un texte court avec fluidité', 'title_ar': 'قراءة نص قصير بطلاقة', 'domain': 'Lecture'},
        {'title': 'Comprendre un texte narratif simple', 'title_ar': 'فهم نص سردي بسيط', 'domain': 'Compréhension'},
        {'title': 'Identifier le sujet et le verbe', 'title_ar': 'تحديد الفاعل والفعل', 'domain': 'Grammaire'},
        {'title': 'Accord sujet-verbe', 'title_ar': 'التطابق بين الفاعل والفعل', 'domain': 'Grammaire'},
        {'title': 'Conjugaison des verbes du 1er groupe au présent', 'title_ar': 'تصريف أفعال المجموعة الأولى', 'domain': 'Conjugaison'},
        {'title': 'Les types de phrases', 'title_ar': 'أنواع الجمل', 'domain': 'Grammaire'},
        {'title': 'Orthographe des sons complexes', 'title_ar': 'إملاء الأصوات المعقدة', 'domain': 'Orthographe'},
        {'title': 'Utiliser les majuscules et la ponctuation', 'title_ar': 'استخدام الحروف الكبيرة والترقيم', 'domain': 'Orthographe'},
        {'title': 'Écrire une phrase correcte', 'title_ar': 'كتابة جملة صحيحة', 'domain': 'Production écrite'},
        {'title': 'Vocabulaire thématique élargi', 'title_ar': 'المفردات الموضوعية الموسعة', 'domain': 'Vocabulaire'},
    ],
    'CE3': [
        {'title': 'Lecture expressive d\'un texte', 'title_ar': 'القراءة المعبرة لنص', 'domain': 'Lecture'},
        {'title': 'Comprendre les idées principales', 'title_ar': 'فهم الأفكار الرئيسية', 'domain': 'Compréhension'},
        {'title': 'Les compléments d\'objet (COD, COI)', 'title_ar': 'مكملات المفعول', 'domain': 'Grammaire'},
        {'title': 'Les adjectifs qualificatifs', 'title_ar': 'الصفات', 'domain': 'Grammaire'},
        {'title': 'Imparfait et passé composé', 'title_ar': 'الماضي الناقص والماضي المركب', 'domain': 'Conjugaison'},
        {'title': 'Les homophones grammaticaux (a/à, et/est)', 'title_ar': 'المتجانسات النحوية', 'domain': 'Orthographe'},
        {'title': 'Accord des adjectifs', 'title_ar': 'تطابق الصفات', 'domain': 'Orthographe'},
        {'title': 'Écrire un court récit', 'title_ar': 'كتابة قصة قصيرة', 'domain': 'Production écrite'},
        {'title': 'Les synonymes et antonymes', 'title_ar': 'المترادفات والأضداد', 'domain': 'Vocabulaire'},
        {'title': 'Analyser une phrase simple', 'title_ar': 'تحليل جملة بسيطة', 'domain': 'Analyse'},
    ],
    'CE4': [
        {'title': 'Lecture analytique d\'un texte', 'title_ar': 'القراءة التحليلية لنص', 'domain': 'Lecture'},
        {'title': 'Identifier les figures de style simples', 'title_ar': 'تحديد الصور البلاغية البسيطة', 'domain': 'Littérature'},
        {'title': 'Les propositions (indépendante, principale, subordonnée)', 'title_ar': 'الجمل (المستقلة، الرئيسية، التابعة)', 'domain': 'Grammaire'},
        {'title': 'Les pronoms personnels et possessifs', 'title_ar': 'الضمائر الشخصية والملكية', 'domain': 'Grammaire'},
        {'title': 'Tous les temps de l\'indicatif', 'title_ar': 'جميع أزمنة الإشارة', 'domain': 'Conjugaison'},
        {'title': 'Accord du participe passé', 'title_ar': 'تطابق اسم المفعول', 'domain': 'Orthographe'},
        {'title': 'Les modes (indicatif, impératif, subjonctif)', 'title_ar': 'صيغ الأفعال', 'domain': 'Conjugaison'},
        {'title': 'Rédiger un texte argumentatif simple', 'title_ar': 'كتابة نص حجاجي بسيط', 'domain': 'Production écrite'},
        {'title': 'Famille de mots et préfixes/suffixes', 'title_ar': 'عائلات الكلمات والبادئات/اللواحق', 'domain': 'Vocabulaire'},
        {'title': 'Analyse grammaticale complète', 'title_ar': 'التحليل النحوي الكامل', 'domain': 'Analyse'},
    ],
    'CE5': [
        {'title': 'Analyse littéraire d\'un extrait', 'title_ar': 'التحليل الأدبي لمقطع', 'domain': 'Littérature'},
        {'title': 'Identifier le registre de langue', 'title_ar': 'تحديد مستوى اللغة', 'domain': 'Stylistique'},
        {'title': 'Les propositions subordonnées relatives', 'title_ar': 'الجمل التابعة الموصولية', 'domain': 'Grammaire'},
        {'title': 'Les propositions subordonnées conjonctives', 'title_ar': 'الجمل التابعة الاقترانية', 'domain': 'Grammaire'},
        {'title': 'Conjugaison du subjonctif', 'title_ar': 'تصريف صيغة الشرط', 'domain': 'Conjugaison'},
        {'title': 'Les figures de style (métaphore, comparaison)', 'title_ar': 'الصور البلاغية (الاستعارة، التشبيه)', 'domain': 'Littérature'},
        {'title': 'Orthographe des mots complexes', 'title_ar': 'إملاء الكلمات المعقدة', 'domain': 'Orthographe'},
        {'title': 'Rédiger une dissertation simple', 'title_ar': 'كتابة مقال بسيط', 'domain': 'Production écrite'},
        {'title': 'Champs lexicaux et champs sémantiques', 'title_ar': 'الحقول المعجمية والدلالية', 'domain': 'Vocabulaire'},
        {'title': 'Commentaire de texte guidé', 'title_ar': 'تعليق على نص موجه', 'domain': 'Analyse'},
    ],
    'CE6': [
        {'title': 'Analyse critique d\'un texte littéraire', 'title_ar': 'التحليل النقدي لنص أدبي', 'domain': 'Littérature'},
        {'title': 'Les genres littéraires', 'title_ar': 'الأجناس الأدبية', 'domain': 'Littérature'},
        {'title': 'Grammaire avancée (voix active/passive)', 'title_ar': 'النحو المتقدم (المبني للمعلوم/المجهول)', 'domain': 'Grammaire'},
        {'title': 'Les temps du récit', 'title_ar': 'أزمنة السرد', 'domain': 'Conjugaison'},
        {'title': 'Discours direct et indirect', 'title_ar': 'الخطاب المباشر وغير المباشر', 'domain': 'Grammaire'},
        {'title': 'Toutes les figures de style', 'title_ar': 'جميع الصور البلاغية', 'domain': 'Littérature'},
        {'title': 'Argumentation complexe', 'title_ar': 'الحجاج المعقد', 'domain': 'Rhétorique'},
        {'title': 'Dissertation littéraire', 'title_ar': 'المقال الأدبي', 'domain': 'Production écrite'},
        {'title': 'Étymologie et évolution de la langue', 'title_ar': 'أصل الكلمات وتطور اللغة', 'domain': 'Linguistique'},
        {'title': 'Commentaire composé', 'title_ar': 'التعليق المركب', 'domain': 'Analyse'},
    ],
}

ARABE_OBJECTIVES = {
    'CE1': [
        {'title': 'التعرف على الحروف العربية', 'title_ar': 'التعرف على الحروف العربية', 'domain': 'القراءة'},
        {'title': 'قراءة كلمات بسيطة', 'title_ar': 'قراءة كلمات بسيطة', 'domain': 'القراءة'},
        {'title': 'فهم جملة بسيطة', 'title_ar': 'فهم جملة بسيطة', 'domain': 'الفهم'},
        {'title': 'كتابة الحروف بشكل صحيح', 'title_ar': 'كتابة الحروف بشكل صحيح', 'domain': 'الكتابة'},
        {'title': 'التمييز بين التاء المربوطة والهاء', 'title_ar': 'التمييز بين التاء المربوطة والهاء', 'domain': 'الإملاء'},
        {'title': 'الاسم والفعل والحرف', 'title_ar': 'الاسم والفعل والحرف', 'domain': 'النحو'},
        {'title': 'المذكر والمؤنث', 'title_ar': 'المذكر والمؤنث', 'domain': 'الصرف'},
        {'title': 'المفرد والجمع', 'title_ar': 'المفرد والجمع', 'domain': 'الصرف'},
        {'title': 'الحركات (الفتحة، الضمة، الكسرة)', 'title_ar': 'الحركات (الفتحة، الضمة، الكسرة)', 'domain': 'القواعد'},
        {'title': 'المفردات الأساسية (العائلة، المدرسة)', 'title_ar': 'المفردات الأساسية (العائلة، المدرسة)', 'domain': 'المفردات'},
    ],
    'CE2': [
        {'title': 'قراءة نص قصير بطلاقة', 'title_ar': 'قراءة نص قصير بطلاقة', 'domain': 'القراءة'},
        {'title': 'فهم النص وإجابة الأسئلة', 'title_ar': 'فهم النص وإجابة الأسئلة', 'domain': 'الفهم'},
        {'title': 'أنواع الجمل (الاسمية والفعلية)', 'title_ar': 'أنواع الجمل (الاسمية والفعلية)', 'domain': 'النحو'},
        {'title': 'المبتدأ والخبر', 'title_ar': 'المبتدأ والخبر', 'domain': 'النحو'},
        {'title': 'الفعل الماضي والمضارع', 'title_ar': 'الفعل الماضي والمضارع', 'domain': 'الصرف'},
        {'title': 'التنوين والنون', 'title_ar': 'التنوين والنون', 'domain': 'الإملاء'},
        {'title': 'الهمزة في بداية الكلمة', 'title_ar': 'الهمزة في بداية الكلمة', 'domain': 'الإملاء'},
        {'title': 'استخدام علامات الترقيم', 'title_ar': 'استخدام علامات الترقيم', 'domain': 'الكتابة'},
        {'title': 'التعبير الشفوي البسيط', 'title_ar': 'التعبير الشفوي البسيط', 'domain': 'التعبير'},
        {'title': 'التعبير الكتابي البسيط', 'title_ar': 'التعبير الكتابي البسيط', 'domain': 'التعبير'},
    ],
    'CE3': [
        {'title': 'القراءة المعبرة', 'title_ar': 'القراءة المعبرة', 'domain': 'القراءة'},
        {'title': 'استخراج الأفكار الرئيسية', 'title_ar': 'استخراج الأفكار الرئيسية', 'domain': 'الفهم'},
        {'title': 'الفاعل والمفعول به', 'title_ar': 'الفاعل والمفعول به', 'domain': 'النحو'},
        {'title': 'النعت والمنعوت', 'title_ar': 'النعت والمنعوت', 'domain': 'النحو'},
        {'title': 'الفعل المضارع المجزوم والمنصوب', 'title_ar': 'الفعل المضارع المجزوم والمنصوب', 'domain': 'الصرف'},
        {'title': 'الهمزة المتوسطة', 'title_ar': 'الهمزة المتوسطة', 'domain': 'الإملاء'},
        {'title': 'الألف اللينة', 'title_ar': 'الألف اللينة', 'domain': 'الإملاء'},
        {'title': 'كتابة قصة قصيرة', 'title_ar': 'كتابة قصة قصيرة', 'domain': 'التعبير'},
        {'title': 'المترادفات والأضداد', 'title_ar': 'المترادفات والأضداد', 'domain': 'المفردات'},
        {'title': 'الإعراب البسيط', 'title_ar': 'الإعراب البسيط', 'domain': 'النحو'},
    ],
    'CE4': [
        {'title': 'تحليل النص الأدبي', 'title_ar': 'تحليل النص الأدبي', 'domain': 'الأدب'},
        {'title': 'التمييز بين أنواع النصوص', 'title_ar': 'التمييز بين أنواع النصوص', 'domain': 'الفهم'},
        {'title': 'المفعول المطلق والمفعول لأجله', 'title_ar': 'المفعول المطلق والمفعول لأجله', 'domain': 'النحو'},
        {'title': 'الحال والتمييز', 'title_ar': 'الحال والتمييز', 'domain': 'النحو'},
        {'title': 'الأفعال الخمسة', 'title_ar': 'الأفعال الخمسة', 'domain': 'الصرف'},
        {'title': 'الهمزة المتطرفة', 'title_ar': 'الهمزة المتطرفة', 'domain': 'الإملاء'},
        {'title': 'الأسلوب الخبري والإنشائي', 'title_ar': 'الأسلوب الخبري والإنشائي', 'domain': 'البلاغة'},
        {'title': 'كتابة نص حجاجي', 'title_ar': 'كتابة نص حجاجي', 'domain': 'التعبير'},
        {'title': 'الجذر والوزن', 'title_ar': 'الجذر والوزن', 'domain': 'الصرف'},
        {'title': 'الإعراب الكامل', 'title_ar': 'الإعراب الكامل', 'domain': 'النحو'},
    ],
    'CE5': [
        {'title': 'النقد الأدبي البسيط', 'title_ar': 'النقد الأدبي البسيط', 'domain': 'الأدب'},
        {'title': 'البلاغة: التشبيه والاستعارة', 'title_ar': 'البلاغة: التشبيه والاستعارة', 'domain': 'البلاغة'},
        {'title': 'الجمل المعطوفة', 'title_ar': 'الجمل المعطوفة', 'domain': 'النحو'},
        {'title': 'الجمل الموصولة', 'title_ar': 'الجمل الموصولة', 'domain': 'النحو'},
        {'title': 'الفعل المبني للمجهول', 'title_ar': 'الفعل المبني للمجهول', 'domain': 'الصرف'},
        {'title': 'الممنوع من الصرف', 'title_ar': 'الممنوع من الصرف', 'domain': 'الصرف'},
        {'title': 'المحسنات البديعية', 'title_ar': 'المحسنات البديعية', 'domain': 'البلاغة'},
        {'title': 'كتابة مقال', 'title_ar': 'كتابة مقال', 'domain': 'التعبير'},
        {'title': 'المعاني المختلفة للفظ الواحد', 'title_ar': 'المعاني المختلفة للفظ الواحد', 'domain': 'المفردات'},
        {'title': 'الشرح والتحليل الأدبي', 'title_ar': 'الشرح والتحليل الأدبي', 'domain': 'الأدب'},
    ],
    'CE6': [
        {'title': 'التحليل النقدي المتقدم', 'title_ar': 'التحليل النقدي المتقدم', 'domain': 'الأدب'},
        {'title': 'الأجناس الأدبية (الشعر، النثر)', 'title_ar': 'الأجناس الأدبية (الشعر، النثر)', 'domain': 'الأدب'},
        {'title': 'النحو المتقدم', 'title_ar': 'النحو المتقدم', 'domain': 'النحو'},
        {'title': 'علم العروض (الأوزان الشعرية)', 'title_ar': 'علم العروض (الأوزان الشعرية)', 'domain': 'الشعر'},
        {'title': 'الصرف المتقدم', 'title_ar': 'الصرف المتقدم', 'domain': 'الصرف'},
        {'title': 'البلاغة المتقدمة', 'title_ar': 'البلاغة المتقدمة', 'domain': 'البلاغة'},
        {'title': 'البحث الأدبي', 'title_ar': 'البحث الأدبي', 'domain': 'الأدب'},
        {'title': 'الكتابة الإبداعية', 'title_ar': 'الكتابة الإبداعية', 'domain': 'التعبير'},
        {'title': 'التأصيل اللغوي', 'title_ar': 'التأصيل اللغوي', 'domain': 'اللغويات'},
        {'title': 'الدراسة النقدية الكاملة', 'title_ar': 'الدراسة النقدية الكاملة', 'domain': 'النقد'},
    ],
}

def generate_sql():
    """Génère le SQL pour tous les objectifs et questions"""
    
    sql_parts = []
    objective_counter = 1
    question_counter = 1
    
    # Pour chaque matière
    for subject_name, subject_data in [
        ('Mathématiques', MATHS_OBJECTIVES),
        ('Français', FRANCAIS_OBJECTIVES),
        ('Arabe', ARABE_OBJECTIVES)
    ]:
        subject_index = {'Mathématiques': 0, 'Français': 1, 'Arabe': 2}[subject_name]
        
        sql_parts.append(f"\n-- ============================================================================")
        sql_parts.append(f"-- {subject_name.upper()} - OBJECTIFS ET QUESTIONS")
        sql_parts.append(f"-- ============================================================================\n")
        
        # Pour chaque niveau
        for level in ['CE1', 'CE2', 'CE3', 'CE4', 'CE5', 'CE6']:
            level_index = int(level[2]) - 1
            test_id = subject_index * 6 + level_index + 1
            
            sql_parts.append(f"\n-- {subject_name} {level}\n")
            
            objectives = subject_data.get(level, [])
            
            for obj_idx, obj in enumerate(objectives, 1):
                # Insérer l'objectif
                code = f"{level}-{subject_name[:4].upper()}-OBJ-{obj_idx:02d}"
                
                sql_parts.append(f"-- Objectif {obj_idx}: {obj['title']}")
                sql_parts.append(
                    f"INSERT INTO objectives (placement_test_id, objective_number, title, title_ar, code, competency_domain)\n"
                    f"VALUES ({test_id}, {obj_idx}, '{obj['title'].replace("'", "''")}', '{obj['title_ar'].replace("'", "''")}', "
                    f"'{code}', '{obj['domain']}');\n"
                )
                
                # Générer 3 questions
                
                questions = generate_questions_for_objective(subject_name, level, obj, objective_counter)
                
                for q_idx, q in enumerate(questions):
                    last = q_idx == len(questions) - 1
                    
                    if q['type'] == 'MULTIPLE_CHOICE':
                        sql_parts.append(
                            f"INSERT INTO questions (objective_id, question_text, question_type, difficulty_level, difficulty_order, "
                            f"correct_answer, option_a, option_b, option_c, option_d, explanation, points) VALUES "
                            f"({objective_counter}, '{q['text'].replace("'", "''")}', '{q['type']}', '{q['difficulty']}', {q['order']}, "
                            f"'{q['answer']}', '{q['option_a']}', '{q['option_b']}', '{q['option_c']}', '{q['option_d']}', "
                            f"'{q['explanation'].replace("'", "''")}', {q['points']});"
                        )
                    else:
                        sql_parts.append(
                            f"INSERT INTO questions (objective_id, question_text, question_type, difficulty_level, difficulty_order, "
                            f"correct_answer, explanation, points) VALUES "
                            f"({objective_counter}, '{q['text'].replace("'", "''")}', '{q['type']}', '{q['difficulty']}', {q['order']}, "
                            f"'{q['answer']}', '{q['explanation'].replace("'", "''")}', {q['points']});"
                        )
                
                objective_counter += 1
                question_counter += 3
                sql_parts.append("")
    
    return '\n'.join(sql_parts)

def generate_questions_for_objective(subject, level, objective, obj_id):
    """Génère 3 questions pour un objectif donné"""
    questions = []
    
    # Question facile
    questions.append({
        'text': f"[Question facile] {objective['title']} - Niveau {level}",
        'type': 'SHORT_ANSWER',
        'difficulty': 'FACILE',
        'order': 1,
        'answer': 'Réponse correcte',
        'explanation': 'Explication de la réponse',
        'points': 1.0
    })
    
    # Question moyenne
    questions.append({
        'text': f"[Question moyenne] {objective['title']} - Niveau {level}",
        'type': 'MULTIPLE_CHOICE',
        'difficulty': 'MOYENNE',
        'order': 2,
        'answer': 'B',
        'option_a': 'Option A',
        'option_b': 'Option B (correcte)',
        'option_c': 'Option C',
        'option_d': 'Option D',
        'explanation': 'Explication de la réponse',
        'points': 1.0
    })
    
    # Question difficile
    questions.append({
        'text': f"[Question difficile] {objective['title']} - Niveau {level}",
        'type': 'SHORT_ANSWER',
        'difficulty': 'DIFFICILE',
        'order': 3,
        'answer': 'Réponse complexe',
        'explanation': 'Explication détaillée',
        'points': 1.0
    })
    
    return questions

if __name__ == '__main__':
    print("Génération du SQL...")
    sql_content = generate_sql()
    
    with open('placement_tests_all_objectives_questions.sql', 'w', encoding='utf-8') as f:
        f.write(sql_content)
    
    print("✅ Fichier généré : placement_tests_all_objectives_questions.sql")
    print(f"📊 Total: 180 objectifs et 540 questions")

