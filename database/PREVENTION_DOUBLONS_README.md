# 🛡️ Prévention des Doublons d'Élèves

## 📋 Vue d'ensemble

Ce système empêche la création de doublons d'élèves dans la base de données **tarl_users**. Il garantit qu'un utilisateur ne peut avoir qu'un seul profil d'élève.

## 🎯 Objectifs

1. **Détecter** les doublons existants dans la base de données
2. **Nettoyer** les doublons en gardant le plus récent
3. **Empêcher** la création future de doublons via des contraintes SQL
4. **Protéger** l'intégrité des données

---

## 📁 Fichiers du Système

### Scripts SQL
- **`prevent-duplicate-students.sql`** - Script principal de prévention des doublons
- **`verifier-doublons.sql`** - Script de vérification uniquement (ne supprime rien)

### Scripts d'Exécution
- **`executer-prevention-doublons.bat`** - Script batch Windows
- **`executer-prevention-doublons.ps1`** - Script PowerShell
- **`verifier-doublons.bat`** - Vérification rapide des doublons

### Documentation
- **`PREVENTION_DOUBLONS_README.md`** - Ce fichier

---

## 🚀 Utilisation

### Option 1: Exécution Automatique (Recommandé)

**Double-cliquez simplement sur:**
```
database/executer-prevention-doublons.bat
```

Le script va:
1. ✅ Vérifier que Docker est actif
2. ✅ Vérifier que PostgreSQL est disponible
3. ✅ Détecter les doublons
4. ✅ Sauvegarder les doublons dans une table de backup
5. ✅ Supprimer les doublons
6. ✅ Ajouter les contraintes d'unicité
7. ✅ Afficher un rapport détaillé

### Option 2: Vérification Seule (Sans Suppression)

Pour vérifier s'il y a des doublons **SANS** les supprimer:
```
database/verifier-doublons.bat
```

### Option 3: Exécution Manuelle

```powershell
# Depuis le dossier database
cd database
.\executer-prevention-doublons.ps1
```

---

## 🔍 Types de Doublons Détectés

### 1. Doublons par `user_id`
**Le plus critique** - Un utilisateur avec plusieurs profils d'élève.

```sql
Exemple:
user_id | first_name | last_name | id
--------|------------|-----------|----
  123   | Ahmed      | Alami     | 1
  123   | Ahmed      | Alami     | 2  ← DOUBLON!
```

### 2. Doublons par Nom + Date de Naissance
Élèves avec même nom, prénom et date de naissance.

```sql
Exemple:
first_name | last_name | date_of_birth | user_id
-----------|-----------|---------------|--------
  Ahmed    | Alami     | 2010-05-15    | 123
  Ahmed    | Alami     | 2010-05-15    | 456  ← Possible doublon
```

### 3. Doublons par Nom + Niveau
Élèves avec même nom et niveau (moins critique).

```sql
Exemple:
first_name | last_name | class_level | user_id
-----------|-----------|-------------|--------
  Ahmed    | Alami     | CE6         | 123
  Ahmed    | Alami     | CE6         | 456  ← À vérifier
```

---

## 🛠️ Contraintes Appliquées

### Contrainte Principale
```sql
ALTER TABLE students
ADD CONSTRAINT students_user_id_unique UNIQUE (user_id);
```

Cette contrainte garantit que:
- ✅ Un `user_id` ne peut apparaître qu'une seule fois dans la table `students`
- ✅ Toute tentative de création d'un doublon sera **automatiquement rejetée**
- ✅ L'erreur sera clairement indiquée à l'utilisateur/application

### Index Unique
```sql
CREATE UNIQUE INDEX idx_students_user_id_unique ON students(user_id);
```

Cet index:
- ⚡ Améliore les performances des recherches
- 🔒 Renforce la contrainte d'unicité
- 📊 Optimise les requêtes JOIN sur `user_id`

---

## 📊 Rapport d'Exécution

