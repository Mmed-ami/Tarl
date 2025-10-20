# 📚 Guide d'Import des Élèves depuis le CSV

## 🎯 Situation

Vous avez **826 élèves** dans un fichier CSV qui ne sont **pas encore** dans la base de données PostgreSQL.

### État Actuel

```
📁 Fichier CSV
   Chemin : archive/fichiers-csv/donnees_etudiants_complet.csv
   Élèves : 826
   Format email : D{numéro}@tarl.ma
   Exemple : D182120393@tarl.ma (محمد أبرهان)
   
💾 Base de Données
   Table : students
   Élèves actuels : 61 seulement
   Format email : nom.prenom@tarl.ma
```

---

## 🚀 Importer les Élèves

### Méthode 1 : Double-clic (Recommandé)

```
1. Aller dans : database/
2. Double-cliquer sur : IMPORTER_ELEVES_CSV.bat
3. Lire les informations
4. Appuyer sur une touche pour confirmer
5. Attendre la fin de l'import
```

### Méthode 2 : Ligne de commande

```bash
cd database
psql -U postgres -d tarl_users -f importer_eleves_depuis_csv.sql
```

---

## 📊 Ce Qui Sera Créé

### Pour chaque élève du CSV :

1. **Un compte utilisateur** dans la table `users`
   - Email : celui du CSV (ex: D182120393@tarl.ma)
   - Mot de passe : `tarl2025!` (par défaut)
   - Rôle : STUDENT
   - Statut : ACTIVE

2. **Un profil élève** dans la table `students`
   - Prénom et Nom (en arabe)
   - Date de naissance
   - Niveau (class_level) : CE1, CE2, CE3, CE4, CE5, ou CE6
   - École : Ecole APG
   - Statut : ACTIVE

---

## 🔒 Sécurité

### ✅ Ce qui est fait
- Vérification si l'email existe déjà (évite les doublons)
- Les élèves déjà existants sont ignorés
- Transaction sécurisée
- Table temporaire pour l'import

### ⚠️ À Noter
- Mot de passe par défaut : `tarl2025!`
- **Recommandation** : Demander aux élèves de changer leur mot de passe à la première connexion
- Les 61 élèves existants ne seront PAS supprimés ni modifiés

---

## 📈 Résultat Attendu

Après l'import, vous devriez avoir :

```
CE1 : ~XXX élèves
CE2 : ~XXX élèves  
CE3 : ~XXX élèves
CE4 : ~XXX élèves
CE5 : ~XXX élèves
CE6 : ~131 élèves (dont محمد أبرهان)

TOTAL : ~887 élèves (61 existants + 826 nouveaux)
```

---

## 🔍 Vérifier Après l'Import

### Compter les élèves par niveau

```sql
SELECT class_level, COUNT(*) 
FROM students 
GROUP BY class_level 
ORDER BY class_level;
```

### Voir les élèves CE6

```sql
SELECT s.id, s.first_name, s.last_name, u.email
FROM students s
INNER JOIN users u ON s.user_id = u.id
WHERE s.class_level = 'CE6'
ORDER BY s.last_name
LIMIT 10;
```

### Chercher محمد أبرهان

```sql
SELECT s.*, u.email
FROM students s
INNER JOIN users u ON s.user_id = u.id
WHERE u.email = 'D182120393@tarl.ma';
```

---

## ⚙️ Configuration

### Chemin du CSV

Le script utilise le chemin :
```
D:/STIDRAK/Plateforme_Tarl/archive/fichiers-csv/donnees_etudiants_complet.csv
```

Si votre CSV est ailleurs, modifiez la ligne dans `importer_eleves_depuis_csv.sql` :

```sql
\copy temp_students_csv FROM 'VOTRE_CHEMIN_ICI' WITH CSV HEADER ENCODING 'UTF8';
```

---

## 🆘 Résolution de Problèmes

### Erreur : "File not found"

Le fichier CSV n'est pas trouvé. Vérifiez le chemin :
```bash
dir archive\fichiers-csv\donnees_etudiants_complet.csv
```

### Erreur : "Duplicate key"

Un élève avec le même email existe déjà. C'est normal, il sera simplement ignoré.

### Problème d'encodage

Si les noms arabes ne s'affichent pas bien :
```sql
-- Vérifier l'encodage de la base
SHOW server_encoding;  -- Devrait être UTF8

-- Vérifier l'encodage du CSV
-- Le fichier doit être en UTF-8
```

---

## 📝 Notes Importantes

1. **Backup recommandé** avant l'import :
   ```bash
   pg_dump -U postgres tarl_users > backup_avant_import.sql
   ```

2. **Temps d'import** : ~1-2 minutes pour 826 élèves

3. **Mot de passe** : Tous les élèves auront le même mot de passe initial (`tarl2025!`)

4. **Niveaux valides** : CE1, CE2, CE3, CE4, CE5, CE6

---

## ✅ Après l'Import

1. **Vérifier les données** :
   ```bash
   cd database
   LANCER_VERIFICATION_ELEVES.bat
   ```

2. **Tester une connexion** :
   - Email : D182120393@tarl.ma
   - Mot de passe : tarl2025!

3. **Créer les vues** (optionnel) :
   ```bash
   psql -U postgres -d tarl_users -f verifier_eleves_par_niveau.sql
   ```

---

**Date de création** : 17 Octobre 2025  
**Fichier source** : donnees_etudiants_complet.csv (826 élèves)

