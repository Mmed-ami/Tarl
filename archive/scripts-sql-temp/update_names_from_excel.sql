-- Mise a jour des noms depuis Excel

-- Eleve 1: D220043120
UPDATE students s
SET first_name = 'محمد أمين',
    last_name = 'باكا',
    updated_at = NOW()
FROM users u
WHERE s.user_id = u.id 
  AND u.email = 'D220043120@tarl.ma';

-- Eleve 2: D221043157
UPDATE students s
SET first_name = 'ريم',
    last_name = 'أبرهان',
    updated_at = NOW()
FROM users u
WHERE s.user_id = u.id 
  AND u.email = 'D221043157@tarl.ma';

-- Eleve 3: D221143976
UPDATE students s
SET first_name = 'ملاك',
    last_name = 'السكل',
    updated_at = NOW()
FROM users u
WHERE s.user_id = u.id 
  AND u.email = 'D221143976@tarl.ma';

-- Eleve 4: D223043124
UPDATE students s
SET first_name = 'هبة',
    last_name = 'الحراق',
    updated_at = NOW()
FROM users u
WHERE s.user_id = u.id 
  AND u.email = 'D223043124@tarl.ma';

-- Eleve 5: D225053650
UPDATE students s
SET first_name = 'كوثر',
    last_name = 'الخروبي',
    updated_at = NOW()
FROM users u
WHERE s.user_id = u.id 
  AND u.email = 'D225053650@tarl.ma';

-- Eleve 6: D227043164
UPDATE students s
SET first_name = 'أنوار',
    last_name = 'بغداد',
    updated_at = NOW()
FROM users u
WHERE s.user_id = u.id 
  AND u.email = 'D227043164@tarl.ma';

-- Eleve 7: D228146821
UPDATE students s
SET first_name = 'إشراق',
    last_name = 'مزوز',
    updated_at = NOW()
FROM users u
WHERE s.user_id = u.id 
  AND u.email = 'D228146821@tarl.ma';

-- Eleve 8: D230032454
UPDATE students s
SET first_name = 'إياد',
    last_name = 'كنسي',
    updated_at = NOW()
FROM users u
WHERE s.user_id = u.id 
  AND u.email = 'D230032454@tarl.ma';

-- Eleve 9: D230063615
UPDATE students s
SET first_name = 'حاجي',
    last_name = 'جنات',
    updated_at = NOW()
FROM users u
WHERE s.user_id = u.id 
  AND u.email = 'D230063615@tarl.ma';

-- Eleve 10: D232060363
UPDATE students s
SET first_name = 'معتز',
    last_name = 'العلواني',
    updated_at = NOW()
FROM users u
WHERE s.user_id = u.id 
  AND u.email = 'D232060363@tarl.ma';

-- Eleve 11: D233060638
UPDATE students s
SET first_name = 'أسماء',
    last_name = 'ازكاغ',
    updated_at = NOW()
FROM users u
WHERE s.user_id = u.id 
  AND u.email = 'D233060638@tarl.ma';

-- Eleve 12: D233119734
UPDATE students s
SET first_name = 'جويرية',
    last_name = 'تسوقي',
    updated_at = NOW()
FROM users u
WHERE s.user_id = u.id 
  AND u.email = 'D233119734@tarl.ma';

-- Eleve 13: D234031592
UPDATE students s
SET first_name = 'جاد',
    last_name = 'مرحوم',
    updated_at = NOW()
FROM users u
WHERE s.user_id = u.id 
  AND u.email = 'D234031592@tarl.ma';

-- Eleve 14: D235060369
UPDATE students s
SET first_name = 'سارة',
    last_name = 'تاجر',
    updated_at = NOW()
FROM users u
WHERE s.user_id = u.id 
  AND u.email = 'D235060369@tarl.ma';

-- Eleve 15: D236031614
UPDATE students s
SET first_name = 'اسماعيل',
    last_name = 'العويج',
    updated_at = NOW()
FROM users u
WHERE s.user_id = u.id 
  AND u.email = 'D236031614@tarl.ma';

-- Eleve 16: D238031630
UPDATE students s
SET first_name = 'زهير',
    last_name = 'جدياني',
    updated_at = NOW()
FROM users u
WHERE s.user_id = u.id 
  AND u.email = 'D238031630@tarl.ma';

-- Eleve 17: D239031626
UPDATE students s
SET first_name = 'زهير',
    last_name = 'المعاوي',
    updated_at = NOW()
FROM users u
WHERE s.user_id = u.id 
  AND u.email = 'D239031626@tarl.ma';

-- Eleve 18: D240025985
UPDATE students s
SET first_name = 'منانة',
    last_name = 'العبيسي',
    updated_at = NOW()
FROM users u
WHERE s.user_id = u.id 
  AND u.email = 'D240025985@tarl.ma';

-- Eleve 19: D240037205
UPDATE students s
SET first_name = 'محمد',
    last_name = 'طالي',
    updated_at = NOW()
FROM users u
WHERE s.user_id = u.id 
  AND u.email = 'D240037205@tarl.ma';

-- Eleve 20: D241026015
UPDATE students s
SET first_name = 'زينب',
    last_name = 'ازمر',
    updated_at = NOW()
FROM users u
WHERE s.user_id = u.id 
  AND u.email = 'D241026015@tarl.ma';

-- Eleve 21: D242023026
UPDATE students s
SET first_name = 'تسنيم',
    last_name = 'بندريوش',
    updated_at = NOW()
FROM users u
WHERE s.user_id = u.id 
  AND u.email = 'D242023026@tarl.ma';

-- Eleve 22: D242025904
UPDATE students s
SET first_name = 'اخلاص',
    last_name = 'الصالحي',
    updated_at = NOW()
FROM users u
WHERE s.user_id = u.id 
  AND u.email = 'D242025904@tarl.ma';

-- Eleve 23: D242025912
UPDATE students s
SET first_name = 'فاطمة الزهراء',
    last_name = 'بو الصغير',
    updated_at = NOW()
FROM users u
WHERE s.user_id = u.id 
  AND u.email = 'D242025912@tarl.ma';

-- Eleve 24: D242025994
UPDATE students s
SET first_name = 'نعمة',
    last_name = 'اكراي',
    updated_at = NOW()
FROM users u
WHERE s.user_id = u.id 
  AND u.email = 'D242025994@tarl.ma';

-- Eleve 25: D245033512
UPDATE students s
SET first_name = 'بدر الدين',
    last_name = 'نميلة',
    updated_at = NOW()
FROM users u
WHERE s.user_id = u.id 
  AND u.email = 'D245033512@tarl.ma';

-- Eleve 26: D247019964
UPDATE students s
SET first_name = 'زينب',
    last_name = 'الخاوي',
    updated_at = NOW()
FROM users u
WHERE s.user_id = u.id 
  AND u.email = 'D247019964@tarl.ma';

-- Eleve 27: D220043128
UPDATE students s
SET first_name = 'إلياس',
    last_name = 'الحاجي',
    updated_at = NOW()
FROM users u
WHERE s.user_id = u.id 
  AND u.email = 'D220043128@tarl.ma';

-- Eleve 28: D221044083
UPDATE students s
SET first_name = 'ريحانة',
    last_name = 'ملرجان',
    updated_at = NOW()
FROM users u
WHERE s.user_id = u.id 
  AND u.email = 'D221044083@tarl.ma';

-- Eleve 29: D223043125
UPDATE students s
SET first_name = 'هبة',
    last_name = 'شلاغمو',
    updated_at = NOW()
FROM users u
WHERE s.user_id = u.id 
  AND u.email = 'D223043125@tarl.ma';

-- Eleve 30: D223043127
UPDATE students s
SET first_name = 'عبد الله',
    last_name = 'لعزيز',
    updated_at = NOW()
FROM users u
WHERE s.user_id = u.id 
  AND u.email = 'D223043127@tarl.ma';

-- Eleve 31: D224044076
UPDATE students s
SET first_name = 'أشرف',
    last_name = 'لحمر',
    updated_at = NOW()
FROM users u
WHERE s.user_id = u.id 
  AND u.email = 'D224044076@tarl.ma';

-- Eleve 32: D226036330
UPDATE students s
SET first_name = 'شدى',
    last_name = 'الحجام',
    updated_at = NOW()
FROM users u
WHERE s.user_id = u.id 
  AND u.email = 'D226036330@tarl.ma';

-- Eleve 33: D227068687
UPDATE students s
SET first_name = 'امين',
    last_name = 'بن اعبيد',
    updated_at = NOW()
FROM users u
WHERE s.user_id = u.id 
  AND u.email = 'D227068687@tarl.ma';

-- Eleve 34: D228157350
UPDATE students s
SET first_name = 'حفصة',
    last_name = 'توتو',
    updated_at = NOW()
FROM users u
WHERE s.user_id = u.id 
  AND u.email = 'D228157350@tarl.ma';

-- Eleve 35: D229036331
UPDATE students s
SET first_name = 'ندى',
    last_name = 'الحجام',
    updated_at = NOW()
FROM users u
WHERE s.user_id = u.id 
  AND u.email = 'D229036331@tarl.ma';

-- Eleve 36: D229137613
UPDATE students s
SET first_name = 'محمد',
    last_name = 'احزون',
    updated_at = NOW()
FROM users u
WHERE s.user_id = u.id 
  AND u.email = 'D229137613@tarl.ma';

-- Eleve 37: D231063588
UPDATE students s
SET first_name = 'بسمة',
    last_name = 'الطيبي',
    updated_at = NOW()
FROM users u
WHERE s.user_id = u.id 
  AND u.email = 'D231063588@tarl.ma';

-- Eleve 38: D232063713
UPDATE students s
SET first_name = 'أمين',
    last_name = 'اد عبد الله',
    updated_at = NOW()
FROM users u
WHERE s.user_id = u.id 
  AND u.email = 'D232063713@tarl.ma';

-- Eleve 39: D234031591
UPDATE students s
SET first_name = 'صحر',
    last_name = 'دكاوي',
    updated_at = NOW()
FROM users u
WHERE s.user_id = u.id 
  AND u.email = 'D234031591@tarl.ma';

-- Eleve 40: D234031623
UPDATE students s
SET first_name = 'يوسف',
    last_name = 'كورز',
    updated_at = NOW()
FROM users u
WHERE s.user_id = u.id 
  AND u.email = 'D234031623@tarl.ma';

-- Eleve 41: D236031612
UPDATE students s
SET first_name = 'غفران',
    last_name = 'اجضاض',
    updated_at = NOW()
FROM users u
WHERE s.user_id = u.id 
  AND u.email = 'D236031612@tarl.ma';

-- Eleve 42: D236063620
UPDATE students s
SET first_name = 'عمران',
    last_name = 'حاجي',
    updated_at = NOW()
FROM users u
WHERE s.user_id = u.id 
  AND u.email = 'D236063620@tarl.ma';

-- Eleve 43: D238060404
UPDATE students s
SET first_name = 'عمران',
    last_name = 'العبدي',
    updated_at = NOW()
FROM users u
WHERE s.user_id = u.id 
  AND u.email = 'D238060404@tarl.ma';

-- Eleve 44: D240020059
UPDATE students s
SET first_name = 'أمين',
    last_name = 'بوديه',
    updated_at = NOW()
FROM users u
WHERE s.user_id = u.id 
  AND u.email = 'D240020059@tarl.ma';

-- Eleve 45: D243019967
UPDATE students s
SET first_name = 'لغريب',
    last_name = 'اسراء',
    updated_at = NOW()
FROM users u
WHERE s.user_id = u.id 
  AND u.email = 'D243019967@tarl.ma';

-- Eleve 46: D244026028
UPDATE students s
SET first_name = 'رزان',
    last_name = 'بوكيل',
    updated_at = NOW()
FROM users u
WHERE s.user_id = u.id 
  AND u.email = 'D244026028@tarl.ma';

-- Eleve 47: D244026031
UPDATE students s
SET first_name = 'مجدولين',
    last_name = 'الحماري',
    updated_at = NOW()
FROM users u
WHERE s.user_id = u.id 
  AND u.email = 'D244026031@tarl.ma';

-- Eleve 48: D245020061
UPDATE students s
SET first_name = 'يوسف',
    last_name = 'افوزار',
    updated_at = NOW()
FROM users u
WHERE s.user_id = u.id 
  AND u.email = 'D245020061@tarl.ma';

-- Eleve 49: D245030533
UPDATE students s
SET first_name = 'فجر',
    last_name = 'منصف',
    updated_at = NOW()
FROM users u
WHERE s.user_id = u.id 
  AND u.email = 'D245030533@tarl.ma';

-- Eleve 50: D245033578
UPDATE students s
SET first_name = 'عبد الرحمان',
    last_name = 'الباشري',
    updated_at = NOW()
FROM users u
WHERE s.user_id = u.id 
  AND u.email = 'D245033578@tarl.ma';

-- Eleve 51: D246023024
UPDATE students s
SET first_name = 'أنوار',
    last_name = 'مومن',
    updated_at = NOW()
FROM users u
WHERE s.user_id = u.id 
  AND u.email = 'D246023024@tarl.ma';

-- Eleve 52: D220043119
UPDATE students s
SET first_name = 'هدى',
    last_name = 'اللهبة',
    updated_at = NOW()
FROM users u
WHERE s.user_id = u.id 
  AND u.email = 'D220043119@tarl.ma';

-- Eleve 53: D221036346
UPDATE students s
SET first_name = 'هيثم',
    last_name = 'عباد',
    updated_at = NOW()
FROM users u
WHERE s.user_id = u.id 
  AND u.email = 'D221036346@tarl.ma';

-- Eleve 54: D221044084
UPDATE students s
SET first_name = 'نور الهدى',
    last_name = 'فائز',
    updated_at = NOW()
FROM users u
WHERE s.user_id = u.id 
  AND u.email = 'D221044084@tarl.ma';

-- Eleve 55: D221073653
UPDATE students s
SET first_name = 'زياد',
    last_name = 'الرواك',
    updated_at = NOW()
FROM users u
WHERE s.user_id = u.id 
  AND u.email = 'D221073653@tarl.ma';

-- Eleve 56: D223043166
UPDATE students s
SET first_name = 'محسن',
    last_name = 'مباركي',
    updated_at = NOW()
FROM users u
WHERE s.user_id = u.id 
  AND u.email = 'D223043166@tarl.ma';

-- Eleve 57: D223074593
UPDATE students s
SET first_name = 'آسية',
    last_name = 'الصوفي',
    updated_at = NOW()
FROM users u
WHERE s.user_id = u.id 
  AND u.email = 'D223074593@tarl.ma';

-- Eleve 58: D224044077
UPDATE students s
SET first_name = 'محمد كمال',
    last_name = 'العجيل',
    updated_at = NOW()
FROM users u
WHERE s.user_id = u.id 
  AND u.email = 'D224044077@tarl.ma';

-- Eleve 59: D226043121
UPDATE students s
SET first_name = 'محمد مجد',
    last_name = 'اوعيسى',
    updated_at = NOW()
FROM users u
WHERE s.user_id = u.id 
  AND u.email = 'D226043121@tarl.ma';

-- Eleve 60: D227148758
UPDATE students s
SET first_name = 'حمزة',
    last_name = 'الضو',
    updated_at = NOW()
FROM users u
WHERE s.user_id = u.id 
  AND u.email = 'D227148758@tarl.ma';

-- Eleve 61: D231031621
UPDATE students s
SET first_name = 'عبد الرحمان',
    last_name = 'شكير',
    updated_at = NOW()
FROM users u
WHERE s.user_id = u.id 
  AND u.email = 'D231031621@tarl.ma';

-- Eleve 62: D231091608
UPDATE students s
SET first_name = 'ريماس',
    last_name = 'اجاو لعروصي',
    updated_at = NOW()
FROM users u
WHERE s.user_id = u.id 
  AND u.email = 'D231091608@tarl.ma';

-- Eleve 63: D232085750
UPDATE students s
SET first_name = 'إلياس',
    last_name = 'صام',
    updated_at = NOW()
FROM users u
WHERE s.user_id = u.id 
  AND u.email = 'D232085750@tarl.ma';

-- Eleve 64: D234060655
UPDATE students s
SET first_name = 'ندى',
    last_name = 'بولالة',
    updated_at = NOW()
FROM users u
WHERE s.user_id = u.id 
  AND u.email = 'D234060655@tarl.ma';

-- Eleve 65: D234063571
UPDATE students s
SET first_name = 'عبد الله',
    last_name = 'أيت الرايس',
    updated_at = NOW()
FROM users u
WHERE s.user_id = u.id 
  AND u.email = 'D234063571@tarl.ma';

-- Eleve 66: D236081011
UPDATE students s
SET first_name = 'ابراهيم',
    last_name = 'العاطي الله',
    updated_at = NOW()
FROM users u
WHERE s.user_id = u.id 
  AND u.email = 'D236081011@tarl.ma';

-- Eleve 67: D238063592
UPDATE students s
SET first_name = 'بلال',
    last_name = 'بسام',
    updated_at = NOW()
FROM users u
WHERE s.user_id = u.id 
  AND u.email = 'D238063592@tarl.ma';

-- Eleve 68: D238090611
UPDATE students s
SET first_name = 'رتاج',
    last_name = 'زكيك',
    updated_at = NOW()
FROM users u
WHERE s.user_id = u.id 
  AND u.email = 'D238090611@tarl.ma';

-- Eleve 69: D240038196
UPDATE students s
SET first_name = 'رميساء',
    last_name = 'عساوي',
    updated_at = NOW()
FROM users u
WHERE s.user_id = u.id 
  AND u.email = 'D240038196@tarl.ma';

-- Eleve 70: D243020072
UPDATE students s
SET first_name = 'ذكرى',
    last_name = 'بومالي',
    updated_at = NOW()
FROM users u
WHERE s.user_id = u.id 
  AND u.email = 'D243020072@tarl.ma';

-- Eleve 71: D243034759
UPDATE students s
SET first_name = 'زينب',
    last_name = 'ملجوم',
    updated_at = NOW()
FROM users u
WHERE s.user_id = u.id 
  AND u.email = 'D243034759@tarl.ma';

-- Eleve 72: D245020068
UPDATE students s
SET first_name = 'ريان',
    last_name = 'املال',
    updated_at = NOW()
FROM users u
WHERE s.user_id = u.id 
  AND u.email = 'D245020068@tarl.ma';

-- Eleve 73: D245025853
UPDATE students s
SET first_name = 'يوسف',
    last_name = 'دخيس',
    updated_at = NOW()
FROM users u
WHERE s.user_id = u.id 
  AND u.email = 'D245025853@tarl.ma';

-- Eleve 74: D246023944
UPDATE students s
SET first_name = 'رميساء',
    last_name = 'اكشار',
    updated_at = NOW()
FROM users u
WHERE s.user_id = u.id 
  AND u.email = 'D246023944@tarl.ma';

-- Eleve 75: D246034764
UPDATE students s
SET first_name = 'زكرياء',
    last_name = 'ملجوم',
    updated_at = NOW()
FROM users u
WHERE s.user_id = u.id 
  AND u.email = 'D246034764@tarl.ma';

-- Eleve 76: D247044749
UPDATE students s
SET first_name = 'سلمى',
    last_name = 'فرح',
    updated_at = NOW()
FROM users u
WHERE s.user_id = u.id 
  AND u.email = 'D247044749@tarl.ma';

-- Eleve 77: D248019963
UPDATE students s
SET first_name = 'هداية',
    last_name = 'البهلولي',
    updated_at = NOW()
FROM users u
WHERE s.user_id = u.id 
  AND u.email = 'D248019963@tarl.ma';

-- Eleve 78: D248038089
UPDATE students s
SET first_name = 'اسراء',
    last_name = 'عساوي',
    updated_at = NOW()
FROM users u
WHERE s.user_id = u.id 
  AND u.email = 'D248038089@tarl.ma';

-- Eleve 79: D220043165
UPDATE students s
SET first_name = 'ندى',
    last_name = 'وقاس',
    updated_at = NOW()
FROM users u
WHERE s.user_id = u.id 
  AND u.email = 'D220043165@tarl.ma';

-- Eleve 80: D222044081
UPDATE students s
SET first_name = 'أميرة',
    last_name = 'لعزيري',
    updated_at = NOW()
FROM users u
WHERE s.user_id = u.id 
  AND u.email = 'D222044081@tarl.ma';

-- Eleve 81: D223044087
UPDATE students s
SET first_name = 'عبد الحكيم',
    last_name = 'الدحماني',
    updated_at = NOW()
FROM users u
WHERE s.user_id = u.id 
  AND u.email = 'D223044087@tarl.ma';

-- Eleve 82: D223086821
UPDATE students s
SET first_name = 'مريم',
    last_name = 'عزيزي',
    updated_at = NOW()
FROM users u
WHERE s.user_id = u.id 
  AND u.email = 'D223086821@tarl.ma';

-- Eleve 83: D224170293
UPDATE students s
SET first_name = 'عمران',
    last_name = 'العقرب',
    updated_at = NOW()
FROM users u
WHERE s.user_id = u.id 
  AND u.email = 'D224170293@tarl.ma';

-- Eleve 84: D226044086
UPDATE students s
SET first_name = 'نور',
    last_name = 'صبة',
    updated_at = NOW()
FROM users u
WHERE s.user_id = u.id 
  AND u.email = 'D226044086@tarl.ma';

-- Eleve 85: D229043153
UPDATE students s
SET first_name = 'إياد',
    last_name = 'الصغيوري',
    updated_at = NOW()
FROM users u
WHERE s.user_id = u.id 
  AND u.email = 'D229043153@tarl.ma';

-- Eleve 86: D232032433
UPDATE students s
SET first_name = 'ريان',
    last_name = 'بوزرواطة',
    updated_at = NOW()
FROM users u
WHERE s.user_id = u.id 
  AND u.email = 'D232032433@tarl.ma';

-- Eleve 87: D232032438
UPDATE students s
SET first_name = 'جنات',
    last_name = 'أيت الفلاح',
    updated_at = NOW()
FROM users u
WHERE s.user_id = u.id 
  AND u.email = 'D232032438@tarl.ma';

-- Eleve 88: D233031615
UPDATE students s
SET first_name = 'انور',
    last_name = 'الغالي',
    updated_at = NOW()
FROM users u
WHERE s.user_id = u.id 
  AND u.email = 'D233031615@tarl.ma';

-- Eleve 89: D234063582
UPDATE students s
SET first_name = 'سارة',
    last_name = 'ادبهال',
    updated_at = NOW()
FROM users u
WHERE s.user_id = u.id 
  AND u.email = 'D234063582@tarl.ma';

-- Eleve 90: D235031628
UPDATE students s
SET first_name = 'محمد أمين',
    last_name = 'الادريسي',
    updated_at = NOW()
FROM users u
WHERE s.user_id = u.id 
  AND u.email = 'D235031628@tarl.ma';

-- Eleve 91: D236063604
UPDATE students s
SET first_name = 'صفاء',
    last_name = 'أيت همو علي',
    updated_at = NOW()
FROM users u
WHERE s.user_id = u.id 
  AND u.email = 'D236063604@tarl.ma';

-- Eleve 92: D237060625
UPDATE students s
SET first_name = 'مروان',
    last_name = 'البوعبدلي',
    updated_at = NOW()
FROM users u
WHERE s.user_id = u.id 
  AND u.email = 'D237060625@tarl.ma';

-- Eleve 93: D239031590
UPDATE students s
SET first_name = 'مصطفى',
    last_name = 'لعسل',
    updated_at = NOW()
FROM users u
WHERE s.user_id = u.id 
  AND u.email = 'D239031590@tarl.ma';

-- Eleve 94: D239063566
UPDATE students s
SET first_name = 'سجود',
    last_name = 'العلواني',
    updated_at = NOW()
FROM users u
WHERE s.user_id = u.id 
  AND u.email = 'D239063566@tarl.ma';

-- Eleve 95: D241023029
UPDATE students s
SET first_name = 'سيف الدين',
    last_name = 'بنسلام',
    updated_at = NOW()
FROM users u
WHERE s.user_id = u.id 
  AND u.email = 'D241023029@tarl.ma';

-- Eleve 96: D241033484
UPDATE students s
SET first_name = 'صابر',
    last_name = 'لشهب',
    updated_at = NOW()
FROM users u
WHERE s.user_id = u.id 
  AND u.email = 'D241033484@tarl.ma';

-- Eleve 97: D241033515
UPDATE students s
SET first_name = 'محمد جاد',
    last_name = 'البحراوي',
    updated_at = NOW()
FROM users u
WHERE s.user_id = u.id 
  AND u.email = 'D241033515@tarl.ma';

-- Eleve 98: D246025965
UPDATE students s
SET first_name = 'نعمة',
    last_name = 'الشادلي',
    updated_at = NOW()
FROM users u
WHERE s.user_id = u.id 
  AND u.email = 'D246025965@tarl.ma';

-- Eleve 99: D247019965
UPDATE students s
SET first_name = 'يوسف',
    last_name = 'العايدي',
    updated_at = NOW()
FROM users u
WHERE s.user_id = u.id 
  AND u.email = 'D247019965@tarl.ma';

-- Eleve 100: D247025004
UPDATE students s
SET first_name = 'الاء',
    last_name = 'بن الصغير',
    updated_at = NOW()
FROM users u
WHERE s.user_id = u.id 
  AND u.email = 'D247025004@tarl.ma';

-- Eleve 101: D247025977
UPDATE students s
SET first_name = 'زياد',
    last_name = 'عز',
    updated_at = NOW()
FROM users u
WHERE s.user_id = u.id 
  AND u.email = 'D247025977@tarl.ma';

-- Eleve 102: D249019968
UPDATE students s
SET first_name = 'يوسف',
    last_name = 'الروكي',
    updated_at = NOW()
FROM users u
WHERE s.user_id = u.id 
  AND u.email = 'D249019968@tarl.ma';

-- Eleve 103: D249036380
UPDATE students s
SET first_name = 'سعد',
    last_name = 'بوعود',
    updated_at = NOW()
FROM users u
WHERE s.user_id = u.id 
  AND u.email = 'D249036380@tarl.ma';

