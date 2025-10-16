# تشخيص خطأ صفحة TARL Test

## 🔍 **كيفية تشخيص المشكل:**

### 1. **افتح Console في المتصفح:**
- اضغط F12
- انتقل إلى تبويب "Console"
- امسح المحتوى (Clear Console)

### 2. **جرب الاختبار مرة أخرى:**
- اذهب إلى المنصة
- اضغط على "Mathématiques CE6"
- اضغط "Commencer le Test"

### 3. **تحقق من الرسائل في Console:**
ابحث عن هذه الرسائل:

```javascript
// رسائل التشخيص:
Initializing test with: { testId: "math_ce6_comprehensive_test", subject: "math", gradeLevel: "CE6" }
Found test: [object Object] ou null
TEST_BANK structure: ["arabic", "math", "french"]
Math tests available: ["CE2", "CE3", "CE4", "CE5", "CE6"]
```

### 4. **إذا كان الاختبار غير موجود:**
```javascript
Trying alternative approaches...
Alternative test found: [object Object] ou null
```

## 🛠️ **الحلول المحتملة:**

### **الحل 1: إذا كانت البيانات مفقودة**
```javascript
// إذا رأيت:
Données manquantes: testId=undefined, subject=undefined, gradeLevel=undefined
```
**الحل:** تأكد من أن البيانات تُرسل بشكل صحيح من StudentHomePage

### **الحل 2: إذا كان الاختبار غير موجود**
```javascript
// إذا رأيت:
Test non trouvé pour math niveau CE6 ID math_ce6_comprehensive_test
```
**الحل:** تأكد من أن TEST_BANK.math.CE6 يحتوي على الاختبار

### **الحل 3: إذا كان هناك خطأ في الاستيراد**
```javascript
// إذا رأيت:
TEST_BANK structure: []
```
**الحل:** تأكد من أن TEST_BANK يتم استيراده بشكل صحيح

## 📝 **البيانات المتوقعة:**

### **البيانات المرسلة:**
```javascript
{
  testId: "math_ce6_comprehensive_test",
  subject: "math", 
  gradeLevel: "CE6"
}
```

### **البنية المتوقعة في TEST_BANK:**
```javascript
TEST_BANK = {
  math: {
    CE6: [
      {
        id: "math_ce6_comprehensive_test",
        title: "Test de Positionnement - Mathématiques CE6",
        items: [...],
        maxDuration: 45
      }
    ]
  }
}
```

## 🚀 **الخطوات التالية:**

1. **تحقق من Console** وأرسل لي الرسائل التي تظهر
2. **تأكد من البيانات** المرسلة
3. **تحقق من بنية TEST_BANK** في Console

## 📞 **إذا استمر المشكل:**
أرسل لي:
1. لقطة شاشة من Console
2. رسائل الخطأ التي تظهر
3. الرابط الذي تستخدمه

---

**تاريخ التشخيص:** 2025-10-01  
**الحالة:** 🔍 في انتظار التشخيص
