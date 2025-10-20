# 🛡️ Guide de Vérification des Élèves par Niveau

## ⚠️ SÉCURITÉ GARANTIE

Ce guide utilise **uniquement des opérations de LECTURE**. Aucune donnée ne sera modifiée, supprimée ou altérée.

---

## 📋 Fichiers Disponibles

### 1. **verifier_eleves_LECTURE_SEULE.sql** ✅ RECOMMANDÉ
- **Mode** : Lecture seule (100% sécurisé)
- **Actions** : Affiche les listes d'élèves par niveau
- **Modifications** : AUCUNE
- **Usage** : Consultation uniquement

### 2. **verifier_eleves_par_niveau.sql** ⚠️ AVEC CRÉATION D'OBJETS
- **Mode** : Lecture + Création de vues/tables
- **Actions** : Crée des vues et une table de statistiques
- **Modifications** : Crée de nouveaux objets (pas de modification des données existantes)
- **Usage** : Si vous voulez des vues permanentes

---

## 🚀 Méthode 1 : Vérification Rapide (RECOMMANDÉ)

### Avec le fichier .bat (Windows)

```batch
cd database
LANCER_VERIFICATION_ELEVES.bat
```

✅ **Avantages** :
- Un double-clic suffit
- Mode lecture seule garanti
- Interface claire et guidée

### Avec psql directement

```bash
psql -U postgres -d tarl_users -f verifier_eleves_LECTURE_SEULE.sql
```

---

## 📊 Ce Que Vous Obtiendrez

### 1. **Statistiques Globales**
- Nombre total d'élèves
- Répartition par statut (ACTIVE, INACTIVE, etc.)

### 2. **Répartition par Niveau**
```
Niveau | Total | Actifs | Inactifs | %
-------|-------|--------|----------|----
CE1    |   25  |   23   |    2     | 20%
CE2    |   28  |   26   |    2     | 22%
CE3    |   24  |   22   |    2     | 19%
CE4    |   22  |   20   |    2     | 17%
CE5    |   18  |   16   |    2     | 14%
CE6    |   10  |   10   |    0     | 8%
```

### 3. **Listes Détaillées par Niveau**

Pour chaque niveau (CE1 à CE6), vous verrez :
- ID de l'élève
- Nom et Prénom
- Email
- Statut
- Date d'inscription

**Exemple pour CE6** :
```
ID  | Nom      | Prénom  | Email                          | Statut | Date inscription
----|----------|---------|--------------------------------|--------|------------------
123 | ALAMI    | Ahmed   | alami.ahmed-etudiant@tarl.ma   | ACTIVE | 2024-09-01
124 | BENNANI  | Fatima  | bennani.fatima-etudiant@tarl.ma| ACTIVE | 2024-09-01
```

### 4. **Résumé Final**
- Tableau récapitulatif complet
- Total général avec pourcentages

---

## 🔧 Méthode 2 : Avec Création de Vues (Optionnel)

Si vous voulez créer des **vues permanentes** pour faciliter les futures consultations :

```bash
psql -U postgres -d tarl_users -f verifier_eleves_par_niveau.sql
```

### Objets Créés

1. **Vue `students_by_level`**
   ```sql
   SELECT * FROM students_by_level WHERE niveau_administratif = 'CE6';
   ```

2. **Table `level_statistics`**
   ```sql
   SELECT * FROM level_statistics;
   ```

3. **Fonction `get_students_by_level(level)`**
   ```sql
   SELECT * FROM get_students_by_level('CE6');
   ```

4. **Vue `export_students_by_level`**
   ```sql
   SELECT * FROM export_students_by_level WHERE niveau = 'CE6';
   ```

---

## 📤 Export des Données (Si Nécessaire)

### Export en CSV par niveau

```sql
-- Dans psql
\copy (SELECT * FROM students s INNER JOIN users u ON s.user_id = u.id WHERE s.class_level = 'CE1') TO 'eleves_ce1.csv' WITH CSV HEADER
\copy (SELECT * FROM students s INNER JOIN users u ON s.user_id = u.id WHERE s.class_level = 'CE2') TO 'eleves_ce2.csv' WITH CSV HEADER
\copy (SELECT * FROM students s INNER JOIN users u ON s.user_id = u.id WHERE s.class_level = 'CE3') TO 'eleves_ce3.csv' WITH CSV HEADER
\copy (SELECT * FROM students s INNER JOIN users u ON s.user_id = u.id WHERE s.class_level = 'CE4') TO 'eleves_ce4.csv' WITH CSV HEADER
\copy (SELECT * FROM students s INNER JOIN users u ON s.user_id = u.id WHERE s.class_level = 'CE5') TO 'eleves_ce5.csv' WITH CSV HEADER
\copy (SELECT * FROM students s INNER JOIN users u ON s.user_id = u.id WHERE s.class_level = 'CE6') TO 'eleves_ce6.csv' WITH CSV HEADER
```

---

## 🔍 Requêtes SQL Utiles

### Compter les élèves par niveau
```sql
SELECT class_level, COUNT(*) as total
FROM students
WHERE status = 'ACTIVE'
GROUP BY class_level
ORDER BY class_level;
```

### Liste des élèves d'un niveau spécifique
```sql
SELECT s.id, s.last_name, s.first_name, u.email
FROM students s
INNER JOIN users u ON s.user_id = u.id
WHERE s.class_level = 'CE6'
  AND s.status = 'ACTIVE'
ORDER BY s.last_name, s.first_name;
```

### Statistiques détaillées
```sql
SELECT 
    class_level,
    COUNT(*) as total,
    COUNT(CASE WHEN status = 'ACTIVE' THEN 1 END) as actifs,
    ROUND(AVG(EXTRACT(YEAR FROM AGE(date_of_birth))), 1) as age_moyen
FROM students
GROUP BY class_level;
```

---

## ✅ Garanties de Sécurité

### ✅ Ce qui est fait
- **SELECT** uniquement (lecture des données)
- Affichage des informations
- Comptage et statistiques

### ❌ Ce qui n'est PAS fait
- Aucun **UPDATE** (modification)
- Aucun **DELETE** (suppression)
- Aucun **INSERT** dans les tables existantes
- Aucune altération des données élèves

### ⚠️ Création d'objets (script complet uniquement)
Le script `verifier_eleves_par_niveau.sql` crée :
- Des **vues** (virtuelles, pas de données dupliquées)
- Une **table de statistiques** (nouvelle table, ne touche pas aux existantes)
- Des **fonctions** (helper functions pour requêtes)

**Ces créations sont non-destructives et optionnelles.**

---

## 🆘 Support

### En cas de problème

1. **Vérifier la connexion**
   ```bash
   psql -U postgres -d tarl_users -c "SELECT COUNT(*) FROM students;"
   ```

2. **Vérifier que la table students existe**
   ```bash
   psql -U postgres -d tarl_users -c "\dt students"
   ```

3. **Voir les niveaux disponibles**
   ```bash
   psql -U postgres -d tarl_users -c "SELECT DISTINCT class_level FROM students;"
   ```

---

## 📞 Contact

Pour toute question ou problème, contactez l'administrateur système.

**Date de création** : 17 Octobre 2025  
**Version** : 1.0 - Mode Lecture Seule Sécurisé