-- Eleve 104: D222044082
UPDATE students s
SET first_name = 'أروى',
    last_name = 'اصبان',
    updated_at = NOW()
FROM users u
WHERE s.user_id = u.id 
  AND u.email = 'D222044082@tarl.ma';

-- Eleve 105: D222066083
UPDATE students s
SET first_name = 'فارس',
    last_name = 'السعداني',
    updated_at = NOW()
FROM users u
WHERE s.user_id = u.id 
  AND u.email = 'D222066083@tarl.ma';

-- Eleve 106: D223117868
UPDATE students s
SET first_name = 'يحيى',
    last_name = 'بلفراح',
    updated_at = NOW()
FROM users u
WHERE s.user_id = u.id 
  AND u.email = 'D223117868@tarl.ma';

-- Eleve 107: D224043172
UPDATE students s
SET first_name = 'ألاء',
    last_name = 'الهوس',
    updated_at = NOW()
FROM users u
WHERE s.user_id = u.id 
  AND u.email = 'D224043172@tarl.ma';

-- Eleve 108: D225043114
UPDATE students s
SET first_name = 'عمران',
    last_name = 'سليماني',
    updated_at = NOW()
FROM users u
WHERE s.user_id = u.id 
  AND u.email = 'D225043114@tarl.ma';

-- Eleve 109: D227043163
UPDATE students s
SET first_name = 'آية',
    last_name = 'مزوني',
    updated_at = NOW()
FROM users u
WHERE s.user_id = u.id 
  AND u.email = 'D227043163@tarl.ma';

-- Eleve 110: D229086811
UPDATE students s
SET first_name = 'عمران',
    last_name = 'المعطاوي',
    updated_at = NOW()
FROM users u
WHERE s.user_id = u.id 
  AND u.email = 'D229086811@tarl.ma';

-- Eleve 111: D232032440
UPDATE students s
SET first_name = 'يوسف',
    last_name = 'تمق',
    updated_at = NOW()
FROM users u
WHERE s.user_id = u.id 
  AND u.email = 'D232032440@tarl.ma';

-- Eleve 112: D233060637
UPDATE students s
SET first_name = 'ندى',
    last_name = 'التماسين',
    updated_at = NOW()
FROM users u
WHERE s.user_id = u.id 
  AND u.email = 'D233060637@tarl.ma';

-- Eleve 113: D235032436
UPDATE students s
SET first_name = 'نعمة',
    last_name = 'عكراشو',
    updated_at = NOW()
FROM users u
WHERE s.user_id = u.id 
  AND u.email = 'D235032436@tarl.ma';

-- Eleve 114: D236063610
UPDATE students s
SET first_name = 'حسناء',
    last_name = 'نيدوحمان',
    updated_at = NOW()
FROM users u
WHERE s.user_id = u.id 
  AND u.email = 'D236063610@tarl.ma';

-- Eleve 115: D237063688
UPDATE students s
SET first_name = 'محمد أمير',
    last_name = 'عالمي',
    updated_at = NOW()
FROM users u
WHERE s.user_id = u.id 
  AND u.email = 'D237063688@tarl.ma';

-- Eleve 116: D240019962
UPDATE students s
SET first_name = 'ريم',
    last_name = 'حدوش',
    updated_at = NOW()
FROM users u
WHERE s.user_id = u.id 
  AND u.email = 'D240019962@tarl.ma';

-- Eleve 117: D243023030
UPDATE students s
SET first_name = 'جفري',
    last_name = 'رتاج',
    updated_at = NOW()
FROM users u
WHERE s.user_id = u.id 
  AND u.email = 'D243023030@tarl.ma';

-- Eleve 118: D245019969
UPDATE students s
SET first_name = 'يونس',
    last_name = 'السلام',
    updated_at = NOW()
FROM users u
WHERE s.user_id = u.id 
  AND u.email = 'D245019969@tarl.ma';

-- Eleve 119: D247033507
UPDATE students s
SET first_name = 'احمد امير',
    last_name = 'البغدادي',
    updated_at = NOW()
FROM users u
WHERE s.user_id = u.id 
  AND u.email = 'D247033507@tarl.ma';

-- Eleve 120: D248025979
UPDATE students s
SET first_name = 'زيد',
    last_name = 'أشتوي',
    updated_at = NOW()
FROM users u
WHERE s.user_id = u.id 
  AND u.email = 'D248025979@tarl.ma';

-- Eleve 121: D248026008
UPDATE students s
SET first_name = 'نور الهدى',
    last_name = 'الخنيسي',
    updated_at = NOW()
FROM users u
WHERE s.user_id = u.id 
  AND u.email = 'D248026008@tarl.ma';

-- Eleve 122: D248026045
UPDATE students s
SET first_name = 'مريم',
    last_name = 'النصراوي',
    updated_at = NOW()
FROM users u
WHERE s.user_id = u.id 
  AND u.email = 'D248026045@tarl.ma';

-- Eleve 123: D249019966
UPDATE students s
SET first_name = 'ريان',
    last_name = 'أولاد حمرة',
    updated_at = NOW()
FROM users u
WHERE s.user_id = u.id 
  AND u.email = 'D249019966@tarl.ma';

-- Eleve 124: D249030436
UPDATE students s
SET first_name = 'صوفيا',
    last_name = 'منصوري',
    updated_at = NOW()
FROM users u
WHERE s.user_id = u.id 
  AND u.email = 'D249030436@tarl.ma';

-- Eleve 125: D224068662
UPDATE students s
SET first_name = 'جنات',
    last_name = 'سميد',
    updated_at = NOW()
FROM users u
WHERE s.user_id = u.id 
  AND u.email = 'D224068662@tarl.ma';

-- Eleve 126: D226043122
UPDATE students s
SET first_name = 'هناء',
    last_name = 'قاسمي',
    updated_at = NOW()
FROM users u
WHERE s.user_id = u.id 
  AND u.email = 'D226043122@tarl.ma';

-- Eleve 127: D224043161
UPDATE students s
SET first_name = 'بدر الدين',
    last_name = 'حامد',
    updated_at = NOW()
FROM users u
WHERE s.user_id = u.id 
  AND u.email = 'D224043161@tarl.ma';

-- Eleve 128: D207041121
UPDATE students s
SET first_name = 'هداية',
    last_name = 'فاسي',
    updated_at = NOW()
FROM users u
WHERE s.user_id = u.id 
  AND u.email = 'D207041121@tarl.ma';

-- Eleve 129: D210115003
UPDATE students s
SET first_name = 'رميساء',
    last_name = 'فقير',
    updated_at = NOW()
FROM users u
WHERE s.user_id = u.id 
  AND u.email = 'D210115003@tarl.ma';

-- Eleve 130: D211143142
UPDATE students s
SET first_name = 'أحمد',
    last_name = 'الهبري',
    updated_at = NOW()
FROM users u
WHERE s.user_id = u.id 
  AND u.email = 'D211143142@tarl.ma';

-- Eleve 131: D212029593
UPDATE students s
SET first_name = 'شادي',
    last_name = 'بلعروصية',
    updated_at = NOW()
FROM users u
WHERE s.user_id = u.id 
  AND u.email = 'D212029593@tarl.ma';

-- Eleve 132: D212029594
UPDATE students s
SET first_name = 'نسيم',
    last_name = 'بلعروصية',
    updated_at = NOW()
FROM users u
WHERE s.user_id = u.id 
  AND u.email = 'D212029594@tarl.ma';

-- Eleve 133: D212075185
UPDATE students s
SET first_name = 'آدم',
    last_name = 'اباها',
    updated_at = NOW()
FROM users u
WHERE s.user_id = u.id 
  AND u.email = 'D212075185@tarl.ma';

-- Eleve 134: D213174281
UPDATE students s
SET first_name = 'براء',
    last_name = 'لغريب',
    updated_at = NOW()
FROM users u
WHERE s.user_id = u.id 
  AND u.email = 'D213174281@tarl.ma';

-- Eleve 135: D214086629
UPDATE students s
SET first_name = 'يحيى',
    last_name = 'لحمر',
    updated_at = NOW()
FROM users u
WHERE s.user_id = u.id 
  AND u.email = 'D214086629@tarl.ma';

-- Eleve 136: D215029563
UPDATE students s
SET first_name = 'صفاء',
    last_name = 'الادريسي',
    updated_at = NOW()
FROM users u
WHERE s.user_id = u.id 
  AND u.email = 'D215029563@tarl.ma';

-- Eleve 137: D216029578
UPDATE students s
SET first_name = 'جنات',
    last_name = 'زاهر',
    updated_at = NOW()
FROM users u
WHERE s.user_id = u.id 
  AND u.email = 'D216029578@tarl.ma';

-- Eleve 138: D218029561
UPDATE students s
SET first_name = 'ملاك',
    last_name = 'العروي',
    updated_at = NOW()
FROM users u
WHERE s.user_id = u.id 
  AND u.email = 'D218029561@tarl.ma';

-- Eleve 139: D218029562
UPDATE students s
SET first_name = 'داوود',
    last_name = 'المحروشي',
    updated_at = NOW()
FROM users u
WHERE s.user_id = u.id 
  AND u.email = 'D218029562@tarl.ma';

-- Eleve 140: D219029589
UPDATE students s
SET first_name = 'نادية',
    last_name = 'اللهبة',
    updated_at = NOW()
FROM users u
WHERE s.user_id = u.id 
  AND u.email = 'D219029589@tarl.ma';

-- Eleve 141: D219173512
UPDATE students s
SET first_name = 'علاء',
    last_name = 'الجديوي',
    updated_at = NOW()
FROM users u
WHERE s.user_id = u.id 
  AND u.email = 'D219173512@tarl.ma';

-- Eleve 142: D220068701
UPDATE students s
SET first_name = 'نزار',
    last_name = 'الغلوش',
    updated_at = NOW()
FROM users u
WHERE s.user_id = u.id 
  AND u.email = 'D220068701@tarl.ma';

-- Eleve 143: D220152047
UPDATE students s
SET first_name = 'إسراء',
    last_name = 'المغاري',
    updated_at = NOW()
FROM users u
WHERE s.user_id = u.id 
  AND u.email = 'D220152047@tarl.ma';

-- Eleve 144: D221164014
UPDATE students s
SET first_name = 'امير',
    last_name = 'السوكري',
    updated_at = NOW()
FROM users u
WHERE s.user_id = u.id 
  AND u.email = 'D221164014@tarl.ma';

-- Eleve 145: D222059480
UPDATE students s
SET first_name = 'ملاك',
    last_name = 'مورقي',
    updated_at = NOW()
FROM users u
WHERE s.user_id = u.id 
  AND u.email = 'D222059480@tarl.ma';

-- Eleve 146: D223080056
UPDATE students s
SET first_name = 'رتاج',
    last_name = 'الناير',
    updated_at = NOW()
FROM users u
WHERE s.user_id = u.id 
  AND u.email = 'D223080056@tarl.ma';

-- Eleve 147: D224109568
UPDATE students s
SET first_name = 'اسراء',
    last_name = 'فاضل',
    updated_at = NOW()
FROM users u
WHERE s.user_id = u.id 
  AND u.email = 'D224109568@tarl.ma';

-- Eleve 148: D227099528
UPDATE students s
SET first_name = 'سليمان',
    last_name = 'شواي',
    updated_at = NOW()
FROM users u
WHERE s.user_id = u.id 
  AND u.email = 'D227099528@tarl.ma';

-- Eleve 149: D227152895
UPDATE students s
SET first_name = 'جاد',
    last_name = 'حمدوي',
    updated_at = NOW()
FROM users u
WHERE s.user_id = u.id 
  AND u.email = 'D227152895@tarl.ma';

-- Eleve 150: D228093315
UPDATE students s
SET first_name = 'زينب',
    last_name = 'بوتمعزت',
    updated_at = NOW()
FROM users u
WHERE s.user_id = u.id 
  AND u.email = 'D228093315@tarl.ma';

-- Eleve 151: D229099533
UPDATE students s
SET first_name = 'عبد الله',
    last_name = 'بوتمعزت',
    updated_at = NOW()
FROM users u
WHERE s.user_id = u.id 
  AND u.email = 'D229099533@tarl.ma';

-- Eleve 152: D229118818
UPDATE students s
SET first_name = 'اسية',
    last_name = 'امال',
    updated_at = NOW()
FROM users u
WHERE s.user_id = u.id 
  AND u.email = 'D229118818@tarl.ma';

-- Eleve 153: D229144009
UPDATE students s
SET first_name = 'فرح',
    last_name = 'العلاوي',
    updated_at = NOW()
FROM users u
WHERE s.user_id = u.id 
  AND u.email = 'D229144009@tarl.ma';

-- Eleve 154: D231037413
UPDATE students s
SET first_name = 'سيف الاسلام',
    last_name = 'زاوش',
    updated_at = NOW()
FROM users u
WHERE s.user_id = u.id 
  AND u.email = 'D231037413@tarl.ma';

-- Eleve 155: D232021377
UPDATE students s
SET first_name = 'الهبشي',
    last_name = 'إيمان',
    updated_at = NOW()
FROM users u
WHERE s.user_id = u.id 
  AND u.email = 'D232021377@tarl.ma';

-- Eleve 156: D232055417
UPDATE students s
SET first_name = 'زياد',
    last_name = 'الحقوني',
    updated_at = NOW()
FROM users u
WHERE s.user_id = u.id 
  AND u.email = 'D232055417@tarl.ma';

-- Eleve 157: D233032872
UPDATE students s
SET first_name = 'خديجة',
    last_name = 'الحماوي',
    updated_at = NOW()
FROM users u
WHERE s.user_id = u.id 
  AND u.email = 'D233032872@tarl.ma';

-- Eleve 158: D233037372
UPDATE students s
SET first_name = 'جنات',
    last_name = 'الحبشي',
    updated_at = NOW()
FROM users u
WHERE s.user_id = u.id 
  AND u.email = 'D233037372@tarl.ma';

-- Eleve 159: D233037379
UPDATE students s
SET first_name = 'اسماعيل',
    last_name = 'الحسني',
    updated_at = NOW()
FROM users u
WHERE s.user_id = u.id 
  AND u.email = 'D233037379@tarl.ma';

-- Eleve 160: D233052700
UPDATE students s
SET first_name = 'زيد',
    last_name = 'أبوطيب',
    updated_at = NOW()
FROM users u
WHERE s.user_id = u.id 
  AND u.email = 'D233052700@tarl.ma';

-- Eleve 161: D235055419
UPDATE students s
SET first_name = 'اسية',
    last_name = 'العمراني',
    updated_at = NOW()
FROM users u
WHERE s.user_id = u.id 
  AND u.email = 'D235055419@tarl.ma';

-- Eleve 162: D237037373
UPDATE students s
SET first_name = 'سيف الدين',
    last_name = 'الادريسي',
    updated_at = NOW()
FROM users u
WHERE s.user_id = u.id 
  AND u.email = 'D237037373@tarl.ma';

-- Eleve 163: D238068178
UPDATE students s
SET first_name = 'محمد',
    last_name = 'العلاوي',
    updated_at = NOW()
FROM users u
WHERE s.user_id = u.id 
  AND u.email = 'D238068178@tarl.ma';

-- Eleve 164: D211029592
UPDATE students s
SET first_name = 'الاء',
    last_name = 'زكرياء',
    updated_at = NOW()
FROM users u
WHERE s.user_id = u.id 
  AND u.email = 'D211029592@tarl.ma';

-- Eleve 165: D212029568
UPDATE students s
SET first_name = 'صفاء',
    last_name = 'تهموني',
    updated_at = NOW()
FROM users u
WHERE s.user_id = u.id 
  AND u.email = 'D212029568@tarl.ma';

-- Eleve 166: D212029569
UPDATE students s
SET first_name = 'ياسر 1',
    last_name = 'جلال',
    updated_at = NOW()
FROM users u
WHERE s.user_id = u.id 
  AND u.email = 'D212029569@tarl.ma';

-- Eleve 167: D213029570
UPDATE students s
SET first_name = 'جاسر 2',
    last_name = 'جلال',
    updated_at = NOW()
FROM users u
WHERE s.user_id = u.id 
  AND u.email = 'D213029570@tarl.ma';

-- Eleve 168: D215029588
UPDATE students s
SET first_name = 'اسراء',
    last_name = 'الادريسي',
    updated_at = NOW()
FROM users u
WHERE s.user_id = u.id 
  AND u.email = 'D215029588@tarl.ma';

-- Eleve 169: D216029576
UPDATE students s
SET first_name = 'مريم',
    last_name = 'اسوس',
    updated_at = NOW()
FROM users u
WHERE s.user_id = u.id 
  AND u.email = 'D216029576@tarl.ma';

-- Eleve 170: D216029577
UPDATE students s
SET first_name = 'محمد سلطان',
    last_name = 'نكير',
    updated_at = NOW()
FROM users u
WHERE s.user_id = u.id 
  AND u.email = 'D216029577@tarl.ma';

-- Eleve 171: D220053654
UPDATE students s
SET first_name = 'جنات',
    last_name = 'رزوقي',
    updated_at = NOW()
FROM users u
WHERE s.user_id = u.id 
  AND u.email = 'D220053654@tarl.ma';

-- Eleve 172: D220099531
UPDATE students s
SET first_name = 'محمد نور',
    last_name = 'لمراني',
    updated_at = NOW()
FROM users u
WHERE s.user_id = u.id 
  AND u.email = 'D220099531@tarl.ma';

-- Eleve 173: D221080061
UPDATE students s
SET first_name = 'نور',
    last_name = 'وكاد',
    updated_at = NOW()
FROM users u
WHERE s.user_id = u.id 
  AND u.email = 'D221080061@tarl.ma';

-- Eleve 174: D221086823
UPDATE students s
SET first_name = 'أحمد',
    last_name = 'الخلوقي',
    updated_at = NOW()
FROM users u
WHERE s.user_id = u.id 
  AND u.email = 'D221086823@tarl.ma';

-- Eleve 175: D221146178
UPDATE students s
SET first_name = 'توفيق',
    last_name = 'ياسين',
    updated_at = NOW()
FROM users u
WHERE s.user_id = u.id 
  AND u.email = 'D221146178@tarl.ma';

-- Eleve 176: D222093128
UPDATE students s
SET first_name = 'محمد رضى',
    last_name = 'المحروشي',
    updated_at = NOW()
FROM users u
WHERE s.user_id = u.id 
  AND u.email = 'D222093128@tarl.ma';

-- Eleve 177: D222164025
UPDATE students s
SET first_name = 'امير',
    last_name = 'المرابط',
    updated_at = NOW()
FROM users u
WHERE s.user_id = u.id 
  AND u.email = 'D222164025@tarl.ma';

-- Eleve 178: D223053651
UPDATE students s
SET first_name = 'زهير',
    last_name = 'مقسيم',
    updated_at = NOW()
FROM users u
WHERE s.user_id = u.id 
  AND u.email = 'D223053651@tarl.ma';

-- Eleve 179: D223099541
UPDATE students s
SET first_name = 'زياد',
    last_name = 'الدويري',
    updated_at = NOW()
FROM users u
WHERE s.user_id = u.id 
  AND u.email = 'D223099541@tarl.ma';

-- Eleve 180: D225066087
UPDATE students s
SET first_name = 'بثينة',
    last_name = 'النخاص',
    updated_at = NOW()
FROM users u
WHERE s.user_id = u.id 
  AND u.email = 'D225066087@tarl.ma';

-- Eleve 181: D225092698
UPDATE students s
SET first_name = 'سامي',
    last_name = 'بن موسى',
    updated_at = NOW()
FROM users u
WHERE s.user_id = u.id 
  AND u.email = 'D225092698@tarl.ma';

-- Eleve 182: D226086830
UPDATE students s
SET first_name = 'عمران',
    last_name = 'ايت صباح',
    updated_at = NOW()
FROM users u
WHERE s.user_id = u.id 
  AND u.email = 'D226086830@tarl.ma';

-- Eleve 183: D226093310
UPDATE students s
SET first_name = 'عمران',
    last_name = 'بولعوان',
    updated_at = NOW()
FROM users u
WHERE s.user_id = u.id 
  AND u.email = 'D226093310@tarl.ma';

-- Eleve 184: D227093154
UPDATE students s
SET first_name = 'فاطمة الزهراء',
    last_name = 'حفيظي',
    updated_at = NOW()
FROM users u
WHERE s.user_id = u.id 
  AND u.email = 'D227093154@tarl.ma';

-- Eleve 185: D227093221
UPDATE students s
SET first_name = 'سهيل',
    last_name = 'لغريب',
    updated_at = NOW()
FROM users u
WHERE s.user_id = u.id 
  AND u.email = 'D227093221@tarl.ma';

-- Eleve 186: D228053705
UPDATE students s
SET first_name = 'ريان',
    last_name = 'زكي',
    updated_at = NOW()
FROM users u
WHERE s.user_id = u.id 
  AND u.email = 'D228053705@tarl.ma';

-- Eleve 187: D229059482
UPDATE students s
SET first_name = 'اسراء',
    last_name = 'المحمدي',
    updated_at = NOW()
FROM users u
WHERE s.user_id = u.id 
  AND u.email = 'D229059482@tarl.ma';

-- Eleve 188: D229068702
UPDATE students s
SET first_name = 'يوسف',
    last_name = 'أخيل',
    updated_at = NOW()
FROM users u
WHERE s.user_id = u.id 
  AND u.email = 'D229068702@tarl.ma';

-- Eleve 189: D229118826
UPDATE students s
SET first_name = 'محمد امين',
    last_name = 'بجوان',
    updated_at = NOW()
FROM users u
WHERE s.user_id = u.id 
  AND u.email = 'D229118826@tarl.ma';

-- Eleve 190: D230032688
UPDATE students s
SET first_name = 'سارة',
    last_name = 'لفرة',
    updated_at = NOW()
FROM users u
WHERE s.user_id = u.id 
  AND u.email = 'D230032688@tarl.ma';

-- Eleve 191: D230032738
UPDATE students s
SET first_name = 'عبير',
    last_name = 'بلمير',
    updated_at = NOW()
FROM users u
WHERE s.user_id = u.id 
  AND u.email = 'D230032738@tarl.ma';

-- Eleve 192: D230037419
UPDATE students s
SET first_name = 'هبة',
    last_name = 'بنموسى',
    updated_at = NOW()
FROM users u
WHERE s.user_id = u.id 
  AND u.email = 'D230037419@tarl.ma';

-- Eleve 193: D231014437
UPDATE students s
SET first_name = 'رؤية',
    last_name = 'بيات',
    updated_at = NOW()
FROM users u
WHERE s.user_id = u.id 
  AND u.email = 'D231014437@tarl.ma';

-- Eleve 194: D231049123
UPDATE students s
SET first_name = 'فردوس',
    last_name = 'تشيري',
    updated_at = NOW()
FROM users u
WHERE s.user_id = u.id 
  AND u.email = 'D231049123@tarl.ma';

-- Eleve 195: D232032710
UPDATE students s
SET first_name = 'جاد',
    last_name = 'السوسي',
    updated_at = NOW()
FROM users u
WHERE s.user_id = u.id 
  AND u.email = 'D232032710@tarl.ma';

-- Eleve 196: D233037375
UPDATE students s
SET first_name = 'عبد الغفور',
    last_name = 'بلفقيه',
    updated_at = NOW()
FROM users u
WHERE s.user_id = u.id 
  AND u.email = 'D233037375@tarl.ma';

-- Eleve 197: D236032713
UPDATE students s
SET first_name = 'ملاك',
    last_name = 'المنصوري',
    updated_at = NOW()
FROM users u
WHERE s.user_id = u.id 
  AND u.email = 'D236032713@tarl.ma';

-- Eleve 198: D236037374
UPDATE students s
SET first_name = 'صابر',
    last_name = 'بلشهب',
    updated_at = NOW()
FROM users u
WHERE s.user_id = u.id 
  AND u.email = 'D236037374@tarl.ma';

-- Eleve 199: D236037377
UPDATE students s
SET first_name = 'حمزة',
    last_name = 'بوزيد',
    updated_at = NOW()
FROM users u
WHERE s.user_id = u.id 
  AND u.email = 'D236037377@tarl.ma';

-- Eleve 200: D238032885
UPDATE students s
SET first_name = 'سارة',
    last_name = 'ليلي',
    updated_at = NOW()
FROM users u
WHERE s.user_id = u.id 
  AND u.email = 'D238032885@tarl.ma';

-- Eleve 201: D239032693
UPDATE students s
SET first_name = 'محمد أمير',
    last_name = 'الحر',
    updated_at = NOW()
FROM users u
WHERE s.user_id = u.id 
  AND u.email = 'D239032693@tarl.ma';

-- Eleve 202: D210029553
UPDATE students s
SET first_name = 'عمران',
    last_name = 'لبصارة',
    updated_at = NOW()
FROM users u
WHERE s.user_id = u.id 
  AND u.email = 'D210029553@tarl.ma';

-- Eleve 203: D212187203
UPDATE students s
SET first_name = 'باري',
    last_name = 'احمد',
    updated_at = NOW()
FROM users u
WHERE s.user_id = u.id 
  AND u.email = 'D212187203@tarl.ma';

-- Eleve 204: D213029572
UPDATE students s
SET first_name = 'عز الدين',
    last_name = 'بومعيزة',
    updated_at = NOW()
FROM users u
WHERE s.user_id = u.id 
  AND u.email = 'D213029572@tarl.ma';

-- Eleve 205: D214029584
UPDATE students s
SET first_name = 'رياض',
    last_name = 'زوبير',
    updated_at = NOW()
FROM users u
WHERE s.user_id = u.id 
  AND u.email = 'D214029584@tarl.ma';

-- Eleve 206: D215029580
UPDATE students s
SET first_name = 'زياد',
    last_name = 'الشرقي',
    updated_at = NOW()
FROM users u
WHERE s.user_id = u.id 
  AND u.email = 'D215029580@tarl.ma';

-- Eleve 207: D219029585
UPDATE students s
SET first_name = 'وجدان',
    last_name = 'امونير',
    updated_at = NOW()