Après l'exécution, vous verrez un rapport détaillé:

```
========================================
RÉSUMÉ DE L'OPÉRATION
========================================
Doublons sauvegardés: 15
Élèves uniques restants: 618
Total enregistrements: 618
========================================
```

### Interprétation:
- **Doublons sauvegardés** - Nombre d'enregistrements en double supprimés
- **Élèves uniques** - Nombre d'élèves uniques (par user_id)
- **Total enregistrements** - Doit être égal à "Élèves uniques" si tout est correct

---

## 💾 Table de Backup

Les doublons supprimés sont sauvegardés dans:
```sql
students_duplicates_backup
```

### Structure de la Table:
| Colonne          | Type      | Description                           |
|------------------|-----------|---------------------------------------|
| id               | BIGINT    | ID de l'élève supprimé               |
| user_id          | BIGINT    | user_id de l'élève                   |
| first_name       | VARCHAR   | Prénom                                |
| last_name        | VARCHAR   | Nom                                   |
| date_of_birth    | DATE      | Date de naissance                     |
| class_level      | VARCHAR   | Niveau de classe                      |
| school           | VARCHAR   | École                                 |
| created_at       | TIMESTAMP | Date de création originale            |
| backup_date      | TIMESTAMP | Date de sauvegarde                    |
| reason           | TEXT      | Raison de la suppression              |

### Consulter les Doublons Sauvegardés:
```sql
SELECT * FROM students_duplicates_backup ORDER BY backup_date DESC;
```

Ou via Docker:
```bash
docker exec -it plateforme_tarl-postgres-1 psql -U postgres -d tarl_users -c "SELECT * FROM students_duplicates_backup;"
```

---

## 🔧 Récupération d'un Doublon

Si vous avez supprimé un élève par erreur:

```sql
-- 1. Vérifier le backup
SELECT * FROM students_duplicates_backup WHERE id = 123;

-- 2. Restaurer (ATTENTION: vérifier qu'il n'y aura pas de nouveau doublon)
INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school)
SELECT user_id, first_name, last_name, date_of_birth, class_level, school
FROM students_duplicates_backup
WHERE id = 123;
```

⚠️ **ATTENTION**: La restauration échouera s'il existe déjà un élève avec le même `user_id` (c'est normal, c'est la protection anti-doublon qui fonctionne).

---

## 🧪 Tests et Vérifications

### Vérifier l'Absence de Doublons
```sql
-- Vérifier les doublons par user_id
SELECT user_id, COUNT(*) 
FROM students 
GROUP BY user_id 
HAVING COUNT(*) > 1;

-- Résultat attendu: 0 lignes
```

### Tester la Contrainte
```sql
-- Essayer de créer un doublon (doit échouer)
INSERT INTO students (user_id, first_name, last_name, class_level)
VALUES (1, 'Test', 'Doublon', 'CE6');

-- Résultat attendu: 
-- ERROR: duplicate key value violates unique constraint "students_user_id_unique"
```

### Vérifier les Contraintes Actives
```sql
SELECT
    con.conname as "Contrainte",
    CASE con.contype
        WHEN 'p' THEN 'PRIMARY KEY'
        WHEN 'u' THEN 'UNIQUE'
        WHEN 'f' THEN 'FOREIGN KEY'
        WHEN 'c' THEN 'CHECK'
    END as "Type"
FROM pg_constraint con
INNER JOIN pg_class rel ON rel.oid = con.conrelid
WHERE rel.relname = 'students' AND con.contype = 'u';

-- Résultat attendu: students_user_id_unique
```

---

## 📈 Impact sur les Performances

### Avantages:
- ✅ **Recherches plus rapides** grâce à l'index unique
- ✅ **Intégrité des données** garantie
- ✅ **Moins d'erreurs** dans l'application
- ✅ **Base de données plus légère** (moins de doublons)

