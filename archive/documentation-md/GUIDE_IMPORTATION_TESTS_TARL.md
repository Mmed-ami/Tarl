# 📚 GUIDE D'IMPORTATION DES TESTS TARL

**Date** : 11 Octobre 2025  
**Version** : 2.0  
**Plateforme** : TARL - Teaching At Right Level

---

## 🎯 VUE D'ENSEMBLE

Cette plateforme est une **plateforme d'apprentissage adaptatif** conçue pour faciliter la méthodologie **TARL** (Teaching at the Right Level).

### Les 3 Intervenants

#### 👨‍🏫 **PROFESSEUR**
- Enseigne **UNE SEULE MATIÈRE** : Maths, Français ou Arabe
- Gère des classes d'**UN SEUL NIVEAU** (CE1 à CE6)
- **Droits** :
  - ✅ Lecture des tests de SA matière et SON niveau
  - ✅ Modification des tests de SA matière et SON niveau
  - ❌ Pas d'accès aux tests des autres matières
  - ❌ Pas d'accès aux tests des autres niveaux

#### 👤 **ADMIN**
- Gestion complète de la plateforme
- Gère : utilisateurs, classes, équipes pédagogiques, tests
- Accès total au système

#### 👦 **ÉLÈVE**
1. **Première connexion** : Voit ses informations et la liste de ses professeurs
2. **Tests de positionnement** : Passe des tests pour être placé dans le bon groupe TARL
3. **Apprentissage adaptatif** : Suit des cours de soutien personnalisés selon ses besoins

---

## 📊 STRUCTURE DES TESTS

### Tests Disponibles

| Matière | Niveaux Disponibles | Fichier SQL |
|---------|---------------------|-------------|
| **Mathématiques** | CE1, CE2, CE3, CE4, CE5, CE6 | `tests-tarl-complets-ce1-ce6.sql` |
| **Français** | CE6 | `import_test_ce6_francais_complete.sql` |
| **Arabe** | CE6 | `import_test_ce6_arabe_complete.sql` |

### Structure de chaque test
- **Objectifs pédagogiques** : 5-6 objectifs par test
- **Questions** : 15-20 questions par test
- **Durée** : 30-45 minutes
- **Seuil de réussite** : 70%

---

## 🚀 SCRIPTS D'IMPORTATION

### 1. **Mathématiques UNIQUEMENT** (CE1-CE6)

```batch
importer-tous-tests-tarl.bat
```

**Ce qu'il fait** :
- ✅ Importe les tests de Mathématiques pour CE1 à CE6
- ❌ N'importe PAS les tests de Français
- ❌ N'importe PAS les tests d'Arabe

**Utilisation** :
```powershell
# Windows PowerShell
.\importer-tous-tests-tarl.bat

# Ou directement PowerShell
.\importer-tous-tests-tarl.ps1
```

---

### 2. **TOUTES MATIÈRES** (Complet)

```batch
importer-tous-tests-complets.bat
```

**Ce qu'il fait** :
- ✅ Importe les tests de Mathématiques (CE1-CE6)
- ✅ Importe les tests de Français (CE6)
- ✅ Importe les tests d'Arabe (CE6)

**Utilisation** :
```powershell
# Windows PowerShell
.\importer-tous-tests-complets.bat

# Ou directement PowerShell
.\importer-tous-tests-complets.ps1
```

---

## 👥 PROFESSEURS ET PERMISSIONS

### Répartition des 18 Professeurs

| Niveau | Mathématiques | Français | Arabe |
|--------|---------------|----------|-------|
| **CE1** | Lamia Dreoua | Loubna Mansouri | Hanane Mani |
| **CE2** | Fatima Zahra Zouine | Imane Loghzal | Nadia Hanim |
| **CE3** | Jalal Harouch | Imane Mssili | Hanae Kadibouzaid |
| **CE4** | Rabia Belahcen | Hajiba Meliani | Mohammed Chahidi |
| **CE5** | Rachid Mamoun | Azzedine Alaoui | Abdelali Affane |
| **CE6** | Salima Bougar | Jalila Dib | Hassane Errachidi |

### Exemples de Permissions

#### Exemple 1 : **Salima Bougar** (Maths CE6)
- ✅ Peut voir/modifier les tests de **Mathématiques CE6**
- ❌ Ne peut PAS voir les tests de **Français CE6**
- ❌ Ne peut PAS voir les tests d'**Arabe CE6**
- ❌ Ne peut PAS voir les tests de **Mathématiques CE5** ou autres niveaux

#### Exemple 2 : **Jalila Dib** (Français CE6)
- ✅ Peut voir/modifier les tests de **Français CE6**
- ❌ Ne peut PAS voir les tests de **Mathématiques CE6**
- ❌ Ne peut PAS voir les tests d'**Arabe CE6**

#### Exemple 3 : **Hassane Errachidi** (Arabe CE6)
- ✅ Peut voir/modifier les tests d'**Arabe CE6**
- ❌ Ne peut PAS voir les tests de **Mathématiques CE6**
- ❌ Ne peut PAS voir les tests de **Français CE6**

---

## 🗄️ BASE DE DONNÉES

### Bases de données utilisées

1. **`tarl_db`** (PostgreSQL port 5432)
   - Utilisateurs (users, teachers, students)
   - Classes
   - Équipes pédagogiques
   
2. **`tarl_assessments`** (PostgreSQL port 5433)
   - Tests de positionnement (placement_tests)
   - Objectifs pédagogiques (placement_test_objectives)
   - Questions (placement_test_questions)
   - Résultats des tests