FROM users u
WHERE s.user_id = u.id 
  AND u.email = 'D219029585@tarl.ma';

-- Eleve 208: D219151314
UPDATE students s
SET first_name = 'خديجة',
    last_name = 'شرافي',
    updated_at = NOW()
FROM users u
WHERE s.user_id = u.id 
  AND u.email = 'D219151314@tarl.ma';

-- Eleve 209: D220068690
UPDATE students s
SET first_name = 'ريان',
    last_name = 'ازكغن',
    updated_at = NOW()
FROM users u
WHERE s.user_id = u.id 
  AND u.email = 'D220068690@tarl.ma';

-- Eleve 210: D220146283
UPDATE students s
SET first_name = 'جهاد',
    last_name = 'اد باعلي',
    updated_at = NOW()
FROM users u
WHERE s.user_id = u.id 
  AND u.email = 'D220146283@tarl.ma';

-- Eleve 211: D221058249
UPDATE students s
SET first_name = 'أنور',
    last_name = 'بوستى',
    updated_at = NOW()
FROM users u
WHERE s.user_id = u.id 
  AND u.email = 'D221058249@tarl.ma';

-- Eleve 212: D221066056
UPDATE students s
SET first_name = 'ندى',
    last_name = 'الخطابي',
    updated_at = NOW()
FROM users u
WHERE s.user_id = u.id 
  AND u.email = 'D221066056@tarl.ma';

-- Eleve 213: D221086832
UPDATE students s
SET first_name = 'ياسمين',
    last_name = 'لغريب',
    updated_at = NOW()
FROM users u
WHERE s.user_id = u.id 
  AND u.email = 'D221086832@tarl.ma';

-- Eleve 214: D223086835
UPDATE students s
SET first_name = 'حمزة',
    last_name = 'الهبزي',
    updated_at = NOW()
FROM users u
WHERE s.user_id = u.id 
  AND u.email = 'D223086835@tarl.ma';

-- Eleve 215: D223103597
UPDATE students s
SET first_name = 'ياسر',
    last_name = 'هنوش',
    updated_at = NOW()
FROM users u
WHERE s.user_id = u.id 
  AND u.email = 'D223103597@tarl.ma';

-- Eleve 216: D225099527
UPDATE students s
SET first_name = 'صفاء',
    last_name = 'شجرة',
    updated_at = NOW()
FROM users u
WHERE s.user_id = u.id 
  AND u.email = 'D225099527@tarl.ma';

-- Eleve 217: D225166902
UPDATE students s
SET first_name = 'حفصة',
    last_name = 'الخيلي',
    updated_at = NOW()
FROM users u
WHERE s.user_id = u.id 
  AND u.email = 'D225166902@tarl.ma';

-- Eleve 218: D226053710
UPDATE students s
SET first_name = 'زكرياء',
    last_name = 'العمراني الزريفي',
    updated_at = NOW()
FROM users u
WHERE s.user_id = u.id 
  AND u.email = 'D226053710@tarl.ma';

-- Eleve 219: D227099517
UPDATE students s
SET first_name = 'ريان',
    last_name = 'مليكي',
    updated_at = NOW()
FROM users u
WHERE s.user_id = u.id 
  AND u.email = 'D227099517@tarl.ma';

-- Eleve 220: D227099518
UPDATE students s
SET first_name = 'أميمة',
    last_name = 'الخلفاوي',
    updated_at = NOW()
FROM users u
WHERE s.user_id = u.id 
  AND u.email = 'D227099518@tarl.ma';

-- Eleve 221: D228053709
UPDATE students s
SET first_name = 'صفوان',
    last_name = 'مصباح',
    updated_at = NOW()
FROM users u
WHERE s.user_id = u.id 
  AND u.email = 'D228053709@tarl.ma';

-- Eleve 222: D229093318
UPDATE students s
SET first_name = 'جيهان',
    last_name = 'علوي',
    updated_at = NOW()
FROM users u
WHERE s.user_id = u.id 
  AND u.email = 'D229093318@tarl.ma';

-- Eleve 223: D230037418
UPDATE students s
SET first_name = 'نسيم',
    last_name = 'بولوزة',
    updated_at = NOW()
FROM users u
WHERE s.user_id = u.id 
  AND u.email = 'D230037418@tarl.ma';

-- Eleve 224: D230081809
UPDATE students s
SET first_name = 'يحيى',
    last_name = 'رياني',
    updated_at = NOW()
FROM users u
WHERE s.user_id = u.id 
  AND u.email = 'D230081809@tarl.ma';

-- Eleve 225: D232032715
UPDATE students s
SET first_name = 'حليمة',
    last_name = 'مول الكعبة',
    updated_at = NOW()
FROM users u
WHERE s.user_id = u.id 
  AND u.email = 'D232032715@tarl.ma';

-- Eleve 226: D232037417
UPDATE students s
SET first_name = 'جنى',
    last_name = 'كيتارة',
    updated_at = NOW()
FROM users u
WHERE s.user_id = u.id 
  AND u.email = 'D232037417@tarl.ma';

-- Eleve 227: D232052730
UPDATE students s
SET first_name = 'هبة',
    last_name = 'بوحمامة',
    updated_at = NOW()
FROM users u
WHERE s.user_id = u.id 
  AND u.email = 'D232052730@tarl.ma';

-- Eleve 228: D233037378
UPDATE students s
SET first_name = 'ريان',
    last_name = 'الادريسي',
    updated_at = NOW()
FROM users u
WHERE s.user_id = u.id 
  AND u.email = 'D233037378@tarl.ma';

-- Eleve 229: D233068323
UPDATE students s
SET first_name = 'حمزة',
    last_name = 'الدرقاوي',
    updated_at = NOW()
FROM users u
WHERE s.user_id = u.id 
  AND u.email = 'D233068323@tarl.ma';

-- Eleve 230: D235032892
UPDATE students s
SET first_name = 'آسية',
    last_name = 'دحو',
    updated_at = NOW()
FROM users u
WHERE s.user_id = u.id 
  AND u.email = 'D235032892@tarl.ma';

-- Eleve 231: D235037371
UPDATE students s
SET first_name = 'أنس',
    last_name = 'زريق',
    updated_at = NOW()
FROM users u
WHERE s.user_id = u.id 
  AND u.email = 'D235037371@tarl.ma';

-- Eleve 232: D235037414
UPDATE students s
SET first_name = 'هبة',
    last_name = 'الداكري',
    updated_at = NOW()
FROM users u
WHERE s.user_id = u.id 
  AND u.email = 'D235037414@tarl.ma';

-- Eleve 233: D237037380
UPDATE students s
SET first_name = 'سيف الدين',
    last_name = 'بنعمار',
    updated_at = NOW()
FROM users u
WHERE s.user_id = u.id 
  AND u.email = 'D237037380@tarl.ma';

-- Eleve 234: D237052718
UPDATE students s
SET first_name = 'جنات',
    last_name = 'شكير',
    updated_at = NOW()
FROM users u
WHERE s.user_id = u.id 
  AND u.email = 'D237052718@tarl.ma';

-- Eleve 235: D239047617
UPDATE students s
SET first_name = 'زياد',
    last_name = 'بوشبيكات',
    updated_at = NOW()
FROM users u
WHERE s.user_id = u.id 
  AND u.email = 'D239047617@tarl.ma';

-- Eleve 236: D211029566
UPDATE students s
SET first_name = 'نزار',
    last_name = 'اليديني',
    updated_at = NOW()
FROM users u
WHERE s.user_id = u.id 
  AND u.email = 'D211029566@tarl.ma';

-- Eleve 237: D211029567
UPDATE students s
SET first_name = 'سلمى',
    last_name = 'الثقفي',
    updated_at = NOW()
FROM users u
WHERE s.user_id = u.id 
  AND u.email = 'D211029567@tarl.ma';

-- Eleve 238: D211176365
UPDATE students s
SET first_name = 'خولة',
    last_name = 'المسعودي',
    updated_at = NOW()
FROM users u
WHERE s.user_id = u.id 
  AND u.email = 'D211176365@tarl.ma';

-- Eleve 239: D213029556
UPDATE students s
SET first_name = 'اسراء',
    last_name = 'سليم',
    updated_at = NOW()
FROM users u
WHERE s.user_id = u.id 
  AND u.email = 'D213029556@tarl.ma';

-- Eleve 240: D213176366
UPDATE students s
SET first_name = 'خليل',
    last_name = 'المسعودي',
    updated_at = NOW()
FROM users u
WHERE s.user_id = u.id 
  AND u.email = 'D213176366@tarl.ma';

-- Eleve 241: D214029583
UPDATE students s
SET first_name = 'بيان',
    last_name = 'الهوس',
    updated_at = NOW()
FROM users u
WHERE s.user_id = u.id 
  AND u.email = 'D214029583@tarl.ma';

-- Eleve 242: D215029558
UPDATE students s
SET first_name = 'رميساء',
    last_name = 'بنماسي',
    updated_at = NOW()
FROM users u
WHERE s.user_id = u.id 
  AND u.email = 'D215029558@tarl.ma';

-- Eleve 243: D215193511
UPDATE students s
SET first_name = 'يوسف',
    last_name = 'اخماس',
    updated_at = NOW()
FROM users u
WHERE s.user_id = u.id 
  AND u.email = 'D215193511@tarl.ma';

-- Eleve 244: D220160796
UPDATE students s
SET first_name = 'عمران',
    last_name = 'بلحرشة',
    updated_at = NOW()
FROM users u
WHERE s.user_id = u.id 
  AND u.email = 'D220160796@tarl.ma';

-- Eleve 245: D221053707
UPDATE students s
SET first_name = 'محمد ريان',
    last_name = 'قاسي',
    updated_at = NOW()
FROM users u
WHERE s.user_id = u.id 
  AND u.email = 'D221053707@tarl.ma';

-- Eleve 246: D221066063
UPDATE students s
SET first_name = 'ملاك',
    last_name = 'الرواني القصاوي',
    updated_at = NOW()
FROM users u
WHERE s.user_id = u.id 
  AND u.email = 'D221066063@tarl.ma';

-- Eleve 247: D222053706
UPDATE students s
SET first_name = 'عمران',
    last_name = 'ارويبي',
    updated_at = NOW()
FROM users u
WHERE s.user_id = u.id 
  AND u.email = 'D222053706@tarl.ma';

-- Eleve 248: D223066078
UPDATE students s
SET first_name = 'زياد',
    last_name = 'ناصر',
    updated_at = NOW()
FROM users u
WHERE s.user_id = u.id 
  AND u.email = 'D223066078@tarl.ma';

-- Eleve 249: D223093157
UPDATE students s
SET first_name = 'أيمن',
    last_name = 'أيت مسعود',
    updated_at = NOW()
FROM users u
WHERE s.user_id = u.id 
  AND u.email = 'D223093157@tarl.ma';

-- Eleve 250: D223163992
UPDATE students s
SET first_name = 'رميساء',
    last_name = 'امنزو',
    updated_at = NOW()
FROM users u
WHERE s.user_id = u.id 
  AND u.email = 'D223163992@tarl.ma';

-- Eleve 251: D224066068
UPDATE students s
SET first_name = 'مريم',
    last_name = 'العلواني',
    updated_at = NOW()
FROM users u
WHERE s.user_id = u.id 
  AND u.email = 'D224066068@tarl.ma';

-- Eleve 252: D224148714
UPDATE students s
SET first_name = 'ابراهيم',
    last_name = 'ناير',
    updated_at = NOW()
FROM users u
WHERE s.user_id = u.id 
  AND u.email = 'D224148714@tarl.ma';

-- Eleve 253: D231032677
UPDATE students s
SET first_name = 'محمد أمين',
    last_name = 'ايت بيهي',
    updated_at = NOW()
FROM users u
WHERE s.user_id = u.id 
  AND u.email = 'D231032677@tarl.ma';

-- Eleve 254: D232032725
UPDATE students s
SET first_name = 'جنات',
    last_name = 'ديدي',
    updated_at = NOW()
FROM users u
WHERE s.user_id = u.id 
  AND u.email = 'D232032725@tarl.ma';

-- Eleve 255: D232032744
UPDATE students s
SET first_name = 'مجدي ابراهيم',
    last_name = 'فاطمة محمد',
    updated_at = NOW()
FROM users u
WHERE s.user_id = u.id 
  AND u.email = 'D232032744@tarl.ma';

-- Eleve 256: D232032747
UPDATE students s
SET first_name = 'نور الهدى',
    last_name = 'بوحبة',
    updated_at = NOW()
FROM users u
WHERE s.user_id = u.id 
  AND u.email = 'D232032747@tarl.ma';

-- Eleve 257: D232068457
UPDATE students s
SET first_name = 'سليم',
    last_name = 'البقالي',
    updated_at = NOW()
FROM users u
WHERE s.user_id = u.id 
  AND u.email = 'D232068457@tarl.ma';

-- Eleve 258: D233034450
UPDATE students s
SET first_name = 'رانية',
    last_name = 'الحصاني',
    updated_at = NOW()
FROM users u
WHERE s.user_id = u.id 
  AND u.email = 'D233034450@tarl.ma';

-- Eleve 259: D233037412
UPDATE students s
SET first_name = 'وجدان',
    last_name = 'اميدة',
    updated_at = NOW()
FROM users u
WHERE s.user_id = u.id 
  AND u.email = 'D233037412@tarl.ma';

-- Eleve 260: D234049053
UPDATE students s
SET first_name = 'منصف',
    last_name = 'زياد',
    updated_at = NOW()
FROM users u
WHERE s.user_id = u.id 
  AND u.email = 'D234049053@tarl.ma';

-- Eleve 261: D235032690
UPDATE students s
SET first_name = 'وسيم',
    last_name = 'اغزيزل',
    updated_at = NOW()
FROM users u
WHERE s.user_id = u.id 
  AND u.email = 'D235032690@tarl.ma';

-- Eleve 262: D236022742
UPDATE students s
SET first_name = 'ريان',
    last_name = 'بنج',
    updated_at = NOW()
FROM users u
WHERE s.user_id = u.id 
  AND u.email = 'D236022742@tarl.ma';

-- Eleve 263: D236037422
UPDATE students s
SET first_name = 'محمد ريان',
    last_name = 'التازي',
    updated_at = NOW()
FROM users u
WHERE s.user_id = u.id 
  AND u.email = 'D236037422@tarl.ma';

-- Eleve 264: D237042997
UPDATE students s
SET first_name = 'مروى',
    last_name = 'دخيس',
    updated_at = NOW()
FROM users u
WHERE s.user_id = u.id 
  AND u.email = 'D237042997@tarl.ma';

-- Eleve 265: D238032684
UPDATE students s
SET first_name = 'إخلاص',
    last_name = 'المسعودي',
    updated_at = NOW()
FROM users u
WHERE s.user_id = u.id 
  AND u.email = 'D238032684@tarl.ma';

-- Eleve 266: D238032893
UPDATE students s
SET first_name = 'إسراء',
    last_name = 'بلحاج',
    updated_at = NOW()
FROM users u
WHERE s.user_id = u.id 
  AND u.email = 'D238032893@tarl.ma';

-- Eleve 267: D238037420
UPDATE students s
SET first_name = 'فردوس',
    last_name = 'الخالدي',
    updated_at = NOW()
FROM users u
WHERE s.user_id = u.id 
  AND u.email = 'D238037420@tarl.ma';

-- Eleve 268: D238092420
UPDATE students s
SET first_name = 'عبد الرحمان',
    last_name = 'شاكر الله',
    updated_at = NOW()
FROM users u
WHERE s.user_id = u.id 
  AND u.email = 'D238092420@tarl.ma';

-- Eleve 269: D239032707
UPDATE students s
SET first_name = 'أمنية',
    last_name = 'لغريب',
    updated_at = NOW()
FROM users u
WHERE s.user_id = u.id 
  AND u.email = 'D239032707@tarl.ma';

-- Eleve 270: D239037421
UPDATE students s
SET first_name = 'يحيى',
    last_name = 'الصبير',
    updated_at = NOW()
FROM users u
WHERE s.user_id = u.id 
  AND u.email = 'D239037421@tarl.ma';

-- Eleve 271: D239052726
UPDATE students s
SET first_name = 'يوسف',
    last_name = 'بنحيمود',
    updated_at = NOW()
FROM users u
WHERE s.user_id = u.id 
  AND u.email = 'D239052726@tarl.ma';

-- Eleve 272: D200090575
UPDATE students s
SET first_name = 'عائشة',
    last_name = 'اوالجيلالي',
    updated_at = NOW()
FROM users u
WHERE s.user_id = u.id 
  AND u.email = 'D200090575@tarl.ma';

-- Eleve 273: D202133361
UPDATE students s
SET first_name = 'إيمان',
    last_name = 'وقاس',
    updated_at = NOW()
FROM users u
WHERE s.user_id = u.id 
  AND u.email = 'D202133361@tarl.ma';

-- Eleve 274: D204133357
UPDATE students s
SET first_name = 'آية',
    last_name = 'بوعزاوي',
    updated_at = NOW()
FROM users u
WHERE s.user_id = u.id 
  AND u.email = 'D204133357@tarl.ma';

-- Eleve 275: D205116735
UPDATE students s
SET first_name = 'ريان',
    last_name = 'امستيف',
    updated_at = NOW()
FROM users u
WHERE s.user_id = u.id 
  AND u.email = 'D205116735@tarl.ma';

-- Eleve 276: D205116738
UPDATE students s
SET first_name = 'نزار',
    last_name = 'العمراني',
    updated_at = NOW()
FROM users u
WHERE s.user_id = u.id 
  AND u.email = 'D205116738@tarl.ma';

-- Eleve 277: D207041123
UPDATE students s
SET first_name = 'مروة',
    last_name = 'الكراوي',
    updated_at = NOW()
FROM users u
WHERE s.user_id = u.id 
  AND u.email = 'D207041123@tarl.ma';

-- Eleve 278: D207041125
UPDATE students s
SET first_name = 'سلمى',
    last_name = 'مسكين',
    updated_at = NOW()
FROM users u
WHERE s.user_id = u.id 
  AND u.email = 'D207041125@tarl.ma';

-- Eleve 279: D207041126
UPDATE students s
SET first_name = 'محمد',
    last_name = 'السباعي',
    updated_at = NOW()
FROM users u
WHERE s.user_id = u.id 
  AND u.email = 'D207041126@tarl.ma';

-- Eleve 280: D207041127
UPDATE students s
SET first_name = 'زينب',
    last_name = 'السباعي',
    updated_at = NOW()
FROM users u
WHERE s.user_id = u.id 
  AND u.email = 'D207041127@tarl.ma';

-- Eleve 281: D207041129
UPDATE students s
SET first_name = 'آدم',
    last_name = 'بوقرطاشة',
    updated_at = NOW()
FROM users u
WHERE s.user_id = u.id 
  AND u.email = 'D207041129@tarl.ma';

-- Eleve 282: D208158831
UPDATE students s
SET first_name = 'أنس',
    last_name = 'لغريب',
    updated_at = NOW()
FROM users u
WHERE s.user_id = u.id 
  AND u.email = 'D208158831@tarl.ma';

-- Eleve 283: D209116704
UPDATE students s
SET first_name = 'عبد الرحمان',
    last_name = 'لعزيز',
    updated_at = NOW()
FROM users u
WHERE s.user_id = u.id 
  AND u.email = 'D209116704@tarl.ma';

-- Eleve 284: D209116728
UPDATE students s
SET first_name = 'مهدي',
    last_name = 'ايت تاجر',
    updated_at = NOW()
FROM users u
WHERE s.user_id = u.id 
  AND u.email = 'D209116728@tarl.ma';

-- Eleve 285: D210029587
UPDATE students s
SET first_name = 'هبة',
    last_name = 'شوقي',
    updated_at = NOW()
FROM users u
WHERE s.user_id = u.id 
  AND u.email = 'D210029587@tarl.ma';

-- Eleve 286: D220038477
UPDATE students s
SET first_name = 'سلطانة',
    last_name = 'مريغنية',
    updated_at = NOW()
FROM users u
WHERE s.user_id = u.id 
  AND u.email = 'D220038477@tarl.ma';

-- Eleve 287: D221019043
UPDATE students s
SET first_name = 'صهيب',
    last_name = 'الضو',
    updated_at = NOW()
FROM users u
WHERE s.user_id = u.id 
  AND u.email = 'D221019043@tarl.ma';

-- Eleve 288: D221038474
UPDATE students s
SET first_name = 'اخلاص',
    last_name = 'الهيلالي',
    updated_at = NOW()
FROM users u
WHERE s.user_id = u.id 
  AND u.email = 'D221038474@tarl.ma';

-- Eleve 289: D221038508
UPDATE students s
SET first_name = 'محمد أمين',
    last_name = 'أيت عمر',
    updated_at = NOW()
FROM users u
WHERE s.user_id = u.id 
  AND u.email = 'D221038508@tarl.ma';

-- Eleve 290: D221071750
UPDATE students s
SET first_name = 'هاجر',
    last_name = 'بعيزة',
    updated_at = NOW()
FROM users u
WHERE s.user_id = u.id 
  AND u.email = 'D221071750@tarl.ma';

-- Eleve 291: D222036182
UPDATE students s
SET first_name = 'سارة',
    last_name = 'بيروك',
    updated_at = NOW()
FROM users u
WHERE s.user_id = u.id 
  AND u.email = 'D222036182@tarl.ma';

-- Eleve 292: D223027265
UPDATE students s
SET first_name = 'وليد',
    last_name = 'بيهي',
    updated_at = NOW()
FROM users u
WHERE s.user_id = u.id 
  AND u.email = 'D223027265@tarl.ma';

-- Eleve 293: D223037957
UPDATE students s
SET first_name = 'لقمان',
    last_name = 'خالص',
    updated_at = NOW()
FROM users u
WHERE s.user_id = u.id 
  AND u.email = 'D223037957@tarl.ma';

-- Eleve 294: D223039592
UPDATE students s
SET first_name = 'محمد كمال',
    last_name = 'هيباني',
    updated_at = NOW()
FROM users u
WHERE s.user_id = u.id 
  AND u.email = 'D223039592@tarl.ma';

-- Eleve 295: D223074571
UPDATE students s
SET first_name = 'ابراهيم',
    last_name = 'التركي',
    updated_at = NOW()
FROM users u
WHERE s.user_id = u.id 
  AND u.email = 'D223074571@tarl.ma';

-- Eleve 296: D224063289
UPDATE students s
SET first_name = 'آلاء',
    last_name = 'ناصر',
    updated_at = NOW()
FROM users u
WHERE s.user_id = u.id 
  AND u.email = 'D224063289@tarl.ma';

-- Eleve 297: D225037700
UPDATE students s
SET first_name = 'وئام',
    last_name = 'الغفوري',
    updated_at = NOW()
FROM users u
WHERE s.user_id = u.id 
  AND u.email = 'D225037700@tarl.ma';

-- Eleve 298: D225037939
UPDATE students s
SET first_name = 'زينب',
    last_name = 'الحلحولي',
    updated_at = NOW()
FROM users u
WHERE s.user_id = u.id 
  AND u.email = 'D225037939@tarl.ma';

-- Eleve 299: D225038526
UPDATE students s
SET first_name = 'إياد',
    last_name = 'العقرب',
    updated_at = NOW()
FROM users u
WHERE s.user_id = u.id 
  AND u.email = 'D225038526@tarl.ma';

-- Eleve 300: D225043061
UPDATE students s
SET first_name = 'محمد أمين',
    last_name = 'السعداني',
    updated_at = NOW()
FROM users u
WHERE s.user_id = u.id 
  AND u.email = 'D225043061@tarl.ma';

-- Eleve 301: D226027267
UPDATE students s
SET first_name = 'أحمد',
    last_name = 'الغزوي',
    updated_at = NOW()
FROM users u
WHERE s.user_id = u.id 
  AND u.email = 'D226027267@tarl.ma';

-- Eleve 302: D226038523
UPDATE students s
SET first_name = 'نعمة',
    last_name = 'عواد',
    updated_at = NOW()
FROM users u
WHERE s.user_id = u.id 
  AND u.email = 'D226038523@tarl.ma';

-- Eleve 303: D226074269
UPDATE students s
SET first_name = 'يونس',
    last_name = 'الغالي',
    updated_at = NOW()
FROM users u
WHERE s.user_id = u.id 
  AND u.email = 'D226074269@tarl.ma';

-- Eleve 304: D227027263
UPDATE students s
SET first_name = 'يونس',
    last_name = 'لغريب',
    updated_at = NOW()
FROM users u
WHERE s.user_id = u.id 
  AND u.email = 'D227027263@tarl.ma';

-- Eleve 305: D228037943
UPDATE students s
SET first_name = 'آية',
    last_name = 'الهينوني',
    updated_at = NOW()
FROM users u
WHERE s.user_id = u.id 
  AND u.email = 'D228037943@tarl.ma';

-- Eleve 306: D228038480
UPDATE students s
SET first_name = 'محمد ريان',
    last_name = 'المغاري',
    updated_at = NOW()
FROM users u
WHERE s.user_id = u.id 
  AND u.email = 'D228038480@tarl.ma';

-- Eleve 307: D228043062
UPDATE students s
SET first_name = 'رضى',
    last_name = 'الخياطي',
    updated_at = NOW()
FROM users u
WHERE s.user_id = u.id 
  AND u.email = 'D228043062@tarl.ma';

-- Eleve 308: D229038498
UPDATE students s
SET first_name = 'سهام',
    last_name = 'اوحيدة',
    updated_at = NOW()
FROM users u
WHERE s.user_id = u.id 
  AND u.email = 'D229038498@tarl.ma';

-- Eleve 309: D199089298
UPDATE students s
SET first_name = 'يوسف',
    last_name = 'العساسي',
    updated_at = NOW()
FROM users u
WHERE s.user_id = u.id 
  AND u.email = 'D199089298@tarl.ma';

-- Eleve 310: D200142548
UPDATE students s
SET first_name = 'ليلى',
    last_name = 'أسي',
    updated_at = NOW()
FROM users u
WHERE s.user_id = u.id 
  AND u.email = 'D200142548@tarl.ma';

