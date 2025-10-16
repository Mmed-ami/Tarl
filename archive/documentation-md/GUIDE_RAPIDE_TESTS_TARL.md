# 📚 دليل سريع - Tests TARL / Guide Rapide

## 🎯 شنو هادشي؟ / C'est quoi ?

**Tests TARL** = روائز الموضعة TARL (Teaching at the Right Level)

120 سؤال فالرياضيات، 6 مستويات (CE1 → CE6)  
120 questions en mathématiques, 6 niveaux (CE1 → CE6)

---

## 📊 المستويات / Les niveaux

| Niveau | بالعربية | الأسئلة | الوقت | الصعوبة |
|--------|---------|---------|-------|---------|
| **CE1** | الأول | 15 | 30 دقيقة | سهل ⭐ |
| **CE2** | الثاني | 18 | 35 دقيقة | متوسط ⭐⭐ |
| **CE3** | الثالث | 20 | 40 دقيقة | متوسط+ ⭐⭐⭐ |
| **CE4** | الرابع | 20 | 45 دقيقة | صعب ⭐⭐⭐⭐ |
| **CE5** | الخامس | 22 | 50 دقيقة | صعب جدا ⭐⭐⭐⭐⭐ |
| **CE6** | السادس | 25 | 60 دقيقة | أصعب ⭐⭐⭐⭐⭐⭐ |

**المجموع / Total** : 120 سؤال - 260 دقيقة

---

## 🚀 كيفاش ندخلهم؟ / Comment importer ?

### الطريقة السهلة / Méthode simple

1. **كليكي مرتين على / Double-clic sur** :
   ```
   importer-tous-tests-tarl.bat
   ```

2. **دخلي كلمة السر / Entre le mot de passe** :
   ```
   Password: ****
   ```

3. **تسنى / Attends** : 2-3 دقائق

4. **✅ تم / Terminé !**

---

### الطريقة اليدوية / Méthode manuelle

```bash
# دخلي هاد الأوامر / Entre ces commandes

# 1️⃣ CE1-CE2
psql -h localhost -p 5433 -U tarl_user -d tarl_assessments -f database/tests-tarl-complets-ce1-ce6.sql

# 2️⃣ CE3-CE4
psql -h localhost -p 5433 -U tarl_user -d tarl_assessments -f database/tests-tarl-ce3-ce6.sql

# 3️⃣ CE5-CE6
psql -h localhost -p 5433 -U tarl_user -d tarl_assessments -f database/tests-tarl-ce5-ce6-final.sql
```

---

## ✅ كيفاش نتأكد؟ / Comment vérifier ?

```sql
-- شحال من تست؟ / Combien de tests ?
SELECT COUNT(*) FROM placement_tests;
-- الجواب / Réponse : 6

-- شحال من سؤال؟ / Combien de questions ?
SELECT COUNT(*) FROM placement_test_questions;
-- الجواب / Réponse : 120
```

---

## 📝 شنو كاين فكل مستوى؟ / Qu'est-ce qu'il y a dans chaque niveau ?

### CE1 (الأول)
- الأعداد من 1 لـ 100 / Nombres 1-100
- الجمع والطرح / Addition et soustraction
- الأشكال (مربع، دائرة، مثلث) / Formes (carré, cercle, triangle)
- المقارنات / Comparaisons

### CE2 (الثاني)
- الأعداد لـ 1000 / Nombres jusqu'à 1000
- جدول الضرب / Tables de multiplication
- المحيط / Périmètre
- التحويلات البسيطة / Conversions simples

### CE3 (الثالث)
- الأعداد لـ 10000 / Nombres jusqu'à 10 000
- الضرب والقسمة / Multiplication et division
- المساحة / Aire
- الكسور / Fractions

### CE4 (الرابع)
- الكسور والأعداد العشرية / Fractions et décimaux
- الحساب المتقدم / Calcul avancé
- الحجم / Volume
- النسب المئوية / Pourcentages

### CE5 (الخامس)
- الجبر / Algèbre (x+5=12)
- القوى والجذور / Puissances et racines
- المعدل والوسيط / Moyenne et médiane
- فيثاغورس / Pythagore

### CE6 (السادس - الأصعب)
- الجبر المتقدم / Algèbre avancée
- المعادلات / Équations complexes
- الحجوم المتقدمة / Volumes avancés
- الإحصاء / Statistiques

