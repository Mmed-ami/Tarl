# 👨‍🏫 GUIDE PROFESSEURS - VOIR SES ÉLÈVES PAR CLASSE

**Date** : 10 Octobre 2025  
**Système** : Plateforme TARL

---

## 📋 COMMENT ÇA MARCHE

Chaque professeur peut voir **TOUS les élèves** de **TOUTES les classes** de son niveau, organisés classe par classe.

### Exemple CE6 :
- **Salima Bougar (Maths CE6)** voit les 171 élèves des 5 classes (6AEP1 à 6AEP5)
- **Jalila Dib (Français CE6)** voit les 171 élèves des 5 classes (6AEP1 à 6AEP5)
- **Hassane Errachidi (Arabe CE6)** voit les 171 élèves des 5 classes (6AEP1 à 6AEP5)

---

## 🎯 VUE CRÉÉE : `teacher_students_view`

Une vue SQL a été créée qui contient :
- ✅ Informations du professeur
- ✅ Informations des classes
- ✅ Informations des élèves
- ✅ Informations des parents

---

## 📊 EXEMPLES POUR LES PROFESSEURS CE6

### 🔷 SALIMA BOUGAR (Maths CE6)
**Email** : salima.bougar@tarl.ma  
**Mot de passe** : bougar2025!

#### Voir toutes mes classes avec le nombre d'élèves
```sql
SELECT 
    class_name AS "Classe",
    COUNT(student_id) AS "Nombre élèves"
FROM teacher_students_view
WHERE teacher_email = 'salima.bougar@tarl.ma'
GROUP BY class_name
ORDER BY class_name;
```

**Résultat** :
| Classe | Nombre élèves |
|--------|---------------|
| 6AEP1 | 35 élèves |
| 6AEP2 | 34 élèves |
| 6AEP3 | 34 élèves |
| 6AEP4 | 34 élèves |
| 6AEP5 | 34 élèves |

#### Voir les élèves d'une classe spécifique (ex: 6AEP1)
```sql
SELECT 
    ROW_NUMBER() OVER (ORDER BY student_last_name, student_first_name) AS "N°",
    student_first_name || ' ' || student_last_name AS "Nom complet",
    student_email AS "Email",
    parent_name AS "Parent",
    parent_phone AS "Téléphone"
FROM teacher_students_view
WHERE teacher_email = 'salima.bougar@tarl.ma'
  AND class_name = '6AEP1'
ORDER BY student_last_name, student_first_name;
```

#### Voir TOUS mes élèves (toutes classes confondues)
```sql
SELECT 
    class_name AS "Classe",
    student_first_name || ' ' || student_last_name AS "Élève",
    student_email AS "Email"
FROM teacher_students_view
WHERE teacher_email = 'salima.bougar@tarl.ma'
ORDER BY class_name, student_last_name;
```

---

### 🔷 JALILA DIB (Français CE6)
**Email** : jalila.dib@tarl.ma  
**Mot de passe** : dib2025!

#### Voir toutes mes classes
```sql
SELECT 
    class_name AS "Classe",
    COUNT(student_id) AS "Nombre élèves"
FROM teacher_students_view
WHERE teacher_email = 'jalila.dib@tarl.ma'
GROUP BY class_name
ORDER BY class_name;
```

#### Voir les élèves de 6AEP2
```sql
SELECT 
    ROW_NUMBER() OVER (ORDER BY student_last_name) AS "N°",
    student_first_name || ' ' || student_last_name AS "Nom complet",
    student_email AS "Email"
FROM teacher_students_view
WHERE teacher_email = 'jalila.dib@tarl.ma'
  AND class_name = '6AEP2'
ORDER BY student_last_name;
```

---

### 🔷 HASSANE ERRACHIDI (Arabe CE6)
**Email** : hassane.errachidi@tarl.ma  
**Mot de passe** : errachidi2025!

#### Voir toutes mes classes
```sql
SELECT 
    class_name AS "Classe",
    COUNT(student_id) AS "Nombre élèves"
FROM teacher_students_view
WHERE teacher_email = 'hassane.errachidi@tarl.ma'
GROUP BY class_name
ORDER BY class_name;
```

#### Voir les élèves de 6AEP5
```sql
SELECT 
    ROW_NUMBER() OVER (ORDER BY student_last_name) AS "N°",
    student_first_name || ' ' || student_last_name AS "Nom complet",
    student_email AS "Email"
FROM teacher_students_view
WHERE teacher_email = 'hassane.errachidi@tarl.ma'
  AND class_name = '6AEP5'
ORDER BY student_last_name;
```

---

## 🎓 REQUÊTES GÉNÉRIQUES

### Pour n'importe quel professeur :