-- Eleve 311: D200158524
UPDATE students s
SET first_name = 'ياسمين',
    last_name = 'أسرور',
    updated_at = NOW()
FROM users u
WHERE s.user_id = u.id 
  AND u.email = 'D200158524@tarl.ma';

-- Eleve 312: D203062420
UPDATE students s
SET first_name = 'عمران',
    last_name = 'اغريب',
    updated_at = NOW()
FROM users u
WHERE s.user_id = u.id 
  AND u.email = 'D203062420@tarl.ma';

-- Eleve 313: D203116687
UPDATE students s
SET first_name = 'آية',
    last_name = 'أنتوف',
    updated_at = NOW()
FROM users u
WHERE s.user_id = u.id 
  AND u.email = 'D203116687@tarl.ma';

-- Eleve 314: D205062532
UPDATE students s
SET first_name = 'اية',
    last_name = 'افريطس',
    updated_at = NOW()
FROM users u
WHERE s.user_id = u.id 
  AND u.email = 'D205062532@tarl.ma';

-- Eleve 315: D207041118
UPDATE students s
SET first_name = 'وليد',
    last_name = 'عين الناس',
    updated_at = NOW()
FROM users u
WHERE s.user_id = u.id 
  AND u.email = 'D207041118@tarl.ma';

-- Eleve 316: D207041119
UPDATE students s
SET first_name = 'نور الهدى',
    last_name = 'الحمدوشي',
    updated_at = NOW()
FROM users u
WHERE s.user_id = u.id 
  AND u.email = 'D207041119@tarl.ma';

-- Eleve 317: D210173504
UPDATE students s
SET first_name = 'مصعب',
    last_name = 'الهوس',
    updated_at = NOW()
FROM users u
WHERE s.user_id = u.id 
  AND u.email = 'D210173504@tarl.ma';

-- Eleve 318: D211093883
UPDATE students s
SET first_name = 'زينب',
    last_name = 'مزيان',
    updated_at = NOW()
FROM users u
WHERE s.user_id = u.id 
  AND u.email = 'D211093883@tarl.ma';

-- Eleve 319: D212161864
UPDATE students s
SET first_name = 'مروة',
    last_name = 'مطاط',
    updated_at = NOW()
FROM users u
WHERE s.user_id = u.id 
  AND u.email = 'D212161864@tarl.ma';

-- Eleve 320: D213002286
UPDATE students s
SET first_name = 'فردوس',
    last_name = 'الخمسي',
    updated_at = NOW()
FROM users u
WHERE s.user_id = u.id 
  AND u.email = 'D213002286@tarl.ma';

-- Eleve 321: D213105261
UPDATE students s
SET first_name = 'صفوان',
    last_name = 'بوكيلي',
    updated_at = NOW()
FROM users u
WHERE s.user_id = u.id 
  AND u.email = 'D213105261@tarl.ma';

-- Eleve 322: D214002653
UPDATE students s
SET first_name = 'حفصة',
    last_name = 'بيباوي',
    updated_at = NOW()
FROM users u
WHERE s.user_id = u.id 
  AND u.email = 'D214002653@tarl.ma';

-- Eleve 323: D214010480
UPDATE students s
SET first_name = 'آدم',
    last_name = 'ݣادي',
    updated_at = NOW()
FROM users u
WHERE s.user_id = u.id 
  AND u.email = 'D214010480@tarl.ma';

-- Eleve 324: D214054866
UPDATE students s
SET first_name = 'عمران',
    last_name = 'لشهب',
    updated_at = NOW()
FROM users u
WHERE s.user_id = u.id 
  AND u.email = 'D214054866@tarl.ma';

-- Eleve 325: D215165494
UPDATE students s
SET first_name = 'ابراهيم',
    last_name = 'دهبي',
    updated_at = NOW()
FROM users u
WHERE s.user_id = u.id 
  AND u.email = 'D215165494@tarl.ma';

-- Eleve 326: D216015274
UPDATE students s
SET first_name = 'سعد',
    last_name = 'عراض',
    updated_at = NOW()
FROM users u
WHERE s.user_id = u.id 
  AND u.email = 'D216015274@tarl.ma';

-- Eleve 327: D216144076
UPDATE students s
SET first_name = 'فاطمة الزهراء',
    last_name = 'هشامي',
    updated_at = NOW()
FROM users u
WHERE s.user_id = u.id 
  AND u.email = 'D216144076@tarl.ma';

-- Eleve 328: D217015278
UPDATE students s
SET first_name = 'عمران',
    last_name = 'فتال',
    updated_at = NOW()
FROM users u
WHERE s.user_id = u.id 
  AND u.email = 'D217015278@tarl.ma';

-- Eleve 329: D217029582
UPDATE students s
SET first_name = 'إيهاب',
    last_name = 'لفليسات',
    updated_at = NOW()
FROM users u
WHERE s.user_id = u.id 
  AND u.email = 'D217029582@tarl.ma';

-- Eleve 330: D220037959
UPDATE students s
SET first_name = 'رميساء',
    last_name = 'الغزيزل',
    updated_at = NOW()
FROM users u
WHERE s.user_id = u.id 
  AND u.email = 'D220037959@tarl.ma';

-- Eleve 331: D221011499
UPDATE students s
SET first_name = 'هاجر',
    last_name = 'الحماوي',
    updated_at = NOW()
FROM users u
WHERE s.user_id = u.id 
  AND u.email = 'D221011499@tarl.ma';

-- Eleve 332: D222071751
UPDATE students s
SET first_name = 'مريم',
    last_name = 'شوقي',
    updated_at = NOW()
FROM users u
WHERE s.user_id = u.id 
  AND u.email = 'D222071751@tarl.ma';

-- Eleve 333: D224006207
UPDATE students s
SET first_name = 'زياد',
    last_name = 'احديدو',
    updated_at = NOW()
FROM users u
WHERE s.user_id = u.id 
  AND u.email = 'D224006207@tarl.ma';

-- Eleve 334: D224039620
UPDATE students s
SET first_name = 'عائشة',
    last_name = 'قرسي',
    updated_at = NOW()
FROM users u
WHERE s.user_id = u.id 
  AND u.email = 'D224039620@tarl.ma';

-- Eleve 335: D224039624
UPDATE students s
SET first_name = 'نعمة',
    last_name = 'حدادة',
    updated_at = NOW()
FROM users u
WHERE s.user_id = u.id 
  AND u.email = 'D224039624@tarl.ma';

-- Eleve 336: D226039610
UPDATE students s
SET first_name = 'سعد',
    last_name = 'ايدر',
    updated_at = NOW()
FROM users u
WHERE s.user_id = u.id 
  AND u.email = 'D226039610@tarl.ma';

-- Eleve 337: D226097253
UPDATE students s
SET first_name = 'عمران',
    last_name = 'خطابي',
    updated_at = NOW()
FROM users u
WHERE s.user_id = u.id 
  AND u.email = 'D226097253@tarl.ma';

-- Eleve 338: D227037953
UPDATE students s
SET first_name = 'ملاك',
    last_name = 'بولحساس',
    updated_at = NOW()
FROM users u
WHERE s.user_id = u.id 
  AND u.email = 'D227037953@tarl.ma';

-- Eleve 339: D227037955
UPDATE students s
SET first_name = 'اسراء',
    last_name = 'أيت احي',
    updated_at = NOW()
FROM users u
WHERE s.user_id = u.id 
  AND u.email = 'D227037955@tarl.ma';

-- Eleve 340: D227037958
UPDATE students s
SET first_name = 'جنات',
    last_name = 'ادريسي',
    updated_at = NOW()
FROM users u
WHERE s.user_id = u.id 
  AND u.email = 'D227037958@tarl.ma';

-- Eleve 341: D228038527
UPDATE students s
SET first_name = 'آدم',
    last_name = 'الغازي',
    updated_at = NOW()
FROM users u
WHERE s.user_id = u.id 
  AND u.email = 'D228038527@tarl.ma';

-- Eleve 342: D228039590
UPDATE students s
SET first_name = 'هدى',
    last_name = 'ادريسي',
    updated_at = NOW()
FROM users u
WHERE s.user_id = u.id 
  AND u.email = 'D228039590@tarl.ma';

-- Eleve 343: D228068286
UPDATE students s
SET first_name = 'مروة',
    last_name = 'العمراني',
    updated_at = NOW()
FROM users u
WHERE s.user_id = u.id 
  AND u.email = 'D228068286@tarl.ma';

-- Eleve 344: D229012379
UPDATE students s
SET first_name = 'الياس',
    last_name = 'ابلحاج',
    updated_at = NOW()
FROM users u
WHERE s.user_id = u.id 
  AND u.email = 'D229012379@tarl.ma';

-- Eleve 345: D229039599
UPDATE students s
SET first_name = 'أميرة',
    last_name = 'العيادي',
    updated_at = NOW()
FROM users u
WHERE s.user_id = u.id 
  AND u.email = 'D229039599@tarl.ma';

-- Eleve 346: D202122665
UPDATE students s
SET first_name = 'وصال',
    last_name = 'السباعي',
    updated_at = NOW()
FROM users u
WHERE s.user_id = u.id 
  AND u.email = 'D202122665@tarl.ma';

-- Eleve 347: D203109069
UPDATE students s
SET first_name = 'فاطمة الزهراء',
    last_name = 'اكبري',
    updated_at = NOW()
FROM users u
WHERE s.user_id = u.id 
  AND u.email = 'D203109069@tarl.ma';

-- Eleve 348: D206142839
UPDATE students s
SET first_name = 'باكا',
    last_name = 'مريم',
    updated_at = NOW()
FROM users u
WHERE s.user_id = u.id 
  AND u.email = 'D206142839@tarl.ma';

-- Eleve 349: D207043170
UPDATE students s
SET first_name = 'ابتسام',
    last_name = 'الحوساني',
    updated_at = NOW()
FROM users u
WHERE s.user_id = u.id 
  AND u.email = 'D207043170@tarl.ma';

-- Eleve 350: D207079576
UPDATE students s
SET first_name = 'جهاد',
    last_name = 'الكراوي',
    updated_at = NOW()
FROM users u
WHERE s.user_id = u.id 
  AND u.email = 'D207079576@tarl.ma';

-- Eleve 351: D207124862
UPDATE students s
SET first_name = 'جنات',
    last_name = 'المسعودي',
    updated_at = NOW()
FROM users u
WHERE s.user_id = u.id 
  AND u.email = 'D207124862@tarl.ma';

-- Eleve 352: D207151922
UPDATE students s
SET first_name = 'إسراء',
    last_name = 'دحو',
    updated_at = NOW()
FROM users u
WHERE s.user_id = u.id 
  AND u.email = 'D207151922@tarl.ma';

-- Eleve 353: D208042899
UPDATE students s
SET first_name = 'هدى',
    last_name = 'بولسواق',
    updated_at = NOW()
FROM users u
WHERE s.user_id = u.id 
  AND u.email = 'D208042899@tarl.ma';

-- Eleve 354: D208062655
UPDATE students s
SET first_name = 'ريم (توأم 1)',
    last_name = 'المقصبي',
    updated_at = NOW()
FROM users u
WHERE s.user_id = u.id 
  AND u.email = 'D208062655@tarl.ma';

-- Eleve 355: D208139377
UPDATE students s
SET first_name = 'صفاء',
    last_name = 'لعيون',
    updated_at = NOW()
FROM users u
WHERE s.user_id = u.id 
  AND u.email = 'D208139377@tarl.ma';

-- Eleve 356: D208150256
UPDATE students s
SET first_name = 'محمد',
    last_name = 'العيطاري',
    updated_at = NOW()
FROM users u
WHERE s.user_id = u.id 
  AND u.email = 'D208150256@tarl.ma';

-- Eleve 357: D209062656
UPDATE students s
SET first_name = 'رانيا (توأم 2)',
    last_name = 'المقصبي',
    updated_at = NOW()
FROM users u
WHERE s.user_id = u.id 
  AND u.email = 'D209062656@tarl.ma';

-- Eleve 358: D209115238
UPDATE students s
SET first_name = 'هاجر',
    last_name = 'نجمي',
    updated_at = NOW()
FROM users u
WHERE s.user_id = u.id 
  AND u.email = 'D209115238@tarl.ma';

-- Eleve 359: D212075094
UPDATE students s
SET first_name = 'لقمان',
    last_name = 'بنجواد',
    updated_at = NOW()
FROM users u
WHERE s.user_id = u.id 
  AND u.email = 'D212075094@tarl.ma';

-- Eleve 360: D215104533
UPDATE students s
SET first_name = 'اسماء',
    last_name = 'النوري',
    updated_at = NOW()
FROM users u
WHERE s.user_id = u.id 
  AND u.email = 'D215104533@tarl.ma';

-- Eleve 361: D215144102
UPDATE students s
SET first_name = 'ياسمين',
    last_name = 'ند بلقاسم',
    updated_at = NOW()
FROM users u
WHERE s.user_id = u.id 
  AND u.email = 'D215144102@tarl.ma';

-- Eleve 362: D217061189
UPDATE students s
SET first_name = 'إيناس',
    last_name = 'الخلوقي',
    updated_at = NOW()
FROM users u
WHERE s.user_id = u.id 
  AND u.email = 'D217061189@tarl.ma';

-- Eleve 363: D220039609
UPDATE students s
SET first_name = 'هاجر',
    last_name = 'مليح',
    updated_at = NOW()
FROM users u
WHERE s.user_id = u.id 
  AND u.email = 'D220039609@tarl.ma';

-- Eleve 364: D220071732
UPDATE students s
SET first_name = 'إسراء',
    last_name = 'الجديوي',
    updated_at = NOW()
FROM users u
WHERE s.user_id = u.id 
  AND u.email = 'D220071732@tarl.ma';

-- Eleve 365: D221024187
UPDATE students s
SET first_name = 'جهاد',
    last_name = 'الردادي',
    updated_at = NOW()
FROM users u
WHERE s.user_id = u.id 
  AND u.email = 'D221024187@tarl.ma';

-- Eleve 366: D221037951
UPDATE students s
SET first_name = 'زيد',
    last_name = 'العويج',
    updated_at = NOW()
FROM users u
WHERE s.user_id = u.id 
  AND u.email = 'D221037951@tarl.ma';

-- Eleve 367: D221043064
UPDATE students s
SET first_name = 'مهدي',
    last_name = 'بوملال',
    updated_at = NOW()
FROM users u
WHERE s.user_id = u.id 
  AND u.email = 'D221043064@tarl.ma';

-- Eleve 368: D222021010
UPDATE students s
SET first_name = 'علاء الدين',
    last_name = 'خادير',
    updated_at = NOW()
FROM users u
WHERE s.user_id = u.id 
  AND u.email = 'D222021010@tarl.ma';

-- Eleve 369: D222037941
UPDATE students s
SET first_name = 'أنس',
    last_name = 'مكيليبة',
    updated_at = NOW()
FROM users u
WHERE s.user_id = u.id 
  AND u.email = 'D222037941@tarl.ma';

-- Eleve 370: D222038522
UPDATE students s
SET first_name = 'آدم',
    last_name = 'أيت الحاج لحسن',
    updated_at = NOW()
FROM users u
WHERE s.user_id = u.id 
  AND u.email = 'D222038522@tarl.ma';

-- Eleve 371: D222039605
UPDATE students s
SET first_name = 'وسيم',
    last_name = 'ناعمي',
    updated_at = NOW()
FROM users u
WHERE s.user_id = u.id 
  AND u.email = 'D222039605@tarl.ma';

-- Eleve 372: D222087217
UPDATE students s
SET first_name = 'صلاح الدين',
    last_name = 'العسري',
    updated_at = NOW()
FROM users u
WHERE s.user_id = u.id 
  AND u.email = 'D222087217@tarl.ma';

-- Eleve 373: D225039612
UPDATE students s
SET first_name = 'رياض',
    last_name = 'الفاروقي',
    updated_at = NOW()
FROM users u
WHERE s.user_id = u.id 
  AND u.email = 'D225039612@tarl.ma';

-- Eleve 374: D227039597
UPDATE students s
SET first_name = 'وصال',
    last_name = 'فولال',
    updated_at = NOW()
FROM users u
WHERE s.user_id = u.id 
  AND u.email = 'D227039597@tarl.ma';

-- Eleve 375: D228027264
UPDATE students s
SET first_name = 'ريم',
    last_name = 'مازي',
    updated_at = NOW()
FROM users u
WHERE s.user_id = u.id 
  AND u.email = 'D228027264@tarl.ma';

-- Eleve 376: D228038518
UPDATE students s
SET first_name = 'حمزة',
    last_name = 'سلمان',
    updated_at = NOW()
FROM users u
WHERE s.user_id = u.id 
  AND u.email = 'D228038518@tarl.ma';

-- Eleve 377: D229038520
UPDATE students s
SET first_name = 'عبد الله',
    last_name = 'ادعلي',
    updated_at = NOW()
FROM users u
WHERE s.user_id = u.id 
  AND u.email = 'D229038520@tarl.ma';

-- Eleve 378: D229039603
UPDATE students s
SET first_name = 'عمران',
    last_name = 'بن خدة',
    updated_at = NOW()
FROM users u
WHERE s.user_id = u.id 
  AND u.email = 'D229039603@tarl.ma';

-- Eleve 379: D229042006
UPDATE students s
SET first_name = 'مريم',
    last_name = 'السكل',
    updated_at = NOW()
FROM users u
WHERE s.user_id = u.id 
  AND u.email = 'D229042006@tarl.ma';

-- Eleve 380: D229066041
UPDATE students s
SET first_name = 'سعد',
    last_name = 'وكاد',
    updated_at = NOW()
FROM users u
WHERE s.user_id = u.id 
  AND u.email = 'D229066041@tarl.ma';

-- Eleve 381: D203142590
UPDATE students s
SET first_name = 'محمد امين',
    last_name = 'بورويحية',
    updated_at = NOW()
FROM users u
WHERE s.user_id = u.id 
  AND u.email = 'D203142590@tarl.ma';

-- Eleve 382: D200042901
UPDATE students s
SET first_name = 'طه',
    last_name = 'دحماني',
    updated_at = NOW()
FROM users u
WHERE s.user_id = u.id 
  AND u.email = 'D200042901@tarl.ma';

-- Eleve 383: D201041085
UPDATE students s
SET first_name = 'نزار',
    last_name = 'حرمود',
    updated_at = NOW()
FROM users u
WHERE s.user_id = u.id 
  AND u.email = 'D201041085@tarl.ma';

-- Eleve 384: D202062415
UPDATE students s
SET first_name = 'مروة',
    last_name = 'ادلحسن',
    updated_at = NOW()
FROM users u
WHERE s.user_id = u.id 
  AND u.email = 'D202062415@tarl.ma';

-- Eleve 385: D203151925
UPDATE students s
SET first_name = 'جنات',
    last_name = 'بسام',
    updated_at = NOW()
FROM users u
WHERE s.user_id = u.id 
  AND u.email = 'D203151925@tarl.ma';

-- Eleve 386: D204043518
UPDATE students s
SET first_name = 'نسرين',
    last_name = 'بولعوان',
    updated_at = NOW()
FROM users u
WHERE s.user_id = u.id 
  AND u.email = 'D204043518@tarl.ma';

-- Eleve 387: D204151926
UPDATE students s
SET first_name = 'عمران',
    last_name = 'العساسي',
    updated_at = NOW()
FROM users u
WHERE s.user_id = u.id 
  AND u.email = 'D204151926@tarl.ma';

-- Eleve 388: D207041124
UPDATE students s
SET first_name = 'ريان',
    last_name = 'المجدوبي',
    updated_at = NOW()
FROM users u
WHERE s.user_id = u.id 
  AND u.email = 'D207041124@tarl.ma';

-- Eleve 389: D209142837
UPDATE students s
SET first_name = 'هناء',
    last_name = 'الارادي',
    updated_at = NOW()
FROM users u
WHERE s.user_id = u.id 
  AND u.email = 'D209142837@tarl.ma';

-- Eleve 390: D210029619
UPDATE students s
SET first_name = 'عمران',
    last_name = 'الناصري',
    updated_at = NOW()
FROM users u
WHERE s.user_id = u.id 
  AND u.email = 'D210029619@tarl.ma';

-- Eleve 391: D212029609
UPDATE students s
SET first_name = 'ملاك',
    last_name = 'خوش',
    updated_at = NOW()
FROM users u
WHERE s.user_id = u.id 
  AND u.email = 'D212029609@tarl.ma';

-- Eleve 392: D212093876
UPDATE students s
SET first_name = 'عمران',
    last_name = 'المحارثي',
    updated_at = NOW()
FROM users u
WHERE s.user_id = u.id 
  AND u.email = 'D212093876@tarl.ma';

-- Eleve 393: D212156095
UPDATE students s
SET first_name = 'سليم',
    last_name = 'فكري',
    updated_at = NOW()
FROM users u
WHERE s.user_id = u.id 
  AND u.email = 'D212156095@tarl.ma';

-- Eleve 394: D216044094
UPDATE students s
SET first_name = 'مروة',
    last_name = 'عكراشو',
    updated_at = NOW()
FROM users u
WHERE s.user_id = u.id 
  AND u.email = 'D216044094@tarl.ma';

-- Eleve 395: D217029600
UPDATE students s
SET first_name = 'ملاك',
    last_name = 'العرجاوي',
    updated_at = NOW()
FROM users u
WHERE s.user_id = u.id 
  AND u.email = 'D217029600@tarl.ma';

-- Eleve 396: D220078357
UPDATE students s
SET first_name = 'نعمة',
    last_name = 'العطاوي',
    updated_at = NOW()
FROM users u
WHERE s.user_id = u.id 
  AND u.email = 'D220078357@tarl.ma';

-- Eleve 397: D221021880
UPDATE students s
SET first_name = 'مروة',
    last_name = 'الطالب',
    updated_at = NOW()
FROM users u
WHERE s.user_id = u.id 
  AND u.email = 'D221021880@tarl.ma';

-- Eleve 398: D221087512
UPDATE students s
SET first_name = 'أنس',
    last_name = 'السباعي',
    updated_at = NOW()
FROM users u
WHERE s.user_id = u.id 
  AND u.email = 'D221087512@tarl.ma';

-- Eleve 399: D222039601
UPDATE students s
SET first_name = 'سيف الدين',
    last_name = 'جمار',
    updated_at = NOW()
FROM users u
WHERE s.user_id = u.id 
  AND u.email = 'D222039601@tarl.ma';

-- Eleve 400: D222083551
UPDATE students s
SET first_name = 'مروة',
    last_name = 'الزهواني',
    updated_at = NOW()
FROM users u
WHERE s.user_id = u.id 
  AND u.email = 'D222083551@tarl.ma';

-- Eleve 401: D223006208
UPDATE students s
SET first_name = 'محمد إسلام',
    last_name = 'بوح',
    updated_at = NOW()
FROM users u
WHERE s.user_id = u.id 
  AND u.email = 'D223006208@tarl.ma';

-- Eleve 402: D223039591
UPDATE students s
SET first_name = 'خديجة',
    last_name = 'النعايمي',
    updated_at = NOW()
FROM users u
WHERE s.user_id = u.id 
  AND u.email = 'D223039591@tarl.ma';

-- Eleve 403: D223039622
UPDATE students s
SET first_name = 'هبة',
    last_name = 'ايت بهي',
    updated_at = NOW()
FROM users u
WHERE s.user_id = u.id 
  AND u.email = 'D223039622@tarl.ma';

-- Eleve 404: D223067535
UPDATE students s
SET first_name = 'نسمة',
    last_name = 'مراوة',
    updated_at = NOW()
FROM users u
WHERE s.user_id = u.id 
  AND u.email = 'D223067535@tarl.ma';

-- Eleve 405: D224006148
UPDATE students s
SET first_name = 'جنات',
    last_name = 'جمار',
    updated_at = NOW()
FROM users u
WHERE s.user_id = u.id 
  AND u.email = 'D224006148@tarl.ma';

-- Eleve 406: D224039596
UPDATE students s
SET first_name = 'آدم',
    last_name = 'أيت عبد الكريم',
    updated_at = NOW()
FROM users u
WHERE s.user_id = u.id 
  AND u.email = 'D224039596@tarl.ma';

-- Eleve 407: D225097231
UPDATE students s
SET first_name = 'جنات',
    last_name = 'الشناوي',
    updated_at = NOW()
FROM users u
WHERE s.user_id = u.id 
  AND u.email = 'D225097231@tarl.ma';

-- Eleve 408: D226027266
UPDATE students s
SET first_name = 'سيف الدين',
    last_name = 'مزيات',
    updated_at = NOW()
FROM users u
WHERE s.user_id = u.id 
  AND u.email = 'D226027266@tarl.ma';

-- Eleve 409: D226039623
UPDATE students s
SET first_name = 'محمد رضى',
    last_name = 'زربوع',
    updated_at = NOW()
FROM users u
WHERE s.user_id = u.id 
  AND u.email = 'D226039623@tarl.ma';

-- Eleve 410: D226061077
UPDATE students s
SET first_name = 'سلسبيل',
    last_name = 'حنين',
    updated_at = NOW()
FROM users u
WHERE s.user_id = u.id 
  AND u.email = 'D226061077@tarl.ma';

-- Eleve 411: D227037946
UPDATE students s
SET first_name = 'عمران',
    last_name = 'بلفقيه',
    updated_at = NOW()
FROM users u
WHERE s.user_id = u.id 
  AND u.email = 'D227037946@tarl.ma';

-- Eleve 412: D228038496
UPDATE students s
SET first_name = 'مراد',
    last_name = 'الدين',
    updated_at = NOW()
FROM users u
WHERE s.user_id = u.id 
  AND u.email = 'D228038496@tarl.ma';

-- Eleve 413: D228039615
UPDATE students s
SET first_name = 'رياض',
    last_name = 'غربال',
    updated_at = NOW()
FROM users u
WHERE s.user_id = u.id 
  AND u.email = 'D228039615@tarl.ma';

-- Eleve 414: D229026631
UPDATE students s
SET first_name = 'هبة',
    last_name = 'بوقطاية',
    updated_at = NOW()