---

## 🎓 كيفاش كيخدم؟ / Comment ça marche ?

1. **التلميذ يدوز الاختبار / L'élève passe le test**
   - يجاوب على الأسئلة / Répond aux questions
   - كل سؤال عندو وقت محدد / Chaque question a un temps limité

2. **النظام يصحح تلقائيا / Le système corrige automatiquement**
   - يعطي النقطة / Donne la note
   - يبين الأخطاء / Montre les erreurs

3. **الأستاذ يشوف النتائج / Le prof voit les résultats**
   - مستوى التلميذ / Niveau de l'élève
   - النقاط الضعيفة / Points faibles
   - التوصيات / Recommandations

---

## 📂 الملفات / Les fichiers

```
database/
├── tests-tarl-complets-ce1-ce6.sql      ← CE1-CE2 (33 أسئلة)
├── tests-tarl-ce3-ce6.sql               ← CE3-CE4 (40 أسئلة)
└── tests-tarl-ce5-ce6-final.sql         ← CE5-CE6 (47 أسئلة)

importer-tous-tests-tarl.bat             ← الملف باش تدخلهم كلهم
importer-tous-tests-tarl.ps1             ← PowerShell
TESTS_TARL_COMPLETS_DOCUMENTATION.md     ← التوثيق الكامل
GUIDE_RAPIDE_TESTS_TARL.md              ← هاد الملف (أنت هنا!)
```

---

## ⚠️ مهم! / Important !

### قبل ما تدخل الروائز / Avant d'importer

✅ PostgreSQL خدام؟ / PostgreSQL actif ?
```bash
psql --version
```

✅ قاعدة البيانات موجودة؟ / Base de données existe ?
```bash
psql -h localhost -p 5433 -U tarl_user -d tarl_assessments -c "SELECT 1;"
```

✅ عندك backup؟ / Tu as une sauvegarde ?
```bash
pg_dump -h localhost -p 5433 -U tarl_user tarl_assessments > backup_avant_import.sql
```

---

## 🆘 واش عندك مشكل؟ / Un problème ?

### المشكل : PostgreSQL ما كيشتغلش
**الحل / Solution** :
```bash
# ابدا PostgreSQL / Démarre PostgreSQL
pg_ctl start -D "C:\Program Files\PostgreSQL\15\data"
```

### المشكل : Mot de passe غالط
**الحل / Solution** :
- تأكد من كلمة السر / Vérifie le mot de passe
- أو غير `PGPASSWORD` في الملف .env

### المشكل : الملفات ما كينينش
**الحل / Solution** :
- تأكد أنك فالمجلد الصحيح / Vérifie que tu es dans le bon dossier
- `dir database\` واش كاينين؟

---

## 📱 الخطوات الجاية / Prochaines étapes

### ✅ تم / Fait
- [x] 120 سؤال رياضيات / 120 questions maths
- [x] 6 مستويات / 6 niveaux
- [x] بالعربية والفرنسية / Arabe et français

### 🔄 قريبا / Bientôt
- [ ] روائز الفرنسية / Tests de français
- [ ] روائز العربية / Tests d'arabe
- [ ] التطبيق مع التلاميذ / Tests avec élèves

---

## 💡 نصائح / Conseils

1. **ابدا بـ CE1** → شوف واش خدام مزيان
2. **جرب مع تلميذ واحد** → قبل ما تعممها
3. **خذ backup** → قبل كل حاجة
4. **اسأل الأساتذة** → واش الأسئلة مزيانة؟

---

## 📞 Contact

واش محتاج مساعدة؟ / Besoin d'aide ?

- 📧 Email: support@tarl-platform.ma
- 📖 Documentation complète: `TESTS_TARL_COMPLETS_DOCUMENTATION.md`

---

## ✨ ملخص / Résumé

```
إدخال بسيط → Importation simple
=====================================================
1. Double-clic sur importer-tous-tests-tarl.bat
2. كلمة السر / Mot de passe
3. تسنى 2 دقائق / Attends 2 minutes
4. ✅ 120 سؤال جاهزة! / 120 questions prêtes !
```

---

**بالتوفيق! / Bonne chance !** 🎓📚✨

---

*وثيقة باللغتين - الدارجة المغربية والفرنسية*  
*Document bilingue - Darija marocaine et français*  
*11 أكتوبر 2025 / 11 octobre 2025*