#### 1. Voir mes statistiques
```sql
SELECT 
    teacher_name AS "Professeur",
    teacher_subject AS "Matière",
    teacher_level AS "Niveau",
    COUNT(DISTINCT class_id) AS "Nb classes",
    COUNT(DISTINCT student_id) AS "Total élèves"
FROM teacher_students_view
WHERE teacher_email = 'VOTRE_EMAIL@tarl.ma'
GROUP BY teacher_name, teacher_subject, teacher_level;
```

#### 2. Voir toutes mes classes
```sql
SELECT DISTINCT
    class_name AS "Classe",
    class_size AS "Nombre d'élèves"
FROM teacher_students_view
WHERE teacher_email = 'VOTRE_EMAIL@tarl.ma'
ORDER BY class_name;
```

#### 3. Voir les élèves d'une classe
```sql
SELECT 
    student_first_name || ' ' || student_last_name AS "Élève",
    student_email AS "Email",
    parent_name AS "Parent",
    parent_phone AS "Téléphone parent"
FROM teacher_students_view
WHERE teacher_email = 'VOTRE_EMAIL@tarl.ma'
  AND class_name = 'CLASSE'
ORDER BY student_last_name;
```

#### 4. Exporter la liste de tous mes élèves
```sql
SELECT 
    class_name AS "Classe",
    student_first_name AS "Prénom",
    student_last_name AS "Nom",
    student_email AS "Email élève",
    parent_name AS "Parent",
    parent_phone AS "Téléphone",
    parent_email AS "Email parent"
FROM teacher_students_view
WHERE teacher_email = 'VOTRE_EMAIL@tarl.ma'
ORDER BY class_name, student_last_name;
```

---

## 📱 UTILISATION DANS L'APPLICATION

Dans le backend Java, vous pouvez créer un endpoint API :

```java
@GetMapping("/teacher/my-classes")
public List<ClassDTO> getMyClasses(@AuthenticationPrincipal User user) {
    // Utiliser teacher_email pour récupérer les classes
}

@GetMapping("/teacher/class/{className}/students")
public List<StudentDTO> getClassStudents(
    @PathVariable String className,
    @AuthenticationPrincipal User user
) {
    // Utiliser teacher_email et class_name pour récupérer les élèves
}
```

---

## 📊 STATISTIQUES CE6 ACTUELLES

| Professeur | Matière | Classes | Total élèves |
|------------|---------|---------|--------------|
| Salima Bougar | Mathématiques | 5 | 171 |
| Jalila Dib | Français | 5 | 171 |
| Hassane Errachidi | Arabe | 5 | 171 |

---

## 🔐 CONNEXIONS PROFESSEURS CE6

| Professeur | Email | Mot de passe |
|------------|-------|--------------|
| Salima Bougar | salima.bougar@tarl.ma | bougar2025! |
| Jalila Dib | jalila.dib@tarl.ma | dib2025! |
| Hassane Errachidi | hassane.errachidi@tarl.ma | errachidi2025! |

---

## ✅ INFORMATIONS DISPONIBLES POUR CHAQUE ÉLÈVE

Quand un professeur consulte ses élèves, il peut voir :
- ✅ Nom complet de l'élève
- ✅ Email de l'élève
- ✅ Date de naissance
- ✅ Classe assignée
- ✅ Nom du parent
- ✅ Téléphone du parent
- ✅ Email du parent

---

## 🎯 AVANTAGES DE CETTE SOLUTION

1. ✅ **Un seul point de vue** : `teacher_students_view`
2. ✅ **Automatique** : Mise à jour en temps réel
3. ✅ **Sécurisé** : Chaque prof voit uniquement ses élèves
4. ✅ **Flexible** : Filtrer par classe, trier, exporter
5. ✅ **Complet** : Toutes les infos nécessaires

---

## 📝 SCRIPT DE TEST

Pour tester rapidement, vous pouvez utiliser le script :

```bash
cd database
psql -h localhost -p 5433 -U postgres -d tarl_users \
  -c "SELECT * FROM teacher_students_view WHERE teacher_email = 'salima.bougar@tarl.ma' LIMIT 10;"
```

---

## 🔄 MÊME PRINCIPE POUR TOUS LES NIVEAUX

Cette vue fonctionne pour **TOUS les professeurs** de **TOUS les niveaux** :

- CE1 : Lamia Dreoua (Maths) voit ses 4 classes CE1
- CE2 : Fatima Zahra Zouine (Maths) voit ses 4 classes CE2
- CE3 : Jalal Harouch (Maths) voit ses 4 classes CE3
- CE4 : Rabia Belahcen (Maths) voit ses 4 classes CE4
- CE5 : Rachid Mamoun (Maths) voit ses 4 classes CE5
- CE6 : Salima Bougar (Maths) voit ses 5 classes CE6

Et pareil pour les profs de Français et Arabe !

---

**Créé le** : 10 Octobre 2025  
**Vue SQL** : `teacher_students_view`  
**Statut** : ✅ OPÉRATIONNEL