### Considérations:
- ⚠️ **Insertion légèrement plus lente** (vérification de la contrainte)
- ⚠️ **Espace disque** pour la table de backup

---

## 🔄 Maintenance

### Nettoyage de la Table de Backup (Optionnel)

Après vérification, vous pouvez supprimer les anciens backups:

```sql
-- Supprimer les backups de plus de 30 jours
DELETE FROM students_duplicates_backup 
WHERE backup_date < CURRENT_TIMESTAMP - INTERVAL '30 days';

-- Ou supprimer tous les backups (après vérification)
TRUNCATE TABLE students_duplicates_backup;
```

### Réexécution du Script

Le script peut être réexécuté à tout moment:
- ✅ Idempotent (peut être exécuté plusieurs fois)
- ✅ Ne supprime que les nouveaux doublons détectés
- ✅ Conserve l'historique dans la table de backup

---

## 🚨 Dépannage

### Erreur: "Docker n'est pas en cours d'exécution"
**Solution**: Démarrer Docker Desktop et réessayer.

### Erreur: "Le conteneur PostgreSQL n'est pas actif"
**Solution**: 
```bash
docker-compose up -d postgres
```

### Erreur: "Fichier SQL introuvable"
**Solution**: Vérifier que vous êtes dans le bon dossier:
```bash
cd c:\Users\Toshiba\Desktop\Tarl oumaima - Copie\Plateforme_Tarl
```

### La Contrainte Existe Déjà
**Résultat**: Le script gère automatiquement ce cas (DROP IF EXISTS).

---

## 📞 Support

Pour toute question ou problème:

1. **Vérifier** les logs dans la table `students_duplicates_backup`
2. **Consulter** ce README
3. **Exécuter** le script de vérification: `verifier-doublons.bat`
4. **Contacter** l'administrateur système si le problème persiste

---

## ✅ Checklist de Vérification

Après l'exécution du script, vérifier:

- [ ] Aucun doublon détecté par `user_id`
- [ ] La contrainte `students_user_id_unique` est active
- [ ] Le nombre d'élèves uniques = nombre total d'enregistrements
- [ ] Les doublons supprimés sont dans `students_duplicates_backup`
- [ ] Les tests de création de doublon échouent correctement
- [ ] L'application fonctionne normalement

---

## 📝 Notes Importantes

1. **Sauvegarde Automatique**: Tous les doublons supprimés sont sauvegardés automatiquement
2. **Stratégie de Conservation**: Le script garde toujours l'enregistrement le plus récent (ID le plus élevé)
3. **Non Destructif**: Aucune donnée n'est perdue définitivement
4. **Protection Permanente**: La contrainte reste active même après redémarrage
5. **Compatible avec l'Application**: Aucune modification de code nécessaire

---

## 🎓 Exemples d'Utilisation

### Scénario 1: Première Installation
```bash
# 1. Démarrer la plateforme
start-plateforme-tarl.bat

# 2. Appliquer la prévention des doublons
database\executer-prevention-doublons.bat

# 3. Vérifier que tout est OK
database\verifier-doublons.bat
```

### Scénario 2: Base de Données Existante
```bash
# 1. Vérifier s'il y a des doublons
database\verifier-doublons.bat

# 2. Si des doublons sont détectés, les nettoyer
database\executer-prevention-doublons.bat

# 3. Confirmer le nettoyage
database\verifier-doublons.bat
```

### Scénario 3: Maintenance Régulière
```bash
# Vérification mensuelle (recommandé)
database\verifier-doublons.bat
```

---

## 🔐 Sécurité

- ✅ **Backup automatique** avant toute suppression
- ✅ **Confirmation utilisateur** requise
- ✅ **Logs détaillés** de chaque opération
- ✅ **Rollback possible** via la table de backup
- ✅ **Aucune modification** du schéma de production sans confirmation

---

**Version**: 1.0  
**Date**: Octobre 2025  
**Auteur**: Système TARL  
**Licence**: Usage Interne

