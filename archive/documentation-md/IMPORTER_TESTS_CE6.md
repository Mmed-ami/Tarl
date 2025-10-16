# 📥 Guide d'Import des Tests CE6 - Mathématiques

## 🎯 Objectif
Importer les **vraies données** des tests de positionnement CE6 - Mathématiques dans la base de données PostgreSQL pour qu'elles soient accessibles via l'API backend.

---

## 📊 Ce qui sera importé
- ✅ **1 test de positionnement** CE6 - Mathématiques
- ✅ **6 objectifs pédagogiques**:
  1. Numération et Sens du Nombre
  2. Calculs Opératoires
  3. Mesures et Grandeurs
  4. Géométrie
  5. Organisation et Gestion de Données
  6. Résolution de Problèmes
- ✅ **20 questions** au total (réparties entre les objectifs)

---

## 🚀 Méthode 1: Import avec psql (Recommandé)

### Étape 1: Ouvrir un terminal PowerShell

```powershell
# Aller dans le dossier du projet
cd C:\Users\Toshiba\Desktop\STIDRAK\Plateforme_Tarl
```

### Étape 2: Exécuter le script SQL

```powershell
psql -U postgres -d tarl_assessments -f import_tests_ce6_maths.sql
```

**Entrez le mot de passe** de PostgreSQL quand demandé (probablement: `SecureP@ssw0rd2023`)

### Étape 3: Vérifier le résultat

Vous devriez voir:
```
Test de positionnement créé:
 id | subject | level | level_display_name | objectives_count
----+---------+-------+--------------------+------------------
  1 | maths   | ce6   | CE6 (5ème année)  |                6

Objectifs créés:
 id | objective_number |          objective_name
----+------------------+--------------------------------
  1 |                1 | Numération et Sens du Nombre
  2 |                2 | Calculs Opératoires
  3 |                3 | Mesures et Grandeurs
  4 |                4 | Géométrie
  5 |                5 | Organisation et Gestion de Données
  6 |                6 | Résolution de Problèmes

Questions créées par objectif:
 objective_number |          objective_name          | nb_questions
------------------+----------------------------------+--------------
                1 | Numération et Sens du Nombre    |            4
                2 | Calculs Opératoires              |            5
                3 | Mesures et Grandeurs             |            3
                4 | Géométrie                        |            2
                5 | Organisation et Gestion de Données |          2
                6 | Résolution de Problèmes          |            4

Total des questions: 20

✅ Import terminé avec succès!
```

---

## 🔧 Méthode 2: Import avec pgAdmin

### Étape 1: Ouvrir pgAdmin
- Démarrer pgAdmin 4
- Se connecter au serveur PostgreSQL

### Étape 2: Sélectionner la base de données
- Naviguer vers: **Servers** → **PostgreSQL** → **Databases** → **tarl_assessments**
- Clic droit sur **tarl_assessments** → **Query Tool**

### Étape 3: Ouvrir le fichier SQL
- Dans Query Tool, cliquer sur **📁 Open File**
- Sélectionner `import_tests_ce6_maths.sql`

### Étape 4: Exécuter
- Cliquer sur **▶ Execute** (ou F5)
- Vérifier les résultats dans l'onglet "Messages"

---

## ✅ Vérification de l'Import

### Test 1: Vérifier dans la base de données

```sql
-- Connectez-vous à PostgreSQL
psql -U postgres -d tarl_assessments

-- Vérifier les tests
SELECT * FROM placement_test WHERE subject = 'maths' AND level = 'ce6';

-- Vérifier les objectifs
SELECT id, objective_number, objective_name 
FROM placement_test_objective 
WHERE test_id = (SELECT id FROM placement_test WHERE subject = 'maths' AND level = 'ce6')
ORDER BY objective_number;

-- Vérifier les questions
SELECT COUNT(*) AS total_questions
FROM placement_test_question 
WHERE test_id = (SELECT id FROM placement_test WHERE subject = 'maths' AND level = 'ce6');
```

**Résultat attendu**: 1 test, 6 objectifs, 20 questions