FROM users u
WHERE s.user_id = u.id 
  AND u.email = 'D229026631@tarl.ma';

-- Eleve 415: D229037800
UPDATE students s
SET first_name = 'جنات',
    last_name = 'قبلان',
    updated_at = NOW()
FROM users u
WHERE s.user_id = u.id 
  AND u.email = 'D229037800@tarl.ma';

-- Eleve 416: D229039594
UPDATE students s
SET first_name = 'سليمان',
    last_name = 'الإدريسي',
    updated_at = NOW()
FROM users u
WHERE s.user_id = u.id 
  AND u.email = 'D229039594@tarl.ma';

-- Eleve 417: D191101309
UPDATE students s
SET first_name = 'محمد أمين',
    last_name = 'الصحري',
    updated_at = NOW()
FROM users u
WHERE s.user_id = u.id 
  AND u.email = 'D191101309@tarl.ma';

-- Eleve 418: D191104707
UPDATE students s
SET first_name = 'يحيى',
    last_name = 'جناتي الادريسي',
    updated_at = NOW()
FROM users u
WHERE s.user_id = u.id 
  AND u.email = 'D191104707@tarl.ma';

-- Eleve 419: D192089328
UPDATE students s
SET first_name = 'ريان (توأم 1)',
    last_name = 'مستور',
    updated_at = NOW()
FROM users u
WHERE s.user_id = u.id 
  AND u.email = 'D192089328@tarl.ma';

-- Eleve 420: D204122729
UPDATE students s
SET first_name = 'اسراء',
    last_name = 'النخاص',
    updated_at = NOW()
FROM users u
WHERE s.user_id = u.id 
  AND u.email = 'D204122729@tarl.ma';

-- Eleve 421: D193115652
UPDATE students s
SET first_name = 'حفصة',
    last_name = 'العيطاري',
    updated_at = NOW()
FROM users u
WHERE s.user_id = u.id 
  AND u.email = 'D193115652@tarl.ma';

-- Eleve 422: D195061250
UPDATE students s
SET first_name = 'شيماء',
    last_name = 'نافع',
    updated_at = NOW()
FROM users u
WHERE s.user_id = u.id 
  AND u.email = 'D195061250@tarl.ma';

-- Eleve 423: D196156419
UPDATE students s
SET first_name = 'يحيى',
    last_name = 'اغزيزل',
    updated_at = NOW()
FROM users u
WHERE s.user_id = u.id 
  AND u.email = 'D196156419@tarl.ma';

-- Eleve 424: D197091539
UPDATE students s
SET first_name = 'جاد',
    last_name = 'الشادلي',
    updated_at = NOW()
FROM users u
WHERE s.user_id = u.id 
  AND u.email = 'D197091539@tarl.ma';

-- Eleve 425: D199061241
UPDATE students s
SET first_name = 'أنور',
    last_name = 'المرزوقي',
    updated_at = NOW()
FROM users u
WHERE s.user_id = u.id 
  AND u.email = 'D199061241@tarl.ma';

-- Eleve 426: D202007151
UPDATE students s
SET first_name = 'مها',
    last_name = 'سلامي',
    updated_at = NOW()
FROM users u
WHERE s.user_id = u.id 
  AND u.email = 'D202007151@tarl.ma';

-- Eleve 427: D202061110
UPDATE students s
SET first_name = 'آلاء',
    last_name = 'بوطرفة',
    updated_at = NOW()
FROM users u
WHERE s.user_id = u.id 
  AND u.email = 'D202061110@tarl.ma';

-- Eleve 428: D203062621
UPDATE students s
SET first_name = 'دعاء',
    last_name = 'معزاز',
    updated_at = NOW()
FROM users u
WHERE s.user_id = u.id 
  AND u.email = 'D203062621@tarl.ma';

-- Eleve 429: D206000988
UPDATE students s
SET first_name = 'سعاد',
    last_name = 'السملالي',
    updated_at = NOW()
FROM users u
WHERE s.user_id = u.id 
  AND u.email = 'D206000988@tarl.ma';

-- Eleve 430: D206102354
UPDATE students s
SET first_name = 'زينب',
    last_name = 'نافع',
    updated_at = NOW()
FROM users u
WHERE s.user_id = u.id 
  AND u.email = 'D206102354@tarl.ma';

-- Eleve 431: D210015591
UPDATE students s
SET first_name = 'أمنية',
    last_name = 'الخالدي',
    updated_at = NOW()
FROM users u
WHERE s.user_id = u.id 
  AND u.email = 'D210015591@tarl.ma';

-- Eleve 432: D210029625
UPDATE students s
SET first_name = 'هبة',
    last_name = 'حاجب',
    updated_at = NOW()
FROM users u
WHERE s.user_id = u.id 
  AND u.email = 'D210029625@tarl.ma';

-- Eleve 433: D210061166
UPDATE students s
SET first_name = 'محمد امين',
    last_name = 'احمامو',
    updated_at = NOW()
FROM users u
WHERE s.user_id = u.id 
  AND u.email = 'D210061166@tarl.ma';

-- Eleve 434: D211010655
UPDATE students s
SET first_name = 'لؤي',
    last_name = 'الخيلي',
    updated_at = NOW()
FROM users u
WHERE s.user_id = u.id 
  AND u.email = 'D211010655@tarl.ma';

-- Eleve 435: D211029611
UPDATE students s
SET first_name = 'نصر الدين',
    last_name = 'ديدي',
    updated_at = NOW()
FROM users u
WHERE s.user_id = u.id 
  AND u.email = 'D211029611@tarl.ma';

-- Eleve 436: D211029640
UPDATE students s
SET first_name = 'محمد زياد',
    last_name = 'جلال',
    updated_at = NOW()
FROM users u
WHERE s.user_id = u.id 
  AND u.email = 'D211029640@tarl.ma';

-- Eleve 437: D211029662
UPDATE students s
SET first_name = 'فاطمة الزهراء',
    last_name = 'شاح',
    updated_at = NOW()
FROM users u
WHERE s.user_id = u.id 
  AND u.email = 'D211029662@tarl.ma';

-- Eleve 438: D211054934
UPDATE students s
SET first_name = 'محمد ريان',
    last_name = 'مرجان',
    updated_at = NOW()
FROM users u
WHERE s.user_id = u.id 
  AND u.email = 'D211054934@tarl.ma';

-- Eleve 439: D212029601
UPDATE students s
SET first_name = 'أروى',
    last_name = 'العسري',
    updated_at = NOW()
FROM users u
WHERE s.user_id = u.id 
  AND u.email = 'D212029601@tarl.ma';

-- Eleve 440: D212075782
UPDATE students s
SET first_name = 'محمد',
    last_name = 'شكير',
    updated_at = NOW()
FROM users u
WHERE s.user_id = u.id 
  AND u.email = 'D212075782@tarl.ma';

-- Eleve 441: D215016859
UPDATE students s
SET first_name = 'آدم',
    last_name = 'صابر',
    updated_at = NOW()
FROM users u
WHERE s.user_id = u.id 
  AND u.email = 'D215016859@tarl.ma';

-- Eleve 442: D215027100
UPDATE students s
SET first_name = 'حسام',
    last_name = 'الهاشمي',
    updated_at = NOW()
FROM users u
WHERE s.user_id = u.id 
  AND u.email = 'D215027100@tarl.ma';

-- Eleve 443: D215029613
UPDATE students s
SET first_name = 'عمران',
    last_name = 'النباتي',
    updated_at = NOW()
FROM users u
WHERE s.user_id = u.id 
  AND u.email = 'D215029613@tarl.ma';

-- Eleve 444: D215102957
UPDATE students s
SET first_name = 'نور الدين',
    last_name = 'عيرشي',
    updated_at = NOW()
FROM users u
WHERE s.user_id = u.id 
  AND u.email = 'D215102957@tarl.ma';

-- Eleve 445: D216029623
UPDATE students s
SET first_name = 'محمد طه',
    last_name = 'السراج',
    updated_at = NOW()
FROM users u
WHERE s.user_id = u.id 
  AND u.email = 'D216029623@tarl.ma';

-- Eleve 446: D216044874
UPDATE students s
SET first_name = 'يوسف',
    last_name = 'المحروسي',
    updated_at = NOW()
FROM users u
WHERE s.user_id = u.id 
  AND u.email = 'D216044874@tarl.ma';

-- Eleve 447: D216109514
UPDATE students s
SET first_name = 'أنس',
    last_name = 'بن ماسي',
    updated_at = NOW()
FROM users u
WHERE s.user_id = u.id 
  AND u.email = 'D216109514@tarl.ma';

-- Eleve 448: D217012733
UPDATE students s
SET first_name = 'إسراء',
    last_name = 'السملالي',
    updated_at = NOW()
FROM users u
WHERE s.user_id = u.id 
  AND u.email = 'D217012733@tarl.ma';

-- Eleve 449: D217029608
UPDATE students s
SET first_name = 'ايمان',
    last_name = 'الخروبي',
    updated_at = NOW()
FROM users u
WHERE s.user_id = u.id 
  AND u.email = 'D217029608@tarl.ma';

-- Eleve 450: D218021907
UPDATE students s
SET first_name = 'سليمان',
    last_name = 'سي بل',
    updated_at = NOW()
FROM users u
WHERE s.user_id = u.id 
  AND u.email = 'D218021907@tarl.ma';

-- Eleve 451: D209013685
UPDATE students s
SET first_name = 'رميساء',
    last_name = 'جدياني',
    updated_at = NOW()
FROM users u
WHERE s.user_id = u.id 
  AND u.email = 'D209013685@tarl.ma';

-- Eleve 452: D195061243
UPDATE students s
SET first_name = 'يوسف',
    last_name = 'اليوبي',
    updated_at = NOW()
FROM users u
WHERE s.user_id = u.id 
  AND u.email = 'D195061243@tarl.ma';

-- Eleve 453: D195061249
UPDATE students s
SET first_name = 'عبد النور',
    last_name = 'ايت بلال',
    updated_at = NOW()
FROM users u
WHERE s.user_id = u.id 
  AND u.email = 'D195061249@tarl.ma';

-- Eleve 454: D195061260
UPDATE students s
SET first_name = 'لمياء',
    last_name = 'موسى',
    updated_at = NOW()
FROM users u
WHERE s.user_id = u.id 
  AND u.email = 'D195061260@tarl.ma';

-- Eleve 455: D196083268
UPDATE students s
SET first_name = 'إيمان',
    last_name = 'قصيبة',
    updated_at = NOW()
FROM users u
WHERE s.user_id = u.id 
  AND u.email = 'D196083268@tarl.ma';

-- Eleve 456: D198089300
UPDATE students s
SET first_name = 'حمزة',
    last_name = 'لغريب',
    updated_at = NOW()
FROM users u
WHERE s.user_id = u.id 
  AND u.email = 'D198089300@tarl.ma';

-- Eleve 457: D199061242
UPDATE students s
SET first_name = 'رضى',
    last_name = 'يعكوبي',
    updated_at = NOW()
FROM users u
WHERE s.user_id = u.id 
  AND u.email = 'D199061242@tarl.ma';

-- Eleve 458: D199089295
UPDATE students s
SET first_name = 'سليمان',
    last_name = 'لشهب',
    updated_at = NOW()
FROM users u
WHERE s.user_id = u.id 
  AND u.email = 'D199089295@tarl.ma';

-- Eleve 459: D200151954
UPDATE students s
SET first_name = 'محمد ريان',
    last_name = 'حازم',
    updated_at = NOW()
FROM users u
WHERE s.user_id = u.id 
  AND u.email = 'D200151954@tarl.ma';

-- Eleve 460: D201113990
UPDATE students s
SET first_name = 'انس',
    last_name = 'باري',
    updated_at = NOW()
FROM users u
WHERE s.user_id = u.id 
  AND u.email = 'D201113990@tarl.ma';

-- Eleve 461: D202008231
UPDATE students s
SET first_name = 'مريم',
    last_name = 'حمداوي',
    updated_at = NOW()
FROM users u
WHERE s.user_id = u.id 
  AND u.email = 'D202008231@tarl.ma';

-- Eleve 462: D202012661
UPDATE students s
SET first_name = 'محمد على',
    last_name = 'اعويرم',
    updated_at = NOW()
FROM users u
WHERE s.user_id = u.id 
  AND u.email = 'D202012661@tarl.ma';

-- Eleve 463: D202146133
UPDATE students s
SET first_name = 'هبة',
    last_name = 'الإدريسي',
    updated_at = NOW()
FROM users u
WHERE s.user_id = u.id 
  AND u.email = 'D202146133@tarl.ma';

-- Eleve 464: D203062620
UPDATE students s
SET first_name = 'طارق',
    last_name = 'ولد عائشة الجيلالي',
    updated_at = NOW()
FROM users u
WHERE s.user_id = u.id 
  AND u.email = 'D203062620@tarl.ma';

-- Eleve 465: D204037023
UPDATE students s
SET first_name = 'ليلى',
    last_name = 'بجوان',
    updated_at = NOW()
FROM users u
WHERE s.user_id = u.id 
  AND u.email = 'D204037023@tarl.ma';

-- Eleve 466: D206068354
UPDATE students s
SET first_name = 'ياسمين',
    last_name = 'زكريا',
    updated_at = NOW()
FROM users u
WHERE s.user_id = u.id 
  AND u.email = 'D206068354@tarl.ma';

-- Eleve 467: D208015657
UPDATE students s
SET first_name = 'اكرام',
    last_name = 'الهيلالي',
    updated_at = NOW()
FROM users u
WHERE s.user_id = u.id 
  AND u.email = 'D208015657@tarl.ma';

-- Eleve 468: D209022213
UPDATE students s
SET first_name = 'رتاج',
    last_name = 'بابيه',
    updated_at = NOW()
FROM users u
WHERE s.user_id = u.id 
  AND u.email = 'D209022213@tarl.ma';

-- Eleve 469: D210029599
UPDATE students s
SET first_name = 'ريان',
    last_name = 'احميدوش',
    updated_at = NOW()
FROM users u
WHERE s.user_id = u.id 
  AND u.email = 'D210029599@tarl.ma';

-- Eleve 470: D211086864
UPDATE students s
SET first_name = 'نعمة',
    last_name = 'بوسيف',
    updated_at = NOW()
FROM users u
WHERE s.user_id = u.id 
  AND u.email = 'D211086864@tarl.ma';

-- Eleve 471: D212029618
UPDATE students s
SET first_name = 'ريان',
    last_name = 'اجضاض',
    updated_at = NOW()
FROM users u
WHERE s.user_id = u.id 
  AND u.email = 'D212029618@tarl.ma';

-- Eleve 472: D212087376
UPDATE students s
SET first_name = 'ريتاج',
    last_name = 'الفاضلي',
    updated_at = NOW()
FROM users u
WHERE s.user_id = u.id 
  AND u.email = 'D212087376@tarl.ma';

-- Eleve 473: D213029620
UPDATE students s
SET first_name = 'سهيل',
    last_name = 'لغريب',
    updated_at = NOW()
FROM users u
WHERE s.user_id = u.id 
  AND u.email = 'D213029620@tarl.ma';

-- Eleve 474: D213029621
UPDATE students s
SET first_name = 'يوسف',
    last_name = 'عساوي',
    updated_at = NOW()
FROM users u
WHERE s.user_id = u.id 
  AND u.email = 'D213029621@tarl.ma';

-- Eleve 475: D213029635
UPDATE students s
SET first_name = 'جنات',
    last_name = 'لمراني',
    updated_at = NOW()
FROM users u
WHERE s.user_id = u.id 
  AND u.email = 'D213029635@tarl.ma';

-- Eleve 476: D214013063
UPDATE students s
SET first_name = 'غزلان',
    last_name = 'االمحمودي',
    updated_at = NOW()
FROM users u
WHERE s.user_id = u.id 
  AND u.email = 'D214013063@tarl.ma';

-- Eleve 477: D214029630
UPDATE students s
SET first_name = 'رياض',
    last_name = 'الخيري',
    updated_at = NOW()
FROM users u
WHERE s.user_id = u.id 
  AND u.email = 'D214029630@tarl.ma';

-- Eleve 478: D215029603
UPDATE students s
SET first_name = 'معاذ',
    last_name = 'اليوسفي',
    updated_at = NOW()
FROM users u
WHERE s.user_id = u.id 
  AND u.email = 'D215029603@tarl.ma';

-- Eleve 479: D215029654
UPDATE students s
SET first_name = 'اكرام',
    last_name = 'الخلفاوي',
    updated_at = NOW()
FROM users u
WHERE s.user_id = u.id 
  AND u.email = 'D215029654@tarl.ma';

-- Eleve 480: D215060180
UPDATE students s
SET first_name = 'هاشم',
    last_name = 'احمد خليل',
    updated_at = NOW()
FROM users u
WHERE s.user_id = u.id 
  AND u.email = 'D215060180@tarl.ma';

-- Eleve 481: D216029617
UPDATE students s
SET first_name = 'الزبير',
    last_name = 'احلوي',
    updated_at = NOW()
FROM users u
WHERE s.user_id = u.id 
  AND u.email = 'D216029617@tarl.ma';

-- Eleve 482: D217029624
UPDATE students s
SET first_name = 'عدنان',
    last_name = 'امشعر',
    updated_at = NOW()
FROM users u
WHERE s.user_id = u.id 
  AND u.email = 'D217029624@tarl.ma';

-- Eleve 483: D217061173
UPDATE students s
SET first_name = 'يحيى',
    last_name = 'امزولي',
    updated_at = NOW()
FROM users u
WHERE s.user_id = u.id 
  AND u.email = 'D217061173@tarl.ma';

-- Eleve 484: D217068141
UPDATE students s
SET first_name = 'هداية',
    last_name = 'اجليل',
    updated_at = NOW()
FROM users u
WHERE s.user_id = u.id 
  AND u.email = 'D217068141@tarl.ma';

-- Eleve 485: D217071841
UPDATE students s
SET first_name = 'قمر',
    last_name = 'متاقي',
    updated_at = NOW()
FROM users u
WHERE s.user_id = u.id 
  AND u.email = 'D217071841@tarl.ma';

-- Eleve 486: D218065313
UPDATE students s
SET first_name = 'نزار',
    last_name = 'مزوني',
    updated_at = NOW()
FROM users u
WHERE s.user_id = u.id 
  AND u.email = 'D218065313@tarl.ma';

-- Eleve 487: D218096416
UPDATE students s
SET first_name = 'إيناس',
    last_name = 'الباشري',
    updated_at = NOW()
FROM users u
WHERE s.user_id = u.id 
  AND u.email = 'D218096416@tarl.ma';

-- Eleve 488: D219029607
UPDATE students s
SET first_name = 'زياد',
    last_name = 'الصابير',
    updated_at = NOW()
FROM users u
WHERE s.user_id = u.id 
  AND u.email = 'D219029607@tarl.ma';

-- Eleve 489: D191156859
UPDATE students s
SET first_name = 'لينة',
    last_name = 'المتوني',
    updated_at = NOW()
FROM users u
WHERE s.user_id = u.id 
  AND u.email = 'D191156859@tarl.ma';

-- Eleve 490: D192089327
UPDATE students s
SET first_name = 'نزار',
    last_name = 'مستور',
    updated_at = NOW()
FROM users u
WHERE s.user_id = u.id 
  AND u.email = 'D192089327@tarl.ma';

-- Eleve 491: D192089329
UPDATE students s
SET first_name = 'سيف الدين',
    last_name = 'لمصيط',
    updated_at = NOW()
FROM users u
WHERE s.user_id = u.id 
  AND u.email = 'D192089329@tarl.ma';

-- Eleve 492: D194081633
UPDATE students s
SET first_name = 'أزكاغ',
    last_name = 'غفران',
    updated_at = NOW()
FROM users u
WHERE s.user_id = u.id 
  AND u.email = 'D194081633@tarl.ma';

-- Eleve 493: D195061252
UPDATE students s
SET first_name = 'حفصة',
    last_name = 'الموسطاش',
    updated_at = NOW()
FROM users u
WHERE s.user_id = u.id 
  AND u.email = 'D195061252@tarl.ma';

-- Eleve 494: D195061259
UPDATE students s
SET first_name = 'ندى',
    last_name = 'زكي',
    updated_at = NOW()
FROM users u
WHERE s.user_id = u.id 
  AND u.email = 'D195061259@tarl.ma';

-- Eleve 495: D196004646
UPDATE students s
SET first_name = 'هاجر',
    last_name = 'شواي',
    updated_at = NOW()
FROM users u
WHERE s.user_id = u.id 
  AND u.email = 'D196004646@tarl.ma';

-- Eleve 496: D199156860
UPDATE students s
SET first_name = 'مريم',
    last_name = 'كحيلة',
    updated_at = NOW()
FROM users u
WHERE s.user_id = u.id 
  AND u.email = 'D199156860@tarl.ma';

-- Eleve 497: D200008066
UPDATE students s
SET first_name = 'عمر',
    last_name = 'بقالي',
    updated_at = NOW()
FROM users u
WHERE s.user_id = u.id 
  AND u.email = 'D200008066@tarl.ma';

-- Eleve 498: D200022207
UPDATE students s
SET first_name = 'يوسف',
    last_name = 'باطر',
    updated_at = NOW()
FROM users u
WHERE s.user_id = u.id 
  AND u.email = 'D200022207@tarl.ma';

-- Eleve 499: D200068363
UPDATE students s
SET first_name = 'نعمة',
    last_name = 'زكريا',
    updated_at = NOW()
FROM users u
WHERE s.user_id = u.id 
  AND u.email = 'D200068363@tarl.ma';

-- Eleve 500: D201139318
UPDATE students s
SET first_name = 'أحمد',
    last_name = 'بن الطيب',
    updated_at = NOW()
FROM users u
WHERE s.user_id = u.id 
  AND u.email = 'D201139318@tarl.ma';

-- Eleve 501: D202062597
UPDATE students s
SET first_name = 'يوسف',
    last_name = 'بن الشيخ',
    updated_at = NOW()
FROM users u
WHERE s.user_id = u.id 
  AND u.email = 'D202062597@tarl.ma';

-- Eleve 502: D202164229
UPDATE students s
SET first_name = 'يوسف',
    last_name = 'بوشويطنة',
    updated_at = NOW()
FROM users u
WHERE s.user_id = u.id 
  AND u.email = 'D202164229@tarl.ma';

-- Eleve 503: D203004957
UPDATE students s
SET first_name = 'إبراهيم',
    last_name = 'بونعيم',
    updated_at = NOW()
FROM users u
WHERE s.user_id = u.id 
  AND u.email = 'D203004957@tarl.ma';

-- Eleve 504: D203112960
UPDATE students s
SET first_name = 'غفران',
    last_name = 'الداكري',
    updated_at = NOW()
FROM users u
WHERE s.user_id = u.id 
  AND u.email = 'D203112960@tarl.ma';

-- Eleve 505: D203139316
UPDATE students s
SET first_name = 'سماح',
    last_name = 'ٲوبلوش',
    updated_at = NOW()
FROM users u
WHERE s.user_id = u.id 
  AND u.email = 'D203139316@tarl.ma';

-- Eleve 506: D204108169
UPDATE students s
SET first_name = 'سليمان',
    last_name = 'بوعجاجي',
    updated_at = NOW()
FROM users u
WHERE s.user_id = u.id 
  AND u.email = 'D204108169@tarl.ma';

-- Eleve 507: D204139383
UPDATE students s
SET first_name = 'مروة',
    last_name = 'لعيون',
    updated_at = NOW()
FROM users u
WHERE s.user_id = u.id 
  AND u.email = 'D204139383@tarl.ma';

-- Eleve 508: D205037007
UPDATE students s
SET first_name = 'آية',
    last_name = 'الخلوقي',
    updated_at = NOW()
FROM users u
WHERE s.user_id = u.id 
  AND u.email = 'D205037007@tarl.ma';

-- Eleve 509: D209146686
UPDATE students s
SET first_name = 'آدم',
    last_name = 'ايت عبد الكريم',
    updated_at = NOW()
FROM users u
WHERE s.user_id = u.id 
  AND u.email = 'D209146686@tarl.ma';

-- Eleve 510: D210029629
UPDATE students s
SET first_name = 'جاد',
    last_name = 'أميدة',
    updated_at = NOW()
FROM users u
WHERE s.user_id = u.id 
  AND u.email = 'D210029629@tarl.ma';

-- Eleve 511: D210029634
UPDATE students s
SET first_name = 'جنات',
    last_name = 'أمغاس',
    updated_at = NOW()
FROM users u
WHERE s.user_id = u.id 
  AND u.email = 'D210029634@tarl.ma';

-- Eleve 512: D211060666
UPDATE students s
SET first_name = 'الياس',
    last_name = 'السباعي',
    updated_at = NOW()
FROM users u
WHERE s.user_id = u.id 
  AND u.email = 'D211060666@tarl.ma';

-- Eleve 513: D212013288
UPDATE students s
SET first_name = 'ريان',
    last_name = 'الادريسي',
    updated_at = NOW()
FROM users u
WHERE s.user_id = u.id 
  AND u.email = 'D212013288@tarl.ma';

-- Eleve 514: D212132593
UPDATE students s
SET first_name = 'سليمان',
    last_name = 'الكصير',
    updated_at = NOW()
FROM users u
WHERE s.user_id = u.id 
  AND u.email = 'D212132593@tarl.ma';

-- Eleve 515: D213062910
UPDATE students s
SET first_name = 'جنات',
    last_name = 'ارطيل',
    updated_at = NOW()
FROM users u
WHERE s.user_id = u.id 
  AND u.email = 'D213062910@tarl.ma';

-- Eleve 516: D214030026
UPDATE students s
SET first_name = 'ملاك',
    last_name = 'عوج الراس',
    updated_at = NOW()
FROM users u
WHERE s.user_id = u.id 
  AND u.email = 'D214030026@tarl.ma';

-- Eleve 517: D214078225
UPDATE students s
SET first_name = 'عمران',
    last_name = 'برطالة',
    updated_at = NOW()
