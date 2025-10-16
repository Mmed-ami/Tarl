# 📚 Import de 600 Élèves TARL

## 🎯 Objectif
Ce guide vous permet d'importer 600 élèves avec leurs coordonnées complètes dans la plateforme TARL.

## 📋 Données importées

Chaque élève contient :
- **Compte utilisateur** : email et mot de passe
- **Informations personnelles** : nom, prénom, date de naissance
- **Niveau scolaire** : CE1 à CE6 (100 élèves par niveau)
- **Coordonnées parentales** : nom, téléphone, email du parent
- **Adresse** : quartier à Rabat
- **Contact d'urgence** : numéro de téléphone
- **Informations médicales** : allergies ou conditions
- **Statut** : ACTIVE

## 🚀 Méthode 1 : Script automatique (RECOMMANDÉ)

### Windows PowerShell :
```powershell
.\importer-600-eleves.ps1
```

### Windows CMD :
```cmd
importer-600-eleves.bat
```

## 🔧 Méthode 2 : Commandes manuelles

### Étape 1 : Ajouter les colonnes manquantes
```bash
docker cp add_missing_columns.sql tarl_postgres:/tmp/
docker exec -it tarl_postgres psql -U postgres -d tarl_users -f /tmp/add_missing_columns.sql
```

### Étape 2 : Importer les 600 élèves
```bash
docker cp create_600_students_complete.sql tarl_postgres:/tmp/
docker exec -it tarl_postgres psql -U postgres -d tarl_users -f /tmp/create_600_students_complete.sql
```

### Étape 3 : Vérifier l'import
```bash
docker exec -it tarl_postgres psql -U postgres -d tarl_users -c "SELECT COUNT(*) FROM users WHERE role = 'STUDENT';"
docker exec -it tarl_postgres psql -U postgres -d tarl_users -c "SELECT class_level, COUNT(*) as nombre FROM students GROUP BY class_level ORDER BY class_level;"
```

## 📊 Structure des données

### Format Email
```
prenom.nom####@tarl.ma
```
Exemples :
- `ilyas.alami0001@tarl.ma`
- `sofia.bennani0234@tarl.ma`

### Format Mot de passe
```
nom2025!
```
Exemples :
- `alami2025!`
- `bennani2025!`

### Répartition par niveau

| Niveau | Nombre d'élèves | Âge moyen |
|--------|----------------|-----------|
| CE1    | 100            | 7 ans     |
| CE2    | 100            | 8 ans     |
| CE3    | 100            | 9 ans     |
| CE4    | 100            | 10 ans    |
| CE5    | 100            | 11 ans    |
| CE6    | 100            | 12 ans    |

## 📝 Exemple de données élève

```json
{
  "email": "ilyas.alami0001@tarl.ma",
  "password": "alami2025!",
  "firstName": "Ilyas",
  "lastName": "Alami",
  "dateOfBirth": "2018-05-09",
  "classLevel": "CE1",
  "school": "École TARL",
  "parentName": "Amina",
  "parentPhone": "0641068855",
  "parentEmail": "parent.ilyas0001@gmail.com",
  "address": "Ain Sbaâ, Rabat",
  "emergencyContact": "0622585320",
  "medicalInfo": "Diabète",
  "enrollmentDate": "2020-11-18",
  "status": "ACTIVE"
}
```

## 🔍 Vérification après import

Pour vérifier que l'import s'est bien déroulé :

```sql
-- Nombre total d'élèves
SELECT COUNT(*) FROM students;

-- Répartition par niveau
SELECT class_level, COUNT(*) as nombre 
FROM students 
GROUP BY class_level 
ORDER BY class_level;

-- Vérifier quelques élèves
SELECT s.first_name, s.last_name, s.class_level, u.email 
FROM students s 
JOIN users u ON s.user_id = u.id 
LIMIT 10;
```

## ⚠️ En cas d'erreur

Si l'import échoue :

1. **Vérifier que Docker est lancé**
   ```bash
   docker ps
   ```

2. **Vérifier que PostgreSQL est accessible**
   ```bash
   docker exec -it tarl_postgres psql -U postgres -d tarl_users -c "SELECT 1;"
   ```

3. **Supprimer les données partielles et recommencer**
   ```sql
   DELETE FROM students WHERE id > 10;
   DELETE FROM users WHERE role = 'STUDENT' AND id > 15;
   ```

## 📦 Fichiers générés

- `add_missing_columns.sql` - Ajoute les colonnes manquantes
- `create_600_students_complete.sql` - Données des 600 élèves
- `generate_600_students_complete.py` - Script Python générateur
- `importer-600-eleves.bat` - Script d'import Windows
- `importer-600-eleves.ps1` - Script d'import PowerShell

## ✅ Après l'import

Une fois l'import terminé, vous pouvez :
- ✅ Vous connecter avec n'importe quel élève
- ✅ Voir les 600 élèves dans le dashboard
- ✅ Les répartir dans des classes
- ✅ Leur assigner des tests

## 🎓 Prochaines étapes

1. **Répartir les élèves dans des classes** (4 groupes par niveau)
2. **Assigner des enseignants** aux classes
3. **Lancer les tests de positionnement**

---

**Note** : Les mots de passe sont stockés en texte clair selon votre configuration (format: `nom2025!`)

