# 🎓 SYSTÈME D'AFFECTATION DES ÉQUIPES PÉDAGOGIQUES

**Date :** 10 octobre 2025  
**École :** APG - École TARL  
**Année scolaire :** 2024-2025

---

## ✅ SYSTÈME MIS EN PLACE

### 📊 **Structure d'organisation :**

Chaque **NIVEAU** dispose d'une **ÉQUIPE PÉDAGOGIQUE** composée de 3 enseignants :
- 1 Professeur de **Mathématiques**
- 1 Professeur de **Français**
- 1 Professeur d'**Arabe**

Cette équipe enseigne à **TOUTES les classes** de son niveau.

---

## 👥 ÉQUIPES PÉDAGOGIQUES PAR NIVEAU

### 📚 **CE1 - 5 classes**
```
CE1 (5 classes: 1APG-1, 1APG-2, 1APG-3, 1APG-4, 1APG-5)
├── 📐 Mathématiques : Rachid Mamoun (rachid.mamoun-teacher@tarl.ma)
├── 📖 Français      : Loubna Mansouri (loubna.mansouri-teacher@tarl.ma)
└── 📝 Arabe         : Hanane Mani (hanane.mani-teacher@tarl.ma)
```

### 📚 **CE2 - 5 classes**
```
CE2 (5 classes: 2APG-1, 2APG-2, 2APG-3, 2APG-4, 2APG-5)
├── 📐 Mathématiques : Lamia Dreoua (lamia.dreoua-teacher@tarl.ma)
├── 📖 Français      : Azzedine Alaoui (azzedine.alaoui-teacher@tarl.ma)
└── 📝 Arabe         : Imane Loghzal (imane.loghzal-teacher@tarl.ma)
```

### 📚 **CE3 - 5 classes**
```
CE3 (5 classes: 3APG-1, 3APG-2, 3APG-3, 3APG-4, 3APG-5)
├── 📐 Mathématiques : Rabia Belahcen (rabia.belahcen-teacher@tarl.ma)
├── 📖 Français      : Imane Mssili (imane.mssili-teacher@tarl.ma)
└── 📝 Arabe         : Nadia Hanim (nadia.hanim-teacher@tarl.ma)
```

### 📚 **CE4 - 5 classes**
```
CE4 (5 classes: 4APG-1, 4APG-2, 4APG-3, 4APG-4, 4APG-5)
├── 📐 Mathématiques : Jalal Harouch (jalal.harouch-teacher@tarl.ma)
├── 📖 Français      : Hajiba Meliani (hajiba.meliani-teacher@tarl.ma)
└── 📝 Arabe         : Hanae Kadibouzaid (hanae.kadibouzaid-teacher@tarl.ma)
```

### 📚 **CE5 - 5 classes**
```
CE5 (5 classes: 5APG-1, 5APG-2, 5APG-3, 5APG-4, 5APG-5)
├── 📐 Mathématiques : Fatima Zahra Zouine (fatima.zahra.zouine-teacher@tarl.ma)
├── 📖 Français      : Jalila Dib (jalila.dib-teacher@tarl.ma)
└── 📝 Arabe         : Mohammed Chahidi (mohammed.chahidi-teacher@tarl.ma)
```

### 📚 **CE6 - 5 classes**
```
CE6 (5 classes: 6APG-1, 6APG-2, 6APG-3, 6APG-4, 6APG-5)
├── 📐 Mathématiques : Salima Bougar (salima.bougar-teacher@tarl.ma)
├── 📖 Français      : Oumaima Eljaouhari (oumaima.eljaouhari-teacher@tarl.ma)
└── 📝 Arabe         : Abdelali Affane (abdelali.affane-teacher@tarl.ma)
```

---

## 📊 STATISTIQUES GLOBALES

| Statistique | Valeur |
|------------|--------|
| **Nombre total de niveaux** | 6 (CE1 → CE6) |
| **Nombre total d'équipes** | 6 |
| **Nombre total de classes** | 30 |
| **Nombre total d'enseignants** | 18 |
| **Enseignants par équipe** | 3 |
| **Classes par niveau** | 5 |

---

## 🗄️ STRUCTURE DE LA BASE DE DONNÉES

### Table créée : `level_teams`
```sql
- id (PK)
- level (CE1-CE6)
- math_teacher_id (FK → teachers)
- french_teacher_id (FK → teachers)
- arabic_teacher_id (FK → teachers)
- academic_year (2024-2025)
```

### Vues créées :

1. **`team_summary`** : Vue d'ensemble des équipes par niveau
2. **`class_team_assignments`** : Affectations détaillées classe par classe

---

## 📁 FICHIERS GÉNÉRÉS

✅ **AFFECTATIONS_EQUIPES_PEDAGOGIQUES_20251010.xlsx**
- Feuille 1 : Vue d'ensemble des 6 équipes
- Feuille 2 : Affectations détaillées des 30 classes
- Feuille 3 : Contacts de tous les enseignants

✅ **create_level_teams.sql**
- Script SQL de création du système

---

## 🎯 AVANTAGES DU SYSTÈME

✅ **Organisation claire** : 1 équipe = 1 niveau  
✅ **Flexibilité** : Facile d'ajouter/modifier des classes  
✅ **Cohérence pédagogique** : Mêmes enseignants pour toutes les classes d'un niveau  
✅ **Suivi simplifié** : Les enseignants connaissent tous leurs élèves du niveau  
✅ **Collaboration renforcée** : L'équipe peut coordonner ses approches pédagogiques  

---

## 🔄 REQUÊTES UTILES

### Trouver les professeurs d'une classe :
```sql
SELECT * FROM class_team_assignments 
WHERE class_name = '3APG-2';
```

### Voir toutes les classes d'un enseignant :
```sql
SELECT c.* FROM classes c
JOIN level_teams lt ON c.level = lt.level
JOIN teachers t ON lt.math_teacher_id = t.id
WHERE t.first_name = 'Rachid' AND t.last_name = 'Mamoun';
```

### Modifier une équipe :
```sql
UPDATE level_teams 
SET french_teacher_id = (SELECT id FROM teachers WHERE ...)
WHERE level = 'CE1';
```

---

## ✨ MISSION ACCOMPLIE !

Le système d'affectation des équipes pédagogiques est maintenant **opérationnel** et **intégré** à la base de données TARL !

**Chaque équipe peut maintenant gérer efficacement toutes les classes de son niveau ! 🎓**

---

*Généré automatiquement le 10 octobre 2025*