FROM users u
WHERE s.user_id = u.id 
  AND u.email = 'D214078225@tarl.ma';

-- Eleve 518: D215029597
UPDATE students s
SET first_name = 'هدى',
    last_name = 'رزاقي',
    updated_at = NOW()
FROM users u
WHERE s.user_id = u.id 
  AND u.email = 'D215029597@tarl.ma';

-- Eleve 519: D216059834
UPDATE students s
SET first_name = 'عبد المعز',
    last_name = 'بيات',
    updated_at = NOW()
FROM users u
WHERE s.user_id = u.id 
  AND u.email = 'D216059834@tarl.ma';

-- Eleve 520: D216091356
UPDATE students s
SET first_name = 'يوسف',
    last_name = 'محب',
    updated_at = NOW()
FROM users u
WHERE s.user_id = u.id 
  AND u.email = 'D216091356@tarl.ma';

-- Eleve 521: D218010659
UPDATE students s
SET first_name = 'محمد هيثم',
    last_name = 'بويدية',
    updated_at = NOW()
FROM users u
WHERE s.user_id = u.id 
  AND u.email = 'D218010659@tarl.ma';

-- Eleve 522: D219029616
UPDATE students s
SET first_name = 'عبد الصمد',
    last_name = 'رسو',
    updated_at = NOW()
FROM users u
WHERE s.user_id = u.id 
  AND u.email = 'D219029616@tarl.ma';

-- Eleve 523: D191082804
UPDATE students s
SET first_name = 'محمد رضى',
    last_name = 'الزبرة',
    updated_at = NOW()
FROM users u
WHERE s.user_id = u.id 
  AND u.email = 'D191082804@tarl.ma';

-- Eleve 524: D191156858
UPDATE students s
SET first_name = 'عبد الرحمان',
    last_name = 'بلفراح',
    updated_at = NOW()
FROM users u
WHERE s.user_id = u.id 
  AND u.email = 'D191156858@tarl.ma';

-- Eleve 525: D195061244
UPDATE students s
SET first_name = 'محمد',
    last_name = 'بادر',
    updated_at = NOW()
FROM users u
WHERE s.user_id = u.id 
  AND u.email = 'D195061244@tarl.ma';

-- Eleve 526: D195061248
UPDATE students s
SET first_name = 'ياسر',
    last_name = 'أطراسي',
    updated_at = NOW()
FROM users u
WHERE s.user_id = u.id 
  AND u.email = 'D195061248@tarl.ma';

-- Eleve 527: D195061257
UPDATE students s
SET first_name = 'أسماء',
    last_name = 'تمق',
    updated_at = NOW()
FROM users u
WHERE s.user_id = u.id 
  AND u.email = 'D195061257@tarl.ma';

-- Eleve 528: D200151612
UPDATE students s
SET first_name = 'مريم',
    last_name = 'اغاوس',
    updated_at = NOW()
FROM users u
WHERE s.user_id = u.id 
  AND u.email = 'D200151612@tarl.ma';

-- Eleve 529: D201013556
UPDATE students s
SET first_name = 'ياسمين',
    last_name = 'بوفرير',
    updated_at = NOW()
FROM users u
WHERE s.user_id = u.id 
  AND u.email = 'D201013556@tarl.ma';

-- Eleve 530: D203043267
UPDATE students s
SET first_name = 'زينب',
    last_name = 'المعطاوي',
    updated_at = NOW()
FROM users u
WHERE s.user_id = u.id 
  AND u.email = 'D203043267@tarl.ma';

-- Eleve 531: D204140635
UPDATE students s
SET first_name = 'سعد',
    last_name = 'الغايب',
    updated_at = NOW()
FROM users u
WHERE s.user_id = u.id 
  AND u.email = 'D204140635@tarl.ma';

-- Eleve 532: D205093351
UPDATE students s
SET first_name = 'محمد اسلام',
    last_name = 'اولاد حمرة',
    updated_at = NOW()
FROM users u
WHERE s.user_id = u.id 
  AND u.email = 'D205093351@tarl.ma';

-- Eleve 533: D205122655
UPDATE students s
SET first_name = 'جهاد الدين',
    last_name = 'السعداني',
    updated_at = NOW()
FROM users u
WHERE s.user_id = u.id 
  AND u.email = 'D205122655@tarl.ma';

-- Eleve 534: D205139382
UPDATE students s
SET first_name = 'كوثر',
    last_name = 'حسين',
    updated_at = NOW()
FROM users u
WHERE s.user_id = u.id 
  AND u.email = 'D205139382@tarl.ma';

-- Eleve 535: D206000990
UPDATE students s
SET first_name = 'ريان',
    last_name = 'الشرقي',
    updated_at = NOW()
FROM users u
WHERE s.user_id = u.id 
  AND u.email = 'D206000990@tarl.ma';

-- Eleve 536: D206073114
UPDATE students s
SET first_name = 'صلاح الدين',
    last_name = 'اليوسفي',
    updated_at = NOW()
FROM users u
WHERE s.user_id = u.id 
  AND u.email = 'D206073114@tarl.ma';

-- Eleve 537: D208108223
UPDATE students s
SET first_name = 'يحيى',
    last_name = 'زهوري',
    updated_at = NOW()
FROM users u
WHERE s.user_id = u.id 
  AND u.email = 'D208108223@tarl.ma';

-- Eleve 538: D210061215
UPDATE students s
SET first_name = 'عمران',
    last_name = 'كحلي',
    updated_at = NOW()
FROM users u
WHERE s.user_id = u.id 
  AND u.email = 'D210061215@tarl.ma';

-- Eleve 539: D210086149
UPDATE students s
SET first_name = 'مروة',
    last_name = 'لغريب',
    updated_at = NOW()
FROM users u
WHERE s.user_id = u.id 
  AND u.email = 'D210086149@tarl.ma';

-- Eleve 540: D211010656
UPDATE students s
SET first_name = 'ريناد',
    last_name = 'الوردي',
    updated_at = NOW()
FROM users u
WHERE s.user_id = u.id 
  AND u.email = 'D211010656@tarl.ma';

-- Eleve 541: D211061139
UPDATE students s
SET first_name = 'أيمن',
    last_name = 'كجضاض',
    updated_at = NOW()
FROM users u
WHERE s.user_id = u.id 
  AND u.email = 'D211061139@tarl.ma';

-- Eleve 542: D212074499
UPDATE students s
SET first_name = 'ماهر الدين',
    last_name = 'بنلحسن',
    updated_at = NOW()
FROM users u
WHERE s.user_id = u.id 
  AND u.email = 'D212074499@tarl.ma';

-- Eleve 543: D213000041
UPDATE students s
SET first_name = 'هجر',
    last_name = 'الطالبي',
    updated_at = NOW()
FROM users u
WHERE s.user_id = u.id 
  AND u.email = 'D213000041@tarl.ma';

-- Eleve 544: D213091351
UPDATE students s
SET first_name = 'فردوس',
    last_name = 'العديوي',
    updated_at = NOW()
FROM users u
WHERE s.user_id = u.id 
  AND u.email = 'D213091351@tarl.ma';

-- Eleve 545: D215029612
UPDATE students s
SET first_name = 'ايمن',
    last_name = 'خشان',
    updated_at = NOW()
FROM users u
WHERE s.user_id = u.id 
  AND u.email = 'D215029612@tarl.ma';

-- Eleve 546: D215089302
UPDATE students s
SET first_name = 'طه',
    last_name = 'دردور',
    updated_at = NOW()
FROM users u
WHERE s.user_id = u.id 
  AND u.email = 'D215089302@tarl.ma';

-- Eleve 547: D215100990
UPDATE students s
SET first_name = 'سليمان',
    last_name = 'الزوهري',
    updated_at = NOW()
FROM users u
WHERE s.user_id = u.id 
  AND u.email = 'D215100990@tarl.ma';

-- Eleve 548: D216029604
UPDATE students s
SET first_name = 'ريان',
    last_name = 'بوكرن',
    updated_at = NOW()
FROM users u
WHERE s.user_id = u.id 
  AND u.email = 'D216029604@tarl.ma';

-- Eleve 549: D218061132
UPDATE students s
SET first_name = 'محمد أمين',
    last_name = 'الكوزي',
    updated_at = NOW()
FROM users u
WHERE s.user_id = u.id 
  AND u.email = 'D218061132@tarl.ma';

-- Eleve 550: D218061145
UPDATE students s
SET first_name = 'مصطفى',
    last_name = 'التركي',
    updated_at = NOW()
FROM users u
WHERE s.user_id = u.id 
  AND u.email = 'D218061145@tarl.ma';

-- Eleve 551: D219029596
UPDATE students s
SET first_name = 'هداية',
    last_name = 'بوستى',
    updated_at = NOW()
FROM users u
WHERE s.user_id = u.id 
  AND u.email = 'D219029596@tarl.ma';

-- Eleve 552: D219029663
UPDATE students s
SET first_name = 'أسماء',
    last_name = 'السهلي',
    updated_at = NOW()
FROM users u
WHERE s.user_id = u.id 
  AND u.email = 'D219029663@tarl.ma';

-- Eleve 553: D214036826
UPDATE students s
SET first_name = 'امال',
    last_name = 'الشعبي',
    updated_at = NOW()
FROM users u
WHERE s.user_id = u.id 
  AND u.email = 'D214036826@tarl.ma';

-- Eleve 554: D212029595
UPDATE students s
SET first_name = 'صونيا',
    last_name = 'مقسيم',
    updated_at = NOW()
FROM users u
WHERE s.user_id = u.id 
  AND u.email = 'D212029595@tarl.ma';

-- Eleve 555: D197009672
UPDATE students s
SET first_name = 'صابر',
    last_name = 'السكل',
    updated_at = NOW()
FROM users u
WHERE s.user_id = u.id 
  AND u.email = 'D197009672@tarl.ma';

-- Eleve 556: D188082804
UPDATE students s
SET first_name = 'سيف الإسلام',
    last_name = 'باكو',
    updated_at = NOW()
FROM users u
WHERE s.user_id = u.id 
  AND u.email = 'D188082804@tarl.ma';

-- Eleve 557: D190061265
UPDATE students s
SET first_name = 'راوية',
    last_name = 'البوعيادي',
    updated_at = NOW()
FROM users u
WHERE s.user_id = u.id 
  AND u.email = 'D190061265@tarl.ma';

-- Eleve 558: D190061268
UPDATE students s
SET first_name = 'هبة',
    last_name = 'المحروشي',
    updated_at = NOW()
FROM users u
WHERE s.user_id = u.id 
  AND u.email = 'D190061268@tarl.ma';

-- Eleve 559: D190115109
UPDATE students s
SET first_name = 'عبد القدوس',
    last_name = 'خالص',
    updated_at = NOW()
FROM users u
WHERE s.user_id = u.id 
  AND u.email = 'D190115109@tarl.ma';

-- Eleve 560: D191080698
UPDATE students s
SET first_name = 'محمد علي',
    last_name = 'ناظر',
    updated_at = NOW()
FROM users u
WHERE s.user_id = u.id 
  AND u.email = 'D191080698@tarl.ma';

-- Eleve 561: D191093114
UPDATE students s
SET first_name = 'هبة',
    last_name = 'الطهيري',
    updated_at = NOW()
FROM users u
WHERE s.user_id = u.id 
  AND u.email = 'D191093114@tarl.ma';

-- Eleve 562: D193110350
UPDATE students s
SET first_name = 'ندى',
    last_name = 'بن خدة',
    updated_at = NOW()
FROM users u
WHERE s.user_id = u.id 
  AND u.email = 'D193110350@tarl.ma';

-- Eleve 563: D196061293
UPDATE students s
SET first_name = 'آدم',
    last_name = 'الغزيزيل',
    updated_at = NOW()
FROM users u
WHERE s.user_id = u.id 
  AND u.email = 'D196061293@tarl.ma';

-- Eleve 564: D196110447
UPDATE students s
SET first_name = 'الحسين',
    last_name = 'اغريس',
    updated_at = NOW()
FROM users u
WHERE s.user_id = u.id 
  AND u.email = 'D196110447@tarl.ma';

-- Eleve 565: D201045577
UPDATE students s
SET first_name = 'فاطمة الزهراء',
    last_name = 'عدي',
    updated_at = NOW()
FROM users u
WHERE s.user_id = u.id 
  AND u.email = 'D201045577@tarl.ma';

-- Eleve 566: D202037001
UPDATE students s
SET first_name = 'زياد',
    last_name = 'السراج',
    updated_at = NOW()
FROM users u
WHERE s.user_id = u.id 
  AND u.email = 'D202037001@tarl.ma';

-- Eleve 567: D202037005
UPDATE students s
SET first_name = 'عبد الله',
    last_name = 'العلامي الصيدي',
    updated_at = NOW()
FROM users u
WHERE s.user_id = u.id 
  AND u.email = 'D202037005@tarl.ma';

-- Eleve 568: D203037030
UPDATE students s
SET first_name = 'امين',
    last_name = 'الثقفي',
    updated_at = NOW()
FROM users u
WHERE s.user_id = u.id 
  AND u.email = 'D203037030@tarl.ma';

-- Eleve 569: D203037032
UPDATE students s
SET first_name = 'صفاء',
    last_name = 'الثقفي',
    updated_at = NOW()
FROM users u
WHERE s.user_id = u.id 
  AND u.email = 'D203037032@tarl.ma';

-- Eleve 570: D203037033
UPDATE students s
SET first_name = 'اشرف',
    last_name = 'بنمسعود',
    updated_at = NOW()
FROM users u
WHERE s.user_id = u.id 
  AND u.email = 'D203037033@tarl.ma';

-- Eleve 571: D203037044
UPDATE students s
SET first_name = 'رميساء',
    last_name = 'السوكري',
    updated_at = NOW()
FROM users u
WHERE s.user_id = u.id 
  AND u.email = 'D203037044@tarl.ma';

-- Eleve 572: D203037045
UPDATE students s
SET first_name = 'زياد',
    last_name = 'البشري',
    updated_at = NOW()
FROM users u
WHERE s.user_id = u.id 
  AND u.email = 'D203037045@tarl.ma';

-- Eleve 573: D204037015
UPDATE students s
SET first_name = 'خديجة',
    last_name = 'الهيلالي',
    updated_at = NOW()
FROM users u
WHERE s.user_id = u.id 
  AND u.email = 'D204037015@tarl.ma';

-- Eleve 574: D204037017
UPDATE students s
SET first_name = 'يحيى',
    last_name = 'اتكترت',
    updated_at = NOW()
FROM users u
WHERE s.user_id = u.id 
  AND u.email = 'D204037017@tarl.ma';

-- Eleve 575: D204037024
UPDATE students s
SET first_name = 'لقمان',
    last_name = 'ناصر',
    updated_at = NOW()
FROM users u
WHERE s.user_id = u.id 
  AND u.email = 'D204037024@tarl.ma';

-- Eleve 576: D204037046
UPDATE students s
SET first_name = 'دهب',
    last_name = 'اسرور',
    updated_at = NOW()
FROM users u
WHERE s.user_id = u.id 
  AND u.email = 'D204037046@tarl.ma';

-- Eleve 577: D204037047
UPDATE students s
SET first_name = 'رتاج',
    last_name = 'سقاوي',
    updated_at = NOW()
FROM users u
WHERE s.user_id = u.id 
  AND u.email = 'D204037047@tarl.ma';

-- Eleve 578: D204037055
UPDATE students s
SET first_name = 'اسامة',
    last_name = 'بارك',
    updated_at = NOW()
FROM users u
WHERE s.user_id = u.id 
  AND u.email = 'D204037055@tarl.ma';

-- Eleve 579: D204037060
UPDATE students s
SET first_name = 'آية',
    last_name = 'الادريسي',
    updated_at = NOW()
FROM users u
WHERE s.user_id = u.id 
  AND u.email = 'D204037060@tarl.ma';

-- Eleve 580: D204091207
UPDATE students s
SET first_name = 'جنان',
    last_name = 'الحسني',
    updated_at = NOW()
FROM users u
WHERE s.user_id = u.id 
  AND u.email = 'D204091207@tarl.ma';

-- Eleve 581: D205034391
UPDATE students s
SET first_name = 'عبد السلام',
    last_name = 'ناير',
    updated_at = NOW()
FROM users u
WHERE s.user_id = u.id 
  AND u.email = 'D205034391@tarl.ma';

-- Eleve 582: D205037009
UPDATE students s
SET first_name = 'يحيى',
    last_name = 'الرضى',
    updated_at = NOW()
FROM users u
WHERE s.user_id = u.id 
  AND u.email = 'D205037009@tarl.ma';

-- Eleve 583: D205040990
UPDATE students s
SET first_name = 'ياسين',
    last_name = 'ايت الحاج',
    updated_at = NOW()
FROM users u
WHERE s.user_id = u.id 
  AND u.email = 'D205040990@tarl.ma';

-- Eleve 584: D205054404
UPDATE students s
SET first_name = 'حسام',
    last_name = 'الدرقاوي',
    updated_at = NOW()
FROM users u
WHERE s.user_id = u.id 
  AND u.email = 'D205054404@tarl.ma';

-- Eleve 585: D205117864
UPDATE students s
SET first_name = 'هبة الله',
    last_name = 'اوبها',
    updated_at = NOW()
FROM users u
WHERE s.user_id = u.id 
  AND u.email = 'D205117864@tarl.ma';

-- Eleve 586: D206040992
UPDATE students s
SET first_name = 'اية',
    last_name = 'شبوبي',
    updated_at = NOW()
FROM users u
WHERE s.user_id = u.id 
  AND u.email = 'D206040992@tarl.ma';

-- Eleve 587: D208097428
UPDATE students s
SET first_name = 'ريتاج',
    last_name = 'بوستى',
    updated_at = NOW()
FROM users u
WHERE s.user_id = u.id 
  AND u.email = 'D208097428@tarl.ma';

-- Eleve 588: D209041090
UPDATE students s
SET first_name = 'سعد',
    last_name = 'اكتام',
    updated_at = NOW()
FROM users u
WHERE s.user_id = u.id 
  AND u.email = 'D209041090@tarl.ma';

-- Eleve 589: D209102318
UPDATE students s
SET first_name = 'عبد الرحيم',
    last_name = 'ازمر',
    updated_at = NOW()
FROM users u
WHERE s.user_id = u.id 
  AND u.email = 'D209102318@tarl.ma';

-- Eleve 590: D203075017
UPDATE students s
SET first_name = 'مريم',
    last_name = 'أفوزار',
    updated_at = NOW()
FROM users u
WHERE s.user_id = u.id 
  AND u.email = 'D203075017@tarl.ma';

-- Eleve 591: D202006728
UPDATE students s
SET first_name = 'علاء الدين',
    last_name = 'رجعي',
    updated_at = NOW()
FROM users u
WHERE s.user_id = u.id 
  AND u.email = 'D202006728@tarl.ma';

-- Eleve 592: D209148946
UPDATE students s
SET first_name = 'صلاح الدين',
    last_name = 'الحماوي',
    updated_at = NOW()
FROM users u
WHERE s.user_id = u.id 
  AND u.email = 'D209148946@tarl.ma';

-- Eleve 593: D190061267
UPDATE students s
SET first_name = 'رباب',
    last_name = 'وكاد',
    updated_at = NOW()
FROM users u
WHERE s.user_id = u.id 
  AND u.email = 'D190061267@tarl.ma';

-- Eleve 594: D190061273
UPDATE students s
SET first_name = 'عبد الإله',
    last_name = 'قاسمي',
    updated_at = NOW()
FROM users u
WHERE s.user_id = u.id 
  AND u.email = 'D190061273@tarl.ma';

-- Eleve 595: D190123376
UPDATE students s
SET first_name = 'رانية',
    last_name = 'الناجي',
    updated_at = NOW()
FROM users u
WHERE s.user_id = u.id 
  AND u.email = 'D190123376@tarl.ma';

-- Eleve 596: D191061294
UPDATE students s
SET first_name = 'محمد',
    last_name = 'زوكيك',
    updated_at = NOW()
FROM users u
WHERE s.user_id = u.id 
  AND u.email = 'D191061294@tarl.ma';

-- Eleve 597: D191110426
UPDATE students s
SET first_name = 'اناس',
    last_name = 'بوكنافية',
    updated_at = NOW()
FROM users u
WHERE s.user_id = u.id 
  AND u.email = 'D191110426@tarl.ma';

-- Eleve 598: D192061289
UPDATE students s
SET first_name = 'ياسمينة',
    last_name = 'انتوف',
    updated_at = NOW()
FROM users u
WHERE s.user_id = u.id 
  AND u.email = 'D192061289@tarl.ma';

-- Eleve 599: D193097761
UPDATE students s
SET first_name = 'أحلام',
    last_name = 'مطوري',
    updated_at = NOW()
FROM users u
WHERE s.user_id = u.id 
  AND u.email = 'D193097761@tarl.ma';

-- Eleve 600: D193149941
UPDATE students s
SET first_name = 'نور',
    last_name = 'لشهب',
    updated_at = NOW()
FROM users u
WHERE s.user_id = u.id 
  AND u.email = 'D193149941@tarl.ma';

-- Eleve 601: D195046442
UPDATE students s
SET first_name = 'حمزة',
    last_name = 'بوطيور',
    updated_at = NOW()
FROM users u
WHERE s.user_id = u.id 
  AND u.email = 'D195046442@tarl.ma';

-- Eleve 602: D196061295
UPDATE students s
SET first_name = 'آدم',
    last_name = 'الحيمر',
    updated_at = NOW()
FROM users u
WHERE s.user_id = u.id 
  AND u.email = 'D196061295@tarl.ma';

-- Eleve 603: D197009689
UPDATE students s
SET first_name = 'يحيى',
    last_name = 'جواد',
    updated_at = NOW()
FROM users u
WHERE s.user_id = u.id 
  AND u.email = 'D197009689@tarl.ma';

-- Eleve 604: D198061297
UPDATE students s
SET first_name = 'يحيى',
    last_name = 'الكراوي',
    updated_at = NOW()
FROM users u
WHERE s.user_id = u.id 
  AND u.email = 'D198061297@tarl.ma';

-- Eleve 605: D199080740
UPDATE students s
SET first_name = 'طه',
    last_name = 'زروال',
    updated_at = NOW()
FROM users u
WHERE s.user_id = u.id 
  AND u.email = 'D199080740@tarl.ma';

-- Eleve 606: D201041002
UPDATE students s
SET first_name = 'ريان',
    last_name = 'الكراوي',
    updated_at = NOW()
FROM users u
WHERE s.user_id = u.id 
  AND u.email = 'D201041002@tarl.ma';

-- Eleve 607: D201098159
UPDATE students s
SET first_name = 'سعد',
    last_name = 'منصف',
    updated_at = NOW()
FROM users u
WHERE s.user_id = u.id 
  AND u.email = 'D201098159@tarl.ma';

-- Eleve 608: D202033177
UPDATE students s
SET first_name = 'إنصاف',
    last_name = 'السني',
    updated_at = NOW()
FROM users u
WHERE s.user_id = u.id 
  AND u.email = 'D202033177@tarl.ma';

-- Eleve 609: D202036998
UPDATE students s
SET first_name = 'إلياس',
    last_name = 'الخوتاري',
    updated_at = NOW()
FROM users u
WHERE s.user_id = u.id 
  AND u.email = 'D202036998@tarl.ma';

-- Eleve 610: D202041089
UPDATE students s
SET first_name = 'مريم',
    last_name = 'اوعدي',
    updated_at = NOW()
FROM users u
WHERE s.user_id = u.id 
  AND u.email = 'D202041089@tarl.ma';

-- Eleve 611: D202060806
UPDATE students s
SET first_name = 'سهيل',
    last_name = 'لكبيري',
    updated_at = NOW()
FROM users u
WHERE s.user_id = u.id 
  AND u.email = 'D202060806@tarl.ma';

-- Eleve 612: D203037028
UPDATE students s
SET first_name = 'هاجر',
    last_name = 'السكل',
    updated_at = NOW()
FROM users u
WHERE s.user_id = u.id 
  AND u.email = 'D203037028@tarl.ma';

-- Eleve 613: D203037034
UPDATE students s
SET first_name = 'اسامة',
    last_name = 'افلا',
    updated_at = NOW()
FROM users u
WHERE s.user_id = u.id 
  AND u.email = 'D203037034@tarl.ma';

-- Eleve 614: D203040997
UPDATE students s
SET first_name = 'ملاك',
    last_name = 'المجدوبي',
    updated_at = NOW()
FROM users u
WHERE s.user_id = u.id 
  AND u.email = 'D203040997@tarl.ma';

-- Eleve 615: D204037013
UPDATE students s
SET first_name = 'عمران',
    last_name = 'راموز',
    updated_at = NOW()
FROM users u
WHERE s.user_id = u.id 
  AND u.email = 'D204037013@tarl.ma';

-- Eleve 616: D204037025
UPDATE students s
SET first_name = 'عبير',
    last_name = 'حامد',
    updated_at = NOW()
FROM users u
WHERE s.user_id = u.id 
  AND u.email = 'D204037025@tarl.ma';

-- Eleve 617: D204037026
UPDATE students s
SET first_name = 'اية',
    last_name = 'لمعبرط',
    updated_at = NOW()
FROM users u
WHERE s.user_id = u.id 
  AND u.email = 'D204037026@tarl.ma';

-- Eleve 618: D204037037
UPDATE students s
SET first_name = 'جنات',
    last_name = 'بنطلحة',
    updated_at = NOW()
FROM users u
WHERE s.user_id = u.id 
  AND u.email = 'D204037037@tarl.ma';

-- Eleve 619: D204037040
UPDATE students s
SET first_name = 'سارة',
    last_name = 'النخاص',
    updated_at = NOW()
FROM users u
WHERE s.user_id = u.id 
  AND u.email = 'D204037040@tarl.ma';

-- Eleve 620: D204037052
UPDATE students s
SET first_name = 'أنوار',
    last_name = 'ايت احساين',
    updated_at = NOW()
FROM users u
WHERE s.user_id = u.id 
  AND u.email = 'D204037052@tarl.ma';