### Test 2: Vérifier via l'API Backend

1. **Assurez-vous que le backend tourne** (port 8082)
   ```powershell
   .\start-assessment-service.ps1
   ```

2. **Testez l'endpoint dans le navigateur**:
   ```
   http://localhost:8082/api/placement-tests/ce6/maths/objectives
   ```

**Résultat attendu**: JSON avec 6 objectifs et leurs questions

### Test 3: Vérifier dans le Teacher Dashboard

1. **Allez sur**: http://localhost:3001/teacher-dashboard
2. **Connectez-vous** en tant que professeur (Salima Bougar)
3. **Cliquez** sur l'onglet "📝 Tests"
4. **Vous devriez voir**: "6 objectif(s) pédagogique(s)" au lieu de "0"
5. **Cliquez** sur "⬇️ Afficher les détails"
6. **Vous devriez voir**: Les 6 objectifs avec leurs questions

---

## 🐛 Résolution des Problèmes

### Problème 1: "Database does not exist"
```bash
# Créer la base de données
createdb -U postgres tarl_assessments
```

### Problème 2: "psql: command not found"
Le PATH de PostgreSQL n'est pas configuré. Utilisez le chemin complet:
```powershell
"C:\Program Files\PostgreSQL\15\bin\psql.exe" -U postgres -d tarl_assessments -f import_tests_ce6_maths.sql
```
(Remplacez `15` par votre version de PostgreSQL)

### Problème 3: "Tables do not exist"
Les tables de la base de données n'existent pas. Démarrez le backend une fois:
```powershell
cd backend\assessment-service
mvn spring-boot:run
```
Spring Boot va créer automatiquement les tables avec `spring.jpa.hibernate.ddl-auto=update`

### Problème 4: "Duplicate key error"
Les données existent déjà. C'est normal! Le script utilise `ON CONFLICT DO NOTHING` pour éviter les duplications.

---

## 🔄 Pour Réimporter (si nécessaire)

Si vous voulez supprimer et réimporter:

```sql
-- Se connecter à PostgreSQL
psql -U postgres -d tarl_assessments

-- Supprimer toutes les données CE6 Maths
DELETE FROM placement_test_question WHERE test_id IN (
    SELECT id FROM placement_test WHERE subject = 'maths' AND level = 'ce6'
);

DELETE FROM placement_test_objective WHERE test_id IN (
    SELECT id FROM placement_test WHERE subject = 'maths' AND level = 'ce6'
);

DELETE FROM placement_test WHERE subject = 'maths' AND level = 'ce6';

-- Puis réexécutez le script d'import
\i import_tests_ce6_maths.sql
```

---

## 📊 Données Importées vs Données Mockées

### ❌ AVANT (Données Mockées)
- Les tests étaient hardcodés dans `AdminPlacementTestsPage.jsx`
- Aucune donnée dans la base de données
- L'API retournait une liste vide `[]`
- Le teacher dashboard affichait "0 objectif(s)"

### ✅ APRÈS (Données Réelles)
- Les tests sont dans la base de données PostgreSQL
- L'API retourne les vraies données
- Le teacher dashboard affiche "6 objectif(s) pédagogique(s)"
- Les enseignants peuvent voir toutes les questions
- Les données persistent même après redémarrage

---

## 🎯 Prochaines Étapes

1. ✅ **Exécuter** le script d'import
2. ✅ **Vérifier** que les données sont dans la DB
3. ✅ **Tester** l'API backend
4. ✅ **Vérifier** dans le teacher dashboard
5. 📝 **Optionnel**: Créer des tests pour les autres niveaux (CE1-CE5)
6. 📝 **Optionnel**: Créer des tests pour Français et Arabe

---

## ✨ Résultat Final

Après l'import, les enseignants de mathématiques CE6 pourront:
- ✅ Voir les 6 objectifs pédagogiques
- ✅ Consulter les 20 questions
- ✅ Naviguer vers chaque question
- ✅ Assigner des tests aux élèves
- ✅ Suivre les résultats

**Les données sont maintenant RÉELLES et non plus mockées!** 🎉