### Tables principales

```sql
-- Tests de positionnement
CREATE TABLE placement_tests (
    id BIGSERIAL PRIMARY KEY,
    subject VARCHAR(50) NOT NULL,      -- 'maths', 'français', 'arabe'
    level VARCHAR(10) NOT NULL,        -- 'CE1', 'CE2', ... 'CE6'
    level_display_name VARCHAR(100),
    description TEXT,
    duration_minutes INTEGER,
    max_questions INTEGER,
    passing_threshold DECIMAL(5,2),
    objectives_count INTEGER,
    is_active BOOLEAN DEFAULT true
);

-- Vue pour les permissions des professeurs
CREATE VIEW teacher_tests_access AS
SELECT 
    t.id AS teacher_id,
    u.email AS teacher_email,
    t.subject AS teacher_subject,
    t.grade_level AS teacher_level,
    CASE t.subject
        WHEN 'Mathématiques' THEN 'maths'
        WHEN 'Français' THEN 'français'
        WHEN 'Arabe' THEN 'arabe'
    END AS subject_code
FROM teachers t
JOIN users u ON t.user_id = u.id
WHERE t.grade_level IS NOT NULL AND t.status = 'ACTIVE';
```

---

## ✅ VÉRIFICATION APRÈS IMPORTATION

### 1. Vérifier les tests importés

```sql
-- Connexion à la base de données
psql -h localhost -p 5433 -U tarl_user -d tarl_assessments

-- Voir tous les tests
SELECT 
    subject AS "Matière",
    level AS "Niveau",
    max_questions AS "Questions",
    objectives_count AS "Objectifs",
    duration_minutes AS "Durée (min)"
FROM placement_tests
WHERE is_active = true
ORDER BY subject, level;
```

### 2. Vérifier les permissions des professeurs

```sql
-- Connexion à la base de données users
psql -h localhost -p 5432 -U postgres -d tarl_db

-- Voir les permissions
SELECT * FROM teacher_tests_access
WHERE teacher_level = 'CE6'
ORDER BY teacher_subject;
```

### 3. Compter les tests par matière

```sql
SELECT 
    subject AS "Matière",
    COUNT(*) AS "Nombre de niveaux"
FROM placement_tests
WHERE is_active = true
GROUP BY subject
ORDER BY subject;
```

**Résultat attendu** :
| Matière | Nombre de niveaux |
|---------|-------------------|
| arabe | 1 (CE6) |
| français | 1 (CE6) |
| maths | 6 (CE1-CE6) |

---

## 🔧 DÉPANNAGE

### Erreur : "PostgreSQL n'est pas accessible"

**Solution** :
```powershell
# Vérifier que PostgreSQL est dans le PATH
psql --version

# Si pas trouvé, ajouter au PATH :
$env:Path += ";C:\Program Files\PostgreSQL\15\bin"
```

### Erreur : "Connexion refusée"

**Solution** :
```powershell
# Vérifier que les services PostgreSQL sont démarrés
Get-Service postgresql*

# Démarrer le service si nécessaire
Start-Service postgresql-x64-15
```

### Erreur : "Base de données n'existe pas"

**Solution** :
```sql
-- Créer la base de données
CREATE DATABASE tarl_assessments;

-- Puis réexécuter le script
```

---

## 📝 FLUX DE TRAVAIL COMPLET

### 1. Importation initiale

```powershell
# Importer TOUTES les matières
.\importer-tous-tests-complets.bat
```

### 2. Vérification

```sql
-- Vérifier les tests
SELECT subject, level, is_active 
FROM placement_tests;

-- Vérifier les permissions
SELECT * FROM teacher_tests_access;
```

### 3. Démarrage des services

```powershell
# Backend (Assessment Service)
cd backend/assessment-service
mvn spring-boot:run

# Frontend
cd frontend
npm start
```

### 4. Tests utilisateurs

**Professeur** :
1. Se connecter avec les identifiants professeur
2. Accéder à "Mes Tests"
3. Voir uniquement les tests de SA matière et SON niveau

**Élève** :
1. Se connecter avec les identifiants élève
2. Accéder à "Tests de positionnement"
3. Passer le test de positionnement
4. Être affecté à un groupe TARL

**Admin** :
1. Se connecter avec les identifiants admin
2. Voir tous les utilisateurs, classes, tests
3. Gérer les équipes pédagogiques

---

## 📌 RÉSUMÉ

### ✅ Ce qui est fait
- ✅ Tests de Mathématiques CE1-CE6 (6 niveaux)
- ✅ Tests de Français CE6 (1 niveau)
- ✅ Tests d'Arabe CE6 (1 niveau)
- ✅ Système de permissions par professeur
- ✅ Scripts d'importation automatiques
- ✅ Documentation complète

### 🚧 À faire (optionnel)
- ⏳ Tests de Français CE1-CE5 (si nécessaire)
- ⏳ Tests d'Arabe CE1-CE5 (si nécessaire)
- ⏳ Interface de création de tests pour professeurs
- ⏳ Rapports d'analyse pour admins

---

## 🆘 SUPPORT

Pour toute question ou problème :
1. Consulter ce guide
2. Vérifier les logs des scripts PowerShell
3. Vérifier les logs de la base de données PostgreSQL
4. Contacter l'équipe technique

---

**Bon courage avec la plateforme TARL ! 🚀**