-- Eleve 621: D204037056
UPDATE students s
SET first_name = 'اسراء',
    last_name = 'المرزوقي',
    updated_at = NOW()
FROM users u
WHERE s.user_id = u.id 
  AND u.email = 'D204037056@tarl.ma';

-- Eleve 622: D204037062
UPDATE students s
SET first_name = 'مريم',
    last_name = 'الغازي',
    updated_at = NOW()
FROM users u
WHERE s.user_id = u.id 
  AND u.email = 'D204037062@tarl.ma';

-- Eleve 623: D204040999
UPDATE students s
SET first_name = 'عبد الرحمن',
    last_name = 'ازمر',
    updated_at = NOW()
FROM users u
WHERE s.user_id = u.id 
  AND u.email = 'D204040999@tarl.ma';

-- Eleve 624: D204047676
UPDATE students s
SET first_name = 'سعد',
    last_name = 'اسي',
    updated_at = NOW()
FROM users u
WHERE s.user_id = u.id 
  AND u.email = 'D204047676@tarl.ma';

-- Eleve 625: D208048986
UPDATE students s
SET first_name = 'سعد',
    last_name = 'الريحاني',
    updated_at = NOW()
FROM users u
WHERE s.user_id = u.id 
  AND u.email = 'D208048986@tarl.ma';

-- Eleve 626: D209097296
UPDATE students s
SET first_name = 'أيوب',
    last_name = 'النية',
    updated_at = NOW()
FROM users u
WHERE s.user_id = u.id 
  AND u.email = 'D209097296@tarl.ma';

-- Eleve 627: D205086784
UPDATE students s
SET first_name = 'زكرياء',
    last_name = 'عودان',
    updated_at = NOW()
FROM users u
WHERE s.user_id = u.id 
  AND u.email = 'D205086784@tarl.ma';

-- Eleve 628: D180107814
UPDATE students s
SET first_name = 'سلمى',
    last_name = 'ابن الواد',
    updated_at = NOW()
FROM users u
WHERE s.user_id = u.id 
  AND u.email = 'D180107814@tarl.ma';

-- Eleve 629: D190061276
UPDATE students s
SET first_name = 'عمران',
    last_name = 'زحودي',
    updated_at = NOW()
FROM users u
WHERE s.user_id = u.id 
  AND u.email = 'D190061276@tarl.ma';

-- Eleve 630: D190061296
UPDATE students s
SET first_name = 'يوسف',
    last_name = 'حمدي',
    updated_at = NOW()
FROM users u
WHERE s.user_id = u.id 
  AND u.email = 'D190061296@tarl.ma';

-- Eleve 631: D190115311
UPDATE students s
SET first_name = 'سعد',
    last_name = 'لشهب',
    updated_at = NOW()
FROM users u
WHERE s.user_id = u.id 
  AND u.email = 'D190115311@tarl.ma';

-- Eleve 632: D192156420
UPDATE students s
SET first_name = 'فاطمة',
    last_name = 'الصوفي',
    updated_at = NOW()
FROM users u
WHERE s.user_id = u.id 
  AND u.email = 'D192156420@tarl.ma';

-- Eleve 633: D193120202
UPDATE students s
SET first_name = 'مريم',
    last_name = 'الشافعي',
    updated_at = NOW()
FROM users u
WHERE s.user_id = u.id 
  AND u.email = 'D193120202@tarl.ma';

-- Eleve 634: D193156335
UPDATE students s
SET first_name = 'ريان',
    last_name = 'بوراس',
    updated_at = NOW()
FROM users u
WHERE s.user_id = u.id 
  AND u.email = 'D193156335@tarl.ma';

-- Eleve 635: D194080753
UPDATE students s
SET first_name = 'كوثر',
    last_name = 'مفتي',
    updated_at = NOW()
FROM users u
WHERE s.user_id = u.id 
  AND u.email = 'D194080753@tarl.ma';

-- Eleve 636: D194104711
UPDATE students s
SET first_name = 'محمد آدم',
    last_name = 'الزيدي',
    updated_at = NOW()
FROM users u
WHERE s.user_id = u.id 
  AND u.email = 'D194104711@tarl.ma';

-- Eleve 637: D194120209
UPDATE students s
SET first_name = 'نزار',
    last_name = 'العدناني',
    updated_at = NOW()
FROM users u
WHERE s.user_id = u.id 
  AND u.email = 'D194120209@tarl.ma';

-- Eleve 638: D195061298
UPDATE students s
SET first_name = 'عبد الله',
    last_name = 'حلان',
    updated_at = NOW()
FROM users u
WHERE s.user_id = u.id 
  AND u.email = 'D195061298@tarl.ma';

-- Eleve 639: D199130244
UPDATE students s
SET first_name = 'ياسر',
    last_name = 'اشرامي',
    updated_at = NOW()
FROM users u
WHERE s.user_id = u.id 
  AND u.email = 'D199130244@tarl.ma';

-- Eleve 640: D201036996
UPDATE students s
SET first_name = 'بلال',
    last_name = 'زمراني',
    updated_at = NOW()
FROM users u
WHERE s.user_id = u.id 
  AND u.email = 'D201036996@tarl.ma';

-- Eleve 641: D202004838
UPDATE students s
SET first_name = 'عمران',
    last_name = 'الضاوي',
    updated_at = NOW()
FROM users u
WHERE s.user_id = u.id 
  AND u.email = 'D202004838@tarl.ma';

-- Eleve 642: D202112168
UPDATE students s
SET first_name = 'زينب',
    last_name = 'السلواني',
    updated_at = NOW()
FROM users u
WHERE s.user_id = u.id 
  AND u.email = 'D202112168@tarl.ma';

-- Eleve 643: D203037031
UPDATE students s
SET first_name = 'ريان',
    last_name = 'اروهان',
    updated_at = NOW()
FROM users u
WHERE s.user_id = u.id 
  AND u.email = 'D203037031@tarl.ma';

-- Eleve 644: D203037035
UPDATE students s
SET first_name = 'ملاك',
    last_name = 'ملاينة',
    updated_at = NOW()
FROM users u
WHERE s.user_id = u.id 
  AND u.email = 'D203037035@tarl.ma';

-- Eleve 645: D204037012
UPDATE students s
SET first_name = 'جنات',
    last_name = 'لخضر',
    updated_at = NOW()
FROM users u
WHERE s.user_id = u.id 
  AND u.email = 'D204037012@tarl.ma';

-- Eleve 646: D204037014
UPDATE students s
SET first_name = 'رميساء',
    last_name = 'بووضاض',
    updated_at = NOW()
FROM users u
WHERE s.user_id = u.id 
  AND u.email = 'D204037014@tarl.ma';

-- Eleve 647: D204037018
UPDATE students s
SET first_name = 'زكرياء',
    last_name = 'امعايطو',
    updated_at = NOW()
FROM users u
WHERE s.user_id = u.id 
  AND u.email = 'D204037018@tarl.ma';

-- Eleve 648: D204037041
UPDATE students s
SET first_name = 'مروى',
    last_name = 'احديدو',
    updated_at = NOW()
FROM users u
WHERE s.user_id = u.id 
  AND u.email = 'D204037041@tarl.ma';

-- Eleve 649: D204037043
UPDATE students s
SET first_name = 'محمد',
    last_name = 'عراش',
    updated_at = NOW()
FROM users u
WHERE s.user_id = u.id 
  AND u.email = 'D204037043@tarl.ma';

-- Eleve 650: D205037006
UPDATE students s
SET first_name = 'محمد رضى',
    last_name = 'الرويفي',
    updated_at = NOW()
FROM users u
WHERE s.user_id = u.id 
  AND u.email = 'D205037006@tarl.ma';

-- Eleve 651: D204037051
UPDATE students s
SET first_name = 'اسماء',
    last_name = 'ايت الحاج الحسن',
    updated_at = NOW()
FROM users u
WHERE s.user_id = u.id 
  AND u.email = 'D204037051@tarl.ma';

-- Eleve 652: D204037057
UPDATE students s
SET first_name = 'أحمد',
    last_name = 'خوادر',
    updated_at = NOW()
FROM users u
WHERE s.user_id = u.id 
  AND u.email = 'D204037057@tarl.ma';

-- Eleve 653: D204037058
UPDATE students s
SET first_name = 'اسلام',
    last_name = 'القاسمي',
    updated_at = NOW()
FROM users u
WHERE s.user_id = u.id 
  AND u.email = 'D204037058@tarl.ma';

-- Eleve 654: D204037059
UPDATE students s
SET first_name = 'ريان',
    last_name = 'الفقير',
    updated_at = NOW()
FROM users u
WHERE s.user_id = u.id 
  AND u.email = 'D204037059@tarl.ma';

-- Eleve 655: D204040994
UPDATE students s
SET first_name = 'مريم',
    last_name = 'بومعيزة',
    updated_at = NOW()
FROM users u
WHERE s.user_id = u.id 
  AND u.email = 'D204040994@tarl.ma';

-- Eleve 656: D205037010
UPDATE students s
SET first_name = 'عبد الصمد',
    last_name = 'مزيان',
    updated_at = NOW()
FROM users u
WHERE s.user_id = u.id 
  AND u.email = 'D205037010@tarl.ma';

-- Eleve 657: D205037011
UPDATE students s
SET first_name = 'اية',
    last_name = 'بن بوحوس',
    updated_at = NOW()
FROM users u
WHERE s.user_id = u.id 
  AND u.email = 'D205037011@tarl.ma';

-- Eleve 658: D206041092
UPDATE students s
SET first_name = 'رتاج',
    last_name = 'لعسل',
    updated_at = NOW()
FROM users u
WHERE s.user_id = u.id 
  AND u.email = 'D206041092@tarl.ma';

-- Eleve 659: D208068307
UPDATE students s
SET first_name = 'ليلى',
    last_name = 'بوزيان',
    updated_at = NOW()
FROM users u
WHERE s.user_id = u.id 
  AND u.email = 'D208068307@tarl.ma';

-- Eleve 660: D209041001
UPDATE students s
SET first_name = 'لجين',
    last_name = 'الجديوي',
    updated_at = NOW()
FROM users u
WHERE s.user_id = u.id 
  AND u.email = 'D209041001@tarl.ma';

-- Eleve 661: D209086817
UPDATE students s
SET first_name = 'آية',
    last_name = 'الغفولي',
    updated_at = NOW()
FROM users u
WHERE s.user_id = u.id 
  AND u.email = 'D209086817@tarl.ma';

-- Eleve 662: D238140292
UPDATE students s
SET first_name = 'توفيق',
    last_name = 'الناطور',
    updated_at = NOW()
FROM users u
WHERE s.user_id = u.id 
  AND u.email = 'D238140292@tarl.ma';

-- Eleve 663: D201121334
UPDATE students s
SET first_name = 'يحيى',
    last_name = 'ادريسي',
    updated_at = NOW()
FROM users u
WHERE s.user_id = u.id 
  AND u.email = 'D201121334@tarl.ma';

-- Eleve 664: D180099906
UPDATE students s
SET first_name = 'أنس',
    last_name = 'بعطيك',
    updated_at = NOW()
FROM users u
WHERE s.user_id = u.id 
  AND u.email = 'D180099906@tarl.ma';

-- Eleve 665: D192110355
UPDATE students s
SET first_name = 'ميساء',
    last_name = 'اوالخير',
    updated_at = NOW()
FROM users u
WHERE s.user_id = u.id 
  AND u.email = 'D192110355@tarl.ma';

-- Eleve 666: D193061290
UPDATE students s
SET first_name = 'دعاء',
    last_name = 'لعزيري',
    updated_at = NOW()
FROM users u
WHERE s.user_id = u.id 
  AND u.email = 'D193061290@tarl.ma';

-- Eleve 667: D193080743
UPDATE students s
SET first_name = 'ياسمينة',
    last_name = 'زكي',
    updated_at = NOW()
FROM users u
WHERE s.user_id = u.id 
  AND u.email = 'D193080743@tarl.ma';

-- Eleve 668: D194110352
UPDATE students s
SET first_name = 'عمران',
    last_name = 'شكير',
    updated_at = NOW()
FROM users u
WHERE s.user_id = u.id 
  AND u.email = 'D194110352@tarl.ma';

-- Eleve 669: D198061291
UPDATE students s
SET first_name = 'خديجة',
    last_name = 'حسيني',
    updated_at = NOW()
FROM users u
WHERE s.user_id = u.id 
  AND u.email = 'D198061291@tarl.ma';

-- Eleve 670: D202036999
UPDATE students s
SET first_name = 'عمران',
    last_name = 'حيدوي',
    updated_at = NOW()
FROM users u
WHERE s.user_id = u.id 
  AND u.email = 'D202036999@tarl.ma';

-- Eleve 671: D202037000
UPDATE students s
SET first_name = 'المهدي',
    last_name = 'امغاري',
    updated_at = NOW()
FROM users u
WHERE s.user_id = u.id 
  AND u.email = 'D202037000@tarl.ma';

-- Eleve 672: D202037002
UPDATE students s
SET first_name = 'سلمي',
    last_name = 'الحلحولي',
    updated_at = NOW()
FROM users u
WHERE s.user_id = u.id 
  AND u.email = 'D202037002@tarl.ma';

-- Eleve 673: D196054619
UPDATE students s
SET first_name = 'هبة',
    last_name = 'انفلوس',
    updated_at = NOW()
FROM users u
WHERE s.user_id = u.id 
  AND u.email = 'D196054619@tarl.ma';

-- Eleve 674: D202041096
UPDATE students s
SET first_name = 'رياض',
    last_name = 'بنحميدو',
    updated_at = NOW()
FROM users u
WHERE s.user_id = u.id 
  AND u.email = 'D202041096@tarl.ma';

-- Eleve 675: D202077553
UPDATE students s
SET first_name = 'محمد أمين',
    last_name = 'الصالحي',
    updated_at = NOW()
FROM users u
WHERE s.user_id = u.id 
  AND u.email = 'D202077553@tarl.ma';

-- Eleve 676: D202116062
UPDATE students s
SET first_name = 'اسماء',
    last_name = 'اوعتو',
    updated_at = NOW()
FROM users u
WHERE s.user_id = u.id 
  AND u.email = 'D202116062@tarl.ma';

-- Eleve 677: D203037029
UPDATE students s
SET first_name = 'مريم',
    last_name = 'الحوساني',
    updated_at = NOW()
FROM users u
WHERE s.user_id = u.id 
  AND u.email = 'D203037029@tarl.ma';

-- Eleve 678: D203086844
UPDATE students s
SET first_name = 'محمد رضى',
    last_name = 'سلامي',
    updated_at = NOW()
FROM users u
WHERE s.user_id = u.id 
  AND u.email = 'D203086844@tarl.ma';

-- Eleve 679: D204037016
UPDATE students s
SET first_name = 'أناس',
    last_name = 'بلكجير',
    updated_at = NOW()
FROM users u
WHERE s.user_id = u.id 
  AND u.email = 'D204037016@tarl.ma';

-- Eleve 680: D204037021
UPDATE students s
SET first_name = 'هناء',
    last_name = 'زروال',
    updated_at = NOW()
FROM users u
WHERE s.user_id = u.id 
  AND u.email = 'D204037021@tarl.ma';

-- Eleve 681: D204037022
UPDATE students s
SET first_name = 'فاطمة الزهراء',
    last_name = 'المحروشي',
    updated_at = NOW()
FROM users u
WHERE s.user_id = u.id 
  AND u.email = 'D204037022@tarl.ma';

-- Eleve 682: D204037038
UPDATE students s
SET first_name = 'مجد',
    last_name = 'احمي',
    updated_at = NOW()
FROM users u
WHERE s.user_id = u.id 
  AND u.email = 'D204037038@tarl.ma';

-- Eleve 683: D204037039
UPDATE students s
SET first_name = 'شهد',
    last_name = 'شديب',
    updated_at = NOW()
FROM users u
WHERE s.user_id = u.id 
  AND u.email = 'D204037039@tarl.ma';

-- Eleve 684: D204037048
UPDATE students s
SET first_name = 'عمران',
    last_name = 'الكحيلي',
    updated_at = NOW()
FROM users u
WHERE s.user_id = u.id 
  AND u.email = 'D204037048@tarl.ma';

-- Eleve 685: D204037053
UPDATE students s
SET first_name = 'حسن',
    last_name = 'ايت بلال',
    updated_at = NOW()
FROM users u
WHERE s.user_id = u.id 
  AND u.email = 'D204037053@tarl.ma';

-- Eleve 686: D204037061
UPDATE students s
SET first_name = 'خديجة',
    last_name = 'الادريسي',
    updated_at = NOW()
FROM users u
WHERE s.user_id = u.id 
  AND u.email = 'D204037061@tarl.ma';

-- Eleve 687: D204037063
UPDATE students s
SET first_name = 'محمد علي',
    last_name = 'ادريسي',
    updated_at = NOW()
FROM users u
WHERE s.user_id = u.id 
  AND u.email = 'D204037063@tarl.ma';

-- Eleve 688: D204040988
UPDATE students s
SET first_name = 'سيف الدين',
    last_name = 'بن رمضان',
    updated_at = NOW()
FROM users u
WHERE s.user_id = u.id 
  AND u.email = 'D204040988@tarl.ma';

-- Eleve 689: D205037008
UPDATE students s
SET first_name = 'عمر',
    last_name = 'رياض',
    updated_at = NOW()
FROM users u
WHERE s.user_id = u.id 
  AND u.email = 'D205037008@tarl.ma';

-- Eleve 690: D205046355
UPDATE students s
SET first_name = 'عمران',
    last_name = 'لحمر',
    updated_at = NOW()
FROM users u
WHERE s.user_id = u.id 
  AND u.email = 'D205046355@tarl.ma';

-- Eleve 691: D205080770
UPDATE students s
SET first_name = 'مريم',
    last_name = 'بومعزة',
    updated_at = NOW()
FROM users u
WHERE s.user_id = u.id 
  AND u.email = 'D205080770@tarl.ma';

-- Eleve 692: D207040213
UPDATE students s
SET first_name = 'مرام',
    last_name = 'عازم',
    updated_at = NOW()
FROM users u
WHERE s.user_id = u.id 
  AND u.email = 'D207040213@tarl.ma';

-- Eleve 693: D207047313
UPDATE students s
SET first_name = 'ادم',
    last_name = 'اكرموش',
    updated_at = NOW()
FROM users u
WHERE s.user_id = u.id 
  AND u.email = 'D207047313@tarl.ma';

-- Eleve 694: D208040987
UPDATE students s
SET first_name = 'مريم',
    last_name = 'ادعلي',
    updated_at = NOW()
FROM users u
WHERE s.user_id = u.id 
  AND u.email = 'D208040987@tarl.ma';

-- Eleve 695: D204037020
UPDATE students s
SET first_name = 'إسراء',
    last_name = 'لغريب',
    updated_at = NOW()
FROM users u
WHERE s.user_id = u.id 
  AND u.email = 'D204037020@tarl.ma';

-- Eleve 696: D187097524
UPDATE students s
SET first_name = 'محمد امين',
    last_name = 'السمغوني',
    updated_at = NOW()
FROM users u
WHERE s.user_id = u.id 
  AND u.email = 'D187097524@tarl.ma';

-- Eleve 697: D182012338
UPDATE students s
SET first_name = 'خولة',
    last_name = 'وزاني شاهدي',
    updated_at = NOW()
FROM users u
WHERE s.user_id = u.id 
  AND u.email = 'D182012338@tarl.ma';

-- Eleve 698: D183012397
UPDATE students s
SET first_name = 'المهدي',
    last_name = 'لغريب',
    updated_at = NOW()
FROM users u
WHERE s.user_id = u.id 
  AND u.email = 'D183012397@tarl.ma';

-- Eleve 699: D183073159
UPDATE students s
SET first_name = 'هيثم',
    last_name = 'المورقي',
    updated_at = NOW()
FROM users u
WHERE s.user_id = u.id 
  AND u.email = 'D183073159@tarl.ma';

-- Eleve 700: D186107841
UPDATE students s
SET first_name = 'كوثر',
    last_name = 'سحيسح',
    updated_at = NOW()
FROM users u
WHERE s.user_id = u.id 
  AND u.email = 'D186107841@tarl.ma';

-- Eleve 701: D187012404
UPDATE students s
SET first_name = 'وليد',
    last_name = 'مباركي',
    updated_at = NOW()
FROM users u
WHERE s.user_id = u.id 
  AND u.email = 'D187012404@tarl.ma';

-- Eleve 702: D187097491
UPDATE students s
SET first_name = 'اويس',
    last_name = 'الوردي',
    updated_at = NOW()
FROM users u
WHERE s.user_id = u.id 
  AND u.email = 'D187097491@tarl.ma';

-- Eleve 703: D190009667
UPDATE students s
SET first_name = 'حفيظة',
    last_name = 'متقال',
    updated_at = NOW()
FROM users u
WHERE s.user_id = u.id 
  AND u.email = 'D190009667@tarl.ma';

-- Eleve 704: D190072926
UPDATE students s
SET first_name = 'فاطمة الزهراء',
    last_name = 'عوج الراس',
    updated_at = NOW()
FROM users u
WHERE s.user_id = u.id 
  AND u.email = 'D190072926@tarl.ma';

-- Eleve 705: D190077218
UPDATE students s
SET first_name = 'أحمد',
    last_name = 'بن الحاج',
    updated_at = NOW()
FROM users u
WHERE s.user_id = u.id 
  AND u.email = 'D190077218@tarl.ma';

-- Eleve 706: D190082694
UPDATE students s
SET first_name = 'صهيب',
    last_name = 'بوكيل',
    updated_at = NOW()
FROM users u
WHERE s.user_id = u.id 
  AND u.email = 'D190082694@tarl.ma';

-- Eleve 707: D190082734
UPDATE students s
SET first_name = 'انس',
    last_name = 'القديحي',
    updated_at = NOW()
FROM users u
WHERE s.user_id = u.id 
  AND u.email = 'D190082734@tarl.ma';

-- Eleve 708: D190092282
UPDATE students s
SET first_name = 'منار',
    last_name = 'عبابسى',
    updated_at = NOW()
FROM users u
WHERE s.user_id = u.id 
  AND u.email = 'D190092282@tarl.ma';

-- Eleve 709: D191009732
UPDATE students s
SET first_name = 'هبة',
    last_name = 'بوطاهر',
    updated_at = NOW()
FROM users u
WHERE s.user_id = u.id 
  AND u.email = 'D191009732@tarl.ma';

-- Eleve 710: D191065106
UPDATE students s
SET first_name = 'وصال',
    last_name = 'المهنديز',
    updated_at = NOW()
FROM users u
WHERE s.user_id = u.id 
  AND u.email = 'D191065106@tarl.ma';

-- Eleve 711: D191111189
UPDATE students s
SET first_name = 'يوسف',
    last_name = 'النجدي',
    updated_at = NOW()
FROM users u
WHERE s.user_id = u.id 
  AND u.email = 'D191111189@tarl.ma';

-- Eleve 712: D194009720
UPDATE students s
SET first_name = 'إسراء',
    last_name = 'العيادي',
    updated_at = NOW()
FROM users u
WHERE s.user_id = u.id 
  AND u.email = 'D194009720@tarl.ma';

-- Eleve 713: D194009722
UPDATE students s
SET first_name = 'ملاك',
    last_name = 'السويسي',
    updated_at = NOW()
FROM users u
WHERE s.user_id = u.id 
  AND u.email = 'D194009722@tarl.ma';

-- Eleve 714: D194009784
UPDATE students s
SET first_name = 'محمد علي',
    last_name = 'اخميج',
    updated_at = NOW()
FROM users u
WHERE s.user_id = u.id 
  AND u.email = 'D194009784@tarl.ma';

-- Eleve 715: D195009679
UPDATE students s
SET first_name = 'محمد',
    last_name = 'المكاوي',
    updated_at = NOW()
FROM users u
WHERE s.user_id = u.id 
  AND u.email = 'D195009679@tarl.ma';

-- Eleve 716: D195009693
UPDATE students s
SET first_name = 'أحمد',
    last_name = 'المرابط',
    updated_at = NOW()
FROM users u
WHERE s.user_id = u.id 
  AND u.email = 'D195009693@tarl.ma';

-- Eleve 717: D195020629
UPDATE students s
SET first_name = 'ياقوت',
    last_name = 'مجيدي',
    updated_at = NOW()
FROM users u
WHERE s.user_id = u.id 
  AND u.email = 'D195020629@tarl.ma';

-- Eleve 718: D195082700
UPDATE students s
SET first_name = 'براء',
    last_name = 'بوكيل',
    updated_at = NOW()
FROM users u
WHERE s.user_id = u.id 
  AND u.email = 'D195082700@tarl.ma';

-- Eleve 719: D196009698
UPDATE students s
SET first_name = 'حسام',
    last_name = 'العلواني',
    updated_at = NOW()
FROM users u
WHERE s.user_id = u.id 
  AND u.email = 'D196009698@tarl.ma';

-- Eleve 720: D196009705
UPDATE students s
SET first_name = 'فرح',
    last_name = 'باسري',
    updated_at = NOW()
FROM users u
WHERE s.user_id = u.id 
  AND u.email = 'D196009705@tarl.ma';

-- Eleve 721: D196011650
UPDATE students s
SET first_name = 'فردوس',
    last_name = 'القرمود',
    updated_at = NOW()
FROM users u
WHERE s.user_id = u.id 
  AND u.email = 'D196011650@tarl.ma';

-- Eleve 722: D197009674
UPDATE students s
SET first_name = 'مريم',
    last_name = 'رخيص',
    updated_at = NOW()
FROM users u
WHERE s.user_id = u.id 
  AND u.email = 'D197009674@tarl.ma';

-- Eleve 723: D197009692
UPDATE students s
SET first_name = 'محمد',
    last_name = 'الشرقي',
    updated_at = NOW()
FROM users u
WHERE s.user_id = u.id 
  AND u.email = 'D197009692@tarl.ma';

-- Eleve 724: D198009733
UPDATE students s
SET first_name = 'آلاء',
    last_name = 'حدير',
    updated_at = NOW()
