# 🔧 SOLUTION : Problème de 3 questions au lieu de 30

## 🚨 **PROBLÈME IDENTIFIÉ**

Vous ne voyez que **3 questions** au lieu de **30** lors du passage d'un test CE6.

## 🔍 **CAUSE**

La base de données contient bien 30 questions pour chaque matière CE6, MAIS :
- La plupart des questions ont le champ `is_active = FALSE` ou `NULL`
- Le backend filtre les questions avec `WHERE q.isActive = true`
- Donc seules 3 questions actives sont retournées

## ✅ **SOLUTION RAPIDE**

### Méthode 1 : Double-clic (Recommandé) ⚡
```bash
1. Aller dans le dossier : database/
2. Double-cliquer sur : ACTIVER_QUESTIONS_CE6.bat
3. Attendre la fin de l'exécution
4. C'est fait ! ✅
```

### Méthode 2 : PowerShell
```powershell
cd database
$env:PGPASSWORD="SecureP@ssw0rd2023"
psql -h localhost -p 5433 -U postgres -d tarl_assessments -f FIX_ACTIVER_QUESTIONS_CE6.sql
```

### Méthode 3 : SQL Direct
```sql
UPDATE questions 
SET is_active = TRUE
WHERE objective_id IN (
    SELECT o.id 
    FROM objectives o
    JOIN placement_tests pt ON o.placement_test_id = pt.id
    WHERE pt.level = 'CE6'
);
```

---

## 📊 **VÉRIFICATION**

### Avant le correctif :
```
Mathématiques CE6 : 3 questions actives / 30 total  ❌
Français CE6      : 3 questions actives / 30 total  ❌
Arabe CE6         : 3 questions actives / 30 total  ❌
```

### Après le correctif :
```
Mathématiques CE6 : 30 questions actives / 30 total  ✅
Français CE6      : 30 questions actives / 30 total  ✅
Arabe CE6         : 30 questions actives / 30 total  ✅
```

---

## 🧪 **TESTER**

1. **Exécuter le correctif** (une des méthodes ci-dessus)
2. **Redémarrer le backend** (si nécessaire)
3. **Se connecter** avec : `test.eleve@tarl.ma` / `test2025!`
4. **Passer un test** de Mathématiques CE6
5. **Vérifier** : Vous devriez maintenant voir **30 questions** au lieu de 3 ! 🎉

---

## 🔍 **DÉTAILS TECHNIQUES**

### Pourquoi ce problème ?

1. **Schéma SQL définit** : `is_active BOOLEAN NOT NULL DEFAULT TRUE`
2. **Mais** : Les questions ont été insérées AVANT cette modification
3. **Résultat** : Anciennes questions ont `is_active = NULL` ou `false`
4. **Backend filtre** : `WHERE q.isActive = true` → ne retourne que 3 questions

### Requête backend (QuestionRepository.java) :
```java
@Query("SELECT q FROM Question q " +
       "JOIN q.objective obj " +
       "WHERE obj.placementTest.id = :testId " +
       "AND q.isActive = true " +  // ← Filtre ici !
       "ORDER BY obj.objectiveNumber ASC, q.difficultyOrder ASC")
List<Question> findActiveByPlacementTestId(@Param("testId") Long testId);
```

### Script SQL d'import (problème) :
```sql
-- MANQUE le champ is_active dans les INSERT !
INSERT INTO questions (objective_id, question_text, ...)
VALUES (...);
-- is_active n'est pas spécifié → prend la valeur par défaut
-- Si la colonne n'avait pas de défaut à ce moment → NULL
```

---

## 🚀 **PRÉVENTION FUTURE**

Pour éviter ce problème à l'avenir :

1. **Toujours inclure `is_active`** dans les scripts d'import :
```sql
INSERT INTO questions (
    objective_id, 
    question_text, 
    is_active,  -- ✅ Ajouter ceci
    ...
) VALUES (
    ...,
    TRUE,  -- ✅ Spécifier TRUE
    ...
);
```

2. **Vérifier après chaque import** :
```sql
SELECT 
    COUNT(*) as total,
    SUM(CASE WHEN is_active THEN 1 ELSE 0 END) as actives
FROM questions 
WHERE objective_id IN (
    SELECT id FROM objectives WHERE placement_test_id = 1
);
```

---

## 📞 **BESOIN D'AIDE ?**

Si le problème persiste après avoir exécuté le correctif :

1. Vérifiez que Docker est en cours d'exécution
2. Vérifiez que PostgreSQL est accessible (port 5433)
3. Vérifiez les logs de la base de données
4. Redémarrez le service backend

---

**✅ Une fois le correctif appliqué, tous les tests CE6 afficheront 30 questions !** 🎉