FROM users u
WHERE s.user_id = u.id 
  AND u.email = 'D198009733@tarl.ma';

-- Eleve 725: D199009653
UPDATE students s
SET first_name = 'بدر الدين',
    last_name = 'شطاطو',
    updated_at = NOW()
FROM users u
WHERE s.user_id = u.id 
  AND u.email = 'D199009653@tarl.ma';

-- Eleve 726: D199056637
UPDATE students s
SET first_name = 'جاد',
    last_name = 'غزيزي',
    updated_at = NOW()
FROM users u
WHERE s.user_id = u.id 
  AND u.email = 'D199056637@tarl.ma';

-- Eleve 727: D193009893
UPDATE students s
SET first_name = 'نرجس',
    last_name = 'الحياني',
    updated_at = NOW()
FROM users u
WHERE s.user_id = u.id 
  AND u.email = 'D193009893@tarl.ma';

-- Eleve 728: D192011648
UPDATE students s
SET first_name = 'سهيل',
    last_name = 'باري',
    updated_at = NOW()
FROM users u
WHERE s.user_id = u.id 
  AND u.email = 'D192011648@tarl.ma';

-- Eleve 729: D181077438
UPDATE students s
SET first_name = 'محمد طه',
    last_name = 'عاصم',
    updated_at = NOW()
FROM users u
WHERE s.user_id = u.id 
  AND u.email = 'D181077438@tarl.ma';

-- Eleve 730: D182120393
UPDATE students s
SET first_name = 'محمد',
    last_name = 'أبرهان',
    updated_at = NOW()
FROM users u
WHERE s.user_id = u.id 
  AND u.email = 'D182120393@tarl.ma';

-- Eleve 731: D182121194
UPDATE students s
SET first_name = 'يوسف',
    last_name = 'الوردي',
    updated_at = NOW()
FROM users u
WHERE s.user_id = u.id 
  AND u.email = 'D182121194@tarl.ma';

-- Eleve 732: D185127190
UPDATE students s
SET first_name = 'محمد',
    last_name = 'طويل',
    updated_at = NOW()
FROM users u
WHERE s.user_id = u.id 
  AND u.email = 'D185127190@tarl.ma';

-- Eleve 733: D186097441
UPDATE students s
SET first_name = 'العربي',
    last_name = 'ايت موليد',
    updated_at = NOW()
FROM users u
WHERE s.user_id = u.id 
  AND u.email = 'D186097441@tarl.ma';

-- Eleve 734: D186097540
UPDATE students s
SET first_name = 'هبة',
    last_name = 'ايت صباح',
    updated_at = NOW()
FROM users u
WHERE s.user_id = u.id 
  AND u.email = 'D186097540@tarl.ma';

-- Eleve 735: D186107832
UPDATE students s
SET first_name = 'سلمى',
    last_name = 'لخبيز',
    updated_at = NOW()
FROM users u
WHERE s.user_id = u.id 
  AND u.email = 'D186107832@tarl.ma';

-- Eleve 736: D186107838
UPDATE students s
SET first_name = 'يوسف',
    last_name = 'ناجي',
    updated_at = NOW()
FROM users u
WHERE s.user_id = u.id 
  AND u.email = 'D186107838@tarl.ma';

-- Eleve 737: D190009664
UPDATE students s
SET first_name = 'آدم',
    last_name = 'الحاج حمو',
    updated_at = NOW()
FROM users u
WHERE s.user_id = u.id 
  AND u.email = 'D190009664@tarl.ma';

-- Eleve 738: D190009676
UPDATE students s
SET first_name = 'جنات',
    last_name = 'البلوشي',
    updated_at = NOW()
FROM users u
WHERE s.user_id = u.id 
  AND u.email = 'D190009676@tarl.ma';

-- Eleve 739: D192009723
UPDATE students s
SET first_name = 'بيان',
    last_name = 'بولسواق',
    updated_at = NOW()
FROM users u
WHERE s.user_id = u.id 
  AND u.email = 'D192009723@tarl.ma';

-- Eleve 740: D193009657
UPDATE students s
SET first_name = 'هبة',
    last_name = 'باكا',
    updated_at = NOW()
FROM users u
WHERE s.user_id = u.id 
  AND u.email = 'D193009657@tarl.ma';

-- Eleve 741: D194009783
UPDATE students s
SET first_name = 'ريان',
    last_name = 'المصلي',
    updated_at = NOW()
FROM users u
WHERE s.user_id = u.id 
  AND u.email = 'D194009783@tarl.ma';

-- Eleve 742: D194082660
UPDATE students s
SET first_name = 'نعمة',
    last_name = 'الرافعي',
    updated_at = NOW()
FROM users u
WHERE s.user_id = u.id 
  AND u.email = 'D194082660@tarl.ma';

-- Eleve 743: D195009696
UPDATE students s
SET first_name = 'آدم',
    last_name = 'دردور',
    updated_at = NOW()
FROM users u
WHERE s.user_id = u.id 
  AND u.email = 'D195009696@tarl.ma';

-- Eleve 744: D195009699
UPDATE students s
SET first_name = 'ريان',
    last_name = 'حيدوي',
    updated_at = NOW()
FROM users u
WHERE s.user_id = u.id 
  AND u.email = 'D195009699@tarl.ma';

-- Eleve 745: D195009706
UPDATE students s
SET first_name = 'سلوى',
    last_name = 'الحماوي',
    updated_at = NOW()
FROM users u
WHERE s.user_id = u.id 
  AND u.email = 'D195009706@tarl.ma';

-- Eleve 746: D195009709
UPDATE students s
SET first_name = 'أحلام',
    last_name = 'قبة',
    updated_at = NOW()
FROM users u
WHERE s.user_id = u.id 
  AND u.email = 'D195009709@tarl.ma';

-- Eleve 747: D195009712
UPDATE students s
SET first_name = 'إحسان',
    last_name = 'رشيبي',
    updated_at = NOW()
FROM users u
WHERE s.user_id = u.id 
  AND u.email = 'D195009712@tarl.ma';

-- Eleve 748: D195009715
UPDATE students s
SET first_name = 'خديجة',
    last_name = 'المسعودي',
    updated_at = NOW()
FROM users u
WHERE s.user_id = u.id 
  AND u.email = 'D195009715@tarl.ma';

-- Eleve 749: D196009660
UPDATE students s
SET first_name = 'يحيى',
    last_name = 'هرى',
    updated_at = NOW()
FROM users u
WHERE s.user_id = u.id 
  AND u.email = 'D196009660@tarl.ma';

-- Eleve 750: D196009683
UPDATE students s
SET first_name = 'يوسف',
    last_name = 'بلشهب',
    updated_at = NOW()
FROM users u
WHERE s.user_id = u.id 
  AND u.email = 'D196009683@tarl.ma';

-- Eleve 751: D196009717
UPDATE students s
SET first_name = 'آية',
    last_name = 'الصغير',
    updated_at = NOW()
FROM users u
WHERE s.user_id = u.id 
  AND u.email = 'D196009717@tarl.ma';

-- Eleve 752: D197009710
UPDATE students s
SET first_name = 'بسمة',
    last_name = 'ايت عمر',
    updated_at = NOW()
FROM users u
WHERE s.user_id = u.id 
  AND u.email = 'D197009710@tarl.ma';

-- Eleve 753: D197082657
UPDATE students s
SET first_name = 'اسيد',
    last_name = 'بوعلي',
    updated_at = NOW()
FROM users u
WHERE s.user_id = u.id 
  AND u.email = 'D197082657@tarl.ma';

-- Eleve 754: D198009726
UPDATE students s
SET first_name = 'فردوس',
    last_name = 'بيباوي',
    updated_at = NOW()
FROM users u
WHERE s.user_id = u.id 
  AND u.email = 'D198009726@tarl.ma';

-- Eleve 755: D198009735
UPDATE students s
SET first_name = 'آية',
    last_name = 'بوشتاوي',
    updated_at = NOW()
FROM users u
WHERE s.user_id = u.id 
  AND u.email = 'D198009735@tarl.ma';

-- Eleve 756: D198082735
UPDATE students s
SET first_name = 'رانية',
    last_name = 'ادعبدالله',
    updated_at = NOW()
FROM users u
WHERE s.user_id = u.id 
  AND u.email = 'D198082735@tarl.ma';

-- Eleve 757: D199009651
UPDATE students s
SET first_name = 'طه',
    last_name = 'الحاتمي',
    updated_at = NOW()
FROM users u
WHERE s.user_id = u.id 
  AND u.email = 'D199009651@tarl.ma';

-- Eleve 758: D199009779
UPDATE students s
SET first_name = 'خليل',
    last_name = 'بن ماسي',
    updated_at = NOW()
FROM users u
WHERE s.user_id = u.id 
  AND u.email = 'D199009779@tarl.ma';

-- Eleve 759: D191009665
UPDATE students s
SET first_name = 'هاجر',
    last_name = 'جمار',
    updated_at = NOW()
FROM users u
WHERE s.user_id = u.id 
  AND u.email = 'D191009665@tarl.ma';

-- Eleve 760: D196082658
UPDATE students s
SET first_name = 'اروى',
    last_name = 'بوعلي',
    updated_at = NOW()
FROM users u
WHERE s.user_id = u.id 
  AND u.email = 'D196082658@tarl.ma';

-- Eleve 761: D182107811
UPDATE students s
SET first_name = 'أيمن',
    last_name = 'الحصاني',
    updated_at = NOW()
FROM users u
WHERE s.user_id = u.id 
  AND u.email = 'D182107811@tarl.ma';

-- Eleve 762: D196009697
UPDATE students s
SET first_name = 'محمد',
    last_name = 'اغزيزيل',
    updated_at = NOW()
FROM users u
WHERE s.user_id = u.id 
  AND u.email = 'D196009697@tarl.ma';

-- Eleve 763: D180087229
UPDATE students s
SET first_name = 'ادم',
    last_name = 'منارة',
    updated_at = NOW()
FROM users u
WHERE s.user_id = u.id 
  AND u.email = 'D180087229@tarl.ma';

-- Eleve 764: D186012406
UPDATE students s
SET first_name = 'ريان',
    last_name = 'السملالي',
    updated_at = NOW()
FROM users u
WHERE s.user_id = u.id 
  AND u.email = 'D186012406@tarl.ma';

-- Eleve 765: D186107836
UPDATE students s
SET first_name = 'مروة',
    last_name = 'البوعيادي',
    updated_at = NOW()
FROM users u
WHERE s.user_id = u.id 
  AND u.email = 'D186107836@tarl.ma';

-- Eleve 766: D186107839
UPDATE students s
SET first_name = 'دعاء',
    last_name = 'شلاغمو',
    updated_at = NOW()
FROM users u
WHERE s.user_id = u.id 
  AND u.email = 'D186107839@tarl.ma';

-- Eleve 767: D187084787
UPDATE students s
SET first_name = 'يحيى',
    last_name = 'ايت المعطي',
    updated_at = NOW()
FROM users u
WHERE s.user_id = u.id 
  AND u.email = 'D187084787@tarl.ma';

-- Eleve 768: D187097434
UPDATE students s
SET first_name = 'زينب',
    last_name = 'ارويبي',
    updated_at = NOW()
FROM users u
WHERE s.user_id = u.id 
  AND u.email = 'D187097434@tarl.ma';

-- Eleve 769: D190009668
UPDATE students s
SET first_name = 'عماد',
    last_name = 'الريحاني',
    updated_at = NOW()
FROM users u
WHERE s.user_id = u.id 
  AND u.email = 'D190009668@tarl.ma';

-- Eleve 770: D190009719
UPDATE students s
SET first_name = 'مريم',
    last_name = 'شرافي',
    updated_at = NOW()
FROM users u
WHERE s.user_id = u.id 
  AND u.email = 'D190009719@tarl.ma';

-- Eleve 771: D190082681
UPDATE students s
SET first_name = 'ادم',
    last_name = 'كمون',
    updated_at = NOW()
FROM users u
WHERE s.user_id = u.id 
  AND u.email = 'D190082681@tarl.ma';

-- Eleve 772: D191009662
UPDATE students s
SET first_name = 'بلال',
    last_name = 'الخلفاوي',
    updated_at = NOW()
FROM users u
WHERE s.user_id = u.id 
  AND u.email = 'D191009662@tarl.ma';

-- Eleve 773: D191009681
UPDATE students s
SET first_name = 'حمزة',
    last_name = 'اليديني',
    updated_at = NOW()
FROM users u
WHERE s.user_id = u.id 
  AND u.email = 'D191009681@tarl.ma';

-- Eleve 774: D191009711
UPDATE students s
SET first_name = 'مروة',
    last_name = 'العواد',
    updated_at = NOW()
FROM users u
WHERE s.user_id = u.id 
  AND u.email = 'D191009711@tarl.ma';

-- Eleve 775: D191009727
UPDATE students s
SET first_name = 'ندى',
    last_name = 'نافع',
    updated_at = NOW()
FROM users u
WHERE s.user_id = u.id 
  AND u.email = 'D191009727@tarl.ma';

-- Eleve 776: D193009670
UPDATE students s
SET first_name = 'عبد الرحمان',
    last_name = 'ايت بلال',
    updated_at = NOW()
FROM users u
WHERE s.user_id = u.id 
  AND u.email = 'D193009670@tarl.ma';

-- Eleve 777: D193009702
UPDATE students s
SET first_name = 'ندى',
    last_name = 'خالمدني',
    updated_at = NOW()
FROM users u
WHERE s.user_id = u.id 
  AND u.email = 'D193009702@tarl.ma';

-- Eleve 778: D193103519
UPDATE students s
SET first_name = 'سعد',
    last_name = 'امنزو',
    updated_at = NOW()
FROM users u
WHERE s.user_id = u.id 
  AND u.email = 'D193103519@tarl.ma';

-- Eleve 779: D194006839
UPDATE students s
SET first_name = 'سهيل',
    last_name = 'أمستيف',
    updated_at = NOW()
FROM users u
WHERE s.user_id = u.id 
  AND u.email = 'D194006839@tarl.ma';

-- Eleve 780: D195009684
UPDATE students s
SET first_name = 'أيمن',
    last_name = 'فولال',
    updated_at = NOW()
FROM users u
WHERE s.user_id = u.id 
  AND u.email = 'D195009684@tarl.ma';

-- Eleve 781: D195009686
UPDATE students s
SET first_name = 'أنس',
    last_name = 'ولد عمار',
    updated_at = NOW()
FROM users u
WHERE s.user_id = u.id 
  AND u.email = 'D195009686@tarl.ma';

-- Eleve 782: D195009708
UPDATE students s
SET first_name = 'إسراء',
    last_name = 'بلحرشي',
    updated_at = NOW()
FROM users u
WHERE s.user_id = u.id 
  AND u.email = 'D195009708@tarl.ma';

-- Eleve 783: D195009714
UPDATE students s
SET first_name = 'ريم',
    last_name = 'بنكروم',
    updated_at = NOW()
FROM users u
WHERE s.user_id = u.id 
  AND u.email = 'D195009714@tarl.ma';

-- Eleve 784: D195084517
UPDATE students s
SET first_name = 'آدم',
    last_name = 'الداهبي',
    updated_at = NOW()
FROM users u
WHERE s.user_id = u.id 
  AND u.email = 'D195084517@tarl.ma';

-- Eleve 785: D196009701
UPDATE students s
SET first_name = 'هدى',
    last_name = 'خالمدني',
    updated_at = NOW()
FROM users u
WHERE s.user_id = u.id 
  AND u.email = 'D196009701@tarl.ma';

-- Eleve 786: D196011649
UPDATE students s
SET first_name = 'آدم',
    last_name = 'الهيلالي',
    updated_at = NOW()
FROM users u
WHERE s.user_id = u.id 
  AND u.email = 'D196011649@tarl.ma';

-- Eleve 787: D196103508
UPDATE students s
SET first_name = 'آية',
    last_name = 'الشبابي',
    updated_at = NOW()
FROM users u
WHERE s.user_id = u.id 
  AND u.email = 'D196103508@tarl.ma';

-- Eleve 788: D197009687
UPDATE students s
SET first_name = 'كمال',
    last_name = 'بلمير',
    updated_at = NOW()
FROM users u
WHERE s.user_id = u.id 
  AND u.email = 'D197009687@tarl.ma';

-- Eleve 789: D197052021
UPDATE students s
SET first_name = 'ايناس',
    last_name = 'الراجي',
    updated_at = NOW()
FROM users u
WHERE s.user_id = u.id 
  AND u.email = 'D197052021@tarl.ma';

-- Eleve 790: D199009673
UPDATE students s
SET first_name = 'عائشة',
    last_name = 'فركوسي',
    updated_at = NOW()
FROM users u
WHERE s.user_id = u.id 
  AND u.email = 'D199009673@tarl.ma';

-- Eleve 791: D199082683
UPDATE students s
SET first_name = 'ولاء',
    last_name = 'بوكنافية',
    updated_at = NOW()
FROM users u
WHERE s.user_id = u.id 
  AND u.email = 'D199082683@tarl.ma';

-- Eleve 792: D199090370
UPDATE students s
SET first_name = 'ندى',
    last_name = 'الادريسي',
    updated_at = NOW()
FROM users u
WHERE s.user_id = u.id 
  AND u.email = 'D199090370@tarl.ma';

-- Eleve 793: D184107826
UPDATE students s
SET first_name = 'ريان',
    last_name = 'بلحاج',
    updated_at = NOW()
FROM users u
WHERE s.user_id = u.id 
  AND u.email = 'D184107826@tarl.ma';

-- Eleve 794: D184076545
UPDATE students s
SET first_name = 'مريس ادميغابل',
    last_name = 'بيدتون مجستي',
    updated_at = NOW()
FROM users u
WHERE s.user_id = u.id 
  AND u.email = 'D184076545@tarl.ma';

-- Eleve 795: D173136105
UPDATE students s
SET first_name = 'يحيى',
    last_name = 'حدوش',
    updated_at = NOW()
FROM users u
WHERE s.user_id = u.id 
  AND u.email = 'D173136105@tarl.ma';

-- Eleve 796: D180086743
UPDATE students s
SET first_name = 'ريان',
    last_name = 'حفيظي',
    updated_at = NOW()
FROM users u
WHERE s.user_id = u.id 
  AND u.email = 'D180086743@tarl.ma';

-- Eleve 797: D182012409
UPDATE students s
SET first_name = 'أنس',
    last_name = 'الرويندي',
    updated_at = NOW()
FROM users u
WHERE s.user_id = u.id 
  AND u.email = 'D182012409@tarl.ma';

-- Eleve 798: D184084850
UPDATE students s
SET first_name = 'عائشة',
    last_name = 'بن عبيد',
    updated_at = NOW()
FROM users u
WHERE s.user_id = u.id 
  AND u.email = 'D184084850@tarl.ma';

-- Eleve 799: D184107821
UPDATE students s
SET first_name = 'مريم',
    last_name = 'زريوع',
    updated_at = NOW()
FROM users u
WHERE s.user_id = u.id 
  AND u.email = 'D184107821@tarl.ma';

-- Eleve 800: D186107844
UPDATE students s
SET first_name = 'بلال',
    last_name = 'بلفقيه',
    updated_at = NOW()
FROM users u
WHERE s.user_id = u.id 
  AND u.email = 'D186107844@tarl.ma';

-- Eleve 801: D189087184
UPDATE students s
SET first_name = 'صوفيا',
    last_name = 'البقالي',
    updated_at = NOW()
FROM users u
WHERE s.user_id = u.id 
  AND u.email = 'D189087184@tarl.ma';

-- Eleve 802: D189097557
UPDATE students s
SET first_name = 'رياض',
    last_name = 'القشيلي',
    updated_at = NOW()
FROM users u
WHERE s.user_id = u.id 
  AND u.email = 'D189097557@tarl.ma';

-- Eleve 803: D190074547
UPDATE students s
SET first_name = 'مندر',
    last_name = 'الجعدوني',
    updated_at = NOW()
FROM users u
WHERE s.user_id = u.id 
  AND u.email = 'D190074547@tarl.ma';

-- Eleve 804: D190123383
UPDATE students s
SET first_name = 'مروة',
    last_name = 'اليزيدي',
    updated_at = NOW()
FROM users u
WHERE s.user_id = u.id 
  AND u.email = 'D190123383@tarl.ma';

-- Eleve 805: D191009666
UPDATE students s
SET first_name = 'ياسمين',
    last_name = 'بونصر',
    updated_at = NOW()
FROM users u
WHERE s.user_id = u.id 
  AND u.email = 'D191009666@tarl.ma';

-- Eleve 806: D191009781
UPDATE students s
SET first_name = 'طه',
    last_name = 'شديب',
    updated_at = NOW()
FROM users u
WHERE s.user_id = u.id 
  AND u.email = 'D191009781@tarl.ma';

-- Eleve 807: D191043049
UPDATE students s
SET first_name = 'شيماء',
    last_name = 'الساخي',
    updated_at = NOW()
FROM users u
WHERE s.user_id = u.id 
  AND u.email = 'D191043049@tarl.ma';

-- Eleve 808: D193009658
UPDATE students s
SET first_name = 'هاجر',
    last_name = 'الخطابي',
    updated_at = NOW()
FROM users u
WHERE s.user_id = u.id 
  AND u.email = 'D193009658@tarl.ma';

-- Eleve 809: D193009703
UPDATE students s
SET first_name = 'رميساء',
    last_name = 'الخبير',
    updated_at = NOW()
FROM users u
WHERE s.user_id = u.id 
  AND u.email = 'D193009703@tarl.ma';

-- Eleve 810: D193136306
UPDATE students s
SET first_name = 'فاطمة الزهراء',
    last_name = 'لمنور',
    updated_at = NOW()
FROM users u
WHERE s.user_id = u.id 
  AND u.email = 'D193136306@tarl.ma';

-- Eleve 811: D194009675
UPDATE students s
SET first_name = 'المهدي',
    last_name = 'بن ضو',
    updated_at = NOW()
FROM users u
WHERE s.user_id = u.id 
  AND u.email = 'D194009675@tarl.ma';

-- Eleve 812: D194009690
UPDATE students s
SET first_name = 'هشام',
    last_name = 'وقاس',
    updated_at = NOW()
FROM users u
WHERE s.user_id = u.id 
  AND u.email = 'D194009690@tarl.ma';

-- Eleve 813: D194009691
UPDATE students s
SET first_name = 'وليد',
    last_name = 'النعايمي',
    updated_at = NOW()
FROM users u
WHERE s.user_id = u.id 
  AND u.email = 'D194009691@tarl.ma';

-- Eleve 814: D194009721
UPDATE students s
SET first_name = 'أميمة',
    last_name = 'الشاعر',
    updated_at = NOW()
FROM users u
WHERE s.user_id = u.id 
  AND u.email = 'D194009721@tarl.ma';

-- Eleve 815: D194013860
UPDATE students s
SET first_name = 'السني',
    last_name = 'وائل',
    updated_at = NOW()
FROM users u
WHERE s.user_id = u.id 
  AND u.email = 'D194013860@tarl.ma';

-- Eleve 816: D194082703
UPDATE students s
SET first_name = 'مؤيد',
    last_name = 'التاجي',
    updated_at = NOW()
FROM users u
WHERE s.user_id = u.id 
  AND u.email = 'D194082703@tarl.ma';

-- Eleve 817: D195009695
UPDATE students s
SET first_name = 'جامع',
    last_name = 'بنموسى',
    updated_at = NOW()
FROM users u
WHERE s.user_id = u.id 
  AND u.email = 'D195009695@tarl.ma';

-- Eleve 818: D195009730
UPDATE students s
SET first_name = 'سكينة',
    last_name = 'العبدلاوي',
    updated_at = NOW()
FROM users u
WHERE s.user_id = u.id 
  AND u.email = 'D195009730@tarl.ma';

-- Eleve 819: D196009654
UPDATE students s
SET first_name = 'ريان',
    last_name = 'بلحرشة',
    updated_at = NOW()
FROM users u
WHERE s.user_id = u.id 
  AND u.email = 'D196009654@tarl.ma';

-- Eleve 820: D196009655
UPDATE students s
SET first_name = 'إسراء',
    last_name = 'الشيهب',
    updated_at = NOW()
FROM users u
WHERE s.user_id = u.id 
  AND u.email = 'D196009655@tarl.ma';

-- Eleve 821: D196009694
UPDATE students s
SET first_name = 'محمد أمين',
    last_name = 'بلعروصية',
    updated_at = NOW()
FROM users u
WHERE s.user_id = u.id 
  AND u.email = 'D196009694@tarl.ma';

-- Eleve 822: D196069802
UPDATE students s
SET first_name = 'الرياحية',
    last_name = 'طالي',
    updated_at = NOW()
FROM users u
WHERE s.user_id = u.id 
  AND u.email = 'D196069802@tarl.ma';

-- Eleve 823: D197009685
UPDATE students s
SET first_name = 'محمد',
    last_name = 'الرياني',
    updated_at = NOW()
FROM users u
WHERE s.user_id = u.id 
  AND u.email = 'D197009685@tarl.ma';

-- Eleve 824: D198009728
UPDATE students s
SET first_name = 'زينب',
    last_name = 'أبو حافص',
    updated_at = NOW()
FROM users u
WHERE s.user_id = u.id 
  AND u.email = 'D198009728@tarl.ma';

-- Eleve 825: D199082673
UPDATE students s
SET first_name = 'عائشة',
    last_name = 'البرقي',
    updated_at = NOW()
FROM users u
WHERE s.user_id = u.id 
  AND u.email = 'D199082673@tarl.ma';

-- Eleve 826: D184107819
UPDATE students s
SET first_name = 'آية',
    last_name = 'لعزيري',
    updated_at = NOW()
FROM users u
WHERE s.user_id = u.id 
  AND u.email = 'D184107819@tarl.ma';


-- Verification

SELECT 
    COUNT(*) as total,
    COUNT(CASE WHEN first_name = 'Eleve' THEN 1 END) as still_eleve,
    COUNT(CASE WHEN first_name != 'Eleve' THEN 1 END) as updated
FROM students;
